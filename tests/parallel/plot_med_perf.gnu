
#FILE="NENT-1000000_NVAL-001_NCST-001_NBL-001_CPU-all_@_all.dat.all"
FILE=ARG1

stats FILE using 1 prefix "A"
# -1 A cause de la dernière ligne blanche
NBBLOCK=A_blocks-1
NCPUS=A_records/(A_blocks-1)
array MIN1[NCPUS]
array MAX1[NCPUS]
array DELTA1[NCPUS]
array MEANS1[NCPUS]
array STDDEV1[NCPUS]
# STATS_lo_quartile value of the lower (1st) quartile boundar
# STATS_median median value
# STATS_up_quartile value of the upper (3rd) quartile boundary
array LOWQ1[NCPUS]
array MEDIAN1[NCPUS]
array UPQ1[NCPUS]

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

# # !!! Only string constants may be expanded using this mechanism (@...), not
# # string-valued expressions.
# do for [i=1:NCPUS] {
# do for [j=1:4] {
#            stats FILE every ::i-1::i-1:NBBLOCK using 2 prefix "B"
#            MAXJI="MAX".j."[i]"
#            @MAXJI=B_max
#            print sprintf("MAX".j."[%2d] = %f",i,@MAXJI)

#            MINJI="MIN".j."[i]"
#            @MINJI=B_min
#            print sprintf("MIN".j."[%2d] = %f",i,@MINJI)

#            DELTAJI="DELTA".j."[i]"
#            @DELTAJI= @MAXJI - @MINJI
#            print sprintf("DELTA".j."[%2d] = %f",i,@DELTAJI)
	   
#            MEANSJI="MEANS".j."[i]"
#            @MEANSJI= B_mean
#            print sprintf("MEANS".j."[%2d] = %f",i, @MEANSJI )

#            LOWQJI="LOWQ".j."[i]"
#            @LOWQJI = B_lo_quartile
#            print sprintf("LOWQ".j."[%2d] = %f",i, @LOWQJI )

#            UPQJI="UPQ".j."[i]"
#            @UPQJI= B_up_quartile
#            print sprintf("UPQ".j."[%2d] = %f",i, @UPQJI )

#            MEDIANJI="MEDIAN".j."[i]"
#            @MEDIANJI= B_median
#            print sprintf("MEDIAN".j."[%2d] = %f",i, @MEDIANJI )

#            STDDEVJI="STDDEV".j."[i]"
#            @STDDEVJI= B_mean
#            print sprintf("STDDEV".j."[%2d] = %f",i, @STDDEVJI )
# }
# }


# do for [i=1:NCPUS] {
#            stats FILE every ::i-1::i-1:NBBLOCK using 2 prefix "B"
#            MAX1[i]=B_max
#            print sprintf("MAX1[%2d] = %f",i,MAX1[i])
#            MIN1[i]=B_min
#            print sprintf("MIN1[%2d] = %f",i,MIN1[i])
#            DELTA1[i]=MAX1[i]-MIN1[i]
#            print sprintf("DELTA1[%2d] = %f",i,DELTA1[i])
#            MEANS1[i]=B_mean
#            print sprintf("MEANS1[%2d] = %f",i,MEANS1[i])
#            STDDEV1[i]=B_stddev
#            print sprintf("STDDEV1[%2d] = %f",i,STDDEV1[i])
#            LOWQ1[i]=B_lo_quartile
#            print sprintf("LOWQ1[%2d] = %f",i,LOWQ1[i])
#            UPQ1[i]=B_up_quartile
#            print sprintf("UPQ1[%2d] = %f",i,UPQ1[i])
#            MEDIAN1[i]=B_median
#            print sprintf("MEDIAN1[%2d] = %f",i,MEDIAN1[i])

