#include <macro.h>
// dpic
#include "svdpi.h"
#include INCLUDE_DPIC

int sCPU_trap = 0;

void set_trap(){
  sCPU_trap = 1;
}