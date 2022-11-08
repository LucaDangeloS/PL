%{
#include <stdio.h>

void yyerror (char const *);
%}
%token <valString> CERRAR
%token <valString> ABRIR
%start S
%%

S : CERRAR {printf("Abierto  C\n");}
	
%%
