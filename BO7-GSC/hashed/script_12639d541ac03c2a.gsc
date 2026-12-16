/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_12639d541ac03c2a.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_407972ed40797fe5;
#using script_4270f9a42eb76d6f;
#using script_456cc4da5869140b;
#using script_46a67238111daff0;
#using script_4ce55cfc81c444ad;
#using script_4f9ce8d249a99f4a;
#using script_5151aa1c43d055dc;
#using script_6137b1347e4f3445;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_a02b668c99bfde1;

function private autoexec __init__system__() {
  system::register(#"island", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("island", &function_99e1cb52b6735202, &function_515a7c427b22b76a);
  utility::add_fx("dust_puff", "vfx_t10_levels_zm_garnet_cin_ground_impact_dust_ztron");
}

function function_99e1cb52b6735202() {
  level callback::add("on_zombie_ai_killed", &on_ai_killed);

  if(level.ztron.var_34443329fc6f108f == 0 && !level.ztron.var_821569a51a0437ae) {
    level thread function_31a699303ffba241();
  }

  level thread function_3459cb70a9c5faa4();
  level.ztron.var_4610a5d2530c13cd = [];
  var_25636f5a75be5f84 = utility::getStructArray("island_weapon_chest", "targetname");

  foreach(chest in var_25636f5a75be5f84) {
    var_ae90e413f4bc025a = level function_fb961359a846b86a(chest);
    var_ae90e413f4bc025a thread function_e7aea83a3d8838a8();
    level.ztron.var_4610a5d2530c13cd[level.ztron.var_4610a5d2530c13cd.size] = var_ae90e413f4bc025a;
  }
}

function function_515a7c427b22b76a() {
  level.ztron.var_d5a46a191654f0dd = undefined;
  level callback::remove("on_zombie_ai_killed", &on_ai_killed);

  foreach(chest in level.ztron.var_4610a5d2530c13cd) {
    if(isDefined(chest)) {
      chest delete();
    }
  }
}

function function_3459cb70a9c5faa4() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");
    waittillframeend();
    level.ztron.var_d5a46a191654f0dd = ["top", "right", "left"];

    if(level.ztron.roundnumber == 1) {
      if(namespace_e8cf454f51a4286b::function_af7e3641e16060b0()) {
        return;
      }
    }

    if(level.ztron.var_655747f80ba601d9 == 2) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("plunder");
      level.ztron.var_d5a46a191654f0dd = ["bottom"];
    }

    if(level.ztron.var_655747f80ba601d9 == 1) {
      level thread function_334c8215dee9ceeb((-35353.5, -21867.7, 1), 30);
    }
  }
}

