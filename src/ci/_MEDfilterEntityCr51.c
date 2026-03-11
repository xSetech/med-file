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
#include <string.h>

void _MEDfilterEntityCr51(int dummy, ...)
{


  med_err          _ret=-1;
  med_int          _profilearraysize=0;
  med_storage_mode _storagemode;
  med_switch_mode  _diskswitchmode=MED_UNDEF_INTERLACE;

  MED_VARGS_DECL(const, med_idt          ,       , fid                     );
  MED_VARGS_DECL(const, med_int          ,       , nentity                 );
  MED_VARGS_DECL(const, med_int          ,       , nvaluesperentity        );
  MED_VARGS_DECL(const, med_int          ,       , nconstituentpervalue    );
  MED_VARGS_DECL(const, med_int          ,       , constituentselect       );
  MED_VARGS_DECL(const, med_switch_mode  ,       , switchmode              );
  MED_VARGS_DECL(const, med_storage_mode ,       , storagemode             );
  MED_VARGS_DECL(const, med_switch_mode  ,       , diskswitchmode          );
  MED_VARGS_DECL(const, char *           , const , profilename             );
  MED_VARGS_DECL(const, med_int          ,       , filterarraysize         );
  MED_VARGS_DECL(const, med_int *        , const , filterarray             );
  MED_VARGS_DECL(     , med_filter*      , const , filter                  );
  MED_VARGS_DECL(     , med_err *        ,       , fret                    );

  va_list params;
  va_start(params,dummy);

  MED_VARGS_DEF(const, med_idt           ,       , fid                     );
  MED_VARGS_DEF(const, med_int           ,       , nentity                 );
  MED_VARGS_DEF(const, med_int           ,       , nvaluesperentity        );
  MED_VARGS_DEF(const, med_int           ,       , nconstituentpervalue    );
  MED_VARGS_DEF(const, med_int           ,       , constituentselect       );
  MED_VARGS_DEF(const, med_switch_mode   ,       , switchmode              );
  MED_VARGS_DEF(const, med_storage_mode  ,       , storagemode             );
  MED_VARGS_DEF(const, med_switch_mode   ,       , diskswitchmode          );
  MED_VARGS_DEF(const, char *            , const , profilename             );
  MED_VARGS_DEF(const, med_int           ,       , filterarraysize         );
  MED_VARGS_DEF(const, med_int *         , const , filterarray             );
  MED_VARGS_DEF(     , med_filter*       , const , filter                  );
  MED_VARGS_DEF(     , med_err *         ,       , fret                    );

  _storagemode=storagemode;

  /* TRUC BIZZARD AVEC LES ANCIENS PROFILS, A VERIFIER */
  NOFINALBLANK(profilename,ERROR);

  /* Si le mode d'entrelacement disk n'est pas forcé par l'appel à la fonction                */
  /* le mode d'entrelacement disk est alors choisi par la valeur définie dans le filtre       */
  /* qui est par défaut MED_UNDEF_INTERLACE                                                   */
  /* celà permet à _MEDdataset{Wr,Rd} > 5.1 de redéfinir un filtre si le mode d'entrelacement */
  /* sur disk n'est pas conforme au mode d'entrelacement mémoire                              */
  if ( diskswitchmode != MED_UNDEF_INTERLACE ) {
    _diskswitchmode = diskswitchmode;
  } else {
    _diskswitchmode = (*filter).diskswitchmode;
  }

  /* filterarraysize = 0 && filterarray == NULL est un filtre selectall */
  if ( (filterarraysize <= 0) && (filterarray != NULL ) ) {
    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_FILTER,MED_ERR_ARRAY_MSG);
    ISCRUTE(filterarraysize);
    MESSAGE(MED_ERR_NULL_MSG);XSCRUTE(filterarray);
    goto ERROR;
  }

  if ( strlen(profilename) ) {
    _profilearraysize = MEDprofileSizeByName(fid,profilename);
    if ( filterarraysize > _profilearraysize  ) {
      MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_FILTER,MED_ERR_GSIZE_MSG);ISCRUTE(filterarraysize);
      SSCRUTE(profilename);ISCRUTE(_profilearraysize);
      goto ERROR;
    }
  } else {
    /*Faux si un filterarray est présent !*/
    /*     _storagemode = MED_GLOBAL_STMODE; */
  }

  /* Verify constituentselect is between [0, nconstituentpervalue] ( 0 is MED_ALL_CONSTITUENT ) */
  if ( constituentselect > nconstituentpervalue) {
    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_FILTER,MED_ERR_VALUE_MSG);ISCRUTE(constituentselect);
    ISCRUTE(nconstituentpervalue);
    goto ERROR;
  }

  /* Verify nvaluesperentity > 0 */
  if ( nvaluesperentity  < 1 ) {
    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_FILTER,MED_ERR_VALUE_MSG);
    ISCRUTE(nvaluesperentity);
    goto ERROR;
  }

  switch(switchmode) {
    
  case MED_FULL_INTERLACE :

    if ( (!strlen(profilename)) && (filterarraysize == MED_NO_FILTER_SIZE)  ) {

      if ( (_diskswitchmode == MED_UNDEF_INTERLACE) || (_diskswitchmode == MED_FULL_INTERLACE) ) {
	if ( _MEDselectAllEntitiesFullFull(fid, nentity, nvaluesperentity, nconstituentpervalue,
					   constituentselect, filter) < 0) {
	  MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	  MESSAGE("MED_FULL_INTERLACE, MED_NO_PROFILE, MED_FULL_INTERLACE, MED_NO_FILTER");
	  goto ERROR;
	}
	/* NON */
      } else {
	if (_diskswitchmode == MED_NO_INTERLACE) {
	  if ( _MEDselectAllEntitiesFullNo(fid, nentity, nvaluesperentity, nconstituentpervalue,
					   constituentselect, filter) < 0) {
	    MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	    MESSAGE("MED_FULL_INTERLACE, MED_NO_PROFILE, MED_NO_INTERLACE, MED_NO_FILTER");
	    goto ERROR;
	  }
	} else {
	  MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_INTERLACINGMODE,MED_ERR_VALUE_MSG);
	  ISCRUTE_int(_diskswitchmode);
	  goto ERROR;
	}
      }

    } else {
      
      switch(_storagemode) {
	
      case MED_GLOBAL_STMODE :

	if ( (_diskswitchmode == MED_UNDEF_INTERLACE) || (_diskswitchmode == MED_FULL_INTERLACE) ) {
	  if ( _MEDfilterEntityFullGlobalFullCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						_storagemode,profilename,filterarraysize,filterarray,filter) < 0 ) {
	    MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	    MESSAGE("MED_FULL_INTERLACE, MED_GLOBAL_STMODE, MED_FULL_INTERLACE");
	    goto ERROR;
	  }
	} else {
	  if (_diskswitchmode == MED_NO_INTERLACE) {
	    if ( _MEDfilterEntityFullGlobalNoCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						_storagemode,profilename,filterarraysize,filterarray,filter) < 0 ) {
	      MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	      MESSAGE("MED_FULL_INTERLACE, MED_GLOBAL_STMODE, MED_NO_INTERLACE");
	      goto ERROR;
	    }
	  } else {
	    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_INTERLACINGMODE,MED_ERR_VALUE_MSG);
	    ISCRUTE_int(_diskswitchmode);
	    goto ERROR;
	  }
	}
	break;
	
      case MED_COMPACT_STMODE :
	if ( (_diskswitchmode == MED_UNDEF_INTERLACE) || (_diskswitchmode == MED_FULL_INTERLACE) ) {
	  if ( _MEDfilterEntityFullCompactFullCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						 _storagemode,profilename,filterarraysize,filterarray,filter) < 0 ) {
	    MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	    MESSAGE("MED_FULL_INTERLACE, MED_COMPACT_STMODE, MED_FULL_INTERLACE");
	    goto ERROR;
	  }
	} else {
	  if (_diskswitchmode == MED_NO_INTERLACE) {
	    if ( _MEDfilterEntityFullCompactNoCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						 _storagemode,profilename,filterarraysize,filterarray,filter) < 0 ) {
	      MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	      MESSAGE("MED_FULL_INTERLACE, MED_COMPACT_STMODE, MED_NO_INTERLACE");
	      goto ERROR;
	    }
	  } else {
	    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_INTERLACINGMODE,MED_ERR_VALUE_MSG);
	    ISCRUTE_int(_diskswitchmode);
	    goto ERROR;
	  }
	}
	break;
      default:
	MED_ERR_(_ret,MED_ERR_INIT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	MESSAGE("MED_UNDEF_STMODE");
	MESSAGE("MED_FULL_INTERLACE");
	SSCRUTE(profilename);
	ISCRUTE_int(_storagemode);
	ISCRUTE(_profilearraysize);
	goto ERROR;
	break;
      }
    }
    break;
    
  case MED_NO_INTERLACE :

    if ( (!strlen(profilename)) && (filterarraysize == MED_NO_FILTER_SIZE)  ) {

      if ( (_diskswitchmode == MED_UNDEF_INTERLACE) || (_diskswitchmode == MED_NO_INTERLACE) ) {
	if ( _MEDselectAllEntitiesNoNo(fid, nentity, nvaluesperentity, nconstituentpervalue,
				       constituentselect, filter) < 0) {
	  MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	  MESSAGE("MED_NO_INTERLACE, MED_NO_PROFILE, MED_NO_INTERLACE, MED_NO_FILTER");
	  goto ERROR;
	}
      } else {
	if (_diskswitchmode == MED_FULL_INTERLACE) {
	  if ( _MEDselectAllEntitiesNoFull(fid, nentity, nvaluesperentity, nconstituentpervalue,
					   constituentselect, filter) < 0) {
	    MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	    MESSAGE("MED_NO_INTERLACE, MED_NO_PROFILE, MED_FULL_INTERLACE,  MED_NO_FILTER");
	    goto ERROR;
	  }
	} else {
	  MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_INTERLACINGMODE,MED_ERR_VALUE_MSG);
	  ISCRUTE_int(_diskswitchmode);
	  goto ERROR;
	}
      }
      
    } else {

      switch(_storagemode) {

      case MED_GLOBAL_STMODE :

	if ( (_diskswitchmode == MED_UNDEF_INTERLACE) || (_diskswitchmode == MED_NO_INTERLACE) ) {
	  if ( _MEDfilterEntityNoGlobalNoCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
					    _storagemode,profilename,filterarraysize,filterarray,filter) < 0 ) {
	    MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	    MESSAGE("MED_NO_INTERLACE, MED_GLOBAL_STMODE, MED_NO_INTERLACE");
	    goto ERROR;
	  }
	} else {
	  if (_diskswitchmode == MED_FULL_INTERLACE) {
	    if ( _MEDfilterEntityNoGlobalFullCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						_storagemode,profilename,filterarraysize,filterarray,filter) < 0 ) {
	      MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	      MESSAGE("MED_NO_INTERLACE, MED_GLOBAL_STMODE, MED_FULL_INTERLACE");
	      goto ERROR;
	    }
	  } else {
	    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_INTERLACINGMODE,MED_ERR_VALUE_MSG);
	    ISCRUTE_int(_diskswitchmode);
	    goto ERROR;
	  }
	}
      break;

      case MED_COMPACT_STMODE :
	if ( (_diskswitchmode == MED_UNDEF_INTERLACE) || (_diskswitchmode == MED_NO_INTERLACE) ) {
	  if ( _MEDfilterEntityNoCompactNoCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
					       _storagemode,profilename,filterarraysize,filterarray,filter) < 0 ) {
	    MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	    MESSAGE("MED_NO_INTERLACE, MED_COMPACT_STMODE, MED_NO_INTERLACE");
	    goto ERROR;
	  }
	} else {
	  if (_diskswitchmode == MED_FULL_INTERLACE) {
	    if ( _MEDfilterEntityNoCompactFullCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
					       _storagemode,profilename,filterarraysize,filterarray,filter) < 0 ) {
	      MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	      MESSAGE("MED_NO_INTERLACE, MED_COMPACT_STMODE, MED_FULL_INTERLACE");
	      goto ERROR;
	    }
	  } else {
	    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_INTERLACINGMODE,MED_ERR_VALUE_MSG);
	    ISCRUTE_int(_diskswitchmode);
	    goto ERROR;
	  }
	}
	break;

      default:
	MED_ERR_(_ret,MED_ERR_INIT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	MESSAGE("MED_UNDEF_STMODE");
	MESSAGE("MED_NO_INTERLACE");
	SSCRUTE(profilename);
	ISCRUTE_int(_storagemode);
	ISCRUTE(_profilearraysize);
	goto ERROR;
	break;
      }

    }
    break;

  default:
    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_INTERLACINGMODE,MED_ERR_VALUE_MSG);
    ISCRUTE_int(switchmode);
    goto ERROR;
  }

  /* A ce point le MEDsetFilter a été appelé par l'une des fcts précédentes */
  /* les paramètres du filtre sont positionnés                              */
  /* On sauvegarde le pointeur du tableau utilisateur au cas où             */
  /* l'entrelacement fichier nous oblige à reconstruire le filter           */
  (*filter).filterarray = filterarray;

  (*filter).filtertype = MED_FILTER_LIST;
  
  _ret = 0;

 ERROR:

  /*   if ( _memspace ) if ( (_ret = H5Sclose(_memspace)) < 0) { */
  /*     MESSAGE("Impossible de fermer le memspace : "); */
  /*     ISCRUTE(_memspace);  _ret = -1; */
  /*   } */

  va_end(params);
  *fret = _ret;

  return;
}
