"nbofvaluesperentity=Nombre de valeurs par entité." \
"nbofvaluesperentityMEDfilterCm=Utiliser la valeur 1 pour un filtre d'éléments de maillage." \
"nbofvaluesperentityMEDfilterEx=Cela peut être le nombre de points d'intégration utilisé dans un champ résultat." \
"nbofconstituentpervalue=Nombre de constituants par valeur." \
"nbofconstituentpervalueMEDfilterEx=Cela peut être le nombre de coordonnées des noeuds, le nombre de noeuds d'une connectivité, le nombre de composantes d'un champ résultat." \
"constituentselect=Numéro de constituant des valeurs à filtrer (commence à 1). Le mot clé #MED_ALL_CONSTITUENT permet de selectionner tous les constituants." \
"constituentselectMEDfilterEx=Cela peut être le numéro de coordonnées des noeuds, le numéro de noeuds d'une connectivité, le numéro de composantes d'un champ résultat." \
"filterarraysize=Nombre d'entités à filtrer et taille du tableau \a filterarray." \
"filterarraysizeMEDfilterCm=Ne prend pas en compte \a nbofvaluesperentity et \a nbofconstituentpervalue." \
"filterarray=Tableau d'index du profil des numéros d'entités associées aux valeurs à sélectionner." \
"filter=Filtre sur entités (\ref med_filter) appliqué en lecture/écriture de valeurs." \
"filterMEDfilterCm=La déallocation est à la charge de l'utilisateur (cf. \ref MEDfilterClose \ref MEDfilterDeAllocate)." \
"nbofentityMEDfilterCm=Ce paramètre ne prend pas en compte \a nbofvaluesperentity et \a nbofconstituentpervalue." \
"start=Index de départ du premier bloc. L'index est relatif à un profil." \
"stride=Ecart constant en nombre d'entités entre les blocs (en comptant à partir de l'indice de départ du bloc précédent). \
 En particulier, écart entre \a start et l'index de départ du second bloc." \
"count=Nombre de blocs à sélectionner (0 est possible)." \
"blocksize=Taille constante en nombre d'entités de chaque bloc." \
"lastblocksize=Taille en nombre d'entités du dernier bloc (0 possible)." \
"nfilter=Nombre de filtres." \
\
"MEDfilterBrief=Crée un filtre élémentaire en selectionnant les entités pour lesquelles on veut lire/écrire des valeurs. \
Le tableau \a filterarray contient des index croissants d'un tableau de profil. \
Cette sélection permet une lecture/écriture avancée vers/depuis les emplacements mémoire sélectionnés. \
Elle s'utilise uniquement <b>en mode séquentiel</b> (un seul processus)." \
\
"MEDfilterDetails=La sélection s'opère dans l'espace mémoire d'un seul processus ou les constituants sont stockés en mode #MED_FULL_INTERLACE|#MED_NO_INTERLACE (\ref med_switch_mode) avec ou sans profil. \
Le mode de stockage peut être #MED_GLOBAL ou #MED_COMPACT (\ref med_storage_mode). \
Les index définis dans le tableau de filtre (\a filterarray) sont des index relatifs à un tableau profil (eventuellement le tableau virtuel #MED_ALLENTITIES_PROFILE ou #MED_NO_PROFILE ). La numérotation des index commence à 1. \
Les index se définissent de la façon suivante : \
\li Si le filtre opère sur un tableau de valeurs sans profil, \
les index sont les numéros d'entités utilisées selon la numérotation MED relative au type géométrique de l'entité (équivaut aux index d'un profil #MED_ALLENTITIES_PROFILE). \
\li Si le filtre opère sur un tableau de valeurs avec profil en mode #MED_GLOBAL, \
les index du tableau \a filterarray indiquent les numéros d'entités à selectionner dans le tableau \a profil. \
\li Si le filtre opère sur un tableau de valeurs avec profil en mode #MED_COMPACT, \
les index du tableau \a filterarray indiquent les numéros d'entités à selectionner dans le tableau \a profil." \
 \
