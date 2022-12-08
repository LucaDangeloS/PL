%{
#include <stdio.h>
#include <string.h>
#define ERROR_HEADER "Error:"
#define 

extern int yylineno;
extern int yylex();
void yyerror (char const *);
%}

%define parse.error verbose
%union {
	char* valStr;
	char valChar;
	int valInt;
	float valFloat;
}


/* variables and assignation */
%token <valStr> VAR
%token <valStr> ASSIGN 

/* basic flux control */
/* While loop */
%token <valStr> WHILE DO END_WHILE
/* Conditional flow */
%token <valStr> IF THEN ELSE END_IF
/* For loop */
%token <valStr> FROM TO END_FOR

/* functions */
%token <valStr> PROCEDURE FUNCTION START RETURN END_PROCEDURE  END_FUNCTION 

/* data types definitions */
%token <valStr> INT_T REAL_T STRING_T BOOL_T
%token <valStr> REGISTER_T END_REGISTER_T

/* data types */
%token <valInt> INT
%token <valFloat> REAL
%token <valStr> STRING
%token <valStr> COLON
%token <valChar> CHAR

/* basic math */
%token <valStr> PLUS MINUS MULT DIV MOD POW

/* basic logic */
%token <valStr> EQ NEQ

/* basic I/O */
%token <valStr> PRINT READ




%start S

%%
S :   
	;

F : ASSIGN {printf("S -> ASSIGN\n");}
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
| CHAR          {printf("S -> CHAR (%c)\n", $1);}
;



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


