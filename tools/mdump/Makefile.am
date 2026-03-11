include $(top_srcdir)/config/automake.common

DEFAULT_INCLUDES = -I. -I$(srcdir)

bin_PROGRAMS = mdump
mdump_SOURCES = mdump.c MED23meshIterators.c MED23fieldIterators.c
nodist_EXTRA_mdump_SOURCES = dummy.cxx
mdump_LDADD  = $(top_builddir)/src/libmed.la

EXTRA_DIST = xmdump.in Makefile.am.cmake
bin_SCRIPTS = xmdump
