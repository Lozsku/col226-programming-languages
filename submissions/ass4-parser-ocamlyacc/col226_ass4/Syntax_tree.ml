type variable = string
type symbol = string
type signature = (symbol * int) list
type term = V of variable | Num of int | Node of symbol * (term list)
type elementary = A of symbol * (term list)  
type head = H of elementary
type body = B of elementary list
type section_p = F of head | R of head * body
type program = section_p list
type goal = G of elementary list
type substitution = (variable * term) list

let string_of_program (prog : program) : string =
  let rec string_of_term (t : term) : string =
    match t with
    | V var -> var
    | Num num -> string_of_int num
    | Node (symbol, terms) ->
      let string_of_terms_list = String.concat ", " (List.map string_of_term terms) in
      Printf.sprintf "relation([%s], subterm :: [%s])" symbol string_of_terms_list
  in

  let string_of_atom (atm : elementary) : string =
    match atm with
    | A (symbol, terms) ->
      let string_of_terms_list = String.concat ", " (List.map string_of_term terms) in
      Printf.sprintf "Atom :: [sym :: %s  , Term ::([%s])" symbol string_of_terms_list
  in

  let string_of_head (hd : head) : string =
    match hd with
    | H elementary -> string_of_atom elementary
  in

  let string_of_fact (fct : section_p) : string =
    match fct with
    | F head -> Printf.sprintf "fact :: ( head :: %s)." (string_of_head head)
    | _ -> "Error."
  in

  let string_of_body (bd : body) : string =
    match bd with
    | B atoms ->
      let string_of_atoms_list = String.concat ", " (List.map string_of_atom atoms) in
      Printf.sprintf " body :: [%s]" string_of_atoms_list
  in

  let string_of_rule (rl : section_p) : string =
    match rl with
    | R (head, body) ->
      let prolog_var_h = string_of_head head in
      let prolog_var_b = string_of_body body in
      Printf.sprintf "rule( head  :: %s,  %s)." prolog_var_h prolog_var_b
    | _ -> "Error."
  in

  let rec string_of_section (cl : section_p) : string =
    match cl with
    | F _ -> string_of_fact cl
    | R _ -> string_of_rule cl
  in

  let rec string_of_sections clauses acc =
    match clauses with
    | [] -> acc
    | section_p :: rest ->
      let str = Printf.sprintf "section :: %s\n" (string_of_section section_p) in
      string_of_sections rest (acc ^ str)
  in

  Printf.sprintf "Start ::-- Sections\n%s" (string_of_sections prog "")


