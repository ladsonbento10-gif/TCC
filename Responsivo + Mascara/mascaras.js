// mascaras.js - formata o CPF sozinho enquanto a pessoa digita: 12314526063 -> 123.145.260-63
// Vale para todo campo com name="cpf" e para o campo "CPF ou E-mail" do login do cliente.
(function () {
    function formatarCpf(valor) {
        var n = String(valor).replace(/\D/g, "").slice(0, 11);
        if (n.length > 9) return n.slice(0, 3) + "." + n.slice(3, 6) + "." + n.slice(6, 9) + "-" + n.slice(9);
        if (n.length > 6) return n.slice(0, 3) + "." + n.slice(3, 6) + "." + n.slice(6);
        if (n.length > 3) return n.slice(0, 3) + "." + n.slice(3);
        return n;
    }
    window.formatarCpf = formatarCpf;

    function ligar(campo, aceitaEmail) {
        if (campo.dataset.mascaraCpf) return;
        campo.dataset.mascaraCpf = "1";
        if (!aceitaEmail) { campo.setAttribute("maxlength", "14"); campo.setAttribute("inputmode", "numeric"); }
        campo.addEventListener("input", function () {
            var v = campo.value;
            // No login: se tiver letra ou @, é e-mail e não mexe. Só formata quando for só número/ponto/traço.
            if (aceitaEmail && /[^\d.\-\s]/.test(v)) return;
            campo.value = formatarCpf(v);
        });
        if (campo.value) campo.value = (aceitaEmail && /[^\d.\-\s]/.test(campo.value)) ? campo.value : formatarCpf(campo.value);
    }

    function iniciar() {
        document.querySelectorAll('input[name="cpf"]').forEach(function (c) { ligar(c, false); });
        document.querySelectorAll('input[name="cpf_gmail"]').forEach(function (c) { ligar(c, true); });
    }
        if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", iniciar); else iniciar();}
    )
();