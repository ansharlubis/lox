module Main where

import System.Environment (getArgs)

processFile :: String -> String
processFile fileName = "Processing file: " ++ fileName

processArgs :: [String] -> String
processArgs args
    | null args = "No arguments provided"
    | length args == 1 = processFile $ head args
    | length args > 1 = "Too many arguments provided"
    | otherwise = "This shouldn't happen"


main :: IO ()
main = do
    args <- getArgs
    putStrLn $ processArgs args