#            stats FILE every ::i-1::i-1:NBBLOCK using 3 prefix "C"
#            MAX2[i]=C_max
#            print sprintf("MAX2[%2d] = %f",i,MAX2[i])
#            MIN2[i]=C_min
#            print sprintf("MIN2[%2d] = %f",i,MIN2[i])
#            DELTA2[i]=MAX2[i]-MIN2[i]
#            print sprintf("DELTA2[%2d] = %f",i,DELTA2[i])
#            MEANS2[i]=C_mean
#            print sprintf("MEAN2[%2d] = %f",i,MEANS2[i])
#            STDDEV2[i]=C_stddev
#            print sprintf("STDDEV2[%2d] = %f",i,STDDEV2[i])
#            LOWQ2[i]=C_lo_quartile
#            print sprintf("LOWQ2[%2d] = %f",i,LOWQ2[i])
#            UPQ2[i]=C_up_quartile
#            print sprintf("UPQ2[%2d] = %f",i,UPQ2[i])
#            MEDIAN2[i]=C_median
#            print sprintf("MEDIAN2[%2d] = %f",i,MEDIAN2[i])

#            stats FILE every ::i-1::i-1:NBBLOCK using 4 prefix "D"
#            MAX3[i]=D_max
#            print sprintf("MAX3[%2d] = %f",i,MAX3[i])
#            MIN3[i]=D_min
#            print sprintf("MIN3[%2d] = %f",i,MIN3[i])
#            DELTA3[i]=MAX3[i]-MIN3[i]
#            print sprintf("DELTA3[%2d] = %f",i,DELTA3[i])
#            MEANS3[i]=D_mean
#            print sprintf("MEAN3[%2d] = %f",i,MEANS3[i])
#            STDDEV3[i]=D_stddev
#            print sprintf("STDDEV3[%2d] = %f",i,STDDEV3[i])
#            LOWQ3[i]=D_lo_quartile
#            print sprintf("LOWQ3[%2d] = %f",i,LOWQ3[i])
#            UPQ3[i]=D_up_quartile
#            print sprintf("UPQ3[%2d] = %f",i,UPQ3[i])
#            MEDIAN3[i]=D_median
#            print sprintf("MEDIAN3[%2d] = %f",i,MEDIAN3[i])

#            stats FILE every ::i-1::i-1:NBBLOCK using 5 prefix "E"
#            MAX4[i]=E_max
#            print sprintf("MAX4[%2d] = %f",i,MAX4[i])
#            MIN4[i]=E_min
#            print sprintf("MIN4[%2d] = %f",i,MIN4[i])
#            DELTA4[i]=MAX4[i]-MIN4[i]
#            print sprintf("DELTA4[%2d] = %f",i,DELTA4[i])
#            MEANS4[i]=E_mean
#            print sprintf("MEAN4[%2d] = %f",i,MEANS4[i])
#            STDDEV4[i]=E_stddev
#            print sprintf("STDDEV4[%2d] = %f",i,STDDEV4[i])
#            LOWQ4[i]=E_lo_quartile
#            print sprintf("LOWQ4[%2d] = %f",i,LOWQ4[i])
#            UPQ4[i]=E_up_quartile
#            print sprintf("UPQ4[%2d] = %f",i,UPQ4[i])
#            MEDIAN4[i]=E_median
#            print sprintf("MEDIAN4[%2d] = %f",i,MEDIAN4[i])
# }


## GRAPH 2 :

# set size 1,0.5
# set origin 0.0,0.5
# # set size 0.5,1
# # set origin 0.5,0

# set title 'MEDfichier Bandwidth '.FILE.' ('.NBBLOCK.' runs)' noenhanced
filename=substr(FILE,1,strstrt(FILE,'_CPU')-1) 
set title 'MEDfichier 5.1 WR bwth '.filename.' ('.NBBLOCK.' runs)' noenhanced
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
#set xrange[0.7:NCPUS+0.9]

unset colorbox
set xrange[0.5:NCPUS+0.5]
# set xtics scale 0 ()
# set for [i=1:NCPUS] xtics add ("".i i)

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
     MEDIAN4 using ($1+3*xs+sp/2+sp):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co2+cs notitle

