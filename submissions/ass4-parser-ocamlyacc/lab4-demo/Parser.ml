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

open Parsing;;
let _ = parse_error;;
# 2 "Parser.mly"
    open Syntax_tree;;
# 30 "Parser.ml"
let yytransl_const = [|
  257 (* Semi_colon_T *);
  258 (* Comma_T *);
  259 (* Semicolon_T *);
  260 (* Sub_T *);
  261 (* Times_T *);
  262 (* GRT *);
  263 (* Division_T *);
  264 (* Dot_T *);
  265 (* Sqr_brct_right_T *);
  266 (* NEQ *);
  267 (* Cut_T *);
  268 (* Pls_T *);
  269 (* Round_brct_left_T *);
    0 (* EOF *);
  270 (* Round_brct_right_T *);
  271 (* LST *);
  272 (* EQ_T *);
  273 (* Com_T *);
  274 (* Sqr_brct_left_T *);
    0|]

let yytransl_block = [|
  275 (* Vrbls_token *);
  276 (* Cons_token *);
  277 (* Int_token *);
    0|]

let yylhs = "\255\255\
\001\000\001\000\004\000\004\000\007\000\007\000\007\000\007\000\
\007\000\007\000\007\000\007\000\007\000\007\000\009\000\009\000\
\003\000\003\000\005\000\005\000\005\000\005\000\005\000\005\000\
\005\000\006\000\006\000\006\000\010\000\010\000\010\000\008\000\
\008\000\002\000\000\000\000\000"

let yylen = "\002\000\
\001\000\001\000\002\000\004\000\003\000\001\000\001\000\001\000\
\004\000\003\000\003\000\003\000\003\000\001\000\002\000\003\000\
\001\000\002\000\001\000\001\000\004\000\003\000\003\000\003\000\
\003\000\001\000\003\000\003\000\001\000\003\000\003\000\001\000\
\003\000\002\000\002\000\002\000"

let yydefred = "\000\000\
\000\000\000\000\000\000\019\000\000\000\001\000\000\000\006\000\
\000\000\008\000\035\000\002\000\000\000\000\000\000\000\014\000\
\036\000\000\000\000\000\000\000\000\000\015\000\000\000\000\000\
\000\000\018\000\000\000\003\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\034\000\000\000\
\005\000\000\000\000\000\016\000\000\000\000\000\000\000\011\000\
\012\000\000\000\013\000\000\000\010\000\000\000\000\000\027\000\
\028\000\000\000\030\000\000\000\000\000\000\000\004\000\009\000\
\033\000"

let yydgoto = "\003\000\
\011\000\017\000\012\000\013\000\018\000\019\000\015\000\046\000\
\016\000\024\000"

let yysindex = "\068\000\
\001\000\091\255\000\000\000\000\107\255\000\000\080\255\000\000\
\000\255\000\000\000\000\000\000\091\255\014\255\075\255\000\000\
\000\000\094\255\008\255\006\255\101\255\000\000\071\255\025\255\
\107\255\000\000\091\255\000\000\107\255\107\255\107\255\107\255\
\107\255\107\255\107\255\107\255\091\255\091\255\000\000\107\255\
\000\000\107\255\107\255\000\000\112\255\009\255\028\255\000\000\
\000\000\125\255\000\000\125\255\000\000\125\255\125\255\000\000\
\000\000\035\255\000\000\125\255\107\255\000\000\000\000\000\000\
\000\000"

let yyrindex = "\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\002\255\000\000\000\000\000\000\051\000\000\000\000\000\000\000\
\000\000\057\255\000\000\038\255\000\000\000\000\058\255\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\060\255\000\000\000\000\000\000\
\000\000\132\255\000\000\140\255\000\000\143\255\151\255\000\000\
\000\000\000\000\000\000\068\255\000\000\056\255\000\000\000\000\
\000\000"

let yygindex = "\000\000\
\000\000\000\000\073\000\000\000\020\000\057\000\251\255\227\255\
\000\000\050\000"

let yytablesize = 278
let yytable = "\021\000\
\006\000\023\000\020\000\020\000\020\000\007\000\007\000\007\000\
\007\000\020\000\058\000\007\000\025\000\007\000\027\000\039\000\
\007\000\007\000\040\000\045\000\014\000\028\000\062\000\048\000\
\049\000\050\000\051\000\052\000\053\000\054\000\055\000\065\000\
\014\000\044\000\045\000\063\000\023\000\060\000\007\000\007\000\
\007\000\007\000\007\000\007\000\007\000\007\000\007\000\007\000\
\064\000\007\000\017\000\007\000\007\000\007\000\007\000\045\000\
\021\000\021\000\021\000\009\000\009\000\009\000\009\000\021\000\
\026\000\009\000\029\000\009\000\001\000\002\000\009\000\009\000\
\042\000\032\000\029\000\030\000\031\000\032\000\029\000\030\000\
\031\000\032\000\034\000\047\000\033\000\026\000\034\000\043\000\
\022\000\035\000\036\000\059\000\005\000\056\000\057\000\037\000\
\038\000\007\000\008\000\020\000\010\000\004\000\000\000\005\000\
\029\000\030\000\000\000\032\000\007\000\008\000\009\000\010\000\
\034\000\061\000\041\000\029\000\030\000\000\000\032\000\005\000\
\000\000\000\000\000\000\034\000\007\000\008\000\020\000\010\000\
\029\000\030\000\000\000\032\000\025\000\025\000\025\000\000\000\
\034\000\000\000\000\000\025\000\023\000\023\000\023\000\024\000\
\024\000\024\000\000\000\023\000\000\000\000\000\024\000\022\000\
\022\000\022\000\000\000\000\000\000\000\000\000\022\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\004\000\000\000\005\000\000\000\000\000\
\000\000\000\000\007\000\008\000\009\000\010\000"

