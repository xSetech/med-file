#Fichier à sourcer dans les scripts pour effectuer les comparaisons

rotate_files () {

    local keepoutputfiles="$1"
    local rotatefiles="$2"
# echo " ---------------- " 
# echo " ---> " ${keepoutputfiles}
# echo " ---> " ${rotatefiles}
# echo " ---------------- " 
 
    #Journalise les fichiers d'éxécutions précedents si démandé
    #TODO: Ajouter une profondeur de directory de 1 (mais option non standard...)
    if test "x${keepoutputfiles}" = "xyes";
    then
	if test "x${rotatefiles}" = "xyes"; #User: Attention aux comparaisons incohérente (section CHECK)  si == no
	then
            find . -name 'NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*.med'       -exec savelog -l -c100 {} \;
            find . -name 'NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*.med.dump'  -exec savelog -l -c100 {} \;
            find . -name 'NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*.med.mdump' -exec savelog -l -c100 {} \;
            find . -name 'NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*.ascii'     -exec savelog -l -c100 {} \;
            find . -name 'NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*.perf'      -exec savelog -l -c100 {} \;
            find . -name 'NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*.dat'       -exec savelog -l -c100 {} \;
            savelog -l -c100 filterBlockOfentities.out
	fi
    else
	rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.med
	rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.med.dump
	rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.med.mdump
	rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.ascii
	rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.perf
	rm -f NENT-*_NVAL-*_NCST-*_NBL-*_CPU-*_@_*.dat
	rm -f filterBlockOfentities.out
    fi

    return 0
}
