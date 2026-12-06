<?php
// pedido_status.php - regra única para mudar o status de pagamento de um pedido.
// Usada pelo Financeiro e pelo Relatório, para os dois sempre fazerem a mesma coisa:
//   - Cancelar/Estornar: os produtos do pedido VOLTAM para o estoque (uma única vez).
//   - Reativar um pedido cancelado: os produtos SAEM do estoque de novo (se ainda houver quantidade).
// O cliente vê o novo status em "Meus pedidos" assim que abrir a tela.

    const STATUS_VENDA = ['Aguardando pagamento', 'Pagar na entrega', 'Pago', 'Cancelado', 'Estornado'];

/** Converte Pago / Pendente / Cancelado no status gravado no banco (Pendente depende da forma de pagamento). */
    function status_do_grupo(string $grupo, string $nomeForma): ?string {
        if ($grupo === "Pago") return "Pago";
        if ($grupo === "Cancelado") return "Cancelado";
        if ($grupo === "Pendente") return mb_stripos($nomeForma, "dinheiro") !== false ? "Pagar na entrega" : "Aguardando pagamento";
        return null;
    }

/** @return array{ok:bool,codigo:int,mensagem:string} */
    function alterar_status_venda(PDO $conn, int $idVenda, string $novo): array {
        if (!in_array($novo, STATUS_VENDA, true)) return ["ok" => false, "codigo" => 400, "mensagem" => "Status do pedido inválido."];
        $invalidos = ['Cancelado', 'Estornado'];

        $conn->beginTransaction();
        try {
            $st = $conn->prepare("SELECT v.status_venda, f.nome AS forma FROM venda v LEFT JOIN forma_pagamento f ON f.id_forma_pagamento = v.forma_pagamento_id WHERE v.id_vendas = :id");
            $st->execute([":id" => $idVenda]);
            $venda = $st->fetch(PDO::FETCH_ASSOC);
            if (!$venda) { $conn->rollBack(); return ["ok" => false, "codigo" => 404, "mensagem" => "Pedido não encontrado."]; }

            $antes = (string) $venda["status_venda"];
            if ($antes === $novo) { $conn->rollBack(); return ["ok" => true, "codigo" => 200, "mensagem" => "O pedido já estava como \"$novo\"."]; }

            $eraInvalido = in_array($antes, $invalidos, true);
            $viraInvalido = in_array($novo, $invalidos, true);

            if ($eraInvalido !== $viraInvalido) {
                $it = $conn->prepare("SELECT i.produto_id, i.quantidade, e.nome_produto FROM itens_venda i LEFT JOIN estoque e ON e.id_estoque = i.produto_id WHERE i.venda_id = :id");
                $it->execute([":id" => $idVenda]);
                foreach ($it->fetchAll(PDO::FETCH_ASSOC) as $linha) {
                    $q = (int) $linha["quantidade"];
                    if ($q <= 0) continue;
                    if ($viraInvalido) {
                        $conn->prepare("UPDATE estoque SET quantidade = quantidade + :q WHERE id_estoque = :p")->execute([":q" => $q, ":p" => $linha["produto_id"]]);
                    }else{
                        $u = $conn->prepare("UPDATE estoque SET quantidade = quantidade - :q WHERE id_estoque = :p AND quantidade >= :q2");
                        $u->execute([":q" => $q, ":q2" => $q, ":p" => $linha["produto_id"]]);
                        if ($u->rowCount() < 1) {
                            $conn->rollBack();
                            return ["ok" => false, "codigo" => 409, "mensagem" => "Não dá para reativar: o estoque de \"" . ($linha["nome_produto"] ?? "produto") . "\" não tem mais " . $q . " unidade(s)."];
                        }
                    }
                try{
                    $conn->prepare("INSERT INTO movimentacao_estoque (estoque_id, quantidade, tipo, observacao) VALUES (:e, :q, :t, :o)")
                    ->execute([":e" => $linha["produto_id"], ":q" => $q, ":t" => $viraInvalido ? "entrada" : "saida",
                    ":o" => ($viraInvalido ? "Pedido #$idVenda cancelado" : "Pedido #$idVenda reativado")]);
                } catch (Throwable $e) { /* histórico é opcional */ }
            }
        }

            $conn->prepare("UPDATE venda SET status_venda = :s WHERE id_vendas = :id")->execute([":s" => $novo, ":id" => $idVenda]);
            $conn->commit();
        } catch(Throwable $e){
            if ($conn->inTransaction()) $conn->rollBack();
            error_log("alterar_status_venda: " . $e->getMessage());
            return ["ok" => false, "codigo" => 500, "mensagem" => "Não foi possível atualizar o pedido agora."];
        }
        $msg = $viraInvalido ? "Pedido #$idVenda cancelado. Os produtos voltaram para o estoque." : ($eraInvalido ? "Pedido #$idVenda reativado como \"$novo\"." : "Pedido #$idVenda marcado como \"$novo\".");
        return ["ok" => true, "codigo" => 200, "mensagem" => $msg];
    }
?>