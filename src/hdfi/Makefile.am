include $(top_srcdir)/config/automake.common

DEFAULT_INCLUDES = -I. -I$(srcdir)

noinst_LTLIBRARIES = libhdfi.la

libhdfi_la_SOURCES   = \
_MEDfilterEntityFullGlobalNoCr.c \
_MEDfilterEntityFullCompactNoCr.c \
_MEDfilterEntityNoGlobalNoCr.c \
_MEDfilterEntityNoCompactNoCr.c \
_MEDfilterEntityFullCompactFullCr.c \
_MEDfilterEntityFullGlobalFullCr.c \
_MEDfilterEntityNoCompactFullCr.c \
_MEDfilterEntityNoGlobalFullCr.c \
_MEDselectAllEntitiesFullNo.c \
_MEDselectAllEntitiesNoNo.c \
_MEDselectAllEntitiesFullFull.c \
_MEDselectAllEntitiesNoFull.c \
_MEDfilterBlockOfEntityFullGlobalNoCr.c \
_MEDfilterBlockOfEntityNoGlobalNoCr.c \
_MEDfilterBlockOfEntityFullCompactNoCr.c \
_MEDfilterBlockOfEntityNoCompactNoCr.c \
_MEDfilterBlockOfEntityFullCompactFullCr.c \
_MEDfilterBlockOfEntityFullGlobalFullCr.c \
_MEDfilterBlockOfEntityNoCompactFullCr.c \
_MEDfilterBlockOfEntityNoGlobalFullCr.c \
_MEDdatasetWr.c \
_MEDdatasetRd.c \
_MEDdatasetRd51.c \
_MEDdatasetWr51.c \
_MEDdatasetWr30.c \
_MEDdatasetRd30.c \
_MEDfileOpen.c \
_MEDfileOpenForImport.c \
_MEDfileName.c \
_MEDmemFileOpen.c \
_MEDfileCreate.c \
_MEDnObjects.c \
__MEDobjectGetName.c \
_MEDobjectCrOrderGetName.c \
_MEDobjectGetName.c \
_MEDcopyName.c \
_MEDvisit.c \
_MEDlinkObjs.c \
_MEDgetComputationStepName.c \
_MEDdatagroupCrOrderCr.c \
_MEDdatagroupOpen.c \
_MEDsoftlinkDel.c \
_MEDisasoftlink.c \
_MEDgetDatasetChgt.c \
_MEDdatasetExistByMedtype.c \
_MEDattributeStringRdByName.c \
_MEDattributeNumRdByName.c \
_MEDattributeStringWrByName.c \
_MEDattributeStringWr.c \
_MEDattributeNumWrByName.c \
_MEDattributeNumWr.c \
_MEDcheckAttributeStringInit.c \
_MEDcheckAttributeStringFin.c \
_MEDcheckAttributeStringFunc.c \
_MEDchecknSublinkFunc.c \
_MEDiterate.c \
_MEDobjectGetRank.c \
_MEDdatagroupExist.c \
_MEDdatasetExist.c \
_MEDattributeExist.c


if WITHPMED
libhdfi_la_SOURCES += \
_MEDparFileOpen.c \
_MEDparFileCreate.c
endif

libhdfi_la_SOURCES   += \
MEDattrFermer.c \
MEDattrNumLire.c \
MEDattrOuvrir.c \
MEDattrStringLire.c \
MEDdatagroupCreer.c \
MEDdatagroupFermer.c \
MEDdatagroupOuvrir.c \
MEDdatagroupLienSupprimer.c \
MEDdatagroupLienCreer.c \
MEDdatasetFermer.c \
MEDdatasetOuvrir.c \
MEDfichierFermer.c \
MEDfichierNo.c \
MEDmodeErreurVerrouiller.c \
MEDfichierMonter.c \
MEDfichierDemonter.c \
MEDobjetsOuverts.c

EXTRA_DIST = CMakeLists.txt