"MEDfilterNote=Le filtre crée prend en compte les paramètres \a nbofvaluesperentity et \a nbofconstituentpervalue pour selectionner les emplacements en mémoire." \
\
"MEDfilterNoIGNote=Pour cette fonction, la sélection s'opère dans un espace mémoire ou les éléments \
sont stockés uniquement en mode #MED_NO_INTERLACE et #MED_GLOBAL_PFLMODE." \
\
"MEDfilterFullIGNote=Pour cette fonction, la sélection s'opère dans un espace mémoire ou les éléments \
sont stockés uniquement en mode #MED_FULL_INTERLACE et #MED_GLOBAL_PFLMODE." \
\
"MEDfilterNoICNote=Pour cette fonction, la sélection s'opère dans un espace mémoire ou les éléments \
sont stockés uniquement en mode #MED_NO_INTERLACE et #MED_COMPACT_PFLMODE." \
\
"MEDfilterFullIGNote=Pour cette fonction, la sélection s'opère dans un espace mémoire ou les éléments \
sont stockés uniquement en mode #MED_FULL_INTERLACE et #MED_COMPACT_PFLMODE." \
\
"MEDfilterBlockOfEntityBrief=Crée un filtre en selectionnant les entités par blocs continus de taille constante pour lesquelles on veut lire/écrire des valeurs. \
Cette sélection permet une lecture/écriture avancée vers/depuis les emplacements mémoire sélectionnés. \
Elle s'utilise aussi bien en mode séquentiel qu'en mode parallèle (un ou plusieurs processus)." \
\
"MEDfilterBlockOfEntityDetails=La sélection s'opère dans l'espace mémoire d'un ou plusieurs processus ou les constituants sont stockés en mode #MED_FULL_INTERLACE|#MED_NO_INTERLACE (\ref med_switch_mode) avec ou sans profil. \
Le mode de stockage peut être #MED_GLOBAL ou #MED_COMPACT (\ref med_storage_mode). \
\li  En mode #MED_GLOBAL, il n'est pas possible d'utiliser un profil utilisateur (la sélection ne serait plus par bloc). Les seuls profils possibles sont #MED_ALLENTITIES_PROFILE ou #MED_NO_PROFILE . \
Chacun des processus possède l'espace mémoire des valeurs associés à la totalité des entités d'un même type. \  
La numérotation des index commence à 1. \
\
\li  En mode #MED_COMPACT, il est possible d'utiliser un profil utilisateur ou #MED_ALLENTITIES_PROFILE. \
les blocks d'index crées indiquent les numéros d'entités à selectionner dans le tableau \a profil." \
\
"MEDfilterBlockOfEntityNote=Le filtre crée prend en compte les paramètres \a nbofvaluesperentity et \a nbofconstituentpervalue pour selectionner les emplacements en mémoire." \
"MEDfilterAllocateBrief=Alloue un tableau de filtres de taille \a nfilter." \
"MEDfilterAllocateDetails=" \
"MEDfilterAllocateNote=\li Ne pas oublier d'appeler \ref MEDfilterDeAllocate pour libérer les ressources hdf et la mémoire utilisée. \
\li En C, il est possible de déclarer directement une variable de type \ref med_filter que l'on initialise à #MED_FILTER_INIT. \
Il sera alors necessaire d'appeler  \ref MEDfilterClose pour libérer correctement les ressources détenues par le filtre." \
"MEDfilterDeAllocateBrief=Desalloue un tableau de filtre de taille \a nfilter." \
"MEDfilterDeAllocateDetails=" \
"MEDfilterDeAllocateNote=MEDfilterDeAllocate appelle \ref MEDfilterClose." \
"MEDfilterCloseBrief=Désalloue les ressources hdf détenues par un filtre." \
"MEDfilterCloseDetails=" \
"MEDfilterCloseNote=MEDfilterClose est surtout destinée à être appelée en C, pour une variable de type \ref med_filter déclarée directement et initialisée à #MED_FILTER_INIT." \