type symbol = string
type variable = string
type term =
 V of variable  | Num of int | Node of symbol * (term list)
type signature = (symbol * int) list
type atom = A of symbol * (term list)  

type head = H of atom
type body = B of atom list

type clause = F of head | R of head * body
type goal = G of atom list
type program = clause list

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

  let string_of_atom (atm : atom) : string =
    match atm with
    | A (symbol, terms) ->
      let string_of_terms_list = String.concat ", " (List.map string_of_term terms) in
      Printf.sprintf "Atom :: [sym :: %s  , Term ::([%s])" symbol string_of_terms_list
  in

  let string_of_head (hd : head) : string =
    match hd with
    | H atom -> string_of_atom atom
  in

  let string_of_fact (fct : clause) : string =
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

  let string_of_rule (rl : clause) : string =
    match rl with
    | R (head, body) ->
      let prolog_var_h = string_of_head head in
      let prolog_var_b = string_of_body body in
      Printf.sprintf "rule( head  :: %s,  %s)." prolog_var_h prolog_var_b
    | _ -> "Error."
  in

  let rec string_of_section (cl : clause) : string =
    match cl with
    | F _ -> string_of_fact cl
    | R _ -> string_of_rule cl
  in

  let rec string_of_sections clauses acc =
    match clauses with
    | [] -> acc
    | clause :: rest ->
      let str = Printf.sprintf "section :: %s\n" (string_of_section clause) in
      string_of_sections rest (acc ^ str)
  in

  Printf.sprintf "Start ::-- Sections\n%s" (string_of_sections prog "")

  let rec map f l = match l with
      [] -> 
        let var1=[] in var1
    | x::xs -> 
      let var1=(f x)::map f xs in var1
  ;;
  
  exception Prog_invld
  exception Ununif
  exception ImPossible
  exception Cantfind
  
  
