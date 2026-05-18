package parser

import "core:testing"
import a "../ast"
import l "../lexer"

@(test)
test_let_statement :: proc(t: ^testing.T) {
  input = `
let x = 5;
let y = 10;
let foobar = 838383;
`

  l := l.init(input)
  init(&l)

  program := parse_program()

  if program == nil {
  }
}
