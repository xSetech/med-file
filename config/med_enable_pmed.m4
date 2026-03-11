dnl  This file is part of MED.
dnl
dnl  COPYRIGHT (C) 1999 - 2011  EDF R&D, CEA/DEN
dnl  MED is free software: you can redistribute it and/or modify
dnl  it under the terms of the GNU Lesser General Public License as published by
dnl  the Free Software Foundation, either version 3 of the License, or
dnl  (at your option) any later version.
dnl
dnl  MED is distributed in the hope that it will be useful,
dnl  but WITHOUT ANY WARRANTY; without even the implied warranty of
dnl  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
dnl  GNU Lesser General Public License for more details.
dnl
dnl  You should have received a copy of the GNU Lesser General Public License
dnl  along with MED.  If not, see <http://www.gnu.org/licenses/>.
dnl

AC_DEFUN([MED_ENABLE_PMED],dnl
[

dnl AC_ARG_ENABLE([pmed],
dnl                AC_HELP_STRING([--enable-pmed],
dnl                [Activate med parallel capabilities which rely on HDF5 parallel.]),
dnl                [],[enable_pmed=no])


dnl AC_MSG_CHECKING([Checking if parallel mode has been set for HDF5])
AC_CHECK_DECL([H5_HAVE_PARALLEL], 
 [
 AC_MSG_NOTICE([Trying to set CC CXX F77 for mpi])
 m4_foreach([MYLANG], [[[C]], [[C++]], [[Fortran 77]]],
 [
       AC_LANG_PUSH(MYLANG)
       ACX_MPI
       AC_LANG_POP(MYLANG)
 ])
 CC=$MPICC
 CXX=$MPICXX
 F77=$MPIF77
#MPILIBS
 AM_CONDITIONAL([WITHPMED],[ true ])
 ],
 [ 
dnl   AS_IF([test "x$enable_pmed" != xno],
dnl   [ 
   AC_MSG_NOTICE([Can't find a parallel version of HDF.])
 AM_CONDITIONAL([WITHPMED],[ false ])
dnl   ],[])
 ], 
 [[#include <H5pubconf.h>]]
)

])


