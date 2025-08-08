OUTPUT_FORMAT("elf32-i386", "elf32-i386", "elf32-i386")
OUTPUT_ARCH(i386)

ENTRY(_start)

SEARCH_DIR("/usr/i486-linux-gnu/lib32"); SEARCH_DIR("/usr/local/lib32"); SEARCH_DIR("/lib32"); SEARCH_DIR("/usr/lib32"); SEARCH_DIR("/usr/i486-linux-gnu/lib"); SEARCH_DIR("/usr/local/lib"); SEARCH_DIR("/lib"); SEARCH_DIR("/usr/lib");

PHDRS
{
  text               PT_LOAD         FILEHDR PHDRS ;
  data               PT_LOAD                       ;
  dynamic            PT_DYNAMIC                    ;
  gnu_eh_frame       PT_GNU_EH_FRAME FLAGS(4)      ;
  gnu_stack          PT_GNU_STACK    FLAGS(6)      ;
}

SECTIONS
{
  /* read-only sections, merged into text segment */
  .hash              0x000000d4 : { *(.hash)          } :text
  .gnu.hash          0x00002e90 : { *(.gnu.hash)      } :text
  .dynsym            0x000061d0 : { *(.dynsym)        } :text
  .dynstr            0x0000d830 : { *(.dynstr)        } :text
  .gnu.version       0x00014dca : { *(.gnu.version)   } :text
  .gnu.version_r     0x00015c98 : { *(.gnu.version_r) } :text
  .rel.dyn           0x00015d48 : {
    *(.rel.text .rel.text.*)
    *(.rel.data.rel.ro*)
    *(.rel.data .rel.data.*)
    *(.rel.got)
  } :text
  .rel.plt           0x00019f48 : { *(.rel.plt)       } :text
  .init              0x0001c6d0 : { KEEP(*(.init))    } :text =0x90909090
  .plt               0x0001c700 : { *(.plt)           } :text
  .text 0x00021620 : {
    . = 0x00021620 - 0x00021620; *crti.o          (.text .text.*);
    . = 0x00021620 - 0x00021620; *crtbeginS.o     (.text .text.*);
    . = 0x000216bc - 0x00021620; */sqlite/*.o     (.text .text.*);
    . = 0x00085958 - 0x00021620; */httpd/*.o      (.text .text.*);
    . = 0x000897d8 - 0x00021620; */lua/*.o        (.text .text.*);
    . = 0x000ad7b8 - 0x00021620; */q_math.o       (.text .text.*);
    . = 0x000af734 - 0x00021620; */q_shared.o     (.text .text.*);
    . = 0x000b1870 - 0x00021620; */ai_chat.o      (.text .text.*);
    . = 0x000b58f4 - 0x00021620; */ai_cmd.o       (.text .text.*);
    . = 0x000ba5b8 - 0x00021620; */ai_dmnet.o     (.text .text.*);
    . = 0x000c214c - 0x00021620; */ai_dmq3.o      (.text .text.*);
    . = 0x000cea24 - 0x00021620; */ai_main.o      (.text .text.*);
    . = 0x000d3314 - 0x00021620; */ai_team.o      (.text .text.*);
    . = 0x000d6910 - 0x00021620; */ai_vcmd.o      (.text .text.*);
    . = 0x000d79e8 - 0x00021620; */arena.o        (.text .text.*);
    . = 0x000e24d0 - 0x00021620; */arenacfg.o     (.text .text.*);
    . = 0x000e5024 - 0x00021620; */arena_common.o (.text .text.*);
    . = 0x000e51e8 - 0x00021620; */bg_lib.o       (.text .text.*);
    . = 0x000e51e8 - 0x00021620; */bg_misc.o      (.text .text.*);
    . = 0x000e6528 - 0x00021620; */bg_pmove.o     (.text .text.*);
    . = 0x000eaad4 - 0x00021620; */bg_slidemove.o (.text .text.*);
    . = 0x000ebcec - 0x00021620; */g_active.o     (.text .text.*);
    . = 0x000ee6e4 - 0x00021620; */g_arenas.o     (.text .text.*);
    . = 0x000ef9f0 - 0x00021620; */g_bot.o        (.text .text.*);
    . = 0x000f203c - 0x00021620; */g_captain.o    (.text .text.*);
    . = 0x000f38d8 - 0x00021620; */g_client.o     (.text .text.*);
    . = 0x000f6ef4 - 0x00021620; */g_cmds.o       (.text .text.*);
    . = 0x000fdc20 - 0x00021620; */g_combat.o     (.text .text.*);
    . = 0x00100308 - 0x00021620; */g_db.o         (.text .text.*);
    . = 0x00100928 - 0x00021620; */g_httpd.o      (.text .text.*);
    . = 0x00100f18 - 0x00021620; */g_items.o      (.text .text.*);
    . = 0x00102980 - 0x00021620; */g_main.o       (.text .text.*);
    . = 0x00106518 - 0x00021620; */g_mem.o        (.text .text.*);
    . = 0x00106630 - 0x00021620; */g_misc.o       (.text .text.*);
    . = 0x00107354 - 0x00021620; */g_missile.o    (.text .text.*);
    . = 0x00109704 - 0x00021620; */g_mover.o      (.text .text.*);
    . = 0x0010d320 - 0x00021620; */g_session.o    (.text .text.*);
    . = 0x0010d7b8 - 0x00021620; */g_spawn.o      (.text .text.*);
    . = 0x0010e354 - 0x00021620; */g_stats.o      (.text .text.*);
    . = 0x00111af0 - 0x00021620; */g_svcmds.o     (.text .text.*);
    . = 0x00113254 - 0x00021620; */g_syscalls.o   (.text .text.*);
    . = 0x00115aec - 0x00021620; */g_target.o     (.text .text.*);
    . = 0x00116bc4 - 0x00021620; */g_team.o       (.text .text.*);
    . = 0x001194a8 - 0x00021620; */g_thread.o     (.text .text.*);
    . = 0x00119af4 - 0x00021620; */g_trigger.o    (.text .text.*);
    . = 0x0011abc8 - 0x00021620; */g_unlagged.o   (.text .text.*);
    . = 0x0011caec - 0x00021620; */g_utils.o      (.text .text.*);
    . = 0x0011dee4 - 0x00021620; */g_weapon.o     (.text .text.*);
    . = 0x00120420 - 0x00021620; *di3.o           (.text .text.*);
    . = 0x00120a40 - 0x00021620; *.oS             (.text .text.*);
    . = 0x00120b20 - 0x00021620; *crtendS.o       (.text .text.*);
    . = 0x00120b54 - 0x00021620; *crtn.o          (.text .text.*);
  } :text =0x90909090
  PROVIDE (__etext = .);
  PROVIDE (_etext = .);
  PROVIDE (etext = .);
  .fini              0x00120b54 : { KEEP(*(.fini))    } :text =0x90909090
  .rodata            0x00120b80 : {
    . = 0x00120b80 - 0x00120b80; */sqlite/*.o     (.rodata);
    . = 0x001283c8 - 0x00120b80; */httpd/*.o      (.rodata);
    . = 0x00128860 - 0x00120b80; */lua/*.o        (.rodata);
    . = 0x0012aff0 - 0x00120b80; */q_math.o       (.rodata);
    . = 0x0012b078 - 0x00120b80; */q_shared.o     (.rodata);
    . = 0x0012b2a8 - 0x00120b80; */ai_chat.o      (.rodata);
    . = 0x0012b5c0 - 0x00120b80; */ai_cmd.o       (.rodata);
    . = 0x0012bda8 - 0x00120b80; */ai_dmnet.o     (.rodata);
    . = 0x0012c620 - 0x00120b80; */ai_dmq3.o      (.rodata);
    . = 0x0012cdd0 - 0x00120b80; */ai_main.o      (.rodata);
    . = 0x0012d518 - 0x00120b80; */ai_team.o      (.rodata);
    . = 0x0012d65c - 0x00120b80; */ai_vcmd.o      (.rodata);
    . = 0x0012d760 - 0x00120b80; */arena.o        (.rodata);
    . = 0x0012ea20 - 0x00120b80; */arenacfg.o     (.rodata);
    . = 0x0012ee40 - 0x00120b80; */arena_common.o (.rodata);
    . = 0x0012eeb8 - 0x00120b80; */bg_misc.o      (.rodata);
    . = 0x001303e0 - 0x00120b80; */bg_pmove.o     (.rodata);
    . = 0x00130500 - 0x00120b80; */bg_slidemove.o (.rodata);
    . = 0x00130560 - 0x00120b80; */g_active.o     (.rodata);
    . = 0x00130678 - 0x00120b80; */g_arenas.o     (.rodata);
    . = 0x00130748 - 0x00120b80; */g_bot.o        (.rodata);
    . = 0x00130c24 - 0x00120b80; */g_captain.o    (.rodata);
    . = 0x00130fa0 - 0x00120b80; */g_client.o     (.rodata);
    . = 0x00131580 - 0x00120b80; */g_cmds.o       (.rodata);
    . = 0x001329d0 - 0x00120b80; */g_combat.o     (.rodata);
    . = 0x00132c38 - 0x00120b80; */g_db.o         (.rodata);
    . = 0x00132d50 - 0x00120b80; */g_httpd.o      (.rodata);
    . = 0x00132e48 - 0x00120b80; */g_items.o      (.rodata);
    . = 0x00133014 - 0x00120b80; */g_main.o       (.rodata);
    . = 0x00133cfc - 0x00120b80; */g_mem.o        (.rodata);
    . = 0x00133da0 - 0x00120b80; */g_misc.o       (.rodata);
    . = 0x00133e40 - 0x00120b80; */g_missile.o    (.rodata);
    . = 0x00133ec0 - 0x00120b80; */g_mover.o      (.rodata);
    . = 0x00134188 - 0x00120b80; */g_session.o    (.rodata);
    . = 0x00134208 - 0x00120b80; */g_spawn.o      (.rodata);
    . = 0x00134780 - 0x00120b80; */g_stats.o      (.rodata);
    . = 0x00134e08 - 0x00120b80; */g_svcmds.o     (.rodata);
    . = 0x00135414 - 0x00120b80; */g_syscalls.o   (.rodata);
    . = 0x00135438 - 0x00120b80; */g_target.o     (.rodata);
    . = 0x00135550 - 0x00120b80; */g_team.o       (.rodata);
    . = 0x00135924 - 0x00120b80; */g_thread.o     (.rodata);
    . = 0x001359f0 - 0x00120b80; */g_trigger.o    (.rodata);
    . = 0x00135b30 - 0x00120b80; */g_unlagged.o   (.rodata);
    . = 0x00135d18 - 0x00120b80; */g_utils.o      (.rodata);
    . = 0x00135ee0 - 0x00120b80; */g_weapon.o     (.rodata);
  } :text
  .eh_frame_hdr      0x00135f9c : { *(.eh_frame_hdr)   } :text :gnu_eh_frame
  .eh_frame          0x00135fc8 : { KEEP(*(.eh_frame)) } :text

  /* data sections */
  .ctors             0x00137094 : {
    /* gcc uses crtbegin.o to find the start of the constructors, so we make sure it is first.
       because this is a wildcard, it doesn't matter if the user does not actually link
       against crtbegin.o; the linker won't look for a file to match a wildcard. the wildcard
       also means that it doesn't matter which directory crtbegin.o is in */
    KEEP (*crtbegin.o(.ctors))
    KEEP (*crtbegin?.o(.ctors))
    /* we don't want to include the .ctor section from the crtend.o file until after the sorted
       ctors. the .ctor section from the crtend file contains the end of ctors marker and it
       must be last */
    KEEP (*(EXCLUDE_FILE (*crtend.o *crtend?.o ) .ctors))
    KEEP (*(SORT(.ctors.*)))
    KEEP (*(.ctors))
  } :data
  .dtors             0x0013709c : {
    KEEP (*crtbegin.o(.dtors))
    KEEP (*crtbegin?.o(.dtors))
    KEEP (*(EXCLUDE_FILE (*crtend.o *crtend?.o ) .dtors))
    KEEP (*(SORT(.dtors.*)))
    KEEP (*(.dtors))
  } :data
  .jcr               0x001370a4 : {
    KEEP(*(.jcr))
  } :data
  .data.rel.ro       0x001370c0 : {
    . = 0x001370c0 - 0x001370c0; */sqlite/*.o     (.data.rel.ro.local*);
    . = 0x001376c0 - 0x001370c0; */lua/*.o        (.data.rel.ro.local*);
    . = 0x00137e00 - 0x001370c0; */ai_cmd.o       (.data.rel.ro.local*);
    . = 0x00137e60 - 0x001370c0; */sqlite/*.o     (.data.rel.ro);
    . = 0x001380e0 - 0x001370c0; */lua/*.o        (.data.rel.ro);
  } :data
  .dynamic           0x00138128 : { *(.dynamic)       } :data :dynamic
  .got               0x001381f8 : { *(.got)           } :data
  .got.plt           0x00138694 : { *(.got.plt)       } :data
  .data 0x00139a80 : {
    . = 0x00139a80 - 0x00139a80; *crti.o          (.data .data.rel*);
    . = 0x00139a80 - 0x00139a80; *crtbeginS.o     (.data .data.rel*);
    . = 0x00139aa0 - 0x00139a80; */sqlite/*.o     (.data .data.rel*);
    . = 0x00139d00 - 0x00139a80; */httpd/*.o      (.data .data.rel*);
    . = 0x00139e00 - 0x00139a80; */lua/*.o        (.data .data.rel*);
    . = 0x00139e00 - 0x00139a80; */q_math.o       (.data .data.rel*);
    . = 0x0013a6f8 - 0x00139a80; */q_shared.o     (.data .data.rel*);
    . = 0x0013a6f8 - 0x00139a80; */ai_chat.o      (.data .data.rel*);
    . = 0x0013a708 - 0x00139a80; */ai_cmd.o       (.data .data.rel*);
    . = 0x0013a718 - 0x00139a80; */ai_dmnet.o     (.data .data.rel*);
    . = 0x0013a728 - 0x00139a80; */ai_dmq3.o      (.data .data.rel*);
    . = 0x0013a768 - 0x00139a80; */ai_main.o      (.data .data.rel*);
    . = 0x0013a778 - 0x00139a80; */ai_team.o      (.data .data.rel*);
    . = 0x0013a788 - 0x00139a80; */ai_vcmd.o      (.data .data.rel*);
    . = 0x0013a818 - 0x00139a80; */arena.o        (.data .data.rel*);
    . = 0x0013a840 - 0x00139a80; */arenacfg.o     (.data .data.rel*);
    . = 0x0013a894 - 0x00139a80; */arena_common.o (.data .data.rel*);
    . = 0x0013a8b8 - 0x00139a80; */bg_misc.o      (.data .data.rel*);
    . = 0x0013b1b4 - 0x00139a80; */bg_pmove.o     (.data .data.rel*);
    . = 0x0013b1f4 - 0x00139a80; */bg_slidemove.o (.data .data.rel*);
    . = 0x0013b1f4 - 0x00139a80; */g_active.o     (.data .data.rel*);
    . = 0x0013b210 - 0x00139a80; */g_arenas.o     (.data .data.rel*);
    . = 0x0013b244 - 0x00139a80; */g_bot.o        (.data .data.rel*);
    . = 0x0013b258 - 0x00139a80; */g_captain.o    (.data .data.rel*);
    . = 0x0013b268 - 0x00139a80; */g_client.o     (.data .data.rel*);
    . = 0x0013b290 - 0x00139a80; */g_cmds.o       (.data .data.rel*);
    . = 0x0013b2c0 - 0x00139a80; */g_combat.o     (.data .data.rel*);
    . = 0x0013b340 - 0x00139a80; */g_db.o         (.data .data.rel*);
    . = 0x0013b350 - 0x00139a80; */g_httpd.o      (.data .data.rel*);
    . = 0x0013b360 - 0x00139a80; */g_items.o      (.data .data.rel*);
    . = 0x0013b3c8 - 0x00139a80; */g_main.o       (.data .data.rel*);
    . = 0x0013c1e8 - 0x00139a80; */g_mem.o        (.data .data.rel*);
    . = 0x0013c1f8 - 0x00139a80; */g_misc.o       (.data .data.rel*);
    . = 0x0013c208 - 0x00139a80; */g_missile.o    (.data .data.rel*);
    . = 0x0013c218 - 0x00139a80; */g_mover.o      (.data .data.rel*);
    . = 0x0013c228 - 0x00139a80; */g_session.o    (.data .data.rel*);
    . = 0x0013c240 - 0x00139a80; */g_spawn.o      (.data .data.rel*);
    . = 0x0013c568 - 0x00139a80; */g_stats.o      (.data .data.rel*);
    . = 0x0013c57c - 0x00139a80; */g_svcmds.o     (.data .data.rel*);
    . = 0x0013c58c - 0x00139a80; */g_syscalls.o   (.data .data.rel*);
    . = 0x0013c5a0 - 0x00139a80; */g_target.o     (.data .data.rel*);
    . = 0x0013c5b0 - 0x00139a80; */g_team.o       (.data .data.rel*);
    . = 0x0013c5c0 - 0x00139a80; */g_thread.o     (.data .data.rel*);
    . = 0x0013c608 - 0x00139a80; */g_trigger.o    (.data .data.rel*);
    . = 0x0013c618 - 0x00139a80; */g_unlagged.o   (.data .data.rel*);
    . = 0x0013c628 - 0x00139a80; */g_utils.o      (.data .data.rel*);
    . = 0x0013c668 - 0x00139a80; */g_weapon.o     (.data .data.rel*);
    . = 0x0013c678 - 0x00139a80; *di3.o           (.data .data.rel*);
    . = 0x0013c678 - 0x00139a80; *.oS             (.data .data.rel*);
    . = 0x0013c678 - 0x00139a80; *crtendS.o       (.data .data.rel*);
    . = 0x0013c678 - 0x00139a80; *crtn.o          (.data .data.rel*);
  } :data
  _edata = .; PROVIDE (edata = .);
  __bss_start = .;
  .bss 0x0013c680 : {
    . = 0x0013c680 - 0x0013c680; *crti.o          (.bss);
    . = 0x0013c680 - 0x0013c680; *crtbeginS.o     (.bss);
    . = 0x0013c6a0 - 0x0013c680; */sqlite/*.o     (.bss);
    . = 0x0013cac0 - 0x0013c680; */httpd/*.o      (.bss);
    . = 0x0013f4c0 - 0x0013c680; */lua/*.o        (.bss);
    . = 0x0013f4c0 - 0x0013c680; */q_math.o       (.bss);
    . = 0x0013f500 - 0x0013c680; */q_shared.o     (.bss);
    . = 0x00155860 - 0x0013c680; */ai_chat.o      (.bss);
    . = 0x001559a0 - 0x0013c680; */ai_cmd.o       (.bss);
    . = 0x001559ac - 0x0013c680; */ai_dmnet.o     (.bss);
    . = 0x001559ac - 0x0013c680; */ai_dmq3.o      (.bss);
    . = 0x001559b4 - 0x0013c680; */ai_main.o      (.bss);
    . = 0x001559c0 - 0x0013c680; */ai_team.o      (.bss);
    . = 0x001559cc - 0x0013c680; */ai_vcmd.o      (.bss);
    . = 0x001559cc - 0x0013c680; */arena.o        (.bss);
    . = 0x001559e0 - 0x0013c680; */arenacfg.o     (.bss);
    . = 0x001562a0 - 0x0013c680; */arena_common.o (.bss);
    . = 0x00156320 - 0x0013c680; */bg_misc.o      (.bss);
    . = 0x00156320 - 0x0013c680; */bg_pmove.o     (.bss);
    . = 0x00156340 - 0x0013c680; */bg_slidemove.o (.bss);
    . = 0x00156340 - 0x0013c680; */g_active.o     (.bss);
    . = 0x00156340 - 0x0013c680; */g_arenas.o     (.bss);
    . = 0x00156340 - 0x0013c680; */g_bot.o        (.bss);
    . = 0x001583e0 - 0x0013c680; */g_captain.o    (.bss);
    . = 0x001583e0 - 0x0013c680; */g_client.o     (.bss);
    . = 0x001583e0 - 0x0013c680; */g_cmds.o       (.bss);
    . = 0x001587e0 - 0x0013c680; */g_combat.o     (.bss);
    . = 0x001587e4 - 0x0013c680; */g_db.o         (.bss);
    . = 0x001587e4 - 0x0013c680; */g_httpd.o      (.bss);
    . = 0x00158800 - 0x0013c680; */g_items.o      (.bss);
    . = 0x00158800 - 0x0013c680; */g_main.o       (.bss);
    . = 0x00158800 - 0x0013c680; */g_mem.o        (.bss);
    . = 0x00198820 - 0x0013c680; */g_misc.o       (.bss);
    . = 0x00198820 - 0x0013c680; */g_missile.o    (.bss);
    . = 0x00198820 - 0x0013c680; */g_mover.o      (.bss);
    . = 0x00198820 - 0x0013c680; */g_session.o    (.bss);
    . = 0x00198820 - 0x0013c680; */g_spawn.o      (.bss);
    . = 0x00198820 - 0x0013c680; */g_stats.o      (.bss);
    . = 0x00198820 - 0x0013c680; */g_svcmds.o     (.bss);
    . = 0x0019a924 - 0x0013c680; */g_syscalls.o   (.bss);
    . = 0x0019a924 - 0x0013c680; */g_target.o     (.bss);
    . = 0x0019a924 - 0x0013c680; */g_team.o       (.bss);
    . = 0x0019a924 - 0x0013c680; */g_thread.o     (.bss);
    . = 0x0019a940 - 0x0013c680; */g_trigger.o    (.bss);
    . = 0x0019a940 - 0x0013c680; */g_unlagged.o   (.bss);
    . = 0x0019a940 - 0x0013c680; */g_utils.o      (.bss);
    . = 0x0019bae4 - 0x0013c680; */g_weapon.o     (.bss);
    . = 0x0019bb20 - 0x0013c680; *di3.o           (.bss);
    . = 0x0019bb20 - 0x0013c680; *.oS             (.bss);
    . = 0x0019bb20 - 0x0013c680; *crtendS.o       (.bss);
    . = 0x0019bb20 - 0x0013c680; *crtn.o          (.bss);
    . = 0x0019bb20 - 0x0013c680; *(COMMON);
    /* align here to ensure that the .bss section occupies space up to _end */
    . = ALIGN(. != 0 ? 32 / 8 : 1);
  } :data
  _end = .; PROVIDE (end = .);

  /* debug sections */
  .comment        0 : { *(.comment) }
  .debug_aranges  0 : { *(.debug_aranges) }
  .debug_info     0 : { *(.debug_info .gnu.linkonce.wi.*) }
  .debug_abbrev   0 : { *(.debug_abbrev) }
  .debug_line     0 : { *(.debug_line) }
  .debug_ranges   0 : { *(.debug_ranges) }
}
