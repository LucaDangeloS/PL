FUENTE = practicaFinal
LIB = lfl
UTILS = utils
SYMBOLS = symbols
EXAMPLES_FOLDER = examples/
COMPILED_FOLDER = $(EXAMPLES_FOLDER)compiled/
PRUEBA = $(EXAMPLES_FOLDER)inputif.txt
TEST_FILES = $(wildcard $(EXAMPLES_FOLDER)*.txt)
FIRST_ARG = $(strip $(word 2,$(MAKECMDGOALS)))
OPEN_CODE =true
all: compile run clean2

compile:
	flex $(FUENTE).l
	bison -o $(FUENTE).tab.c $(FUENTE).y -yd -Wcounterexamples
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(UTILS).c $(SYMBOLS).c -$(LIB) -ly

debug:
	flex $(FUENTE).l
	bison -t --debug --o $(FUENTE).tab.c $(FUENTE).y -yd -Wcounterexamples
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(UTILS).c $(SYMBOLS).c -$(LIB) -ly -g
	gdb $(FUENTE)

run:
	./$(FUENTE) < $(PRUEBA)

run2:
	./$(FUENTE) $(PRUEBA)

clean:
	rm $(FUENTE) lex.yy.c $(FUENTE).tab.c $(FUENTE).tab.h

clean2:
	rm lex.yy.c $(FUENTE).tab.c $(FUENTE).tab.h

test:
	echo -e "Testing file $(FIRST_ARG) \n"; \
	mkdir -p $(COMPILED_FOLDER);
	./$(FUENTE) < $(EXAMPLES_FOLDER)$(FIRST_ARG) > $(COMPILED_FOLDER)$(basename $(FIRST_ARG)).c
	cat $(COMPILED_FOLDER)$(basename $(FIRST_ARG)).c
ifeq ($(OPEN_CODE),true)
	code $(COMPILED_FOLDER)$(basename $(FIRST_ARG)).c
endif


testall:
	@for file in $(notdir $(TEST_FILES)); do \
		make test FIRST_ARG=$$file OPEN_CODE=false;  \
	done

testc: test
	$(CC) $(CFLAGS) -o $(EXAMPLES_FOLDER)$(basename $(FIRST_ARG)) $(COMPILED_FOLDER)$(basename $(FIRST_ARG)).c

testcall:
	OPEN_CODE=false
	@for file in $(notdir $(TEST_FILES)); do \
		make testc FIRST_ARG=$$file OPEN_CODE=false; \
	done

