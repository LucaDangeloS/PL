%{
#include "symbols.h"
#include "practicaFinal.tab.h"
%}

/* basic definitions */
digit   [0-9]
letter  [a-zA-Z]
tilde_letter [ÁÀáàÉÈéèÍÌíìÓÒóòÚÙúùÑñ]
white_space [ \t]
sex [\n]
quote ["]
simple_quote [']
colon ":"
semicolon [;]
word [0-9a-zA-Z_]*


/* variables and assignation */
SYMBOL          {letter}+{word}
ASSIGN          "<-"

/* basic flux control */
WHILE           (?i:WHILE)
DO              (?i:DO)
END_WHILE       (?i:END_WHILE)
IF              (?i:IF)
THEN            (?i:THEN)
ELSE            (?i:ELSE)
END_IF          (?i:END_IF)
FROM            (?i:FROM)
TO              (?i:TO)
END_FOR         (?i:END_FOR)
RETURN          (?i:RETURN)
CASE            (?i:CASE)
END_CASE        (?i:END_CASE)
DEFAULT         (?i:DEFAULT)

/* functions */
PROCEDURE       (?i:PROCEDURE)
FUNCTION        (?i:FUNCTION)
START           (?i:START)
END_PROCEDURE   (?i:END_PROCEDURE)
END_FUNCTION    (?i:END_FUNCTION)

/* data types definitions */
INT_T           (?i:INTEGER)
REAL_T          (?i:REAL)
STRING_T        (?i:STRING)
LOGIC_T         (?i:BOOL)
REGISTER_T      (?i:REGISTER)
END_REGISTER_T  (?i:END_REGISTER)
CHAR_T          (?i:CHAR)

/* data types */
INT             {digit}+
REAL            {digit}+\.{digit}+
STRING          {quote}({word}|{white_space}|{EQ}|{NEQ})*{quote}
LOGIC           (?i:TRUE)|(?i:FALSE)
CHAR            {simple_quote}{letter}{simple_quote}

/* basic math */
PLUS    "+"
MINUS   "-"
MULT    "*"
DIV     "/"
MOD     (?i:MOD)
POW     "^"

/* basic logic */
EQ      "="
NEQ     "<>"
GT      ">"
LT      "<"
GTEQ    ">="
LTEQ    "<="
AND    (?i:AND)
OR     (?i:OR)
NOT    (?i:NOT)

/* basic I/O */
PRINT   (?i:PRINT)
READ    (?i:READ)

/* misc */
COMMENT (\/\*)({word}|{white_space}|{sex})*(\*\/)
LPAREN [\(]
RPAREN [\)]
COMMA  [,]

%%
{DO}            { ECHO;return DO;}
{WHILE}         { ECHO;return WHILE;}
{END_WHILE}     { ECHO;return END_WHILE;}
{IF}            { ECHO;return IF;}
{THEN}          { ECHO;return THEN;}
{ELSE}          { ECHO;return ELSE;}
{END_IF}        { ECHO;return END_IF;}
{FROM}          { ECHO;return FROM;}
{TO}            { ECHO;return TO;}
{END_FOR}       { ECHO;return END_FOR;}
{CASE}          { ECHO;return CASE;}
{END_CASE}      { ECHO;return END_CASE;}
{DEFAULT}       { ECHO;return DEFAULT;}
{RETURN}        { ECHO;return RETURN;}
{PROCEDURE}     { ECHO;return PROCEDURE;}
{FUNCTION}      { ECHO;return FUNCTION;}
{START}         { ECHO;return START;}
{END_PROCEDURE} { ECHO;return END_PROCEDURE;}
{END_FUNCTION}  { ECHO;return END_FUNCTION;}
{INT_T}         { ECHO;return INT_T;}
{REAL_T}        { ECHO;return REAL_T;}
{STRING_T}      { ECHO;return STRING_T;}
{LOGIC_T}       { ECHO;return LOGIC_T;}
{REGISTER_T}    { ECHO;return REGISTER_T;}
{END_REGISTER_T} { ECHO;return END_REGISTER_T;}
{CHAR_T}        { ECHO;return CHAR_T;}
{PRINT}         { ECHO;return PRINT;}
{READ}          { ECHO;return READ;}
{ASSIGN}        { ECHO;return ASSIGN;}
{PLUS}          { ECHO;return PLUS;}
{MINUS}         { ECHO;return MINUS;}
{COMMENT}       { ECHO; yylineno+=checkOcurrences(yytext,'\n'); yylval.valStr = strdup(yytext); return COMMENT;}
{MULT}          { ECHO;return MULT;}
{DIV}           { ECHO;return DIV;}
{MOD}           { ECHO;return MOD;}
{POW}           { ECHO;return POW;}
{EQ}            { ECHO;return EQ;}
{NEQ}           { ECHO;return NEQ;}
{GT}            { ECHO;return GT;}
{LT}            { ECHO;return LT;}
{GTEQ}          { ECHO;return GTEQ;}
{LTEQ}          { ECHO;return LTEQ;}
{AND}           { ECHO;return AND;}
{OR}            { ECHO;return OR;}
{NOT}           { ECHO;return NOT;}
{CHAR}          { ECHO;yylval.valChar = yytext[0]; return CHAR;}
{LOGIC}         { ECHO;yylval.valBool = (strcasecmp(yytext, "TRUE") == 0); return LOGIC;}
{SYMBOL}        { ECHO;yylval.valStr = strdup(yytext); return SYMBOL;}
{INT}           { ECHO;yylval.valInt = atoi(yytext); return INT;}
{REAL}          { ECHO;yylval.valFloat = atof(yytext); return REAL;}
{STRING}        { ECHO;yytext[strlen(yytext)-1] = '\0'; yylval.valStr = strdup(yytext+1); return STRING;}
{colon}         { ECHO;return COLON;}
{LPAREN}        { ECHO;return LPAREN;}
{RPAREN}        { ECHO;return RPAREN;}
{COMMA}         { ECHO;return COMMA;}
{tilde_letter}  {}
EOF             { return 0; }
\n              { yylineno++; }
.               {}
%%

// {CHARACTER}     {yylval.valChar = yytext[1]; return CHARACTER;}
// {COMMENT}       {return COMMENT;}