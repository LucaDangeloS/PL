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
S :   S F
	| F
	;

F : ASSIGN {printf("S -> ASSIGN\n");}
| WHILE S         {printf("S -> WHILE\n");}
| DO S            {printf("S -> DO\n");}
| END_WHILE S     {printf("S -> END_WHILE\n");}
| IF S            {printf("S -> IF\n");}
| THEN S          {printf("S -> THEN\n");}
| ELSE S          {printf("S -> ELSE\n");}
| END_IF S        {printf("S -> END_IF\n");}
| FROM S          {printf("S -> FROM\n");}
| TO S            {printf("S -> TO\n");}
| END_FOR S       {printf("S -> END_FOR\n");}
| RETURN S        {printf("S -> RETURN\n");}
| PROCEDURE S     {printf("S -> PROCEDURE\n");}
| FUNCTION S      {printf("S -> FUNCTION\n");}
| START S         {printf("S -> START\n");}
| END_PROCEDURE S {printf("S -> END_PROCEDURE\n");}
| END_FUNCTION S  {printf("S -> END_FUNCTION\n");}
| INT_T S         {printf("S -> INT_T\n");}
| REAL_T S        {printf("S -> REAL_T\n");}
| STRING_T S      {printf("S -> STRING_T\n");}
| BOOL_T S        {printf("S -> BOOL_T\n");}
| REGISTER_T S    {printf("S -> REGISTER_T\n");}
| END_REGISTER_T S {printf("S -> END_REGISTER_T\n");}
| PRINT S         {printf("S -> PRINT\n");}
| READ S          {printf("S -> READ\n");}
| VAR S           {printf("S -> VAR\n");}
| ASSIGN S        {printf("S -> ASSIGN\n");}
| PLUS S          {printf("S -> PLUS\n");}
| MINUS S         {printf("S -> MINUS\n");}
| MULT S          {printf("S -> MULT\n");}
| DIV S           {printf("S -> DIV\n");}
| MOD S           {printf("S -> MOD\n");}
| POW S           {printf("S -> POW\n");}
| EQ S            {printf("S -> EQ\n");}
| NEQ S           {printf("S -> NEQ\n");}
| INT S           {printf("S -> INT\n");}
| REAL S          {printf("S -> REAL\n");}
| STRING S        {printf("S -> STRING\n");}
| COLON S         {printf("S -> COLON\n");}
| CHAR S          {printf("S -> CHAR\n");}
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


