FUENTE = practicaFinal
LIB = lfl
UTILS = utils
SYMBOLS = symbols
EXAMPLES_FOLDER = examples/

FICHERO_DE_PRUEBA = menu.txt
OUTPUT = output

PRUEBA = $(EXAMPLES_FOLDER)$(FICHERO_DE_PRUEBA)
TEST_FILES = $(wildcard $(EXAMPLES_FOLDER)*.txt)
ARGS =ia

generate: run clean compile run
all: generate run-output
test: generate run-all-output

# Generate output .c file

compile:
	flex $(FUENTE).l
	bison -o $(FUENTE).tab.c $(FUENTE).y -yd -Wcounterexamples
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(UTILS).c $(SYMBOLS).c -$(LIB) -ly


run: compile
	./$(FUENTE) -$(ARGS) $(PRUEBA) $(OUTPUT).c


# Test output .c file

compile-output: 
	gcc $(OUTPUT).c -o $(OUTPUT)

run-output: 
	./$(OUTPUT)

run-all-output:
	# Run each file in examples folder and store output for each file in the compiled folder
	@for file in $(TEST_FILES); do \
		$(MAKE) run PRUEBA=$$file; \
		$(MAKE) compile-output; \
		$(MAKE) run-output; \
		mv $(OUTPUT) compiled/$(notdir $$file).out; \
	done

# Debug

debug:
	flex -d $(FUENTE).l
	bison --verbose -d -t --o $(FUENTE).tab.c $(FUENTE).y -yd -Wcounterexamples
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(UTILS).c $(SYMBOLS).c -$(LIB) -ly -g
	gdb $(FUENTE)

run-debug: debug
	./$(FUENTE) -$(ARGS) $(PRUEBA)

# Clean

clean:
	rm -f lex.yy.c $(FUENTE).tab.c $(FUENTE).tab.h $(FUENTE).output

clean-all: clean
	rm -f $(FUENTE)

