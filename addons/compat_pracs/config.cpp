#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = QUOTE(COMPONENT);
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "arc_core",
            "PRACS_Drones",
        };
        skipWhenMissingDependencies = 1;
        author = "YetheSamartaka";
        VERSION_CONFIG;
    };
};

#include "CfgVehicles.hpp"
