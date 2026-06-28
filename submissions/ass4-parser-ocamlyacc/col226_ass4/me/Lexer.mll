{
  open Printf
  exception NotValidIdentifier of char;;
  exception SyntaxError of char;;
  exception NotValidToken of char ;;
  open Parser;;
}



(* Regular definitions *)

let lowercase = ['a' - 'z']
let uppercase = ['A' - 'Z']
let digit = ['0' - '9']
let nonZeroDigit = ['1' - '9']
let integer =  ('0'+ ['1' - '9'] digit* | nonZeroDigit digit*)
let underscore = '_'
let variables=(uppercase)(lowercase|uppercase|digit|underscore)*
let whitespace = [' ' '\t' '\n' '\r']
let string = "\"" ([^'"']* | "\\\"")* "\""
let greater =['>']
let lesser =['<']
let notequal= "\\="
let combine= ['|']
let cut=['!']
let endclause=['.']
let conditional=":-"
let comma=[',']
let leftpar=['(']
let rightpar=[')']
let leftbrac=['[']
let rightbrac=[']']
let equal=['=']
let plus=['+']
let minus=['-']
let multi=['*']
let div=['/']
let constants= (lowercase)(lowercase|uppercase|digit|underscore)* | string



(* Rules *)

rule  token = parse
    | whitespace+   
       {token lexbuf}
    | constants as temp
       {ConstantToken(temp)}
    | integer as temp
       {IntegerToken( int_of_string temp)}
    | variables as temp
        {VariableToken(temp)}
    | eof 
        {EOF}
    | greater  
        {GreaterToken}
    | lesser  
        {LesserToken}
    | notequal  
        {NotEqualToken}
    | combine  
        {CombineToken}
    | cut  
        {CutToken}
    | endclause  
        {EndClauseToken}
    | conditional  
        {ConditionalToken}
    | comma  
        {CommaToken}
    | leftpar  
        {LeftParToken}
    | rightpar  
        {RightParToken}
    | leftbrac  
        {LeftBracToken}
    | rightbrac  
        {RightBracToken}
    | equal  
        {EqualToken}
    | plus  
        {PlusToken}
    | minus  
        {MinusToken}
    | multi  
        {MultiToken}
    | div  
        {DivToken}
    
    | _ as temp
      { raise(NotValidToken temp) }

    
