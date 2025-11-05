-- Ejemplo: Uso de funciones en Haskell

-- 1. Definir una funcion normal
cuadrado :: Int -> Int
cuadrado x = x * x

-- 2. Definir una funcion que recibe otra funcion
aplicarDosVeces :: (Int -> Int) -> Int -> Int
aplicarDosVeces f x = f (f x)

-- 3. Definir una funcion que devuelve otra funcion
sumarN :: Int -> (Int -> Int)
sumarN n = (\x -> x + n)

-- 4. Funcion principal (punto de entrada)
main :: IO ()
main = do
    putStrLn "Ejemplo de manejo de funciones en Haskell"

    -- Usar una funcion normal
    putStrLn ("El cuadrado de 4 es: " ++ show (cuadrado 4))

    -- Pasar una funcion como argumento
    putStrLn ("Aplicar dos veces la funcion cuadrado a 2: " ++ show (aplicarDosVeces cuadrado 2))

    -- Guardar una funcion en una variable
    let incrementar = sumarN 1
    putStrLn ("Aplicar la funcion 'incrementar' a 5: " ++ show (incrementar 5))

    -- Usar la misma funcion con otro valor
    let sumarDiez = sumarN 10
    putStrLn ("Aplicar la funcion 'sumarDiez' a 7: " ++ show (sumarDiez 7))
