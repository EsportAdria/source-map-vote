#include <sourcemod>
#include <panel_settings>

#pragma newdecls required
#pragma semicolon 1

public Plugin myinfo = {
	name = "Map vote: settings",
	author = "EsportAdria",
	description = "Applies configs/mapvote_settings.cfg to the map vote",
	version = "1.0.0",
	url = "https://github.com/EsportAdria/source-map-vote"
};

public void OnMapStart() {
	ApplySettings();
}

public void OnAutoConfigsBuffered() {
	ApplySettings();
}

public void OnConfigsExecuted() {
	// CS:GO has a vote of its own on the score screen, and only leaves the map by itself if told to.
	if (GetEngineVersion() == Engine_CSGO) {
		FindConVar("mp_endmatch_votenextmap").SetInt(0);
		FindConVar("mp_match_end_changelevel").SetInt(1);
		FindConVar("mp_match_end_restart").SetInt(0);
	}
}

static void ApplySettings() {
	PanelSettings_Read("mapvote_settings.cfg", PanelSettings_Set);
}
