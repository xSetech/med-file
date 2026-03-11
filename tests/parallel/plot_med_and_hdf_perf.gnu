
#FILE="NENT-1000000_NVAL-001_NCST-001_NBL-001_CPU-all_@_all.dat.all"
FILE=ARG1
hFILE=FILE
hFILE=substr(hFILE,1,strstrt(hFILE,'.dat')-1).".hdat.all"

stats FILE using 1 prefix "A"
# -1 A cause de la dernière ligne blanche
NBBLOCK=A_blocks-1
NCPUS=A_records/(A_blocks-1)

array MIN1[NCPUS]
array MAX1[NCPUS]
array DELTA1[NCPUS]
array MEANS1[NCPUS]
array STDDEV1[NCPUS]
array LOWQ1[NCPUS]   # STATS_lo_quartile value of the lower (1st) quartile boundar
array MEDIAN1[NCPUS] # STATS_median median value
array UPQ1[NCPUS]    # STATS_up_quartile value of the upper (3rd) quartile boundary

array MIN2[NCPUS]
array MAX2[NCPUS]
array DELTA2[NCPUS]
array MEANS2[NCPUS]
array STDDEV2[NCPUS]
array LOWQ2[NCPUS]
array MEDIAN2[NCPUS]
array UPQ2[NCPUS]

array MIN3[NCPUS]
array MAX3[NCPUS]
array DELTA3[NCPUS]
array MEANS3[NCPUS]
array STDDEV3[NCPUS]
array LOWQ3[NCPUS]
array MEDIAN3[NCPUS]
array UPQ3[NCPUS]

array MIN4[NCPUS]
array MAX4[NCPUS]
array DELTA4[NCPUS]
array MEANS4[NCPUS]
array STDDEV4[NCPUS]
array LOWQ4[NCPUS]
array MEDIAN4[NCPUS]
array UPQ4[NCPUS]

# j balaye (MED_NO_INTERLACE,MED_COMPACT),   (MED_NO_INTERLACE,MED_GLOBAL),
#          (MED_FULL_INTERLACE,MED_COMPACT), (MED_FULL_INTERLACE,MED_GLOBAL)
do for [i=1:NCPUS] {
do for [j=1:4] {
           stats FILE every ::i-1::i-1:NBBLOCK using j+1 prefix "B"
           sMAXJI="MAX".j."[".i."]"
	   eval sMAXJI."=B_max"
	   eval "_v=".sMAXJI
           print sprintf("%s = %d",sMAXJI,_v)

           sMINJI="MIN".j."[".i."]"
           eval sMINJI."=B_min"
	   eval "_v=".sMINJI
           print sprintf("%s = %d",sMINJI,_v)

           sDELTAJI="DELTA".j."[".i."]"
           eval sDELTAJI."= ".sMAXJI." - ".sMINJI
	   eval "_v=".sDELTAJI
           print sprintf("%s = %d",sDELTAJI,_v)
	   
           sMEANSJI="MEANS".j."[".i."]"
           eval sMEANSJI."= B_mean"
	   eval "_v=".sMEANSJI
           print sprintf("%s = %d",sMEANSJI,_v)

           sLOWQJI="LOWQ".j."[".i."]"
           eval sLOWQJI."= B_lo_quartile"
	   eval "_v=".sLOWQJI
           print sprintf("%s = %d",sLOWQJI,_v)

           sUPQJI="UPQ".j."[".i."]"
           eval sUPQJI."= B_up_quartile"
	   eval "_v=".sUPQJI
           print sprintf("%s = %d",sUPQJI,_v)

           sMEDIANJI="MEDIAN".j."[".i."]"
           eval sMEDIANJI."= B_median"
	   eval "_v=".sMEDIANJI
           print sprintf("%s = %d",sMEDIANJI,_v)

           sSTDDEVJI="STDDEV".j."[".i."]"
           eval sSTDDEVJI."= B_mean"
           print sprintf("%s = %d",sSTDDEVJI,_v)
}
}

stats hFILE using 1 prefix "hA"
# -1 A cause de la dernière ligne blanche
hNBBLOCK=hA_blocks-1
hNCPUS=hA_records/(hA_blocks-1)

array hMIN1[hNCPUS]
array hMAX1[hNCPUS]
array hDELTA1[hNCPUS]
array hMEANS1[hNCPUS]
array hSTDDEV1[hNCPUS]
array hLOWQ1[hNCPUS]
array hMEDIAN1[hNCPUS]
array hUPQ1[hNCPUS]

array hMIN2[hNCPUS]
array hMAX2[hNCPUS]
array hDELTA2[hNCPUS]
array hMEANS2[hNCPUS]
array hSTDDEV2[hNCPUS]
array hLOWQ2[hNCPUS]
array hMEDIAN2[hNCPUS]
array hUPQ2[hNCPUS]


