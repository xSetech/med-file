/*************************************************************************
* COPYRIGHT (C) 1999 - 2006  EDF R&D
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
#include <med_utils.h>
#include <stdlib.h>



int main(int argc, char *argv[]) {
  med_idt fid;
  med_int majeur, mineur, release;
  med_err ret;

  if (argc != 2) {
    fprintf(stdout,">> Utilisation : medconforme <nom_de_fichier_med> \n");
    return 0;
  }

  /*
   * Quelle version de la bibliotheque MED est utilisee ?
   */
  MEDversionDonner(&majeur, &mineur, &release);
  fprintf(stdout,"- Version de MED-fichier utilisée par medconforme : %d.%d.%d \n",majeur,mineur,release); 

  /*
   * Le fichier à lire est-il au bon format de fichier HDF ?
   */
  if (! MEDformatConforme(argv[1]) )
    fprintf(stdout,"- Format HDF du fichier MED [%s] conforme au format HDF utilisé par la bibliothèque \n",argv[1]);
  else {
    fprintf(stdout,"- Format HDF du fichier MED [%s] non conforme au format HDF utilisé par la bibliothèque \n",argv[1]);
    return -1;
  }

  /*
   * Le fichier à lire a-t-il été créé avec une version de la bilbiothèque MED conforme avec celle utilisée ?
   * (Numéros majeur et mineur identiques).
   */
  if (! MEDversionConforme(argv[1]))
    fprintf(stdout,"- Version MED du fichier [%s] conforme a la bibliothèque MED utilisée \n",argv[1]);
  else 
    fprintf(stdout,"- Version MED du fichier [%s] non conforme avec celle de la bibliothèque utilisée \n",argv[1]);

  fid = MEDouvrir(argv[1],MED_LECTURE);
  if (fid < 0)
    fprintf(stderr,">> ERREUR a l'ouverture du fichier [%s] \n",argv[1]);

  /*
   * Une fois le fichier ouvert on peut avoir acces au numero de version complet
   */
  ret = MEDversionLire(fid, &majeur, &mineur, &release);
  EXIT_IF(ret < 0,"Lecture du numéro de version",NULL);

  if (mineur != -1)
    fprintf(stdout,"- Ce fichier a ete créé avec MED-fichier V%d.%d.%d \n",majeur,mineur,release); 
  else
    fprintf(stdout,"- Ce fichier a ete créé avec MED-fichier V2.0 ou MED-fichier V2.1.X avec X <= 4 \n"); 

  ret = MEDfermer(fid);
  EXIT_IF(ret < 0,"Fermeture du fichier",argv[1]);

  return 0;
}
