%{
#include <stdlib.h>
#include "practicaFinal.tab.h"
%}

/* basic definitions */
digit   [0-9]
letter  [a-zA-Z]
tilde_letters ÁÀáàÉÈéèÍÌíìÓÒóòÚÙúùÑñ
word [{digit}{letter}]*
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

/* basic data types */
INT             (?i:INTEGER)
REAL            (?i:REAL)
STRING          (?i:STRING)
BOOL            (?i:BOOL)
REGISTER        (?i:REGISTER)
END_REGISTER    (?i:END_REGISTER)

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
{MINUS}         {return ASSIGN;}
\n              { yylineno++; }
.               {}
%%
