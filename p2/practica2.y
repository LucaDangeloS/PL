%{
#include <stdio.h>
int numMedidas = 0;
typedef struct {
	int dia;
	int mes;
	int ano;
} fecha_t;
extern int yylex();
void yyerror (char const *);
%}
%union {
	int valInt;
	float valFloat;
	char valChar;
}
%define parse.error verbose
%token CENTIGRADOS FARENHEIT
%token <valInt> ENTERO
%token <valFloat> VALOR_TEMPERATURA
%token <valChar> BARRA
%type <valChar> fecha
%type <valFloat> temperatura medicion lista_temperaturas
%start S
%%
S : lista_temperaturas {printf("Temperatura Media en Total: %f C\n",$1/(float)numMedidas);} 
	;
lista_temperaturas : lista_temperaturas medicion {$$ = $1 + $2; numMedidas++;}
	| medicion {$$ = $1; numMedidas++;}
	;
medicion : fecha ENTERO temperatura {if ($2 == 12) {
				printf ("Temperatura a las 12H día %c: %f C\n", $3, $1);
				}
				$$ = $3;
			}
			| ENTERO temperatura {if ($1 == 12) {
				printf ("Temperatura a las 12H: %f C\n", $2);
				}
				$$ = $2;
			}
	;
temperatura : VALOR_TEMPERATURA CENTIGRADOS {$$ = $1;}
	| VALOR_TEMPERATURA FARENHEIT {$$ = (($1 - 32.0) * 5.0) / 9.0;}
	;
fecha : ENTERO BARRA ENTERO BARRA ENTERO {$$ = '/';};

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


