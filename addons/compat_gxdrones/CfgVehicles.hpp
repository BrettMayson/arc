class CfgVehicles {
    class Helicopter_Base_F;
    class GX_BLACKHORNET_UAV_BASE: Helicopter_Base_F {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 100, 200, 300, 400, 600, 800, 1200, 1800 };
        AVAR(defaultPower) = 100;
        AVAR(freq)[] = { 433, 915, 1200, 2400, 5800 };
        AVAR(defaultFreq) = 1200;
        AVAR(isr) = QEFUNC(isr,vanilla);
    };
    class GX_DRONE40_UAV_BASE: Helicopter_Base_F {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 100, 200, 300 };
        AVAR(defaultPower) = 100;
        AVAR(freq)[] = { 2400, 5800 };
        AVAR(defaultFreq) = 2400;
        // Single use, sent at targets one at a time from the swarm menu
        AVAR(swarm) = 1;
    };
    // The HE payload goes off when the drone is destroyed, as an air burst 1.5m above the target
    class GX_DRONE40_UAV_HE_BASE: GX_DRONE40_UAV_BASE {
        AVAR(attack) = "kamikaze";
        AVAR(burstHeight) = 1.5;
    };
    // Smoke is dropped from above
    class GX_DRONE40_UAV_SMOKE_BASE: GX_DRONE40_UAV_BASE {
        AVAR(attack) = "drop";
        AVAR(attackRelease) = "[_this, 'Drop', ''] spawn GX_fnc_drone_payload";
    };
    class GX_MQ8B_UAV_BASE: Helicopter_Base_F {
        AVAR(mode) = "SAT";
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
    };
    // The Needle UAV is a small, single-use drone with a kamikaze attack
    class GX_NEEDLE_UAV_BASE: Helicopter_Base_F {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 100, 200, 300 };
        AVAR(defaultPower) = 100;
        AVAR(freq)[] = { 2400, 5800 };
        AVAR(defaultFreq) = 2400;
        AVAR(swarm) = 1;
        AVAR(attack) = "kamikaze";
    };

    class Car_F;
    class GX_HONEYBADGER_UGV_BASE: Car_F {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 100, 200, 300, 400, 600, 800, 1200, 1800 };
        AVAR(defaultPower) = 100;
        AVAR(freq)[] = { 433, 915, 1200, 2400, 5800 };
        AVAR(defaultFreq) = 1200;
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
    };

    class Plane_Base_F;
    class GX_HUNTER_SP_UAV_BASE: Plane_Base_F {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 100, 200, 300, 400, 600, 800, 1200, 1800 };
        AVAR(defaultPower) = 100;
        AVAR(freq)[] = { 433, 915, 1200, 2400, 5800 };
        AVAR(defaultFreq) = 1200;
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
    };
    class GX_RQ11B_UAV_BASE: Plane_Base_F {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 100, 200, 300, 400, 600, 800, 1200, 1800 };
        AVAR(defaultPower) = 100;
        AVAR(freq)[] = { 433, 915, 1200, 2400, 5800 };
        AVAR(defaultFreq) = 1200;
        AVAR(isr) = QEFUNC(isr,vanilla);
    };

    class Tank_F;
    class GX_THEMIS_UGV_BASE: Tank_F {
        AVAR(mode) = "SAT"; // Technically has BLOS capability but primarily SAT
        AVAR(power)[] = { 5000, 10000, 15000, 20000, 30000, 40000, 50000 };
        AVAR(defaultPower) = 5000;
        AVAR(freq)[] = { 433, 915, 1200, 2400 };
        AVAR(defaultFreq) = 1200;
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
    };
};
