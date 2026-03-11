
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

array MIN2[NCPUS]
array MAX2[NCPUS]
array DELTA2[NCPUS]
array MEANS2[NCPUS]
array STDDEV2[NCPUS]

array MIN3[NCPUS]
array MAX3[NCPUS]
array DELTA3[NCPUS]
array MEANS3[NCPUS]
array STDDEV3[NCPUS]

array MIN4[NCPUS]
array MAX4[NCPUS]
array DELTA4[NCPUS]
array MEANS4[NCPUS]
array STDDEV4[NCPUS]



do for [i=1:NCPUS] {
	   stats FILE every ::i-1::i-1:NBBLOCK using 2 prefix "B"
	   MAX1[i]=B_max
	   print sprintf("MAX1[%2d] = %f",i,MAX1[i])
	   MIN1[i]=B_min
	   print sprintf("MIN1[%2d] = %f",i,MIN1[i])
	   DELTA1[i]=MAX1[i]-MIN1[i]
	   print sprintf("DELTA1[%2d] = %f",i,DELTA1[i])
	   MEANS1[i]=B_mean
	   print sprintf("MEANS1[%2d] = %f",i,MEANS1[i])
	   STDDEV1[i]=B_stddev
	   print sprintf("STDDEV1[%2d] = %f",i,STDDEV1[i])

	   stats FILE every ::i-1::i-1:NBBLOCK using 3 prefix "C"
	   MAX2[i]=C_max
	   print sprintf("MAX2[%2d] = %f",i,MAX2[i])
	   MIN2[i]=C_min
	   print sprintf("MIN2[%2d] = %f",i,MIN2[i])
	   DELTA2[i]=MAX2[i]-MIN2[i]
	   print sprintf("DELTA2[%2d] = %f",i,DELTA2[i])
	   MEANS2[i]=C_mean
	   print sprintf("MEAN2[%2d] = %f",i,MEANS2[i])
	   STDDEV2[i]=C_stddev
	   print sprintf("STDDEV2[%2d] = %f",i,STDDEV2[i])

	   stats FILE every ::i-1::i-1:NBBLOCK using 4 prefix "D"
	   MAX3[i]=D_max
	   print sprintf("MAX3[%2d] = %f",i,MAX3[i])
	   MIN3[i]=D_min
	   print sprintf("MIN3[%2d] = %f",i,MIN3[i])
	   DELTA3[i]=MAX3[i]-MIN3[i]
	   print sprintf("DELTA3[%2d] = %f",i,DELTA3[i])
	   MEANS3[i]=D_mean
	   print sprintf("MEAN3[%2d] = %f",i,MEANS3[i])
	   STDDEV3[i]=D_stddev
	   print sprintf("STDDEV3[%2d] = %f",i,STDDEV3[i])

	   stats FILE every ::i-1::i-1:NBBLOCK using 5 prefix "E"
	   MAX4[i]=E_max
	   print sprintf("MAX4[%2d] = %f",i,MAX4[i])
	   MIN4[i]=E_min
	   print sprintf("MIN4[%2d] = %f",i,MIN4[i])
	   DELTA4[i]=MAX4[i]-MIN4[i]
	   print sprintf("DELTA4[%2d] = %f",i,DELTA4[i])
	   MEANS4[i]=E_mean
	   print sprintf("MEAN4[%2d] = %f",i,MEANS4[i])
	   STDDEV4[i]=E_stddev
	   print sprintf("STDDEV4[%2d] = %f",i,STDDEV4[i])
}

#set style data linespoints
set title 'MEDfichier Bandwidth '.'NENT-1000000 NVAL-001 NCST-001 NBL-001'.'('.NBBLOCK.' runs)'
set xlabel 'Nb of Processus'
set ylabel 'MBytes/s'
#set key font ",10"
#set xrange [1:8]

# set xrange[0.9:NCPUS+0.1]
# plot MEANS using (column(0)+1):2:(DELTA[$1]) t FILE with yerrorlines

set boxwidth 0.9 relative
set style data histograms
# set style histogram cluster
# set style fill solid 1.0 border lt -1
#plot for [COL=2:4:2] 'file.dat' using CO
set errorbars fullwidth
set style fill solid 1 border lt -1
set style histogram errorbars gap 2 lw 2
#plot for [i=1:4] MEANSi using 2:(STDDEVi[column(0)+1]):xtic(1) ti i
plot MEANS1 using 2:(STDDEV1[column(0)+1]):xtic(1) ti "MED-NO-INTERLACE-MED-COMPACT", MEANS2 using 2:(STDDEV2[column(0)+1]):xtic(1) ti "MED-NO-INTERLACE-MED-GLOBAL", MEANS3 using 2:(STDDEV3[column(0)+1]):xtic(1) ti "MED-FULL-INTERLACE-MED-COMPACT", MEANS4 using 2:(STDDEV4[column(0)+1]):xtic(1) ti "MED-FULL-INTERLACE-MED-GLOBAL"



set terminal svg
svgfilename=substr(FILE,1,strstrt(FILE,'.all')-1).'.svg'
set output svgfilename
replot

