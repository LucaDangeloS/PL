%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int yylex();
void insertFirst(int key, char * data,int list);
struct node* createList(char* name);
struct node* pop(int list);
void printList(int list);
char* getWhereLists(int list);
char* getWhere();
int isEmpty(int list);
int* getLists();
char* appendString(char* output,char* cpyString);
void yyerror (char const *s);

struct node {
   char * data;
   int key;
   struct node *next;
};

%}

%union{
    int valInt;
	char *valString;
}
%token <valInt> NUMERO 
%token <valString> CONJUNCION INGREDIENTES UTENSILIOS TENGO QUIERO PALABRA TIEMPO CANTIDAD DIFICULTAD NEGACION   EOL
%type <valString> ingredientes listado listaIngredientes listaUtensilios utensilios general generalNo listaQuiero listatiempo listadificultad listaNodificultad
%start S
%error-verbose

%%

S : listado;

listado : 
	|listado listaIngredientes 
	|listado listaUtensilios
	|listado listaTengo
	|listado listaNoTengo
	|listado listaQuiero
	|listado CONJUNCION
	|listado EOL
	|listado listatiempo
	|listado listadificultad
	|listado listaNodificultad
	|listado
	;

listaIngredientes : INGREDIENTES CONJUNCION ingredientes;

listaUtensilios : UTENSILIOS CONJUNCION utensilios;

listaTengo : TENGO CONJUNCION general;

listaNoTengo : NEGACION TENGO CONJUNCION generalNo;

listaQuiero : QUIERO CONJUNCION listaQuiero;

listatiempo : tiempo;

listadificultad :dificultad;
listaNodificultad :NEGACION nodificultad;

ingredientes :
    | ingredientes PALABRA {insertFirst(1,$1,0);}
    | ingredientes CONJUNCION PALABRA {insertFirst(2,$3,0);}
    ;

utensilios :
    | utensilios PALABRA {insertFirst(1,$2,1);}
    | utensilios CONJUNCION PALABRA {insertFirst(2,$3,1);}
    ;

general :
    | general PALABRA {insertFirst(1,$2,2);}
    | general CONJUNCION PALABRA {insertFirst(2,$3,2);}
    ;

generalNo :
    | generalNo PALABRA {insertFirst(1,$2,3);}
    | generalNo CONJUNCION PALABRA {insertFirst(2,$3,3);}
    ;

listaQuiero :
    | listaQuiero PALABRA {insertFirst(1, $2,4);}
    | listaQuiero CONJUNCION PALABRA {insertFirst(2,$3,4);}
    ;

tiempo :
    | CANTIDAD TIEMPO {insertnumero(1,cantidadtonumero($1),4);}
    | TENGO CANTIDAD TIEMPO {insertnumero(1,cantidadtonumero($2),4);}
    | NUMERO TIEMPO {insertnumero(1,$1,4);}
    | TENGO NUMERO TIEMPO {insertnumero(1,$2,4);}
    ;
dificultad :
    | DIFICULTAD {insertnumero(1,dificultadtonumero($1),4);}
    | QUIERO DIFICULTAD {insertnumero(1,dificultadtonumero($2),4);}
    | QUIERO CONJUNCION DIFICULTAD {insertnumero(1,dificultadtonumero($3),4);}
    | QUIERO CONJUNCION NUMERO DIFICULTAD {insertnumero(1,$3,4);}
    | QUIERO NUMERO DIFICULTAD {insertnumero(1,$2,4);}
    | NUMERO DIFICULTAD {insertnumero(1,$1,4);}
    ;

nodificultad :
    | DIFICULTAD {insertnumero(1,dificultadtonumero($1),4);}
    | QUIERO DIFICULTAD {insertnumero(1,dificultadtonumero($2),4);}
    | QUIERO CONJUNCION DIFICULTAD {insertnumero(1,dificultadtonumero($3),4);}
    | QUIERO CONJUNCION NUMERO DIFICULTAD {insertnumero(1,$3,4);}
    | QUIERO NUMERO DIFICULTAD {insertnumero(1,$2,4);}
    | NUMERO DIFICULTAD {insertnumero(1,$1,4);}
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
    printf("%s\n",getWhere());
    return 0;
}

void yyerror (char const *s) {
    fprintf (stderr, "%s\n", s);
}

int numLists = 10;

struct node *headIngredients = NULL;
struct node *currentIngredients = NULL;

struct node *headUtensils = NULL;
struct node *currentUtensils = NULL;

struct node *headGeneral = NULL;
struct node *currentGeneral = NULL;

struct node *headGeneralNo = NULL;
struct node *currentGeneralNo = NULL;

struct node *headQuiero = NULL;
struct node *currentQuiero = NULL;

struct node* createList(char* name){ printf("%s\n",name);}

int cantidadtonumero(char* ctiempo){

	if (!strcmp(ctiempo,"poco"))	return 15;
	if (!strcmp(ctiempo,"medio"))	return 30;
	if (!strcmp(ctiempo,"mucho"))	return 45;
	if (!strcmp(ctiempo,"bastante"))return 60;
	return 0;

		
}

