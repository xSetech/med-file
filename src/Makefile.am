include $(top_srcdir)/config/automake.common

AUTOMAKE_OPTIONS = foreign

SUBDIRS 	 = ci fi cfi misc hdfi .

##include_HEADERS	 = med.h

lib_LTLIBRARIES   = libmed.la libmedC.la
libmed_la_SOURCES = MEDaffiche.c
nodist_EXTRA_libmed_la_SOURCES = dummy.cxx
libmed_la_LDFLAGS = -no-undefined -version-info 2:5:1
libmed_la_LIBADD  = ci/libci.la fi/libfi.la cfi/libcfi.la misc/libmisc.la hdfi/libhdfi.la $(FLIBS)

libmedC_la_SOURCES = MEDaffiche.c
nodist_EXTRA_libmedC_la_SOURCES = dummy.cxx
libmedC_la_LDFLAGS = -no-undefined -version-info 2:5:1
libmedC_la_LIBADD  = ci/libci.la misc/libmisc.la hdfi/libhdfi.la


