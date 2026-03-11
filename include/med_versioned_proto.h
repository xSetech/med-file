/*************************************************************************
* COPYRIGHT (C) 1999 - 2007  EDF R&D, CEA/DEN
* THIS LIBRARY IS FREE SOFTWARE; YOU CAN REDISTRIBUTE IT AND/OR MODIFY
* IT UNDER THE TERMS OF THE GNU LESSER GENERAL PUBLIC LICENSE 
* AS PUBLISHED BY THE FREE SOFTWARE FOUNDATION; 
* EITHER VERSION 2.1 OF THE LICENSE, OR (AT YOUR OPTION) ANY LATER VERSION.
*
* THIS LIBRARY IS DISTRIBUTED IN THE HOPE THAT IT WILL BE USEFUL, BUT
* WITHOUT ANY WARRANTY; WITHOUT EVEN THE IMPLIED WARRANTY OF
* MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE. SEE THE GNU
* LESSER GENERAL PUBLIC LICENSE FOR MORE DETAILS.
*
* YOU SHOULD HAVE RECEIVED A COPY OF THE GNU LESSER GENERAL PUBLIC LICENSE
* ALONG WITH THIS LIBRARY; IF NOT, WRITE TO THE FREE SOFTWARE FOUNDATION,
* INC., 59 TEMPLE PLACE, SUITE 330, BOSTON, MA 02111-1307 USA
*
*************************************************************************/

#ifndef MED_VERSIONED_PROTO_H
#define MED_VERSIONED_PROTO_H

#include "med_win_dll.h"
#include <stdarg.h>

/* Interfaces versionnées de l'API MED */

/* Toutes les routines versionnées doivent avoir
   un premier paramètre de type int foo  même s'il
   n'est pas utilisé (cf : MEDOuvrirXYZ(int ,...)*/

/* Il faut ajouter une ligne dans le fichier misc/MEDversionedApi.cxx */

MED_SCOPE void MEDchampEcr231(int foo,...);
MED_SCOPE void MEDchampEcr232(int foo,...);
MED_SCOPE void MEDchampEcr233(int foo,...);

MED_SCOPE void MEDjointCr231(int foo,...);
MED_SCOPE void MEDjointCr232(int foo,...);

MED_SCOPE void MEDfamCr231(int foo,...);
MED_SCOPE void MEDfamCr232(int foo,...);

#endif