let yycheck = "\005\000\
\000\000\007\000\001\001\002\001\003\001\004\001\005\001\006\001\
\007\001\008\001\040\000\010\001\013\001\012\001\001\001\008\001\
\015\001\016\001\013\001\025\000\001\000\008\001\014\001\029\000\
\030\000\031\000\032\000\033\000\034\000\035\000\036\000\061\000\
\013\000\009\001\040\000\008\001\042\000\043\000\001\001\002\001\
\003\001\004\001\005\001\006\001\007\001\008\001\009\001\010\001\
\014\001\012\001\000\000\014\001\015\001\016\001\017\001\061\000\
\001\001\002\001\003\001\004\001\005\001\006\001\007\001\008\001\
\008\001\010\001\009\001\012\001\001\000\002\000\015\001\016\001\
\002\001\014\001\004\001\005\001\009\001\007\001\004\001\005\001\
\006\001\007\001\012\001\027\000\010\001\013\000\012\001\017\001\
\009\001\015\001\016\001\042\000\013\001\037\000\038\000\002\001\
\003\001\018\001\019\001\020\001\021\001\011\001\255\255\013\001\
\004\001\005\001\255\255\007\001\018\001\019\001\020\001\021\001\
\012\001\002\001\014\001\004\001\005\001\255\255\007\001\013\001\
\255\255\255\255\255\255\012\001\018\001\019\001\020\001\021\001\
\004\001\005\001\255\255\007\001\001\001\002\001\003\001\255\255\
\012\001\255\255\255\255\008\001\001\001\002\001\003\001\001\001\
\002\001\003\001\255\255\008\001\255\255\255\255\008\001\001\001\
\002\001\003\001\255\255\255\255\255\255\255\255\008\001\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\255\
\255\255\255\255\255\255\011\001\255\255\013\001\255\255\255\255\
\255\255\255\255\018\001\019\001\020\001\021\001"

let yynames_const = "\
  Semi_colon_T\000\
  Comma_T\000\
  Semicolon_T\000\
  Sub_T\000\
  Times_T\000\
  GRT\000\
  Division_T\000\
  Dot_T\000\
  Sqr_brct_right_T\000\
  NEQ\000\
  Cut_T\000\
  Pls_T\000\
  Round_brct_left_T\000\
  EOF\000\
  Round_brct_right_T\000\
  LST\000\
  EQ_T\000\
  Com_T\000\
  Sqr_brct_left_T\000\
  "

let yynames_block = "\
  Vrbls_token\000\
  Cons_token\000\
  Int_token\000\
  "

