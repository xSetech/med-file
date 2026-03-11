include $(top_srcdir)/config/automake.common

SUFFIXES = .med .dump

.med.dump:
	@H5DUMP@ $< > $@

check-local: \
./Unittest_MEDfile_1.dump

CLEANFILES = \
./Unittest_MEDfile_1.dump

EXTRA_DIST = \
./Unittest_MEDfile_1.med