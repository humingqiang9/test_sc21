Function CalcularIVA(importe As Double, tasa_iva As Double) As Double
    ' Esta función calcula el monto de IVA basado en el importe y la tasa de IVA
    ' Parámetros:
    '   importe: El monto base sobre el cual se calcula el IVA
    '   tasa_iva: La tasa de IVA (por ejemplo, 0.19 para 19%)
    ' Retorna:
    '   El monto del IVA calculado
    
    CalcularIVA = importe * tasa_iva
End Function

Function CalcularTotalConIVA(importe As Double, tasa_iva As Double) As Double
    ' Esta función calcula el total incluyendo el IVA
    ' Parámetros:
    '   importe: El monto base sin IVA
    '   tasa_iva: La tasa de IVA (por ejemplo, 0.19 para 19%)
    ' Retorna:
    '   El monto total incluyendo el IVA
    
    Dim iva As Double
    iva = importe * tasa_iva
    CalcularTotalConIVA = importe + iva
End Function