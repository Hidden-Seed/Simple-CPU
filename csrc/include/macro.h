// macro stringizing
#define str_temp(x) #x
#define str(x) str_temp(x)

// macro concatenation
#define concat_temp(x, y) x##y
#define concat(x, y) concat_temp(x, y)
#define concat3(x, y, z) concat(concat(x, y), z)
#define concat4(x, y, z, w) concat3(concat(x, y), z, w)
#define concat5(x, y, z, v, w) concat4(concat(x, y), z, v, w)

// file including
#define INCLUDE_TOP_MODULE str(TOP_NAME.h)
#define INCLUDE_WAVE str(concat3(verilated_, WAVE_TYPE, _c.h))
#define INCLUDE_DPIC str(concat(TOP_NAME, __Dpi.h))

// wave tracing
#if defined(WAVE_TYPE) && WAVE_TYPE == fst
#define VerilatedWaveC concat3(Verilated, Fst, C)
#elif defined(WAVE_TYPE) && WAVE_TYPE == vcd
#define VerilatedWaveC concat3(Verilated, Vcd, C)
#endif
#define WAVE_FILE "build/" str(TOP_NAME.WAVE_TYPE)
