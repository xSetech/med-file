include $(top_srcdir)/config/automake.common

TESTS_ENVIRONMENT = eval H5DUMP=@H5DUMP@ SRCDIR="$(abs_srcdir)" BUILDDIR="$(abs_builddir)" \
		EXECDIR="$(abs_builddir)" CP=${CP} CPYMED="no"

#TESTS_ENVIRONMENT += OUTPUT="yes" KEEPOUTPUTFILES="yes"
#TESTS_ENVIRONMENT +=  CHECKER="valgrind"
#TESTS_ENVIRONMENT += ROTATEFILES="no" KEEPOUTPUTFILES=yes

testcdir = $(bindir)/testc

##check_PROGRAMS
##bin_PROGRAMS

AM_CFLAGS = -DDEF_LECT_ECR 
#-DUSER_INTERLACE=MED_NO_INTERLACE
#-DDEF_LECT_AJOUT 

if WITHPMED

noinst_HEADERS = generateDatas.h  getBlocksOfEntitiesPartition.h generateFilterArray.h

SUFFIXES= _nocomp.c _nointl.c _fullintl.c

if INSTALLTEST

testc_PROGRAMS = \
filterBlockOfentities \
filterBlockOfentities_nointl \
filterBlockOfentities_fullintl \
filterBlockOfentities_nocomp

else

check_PROGRAMS = \
filterBlockOfentities  \
filterBlockOfentities_nointl \
filterBlockOfentities_fullintl \
filterBlockOfentities_nocomp

endif

# Inference rules can have only one target before the colon (POSIX)
.c_nocomp.c:
	${CP} -f $< $@
.c_nointl.c:
	${CP} -f $< $@
.c_fullintl.c:
	${CP} -f $< $@

BUILT_SOURCES= filterBlockOfentities_nocomp.c filterBlockOfentities_nointl.c filterBlockOfentities_fullintl.c
nodist_filterBlockOfentities_nointl_SOURCES   = filterBlockOfentities_nointl.c
nodist_filterBlockOfentities_fullintl_SOURCES = filterBlockOfentities_fullintl.c
nodist_filterBlockOfentities_nocomp_SOURCES   = filterBlockOfentities_nocomp.c

filterBlockOfentities_SOURCES = \
filterBlockOfentities.c \
generateDatas.c \
generateFilterArray.c \
getBlocksOfEntitiesPartition.c

#Force MED_NO_INTERLACE whithin File (user filter only)
filterBlockOfentities_nointl_SOURCES = \
generateDatas.c \
generateFilterArray.c \
getBlocksOfEntitiesPartition.c
filterBlockOfentities_nointl_CFLAGS = -DFILE_INTERLACING_MODE=MED_NO_INTERLACE -DDEF_LECT_ECR

#Force MED_FULL_INTERLACE whithin File (user filter only)
filterBlockOfentities_fullintl_SOURCES = \
generateDatas.c \
generateFilterArray.c \
getBlocksOfEntitiesPartition.c
filterBlockOfentities_fullintl_CFLAGS = -DFILE_INTERLACING_MODE=MED_FULL_INTERLACE -DDEF_LECT_ECR

#Create an executable whithout root process partial filtering for comparaisons.
#It saves a lot of time dedicated to comparaison test which is useless for
#performance measurement
filterBlockOfentities_nocomp_SOURCES = \
generateDatas.c \
generateFilterArray.c \
getBlocksOfEntitiesPartition.c
filterBlockOfentities_nocomp_CFLAGS = -DMED_ACTIVATE_COMPARISON=0 -DMED_PERF_MEASUREMENT -DDEF_LECT_ECR 

LDADD = $(top_builddir)/src/libmedC.la @HDF5_LDFLAGS@ @HDF5_LIBS@

nodist_EXTRA_filterBlockOfentities_SOURCES = dummy.cxx
nodist_EXTRA_filterBlockOfentities_nocomp_SOURCES = dummy.cxx

TESTS = callfilterBlockwithfixedparameter.sh

.PHONY: perf

perf: filterBlockOfentities_nocomp
	$(TESTS_ENVIRONMENT) FILE2EXEC="filterBlockOfentities_nocomp" PERF="yes" $(builddir)/medBdwthMeasurement.sh

CLEANFILES = $(BUILT_SOURCES) \
./filterBlockOfentities.med\
./filterBlockOfentities.dump\
./filterBlockOfentities.out*\
./NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.med*\
./NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.med.dump*\
./NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.med.mdump*\
./NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.ascii*\
./NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.perf*\
./NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.dat*\
./NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.hperf*\
./NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.hdat*

endif

EXTRA_DIST = filterBlockOfentities.sh \
callfilterBlockwithfixedparameter.sh \
filterBlockOfentities_fullintl.sh \
filterBlockOfentities_nointl.sh \
rotate_files.sh \
diff_files_with_ref.sh \
getrandomvalue.sh \
aggregate_CPU-all_dat.sh \
aggregate_CPU-all_hdat.sh \
h5perf.sh.in \
medBdwthMeasurement.sh.in \
plot_hdf_perf.gnu \
plot_med_perf.gnu \
plot_med_and_hdf_perf.gnu \
plot_med_avg_perf.gnu \
plot_med_both_avg_median_perf.gnu


#check_local:
#	$(MAKE) check_test_ecr
#	$(MAKE) check_test_lec SRC_REP=$(srcdir)
#	$(MAKE) check_test_lec SRC_REP=$(srcdir)/2.3.1

#check_test_ecr: $(TESTS_ECR)
#	@for testfile in $1 \
#	do \
#	  $$testfile \
#	done

#check_test_lec: $(TESTS_LEC)
#	@for testfile in $1 \
#	do \
#	  dump.sh $$testfile @H5DUMP@ SRCDIR=$(srcdir) $(SRC_REP)\
#	done



SUBDIRS = dumps.ref . f
