<?php
// financeiro.php - painel financeiro do administrador: pedidos, valores e mudança de status.
//   GET  ?status=todos|Pago|Pendente|Cancelado &q=texto &de=AAAA-MM-DD &ate=AAAA-MM-DD  -> resumo + pedidos
//   POST acao=status (id_venda, status = Pago | Pendente | Cancelado)                   -> muda o status
// O cliente enxerga o novo status em "Meus pedidos" (Cliente/pedidos_cliente.php lê o mesmo campo).
    include("../conexao_tcc.php");
    include("../Administrador/controle_acesso.php");
    include("../Administrador/pedido_status.php");
    exigir_admin();
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    function responder(array $d, int $codigo = 200): void {
        http_response_code($codigo);
        header("Content-Type: application/json; charset=UTF-8");
        echo json_encode($d, JSON_UNESCAPED_UNICODE);
        exit();
    }
    function grupo_do_status(?string $s): string {
        if (in_array($s, ["Cancelado", "Estornado"], true)) return "Cancelado";
        if ($s === "Pago") return "Pago";
        return "Pendente";
    }
    function data_ok(string $d): bool {
        $x = DateTime::createFromFormat("Y-m-d", $d);
        return $x && $x->format("Y-m-d") === $d;
    }

    try {
        if ($_SERVER["REQUEST_METHOD"] === "POST") {
            if (($_POST["acao"] ?? "") !== "status") responder(["sucesso" => false, "mensagem" => "Ação inválida."], 400);
            $id = (int) ($_POST["id_venda"] ?? 0);
            $grupo = (string) ($_POST["status"] ?? "");
            if ($id <= 0 || !in_array($grupo, ["Pago", "Pendente", "Cancelado"], true)) responder(["sucesso" => false, "mensagem" => "Pedido ou status inválido."], 400);
            $f = $conn->prepare("SELECT f.nome FROM venda v LEFT JOIN forma_pagamento f ON f.id_forma_pagamento = v.forma_pagamento_id WHERE v.id_vendas = :id");
            $f->execute([":id" => $id]);
            $forma = $f->fetchColumn();
            if ($forma === false) responder(["sucesso" => false, "mensagem" => "Pedido não encontrado."], 404);
            $r = alterar_status_venda($conn, $id, status_do_grupo($grupo, (string) $forma));
            if (!$r["ok"]) responder(["sucesso" => false, "mensagem" => $r["mensagem"]], $r["codigo"]);
            responder(["sucesso" => true, "mensagem" => $r["mensagem"]]);
        }

        $de = (string) ($_GET["de"] ?? "");
        $ate = (string) ($_GET["ate"] ?? "");
        $filtroStatus = (string) ($_GET["status"] ?? "todos");
        $busca = mb_strtolower(trim((string) ($_GET["q"] ?? "")));
        if (($de !== "" && !data_ok($de)) || ($ate !== "" && !data_ok($ate))) responder(["sucesso" => false, "mensagem" => "Datas inválidas."], 400);

        $where = []; $p = [];
        if ($de !== "") { $where[] = "v.data_venda >= :de"; $p[":de"] = "$de 00:00:00"; }
        if ($ate !== "") { $where[] = "v.data_venda <= :ate"; $p[":ate"] = "$ate 23:59:59"; }
        $sql = "SELECT v.id_vendas AS id, v.data_venda, v.preco_total AS total, v.status_venda, v.pagamento_detalhe, v.parcelas,
        c.nome AS cliente, c.email, f.nome AS forma, e.status_envio, (SELECT COALESCE(SUM(i.quantidade), 0) FROM itens_venda i WHERE i.venda_id = v.id_vendas) AS itens
        FROM venda v LEFT JOIN usuario_cliente c ON c.id_cliente = v.cliente_id LEFT JOIN forma_pagamento f ON f.id_forma_pagamento = v.forma_pagamento_id
        LEFT JOIN envios e ON e.venda_id = v.id_vendas". ($where ? " WHERE " . implode(" AND ", $where) : "") . " ORDER BY v.id_vendas DESC LIMIT 500";
    
        $st = $conn->prepare($sql);
        $st->execute($p);

        $resumo = ["Pago" => ["qtd" => 0, "valor" => 0.0], "Pendente" => ["qtd" => 0, "valor" => 0.0], "Cancelado" => ["qtd" => 0, "valor" => 0.0]];
        $pedidos = [];
        
        foreach ($st->fetchAll(PDO::FETCH_ASSOC) as $r) {
            $g = grupo_do_status($r["status_venda"]);
            $resumo[$g]["qtd"]++;
            $resumo[$g]["valor"] = round($resumo[$g]["valor"] + (float) $r["total"], 2);
            if ($filtroStatus !== "todos" && $filtroStatus !== $g) continue;
            if ($busca !== "") {
                $texto = mb_strtolower("#" . $r["id"] . " " . $r["cliente"] . " " . $r["email"] . " " . $r["forma"]);
                if (!str_contains($texto, ltrim($busca, "#")) && !str_contains($texto, $busca)) continue;
            }
            $pedidos[] = [
                "id" => (int) $r["id"], "data" => $r["data_venda"], "cliente" => $r["cliente"], "email" => $r["email"],
                "forma" => $r["forma"], "detalhe" => $r["pagamento_detalhe"], "itens" => (int) $r["itens"], "total" => (float) $r["total"],
                "status_venda" => $r["status_venda"], "grupo" => $g, "status_envio" => $r["status_envio"],
            ];
        }
        responder(["sucesso" => true, "resumo" => $resumo, "pedidos" => $pedidos]);
    } catch(Throwable $e){
        error_log("financeiro: " . $e->getMessage());
        responder(["sucesso" => false, "mensagem" => "Não foi possível carregar o financeiro agora."], 500);
    }
?>