#include "g_local.h"

qboolean G_IsTeamOwner( gentity_t *ent );

/* .text = 0x000f203c */
void Cmd_TeamName_f( gentity_t *ent ) {
	char arg[MAX_TOKEN_CHARS];
	int n;
	int coachedTeamNum;
	int teamNum;
	int arenaNum;

	coachedTeamNum = G_IsCoaching( ent );
	teamNum = coachedTeamNum >= 0 ? coachedTeamNum : ent->client->ps.persistant[PERS_TEAM];

	arenaNum = ent->client->ps.persistant[PERS_ARENA];

	if ( !level.arenas[arenaNum].settings.competitionmode ) {
		trap_SendServerCommand( ent - g_entities, "print \"This command is restricted to competition mode.\n\"" );
		return;
	}

	if ( !G_IsTeamOwner( ent ) ) {
		trap_SendServerCommand( ent - g_entities, "print \"You are not the team captain.\n\"" );
		return;
	}

	if ( !level.arenas[arenaNum].settings.competitionmode ) {
		trap_SendServerCommand( ent - g_entities, "print \"This command is restricted to competition mode.\n\"" );
		return;
	}

	trap_Argv( 1, arg, sizeof( arg ) );

	n = strlen( arg );

	if ( !n ) {
		trap_SendServerCommand( ent - g_entities,
		                        va( "print \"Current team name: %s.\n\"", level.teams[teamNum].name ) );
	}

	if ( n > MAX_TEAMNAME ) {
		trap_SendServerCommand( ent - g_entities, "print \"Teamname truncated to 32 characters.\n\"" );
	}

	strncpy( level.teams[teamNum].name, arg, MAX_TEAMNAME );
}

qboolean G_IsTeamOwner( gentity_t *ent ) {
	int team = ent->client->ps.persistant[PERS_TEAM];

	if ( G_IsCoaching( ent ) >= 0 ) {
		return qtrue;
	}

	if ( ent == level.teams[team].captain ) {
		return qtrue;
	}

	return qfalse;
}

int G_IsCoaching( gentity_t *ent ) {
	int i;
	int arenaNum;
	int teamNum;

	arenaNum = ent->client->ps.persistant[PERS_ARENA];

	for ( i = 0; i < MAX_CLIENTS; i++ ) {
		teamNum = level.arenas[arenaNum].teams[i];

		/* FIXME should be >= MAX_TEAMS */
		if ( teamNum < 0 || teamNum > MAX_TEAMS ) {
			continue;
		}

		if ( level.teams[teamNum].invites[ent - g_entities] == INVITE_COACH ) {
			return teamNum;
		}
	}

	return -1;
}

void G_ResetTimeouts( int teamNum ) {
	int timeoutCount;
	int timeoutSeconds;

	timeoutCount = -1;
	timeoutSeconds = -1;

	sscanf( g_timeouts.string, "%d:%d", &timeoutCount, &timeoutSeconds );

	level.teams[teamNum].timeoutsRemaining = timeoutCount;
	level.arenas[level.teams[teamNum].arena].timeoutSeconds = timeoutSeconds;
}

void G_NewTeamCaptain( gentity_t *ent ) {}
