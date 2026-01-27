-- 计算列表长度的递归函数
listLength :: [a] -> Int
listLength [] = 0
listLength (_:xs) = 1 + listLength xs

-- 测试示例
main :: IO ()
main = do
    let testList = [1, 2, 3, 4, 5]
    putStrLn $ "列表 " ++ show testList ++ " 的长度是: " ++ show (listLength testList)
    
    -- 更多测试
    putStrLn $ "空列表长度: " ++ show (listLength [])
    putStrLn $ "单元素列表长度: " ++ show (listLength [42])
    putStrLn $ "字符串长度: " ++ show (listLength "Hello")