int dificultadtonumero(char* cdificultad){
	
	if (!strcmp(cdificultad,"sencillo"))	return 1;
	if (!strcmp(cdificultad,"fácil"))	return 3;
	if (!strcmp(cdificultad,"medio"))	return 5;
	if (!strcmp(cdificultad,"difícil"))	return 7;
	if (!strcmp(cdificultad,"complicado"))	return 9;
	if (!strcmp(cdificultad,"gournet"))	return 10;
	return 0;

		
}

void insertnumero (int key, int data, int list){
char* text=(char *)malloc( sizeof(data));

sprintf(text, "%d",data);
insertFirst(key,text,list);
}
void printList(int list) {
    struct node *ptr = NULL;
    switch(list){
        case 0: ptr = headIngredients; break;
        case 1: ptr = headUtensils; break;
        case 2: ptr = headGeneral; break;
        case 3: ptr = headGeneralNo; break;
        case 4: ptr = headQuiero; break;
    }
    printf("\n[ ");

    while(ptr != NULL) {
        printf("(%s) ",ptr->data);
        ptr = ptr->next;
    }

    printf(" ]\n");
}

char* appendString(char* output,char* cpyString){
    char * newString = (char *)malloc( strlen(output)  + strlen(cpyString) + 1);
    strcpy(newString,output);
    strcat(newString,cpyString);
    return newString;
}

char* appendLists(char* output,char* inputList){
    int extraLen = 1;
    if(strlen(output)){
        extraLen+=2;
    }
    char * newList = (char *)malloc( strlen(output)  + strlen(inputList) + extraLen);
    strcpy(newList,output);
    if(strlen(output)){
        strcat(newList, ", ");
    }
    strcat(newList,inputList);
    return newList;
}


char* getWhereLists(int list) {
    struct node *ptr = NULL;
    char* output = "";
    switch(list){
        case 0: ptr = headIngredients; break;
        case 1: ptr = headUtensils; break;
        case 2: ptr = headGeneral; break;
        case 3: ptr = headGeneralNo; break;
        case 4: ptr = headQuiero; break;
    }
    while(ptr != NULL) {
        output = appendString(output,"\"");
        output = appendString(output,ptr->data);
        output = appendString(output,"\", ");
        ptr = ptr->next;
    }
    char * trueoutput = (char *) malloc(strlen(output));
    strcpy(trueoutput,output);
    trueoutput[strlen(output)-2]=0;
    //printf("Lists: %s\n",trueoutput);
    return trueoutput;
}

int* getLists(){
    int *arr=malloc(numLists);
    for(int i=0;i<numLists;i++){
        arr[i]=isEmpty(i)^1;
    }
    return arr;
}

char* appendQuery(char* output,char* input, char* op, char* column1, char* column2 ){
    int written = strlen(output);
    if(strlen(input)){
        if(!written){
            if(!strcmp(op,"AND")){
                output = appendString(output,"WHERE \"");
            }else{
                output = appendString(output,"WHERE ( (\"");
            }
            output = appendString(output, column1);
            if(!strcmp(op,"NOR")){
                output = appendString(output, "\" NOT IN (");
            }else{
                output = appendString(output, "\" IN (");
            }
        }else{
            if(!strcmp(op,"AND")){
                output = appendString(output," AND \"");
            }else{
                output = appendString(output," AND ( (\"");
            }
            output = appendString(output, column1);
            if(!strcmp(op,"NOR")){
                output = appendString(output, "\" NOT IN (");
            }else{
                output = appendString(output, "\" IN (");
            }
        }

        output = appendString(output,input);
        if(!strcmp(op,"AND")){
            output = appendString(output, ")");
        }else{
            if(!strcmp(op,"OR")){
                output = appendString(output, ") ) OR (\"");
                output = appendString(output, column2);
                output = appendString(output, "\" IN (");
            }else{
                output = appendString(output, "\" NOT IN (");
                output = appendString(output, column2);
                output = appendString(output, "\" NOT IN (");
            }
            output = appendString(output,input);
            output = appendString(output, ") ) )");
        }
    }
    return output;
}

/*
char* appendAND(char* output,char* input, char* column){
    int written = strlen(output);
    if(strlen(input)){
        if(!written){
            output = appendString(output,"WHERE \"");
            output = appendString(output, column);
            output = appendString(output, "\" IN (");
        }else{
            output = appendString(output," AND \"");
            output = appendString(output, column);
            output = appendString(output, "\" IN (");
        }

        output = appendString(output,input);
        output = appendString(output, ")");
    }
    return output;
}

char* appendOR(char* output,char* input, char* column1, char* column2){
    int written = strlen(output);
    if(strlen(input)){
        if(!written){
            output = appendString(output,"WHERE ( (\"");
            output = appendString(output, column1);
            output = appendString(output, "\" IN (");
        }else{
            output = appendString(output," AND ( (\"");
            output = appendString(output, column1);
            output = appendString(output, "\" IN (");
        }

        output = appendString(output,input);
        output = appendString(output, ") ) OR (\"");
        output = appendString(output, column2);
        output = appendString(output, "\" IN (");
        output = appendString(output,input);
        output = appendString(output, ") ) )");
    }
    return output;
}

char* appendNOR(char* output,char* input, char* column1, char* column2){
    int written = strlen(output);
    if(strlen(input)){
        if(!written){
            output = appendString(output,"WHERE ( (\"");
            output = appendString(output, column1);
            output = appendString(output, "\" NOT IN (");
        }else{
            output = appendString(output," AND ( (\"");
            output = appendString(output, column1);
            output = appendString(output, "\" NOT IN (");
        }

        output = appendString(output,input);
        output = appendString(output, ") ) AND (\"");
        output = appendString(output, column2);
        output = appendString(output, "\" NOT IN (");
        output = appendString(output,input);
        output = appendString(output, ") ) )");
    }
    return output;
}
*/

