include $(top_srcdir)/config/automake.common

bin_PROGRAMS = mdump
mdump_SOURCES = mdump.c
nodist_EXTRA_mdump_SOURCES = dummy.cxx
mdump_CFLAGS = -I@top_srcdir@/include -I@top_builddir@/include $(HDF5_INCLUDES)
mdump_LDADD  = $(top_builddir)/src/libmed.la

EXTRA_DIST = xmdump.in
bin_SCRIPTS = xmdump
