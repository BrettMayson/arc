class CfgVehicles {
    // RHS AFRF Yakovlev Pchela-1T (short-range tactical recon UAV, LOS radio link, piston engine)
    // Overrides SAT inherited from UAV_02_base_F via compat_vanilla
    class UAV_02_base_F;
    class rhs_pchela1t_base: UAV_02_base_F {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 1000, 2000, 5000, 10000, 20000 };
        AVAR(defaultPower) = 5000;
        AVAR(freq)[] = { 433, 915, 1200, 2400 };
        AVAR(defaultFreq) = 915;
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
        AVAR(attack) = "none";
    };

    // Dedicated signals/command truck (GAZ-66 R-142N with telescopic mast; also inherited by RHS GREF)
    class rhs_gaz66_vmf;
    class rhs_gaz66_r142_base: rhs_gaz66_vmf {
        AVAR(antennaLoss) = -6;
    };

    // Armored reconnaissance & command IFVs with external comms/radar antennas (also inherited by RHS GREF)
    class rhs_bmp1_vdv;
    class rhs_bmp1k_vdv: rhs_bmp1_vdv {
        AVAR(antennaLoss) = -3;
    };
    class rhs_prp3_vdv: rhs_bmp1_vdv {
        AVAR(antennaLoss) = -4;
    };

    class rhs_bmp2_vdv;
    class rhs_bmp2k_vdv: rhs_bmp2_vdv {
        AVAR(antennaLoss) = -3;
    };

    class rhs_bmp2e_vdv;
    class rhs_brm1k_base: rhs_bmp2e_vdv {
        AVAR(antennaLoss) = -4;
    };

    class rhs_bmd1_base;
    class rhs_bmd1k: rhs_bmd1_base {
        AVAR(antennaLoss) = -3;
    };

    class rhs_bmd2;
    class rhs_bmd2k: rhs_bmd2 {
        AVAR(antennaLoss) = -3;
    };

    // Open-top light utility vehicle (no metal roof attenuating operator terminal)
    class RHS_UAZ_Base;
    class rhs_uaz_open_Base: RHS_UAZ_Base {
        AVAR(antennaLoss) = 0;
    };
};
