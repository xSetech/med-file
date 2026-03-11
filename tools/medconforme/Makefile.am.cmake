include $(top_srcdir)/config/automake.common

bin_PROGRAMS = medconforme
medconforme_SOURCES = medconforme.c
nodist_EXTRA_medconforme_SOURCES = dummy.cxx
medconforme_CFLAGS = -I@top_srcdir@/include -I@top_builddir@/include $(HDF5_INCLUDES)
medconforme_LDADD  = $(top_builddir)/src/libmed.la

