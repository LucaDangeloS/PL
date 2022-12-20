%{
#include "practicaFinal.tab.h"
%}

/* basic definitions */
digit   [0-9]
letter  [a-zA-Z]
tilde_letter [ÁÀáàÉÈéèÍÌíìÓÒóòÚÙúùÑñ]
white_space [ \t]
quote ["]
simple_quote [']
colon [:]
underscore [_]
word [{digit}{letter}{underscore}]*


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
STRING          {quote}({word}|{white_space})*{quote}
LOGIC           (?i:TRUE)|(?i:FALSE)
CHARACTER       ({simple_quote}{letter}{simple_quote})|({quote}{letter}{quote})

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

/* basic I/O */
PRINT   (?i:PRINT)
READ    (?i:READ)

/* misc */
COMMENT (\/\*)({word}|{white_space})*(\*\/)
WORD   {word}
LPAREN [\(]
RPAREN [\)]
COMMA  [,]

%%
{DO}            {return DO;}
{WHILE}         {return WHILE;}
{END_WHILE}     {return END_WHILE;}
{IF}            {return IF;}
{THEN}          {return THEN;}
{ELSE}          {return ELSE;}
{END_IF}        {return END_IF;}
{FROM}          {return FROM;}
{TO}            {return TO;}
{END_FOR}       {return END_FOR;}
{RETURN}        {return RETURN;}
{PROCEDURE}     {return PROCEDURE;}
{FUNCTION}      {return FUNCTION;}
{START}         {return START;}
{END_PROCEDURE} {return END_PROCEDURE;}
{END_FUNCTION}  {return END_FUNCTION;}
{INT_T}         {return INT_T;}
{REAL_T}        {return REAL_T;}
{STRING_T}      {return STRING_T;}
{LOGIC_T}       {return LOGIC_T;}
{REGISTER_T}    {return REGISTER_T;}
{END_REGISTER_T} {return END_REGISTER_T;}
{CHAR_T}        {return CHAR_T;}
{PRINT}         {return PRINT;}
{READ}          {return READ;}
{ASSIGN}        {return ASSIGN;}
{PLUS}          {return PLUS;}
{MINUS}         {return MINUS;}
{COMMENT}       {return COMMENT;}
{MULT}          {return MULT;}
{DIV}           {return DIV;}
{MOD}           {return MOD;}
{POW}           {return POW;}
{EQ}            {return EQ;}
{NEQ}           {return NEQ;}
{LOGIC}         {yylval.valBool = (strcasecmp(yytext, "TRUE") == 0); return LOGIC;}
{SYMBOL}        {yylval.valStr = strdup(yytext); return SYMBOL;}
{INT}           {yylval.valInt = atoi(yytext); return INT;}
{REAL}          {yylval.valFloat = atof(yytext); return REAL;}
{STRING}        {yytext[strlen(yytext)-1] = '\0'; yylval.valStr = strdup(yytext+1); return STRING;}
{colon}         {return COLON;}
{LPAREN}        {return LPAREN;}
{RPAREN}        {return RPAREN;}
{COMMA}         {return COMMA;}
{WORD}          {yylval.valStr = strdup(yytext); return WORD;}
{tilde_letter}  {}
\n              { yylineno++; }
EOF             { return 0; }
.               {}
%%

// {CHARACTER}     {yylval.valChar = yytext[1]; return CHARACTER;}
// {COMMENT}       {return COMMENT;}