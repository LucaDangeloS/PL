%{
#include "symbols.h"
#include "practicaFinal.tab.h"

# define YYDEBUG 0

#define debug(rule, text, line) \
  { \
    if (YYDEBUG) \
    printf("Matched rule %s: %s at line %d\n", rule, text, line); \
  }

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
{DO}            { debug("DO",yytext,yylineno);return DO;}
{WHILE}         { debug("WHILE",yytext,yylineno);return WHILE;}
{END_WHILE}     { debug("END_WHILE",yytext,yylineno);return END_WHILE;}
{IF}            { debug("IF",yytext,yylineno);return IF;}
{THEN}          { debug("THEN",yytext,yylineno);return THEN;}
{ELSE}          { debug("ELSE",yytext,yylineno);return ELSE;}
{END_IF}        { debug("END_IF",yytext,yylineno);return END_IF;}
{FROM}          { debug("FROM",yytext,yylineno);return FROM;}
{TO}            { debug("TO",yytext,yylineno);return TO;}
{END_FOR}       { debug("END_FOR",yytext,yylineno);return END_FOR;}
{RETURN}        { debug("RETURN",yytext,yylineno);return RETURN;}
{PROCEDURE}     { debug("PROCEDURE",yytext,yylineno);return PROCEDURE;}
{FUNCTION}      { debug("FUNCTION",yytext,yylineno);return FUNCTION;}
{START}         { debug("START",yytext,yylineno);return START;}
{END_PROCEDURE} { debug("END_PROCEDURE",yytext,yylineno);return END_PROCEDURE;}
{END_FUNCTION}  { debug("END_FUNCTION",yytext,yylineno);return END_FUNCTION;}
{INT_T}         { debug("INT_T",yytext,yylineno);return INT_T;}
{REAL_T}        { debug("REAL_T",yytext,yylineno);return REAL_T;}
{STRING_T}      { debug("STRING_T",yytext,yylineno);return STRING_T;}
{LOGIC_T}       { debug("LOGIC_T",yytext,yylineno);return LOGIC_T;}
{REGISTER_T}    { debug("REGISTER_T",yytext,yylineno);return REGISTER_T;}
{END_REGISTER_T} { debug("END_REGISTER_T",yytext,yylineno);return END_REGISTER_T;}
{CHAR_T}        { debug("CHAR_T",yytext,yylineno);return CHAR_T;}
{PRINT}         { debug("PRINT",yytext,yylineno);return PRINT;}
{READ}          { debug("READ",yytext,yylineno);return READ;}
{ASSIGN}        { debug("ASSIGN",yytext,yylineno);return ASSIGN;}
{PLUS}          { debug("PLUS",yytext,yylineno);return PLUS;}
{MINUS}         { debug("MINUS",yytext,yylineno);return MINUS;}
{COMMENT}       { debug("COMMENT",yytext,yylineno); yylineno+=checkOcurrences(yytext,'\n'); yylval.valStr = strdup(yytext); return COMMENT;}
{MULT}          { debug("MULT",yytext,yylineno);return MULT;}
{DIV}           { debug("DIV",yytext,yylineno);return DIV;}
{MOD}           { debug("MOD",yytext,yylineno);return MOD;}
{POW}           { debug("POW",yytext,yylineno);return POW;}
{EQ}            { debug("EQ",yytext,yylineno);return EQ;}
{NEQ}           { debug("NEQ",yytext,yylineno);return NEQ;}
{GT}            { debug("GT",yytext,yylineno);return GT;}
{LT}            { debug("LT",yytext,yylineno);return LT;}
{GTEQ}          { debug("GTEQ",yytext,yylineno);return GTEQ;}
{LTEQ}          { debug("LTEQ",yytext,yylineno);return LTEQ;}
{AND}           { debug("AND",yytext,yylineno);return AND;}
{OR}            { debug("OR",yytext,yylineno);return OR;}
{NOT}           { debug("NOT",yytext,yylineno);return NOT;}
{CHAR}          { debug("CHAR",yytext,yylineno);yylval.valChar = yytext[0]; return CHAR;}
{LOGIC}         { debug("LOGIC",yytext,yylineno);yylval.valBool = (strcasecmp(yytext, "TRUE") == 0); return LOGIC;}
{SYMBOL}        { debug("SYMBOL",yytext,yylineno);yylval.valStr = strdup(yytext); return SYMBOL;}
{INT}           { debug("INT",yytext,yylineno);yylval.valInt = atoi(yytext); return INT;}
{REAL}          { debug("REAL",yytext,yylineno);yylval.valFloat = atof(yytext); return REAL;}
{STRING}        { debug("STRING",yytext,yylineno);yytext[strlen(yytext)-1] = '\0'; yylval.valStr = strdup(yytext+1); return STRING;}
{colon}         { debug("colon",yytext,yylineno);return COLON;}
{LPAREN}        { debug("LPAREN",yytext,yylineno);return LPAREN;}
{RPAREN}        { debug("RPAREN",yytext,yylineno);return RPAREN;}
{COMMA}         { debug("COMMA",yytext,yylineno);return COMMA;}
{tilde_letter}  {}
EOF             { return 0; }
\n              { yylineno++; }
.               {}
%%

// {CHARACTER}     {yylval.valChar = yytext[1]; return CHARACTER;}
// {COMMENT}       {return COMMENT;}