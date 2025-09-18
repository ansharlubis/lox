module Scanner where

import Token (Token(..), TokenType(..))

scanToken :: Char -> Token
scanToken c = Token { tokenType = EOF, lexeme = [c], line = 1 }