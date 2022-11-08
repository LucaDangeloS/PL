%{
#include <stdlib.h>
#include <string.h>
#include "final.tab.h"
#include <ctype.h>
%}

conjuncion (?i:"mi"s?|"son"|"es")|":"|","|"y"|"tengo"
ingredientes (?i:"ingrediente"s?)
utensilios (?i:"utensilio"s?)
numero [0-9]+
tiempo (?i:"tiempo"|"minuto"s?)
cantidad (?i:"poco"s?|"medio"|"mucho"s?|"bastante"s?)
dificultad (?i:"fácil"|"medio"|"difícil"|"gournet"|"abuela")
palabra [^\<\>\t\n,."y"" "]+
espacio [ ]+
punto "\."
eol \n

%%

{conjuncion} {return CONJUNCION;}
{ingredientes} {return INGREDIENTES;}
{utensilios} {return UTENSILIOS;}
{numero} {yylval.valInt = atoi(yytext);return NUMERO;}
{tiempo} {yylval.valString = strdup(yytext); return TIEMPO;}
{cantidad} {yylval.valString = strdup(yytext); return CANTIDAD;}
{dificultad} {return DIFICULTAD; }
{palabra} {yylval.valString = strdup(yytext); return PALABRA;}
{espacio} ;
{punto} ;
{eol} {return EOL;}

%%
