FUENTE = practicaFinal
PRUEBA = input.txt
LIB = lfl

all: compile run clean2

compile:
	flex $(FUENTE).l
	bison -o $(FUENTE).tab.c $(FUENTE).y -yd
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c -$(LIB) -ly

run:
	./$(FUENTE) < $(PRUEBA)

run2:
	./$(FUENTE) $(PRUEBA)

clean:
	rm $(FUENTE) lex.yy.c $(FUENTE).tab.c $(FUENTE).tab.h

clean2:
	rm lex.yy.c $(FUENTE).tab.c $(FUENTE).tab.h