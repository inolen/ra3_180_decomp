.PHONY: default clean makedirs debug

# ------------------------------------------------------------------------------
# targets
# ------------------------------------------------------------------------------

default: debug

clean:
	rm -rf $(OBJDIR)

makedirs:
	mkdir -p $(dir $(QAGAME_OBJ))

debug: makedirs
	@$(MAKE) CONFIGURATION=debug $(QAGAME)

# ------------------------------------------------------------------------------
# base rules
# ------------------------------------------------------------------------------

SRCDIR = $(CURDIR)/code
OBJDIR = $(CURDIR)/build
BINEXT =
LIBEXT = .so

CFLAGS = -MMD -fPIC -fstrict-aliasing -fstack-protector -march=i486 -mtune=generic
LDFLAGS = -shared -ldl -Wl,--hash-style=both

ifeq ($(V),1)
ECHO = @:
Q =
else
ECHO = @echo
Q = @
endif

CFLAGS = -MMD -fPIC -Werror -Wall -DQAGAME
LDFLAGS = -shared -pthread

ifneq ($(ENABLE_LINKER_SCRIPT),0)
  LDFLAGS += -T qagamei386.lds -Wl,-Map,$(OBJDIR)/qagamei386.map
endif

ifeq ($(CONFIGURATION),debug)
  CFLAGS += -O0
endif

# ------------------------------------------------------------------------------
# qagame
# ------------------------------------------------------------------------------

QAGAME_SRC = $(SRCDIR)/sqlite/sqlite3.c \
             $(SRCDIR)/httpd/api.c \
             $(SRCDIR)/httpd/ip_acl.c \
             $(SRCDIR)/httpd/protocol.c \
             $(SRCDIR)/lua/lapi.c \
             $(SRCDIR)/lua/lauxlib.c \
             $(SRCDIR)/lua/lbaselib.c \
             $(SRCDIR)/lua/lcode.c \
             $(SRCDIR)/lua/ldblib.c \
             $(SRCDIR)/lua/ldebug.c \
             $(SRCDIR)/lua/ldo.c \
             $(SRCDIR)/lua/ldump.c \
             $(SRCDIR)/lua/lfunc.c \
             $(SRCDIR)/lua/lgc.c \
             $(SRCDIR)/lua/linit.c \
             $(SRCDIR)/lua/liolib.c \
             $(SRCDIR)/lua/llex.c \
             $(SRCDIR)/lua/lmathlib.c \
             $(SRCDIR)/lua/lmem.c \
             $(SRCDIR)/lua/loadlib.c \
             $(SRCDIR)/lua/lobject.c \
             $(SRCDIR)/lua/lopcodes.c \
             $(SRCDIR)/lua/loslib.c \
             $(SRCDIR)/lua/lparser.c \
             $(SRCDIR)/lua/lstate.c \
             $(SRCDIR)/lua/lstring.c \
             $(SRCDIR)/lua/lstrlib.c \
             $(SRCDIR)/lua/ltable.c \
             $(SRCDIR)/lua/ltablib.c \
             $(SRCDIR)/lua/ltm.c \
             $(SRCDIR)/lua/lundump.c \
             $(SRCDIR)/lua/lvm.c \
             $(SRCDIR)/lua/lzio.c \
             $(SRCDIR)/lua/print.c \
             $(SRCDIR)/qcommon/q_math.c \
             $(SRCDIR)/qcommon/q_shared.c \
             $(SRCDIR)/game/ai_chat.c \
             $(SRCDIR)/game/ai_cmd.c \
             $(SRCDIR)/game/ai_dmnet.c \
             $(SRCDIR)/game/ai_dmq3.c \
             $(SRCDIR)/game/ai_main.c \
             $(SRCDIR)/game/ai_team.c \
             $(SRCDIR)/game/ai_vcmd.c \
             $(SRCDIR)/game/arena.c \
             $(SRCDIR)/game/arenacfg.c \
             $(SRCDIR)/game/arena_common.c \
             $(SRCDIR)/game/bg_lib.c \
             $(SRCDIR)/game/bg_misc.c \
             $(SRCDIR)/game/bg_pmove.c \
             $(SRCDIR)/game/bg_slidemove.c \
             $(SRCDIR)/game/g_active.c \
             $(SRCDIR)/game/g_arenas.c \
             $(SRCDIR)/game/g_bot.c \
             $(SRCDIR)/game/g_captain.c \
             $(SRCDIR)/game/g_client.c \
             $(SRCDIR)/game/g_cmds.c \
             $(SRCDIR)/game/g_combat.c \
             $(SRCDIR)/game/g_db.c \
             $(SRCDIR)/game/g_httpd.c \
             $(SRCDIR)/game/g_items.c \
             $(SRCDIR)/game/g_main.c \
             $(SRCDIR)/game/g_mem.c \
             $(SRCDIR)/game/g_misc.c \
             $(SRCDIR)/game/g_missile.c \
             $(SRCDIR)/game/g_mover.c \
             $(SRCDIR)/game/g_session.c \
             $(SRCDIR)/game/g_spawn.c \
             $(SRCDIR)/game/g_stats.c \
             $(SRCDIR)/game/g_svcmds.c \
             $(SRCDIR)/game/g_syscalls.c \
             $(SRCDIR)/game/g_target.c \
             $(SRCDIR)/game/g_team.c \
             $(SRCDIR)/game/g_thread.c \
             $(SRCDIR)/game/g_trigger.c \
             $(SRCDIR)/game/g_unlagged.c \
             $(SRCDIR)/game/g_utils.c \
             $(SRCDIR)/game/g_weapon.c
QAGAME_OBJ = $(patsubst $(SRCDIR)/%.c,$(OBJDIR)/%.o,$(QAGAME_SRC))
QAGAME = $(OBJDIR)/qagamei386.so

# use cd / notdir so the __FILE__ macro matches
$(OBJDIR)/%.o: $(SRCDIR)/%.c
	cd $(dir $<) && $(CC) $(CFLAGS) -o $@ -c $(notdir $<)
	$(ECHO) "CC $<"

$(QAGAME): $(QAGAME_OBJ)
	$(Q)$(CC) -o $@ $^ $(LDFLAGS)
	$(ECHO) "CC $<"

QAGAME_DEP = $(patsubst %.o,%.d,$(QAGAME_OBJ))

-include $(QAGAME_DEP)
