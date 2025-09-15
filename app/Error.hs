module Error where

error :: Int -> String -> IO ()
error line message = report $ line "" message

report :: Int -> String -> String -> IO ()
report line w message = putStrLn $ "[line " ++ show line ++ "] Error" ++ w ++ ": " ++ message