%{
#include <stdlib.h>
#include <string.h>
#include "final.tab.h"
#include <ctype.h>
%}

conjuncion ((?i:"mi"s?|"son"|"es"|"un"|"una"|"unos"|"unas"|"o")|":"|","|"y"):?
ingredientes (?i:"ingrediente"s?):?
utensilios (?i:"utensilio"s?):?
tengo (?i:"tengo"|"dispongo"|"dispongo de"):?
quiero (?i:"quiero"|"deseo"|"hacer"):?
negacion (?i:"no"|"ni")
numero [0-9]+
tiempo (?i:"tiempo")
minutos (?i:"minuto"s?|"m"|"min")
horas (?i:"hora"s?|"h")

pocaCantidad (?i:"poco"s?)
muchaCantidad (?i:"mucho"s?)
bastanteCantidad (?i:"bastante"s?)
demasiadaCantidad (?i:"demasiado"s?)

dificultadBaja (?i:"facil"|"baj"(o|a)|"poca")
dificultadMedia (?i:"medi"(o|a)|"moderad"(o|a))
dificultadAlta (?i:"alt"(o|a)|"dificil"|"complicada"|"expert"(o|a))
dificultad (?i:"dificultad"|"nivel")

palabra [^\<\>\t\n,."y"" "]+
espacio [ ]+
punto "\."
eol \n

%%

{conjuncion} {return CONJUNCION;}
{ingredientes} {return INGREDIENTES;}
{utensilios} {return UTENSILIOS;}
{tengo} {return TENGO;}
{quiero} {return QUIERO;}
{negacion} {return NEGACION;}
{numero} {yylval.valInt = atoi(yytext);return NUMERO;}

{tiempo} {return TIEMPO;}
{minutos} {return MINUTOS;}
{horas} {return HORAS;}
{pocaCantidad} {return POCACANTIDAD;}
{muchaCantidad} {return MUCHACANTIDAD;}
{bastanteCantidad} {return BASTANTECANTIDAD;}
{demasiadaCantidad} {return DEMASIADACANTIDAD;}

{dificultadBaja} {return DIFICULTADBAJA;}
{dificultadMedia} {return DIFICULTADMEDIA;}
{dificultadAlta} {return DIFICULTADALTA;}
{dificultad} {return DIFICULTAD; }

{palabra} {yylval.valString = strdup(yytext); return PALABRA;}
{espacio} ;
{punto} ;
{eol} {return EOL;}

%%