function function_9b7c44cc01c03ddd() {
  self endon(#"death");

  while(self.var_89bf4bbee44968ef) {
    pickups = sortbydistance(level.ztron.itemdef.spawneditems, self.origin);

    foreach(item in pickups) {
      distsq = distancesquared(self.origin, item.origin);

      if(distsq < 2304) {
        level thread namespace_bf36a39c10a995db::function_80170eb99c373718(item);
      }
    }

    waitframe();
  }
}

function function_31a699303ffba241() {
  level endon(#"ztron_game_is_over", #"hash_7b2a4bceea03e620", #"papa_intro_done");
  note = level utility::waittill_any_return("teleporter_being_opened", "trigger_papaback_intro");
  level.ztron.var_9cb1ea9ce77759 = 1;
  level.ztron.var_3678ff7453f3c5cf = "papa_intro_done";
  level utility::flag_set("arena_hold_teleporter");

  if(note == "<dev string:x24>") {
    level.ztron.var_655747f80ba601d9 = 0;
    level utility::flag_clear("<dev string:x3b>");
    wait 0.1;
    namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  }

  namespace_9b1aa3bb57fcf203::debugmsg("SQUELCHING UI");
  namespace_a9612201fa22447e::function_4eb411ba146450();
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(2);
  namespace_a9612201fa22447e::function_2bea9afab8148cc7(0);
  var_9aef23294709d60b = utility::getStruct("island_papaback_intro_spot", "targetname");
  var_97f9acf1dc133b69 = utility::getStruct("island_papaback_intro_camera_spot", "targetname");
  var_c38605c6524b6ae7 = utility::getStructArray("island_papaback_intro_player_spot", "targetname");
  var_416ff96dd697b50b = utility::getStruct("island_treasure_papaback_intro", "targetname");
  assert(isDefined(var_9aef23294709d60b), "<dev string:x50>");
  assert(isDefined(var_97f9acf1dc133b69), "<dev string:x6c>");
  assert(isDefined(var_416ff96dd697b50b), "<dev string:x88>");
  assert(isDefined(var_c38605c6524b6ae7), "<dev string:xa6>");
  assert(var_c38605c6524b6ae7.size == 4, "<dev string:xc3>");

  foreach(spot in var_c38605c6524b6ae7) {
    spot.spotindex = int(spot.script_noteworthy ?? 0);
  }

  function_7243d45b5d82f431(var_c38605c6524b6ae7, #spotindex, 4);
  spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(var_416ff96dd697b50b.origin + (0, 0, 28));
  namespace_bf36a39c10a995db::function_e062f5021d53874e(var_416ff96dd697b50b.origin, 30, 128, spawnoptions);
  wait 1;

  foreach(player in level.players) {
    player notify(#"hash_300f8a6522f247bf");
    player notify(#"kill_shield");
  }

  wait 1;
  level notify(#"hash_e8dcf75751b0b3b6");
  namespace_50e888b3bf11cfc3::function_90951f3fca05e46a(var_97f9acf1dc133b69.origin, var_97f9acf1dc133b69.angles);
  idx = 0;

  foreach(player in level.players) {
    if(!isalive(player) || player.ztron.respawning) {
      player namespace_5dacfe5e65973b06::function_5c03f61d421cb3ef(0, undefined, 0, 0);
    }

    namespace_5dacfe5e65973b06::function_1bb9b2e327c29632(player);
    player namespace_5dacfe5e65973b06::function_a9dd68a6d53566b0(1, var_c38605c6524b6ae7[idx].origin, var_c38605c6524b6ae7[idx].angles, 1);
    idx++;
  }

  level thread namespace_8917829bec39bfe7::function_8137d21072086004(idx);
  namespace_c6844df2197438db::function_ac1e49175da7897d("gameEvent", "papabackInGameScene");
  playsoundatpos((0, 0, 0), "cin_ztron_rnd_4");
  org = utility::spawn_model("tag_origin", var_9aef23294709d60b.origin + (0, 0, 1200), var_9aef23294709d60b.angles);
  org thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "papa_intro_done");
  papaback = namespace_652a29c8f9370278::function_acee91c445fafd29(namespace_652a29c8f9370278::function_96eea0d09d5640d1("papaback"), org.origin, undefined, undefined, 1, 1);
  papaback notify(#"kill_think");
  papaback forceteleport(papaback.origin, var_9aef23294709d60b.angles);
  papaback thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "papa_intro_done");
  papaback setCanDamage(0);
  papaback.var_9f4fae59ff4e962a = 1;
  papaback linkTo(org);
  papaback.var_132a6dac48ce006a = org;
  papaback.var_a522a6157753d0f8 = 1;
  papaback.ignoreme = 1;
  playFX(utility::getfx("lightning_b"), var_9aef23294709d60b.origin);
  wait 1;
  playFX(utility::getfx("lightning_strike"), var_9aef23294709d60b.origin);
  org moveTo(var_9aef23294709d60b.origin, 0.5);
  org waittill(#"movedone");
  playFXOnTag(utility::getfx("lightning_ground"), org, "tag_origin");
  playFX(utility::getfx("papaback_intro"), org.origin + (0, 0, 12));
  playFXOnTag(utility::getfx("silverback_uplight"), papaback, "tag_origin");
  wait 1;
  papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_625d688753f434fa", 1);
  wait 4;
  papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_740982c8b879b47", 1);
  wait 3.5;
  papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"textbubble_papaback_3", 1);
  wait 1;
  papaback.var_89bf4bbee44968ef = 1;
  papaback thread function_9b7c44cc01c03ddd();
  level.ztron.var_8903038a140bdc6d[level.ztron.var_8903038a140bdc6d.size] = papaback;
  var_6586055399db0072 = namespace_b477ed59276103f8::function_574a3236c59da7d8("vfx_ztron_magnet", papaback.origin + (0, 0, 20));
  var_6586055399db0072 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "papa_intro_done");
  wait 3;
  namespace_b477ed59276103f8::stopfx(var_6586055399db0072);
  level.ztron.var_8903038a140bdc6d = arrayremove(level.ztron.var_8903038a140bdc6d, papaback);

  if(isDefined(org)) {
    playFX(utility::getfx("ztron_radial_purple_128"), org.origin);
    playFX(utility::getfx("ztron_radial_purple_256"), org.origin + (0, 0, 8));
    playFX(utility::getfx("red_portal_sphere"), org.origin + (0, 0, 48));
    playFX(utility::getfx("papaback_intro_exit"), org.origin + (0, 0, 24));
  }

  wait 0.5;
  roll = randomint(100);

  if(roll == 0) {
    papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_a91805b5ce7bcbee", 1);
  } else {
    papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_740992c8b879cfa", 1);
  }

  if(isDefined(org)) {
    playFXOnTag(utility::getfx("lightning_ground"), org, "tag_origin");
  }

  wait 3.25;
  playFX(utility::getfx("lightning_strike"), papaback.origin);
  stopFXOnTag(utility::getfx("silverback_uplight"), papaback, "tag_origin");

  if(isDefined(org)) {
    org moveTo(papaback.origin + (0, 0, 1500), 2);
    org utility::waittill_any_timeout(2.1, "movedone");
  }

  level notify(#"hash_9984b2bb2788bcd1");

  foreach(player in level.players) {
    player namespace_5dacfe5e65973b06::function_a9dd68a6d53566b0(0);
  }

  namespace_50e888b3bf11cfc3::function_b75a71ef33e0e6cc();
  namespace_c6844df2197438db::function_ac1e49175da7897d("arenaEvent", "arenaActivated", level.ztron.var_9b6f9b0f3846ad94.name);
  namespace_a9612201fa22447e::function_559d7c88c3ffd811();
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(0);
  namespace_a9612201fa22447e::function_2bea9afab8148cc7(1);
  namespace_9b1aa3bb57fcf203::debugmsg("UNSQUELCHING UI");
  level utility::flag_clear("arena_hold_teleporter");
  level.ztron.var_9cb1ea9ce77759 = undefined;
  level.ztron.var_3678ff7453f3c5cf = undefined;
  level notify(#"papa_intro_done");
}

function function_e170348529786a9a() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");
  trigger = spawn("trigger_radius", self.origin, 2, 60, 92);
  trigger enablelinkTo();
  trigger linkTo(self);
  trigger thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "arena_deactivated");

  while(true) {
    trigger waittill(#"trigger", guy);

    if(isPlayer(guy)) {
      break;
    }
  }

  trigger delete();
  self notify(#"activated");
}

function function_fb961359a846b86a(var_70ff25038fedd958) {
  model = "sat_zm_ztron_props_treasure_chest_03_fxanim";
  chest = utility::spawn_model(model, var_70ff25038fedd958.origin, var_70ff25038fedd958.angles);

  if(isDefined(var_70ff25038fedd958.script_noteworthy)) {
    chest.increments = int(var_70ff25038fedd958.script_noteworthy);
  } else {
    chest.increments = randomintrange(80, 140);
  }

  chest.origin += (0, 0, chest.increments * -1);
  chest solid();
  chest.var_c38415851cf34ef0 = getgroundposition(chest.origin, 32, 64, 512);
  chest thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "arena_deactivated");
  return chest;
}

#using_animtree("script_model");

function function_e7aea83a3d8838a8() {
  self notify(#"hash_209c55cef4f66c42");
  self endon(#"hash_209c55cef4f66c42");
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");
  chest = self;
  chest endon(#"death");
  msg = level utility::waittill_any_return("activate_chest", "raise_chest");

  if(!isDefined(chest)) {
    return;
  }

  if(msg == "raise_chest") {
    chest moveTo(chest.origin + (0, 0, 1), 0.1);
    chest.increments--;

    if(chest.increments > 0) {
      if(isDefined(chest.var_c38415851cf34ef0) && chest.increments < 35) {
        playFX(utility::getfx("dust_puff"), chest.var_c38415851cf34ef0);
      }

      chest thread function_e7aea83a3d8838a8();
      return;
    }
  }

  if(isDefined(chest.var_c38415851cf34ef0)) {
    delta = chest.var_c38415851cf34ef0[2] - chest.origin[2] - 10;

    if(delta > 0) {
      chest moveTo(chest.var_c38415851cf34ef0 + (0, 0, -10), 1);
    }
  }

  chest setscriptablepartstate("body", "vfx_on");
  playFXOnTag(utility::getfx("ztron_radial_purple_128"), chest, "tag_origin");
  chest playSound("evt_ztron_pickup_treasure_chest_purple_glowy");
  var_8f179ea29aa3cb71 = 1;
  var_6a9c091c44179d2e = "sat_fxanim_zm_ztron_props_treasure_chest_mid";
  animlength = getanimlength(%sat_fxanim_zm_ztron_props_treasure_chest_mid);
  var_bc1bf648e8aea1f0 = (0, 0, 96);
  chest thread function_e170348529786a9a();
  chest waittill(#"activated");
  chest playSound("evt_ztron_pickup_treasure_chest_activation");
  chest scriptmodelplayanim(var_6a9c091c44179d2e);
  playFXOnTag(utility::getfx("ztron_radial_purple_128"), chest, "tag_origin");
  curtime = gettime();
  finishtime = curtime + animlength * 1000;
  var_c5ed952d7e61d3c6 = curtime + int(animlength * 0.75 * 1000);
  var_a6c763d12d573728 = 0;

  do {
    waitframe();
    curtime = gettime();

    if(curtime > var_c5ed952d7e61d3c6 && !var_a6c763d12d573728) {
      var_a6c763d12d573728 = 1;
      playFX(utility::getfx("ztron_radial_purple_256"), chest.origin + var_bc1bf648e8aea1f0);
      chest playSound("evt_ztron_pickup_treasure_chest_purple_glowy");
    }
  }
  while(finishtime > curtime);

  var_602e340ee1627051 = chest.origin;
  playFX(utility::getfx("ztron_explo_gold"), var_602e340ee1627051 + (0, 0, 40));
  playFX(utility::getfx("ztron_exp_lg"), var_602e340ee1627051);
  itemname = namespace_bf36a39c10a995db::function_f3613b119900d057(#"weapon");

  if(isDefined(itemname)) {
    pos = var_602e340ee1627051 + (0, 0, 30);
    spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(pos);
    namespace_bf36a39c10a995db::function_ab394596dd3619f2(itemname, pos, 3, 60, spawnoptions);
  }

  chest delete();
}

function on_ai_killed(params) {
  level notify(#"raise_chest");
}

function function_334c8215dee9ceeb(origin, radius) {
  trigger = spawn("trigger_radius", origin, 0, radius, 150);

  if(isDefined(trigger)) {
    trigger thread function_70637db7a093ffd();
    trigger thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "arena_deactivated");
  }
}

function private function_70637db7a093ffd() {
  self notify(#"hash_214afd6f00e6a846");
  self endon(#"hash_214afd6f00e6a846");
  self endon(#"death");
  tickrate = 500;
  self.script_noteworthy = "island_campfire";

  while(isDefined(self)) {
    self waittill(#"trigger", guy);

    if(!isDefined(guy)) {
      continue;
    }

    if(isPlayer(guy && player::isinlaststand(guy))) {
      continue;
    }

    if(!isalive(guy)) {
      continue;
    }

    if(guy.var_3729e99427f12e73 || guy.ztron.boss) {
      continue;
    }

    time = gettime();

    if(!isDefined(guy.var_e88a2a8920311baf)) {
      guy.var_e88a2a8920311baf = 0;
    }

    if(guy.var_e88a2a8920311baf > gettime()) {
      continue;
    }

    guy.var_e88a2a8920311baf = time + tickrate;

    if(isPlayer(guy)) {
      guy dodamage(50, guy.origin, self, self, "MOD_ELEMENTAL_FIRE");
      guy playRumbleOnEntity("damage_med");
      guy namespace_b477ed59276103f8::burn();
      continue;
    }

    if(isai(guy)) {
      guy namespace_b477ed59276103f8::burn();
      guy function_a4bf1b72c703416(randomfloatrange(1, 4), self);
    }
  }
}

function function_a4bf1b72c703416(duration, inflictor) {
  self notify(#"hash_4c56223f6bff874f");
  self endon(#"hash_4c56223f6bff874f");
  self endon(#"death");
  thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(duration, inflictor, "MOD_ELEMENTAL_FIRE", 0);

  while(true) {
    self dodamage(10, self.origin, inflictor, undefined, "MOD_ELEMENTAL_FIRE");
    wait 0.25;
  }
}