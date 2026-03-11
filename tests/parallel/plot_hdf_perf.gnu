#set terminal qt 0 font "Sans,9"

#hFILE="NENT-1000000_NVAL-001_NCST-001_NBL-001_CPU-all_@_all.hdat.all"
hFILE=ARG1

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

# set title 'HDF Bandwidth '.hFILE.' ('.hNBBLOCK.' runs)' noenhanced
filename=substr(hFILE,1,strstrt(hFILE,'_CPU')-1) 
set title 'HDF1.12.2 WR bwth '.filename.' ('.hNBBLOCK.' runs)' noenhanced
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
co1=0.155 # left  two candlestick reference color 
co2=0.355 # right two candlestick reference color
cs=0.055  # color step deviation from reference
#old:set errorbars 4.0
#set xrange[0.7:hNCPUS+0.9]

unset colorbox
set xrange[0.5:hNCPUS+0.5]
# set xtics scale 0 ()
# set for [i=1:NCPUS] xtics add ("".i i)

plot hMEDIAN1 using ($1-xs-sp/2):(hLOWQ1[column(0)+1]):(hMIN1[column(0)+1]):(hMAX1[column(0)+1]):(hUPQ1[column(0)+1]) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co1 ti "HDF-COLL", \
     hMEDIAN1 using ($1-xs-sp/2):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co1 notitle, \
     \
     hMEDIAN2 using ($1+xs+sp/2):(hLOWQ2[column(0)+1]):(hMIN2[column(0)+1]):(hMAX2[column(0)+1]):(hUPQ2[column(0)+1]) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co1+cs ti "HDF-INDE", \
     hMEDIAN2 using ($1+xs+sp/2):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co1+cs notitle, \
     \
     hMEDIAN1 using 1:2 with lp lt 3 lw 2 lc "red" ti "HDF-COLL",\
     hMEDIAN2 using 1:2 with lp lt 3 lw 2 lc "yellow" ti "HDF-INDE"

set terminal svg
svgfilename=substr(hFILE,1,strstrt(hFILE,'.all')-1).'.svg'
set output svgfilename
replot
