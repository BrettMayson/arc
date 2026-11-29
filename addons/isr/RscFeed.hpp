class RscPicture;
class RscStructuredText;

class GVAR(feed) {
    idd = -1;
    movingEnable = 0;
    enableSimulation = 1;
    onLoad = QUOTE(uiNamespace setVariable [ARR_2(QQGVAR(feed),_this select 0)]);
    onUnload = QUOTE(call FUNC(feed_close));
    class controls {
        class Picture: RscPicture {
            idc = 100;
            x = "safeZoneX";
            y = "safeZoneY";
            w = "safeZoneW";
            h = "safeZoneH";
            text = "#(argb,8,8,3)color(0,0,0,1)";
        };
        class Info: RscStructuredText {
            idc = 101;
            x = "safeZoneX + 0.02 * safeZoneW";
            y = "safeZoneY + 0.02 * safeZoneH";
            w = "0.5 * safeZoneW";
            h = "0.15 * safeZoneH";
            shadow = 2;
        };
        class Help: Info {
            idc = 102;
            y = "safeZoneY + 0.93 * safeZoneH";
            h = "0.05 * safeZoneH";
            text = CSTRING(Feed_Help);
        };
    };
};
