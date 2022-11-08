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

%token <valString> CONJUNCION INGREDIENTES UTENSILIOS TENGO PALABRA EOL
%type <valString> ingredientes listado listaIngredientes listaUtensilios
%start S
%error-verbose

%%

S : listado;

listado : listaIngredientes EOL listaUtensilios EOL listaTengo EOL;

listaIngredientes : CONJUNCION INGREDIENTES CONJUNCION ingredientes;

listaUtensilios : CONJUNCION UTENSILIOS CONJUNCION utensilios;

listaTengo : TENGO CONJUNCION general;

ingredientes :
    | ingredientes PALABRA {insertFirst(1,$1,0);}
    | ingredientes CONJUNCION PALABRA {insertFirst(2,$3,0);}
    ;

utensilios :
    | utensilios PALABRA {insertFirst(1,$2,1);}
    | utensilios CONJUNCION PALABRA {insertFirst(2,$3,1);}
    ;

general :
    | general PALABRA {printf("1 %s\n",$2);insertFirst(1,$2,2);}
    | general CONJUNCION PALABRA {printf("2 %s\n",$3);insertFirst(2,$3,2);}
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
    printf("%s",getWhere());
    printf("%d\n",getLength(0));
    printf("%d\n",getLength(1));
    printf("%d\n",getLength(2));

    return 0;
}

void yyerror (char const *s) {
    fprintf (stderr, "%s\n", s);
}

int numLists = 3;

struct node *headIngredients = NULL;
struct node *currentIngredients = NULL;

struct node *headUtensils = NULL;
struct node *currentUtensils = NULL;

struct node *headGeneral = NULL;
struct node *currentGeneral = NULL;

struct node* createList(char* name){ printf("%s\n",name);}

void printList(int list) {
    struct node *ptr = NULL;
    switch(list){
        case 0: ptr = headIngredients; break;
        case 1: ptr = headUtensils; break;
        case 2: ptr = headGeneral; break;
    }
    printf("\n[ ");

    //start from the beginning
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


char* getWhereLists(int list) {
    struct node *ptr = NULL;
    char* condition = NULL;
    switch(list){
        case 0: ptr = headIngredients; condition="\"INGREDIENT\" IN ("; break;
        case 1: ptr = headUtensils; condition="\"UTENSIL\" IN ("; break;
        case 2: ptr = headGeneral; condition="\"GENERAL\" IN ("; break;
    }

    char * output = (char *) malloc(strlen(condition));
    strcpy(output, condition);

    while(ptr != NULL) {
        output = appendString(output,"\"");
        output = appendString(output,ptr->data);
        output = appendString(output,"\", ");
        ptr = ptr->next;
    }
    char * trueoutput = (char *) malloc(strlen(output));
    strcpy(trueoutput,output);
    trueoutput[strlen(output)-2]=0;
    trueoutput = appendString(trueoutput,")");
    //strncat(output,")",2);
    //free(output);

    return trueoutput;
}

int* getLists(){
    int *arr=malloc(numLists);
    for(int i=0;i<numLists;i++){
        arr[i]=isEmpty(i)^1;
    }
    return arr;
}

char* getWhere() {
    char* output = "WHERE ";
    int* lists = getLists();
    int written = 0;
    for(int i = 0;i<numLists;i++){
        if(lists[i]){
            char* whereClause = NULL;
            char* tmp = NULL;
            switch(i){
                case 0: if(written){
                            output = appendString(output," AND ");
                        }
                        output = appendString(output,getWhereLists(0));
                        written=1;
                        break;
                case 1: if(written){
                            output = appendString(output," AND ");
                        }
                        output = appendString(output,getWhereLists(1));
                        written=1;
                        break;
                case 2: if(written){
                            output = appendString(output," AND ");
                        }
                        output = appendString(output,getWhereLists(2));
                        written=1;
                        break;
            }
        }
    }
    output = appendString(output,"\n");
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
    }
}

int isEmpty(int list) {
    switch(list){
        case 0: return headIngredients == NULL; break;
        case 1: return headUtensils == NULL; break;
        case 2: return headGeneral == NULL; break;
    }
}

int getLength(int list) {
    struct node *ptr = NULL;
    int length = 0;
    switch(list){
        case 0: ptr = headIngredients; break;
        case 1: ptr = headUtensils; break;
        case 2: ptr = headGeneral; break;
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
    }
}
