%{
#include <stdlib.h>
#include "y.tab.h"
%}

%%
[0-9]+(\.[0-9]+)?  { yylval.num = strtod(yytext, NULL); return NUMBER; }
[ \t\r]+            { /* Пропускаємо пробіли. */ }
\n                  { return '\n'; }
[-+*/()]            { return yytext[0]; }
.                   { return INVALID; }
<<EOF>>             {
    /* Обробляємо останній вираз навіть без Enter наприкінці файла. */
    static int done = 0;
    if (done) return 0;
    done = 1;
    return '\n';
}
%%

int yywrap(void) { return 1; }
