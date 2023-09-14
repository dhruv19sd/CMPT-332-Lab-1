CC=gcc
CFLAGS=-g
CPPFLAGS=-std=gnu90 -Wall -pedantic
FILEPATH=/student/cmpt332/pthreads
PPATH=$(FILEPATH)/lib/
COMPNAME=$(shell uname -s)
NAMECOMP=$(shell uname -m)

ARM_PREFIX=arm-linux-gnueabihf-
SUFFIX=-10
ARM_CC = $(ARM_PREFIX)$(CC)$(SUFFIX)
ARM_LIBRARY=$(PPATH)Linuxarmv7l

PCC_PREFIX=powerpc-linux-gnu-
PCC_CC= $(PCC_PREFIX)${CC}$(SUFFIX)
PPC_LIBRARY= $(PPATH)Linuxppc

all: x86_64 arm ppc


#on intel x86
x86_64: sample-linux
sample-linux: linux-lib.o sample-linux.o linux-lib.a
	${CC} ${CLFAGS} ${CPPFLAGS} -I${FILEPATH} -I. -o sample-linux -L${FILEPATH}/lib/${COMPNAME}${NAMECOMP} sample-linux.o -lpthreads -L. -l:linux-lib.a -znoexecstack

linux-lib.o: linux-lib.c lab1.h
	${CC} ${CFLAGS} ${CPPFLAGS} -I. -o linux-lib.o -c linux-lib.c

sample-linux.o: sample-linux.c lab1.h 
	${CC} ${CFLAGS} ${CPPFLAGS} -I${FILEPATH} -I. -o sample-linux.o -c sample-linux.c

linux-lib.a: linux-lib.o
	ar -c -r -s linux-lib.a linux-lib.o

#on arm:
arm: sample-linux-arm
sample-linux-arm: raspi-lib.o sample-raspi.o raspi-lib.a
	${ARM_CC} ${CLFAGS} ${CPPFLAGS} -I${FILEPATH} -I. -o sample-linux-arm sample-raspi.o -L${ARM_LIBRARY} -lpthreads -L. -l:raspi-lib.a -znoexecstack                                                                             
                                                                                                                                                                                                                                             
raspi-lib.o: linux-lib.c lab1.h                                                                                                                                                                                                           
	${ARM_CC} ${CFLAGS} ${CPPFLAGS} -I. -o raspi-lib.o -c linux-lib.c                                                                                                                                                                        
                                                                                                                                                                                                                                             
sample-raspi.o: sample-linux.c lab1.h                                                                                                                                                                                                     
	${ARM_CC} ${CFLAGS} ${CPPFLAGS} -I${FILEPATH} -I. -o sample-raspi.o -c sample-linux.c                                                                                                                                                    
                                                                                                                                                                                                                                             
raspi-lib.a: raspi-lib.o	
	ar -c -r -s raspi-lib.a raspi-lib.o 



#on ppc:
ppc: sample-linux-ppc
sample-linux-ppc: ppc-lib.o sample-ppc.o ppc-lib.a
	${PCC_CC} ${CLFAGS} ${CPPFLAGS} -I${FILEPATH} -I. -o sample-linux-ppc sample-ppc.o -L${PPC_LIBRARY} -lpthreads -L. -l:ppc-lib.a -znoexecstack                                                                             

ppc-lib.o: linux-lib.c lab1.h
	${PCC_CC} ${CFLAGS} ${CPPFLAGS} -I. -o ppc-lib.o -c linux-lib.c                                                                                                                                                                        

sample-ppc.o: sample-linux.c lab1.h
	${PCC_CC} ${CFLAGS} ${CPPFLAGS} -I${FILEPATH} -I. -o sample-ppc.o -c sample-linux.c                                                                                                                                                    

ppc-lib.a: ppc-lib.o 
	ar -c -r -s ppc-lib.a ppc-lib.o 


clean:
	rm -f sample-linux sample-linux-arm sample-linux-ppc  *.o *.a
	@echo "All cleaned up :)"

