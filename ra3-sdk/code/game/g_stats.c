#include "g_local.h"

// FIXME unused
static int align __attribute__((unused)) = 1;

/* .text = 0x0010e354 */
void G_WriteSession( gclient_t *client ) {
	if ( !client ) {
		return;
	}

	if ( !client->pers.dbId ) {
		return;
	}

	int playTime = ( level.time - client->pers.enterTime ) / 60000;

	if ( playTime < g_statsThreshold.integer ) {
		return;
	}

	/* FIXRA3 */
	G_Printf( "G_WriteSession" );
}

void G_UpdateRanks( gentity_t *ent, int stat ) {
}

void G_SetStat( gentity_t *ent, int stat, int value ) {
}

void send_end_of_round_stats( int arenaNum ) {
}

void G_SendEorSingle( gentity_t *ent ) {
}

void G_SendStatsupdate( gentity_t *ent, int unknown ) {
}

void GetWeaponStats( gentity_t *ent, int statShot, int statHit, int *shot, int *hit, float *accuracy ) {
	int i;

	for ( i = 0, *shot = 0; i < NUM_STAT_GROUPS; i++ ) {
		*shot += ent->client->pers.stats[i][statShot];
	}

	for ( i = 0, *hit = 0; i < NUM_STAT_GROUPS; i++ ) {
		*hit += ent->client->pers.stats[i][statHit];
	}

	if ( statHit == STAT_RL_HIT ) {
		for ( i = 0; i < NUM_STAT_GROUPS; i++ ) {
			*hit += ent->client->pers.stats[i][STAT_RL_SPLASHED];
		}
	}

	if ( statHit == STAT_GL_HIT ) {
		for ( i = 0; i < NUM_STAT_GROUPS; i++ ) {
			*hit += ent->client->pers.stats[i][STAT_GL_SPLASHED];
		}
	}

	if ( *shot > 0 ) {
		*accuracy = (float)*hit / (float)*shot * 100.0f;
	} else {
		*accuracy = 0;
	}

	if ( *accuracy < 0 ) {
		*accuracy = 0;
	}
}

void Cmd_TopShots_f( gentity_t *ent ) {
}

void Cmd_AccShots_f( gentity_t *ent ) {
}

void Cmd_StatsAll_f( gentity_t *ent ) {
}

void Cmd_Stats_f( gentity_t *ent, int unknown ) {
}
