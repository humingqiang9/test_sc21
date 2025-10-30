-- Función para calcular el volumen de una esfera
function sphere_volume(radius)
    if radius <= 0 then
        error("El radio debe ser un número positivo")
    end
    local pi = math.pi
    local volume = (4 / 3) * pi * (radius ^ 3)
    return volume
end

-- Ejemplo de uso:
-- print(sphere_volume(5))