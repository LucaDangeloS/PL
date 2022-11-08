%{
#include <stdlib.h>
#include <string.h>
#include "final.tab.h"
#include <ctype.h>
%}

conjuncion (?i:"mi"s?|"son"|"es")|":"|","|"y"
ingredientes (?i:"ingrediente"s?)
utensilios (?i:"utensilio"s?)
tengo (?i:"tengo"|"dispongo"|"dispongo de")
palabra [^\<\>\t\n,."y"" "]+
espacio [ ]+
punto "\."
eol \n

%%

{conjuncion} {return CONJUNCION;}
{ingredientes} {return INGREDIENTES;}
{utensilios} {return UTENSILIOS;}
{tengo} {return TENGO;}
{palabra} {yylval.valString = strdup(yytext); return PALABRA;}
{espacio} ;
{punto} ;
{eol} {return EOL;}

%%
