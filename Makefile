CC=gcc
CFLAGS=-g
CPPFLAGS=-std=gnu90 -Wall -pedantic
FILEPATH=/student/cmpt332/pthreads


lab1: linux-lib.o sample-linux.o linux-lib.a
	${CC} ${CLFAGS} ${CPPFLAGS} -I${FILEPATH} -I. -o lab1 -L${FILEPATH}/lib/Linuxx86_64 sample-linux.o -lpthreads -L. -l:linux-lib.a -znoexecstack

linux-lib.o: linux-lib.c lab1.h
	${CC} ${CFLAGS} ${CPPFLAGS} -I. -o linux-lib.o -c linux-lib.c

sample-linux.o: sample-linux.c lab1.h 
	${CC} ${CFLAGS} ${CPPFLAGS} -I${FILEPATH} -I. -o sample-linux.o -c sample-linux.c

linux-lib.a: linux-lib.o
	ar -c -r -s linux-lib.a linux-lib.o

clean:
	rm -f lab1 linux-lib.o sample-linux.o linux-lib.a
	@echo "All cleaned up :)"

