
%{
    open Ast;;
%}


%token  EOF 
%token  GreaterToken
%token  LesserToken
%token  NotEqualToken
%token ConditionalToken
%token EndClauseToken
%token CutToken
%token CombineToken 
%token LeftBracToken 
%token RightParToken
%token LeftParToken
%token CommaToken 
%token MinusToken 
%token PlusToken 
%token EqualToken
%token RightBracToken 
%token DivToken
%token MultiToken 


%token <string>  VariableToken 
%token <string>  ConstantToken
%token <int>  IntegerToken



%left CommaToken
%left PlusToken 
%left MinusToken
%left MultiToken 
%left  DivToken


%nonassoc EndClauseToken
%nonassoc EqualToken 
%nonassoc CombineToken 
%nonassoc LesserToken 
%nonassoc GreaterToken

%start  program goal
%type <Ast.program> program
%type <Ast.goal> goal



%%


program :
    | EOF  
        {[]}
    | list_of_clauses 
        {$1}
;

list_of_clauses :
    | clause
        {[$1]}
    | clause list_of_clauses
        {($1)::$2}
;

clause :
    | atomic_formula EndClauseToken
        {F(H($1))}
    | atomic_formula ConditionalToken atomic_formulas EndClauseToken
        {R(H($1), B($3))}
;


atomic_formulas :
    | atomic_formula
        {[$1]}

    | atomic_formula CommaToken atomic_formulas
        {($1)::$3}

;


atomic_formula :
  | CutToken                               
    {A("breaking_searchcut", [])}
  | ConstantToken                                
    {A($1, [])}
  | ConstantToken LeftParToken list_of_terms RightParToken               
    {A($1, $3)}
  | term EqualToken term                        
    {A("EQUALITY", [$1; $3])}
  | term NotEqualToken term                    
    {A("NOTEQUALITY", [$1; $3])}
  | term LesserToken term                        
    {A("LESSERTHAN", [$1; $3])}
  | term GreaterToken term                        
    {A("GREATERTHAN", [$1; $3])}
  
;

list_of_terms :
    | term
        {[$1]}
    | term CommaToken list_of_terms
        {($1)::$3}
;

term :
  | LeftParToken term RightParToken                          
    {$2}
  | VariableToken                                 
    {V($1)}
  | ConstantToken                                
    {Node($1, [])}
  | IntegerToken                                 
    {Num($1)}
  | ConstantToken LeftParToken list_of_terms RightParToken                
    {Node($1, $3)}
  | term PlusToken term                      
    {Node("ADD", [$1; $3])}
  | term MinusToken term                     
    {Node("SUB", [$1; $3])}
  | term MultiToken term                      
    {Node("MUL", [$1; $3])}
  | term DivToken term                       
    {Node("DIV", [$1; $3])}
  | list                                
    {$1}
;


list:
  |  LeftBracToken RightBracToken                               
    {Node("_empty_list", [])}
  | LeftBracToken inner_list RightBracToken                     
    {$2}
;

inner_list:
  | term                                 
    {Node("_list", [$1; Node("_empty_list", [])])}
  | term CommaToken inner_list                 
    {Node("_list", [$1; $3])}
  | term CombineToken term                       
    {Node("_list", [$1; $3])}
;


goal :
    | atomic_formulas EndClauseToken                      
        {G($1)}
;   






