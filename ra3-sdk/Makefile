.PHONY: default clean makedirs debug

# ------------------------------------------------------------------------------
# targets
# ------------------------------------------------------------------------------

default: debug

clean:
	rm -rf $(OBJDIR)

makedirs:
	mkdir -p $(dir $(TOOLS_OBJ))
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

# ------------------------------------------------------------------------------
# tools rules
# ------------------------------------------------------------------------------

TOOLS_CFLAGS = $(CFLAGS) -DTEMPDIR=\"/tmp\" -DSYSTEM=\"\" -I$(SRCDIR)/tools/lcc/lburg -I$(SRCDIR)/tools/lcc/src

LBURG_SRC = \
  $(SRCDIR)/tools/lcc/lburg/lburg.c \
  $(SRCDIR)/tools/lcc/lburg/gram.c
LBURG_OBJ = $(patsubst $(SRCDIR)/%.c,$(OBJDIR)/%.o,$(LBURG_SRC))
LBURG = $(OBJDIR)/lburg$(BINEXT)

Q3ASM_SRC = \
  $(SRCDIR)/tools/asm/q3asm.c \
  $(SRCDIR)/tools/asm/cmdlib.c
Q3ASM_OBJ = $(patsubst $(SRCDIR)/%.c,$(OBJDIR)/%.o,$(Q3ASM_SRC))
Q3ASM = $(OBJDIR)/q3asm$(BINEXT)

Q3CPP_SRC = \
  $(SRCDIR)/tools/lcc/cpp/cpp.c \
  $(SRCDIR)/tools/lcc/cpp/lex.c \
  $(SRCDIR)/tools/lcc/cpp/nlist.c \
  $(SRCDIR)/tools/lcc/cpp/tokens.c \
  $(SRCDIR)/tools/lcc/cpp/macro.c \
  $(SRCDIR)/tools/lcc/cpp/eval.c \
  $(SRCDIR)/tools/lcc/cpp/include.c \
  $(SRCDIR)/tools/lcc/cpp/hideset.c \
  $(SRCDIR)/tools/lcc/cpp/getopt.c \
  $(SRCDIR)/tools/lcc/cpp/unix.c
Q3CPP_OBJ = $(patsubst $(SRCDIR)/%.c,$(OBJDIR)/%.o,$(Q3CPP_SRC))
Q3CPP = $(OBJDIR)/q3cpp$(BINEXT)

Q3LCC_SRC = \
  $(SRCDIR)/tools/lcc/etc/lcc.c \
  $(SRCDIR)/tools/lcc/etc/bytecode.c
Q3LCC_OBJ = $(patsubst $(SRCDIR)/%.c,$(OBJDIR)/%.o,$(Q3LCC_SRC))
Q3LCC = $(OBJDIR)/q3lcc$(BINEXT)

Q3RCC_SRC = \
  $(SRCDIR)/tools/lcc/src/alloc.o \
  $(SRCDIR)/tools/lcc/src/bind.o \
  $(SRCDIR)/tools/lcc/src/bytecode.o \
  $(SRCDIR)/tools/lcc/src/dag.o \
  $(SRCDIR)/tools/lcc/src/decl.o \
  $(SRCDIR)/tools/lcc/src/enode.o \
  $(SRCDIR)/tools/lcc/src/error.o \
  $(SRCDIR)/tools/lcc/src/event.o \
  $(SRCDIR)/tools/lcc/src/expr.o \
  $(SRCDIR)/tools/lcc/src/gen.o \
  $(SRCDIR)/tools/lcc/src/init.o \
  $(SRCDIR)/tools/lcc/src/inits.o \
  $(SRCDIR)/tools/lcc/src/input.o \
  $(SRCDIR)/tools/lcc/src/lex.o \
  $(SRCDIR)/tools/lcc/src/list.o \
  $(SRCDIR)/tools/lcc/src/main.o \
  $(SRCDIR)/tools/lcc/src/null.o \
  $(SRCDIR)/tools/lcc/src/output.o \
  $(SRCDIR)/tools/lcc/src/prof.o \
  $(SRCDIR)/tools/lcc/src/profio.o \
  $(SRCDIR)/tools/lcc/src/simp.o \
  $(SRCDIR)/tools/lcc/src/stmt.o \
  $(SRCDIR)/tools/lcc/src/string.o \
  $(SRCDIR)/tools/lcc/src/sym.o \
  $(SRCDIR)/tools/lcc/src/symbolic.o \
  $(SRCDIR)/tools/lcc/src/trace.o \
  $(SRCDIR)/tools/lcc/src/tree.o \
  $(SRCDIR)/tools/lcc/src/types.o
Q3RCC_OBJ = $(patsubst $(SRCDIR)/%.c,$(OBJDIR)/%.o,$(Q3RCC_SRC)) $(OBJDIR)/tools/lcc/src/dagcheck.o
Q3RCC = $(OBJDIR)/q3rcc$(BINEXT)

$(OBJDIR)/tools/lcc/src/dagcheck.c: $(SRCDIR)/tools/lcc/src/dagcheck.md $(LBURG)
	$(ECHO) "LBURG $<"
	$(Q)$(LBURG) $< $@

$(OBJDIR)/tools/lcc/src/dagcheck.o: $(OBJDIR)/tools/lcc/src/dagcheck.c
	$(ECHO) "CC $<"
	$(Q)$(CC) $(TOOLS_CFLAGS) -Wno-unused -o $@ -c $<

