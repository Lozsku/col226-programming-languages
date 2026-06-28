type symbol = string * int ;;
type signature = symbol  list;;
type tree = V of string | C of { node: symbol ; children: tree list };;


(*Question 1*)



let rec check_sig_helper symbols_seen = function
  | [] -> true
  | (sym, arity) :: tl ->
    if arity < 0 || List.mem sym symbols_seen then
      false
    else
      check_sig_helper (sym :: symbols_seen) tl
    ;;
let check_sig signature = check_sig_helper [] signature ;;

(* Examples for the first question*)
let signature1 = [("f", 2); ("g", 1); ("h", 0)];;
let signature2 = [("f", 2); ("g", -1); ("h", 1)];;
let signature3 = [("f", 2); ("g", 1); ("f", 3)];;
let sig1=[("0", 0); ("1", 0); ("0", 1)];;
let sig2=[("0", 0); ("1", 0); ("+", 2)];;
let t = C {node = ("+", 2); children = [(V "x"); (V "y"); (V "z")]} ;;
let t2 = C {node = ("+", 2); children = [(V "x"); (V "y")]} ;;
let t3 = C {node = ("+", 2); children = [(V "z"); t2]} ;;


match check_sig sig1 with
| true -> print_endline "Signature is valid."
| false -> print_endline "Signature is invalid."
;;
(* match check_sig signature2 with
| true -> print_endline "Signature is valid."
| false -> print_endline "Signature is invalid."
;;
match check_sig signature3 with
| true -> print_endline "Signature is valid."
| false -> print_endline "Signature is invalid."
;; *)

(*------------------------------------------------------------------------*)

(* Question 2*)


let rec arity_of_symbol sym signature =
  match signature with
  | [] -> None
  | (s, arity) :: tl ->
    if s = sym then Some arity
    else arity_of_symbol sym tl
  ;;
let rec wftree_helper signature = function
| V _ -> true 
| C {node; children} ->
  match arity_of_symbol (fst node) signature with
  | None -> false 
  | Some expected_arity ->
    if List.length children <> expected_arity then
      false
    else
      List.for_all (wftree_helper signature) children
;;
let wftree signature tree = wftree_helper signature tree ;;

match wftree sig2 t with
| true -> print_endline "wftree is valid."
| false -> print_endline "wftree is invalid."
;; 


(*------------------------------------------------------------------------*)

(* Question 3*)

let rec ht t =
  match t with
  | V _ -> 1
  | C { children = c } ->
    1 + List.fold_left max 0 (List.map ht c)
  ;;
let rec size t =
  match t with
  | V _ -> 1
  | C { children = c } ->
    1 + List.fold_left (+) 0 (List.map size c)
  ;;
let rec vars t =
  let rec collect_vars acc t =
    match t with
    | V v -> v :: acc
    | C { children = c } -> List.fold_left collect_vars acc c
  in
  List.sort_uniq compare (collect_vars [] t)

;;
(*Examples for the Third  question*)


let height = ht t2;;
let tree_size = size t2;;
let variables = vars t2;;

Printf.printf "Height of the tree: %d\n" height;
Printf.printf "Size of the tree: %d\n" tree_size;
Printf.printf "Variables in the tree: %s\n" (String.concat ", " variables)


(*------------------------------------------------------------------------*)

(* Question 4*)


let rec mirror t =
  match t with
  | V v -> V v  
  | C { node = n; children = c } ->
    let reversed_children = List.map mirror (List.rev c) in
    C { node = n; children = reversed_children }
  ;;

  let rec print_tree t =
    match t with
    | V v -> print_string v; print_string " "
    | C { node = (n, arity); children = c } ->
      print_string "(";
      print_string n;
      print_string ", ";
      print_int arity;  
      List.iter (fun child -> print_string " "; print_tree child) c;
      print_string ") "
  ;;
  
  

(*Examples for the Fourth  question*) 


let mirrored_tree = mirror t3;;


let () =
  print_string "Original tree: ";
  print_tree t3;
  print_endline "";
  print_string "Mirrored tree: ";
  print_tree mirrored_tree;
  print_endline ""
;;
(*------------------------------------------------------------------------*)

(* Question 6*)

type substitution = (string * tree) list ;;

let rec subst (sub0: substitution) (tree0: tree) : tree =
  match tree0 with
  | V x -> (
      match List.assoc_opt x sub0 with
      | Some tree -> tree
      | None -> tree0
    )
  | C r -> 
      let children = List.map (subst sub0) r.children in
      C { node = r.node; children }
;;



(*------------------------------------------------------------------------*)

(* Question 5*)






let valid_substitution (sub: substitution) : bool =
  let rec check_duplicates vars = function
    | [] -> true
    | (var, _) :: rest ->
      if List.mem var vars then false
      else check_duplicates (var :: vars) rest
  in
  check_duplicates [] sub



;;  





(* Function to apply substitution sub2 to the second element of sub1 *)
let apply_sub2_to_sub1 sub1 sub2 =
  List.map (fun (temp1, temp2) -> (temp1, subst sub2 temp2)) sub1

