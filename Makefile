calc: lexer.l parser.y
	yacc -d parser.y
	lex lexer.l
	cc y.tab.c lex.yy.c -o calc

.PHONY: run clean

run: calc
	./calc

clean:
	rm -f calc y.tab.c y.tab.h lex.yy.c y.output
