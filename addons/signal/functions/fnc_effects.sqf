#include "..\script_component.hpp"

// Screen effects for the link quality: static as the signal weakens, dropped frames when it's marginal,
// and a black screen as soon as the link is lost, before control is released, shown at once without fading in

params ["_signal", "_snr", "_lost", ["_status", ""]];

#define CC_NORMAL [1, 1, 0, [0, 0, 0, 0], [1, 1, 1, 1], [0.299, 0.587, 0.114, 0]]
#define CC_DROPOUT [0.08, 1, 0, [0, 0, 0, 0], [1, 1, 1, 0], [0.299, 0.587, 0.114, 0]]
#define CC_LOST [0.35, 1.2, 0, [0, 0, 0, 0], [1, 1, 1, 0], [0.299, 0.587, 0.114, 0]]

if (_lost) then {
    GVAR(ppGrain) ppEffectAdjust [1, 1, 2.5, 0, 0, true];
    GVAR(ppColor) ppEffectAdjust CC_LOST;
    if (!GVAR(lostShown) || {GVAR(lostStatus) != _status}) then {
        QGVAR(lost) cutText [format [
            "<t size='2' color='#ff4040' font='EtelkaMonospacePro'>%1</t><br/><t size='1' color='#c0c0c0' font='EtelkaMonospacePro'>%2</t><br/><br/><t size='0.8' color='#808080' font='EtelkaMonospacePro'>%3</t>",
            LLSTRING(NoSignal), _status, LLSTRING(EscDisconnect)
        ], "BLACK FADED", 0, true, true];
        GVAR(lostShown) = true;
        GVAR(lostStatus) = _status;
    };
} else {
    if (GVAR(lostShown)) then {
        QGVAR(lost) cutText ["", "PLAIN", 0];
        GVAR(lostShown) = false;
    };
    GVAR(ppGrain) ppEffectAdjust [linearConversion [0.6, 0.1, _signal, 0, 0.7, true], 1, 1.5, 0, 0, true];
    private _dropout = _snr < 4 && {random 1 < linearConversion [4, 0, _snr, 0.05, 0.4, true]};
    GVAR(ppColor) ppEffectAdjust ([CC_NORMAL, CC_DROPOUT] select _dropout);
};

GVAR(ppGrain) ppEffectCommit 0;
GVAR(ppColor) ppEffectCommit 0;
GVAR(ppGrain) ppEffectEnable true;
GVAR(ppColor) ppEffectEnable true;
