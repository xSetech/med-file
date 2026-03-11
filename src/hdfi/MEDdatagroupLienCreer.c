/*  This file is part of MED.
 *
 *  COPYRIGHT (C) 1999 - 2009  EDF R&D, CEA/DEN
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

/*
 * - Nom de la fonction : _MEDdatagroupLienCreer
 * - Description : création d'un lien SOFT HDF dans un datagroup
 * - Parametres :
 *     - id       (IN)    : l'ID du datagroup
 *     - nom      (IN)    : nom de l'objet source
 *     - nom_lien (IN)    : nom du lien a creer 
 * - Resultat : 0 en cas de succes, -1 sinon
 */ 

med_err 
_MEDdatagroupLienCreer(med_idt id,const char *nom, const char *nom_lien)
{
  med_err ret;

  if( (ret = H5Glink(id,H5G_LINK_SOFT,nom,nom_lien)) < 0 ) {
    MESSAGE("Impossible de créer le lien : ");
    SSCRUTE(nom_lien);
  }
  
  return ret;
}
