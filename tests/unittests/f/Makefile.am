include $(top_srcdir)/config/automake.common

DEFAULT_INCLUDES = -I. -I$(srcdir)

TESTS_ENVIRONMENT = eval H5DUMP=@H5DUMP@ SRCDIR=$(srcdir) SRCDIR="$(abs_srcdir)" BUILDDIR="$(abs_builddir)" \
		EXECDIR="$(abs_builddir)" CP=${CP} CPYMED="no"

AM_LDFLAGS+= $(FTLDFLAGS)
LIBS += $(FTLIBS)
AM_LIBTOOLFLAGS = --tag=F77

testfdir = $(bindir)/testf

TESTS_LEC = Unittest_MEDlibrary_1.sh

TESTS_ECR = Unittest_MEDfile_1.sh

TESTS = $(TESTS_LEC) $(TESTS_ECR)

EXTRA_DIST = Unittest_MEDlibrary_1.sh Unittest_MEDfile_1.sh

LDADD = $(top_builddir)/src/libmed.la

testf_PROGRAMS = Unittest_MEDlibrary_1 Unittest_MEDfile_1

Unittest_MEDlibrary_1_SOURCES = Unittest_MEDlibrary_1.f 
Unittest_MEDfile_1_SOURCES = Unittest_MEDfile_1.f 

CLEANFILES= \
Unittest_MEDfile_1.med \
Unittest_MEDfile_1.dump


SUBDIRS = dumps.ref .
