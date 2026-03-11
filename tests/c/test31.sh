cp test14.med test31.med
file=test31
./${file} test31.med > /dev/null 2>&1 && ${H5DUMP} ${file}.med > ${file}.dump  && ( \
sed -e 's/DATATYPE  H5T_STD_I32BE//g' -e 's/DATATYPE  H5T_STD_I32LE//g'	 \
    -e 's/DATATYPE  H5T_STD_I64BE//g' -e 's/DATATYPE  H5T_STD_I64LE//g'  \
    -e 's/DATATYPE  H5T_IEEE_F64BE//g' -e 's/DATATYPE  H5T_IEEE_F64LE//g'  \
	${file}.dump > ${file}.dump.tmp && \
sed -e 's/DATATYPE  H5T_STD_I32BE//g' -e 's/DATATYPE  H5T_STD_I32LE//g'	 \
    -e 's/DATATYPE  H5T_STD_I64BE//g' -e 's/DATATYPE  H5T_STD_I64LE//g'  \
    -e 's/DATATYPE  H5T_IEEE_F64BE//g' -e 's/DATATYPE  H5T_IEEE_F64LE//g'  \
	 ${SRCDIR}/dumps.ref/${file}.dump > ${file}.dump.ref && \
diff ${file}.dump.ref ${file}.dump.tmp && \
rm -f ${file}.dump.tmp && rm -f ${file}.dump.ref )