char* getWhere() {
    char* output = "";
    int* lists = getLists();
    char* listIngredients = "";
    char* listUtensils = "";
    char* listIngredientsOR = "";
    char* listIngredientsNOR = "";
    char* listQuiero = "";
    for(int i = 0;i<numLists;i++){
        if(lists[i]){
            char* whereClause = NULL;
            char* tmp = NULL;
            switch(i){
                case 0: listIngredients = appendLists(listIngredients,getWhereLists(0));
                        break;
                case 1: listUtensils = appendLists(listUtensils,getWhereLists(1));
                        break;
                case 2: listIngredientsOR = appendLists(listIngredientsOR,getWhereLists(2));
                        break;
                case 3: listIngredientsNOR = appendLists(listIngredientsNOR,getWhereLists(3));
                        break;
                case 4: listQuiero = appendLists(listQuiero,getWhereLists(4));
                        break;
            }
        }
    }
    int written = 0;
/*
        output = appendAND(output,listIngredients,"INGREDIENT");
        output = appendAND(output,listUtensils,"UTENSIL");
        output = appendOR(output,listIngredientsOR,"INGREDIENT","UTENSIL");
        output = appendNOR(output,listIngredientsNOR,"INGREDIENT","UTENSIL");
*/
    output = appendQuery(output,listIngredients,"AND","INGREDIENT",NULL);
    output = appendQuery(output,listUtensils,"AND","UTENSIL",NULL);
    output = appendQuery(output,listIngredientsOR,"OR","INGREDIENT","UTENSIL");
    output = appendQuery(output,listIngredientsNOR,"NOR","INGREDIENT","UTENSIL");
    output = appendQuery(output,listQuiero,"AND","RESULTADO",NULL);

    return output;
}

void insertFirst(int key, char * data, int list) {
    struct node *link = (struct node*) malloc(sizeof(struct node));
    char * inputData = NULL;
    if(key==1){
        struct node* element = pop(list);
        if(element==NULL){
            inputData = (char *) malloc(1 + strlen(data));
            strcpy(inputData, data);
        }else{
            inputData = (char *) malloc(1 + strlen(element->data)+ strlen(data) + 1);
            strcpy(inputData, element->data);
            strcat(inputData, " ");
            strcat(inputData, data);
        }
    }else{
        inputData = (char *) malloc(1 + strlen(data));
        strcpy(inputData, data);
    }
    link->key = key;
    link->data = inputData;

    switch(list){
        case 0: link->next = headIngredients; headIngredients = link; break;
        case 1: link->next = headUtensils; headUtensils = link; break;
        case 2: link->next = headGeneral; headGeneral = link; break;
        case 3: link->next = headGeneralNo; headGeneralNo = link; break;
        case 4: link->next = headQuiero; headQuiero = link; break;
    }
}

int isEmpty(int list) {
    switch(list){
        case 0: return headIngredients == NULL; break;
        case 1: return headUtensils == NULL; break;
        case 2: return headGeneral == NULL; break;
        case 3: return headGeneralNo == NULL; break;
        case 4: return headQuiero == NULL; break;
    }
}

int getLength(int list) {
    struct node *ptr = NULL;
    int length = 0;
    switch(list){
        case 0: ptr = headIngredients; break;
        case 1: ptr = headUtensils; break;
        case 2: ptr = headGeneral; break;
        case 3: ptr = headGeneralNo; break;
        case 4: ptr = headQuiero; break;
    }
    while(ptr != NULL) { length++; ptr = ptr->next;}
    return length;
}

struct node* pop(int list){
    struct node* current = NULL;

    switch(list){
        case 0: current = headIngredients; if (current == NULL){ return NULL;} else {headIngredients = headIngredients->next; return current;} break;
        case 1: current = headUtensils; if (current == NULL){ return NULL;} else {headUtensils = headUtensils->next; return current;} break;
        case 2: current = headGeneral; if (current == NULL){ return NULL;} else {headGeneral = headGeneral->next; return current;} break;
        case 3: current = headGeneralNo; if (current == NULL){ return NULL;} else {headGeneralNo = headGeneralNo->next; return current;} break;
        case 4: current = headQuiero; if (current == NULL){ return NULL;} else {headQuiero = headQuiero->next; return current;} break;
    }
}
