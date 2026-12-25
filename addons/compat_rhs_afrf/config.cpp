#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = QUOTE(COMPONENT);
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "arc_core",
            "arc_compat_vanilla",
            "rhs_c_a2port_air",
            "rhs_c_a2port_car",
            "rhs_c_bmd",
            "rhs_c_bmp",
            "rhs_c_trucks",
        };
        skipWhenMissingDependencies = 1;
        author = "YetheSamartaka";
        VERSION_CONFIG;
    };
};

#include "CfgVehicles.hpp"
