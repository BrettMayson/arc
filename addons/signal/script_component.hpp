#define COMPONENT signal

#include "..\main\script_mod.hpp"
#include "..\main\script_macros.hpp"

// How much more obstruction loss higher frequencies suffer
#define FREQ_SCALE(f) (linearConversion [10, 20000, f, 0.5, 20, true])

// Obstruction (before frequency scaling) at which even the lowest frequency has no signal left
#define MAX_OBSTRUCTION 240

#define NOISE_FLOOR -100

// Auto adjust
#define AUTO_ADJUST_INTERVAL 1
// Below this SNR (dB) the link is considered unreliable, and only signal strength matters
#define AUTO_MIN_SNR 10
// SNR headroom (dB) required to switch to other settings, and to keep the current ones.
// The gap between them stops the settings flip flopping when the signal is near a boundary
#define AUTO_MARGIN_SWITCH 4
#define AUTO_MARGIN_KEEP 1.5
