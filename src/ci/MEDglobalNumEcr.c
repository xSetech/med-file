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

#include <med.h>
#include <med_config.h>
#include <med_outils.h>

#include <stdlib.h>
#include <string.h>

med_err 
MEDglobalNumEcr(med_idt fid,char *maa, med_int *num, med_int n,
	        med_entite_maillage type_ent, med_geometrie_element type_geo)
{
  med_err ret=-1;
  med_idt root=0, maaid=0, entid=0, geoid=0, dataset=0;
  med_size dimd[1];
  char chemin [MED_TAILLE_MAA+MED_TAILLE_NOM+1];
  char nom_ent[MED_TAILLE_NOM_ENTITE+1];
  char nom_geo[MED_TAILLE_NOM_ENTITE+1];
  med_entite_maillage _type_ent=type_ent;

  if ( type_ent == MED_NOEUD_MAILLE ) _type_ent=MED_NOEUD ;

  /*
   * On inhibe le gestionnaire d'erreur HDF 5
   */
  _MEDmodeErreurVerrouiller();

  /*
   * Si le maillage n'existe pas => erreur
   */
  strcpy(chemin,MED_MAA);
  strcat(chemin,maa);
  if ((maaid = _MEDdatagroupOuvrir(fid,chemin)) < 0)
    goto ERROR;

  /*
   * On met a jour le nom du Data Group representant
   * le type des entites
   */
  if ((ret = _MEDnomEntite(nom_ent,_type_ent)) < 0)
    goto ERROR;

  /*
   * Si le Data Group des entites n'existe pas on le cree
   */
  if ((entid = _MEDdatagroupOuvrir(maaid,nom_ent)) < 0)
    if ((entid = _MEDdatagroupCreer(maaid,nom_ent)) < 0)
      goto ERROR;

  /*
   * Pour les mailles, les faces et le aretes, on cree
   * s'il n'existe pas le Data Group du type geometrique
   */
  if ((_type_ent==MED_MAILLE)||(_type_ent==MED_FACE)||(_type_ent==MED_ARETE))
    {
      if ((ret = _MEDnomGeometrie(nom_geo,type_geo)) < 0)
	goto ERROR;

      if ((geoid = _MEDdatagroupOuvrir(entid,nom_geo)) < 0)
	if ((geoid = _MEDdatagroupCreer(entid,nom_geo)) < 0)
	  goto ERROR;
    }
  else 
    geoid = -1;

  /*
   * Creation du Data Set "GLB" 
   */
  if (geoid == -1)
    root = entid;
  else
    root = geoid;
  dimd[0] = n;
#if defined(HAVE_F77INT64)
  if ((ret = _MEDdatasetNumEcrire(root,MED_NOM_GLB,MED_INT64,MED_NO_INTERLACE,MED_DIM1,MED_ALL,MED_NOPF,MED_NO_PFLMOD,0,0,MED_NOPG,dimd,
				  (unsigned char*)num)) < 0)
    goto ERROR;
#else
  if ((ret = _MEDdatasetNumEcrire(root,MED_NOM_GLB,MED_INT32,MED_NO_INTERLACE,MED_DIM1,MED_ALL,MED_NOPF,MED_NO_PFLMOD,0,0,MED_NOPG,dimd,
				  (unsigned char*)num)) < 0)
    goto ERROR;
#endif

  /*
   * Attribut NBR (nombre de noeuds)
   */
  if ((dataset = _MEDdatasetOuvrir(root,MED_NOM_GLB)) < 0)
    goto ERROR;
  if ((ret = _MEDattrEntierEcrire(dataset,MED_NOM_NBR,&n)) < 0)
    goto ERROR;

  /*
   * On ferme tout
   */

  ret = 0;

 ERROR:
  
  if (dataset>0)     if (_MEDdatasetFermer(dataset) < 0) {
    MESSAGE("Impossible de fermer le datagroup : ");
    ISCRUTE_int(dataset); ret = -1; 
  }
  
  if (geoid>0)     if (_MEDdatagroupFermer(geoid) < 0) {
    MESSAGE("Impossible de fermer le datagroup : ");
    ISCRUTE_int(geoid); ret = -1; 
  }

  if (entid>0)     if (_MEDdatagroupFermer(entid) < 0) {
    MESSAGE("Impossible de fermer le datagroup : ");
    ISCRUTE_int(entid); ret = -1; 
  }
  
  if (maaid>0)     if (_MEDdatagroupFermer(maaid) < 0) {
    MESSAGE("Impossible de fermer le datagroup : ");
    ISCRUTE_id(maaid); ret = -1; 
  }

  return ret; 
}



