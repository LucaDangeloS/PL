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
S : F S
	| F
;

F : START       	{printf("START(START)\n");}
	| WHILE         {printf("WHILE(WHILE)\n");}
	| DO            {printf("DO(DO)\n");}
	| END_WHILE     {printf("END_WHILE(END_WHILE)\n");}
	| IF            {printf("IF(IF)\n");}
	| THEN          {printf("THEN(THEN)\n");}
	| ELSE          {printf("ELSE(ELSE)\n");}
	| END_IF        {printf("END_IF(END_IF)\n");}
	| FROM          {printf("FROM(FROM)\n");}
	| TO            {printf("TO(TO)\n");}
	| END_FOR       {printf("END_FOR(END_FOR)\n");}
	| RETURN        {printf("RETURN(RETURN)\n");}
	| PROCEDURE     {printf("PROCEDURE(PROCEDURE)\n");}
	| FUNCTION      {printf("FUNCTION(FUNCTION)\n");}
	| END_PROCEDURE {printf("END_PROCEDURE(END_PROCEDURE)\n");}
	| END_FUNCTION  {printf("END_FUNCTION(END_FUNCTION)\n");}
	| INT_T         {printf("INT_T(INT)\n");}
	| REAL_T        {printf("REAL_T(REAL)\n");}
	| STRING_T      {printf("STRING_T(STRING)\n");}
	| BOOL_T        {printf("BOOL_T(BOOL)\n");}
	| REGISTER_T    {printf("REGISTER_T(REGISTER)\n");}
	| END_REGISTER_T {printf("END_REGISTER_T(END_REGISTER)\n");}
	| PRINT         {printf("PRINT(PRINT)\n");}
	| READ          {printf("READ(READ)\n");}
	| VAR           {printf("VAR(%s)\n",$1);}
	| ASSIGN        {printf("ASSIGN(<-)\n");}
	| PLUS          {printf("PLUS(*)\n");}
	| MINUS         {printf("MINUS(-)\n");}
	| MULT          {printf("MULT(*)\n");}
	| DIV           {printf("DIV(/)\n");}
	| MOD           {printf("MOD(mod)\n");}
	| POW           {printf("POW(^)\n");}
	| EQ            {printf("EQ(=)\n");}
	| NEQ           {printf("NEQ(<>)\n");}
	| INT           {printf("INT(%d)\n",$1);}
	| REAL          {printf("REAL(%f)\n",$1);}
	| STRING        {printf("STRING(%s)\n",$1);}
	| COLON         {printf("COLON(\")\n");}
	| CHAR          {printf("CHAR(%c)\n", $1);}
	| PRINT			{printf("PRINT(PRINT)\n");}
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


