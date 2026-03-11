include $(top_srcdir)/config/automake.common

SUFFIXES = .med .dump

.med.dump:
	@H5DUMP@ $< > $@

check-local: \
./UsesCase_MEDmesh_1.dump \
./UsesCase_MEDmesh_4.dump

CLEANFILES = \
./UsesCase_MEDmesh_1.dump \
./UsesCase_MEDmesh_4.dump

EXTRA_DIST = \
./UsesCase_MEDmesh_1.med \
./UsesCase_MEDmesh_4.med
