module Main where

import System.Environment (getArgs)
import Scanner (scanToken)

run :: String -> IO ()
run = mapM_ (print . scanToken)

runFile :: String -> IO ()
runFile fileName = do
    bytes <- readFile fileName
    run bytes

runPrompt :: IO ()
runPrompt = putStrLn "Running in interactive prompt mode"

main :: IO ()
main = do
    args <- getArgs
    case args of
        [] -> runPrompt
        [fileName] -> runFile fileName
        _ -> putStrLn "Too many arguments provided"
