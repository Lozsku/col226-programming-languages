open Parser
open Syntax_tree
open Printf
open Lexer

let algo = open_in Sys.argv.(1)
let lexbuf = Lexing.from_channel algo 
let init_prog = Parser.prolog_start Lexer.token lexbuf;;
let _ = checkProgram init_prog;;
let prog = modifyInitialProg init_prog 1;;

print_string "Program loaded successfully\n";;

try
  while(true) do
    print_string "?- ";
    let line = read_line() in
    if line = "halt." then exit 0
    else try
      let g = Parser.prolog_end Lexer.token (Lexing.from_string line) in
      match (interpret_goal prog g) with
          (true, _) -> print_string "true.\n"
        | (false, _) -> print_string "false.\n"
    with e -> Printf.printf "%s\n" (Printexc.to_string e)
  done

with _ -> print_string "\n% halt\n"
