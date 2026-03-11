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


# Les fichiers .dat précédents sont censés être journalisés (extension .dat.<n>)
# Il peut y avoir des executions avec des paramètres différents, il faut donc trier
# les .dat ont un CPU-all qui contient toutes les executions qlq soit le nb de proc pour les mêmes paramètres
liste_dat=`ls NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_{MED_NO_INTERLACE,MED_FULL_INTERLACE}_{MED_GLOBAL_STMODE,MED_COMPACT_STMODE}.dat;`
#On capte les noms jusqu'au _@_ inclus
liste_dat_at=`for i in $liste_dat; do echo $i | sed -e 's/\(^.*_@_\).*$/\1/g'; done|uniq`


# Pour chaque jeux de paramètres, on agrège toutes les executions journalisées
# dans un fichier .dat.all (l'ordre n'a pas d'importance)
for interl in MED_NO_INTERLACE MED_FULL_INTERLACE;
do
for mode in MED_COMPACT_STMODE MED_GLOBAL_STMODE;
do
    suffixes=`echo ${interl}_${mode}`
    for f in ${liste_dat_at};
    do
      rm -f ${f}${suffixes}.dat.all
      echo "------- Creating ${f}${suffixes}.dat.all  -------" 
      for j in `ls ${f}${suffixes}.dat*;`;
      do
          cat $j >> ${f}${suffixes}.dat.all
          echo -e "\n" >> ${f}${suffixes}.dat.all
      done 
    done
done
done

# Pour chaque jeux de paramètres, on agrège les 4 modes dans un fichier _@_all.dat.all

# TODO:
#       GERER DES FICHIERS AVEC DES PARAMETRES DE LANCEMENTS IDENTIQUES MAIS DES CPUS DIFFERENTS
#        AVEC UN NB DE LANCEMENTS DIFFERENTS PAR CPU --> LE FICHIER AGGREGE EST FAUX !!
#       Plus précisement, au lancement de ce script par medBdwthMeasurement.sh, les fichiers  CPU-all_@_${suffixes}.dat sont complétés
#       et contiennent donc la plage de PROCS nouvellement lancés mais si l'option -u est utilisée la plage n'est plus
#       la même et le fichier all.dat.all est corrompu.
for f in ${liste_dat_at};
do
   rm -f ${f}all.dat.all  &&\
   join ${f}MED_NO_INTERLACE_MED_COMPACT_STMODE.dat.all   ${f}MED_NO_INTERLACE_MED_GLOBAL_STMODE.dat.all   > _tmp1_${f} &&\
   join ${f}MED_FULL_INTERLACE_MED_COMPACT_STMODE.dat.all ${f}MED_FULL_INTERLACE_MED_GLOBAL_STMODE.dat.all > _tmp2_${f} &&\
   echo "------- Creating ${f}all.dat.all  -------" &&\
   join _tmp1_${f} _tmp2_${f} > ${f}all.dat.all &&\
   rm _tmp1_${f} _tmp2_${f}
done

# join ./NENT-1000000_NVAL-001_NCST-001_NBL-001_CPU-all_@_MED_NO_INTERLACE_MED_COMPACT_STMODE.dat.all ./NENT-1000000_NVAL-001_NCST-001_NBL-001_CPU-all_@_MED_NO_INTERLACE_MED_GLOBAL_STMODE.dat.all > j1
# join ./NENT-1000000_NVAL-001_NCST-001_NBL-001_CPU-all_@_MED_FULL_INTERLACE_MED_COMPACT_STMODE.dat.all ./NENT-1000000_NVAL-001_NCST-001_NBL-001_CPU-all_@_MED_FULL_INTERLACE_MED_GLOBAL_STMODE.dat.all > j2
# join j1 j2 > j
#Enlever les groupes de 16 lignes blanches

# rm NENT-004_NVAL-006_NCST-005_NBL-005_CPU-all_@_MED_FULL_INTERLACE_MED_COMPACT_STMODE.dat.all && for i in NENT-004_NVAL-006_NCST-005_NBL-005_CPU-all_@_MED_FULL_INTERLACE_MED_COMPACT_STMODE.dat* ; do cat $i >> NENT-004_NVAL-006_NCST-005_NBL-005_CPU-all_@_MED_FULL_INTERLACE_MED_COMPACT_STMODE.dat.all && echo -e "\n" >> NENT-004_NVAL-006_NCST-005_NBL-005_CPU-all_@_MED_FULL_INTERLACE_MED_COMPACT_STMODE.dat.all; done

# rm -f $1.all && for i in $1* ; do cat $i >> $1.all && echo -e "\n" >> $1.all; done
