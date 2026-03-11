ACLOCAL_AMFLAGS = -I config

AUX_DIST	= $(ac_aux_dir)/config.guess \
		  $(ac_aux_dir)/config.sub \
		  $(ac_aux_dir)/install-sh \
		  $(ac_aux_dir)/ltconfig \
		  $(ac_aux_dir)/ltmain.sh \
		  $(ac_aux_dir)/mdate-sh \
		  $(ac_aux_dir)/missing \
		  $(ac_aux_dir)/mkinstalldirs \
		  $(ac_aux_dir)/depcomp

##AUX_DIST_EXTRA  = $(ac_aux_dir)/

EXTRA_DIST = bootstrap LGPL.txt $(ac_aux_dir)/automake.common

MAINTAINERCLEANFILES = Makefile.in aclocal.m4 configure config-h.in stamp-h.in config.cache config.h.in config.log config.status $(AUX_DIST)

# Process the following directories
SUBDIRS = include src tests tools doc

