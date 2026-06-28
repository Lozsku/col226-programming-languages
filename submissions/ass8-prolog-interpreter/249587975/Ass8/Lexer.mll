{
  open Parser;;
  exception Nonvalid of char;;
}



(* Regular definitions *)

let alpha_lowr = ['a' - 'z']
let alpha_uppr = ['A' - 'Z']
let sym_special = "\"" ([^'"']* | "\\\"")* "\""
let empty_spaces = [' ' '\t' '\n' '\r']
let bracket_left=['(']
let sqr_bracket_left=['[']
let sqr_bracket_right=[']']
let bracket_right=[')']
let sym_udrscore = '_'
let unit_nums = ['0' - '9']
let integer =  ('0'+ ['1' - '9'] unit_nums* | ['1' - '9'] unit_nums*)
let vrbls=(alpha_uppr)(alpha_lowr|alpha_uppr|unit_nums|sym_udrscore)*
let string_cons= (alpha_lowr)(alpha_lowr|alpha_uppr|unit_nums|sym_udrscore)* | sym_special



(* Rules *)

rule  token = parse
    | empty_spaces+   {token lexbuf}
    | string_cons as temp {Cons_token(temp)}
    | integer as temp {Int_token( int_of_string temp)}
    | eof {EOF}
    | vrbls as temp {Vrbls_token(temp)}
    | '=' {EQ_T}
    | '>' {GRT}
    | '<' {LST}
    | "\\=" {NEQ}
    | '|' {Com_T}
    | '+' {Pls_T}
    | '-' {Sub_T}
    | '*' {Times_T}
    | '/' {Division_T}
    | bracket_left {Round_brct_left_T}
    | sqr_bracket_left {Sqr_brct_left_T}
    | ":-" {Semi_colon_T}
    | bracket_right {Round_brct_right_T}
    | sqr_bracket_right {Sqr_brct_right_T}
    | '.' {Dot_T}
    | ',' {Comma_T}
    | ';' {Semicolon_T}
    | '!' {Cut_T}
    | _ as udscore {raise(Nonvalid udscore) }

    



