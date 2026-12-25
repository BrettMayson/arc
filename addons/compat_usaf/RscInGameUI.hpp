class RscControlsGroup;
class RscText;

class RscInGameUI {
    class RscUnitInfo;

    // Inject ARC signal, ISR menu and SPI readout into USAF MQ-9 Reaper turret HUD
    class Rsc_USAF_MQ9_Turret_UI: RscUnitInfo {
        class CA_IGUI_elements_group: RscControlsGroup {
            class controls {
                class GVAR(MQ9_LabelBase): RscText {
                    idc = -1;
                    style = 0;
                    fade = 0;
                    shadow = 1;
                    font = ISR_FONT;
                    sizeEx = "0.022 * safeZoneH";
                    colorText[] = {1, 1, 1, 0.9};
                    colorBackground[] = {0, 0, 0, 0};
                    x = "0.0165 * safeZoneW";
                    w = "0.055 * safeZoneW";
                    h = "0.022 * safeZoneH";
                };
                class GVAR(MQ9_ValueBase): GVAR(MQ9_LabelBase) {
                    x = "0.072 * safeZoneW";
                    w = "0.070 * safeZoneW";
                };
                class GVAR(MQ9_MenuBase): GVAR(MQ9_LabelBase) {
                    x = "0.75 * safeZoneW";
                    w = "0.23 * safeZoneW";
                    text = "";
                };

