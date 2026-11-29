#define COMPONENT signal

#include "..\main\script_mod.hpp"
#include "..\main\script_macros.hpp"
#include "\a3\ui_f\hpp\defineDIKCodes.inc"

// Receiver noise floor (dBm) before ambient noise and interference
#define NOISE_FLOOR -100
// Combined transmit and receive antenna and cable losses (dB)
#define ANTENNA_LOSS 6
// Minimum SNR (dB) to keep control of the UAV
#define LINK_MIN_SNR 0

// Channel search after the link is lost
#define SCAN_DWELL 0.75
#define SCAN_LOCK_MARGIN 3
#define SCAN_LOCK_HOLD 1

// Satellite links
#define SAT_FREQ 12000
#define SAT_BANDWIDTH 2

// Video, Shannon capacity with a practical modulation gap (linear, ~9 dB)
#define SNR_GAP 8

// Path tracing
#define PROFILE_STEP 25
#define PROFILE_MAX_SAMPLES 96
// lineIntersectsSurfaces is limited to 5km
#define RAY_SEGMENT 4000
#define MAX_DIFFRACTION 80
// Beyond a few buildings the signal arrives over rooftops instead of through them
#define BUILDING_LOSS_CAP 45

// Fading, correlation between 0.25s ticks
#define FADE_CORRELATION 0.8

// Refresh intervals (s)
#define NOISE_REFRESH 2
#define RELAY_REFRESH 1
#define RELAY_MAX 3
#define RELAY_RANGE 15000
#define INTERFERENCE_RANGE 12000

// Auto adjust
#define AUTO_ADJUST_INTERVAL 1
// Below this SNR (dB) the link is considered unreliable, and only signal strength matters
#define AUTO_MIN_SNR 6
// SNR headroom (dB) required to switch to other settings, and to keep the current ones.
// The gap between them stops the settings flip flopping when the signal is near a boundary
#define AUTO_MARGIN_SWITCH 4
#define AUTO_MARGIN_KEEP 1.5
