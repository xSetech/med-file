#include "MEDversionedApi.hxx"
#include <med_utils.h>
#include <iostream>

extern "C" {
#include "med_versioned.h"
}

using namespace std;

#define STR(chaine) # chaine
#define XSTR(chaine) STR(chaine)

static MED_VERSIONED_API & addFortranSymbol(MED_VERSIONED_API& table) {
  
  map<keyType,MedFuncType > &
    _table  = dynamic_cast< map<keyType, 
    MedFuncType > & > ( table ) ;
  
//Ds l'interface C/F les noms de functions résultent
//d'une macro F77_FUNC
//    table[ XSTR(nedffamc231) ]          = nedffamc231 ;
//    table[ XSTR(nedffamc232) ]          = nedffamc232 ;
  SSCRUTE("coucou");
  _table[ "nedffamc231" ]              = nedffamc231 ;
  _table[ "nedffamc232" ]              = nedffamc232 ;
  _table[ "nedffamc233" ]              = nedffamc232 ;
  return table;
}

MED_VERSIONED_API & MedVersionedApiF=addFortranSymbol(MED_VERSIONED_API::Instance());
