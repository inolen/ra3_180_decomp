#include "g_local.h"

// FIXME unused
static int align __attribute__((unused)) = 1;

/* .text = 0x0010e354 */
void G_WriteSession( gclient_t *client ) {
	char tmp[128];
	char buf[MAX_TOKEN_CHARS];
	int stat;
	int i;
	char *err;
	int minutes;
	char *q;
	int stats[TS_NUM_STATS];

	err = NULL;
	q = NULL;

	if ( !client ) {
		return;
	}

	if ( !client->pers.dbId ) {
		return;
	}

	minutes = ( level.time - client->pers.enterTime ) / 60000;

	if ( minutes < g_statsThreshold.integer ) {
		return;
	}

	memset( buf, 0, sizeof( buf ) );
	memset( stats, 0, sizeof( stats ) );

	for ( i = 0; i < TS_NUM_PERIODS; i++ ) {
		for ( stat = 0; stat < TS_NUM_STATS; stat++ ) {
			stats[stat] += client->pers.topStats[i][stat];
		}
	}

	stats[TS_AWARDS1] = 0;
	stats[TS_AWARDS1] |= ( (byte)client->ps.persistant[PERS_ACCURACY_COUNT] ) & 0xFF;
	stats[TS_AWARDS1] |= ( (byte)client->ps.persistant[PERS_IMPRESSIVE_COUNT] << 8 ) & 0xFF00;
	stats[TS_AWARDS1] |= ( (byte)client->ps.persistant[PERS_EXCELLENT_COUNT] << 16 ) & 0xFF0000;
	stats[TS_AWARDS1] |= ( (byte)client->ps.persistant[PERS_GAUNTLET_FRAG_COUNT] << 24 ) & 0xFF000000;

	stats[TS_AWARDS2] = 0;
	stats[TS_AWARDS2] = ( (byte)client->ps.persistant[PERS_HOLYSHIT_COUNT] ) & 0xFF;

	i = 0;

	for ( stat = 0; stat < TS_NUM_STATS; stat++ ) {
		int n = 0;

		memset( tmp, 0, sizeof( tmp ) );
		sprintf( tmp, ",%d", stats[stat] );
		n = strlen( tmp );

		if ( i + n > sizeof( buf ) ) {
			break;
		}

		memcpy( buf + i, tmp, n );
		i += n;
	}

	q = sqlite3_mprintf( "INSERT INTO %s VALUES(%d, %d, %d %s)", tblNames[TBL_SESSIONS], client->pers.dbId, (int)time( 0 ),
	                     minutes, buf );
	if ( sqlite3_exec( level.db, q, NULL, NULL, &err ) ) {
		G_LogPrintf( "<DB> Query error: %s\n", err );
	}
	sqlite3_free( q );
}

void WPToTS( int weapon, int *stats ) {
	/* FIXME weird to check twice */
	if ( !stats || !stats ) {
		return;
	}

	switch ( weapon ) {
	case WP_MACHINEGUN:
		stats[0] = TS_MGHIT;
		stats[1] = TS_MGSHOT;
		break;
	case WP_SHOTGUN:
		stats[0] = TS_SGHIT;
		stats[1] = TS_SGSHOT;
		break;
	case WP_GRENADE_LAUNCHER:
		stats[0] = TS_GLHIT;
		stats[1] = TS_GLSHOT;
		break;
	case WP_ROCKET_LAUNCHER:
		stats[0] = TS_RLHIT;
		stats[1] = TS_RLSHOT;
		break;
	case WP_LIGHTNING:
		stats[0] = TS_LGHIT;
		stats[1] = TS_LGSHOT;
		break;
	case WP_RAILGUN:
		stats[0] = TS_RGHIT;
		stats[1] = TS_RGSHOT;
		break;
	case WP_PLASMAGUN:
		stats[0] = TS_PGHIT;
		stats[1] = TS_PGSHOT;
		break;
	default:
		stats[0] = -1;
		stats[1] = -1;
		break;
	}
}

void TSToWPTS( int stat, int *stats, int *weapon ) {
	if ( !stats || !weapon ) {
		return;
	}

	switch ( stat ) {
	case TS_MGSHOT:
	case TS_MGHIT:
		weapon[0] = WP_MACHINEGUN;
		stats[0] = TS_MGHIT;
		stats[1] = TS_MGSHOT;
		break;
	case TS_SGSHOT:
	case TS_SGHIT:
		weapon[0] = WP_SHOTGUN;
		stats[0] = TS_SGHIT;
		stats[1] = TS_SGSHOT;
		break;
	case TS_GLHIT:
	case TS_GLSHOT:
		weapon[0] = WP_GRENADE_LAUNCHER;
		stats[0] = TS_GLHIT;
		stats[1] = TS_GLSHOT;
		break;
	case TS_RLSHOT:
	case TS_RLHIT:
		weapon[0] = WP_ROCKET_LAUNCHER;
		stats[0] = TS_RLHIT;
		stats[1] = TS_RLSHOT;
		break;
	case TS_LGSHOT:
	case TS_LGHIT:
		weapon[0] = WP_LIGHTNING;
		stats[0] = TS_LGHIT;
		stats[1] = TS_LGSHOT;
		break;
	case TS_RGSHOT:
	case TS_RGHIT:
		weapon[0] = WP_RAILGUN;
		stats[0] = TS_RGHIT;
		stats[1] = TS_RGSHOT;
		break;
	case TS_PGSHOT:
	case TS_PGHIT:
		weapon[0] = WP_PLASMAGUN;
		stats[0] = TS_PGHIT;
		stats[1] = TS_PGSHOT;
		break;
	default:
		weapon[0] = -1;
		stats[0] = -1;
		stats[1] = -1;
		break;
	}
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
