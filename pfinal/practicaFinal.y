%{
#include <stdio.h>
#include <string.h>
#include <stdarg.h>
#include "utils.h"
#define ERROR_HEADER "Error: "
#define WARNING_HEADER "Warning: "

extern int yylineno;
extern int yylex();
void yyerror (char const *);

%}

%code requires {
	typedef enum { STRING_ARG, CHAR_ARG, INT_ARG, FLOAT_ARG, BOOL_ARG } ARG_T;
	typedef struct {
		ARG_T arg_type;
		union {
			char* valStr;
			int valInt;
			float valFloat;
			char valChar;
			int valBool;
		} arg_val;
		char* arg_name;
	} symbol_t;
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
%token <valSymbol> SYMBOL
%token <valStr> ASSIGN 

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
%token <valStr> INT_T REAL_T STRING_T LOGIC_T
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

%type <valStr> print_arg

%type <valSymbol> symbol_def func_call built_ins base_type_symbol assignment
%type <arg_type> base_type

%start S

%%
S : COMMENT
	| S COMMENT
	| base_term
	| S base_term
	;
;

base_term : atomic
	| assignment
	;

atomic : func_call
	;

// Symbols and assignments
assignment : SYMBOL ASSIGN base_type_symbol {
		if ($1.arg_type != $3.arg_type) {
			char* err = (char*) malloc(100);
			sprintf(err, "Type mismatch: %s is of type %s, but %s is of type %s", 
				$1.arg_name, argTypeToString($1.arg_type), $3.arg_name, argTypeToString($3.arg_type));
			yyerror(err);
		}
		$1.arg_val = $3.arg_val;
		$$ = $1;
	}
	| SYMBOL ASSIGN SYMBOL {
		if ($1.arg_type != $3.arg_type) {
			char* err = (char*) malloc(100);
			sprintf(err, "Type mismatch: %s is of type %s, but %s is of type %s", 
				$1.arg_name, argTypeToString($1.arg_type), $3.arg_name, argTypeToString($3.arg_type));
			yyerror(err);
		}
		$1.arg_val = $3.arg_val;
		$$ = $1;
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
		$$.arg_type = BOOL_ARG;
		$$.arg_val.valBool = $1;
	}
	;

symbol_def : SYMBOL COLON base_type {
		$$.arg_name = $1;
		$$.arg_type = $3;
	}
	;
// ----------------------------------
// Function calls
func_call : built_ins
	| SYMBOL func_call_params
	;

built_ins : PRINT LPAREN print_args RPAREN 
	| READ SYMBOL 
	;

print_args : print_arg { printf("%s\n", $1); }
	| print_args COMMA print_arg { printf("%s\n", $3); }
	;

print_arg : STRING { $$ = $1; }
	| INT 	{ $$ = intToString($1); }
	| REAL	{ $$ = floatToString($1); }
	| CHAR	{ $$ = charToString($1); }
	| LOGIC	{ $$ = boolToString($1); }
	| SYMBOL {
		switch($1.arg_type) {
			case STRING_ARG: $$ = $1.arg_val.valStr; break;
			case INT_ARG: $$ = intToString($1.arg_val.valInt); break;
			case FLOAT_ARG: $$ = floatToString($1.arg_val.valFloat); break;
			case CHAR_ARG: $$ = charToString($1.arg_val.valChar); break;
			case BOOL_ARG: $$ = boolToString($1.arg_val.valBool); break;
		}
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

base_type : STRING {
		$$ = STRING_ARG;
	}
	| INT {
		$$ = INT_ARG;
	}
	| REAL {
		$$ = FLOAT_ARG;
	}
	| CHAR {
		$$ = CHAR_ARG;
	}
	| LOGIC {
		$$ = BOOL_ARG;
	}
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


