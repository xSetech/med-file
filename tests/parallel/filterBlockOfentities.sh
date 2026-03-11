#!/bin/sh

echo "filterBlockOfentities.sh called with : $@"

#Les variables SRCDIR et BUILDDIR doivent etre positionnées 
#La variable KEEPOUTPUTFILES=yes doit être positionnée pour
#enqueter sur des différences qui apparaitraient
#MPIEXEC="lamwipe && lamboot && mpirun -ssi rpi tcp -np "

test "x${MPIEXEC}" = "x"         && MPIEXEC="mpiexec -np "
test "x${NPROCS}" = "x"          && NPROCS=8
test "x${KEEPOUTPUTFILES}" = "x" && KEEPOUTPUTFILES=yes || KEEPOUTPUTFILES=${KEEPOUTPUTFILES}
test "x${ROTATEFILES}" = "x"     && ROTATEFILES=yes     || ROTATEFILES=${ROTATEFILES}
test "x${CMPPREVMDUMP}" = "x"    && CMPPREVMDUMP=no     || CMPPREVMDUMP=${CMPPREVMDUMP}
test "x${CHECK}" = "x"           && CHECK="yes"         || CHECK=${CHECK}
test "x${PERF}"  = "x"           && PERF="no"           || PERF="yes"
test "x${FILE2EXEC}" = "x"       && FILE2EXEC="filterBlockOfentities"
test "x${H5DUMP}" = "x"          && H5DUMP="h5dump "
test "x${MDUMP}" = "x"           && MDUMP="${BUILDDIR}/../../tools/mdump/mdump4"

file=filterBlockOfentities
file2exec=${FILE2EXEC}

test "x${CPYMED}" = "xyes" && ${CP} ${SRCDIR}/test.med.ref ${BUILDDIR}/${file}.med && chmod 644 ${BUILDDIR}/${file}.med
output=/dev/null && test "x${OUTPUT}" = "xyes" && output=${file}.out
myabort() { echo $* >&2 ; exit 1;}

. ${SRCDIR}/diff_files_with_ref.sh
. ${SRCDIR}/rotate_files.sh

#Options de lancement ex: -n 4 -v 6 -c 5 -b 5 -p 0

#Journalise les fichiers d'éxécutions précedents si démandé
rotate_files "${KEEPOUTPUTFILES}" "${ROTATEFILES}"

#TODO: ajouter une option m pour le nombre max de processus (pour des lancements de 1 à m)
parameters=""
while getopts n:v:c:b:p:u:k:s: option
do 
    case "${option}"
        in
        n)_n=${OPTARG};parameters="${parameters} -n ${_n}";; # nb of entities                      
        v)_v=${OPTARG};parameters="${parameters} -v ${_v}";; # nb of values per entity             
        c)_c=${OPTARG};parameters="${parameters} -c ${_c}";; # nb of constituent per value         
        b)_b=${OPTARG};parameters="${parameters} -b ${_b}";; # nb of blocks                        
        p)_p=${OPTARG};parameters="${parameters} -p ${_p}";; # Use of profile (<profilesize> -> yes,<0> -> no)         
        s)_s=${OPTARG};parameters="${parameters} -s ${_s}";; # Select constituent n°<s> (without or <0> -> MED_ALL_CONSTITUENT)         
        u)_u=${OPTARG};i="${_u}";NPROCS="${_u}";;	     # Force on execution using <n> process
        k)_k=${OPTARG};test "${_k}" != "1" && CHECK="no";;   # Use hdf5dump diff check (1:yes,0:no),
	                                                     #  disable for performance measurement
    esac
done
#Si filterBlockOfEntities.sh est lancé sans paramètre, on impose de ne pas utiliser les profils
#On peut le désactiver mais les checks des .dump et .ascii se font par sous-groupe de 2 fichiers
#au lieu d'un groupe de 4
test "x${parameters}" = "x" && parameters="-p0"
test "x${_u}" = "x" && i=1
i_sav=${i}

#i=1
while test $i -le ${NPROCS}
do
 echo "Launching ${file2exec} with ${i} processes"
 eval ${MPIEXEC} ${i} ${BUILDDIR}/${file2exec} ${parameters} || myabort "Can't launch ${file2exec} with ${i} processes"
 i=`expr $i + 1`
 #POUR DES MESURES DE PERFORMANCE AVEC UN GROS VOLUME DE DONNEES (DISKSPACE)
 #ATTENTION : IL FAUT SAUVEGARDE $? ET LE RESTAURER APRES SINON LES CHECKS QUI SUIVENT NE SERONT PAS EXECUTES 
 test "${PERF}" = "yes" && test ${_n} -gt 1000000 && rm -f *.med.[0-9]* *.med