(* Function to check if an element exists in a list *)
  let rec exists (x : 'a) (lst : 'a list) : bool =
    match lst with
    | [] -> false
    | y :: ys -> x = y || exists x ys
  ;;
  
  (* Function to fold left over a list *)
  let rec foldl (f : 'b -> 'a -> 'b) (acc : 'b) (lst : 'a list) : 'b =
    match lst with
    | [] -> acc
    | x :: xs -> foldl f (f acc x) xs
  ;;
  
  
  let rec cmbn_ans (lst1 : 'a list) (lst2 : 'b list) : ('a * 'b) list =
    match (lst1, lst2) with
    | [], _ | _, [] -> []
    | x :: xs, y :: ys -> (x, y) :: cmbn_ans xs ys
  ;;
  
  
  let rec union (list_1 : 'a list) (list_2 : 'a list) : 'a list =
    let rec contains_element (elem : 'a) (lst : 'a list) : bool =
      match lst with
      | [] -> false
      | x :: rest -> elem = x || contains_element elem rest
    in
    let rec union_helper (lst1 : 'a list) (lst2 : 'a list) : 'a list =
      match lst1 with
      | [] -> lst2
      | head :: tail ->
        if contains_element head lst2
        then union_helper tail lst2
        else head :: union_helper tail lst2
    in
    union_helper list_1 list_2
  ;;  
  
  

  let rec checkProgram (program: program): bool =
    match program with
    | [] -> true
    | (F(H(atom)) | R(H(atom), _)) :: rest ->
      let invalid_atom = match atom with
                        | A("eqs", _) | A("neq", _) | A("cutting", _)
                        | A("gst", _) | A("lst", _) -> true
                        | _ -> false
      in
      if invalid_atom then
        raise Prog_invld
      else
        checkProgram rest
      ;;  


let rec modifyTerm (index:int) (term:term): term =
  match term with
  | V(variable) -> V((string_of_int index) ^ variable)
  | Node(symbol, subterms) -> Node(symbol, List.map (modifyTerm index) subterms)
  | _ -> term
;;


let rec modifyAtom (index:int) (atom:atom): atom =
  match atom with
  | A(predicate, terms) -> A(predicate, List.map (modifyTerm index) terms)
;;


let rec modifyClause (clause:clause) (index:int): clause =
  match clause with
  | F(H(atom)) -> let a=modifyAtom index atom in let b=H(a) in F(b)
  | R(H(atom), B(body)) ->let monos=H(modifyAtom index atom) in let bonos=List.map (modifyAtom index) body in let kuros=B(bonos) in R(monos, kuros)
;;


let rec modifyInitialProg (initialProg: program) (startIndex:int): program =
  match initialProg with
  | [] -> []
  | clause::remaining -> modifyClause clause startIndex :: modifyInitialProg remaining (startIndex + 1)
;;


  
  
  let rec modifyProg2 (program: program) (atomPattern: atom): program =
    match program with
    | [] -> []
    | clause :: rest -> 
        (match clause with 
        | F(H(A(symbol, _))) | R(H(A(symbol, _)), _) ->
            if symbol = (match atomPattern with A(s, _) -> s) then
              (modifyClause clause 0) :: modifyProg2 rest atomPattern
            else
              clause :: modifyProg2 rest atomPattern
        )
  ;;
  
  
  let rec vars_term (t: term): variable list =
    match t with
    | V(v) -> [v]
    | Node(s, l) ->
      let rec collect_vars acc term_list =
        match term_list with
        | [] -> acc
        | term :: rest ->
          let vars = vars_term term in
          collect_vars (acc @ vars) rest
      in
      let all_vars = collect_vars [] l in
      List.fold_left (fun acc v -> if List.mem v acc then acc else v :: acc) [] all_vars
    | _ -> []
  
  
  let vars_atom (A(s, l): atom): variable list = 
    let var1=(Node(s, l)) in 
    let var2= vars_term var1 in 
    var2
  ;;
  
  let rec vars_goal (G(g): goal): variable list = 
    let var1=foldl union [] (map vars_atom g) 
  in var1
  ;;
  


  let rec substitute (sub: substitution) (t: term): term =
    match t with
    | Node(s, l) -> Node(s, map (substitute sub) l)
    | Num(_) -> t
    | V(x) -> 
        let var5=sub in 
        match var5 with
        | [] -> let var4=t in var4
        | (v, replacement)::rest -> 
            let var1=(v = x) in
            let var2= replacement in
            let var3= substitute rest t in 
            if var1 then var2 else var3 
  ;;
  
  let rec subst_atom (s:substitution) (A(s', l): atom): atom = A(s', map (substitute s) l)
  ;;
  
  let rec variableInTerm (v:variable) (t:term): bool =
    match t with
        V(x) -> x = v
      | Node(s, l) ->let erru=map(variableInTerm v) in let erri=foldl(||) in erri false (erru l)
      | _ -> false
  ;;
  
  let compose (s1:substitution) (s2:substitution): substitution =
    let f s x = (fst x, substitute s (snd x)) in (map (f s2) s1) @ s2
  ;;
  
  let rec trm_mgu_ans (t1: term) (t2: term): substitution =
    match (t1, t2) with
    | (V(x), V(y)) ->
      let arrn = (x = y) in
      if arrn then []
      else [(x, V(y))]
    | (V(x), Node(_, _)) ->
      let arrn1 = (variableInTerm x t2) in
      if arrn1 then raise Ununif
      else [(x, t2)]
    | (Node(_, _), V(y)) ->
      let arrn2 = (variableInTerm y t1) in
      if arrn2 then raise Ununif
      else [(y, t1)]
    | (Num(n1), Num(n2)) ->
      let arre3 = (n1 = n2) in
      if arre3 then []
      else raise Ununif
    | (Num(n1), V(x)) -> [(x, t1)]
    | (V(x), Num(n2)) -> [(x, t2)] 
    | (Node(s1, l1), Node(s2, l2)) ->
      let rumi = (List.length l1 <> List.length l2) in
      let rumi2 = (s1 <> s2) in
      let com2i = (rumi2 || rumi) in
      if com2i then raise Ununif
      else
        let f s tt = compose s (trm_mgu_ans (substitute s (fst tt)) (substitute s (snd tt))) in
        let combined_terms = cmbn_ans l1 l2 in
        foldl f [] combined_terms
    | _ -> raise Ununif
  
  
  let mgu_atom (A(s1, l1): atom) (A(s2, l2): atom): substitution = trm_mgu_ans (Node(s1, l1)) (Node(s2, l2))
  ;;
  
  let rec pnrt_lis_term (term_list: term list) =
    match term_list with
    | [] -> Printf.printf ""
    | [term] -> print_term term
    | term :: rest ->
      begin
        print_term term;
        Printf.printf ",";
        pnrt_lis_term rest;
      end
  
  and pnrt_lis_body (term: term) =
    match term with
    | Node("_empty_list", []) -> Printf.printf ""
    | Node("_list", [t1; Node("_empty_list", [])]) -> print_term t1
    | Node("_list", [t1; t2]) ->
      begin
        print_term t1;
        Printf.printf ",";
        pnrt_lis_body t2;
      end
    | _ -> raise ImPossible
  
  and print_term (term: term) =
    match term with
    | V(var) -> Printf.printf " %s " var
    | Node("_empty_list", []) -> Printf.printf " [] "
    | Node(symbol, []) -> Printf.printf " %s " symbol
    | Node("_list", _) ->
      begin
        Printf.printf " [";
        pnrt_lis_body term;
        Printf.printf "] ";
      end
    | Node(symbol, term_list) ->
      begin
        Printf.printf " %s ( " symbol;
        pnrt_lis_term term_list;
        Printf.printf " ) ";
      end
    | Num(n) -> Printf.printf " %d " n
  
  
    let rec fnd_ans (unif: substitution) (vars: variable list) =
      match vars with
      | [] -> []
      | v :: vs ->
          let rec occurs l =
            match l with
            | [] -> raise Cantfind
            | x :: xs ->
                let om = (fst x) = v in
                let result =
                  if om then x
                  else occurs xs
                in
                result
          in
          let solution =
            try
              let found_var = occurs unif in
              found_var :: fnd_ans unif vs
            with Cantfind ->
              fnd_ans unif vs
          in
          solution
        ;;  
        let ans_1chr () =
          let termio = Unix.tcgetattr Unix.stdin in let () = Unix.tcsetattr Unix.stdin Unix.TCSADRAIN { termio with Unix.c_icanon = false } in
          let res = input_char stdin in let () = Unix.tcsetattr Unix.stdin Unix.TCSADRAIN termio in
          res
        
  
  let rec pnrt_ans (unif: substitution) =
    match unif with
    | [] -> Printf.printf "true. "
    | [(var, term)] ->
      begin
        Printf.printf "%s =" var;
        print_term term;
      end
    | (var, term) :: rest ->
      begin
        Printf.printf "%s =" var;
        print_term term;
        Printf.printf ", ";
        pnrt_ans rest;
      end
  
  let slv_atm_ans (a1: atom) (a2: atom) (unif: substitution): substitution =
    compose unif (mgu_atom (subst_atom unif a1) (subst_atom unif a2))
  
  let solve_term_term (t1: term) (t2: term) (unif: substitution): substitution =
    compose unif (trm_mgu_ans (substitute unif t1) (substitute unif t2))
  
  
    let rec simplify_term (t: term): term =
      let simplify_binary_operation op t1 t2 =
        match (simplify_term t1, simplify_term t2) with
        | Num(n1), Num(n2) -> op n1 n2
        | _ -> raise Ununif
      in
      match t with
      | Num(_) -> t
      | Node("plus", [t1; t2]) -> simplify_binary_operation (fun n1 n2 -> Num(n1 + n2)) t1 t2
      | Node("minus", [t1; t2]) -> simplify_binary_operation (fun n1 n2 -> Num(n1 - n2)) t1 t2
      | Node("times", [t1; t2]) -> simplify_binary_operation (fun n1 n2 -> Num(n1 * n2)) t1 t2
      | Node("divs", [t1; t2]) -> simplify_binary_operation (fun n1 n2 -> Num(n1 / n2)) t1 t2
      | _ -> t
    
  
  
  let ans_evl (a: atom) (unif: substitution): substitution =
    let sim_sub_ans (t: term) : term =
      simplify_term (substitute unif t)
    in
    match a with
    | A("eqs", [t1; t2]) | A("neq", [t1; t2]) ->
      let simplified_t1 = sim_sub_ans t1 in
      let simplified_t2 = sim_sub_ans t2 in
      let mgu_result = trm_mgu_ans simplified_t1 simplified_t2 in
      compose unif mgu_result
    | A("gst", [t1; t2]) ->
      let simplified_t1 = sim_sub_ans t1 in
      let simplified_t2 = sim_sub_ans t2 in
      (match (simplified_t1, simplified_t2) with
      | (Num(n1), Num(n2)) -> if n1 > n2 then unif else raise Ununif
      | _ -> raise Ununif)
    | A("lst", [t1; t2]) ->
      let simplified_t1 = sim_sub_ans t1 in
      let simplified_t2 = sim_sub_ans t2 in
      (match (simplified_t1, simplified_t2) with
      | (Num(n1), Num(n2)) -> if n1 < n2 then unif else raise Ununif
      | _ -> raise Ununif)
    | _ -> unif
    ;;  
  
  let rec ans_goll (prog: program) (g: goal) (unif: substitution) (vars: variable list): (bool * substitution) =
    match g with
    | G([]) ->
      let abs = fnd_ans unif vars in
      let rec continue_prompt () =
        begin
          pnrt_ans abs;
          flush stdout;
          let rec continue_prompt () =
            begin
              let rec continue_prompt () =
                let choice = ref (ans_1chr()) in
                while !choice <> '.' && !choice <> ';' do
                  Printf.printf "\nUnknown Action: %c \nAction? " (!choice);
                  flush stdout;
                  choice := ans_1chr();
                done;
                Printf.printf "\n";
                if !choice = '.' then (true, [])
                else (false, [])
              in
              continue_prompt ()
              
            end
          in
          continue_prompt ()
        end
        
      in
      continue_prompt ()
    | G(a :: gs) ->
      match a with
      | A("eqs", _) | A("gst", _) | A("lst", _) ->
        let result =
          try ans_goll prog (G(gs)) (ans_evl a unif) vars
          with Ununif -> (false, [])
        in result
      | A("neq", _) ->
        let result =
          try (false, ans_evl a unif)
          with Ununif -> ans_goll prog (G(gs)) unif vars
        in result
      | A("cutting", _) ->
        let _ = ans_goll prog (G(gs)) unif vars in (true, [])
      | _ ->
        let new_prog = modifyProg2 prog a in
        let rec iter prog' =
          match prog' with
          | [] -> (false, [])
          | cl :: ps ->
            match cl with
            | F(H(a')) ->
              (
                try
                  let u = (slv_atm_ans a' a unif) in
                  match (ans_goll new_prog (G(gs)) u vars) with
                  | (true, u') -> (true, u')
                  | _ -> iter ps
                with Ununif -> iter ps
              )
            | R(H(a'), B(al)) ->
              (
                try
                  let u = (slv_atm_ans a' a unif) in
                  match (ans_goll new_prog (G(al @ gs)) u vars) with
                  | (true, u') -> (true, u')
                  | _ -> iter ps
                with Ununif -> iter ps
              )
        in iter prog
  ;;
  
  
    
  let interpret_goal (prog:program) (g:goal) = ans_goll prog g [] (vars_goal g)
  ;;


