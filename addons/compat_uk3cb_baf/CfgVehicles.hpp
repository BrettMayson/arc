class CfgVehicles {
    // 3CB BAF MQ-9 Reaper (MALE UCAV, SATCOM, turboprop)
    class UAV_02_dynamicLoadout_base_F;
    class UK3CB_BAF_MQ9_Reaper_Base: UAV_02_dynamicLoadout_base_F {
        AVAR(mode) = "SAT";
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
    };

    // 3CB BAF Land Rover Panama ROV (unmanned route-clearance UGV, tactical LOS link, diesel engine)
    class UK3CB_BAF_LandRover_Base;
    class UK3CB_BAF_LandRover_Panama_Base: UK3CB_BAF_LandRover_Base {
        AVAR(mode) = "LOS";
        AVAR(power)[] = { 1000, 2000, 5000, 10000, 20000 };
        AVAR(defaultPower) = 5000;
        AVAR(freq)[] = { 433, 915, 1200, 2400 };
        AVAR(defaultFreq) = 915;
        AVAR(noBattery) = 1;
        AVAR(isr) = QEFUNC(isr,vanilla);
        AVAR(attack) = "none";
    };

    // Panther CLV (armored Command and Liaison Vehicle with Bowman external C2 antennas)
    class MRAP_01_base_F;
    class UK3CB_BAF_Panther_Base: MRAP_01_base_F {
        AVAR(antennaLoss) = -4;
    };

    // Jackal 2 and Coyote TSV (open-top patrol/recon vehicles with dual Bowman radio antennas)
    class Car_F;
    class UK3CB_BAF_Jackal_Base: Car_F {
        AVAR(antennaLoss) = -2;
    };

    // Open-top / soft-top Land Rovers and RHIB (no metal roof attenuating operator terminal)
    class UK3CB_BAF_LandRover_Soft_Base: UK3CB_BAF_LandRover_Base {
        AVAR(antennaLoss) = 0;
    };
    class UK3CB_BAF_LandRover_WMIK_Base: UK3CB_BAF_LandRover_Base {
        AVAR(antennaLoss) = 0;
    };

    class Boat_Armed_01_base_F;
    class UK3CB_BAF_RHIB_Base: Boat_Armed_01_base_F {
        AVAR(antennaLoss) = 0;
    };

    // Land Rover FFR (Fitted For Radio) variants with external Clansman/Bowman whip antennas
    class UK3CB_BAF_LandRover_Amb_Green_A;
    class UK3CB_BAF_LandRover_Amb_FFR_Green_A: UK3CB_BAF_LandRover_Amb_Green_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Amb_Sand_A;
    class UK3CB_BAF_LandRover_Amb_FFR_Sand_A: UK3CB_BAF_LandRover_Amb_Sand_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Amb_UN_A;
    class UK3CB_BAF_LandRover_Amb_FFR_UN_A: UK3CB_BAF_LandRover_Amb_UN_A { AVAR(antennaLoss) = -4; };

    class UK3CB_BAF_LandRover_Hard_Green_A;
    class UK3CB_BAF_LandRover_Hard_FFR_Green_A: UK3CB_BAF_LandRover_Hard_Green_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Hard_Green_B;
    class UK3CB_BAF_LandRover_Hard_FFR_Green_B: UK3CB_BAF_LandRover_Hard_Green_B { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Hard_MERT_A;
    class UK3CB_BAF_LandRover_Hard_FFR_MERT_A: UK3CB_BAF_LandRover_Hard_MERT_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Hard_RAF_A;
    class UK3CB_BAF_LandRover_Hard_FFR_RAF_A: UK3CB_BAF_LandRover_Hard_RAF_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Hard_Sand_A;
    class UK3CB_BAF_LandRover_Hard_FFR_Sand_A: UK3CB_BAF_LandRover_Hard_Sand_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Hard_Arctic_A;
    class UK3CB_BAF_LandRover_Hard_FFR_Arctic_A: UK3CB_BAF_LandRover_Hard_Arctic_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Hard_UN_A;
    class UK3CB_BAF_LandRover_Hard_FFR_UN_A: UK3CB_BAF_LandRover_Hard_UN_A { AVAR(antennaLoss) = -4; };

    class UK3CB_BAF_LandRover_Snatch_Green_A;
    class UK3CB_BAF_LandRover_Snatch_FFR_Green_A: UK3CB_BAF_LandRover_Snatch_Green_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Snatch_Sand_A;
    class UK3CB_BAF_LandRover_Snatch_FFR_Sand_A: UK3CB_BAF_LandRover_Snatch_Sand_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Snatch_NI_A;
    class UK3CB_BAF_LandRover_Snatch_FFR_NI_A: UK3CB_BAF_LandRover_Snatch_NI_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Snatch_NI_B;
    class UK3CB_BAF_LandRover_Snatch_FFR_NI_B: UK3CB_BAF_LandRover_Snatch_NI_B { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Snatch_Police_A;
    class UK3CB_BAF_LandRover_Snatch_FFR_Police_A: UK3CB_BAF_LandRover_Snatch_Police_A { AVAR(antennaLoss) = -4; };

    class UK3CB_BAF_LandRover_Soft_Green_A;
    class UK3CB_BAF_LandRover_Soft_FFR_Green_A: UK3CB_BAF_LandRover_Soft_Green_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Soft_Green_B;
    class UK3CB_BAF_LandRover_Soft_FFR_Green_B: UK3CB_BAF_LandRover_Soft_Green_B { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Soft_MERT_A;
    class UK3CB_BAF_LandRover_Soft_FFR_MERT_A: UK3CB_BAF_LandRover_Soft_MERT_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Soft_RAF_A;
    class UK3CB_BAF_LandRover_Soft_FFR_RAF_A: UK3CB_BAF_LandRover_Soft_RAF_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Soft_Sand_A;
    class UK3CB_BAF_LandRover_Soft_FFR_Sand_A: UK3CB_BAF_LandRover_Soft_Sand_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Soft_Arctic_A;
    class UK3CB_BAF_LandRover_Soft_FFR_Arctic_A: UK3CB_BAF_LandRover_Soft_Arctic_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_Soft_UN_A;
    class UK3CB_BAF_LandRover_Soft_FFR_UN_A: UK3CB_BAF_LandRover_Soft_UN_A { AVAR(antennaLoss) = -4; };

    class UK3CB_BAF_LandRover_WMIK_GMG_Green_A;
    class UK3CB_BAF_LandRover_WMIK_GMG_FFR_Green_A: UK3CB_BAF_LandRover_WMIK_GMG_Green_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_WMIK_GPMG_Green_A;
    class UK3CB_BAF_LandRover_WMIK_GPMG_FFR_Green_A: UK3CB_BAF_LandRover_WMIK_GPMG_Green_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_WMIK_HMG_Green_A;
    class UK3CB_BAF_LandRover_WMIK_HMG_FFR_Green_A: UK3CB_BAF_LandRover_WMIK_HMG_Green_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_WMIK_Milan_Green_A;
    class UK3CB_BAF_LandRover_WMIK_Milan_FFR_Green_A: UK3CB_BAF_LandRover_WMIK_Milan_Green_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_WMIK_GMG_Green_B;
    class UK3CB_BAF_LandRover_WMIK_GMG_FFR_Green_B: UK3CB_BAF_LandRover_WMIK_GMG_Green_B { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_WMIK_GPMG_Green_B;
    class UK3CB_BAF_LandRover_WMIK_GPMG_FFR_Green_B: UK3CB_BAF_LandRover_WMIK_GPMG_Green_B { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_WMIK_HMG_Green_B;
    class UK3CB_BAF_LandRover_WMIK_HMG_FFR_Green_B: UK3CB_BAF_LandRover_WMIK_HMG_Green_B { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_WMIK_Milan_Green_B;
    class UK3CB_BAF_LandRover_WMIK_Milan_FFR_Green_B: UK3CB_BAF_LandRover_WMIK_Milan_Green_B { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_WMIK_GMG_Sand_A;
    class UK3CB_BAF_LandRover_WMIK_GMG_FFR_Sand_A: UK3CB_BAF_LandRover_WMIK_GMG_Sand_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_WMIK_GPMG_Sand_A;
    class UK3CB_BAF_LandRover_WMIK_GPMG_FFR_Sand_A: UK3CB_BAF_LandRover_WMIK_GPMG_Sand_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_WMIK_HMG_Sand_A;
    class UK3CB_BAF_LandRover_WMIK_HMG_FFR_Sand_A: UK3CB_BAF_LandRover_WMIK_HMG_Sand_A { AVAR(antennaLoss) = -4; };
    class UK3CB_BAF_LandRover_WMIK_Milan_Sand_A;
    class UK3CB_BAF_LandRover_WMIK_Milan_FFR_Sand_A: UK3CB_BAF_LandRover_WMIK_Milan_Sand_A { AVAR(antennaLoss) = -4; };
};
