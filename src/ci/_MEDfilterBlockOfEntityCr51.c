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

void _MEDfilterBlockOfEntityCr51(int dummy, ...) {


  med_int         _profilearraysize=0,_maxstart=0;
  med_err         _ret=-1;
  med_size        _start=0;
  med_switch_mode _diskswitchmode=MED_UNDEF_INTERLACE;

  MED_VARGS_DECL(const, med_idt           ,       , fid                     );
  MED_VARGS_DECL(const, med_int           ,       , nentity                 );
  MED_VARGS_DECL(const, med_int           ,       , nvaluesperentity        );
  MED_VARGS_DECL(const, med_int           ,       , nconstituentpervalue    );
  MED_VARGS_DECL(const, med_int           ,       , constituentselect       );
  MED_VARGS_DECL(const, med_switch_mode   ,       , switchmode              );
  MED_VARGS_DECL(const, med_storage_mode  ,       , storagemode             );
  MED_VARGS_DECL(const, med_switch_mode   ,       , diskswitchmode          );
  MED_VARGS_DECL(const, char *            , const , profilename             );
  MED_VARGS_DECL(const, med_size          ,       , start                   );
  MED_VARGS_DECL(const, med_size          ,       , stride		    );
  MED_VARGS_DECL(const, med_size          ,       , count		    );
  MED_VARGS_DECL(const, med_size          ,       , blocksize		    );
  MED_VARGS_DECL(const, med_size          ,       , lastblocksize	    );  
  MED_VARGS_DECL(     , med_filter*       , const , filter                  );
  MED_VARGS_DECL(     , med_err *         ,       , fret                    );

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
  MED_VARGS_DEF(const, med_size          ,       , start                   );
  MED_VARGS_DEF(const, med_size          ,       , stride 		   );
  MED_VARGS_DEF(const, med_size          ,       , count		   );
  MED_VARGS_DEF(const, med_size          ,       , blocksize		   );
  MED_VARGS_DEF(const, med_size          ,       , lastblocksize	   );  
  MED_VARGS_DEF(     , med_filter*       , const , filter                  );
  MED_VARGS_DEF(     , med_err *         ,       , fret                    );

  /* ISCRUTE( nentity              ); */
  /* ISCRUTE( nvaluesperentity     ); */
  /* ISCRUTE( nconstituentpervalue ); */
  /* ISCRUTE( constituentselect    ); */
  /* ISCRUTE( switchmode           ); */
  /* ISCRUTE( storagemode          ); */
  /* ISCRUTE( diskswitchmode       ); */
  /* SSCRUTE( profilename          ); */
  /* ISCRUTE_size( start           ); */
  /* ISCRUTE_size( stride          ); */
  /* ISCRUTE_size( count           ); */
  /* ISCRUTE_size( blocksize       ); */
  /* ISCRUTE_size( lastblocksize   ); */

  /* SSCRUTE("ENTREE DE MEDFILTERBLOCKODENTITY51"); */
  /* ISCRUTE( (*filter).nentity              ); */
  /* ISCRUTE( (*filter).nvaluesperentity     ); */
  /* ISCRUTE( (*filter).nconstituentpervalue ); */
  /* ISCRUTE( (*filter).constituentselect    ); */
  /* ISCRUTE( (*filter).switchmode           ); */
  /* ISCRUTE( (*filter).storagemode          ); */
  /* ISCRUTE( (*filter).diskswitchmode       ); */
  /* SSCRUTE( (*filter).profilename          ); */
  /* ISCRUTE_size( (*filter).start           ); */
  /* ISCRUTE_size( (*filter).stride          ); */
  /* ISCRUTE_size( (*filter).count           ); */
  /* ISCRUTE_size( (*filter).blocksize       ); */
  /* ISCRUTE_size( (*filter).lastblocksize   ); */

  _start=start-1;
  NOFINALBLANK(profilename,ERROR);

  /* Si le mode d'entrelacement disk n'est pas forcé par l'appel à la fonction                */
  /* le mode d'entrelacement disk est alors choisi par la valeur définie dans le filtre       */
  /* qui est par défaut MED_UNDEF_INTERLACE                                                   */
  /* celà permet à _MEDdataset{Wr,Rd} > 5.1 de redéfinir un filtre si le mode d'entrelacement */
  /* sur disk n'est pas conforme au mode d'entrelacement mémoire                              */
  if ( diskswitchmode != MED_UNDEF_INTERLACE ) {
    (*filter).diskswitchmode = diskswitchmode;
  }
  _diskswitchmode = (*filter).diskswitchmode;
  
  if ( start == 0) {
    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_FILTER,"");
    ISCRUTE_size(start);
    goto ERROR;
  }

  _maxstart=_start+(count-1)*(stride);

  if ( strlen(profilename) ) {
    _profilearraysize = MEDprofileSizeByName(fid,profilename);
    if ( _maxstart  > _profilearraysize  ) {
      MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_FILTER,MED_ERR_GSIZE_MSG);ISCRUTE(_maxstart);
      SSCRUTE(profilename);ISCRUTE(_profilearraysize);
      ISCRUTE_size(start);ISCRUTE_size(stride);ISCRUTE_size(count);ISCRUTE_size(blocksize);
      goto ERROR;
    }
  }

  /* Verify constituentselect is between [0, nconstituentpervalue] ( 0 is MED_ALL_CONSTITUENT ) */
  if ( constituentselect > nconstituentpervalue) {
    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_FILTER,MED_ERR_VALUE_MSG);ISCRUTE(constituentselect);
    ISCRUTE(nconstituentpervalue);
    goto ERROR;
  }

  switch(switchmode) { /* switch Interlace */
  case MED_FULL_INTERLACE :

    switch(storagemode) {
      
    case MED_GLOBAL_STMODE :

      if ( (_diskswitchmode == MED_UNDEF_INTERLACE) || (_diskswitchmode == MED_FULL_INTERLACE) ) {
	if ( _MEDfilterBlockOfEntityFullGlobalFullCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						     storagemode,profilename,start,stride,count,blocksize,lastblocksize,filter) < 0 ) {
	  MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	  MESSAGE("MED_FULL_INTERLACE, MED_GLOBAL_STMODE, MED_FULL_INTERLACE" );
	  goto ERROR;
	}
      } else {
	if (_diskswitchmode == MED_NO_INTERLACE) {
	  if ( _MEDfilterBlockOfEntityFullGlobalNoCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						     storagemode,profilename,start,stride,count,blocksize,lastblocksize,filter) < 0 ) {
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
	if ( _MEDfilterBlockOfEntityFullCompactFullCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						      storagemode,profilename,start,stride,count,blocksize,lastblocksize,filter) < 0 ) {
	  MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	  MESSAGE("MED_FULL_INTERLACE, MED_COMPACT_STMODE, MED_FULL_INTERLACE");
	  goto ERROR;
	}
      } else {
	if (_diskswitchmode == MED_NO_INTERLACE) {
	  if ( _MEDfilterBlockOfEntityFullCompactNoCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						      storagemode,profilename,start,stride,count,blocksize,lastblocksize,filter) < 0 ) {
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
      ISCRUTE_int(storagemode);
      ISCRUTE(_profilearraysize);
      goto ERROR;
      break;
    }

    break;
  case MED_NO_INTERLACE :

    switch(storagemode) {

    case MED_GLOBAL_STMODE :
      if ( (_diskswitchmode == MED_UNDEF_INTERLACE) || (_diskswitchmode == MED_NO_INTERLACE) ) {
	if ( _MEDfilterBlockOfEntityNoGlobalNoCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						 storagemode,profilename,start,stride,count,blocksize,lastblocksize,filter) < 0 ) {
	  MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	  MESSAGE("MED_NO_INTERLACE, MED_GLOBAL_STMODE, MED_NO_INTERLACE");
	  goto ERROR;
	}
      } else {
	if (_diskswitchmode == MED_FULL_INTERLACE) {
	  if ( _MEDfilterBlockOfEntityNoGlobalFullCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						     storagemode,profilename,start,stride,count,blocksize,lastblocksize,filter) < 0 ) {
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
	if ( _MEDfilterBlockOfEntityNoCompactNoCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						  storagemode,profilename,start,stride,count,blocksize,lastblocksize,filter) < 0 ) {
	  MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	  MESSAGE("MED_NO_INTERLACE, MED_COMPACT_STMODE");
	  goto ERROR;
	}
      } else {
	if (_diskswitchmode == MED_FULL_INTERLACE) {
	  if ( _MEDfilterBlockOfEntityNoCompactFullCr(fid,nentity,nvaluesperentity,nconstituentpervalue,constituentselect,
						      storagemode,profilename,start,stride,count,blocksize,lastblocksize,filter) < 0 ) {
	    MED_ERR_(_ret,MED_ERR_SELECT,MED_ERR_FILTER,MED_ERR_MODE_MSG);
	    MESSAGE("MED_NO_INTERLACE, MED_COMPACT_STMODE");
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
      ISCRUTE_int(storagemode);
      ISCRUTE(_profilearraysize);
      goto ERROR;
      break;
    }

    break;

  default:
    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_INTERLACINGMODE,MED_ERR_VALUE_MSG);
    ISCRUTE_int(switchmode);
    goto ERROR;
  }

  /* A ce point le MEDsetFilter a été appelé par l'une des fcts précédentes */
  /* les paramètres du filtre sont positionnés                              */
  (*filter).filtertype = MED_FILTER_BLOCK;
  _ret = 0;

 ERROR:

  /*   if ( _memspace ) if ( (_ret = H5Sclose(_memspace)) < 0) { */
  /*     MESSAGE("Impossible de fermer le memspace : "); */
  /*     ISCRUTE(_memspace);  _ret = -1; */
  /*   } */

  va_end(params);
  *fret = _ret;
  
  /* SSCRUTE("SORTIE DE MEDFILTERBLOCKODENTITY51"); */
  /* ISCRUTE( (*filter).nentity              ); */
  /* ISCRUTE( (*filter).nvaluesperentity     ); */
  /* ISCRUTE( (*filter).nconstituentpervalue ); */
  /* ISCRUTE( (*filter).constituentselect    ); */
  /* ISCRUTE( (*filter).switchmode           ); */
  /* ISCRUTE( (*filter).storagemode          ); */
  /* ISCRUTE( (*filter).diskswitchmode       ); */
  /* SSCRUTE( (*filter).profilename          ); */
  /* ISCRUTE_size( (*filter).start           ); */
  /* ISCRUTE_size( (*filter).stride          ); */
  /* ISCRUTE_size( (*filter).count           ); */
  /* ISCRUTE_size( (*filter).blocksize       ); */
  /* ISCRUTE_size( (*filter).lastblocksize   ); */

  return;
}
