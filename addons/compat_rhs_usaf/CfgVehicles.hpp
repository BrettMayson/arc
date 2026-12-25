class CfgVehicles {
    // Dedicated command posts & mobile headquarters (external C2 mast / shelter antennas)
    class rhsusf_M1078A1P2_B_fmtv_usarmy;
    class rhsusf_M1078A1P2_B_CP_fmtv_usarmy: rhsusf_M1078A1P2_B_fmtv_usarmy {
        AVAR(antennaLoss) = -6;
    };

    class rhsusf_m1152_base;
    class rhsusf_m1152_sicps_base: rhsusf_m1152_base {
        AVAR(antennaLoss) = -5;
    };

    // Airborne EW / command Black Hawk (UH-60M EWS)
    class RHS_UH60M_ESSS;
    class RHS_UH60M_ESSS2: RHS_UH60M_ESSS {
        AVAR(antennaLoss) = -4;
    };

    // Armored reconnaissance & SOF comms vehicles
    class rhsusf_stryker_m1126_base;
    class rhsusf_stryker_m1127_base: rhsusf_stryker_m1126_base {
        AVAR(antennaLoss) = -3;
    };

    class rhsusf_M1151_GPK_M2_base;
    class rhsusf_M1151_M2_LRAS3_base: rhsusf_M1151_GPK_M2_base {
        AVAR(antennaLoss) = -2;
    };

    class MRAP_01_base_F;
    class rhsusf_M1239_base: MRAP_01_base_F {
        AVAR(antennaLoss) = -2;
    };

    // Open-frame / soft-top vehicles & bench helicopter (no metal hull attenuating operator terminal)
    class rhsusf_mrzr_base: MRAP_01_base_F {
        AVAR(antennaLoss) = 0;
    };

    class rhsusf_m1151_base;
    class rhsusf_M1165A1_GMV_SAG2_base: rhsusf_m1151_base {
        AVAR(antennaLoss) = 0;
    };

    // Soft-top / open M998 HMMWVs (also inherited by RHS SAF M998s); restore 8 dB hull loss on armored hardtop M1025/M1043
    class rhsusf_hmmwe_base;
    class rhsusf_m998_w_2dr: rhsusf_hmmwe_base {
        AVAR(antennaLoss) = 0;
    };
    class rhsusf_m998_w_4dr_fulltop;
    class rhsusf_m1025_w: rhsusf_m998_w_4dr_fulltop {
        AVAR(antennaLoss) = 8;
    };

    class RHS_MELB_base;
    class RHS_MELB_MH6M: RHS_MELB_base {
        AVAR(antennaLoss) = 0;
    };
};
