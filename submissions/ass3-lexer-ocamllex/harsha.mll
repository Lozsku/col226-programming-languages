{open Printf}



let smallletters = ['a' - 'z']

let quotes = '\''

let commas=','


let curlbracket=['}' '{']

let scoreunder = '_'

let normalspace = ['\t' ' ' '\r' '\n']



let normalbracket=['[' ']']


let number = ['0' - '9']

let numberexceptzero = ['1' - '9']


let squarebracket=[')' '(']




let constantstr = "\"" ([^'"']* | "\\\"")* "\""


let alphabet=['a' - 'z' 'A' - 'Z' ]



let constantint =  ('0'+ ['1' - '9'] number* | numberexceptzero number*) 




rule  token = parse

  

  | curlbracket | squarebracket | normalbracket
    {printf 
    
    "Brackets: %s\n" (Lexing.lexeme lexbuf);
    
    token lexbuf } 


  | "^"
  {printf 
  
  "String op: %s\n" (Lexing.lexeme lexbuf);
  
    token lexbuf } 


  | "let"| "in"| "for" | "while" | "if" | "else" | "then" | "end"
    {printf 

    "keywords: %s\n" (Lexing.lexeme lexbuf);
    
     token lexbuf }

  | commas
     {printf
      "commas: %s\n" (Lexing.lexeme lexbuf); 
      
      token lexbuf }

  | "+" |"-" |"*" |"/" 
    {printf
    
     "Arithmetic op: %s\n" (Lexing.lexeme lexbuf); 
     
     token lexbuf }


     
  | "and" | "or" |"not" |"xor" |"||" |"&&"
    {printf
    
     "Boolean op: %s\n" (Lexing.lexeme lexbuf);
     
      token lexbuf }

  

  | ">" | "<" |">=" |"<=" |"=" |"!="
    {printf 
    
    "Comparison op: %s\n" (Lexing.lexeme lexbuf);
    
     token lexbuf } 
  | '0'+
    { printf 
    "integer const: 0\n"; 
    
    token lexbuf }

  | constantstr 
    { printf 
    
    " constantstring: %s\n" (Lexing.lexeme lexbuf);
    
     token lexbuf }
  
   
  | "^"
    {printf 
    
    "String op: %s\n" (Lexing.lexeme lexbuf);
    
     token lexbuf } 

  |  "true" | "false"
     
    {printf 
    "boolean const: %s\n" (Lexing.lexeme lexbuf);
    
     token lexbuf }
  

  | constantint
      {     let lexeme = Lexing.lexeme lexbuf in
    let processed_lexeme = 
        if String.length lexeme > 1 then
            let rec trim_zeros idx =
                if idx < String.length lexeme && lexeme.[idx] = '0' then
                    trim_zeros (idx + 1)
                else
                    String.sub lexeme idx (String.length lexeme - idx)
            in
            trim_zeros 0
        else
            lexeme
    in
    printf "Integer constant: %s\n" processed_lexeme; 
    token lexbuf }

 
  | (smallletters | scoreunder) (smallletters|number | alphabet | quotes | scoreunder)*
      { printf "identifiers: %s\n" (Lexing.lexeme lexbuf); token lexbuf }
  | normalspace+ 
      { token lexbuf }  

  | number+ (smallletters | alphabet | scoreunder)*
    { printf "Error '%s'\n" (Lexing.lexeme lexbuf); exit 1 }
  | eof
      { printf 
      
      "Lexical Analysis done \n";
      
       exit 0 }
  
  | _
      { printf "Error '%s'\n" (Lexing.lexeme lexbuf); exit 1 }
