package lexer

import "core:fmt"
import "core:testing"
// import "core:fmt"
import tk "../token"

@(test)
test_next_token_simple :: proc(t: ^testing.T) {
  input := `=+(){},;`

  expected_results := []tk.Token{
    {.ASSIGNMENT, "="},
    {.ADDITION, "+"},
    {.LEFT_PARENTHESIS, "("},
    {.RIGHT_PARENTHESIS, ")"},
    {.LEFT_BRACE, "{"},
    {.RIGHT_BRACE, "}"},
    {.COMMA, ","},
    {.SEMICOLON, ";"},
    {.END_OF_FILE, ""},
  }

  l := init(input)

  for expected, i in expected_results {
   actual := get_token_and_advance(&l)
   expect_token(t, i, actual, expected)
  }
}

@(test)
test_next_token_monkey_lang :: proc(t: ^testing.T) {
  input := `let five = 5;
         let ten = 10;
         let add = fn(x,y) {
           x + y;
         };

         let result = add(five, ten);
         !-/*5;
         5 < 10 > 5;

         if (5 < 10) {
            return true;
         } else {
            return false;
         }

         10 == 10;
         10 != 9;
         `

  expected_results := []tk.Token{
    {.LET, "let"},
    {.IDENTIFIER, "five"},
    {.ASSIGNMENT, "="},
    {.INTEGER, "5"},
    {.SEMICOLON, ";"},
    {.LET, "let"},
    {.IDENTIFIER, "ten"},
    {.ASSIGNMENT, "="},
    {.INTEGER, "10"},
    {.SEMICOLON, ";"},
    {.LET, "let"},
    {.IDENTIFIER, "add"},
    {.ASSIGNMENT, "="},
    {.FUNCTION, "fn"},
    {.LEFT_PARENTHESIS, "("},
    {.IDENTIFIER, "x"},
    {.COMMA, ","},
    {.IDENTIFIER, "y"},
    {.RIGHT_PARENTHESIS, ")"},
    {.LEFT_BRACE, "{"},
    {.IDENTIFIER, "x"},
    {.ADDITION, "+"},
    {.IDENTIFIER, "y"},
    {.SEMICOLON, ";"},
    {.RIGHT_BRACE, "}"},
    {.SEMICOLON, ";"},
    {.LET, "let"},
    {.IDENTIFIER, "result"},
    {.ASSIGNMENT, "="},
    {.IDENTIFIER, "add"},
    {.LEFT_PARENTHESIS, "("},
    {.IDENTIFIER, "five"},
    {.COMMA, ","},
    {.IDENTIFIER, "ten"},
    {.RIGHT_PARENTHESIS, ")"},
    {.SEMICOLON, ";"},
    {.BANG, "!"},
    {.SUBTRACTION, "-"},
    {.SLASH, "/"},
    {.ASTERISK, "*"},
    {.INTEGER, "5"},
    {.SEMICOLON, ";"},
    {.INTEGER, "5"},
    {.LESS_THAN, "<"},
    {.INTEGER, "10"},
    {.GREATER_THAN, ">"},
    {.INTEGER, "5"},
    {.SEMICOLON, ";"},
    {.IF, "if"},
    {.LEFT_PARENTHESIS, "("},
    {.INTEGER, "5"},
    {.LESS_THAN, "<"},
    {.INTEGER, "10"},
    {.RIGHT_PARENTHESIS, ")"},
    {.LEFT_BRACE, "{"},
    {.RETURN, "return"},
    {.TRUE, "true"},
    {.SEMICOLON, ";"},
    {.RIGHT_BRACE, "}"},
    {.ELSE, "else"},
    {.LEFT_BRACE, "{"},
    {.RETURN, "return"},
    {.FALSE, "false"},
    {.SEMICOLON, ";"},
    {.RIGHT_BRACE, "}"},
    {.INTEGER, "10"},
    {.EQUALS, "=="},
    {.INTEGER, "10"},
    {.SEMICOLON, ";"},
    {.INTEGER, "10"},
    {.NOT_EQUALS, "!="},
    {.INTEGER, "9"},
    {.SEMICOLON, ";"},
    {.END_OF_FILE, ""},
  }

  l := init(input)

  for expected, i in expected_results {
   actual := get_token_and_advance(&l)
   expect_token(t, i, actual, expected)
  }
}

expect_token :: proc(t: ^testing.T, index: int, actual, expected: tk.Token) {
  testing.expectf(t, actual.type == expected.type, "token[%d] type mismatch: expected %v, got %v (actual literal=%q, expected literal=%q)", index, expected.type, actual.type, actual.literal, expected.literal)

  testing.expectf(t, actual.literal == expected.literal, "token[%d] literal mismatch: expected %q, got %q (actual type=%v, expected type=%v)", index, expected.literal, actual.literal, actual.type, expected.type)
}