done &&  \
\
\
i=${i_sav} && test "${CHECK}" = "yes" &&
while test $i -le ${NPROCS} 
do
 i1000=`expr $i + 1000` && ii=`echo $i1000 | sed 's/^1//'`

 echo "Generating .dump files for ${ii} proc. runs" >> ${output}
 medfilelist=`find ${BUILDDIR} -type f -name "*CPU-${ii}*.med" -print ` 
 for j in ${medfilelist} 
 do
   echo "---  ${H5DUMP} ${j} | sed -e 's/HDF5.*{//g' > ${j}.dump ----" >> ${output}
   ${H5DUMP} ${j} | sed -e 's/HDF5.*{//g' -e '/"ILC"/,/}/d' > ${j}.dump || myabort "Can't generate ${j}.dump file"
   #${H5DUMP} ${j} | sed -e 's/HDF5.*{//g'  > ${j}.dump || myabort "Can't generate ${j}.dump file"
   ${MDUMP}  ${j} > ${j}.mdump <<EOF
1
2
-1
EOF
   test $? || myabort "Can't generate ${j}.mdump file"
 done 

 if test ! ${_p} || test ${_p} -eq 0
 then
     #Fonctionne avec FULL/NO/COMPACT/GLOBAL si profilsize==0
     dumpfilelist=`find ${BUILDDIR} -type f -name "*CPU-${ii}*.dump" -print`
     dumpfileref=`echo ${dumpfilelist} | awk '{print $1}' `
     diff_files_with_ref "" "${dumpfileref}" "${dumpfilelist}" "${output}"

     if test "x${CMPPREVMDUMP}" = "xyes"
     then
	 mdumpfilelist=`find ${BUILDDIR} -type f \( -name "*CPU-${ii}*.mdump" -o -name "*CPU-${ii}*.mdump.0" \) -print`
	 mdumpfileref=`echo ${mdumpfilelist} | awk '{print $1}' `
	 diff_files_with_ref -I\ '>>>>>>' "${mdumpfileref}" "${mdumpfilelist}" "${output}" #Option -I non standard à modifier
     fi
     
     asciifilelist=`find ${BUILDDIR} -type f -name "*CPU-${ii}*.ascii" -print`
     asciifileref=`echo ${asciifilelist} | awk '{print $1}' `
     diff_files_with_ref "" "${asciifileref}" "${asciifilelist}" "${output}"
 else
     dumpfilelist=`find ${BUILDDIR} -type f -name "*CPU-${ii}*.dump" -print | grep 'MED_GLOBAL'`
     dumpfileref=`echo ${dumpfilelist} | awk '{print $1}' `
     diff_files_with_ref "" "${dumpfileref}" "${dumpfilelist}" "${output}" 

     dumpfilelist=`find ${BUILDDIR} -type f -name "*CPU-${ii}*.dump" -print | grep 'MED_COMPACT'`
     dumpfileref=`echo ${dumpfilelist} | awk '{print $1}' `
     diff_files_with_ref "" "${dumpfileref}" "${dumpfilelist}" "${output}" 

     if test "x${CMPPREVMDUMP}" = "xyes"
     then
	 mdumpfilelist=`find ${BUILDDIR} -type f \( -name "*CPU-${ii}_@_*MED_GLOBAL*.mdump" -o -name "*CPU-${ii}_@_*MED_GLOBAL*.mdump.0" \) -print`
	 mdumpfileref=`echo ${mdumpfilelist} | awk '{print $1}' `
	 diff_files_with_ref -I\ '>>>>>>' "${mdumpfileref}" "${mdumpfilelist}" "${output}" #Option -I non standard à modifier
     fi

     if test "x${CMPPREVMDUMP}" = "xyes"
     then
	 mdumpfilelist=`find ${BUILDDIR} -type f \( -name "*CPU-${ii}_@_*MED_COMPACT*.mdump" -o -name "*CPU-${ii}_@_*MED_COMPACT*.mdump.0" \) -print`
	 mdumpfileref=`echo ${mdumpfilelist} | awk '{print $1}' `
	 diff_files_with_ref -I\ '>>>>>>' "${mdumpfileref}" "${mdumpfilelist}" "${output}" #Option -I non standard à modifier
     fi

     asciifilelist=`find ${BUILDDIR} -type f -name "*CPU-${ii}*.ascii" -print | grep 'MED_GLOBAL'`
     asciifileref=`echo ${asciifilelist} | awk '{print $1}' `
     diff_files_with_ref "" "${asciifileref}" "${asciifilelist}" "${output}" 

     asciifilelist=`find ${BUILDDIR} -type f -name "*CPU-${ii}*.ascii" -print | grep 'MED_COMPACT'`
     asciifileref=`echo ${asciifilelist} | awk '{print $1}' `
     diff_files_with_ref "" "${asciifileref}" "${asciifilelist}" "${output}"
 fi

