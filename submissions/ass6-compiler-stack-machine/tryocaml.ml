type exp = Num of int | Bl of bool | V of string
         | Plus of exp * exp | Times of exp * exp
         | And of exp * exp | Or of exp * exp | Not of exp
         | Eq of exp * exp | Gt of exp * exp
         | IfTE of exp * exp * exp
         | Tuple of exp list
         | Proj of exp * exp
         | Abs of string * exp | App of exp * exp
  
type opcode = LDN of int | LDB of bool | LOOKUP of string
            | PLUS | TIMES | AND | OR | NOT | EQ | GT
            | COND of opcode list * opcode list 
            | MKTUPLE of int | PROJ of int | PROJJ
            | MKCLOS of string * opcode list | APP | RET 
              
type values = N of int | B of bool | Tpl of values list
            | Clos of string * opcode list * env
and env = (string * values) list
    
let rec slice s idx =
  let arr = Array.of_list s in
  let first_arr = Array.sub arr 0 idx in
  let second_arr = Array.sub arr idx (Array.length arr - idx) in
  (List.rev(Array.to_list first_arr), Array.to_list second_arr) 

let rec compile e = match e with 
  | Num n -> [LDN n]
  | Bl b -> [LDB b]
  | V x -> [LOOKUP x]
  | Plus (e1, e2) -> (compile e1) @ (compile e2) @ [PLUS]
  | Times (e1, e2) -> (compile e1) @ (compile e2) @ [TIMES]
  | And (e1, e2) -> (compile e1) @ (compile e2) @ [AND]
  | Or (e1, e2) -> (compile e1) @ (compile e2) @ [OR]
  | Not e1 -> (compile e1) @ [NOT] 
  | Eq (e1, e2) -> (compile e1) @ (compile e2) @ [EQ]
  | Gt (e1, e2) -> (compile e1) @ (compile e2) @ [GT]
  | IfTE (e0, e1, e2) -> (compile e0) @ [COND(compile e1, compile e2)]
  | Tuple elist -> List.concat (List.map compile elist) @ [MKTUPLE (List.length elist)]
  | Proj (Num n, e1) -> (compile e1) @ [PROJ n] 
  | Proj (V x, e1) -> (compile e1) @ [PROJJ; LOOKUP x]
  | Abs (x, e1) -> [MKCLOS(x, (compile e1) @ [RET])]
  | App (e1, e2) -> (compile e1) @ (compile e2) @ [APP]
  | _ -> failwith ("compilation failed")
                                                  
let rec secd s e c d = match s, c, d with
  | v::_, [], [] -> v
  | s, (LDN n)::cl, d -> secd ((N n)::s) e cl d
  | s, (LDB b)::cl, d -> secd ((B b)::s) e cl d
  | s, (LOOKUP x)::cl, d -> 
      (match List.assoc_opt x e with
       | Some (N n) -> secd ((N n)::s) e cl d
       | Some (B b) -> secd ((B b)::s) e cl d
       | Some (Clos(x,y,z)) -> secd ((Clos(x,y,z))::s) e cl d
       | _ -> failwith ("Variable '" ^ x ^ "' not found in environment"))
  | (N n2)::(N n1)::sl, PLUS::cl, d -> secd ((N(n1 + n2))::sl) e cl d
  | (N n2)::(N n1)::sl, TIMES::cl, d -> secd ((N(n1 * n2))::sl) e cl d
  | (B b2)::(B b1)::sl, AND::cl, d -> secd ((B(b1 && b2))::sl) e cl d
  | (B b2)::(B b1)::sl, OR::cl, d -> secd ((B(b1 || b2))::sl) e cl d
  | (B b)::sl, NOT::cl, d -> secd ((B(not b))::sl) e cl d
  | (N n2)::(N n1)::sl, EQ::cl, d -> secd ((B(n1 = n2))::sl) e cl d
  | (N n2)::(N n1)::sl, GT::cl, d -> secd ((B(n1 > n2))::sl) e cl d
  | (B true)::sl, COND(c1, c2)::cl, d -> secd sl e (c1 @ cl) d
  | (B false)::sl, COND(c1, c2)::cl, d -> secd sl e (c2 @ cl) d 
  | s, (MKTUPLE n)::cl, d -> 
      let s1, s2 = slice s n in
      secd (Tpl(s1)::s2) e cl d
  | (Tpl vlist)::sl, PROJ(n)::cl, d -> secd ((List.nth vlist n)::sl) e cl d
  | (Tpl vlist)::sl, PROJJ::(LOOKUP x)::cl, d -> 
      (match List.assoc_opt x e with
       | Some (N n) -> secd ((List.nth vlist n)::sl) e cl d
       | _ -> failwith "tuple index is not integer") 
  | s, (MKCLOS(x, c1))::cl, d -> secd (Clos(x, c1, e)::s) e cl d
  | a::Clos(x, c1, e1)::sl, APP::cl, d -> secd [] ((x, a)::e1) c1 ((sl, e, cl)::d)
  | a::sll, RET::cll, (sl, e, cl)::d -> secd (a::sl) e cl d
  | _, _, _ -> failwith "SECD machine halted prematurely"
    
(*let exp = App(Abs("x", Plus(V "x", Num 8)),IfTE(And(V "b1",V "b2"), Plus(V "y", Num 2), Times(V "y", Num 2)))
let e = [("y", N 7); ("b1", B true); ("b2", B false)]*)
(*let exp = App(Abs("x", Proj(V "x", Tuple([Plus(V "a", Num 2); Times(V "a", Num 2); Eq(V "a", Num 5)]))), V "idx")
let e = [("idx", N 2); ("a", N 7)]*)
(*let c = compile exp
let ans = secd [] e c []*)
       
let a = secd [] [("x", N(1))] (compile (V "y")) [] ;;
let b = secd [] [("x", N(1))] (compile (V "x")) [] ;;
let c = secd [] [("x", Clos("x", [LOOKUP "y"; RET], [("y", N(2))])); ("y", N(1))] (compile (App(V "x", V "y"))) [] ;;
let d = secd [] [("x", N(1))] (compile (App(Abs("x", V "x"), V "x"))) [] ;;
let e = secd [] [("x", N(1)); ("y", N(2))] (compile (App(Abs("y", V "y"), V "x"))) [] ;;
let f = secd [] [("x", N(1)); ("y", N(2))] (compile (App(Abs("y", Abs("x", V "y")), V "x"))) [] ;;
let g = secd [] [("x", N(1)); ("y", N(2))] (compile (App(Abs("x", App(Abs("y", V "y"), V "x")), V "x"))) [] ;;