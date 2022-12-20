FUENTE = practicaFinal
LIB = lfl
EXTRA_FILES = utils
EXAMPLES_FOLDER = examples/
PRUEBA = $(EXAMPLES_FOLDER)symbols.txt

all: compile run clean2

compile:
	flex $(FUENTE).l
	bison -o $(FUENTE).tab.c $(FUENTE).y -yd
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(EXTRA_FILES).c -$(LIB) -ly

debug:
	flex $(FUENTE).l
	bison -o $(FUENTE).tab.c $(FUENTE).y -yd
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(EXTRA_FILES).c -$(LIB) -ly -g
	gdb $(FUENTE)

run:
	./$(FUENTE) < $(PRUEBA)

run2:
	./$(FUENTE) $(PRUEBA)

clean:
	rm $(FUENTE) lex.yy.c $(FUENTE).tab.c $(FUENTE).tab.h

clean2:
	rm lex.yy.c $(FUENTE).tab.c $(FUENTE).tab.h