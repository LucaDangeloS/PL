%{
#include <stdlib.h>
#include "practica2.tab.h"
%}
header "<?xml".+"?>"
comment "<!--".+"-->"
symbols [?!¿¡:;>/\\\.\-_'" ]
word [{symbols}a-zA-Z0-9ÁÀáàÉÈéèÍÌíìÓÒóòÚÙúùÑñ]*
tag_name [a-zA-Z0-9\-_]+
tag_begin_opening "<"
content {word}
tag_end_opening "</"
tag_closing ">"
tag_begin {tag_begin_opening}{tag_name}{tag_closing}
tag_end {tag_end_opening}{tag_name}{tag_closing}
malformed_tag   "<".
%%
{tag_begin}     {yytext[strlen(yytext)-1] = '\0'; yylval.valStr = strdup(yytext+1); return TAG_BEGIN;}
{tag_end}       {yytext[strlen(yytext)-1] = '\0'; yylval.valStr = strdup(yytext+2); return TAG_END;}
{comment}       {yylval.valStr = strdup(yytext); return COMMENT;}
{header}        {yylval.valStr = strdup(yytext); return HEADER;}
{malformed_tag} {yylval.valStr = strdup(yytext); return MALFORMED_TAG;}
{content}       {yylval.valStr = strdup(yytext); return TAG_CONTENT;}
\n              { yylineno++; }
.               {}
%%
