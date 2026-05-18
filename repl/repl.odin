package repl

import "core:fmt"
import "core:io"
import b "core:bufio"
import l "../lexer/"

PROMPT :: ">> "

start :: proc(reader: io.Reader, writer: io.Writer) {
  // init the scanner
  scanner: b.Scanner
  b.scanner_init(&scanner, reader)
  defer b.scanner_destroy(&scanner)

  for {
    fmt.print(PROMPT)
    // advances the scanner
    if !b.scan(&scanner) {
      return
    }
    // gets the most recent token from scan()
    line := b.scanner_text(&scanner)
    
    // pass line to lexer
    lexer := l.init(line)
    
    // print all tokens until END_OF_FILE
    for tok := l.get_token(&lexer); tok.type != .END_OF_FILE; tok = l.get_token(&lexer) {
      fmt.printf("%+v\n", tok)
    }
  }
}
