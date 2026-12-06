<?php
    session_start();
    $_SESSION = [];
    session_destroy();
    header("Location: ../Mercado_TCC.html");
    exit();
?>