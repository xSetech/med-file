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

#ifndef MED_HDFI231_H
#define MED_HDFI231_H

#ifdef __cplusplus
 extern "C" {
#endif

# include <med.h>

#ifdef __cplusplus
 }
#endif

extern
med_err _MED231datasetNumLire(med_idt pere,char *nom,med_type_champ type,
			      med_mode_switch interlace, med_size nbdim, med_size fixdim, 
			      med_size psize, med_mode_profil pflmod, med_size * pfltab,
			      med_int ngauss, unsigned char *val);


extern
med_err _MED231datasetNumEcrire(med_idt pere,char *nom, med_type_champ type,
				med_mode_switch interlace, med_size nbdim, med_size fixdim, 
				med_size psize, med_mode_profil pflmod,  med_size * pfltab,
				med_int ngauss, med_size *size,  unsigned char *val);

extern
med_err MED231champLire(med_idt fid,char *maa, char *cha, unsigned char *val,med_mode_switch interlace,med_int numco,
		char * locname, char *profil, med_mode_profil pflmod, 
		med_entite_maillage type_ent, med_geometrie_element type_geo,
		med_int numdt, med_int numo);
extern
med_err MED231getFieldsOn(med_idt fid, char * nomcha, med_type_champ typcha, med_int ncomp,
			  med_entite_maillage entite);

#endif
