package lexer

import "core:fmt"
import u "core:unicode"
import tk "../token"

Lexer :: struct {
  input: string,
  position: int, //current position in input (points to current char)
  read_position: int, // current reading position in input (next after current char) we can use this to peek further
  current_char: rune,
}

init :: proc(input: string) -> Lexer {
  l := Lexer{input=input}
  read_char_then_advance(&l) 

  return l
}

// sets the current char and advances positions
read_char_then_advance :: proc(l: ^Lexer) {
  if l.read_position >= len(l.input) {
    l.current_char = 0 // NULL char this means either haven't started yet or end of file
  } else {
    l.current_char = rune(l.input[l.read_position]) // set current_char to next char
  }

  l.position = l.read_position
  l.read_position += 1
}

// gets the next char to current char without advancing positions
peek_char :: proc(l: ^Lexer) -> rune {
  if l.read_position >= len(l.input) {
    return 0
  } else {
    return rune(l.input[l.read_position])
  }
}

//based on current char get its token then advance
get_token_and_advance :: proc(l: ^Lexer) -> tk.Token {
  tok: tk.Token
  skip_whitespace(l)

  switch l.current_char {
  case '=':
    if peek_char(l) == '='{
      starting_position := l.position
      read_char_then_advance(l)
      tok = tk.Token{.EQUALS, l.input[starting_position:l.read_position]}
    } else {
      tok = tk.Token{.ASSIGNMENT, l.input[l.position:l.read_position]}
    }
  case '+':
    tok = tk.Token{.ADDITION, l.input[l.position:l.read_position]}
  case '-':
    tok = tk.Token{.SUBTRACTION, l.input[l.position:l.read_position]}
  case '!':
    if peek_char(l) == '='{
      starting_position := l.position
      read_char_then_advance(l)
      tok = tk.Token{.NOT_EQUALS, l.input[starting_position:l.read_position]} 
    } else {
      tok = tk.Token{.BANG, l.input[l.position:l.read_position]}
    }
  case '/':
    tok = tk.Token{.SLASH, l.input[l.position:l.read_position]}
  case '*':
    tok = tk.Token{.ASTERISK, l.input[l.position:l.read_position]}
  case '<':
    tok = tk.Token{.LESS_THAN, l.input[l.position:l.read_position]}
  case '>':
    tok = tk.Token{.GREATER_THAN, l.input[l.position:l.read_position]}
  case '(':
    tok = tk.Token{.LEFT_PARENTHESIS, l.input[l.position:l.read_position]}
  case ')':
    tok = tk.Token{.RIGHT_PARENTHESIS, l.input[l.position:l.read_position]}
  case '{':
    tok = tk.Token{.LEFT_BRACE, l.input[l.position:l.read_position]}
  case '}':
    tok = tk.Token{.RIGHT_BRACE, l.input[l.position:l.read_position]}
  case ',':
      tok = tk.Token{.COMMA, l.input[l.position:l.read_position]}
  case ';':
      tok = tk.Token{.SEMICOLON, l.input[l.position:l.read_position]}
  case 0:
    tok = tk.Token{.END_OF_FILE, ""}
  case:
    if is_valid_char_for_identifier(l.current_char) {
      tok.literal = read_identifier(l)
      tok.type = tk.lookup_identifier(tok.literal)
      return tok
    } else if u.is_number(l.current_char) {
      tok.type = .INTEGER
      tok.literal = read_number(l)
      return tok
    } else {
      tok = tk.Token{.ILLEGAL, l.input[l.position:l.read_position]}
    }
  }

  read_char_then_advance(l)
  return tok
}

// ignores whitespace and advances the lexer
skip_whitespace :: proc(l:^Lexer) {
  for u.is_white_space(l.current_char) {
    read_char_then_advance(l)
  }
}

// reads an identifier and advances lexer positions until a non-letter character is forund
read_identifier :: proc(l: ^Lexer) -> string {
  starting_position := l.position

  for is_valid_char_for_identifier(l.current_char) {
    read_char_then_advance(l)
  }

  return l.input[starting_position:l.position]
}

// gives true if the rune can be a part of an identifier
is_valid_char_for_identifier :: proc(char: rune) -> bool {
  return 'a' <= char && char <= 'z' || 'A' <= char && char <= 'Z' || char == '_'
  // return u.is_letter(char) || char == '_'
}

// reads a number and advances lexer position until non-number is found
read_number :: proc(l: ^Lexer) -> string {
  starting_position := l.position

  for u.is_number(l.current_char) {
    read_char_then_advance(l)
  }

  return l.input[starting_position:l.position]
}
