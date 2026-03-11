include $(top_srcdir)/config/automake.common

AUTOMAKE_OPTIONS = foreign

SUBDIRS 	 = ci fi cfi misc hdfi .

##include_HEADERS	 = med.h

lib_LTLIBRARIES   = libmed.la libmedC.la
libmed_la_SOURCES = MEDaffiche.c
libmed_la_LDFLAGS = -no-undefined -version-info 1:2:0
libmed_la_LIBADD  = ci/libci.la fi/libfi.la cfi/libcfi.la misc/libmisc.la hdfi/libhdfi.la $(FLIBS)

libmedC_la_SOURCES = MEDaffiche.c
libmedC_la_LDFLAGS = -no-undefined -version-info 1:2:0
libmedC_la_LIBADD  = ci/libci.la misc/libmisc.la hdfi/libhdfi.la


