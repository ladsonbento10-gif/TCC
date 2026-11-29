// financeiro.js - lista os pedidos e deixa o administrador marcar como Pago, Pendente ou Cancelado.
// O menu lateral fica em ../Administrador/admin_menu.js
document.addEventListener("DOMContentLoaded", () => {
    const $ = (id) => document.getElementById(id);
    const estado = { status: "todos", pedidos: [], timer: null };

    const esc = (t) => String(t ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
    const reais = (v) => Number(v || 0).toLocaleString("pt-BR", { style: "currency", currency: "BRL" });
    const dataHora = (d) => {
        if (!d) return "—";
        const [dia, hora] = String(d).split(" ");
        return dia.split("-").reverse().join("/") + (hora ? " " + hora.slice(0, 5) : "");
    };

    function aviso(texto, erro) {
        const el = document.createElement("div");
        el.className = "fin-toast" + (erro ? " erro" : "");
        el.textContent = texto;
        $("toasts").appendChild(el);
        setTimeout(() => el.remove(), 4500);
    }

    async function chamar(url, opcoes) {
        const resp = await fetch(url, Object.assign({ credentials: "same-origin", cache: "no-store" }, opcoes));
        if (resp.status === 401) {
            window.location.replace("../Administrador/Pagina_de_Login_Administrador.html");
            throw new Error("Sessão expirada.");
        }
        let json;
        try { json = await resp.json(); } catch (e) { throw new Error("Resposta inválida do servidor."); }
        if (!json.sucesso) throw new Error(json.mensagem || "Erro inesperado.");
        return json;
    }

    function desenharResumo(r) {
        const card = (cls, titulo, d) => `<div class="fin-card ${cls}"><small>${titulo}</small><strong>${reais(d.valor)}</strong><span>${d.qtd} pedido(s)</span></div>`;
        $("resumo").innerHTML = card("pago", "Recebido (pagos)", r.Pago) + card("pendente", "A receber (pendentes)", r.Pendente) + card("cancelado", "Cancelados", r.Cancelado);
    }

    function desenharTabela() {
        const corpo = $("corpo");
        if (!estado.pedidos.length) {
            corpo.innerHTML = '<tr><td colspan="7" class="fin-vazio">Nenhum pedido encontrado.</td></tr>';
            return;
        }
        corpo.innerHTML = estado.pedidos.map((p) => {
            const cls = p.grupo.toLowerCase();
            const botoes = [];
            if (p.grupo !== "Pago") botoes.push(`<button type="button" class="btn-mini ok" data-id="${p.id}" data-novo="Pago"><i class="fas fa-check"></i> Marcar como pago</button>`);
            if (p.grupo === "Pago") botoes.push(`<button type="button" class="btn-mini" data-id="${p.id}" data-novo="Pendente">Voltar para pendente</button>`);
            if (p.grupo === "Cancelado") botoes.push(`<button type="button" class="btn-mini" data-id="${p.id}" data-novo="Pendente">Reativar</button>`);
            if (p.grupo !== "Cancelado") botoes.push(`<button type="button" class="btn-mini perigo" data-id="${p.id}" data-novo="Cancelado"><i class="fas fa-ban"></i> Cancelar</button>`);
            return `<tr class="${p.grupo === "Cancelado" ? "fin-linha-cancelada" : ""}">
                <td><strong>#${p.id}</strong><small>${p.itens} item(ns)</small></td>
                <td>${dataHora(p.data)}</td>
                <td>${esc(p.cliente || "—")}<small>${esc(p.email || "")}</small></td>
                <td>${esc(p.forma || "—")}<small>${esc(p.detalhe || "")}</small></td>
                <td class="num"><strong>${reais(p.total)}</strong></td>
                <td><span class="fin-badge ${cls}">${p.grupo}</span>${p.status_venda === "Pagar na entrega" ? "<small>pagar na entrega</small>" : ""}</td>
                <td><div class="acoes">${botoes.join("")}</div></td></tr>`;
        }).join("");
    }

    async function carregar() {
        const q = new URLSearchParams({ status: estado.status, q: $("busca").value.trim() });
        if ($("de").value) q.set("de", $("de").value);
        if ($("ate").value) q.set("ate", $("ate").value);
        try {
            const j = await chamar("financeiro.php?" + q.toString());
            estado.pedidos = j.pedidos;
            desenharResumo(j.resumo);
            desenharTabela();
        } catch (e) {
            $("corpo").innerHTML = `<tr><td colspan="7" class="fin-vazio">${esc(e.message)}</td></tr>`;
        }
    }

    $("abas").addEventListener("click", (e) => {
        const b = e.target.closest("[data-status]");
        if (!b) return;
        estado.status = b.dataset.status;
        document.querySelectorAll(".fin-aba").forEach((x) => x.classList.toggle("ativa", x === b));
        carregar();
    });
    $("busca").addEventListener("input", () => { clearTimeout(estado.timer); estado.timer = setTimeout(carregar, 300); });
    $("de").addEventListener("change", carregar);
    $("ate").addEventListener("change", carregar);

    $("corpo").addEventListener("click", async (e) => {
        const b = e.target.closest("[data-novo]");
        if (!b) return;
        const id = b.dataset.id, novo = b.dataset.novo;
        const pergunta = {
            Cancelado: `Cancelar o pedido #${id}? Os produtos voltam para o estoque e o cliente verá "Cancelado".`,
            Pago: `Marcar o pedido #${id} como PAGO?`,
            Pendente: `Mudar o pedido #${id} para PENDENTE?`,
        }[novo];
        if (!confirm(pergunta)) return;
        b.disabled = true;
        try {
            const j = await chamar("financeiro.php", { method: "POST", body: new URLSearchParams({ acao: "status", id_venda: id, status: novo }) });
            aviso(j.mensagem);
        } catch (err) { aviso(err.message, true); }
        await carregar();
    });

    carregar();
    setInterval(() => { if (!document.hidden) carregar(); }, 30000);   // atualiza sozinho (pedidos novos)
});
