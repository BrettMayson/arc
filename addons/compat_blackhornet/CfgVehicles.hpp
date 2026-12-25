class CfgVehicles {
    class UAV_01_base_F;

    // SPS Black Hornet PRS nano-UAV (short-range micro-reconnaissance LOS link, own item/battery)
    class sps_black_hornet_01_Base_F: UAV_01_base_F {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 100, 200, 300, 400, 600 };
        AVAR(defaultPower) = 100;
        AVAR(freq)[] = { 1200, 2400, 5800 };
        AVAR(defaultFreq) = 2400;
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
        AVAR(attack) = "none";
    };
};
