/*  This file is part of MED.
 *
 *  COPYRIGHT (C) 1999 - 2025  EDF R&D, CEA/DEN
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
#include <hdf5.h>
#include "med_utils.h"

med_err _MEDdatasetWr(const med_idt                  id,
		      const char *             const datasetname,
		      const med_internal_type        datatype,
		      const med_filter*        const filter,
		      const void *             const value) {

  char *  name = "_MEDdatasetWr";
  int     dummy=0;
  med_err fret=-1;
  med_int majeur, mineur, release;
  MedFuncType func;

  MEDfileNumVersionRd(id, &majeur, &mineur, &release);
  
  /* ISCRUTE(majeur); */
  /* ISCRUTE(mineur); */
  /* ISCRUTE(release); */
  func = _MEDversionedApi3(name,majeur,mineur,release);
  /* XSCRUTE(func); */
  if ( func != (MedFuncType) NULL )
    func (dummy,
	  id,
	  datasetname,
	  datatype,
	  filter,
	  value,
	  &fret);
  /* ISCRUTE(fret); */
  return fret;
}