do for [i=1:hNCPUS] {
           stats hFILE every ::i-1::i-1:hNBBLOCK using 2 prefix "B"
           hMAX1[i]=B_max
           print sprintf("hMAX1[%2d] = %f",i,hMAX1[i])
           hMIN1[i]=B_min
           print sprintf("hMIN1[%2d] = %f",i,hMIN1[i])
           hDELTA1[i]=hMAX1[i]-hMIN1[i]
           print sprintf("hDELTA1[%2d] = %f",i,hDELTA1[i])
           hMEANS1[i]=B_mean
           print sprintf("hMEANS1[%2d] = %f",i,hMEANS1[i])
           hSTDDEV1[i]=B_stddev
           print sprintf("hSTDDEV1[%2d] = %f",i,hSTDDEV1[i])
           hLOWQ1[i]=B_lo_quartile
           print sprintf("LOWQ1[%2d] = %f",i,hLOWQ1[i])
           hUPQ1[i]=B_up_quartile
           print sprintf("hUPQ1[%2d] = %f",i,hUPQ1[i])
           hMEDIAN1[i]=B_median
           print sprintf("hMEDIAN1[%2d] = %f",i,hMEDIAN1[i])

           stats hFILE every ::i-1::i-1:hNBBLOCK using 3 prefix "C"
           hMAX2[i]=C_max
           print sprintf("hMAX2[%2d] = %f",i,hMAX2[i])
           hMIN2[i]=C_min
           print sprintf("hMIN2[%2d] = %f",i,hMIN2[i])
           hDELTA2[i]=hMAX2[i]-hMIN2[i]
           print sprintf("hDELTA2[%2d] = %f",i,hDELTA2[i])
           hMEANS2[i]=C_mean
           print sprintf("hMEAN2[%2d] = %f",i,hMEANS2[i])
           hSTDDEV2[i]=C_stddev
           print sprintf("hSTDDEV2[%2d] = %f",i,hSTDDEV2[i])
           hLOWQ2[i]=C_lo_quartile
           print sprintf("hLOWQ2[%2d] = %f",i,hLOWQ2[i])
           hUPQ2[i]=C_up_quartile
           print sprintf("hUPQ2[%2d] = %f",i,hUPQ2[i])
           hMEDIAN2[i]=C_median
           print sprintf("hMEDIAN2[%2d] = %f",i,hMEDIAN2[i])

}

## GRAPH 2 :

# set size 1,0.5
# set origin 0.0,0.5
# # set size 0.5,1
# # set origin 0.5,0

# set title 'MEDfichier Bandwidth '.FILE.' ('.NBBLOCK.' runs)' noenhanced
filename=substr(FILE,1,strstrt(FILE,'_CPU')-1) 
set title 'MEDfichier 5.1 WR bwth '.filename.' ('.NBBLOCK.' runs) \n HDF5-1-12.2 h5perf ('.hNBBLOCK.' runs)' noenhanced
# set title 'MEDfichier 5.1 WR bwth '.filename.' ('.NBBLOCK.' runs)' noenhanced
set title offset 0,0 font ",12"
#set title offset 0,0
set key font ",10"
set xlabel 'Nb of Processus' font ",10"
set ylabel 'MBytes/s' font ",10"
set xlabel 'Nb of Processus'
set ylabel 'MBytes/s'
set grid y

set palette cubehelix
set style fill empty
set boxwidth 0.14 relative
xs=0.07   # half boxwidth
sp=0.04   # spacer
lg=4*2*xs+3*sp # cluster size
co1=0.155 # left  two candlestick reference color 
co2=0.355 # right two candlestick reference color
cs=0.055  # color step deviation from reference
#old:set errorbars 4.0
#set xrange[0.7:NCPUS+0.9]

unset colorbox
set xrange[0.5:NCPUS+0.5]
# TODO: GERER LES LABELS POUR DES LANCEMENTS SUR QLQ CPUS QUI NE SE SUIVENT PAS
#       GERER DES FICHIERS AVEC DES PARAMETRES DE LANCEMENTS IDENTIQUES MAIS DES CPUS DIFFERENTS
#        AVEC UN NB DE LANCEMENTS DIFFERENTS PAR CPU --> LE FICHIER AGGREGE EST FAUX
#set xtics scale 0 ()
#set for [i=1:NCPUS] xtics add ("".i i)

plot MEDIAN1 using ($1-3*xs-sp/2-sp):(LOWQ1[column(0)+1]):(MIN1[column(0)+1]):(MAX1[column(0)+1]):(UPQ1[column(0)+1]) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co1 ti "MED-NO-INTERLACE-MED-COMPACT", \
     MEDIAN1 using ($1-3*xs-sp/2-sp):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co1 notitle, \
     \
     MEDIAN2 using ($1-xs-sp/2):(LOWQ2[column(0)+1]):(MIN2[column(0)+1]):(MAX2[column(0)+1]):(UPQ2[column(0)+1]) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co1+cs ti "MED-NO-INTERLACE-MED-GLOBAL", \
     MEDIAN2 using ($1-xs-sp/2):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co1+cs notitle, \
     \
     MEDIAN3 using ($1+xs+sp/2):(LOWQ3[column(0)+1]):(MIN3[column(0)+1]):(MAX3[column(0)+1]):(UPQ3[column(0)+1]) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co2 ti "MED-FULL-INTERLACE-MED-COMPACT", \
     MEDIAN3 using ($1+xs+sp/2):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co2 notitle, \
     \
     MEDIAN4 using ($1+3*xs+sp/2+sp):(LOWQ4[column(0)+1]):(MIN4[column(0)+1]):(MAX4[column(0)+1]):(UPQ4[column(0)+1]) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co2+cs ti "MED-FULL-INTERLACE-MED-GLOBAL", \
     MEDIAN4 using ($1+3*xs+sp/2+sp):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co2+cs notitle, \
     \
     hMEDIAN1 using 1:2 with lp lt 3 lw 2 lc "red" ti "HDF-COLL",\
     hMEDIAN2 using 1:2 with lp lt 3 lw 2 lc "yellow" ti "HDF-INDE"


set terminal svg
svgfilename=substr(FILE,1,strstrt(FILE,'.all')-1).'.svg'
set output svgfilename
replot
