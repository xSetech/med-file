"localizationname=Nom de la localisation, de longueur maximum #MED_NAME_SIZE ." \
"weight=Poids des points d'intégration." \
"spacedimension=Dimension de l'espace des coordonnées des points d'intégration." \
"elementcoordinate=Coordonnées des noeuds de l'éléments de référence." \
"nbofipoint=Nombre de points d'intégration dans l'élément de référence." \
"ipointcoordinate=Coordonnées des points d'intégration." \
"localizationit=Itérateur sur les éléments de localisation. La valeur initiale d'un itérateur est 1." \
"geointerpname=Nom de la fonction de transformation géométrique (#MED_NO_INTERPOLATION si pas de transformation)." \
"sectionmeshname=Nom du maillage support à la section d'élément de structure à utiliser à chaque point d'intégration (#MED_NO_MESH_SUPPORT si pas de section)." \
"nsectionmeshcell=Nombre de maille dans le maillage support (0 si pas de section)." \
"sectiongeotype=Type géométrique des mailles du maillage support (#MED_UNDEF_GEOTYPE si pas de section). " \
"nboflocalization=Nombre d'éléments de référence de localisation de points d'intégration dans le fichier." \
\
"MEDlocalizationWrBrief=Cette routine permet l'écriture dans un fichier d'un élément de référence de localisation de points d'intégration pour un type géométrique donné." \
"MEDlocalizationWrDetails=Cette routine permet l'écriture dans un fichier d'un élément de référence de localisation de points d'intégration pour un type géométrique donné. \
Un élément de référence est identifié par son nom. Les données écrites sont : les coordonnées des noeuds de l'élément de référence, le coordonnées des points d'intégration, \
les poids associés aux points d'intégration." \
\
"MEDlocalizationRdBrief=Cette routine permet la lecture dans un fichier d'un élément de référence de localisation de points d'intégration pour un type géométrique donné." \
"MEDlocalizationRdDetails=Cette routine permet la lecture dans un fichier d'un élément de référence de localisation de points d'intégration pour un type géométrique donné. \
Un élément de référence est identifié par son nom. Les données lues sont : les coordonnées des noeuds de l'élément de référence, le coordonnées des points d'intégration, \
les poids associés aux points d'intégration." \
\
"MEDlocalizationInfoByNameBrief=Cette routine permet la lecture des informations relatives à un élement de référence de localisation de points d'intégration." \
"MEDlocalizationInfoByNameDetails=Cette routine permet la lecture des informations relatives à un élement de référence de localisation de points d'intégration. \
Un élément de référence est identifié par son nom. Les données lues sont :\n le type géométrique de l'élément, la dimension de l'espace du repère des coordonnées, le nombre de points d'intégration, le nom de la transformation géométrique, le nom de maillage support à la section d'élément de structure, le nombre de maille de ce maillage support et le type géométrique de ces mailles." \
\
"MEDlocalizationInfoBrief=Cette routine permet la lecture des informations relatives à un élement de référence de localisation de points d'intégration." \
"MEDlocalizationInfoDetails=Cette routine permet la lecture des informations relatives à un élement de référence de localisation de points d'intégration. \
L'accès à l'élément se fait via un itérateur. \
Les données lues sont : \n le nom de l'élément de localisation, le type géométrique de l'élément, la dimension de l'espace du repère des coordonnées, \
le nombre de points d'intégration, le nom de la transformation géométrique, le nom de maillage support à la section d'élément de structure le nombre de maille de ce maillage support et le type géométrique de ces mailles." \
\
"MEDnLocalizationBrief=Cette routine permet de lire le nombre d'élements de références de localisation de points d'intégration dans un fichier." \
"MEDnLocalizationDetails=Cette routine permet de lire le nombre d'élements de références de localisation de points d'intégration dans un fichier." \
\
"MEDlocalizationDef=\
Dans le cadre des échanges de champs de résultats exprimés sur des points d'intégration, \
MED permet la localisation de ces points dans des éléments de référence en des lieux définis par la modélisation numérique choisie.\
Pour chaque type de modélisation, il est possible de spécifier cette localisation sur des éléments de référence. \
Chaque point d'intégration est localisé au sein d'un élément de référence par ses coordonnées et se voit associer un poids." \
\
"MEDlocalizationRem=\
\li Si les points d'intégration se confondent avec les noeuds de l'élément, il est inutile de créer une localisation factice avec des poids qui ne signifient rien \
et des coordonnées des points d'intégration identiques à celles des noeuds. \
Dans ce cas de figure, il faut utiliser le mot clé réservé #MED_GAUSS_ELNO à l'écriture des valeurs d'un champ. \
\li Si le type géométrique \a geotype utilisé est celui d'un #MED_STRUCT_ELEMENT, le paramètre des coordonnées des noeuds de l'élément de référence \
\a elementcoordinate n'est pas utilisé. \
En effet l'élément de référence est déjà décrit à la définition de l'élément de structure. \
Les coordonnées des points d'intégration y sont relatives. \
\li Il est possible d'associer à une localisation de points d'intégration une fonction de transformation/ d'interpolation géométrique qui projette \
les points de la maille de référence vers ceux de la maille réelle. \
\li Si le type géométrique \a geotype utilisé est celui d'un #MED_STRUCT_ELEMENT, il est possible d'indiquer l'utilisation d'un maillage support définissant une section \
du modèle d'élément de structure. Ce maillage support est alors utilisé comme section de l'élément de structure à chaque point d'intégration. \
Auquel cas un champ utilisant cette localisation définira autant de valeur par élément qu'il y a de mailles dans le maillage section \
de chaque point d'intégration." \