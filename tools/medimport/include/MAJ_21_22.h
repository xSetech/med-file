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

#ifndef MAJ_21_22_H
#define MAJ_21_22_H

#ifdef __cplusplus

#include "MEDerreur.hxx"

#endif

extern void MAJ_21_22_chaine               (char *ancienne_chaine,char *nouvelle_chaine,med_int n);
extern void MAJ_21_22_champs               (med_idt fid);
extern void MAJ_21_22_elements_maillage    (med_idt mid, med_int dimension);
extern void MAJ_21_22_familles_maillage    (med_idt mid);
extern void MAJ_21_22_localisation_Gauss   (med_idt fid,char *nom_modele,med_int ngauss);
extern void MAJ_21_22_maillages            (med_idt fid);
extern void MAJ_21_22_noeuds_maillage      (med_idt mid, med_int dimension);
extern void MAJ_21_22_profils              (med_idt fid,med_int nprofil);

#endif
