import System.Random
import Data.List

-- Función de orden superior que aplica una función a una lista y la guarda en un archivo con nombre aleatorio
applyAndSaveRandom :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandom func xs = do
    let result = map func xs
    randomName <- generateRandomName
    writeFile randomName (show result)
    putStrLn $ "Lista procesada guardada en: " + randomName

-- Genera un nombre de archivo aleatorio
generateRandomName :: IO String
generateRandomName = do
    randomPart <- randomIO :: IO Int
    return $ "output_" ++ show randomPart ++ ".txt"

-- Ejemplo de uso
main :: IO ()
main = do
    let numbers = [1, 2, 3, 4, 5]
    let square = (^2)
    applyAndSaveRandom square numbers