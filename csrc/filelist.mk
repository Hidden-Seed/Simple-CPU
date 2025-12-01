INC_PATH += $(abspath csrc/include)
CSRC := $(abspath $(wildcard csrc/*.c))  \
        $(abspath $(wildcard csrc/*.cc)) \
		$(abspath $(wildcard csrc/*.cpp))
