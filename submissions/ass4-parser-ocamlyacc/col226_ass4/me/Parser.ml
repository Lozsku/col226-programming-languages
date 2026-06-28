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

open Parsing;;
let _ = parse_error;;
# 3 "Parser.mly"
    open Ast;;
# 29 "Parser.ml"
let yytransl_const = [|
    0 (* EOF *);
  257 (* GreaterToken *);
  258 (* LesserToken *);
  259 (* NotEqualToken *);
  260 (* ConditionalToken *);
  261 (* EndClauseToken *);
  262 (* CutToken *);
  263 (* CombineToken *);
  264 (* LeftBracToken *);
  265 (* RightParToken *);
  266 (* LeftParToken *);
  267 (* CommaToken *);
  268 (* MinusToken *);
  269 (* PlusToken *);
  270 (* EqualToken *);
  271 (* RightBracToken *);
  272 (* DivToken *);
  273 (* MultiToken *);
    0|]

let yytransl_block = [|
  274 (* VariableToken *);
  275 (* ConstantToken *);
  276 (* IntegerToken *);
    0|]

let yylhs = "\255\255\
\001\000\001\000\003\000\003\000\004\000\004\000\006\000\006\000\
\005\000\005\000\005\000\005\000\005\000\005\000\005\000\007\000\
\007\000\008\000\008\000\008\000\008\000\008\000\008\000\008\000\
\008\000\008\000\008\000\009\000\009\000\010\000\010\000\010\000\
\002\000\000\000\000\000"

let yylen = "\002\000\
\001\000\001\000\001\000\002\000\002\000\004\000\001\000\003\000\
\001\000\001\000\004\000\003\000\003\000\003\000\003\000\001\000\
\003\000\003\000\001\000\001\000\001\000\004\000\003\000\003\000\
\003\000\003\000\001\000\002\000\003\000\001\000\003\000\003\000\
\002\000\002\000\002\000"

let yydefred = "\000\000\
\000\000\000\000\000\000\001\000\009\000\000\000\000\000\019\000\
\000\000\021\000\034\000\002\000\000\000\000\000\000\000\027\000\
\035\000\000\000\000\000\028\000\000\000\000\000\000\000\000\000\
\000\000\004\000\000\000\005\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\033\000\000\000\000\000\
\000\000\029\000\018\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\026\000\000\000\008\000\000\000\
\000\000\031\000\000\000\000\000\006\000\022\000\017\000"

let yydgoto = "\003\000\
\011\000\017\000\012\000\013\000\018\000\019\000\044\000\015\000\
\016\000\023\000"

let yysindex = "\134\000\
\001\000\113\255\000\000\000\000\000\000\119\255\132\255\000\000\
\246\254\000\000\000\000\000\000\113\255\181\255\079\255\000\000\
\000\000\254\254\006\255\000\000\008\255\142\255\009\255\148\255\
\132\255\000\000\113\255\000\000\132\255\132\255\132\255\132\255\
\132\255\132\255\132\255\132\255\113\255\000\000\132\255\132\255\
\132\255\000\000\000\000\025\255\167\255\038\255\131\255\131\255\
\131\255\171\255\129\255\131\255\000\000\029\255\000\000\046\255\
\131\255\000\000\000\000\132\255\000\000\000\000\000\000"

let yyrindex = "\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\003\255\000\000\000\000\000\000\047\000\000\000\000\000\000\000\
\000\000\057\255\000\000\000\000\037\255\049\255\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\063\255\000\000\158\255\162\255\
\166\255\096\255\111\255\170\255\000\000\056\255\000\000\000\000\
\051\255\000\000\073\255\000\000\000\000\000\000\000\000"

let yygindex = "\000\000\
\000\000\000\000\066\000\000\000\009\000\242\255\229\255\252\255\
\000\000\042\000"

