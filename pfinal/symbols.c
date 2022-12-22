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
    // Check if the symbol table is empty
    if (table == NULL) {
        return;
    }

    symbol_table_t* prev = NULL;
    symbol_table_t* curr = table;
    symbol_table_t* lastMatched = NULL;

    // Iterate through the symbol table
    while (curr != NULL) {
        // Check if the current element has the matching name
        if (strcmp(curr->symbol->arg_name, name) == 0) {
            // Save a reference to the last matched element
            lastMatched = curr;
            prev = curr;
        }
        curr = getNext(curr);
    }

    // Remove the last matched element
    if (lastMatched != NULL) {
        if (prev == NULL) { // If the element to remove is the first one
            table = getNext(lastMatched);
        } else {
            prev->next = getNext(lastMatched);
        }
        free(lastMatched->symbol);
        free(lastMatched);
    }
}


void deleteSymbolTable(symbol_table_t* table) {
    symbol_table_t* curr = table;
    symbol_table_t* next;

    while (curr != NULL) {
        next = getNext(curr);
        free(curr->symbol);
        free(curr);
        curr = next;
    }
}

symbol_table_t* getNext(symbol_table_t* table) {
    return table->next;
}
