module Token where

data TokenType =
    LEFT_PAREN
    | RIGHT_PAREN
    | LEFT_BRACE
    | RIGHT_BRACE
    | COMMA
    | DOT
    | MINUS
    | PLUS
    | SEMICOLON
    | SLASH
    | STAR
    | BANG
    | BANG_EQUAL
    | EQUAL
    | EQUAL_EQUAL
    | GREATER
    | GREATER_EQUAL
    | LESS
    | LESS_EQUAL
-- Literals
    | IDENTIFIER
    | STRING
    | NUMBER
-- Keywords
    | AND
    | CLASS
    | ELSE
    | FALSE
    | FUN
    | FOR
    | IF
    | NIL
    | OR
    | PRINT
    | RETURN
    | SUPER
    | THIS
    | TRUE
    | VAR
    | WHILE
    | EOF

instance Show TokenType where
    show LEFT_PAREN = "("
    show RIGHT_PAREN = ")"
    show LEFT_BRACE = "{"
    show RIGHT_BRACE = "}"
    show COMMA = ","
    show DOT = "."
    show MINUS = "-"
    show PLUS = "+"
    show SEMICOLON = ";"
    show SLASH = "/"
    show STAR = "*"
    show BANG = "!"
    show BANG_EQUAL = "!="
    show EQUAL = "="
    show EQUAL_EQUAL = "=="
    show GREATER = ">"
    show GREATER_EQUAL = ">="
    show LESS = "<"
    show LESS_EQUAL = "<="
    show IDENTIFIER = "IDENTIFIER"
    show STRING = "STRING"
    show NUMBER = "NUMBER"
    show AND = "AND"
    show CLASS = "CLASS"
    show ELSE = "ELSE"
    show FALSE = "FALSE"
    show FUN = "FUN"
    show FOR = "FOR"
    show IF = "IF"
    show NIL = "NIL"
    show OR = "OR"
    show PRINT = "PRINT"
    show RETURN = "RETURN"
    show SUPER = "SUPER"
    show THIS = "THIS"
    show TRUE = "TRUE"
    show VAR = "VAR"
    show WHILE = "WHILE"
    show EOF = "EOF"

data Token = Token {
    tokenType :: TokenType,
    lexeme :: String,
    line :: Int
}

instance Show Token where 
    show  (Token t l n) = show t ++ " " ++ l ++ " " ++ show n