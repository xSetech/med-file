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
#include <string.h>

/**\ingroup MEDfilter
   \brief \MEDfilterBlockOfEntityBrief
   \param fid \fid
   \param nentity \nentity \nentityMEDfilterCm
   \param nvaluesperentity \nvaluesperentity \nvaluesperentityMEDfilterCm \nvaluesperentityMEDfilterEx
   \param nconstituentpervalue \nconstituentpervalue \nconstituentpervalueMEDfilterEx
   \param constituentselect \constituentselect \constituentselectMEDfilterEx
   \param switchmode \switchmode
   \param storagemode \storagemode
   \param profilename \profilename
   \param start \start
   \param stride \stride
   \param count \count
   \param blocksize \blocksize
   \param lastblocksize \lastblocksize
   \param[in,out] filter \filter \filterMEDfilterCm
   \return \error

   \details
   \MEDfilterBlockOfEntityDetails

   \par Remarques
   \MEDfilterBlockOfEntityNote

   \see MEDparFileOpen
*/

med_err MEDfilterBlockOfEntityCr(const med_idt          fid,
				 const med_int          nentity,
				 const med_int          nvaluesperentity,
				 const med_int          nconstituentpervalue,
				 const med_int          constituentselect,
				 const med_switch_mode  switchmode,
				 const med_storage_mode storagemode,
				 const char * const     profilename,
				 const med_size         start,
				 const med_size         stride,
				 const med_size         count,
				 const med_size         blocksize,
				 const med_size         lastblocksize,
				 med_filter*    const   filter) {


  char *  name = "_MEDfilterBlockOfEntityCr";
  int     dummy=0;
  med_err fret=-1;
  med_int majeur, mineur, release;
  med_int _fversionMM = 0;
  MedFuncType func;

  MEDfileNumVersionRd(fid, &majeur, &mineur, &release);
  _fversionMM  = 100*majeur+10*mineur;
  func = _MEDversionedApi3(name,majeur,mineur,release);
  if ( func != (MedFuncType) NULL ) {
  
    if ( _fversionMM >=  510 ) {
      func (dummy,
	    fid,
	    nentity,
	    nvaluesperentity,
	    nconstituentpervalue,
	    constituentselect,
	    switchmode,
	    storagemode,
	    MED_UNDEF_INTERLACE,
	    profilename,
	    start,
	    stride,
	    count,
	    blocksize,
	    lastblocksize,
	    filter,
	    &fret);
    } else {
      func (dummy,
	    fid,
	    nentity,
	    nvaluesperentity,
	    nconstituentpervalue,
	    constituentselect,
	    switchmode,
	    storagemode,
	    profilename,
	    start,
	    stride,
	    count,
	    blocksize,
	    lastblocksize,
	    filter,
	    &fret);
    }
  }
  return fret;
}
