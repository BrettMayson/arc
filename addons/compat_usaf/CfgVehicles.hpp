class CfgVehicles {
    class UAV;

    // USAF Mod MQ-9 Reaper (MALE UCAV, Ku-band SATCOM, turboprop)
    class USAF_MQ9: UAV {
        AVAR(mode) = "SAT";
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
    };

    // USAF Mod RQ-4A Global Hawk (HALE strategic recon UAV, SATCOM, unarmed ISR)
    class USAF_RQ4A: UAV {
        AVAR(mode) = "SAT";
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
        AVAR(attack) = "none";
    };
};
