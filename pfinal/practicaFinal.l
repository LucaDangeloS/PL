%{
#include <stdlib.h>
#include "practicaFinal.tab.h"
%}

/* basic definitions */
digit   [0-9]
letter  [a-zA-Z]
tilde_letters [ÁÀáàÉÈéèÍÌíìÓÒóòÚÙúùÑñ]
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
INT_T           (?i:INTEGER)
REAL_T          (?i:REAL)
STRING_T        (?i:STRING)
BOOL_T          (?i:BOOL)
REGISTER_T      (?i:REGISTER)
END_REGISTER_T  (?i:END_REGISTER)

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
\n              { yylineno++; }
.               {}
%%
