-- Haskell 函数定义演示
-- 展示各种函数定义方式

-- 基本函数定义
add :: Int -> Int -> Int
add x y = x + y

-- 带有 guard 的函数
absVal :: Int -> Int
absVal n
    | n < 0     = -n
    | otherwise = n

-- 使用 where 子句
calc :: Double -> Double -> Double
calc x y = result
  where
    result = (x + y) * 2

-- 局部函数绑定
main :: IO ()
main = do
    -- 基本函数调用
    putStrLn $ "add 3 5 = " ++ show (add 3 5)

    -- curried 函数 (偏应用)
    let add10 = add 10
    putStrLn $ "add10 5 = " ++ show (add10 5)

    -- 高阶函数
    let result = map (*2) [1, 2, 3, 4, 5]
    putStrLn $ "map (*2) [1,2,3,4,5] = " ++ show result

    -- filter
    let evens = filter even [1..10]
    putStrLn $ "filter even [1..10] = " ++ show evens

    -- fold
    let sumList = foldl (+) 0 [1..5]
    putStrLn $ "foldl (+) 0 [1..5] = " ++ show sumList

    -- lambda 表达式
    let result2 = map (\x -> x * x) [1, 2, 3]
    putStrLn $ "map (\\x -> x * x) [1,2,3] = " ++ show result2

    -- 函数组合
    let result3 = (negate . abs) (-5)
    putStrLn $ "(negate . abs) (-5) = " ++ show result3

    -- 使用 $ 避免括号
    putStrLn $ show $ negate $ abs $ -10

    putStrLn "函数定义演示完成!"
