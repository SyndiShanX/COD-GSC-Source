/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\gametypes\zm_rb_startroom_sat.gsc
***********************************************************/

#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\gametypes\zm_rb.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\hud_message;

#namespace zm_rb_startroom_sat;

function private autoexec __init__system__() {
  system::register(#"zm_rb_startroom_sat", undefined, &pre_main, &post_main);
}

function main() {
  if(!function_ff7e104d858c9c3c()) {
    return;
  }

  zm_rb::main();
  level thread function_5e6c1bbf08406e7c();
  level thread function_49f9310474109401();
}

function private pre_main() {
  if(!function_ff7e104d858c9c3c()) {
    return;
  }

  iprintlnbold("<dev string:x24>");

  level.var_2877abcdb93fa63e = 1;
  level.var_6f7c74f0631d7019 = 1;
  level.var_96d4f8dc0c3cfea3 = 1;
  level.var_f26901c860968ae9 = 1;
  level.var_9317e385dbcadec8 = 1;
}

function private post_main() {
  if(!function_ff7e104d858c9c3c()) {
    return;
  }

  iprintlnbold("<dev string:x3e>");

  level.var_5542fc8f8eafa0c0 = 1;
}

function function_ff7e104d858c9c3c() {
  return game_utility::getgametype() == "zm_rb_startroom";
}

function private function_5e6c1bbf08406e7c() {
  level utility::flag_wait("begin_round_logic");

  foreach(player in level.players) {
    player thread hud_message::showsplash(#"zm_rb_startroom_sat");
  }
}

function function_7ff4cf75757ec51() {
  level thread function_49f9310474109401();
}

function private function_49f9310474109401() {
  utility::flag_wait("begin_round_logic");

  if(!level.gametypebundle.var_72ac15a3b4f37f80) {
    var_609b50508c1ded90 = getEntArray("trial_col", #targetname);

    foreach(col in var_609b50508c1ded90) {
      col connectpaths();
      col delete();
    }
  }

  wait 2;

  foreach(var_c1431bb87d1ae18f in level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578) {
    if(isent(var_c1431bb87d1ae18f.var_c49e04563a0b7245) && !function_b60e28e65c27b8f8(var_c1431bb87d1ae18f.var_c49e04563a0b7245.origin)) {
      var_c1431bb87d1ae18f.var_c49e04563a0b7245 delete();

      if(isDefined(var_c1431bb87d1ae18f.var_38ab0335efaa5fa5)) {
        var_c1431bb87d1ae18f.var_38ab0335efaa5fa5 freescriptable();
      }
    }

    if(var_c1431bb87d1ae18f.var_38ab0335efaa5fa5 isscriptableinstance() && !function_b60e28e65c27b8f8(var_c1431bb87d1ae18f.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3.origin)) {
      var_c1431bb87d1ae18f.var_38ab0335efaa5fa5 notify(#"death");
      var_c1431bb87d1ae18f.var_38ab0335efaa5fa5 freescriptable();
    }
  }

  foreach(var_9a94a9bcfed18f96 in level.var_52e94a468e66d601) {
    if(level.var_14327a33af94412c) {
      continue;
    }

    if(isDefined(var_9a94a9bcfed18f96.script_index)) {
      continue;
    }

    if(isent(var_9a94a9bcfed18f96.var_ed56d91af64d44bc) && !function_b60e28e65c27b8f8(var_9a94a9bcfed18f96.var_ed56d91af64d44bc.origin)) {
      var_9a94a9bcfed18f96.var_ed56d91af64d44bc delete();
    }
  }

  foreach(var_f0002655f63dc881 in level.var_e0910c7bd4aab6fc) {
    if(isDefined(var_f0002655f63dc881.script_index)) {
      continue;
    }

    if(isDefined(var_f0002655f63dc881.var_31b963920e4331f3) && !function_b60e28e65c27b8f8(var_f0002655f63dc881.var_31b963920e4331f3.origin)) {
      var_f0002655f63dc881.var_31b963920e4331f3 notify(#"death");
      var_f0002655f63dc881.var_31b963920e4331f3 freescriptable();
    }
  }

  foreach(var_4476cce099ed5a9d in level.var_fa3dd255ec3da526) {
    if(isDefined(var_4476cce099ed5a9d.script_index)) {
      continue;
    }

    if(isent(var_4476cce099ed5a9d.var_7fac639c5e7fd54) && !function_b60e28e65c27b8f8(var_4476cce099ed5a9d.var_7fac639c5e7fd54.origin)) {
      var_4476cce099ed5a9d.var_7fac639c5e7fd54 delete();
    }
  }

  var_75ef6540d6776b8a = utility::getStructArray("fasttravel_trigger", "targetname");

  foreach(var_a4230a05293deb61 in var_75ef6540d6776b8a) {
    if(isDefined(var_a4230a05293deb61.var_b50fe595384d7c4f)) {
      var_a4230a05293deb61.var_b50fe595384d7c4f utility::function_7c10ea82c1e305b8("icon", "idle");
    }
  }

  var_49d6c64734275078 = utility::getStructArray("zm_fasttravel", "targetname");

  foreach(var_a4230a05293deb61 in var_49d6c64734275078) {
    if(isDefined(var_a4230a05293deb61.var_b50fe595384d7c4f)) {
      var_a4230a05293deb61.var_b50fe595384d7c4f utility::function_7c10ea82c1e305b8("icon", "idle");
      var_a4230a05293deb61.var_b50fe595384d7c4f freescriptable();
    }
  }

  var_29dee4dd5bc6e9a0 = getentitylessscriptablearray("zm_jumppad", #targetname);

  foreach(var_47aa52fbfb03fb03 in var_29dee4dd5bc6e9a0) {
    var_47aa52fbfb03fb03 utility::function_7c10ea82c1e305b8("ping", "off");
  }

  foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
    if(isDefined(var_349a0723ed9ac19c.script_index)) {
      continue;
    }

    if(isent(var_349a0723ed9ac19c.mdl_magicbox) && !function_b60e28e65c27b8f8(var_349a0723ed9ac19c.mdl_magicbox.origin)) {
      var_349a0723ed9ac19c.mdl_magicbox delete();
    }
  }

  var_a95a46535e73530d = [];

  for(i = 0; i < level.var_1bbb5557537e2c0c.size; i++) {
    if(level.var_1bbb5557537e2c0c[i].mdl_magicbox) {
      var_a95a46535e73530d[var_a95a46535e73530d.size] = level.var_1bbb5557537e2c0c[i];
    }
  }

  level.var_1bbb5557537e2c0c = var_a95a46535e73530d;

  if(level.var_1bbb5557537e2c0c.size) {
    level.var_e0e84452fe117b5f[level.var_1bbb5557537e2c0c[0].var_93e4a0a8514ca47e] = level.var_1bbb5557537e2c0c;
  }

  foreach(var_7de2633c8a3d7f29 in level.var_db52bcfd04d45a7a) {
    if(isDefined(var_7de2633c8a3d7f29.script_index)) {
      continue;
    }

    if(isent(var_7de2633c8a3d7f29.var_370acb837a3a86c3) && !function_b60e28e65c27b8f8(var_7de2633c8a3d7f29.var_370acb837a3a86c3.origin)) {
      var_7de2633c8a3d7f29.var_370acb837a3a86c3 delete();
    }
  }

  foreach(s_perk_machine in level.var_2ad433898c7f6057) {
    if(isDefined(s_perk_machine.script_index) || s_perk_machine.var_646a6e83c12f8d37) {
      continue;
    }

    if(isDefined(s_perk_machine.var_b69810c6c14b1634) && (isent(s_perk_machine.var_b69810c6c14b1634) || s_perk_machine.var_b69810c6c14b1634 isscriptableinstance()) && !function_b60e28e65c27b8f8(s_perk_machine.var_b69810c6c14b1634.origin)) {
      if(isDefined(s_perk_machine.var_b69810c6c14b1634.var_5f3364830d0296e0)) {
        s_perk_machine.var_b69810c6c14b1634.var_5f3364830d0296e0 delete();
      }

      if(isent(s_perk_machine.var_b69810c6c14b1634)) {
        s_perk_machine.var_b69810c6c14b1634 delete();
        continue;
      }

      s_perk_machine.var_b69810c6c14b1634 notify(#"death");
      s_perk_machine.var_b69810c6c14b1634 freescriptable();
    }
  }

  foreach(var_f5d93163bb80f7b in level.var_f301c0b95ea728e2) {
    if(isarray(var_f5d93163bb80f7b.var_8cb293bbcf96b67)) {
      foreach(var_a9ab262ee35321f8 in var_f5d93163bb80f7b.var_8cb293bbcf96b67) {
        if(isDefined(var_a9ab262ee35321f8.interact) && !function_b60e28e65c27b8f8(var_a9ab262ee35321f8.interact.origin)) {
          var_a9ab262ee35321f8.interact notify(#"death");
          var_a9ab262ee35321f8.interact freescriptable();

          if(isDefined(var_f5d93163bb80f7b.var_44cba97e36ae42be)) {
            var_f5d93163bb80f7b.var_44cba97e36ae42be notify(#"death");
            var_f5d93163bb80f7b.var_44cba97e36ae42be freescriptable();
          }
        }

        if(isDefined(var_a9ab262ee35321f8.var_8622ed559ae149a4) && !function_b60e28e65c27b8f8(var_a9ab262ee35321f8.var_8622ed559ae149a4.origin)) {
          var_a9ab262ee35321f8.var_8622ed559ae149a4 notify(#"death");
          var_a9ab262ee35321f8.var_8622ed559ae149a4 freescriptable();
        }

        if(isDefined(var_a9ab262ee35321f8.var_a7053a7fb8126dca) && !function_b60e28e65c27b8f8(var_a9ab262ee35321f8.var_a7053a7fb8126dca.origin)) {
          var_a9ab262ee35321f8.var_a7053a7fb8126dca notify(#"death");
          var_a9ab262ee35321f8.var_a7053a7fb8126dca freescriptable();
        }
      }
    }

    if(isarray(var_f5d93163bb80f7b.var_243a1acc47edb76)) {
      foreach(var_48fb688db8815cc1 in var_f5d93163bb80f7b.var_243a1acc47edb76) {
        if(isent(var_48fb688db8815cc1.var_7aec9808165fa725) && !function_b60e28e65c27b8f8(var_48fb688db8815cc1.var_7aec9808165fa725.origin)) {
          var_48fb688db8815cc1.var_7aec9808165fa725 delete();
        }
      }
    }

    if(isarray(var_f5d93163bb80f7b.var_8f7b30ae6520029c)) {
      foreach(minimap_icon in var_f5d93163bb80f7b.var_8f7b30ae6520029c) {
        if(isDefined(minimap_icon) && minimap_icon isscriptableinstance() && !function_b60e28e65c27b8f8(minimap_icon.origin)) {
          minimap_icon notify(#"death");
          minimap_icon freescriptable();
        }
      }
    }
  }

  foreach(var_a3fd7ce2bdb77a32 in level.var_caf65b937e9cbfaf) {
    if(isDefined(var_a3fd7ce2bdb77a32.script_index)) {
      continue;
    }

    if(isDefined(var_a3fd7ce2bdb77a32.var_f9b6c5834058f21c)) {
      offset = (30, 0, 0);
      var_d226408b94784d5d = var_a3fd7ce2bdb77a32.var_f9b6c5834058f21c.origin + offset;

      if(!function_b60e28e65c27b8f8(var_d226408b94784d5d)) {
        var_a3fd7ce2bdb77a32.var_f9b6c5834058f21c notify(#"death");
        var_a3fd7ce2bdb77a32.var_f9b6c5834058f21c freescriptable();
      }
    }
  }

  ascender_scriptables = getscriptablearray("zm_forcefield_ziplines", #script_noteworthy);

  foreach(ascender in ascender_scriptables) {
    utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", ascender, "icon", 0);
    ascender utility::function_7c10ea82c1e305b8("icon", "hide");
  }

  var_43eac7f295613040 = getentitylessscriptablearray("scriptable_military_ascendertop_heavy_zm", #classname);

  foreach(ascender in var_43eac7f295613040) {
    ascender setscriptablepartstate("top", "off");
  }

  logstring("===ZM StartRoom Cleanup Unused Done");
}

function private function_b60e28e65c27b8f8(v_origin) {
  var_bdac635eb0c0d708 = zone_manager::function_65305a611c6226d9(v_origin);
  var_f8605bb88feff187 = getclosestpointonnavmesh(v_origin);
  var_6dc0e7f9e86600f7 = isDefined(var_f8605bb88feff187) && zone_manager::function_65305a611c6226d9(var_f8605bb88feff187);

  if(var_bdac635eb0c0d708 || var_6dc0e7f9e86600f7) {
    return true;
  }

  return false;
}

function private function_b045395aa92f278a() {
  return false;
}