(* Function to get the list of first elements from a substitution list *)
let get_first_elements sub =
  List.map fst sub

(* Function to filter out elements from sub2 whose first element is already in sub1 *)
let filter_sub2 sub1 sub2 =
  let list_of_first_elements = get_first_elements sub1 in
  List.filter (fun (x, _) -> not (List.mem x list_of_first_elements)) sub2

(* Function to compose two substitutions *)
let compose_subst sub1 sub2 =
  let list_1 = apply_sub2_to_sub1 sub1 sub2 in
  let list_2 = filter_sub2 sub1 sub2 in
  list_1 @ list_2


(*------------------------------------------------------------------------*)

(* Question 7*)


exception NOT_UNIFIABLE;;



let rec mgu (tree1: tree) (tree2: tree) : substitution =
  match tree1, tree2 with
  | V x, V y -> unify_variables x y
  | V x, C _ -> unify_variable_constant x tree2
  |C ({node = (symbol1, _); children = children1}), V _ -> mgu tree2 tree1


  | C {node = (symbol1, _); children = children1},
     C {node = (symbol2, _); children = children2} ->
    unify_constants symbol1 symbol2 children1 children2 []


and unify_variables x y =
  if x = y then []
  else [(x, V y)]

and unify_variable_constant x tree2 =
  if List.mem x (vars tree2) then raise NOT_UNIFIABLE
  else [(x, tree2)]

and unify_constants symbol1 symbol2 children1 children2 acc =
  if symbol1 <> symbol2 || List.length children1 <> List.length children2 then raise NOT_UNIFIABLE
  else function_mchild acc children1 children2

and function_mchild acc children1 children2 =
  match children1, children2 with
  | [], [] -> acc
  | x :: xs, y :: ys -> 
      let subst_x = subst acc x in
      let subst_y = subst acc y in
      let unified_subst = mgu subst_x subst_y in
      let composed_subst = compose_subst acc unified_subst in
      function_mchild composed_subst xs ys
  | _ -> raise NOT_UNIFIABLE
  ;;
(*------------------------------------------------------------------------*)

(* Question 8*)




let rec change_tree_to_str = function
  | V x -> x
  | C {node = (symbol, _); children = children} ->
      symbol ^ "(" ^ String.concat ", " (List.map change_tree_to_str children) ^ ")"
  ;;

let print_substitution (sub: substitution) =
  List.iter (fun (x, t) -> Printf.printf "%s -> %s\n" x (change_tree_to_str t)) sub


;;


let () =
let tree1 = V "x" in
let tree2 = V "y" in
(* let tree1 = C {node=("*", 2); children=[ C {node=("+", 2); children=[V "x"; V "y"]}; V "x"]} in  *)
(* let tree2 = C {node=("*", 2); children=[ C {node=("+", 2); children=[V "a"; V "b"]}; C {node=("-", 1); children=[ V "b"]}]} in *)
 
  try
    
    let substitution = mgu tree1 tree2 in
    print_substitution substitution
  with NOT_UNIFIABLE ->
    print_endline "NOT_UNIFIABLE"
    

  ;;

  
(*test case 1*)
let tree1 = V "x" 
let tree2 = V "x" 

(*test case 2*)

let tree1 = V "x" 
let tree2 = V "y" 

(*test case 3*)
let tree1 = C {node=("x", 2); children=[V "y"; V "y"]}
let tree2 = C {node=("y", 1); children=[V "z"]}


let tree1 = C {node=("*", 2); children=[ C {node=("+", 2); children=[V "x"; V "y"]}; V "x"]}
let tree2 = C {node=("*", 2); children=[ C {node=("+", 2); children=[V "a"; V "b"]}; C {node=("-", 1); children=[ V "b"]}]}





(*test case 4*)

let tree1 = C {node=("z", 3); children=[V "x"; V "y"; V "z"]}
let tree2 = V "z"


(*test case 5*)

let tree1 = C {node=("x", 2); children=[V "y"; C {node=("z", 3); children=[V "x"; V "y"; V "z"]}]}
let tree2 = C {node=("x", 2); children=[C {node=("y", 1); children=[V "z"]}; V "y"]}


(*test case 6*)
let tree1 = C {node=("x", 2); children=[C {node=("y", 1); children=[V "z"]}; V "y"]}
let tree2 = C {node=("y", 0); children=[]}

(*test case 7*)

let tree1 = V "z"
let tree2 = C {node=("y", 0); children=[]}


(*test case 8*)

let tree1 = C {node=("x", 2); children=[V "y"; C {node=("z", 3); children=[V "x"; V "y"; V "z"]}]} 
let tree2 = V "p"


let sig1 = [("0", 0); ("1", 0); ("0", 1)];;
let sig2 = [("0", 0); ("1", 0); ("+", 2)];;
let t = C {node = ("+", 2); children = [(V "x"); (V "y"); (V "z")]} ;;
let t2 = C {node = ("+", 2); children = [(V "x"); (V "y")]} ;;
let t3 = C {node = ("+", 2); children = [(V "z"); t2]} ;;



