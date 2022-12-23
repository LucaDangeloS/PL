FUENTE = practicaFinal
LIB = lfl
UTILS = utils
SYMBOLS = symbols
EXAMPLES_FOLDER = examples/
COMPILED_OUTPUT = $(EXAMPLES_FOLDER)compiled/

# Cambiar en funcion del ejemplo que se quiera probar
FICHERO_DE_PRUEBA = symbols

OUTPUT = $(FICHERO_DE_PRUEBA)
PRUEBA = $(EXAMPLES_FOLDER)$(FICHERO_DE_PRUEBA).txt
TEST_FILES = $(wildcard $(EXAMPLES_FOLDER)*.txt)
ARGS = 
# All final compiled .c output files will be under the compiled folder inside the examples folder

# Generates the final .c output file from the pseudocode
generate: compile run clean
# Generates, then compiles and runs the final .c output file
all: generate compile-output run-output
# Generates the final .c output file from the pseudocode for all the examples
test: compile-all-output

# Generate output binary program

compile:
	flex $(FUENTE).l
	bison -o $(FUENTE).tab.c $(FUENTE).y -yd -Wcounterexamples
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(UTILS).c $(SYMBOLS).c -$(LIB) -ly

# Generate output .c file

run: compile
	./$(FUENTE) $(ARGS) $(PRUEBA) $(COMPILED_OUTPUT)$(OUTPUT).c


# Test output .c file

compile-output: 
	gcc $(COMPILED_OUTPUT)$(OUTPUT).c -o $(COMPILED_OUTPUT)$(OUTPUT)

run-output: 
	$(COMPILED_OUTPUT)$(OUTPUT)

compile-all-output:
	# Run 'make generate' for all the examples in the examples folder
	mkdir -p $(COMPILED_OUTPUT)
	$(foreach file, $(TEST_FILES), make generate PRUEBA=$(file) OUTPUT=$(notdir $(basename $(file))) ARGS=-i;)

# Debug

debug: debug-compile
	./$(FUENTE) $(ARGS) $(PRUEBA)

debug-compile:
	flex -d $(FUENTE).l
	bison --verbose -d -t --o $(FUENTE).tab.c $(FUENTE).y -yd -Wcounterexamples
	gcc -o $(FUENTE) lex.yy.c $(FUENTE).tab.c $(UTILS).c $(SYMBOLS).c -$(LIB) -ly -g

debug-gdb: debug-compile
	gdb $(FUENTE)

# Clean

clean:
	rm -f lex.yy.c $(FUENTE).tab.c $(FUENTE).tab.h $(FUENTE).output

clean-compiled:
	rm -f $(COMPILED_OUTPUT)*.c

clean-all: clean clean-compiled
	rm -f $(FUENTE)