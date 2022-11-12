%{
#include <string.h>
#include <stdlib.h>
#include "practica2.tab.h"
%}
%option yylineno
cabecera "<?".+"?>"
comentario "<!--".+"-->"
cerrar	"</"[A-ZÁÉÍÓÚÜÑa-záéíóúüñ0-9]+">" 
abrir     "<"[ A-ZÁÉÍÓÚÜÑa-záéíóúüñ0-9]+">"
cuerpo [ A-ZÁÉÍÓÚÜÑa-záéíóúüñ0-9]+
%%
{cabecera} {yylval.valString = strdup(yytext); return CABECERA;}
{comentario} {yylval.valString = strdup(yytext);}
{cerrar} {yylval.valString = strdup(yytext+2); return CERRAR;}
{abrir} {yylval.valString = strdup(yytext+1); return ABRIR;}
{cuerpo} {yylval.valString = strdup(yytext); return CUERPO;}

. ;
\n ;



