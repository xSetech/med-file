include $(top_srcdir)/config/automake.common
include $(srcdir)/../config/medimport.common

AM_CPPFLAGS+=-I$(srcdir)/../include

noinst_LTLIBRARIES = libMaj231To232.la
libMaj231To232_la_SOURCES   = \
MAJ_231_232_champs.c\
MED231champLireEtUnlink.c\
MED231datasetNumEcrire.c\
MED231datasetNumLire.c\
MED231champNormaliser.c

buildCxxFile =  \
MAJ_231_232_champsbuilt.cxx\
MED231champLireEtUnlinkbuilt.cxx\
MED231datasetNumEcrirebuilt.cxx\
MED231datasetNumLirebuilt.cxx\
MED231champNormaliserbuilt.cxx

noinst_LTLIBRARIES += libMaj231To232cxx.la
libMaj231To232cxx_la_SOURCES   = $(buildCxxFile)

CLEANFILES = $(buildCxxFile)