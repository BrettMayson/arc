#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = QUOTE(COMPONENT);
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "arc_core",
            "arc_signal",
            "ArmaFPV_Data",
        };
        skipWhenMissingDependencies = 1;
        author = "YetheSamartaka";
        VERSION_CONFIG;
    };
};

class Extended_InitPost_EventHandlers {
    class FPV_Retranslator {
        class ADDON {
            serverInit = QUOTE([ARR_2(_this select 0,true)] call EFUNC(signal,setRelay));
        };
    };
};

#include "CfgVehicles.hpp"
