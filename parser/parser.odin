package parser

import a "../ast/"
import tk "../token//"
import l "../lexer/"

Parser :: struct {
  lexer: ^l.Lexer,

  current_token: tk.Token,
  peek_token: tk.Token,
}

// create a Parser struct
init :: proc(lexer: ^l.Lexer) -> Parser {
  p := Parser{lexer=lexer}
  next_token(&p)
  next_token(&p)

  return p
}

// advance the current and peek tokens in the parser via the underlying lexer
next_token :: proc(p: ^Parser) {
  p.current_token = p.peek_token
  p.peek_token = l.get_token_and_advance(p.lexer)
}

parse_program :: proc(p: ^Parser) -> ^a.Program {
  return nil
}