let yytablesize = 277
let yytable = "\025\000\
\004\000\022\000\024\000\020\000\020\000\020\000\010\000\010\000\
\037\000\014\000\038\000\056\000\046\000\010\000\020\000\020\000\
\020\000\039\000\020\000\020\000\045\000\014\000\055\000\042\000\
\047\000\048\000\049\000\050\000\051\000\052\000\053\000\054\000\
\063\000\059\000\045\000\057\000\022\000\020\000\020\000\020\000\
\020\000\020\000\061\000\020\000\035\000\020\000\003\000\020\000\
\020\000\020\000\020\000\020\000\020\000\020\000\062\000\045\000\
\025\000\025\000\025\000\025\000\025\000\007\000\025\000\030\000\
\025\000\032\000\025\000\025\000\025\000\025\000\025\000\016\000\
\025\000\022\000\022\000\022\000\011\000\011\000\026\000\029\000\
\030\000\031\000\058\000\011\000\022\000\022\000\022\000\000\000\
\022\000\022\000\032\000\033\000\034\000\000\000\035\000\036\000\
\024\000\024\000\024\000\024\000\024\000\000\000\024\000\000\000\
\024\000\000\000\024\000\024\000\024\000\024\000\024\000\023\000\
\023\000\023\000\023\000\023\000\000\000\023\000\005\000\023\000\
\006\000\023\000\007\000\023\000\023\000\023\000\006\000\000\000\
\007\000\000\000\008\000\009\000\010\000\020\000\001\000\002\000\
\008\000\021\000\010\000\006\000\032\000\007\000\032\000\033\000\
\035\000\036\000\035\000\036\000\040\000\008\000\021\000\010\000\
\041\000\032\000\033\000\000\000\043\000\035\000\036\000\032\000\
\033\000\015\000\015\000\035\000\036\000\014\000\014\000\000\000\
\015\000\013\000\013\000\000\000\014\000\012\000\012\000\000\000\
\013\000\060\000\032\000\033\000\012\000\000\000\035\000\036\000\
\027\000\028\000\035\000\036\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\005\000\000\000\
\006\000\000\000\007\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\008\000\009\000\010\000"

let yycheck = "\010\001\
\000\000\006\000\007\000\001\001\002\001\003\001\004\001\005\001\
\011\001\001\000\005\001\039\000\027\000\011\001\012\001\013\001\
\014\001\010\001\016\001\017\001\025\000\013\000\037\000\015\001\
\029\000\030\000\031\000\032\000\033\000\034\000\035\000\036\000\
\060\000\009\001\039\000\040\000\041\000\001\001\002\001\003\001\
\004\001\005\001\005\001\007\001\016\001\009\001\000\000\011\001\
\012\001\013\001\014\001\015\001\016\001\017\001\009\001\060\000\
\001\001\002\001\003\001\004\001\005\001\005\001\007\001\015\001\
\009\001\015\001\011\001\012\001\013\001\014\001\015\001\009\001\
\017\001\001\001\002\001\003\001\004\001\005\001\013\000\001\001\
\002\001\003\001\041\000\011\001\012\001\013\001\014\001\255\255\
\016\001\017\001\012\001\013\001\014\001\255\255\016\001\017\001\
\001\001\002\001\003\001\004\001\005\001\255\255\007\001\255\255\
\009\001\255\255\011\001\012\001\013\001\014\001\015\001\001\001\
\002\001\003\001\004\001\005\001\255\255\007\001\006\001\009\001\
\008\001\011\001\010\001\013\001\014\001\015\001\008\001\255\255\
\010\001\255\255\018\001\019\001\020\001\015\001\001\000\002\000\
\018\001\019\001\020\001\008\001\012\001\010\001\012\001\013\001\
\016\001\017\001\016\001\017\001\007\001\018\001\019\001\020\001\
\011\001\012\001\013\001\255\255\009\001\016\001\017\001\012\001\
\013\001\004\001\005\001\016\001\017\001\004\001\005\001\255\255\
\011\001\004\001\005\001\255\255\011\001\004\001\005\001\255\255\
\011\001\011\001\012\001\013\001\011\001\255\255\016\001\017\001\
\004\001\005\001\016\001\017\001\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\006\001\255\255\
\008\001\255\255\010\001\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\018\001\019\001\020\001"

