#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = QUOTE(COMPONENT);
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "arc_core",
            "RHS_US_A2_AirImport",
            "rhsusf_c_fmtv",
            "rhsusf_c_hmmwv",
            "rhsusf_c_M1239",
            "rhsusf_c_m11xx",
            "rhsusf_c_melb",
            "rhsusf_c_mrzr",
            "rhsusf_c_stryker",
            "rhsusf_vehicles",
        };
        skipWhenMissingDependencies = 1;
        author = "YetheSamartaka";
        VERSION_CONFIG;
    };
};

#include "CfgVehicles.hpp"
