class RscControlsGroup;
class RscText;

class RscInGameUI {
	class RscUnitInfo;
	class GX_RscOptics_FPV_Needle: RscUnitInfo {
		class DriverOpticsGroup: RscControlsGroup {
			class controls {
				// The Needle HUD has no TextGrid/ValueGrid, layout copied from RscOptics_AV_pilot
				class EGVAR(isr,TextSignal): RscText {
					fade = 0;
					style = 0;
					sizeEx = "0.02 * safeZoneH";
					font = ISR_FONT;
					shadow = 0;
					text = ECSTRING(isr,Info_Signal);
					idc = IDC_SIGNAL_TEXT;
					x = "5.8 * (0.01875 * safeZoneH)";
					y = "31 * (0.025 * safeZoneH)";
					w = "5 * (0.01875 * safeZoneH)";
					h = "1 * (0.025 * safeZoneH)";
				};
				class EGVAR(isr,CA_Signal): EGVAR(isr,TextSignal) {
					idc = IDC_SIGNAL;
					onLoad = QUOTE([ARR_2(""signal"",_this#0)] call EFUNC(isr,menu_addControl););
					x = "10.3 * (0.01875 * safeZoneH)";
					y = "31 * (0.025 * safeZoneH)";
					w = "6 * (0.01875 * safeZoneH)";
					text = "0";
				};
				class EGVAR(isr,TextConnMode): EGVAR(isr,TextSignal) {
					idc = IDC_CONN_MODE_TEXT;
					text = ECSTRING(isr,Info_Connection);
					y = "30.2 * (0.025 * safeZoneH)";
				};
				class EGVAR(isr,CA_ConnMode): EGVAR(isr,CA_Signal) {
					idc = IDC_CONN_MODE;
					onLoad = QUOTE([ARR_2(""connMode"",_this#0)] call EFUNC(isr,menu_addControl););
					y = "30.2 * (0.025 * safeZoneH)";
					text = "UAV";
				};
				class EGVAR(isr,TextConnFreq): EGVAR(isr,TextSignal) {
					idc = IDC_CONN_FREQ_TEXT;
					text = ECSTRING(isr,Info_Freq);
					y = "29.4 * (0.025 * safeZoneH)";
				};
				class EGVAR(isr,CA_ConnFreq): EGVAR(isr,CA_Signal) {
					idc = IDC_CONN_FREQ;
					onLoad = QUOTE([ARR_2(""connFreq"",_this#0)] call EFUNC(isr,menu_addControl););
					y = "29.4 * (0.025 * safeZoneH)";
					text = "1300";
				};
				class EGVAR(isr,TextConnPower): EGVAR(isr,TextSignal) {
					idc = IDC_CONN_POWER_TEXT;
					text = ECSTRING(isr,Info_Power);
					y = "28.6 * (0.025 * safeZoneH)";
				};
				class EGVAR(isr,CA_ConnPower): EGVAR(isr,CA_Signal) {
					idc = IDC_CONN_POWER;
					onLoad = QUOTE([ARR_2(""connPower"",_this#0)] call EFUNC(isr,menu_addControl););
					y = "28.6 * (0.025 * safeZoneH)";
					text = "100";
				};

				class EGVAR(isr,MenuLine0): EGVAR(isr,CA_Signal) {
					idc = IDC_MENU_LINE_0;
					onLoad = QUOTE([ARR_2(""menuLine0"",_this#0)] call EFUNC(isr,menu_addControl););
					x = "38 * (0.01875 * SafezoneH)";
					y = "12.4 * (0.025 * safeZoneH)";
					w = "16 * (0.01875 * SafezoneH)";
					text = "";
				};
				class EGVAR(isr,MenuLine1): EGVAR(isr,CA_Signal) {
					idc = IDC_MENU_LINE_1;
					onLoad = QUOTE([ARR_2(""menuLine1"",_this#0)] call EFUNC(isr,menu_addControl););
					x = "38 * (0.01875 * SafezoneH)";
					y = "13.2 * (0.025 * safeZoneH)";
					w = "16 * (0.01875 * SafezoneH)";
					text = "";
				};
				class EGVAR(isr,MenuLine2): EGVAR(isr,CA_Signal) {
					idc = IDC_MENU_LINE_2;
					onLoad = QUOTE([ARR_2(""menuLine2"",_this#0)] call EFUNC(isr,menu_addControl););
					x = "38 * (0.01875 * SafezoneH)";
					y = "14 * (0.025 * safeZoneH)";
					w = "16 * (0.01875 * SafezoneH)";
					text = "";
				};
				class EGVAR(isr,MenuLine3): EGVAR(isr,CA_Signal) {
					idc = IDC_MENU_LINE_3;
					onLoad = QUOTE([ARR_2(""menuLine3"",_this#0)] call EFUNC(isr,menu_addControl););
					x = "38 * (0.01875 * SafezoneH)";
					y = "14.8 * (0.025 * safeZoneH)";
					w = "16 * (0.01875 * SafezoneH)";
					text = "";
				};
				class EGVAR(isr,MenuLine4): EGVAR(isr,CA_Signal) {
					idc = IDC_MENU_LINE_4;
					onLoad = QUOTE([ARR_2(""menuLine4"",_this#0)] call EFUNC(isr,menu_addControl););
					x = "38 * (0.01875 * SafezoneH)";
					y = "15.6 * (0.025 * safeZoneH)";
					w = "16 * (0.01875 * SafezoneH)";
					text = "";
				};
				class EGVAR(isr,MenuLine5): EGVAR(isr,CA_Signal) {
					idc = IDC_MENU_LINE_5;
					onLoad = QUOTE([ARR_2(""menuLine5"",_this#0)] call EFUNC(isr,menu_addControl););
					x = "38 * (0.01875 * SafezoneH)";
					y = "16.4 * (0.025 * safeZoneH)";
					w = "16 * (0.01875 * SafezoneH)";
					text = "";
				};
				class EGVAR(isr,MenuLine6): EGVAR(isr,CA_Signal) {
					idc = IDC_MENU_LINE_6;
					onLoad = QUOTE([ARR_2(""menuLine6"",_this#0)] call EFUNC(isr,menu_addControl););
					x = "38 * (0.01875 * SafezoneH)";
					y = "17.2 * (0.025 * safeZoneH)";
					w = "16 * (0.01875 * SafezoneH)";
					text = "";
				};
				class EGVAR(isr,MenuLine7): EGVAR(isr,CA_Signal) {
					idc = IDC_MENU_LINE_7;
					onLoad = QUOTE([ARR_2(""menuLine7"",_this#0)] call EFUNC(isr,menu_addControl););
					x = "38 * (0.01875 * SafezoneH)";
					y = "18 * (0.025 * safeZoneH)";
					w = "16 * (0.01875 * SafezoneH)";
					text = "";
				};
				class EGVAR(isr,MenuLine8): EGVAR(isr,CA_Signal) {
					idc = IDC_MENU_LINE_8;
					onLoad = QUOTE([ARR_2(""menuLine8"",_this#0)] call EFUNC(isr,menu_addControl););
					x = "38 * (0.01875 * SafezoneH)";
					y = "18.8 * (0.025 * safeZoneH)";
					w = "16 * (0.01875 * SafezoneH)";
					text = "";
				};
				class EGVAR(isr,MenuLine9): EGVAR(isr,CA_Signal) {
					idc = IDC_MENU_LINE_9;
					onLoad = QUOTE([ARR_2(""menuLine9"",_this#0)] call EFUNC(isr,menu_addControl););
					x = "38 * (0.01875 * SafezoneH)";
					y = "19.6 * (0.025 * safeZoneH)";
					w = "16 * (0.01875 * SafezoneH)";
					text = "";
				};
			};
		};
	};
};









