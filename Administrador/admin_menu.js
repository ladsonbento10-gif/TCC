// admin_menu.js - comportamento do menu lateral, igual em TODAS as páginas do administrador:
// recolher/expandir (lembra a escolha), item ativo, confirmação ao sair e nome do administrador.
const SCRIPT_URL = document.currentScript ? document.currentScript.src : location.href;   // para achar perfil_admin.php de qualquer pasta
document.addEventListener("DOMContentLoaded", () => {
    const sidebar = document.querySelector(".sidebar");
    const menuToggle = document.getElementById("menuToggle");

    // ----- recolher / expandir (computador) e abrir / fechar (celular e tablet) -----
    // Em telas até 850px o menu vira uma gaveta por cima do conteúdo (classe "active");
    // em telas maiores ele continua fixo e só encolhe para ícones (classe "collapsed").
    const telaPequena = window.matchMedia("(max-width: 850px)");
    const fundo = document.createElement("div");
    fundo.className = "menu-fundo";
    document.body.appendChild(fundo);

    function fecharGaveta() {
        if (!sidebar) return;
        sidebar.classList.remove("active");
        fundo.classList.remove("visivel");
        document.body.classList.remove("menu-aberto");
        if (menuToggle) menuToggle.setAttribute("aria-expanded", "false");
    }

    function aplicarModo() {
        if (!sidebar) return;
        if (telaPequena.matches) {
            sidebar.classList.remove("collapsed");   // na gaveta o menu sempre aparece completo
        } else {
            fecharGaveta();
            let recolhido = null;
            try { recolhido = localStorage.getItem("menuAdminRecolhido"); } catch (e) { /* sem storage */ }
            sidebar.classList.toggle("collapsed", recolhido === "1");
        }
    }

    if (menuToggle && sidebar) {
        menuToggle.setAttribute("aria-label", "Abrir menu");
        menuToggle.setAttribute("aria-expanded", "false");

        menuToggle.addEventListener("click", () => {
            if (telaPequena.matches) {
                const abrir = !sidebar.classList.contains("active");
                sidebar.classList.toggle("active", abrir);
                fundo.classList.toggle("visivel", abrir);
                document.body.classList.toggle("menu-aberto", abrir);
                menuToggle.setAttribute("aria-expanded", abrir ? "true" : "false");
            } else {
                sidebar.classList.toggle("collapsed");
                try { localStorage.setItem("menuAdminRecolhido", sidebar.classList.contains("collapsed") ? "1" : "0"); } catch (e) { /* sem storage */ }
            }
        });

        fundo.addEventListener("click", fecharGaveta);
        document.addEventListener("keydown", (e) => { if (e.key === "Escape") fecharGaveta(); });
        sidebar.addEventListener("click", (e) => {
            if (telaPequena.matches && e.target.closest(".menu li a")) fecharGaveta();
        });
        // ao girar o celular / redimensionar a janela, reaplica o modo certo
        if (telaPequena.addEventListener) telaPequena.addEventListener("change", aplicarModo);
        else telaPequena.addListener(aplicarModo);
        aplicarModo();
    }

    // ----- item ativo (considera também a aba #painel-... da página de produtos) -----
    function marcarAtivo() {
        const links = document.querySelectorAll(".sidebar .menu li a");
        const arquivoAtual = location.pathname.split("/").pop();
        let hash = location.hash;
        if (arquivoAtual === "estoque.html" && !hash) hash = "#painel-produto";

        let achou = false;
        links.forEach((a) => {
            const li = a.parentElement;
            const url = new URL(a.getAttribute("href"), location.href);
            const mesmoArquivo = url.pathname.split("/").pop() === arquivoAtual;
            const mesmoHash = url.hash === "" ? true : url.hash === hash;
            const ativo = mesmoArquivo && mesmoHash && !(arquivoAtual === "estoque.html" && url.hash === "");
            li.classList.toggle("active", ativo);
            if (ativo) achou = true;
        });
        if (!achou) { /* página sem item no menu: nada fica ativo */ }
    }
    marcarAtivo();
    window.addEventListener("hashchange", marcarAtivo);

    // ----- sair com confirmação -----
    document.querySelectorAll(".sidebar .logout-btn").forEach((btn) => {
        btn.addEventListener("click", (e) => {
            if (!confirm("Tem certeza que deseja sair da Área do Administrador?")) e.preventDefault();
        });
    });

    // ----- perfil do administrador em TODAS as páginas (a do Dashboard já tem o seu) -----
    const caixaPerfil = document.querySelector(".top-header .user-profile");
    if (caixaPerfil && !document.getElementById("btnUsuario")) {
        const nomeAtual = (document.getElementById("nomeAdminHeader") || {}).textContent || "Administrador";
        caixaPerfil.id = "perfilUsuario";
        caixaPerfil.innerHTML =
            '<button type="button" class="user-btn" id="btnUsuario" aria-haspopup="true" aria-expanded="false" aria-label="Meu perfil">' +
            '<i class="far fa-user-circle"></i><span id="nomeAdminHeader"></span><i class="fas fa-chevron-down"></i></button>' +
            '<div class="dropdown user-dropdown" id="menuUsuario" hidden>' +
            '<button type="button" data-perfil="dados"><i class="far fa-id-card"></i> Meus dados</button>' +
            '<button type="button" data-perfil="editar"><i class="far fa-edit"></i> Alterar dados pessoais</button>' +
            '<button type="button" data-perfil="senha"><i class="fas fa-key"></i> Alterar senha</button></div>';
        document.getElementById("nomeAdminHeader").textContent = nomeAtual;

        const janela = document.createElement("div");
        janela.className = "modal-overlay"; janela.id = "modalPerfil"; janela.hidden = true;
        janela.innerHTML =
            '<div class="modal-box" role="dialog" aria-modal="true" aria-labelledby="modalPerfilTitulo">' +
            '<div class="modal-head"><h3 id="modalPerfilTitulo">Meus dados</h3>' +
            '<button type="button" class="modal-close" id="modalPerfilFechar" aria-label="Fechar"><i class="fas fa-times"></i></button></div>' +
            '<div class="modal-body" data-vista="dados"><dl class="dados-lista"><dt>Nome</dt><dd id="pfNome">-</dd><dt>E-mail</dt><dd id="pfEmail">-</dd><dt>Cargo</dt><dd id="pfCargo">-</dd></dl></div>' +
            '<form class="modal-body" data-vista="editar" id="formDados" hidden>' +
            '<label>Nome <input type="text" name="nome" id="editNome" required maxlength="100"></label>' +
            '<label>E-mail <input type="email" name="email" id="editEmail" required maxlength="100"></label>' +
            '<p class="form-msg" id="msgDados" role="alert"></p><button type="submit" class="btn-primario">Salvar alterações</button></form>' +
            '<form class="modal-body" data-vista="senha" id="formSenha" hidden>' +
            '<label>Senha atual <input type="password" name="senha_atual" required autocomplete="current-password"></label>' +
            '<label>Nova senha <input type="password" name="senha_nova" required minlength="6" autocomplete="new-password"></label>' +
            '<label>Confirmar nova senha <input type="password" name="senha_confirmar" required minlength="6" autocomplete="new-password"></label>' +
            '<p class="form-msg" id="msgSenha" role="alert"></p><button type="submit" class="btn-primario">Alterar senha</button></form></div>';
        document.body.appendChild(janela);

        const $ = (id) => document.getElementById(id);
        const urlPerfil = new URL("perfil_admin.php", SCRIPT_URL).href;
        const botao = $("btnUsuario"), menu = $("menuUsuario");
        const TITULOS = { dados: "Meus dados", editar: "Alterar dados pessoais", senha: "Alterar senha" };
        const msg = (el, texto, ok) => { el.textContent = texto; el.className = "form-msg " + (ok ? "ok" : "erro"); };
        const fecharMenu = () => { menu.hidden = true; botao.setAttribute("aria-expanded", "false"); };
        const fecharJanela = () => { janela.hidden = true; };

        botao.addEventListener("click", (e) => {
            e.stopPropagation();
            menu.hidden = !menu.hidden;
            botao.setAttribute("aria-expanded", String(!menu.hidden));
        });
        menu.addEventListener("click", (e) => e.stopPropagation());
        document.addEventListener("click", fecharMenu);
        document.addEventListener("keydown", (e) => { if (e.key === "Escape") { fecharMenu(); fecharJanela(); } });
        $("modalPerfilFechar").addEventListener("click", fecharJanela);
        janela.addEventListener("click", (e) => { if (e.target === janela) fecharJanela(); });

        async function abrir(vista) {
            fecharMenu();
            $("modalPerfilTitulo").textContent = TITULOS[vista];
            janela.querySelectorAll("[data-vista]").forEach((el) => { el.hidden = el.dataset.vista !== vista; });
            msg($("msgDados"), "", true); msg($("msgSenha"), "", true);
            $("formSenha").reset();
            janela.hidden = false;
            try {
                const r = await fetch(urlPerfil, { cache: "no-store", credentials: "same-origin" });
                const j = await r.json();
                if (!j.sucesso) throw new Error(j.mensagem);
                $("pfNome").textContent = j.admin.nome || "-";
                $("pfEmail").textContent = j.admin.email || "-";
                $("pfCargo").textContent = j.admin.cargo || "-";
                $("editNome").value = j.admin.nome || "";
                $("editEmail").value = j.admin.email || "";
            } catch (err) { msg($("msgDados"), err.message || "Não foi possível carregar seus dados.", false); }
        }
        menu.querySelectorAll("[data-perfil]").forEach((b) => b.addEventListener("click", () => abrir(b.dataset.perfil)));

        async function enviar(form, acao, msgEl, aoSucesso) {
            const b = form.querySelector("button[type=submit]");
            const corpo = new URLSearchParams(new FormData(form));
            corpo.set("acao", acao);
            b.disabled = true;
            try {
                const r = await fetch(urlPerfil, { method: "POST", body: corpo, credentials: "same-origin" });
                const j = await r.json();
                msg(msgEl, j.mensagem, j.sucesso);
                if (j.sucesso && aoSucesso) aoSucesso(j);
            } catch (err) { msg(msgEl, "Erro de conexão com o servidor.", false); }
            finally { b.disabled = false; }
        }
        $("formDados").addEventListener("submit", (e) => {
            e.preventDefault();
            enviar($("formDados"), "dados", $("msgDados"), (j) => {
                try { localStorage.setItem("nomeAdmin", j.nome); } catch (err) { /* sem storage */ }
                $("nomeAdminHeader").textContent = j.nome;
                $("pfNome").textContent = j.nome; $("pfEmail").textContent = j.email;
            });
        });
        $("formSenha").addEventListener("submit", (e) => {
            e.preventDefault();
            enviar($("formSenha"), "senha", $("msgSenha"), () => $("formSenha").reset());
        });
    }

    // ----- nome do administrador no topo -----
    let nome = null;
    try { nome = localStorage.getItem("nomeAdmin"); } catch (e) { /* sem storage */ }
    if (nome) {
        ["nomeAdminHeader", "nomeAdminBoasVindas"].forEach((id) => {
            const el = document.getElementById(id);
            if (el) el.textContent = nome;
        });
    }
});
