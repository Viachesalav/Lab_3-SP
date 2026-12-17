%{
#include <stdio.h>

int yylex(void);
void yyerror(const char *message);
int failed = 0;
%}

%union { double num; }
%token <num> NUMBER
%token INVALID
%type <num> expr
%left '+' '-'
%left '*' '/'
%right UMINUS

%%
lines:
      /* порожній ввід */
    | lines '\n'
    | lines expr '\n'    { printf("= %.12g\n", $2); }
    | lines error '\n'   { yyerrok; }
    ;

expr:
      NUMBER                 { $$ = $1; }
    | '(' expr ')'           { $$ = $2; }
    | '-' expr %prec UMINUS  { $$ = -$2; }
    | expr '+' expr          { $$ = $1 + $3; }
    | expr '-' expr          { $$ = $1 - $3; }
    | expr '*' expr          { $$ = $1 * $3; }
    | expr '/' expr          {
          if ($3 == 0) { yyerror("division by zero"); YYERROR; }
          $$ = $1 / $3;
      }
    ;
%%

void yyerror(const char *message) {
    fprintf(stderr, "Error: %s\n", message);
    failed = 1;
}

int main(void) {
    setbuf(stdout, NULL);
    return yyparse() || failed;
}
