/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4270f9a42eb76d6f.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_8917829bec39bfe7;

function init() {
  level.ztron.worldevent = spawnStruct();

  function_4a6f2460bb0eb9e5();
  level.ztron.worldevent.debuglist = [];
}

function private function_e3433eb53bf06bd7(eventname) {
  activateworldevent(eventname);
  namespace_9b1aa3bb57fcf203::debugmsg("Ztron World Event Activate " + eventname);
  level utility::waittill_any("ztron_game_is_over", "arena_deactivated", "arena_completed", "arena_round_leaving");
  deactivateworldevent(eventname);
  namespace_9b1aa3bb57fcf203::debugmsg("Ztron World Event Deactivate " + eventname);
}

function function_b0d378779942dd03(round_num) {
  switch (round_num) {
    case 2:
      level function_e3433eb53bf06bd7("we_ztron_mid_light");
      break;
    case 3:
      level function_e3433eb53bf06bd7("we_ztron_night_light");
      break;
    default:
      break;
  }
}

function function_8137d21072086004(player_num) {
  activateworldevent("player_spotlight_papa");

  for(i = 1; i <= player_num && i <= 4; i++) {
    activateworldevent("player_spotlight_0" + i);
  }

  level utility::waittill_any("ztron_game_is_over", "ztron_cutscene_world_event_deactive", "arena_deactivated");
  deactivateworldevent("player_spotlight_papa");

  for(i = 1; i <= player_num && i <= 4; i++) {
    deactivateworldevent("player_spotlight_0" + i);
  }
}

function function_e0e05f88577eca1f() {
  self notify(#"hash_842c904c6762f316");
  self endon(#"hash_842c904c6762f316");
  activateworldevent("player_spotlight_camera_shot0");
  level utility::waittill_any("ztron_game_reset", "podiumAllDone");
  deactivateworldevent("player_spotlight_camera_shot0");
}

function function_ad84e488fb9e61d4() {
  self notify(#"hash_e76ecd621aabd872");
  self endon(#"hash_e76ecd621aabd872");
  activateworldevent("player_spotlight_papa_infil");
  level utility::waittill_any("ztron_game_is_over", "silverback_intro_done");
  deactivateworldevent("player_spotlight_papa_infil");
}

function function_c172adbbf64d3c04() {
  self notify(#"hash_34e0271c4bac7f0c");
  self endon(#"hash_34e0271c4bac7f0c");
  activateworldevent("player_spotlight_gspawn_papa");
  level utility::waittill_any("ztron_game_is_over", "silverback_cutscene_done");
  deactivateworldevent("player_spotlight_gspawn_papa");
}

function function_4a6f2460bb0eb9e5() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x39>", "<dev string:x5f>", &function_8ed36e1d5b440b88);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x82>");
  devgui::function_cd4e263c1f3018ae("<dev string:x9d>", "<dev string:xb2>" + "<dev string:xc9>" + "<dev string:xdc>", &function_cef412cfe513d2ea);
  devgui::function_cd4e263c1f3018ae("<dev string:xdf>", "<dev string:xb2>" + "<dev string:xc9>" + "<dev string:xf2>", &function_cef412cfe513d2ea);
  devgui::function_cd4e263c1f3018ae("<dev string:xf5>", "<dev string:xb2>" + "<dev string:x10c>" + "<dev string:xdc>", &function_cef412cfe513d2ea);
  devgui::function_cd4e263c1f3018ae("<dev string:x121>", "<dev string:xb2>" + "<dev string:x10c>" + "<dev string:xf2>", &function_cef412cfe513d2ea);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x136>");
  devgui::function_cd4e263c1f3018ae("<dev string:x155>", "<dev string:xb2>" + "<dev string:x16b>" + "<dev string:xdc>", &function_cef412cfe513d2ea);
  devgui::function_cd4e263c1f3018ae("<dev string:x181>", "<dev string:xb2>" + "<dev string:x16b>" + "<dev string:xf2>", &function_cef412cfe513d2ea);

  for(i = 1; i <= 4; i++) {
    devgui::function_cd4e263c1f3018ae("<dev string:x195>" + i, "<dev string:xb2>" + "<dev string:x1ad>" + i + "<dev string:xdc>", &function_cef412cfe513d2ea);
    devgui::function_cd4e263c1f3018ae("<dev string:x1c0>" + i, "<dev string:xb2>" + "<dev string:x1ad>" + i + "<dev string:xf2>", &function_cef412cfe513d2ea);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x1d6>");
  devgui::function_cd4e263c1f3018ae("<dev string:x1f1>", "<dev string:xb2>" + "<dev string:x208>" + "<dev string:xdc>", &function_cef412cfe513d2ea);
  devgui::function_cd4e263c1f3018ae("<dev string:x226>", "<dev string:xb2>" + "<dev string:x208>" + "<dev string:xf2>", &function_cef412cfe513d2ea);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x23b>");
  devgui::function_cd4e263c1f3018ae("<dev string:x259>", "<dev string:xb2>" + "<dev string:x273>" + "<dev string:xdc>", &function_cef412cfe513d2ea);
  devgui::function_cd4e263c1f3018ae("<dev string:x28f>", "<dev string:xb2>" + "<dev string:x273>" + "<dev string:xf2>", &function_cef412cfe513d2ea);
  devgui::function_cd4e263c1f3018ae("<dev string:x2a7>", "<dev string:xb2>" + "<dev string:x2bf>" + "<dev string:xdc>", &function_cef412cfe513d2ea);
  devgui::function_cd4e263c1f3018ae("<dev string:x2dc>", "<dev string:xb2>" + "<dev string:x2bf>" + "<dev string:xf2>", &function_cef412cfe513d2ea);
  devgui::function_77df7fe7dd273e10();
}

function function_cef412cfe513d2ea(params) {
  event = params[0];
  var_85c3c3127fb51af4 = int(params[1]);

  if(var_85c3c3127fb51af4) {
    activateworldevent(event);
    level.ztron.worldevent.debuglist[level.ztron.worldevent.debuglist.size] = event;
    return;
  }

  deactivateworldevent(event);
  level.ztron.worldevent.debuglist = arrayremove(level.ztron.worldevent.debuglist, event);
}

function function_8ed36e1d5b440b88() {
  foreach(event in level.ztron.worldevent.debuglist) {
    deactivateworldevent(event);
  }

  level.ztron.worldevent.debuglist = [];
}

# /