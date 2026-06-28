open Lexer
open Parser
open Ast
open Printf

let chethan = open_in Sys.argv.(1)
let syntax_tree_ast = Parser.program Lexer.token (Lexing.from_channel chethan)

let rec string_of_variable (v : variable) : string =
  v

let rec string_of_symbol (s : symbol) : string =
  s

let rec string_of_signature (sig_list : signature) : string =
  let string_of_symbol_arity (sym, arity) =
    Printf.sprintf "%s/%d" sym arity
  in
  String.concat ", " (List.map string_of_symbol_arity sig_list)

let rec string_of_term (term : term) : string =
  match term with
  | V v -> v
  | Num n -> string_of_int n
  | Node (sym, terms) ->
    let string_of_terms_list = String.concat ", " (List.map string_of_term terms) in
    Printf.sprintf "function : (%s), Subterms : (%s)" sym string_of_terms_list

let string_of_atom (atom : atom) : string =
  match atom with
  | A (sym, terms) ->
    let string_of_terms_list = String.concat ", " (List.map string_of_term terms) in
    Printf.sprintf " Atomic Formula : (Pedicate :%s ,Terms : (%s))" sym string_of_terms_list

let string_of_head (head : head) : string =
  match head with
  | H atom -> string_of_atom atom

let string_of_fact (fact : clause) : string =
  match fact with
  | F head -> Printf.sprintf "Fact: ( Head : (%s) )" (string_of_head head)
  | _ -> "Not a fact"

let string_of_body (body : body) : string =
  match body with
  | B atoms ->
    let string_of_atoms_list = String.concat ", " (List.map string_of_atom atoms) in
    Printf.sprintf "Body: ( %s )" string_of_atoms_list

let string_of_rule (rule : clause) : string =
  match rule with
  | R (head, body) ->
    let head_str = string_of_head head in
    let body_str = string_of_body body in
    Printf.sprintf "Rule: ( Head : %s, %s )" head_str body_str
  | _ -> "Not a rule"

let rec string_of_clause (clause : clause) : string =
  match clause with
  | F _ -> string_of_fact clause
  | R _ -> string_of_rule clause

let rec string_of_program (prog : program) : string =
  let rec string_of_clauses clauses acc =
    match clauses with
    | [] -> acc
    | clause :: rest ->
      let str = Printf.sprintf "Clause: ( %s )" (string_of_clause clause) in
      string_of_clauses rest (acc ^ str ^ "\n")
  in
  Printf.sprintf "SYNTAX TREE : \n\n Program\n Clauses\n%s" (string_of_clauses prog "")

let _ = print_endline (string_of_program syntax_tree_ast)
