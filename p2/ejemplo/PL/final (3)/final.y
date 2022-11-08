%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int yylex();
void insertFirst(int key, char * data,int cantidadIng,int list);
struct node* createList(char* name);
struct node* pop(int list);
void printList(int list);
char* getWhereLists(int list);
char* getWhere();
int isEmpty(int list);
int* getLists();
char* appendString(char* output,char* cpyString);
void yyerror (char const *s);
int cantidadtonumero(char* ctiempo);
char* getQuery();

struct node {
   char * data;
   int key;
   int cantidad;
   struct node *next;
};

int numLists = 5;
int tiempo = 0;
int tiempoJusto = 0;
int demasiadoTiempo = 0;
int dificultad = 0;

%}

%union{
    int valInt;
	char *valString;
}

%token <valInt> NUMERO
%token <valString> CONJUNCION INGREDIENTES UTENSILIOS TENGO QUIERO PALABRA NEGACION TIEMPO MINUTOS HORAS POCACANTIDAD MUCHACANTIDAD BASTANTECANTIDAD DEMASIADACANTIDAD DIFICULTAD DIFICULTADBAJA DIFICULTADMEDIA DIFICULTADALTA EOL
%type <valString> ingredientes listado listaIngredientes listaUtensilios utensilios general generalNo listaQuiero tiempo nivelDificultad
%start S

%%

S : listado;

listado :
	|listado listaIngredientes
	|listado listaUtensilios
	|listado listaTengo
	|listado listaNoTengo
	|listado listaQuiero
	|listado listaTiempo
	|listado listadificultad
	|listado CONJUNCION
	|listado EOL
	|listado
	;

listaIngredientes :
    | INGREDIENTES CONJUNCION ingredientes
    | INGREDIENTES ingredientes
    ;

listaUtensilios :
    | UTENSILIOS CONJUNCION utensilios
    | UTENSILIOS utensilios
    ;

listaTengo :
    | TENGO CONJUNCION general
    | TENGO general
    ;

listaNoTengo :
    | NEGACION TENGO CONJUNCION generalNo
    | NEGACION TENGO generalNo
    ;

listaQuiero :
    | QUIERO CONJUNCION listaQuiero
    | QUIERO listaQuiero
    ;

listaTiempo : tiempo;

listadificultad :
    | nivelDificultad DIFICULTAD
    | DIFICULTAD nivelDificultad
    ;

ingredientes :
    | ingredientes PALABRA {insertFirst(1,$2,0,0);}
    | ingredientes CONJUNCION PALABRA {insertFirst(2,$3,0,0);}
    | ingredientes CONJUNCION CONJUNCION PALABRA {insertFirst(2,$4,0,0);}
    | ingredientes PALABRA NUMERO{insertFirst(1,$2,$3,0);}
    | ingredientes CONJUNCION PALABRA NUMERO{insertFirst(2,$3,$4,0);}
    | ingredientes NUMERO PALABRA{insertFirst(1,$3,$2,0);}
    | ingredientes CONJUNCION NUMERO PALABRA{insertFirst(2,$4,$3,0);}
    ;

utensilios :
    | utensilios PALABRA {insertFirst(1,$2,0,1);}
    | utensilios CONJUNCION PALABRA {insertFirst(2,$3,0,1);}
    ;


general :
    | general PALABRA {insertFirst(1,$2,0,2);}
    | general CONJUNCION PALABRA {insertFirst(2,$3,0,2);}
    | general CONJUNCION CONJUNCION PALABRA {insertFirst(2,$4,0,2);}
    | general PALABRA NUMERO{insertFirst(1,$2,$3,2);}
    | general CONJUNCION PALABRA NUMERO{insertFirst(2,$3,$4,2);}
    | general NUMERO PALABRA{insertFirst(1,$3,$2,2);}
    | general CONJUNCION NUMERO PALABRA{insertFirst(2,$4,$3,2);}
    ;


generalNo :
    | generalNo PALABRA {insertFirst(1,$2,0,3);}
    | generalNo NEGACION PALABRA {insertFirst(2,$3,0,3);}
    | generalNo NEGACION TENGO PALABRA {insertFirst(2,$4,0,3);}
    | generalNo CONJUNCION PALABRA {insertFirst(2,$3,0,3);}
    | generalNo CONJUNCION NEGACION PALABRA {insertFirst(2,$4,0,3);}
    | generalNo CONJUNCION NEGACION TENGO PALABRA {insertFirst(2,$5,0,3);}
    ;

listaQuiero :
    | listaQuiero PALABRA {insertFirst(1,$2,0,4);}
    | listaQuiero CONJUNCION PALABRA {insertFirst(2,$3,0,4);}
    ;

tiempo :
    | TENGO tiempo
    | POCACANTIDAD TIEMPO {tiempo=20;}
    | MUCHACANTIDAD TIEMPO {tiempo=45;}
    | BASTANTECANTIDAD TIEMPO {tiempo=60;}
    | DEMASIADACANTIDAD TIEMPO {tiempo=60; demasiadoTiempo=1;}
    | NUMERO MINUTOS {tiempoJusto=$1;}
    | NUMERO HORAS {tiempoJusto=$1*60;}
    ;

nivelDificultad :
    | DIFICULTADBAJA {dificultad=3;}
    | DIFICULTADMEDIA {dificultad=6;}
    | DIFICULTADALTA {dificultad=10;}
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
    printf("\n");
    char* query = getQuery();
    printf("%s",query);
    printf("\n");
    return 0;
}

void yyerror (char const *s) {
    fprintf (stderr, "%s\n", s);
}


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
        printf("(%s %d) ",ptr->data,ptr->cantidad);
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

