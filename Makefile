default: libs exes
.PHONY: default libs exes

UNAME_S := $(shell uname -s)
ifeq ($(UNAME_S),Darwin)
RPATH = -Wl,-rpath,'@loader_path'
SO = dylib
else
RPATH = -Wl,-rpath,'$$ORIGIN'
SO = so
endif
CFLAGS = -fPIC
LIB_LDFLAGS = 
EXE_LDFLAGS = 

lib%.a: lib%.c
	$(CC) $(CFLAGS) -c $< -o $<.o
	$(AR) cr $@ $<.o
	ranlib $@

lib%.$(SO): lib%.c
	$(CC) $(CFLAGS) -shared $< -o $@ $(RPATH) $(LIB_LDFLAGS) $(LIB_LIBS)

libprof.$(SO): | libmpi.$(SO)
libprof.$(SO): override LIB_LIBS = -L. -lmpi

static = 0
ifeq ($(static),1)
libs: libmpi.a libprof.a
else
libs: libmpi.$(SO) libprof.$(SO)
endif

prog.exe: prog.c | libs
	$(CC)  $< -o $@ $(RPATH) $(EXE_LDFLAGS) -L. -lmpi
prog_prof.exe: prog.c | libs
	$(CC)  $< -o $@ $(RPATH) $(EXE_LDFLAGS) -L. -lprof -lmpi

exes: prog.exe prog_prof.exe

clean::
	$(RM) *.o *.a *.$(SO) *.exe
