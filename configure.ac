# Process this file with autoconf to produce a configure script.

## Initialize Autoconf & defined package name...
##Lors de la sortie d'une nouvelle release mettre � jour les champs suivants
##Mettre à jour le numéro de package
AC_INIT([MED Fichier],2.3.6,[eric.fayolle@edf.fr],med)

##Lors de la sortie d'une nouvelle release mettre � jour les champs suivants
##Ne pas oubliez de modifier  -version-info x:y:z dans src/Makefile.am
##Modifiez si necessaire les num�ros de versions dans la documentation
##Ne pas oubliez d'utiliser la derni�re version des autotools
##Mettre � jour le ChangeLog et le README
##Mettre � jour la table de versionement des APIs internes (en C et en F)
MED_NUM_MAJEUR=2
MED_NUM_MINEUR=3
MED_NUM_RELEASE=6
AC_SUBST(MED_NUM_MAJEUR)
AC_SUBST(MED_NUM_MINEUR)
AC_SUBST(MED_NUM_RELEASE)

HDF_VERSION_REF=5-1.6.5
AC_SUBST(HDF_VERSION_REF)

## Require Automake 1.7.9 or better.
## AM_INIT_AUTOMAKE(1.7.9) 

## Guess we have a correct src directory by verifying we get the following file
AC_CONFIG_SRCDIR(src/ci/MEDmaaCr.c)


## Use the config directory for libtool stuff ...
AC_CONFIG_AUX_DIR(config)
AC_SUBST(ac_aux_dir)
AC_CONFIG_MACRO_DIR([config])

## Initialize Automake
AM_INIT_AUTOMAKE([dist-bzip2 tar-ustar])

##
AC_CONFIG_HEADER(include/med_config.h)

## Choose med_int type between {int,long}
MED_CHECK_TYPEOF_MEDINT

## Check if user want to disable explicit error messages
MED_CHECK_MESGERR


# Checks for programs.
AC_LIBTOOL_WIN32_DLL
#DEPRECATED AC_PROG_LIBTOOL
LT_INIT
AC_PROG_CPP
AC_PROG_CC
AC_PROG_F77
AC_F77_LIBRARY_LDFLAGS
AC_F77_WRAPPERS

AC_PROG_CXX
CXX_DIRNAME=`AS_DIRNAME(["$CXX"])`
CXX_BASENAME=`AS_BASENAME(["$CXX"])`
AC_CHECK_PROG([CXXOK],[$CXX_BASENAME],[yes],[no],[$PATH$PATH_SEPARATOR$CXX_DIRNAME$PATH_SEPARATOR],[])
if test "X$CXXOK" = "Xno"; then
  AC_MSG_ERROR([Can't find a valid CXX compiler, please verify your env. var. PATH])
fi

MED_CHECK_F90
AM_CONDITIONAL([WITHF90],[ test -n "$FC" ])
AC_SUBST(FC)
AC_ARG_VAR([FTLDFLAGS],[Fortran flags for linking fortran tests]) 
AC_ARG_VAR([FTLIBS],[Fortran flags for linking fortran tests]) 

## LOOKING FOR diff program
AC_CHECK_PROG([DIFF],[diff],[yes],[no],[],[])

if test "X$DIFF" = "Xno"; then
  AC_MSG_ERROR([Can't find diff command, please verify your env. var. PATH])
fi

## LOOKING FOR sed program
AC_CHECK_PROG([SED],[sed],[yes],[no],[],[])

if test "X$SED" = "Xno"; then
  AC_MSG_ERROR([Can't find sed command, please verify your env. var. PATH])
fi

## LOOKING FOR awk program
AC_PROG_AWK
if test "X$AWK" = "X"; then
  AC_MSG_ERROR([Can't find awk command, please verify your env. var. PATH])
fi

## Check for cp  
AC_PATH_PROG([CP],[cp],[],[$PATH])

if test "X$CP" = "X"; then
   AC_MSG_WARN([I don't find cp command in your PATH! - You coudn't use make check ! -])
fi
AC_SUBST(CP)

## Check for tk interpreter : we don't check version
## (for next realese :-)
AC_PATH_PROG([WISH],[wish],[],[$PATH])

if test "X$WISH" = "X"; then
   AC_MSG_WARN([I don't find TK interpreter in your PATH! - You coudn't use graphical dump ! -])
fi
AC_SUBST(WISH)



# Checks for header files.
AC_HEADER_STDC
AC_HEADER_TIME
AC_CHECK_HEADERS([malloc.h sys/time.h sys/timeb.h unistd.h])
AC_HEADER_STDBOOL

# Checks for typedefs, structures, and compiler characteristics.
AC_C_CONST
AC_TYPE_SIZE_T

# Checks for library functions.
##AC_FUNC_MALLOC
AC_CHECK_FUNCS([ftime gettimeofday])

## Check For HDF5
MED_CHECK_HDF5

LT_OUTPUT

MED_SUMMARY

AC_CONFIG_FILES([Makefile
	   include/Makefile
	   include/med.h
	   include/med_utils.h
           src/libmed2.settings
           src/Makefile
	   src/ci/Makefile
           src/fi/Makefile
	   src/cfi/Makefile
	   src/misc/Makefile
	   src/hdfi/Makefile 
	   tests/Makefile
           tests/c/Makefile
	   tests/c/dumps.ref/Makefile
           tests/c/2.3.1/Makefile
	   tests/c/2.3.1/dumps.ref/Makefile
           tests/c/2.3.2/Makefile
	   tests/c/2.3.2/dumps.ref/Makefile
	   tests/f/Makefile
	   tests/f/dumps.ref/Makefile
           tests/f/2.3.1/Makefile
           tests/f/2.3.1/dumps.ref/Makefile
           tests/f/2.3.2/Makefile
           tests/f/2.3.2/dumps.ref/Makefile
           tools/Makefile
	   tools/mdump/Makefile
           tools/mdump/xmdump
           tools/medconforme/Makefile
           tools/medimport/Makefile
           tools/medimport/include/Makefile
           tools/medimport/2.3.1/Makefile
           tools/medimport/2.1.x/Makefile
           doc/Makefile
	   doc/gif/Makefile
	   doc/html/Makefile
	   doc/html/root.html
	   doc/html/installation.html
	   doc/jpg/Makefile
	   doc/png/Makefile
	   doc/tests/Makefile])


AC_OUTPUT

cat src/libmed2.settings

