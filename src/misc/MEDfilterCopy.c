/*  This file is part of MED.
 *
 *  COPYRIGHT (C) 1999 - 2023  EDF R&D, CEA/DEN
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

/**\ingroup MEDfilter
 */

med_err  MEDfilterCopy(const med_filter*     const filtersrc,
                             med_filter*     const filterdest) {

  med_err    _ret=-1;

  if(  _MEDsetFilter( filtersrc->nspaces,
                      filtersrc->memspace,
                      filtersrc->diskspace,
                      filtersrc->nentity,
                      filtersrc->nvaluesperentity,
                      filtersrc->nconstituentpervalue,
                      filtersrc->constituentselect,
                      filtersrc->switchmode,
                      filtersrc->filterarraysize,
                      filtersrc->profilearraysize,
                      filtersrc->storagemode,
                      filtersrc->profilename,
		      filtersrc->start,
		      filtersrc->stride,
		      filtersrc->count,
		      filtersrc->blocksize,
		      filtersrc->lastblocksize,  
                      filterdest)  < 0 ) {
    MED_ERR_(_ret,MED_ERR_CALL,MED_ERR_API,"_MEDsetFilter");
    goto ERROR;
  }

  filterdest->diskswitchmode = filtersrc->diskswitchmode; 
  filterdest->filtertype     = filtersrc->filtertype; 

  _ret = 0;

 ERROR:

  return _ret;
}
