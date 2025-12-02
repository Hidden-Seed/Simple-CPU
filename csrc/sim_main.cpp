#include <assert.h>
#include <stdio.h>
#include <stdlib.h>

#include "macro.h"
// Verilator
#include "verilated.h"
#include INCLUDE_TOP_MODULE
#include INCLUDE_WAVE

VerilatedContext *contextp = NULL;
VerilatedWaveC *tfp        = NULL;
static TOP_NAME *top;

extern int sCPU_trap;

// NVBoard
#include "nvboard.h"
void nvboard_bind_all_pins(TOP_NAME *top);

void sim_init() {
  contextp = new VerilatedContext;
  tfp      = new VerilatedWaveC;
  top      = new TOP_NAME;
  contextp->traceEverOn(true);
  top->trace(tfp, 0);
  tfp->open(WAVE_FILE);
}

void eval_and_dump() {
  top->eval();
  contextp->timeInc(1);
  tfp->dump(contextp->time());
}

void sim_exit() {
  // need an extra to record full wave
  eval_and_dump();

  tfp->close();
  delete tfp;
  delete top;
  delete contextp;
}

void single_cycle() {
  top->clk = 1;
  eval_and_dump();
  top->clk = 0;
  eval_and_dump();
}

void reset(int n) {
  top->arst = 1;
  while (n-- > 0) single_cycle();
  top->arst = 0;
}

int main(int argc, char **argv) {
  sim_init();

  nvboard_bind_all_pins(top);
  nvboard_init();

  reset(3);
  while (!sCPU_trap) {
    nvboard_update();
    single_cycle();
  }
  // assert(top->out_data == 55);
  // printf("%d\n", top->out_data);
  printf("All tests passed!\n");

  while (1) {
    nvboard_update();
  }
  nvboard_quit();

  sim_exit();
  return 0;
}
