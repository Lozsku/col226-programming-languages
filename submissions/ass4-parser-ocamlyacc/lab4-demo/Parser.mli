type token =
  | Semi_colon_T
  | Comma_T
  | Semicolon_T
  | Sub_T
  | Times_T
  | GRT
  | Division_T
  | Dot_T
  | Sqr_brct_right_T
  | NEQ
  | Cut_T
  | Pls_T
  | Round_brct_left_T
  | EOF
  | Round_brct_right_T
  | LST
  | EQ_T
  | Com_T
  | Sqr_brct_left_T
  | Vrbls_token of (string)
  | Cons_token of (string)
  | Int_token of (int)

val prolog_start :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Syntax_tree.program
val prolog_end :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Syntax_tree.goal
