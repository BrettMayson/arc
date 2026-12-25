class CfgVehicles {
    class UAV;

    // Project RACS RQ-7 Shadow 200 (piston-engine tactical recon UAV, LOS data link, unarmed ISR)
    class PRACS_RQ7_Shadow: UAV {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 1000, 2000, 5000, 10000, 20000 };
        AVAR(defaultPower) = 5000;
        AVAR(freq)[] = { 433, 915, 1200, 2400 };
        AVAR(defaultFreq) = 915;
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
        AVAR(attack) = "none";
    };
};
