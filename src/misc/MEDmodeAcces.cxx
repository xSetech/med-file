#include "MEDmodeAcces.hxx"

using namespace std;

MED_MODE_ACCES MedModeAcces ;

extern "C" valueType getModeAcces(keyType key) {

  map<keyType, valueType >::const_iterator it;

  it = MedModeAcces.find(key);
  
  if (it != MedModeAcces.end() ) return (*it).second;

  return MED_UNDEF_MODE_ACCES;
}

extern "C" med_err setModeAcces(keyType key,valueType v) {

//   map<keyType, valueType >::const_iterator it;

//   it = MedModeAcces.find(key);
  
//   if (it == MedModeAcces.end() ) 
//     MedModeAcces[key]=v;
//   else if ( (*it).second != v )
//     return -1;
  MedModeAcces[key]=v;
  return 0;
}
