#!/bin/sh

test "x${KEEPOUTPUTFILES}" = "x" && KEEPOUTPUTFILES=yes || KEEPOUTPUTFILES=${KEEPOUTPUTFILES}
test "x${ROTATEFILES}" = "x"     && ROTATEFILES=yes     || ROTATEFILES=${ROTATEFILES}

. ${SRCDIR}/getrandomvalue.sh
. ${SRCDIR}/rotate_files.sh

_maxcpus=8
_nentitites=$(getrandomvalue 1000)
_nvalueperentitity=$(getrandomvalue 11)
_nconstituentpervalue=$(getrandomvalue 7)
_constituentselect=$(getrandomvalue ${_nconstituentpervalue})
#Pour éviter de faire apparaître des différences de répartitions des blocks
#en fonction du nombre de processus
if test "$_maxcpus" -lt "$_nentitites" ; then
    _nbblocksperproc=$(getrandomvalue ${_maxcpus})
else
    _nbblocksperproc=$(getrandomvalue ${_nentitites})
fi
_profilearraysize=$( expr ${_nentitites} / 2 )

#FAUX: _nbblocksperproc est choisi par l'executable C et ne doit pas influer sur le résultat
# Le n°de block est codé dans les valeurs du champ résultat

rotate_files "${KEEPOUTPUTFILES}" "${ROTATEFILES}"

#Tests en réutilisant les fichiers générés, teest de la reconstruction des filtres à la découverte de l'entrelacement fichier
for intl in no no full full no
do
echo "Launching : ROTATEFILES=no ${SRCDIR}/filterBlockOfentities_${intl}intl.sh   -n ${_nentitites} -v ${_nvalueperentitity} -c ${_nconstituentpervalue} -s ${_constituentselect} -p 0 -b ${_nbblocksperproc}"
ROTATEFILES=no ${SRCDIR}/filterBlockOfentities_${intl}intl.sh -n ${_nentitites} -v ${_nvalueperentitity} -c ${_nconstituentpervalue} -s ${_constituentselect} -p 0 -b ${_nbblocksperproc} || exit 1
done

#Protect the futur mdump comparison to used old runs
find ${BUILDDIR} \( -name '*.mdump.0' -o  -name '*.mdump' \) -exec mv {} {}.old \;

#Les deux scripts appelent ./filterBlockOfentities.sh qui lance l'executable C de 1..NPROCS mais en forçant les paramètres précédement
#Celà permet de comparer les contenus des mdump qui doivent être identiques dans les deux modes d'entrelacement fichiers
echo "Launching : ${SRCDIR}/filterBlockOfentities_nointl.sh   -n ${_nentitites} -v ${_nvalueperentitity} -c ${_nconstituentpervalue} -s ${_constituentselect} -p 0 -b ${_nbblocksperproc}"
${SRCDIR}/filterBlockOfentities_nointl.sh -n ${_nentitites} -v ${_nvalueperentitity} -c ${_nconstituentpervalue} -s ${_constituentselect} -p 0 -b ${_nbblocksperproc}
echo "Launching : ${SRCDIR}/filterBlockOfentities_fullintl.sh   -n ${_nentitites} -v ${_nvalueperentitity} -c ${_nconstituentpervalue} -s ${_constituentselect} -p 0 -b ${_nbblocksperproc}"
CMPPREVMDUMP="yes" ${SRCDIR}/filterBlockOfentities_fullintl.sh -n ${_nentitites} -v ${_nvalueperentitity} -c ${_nconstituentpervalue} -s ${_constituentselect} -p 0 -b ${_nbblocksperproc}

#Protect the futur mdump comparison to used old runs
find ${BUILDDIR} \( -name '*.mdump.0' -o  -name '*.mdump' \) -exec mv {} {}.old \;

echo "Launching : ${SRCDIR}/filterBlockOfentities_nointl.sh   -n ${_nentitites} -v ${_nvalueperentitity} -c ${_nconstituentpervalue} -s ${_constituentselect} -p ${_profilearraysize} -b ${_nbblocksperproc}"
${SRCDIR}/filterBlockOfentities_nointl.sh   -n ${_nentitites} -v ${_nvalueperentitity} -c ${_nconstituentpervalue} -s ${_constituentselect} -p ${_profilearraysize} -b ${_nbblocksperproc}
echo "Launching : ${SRCDIR}/filterBlockOfentities_fullintl.sh   -n ${_nentitites} -v ${_nvalueperentitity} -c ${_nconstituentpervalue} -s ${_constituentselect} -p ${_profilearraysize} -b ${_nbblocksperproc}"
CMPPREVMDUMP="yes" ${SRCDIR}/filterBlockOfentities_fullintl.sh -n ${_nentitites} -v ${_nvalueperentitity} -c ${_nconstituentpervalue} -s ${_constituentselect} -p ${_profilearraysize} -b ${_nbblocksperproc}

