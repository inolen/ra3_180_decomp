#include "g_local.h"

#include "../httpd/httpd.h"

#ifndef Q3_VM

/* .bss = 0x001587e4 */
sqlite3 *httpdDB = NULL;
httpd *httpdServer = NULL;
int httpdInitComplete = 0;

/* .text = 0x00100928 */
int httpAuthFlags( httpd *server, char *realm ) {
	char *err;
	int rows;
	int cols;
	char **res;
	int flags;
	char *q;

	err = NULL;
	rows = -1;
	cols = -1;
	flags = 0;
	q = NULL;

	httpdAuthenticate( server, realm );

	q = sqlite3_mprintf( "SELECT Flags FROM Players WHERE ID=%q AND Password='%q'",
	                     server->request.authUser, server->request.authPassword );

	if ( sqlite3_get_table( level.db, q, &res, &rows, &cols, &err ) ) {
		httpdForceAuthenticate( server, realm );
		httpdOutput( server, "Authentication failure." );
		sqlite3_free( q );
		return -1;
	}

	sqlite3_free( q );

	if ( rows < 1 ) {
		httpdForceAuthenticate( server, realm );
		httpdOutput( server, "Authentication failure." );
		return -1;
	}

	if ( res[cols] ) {
		flags = atoi( res[cols] );
	} else {
		flags = 0;
	}

	sqlite3_free_table( res );

	return flags;
}

int httpChkAdmin( httpd *server ) {
	int flags;

	flags = httpAuthFlags( server, "RA3 Admin" );

	if ( flags < 0 ) {
		return flags;
	}

	if ( ( flags & 2 ) == 0 || ( flags & 1 ) == 0 ) {
		httpdForceAuthenticate( server, "RA3 Admin" );
		httpdOutput( server, "Authentication failure." );
		return -1;
	}

	return 0;
}

void httpServer() {
	char homepath[512];
	char game[128];
	int ret;

	ret = 0;

	G_GetCvarMutex( &fs_homepath );
	strncpy( homepath, fs_homepath.string, sizeof( homepath ) );
	G_ReleaseCvarMutex( &fs_homepath );

	G_GetCvarMutex( &fs_game );
	strncpy( game, fs_game.string, sizeof( game ) );
	G_ReleaseCvarMutex( &fs_game );

	G_GetCvarMutex( &net_port );
	G_GetMutex( &httpdServerMutex );
	httpdServer = httpdCreate( NULL, net_port.integer );
	G_ReleaseMutex( &httpdServerMutex );
	G_ReleaseCvarMutex( &net_port );

	if ( !httpdServer ) {
		G_Printf( "Error starting HTTPD.\n" );
		pthread_exit( NULL );
	}

	if ( !G_OpenDB( &httpdDB ) ) {
		G_Printf( "Error opening db from HTTPD thread.\n" );
		G_GetMutex( &httpdServerMutex );
		httpdDestroy( httpdServer );
		G_ReleaseMutex( &httpdServerMutex );
		pthread_exit( NULL );
	}

	G_GetMutex( &httpdServerMutex );
	httpdSetFileBase( httpdServer, homepath );
	httpdAddWildcardContent( httpdServer, "/", NULL, "html/" );
	httpdAddWildcardContent( httpdServer, "/admin/", httpChkAdmin, "html/admin/" );
	httpdAddWildcardContent( httpdServer, "/logs/pb/svss/", NULL, "pb/svss/" );
	G_ReleaseMutex( &httpdServerMutex );

	G_GetMutex( &httpdInitMutex );
	httpdInitComplete = 1;
	G_ReleaseMutex( &httpdInitMutex );

	while ( ret == 0 ) {
		G_GetMutex( &threadQuitMutex );
		ret = threadQuit;
		G_ReleaseMutex( &threadQuitMutex );

		if ( ret ) {
			sqlite3_close( httpdDB );

			G_GetMutex( &httpdServerMutex );
			httpdDestroy( httpdServer );
			G_ReleaseMutex( &httpdServerMutex );

			pthread_exit( NULL );
		}

		usleep( 1000 );

		G_GetMutex( &httpdServerMutex );
		if ( httpdGetConnection( httpdServer, 0 ) <= 0 ) {
			G_ReleaseMutex( &httpdServerMutex );
		} else {
			if ( httpdReadRequest( httpdServer ) < 0 ) {
				httpdEndRequest( httpdServer );
				G_ReleaseMutex( &httpdServerMutex );
			} else {
				httpdProcessRequest( httpdServer );
				httpdEndRequest( httpdServer );
				G_ReleaseMutex( &httpdServerMutex );
			}
		}
	}

	sqlite3_close( httpdDB );

	httpdDestroy( httpdServer );
	httpdServer = NULL;
}

#endif
