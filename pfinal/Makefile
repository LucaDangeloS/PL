FUENTE = practicaFinal
LIB = lfl
UTILS = utils
SYMBOLS = symbols
EXAMPLES_FOLDER = examples/
PRUEBA = $(EXAMPLES_FOLDER)menu.txt
TEST_FILES = $(wildcard $(EXAMPLES_FOLDER)*.txt)
ARGS =ia

all: run clean

compile:
	flex $(FUENTE).l
	bison -o $(FUENTE).tab.c $(FUENTE).y -yd -Wcounterexamples
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(UTILS).c $(SYMBOLS).c -$(LIB) -ly

debug:
	flex -d $(FUENTE).l
	bison --verbose -d -t --o $(FUENTE).tab.c $(FUENTE).y -yd -Wcounterexamples
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(UTILS).c $(SYMBOLS).c -$(LIB) -ly -g
	gdb $(FUENTE)

run: compile
	./$(FUENTE) -$(ARGS) $(PRUEBA)

run-debug: debug
	./$(FUENTE) -$(ARGS) $(PRUEBA)

run-all:compile
	@for file in $(notdir $(TEST_FILES)); do \
		./$(FUENTE) $(ARGS) $(PRUEBA);  \
	done

clean:
	rm -f lex.yy.c $(FUENTE).tab.c $(FUENTE).tab.h $(FUENTE).output

clean-all: clean
	rm -f $(FUENTE)

