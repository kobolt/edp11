OBJECTS=main.o unibus.o kd11.o kd11_trace.o mem.o m9312.o dl11.o rl11.o rx11.o la36.o vt52.o ky11.o
CFLAGS=-Wall -Wextra

ifeq ($(findstring UTF-8, $(LC_ALL)), UTF-8)
CFLAGS+=-DUNICODE
LDFLAGS=-lncursesw
else
LDFLAGS=-lcurses
endif

all: edp11

edp11: ${OBJECTS}
	gcc -o edp11 $^ ${LDFLAGS}

main.o: main.c
	gcc -c $^ ${CFLAGS}

unibus.o: unibus.c
	gcc -c $^ ${CFLAGS}

kd11.o: kd11.c
	gcc -c $^ ${CFLAGS}

kd11_trace.o: kd11_trace.c
	gcc -c $^ ${CFLAGS}

mem.o: mem.c
	gcc -c $^ ${CFLAGS}

m9312.o: m9312.c
	gcc -c $^ ${CFLAGS}

dl11.o: dl11.c
	gcc -c $^ ${CFLAGS}

rl11.o: rl11.c
	gcc -c $^ ${CFLAGS}

rx11.o: rx11.c
	gcc -c $^ ${CFLAGS}

la36.o: la36.c
	gcc -c $^ ${CFLAGS}

vt52.o: vt52.c
	gcc -c $^ ${CFLAGS}

ky11.o: ky11.c
	gcc -c $^ ${CFLAGS}

.PHONY: clean
clean:
	rm -f *.o edp11

