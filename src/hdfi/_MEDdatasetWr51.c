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
#include "med_utils.h"

void _MEDdatasetWr51(int dummy, ...)
{

  med_idt         _dataset=0, _dataspace=0,_datadiskspace=0;
  med_size        _datasetsize[1]={0};
  med_err         _ret=-1;
  med_idt         _hdftype=0;
  med_idt         _dx_plist_id=H5P_DEFAULT;
  int             _datasetsizeEqualTosizespace = 0;
  med_access_mode _MED_ACCESS_MODE;
  med_int         _nvaluesperentity=0,_nconstituentpervalue=0;
  int             _i=0;
  H5L_info_t      _linkinfo;
  hsize_t         _dim=0;
  const void      *_value= NULL;
  med_bool        _attributeexist;
  med_int         _medintdiskswitchmode=MED_UNDEF_INTERLACE;
  med_switch_mode _diskswitchmode=(med_switch_mode) MED_UNDEF_INTERLACE;
    
  MED_VARGS_DECL(const, med_idt           ,      , id           );
  MED_VARGS_DECL(const, char*             ,const , datasetname  );
  MED_VARGS_DECL(const, med_internal_type ,      , datatype     );
  MED_VARGS_DECL(     , med_filter*       ,const , filter       );
  MED_VARGS_DECL(const, void*             ,const , value        );
  MED_VARGS_DECL(     , med_err *         ,      , fret         );

  va_list params;
  va_start(params,dummy);

  MED_VARGS_DEF(const, med_idt           ,      , id            );
  MED_VARGS_DEF(const, char*             ,const , datasetname   );
  MED_VARGS_DEF(const, med_internal_type ,      , datatype      );
  MED_VARGS_DEF(     , med_filter*       ,const , filter        );
  MED_VARGS_DEF(const, void*             ,const , value         );
  MED_VARGS_DEF(     , med_err *         ,      , fret          );

    /* ISCRUTE((*filter).nentity              ); */
    /* ISCRUTE((*filter).nvaluesperentity     ); */
    /* ISCRUTE((*filter).nconstituentpervalue ); */
    /* ISCRUTE((*filter).constituentselect       ); */
    /* ISCRUTE((*filter).switchmode              ); */
    /* ISCRUTE((*filter).filterarraysize         ); */
    /* ISCRUTE((*filter).profilearraysize        ); */
    /* ISCRUTE((*filter).storagemode             ); */
    /* SSCRUTE((*filter).profilename             ); */

  _value= value;
  /* XSCRUTE(value); */
  /* XSCRUTE(_value); */
  
  if ( (_MED_ACCESS_MODE = _MEDmodeAcces(id) ) == MED_ACC_UNDEF ) {
    MED_ERR_(_ret,MED_ERR_UNRECOGNIZED,MED_ERR_ACCESSMODE,MED_ERR_FILE_MSG);
    goto ERROR;
  }

  if ( _MED_ACCESS_MODE == MED_ACC_RDONLY) {
    MED_ERR_(_ret,MED_ERR_INVALID,MED_ERR_ACCESSMODE,MED_ERR_FILE_MSG);
    ISCRUTE_int(_MED_ACCESS_MODE);
    goto ERROR;
  }

  switch(datatype)
    {
    case MED_INTERNAL_FLOAT64 :
      _hdftype = H5T_NATIVE_DOUBLE;
      break;

    case MED_INTERNAL_FLOAT32 :
      _hdftype = H5T_NATIVE_FLOAT;
      break;

    case MED_INT :
#if defined(HAVE_F77INT64)
      _hdftype = MED_H5T_INT64;
      /* _hdftype = H5T_NATIVE_LONG; */
#else
      _hdftype = H5T_NATIVE_INT;
#endif
      break;

    case MED_INTERNAL_INT32 :
      _hdftype = H5T_NATIVE_INT;
      break;

    case MED_INTERNAL_INT64 :
      /* _hdftype = H5T_NATIVE_LONG; */
      /* _hdftype = H5T_NATIVE_LLONG; */
      _hdftype = MED_H5T_INT64;
      break;

    case MED_INTERNAL_CHAR:
      _hdftype = H5T_NATIVE_CHAR;
      _dim=1;
      break;

    case MED_INTERNAL_SNAME:
      if (!_dim) _dim= MED_SNAME_SIZE;
    case MED_INTERNAL_NAME:
      if (!_dim) _dim = MED_NAME_SIZE;
    case MED_INTERNAL_LNAME:
      if (!_dim) _dim = MED_LNAME_SIZE;

      /*       ISCRUTE(_dim); */
      if( (_hdftype =  H5Tarray_create1( H5T_NATIVE_CHAR, 1, &_dim, 0 )) < 0) {
	MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_DATATYPE,"");goto ERROR;
      }
      break;

    default :
      MED_ERR_(_ret,MED_ERR_INVALID,MED_ERR_PARAMETER,MED_ERR_TYPEOF_MSG);
      ISCRUTE_int(datatype);
      goto ERROR;
    }

  /* Calculate dataset size*/
  _nvaluesperentity     = (*filter).nvaluesperentity;
  _nconstituentpervalue = (*filter).nconstituentpervalue;
  if ( (!_nvaluesperentity)  || (!_nconstituentpervalue) ) {
    MED_ERR_(_ret,MED_ERR_NOTNULL,MED_ERR_FILTER,"");
    ISCRUTE((*filter).nvaluesperentity);
    ISCRUTE((*filter).nconstituentpervalue);
    goto ERROR;
  }
  _datasetsize[0] = (*filter).nvaluesperentity * (*filter).nconstituentpervalue;
  if ( (*filter).profilearraysize == MED_UNDEF_SIZE ) {
    /*     if ( ! (*filter).nentity )  { */
    /*       MED_ERR_(_ret,MED_ERR_NOTNULL,MED_ERR_FILTER,""); */
    /*       ISCRUTE((*filter).nentity); */
    /*       goto ERROR; */
    /*     } */
    _datasetsize[0]*= (*filter).nentity;
  }  else
    _datasetsize[0]*= (*filter).profilearraysize;

  /* En //, il faut que le datsetsize ait la même valeur pour ts les processus */
  /* indépendemment de la quantité de données à écrire : si _value == NULL     */
  /* il ne faut pas un dataspace == H5S_null */
  /* if ( ! _datasetsize[0] || ! _value ) { */
  if ( ! _datasetsize[0] ) {
    _dataspace = H5Screate( H5S_NULL );
    _value=NULL;
  }

  /* Dataspace utilisé uniquement pour la création du dataset */
  /* L'écriture utilise les dataspaces du filtre              */
  if (!_dataspace)
    if ((_dataspace = H5Screate_simple(1,_datasetsize,NULL)) < 0) {
      MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_DATASPACE,MED_ERR_SIZE_MSG);
      ISCRUTE_size(_datasetsize[0]);
      goto ERROR;
    }

  /* Supprime s'il existe le lien symbolique à l'emplacement du dataset à créer. */
  if ( H5Lget_info( id, datasetname,  &_linkinfo, H5P_DEFAULT ) >= 0 ) {
    if ( _linkinfo.type == H5L_TYPE_SOFT )
      if ( H5Ldelete(id,datasetname,H5P_DEFAULT) < 0 ) {
	MED_ERR_(_ret,MED_ERR_DELETE,MED_ERR_LINK,datasetname);
	goto ERROR;
      }
  }

  /* On s'assure de l'existence d'un dataset.
     S'il n'existe pas, il est crée.
     S'il existe, le mode MED_ACC_RDEXT génère une erreur.
     Sinon, sa taille est lue et comparée à la taille du dataspace préalablement crée.
     Si les tailles sont différente le dataset est supprimé et recrée à la bonne taille.
  */

  if ( (_dataset = H5Dopen(id,datasetname)) < 0) {

    if ((_dataset = H5Dcreate(id,datasetname,_hdftype,_dataspace, H5P_DEFAULT)) < 0) {
      MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_DATASET,datasetname);
      goto ERROR;
    }

  } else {

    if ( _MED_ACCESS_MODE == MED_ACC_RDEXT )  {
      MED_ERR_(_ret,MED_ERR_INVALID,MED_ERR_ACCESSMODE,MED_ERR_DATASET_MSG);
      ISCRUTE_int(_MED_ACCESS_MODE);
      SSCRUTE(datasetname);
      goto ERROR;
    }

    if ( (_datadiskspace = H5Dget_space(_dataset)) <0 ) {
      MED_ERR_(_ret,MED_ERR_READ,MED_ERR_DATASPACE,MED_ERR_DATASET_MSG MED_ERR_NAME_MSG );
      SSCRUTE(datasetname);
      goto ERROR;
    }

    {
      hsize_t   _sizespace   [H5S_MAX_RANK];
      hsize_t   _maxsizespace[H5S_MAX_RANK];

      H5Sget_simple_extent_dims(_datadiskspace, _sizespace, _maxsizespace);
      _datasetsizeEqualTosizespace = ( (_sizespace[0]) == _datasetsize[0] );
    }

    if ( !_datasetsizeEqualTosizespace ) {

      if ( H5Dclose(_dataset) < 0 ) {
	MED_ERR_(_ret,MED_ERR_CLOSE,MED_ERR_DATASET, datasetname );
	goto ERROR;
      }

      if ( H5Ldelete(id,datasetname,H5P_DEFAULT)  < 0) {
	MED_ERR_(_ret,MED_ERR_DELETE,MED_ERR_DATASET, datasetname );
	goto ERROR;
      }
      if ( (_dataset = H5Dcreate(id,datasetname,_hdftype,_dataspace,H5P_DEFAULT)) < 0){
	MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_DATASET, datasetname );
	goto ERROR;
      }

    }
  } /*Fin de traitement d'un dataset existant */


  /* GESTION DU MODE D'ENTRELACEMENT MEMOIRE/DISK */

  if ( filter->switchmode == MED_UNDEF_INTERLACE ) {
      MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_FILTER,MED_ERR_PARAMETER);
      ISCRUTE(filter->switchmode);
      goto ERROR;
  }
  
  /* L'attribut MED_NOM_ILC n'existe pas toujours même en 5.1  */
  /* Exemple : Le dataset vient d'être crée ou recrée          */
  if ( _MEDattributeExist(_dataset,".",MED_NOM_ILC,&_attributeexist ) < 0 ) {
    MED_ERR_(_ret,MED_ERR_CALL,MED_ERR_API,"_MEDattributeExist");
    goto ERROR;
  }

  if (_attributeexist) {

    /* Le dataset concerné existait déjà  */
    /* Lecture de l'attribut MED_NOM_ILC  */
    if (_MEDattrEntierLire(_dataset,MED_NOM_ILC,&_medintdiskswitchmode) < 0) {
      MED_ERR_(_ret,MED_ERR_READ,MED_ERR_ATTRIBUTE,MED_ERR_ATTRIBUTE_MSG);
      SSCRUTE(MED_NOM_ILC);
      goto ERROR;
    }
    /* Les seules valeurs possibles sont MED_{FULL,NO}_INTERLACE, */
    /* MED_UNDEF_INTERLACE n'est jamais écrit ds l'attribut       */
    _diskswitchmode = (med_switch_mode)_medintdiskswitchmode; 

    if ( _diskswitchmode == MED_UNDEF_INTERLACE ) {
      SSCRUTE(MED_NOM_ILC);
      MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_INTERLACINGMODE,MED_ERR_VALUE_MSG);
      ISCRUTE(_diskswitchmode);
      goto ERROR;
    }

    /* filter->diskswitchmode indique le mode d'entrelacement disk utilisé par le filtre à sa création			*/
    /* Si filter->diskswitchmode est indéfini, c'est soit :								*/
    /*  - que le filtre n'a jamais été utilisé par MEDdatset{Wr,Rd} (mais le filtre est bien défini)			*/
    /*  - que le filter->diskswitchmode n'a jamais été positionné par l'utilisateur					*/
    /*    via MEDfilterSetFileInterlacing avant un premier appel à MEDdataset{Wr,Rd}					*/
    /* S'il est positionné par MEDdataset{Wr,Rd}, le filtre peut est recalculé (appel MEDfilterSetFileInterlacing)	*/
    /* en fonction de la valeur filter->diskswitchmode positionnée par l'utilisateur (appel MEDfilterSetFileInterlacing)*/
    /* et de l'entrelacement mémoire choisi par l'utilisateur.								*/
    /* S'il est positionné par l'utilisateur, MEDfilterSetFileInterlacing a également déjà recalculé le filtre.		*/
    /* Lorsqu'il entre en paramètre ou sort de la fonction son état est toujours cohérent par rapport                   */
    /* à la dernière lecture/écriture                                                     				*/
    /* Lorsque que MEDfilterSetFileInterlacing recrée un filtre en appelant _MEDfilter...Cr, ce dernier			*/
    /* recalcule systématiquement un filtre en réagissant à la valeur de filter->diskswitchmode  			*/
    if ( filter->diskswitchmode == MED_UNDEF_INTERLACE) {
      if ( filter->switchmode != _diskswitchmode ) MEDfilterSetFileInterlacing(id, filter, _diskswitchmode);
      else filter->diskswitchmode = filter->switchmode;
    } else if
	( ( filter->diskswitchmode != MED_UNDEF_INTERLACE) && ( filter->diskswitchmode != _diskswitchmode ) ) {
      MEDfilterSetFileInterlacing(id, filter, filter->diskswitchmode);
   /*} else { */
   /*  Le filtre crée par défaut est adapté à l'entrelacement du dataset disk existant, rien à faire.*/
    }
  } else {
    /* Le dataset concerné est nouveau et ne possède pas l'attribut utilisateur MED_NOM_ILC */

    /* La volonté implicite de l'utilisateur est de stocker directement	*/
    /* dans le mode d'entrelacement mémoire				*/
    /* c'est ce qui permet le maximum de performance			*/
    if ( filter->diskswitchmode == MED_UNDEF_INTERLACE ) {
      /* Il ne faux pas laisser à UNDEFINED pour une réutilisation future */
      /* car les tests de reconstruction du filtre serait faussés         */
      filter->diskswitchmode = filter->switchmode; 
    }
  }
  
  /* L'optimisation suivante est contre performante dans la quasi-totalité des cas : */ 
  /* Set up data transfer property list w/collective MPI-IO */
  /* Attention si ouverture en mode MEDfileOpen et non MEDparfileOpen !*/
  /* Il faudrait tester pour ne pas postionner un mode collectif en mode séquentiel */
  /* _dx_plist_id = H5Pcreate(H5P_DATASET_XFER); */
  /* H5Pset_dxpl_mpio(_dx_plist_id, H5FD_MPIO_COLLECTIVE); */
  /* Le mode communication indépendante est à privilégier  */

  /* Deux cas différents pour lancer ou non l'écriture du dataset                               */
  /*  - *filter.nentity == 0 : Pas d'écriture, cas des connectivités MED_PARTICLE implicites    */
  /*                           _datasetsize[0]== 0                                              */
  /*  - _value == NULL       : Ecriture                                                         */
  /*  -                      : dans le cas des appels en // par des processus ayant count == 0, */
  /*                           value peut être mis à NULL                                       */
  /*                           (l'appel au H5Dwrite doit être fait car collectif)               */
    
  /* ATTENTION : Cette optimation génère un blocage en mode // 
     - si le pointeur value passé en paramètre est NULL car l'appel collectif doit être honoré.
  */
  /* if (_value) {            */
 
  if ( _datasetsize[0] ) {
    
    for (_i=0; _i < (*filter).nspaces; ++_i) {
      if ( H5Dwrite(_dataset,_hdftype,(*filter).memspace[_i],
		    (*filter).diskspace[_i],_dx_plist_id, _value) < 0 ) {
	MED_ERR_(_ret,MED_ERR_WRITE,MED_ERR_DATASET, datasetname );
	ISCRUTE_id(_dataset);
	ISCRUTE_int(_i);
	ISCRUTE_id((*filter).memspace[_i]);
	ISCRUTE_id((*filter).diskspace[_i]);
	goto ERROR;
      }
    }
    
  }


  _medintdiskswitchmode = filter->diskswitchmode;    

  if ( _medintdiskswitchmode == MED_UNDEF_INTERLACE ) {
    SSCRUTE(MED_NOM_ILC);
    MED_ERR_(_ret,MED_ERR_RANGE,MED_ERR_INTERLACINGMODE,MED_ERR_VALUE_MSG);
    ISCRUTE(_medintdiskswitchmode);
    goto ERROR;
  }

  /*  Mise à jour du mode d'entrelacement utilisé */
  if ( _MEDattributeIntWr(_dataset,MED_NOM_ILC,&_medintdiskswitchmode) < 0 ) {
    MED_ERR_(_ret,MED_ERR_WRITE,MED_ERR_ATTRIBUTE,MED_ERR_ATTRIBUTE_MSG);
    SSCRUTE(MED_NOM_ILC);ISCRUTE(_medintdiskswitchmode);
    goto ERROR;
  }



  /* H5Pclose(_dx_plist_id); */
  
  _ret = 0;

  ERROR:

    if ( _dataspace > 0 ) if ( H5Sclose(_dataspace) < 0) {
      MED_ERR_(_ret,MED_ERR_CLOSE,MED_ERR_DATASPACE, MED_ERR_ID_MSG );
      ISCRUTE_id(_dataspace);
    }

  if ( _datadiskspace > 0 ) if ( H5Sclose(_datadiskspace) < 0) {
      MED_ERR_(_ret,MED_ERR_CLOSE,MED_ERR_DATASPACE, MED_ERR_ID_MSG );
      ISCRUTE_id(_datadiskspace);
    }

  if ( _dataset > 0 ) if ( H5Dclose(_dataset) < 0) {
      MED_ERR_(_ret,MED_ERR_CLOSE,MED_ERR_DATASET, MED_ERR_ID_MSG );
      ISCRUTE_id(_dataset);
    }

  if ( _dim > 1 ) if ( H5Tclose(_hdftype) < 0 ) {
      MED_ERR_(_ret,MED_ERR_CLOSE,MED_ERR_DATATYPE, MED_ERR_ID_MSG );
      ISCRUTE_id(_hdftype);
    }

  va_end(params);
  *fret = _ret;

  return;
}
