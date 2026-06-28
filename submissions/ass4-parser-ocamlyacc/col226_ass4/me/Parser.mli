type token =
  | EOF
  | GreaterToken
  | LesserToken
  | NotEqualToken
  | ConditionalToken
  | EndClauseToken
  | CutToken
  | CombineToken
  | LeftBracToken
  | RightParToken
  | LeftParToken
  | CommaToken
  | MinusToken
  | PlusToken
  | EqualToken
  | RightBracToken
  | DivToken
  | MultiToken
  | VariableToken of (string)
  | ConstantToken of (string)
  | IntegerToken of (int)

val program :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Ast.program
val goal :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Ast.goal
