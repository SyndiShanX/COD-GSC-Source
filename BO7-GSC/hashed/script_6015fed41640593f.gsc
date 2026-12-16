/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6015fed41640593f.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\callbacks;
#using scripts\common\save;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\flags;

#namespace save;

function private autoexec __init__system__() {
  system::register(#"hash_2495d8f38b7363e4", #"save", &function_cd9abc7feba28ef6, undefined);
}

function private function_cd9abc7feba28ef6() {
  level.coop_reload = getdvarint(@ "ob_sm_reload", 0);
  setDvar(@ "ob_sm_reload", 0);

  switch (level.coop_reload) {
    case 0:
    case 2:
      function_a78984fb8b6cc983(#"transient");
      break;
  }

  if(level.coop_reload == 1 && isDefined(level.var_10459e4184c44ea4)) {
    function_bc5c3d231d744203();
    level thread[[level.var_10459e4184c44ea4]]();
  }

  level callback::add(#"player_connect", &function_6db38c6a0761e11b);

  if(level.coop_reload != 0) {
    level.var_8671749938fb45db = 1;
    level utility::flag_set("bink_complete");
    level utility::flag_set("squad_play_begin");
    level thread function_1840d61937d17bec();
    return;
  }

  setDvar(@ "hash_c13903c5a48147e3", 1);
}

function private function_bc5c3d231d744203() {
  flags::function_3e5944c25de5ff61();
}

function private function_1840d61937d17bec() {
  assert(level.coop_reload != 0);
  coop::player_ready_check(undefined, 0, 0);

  foreach(player in level.players) {
    if(!isPlayer(player)) {
      continue;
    }

    player utility::ent_flag_set("bink_complete");
    player utility::ent_flag_set("squad_play_begin");
    squad = teams::function_72b89edf6b47c40a(player);
    squad utility::ent_flag_set("bink_complete");
    squad utility::ent_flag_set("squad_play_begin");
  }

  thread sm_reload_fade_in();
}

function private function_6db38c6a0761e11b(params) {
  if(level.coop_reload) {
    thread function_9fb362b5c2fd6c03();
  }
}

function private function_9fb362b5c2fd6c03() {
  self notify(#"hash_9b04bfc9e9b2dacd");
  self endon(#"hash_9b04bfc9e9b2dacd");
  assert(isPlayer(self));
  player = self;
  player endon(#"hash_7843d437486ef9a", #"disconnect");

  while(true) {
    player thread coop::player_fade_with_shader(1, 0);
    waitframe();
  }
}

function private sm_reload_fade_in() {
  var_4bd1a14bd28b7ce1 = 0;

  while(!var_4bd1a14bd28b7ce1) {
    var_4bd1a14bd28b7ce1 = 1;

    foreach(player in level.players) {
      if(!isPlayer(player)) {
        continue;
      }

      player val::set("sm_reload_fade_in", "show_hud", 0);
      player val::set("sm_reload_fade_in", "freezecontrols", 1);
      player val::set("sm_reload_fade_in", "allow_movement", 0);
      player val::set("sm_reload_fade_in", "ignoreme", 1);
      player val::set("sm_reload_fade_in", "damage", 0);

      if(player.sessionstate != "playing") {
        var_4bd1a14bd28b7ce1 = 0;
      }
    }

    waitframe();
  }

  utility::players_stream_wait(level.players, level.coop_reload == 1 ? 6 : undefined);
  level.coop_reload = 0;

  foreach(player in level.players) {
    if(!isPlayer(player)) {
      continue;
    }

    player setclientdvar(@ "hash_cb4dbcc0d4238fdf", 0);
    player val::reset_all("sm_reload_fade_in");
    player notify(#"hash_7843d437486ef9a");
    player thread coop::player_fade_with_shader(0, 0.5);
  }

  wait 1;
  setDvar(@ "hash_c13903c5a48147e3", 1);
}