                class GVAR(TextSignal): GVAR(MQ9_LabelBase) {
                    idc = IDC_SIGNAL_TEXT;
                    text = ECSTRING(isr,Info_Signal);
                    y = "0.740 * safeZoneH";
                };
                class GVAR(CA_Signal): GVAR(MQ9_ValueBase) {
                    idc = IDC_SIGNAL;
                    onLoad = QUOTE([ARR_2(""signal"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.740 * safeZoneH";
                    text = "ERR";
                };
                class GVAR(TextConnMode): GVAR(MQ9_LabelBase) {
                    idc = IDC_CONN_MODE_TEXT;
                    text = ECSTRING(isr,Info_Connection);
                    y = "0.764 * safeZoneH";
                };
                class GVAR(CA_ConnMode): GVAR(MQ9_ValueBase) {
                    idc = IDC_CONN_MODE;
                    onLoad = QUOTE([ARR_2(""connMode"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.764 * safeZoneH";
                    text = "ERR";
                };
                class GVAR(TextConnFreq): GVAR(MQ9_LabelBase) {
                    idc = IDC_CONN_FREQ_TEXT;
                    text = ECSTRING(isr,Info_Freq);
                    y = "0.788 * safeZoneH";
                };
                class GVAR(CA_ConnFreq): GVAR(MQ9_ValueBase) {
                    idc = IDC_CONN_FREQ;
                    onLoad = QUOTE([ARR_2(""connFreq"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.788 * safeZoneH";
                    text = "";
                };
                class GVAR(TextConnPower): GVAR(MQ9_LabelBase) {
                    idc = IDC_CONN_POWER_TEXT;
                    text = ECSTRING(isr,Info_Power);
                    y = "0.812 * safeZoneH";
                };
                class GVAR(CA_ConnPower): GVAR(MQ9_ValueBase) {
                    idc = IDC_CONN_POWER;
                    onLoad = QUOTE([ARR_2(""connPower"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.812 * safeZoneH";
                    text = "";
                };

                class GVAR(MenuLine0): GVAR(MQ9_MenuBase) {
                    idc = IDC_MENU_LINE_0;
                    onLoad = QUOTE([ARR_2(""menuLine0"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.285 * safeZoneH";
                };
                class GVAR(MenuLine1): GVAR(MQ9_MenuBase) {
                    idc = IDC_MENU_LINE_1;
                    onLoad = QUOTE([ARR_2(""menuLine1"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.307 * safeZoneH";
                };
                class GVAR(MenuLine2): GVAR(MQ9_MenuBase) {
                    idc = IDC_MENU_LINE_2;
                    onLoad = QUOTE([ARR_2(""menuLine2"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.329 * safeZoneH";
                };
                class GVAR(MenuLine3): GVAR(MQ9_MenuBase) {
                    idc = IDC_MENU_LINE_3;
                    onLoad = QUOTE([ARR_2(""menuLine3"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.351 * safeZoneH";
                };
                class GVAR(MenuLine4): GVAR(MQ9_MenuBase) {
                    idc = IDC_MENU_LINE_4;
                    onLoad = QUOTE([ARR_2(""menuLine4"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.373 * safeZoneH";
                };
                class GVAR(MenuLine5): GVAR(MQ9_MenuBase) {
                    idc = IDC_MENU_LINE_5;
                    onLoad = QUOTE([ARR_2(""menuLine5"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.395 * safeZoneH";
                };
                class GVAR(MenuLine6): GVAR(MQ9_MenuBase) {
                    idc = IDC_MENU_LINE_6;
                    onLoad = QUOTE([ARR_2(""menuLine6"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.417 * safeZoneH";
                };
                class GVAR(MenuLine7): GVAR(MQ9_MenuBase) {
                    idc = IDC_MENU_LINE_7;
                    onLoad = QUOTE([ARR_2(""menuLine7"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.439 * safeZoneH";
                };
                class GVAR(MenuLine8): GVAR(MQ9_MenuBase) {
                    idc = IDC_MENU_LINE_8;
                    onLoad = QUOTE([ARR_2(""menuLine8"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.461 * safeZoneH";
                };
                class GVAR(MenuLine9): GVAR(MQ9_MenuBase) {
                    idc = IDC_MENU_LINE_9;
                    onLoad = QUOTE([ARR_2(""menuLine9"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.483 * safeZoneH";
                };

                class GVAR(SPILine0): GVAR(MQ9_MenuBase) {
                    idc = IDC_SPI_LINE_0;
                    onLoad = QUOTE([ARR_2(""spiLine0"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.515 * safeZoneH";
                };
                class GVAR(SPILine1): GVAR(MQ9_MenuBase) {
                    idc = IDC_SPI_LINE_1;
                    onLoad = QUOTE([ARR_2(""spiLine1"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.537 * safeZoneH";
                };
                class GVAR(SPILine2): GVAR(MQ9_MenuBase) {
                    idc = IDC_SPI_LINE_2;
                    onLoad = QUOTE([ARR_2(""spiLine2"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "0.559 * safeZoneH";
                };
            };
        };
    };

    // Inject ARC signal, ISR menu and SPI readout into USAF RQ-4A Global Hawk turret HUD
    class Rsc_USAF_RQ4A_Turret_UI: RscUnitInfo {
        class CA_IGUI_elements_group: RscControlsGroup {
            class controls {
                class GVAR(RQ4A_LabelBase): RscText {
                    idc = -1;
                    style = 0;
                    fade = 0;
                    shadow = 0;
                    font = ISR_FONT;
                    sizeEx = "0.024 * safeZoneH";
                    colorText[] = {1, 1, 1, 0.9};
                    colorBackground[] = {0, 0, 0, 0};
                    x = "1.2 * (0.01875 * safeZoneH)";
                    w = "5.0 * (0.01875 * safeZoneH)";
                    h = "0.8 * (0.025 * safeZoneH)";
                };
                class GVAR(RQ4A_ValueBase): GVAR(RQ4A_LabelBase) {
                    x = "6.2 * (0.01875 * safeZoneH)";
                    w = "6.0 * (0.01875 * safeZoneH)";
                };
                class GVAR(RQ4A_MenuBase): GVAR(RQ4A_LabelBase) {
                    x = "37.5 * (0.01875 * safeZoneH)";
                    w = "16.0 * (0.01875 * safeZoneH)";
                    text = "";
                };

                class GVAR(TextSignal): GVAR(RQ4A_LabelBase) {
                    idc = IDC_SIGNAL_TEXT;
                    text = ECSTRING(isr,Info_Signal);
                    y = "16.6 * (0.025 * safeZoneH)";
                };
                class GVAR(CA_Signal): GVAR(RQ4A_ValueBase) {
                    idc = IDC_SIGNAL;
                    onLoad = QUOTE([ARR_2(""signal"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "16.6 * (0.025 * safeZoneH)";
                    text = "ERR";
                };
                class GVAR(TextConnMode): GVAR(RQ4A_LabelBase) {
                    idc = IDC_CONN_MODE_TEXT;
                    text = ECSTRING(isr,Info_Connection);
                    y = "17.4 * (0.025 * safeZoneH)";
                };
                class GVAR(CA_ConnMode): GVAR(RQ4A_ValueBase) {
                    idc = IDC_CONN_MODE;
                    onLoad = QUOTE([ARR_2(""connMode"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "17.4 * (0.025 * safeZoneH)";
                    text = "ERR";
                };
                class GVAR(TextConnFreq): GVAR(RQ4A_LabelBase) {
                    idc = IDC_CONN_FREQ_TEXT;
                    text = ECSTRING(isr,Info_Freq);
                    y = "18.2 * (0.025 * safeZoneH)";
                };
                class GVAR(CA_ConnFreq): GVAR(RQ4A_ValueBase) {
                    idc = IDC_CONN_FREQ;
                    onLoad = QUOTE([ARR_2(""connFreq"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "18.2 * (0.025 * safeZoneH)";
                    text = "";
                };
                class GVAR(TextConnPower): GVAR(RQ4A_LabelBase) {
                    idc = IDC_CONN_POWER_TEXT;
                    text = ECSTRING(isr,Info_Power);
                    y = "19.0 * (0.025 * safeZoneH)";
                };
                class GVAR(CA_ConnPower): GVAR(RQ4A_ValueBase) {
                    idc = IDC_CONN_POWER;
                    onLoad = QUOTE([ARR_2(""connPower"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "19.0 * (0.025 * safeZoneH)";
                    text = "";
                };

                class GVAR(MenuLine0): GVAR(RQ4A_MenuBase) {
                    idc = IDC_MENU_LINE_0;
                    onLoad = QUOTE([ARR_2(""menuLine0"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "12.4 * (0.025 * safeZoneH)";
                };
                class GVAR(MenuLine1): GVAR(RQ4A_MenuBase) {
                    idc = IDC_MENU_LINE_1;
                    onLoad = QUOTE([ARR_2(""menuLine1"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "13.2 * (0.025 * safeZoneH)";
                };
                class GVAR(MenuLine2): GVAR(RQ4A_MenuBase) {
                    idc = IDC_MENU_LINE_2;
                    onLoad = QUOTE([ARR_2(""menuLine2"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "14.0 * (0.025 * safeZoneH)";
                };
                class GVAR(MenuLine3): GVAR(RQ4A_MenuBase) {
                    idc = IDC_MENU_LINE_3;
                    onLoad = QUOTE([ARR_2(""menuLine3"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "14.8 * (0.025 * safeZoneH)";
                };
                class GVAR(MenuLine4): GVAR(RQ4A_MenuBase) {
                    idc = IDC_MENU_LINE_4;
                    onLoad = QUOTE([ARR_2(""menuLine4"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "15.6 * (0.025 * safeZoneH)";
                };
                class GVAR(MenuLine5): GVAR(RQ4A_MenuBase) {
                    idc = IDC_MENU_LINE_5;
                    onLoad = QUOTE([ARR_2(""menuLine5"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "16.4 * (0.025 * safeZoneH)";
                };
                class GVAR(MenuLine6): GVAR(RQ4A_MenuBase) {
                    idc = IDC_MENU_LINE_6;
                    onLoad = QUOTE([ARR_2(""menuLine6"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "17.2 * (0.025 * safeZoneH)";
                };
                class GVAR(MenuLine7): GVAR(RQ4A_MenuBase) {
                    idc = IDC_MENU_LINE_7;
                    onLoad = QUOTE([ARR_2(""menuLine7"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "18.0 * (0.025 * safeZoneH)";
                };
                class GVAR(MenuLine8): GVAR(RQ4A_MenuBase) {
                    idc = IDC_MENU_LINE_8;
                    onLoad = QUOTE([ARR_2(""menuLine8"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "18.8 * (0.025 * safeZoneH)";
                };
                class GVAR(MenuLine9): GVAR(RQ4A_MenuBase) {
                    idc = IDC_MENU_LINE_9;
                    onLoad = QUOTE([ARR_2(""menuLine9"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "19.6 * (0.025 * safeZoneH)";
                };

                class GVAR(SPILine0): GVAR(RQ4A_MenuBase) {
                    idc = IDC_SPI_LINE_0;
                    onLoad = QUOTE([ARR_2(""spiLine0"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "20.8 * (0.025 * safeZoneH)";
                };
                class GVAR(SPILine1): GVAR(RQ4A_MenuBase) {
                    idc = IDC_SPI_LINE_1;
                    onLoad = QUOTE([ARR_2(""spiLine1"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "21.6 * (0.025 * safeZoneH)";
                };
                class GVAR(SPILine2): GVAR(RQ4A_MenuBase) {
                    idc = IDC_SPI_LINE_2;
                    onLoad = QUOTE([ARR_2(""spiLine2"",_this#0)] call EFUNC(isr,menu_addControl););
                    y = "22.4 * (0.025 * safeZoneH)";
                };
            };
        };
    };
};
