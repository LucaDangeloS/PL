%{
#include <stdio.h>
#include <string.h>
#define ERROR_HEADER "Error:"

extern int yylineno;
extern int yylex();
void yyerror (char const *);
%}

%define parse.error verbose
%union {
	char* valStr;
	char valChar;
	int valInt;
	float valReal;
}
%token <valStr> ASSIGN 
%token <valStr> WHILE
%token <valStr> DO
%token <valStr> END_WHILE
%token <valStr> IF
%token <valStr> THEN
%token <valStr> ELSE
%token <valStr> END_IF
%token <valStr> FROM
%token <valStr> TO
%token <valStr> END_FOR
%token <valStr> RETURN
%token <valStr> PROCEDURE
%token <valStr> FUNCTION
%token <valStr> START
%token <valStr> END_PROCEDURE
%token <valStr> END_FUNCTION
%token <valStr> INT_T
%token <valStr> REAL_T
%token <valStr> STRING_T
%token <valStr> BOOL_T
%token <valStr> REGISTER_T
%token <valStr> END_REGISTER_T
%token <valStr> PRINT
%token <valStr> READ
%token <valStr> VAR
%token <valStr> PLUS
%token <valStr> MINUS
%token <valStr> MULT
%token <valStr> DIV
%token <valStr> MOD
%token <valStr> POW
%token <valStr> EQ
%token <valStr> NEQ
%token <valStr> INT
%token <valStr> REAL
%token <valStr> STRING
%token <valStr> COLON
%token <valStr> CHAR
%start S

%%

S : ASSIGN {printf("S -> ASSIGN\n");}
| WHILE         {printf("S -> WHILE\n");}
| DO            {printf("S -> DO\n");}
| END_WHILE     {printf("S -> END_WHILE\n");}
| IF            {printf("S -> IF\n");}
| THEN          {printf("S -> THEN\n");}
| ELSE          {printf("S -> ELSE\n");}
| END_IF        {printf("S -> END_IF\n");}
| FROM          {printf("S -> FROM\n");}
| TO            {printf("S -> TO\n");}
| END_FOR       {printf("S -> END_FOR\n");}
| RETURN        {printf("S -> RETURN\n");}
| PROCEDURE     {printf("S -> PROCEDURE\n");}
| FUNCTION      {printf("S -> FUNCTION\n");}
| START         {printf("S -> START\n");}
| END_PROCEDURE {printf("S -> END_PROCEDURE\n");}
| END_FUNCTION  {printf("S -> END_FUNCTION\n");}
| INT_T         {printf("S -> INT_T\n");}
| REAL_T        {printf("S -> REAL_T\n");}
| STRING_T      {printf("S -> STRING_T\n");}
| BOOL_T        {printf("S -> BOOL_T\n");}
| REGISTER_T    {printf("S -> REGISTER_T\n");}
| END_REGISTER_T {printf("S -> END_REGISTER_T\n");}
| PRINT         {printf("S -> PRINT\n");}
| READ          {printf("S -> READ\n");}
| VAR           {printf("S -> VAR\n");}
| ASSIGN        {printf("S -> ASSIGN\n");}
| PLUS          {printf("S -> PLUS\n");}
| MINUS         {printf("S -> MINUS\n");}
| MULT          {printf("S -> MULT\n");}
| DIV           {printf("S -> DIV\n");}
| MOD           {printf("S -> MOD\n");}
| POW           {printf("S -> POW\n");}
| EQ            {printf("S -> EQ\n");}
| NEQ           {printf("S -> NEQ\n");}
| INT           {printf("S -> INT\n");}
| REAL          {printf("S -> REAL\n");}
| STRING        {printf("S -> STRING\n");}
| COLON         {printf("S -> COLON\n");}
| CHAR          {printf("S -> CHAR\n");}

%%
int main(int argc, char *argv[]) {
extern FILE *yyin;
char* output;

	switch (argc) {
		case 1:
			yyin=stdin;
			yyparse();
			break;
		case 3:
			output = argv[2];
			freopen(output, "a+", stdout); 
		case 2:
			yyin = fopen(argv[1], "r");
			if (yyin == NULL) {
				printf("ERROR: No se ha podido abrir el fichero.\n");
			}
			else {
				yyparse();
				fclose(yyin);
			}
			break;
		default: printf("ERROR: Demasiados argumentos.\nSintaxis: %s [fichero_entrada]\n\n", argv[0]);
	}

	return 0;
}
void yyerror (char const *message) { fprintf (stderr, "%s\n", message);}


