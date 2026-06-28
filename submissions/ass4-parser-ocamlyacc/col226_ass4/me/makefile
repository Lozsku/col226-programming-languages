make:
	ocamlc -c Ast.ml
	ocamlyacc Parser.mly
	ocamlc -c Parser.mli
	ocamlc -c Parser.ml
	ocamllex Lexer.mll
	ocamlc -c Lexer.ml
	ocamlc -o main Ast.ml Parser.ml Lexer.ml main.ml

clean:
	rm -f Lexer.ml Parser.ml Parser.mli
	rm -f *.c*
	rm -f main
