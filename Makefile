GCC = gcc

MODULO = modulo
MAIN = labRendiVelandia

PROGRAMA = labRendiVelandia

all: $(PROGRAMA)

$(PROGRAMA): $(MAIN).o $(MODULO).o
	$(GCC) $^ -o $@

$(MAIN).o: $(MAIN).c $(MODULO).h
	$(GCC) -c $(MAIN).c

$(MODULO).o: $(MODULO).c $(MODULO).h
	$(GCC) -c $(MODULO).c


clean:
	rm -f *.o $(PROGRAMA)

