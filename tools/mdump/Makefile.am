include $(top_srcdir)/config/automake.common

bin_PROGRAMS = mdump
mdump_SOURCES = mdump.c
nodist_EXTRA_mdump_SOURCES = dummy.cxx
mdump_LDADD  = $(top_builddir)/src/libmed.la

EXTRA_DIST = xmdump.in Makefile.am.cmake
bin_SCRIPTS = xmdump
