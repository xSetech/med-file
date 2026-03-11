#Fichier à sourcer dans les scripts pour effectuer les comparaisons

getrandomvalue () {

#Avec l'option -N 4 randmax sur 32 bits
randmax=4294967296
maxvalue=$1

alea=$(od -v -A n -t u -N 4 /dev/urandom | awk '{print $1}')
tmp=$(echo "scale=5; ${maxvalue} * (${alea} / (${randmax} +1.0 ))" | bc )
echo $(echo "scale=0; ${tmp}/1 +1" | bc)
return 0

}
