%{
#include <stdlib.h>
#include "practicaFinal.tab.h"
%}

/* basic definitions */
digit   [0-9]
letter  [a-zA-Z]
tilde_letter [ÁÀáàÉÈéèÍÌíìÓÒóòÚÙúùÑñ]
word [{digit}{letter}]+
quote ["]
colon [:]
/* variables and assignation */
VAR             {word}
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
BOOL_T          (?i:BOOL)
REGISTER_T      (?i:REGISTER)
END_REGISTER_T  (?i:END_REGISTER)

/* data types */
INT             {digit}+
REAL            {digit}+\.{digit}+
STRING          {quote}{word}{quote}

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


%%
{WHILE}         {return WHILE;}
{DO}            {return DO;}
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
{BOOL_T}        {return BOOL_T;}
{REGISTER_T}    {return REGISTER_T;}
{END_REGISTER_T} {return END_REGISTER_T;}
{PRINT}         {return PRINT;}
{READ}          {return READ;}
{ASSIGN}        {return ASSIGN;}
{PLUS}          {return PLUS;}
{MINUS}         {return MINUS;}
{MULT}          {return MULT;}
{DIV}           {return DIV;}
{MOD}           {return MOD;}
{POW}           {return POW;}
{EQ}            {return EQ;}
{NEQ}           {return NEQ;}

{INT}           {yylval.valInt = atoi(yytext); return INT;}
{REAL}          {yylval.valFloat = atof(yytext); return REAL;}
{VAR}           {yylval.valStr = strdup(yytext); return VAR;}

{STRING}        {yylval.valStr = strdup(yytext);return STRING;}

{colon}         {return COLON;}
{tilde_letter}  {return CHAR;}
{letter}        {yylval.valChar = yytext[0]; return CHAR;}
\n              { yylineno++; }
.               {}
%%
