include $(top_srcdir)/config/automake.common

DEFAULT_INCLUDES = -I. -I$(srcdir)

bin_PROGRAMS = medconforme
medconforme_SOURCES = medconforme.c
nodist_EXTRA_medconforme_SOURCES = dummy.cxx
medconforme_LDADD  = $(top_builddir)/src/libmed.la
EXTRA_DIST = Makefile.am.cmake

