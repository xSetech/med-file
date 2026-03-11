#include $(top_srcdir)/config/automake.common.2.3.6
include $(top_srcdir)/config/automake.common
include $(srcdir)/../config/medimport.common

DEFAULT_INCLUDES = -I. -I$(srcdir)

AM_CPPFLAGS+=-I$(srcdir)/../include -I$(builddir) -DMED_MESGERR_FOR_TOOLS

noinst_LTLIBRARIES = libMaj500To510.la
libMaj500To510_la_SOURCES   = \
MAJ_500_510_dataset_attr_ILC.c

# buildCxxFile =  \
# MAJ_500_510_champsbuilt.cxx

# noinst_LTLIBRARIES += libMaj500To510cxx.la
# libMaj500To510cxx_la_SOURCES   = $(buildCxxFile)

MAJ_500_510_dataset_attr_ILC.c:_MEDvisit.c

BUILT_SOURCES= _MEDvisit.c

_MEDvisit.c:
	${LN_S} -f $(top_srcdir)/src/hdfi/_MEDvisit.c $@

# CLEANFILES = $(buildCxxFile)
EXTRA_DIST = CMakeLists.txt
