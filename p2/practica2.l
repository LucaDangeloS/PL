%{
#include <stdlib.h>
#include "practica2.tab.h"
%}
word [a-zA-Z0-9\-_'" ]+
tag_begin_opening "<"
content ({word}|{tag_begin_opening}|{tag_end_opening}|{tag_end_opening})*
tag_content {word}
tag_end_opening "</"
tag_closing ">"
%%
{tag_begin_opening}{tag_content}{tag_closing}   {strcpy(yylval.valStr, yytext); return TAG_BEGIN;}
{tag_end_opening}{tag_content}{tag_closing}     {strcpy(yylval.valStr, yytext); return TAG_END;}
{content}                                       {strcpy(yylval.valStr, yytext); return TAG_CONTENT;}
. ;
\n ;
%%
