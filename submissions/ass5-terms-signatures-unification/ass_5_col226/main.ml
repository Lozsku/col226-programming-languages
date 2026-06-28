type symbol = string
type signature = (symbol * int) list

let rec check_sig sig_list =
  let rec check_symbol = function
    | [] -> true
    | (s, _)::rest -> if s <> "" then false else check_symbol rest
  in
  let rec check_arity = function
    | [] -> true
    | (_, a)::rest -> a >= 0 && check_arity rest
  in
  check_symbol sig_list && check_arity sig_list



let test_check_sig_1 = check_sig [("a", 1); ("b", 2)];
let test_check_sig_2 = check_sig [("a", 1); ("a", 2)];
let test_check_sig_3 = check_sig [("a", -1); ("b", 2)];
let test_check_sig_4 = check_sig [];
Printf.printf "Test 1: %b\n" test_check_sig_1;
Printf.printf "Test 2: %b\n" test_check_sig_2;
Printf.printf "Test 3: %b\n" test_check_sig_3;
Printf.printf "Test 4: %b\n" test_check_sig_4;


type tree = V of string | C of { node: symbol ; children: tree list }

let rec wftree sig_list tree =
  let rec check_tree_signature sig_list tree =
    match tree with
    | V _ -> true
    | C {node; children} ->
      let rec check_children sig_list children =
        match children with
        | [] -> true
        | hd::tl -> wftree sig_list hd && check_children sig_list tl
      in
      match List.assoc_opt node sig_list with
      | None -> false
      | Some arity -> List.length children = arity && check_children sig_list children
  in
  check_tree_signature sig_list tree

let rec ht tree =
  match tree with
  | V _ -> 1
  | C {node; children} -> 1 + List.fold_left (fun acc t -> max acc (ht t)) 0 children

let rec size tree =
  match tree with
  | V _ -> 1
  | C {node; children} -> 1 + List.fold_left (fun acc t -> acc + size t) 0 children

let rec vars tree =
  let rec vars_helper tree acc =
    match tree with
    | V v -> StringSet.add v acc
    | C {node; children} -> List.fold_left (fun acc t -> vars_helper t acc) acc children
  in
  vars_helper tree StringSet.empty

let rec mirror tree =
  match tree with
  | V v -> V v
  | C {node; children} -> C {node; children = List.rev (List.map mirror children)}

type substitution = (string * tree) list

let rec check_substitution subst =
  let rec no_duplicates lst =
    match lst with
    | [] -> true
    | (x, _)::tl -> not (List.exists (fun (y, _) -> x = y) tl) && no_duplicates tl
  in
  no_duplicates subst

let rec compose_substitutions s1 s2 =
  let apply_subst subst (v, t) =
    (v, subst t)
  in
  List.map (apply_subst s1) s2

let rec subst t s =
  let rec subst_helper t s =
    match t with
    | V v -> (try List.assoc v s with Not_found -> V v)
    | C {node; children} -> C {node; children = List.map (fun t -> subst_helper t s) children}
  in
  subst_helper t s

exception NOT_UNIFIABLE

let rec mgu t1 t2 =
  let rec mgu_helper s t1 t2 =
    match (t1, t2) with
    | (V v1, V v2) when v1 = v2 -> s
    | (V v1, _) when not (vars t2 |> StringSet.mem v1) -> (v1, t2) :: s
    | (_, V v2) when not (vars t1 |> StringSet.mem v2) -> (v2, t1) :: s
    | (C {node = n1; children = c1}, C {node = n2; children = c2}) when n1 = n2 ->
      List.fold_left2 mgu_helper s c1 c2
    | _ -> raise NOT_UNIFIABLE
  in
  mgu_helper [] t1 t2