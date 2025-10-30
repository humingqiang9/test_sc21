<?php
/**
 * Función para validar un correo electrónico
 * @param string $email El correo electrónico a validar
 * @return bool True si el correo es válido, False en caso contrario
 */
function validarEmail($email) {
    // Usar filter_var con FILTER_VALIDATE_EMAIL para validar el correo
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
/*
$email = "ejemplo@dominio.com";
if (validarEmail($email)) {
    echo "El correo electrónico es válido.";
} else {
    echo "El correo electrónico no es válido.";
}
*/
?>