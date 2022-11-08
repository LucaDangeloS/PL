%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
void yyerror (char const *);
int yylex();
char *ningredientes[200];
int control=0;
char *nutensilios[200];
int ucontrol=0;
int ntiempo=0;
char *ctiempo;
%}
%union{
    int valInt;
	char *valString;
}
%token <valInt> NUMERO
%token <valString> CONJUNCION INGREDIENTES UTENSILIOS TIEMPO CANTIDAD DIFICULTAD PALABRA EOL 
%type <valString> ingredientes listado listaIngredientes listaUtensilios 
%start S
%error-verbose
%%

S : listado;

listado : 
	|listado listaIngredientes 
	|listado listaUtensilios 
	|listado tiempos
	|listado EOL 

	;
listaIngredientes :
	| CONJUNCION listaIngredientes
 	| CONJUNCION ingredientes
	| NUMERO ingredientes
	| NUMERO listaIngredientes
	| INGREDIENTES listaIngredientes
	| INGREDIENTES ingredientes
	| CANTIDAD listaIngredientes
	| CANTIDAD ingredientes
	;
	

listaUtensilios : 
	| CONJUNCION utensilios
 	| CONJUNCION listaUtensilios
	| UTENSILIOS utensilios
	| UTENSILIOS listaUtensilios
	;

tiempos :
	| NUMERO TIEMPO {printf("t %d %s\n",$1,$2);ntiempo=$1;}
	| CANTIDAD TIEMPO  {printf("t %s %s\n",$1,$2);ctiempo=$1;}
	| CONJUNCION NUMERO TIEMPO {printf("t %d %s\n",$2,$3);ntiempo=$2;}
	| CONJUNCION CANTIDAD TIEMPO  {printf("t %s %s\n",$1,$2);ctiempo=$2;}
	;

ingredientes :
 
    | CONJUNCION ingredientes {printf("5 %s\n",$1);}
    | NUMERO ingredientes {printf("7 %d",$1);}
    | CANTIDAD ingredientes  {printf("8 %s\n",$1);}
    | ingredientes PALABRA {printf("1 %s\n",$2);ningredientes[control]=$2;control++;}
    | ingredientes CONJUNCION PALABRA {printf("2 %s\n",$3);ningredientes[control]=$3;control++;}
    | PALABRA  {printf("3 %s\n",$1);ningredientes[control]=$1;control++;}
    | PALABRA  ingredientes {printf("4 %s\n",$1);ningredientes[control]=$1;control++;}
    ;

utensilios :
    | utensilios PALABRA {printf("1 %s\n",$2);nutensilios[ucontrol]=$2;ucontrol++;}
    | utensilios CONJUNCION PALABRA {printf("2 %s\n",$3);nutensilios[ucontrol]=$3;ucontrol++;}
    | PALABRA  {printf("3 %s\n",$1);nutensilios[ucontrol]=$1;ucontrol++;}
    | CONJUNCION PALABRA {printf("4 %s\n",$2);nutensilios[ucontrol]=$2;ucontrol++;}

    ;

%%

int cantidadtonumero(){

	if (!strcmp(ctiempo,"poco"))	return 15;
	if (!strcmp(ctiempo,"medio"))	return 30;
	if (!strcmp(ctiempo,"mucho"))	return 45;
	if (!strcmp(ctiempo,"bastante"))return 60;
	return 0;

		
}






void printjson(){
	int i=0;
	printf("{ \n");
	printf("\"ingredientes\": [\n");
	for (i;i<control-2;i++){
		printf("\"%s\", \n",ningredientes[i]);}
	printf("\"%s\" \n",ningredientes[i+1]);
	printf("], \n");
	i=0;
	printf("\"utensilios\": [\n");
	for (i;i<ucontrol-2;i++){
		printf("\"%s\", \n",nutensilios[i]);}
	printf("\"%s\" \n",nutensilios[i+1]);
	printf("], \n");
	if (ntiempo==0)
		ntiempo=cantidadtonumero();
	printf("\"tiempo\": %d \n",ntiempo);

	printf("} \n");

}

int main(int argc, char *argv[]) {
    extern FILE *yyin;

	switch (argc) {
		case 1:	yyin=stdin;
			yyparse();
			
			printjson();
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
