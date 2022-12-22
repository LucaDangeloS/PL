#include "symbols.h"

void printSymbolsTable(symbol_table_t* table) {
    symbol_table_t* current = table;
    while (current != NULL) {
        printf("Symbol: %s\n", current->symbol->arg_name);
        current = current->next;
    }
    printf("--------\n");
}   

symbol_table_t* createSymbolTable() {
    symbol_table_t* table = malloc(sizeof(symbol_table_t));
    table->symbol = NULL;
    table->next = NULL;
    return table;
}

symbol_table_t* copySymbolTable(symbol_table_t* table) {
    symbol_table_t* new_table = createSymbolTable();
    symbol_table_t* current = table;
    while (current != NULL) {
        addSymbol(new_table, current->symbol);
        current = current->next;
    }
    return new_table;
}

symbol_t* createSymbol(ARG_T type, char* name, int line) {
    symbol_t* symbol = malloc(sizeof(symbol_t));
    symbol->arg_type = type;
    symbol->arg_name = name;
    symbol->line = line;
    return symbol;
}

void addSymbol(symbol_table_t* table, symbol_t* symbol) {
    while (getNext(table) != NULL) {
        table = getNext(table);
    }
    if (table->symbol == NULL) {
        table->symbol = symbol;
        return;
    }
    table->next = malloc(sizeof(symbol_table_t));
    table->next->symbol = symbol;
    getNext(table)->next = NULL;
}

symbol_t* getSymbol(symbol_table_t* table, char* name) {
    if (table == NULL) {
        return NULL;
    }
    while (table->next != NULL) {
        if (table->symbol != NULL && strcmp(table->symbol->arg_name, name) == 0) {
            return table->symbol;
        }
        table = getNext(table);
    }
    if (table->symbol != NULL && strcmp(table->symbol->arg_name, name) == 0) {
        return table->symbol;
    }
    return NULL;
}

void removeSymbol(symbol_table_t* table, char* name) {
    // remove the last symbol found in the table TODO
    if (table == NULL) {
        return;
    }
    symbol_table_t* prev = NULL;
    while (table->next != NULL) {
        if (table->symbol != NULL && strcmp(table->symbol->arg_name, name) == 0) {
            if (prev == NULL) {
                table->symbol = NULL;
                return;
            }
            prev->next = table->next;
            free(table);
            return;
        }
        prev = table;
        table = getNext(table);
    }
    if (table->symbol != NULL && strcmp(table->symbol->arg_name, name) == 0) {
        if (prev == NULL) {
            table->symbol = NULL;
            return;
        }
        prev->next = table->next;
        free(table);
        return;
    }
}

void deleteSymbolTable(symbol_table_t* table) {
    if (table == NULL) {
        return;
    }
    struct symbol_table* tmp;
    while (table != NULL) {
        tmp = table;
        table = getNext(table);
        free(tmp);
    }
    free(table);
}

symbol_table_t* getNext(symbol_table_t* table) {
    return table->next;
}
