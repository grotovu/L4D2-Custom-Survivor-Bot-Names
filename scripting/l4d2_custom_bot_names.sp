/*
*	[L4D2] Custom Bot Names
*   Developed with the help of AI assistance.
*/

#pragma semicolon 1
#pragma newdecls required

#include <sourcemod>
#include <sdktools>

ConVar g_cvNames[8];

public Plugin myinfo = {
    name = "[L4D2] Custom Bot Names",
    author = "EagleRaviOrange",
    description = "Centralized custom bot name manager and renamer",
    version = "1.0.0"
};

public void OnPluginStart()
{
    g_cvNames[0] = CreateConVar("l4d2_custom_bot_name_nick", "", "Custom name for Nick");
    g_cvNames[1] = CreateConVar("l4d2_custom_bot_name_rochelle", "", "Custom name for Rochelle");
    g_cvNames[2] = CreateConVar("l4d2_custom_bot_name_coach", "", "Custom name for Coach");
    g_cvNames[3] = CreateConVar("l4d2_custom_bot_name_ellis", "", "Custom name for Ellis");
    g_cvNames[4] = CreateConVar("l4d2_custom_bot_name_bill", "", "Custom name for Bill");
    g_cvNames[5] = CreateConVar("l4d2_custom_bot_name_zoey", "", "Custom name for Zoey");
    g_cvNames[6] = CreateConVar("l4d2_custom_bot_name_francis", "", "Custom name for Francis");
    g_cvNames[7] = CreateConVar("l4d2_custom_bot_name_louis", "", "Custom name for Louis");

    AutoExecConfig(true, "l4d2_custom_bot_names");

    HookEvent("player_spawn", Event_PlayerSpawn);
    HookEvent("player_bot_replace", Event_BotReplacesPlayer);
}

void Event_PlayerSpawn(Event event, const char[] name, bool dontBroadcast)
{
    int client = GetClientOfUserId(event.GetInt("userid"));
    if (client > 0 && IsClientInGame(client) && IsFakeClient(client) && GetClientTeam(client) == 2)
    {
        RenameBot(client);
    }
}

void Event_BotReplacesPlayer(Event event, const char[] name, bool dontBroadcast)
{
    int bot = GetClientOfUserId(event.GetInt("bot"));
    if (bot > 0 && IsClientInGame(bot))
    {
        RenameBot(bot);
    }
}

void RenameBot(int client)
{
    int character = GetSurvivorCharacter(client);
    if (character >= 0 && character <= 7)
    {
        char customName[32];
        g_cvNames[character].GetString(customName, sizeof(customName));
        if (customName[0] != '\0')
        {
            SetClientInfo(client, "name", customName);
        }
    }
}

int GetSurvivorCharacter(int client)
{
    char model[128];
    GetClientModel(client, model, sizeof(model));
    if (StrContains(model, "gambler", false) != -1) return 0;
    if (StrContains(model, "producer", false) != -1) return 1;
    if (StrContains(model, "coach", false) != -1) return 2;
    if (StrContains(model, "mechanic", false) != -1) return 3;
    if (StrContains(model, "namvet", false) != -1) return 4;
    if (StrContains(model, "teenangst", false) != -1) return 5;
    if (StrContains(model, "biker", false) != -1) return 6;
    if (StrContains(model, "manager", false) != -1) return 7;
    return GetEntProp(client, Prop_Send, "m_survivorCharacter");
}