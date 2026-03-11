/*  This file is part of MED.
 *
 *  COPYRIGHT (C) 1999 - 2011  EDF R&D, CEA/DEN
 *  MED is free software: you can redistribute it and/or modify
 *  it under the terms of the GNU Lesser General Public License as published by
 *  the Free Software Foundation, either version 3 of the License, or
 *  (at your option) any later version.
 *
 *  MED is distributed in the hope that it will be useful,
 *  but WITHOUT ANY WARRANTY; without even the implied warranty of
 *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *  GNU Lesser General Public License for more details.
 *
 *  You should have received a copy of the GNU Lesser General Public License
 *  along with MED.  If not, see <http://www.gnu.org/licenses/>.
 */


#include <med.h>
#include <med_config.h>
#include <med_outils.h>

#include <string.h>
#include <stdlib.h>

#include <2.3.6/med23v30.h>
#include <2.3.6/med23v30_proto.h>
#include "2.3.6/med23v30_misc.h"

void
_MEDequivalenceCorrespondenceRd236(int dummy, ...) {

  va_list params;
  va_start(params,dummy);

  const med_idt            fid            = va_arg(params,const med_idt             );
  const char * const       meshname       = va_arg(params,const char * const        );
  const char * const       equivname      = va_arg(params,const char * const        );
  const med_int            numdt          = va_arg(params,const med_int             );
  const med_int            numit          = va_arg(params,const med_int             );
  const med_entity_type    entitype       = va_arg(params,const med_entity_type     );
  const med_geometry_type  geotype        = va_arg(params,const med_geometry_type   );
  med_int * const          correspondence = va_arg(params,med_int * const           );
  med_err *                fret           = va_arg(params,med_err *);

  med_err _ret=-1;

  if ( MEDequivLire(fid, (char *) meshname, (char *) equivname, correspondence, -1 ,
		    entitype, geotype) < 0 ) {
    MED_ERR_(_ret,MED_ERR_CALL,MED_ERR_API,"MEDequivLire");
    SSCRUTE(meshname); SSCRUTE(equivname); 
    ISCRUTE_int(entitype);ISCRUTE_int(geotype);goto ERROR;

  }

  _ret=0;
 ERROR:

  va_end(params);
  *fret = _ret;

  return;
}
