/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_34601864b5716bc8.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_ncfdpedestal.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_audio.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;

#namespace namespace_8092b6e1b66e108;

function private autoexec __init__system__() {
  system::register(#"hash_69961a7d78aa8297", undefined, undefined, &post_init);
}

function post_init() {
  if(!getdvarint(@ "hash_1339f37dad46cdfd", 0)) {
    return;
  }

  if(game_utility::function_21211f3255f8ea58()) {
    return;
  }

  level._effect["ee_grp_clg_ring"] = loadfxasset("vfx_t10_levels_zm_jade_parachute_rings_loop");
  level._effect["ee_grp_clg_bunny_cover"] = loadfxasset("vfx_sat_levels_zm_firefly_fog_spawning");
  level._effect["ee_grp_clg_bunny_reward"] = loadfxasset("vfx_t10_levels_zm_garnet_bunny_bowling_dance_loop");
  level._effect["ee_grp_clg_ring_spawn"] = loadfxasset("vfx_t10_levels_zm_jade_parachute_rings_spawn");
  zm_quest::register_quest_step(#"hash_ee671a1fa81f1a29", #"hash_59ba6dd27ad7c819", &function_bd96cd307fa83ede, &function_c6ff246bf09f7d8f);
  zm_quest::register_quest_step(#"hash_ee671a1fa81f1a29", #"hash_d426b1ba32d8a517", &function_90e6c1b5ef368f84, &function_bad974d430c78e21);
  zm_quest::register_quest_step(#"hash_ee671a1fa81f1a29", #"hash_7d1094ab83857d67", &function_866326a2ecc5106, &function_904ba28ac90ca2ed);
  level utility::flag_wait_all("zm_sat_scarab_ee_grp_challenge_cs_completed", "zm_quest_initialized", "scriptables_ready", "begin_round_logic");
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_ee671a1fa81f1a29");
  level callback::add("on_round_start", &on_round_start);
  level callback::add(#"player_connect", &on_player_connect);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_18c52c6a6f5a606", &function_ba24ec3b8e7d2f53);

  foreach(p in level.players) {
    p callback::add(#"hash_db23ebf23acc8885", &function_4b6cf7411e65974d);
  }

  level thread init_debug();
}

function on_round_start(params) {
  level notify(#"hash_72a543330d5b7560");
}

function on_player_connect(params) {
  callback::add(#"hash_db23ebf23acc8885", &function_4b6cf7411e65974d);
}

function function_4b6cf7411e65974d(params) {
  level endon(#"game_ended");

  if(isDefined(params.entity) && isDefined(params.entity.interact)) {
    params.entity notify(#"hash_c1be6044b5e414bc");
    params.entity setscriptablepartstate("amb_fx", "off");
    params.entity setscriptablepartstate("kill_fx", "on");
    params.entity moveTo(self gettagorigin("j_spine4"), distance(params.entity.origin, self gettagorigin("j_spine4")) / 1000);
    params.entity waittill(#"movedone");
    params.entity.interact function_ebccf10a0951ec1a(self, 0);
  }
}

function function_bd96cd307fa83ede(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  if(!isDefined(level.var_60a09ca9b9f6e187)) {
    level.var_60a09ca9b9f6e187 = [];
  }

  var_8cf111af46fb156b = utility::getStructArray("ee_grp_bunny_part", "script_noteworthy");

  foreach(loc in var_8cf111af46fb156b) {
    sbl = utility::spawn_model(loc.script_label, loc.origin, loc.angles);
    loc.sbl = sbl;

    if(getdvarint(@ "hash_ed2708c34e34087b", 0)) {
      sbl thread drawsphere();
    }

    level.var_60a09ca9b9f6e187[level.var_60a09ca9b9f6e187.size] = sbl;
    interact = zm_quest::function_91f9590e98d57ff6(sbl.origin, &function_ebccf10a0951ec1a, &function_8430ddd4727558ee);
    interact.owner = sbl;
    sbl.interact = interact;

    if(loc.var_87a166fb93ffbeef == "1") {
      sbl thread function_e6134faf57a42642();
    }
  }

  var_5e5318653005f31e = ["southeast_temple_door_bought", "northeast_temple_door_bought", "zm_sat_scarab_doorbuy_westwing_to_ext_opened", "to_nw_temple_transition_bought", "northwest_temple_door_bought", "southwest_temple_finalroom_door_bought", "southwest_temple_door_bought"];
  level waittill(#"hash_8fe83d562251f39");
  level utility::flag_wait_all_array(var_5e5318653005f31e);
}

function function_c6ff246bf09f7d8f(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {}
}

function function_ebccf10a0951ec1a(player, var_50448a7fd00f496e = 1, var_16e2e30cb3e04c7f = 1) {
  level endon(#"game_ended");
  level.var_60a09ca9b9f6e187 = arrayremove(level.var_60a09ca9b9f6e187, self.owner);

  if(var_50448a7fd00f496e) {
    self.owner setscriptablepartstate("kill_fx", "on");
  }

  waitframe();

  if(self.owner.mover) {
    self.owner.mover delete();
  }

  if(self.owner) {
    self.owner delete();
  }

  if(self) {
    self freescriptable();
  }

  if(player && var_16e2e30cb3e04c7f) {
    player playsoundtoplayer("evt_scarab_peeks_pickup", player);
  }

  if(level.var_60a09ca9b9f6e187.size <= 0) {
    level notify(#"hash_8fe83d562251f39");
  }

  if(!player.var_4bbd724e5e5353db) {
    player.var_4bbd724e5e5353db = 1;
    player thread play_vo("ee_grp_pickup_part", 1);
  }
}

function function_8430ddd4727558ee(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_e6134faf57a42642() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_c1be6044b5e414bc");

  while(true) {
    self movez(10, 2, 0.5, 0.5);
    self waittill(#"movedone");
    self movez(-10, 2, 0.5, 0.5);
    self waittill(#"movedone");
  }
}

function function_90e6c1b5ef368f84(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  utility::flag_wait("begin_round_logic");
  s_spawn_loc = utility::getStruct("ee_grp_clg_bunny_loc_source", "script_noteworthy");

  foreach(player in level.players) {
    player function_ac5583d5a07e152a(s_spawn_loc);
  }

  zm_quest::function_91f9590e98d57ff6(s_spawn_loc.origin, &function_d6f583167535b7a6, &function_def9501371ee287a);
  level waittill(#"hash_ef4a5e031b45685e");
}

function function_bad974d430c78e21(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    utility::flag_wait("begin_round_logic");
    player = level.players[0];

    if(!isDefined(player.var_6668ab8981792f03)) {
      player.var_6668ab8981792f03 = 0;
    }

    player.var_6668ab8981792f03 = zm_quest::function_73720cdf21c3cfd7(#"hash_ee671a1fa81f1a29", #"hash_81a5b51fc8a103eb");

    if(player.var_6668ab8981792f03 >= 3) {
      player.var_6668ab8981792f03 = 3;
      return;
    }

    s_spawn_loc = utility::getStruct("ee_grp_clg_bunny_loc_source", "script_noteworthy");
    player function_ac5583d5a07e152a(s_spawn_loc);
    zm_quest::function_91f9590e98d57ff6(s_spawn_loc.origin, &function_d6f583167535b7a6, &function_def9501371ee287a);
  }
}

function function_ac5583d5a07e152a(s_spawn_loc) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(self.var_533faf8cb5aa4335) {
    return;
  }

  var_70d9d20e5183172d = [#"teamselect", self getentitynumber()];
  sbl = spawnscriptable("sat_zm_scarab_ee_grp_challenge_bunny", s_spawn_loc.origin, s_spawn_loc.angles, undefined, var_70d9d20e5183172d);
  sbl.var_7a65426f252841e7 = 1;
  sbl.owner = self;
  self.var_26e05e8b41abad3 = sbl;

  if(!isDefined(self.var_6668ab8981792f03)) {
    self.var_6668ab8981792f03 = 0;
  }

  fx_tag = utility::spawn_model("tag_origin", self.var_26e05e8b41abad3.origin);
  playfxontagforclients(level._effect["ee_grp_clg_bunny_cover"], fx_tag, "tag_origin", self);
  playsoundatpos(self.origin, "evt_portal_open");
  waitframe();
  fx_tag delete();
}

function function_b063e55da75b8e37() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!self.var_26e05e8b41abad3) {
    return;
  }

  self.var_26e05e8b41abad3 freescriptable();
  fx_tag = utility::spawn_model("tag_origin", self.var_26e05e8b41abad3.origin);
  playfxontagforclients(level._effect["ee_grp_clg_bunny_cover"], fx_tag, "tag_origin", self);
  playsoundatpos(self.origin, "evt_portal_open");
  waitframe();
  fx_tag delete();
}

function function_d6f583167535b7a6(player) {
  if(player.var_533faf8cb5aa4335) {
    return;
  }

  if(!player.var_26e05e8b41abad3) {
    return;
  }

  if(utility::flag("ee_grp_clg_in_busy")) {
    return;
  }

  if(utility::flag("temple_lockdown_active")) {
    return;
  }

  if(player.var_6668ab8981792f03 >= 3) {
    return;
  }

  level thread function_793f11e96e25347c(player.var_26e05e8b41abad3, player);
}

function function_def9501371ee287a(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_793f11e96e25347c(bunny, player) {
  level endon(#"game_ended");

  if(!isDefined(player.var_6668ab8981792f03)) {
    player.var_6668ab8981792f03 = 0;
  }

  player.var_6668ab8981792f03++;

  if(player.var_6668ab8981792f03 > 3) {
    player.var_6668ab8981792f03 = 3;
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_ee671a1fa81f1a29", #"hash_81a5b51fc8a103eb", player.var_6668ab8981792f03);
  var_24dc036a2bd9a4e0 = player equipment_mp::getcurrentequipment("secondary");

  if(var_24dc036a2bd9a4e0 == "equip_grappling_hook" || var_24dc036a2bd9a4e0 == "equip_grappling_hook_upgraded") {
    player namespace_baeab8c4ae88f2f::function_24702cb9e8d5e4ff(undefined);
  } else {
    player notify(#"hash_3dc891bbb01bfa85");
  }

  player thread function_27ab8ff9b59ec6c4();

  foreach(p in level.players) {
    if(p == player) {
      continue;
    }

    p function_b063e55da75b8e37();
  }

  mover = utility::spawn_model("tag_origin", bunny.origin, bunny.angles);
  bunny utility::scriptable_setparententity(mover);
  mover rotateYaw(90, 0.1);
  bunny setscriptablepartstate("base", "active");
  bunny setscriptablepartstate("anim", "dance_one_shot");
  player playsoundtoplayer("evt_sq_bowling_ball_bunny_end_showup_laugh", player);
  mover playSound("evt_scarab_peeks_grp_activate");
  wait 2.6;
  mover delete();
  player thread function_6c5bed0bb81f85bf();
  player thread timeout_watcher();
  player thread function_8b6565d57cd56dc2();
  player thread disconnect_watcher();
  player thread play_vo("ee_grp_start_challenge", 1);
  player thread namespace_baeab8c4ae88f2f::function_8e1671683c63ebb6();
  player namespace_baeab8c4ae88f2f::function_1558d73b5f3de20a(self);
}

function function_6c5bed0bb81f85bf() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"ee_grp_timeout");
  self endon(#"ee_grp_force_quit");
  level.var_b670785523b76244 = gettime();
  thread function_eaa042af68a01da3();
  thread function_a93652c29331c84c();
  utility::waittill_any("ee_grp_timeout", "ee_grp_completed", "ee_grp_force_quit");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_ee671a1fa81f1a29", #"hash_d426b1ba32d8a517");
  zm_quest::function_fb3af5600f6a9441(0, 0, #"hash_ee671a1fa81f1a29", #"hash_d426b1ba32d8a517");

  if(utility::ent_flag("ee_grp_completed")) {
    thread play_vo("ee_grp_complete_challenge", 1);
    spawn_rewards();
    level notify(#"hash_ef4a5e031b45685e");
  }

  thread function_44ac76c9c7a85669();
  s_spawn_loc = utility::getStruct("ee_grp_clg_bunny_loc_source", "script_noteworthy");

  foreach(p in level.players) {
    if(p == self) {
      continue;
    }

    p thread function_ac5583d5a07e152a(s_spawn_loc);
  }
}

function function_a93652c29331c84c() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"ee_grp_timeout");
  self endon(#"ee_grp_force_quit");
  self.var_26e05e8b41abad3.var_a5c53dc1d03c1c0d = undefined;
  self.var_26e05e8b41abad3.var_a5c53dc1d03c1c0d = function_c02acb8ea6313ae8(self);

  while(self.var_26e05e8b41abad3.var_a5c53dc1d03c1c0d) {
    if(distance(self.origin, self.var_26e05e8b41abad3.var_a5c53dc1d03c1c0d.origin) < 142) {
      self.var_26e05e8b41abad3.var_a5c53dc1d03c1c0d = function_c02acb8ea6313ae8(self);

      if(!isDefined(self.var_5c53eb107f4e413c)) {
        self.var_5c53eb107f4e413c = 0;
      }

      self.var_5c53eb107f4e413c += 2.5;
      self playsoundtoplayer("evt_portal_open", self);
    }

    waitframe();
  }

  utility::ent_flag_set("ee_grp_completed");
}

function timeout_watcher() {
  level endon(#"game_ended");
  self endon(#"ee_grp_completed");
  self endon(#"death");
  self endon(#"ee_grp_force_quit");
  self waittill(#"hash_3dc891bbb01bfa85");
  function_2ac06c23f7cb2eaf("ee_grp_timeout");
}

function function_8b6565d57cd56dc2() {
  level endon(#"game_ended");
  self endon(#"ee_grp_completed");
  self endon(#"death");
  self endon(#"ee_grp_timeout");

  while(true) {
    if(utility::flag("temple_lockdown_active")) {
      function_2ac06c23f7cb2eaf("ee_grp_force_quit");
      return;
    }

    waitframe();
  }
}

function disconnect_watcher() {
  level endon(#"game_ended");
  self endon(#"ee_grp_completed");
  self endon(#"ee_grp_timeout");
  self endon(#"ee_grp_force_quit");
  self waittill(#"death_or_disconnect");
  s_spawn_loc = utility::getStruct("ee_grp_clg_bunny_loc_source", "script_noteworthy");

  foreach(p in level.players) {
    p thread function_ac5583d5a07e152a(s_spawn_loc);
  }
}

function function_2ac06c23f7cb2eaf(str_notify) {
  self playsoundtoplayer("evt_ee_fail_stinger", self);

  if(self.var_26e05e8b41abad3 && self.var_26e05e8b41abad3.var_a5c53dc1d03c1c0d && self.var_26e05e8b41abad3.var_a5c53dc1d03c1c0d.fx) {
    killfxontag(level._effect["ee_grp_clg_ring"], self.var_26e05e8b41abad3.var_a5c53dc1d03c1c0d.fx, "tag_origin");
    self.var_26e05e8b41abad3.var_a5c53dc1d03c1c0d.fx delete();
  }

  self notify(str_notify);
  thread function_44ac76c9c7a85669();
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_ee671a1fa81f1a29", #"hash_d426b1ba32d8a517");
  zm_quest::function_fb3af5600f6a9441(0, 0, #"hash_ee671a1fa81f1a29", #"hash_d426b1ba32d8a517");
  s_spawn_loc = utility::getStruct("ee_grp_clg_bunny_loc_source", "script_noteworthy");

  foreach(p in level.players) {
    if(p == self) {
      continue;
    }

    p thread function_ac5583d5a07e152a(s_spawn_loc);
  }
}

function function_eaa042af68a01da3() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"ee_grp_completed");
  self endon(#"ee_grp_force_quit");
  zm_quest::function_fba942a1cfd85f5d(1, 0, #"hash_ee671a1fa81f1a29", #"hash_d426b1ba32d8a517");
  zm_quest::function_fb3af5600f6a9441(2, 0, #"hash_ee671a1fa81f1a29", #"hash_d426b1ba32d8a517");
  thread function_85d30e7e7d1b8f7a();

  while(true) {
    n_time = gettime() - level.var_b670785523b76244;
    zm_quest::function_612a9ad0db22c29c(n_time, 0, #"hash_ee671a1fa81f1a29", #"hash_d426b1ba32d8a517");
    waitframe();
  }
}

function function_85d30e7e7d1b8f7a() {
  level endon(#"game_ended");
  self endon(#"ee_grp_completed");
  self endon(#"death");
  self endon(#"ee_grp_force_quit");
  self endon(#"ee_grp_timeout");

  while(true) {
    self playsoundtoplayer("evt_scarab_grp_timer_1sec", self);
    wait 1;
  }
}

function function_c02acb8ea6313ae8(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  var_1cb69722795c5b7b = player.var_26e05e8b41abad3.var_a5c53dc1d03c1c0d;

  if(!var_1cb69722795c5b7b) {
    var_1cb69722795c5b7b = utility::getStruct("ee_grp_clg_bunny_loc_source", "script_noteworthy");
    var_1cb69722795c5b7b.fx = utility::spawn_model("tag_origin", var_1cb69722795c5b7b.origin, var_1cb69722795c5b7b.angles);
  }

  if(var_1cb69722795c5b7b.fx) {
    killfxontag(level._effect["ee_grp_clg_ring"], var_1cb69722795c5b7b.fx, "tag_origin");
  }

  if(!var_1cb69722795c5b7b.target) {
    return;
  }

  playfxontagforclients(level._effect["ee_grp_clg_ring_spawn"], var_1cb69722795c5b7b.fx, "tag_origin", player);
  waitframe();
  var_1cb69722795c5b7b.fx delete();
  var_a5c53dc1d03c1c0d = utility::getStruct(var_1cb69722795c5b7b.target, "targetname");
  var_a5c53dc1d03c1c0d.fx = utility::spawn_model("tag_origin", var_a5c53dc1d03c1c0d.origin, var_a5c53dc1d03c1c0d.angles + (90, 0, 0));
  var_a5c53dc1d03c1c0d.fx thread function_aead9a0e1dd45198();
  playfxontagforclients(level._effect["ee_grp_clg_ring"], var_a5c53dc1d03c1c0d.fx, "tag_origin", player);
  player.var_26e05e8b41abad3 thread function_834e4131c2eb400a(var_a5c53dc1d03c1c0d);
  return var_a5c53dc1d03c1c0d;
}

function function_aead9a0e1dd45198() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"deleted");
  wait 60;
  killfxontag(level._effect["ee_grp_clg_ring"], self, "tag_origin");
  self delete();
}

function function_834e4131c2eb400a(var_26a94ada39afc288) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"deleted");

  if(self.mover) {
    self.mover delete();
  }

  self notify(#"hash_d7a34a8909e46c64");
  mover = utility::spawn_model("tag_origin", self.origin);
  var_247d22c685c1b9db = var_26a94ada39afc288.origin - mover.origin;
  mover.angles = axistoangles(var_247d22c685c1b9db, vectorcross(var_247d22c685c1b9db, (0, 0, 1)), (0, 0, 1));
  utility::scriptable_clearparententity();
  waitframe();

  if(mover) {
    utility::scriptable_setparententity(mover);
    self.mover = mover;
    time = distance(mover.origin, var_26a94ada39afc288.origin) / 1500;
    mover moveTo(var_26a94ada39afc288.origin, time);
    mover thread utility::play_loop_sound_on_entity("evt_trail_lp");
    mover waittill(#"movedone");
    mover thread utility::stop_loop_sound_on_entity("evt_trail_lp");
    self notify(#"hash_d7a34a8909e46c64");
    utility::scriptable_clearparententity();
    waitframe();

    if(self.mover) {
      self.mover delete();
    }

    waitframe();
    self.angles = var_26a94ada39afc288.angles;
  }
}

function function_44ac76c9c7a85669() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"death_or_disconnect");
  self.var_533faf8cb5aa4335 = 1;
  fx_tag = utility::spawn_model("tag_origin", self.var_26e05e8b41abad3.origin);
  playfxontagforclients(level._effect["ee_grp_clg_bunny_cover"], fx_tag, "tag_origin", self);
  waitframe();
  fx_tag delete();
  function_b063e55da75b8e37();

  while(true) {
    var_80391180372e7df1 = 0;
    level waittill(#"hash_72a543330d5b7560");
    var_80391180372e7df1++;

    if(var_80391180372e7df1 == 1) {
      break;
    }
  }

  self.var_533faf8cb5aa4335 = 0;
  s_spawn_loc = utility::getStruct("ee_grp_clg_bunny_loc_source", "script_noteworthy");

  if(!utility::flag("ee_grp_clg_in_busy") && self.var_6668ab8981792f03 < 3) {
    function_ac5583d5a07e152a(s_spawn_loc);
  }
}

function function_27ab8ff9b59ec6c4() {
  level endon(#"game_ended");
  level utility::flag_set("ee_grp_clg_in_busy");
  utility::waittill_any("ee_grp_timeout", "ee_grp_completed", "ee_grp_force_quit", "death_or_disconnect");
  level utility::flag_clear("ee_grp_clg_in_busy");
}

function spawn_rewards() {
  level endon(#"game_ended");
  self endon(#"death");
  self playsoundtoplayer("evt_sq_bowling_ball_bunny_end_showup_laugh", self);
  var_92fd1c1cc6493443 = utility::function_6f5d2e1f1ff70482(gettime() - level.var_b670785523b76244);
  var_c79b5c44e51125e0 = utility::getStruct("ee_grp_clg_rwd_loc_start", "script_noteworthy");
  var_e9b40caab3ce7ddf = utility::getStruct("ee_grp_clg_rwd_loc_end", "script_noteworthy").origin;

  if(var_92fd1c1cc6493443 < 60) {
    level utility::callsharedfunc(#"zombie_challenges", #"hash_1ecbe1cb707c4156", #"hash_7f142f510dae3c5f", [self]);
  }

  if(self && self.var_26e05e8b41abad3) {
    self.var_26e05e8b41abad3 utility::scriptable_clearparententity();
    self.var_26e05e8b41abad3.origin = var_c79b5c44e51125e0.origin;
    self.var_26e05e8b41abad3.angles = var_c79b5c44e51125e0.angles;
    self.var_26e05e8b41abad3 setscriptablepartstate("anim", "dance_loop");
  }

  fx_tag = utility::spawn_model("tag_origin", var_c79b5c44e51125e0.origin + (0, 0, 8));
  playfxontagforclients(level._effect["ee_grp_clg_bunny_reward"], fx_tag, "tag_origin", self);
  wait 6;
  playfxontagforclients(level._effect["ee_grp_clg_bunny_cover"], fx_tag, "tag_origin", self);
  stopFXOnTag(level._effect["ee_grp_clg_bunny_reward"], fx_tag, "tag_origin");
  self playsoundtoplayer("evt_ee_complete_success_stinger", self);
  waitframe();
  fx_tag delete();

  if(!isDefined(self)) {
    return;
  }

  function_b063e55da75b8e37();
  var_d247615ce2878f0f = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_grp_challenge_rwd_mustdrop", "default");

  for(i = 0; i < var_d247615ce2878f0f.size; i++) {
    if(var_d247615ce2878f0f[i]) {
      random_point = getrandomnavpoint(var_e9b40caab3ce7ddf, 100) + (0, 0, 4);
      common_item::function_47324f290423b2d1(var_d247615ce2878f0f[i], var_c79b5c44e51125e0.origin, random_point, undefined, 1);
      wait 0.1;
    }
  }

  var_57c98234a2d21fb3 = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_grp_challenge_rwd_low", "default");

  if(var_92fd1c1cc6493443 < 60) {
    var_57c98234a2d21fb3 = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_grp_challenge_rwd_high", "default");

    if(!isDefined(self.var_2dc35ba786606f7c)) {
      self.var_2dc35ba786606f7c = 0;
    }

    self.var_2dc35ba786606f7c++;

    if(self.var_2dc35ba786606f7c == 2) {
      if(!level utility::flag("oscar_helmet_has_dropped")) {
        level utility::flag_set("oscar_helmet_has_dropped");
        random_point = getrandomnavpoint(var_e9b40caab3ce7ddf, 100) + (0, 0, 4);
        var_de207c6d151c8ed6 = zm_quest::function_ad467a9e3a104c8e(random_point, (0, 0, 0), %"hash_47c51773059c4144");

        if(var_de207c6d151c8ed6) {
          var_de207c6d151c8ed6 thread function_3301ad4fa77ed470();
        }
      }
    }
  }

  if(level.var_20482a34a823e14c) {
    random_point = getrandomnavpoint(var_e9b40caab3ce7ddf, 100) + (0, 0, 4);
    var_de207c6d151c8ed6 = zm_quest::function_ad467a9e3a104c8e(random_point, (0, 0, 0), %"hash_47c51773059c4144");

    if(var_de207c6d151c8ed6) {
      var_de207c6d151c8ed6 thread function_3301ad4fa77ed470();
    }
  }

  for(i = 0; i < var_57c98234a2d21fb3.size; i++) {
    if(var_57c98234a2d21fb3[i]) {
      random_point = getrandomnavpoint(var_e9b40caab3ce7ddf, 100) + (0, 0, 4);
      common_item::function_47324f290423b2d1(var_57c98234a2d21fb3[i], var_e9b40caab3ce7ddf, random_point, undefined, 1);
      wait 0.1;
    }
  }
}

function function_3301ad4fa77ed470() {
  level endon(#"game_ended");
  var_b8a07733061d9ee4 = utility::spawn_model("tag_origin", self.origin);
  localangles = combineangles(invertangles(var_b8a07733061d9ee4.angles), self.angles);
  localorigin = rotatevectorinverted(self.origin - var_b8a07733061d9ee4.origin, var_b8a07733061d9ee4.origin);
  self scriptablesetparententity(var_b8a07733061d9ee4, localorigin, localangles);
  var_b8a07733061d9ee4 bobbing((0, 0, 1), 3, 3);
  thread utility::delete_on_death(var_b8a07733061d9ee4);
}

function private function_ba24ec3b8e7d2f53(params) {
  level notify(#"hash_8fe83d562251f39");
}

function function_866326a2ecc5106(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  iprintln("Following attempts start");
}

function function_904ba28ac90ca2ed(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {}
}

function play_vo(var_5b9974b3989bb6b2, var_1fc51011987c93fe) {
  level endon(#"game_ended");

  if(namespace_4bd7ea240277214e::function_7606443c19ef441e()) {
    return;
  }

  var_d737580b6b81a394 = "";

  if(var_1fc51011987c93fe) {
    var_d737580b6b81a394 = #"bc_flavor_player_positive";
  } else {
    var_d737580b6b81a394 = #"bc_flavor_player_negative";
  }

  utility::flag_set("scarab_mq_vo_playing");
  wait 0.5;

  if(self) {
    zm_vo::function_8c1a12974bd11f01(var_5b9974b3989bb6b2, var_d737580b6b81a394);
  }

  utility::flag_clear("scarab_mq_vo_playing");
}

function init_debug() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f>", "<dev string:x3f>", &function_d9e438665d9c8640);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x50>", "<dev string:x50>", &function_20482a34a823e14c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x68>", "<dev string:x68>", &function_55354c7fe925680e);
  devgui::function_77df7fe7dd273e10();
}

function function_55354c7fe925680e() {
  random_point = getrandomnavpoint(level.players[0].origin, 100) + (0, 0, 4);
  var_de207c6d151c8ed6 = zm_quest::function_ad467a9e3a104c8e(random_point, (0, 0, 0), %"hash_47c51773059c4144");

  if(var_de207c6d151c8ed6) {
    var_de207c6d151c8ed6 thread function_3301ad4fa77ed470();
  }
}

function function_20482a34a823e14c() {
  level.var_20482a34a823e14c = 1;
}

function drawsphere() {
  self notify(#"hash_b23cd7b2da9dc130");
  self endon(#"hash_b23cd7b2da9dc130");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    color = (1, 1, 1);
    sphere(self.origin, 20, color, 0);
    waitframe();
  }
}

function function_f48ac6017077819a() {
  level endon(#"game_ended");
  level endon(#"hash_ef4a5e031b45685e");

  while(true) {
    iprintln(utility::function_6f5d2e1f1ff70482(gettime() - level.var_b670785523b76244));
    wait 1;
  }
}

function function_d9e438665d9c8640() {
  level utility::flag_set("<dev string:x7b>");
}

# /