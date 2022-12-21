FUENTE = practicaFinal
LIB = lfl
UTILS = utils
SYMBOLS = symbols
EXAMPLES_FOLDER = examples/
PRUEBA = $(EXAMPLES_FOLDER)inputif.txt

all: compile run clean2

compile:
	flex $(FUENTE).l
	bison -o $(FUENTE).tab.c $(FUENTE).y -yd -Wcounterexamples
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(UTILS).c $(SYMBOLS).c -$(LIB) -ly

debug:
	flex $(FUENTE).l
	bison -t --o $(FUENTE).tab.c $(FUENTE).y -yd
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(UTILS).c $(SYMBOLS).c -$(LIB) -ly

run:
	./$(FUENTE) < $(PRUEBA)

run2:
	./$(FUENTE) $(PRUEBA)

clean:
	rm $(FUENTE) lex.yy.c $(FUENTE).tab.c $(FUENTE).tab.h

clean2:
	rm lex.yy.c $(FUENTE).tab.c $(FUENTE).tab.h