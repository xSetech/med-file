#!/bin/bash

#test "x${NPROCS}" = "x" && NPROCS=8
myabort() { echo $* >&2 ; exit 1;}

#Options de lancement : -n 4 -v 6 -c 5 -b 5 -p 0

# parameters=""
# while getopts n:v:c:b:p:u: option
# do 
#     case "${option}"
#         in
#         n)_n=${OPTARG};parameters="${parameters} -n ${_n}";; #nb of entities
#         v)_v=${OPTARG};parameters="${parameters} -v ${_v}";; #nb of values per entity
#         c)_c=${OPTARG};parameters="${parameters} -c ${_c}";; #nb of constituent per value
#         b)_b=${OPTARG};parameters="${parameters} -b ${_b}";; #nb of blocks
#         p)_p=${OPTARG};parameters="${parameters} -p ${_p}";; #Use of profile (1:yes,0:no)
#         u)_u=${OPTARG};i="${_u}";NPROCS="${_u}";;            #Force on execution using <n> process
#     esac
# done
# test "x${parameters}" = "x" && parameters="-p0"
# test "x${_u}" = "x" && i=1
# i_sav=i


# Les fichiers .dat précédents sont sensés être journalisés
# Il peut y avoir des executions avec des paramètres différents, il faut donc trier
# les .hdat ont un CPU-all
liste_hdat=`ls NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_{COLL,INDE}.hdat;`
#On capte les noms jusqu'au _@_ inclus
liste_hdat_at=`for i in $liste_hdat; do echo $i | sed -e 's/\(^.*_@_\).*$/\1/g'; done|uniq`

# Pour chaque jeux de paramètres, on agrège toutes les executions journalisées
# dans un fichier .dat.all (l'ordre n'a pas d'importance)
for mode in COLL INDE;
do
    suffixes=`echo ${mode}`
    for f in ${liste_hdat_at};
    do
      rm -f ${f}${suffixes}.hdat.all
      echo "------- Creating ${f}${suffixes}.hdat.all  -------" 
      for j in `ls ${f}${suffixes}.hdat*;`;
      do
          cat $j >> ${f}${suffixes}.hdat.all
          echo -e "\n" >> ${f}${suffixes}.hdat.all
      done 
    done
done

# Pour chaque jeux de paramètres, on agrège les 2 modes dans un fichier _@_all.hdat.all
for f in ${liste_hdat_at};
do
   rm -f ${f}all.hdat.all  &&\
   echo "------- Creating ${f}all.hdat.all  -------" &&\
   join ${f}COLL.hdat.all   ${f}INDE.hdat.all   > ${f}all.hdat.all 
done