let yynames_const = "\
  EOF\000\
  GreaterToken\000\
  LesserToken\000\
  NotEqualToken\000\
  ConditionalToken\000\
  EndClauseToken\000\
  CutToken\000\
  CombineToken\000\
  LeftBracToken\000\
  RightParToken\000\
  LeftParToken\000\
  CommaToken\000\
  MinusToken\000\
  PlusToken\000\
  EqualToken\000\
  RightBracToken\000\
  DivToken\000\
  MultiToken\000\
  "

let yynames_block = "\
  VariableToken\000\
  ConstantToken\000\
  IntegerToken\000\
  "

let yyact = [|
  (fun _ -> failwith "parser")
; (fun __caml_parser_env ->
    Obj.repr(
# 57 "Parser.mly"
        ([])
# 217 "Parser.ml"
               : Ast.program))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'list_of_clauses) in
    Obj.repr(
# 59 "Parser.mly"
        (_1)
# 224 "Parser.ml"
               : Ast.program))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'clause) in
    Obj.repr(
# 64 "Parser.mly"
        ([_1])
# 231 "Parser.ml"
               : 'list_of_clauses))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : 'clause) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : 'list_of_clauses) in
    Obj.repr(
# 66 "Parser.mly"
        ((_1)::_2)
# 239 "Parser.ml"
               : 'list_of_clauses))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : 'atomic_formula) in
    Obj.repr(
# 71 "Parser.mly"
        (F(H(_1)))
# 246 "Parser.ml"
               : 'clause))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : 'atomic_formula) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'atomic_formulas) in
    Obj.repr(
# 73 "Parser.mly"
        (R(H(_1), B(_3)))
# 254 "Parser.ml"
               : 'clause))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'atomic_formula) in
    Obj.repr(
# 79 "Parser.mly"
        ([_1])
# 261 "Parser.ml"
               : 'atomic_formulas))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'atomic_formula) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'atomic_formulas) in
    Obj.repr(
# 82 "Parser.mly"
        ((_1)::_3)
# 269 "Parser.ml"
               : 'atomic_formulas))
; (fun __caml_parser_env ->
    Obj.repr(
# 89 "Parser.mly"
    (A("breaking_searchcut", []))
# 275 "Parser.ml"
               : 'atomic_formula))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 91 "Parser.mly"
    (A(_1, []))
# 282 "Parser.ml"
               : 'atomic_formula))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'list_of_terms) in
    Obj.repr(
# 93 "Parser.mly"
    (A(_1, _3))
# 290 "Parser.ml"
               : 'atomic_formula))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'term) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'term) in
    Obj.repr(
# 95 "Parser.mly"
    (A("EQUALITY", [_1; _3]))
# 298 "Parser.ml"
               : 'atomic_formula))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'term) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'term) in
    Obj.repr(
# 97 "Parser.mly"
    (A("NOTEQUALITY", [_1; _3]))
# 306 "Parser.ml"
               : 'atomic_formula))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'term) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'term) in
    Obj.repr(
# 99 "Parser.mly"
    (A("LESSERTHAN", [_1; _3]))
# 314 "Parser.ml"
               : 'atomic_formula))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'term) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'term) in
    Obj.repr(
# 101 "Parser.mly"
    (A("GREATERTHAN", [_1; _3]))
# 322 "Parser.ml"
               : 'atomic_formula))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'term) in
    Obj.repr(
# 107 "Parser.mly"
        ([_1])
# 329 "Parser.ml"
               : 'list_of_terms))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'term) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'list_of_terms) in
    Obj.repr(
# 109 "Parser.mly"
        ((_1)::_3)
# 337 "Parser.ml"
               : 'list_of_terms))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : 'term) in
    Obj.repr(
# 114 "Parser.mly"
    (_2)
# 344 "Parser.ml"
               : 'term))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 116 "Parser.mly"
    (V(_1))
# 351 "Parser.ml"
               : 'term))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 118 "Parser.mly"
    (Node(_1, []))
# 358 "Parser.ml"
               : 'term))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : int) in
    Obj.repr(
# 120 "Parser.mly"
    (Num(_1))
# 365 "Parser.ml"
               : 'term))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'list_of_terms) in
    Obj.repr(
# 122 "Parser.mly"
    (Node(_1, _3))
# 373 "Parser.ml"
               : 'term))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'term) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'term) in
    Obj.repr(
# 124 "Parser.mly"
    (Node("ADD", [_1; _3]))
# 381 "Parser.ml"
               : 'term))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'term) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'term) in
    Obj.repr(
# 126 "Parser.mly"
    (Node("SUB", [_1; _3]))
# 389 "Parser.ml"
               : 'term))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'term) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'term) in
    Obj.repr(
# 128 "Parser.mly"
    (Node("MUL", [_1; _3]))
# 397 "Parser.ml"
               : 'term))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'term) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'term) in
    Obj.repr(
# 130 "Parser.mly"
    (Node("DIV", [_1; _3]))
# 405 "Parser.ml"
               : 'term))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'list) in
    Obj.repr(
# 132 "Parser.mly"
    (_1)
# 412 "Parser.ml"
               : 'term))
; (fun __caml_parser_env ->
    Obj.repr(
# 138 "Parser.mly"
    (Node("_empty_list", []))
# 418 "Parser.ml"
               : 'list))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : 'inner_list) in
    Obj.repr(
# 140 "Parser.mly"
    (_2)
# 425 "Parser.ml"
               : 'list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'term) in
    Obj.repr(
# 145 "Parser.mly"
    (Node("_list", [_1; Node("_empty_list", [])]))
# 432 "Parser.ml"
               : 'inner_list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'term) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'inner_list) in
    Obj.repr(
# 147 "Parser.mly"
    (Node("_list", [_1; _3]))
# 440 "Parser.ml"
               : 'inner_list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'term) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'term) in
    Obj.repr(
# 149 "Parser.mly"
    (Node("_list", [_1; _3]))
# 448 "Parser.ml"
               : 'inner_list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : 'atomic_formulas) in
    Obj.repr(
# 155 "Parser.mly"
        (G(_1))
# 455 "Parser.ml"
               : Ast.goal))
(* Entry program *)
; (fun __caml_parser_env -> raise (Parsing.YYexit (Parsing.peek_val __caml_parser_env 0)))
(* Entry goal *)
; (fun __caml_parser_env -> raise (Parsing.YYexit (Parsing.peek_val __caml_parser_env 0)))
|]
let yytables =
  { Parsing.actions=yyact;
    Parsing.transl_const=yytransl_const;
    Parsing.transl_block=yytransl_block;
    Parsing.lhs=yylhs;
    Parsing.len=yylen;
    Parsing.defred=yydefred;
    Parsing.dgoto=yydgoto;
    Parsing.sindex=yysindex;
    Parsing.rindex=yyrindex;
    Parsing.gindex=yygindex;
    Parsing.tablesize=yytablesize;
    Parsing.table=yytable;
    Parsing.check=yycheck;
    Parsing.error_function=parse_error;
    Parsing.names_const=yynames_const;
    Parsing.names_block=yynames_block }
let program (lexfun : Lexing.lexbuf -> token) (lexbuf : Lexing.lexbuf) =
   (Parsing.yyparse yytables 1 lexfun lexbuf : Ast.program)
let goal (lexfun : Lexing.lexbuf -> token) (lexbuf : Lexing.lexbuf) =
   (Parsing.yyparse yytables 2 lexfun lexbuf : Ast.goal)
