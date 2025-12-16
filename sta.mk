O      := $(PROJ_HOME)/result
DESIGN := sCPU
MAKE   := make

sta: $(VSRC_C)
	@$(MAKE) -C $(YOSYS_STA_HOME) sta\
		O=$(O) DESIGN=$(DESIGN) RTL_FILES="$^"

clean-sta:
	@$(MAKE) -C $(YOSYS_STA_HOME) O=$(O) clean

.PHONY: clean-sta
