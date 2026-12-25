class CfgVehicles {
    class UAV_06_base_F;

    // Mavic 3 (inherits from UAV_06_base_F; uses its own battery and item deployment)
    class mavic_drone_base_F: UAV_06_base_F {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 100, 200, 400, 800, 1200 };
        AVAR(defaultPower) = 400;
        AVAR(freq)[] = { 2400, 5800 };
        AVAR(defaultFreq) = 2400;
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
    };

    // Mavic 3T thermal variant
    class mavic3T_drone_base_F: UAV_06_base_F {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 100, 200, 400, 800, 1200 };
        AVAR(defaultPower) = 400;
        AVAR(freq)[] = { 2400, 5800 };
        AVAR(defaultFreq) = 2400;
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
    };
};
