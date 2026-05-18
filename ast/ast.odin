package ast

import tk "../token/"

Node :: union {
  Statement,
  Expression,
}

Statement :: union {
  Let_Statement,
}

Let_Statement :: struct {
  token: tk.Token, // the tk.Token_Kind.LET
  name: ^Identifier,
  value: Expression,
}

Expression :: union {
  Identifier,
}

Identifier :: struct {
  token: tk.Token,
  value: string,
}

// program is a list of statements
Program :: struct {
  statements: []Statement
}

//
get_token_literal :: proc(p: ^Program) -> string {
  if len(p.statements) > 0 {
    return token_literal(p.statements[0])
  } else {
    return ""
  }
}