# plot MEDIAN1 using ($1-3*xs-sp/2-sp):(LOWQ1[column(0)+1]):(MIN1[column(0)+1]):(MAX1[column(0)+1]):(UPQ1[column(0)+1]) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co1 ti "MED-NO-INTERLACE-MED-COMPACT", \
#      MEDIAN1 using ($1-3*xs-sp/2-sp):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co1 notitle, \
#      \
#      MEDIAN2 using ($1-xs-sp/2):(LOWQ2[column(0)+1]):(MIN2[column(0)+1]):(MAX2[column(0)+1]):(UPQ2[column(0)+1]) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co1+cs ti "MED-NO-INTERLACE-MED-GLOBAL", \
#      MEDIAN2 using ($1-xs-sp/2):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co1+cs notitle, \
#      \
#      MEDIAN3 using ($1+xs+sp/2):(LOWQ3[column(0)+1]):(MIN3[column(0)+1]):(MAX3[column(0)+1]):(UPQ3[column(0)+1]) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co2 ti "MED-FULL-INTERLACE-MED-COMPACT", \
#      MEDIAN3 using ($1+xs+sp/2):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co2 notitle, \
#      \
#      MEDIAN4 using ($1+3*xs+sp/2+sp):(LOWQ4[column(0)+1]):(MIN4[column(0)+1]):(MAX4[column(0)+1]):(UPQ4[column(0)+1]) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co2+cs ti "MED-FULL-INTERLACE-MED-GLOBAL", \
#      MEDIAN4 using ($1+3*xs+sp/2+sp):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co2+cs notitle


# plot for [i=1:4] value('MEDIAN'.i) using ($1-3*xs-sp/2-sp):(value('LOWQ'.i.'[column(0)+1]')):(value('MIN'.i.'[column(0)+1]')):(value('MAX'.i.'[column(0)+1]')):(value('UPQ1'.i.'[column(0)+1]')) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co1 ti "MED-NO-INTERLACE-MED-COMPACT"


# plot for [i=1:4] 'MEDIAN'.i using ($1):('LOWQ'.i[column(0)+1]):('MIN'.i[column(0)+1]):('MAX'.i[column(0)+1]):('UPQ'.i[column(0)+1]) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc palette frac co1 ti "MED-NO-INTERLACE-MED-COMPACT", \
#      'MEDIAN'.i using ($1):2:2:2:2 with candlesticks lt 3 lw 1 lc palette frac co1 notitle
     

# plot MEDIAN1 using ($1):(LOWQ1[column(0)+1]):(MIN1[column(0)+1]):(MAX1[column(0)+1]):(UPQ1[column(0)+1]):xtic(1) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc "slateblue1" ti "MED-NO-INTERLACE-MED-COMPACT", \
#      MEDIAN1 using ($1):2:2:2:2:xtic(1) with candlesticks lt 3 lw 1 lc "slateblue1" notitle, \
#      \
#      MEDIAN2 using ($1+xs):(LOWQ2[column(0)+1]):(MIN2[column(0)+1]):(MAX2[column(0)+1]):(UPQ2[column(0)+1]):xtic(1) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc "skyblue" ti "MED-NO-INTERLACE-MED-GLOBAL", \
#      MEDIAN2 using ($1+xs):2:2:2:2:xtic(1) with candlesticks lt 3 lw 1 lc "skyblue" notitle, \
#      \
#      MEDIAN3 using ($1+2*xs):(LOWQ3[column(0)+1]):(MIN3[column(0)+1]):(MAX3[column(0)+1]):(UPQ3[column(0)+1]):xtic(1) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc "web-green" ti "MED-FULL-INTERLACE-MED-COMPACT", \
#      MEDIAN3 using ($1+2*xs):2:2:2:2:xtic(1) with candlesticks lt 3 lw 1 lc "web-green" notitle, \
#      \
#      MEDIAN4 using ($1+3*xs):(LOWQ4[column(0)+1]):(MIN4[column(0)+1]):(MAX4[column(0)+1]):(UPQ4[column(0)+1]):xtic(1) with candlesticks  whiskerbars 0.5 lt 3 lw 2 lc "spring-green" ti "MED-FULL-INTERLACE-MED-GLOBAL", \
#      MEDIAN4 using ($1+3*xs):2:2:2:2:xtic(1) with candlesticks lt 3 lw 1 lc "spring-green" notitle


#plot for [i=1:A_blocks-1] FILE index i-1 using 1:2:(MAX[i]-MIN[i]) t FILE with yerrorlines
#plot for [i=0:5] "NENT-004_NVAL-006_NCST-005_NBL-005_CPU-all_@_MED_FULL_INTERLACE_MED_COMPACT_STMODE.dat.".i using 1:2 with lines
