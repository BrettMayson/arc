class CfgVehicles {
    class Helicopter_Base_F;

    // ArmaFPV Crocus AT/AP/TI single-use FPV kamikaze drones
    // ArmaFPV spawns its own AT/AP warhead on destruction via fn_fpv_onDestroy.sqf
    class drone_base_F: Helicopter_Base_F {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 200, 400, 800, 1200, 1800, 2500 };
        AVAR(defaultPower) = 800;
        AVAR(freq)[] = { 433, 915, 1200, 2400, 5800 };
        AVAR(defaultFreq) = 915;
        AVAR(noBattery) = 1;
        AVAR(singleUse) = 1;
        AVAR(attack) = "kamikaze";
        AVAR(swarm) = 1;
    };
};
