%{
#include <stdlib.h>
#include "temperatura.tab.h"
%}
entero "-"?[0-9]+
real "-"?[0-9]+"."[0-9]+
%%
C {return CENTIGRADOS;}
F {return FARENHEIT;}
"/" {yylval.valChar = '/'; return BARRA;}
{entero} {yylval.valInt = atoi(yytext); return ENTERO;}
{real} {yylval.valFloat = atof(yytext); return VALOR_TEMPERATURA;}
. ;
\n ;
%%