$(OBJDIR)/tools/%.o: $(SRCDIR)/tools/%.c
	$(ECHO) "CC $<"
	$(Q)$(CC) $(TOOLS_CFLAGS) -o $@ -c $<

$(LBURG): $(LBURG_OBJ)
	$(ECHO) "LD $@"
	$(Q)$(CC) -o $@ $^ $(TOOLS_LDFLAGS)

$(Q3ASM): $(Q3ASM_OBJ)
	$(ECHO) "LD $@"
	$(Q)$(CC) -o $@ $^ $(TOOLS_LDFLAGS)

$(Q3CPP): $(Q3CPP_OBJ)
	$(ECHO) "LD $@"
	$(Q)$(CC) -o $@ $^ $(TOOLS_LDFLAGS)

$(Q3LCC): $(Q3LCC_OBJ) $(Q3CPP) $(Q3RCC)
	$(ECHO) "LD $@"
	$(Q)$(CC) -o $@ $(Q3LCC_OBJ) $(TOOLS_LDFLAGS)

$(Q3RCC): $(Q3RCC_OBJ)
	$(ECHO) "LD $@"
	$(Q)$(CC) -o $@ $^ $(TOOLS_LDFLAGS)

TOOLS_OBJ = $(LBURG_OBJ) $(Q3ASM_OBJ) $(Q3CPP_OBJ) $(Q3LCC_OBJ) $(Q3RCC_OBJ)
TOOLS_DEP = $(patsubst %.o,%.d,$(TOOLS_OBJ))

-include $(TOOLS_DEP)

# ------------------------------------------------------------------------------
# qagame rules
# ------------------------------------------------------------------------------

QAGAME_CFLAGS = -DQAGAME
QAGAME_LDFLAGS =

ifeq ($(ENABLE_VQ3),1)
  QAGAME_CFLAGS += -DVQ3
endif

ifeq ($(ENABLE_QVM),1)
else
  QAGAME_CFLAGS += -fPIC -Werror -Wall
  QAGAME_LDFLAGS += -shared -pthread

  ifeq ($(ENABLE_LINKER_SCRIPT),1)
    QAGAME_LDFLAGS += -T qagamei386.lds -Wl,-Map,$(OBJDIR)/qagamei386.map
  endif

  ifeq ($(CONFIGURATION),debug)
    QAGAME_CFLAGS += -O0
  endif
endif

QAGAME_SRC =

ifneq ($(ENABLE_QVM),1)
QAGAME_SRC += \
  $(SRCDIR)/sqlite/sqlite3.c \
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
  $(SRCDIR)/lua/print.c
endif

QAGAME_SRC += \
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
  $(SRCDIR)/game/g_svcmds.c

ifneq ($(ENABLE_QVM),1)
  QAGAME_SRC += \
    $(SRCDIR)/game/g_syscalls.c
endif

QAGAME_SRC += \
  $(SRCDIR)/game/g_target.c \
  $(SRCDIR)/game/g_team.c \
  $(SRCDIR)/game/g_thread.c \
  $(SRCDIR)/game/g_trigger.c \
  $(SRCDIR)/game/g_unlagged.c \
  $(SRCDIR)/game/g_utils.c \
  $(SRCDIR)/game/g_weapon.c

ifeq ($(ENABLE_QVM),1)
  QAGAME_OBJ = $(patsubst $(SRCDIR)/%.c,$(OBJDIR)/%.asm,$(QAGAME_SRC))

  # vmMain has to be the first function in the file
  QAGAME_TMP := $(filter-out $(OBJDIR)/game/g_main.asm,$(QAGAME_OBJ))
  QAGAME_OBJ = $(OBJDIR)/game/g_main.asm $(QAGAME_TMP)

  QAGAME = $(OBJDIR)/qagame.qvm

  $(OBJDIR)/%.asm: $(SRCDIR)/%.c $(Q3LCC)
		$(ECHO) "CC $<"
		$(Q)$(CC) $(QAGAME_CFLAGS) -MM -MT $@ -MF $(patsubst %.asm,%.d,$@) $<
		$(Q)cd $(dir $<) && $(Q3LCC) $(QAGAME_CFLAGS) -o $@ -c $(notdir $<)

  $(QAGAME): $(QAGAME_OBJ) $(SRCDIR)/game/g_syscalls.asm $(Q3ASM)
		$(ECHO) "LD $@"
		$(Q)$(Q3ASM) -v -o $@ $(QAGAME_OBJ) $(SRCDIR)/game/g_syscalls.asm $(QAGAME_LDFLAGS)
else
  QAGAME_OBJ = $(patsubst $(SRCDIR)/%.c,$(OBJDIR)/%.o,$(QAGAME_SRC))
  QAGAME = $(OBJDIR)/qagamei386$(LIBEXT)

  $(OBJDIR)/%.o: $(SRCDIR)/%.c
		$(ECHO) "CC $<"
		$(Q)cd $(dir $<) && $(CC) $(QAGAME_CFLAGS) -o $@ -c $(notdir $<)

  $(QAGAME): $(QAGAME_OBJ)
		$(ECHO) "LD $@"
		$(Q)$(CC) -o $@ $^ $(QAGAME_LDFLAGS)
endif

QAGAME_DEP = $(patsubst %.asm,%.d,$(patsubst %.o,%.d,$(QAGAME_OBJ)))

-include $(QAGAME_DEP)
