#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = QUOTE(COMPONENT);
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "arc_core",
            "arc_isr",
            "USAF_MQ9",
            "USAF_RQ4A",
        };
        skipWhenMissingDependencies = 1;
        author = "YetheSamartaka";
        VERSION_CONFIG;
    };
};

#include "CfgVehicles.hpp"
#include "RscInGameUI.hpp"
