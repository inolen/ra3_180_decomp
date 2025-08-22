#include "g_local.h"

#ifndef Q3_VM

/* .text = 0x00100308 */
void DB_UpdateAliases( gentity_t *ent ) {
}

int G_OpenDB( sqlite3 **db ) {
	int unknown;

	/* FIXME unused */
	unknown = 0;

	G_GetCvarMutex( &fs_homepath );
	G_GetCvarMutex( &fs_game );
	sqlite3_open( va( "%s/%s/ra3.db", fs_homepath.string, fs_game.string ), db );
	G_ReleaseCvarMutex( &fs_game );
	G_ReleaseCvarMutex( &fs_homepath );

	if ( *db == NULL ) {
		return 0;
	}

	return 1;
}

#endif