# for interl in MED_FULL_INTERLACE MED_NO_INTERLACE;
# do
#      dumpfilelist=`find ${BUILDDIR} -type f -name "*CPU-${ii}_@_${interl}*.dump" -print '`
#      dumpfileref=`echo ${dumpfilelist} | awk '{print $1}' `
#      diff_files_with_ref "" "${dumpfileref}" "${dumpfilelist}" "${output}" 

#      asciifilelist=`find ${BUILDDIR} -type f -name "*CPU-${ii}*.ascii" -print | grep 'MED_GLOBAL'`
#      asciifileref=`echo ${asciifilelist} | awk '{print $1}' `
#      diff_files_with_ref "" "${asciifileref}" "${asciifilelist}" "${output}" 

#      asciifilelist=`find ${BUILDDIR} -type f -name "*CPU-${ii}*.ascii" -print | grep 'MED_COMPACT'`
#      asciifileref=`echo ${asciifilelist} | awk '{print $1}' `
#      diff_files_with_ref "" "${asciifileref}" "${asciifilelist}" "${output}"
# done
    
 i=`expr $i + 1`
done

#Création des fichiers CPU-all_@_${suffixes}.dat utilisables par gnuplot
#Concaténation des bandes passantes d'un même cas quelque soit le nb procs
#Les fichiers .dat précédents sont censés être journalisés (si KEEPOUTPUTFILES=yes et ROTATEFILES=yes)
test "${PERF}" = "yes" &&
for interl in MED_FULL_INTERLACE MED_NO_INTERLACE;
do
    for mode in MED_COMPACT_STMODE MED_GLOBAL_STMODE;
    do
	suffixes=`echo ${interl}_${mode}`
	# Vérifier le comportement des sed si l'on a des nom fichiers avec un path 
	# perffilelist=`find ${BUILDDIR} -type f -name "*@_${suffixes}.perf" -print`
	# for f in ${perffilelist};
	for f in `ls *@_${suffixes}.perf;`;
	do
	    echo "------- $f -------"
	    eval `echo $f | sed -e 's/NENT-\(.*\)_NVAL-\(.*\)_NCST-\(.*\)_NBL-\(.*\)_CPU-\(.*\)_@.*/__n=\1;__v=\2;__c=\3;__b=\4;__u=\5/g'`
	    eval `cat $f | grep 'Write bandwidth' | sed -e 's/^Write bandwidth = \(.*\) Mbytes\/sec$/__bdwth=\1/g';`
	    echo "${__u} ${__bdwth}" >> NENT-${__n}_NVAL-${__v}_NCST-${__c}_NBL-${__b}_CPU-all_@_${suffixes}.dat
	    echo "${__u} ${__bdwth}"
	done
    done
done

test "x${KEEPOUTPUTFILES}" != "xyes" && \
    rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.med       && \
    rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.med.dump  && \
    rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.med.mdump && \
    rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.ascii     && \
    rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.perf      && \
    rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.dat

exit 0

# for interl in MED_FULL_INTERLACE MED_NO_INTERLACE;
# do
#     suffixes=`echo @_${interl}_MED_COMPACT_STMODE.perf`
#     for f in `ls *${suffixes};`;
#     do
# 	echo "------- $f -------"
# 	eval `echo $f | sed -e 's/NENT-\(.*\)_NVAL-\(.*\)_NCST-\(.*\)_NBL-\(.*\)_CPU-\(.*\)_@.*/__n=\1;__v=\2;__c=\3;__b=\4;__u=\5/g'`
# 	eval `cat $f | grep 'Write bandwidth' | sed -e 's/^Write bandwidth = \(.*\) Mbytes\/sec$/__bdwth=\1/g';`
# 	echo "${__u} ${__bdwth}" >> bandwidth_${suffixes}_NENT-${__n}_NVAL-${__v}_NCST-${__c}_NBL-${__b}.dat
# 	echo "${__u} ${__bdwth}"
#     done
# done