let yyact = [|
  (fun _ -> failwith "parser")
; (fun __caml_parser_env ->
    Obj.repr(
# 21 "Parser.mly"
          ([])
# 223 "Parser.ml"
               : Syntax_tree.program))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_claus) in
    Obj.repr(
# 22 "Parser.mly"
                   (_1)
# 230 "Parser.ml"
               : Syntax_tree.program))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : 'prolog_eqns) in
    Obj.repr(
# 25 "Parser.mly"
                        (F(H(_1)))
# 237 "Parser.ml"
               : 'prolog_section))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : 'prolog_eqns) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'prolog_elmnts) in
    Obj.repr(
# 26 "Parser.mly"
                                                   (R(H(_1), B(_3)))
# 245 "Parser.ml"
               : 'prolog_section))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : 'prolog_x) in
    Obj.repr(
# 32 "Parser.mly"
                                                  (_2)
# 252 "Parser.ml"
               : 'prolog_x))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 33 "Parser.mly"
                (V(_1))
# 259 "Parser.ml"
               : 'prolog_x))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 34 "Parser.mly"
                (Node(_1, []))
# 266 "Parser.ml"
               : 'prolog_x))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : int) in
    Obj.repr(
# 35 "Parser.mly"
              (Num(_1))
# 273 "Parser.ml"
               : 'prolog_x))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'prolog_trms) in
    Obj.repr(
# 36 "Parser.mly"
                                                                 (Node(_1, _3))
# 281 "Parser.ml"
               : 'prolog_x))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_x) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_x) in
    Obj.repr(
# 37 "Parser.mly"
                            (Node("plus", [_1; _3]))
# 289 "Parser.ml"
               : 'prolog_x))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_x) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_x) in
    Obj.repr(
# 38 "Parser.mly"
                             (Node("minus", [_1; _3]))
# 297 "Parser.ml"
               : 'prolog_x))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_x) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_x) in
    Obj.repr(
# 39 "Parser.mly"
                               (Node("times", [_1; _3]))
# 305 "Parser.ml"
               : 'prolog_x))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_x) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_x) in
    Obj.repr(
# 40 "Parser.mly"
                                 (Node("divs", [_1; _3]))
# 313 "Parser.ml"
               : 'prolog_x))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_arrs) in
    Obj.repr(
# 41 "Parser.mly"
                (_1)
# 320 "Parser.ml"
               : 'prolog_x))
; (fun __caml_parser_env ->
    Obj.repr(
# 44 "Parser.mly"
                                      (Node("_empty_list", []))
# 326 "Parser.ml"
               : 'prolog_arrs))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : 'prolog_leftarr) in
    Obj.repr(
# 45 "Parser.mly"
                                                     (_2)
# 333 "Parser.ml"
               : 'prolog_arrs))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_section) in
    Obj.repr(
# 49 "Parser.mly"
                     ([_1])
# 340 "Parser.ml"
               : 'prolog_claus))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : 'prolog_section) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_claus) in
    Obj.repr(
# 50 "Parser.mly"
                                  ((_1)::_2)
# 348 "Parser.ml"
               : 'prolog_claus))
; (fun __caml_parser_env ->
    Obj.repr(
# 53 "Parser.mly"
          (A("cutting", []))
# 354 "Parser.ml"
               : 'prolog_eqns))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 54 "Parser.mly"
               (A(_1, []))
# 361 "Parser.ml"
               : 'prolog_eqns))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 3 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : 'prolog_trms) in
    Obj.repr(
# 55 "Parser.mly"
                                                                (A(_1, _3))
# 369 "Parser.ml"
               : 'prolog_eqns))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_x) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_x) in
    Obj.repr(
# 56 "Parser.mly"
                           (A("eqs", [_1; _3]))
# 377 "Parser.ml"
               : 'prolog_eqns))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_x) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_x) in
    Obj.repr(
# 57 "Parser.mly"
                           (A("neq", [_1; _3]))
# 385 "Parser.ml"
               : 'prolog_eqns))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_x) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_x) in
    Obj.repr(
# 58 "Parser.mly"
                           (A("lst", [_1; _3]))
# 393 "Parser.ml"
               : 'prolog_eqns))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_x) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_x) in
    Obj.repr(
# 59 "Parser.mly"
                           (A("gst", [_1; _3]))
# 401 "Parser.ml"
               : 'prolog_eqns))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_eqns) in
    Obj.repr(
# 64 "Parser.mly"
                  ([_1])
# 408 "Parser.ml"
               : 'prolog_elmnts))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_eqns) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_elmnts) in
    Obj.repr(
# 65 "Parser.mly"
                                        ((_1)::_3)
# 416 "Parser.ml"
               : 'prolog_elmnts))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_eqns) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_elmnts) in
    Obj.repr(
# 66 "Parser.mly"
                                            ((_1)::_3)
# 424 "Parser.ml"
               : 'prolog_elmnts))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_x) in
    Obj.repr(
# 70 "Parser.mly"
             (Node("_list", [_1; Node("_empty_list", [])]))
# 431 "Parser.ml"
               : 'prolog_leftarr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_x) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_leftarr) in
    Obj.repr(
# 71 "Parser.mly"
                                    (Node("_list", [_1; _3]))
# 439 "Parser.ml"
               : 'prolog_leftarr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_x) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_x) in
    Obj.repr(
# 72 "Parser.mly"
                             (Node("_list", [_1; _3]))
# 447 "Parser.ml"
               : 'prolog_leftarr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_x) in
    Obj.repr(
# 77 "Parser.mly"
               ([_1])
# 454 "Parser.ml"
               : 'prolog_trms))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : 'prolog_x) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : 'prolog_trms) in
    Obj.repr(
# 78 "Parser.mly"
                                   ((_1)::_3)
# 462 "Parser.ml"
               : 'prolog_trms))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : 'prolog_elmnts) in
    Obj.repr(
# 89 "Parser.mly"
                          (G(_1))
# 469 "Parser.ml"
               : Syntax_tree.goal))
(* Entry prolog_start *)
; (fun __caml_parser_env -> raise (Parsing.YYexit (Parsing.peek_val __caml_parser_env 0)))
(* Entry prolog_end *)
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
let prolog_start (lexfun : Lexing.lexbuf -> token) (lexbuf : Lexing.lexbuf) =
   (Parsing.yyparse yytables 1 lexfun lexbuf : Syntax_tree.program)
let prolog_end (lexfun : Lexing.lexbuf -> token) (lexbuf : Lexing.lexbuf) =
   (Parsing.yyparse yytables 2 lexfun lexbuf : Syntax_tree.goal)
