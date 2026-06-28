make:
	ocamlc -c Syntax_tree.ml
	ocamlyacc Parser.mly
	ocamlc -c Parser.mli
	ocamlc -c Parser.ml
	ocamllex Lexer.mll
	ocamlc -c Lexer.ml
	ocamlc -c main.ml
	ocamlfind ocamlc -linkpkg -package unix -o main Syntax_tree.cmo Parser.cmo Lexer.cmo main.cmo

clean:
	rm -f Lexer.ml Parser.ml Parser.mli
	rm -f *.c*
	rm -f main
