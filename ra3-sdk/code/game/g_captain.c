#include "g_local.h"

/* .text = 0x000f203c */
int G_IsCoaching( gentity_t *ent ) {
	return 0;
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

void G_NewTeamCaptain( gentity_t *ent ) {
}
