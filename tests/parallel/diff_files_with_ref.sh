#Fichier à sourcer dans les scripts pour effectuer les comparaisons

diff_files_with_ref () {
    
  local diff_opt="$1"
  local file_ref="$2"
  local file_list="$3"
  local output="$4"

# echo " ---------------- " 
# echo " ---> " ${diff_opt}
# echo " ---> " ${file_ref}
# echo " ---> " ${file_list}
# echo " ---> " ${output}
# echo " ---------------- " 
  
  for j in ${file_list} 
  do
      echo "Comparing ${file_ref} and ${j}" >> ${output}
      diff ${diff_opt} ${file_ref} ${j} || myabort "file ${j} differ from ${file_ref}."
  done
  return 0
}
