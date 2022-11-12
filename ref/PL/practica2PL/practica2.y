%{
#include <stdio.h>
#include <string.h>
int numMedidas = 0;
extern int yylineno;
void yyerror (char const *);
%}
%union{
	int valInt;
	float valFloat;
	char*  valString
}
%error-verbose
%token <valString> CABECERA
%token <valString> CERRAR
%token <valString> ABRIR
%token <valString> CUERPO
%type <valString> documento_xml linea

%start S
%%
S : CABECERA  linea documento_xml  {printf("Sintaxis XML correcta. \n");} 
	|CUERPO {printf("Sintaxis XML incorrecta. Error por falta cabecera\n");YYERROR;} 
	|ABRIR {printf("Sintaxis XML incorrecta. Error por falta cabecera\n");YYERROR;} 
	|CERRAR {printf("Sintaxis XML incorrecta. Error por falta cabecera\n");YYERROR;}

documento_xml : linea documento_xml   {$$ =$1;}
	|linea {$$ = $1;}
	 ;
linea: ABRIR linea CERRAR {if (strcmp($1,$3)!=0){
	printf("Sintaxis XML incorrecta. Error en línea %d: Encontrado '</%s' y se esperaba '</%s' \n",yylineno,$3,$1);YYERROR;
	}}
	| linea linea
	| CABECERA {printf("Sintaxis XML incorrecta. Error en línea %d: cabecera mal situada \n",yylineno);YYERROR;} 
	| CUERPO
	| ABRIR CUERPO CERRAR{if (strcmp($1,$3)!=0){
	printf("Sintaxis XML incorrecta. Error en línea %d: Encontrado '</%s' y se esperaba '</%s' \n",yylineno,$3,$1);YYERROR;
	}}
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


