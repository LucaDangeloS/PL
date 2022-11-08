%{
#include <stdio.h>
#include <string.h>
#define ERROR_HEADER "XML Syntax Error:"

extern int yylineno;
extern int yylex();
void yyerror (char const *);
%}

%union {
	char* valStr;
}
%error-verbose
%token <valStr> TAG_BEGIN TAG_END TAG_CONTENT
%token <valStr> HEADER COMMENT
%token <valStr> MALFORMED_TAG
%type <valStr> content xml_doc
%start S

%%

S : HEADER xml_doc	{printf("The XML syntax is correct.\n");}
	| xml_doc		{printf("The XML syntax is correct.\n");}
	| TAG_CONTENT 	{printf("%s Missing tag for content '%s'\n", ERROR_HEADER, yylval.valStr);} 
	| TAG_BEGIN 	{printf("%s Missing closing tag for tag '%s'\n", ERROR_HEADER, yylval.valStr);} 
	| TAG_END 		{printf("%s Missing opening tag for tag '%s'\n", ERROR_HEADER, yylval.valStr);}
	;

xml_doc : TAG_BEGIN content TAG_END
		{
			$$ = $1;
		}
		| COMMENT xml_doc
		{
			$$ = $2;
		}
		| COMMENT {}
		| xml_doc COMMENT
		{
			$$ = $1;
		}
		| content 
		{
			printf("%s The XML file must have a root element.\n", ERROR_HEADER);
			YYERROR;
		}
		;

content : TAG_BEGIN content TAG_END
		{
			if (strcmp($1, $3) != 0) {
				printf("%s Ending tag '%s' does not match starting tag '%s' at line %d.\n", ERROR_HEADER, $3, $1, yylineno);
				YYERROR;
			}
			$$ = $2;
		}
		| content content {}
		| TAG_CONTENT {}
		| COMMENT {}
		| HEADER
		{
			printf("%s The header can only be at the beginning of the document. It was found at line %d.\n", ERROR_HEADER, yylineno); 
			YYERROR;
		}
		| MALFORMED_TAG
		{
			printf("%s Malformed tag '%s'\n", ERROR_HEADER, yylval.valStr);
			YYERROR;
		}
		;


%%
int main(int argc, char *argv[]) {
extern FILE *yyin;

	switch (argc) {
		case 1:	yyin=stdin;
			yyparse();
			break;
		case 2: yyin = fopen(argv[1], "r");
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


