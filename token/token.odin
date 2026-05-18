package token

Token :: struct {
  type: Token_Kind,
  literal: string
}

Token_Kind :: enum {
  ILLEGAL,
  END_OF_FILE,
  
  IDENTIFIER,
  INTEGER,
  
  // operators
  ASSIGNMENT,
  ADDITION,
  SUBTRACTION,
  BANG,
  ASTERISK,
  SLASH,
  LESS_THAN,
  GREATER_THAN,
  EQUALS,
  NOT_EQUALS,

  
  // delimiters
  COMMA,
  SEMICOLON,

  LEFT_PARENTHESIS, // (
  RIGHT_PARENTHESIS, // )
  LEFT_BRACE, // {
  RIGHT_BRACE, // }

  // keywords
  FUNCTION,
  LET,
  TRUE,
  FALSE,
  IF,
  ELSE,
  RETURN, 
}

lookup_identifier :: proc(ident: string) -> Token_Kind {
  switch ident {
  case "fn":
    return .FUNCTION
  case "let":
    return .LET
  case "true":
    return .TRUE
  case "false":
    return .FALSE
  case "if":
    return .IF
  case "else":
    return .ELSE
  case "return":
    return .RETURN
  case:
    return .IDENTIFIER
  }
}

