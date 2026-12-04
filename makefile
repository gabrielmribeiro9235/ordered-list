CC = gcc
CFLAGS = -Wall -Wextra

.PHONY: all clean

all: main

main: main.o list/list.o
	  $(CC) $(CFLAGS) -o main main.o list/list.o

main.o: main.c list/list.h
	  $(CC) $(CFLAGS) -c -o main.o main.c

list/list.o: list/list.c list/list.h
	  $(CC) $(CFLAGS) -c -o list/list.o list/list.c

clean:
	  rm -f main main.o list/*.o