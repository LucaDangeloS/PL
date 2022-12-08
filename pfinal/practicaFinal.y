%{
#include <stdio.h>
#include <string.h>
#define ERROR_HEADER "Error:"

extern int yylineno;
extern int yylex();
void yyerror (char const *);
%}

%union {
	char* valStr;
	char valChar;
	int valInt;
	float valReal;
}
%token <valStr> ASSIGN 
%start S

%%

S : ASSIGN {printf("S -> ASSIGN\n");}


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


