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
#include <hdf5.h>


med_err _MEDselectAllEntitiesFullFull(const med_idt          fid,
			              const med_int          nentity,
			              const med_int          nvaluesperentity,
			              const med_int          nconstituentpervalue,
			              const med_int          constituentselect,
			              med_filter*    const   filter) {

  med_idt    _memspace[MED_MAX_FILTER_SPACES] = MED_MAX_FILTER_SPACES_INIT;
  med_idt    _diskspace[MED_MAX_FILTER_SPACES]= MED_MAX_FILTER_SPACES_INIT;
  med_size   _memspacesize[1]={0},_diskspacesize[1]={0};
  med_size   _stride[1]={0},*_pstride=NULL;
  med_size   _start_mem[1]={0},_start_disk[1]={0};
  med_err    _ret=-1;
  /* int        _firstdim=0, _dimutil=0, _lastdim=0 ; */
  med_size   _selectsize[1]={0};

  /* Crée un filtre vide valide */
  if ( ! nentity) {
    _memspace[0]  = H5Screate(H5S_NULL);
    _diskspace[0] = H5Screate(H5S_NULL);
    goto _CREATE_FILTER;
  }

  /* _onedimallvaluesoffset[0]     = nentity*nvaluesperentity; */
  /* _memspacesize[0]              = _onedimallvaluesoffset[0]*nconstituentpervalue; */
  
  _memspacesize[0]  = nentity*nvaluesperentity*nconstituentpervalue;
  _diskspacesize[0] = _memspacesize[0];
  
  if ( constituentselect != MED_ALL_CONSTITUENT) {
    /* _firstdim   = constituentselect-1; */
    /* _lastdim    = constituentselect; */
    /* _dimutil    = 1; */
    _start_mem[0]  = constituentselect-1;
    _stride[0]     = nconstituentpervalue;
    _pstride       = _stride;      
    _selectsize[0] = nentity*nvaluesperentity;
  } else {
    /* _firstdim  = 0; */
    /* _lastdim   = nconstituentpervalue; */
    /* _dimutil   = nconstituentpervalue; */
    _start_mem[0]  = 0;
    _pstride       = NULL;      
    _selectsize[0] = _memspacesize[0];
  }
  /* _start_mem[0] = _firsdim; */ 

  /*On crée un espace qui contient l'ensemble des composantes*/
  if ( (_memspace[0] = H5Screate_simple (1, _memspacesize, NULL)) <0) {
    MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_MEMSPACE,MED_ERR_ID_MSG);
    ISCRUTE_id(_memspace[0]);
    MESSAGE(MED_ERR_SIZE_MSG);
    ISCRUTE_size(_memspacesize[0]);
    goto ERROR;
  }

  /* Mais on selectionne soit la totalité des composantes,                */
  /* soit uniquement la composante a selectionner dans l'espace mémoire   */
  if ( H5Sselect_hyperslab (_memspace[0], H5S_SELECT_SET, _start_mem, _pstride,
			    _selectsize, NULL) <0 ) {
    MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_MEMSPACE,MED_ERR_ID_MSG);
    ISCRUTE_id(_memspace[0]);
    goto ERROR;
  }

  if ( (_diskspace[0] = H5Scopy(_memspace[0])) < 0) {
    MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_DISKSPACE,MED_ERR_SIZE_MSG);
    ISCRUTE_size(_memspacesize[0]);
    ISCRUTE_id(_memspace[0]);
    ISCRUTE_id(_diskspace[0]);
    goto ERROR;
  }

 _CREATE_FILTER:
  if ( _MEDsetFilter(1,_memspace, _diskspace, nentity,
		     nvaluesperentity, nconstituentpervalue,
		     constituentselect, MED_FULL_INTERLACE,
		     MED_NO_FILTER_SIZE, MED_NO_PROFILE_SIZE,
		     MED_UNDEF_STMODE, MED_NO_PROFILE,
		     0, 0, 0, 0, 0,
		     filter ) <0) {
    MED_ERR_(_ret,MED_ERR_INIT,MED_ERR_FILTER,"");
    goto ERROR;
  }

  /* ISCRUTE_size(_memspacesize[0]); */
  /* ISCRUTE((*filter).nentity              ); */
  /* ISCRUTE((*filter).nvaluesperentity     ); */
  /* ISCRUTE((*filter).nconstituentpervalue ); */
  /* ISCRUTE((*filter).constituentselect       ); */
  /* ISCRUTE((*filter).switchmode              ); */
  /* ISCRUTE((*filter).filterarraysize         ); */
  /* ISCRUTE((*filter).profilearraysize        ); */
  /* ISCRUTE((*filter).storagemode             ); */
  /* SSCRUTE((*filter).profilename             ); */

  _ret = 0;

 ERROR:

  return _ret;
}
