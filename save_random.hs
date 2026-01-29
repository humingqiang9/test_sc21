import System.Random (newStdGen, randomRs)
import System.IO (hPutStr, stdout, hFlush)
import System.IO.Error (catchIOError)
import Data.List (intercalate)

-- Gera um nome aleatório de arquivo usando caracteres alfanuméricos
gerarNomeAleatorio :: IO String
gerarNomeAleatorio = do
    gen <- newStdGen
    -- Gera uma string aleatória de 16 caracteres alfanuméricos
    let randomChars = take 16 $ randomRs ('a', 'z') gen
    let randomNums = take 16 $ randomRs ('0', '9') gen
    -- Intercala letras e números para criar o nome
    let nome = intercalate "" $ zipWith (\c n -> [c, n]) randomChars randomNums
    return $ "arquivo_" ++ nome ++ ".txt"

-- Lê entrada do usuário e salva em arquivo com nome aleatório
main :: IO ()
main = do
    putStr "Digite o que você quer salvar: "
    hFlush stdout
    conteudo <- getLine
    
    nomeArquivo <- gerarNomeAleatorio
    putStrLn $ "\nSalvando em: " ++ nomeArquivo
    
    -- Tenta escrever no arquivo
    result <- catchIOError
        (do
            writeFile nomeArquivo conteudo
            putStrLn "Arquivo salvo com sucesso!"
        )
        (\e -> do
            putStrLn $ "Erro ao salvar arquivo: " ++ show e
            return ()
        )
    
    return ()
