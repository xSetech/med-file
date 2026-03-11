#include $(top_srcdir)/config/automake.common.2.3.6
include $(top_srcdir)/config/automake.common
include $(srcdir)/config/medimport.common

DEFAULT_INCLUDES = -I. -I$(srcdir)

AUTOMAKE_OPTIONS = foreign

SUBDIRS 	 = include 2.1.x 2.3.1 2.3.6 .

AM_CPPFLAGS+= -I$(srcdir)/include

lib_LTLIBRARIES   = libmedimport.la 
libmedimport_la_SOURCES = libmedimport.c MAJ_version.c
nodist_EXTRA_libmedimport_la_SOURCES = dummy1.cxx
libmedimport_la_LDFLAGS = -L$(top_builddir)/src/ -lmed -no-undefined -version-info 1:1:1
libmedimport_la_LIBADD  = 2.1.x/libMaj21To22.la 2.3.1/libMaj231To232.la 2.3.6/libMaj236To300.la

#lib_LTLIBRARIES   += libmedimportcxx.la 
#libmedimportcxx_la_SOURCES = libmedimportbuilt.cxx
#libmedimportcxx_la_LDFLAGS = -L$(top_builddir)/src/ -lmed -no-undefined -version-info 0:0:0
#libmedimportcxx_la_LIBADD  = 2.1.x/libMaj21To22cxx.la 2.3.1/libMaj231To232cxx.la
#CLEANFILES = libmedimportbuilt.cxx

bin_PROGRAMS = medimport
medimport_SOURCES = medimport.c
nodist_EXTRA_medimport_SOURCES = dummy2.cxx
medimport_LDADD  = ./libmedimport.la $(top_builddir)/src/libmed.la

noinst_PROGRAMS = medimportcxx
medimportcxx_SOURCES = medimportcxx.cxx
#medimportcxx_LDADD  = ./libmedimportcxx.la $(top_builddir)/src/libmed.la
medimportcxx_LDADD  = ./libmedimport.la $(top_builddir)/src/libmed.la

EXTRA_DIST = Makefile.am.cmake

