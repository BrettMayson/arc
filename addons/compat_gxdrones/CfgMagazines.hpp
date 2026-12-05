class CfgMagazines {
    class GX_DEPLOYABLE_MAGAZINE;

    // arc_drone order is west, east, independent, civilian
    class GX_DEPLOYABLE_MAGAZINE_BLACKHORNET_UAV: GX_DEPLOYABLE_MAGAZINE {
        AVAR(drone)[] = {"GX_B_BLACKHORNET_UAV", "GX_O_BLACKHORNET_UAV", "GX_I_BLACKHORNET_UAV", ""};
        AVAR(deployType) = "mini";
    };
    class GX_DEPLOYABLE_MAGAZINE_NEEDLE_AT_UAV: GX_DEPLOYABLE_MAGAZINE {
        AVAR(drone)[] = {"GX_B_NEEDLE_AT_UAV", "GX_O_NEEDLE_AT_UAV", "GX_I_NEEDLE_AT_UAV", ""};
        AVAR(deployType) = "mini";
    };
    class GX_DEPLOYABLE_MAGAZINE_RQ11B_UAV: GX_DEPLOYABLE_MAGAZINE {
        AVAR(drone)[] = {"GX_B_RQ11B_UAV", "GX_O_RQ11B_UAV", "GX_I_RQ11B_UAV", ""};
        AVAR(deployType) = "mini";
        // Fixed wing, needs a launch impulse
        arc_deployed = "call GX_fnc_arc_deployed";
    };
    class GX_DEPLOYABLE_MAGAZINE_HONEYBADGER_UGV_AT_GREEN: GX_DEPLOYABLE_MAGAZINE {
        AVAR(drone)[] = {"GX_B_HONEYBADGER_UGV_AT_GREEN", "GX_O_HONEYBADGER_UGV_AT_GREEN", "GX_I_HONEYBADGER_UGV_AT_GREEN", ""};
        AVAR(deployType) = "generic";
    };
    class GX_DEPLOYABLE_MAGAZINE_HONEYBADGER_UGV_AT_DESERT: GX_DEPLOYABLE_MAGAZINE {
        AVAR(drone)[] = {"GX_B_HONEYBADGER_UGV_AT_DESERT", "GX_O_HONEYBADGER_UGV_AT_DESERT", "GX_I_HONEYBADGER_UGV_AT_DESERT", ""};
        AVAR(deployType) = "generic";
    };
    class GX_DEPLOYABLE_MAGAZINE_HONEYBADGER_UGV_AT_BLACK: GX_DEPLOYABLE_MAGAZINE {
        AVAR(drone)[] = {"GX_B_HONEYBADGER_UGV_AT_BLACK", "GX_O_HONEYBADGER_UGV_AT_BLACK", "GX_I_HONEYBADGER_UGV_AT_BLACK", ""};
        AVAR(deployType) = "generic";
    };
    class GX_DEPLOYABLE_MAGAZINE_HONEYBADGER_UGV_AT_HEX: GX_DEPLOYABLE_MAGAZINE {
        AVAR(drone)[] = {"GX_B_HONEYBADGER_UGV_AT_HEX", "GX_O_HONEYBADGER_UGV_AT_HEX", "GX_I_HONEYBADGER_UGV_AT_HEX", ""};
        AVAR(deployType) = "generic";
    };

    class 1Rnd_HE_Grenade_shell;
    class GX_1RND_DRONE40_RECON_M203: 1Rnd_HE_Grenade_shell {
        AVAR(drone)[] = {"GX_B_DRONE40_UAV_RECON", "GX_O_DRONE40_UAV_RECON", "GX_I_DRONE40_UAV_RECON", ""};
        AVAR(deployType) = "mini";
    };
    class GX_1RND_DRONE40_HE_M203: 1Rnd_HE_Grenade_shell {
        AVAR(drone)[] = {"GX_B_DRONE40_UAV_HE", "GX_O_DRONE40_UAV_HE", "GX_I_DRONE40_UAV_HE", ""};
        AVAR(deployType) = "mini";
    };
    class GX_1RND_DRONE40_SMOKE_WHITE_M203: 1Rnd_HE_Grenade_shell {
        AVAR(drone)[] = {"GX_B_DRONE40_UAV_SMOKE_WHITE", "GX_O_DRONE40_UAV_SMOKE_WHITE", "GX_I_DRONE40_UAV_SMOKE_WHITE", ""};
        AVAR(deployType) = "mini";
    };
    // The coloured smokes inherit AVAR(deployType) from the white smoke round
    class GX_1RND_DRONE40_SMOKE_RED_M203: GX_1RND_DRONE40_SMOKE_WHITE_M203 {
        AVAR(drone)[] = {"GX_B_DRONE40_UAV_SMOKE_RED", "GX_O_DRONE40_UAV_SMOKE_RED", "GX_I_DRONE40_UAV_SMOKE_RED", ""};
    };
    class GX_1RND_DRONE40_SMOKE_GREEN_M203: GX_1RND_DRONE40_SMOKE_WHITE_M203 {
        AVAR(drone)[] = {"GX_B_DRONE40_UAV_SMOKE_GREEN", "GX_O_DRONE40_UAV_SMOKE_GREEN", "GX_I_DRONE40_UAV_SMOKE_GREEN", ""};
    };
    class GX_1RND_DRONE40_SMOKE_BLUE_M203: GX_1RND_DRONE40_SMOKE_WHITE_M203 {
        AVAR(drone)[] = {"GX_B_DRONE40_UAV_SMOKE_BLUE", "GX_O_DRONE40_UAV_SMOKE_BLUE", "GX_I_DRONE40_UAV_SMOKE_BLUE", ""};
    };
    class GX_1RND_DRONE40_SMOKE_PURPLE_M203: GX_1RND_DRONE40_SMOKE_WHITE_M203 {
        AVAR(drone)[] = {"GX_B_DRONE40_UAV_SMOKE_PURPLE", "GX_O_DRONE40_UAV_SMOKE_PURPLE", "GX_I_DRONE40_UAV_SMOKE_PURPLE", ""};
    };
    class GX_1RND_DRONE40_SMOKE_YELLOW_M203: GX_1RND_DRONE40_SMOKE_WHITE_M203 {
        AVAR(drone)[] = {"GX_B_DRONE40_UAV_SMOKE_YELLOW", "GX_O_DRONE40_UAV_SMOKE_YELLOW", "GX_I_DRONE40_UAV_SMOKE_YELLOW", ""};
    };
    class GX_1RND_DRONE40_SMOKE_ORANGE_M203: GX_1RND_DRONE40_SMOKE_WHITE_M203 {
        AVAR(drone)[] = {"GX_B_DRONE40_UAV_SMOKE_ORANGE", "GX_O_DRONE40_UAV_SMOKE_ORANGE", "GX_I_DRONE40_UAV_SMOKE_ORANGE", ""};
    };
};
