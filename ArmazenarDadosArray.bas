Sub ArmazenarDadosEmArrayESalvar()
    ' Declaração de variáveis
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim caminhoArquivo As String
    Dim nomeArquivo As String
    
    ' Obter a última linha e coluna com dados na planilha ativa
    ultimaLinha = ActiveSheet.Cells(Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ActiveSheet.Cells(1, Columns.Count).End(xlToLeft).Column
    
    ' Redimensionar o array para armazenar os dados
    ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preencher o array com os dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = ActiveSheet.Cells(i, j).Value
        Next j
    Next i
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_" & Int(Rnd() * 10000) & "_" & Format(Now, "ddmmyyyy_hhmmss") & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salvar os dados do array em um arquivo de texto
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    For i = 1 To UBound(dadosArray, 1)
        Dim linha As String
        linha = ""
        For j = 1 To UBound(dadosArray, 2)
            If j = 1 Then
                linha = dadosArray(i, j)
            Else
                linha = linha & vbTab & dadosArray(i, j)
            End If
        Next j
        Print #fileNum, linha
    Next i
    Close #fileNum
    
    ' Mostrar mensagem de confirmação
    MsgBox "Dados salvos com sucesso no arquivo: " & nomeArquivo
End Sub

Sub ExemploPreenchimentoDados()
    ' Esta sub é apenas para demonstração - preenche a planilha com dados de exemplo
    Dim i As Long, j As Long
    
    ' Preencher células com dados de exemplo
    For i = 1 To 10
        For j = 1 To 5
            ActiveSheet.Cells(i, j).Value = "Dado_" & i & "_" & j
        Next j
    Next i
    
    MsgBox "Dados de exemplo preenchidos na planilha!"
End Sub