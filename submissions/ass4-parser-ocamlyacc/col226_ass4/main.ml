open Parser
open Syntax_tree
open Printf
open Lexer

let algo = open_in Sys.argv.(1)
let lexbuf = Lexing.from_channel algo 
let ast = Parser.prolog_start Lexer.token lexbuf;;
let _ = print_endline (string_of_program ast)
