#ifndef MED_MODE_ACCES_HXX
#define MED_MODE_ACCES_HXX

extern "C" {
#include <med.h>
}

#include <map>

typedef unsigned long   keyType;
typedef med_mode_acces  valueType;

class MED_MODE_ACCES : public std::map< keyType, valueType > 
{
// public :
//   MED_MODE_ACCES();
//   valueType operator[](keyType );

};


extern MED_MODE_ACCES MedModeAcces ;

extern "C" valueType getModeAcces(keyType);
extern "C" med_err   setModeAcces(keyType,valueType);

#endif
