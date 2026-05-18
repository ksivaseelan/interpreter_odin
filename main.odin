package main

import "core:fmt"
import "./token/"
import "./lexer/"
import "./repl/"
import "core:os"

main :: proc() {
  fmt.println("Monkey REPL")
  fmt.println("Type in commands")
  repl.start(os.to_stream(os.stdin), os.to_stream(os.stdout))
}
