%{
    open Syntax_tree;;
%}

%token Semi_colon_T Comma_T Semicolon_T Sub_T Times_T GRT Division_T Dot_T Sqr_brct_right_T NEQ Cut_T Pls_T Round_brct_left_T EOF Round_brct_right_T LST EQ_T Com_T Sqr_brct_left_T
%token <string>  Vrbls_token Cons_token
%token <int>  Int_token

%left Comma_T Semicolon_T Pls_T Sub_T Times_T Division_T

%nonassoc Dot_T EQ_T Com_T LST GRT

%start  prolog_start prolog_end
%type <Syntax_tree.program> prolog_start
%type <Syntax_tree.goal> prolog_end

%%


prolog_start :
    | EOF {[]}
    | prolog_claus {$1}
;
prolog_section :
    | prolog_eqns Dot_T {F(H($1))}
    | prolog_eqns Semi_colon_T prolog_elmnts Dot_T {R(H($1), B($3))}
;



prolog_x :
  | Round_brct_left_T prolog_x Round_brct_right_T {$2}
  | Vrbls_token {V($1)}
  | Cons_token  {Node($1, [])}
  | Int_token {Num($1)}
  | Cons_token Round_brct_left_T prolog_trms Round_brct_right_T  {Node($1, $3)}
  | prolog_x Pls_T prolog_x {Node("plus", [$1; $3])}
  | prolog_x Sub_T prolog_x  {Node("minus", [$1; $3])}
  | prolog_x Times_T prolog_x  {Node("times", [$1; $3])}
  | prolog_x Division_T prolog_x {Node("divs", [$1; $3])}
  | prolog_arrs {$1}
;
prolog_arrs:
  |  Sqr_brct_left_T Sqr_brct_right_T {Node("_empty_list", [])}
  | Sqr_brct_left_T prolog_leftarr Sqr_brct_right_T  {$2}
;

prolog_claus :
    | prolog_section {[$1]}
    | prolog_section prolog_claus {($1)::$2}
;
prolog_eqns :
  | Cut_T {A("cutting", [])}
  | Cons_token {A($1, [])}
  | Cons_token Round_brct_left_T prolog_trms Round_brct_right_T {A($1, $3)}
  | prolog_x EQ_T prolog_x {A("eqs", [$1; $3])}
  | prolog_x NEQ prolog_x  {A("neq", [$1; $3])}
  | prolog_x LST prolog_x  {A("lst", [$1; $3])}
  | prolog_x GRT prolog_x  {A("gst", [$1; $3])}
  
;

prolog_elmnts :
    | prolog_eqns {[$1]}
    | prolog_eqns Comma_T prolog_elmnts {($1)::$3}
    | prolog_eqns Semicolon_T prolog_elmnts {($1)::$3}
;

prolog_leftarr:
  | prolog_x {Node("_list", [$1; Node("_empty_list", [])])}
  | prolog_x Comma_T prolog_leftarr {Node("_list", [$1; $3])}
  | prolog_x Com_T prolog_x  {Node("_list", [$1; $3])}
;


prolog_trms :
    | prolog_x {[$1]}
    | prolog_x Comma_T prolog_trms {($1)::$3}
;








prolog_end :
    | prolog_elmnts Dot_T {G($1)}
;   






