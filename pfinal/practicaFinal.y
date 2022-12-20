%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#define ERROR_HEADER "Error: "
#define WARNING_HEADER "Warning: "

extern int yylineno;
extern int yylex();
void yyerror (char const *);

char* mainSegment;
void initializeMain();
void appendToMain(char* mainSegment, char* str, size_t size);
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

%type <valSymbol> base_type_symbol
%type <arg_type> base_type
%type <valStr> print_args print_arg assignment read_func function_call procedure_call base_term S atomic func_call_params print_func

%start S

%%

S : COMMENT
	| S COMMENT
	| base_term
	| S base_term
	;

base_term : atomic
	| procedure_call {
		printf("%s", $1);
	}
	| assignment
	;

atomic : function_call
	;

// Symbols and assignments
assignment : SYMBOL ASSIGN base_type_symbol {
		if ($1.arg_type != $3.arg_type) {
			char* err = (char*) malloc(100);
			sprintf(err, "Type mismatch error: %s is of type %s, but %s is of type %s in line %d", 
				$1.arg_name, argTypeToString($1.arg_type), $3.arg_name, argTypeToString($3.arg_type), yylineno);
			yyerror(err);
		}
		$1.arg_val = $3.arg_val;
		
		char str[strlen($1.arg_name) + strlen($3.arg_name) + 3];
		strcpy(str, $1.arg_name);
		strcat(str, " = ");
		strcat(str, $3.arg_name);
		strcat(str, ";");
		$$ = str;
	}
	| SYMBOL ASSIGN SYMBOL {
		if ($1.arg_type != $3.arg_type) {
			char* err = (char*) malloc(100);
			sprintf(err, "Type mismatch: %s is of type %s, but tried to assign type %s in line %d", 
				$1.arg_name, argTypeToString($1.arg_type), argTypeToString($3.arg_type), yylineno);
			yyerror(err);
		}
		$1.arg_val = $3.arg_val;
		
		char str[strlen($1.arg_name) + strlen($3.arg_name) + 3];
		strcpy(str, $1.arg_name);
		strcat(str, " = ");
		strcat(str, $3.arg_name);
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
		$$.arg_type = BOOL_ARG;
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
		char* str = malloc(strlen($3) + 20);
		strcpy(str, "printf(\"");
		strcat(str, $3);
		strcat(str, "\");\n");
		$$ = str;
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
		$3.arg_type = STRING_ARG;
		char str[strlen($1) + 20];
		strcpy(str, "scanf(\"%s\", ");
		strcat(str, $3.arg_name);
		strcat(str, ");");
		$$ = str;
	}
	;

print_args : print_arg { 
		char* str = malloc(strlen($1) + 1);
		strcpy(str, $1);
		strcat(str, "\0");
		$$ = str;
 	}
	| print_args COMMA print_arg {
		$$ = strcat($1, $3);
	}
	;

print_arg : STRING { $$ = $1; }
	| INT 	{ $$ = intToString($1); }
	| REAL	{ $$ = floatToString($1); }
	| CHAR	{ $$ = charToString($1); }
	| LOGIC	{ $$ = boolToString($1); }
	| SYMBOL {
		switch ($1.arg_type) {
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
char* printHeaders() {
	char* headers = (char*) malloc(1000);
	sprintf(headers, 
	"#include <stdio.h>\
	#include <stdlib.h>\
	#include <string.h>\n"
	);
	return headers;
}

void initializeMain(char* mainSegment) {
	mainSegment = malloc(1024);
	if (mainSegment == NULL) {
		printf("Error allocating memory for main segment");
		exit(1);
	}
	sprintf(mainSegment, "int main(int argc, char *argv[]) {\n");
	printf("%s", mainSegment);
}

void appendToMain(char* mainSegment, char* str, size_t size) {
	if (mainSegment == NULL) {
		initializeMain(mainSegment);
	}
	printf("%s\n", mainSegment);
	printf("Appending to main\n");
	/* mainSegment = realloc(mainSegment, strlen(buffer) * sizeof(char) + size); */
	strcat(mainSegment, str);
}

int main(int argc, char *argv[]) {
	extern FILE *yyin;
	char* output;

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


