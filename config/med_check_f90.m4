AC_DEFUN([MED_CHECK_F90],dnl
[

## Guess where as f90prog is defined by the F90 environement varaible
## or by the --with-f90 option

AC_ARG_WITH([f90],
            AC_HELP_STRING([--with-f90=<compiler>],
	                   [Use <compiler> for F90 compiler]),
	    [],
	    [withval=no])

if test ! "x$withval" = "xno"
then
 
    test "x$withval" = "xyes" && f90prog=${F90} || f90prog=$withval

    ## Looking for "$f90prog" presence 
    AC_PROG_FC([$f90prog],[Fortran 90])
    AC_FC_LIBRARY_LDFLAGS
    ##AC_FC_WRAPPERS Inutile car pas d'interface spécifique f90 

    if test -z "$FC" ; then
	AC_MSG_ERROR([Can't find $f90prog command, please verify your env. var. PATH])
    fi 

   BUILD_F90TESTS_CONDITIONAL_TRUE=
   BUILD_F90TESTS_CONDITIONAL_FALSE='#'
else
   FC="" 
   BUILD_F90TESTS_CONDITIONAL_TRUE='#'
   BUILD_F90TESTS_CONDITIONAL_FALSE=
fi

AC_SUBST([BUILD_F90TESTS_CONDITIONAL_TRUE])
AC_SUBST([BUILD_F90TESTS_CONDITIONAL_FALSE])

])

