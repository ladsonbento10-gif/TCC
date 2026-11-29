<?php
    session_start();
    $_SESSION = [];
    session_destroy();
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Saindo...</title>
</head>
<body>
    <script>
        localStorage.removeItem("nomeAdmin");
        window.location.replace("../Mercado_TCC.html");
    </script>
</body>
</html>
