TOP_NAME = top

PROJ_HOME = $(shell pwd)
BUILD_DIR = $(PROJ_HOME)/build
OBJ_DIR = $(BUILD_DIR)/obj_dir
BIN = $(BUILD_DIR)/$(TOP_NAME)

VERILATOR = verilator
VERILATOR_CFLAGS += -MMD --build -cc -j 0 \
				-O3 --x-assign fast --x-initial fast --noassert

WAVE_DISPLAY = gtkwave
WAVE_TYPE ?= fst
WAVE_FILE  = $(BUILD_DIR)/V$(TOP_NAME).$(WAVE_TYPE)
VERILATOR_CFLAGS += --trace-$(WAVE_TYPE)
DEFINES += -DTOP_NAME="V$(TOP_NAME)" -DWAVE_TYPE="$(WAVE_TYPE)"

NXDC_FILES = $(abspath constr/$(TOP_NAME).nxdc)

$(shell mkdir -p $(BUILD_DIR))

# project source
# Include all filelist.mk to merge file lists
FILELIST_MK = $(shell find -L . -name "filelist.mk")
include $(FILELIST_MK)
VSRC += $(VSRC_C) $(VSRC_D)

# constraint file
SRC_AUTO_BIND = $(abspath $(BUILD_DIR)/auto_bind.cpp)
$(SRC_AUTO_BIND): $(NXDC_FILES)
	python3 $(NVBOARD_HOME)/scripts/auto_pin_bind.py $^ $@
CSRC += $(SRC_AUTO_BIND)

# rules for NVBoard
include $(NVBOARD_HOME)/scripts/nvboard.mk

# rules for verilator
INCFLAGS = $(addprefix -I, $(INC_PATH))
CXXFLAGS += $(INCFLAGS) $(DEFINES)

$(BIN): $(VSRC) $(CSRC) $(NVBOARD_ARCHIVE)
	@rm -rf $(OBJ_DIR)
	@$(VERILATOR) $(VERILATOR_CFLAGS) \
		--top-module $(TOP_NAME) $^   \
		$(addprefix -CFLAGS , $(CXXFLAGS)) $(addprefix -LDFLAGS , $(LDFLAGS)) \
		--Mdir $(OBJ_DIR) --exe -o $(abspath $(BIN))

sim: $(BIN)
	@$^

wave: sim
	@$(WAVE_DISPLAY) $(WAVE_FILE)

clean:
	-rm -rf $(BUILD_DIR)

include sta.mk

clean-all: clean clean-sta

.PHONY: sim wave clean clean-all
