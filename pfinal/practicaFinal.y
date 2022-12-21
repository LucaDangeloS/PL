%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "utils.h"
#define TAB "\n    "
#ifdef YYDEBUG
  yydebug = 1;
#endif
extern int yylineno;
extern int yylex();
void yyerror (char const *);
 
char* initMainSegment();
char* methodSignatures;
char* identationLevel;
symbol_table_t* active_symbol_table;
%}

/* %code requires {
	#include "utils.h"
} */

%define parse.error verbose
%union {
	char* valStr;
	int valInt;
	float valFloat;
	char valChar;
	int valBool;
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
%token <valStr> REGISTER_T END_REGISTER_T // Might remove this

/* data types */
%token <valInt> INT
%token <valFloat> REAL
%token <valStr> STRING
%token <valChar> CHAR
%token <valBool> LOGIC

/* basic math */
%token <valStr> PLUS MINUS MULT DIV MOD POW

/* basic logic */
%token <valStr> EQ NEQ GT LT GTEQ LTEQ AND OR NOT

/* basic I/O */
%token <valStr> PRINT READ

/* misc */
%token <valStr> COMMENT COMMA COLON LPAREN RPAREN

%type <valInt> base_type
%type <valStr> print_args print_arg assignation read_func function_call procedure_call
%type <valStr> base_term S1 atomic func_call_params print_func symbol_define value_print
%type <valStr> if_then conditional else_end_if symbol

%start S

%%

S : S1 {
		char* finalStr;
		char* mainSegment = malloc(strlen($1) + 100);
		char* headers = printHeaders();

		sprintf(mainSegment, "%s\n%s", initMainSegment(), $1);
		mainSegment = str_replace(mainSegment, "\n", TAB);
		finalStr = malloc(strlen(headers) + strlen(methodSignatures) + strlen(mainSegment) + 100);
		sprintf(finalStr , "%s%s\n%s", headers, methodSignatures, mainSegment);
		strcat(finalStr , "return 0;\n");
		strcat(finalStr , "}\n\0");
		printf("%s", finalStr);
		free($1);
		free(finalStr);
		free(headers);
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

base_term : procedure_call {
		$$ = $1;
	}
	| assignation {
		$$ = $1;
	}
	| symbol_define {
		$$ = $1;
	}
	| if_then else_end_if {
		char* str = malloc(strlen($1) + checkOcurrences($1, '\n') + strlen($2) + checkOcurrences($2, '\n') + 1);
		$1 = str_replace($1, "\n", TAB);
		$2 = str_replace($2, "\n", TAB);
		sprintf(str, "%s}%s\n", $1, $2);
		$$ = str;
	}
	;

atomic : LPAREN atomic RPAREN {
		char* str = malloc(strlen($2) + 3);
		sprintf(str, "(%s)", $2);
		$$ = str;
	}
	| SYMBOL {
		$$ = $1;
	}
	| INT {
		$$ = intToString($1, 0);
	}
	| REAL {
		$$ = floatToString($1, 0);
	}
	| STRING {
		$$ = $1;
	}
	| CHAR {
		$$ = charToString($1, 0);
	}
	| LOGIC {
		$$ = intToString($1, 0);
	}
	| function_call {
		$$ = $1;
	}
	;

// Symbols and assignations
symbol_define : SYMBOL COLON base_type {
		char* str = malloc(strlen($1) + 15);
		sprintf(str, "%s %s;\n", mapArgTypeToString($3), $1);
		symbol_t* sym = createSymbol($3, $1);
		addSymbol(active_symbol_table, sym);
		$$ = str;
	}
	;

assignation : symbol ASSIGN STRING {
		symbol_t* sym = getSymbol(active_symbol_table, $1);
		if (sym != NULL && sym->arg_type != STRING_ARG) {
			char err[100];
			sprintf(err, "ERROR: Cannot assign string to symbol '%s' of type %s in line %d", $1, mapArgTypeToString(sym->arg_type), yylineno);
			yyerror(err);
			return 1;
		}
		char* str = malloc(strlen($1) + strlen($3) + 20);
		snprintf(str, strlen($1) + strlen($3) + 20, "strcpy(%s, \"%s\");\n", $1, $3);
		$$ = str;
	}
	| symbol ASSIGN LOGIC {
		symbol_t* sym = getSymbol(active_symbol_table, $1);
		if (sym != NULL && sym->arg_type != LOGIC_ARG) {
			char err[100];
			sprintf(err, "ERROR: Cannot assign bool to symbol '%s' of type %s in line %d", $1, mapArgTypeToString(sym->arg_type), yylineno);
			yyerror(err);
			return 1;
		}
		char* str = malloc(strlen($1) + sizeof($3) + 20);
		snprintf(str, strlen($1) + sizeof($3) + 20, "%s = %d;\n", $1, $3);
		$$ = str;
	}
	| symbol ASSIGN value_print {
		// Checking for errors here would be more difficult due to the lack of type information
		char* str = malloc(strlen($1) + strlen($3) + 10);
		snprintf(str, strlen($1) + strlen($3) + 10, "%s = %s;\n", $1, $3);
		$$ = str;
	}
	;

value_print : INT 	{
		$$ = intToString($1, 0);
	}
	| REAL	{
		$$ = floatToString($1, 0);
	}
	| CHAR	{
		$$ = charToString($1, 0);
	}
	| symbol {
		$$ = $1;
	}
	;

symbol : SYMBOL {
		symbol_t *sym = getSymbol(active_symbol_table, $1);
		if (sym == NULL) {
			fprintf(stderr, "Warning: Symbol %s at line %d not defined previously\n", $1, yylineno);
		}
		$$ = $1;
	}
	;

// ----------------------------------
// Procedure calls 

procedure_call : print_func {
		$$ = $1;
	}
	| read_func {
		$$ = $1;
	}
	| PROCEDURE func_call_params {
		$$ = $2;
	}
	;

read_func :	READ LPAREN SYMBOL RPAREN {
		symbol_t *sym = getSymbol(active_symbol_table, $3);
		if (sym == NULL) {
			fprintf(stderr, "Warning: Symbol '%s' at line %d is used but not defined previously\n", $3, yylineno);
			sym = createSymbol(STRING_ARG, $3);
		}
		char* str = malloc(strlen($3) + 20);
		sprintf(str, "scanf(%s);\n", processSymbolForPrint(*sym), $3);
		$$ = str;
	}
	;

print_func : PRINT LPAREN print_args RPAREN {
		$$ = $3;
	}
	;

print_args : print_arg { 
		char* str = malloc(strlen($1) + 15);
		sprintf(str, "printf(%s);\n", $1);
		$$ = str;
 	}
	| print_args COMMA print_arg {
		char* str = malloc(strlen($3) + 15);
		sprintf(str, "printf(%s);\n", $3);
		strcat($1, str);
		$$ = $1;
	}
	;

print_arg : STRING {
		char* str = malloc(strlen($1) + 3);
		sprintf(str, "\"%s\"", $1);
		$$ = str;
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
	| SYMBOL {
		symbol_t *sym = getSymbol(active_symbol_table, $1);
		if (sym == NULL) {
			fprintf(stderr, "Warning: Symbol '%s' at line %d is used but not defined previously\n", $1, yylineno);
			sym = createSymbol(STRING_ARG, $1);
		}
		$$ = processSymbolForPrint(*sym);
	}
	;

// ----------------------------------
// Function calls
function_call : SYMBOL func_call_params {
		$$ = $2;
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
// Control structures

conditional : atomic NEQ atomic {
		char* str = malloc(strlen($1) + strlen($3) + strlen($2) + 3);
		sprintf(str, "%s != %s", $1, $3);
		$$ = str;
	}
	| atomic EQ atomic {
		char* str = malloc(strlen($1) + strlen($3) + strlen($2) + 3);
		sprintf(str, "%s == %s", $1, $3);
		$$ = str;
	}
	| atomic GT atomic {
		char* str = malloc(strlen($1) + strlen($3) + strlen($2) + 3);
		sprintf(str, "%s > %s", $1, $3);
		$$ = str;
	}
	| atomic LT atomic {
		char* str = malloc(strlen($1) + strlen($3) + strlen($2) + 3);
		sprintf(str, "%s < %s", $1, $3);
		$$ = str;
	}
	| atomic GTEQ atomic {
		char* str = malloc(strlen($1) + strlen($3) + strlen($2) + 3);
		sprintf(str, "%s >= %s", $1, $3);
		$$ = str;
	}
	| atomic LTEQ atomic {
		char* str = malloc(strlen($1) + strlen($3) + strlen($2) + 3);
		sprintf(str, "%s <= %s", $1, $3);
		$$ = str;
	}
	| atomic AND atomic {
		char* str = malloc(strlen($1) + strlen($3) + strlen($2) + 3);
		sprintf(str, "%s && %s", $1, $3);
		$$ = str;
	}
	| atomic OR atomic {
		char* str = malloc(strlen($1) + strlen($3) + strlen($2) + 3);
		sprintf(str, "%s || %s", $1, $3);
		$$ = str;
	}
	| atomic {
		$$ = $1;
	}
	| NOT conditional {
		char* str = malloc(strlen($2) + 4);
		sprintf(str, "!%s", $2);
		$$ = str;
	}
	;

if_then : IF LPAREN conditional RPAREN THEN S1 {
		char* str = malloc(strlen($3) + strlen($6) + 20);
		sprintf(str, "if (%s) {\n%s", $3, $6);
		$$ = str;
	}
	;

else_end_if : ELSE S1 END_IF {
		char* str = malloc(strlen($2) + 20);
		sprintf(str, " else {\n%s\n}", $2);
		$$ = str;
	}
	| END_IF {
		$$ = "\n";
	}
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
	active_symbol_table = createSymbolTable();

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
	deleteSymbolTable(active_symbol_table);
	return 0;
}
void yyerror (char const *message) { fprintf (stderr, "%s\n", message);}


