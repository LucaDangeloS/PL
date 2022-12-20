%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#define YYDEBUG 1
#define ERROR_HEADER "Error: "
#define WARNING_HEADER "Warning: "

extern int yylineno;
extern int yylex();
void yyerror (char const *);
 
char* initMainSegment();
char* methodSignatures;
char* identationLevel;
// symbol_table_t* active_symbol_table;
%}

%code requires {
	#include "utils.h"
}

%define parse.error verbose
%union {
	char* valStr;
	int valInt;
	float valFloat;
	char valChar;
	int valBool;
	symbol_t valSymbol;
	ARG_T arg_type;
}


/* variables and assignation */
%token <valStr> ASSIGN SYMBOL

/* basic flux control */
/* While loop */
%token <valStr> WHILE DO END_WHILE
/* Conditional flow */
%token <valStr> IF THEN ELSE END_IF
/* For loop */
%token <valStr> FROM TO END_FOR

/* functions */
%token <valStr> PROCEDURE FUNCTION START RETURN END_PROCEDURE END_FUNCTION 

/* data types definitions */
%token <valStr> INT_T REAL_T STRING_T LOGIC_T CHAR_T
%token <valStr> REGISTER_T END_REGISTER_T

/* data types */
%token <valInt> INT
%token <valFloat> REAL
%token <valStr> STRING
%token <valChar> CHAR
%token <valBool> LOGIC

/* basic math */
%token <valStr> PLUS MINUS MULT DIV MOD POW

/* basic logic */
%token <valStr> EQ NEQ

/* basic I/O */
%token <valStr> PRINT READ

/* misc */
%token <valStr> COMMENT WORD COMMA COLON LPAREN RPAREN

%type <valSymbol> base_type_symbol
%type <arg_type> base_type
%type <valStr> print_args print_arg assignment read_func function_call procedure_call
%type <valStr> base_term S1 atomic func_call_params print_func symbol_define

%start S

%%

S : S1 {
		char* finalStr = malloc(1024);
		char* mainSegment = initMainSegment();
		char* headers = printHeaders();

		strcat(finalStr , headers);
		strcat(finalStr , mainSegment);
		strcat(finalStr , $1);
		strcat(finalStr , identationLevel);
		strcat(finalStr , "return 0;\n");
		strcat(finalStr , "}\n\0");
		printf("%s", finalStr);
		printf("%s", methodSignatures);
	}
	;

S1 : COMMENT {
		$$ = "";
	}
	| S1 COMMENT {
		$$ = $1;
	}
	| base_term {
		$$ = $1;
	}
	| S1 base_term {
		strcat($1, $2);
		$$ = $1;
	}
	;

base_term : atomic 
	| procedure_call {
		$$ = $1;
	}
	| assignment {
		$$ = $1;
	}
	| symbol_define {
		$$ = $1;
	}
	;

atomic : function_call
	;

// Symbols and assignments
symbol_define : SYMBOL COLON base_type {
		char* str = malloc(sizeof($1) + sizeof($3) + 3);
		strcpy(str, identationLevel);
		strcat(str, mapArgTypeToString($3));
		strcat(str, " ");
		strcat(str, $1);
		strcat(str, ";\n");
		$$ = str;
		// addSymbol(active_symbol_table, sym);
	}
	;

assignment : SYMBOL ASSIGN base_type_symbol {
		char str[strlen($1) + strlen($3.arg_name) + 3];
		strcpy(str, $1);
		strcat(str, " = ");
		strcat(str, $3.arg_name);
		strcat(str, ";");
		$$ = str;
	}
	| SYMBOL ASSIGN SYMBOL {
		char str[strlen($1) + strlen($3) + 3];
		strcpy(str, $1);
		strcat(str, " = ");
		strcat(str, $3);
		strcat(str, ";");
		$$ = str;
	}
	;

base_type_symbol : STRING {
		$$.arg_type = STRING_ARG;
		$$.arg_val.valStr = $1;
	}
	| INT {
		$$.arg_type = INT_ARG;
		$$.arg_val.valInt = $1;
	}
	| REAL {
		$$.arg_type = FLOAT_ARG;
		$$.arg_val.valFloat = $1;
	}
	| CHAR {
		$$.arg_type = CHAR_ARG;
		$$.arg_val.valChar = $1;
	}
	| LOGIC {
		$$.arg_type = LOGIC_ARG;
		$$.arg_val.valBool = $1;
	}
	;

// ----------------------------------
// Procedure calls 

procedure_call : print_func {
		$$ = $1;
	}
	| PROCEDURE func_call_params {
		$$ = $2;
	}
	;

print_func : PRINT LPAREN print_args RPAREN {
		$$ = $3;
	}
	;

print_args : print_arg { 
		char* str = malloc(strlen($1) + 20);
		strcpy(str, identationLevel);
		strcat(str, "printf(");
		strcat(str, $1);
		strcat(str, ");\n");
		$$ = str;
 	}
	| print_args COMMA print_arg {
		char* str = malloc(strlen($3) + 20);
		strcpy(str, identationLevel);
		strcat(str, "printf(");
		strcat(str, $3);
		strcat(str, ");\n");
		strcat($1, str);
		$$ = $1;
	}
	;

print_arg : STRING { 
		$$ = $1;
	}
	| INT 	{
		$$ = intToString($1, 1);
	}
	| REAL	{
		$$ = floatToString($1, 1);
	}
	| CHAR	{
		$$ = charToString($1, 1);
	}
	| LOGIC	{
		$$ = boolToString($1, 1);
	}
	;

// ----------------------------------
// Function calls
function_call : read_func {
		$$ = $1;
	}
	| SYMBOL func_call_params {
		$$ = $2;
	}
	;

read_func :	READ LPAREN SYMBOL RPAREN {
		symbol_t sym;
		sym.arg_type = STRING_ARG;
		char str[strlen($1) + 20];
		strcpy(str, identationLevel);
		strcat(str, "scanf(\"%s\", ");
		strcat(str, $3);
		strcat(str, ");");
		$$ = str;
	}
	;

func_call_params : LPAREN RPAREN
	| LPAREN args RPAREN
	;

args : arg
	| arg COMMA args
	;

arg : base_type 
	| SYMBOL
	;
// ----------------------------------

base_type : STRING_T {
		$$ = STRING_ARG;
	}
	| INT_T {
		$$ = INT_ARG;
	}
	| REAL_T {
		$$ = FLOAT_ARG;
	}
	| CHAR_T {
		$$ = CHAR_ARG;
	}
	| LOGIC_T {
		$$ = LOGIC_ARG;
	}
	;





%%
int main(int argc, char *argv[]) {
	extern FILE *yyin;
	char* output;
	methodSignatures = malloc(1024);
	identationLevel = malloc(64);
	strcpy(identationLevel, "\t");
	/* active_symbol_table = createSymbolTable(); */

	switch (argc) {
		case 1:
			yyin=stdin;
			printHeaders();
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
				printHeaders();
				yyparse();
				fclose(yyin);
			}
			break;
		default: printf("ERROR: Demasiados argumentos.\nSintaxis: %s [fichero_entrada]\n\n", argv[0]);
	}

	return 0;
}
void yyerror (char const *message) { fprintf (stderr, "%s\n", message);}


