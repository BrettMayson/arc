class CfgVehicles {
    class B_UAV_02_dynamicLoadout_F;

    // Switchblade loitering munitions (tube-launched single-use kamikaze UAVs)
    // Overrides SAT inherited from UAV_02_base_F via compat_vanilla
    class SwitchBlade_Base: B_UAV_02_dynamicLoadout_F {
        AVAR(mode) = "LOS";
        AVAR(freq)[] = { 433, 915, 1200, 2400 };
        AVAR(defaultFreq) = 915;
        AVAR(noBattery) = 1;
        AVAR(singleUse) = 1;
        AVAR(attack) = "kamikaze";
        AVAR(swarm) = 1;
    };

    // Switchblade 300 (short-range anti-personnel loitering munition, ~10 km)
    class B_SwitchBlade_300: SwitchBlade_Base {
        AVAR(power)[] = { 200, 400, 800, 1200, 2000 };
        AVAR(defaultPower) = 800;
        AVAR(attackAmmo) = "SwitchBlade_40mm_HE_Warhead";
    };

    // Switchblade 600 (extended-range anti-armor loitering munition, ~40 km)
    class B_SwitchBlade_600: SwitchBlade_Base {
        AVAR(power)[] = { 500, 1000, 2000, 5000, 10000 };
        AVAR(defaultPower) = 2000;
        AVAR(attackAmmo) = "SwitchBlade_AT_Warhead";
    };
};