char* prepareQuery(char* trueoutput, char* outputAlt,int list){
    char* inicio = "";
    switch(list){
        case 0: inicio = appendString(inicio,"(i.ingrediente IN ("); break;
        case 1: inicio = appendString(inicio,"(u.utensilio IN ("); break;
        case 2: inicio = appendString(inicio,"(i.ingrediente IN ("); break;
        case 3: inicio = appendString(inicio,"(i.ingrediente NOT IN ("); break;
        case 4: inicio = appendString(inicio,"(r.resultado IN ("); break;
    }
    char* output="";
    output=appendString(output,inicio);
    output=appendString(output,trueoutput);
    if(strlen(outputAlt)){output=appendString(output,outputAlt);}
    output=appendString(output,")");
    if(list==2 || list==3){
        if(list==2){
            output=appendString(output," OR u.utensilio IN (");
        }else{
            output=appendString(output," OR u.utensilio NOT IN (");
        }
        output=appendString(output,trueoutput);
        output=appendString(output,")");
    }
    output=appendString(output,")");

    return output;

}

char* getWhereLists(int list) {
    struct node *ptr = NULL;
    char* output = "";
    char* outputAlt = "";
    switch(list){
        case 0: ptr = headIngredients; break;
        case 1: ptr = headUtensils; break;
        case 2: ptr = headGeneral; break;
        case 3: ptr = headGeneralNo; break;
        case 4: ptr = headQuiero; break;
    }
    while(ptr != NULL) {
        if(ptr->cantidad == 0){
            output = appendString(output,"\"");
            output = appendString(output,ptr->data);
            output = appendString(output,"\", ");
        }else{
            outputAlt = appendString(outputAlt,") OR (i.ingrediente=\"");
            outputAlt = appendString(outputAlt,ptr->data);
            outputAlt = appendString(outputAlt,"\" AND i.cantidad <=");
            char* dest = (char *)malloc(sizeof(ptr->cantidad));
            sprintf(dest, "%d", ptr->cantidad);
            outputAlt = appendString(outputAlt,dest );
        }
        ptr = ptr->next;

    }
    char * trueoutput = (char *) malloc(strlen(output));
    strcpy(trueoutput,output);
    trueoutput[strlen(output)-2]=0;
    trueoutput=prepareQuery(trueoutput,outputAlt,list);

    return trueoutput;
}

int* getLists(){
    int *arr=malloc(numLists);
    for(int i=0;i<numLists;i++){
        arr[i]=isEmpty(i)^1;
    }
    return arr;
}

char* appendQuery(char* start, char* end){
    if(!strlen(start)){
        start=appendString(start,"WHERE ");
    }else{
        start=appendString(start," AND ");
    }
    start=appendString(start,end);
    return start;
}

char* getWhere() {
    int* lists = getLists();
    char* query = "";
    for(int i = 0;i<numLists;i++){
        if(lists[i]){
            char* whereClause = NULL;
            char* tmp = NULL;
            switch(i){
                case 0: query=appendQuery(query,getWhereLists(0));
                        break;
                case 1: query=appendQuery(query,getWhereLists(1));
                        break;
                case 2: query=appendQuery(query,getWhereLists(2));
                        break;
                case 3: query=appendQuery(query,getWhereLists(3));
                        break;
                case 4: query=appendQuery(query,getWhereLists(4));
                        break;
            }
        }
    }

    int tiempoFinal = tiempo + tiempoJusto;
    if(tiempoFinal>0){
        char* appendAnd=" AND";
        if(strlen(query)){
            query=appendString(query,appendAnd);
        }
        if(demasiadoTiempo){
            query=appendString(query," (r.tiempo>=60)");
        }else{
            query=appendString(query," (r.tiempo<=");
            char* dest = (char *)malloc(sizeof(tiempoFinal));
            sprintf(dest, "%d", tiempoFinal);
            query=appendString(query,dest);
            query=appendString(query,")");
        }
    }

    if(dificultad>0){
        char* appendAnd=" AND";
        if(strlen(query)){
            query=appendString(query,appendAnd);
        }
        query=appendString(query," (r.dificultad<=");
        char* dest = (char *)malloc(sizeof(dificultad));
        sprintf(dest, "%d", dificultad);
        query=appendString(query,dest);
        query=appendString(query,")");
    }
    query=appendString(query,"\n");
    return query;
}

char* getSelect(){
    char* select = "SELECT r.receta, r.resultado, r.tiempo, r.dificultad, i.ingrediente, i.cantidad, u.utensilio, r.descripcion, r.metodo\n";
    return select;
}

char* getFrom(){
    char* from = "FROM recipes r LEFT JOIN recipe_ingredients ri ON (r.id = ri.recipe_id)\n";
    from = appendString(from,"LEFT JOIN ingredients i ON (ri.ingredient_id = i.id)\n");
    from = appendString(from,"LEFT JOIN recipe_utensils ru ON (r.id = ru.recipe_id)\n");
    from = appendString(from,"LEFT JOIN utensils u ON (ru.utensil_id = u.id)\n");
    return from;
}

char* getQuery(){
    char* query = "";
    query = appendString(query,getSelect());
    query = appendString(query,getFrom());
    query = appendString(query,getWhere());
    return query;
}

void insertFirst(int key, char * data, int cantidadIng, int list) {
    struct node *link = (struct node*) malloc(sizeof(struct node));
    char * inputData = NULL;
    int prevCantidad=0;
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
            prevCantidad=element->cantidad;
        }
    }else{
        inputData = (char *) malloc(1 + strlen(data));
        strcpy(inputData, data);
    }
    link->key = key;
    link->data = inputData;
    if(prevCantidad){
        link->cantidad = prevCantidad;
    }else{
        link->cantidad = cantidadIng;
    }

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
