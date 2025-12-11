CC = g++
CFLAGS = -c -Wall

all:libhello.a main

main: main.o libhello.a
	$(CC) main.o -L. -lhello -o main

libhello.a: hello.o
	ar rcs libhello.a hello.a

%.o: %.cpp
	$(CC) $(CFLAGS) $< -o $@

clean:
	rm -rf *.o *.a main
