#include <sourcemod>
#include <sdktools>
#include <cstrike>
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

bool g_roundOver;

public void OnPluginStart() {
	if (GetEngineVersion() == Engine_CSGO) {
		HookEvent("round_start", OnRoundStart, EventHookMode_PostNoCopy);
		HookEvent("round_end", OnRoundEnd, EventHookMode_PostNoCopy);
	}
}

public void OnMapStart() {
	g_roundOver = false;
	ApplySettings();
	if (GetEngineVersion() == Engine_CSGO) {
		CreateTimer(1.0, CheckTimeUp, _, TIMER_REPEAT | TIMER_FLAG_NO_MAPCHANGE);
	}
}

void OnRoundStart(Event event, const char[] name, bool dontBroadcast) {
	g_roundOver = false;
}

void OnRoundEnd(Event event, const char[] name, bool dontBroadcast) {
	g_roundOver = true;
}

// CS:GO leaves a map only when a round ends. With respawns (Deathmatch) a round never does, so end it here.
Action CheckTimeUp(Handle timer) {
	int limit, left;
	if (g_roundOver || !GetMapTimeLimit(limit) || limit <= 0 || !GetMapTimeLeft(left) || left > 0) {
		return Plugin_Continue;
	}
	if (!FindConVar("mp_respawn_on_death_t").BoolValue && !FindConVar("mp_respawn_on_death_ct").BoolValue) {
		return Plugin_Continue;
	}
	if (GetClientCount() == 0 || IsVoteInProgress() || GameRules_GetProp("m_bWarmupPeriod") != 0) {
		return Plugin_Continue;
	}
	g_roundOver = true;
	CS_TerminateRound(3.0, CSRoundEnd_Draw);
	return Plugin_Continue;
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
