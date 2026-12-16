/****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_quest_fork_ee.gsc
****************************************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\zm\zm_player.gsc;
#using script_35ea2ad71d73089b;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_4c64e8bb2b1438de;

function private autoexec __init__system__() {
  system::register(#"hash_20698c81753fa56b", undefined, undefined, &function_b6be002ded91274c);
}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_1339f37dad46cdfd", 0)) {
    return;
  }

  level utility::flag_wait_all("zm_quest_initialized", "scriptables_ready", "wallbuy_ready");
  level.var_d40b4f254f286068 = zm_quest::get_quest(#"hash_653e5e819076b55a");

  foreach(var_3139906398acd3d1 in [#"hash_da0727eda1d3180c", #"hash_86f7e9d256d5e4cf", #"hash_4511780ffaf8aafd"]) {
    level zm_quest::register_quest_step(#"hash_653e5e819076b55a", var_3139906398acd3d1, &function_3e4931b357849e27, &function_c6dd1c77ba4197fc);
  }

  foreach(var_5df3e7a73a81dcf3 in level.var_caf65b937e9cbfaf) {
    if(!isDefined(level.var_d40b4f254f286068.var_4319044cd39cfdf1)) {
      level.var_d40b4f254f286068.var_4319044cd39cfdf1 = [];
    }

    level.var_d40b4f254f286068.var_4319044cd39cfdf1[level.var_d40b4f254f286068.var_4319044cd39cfdf1.size] = var_5df3e7a73a81dcf3.var_f9b6c5834058f21c;
  }

  level.var_d40b4f254f286068.a_triggers = getEntArray("fork_trigger", #targetname);
  level utility::add_fx("fork_ee_hint", "vfx_t10_levels_zm_topaz_book_ambient");
  level utility::add_fx("fork_ee_hvt_start", "vfx_sat_levels_zm_firefly_phone_booth_spawn");
  level utility::add_fx("fork_ee_hvt_end", "vfx_sat_levels_zm_firefly_phone_booth_trail");
  level.var_d40b4f254f286068.var_b42fbbba0f91c4d = 0;
  level callback::add(#"hash_6e3acfc32f60c580", &function_d41e2f20454856b7);
  level thread function_5282a131705cca4d();
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_d0c7d27688f73898", &function_59bb0530c0d91f80);

  level thread function_cde01ce6369a03c2();

  level zm_save::function_1f44a48caae2acbf();
  level zm_quest::start_quest(#"hash_653e5e819076b55a");
}

function private function_d41e2f20454856b7(sparams) {
  level.var_d40b4f254f286068.var_4319044cd39cfdf1 = [];

  foreach(var_5df3e7a73a81dcf3 in level.var_caf65b937e9cbfaf) {
    if(!isDefined(level.var_d40b4f254f286068.var_4319044cd39cfdf1)) {
      level.var_d40b4f254f286068.var_4319044cd39cfdf1 = [];
    }

    level.var_d40b4f254f286068.var_4319044cd39cfdf1[level.var_d40b4f254f286068.var_4319044cd39cfdf1.size] = var_5df3e7a73a81dcf3.var_f9b6c5834058f21c;
  }
}

function private function_5282a131705cca4d(sparams) {
  level utility::flag_wait("wallbuy_ready");

  foreach(trigger in level.var_d40b4f254f286068.a_triggers) {
    var_f9b6c5834058f21c = function_47c86977a18df38b(level.var_d40b4f254f286068.var_4319044cd39cfdf1, trigger.origin, 256);

    if(!var_f9b6c5834058f21c || !var_f9b6c5834058f21c getscriptablehaspart("wallbuy")) {
      continue;
    }

    var_f9b6c5834058f21c.var_8f971982b0ee9b70 = 1;
  }
}

function private function_59bb0530c0d91f80(sparams) {
  if(!isDefined(sparams[0])) {
    return;
  }

  weaponidx = int(sparams[0]);

  if(!isDefined([%"hash_5cbebf1bee04d1f3", %"hash_faffbe41573e52"][weaponidx])) {
    return;
  }

  var_d6ba54ca8914813 = undefined;

  foreach(trigger in level.var_d40b4f254f286068.a_triggers) {
    if(!trigger.script_noteworthy || int(trigger.script_noteworthy) != weaponidx) {
      continue;
    }

    var_d6ba54ca8914813 = trigger;
    break;
  }

  if(!isDefined(var_d6ba54ca8914813)) {
    return;
  }

  player = isPlayer(self) ? self : level.players[0];
  var_9905d057ba995d31 = function_47c86977a18df38b(level.var_d40b4f254f286068.var_4319044cd39cfdf1, player.origin, 256);

  if(!isDefined(var_9905d057ba995d31)) {
    return;
  }

  if(var_9905d057ba995d31 utility::ent_flag("is_gwy_t_o")) {
    return;
  }

  if(isPlayer(self)) {
    self notify(#"equip_finished_with_deploy_weapon");
  }

  level.var_d40b4f254f286068 utility::ent_flag_set("co_up_on_wb");
  var_9905d057ba995d31 thread function_72143c168f4eb66c(weaponidx);
}

function private function_3e4931b357849e27(b_skipped, var_97787b06ac7d7c0f) {
  self.var_e45e3daba565d457 = [];

  if(self.ref == #"hash_da0727eda1d3180c") {
    self.var_4aed8c2f655ddd8f = ["np_purchased"];
    self.var_e45e3daba565d457["on_pap_machine_purchase"] = &function_a022d8a7cade444f;
    level.var_d40b4f254f286068.var_31b6fa9f9bad22c9 = 0;
    level callback::add("on_pap_machine_purchase", &function_a022d8a7cade444f);
  } else if(self.ref == #"hash_86f7e9d256d5e4cf") {
    self.var_4aed8c2f655ddd8f = ["co_up_on_wb"];

    if(!b_skipped && !var_97787b06ac7d7c0f) {
      level utility::array_thread(level.var_d40b4f254f286068.a_triggers, &function_560171a12563de0b);
      level utility::array_thread(level.var_d40b4f254f286068.a_triggers, &function_ce9e9c48a6bc38fa);
    }
  } else {
    self.var_4aed8c2f655ddd8f = ["fork_insert"];

    if(var_97787b06ac7d7c0f && zm_save::function_fcccc3d2a616b1c7() && self.completed) {
      level thread function_ec2b0c5b9f2936f4();
    }
  }

  if(b_skipped || var_97787b06ac7d7c0f) {
    foreach(flag in self.var_4aed8c2f655ddd8f) {
      level.var_d40b4f254f286068 utility::ent_flag_set(flag);
    }

    foreach(callback, func in self.var_e45e3daba565d457) {
      level callback::remove(callback, func);
    }

    return;
  }

  level.var_d40b4f254f286068 utility::function_c8aa9ca39ac53bd0(self.var_4aed8c2f655ddd8f);

  foreach(callback, func in self.var_e45e3daba565d457) {
    level callback::remove(callback, func);
  }
}

function private function_ec2b0c5b9f2936f4() {
  level utility::flag_wait("begin_round_logic");

  foreach(player in level.players) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      continue;
    }

    var_2cf3e98170fcfc86 = function_bab2e52d54846f71(player);

    if(!var_2cf3e98170fcfc86) {
      continue;
    }

    function_e222e0cf2540f313();
  }

  if(!level callback::exists(#"player_used_item", &function_54dbafbce87cb13c)) {
    level callback::add(#"player_used_item", &function_54dbafbce87cb13c);
  }
}

function private function_c6dd1c77ba4197fc(b_skipped, var_97787b06ac7d7c0f) {
  if(!isDefined(self.var_4aed8c2f655ddd8f)) {
    self.var_4aed8c2f655ddd8f = [];
  }

  foreach(flag in self.var_4aed8c2f655ddd8f) {
    level.var_d40b4f254f286068 utility::ent_flag_set(flag);
  }

  foreach(callback, func in self.var_e45e3daba565d457) {
    level callback::remove(callback, func);
  }
}

function function_a022d8a7cade444f(sparams) {
  if(!isDefined(level.var_d40b4f254f286068.var_31b6fa9f9bad22c9)) {
    level.var_d40b4f254f286068.var_31b6fa9f9bad22c9 = 0;
  }

  level.var_d40b4f254f286068.var_31b6fa9f9bad22c9++;
  var_33e1927459b41f61 = [3, 4, 5, 5][level.players.size - 1];

  if(level.var_d40b4f254f286068.var_31b6fa9f9bad22c9 < var_33e1927459b41f61) {
    return;
  }

  level.var_d40b4f254f286068 utility::ent_flag_set("np_purchased");
  level callback::remove("on_pap_machine_purchase", &function_a022d8a7cade444f);
}

function function_560171a12563de0b() {
  level.var_d40b4f254f286068 endon(#"fork_insert");

  while(true) {
    self waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, modelname, attachtagname, spartname, dflags, objweapon, origin, angles, normal, einflictor, time);
    thread function_7186c21e50783260(eattacker, einflictor);
  }
}

function function_ce9e9c48a6bc38fa() {
  level.var_d40b4f254f286068 endon(#"fork_insert");

  while(true) {
    wait 2;

    if(!level utility::flag("its_raining")) {
      continue;
    }

    if(!level.var_d40b4f254f286068 utility::ent_flag("np_purchased")) {
      continue;
    }

    foreach(trigger in level.var_d40b4f254f286068.a_triggers) {
      var_f9b6c5834058f21c = function_47c86977a18df38b(level.var_d40b4f254f286068.var_4319044cd39cfdf1, trigger.origin, 256);

      if(!var_f9b6c5834058f21c || !var_f9b6c5834058f21c getscriptablehaspart("wallbuy") || !var_f9b6c5834058f21c.var_5499b4433cb4a919) {
        continue;
      }

      if(var_f9b6c5834058f21c utility::ent_flag("is_gwy_t_o") || var_f9b6c5834058f21c.var_b992f4609e4a069d) {
        continue;
      }

      var_f9b6c5834058f21c.var_b992f4609e4a069d = utility::spawn_model("tag_origin", var_f9b6c5834058f21c.origin + (0, 0, -6), (0, 0, 0));
      playFXOnTag(utility::getfx("fork_ee_hint"), var_f9b6c5834058f21c.var_b992f4609e4a069d, "tag_origin");
      var_f9b6c5834058f21c.var_b992f4609e4a069d thread utility::function_fb5b19421bb35e50(level, "on_round_end");
      var_f9b6c5834058f21c.var_b992f4609e4a069d thread utility::function_fb5b19421bb35e50(level.var_d40b4f254f286068, "fork_insert");
    }
  }
}

function function_7186c21e50783260(eattacker, einflictor) {
  if((level.var_d40b4f254f286068.var_b42fbbba0f91c4d ?? 0) > 3) {
    return;
  }

  if(level utility::flag("is_gwy_t_o")) {
    return;
  }

  if(!level utility::flag("its_raining")) {
    return;
  }

  if(!isPlayer(eattacker)) {
    return;
  }

  if(einflictor.weapon_name == "t10_inc_fire_zm_scarab_torch" || einflictor.Fireball || einflictor.weapon_name == "t10_inc_fire_zm_scarab_torch_cosmic") {
    Fireball = einflictor.Fireball ?? einflictor;
  }

  if(!isDefined(Fireball)) {
    return;
  }

  var_f9b6c5834058f21c = function_47c86977a18df38b(level.var_d40b4f254f286068.var_4319044cd39cfdf1, self.origin, 256);

  if(!var_f9b6c5834058f21c || !var_f9b6c5834058f21c getscriptablehaspart("wallbuy")) {
    return;
  }

  if(!var_f9b6c5834058f21c.var_5499b4433cb4a919) {
    return;
  }

  if(!Fireball.equipinfo.var_997d4b6005a845d1) {
    return;
  }

  if(var_f9b6c5834058f21c utility::ent_flag("is_gwy_t_o")) {
    return;
  }

  var_25630a15f3dd2724 = 0;

  foreach(player in level.players) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      continue;
    }

    var_2cf3e98170fcfc86 = function_bab2e52d54846f71(player);

    if(!var_2cf3e98170fcfc86) {
      continue;
    }

    var_25630a15f3dd2724 = 1;
    break;
  }

  if(var_25630a15f3dd2724) {
    return;
  }

  level.var_d40b4f254f286068 utility::ent_flag_set("co_up_on_wb");
  eattacker notify(#"equip_finished_with_deploy_weapon");
  level.var_d40b4f254f286068.var_b42fbbba0f91c4d++;
  var_f9b6c5834058f21c thread function_72143c168f4eb66c(int(self.script_noteworthy));
}

function private function_72143c168f4eb66c(var_9b314d09f38d373b) {
  utility::ent_flag_set("is_gwy_t_o");
  level utility::flag_set("is_gwy_t_o");

  if(self.var_5499b4433cb4a919) {
    self.var_5499b4433cb4a919 hide();
  }

  if(self.var_b992f4609e4a069d) {
    self.var_b992f4609e4a069d delete();
  }

  foreach(player in level.players) {
    self function_d6a7b7ef13a57f38(player);
  }

  self function_7653c765b6c7b815();
  var_627489408c25314 = spawnscriptable("scriptable_fork_ee_dark_tear", self.origin + (-1, -1, -64), self.angles + (0, 90, 0));
  var_627489408c25314.var_9b314d09f38d373b = var_9b314d09f38d373b;
  wait 3;
  zombie = var_627489408c25314 function_55fda024e4767c62(self);

  if(isDefined(zombie)) {
    var_c3a306a8b444a7fb = zombie.var_c3a306a8b444a7fb;
    msg = zombie utility::waittill_any_timeout(90, "death");

    if(msg == "death") {
      thread function_c0942aadf9e665c4(var_627489408c25314);
      var_c3a306a8b444a7fb.origin = zombie.origin + (0, 0, 48);
      waitframe();
      playFXOnTag(utility::getfx("fork_ee_hvt_end"), var_c3a306a8b444a7fb, "tag_origin");
      var_c3a306a8b444a7fb moveTo(self.origin, 1);
      wait 2;
      var_c3a306a8b444a7fb.origin -= (0, 0, 64);
      waitframe();
      playFXOnTag(utility::getfx("fork_ee_hvt_start"), var_c3a306a8b444a7fb, "tag_origin");
      wait 1;
      stopFXOnTag(utility::getfx("fork_ee_hvt_start"), var_c3a306a8b444a7fb, "tag_origin");
      function_859c1bc22820dfca(var_627489408c25314);
      var_627489408c25314 utility::ent_flag_wait_or_timeout("is_cw_t_from_gwy_t", 15);
      var_c3a306a8b444a7fb delete();
    }
  }

  if(var_627489408c25314) {
    var_627489408c25314 utility::function_7c10ea82c1e305b8("tear", "implode");

    if(var_627489408c25314.var_2a527f9b81fa7569) {
      var_627489408c25314.var_2a527f9b81fa7569 freescriptable();
    }
  }

  if(self.var_5499b4433cb4a919) {
    self.var_5499b4433cb4a919 show();
  }

  foreach(player in level.players) {
    self function_6113853a877d5460(player);
  }

  self function_e203bba36cfb19d0();
  wait 2;
  var_627489408c25314 freescriptable();
  utility::ent_flag_clear("is_gwy_t_o");
  level utility::flag_clear("is_gwy_t_o");
  level callback::remove(#"player_used_item", &function_32b11eb7f8d8ff88, var_627489408c25314);
}

function private function_55fda024e4767c62(var_f9b6c5834058f21c) {
  level endon(#"game_ended");
  groundpos = getgroundposition(self.origin, 8);
  var_eecb0ede8440097e = getclosestpointonnavmesh(groundpos);
  var_c3a306a8b444a7fb = utility::spawn_model("tag_origin", var_f9b6c5834058f21c.origin, var_f9b6c5834058f21c.angles);
  playFXOnTag(utility::getfx("fork_ee_hvt_end"), var_c3a306a8b444a7fb, "tag_origin");
  var_c3a306a8b444a7fb moveTo(var_eecb0ede8440097e + (0, 0, 48), 1);
  wait 1;
  stopFXOnTag(utility::getfx("fork_ee_hvt_end"), var_c3a306a8b444a7fb, "tag_origin");
  var_c3a306a8b444a7fb.origin = var_eecb0ede8440097e;
  waitframe();
  playFXOnTag(utility::getfx("fork_ee_hvt_start"), var_c3a306a8b444a7fb, "tag_origin");
  wait 1;
  stopFXOnTag(utility::getfx("fork_ee_hvt_start"), var_c3a306a8b444a7fb, "tag_origin");
  zombie = agent_manager::spawn_agent("zombie_loom_hvt", var_eecb0ede8440097e, (0, 0, 0), "team_two_hundred");

  if(isDefined(zombie)) {
    zombie.var_8986d0eef2b93060 = zombie.kiastring;
    zombie.kiastring = #"zombie_kia_mission_kill";
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("run" == "super_sprint" || "run" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "run" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "run" == "sprint" ? "run" : "run", "fork_ee", 6);
    var_ffbf0943ef41f5cd = max(zm_round_logic::function_c00961f92fc28240(), 10);
    zombie zombie_utils::function_b9f07a39b299f9d6(var_ffbf0943ef41f5cd + 2);
    zombie val::set("fork_ee", "ignore_cleanup", 1);
    zombie.var_772c1d46c61305f8 = 1;
    zombie.no_powerups = 1;
    zombie.var_15598d8e493afe88 = 1;
    zombie.var_86afe1f742ee1973 = gettime();
    zombie.var_7ee152b43c7188e1 = 1;
    zombie.var_33d9fb83f023e633 = 1;
    zombie.ignore_enemy_count = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie.var_e7095781f14d8c2d = 1;
    zombie.var_c3a306a8b444a7fb = var_c3a306a8b444a7fb;
  } else {
    var_c3a306a8b444a7fb delete();
  }

  return zombie;
}

function private function_c0942aadf9e665c4(var_627489408c25314) {
  target_angle = (angleclamp180(360 - self.angles[0]), angleclamp180(self.angles[1] - 180), angleclamp180(360 - self.angles[2]));
  var_6c6f89721539621b = self.origin + (0, 0, -124);
  item_bundle = getscriptbundle([%"hash_5cbebf1bee04d1f3", %"hash_faffbe41573e52"][var_627489408c25314.var_9b314d09f38d373b]);
  spawnoptions = common_item::function_bc5ff2958b71a708(var_6c6f89721539621b, target_angle);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;
  var_627489408c25314.var_2a527f9b81fa7569 = item_weapon::function_b960bc85ea91de14(item_bundle, spawnoptions);

  if(!isDefined(var_627489408c25314.var_2a527f9b81fa7569)) {
    return;
  }

  var_627489408c25314.var_2a527f9b81fa7569 function_7653c765b6c7b815();
  return var_627489408c25314.var_2a527f9b81fa7569;
}

function private function_859c1bc22820dfca(var_627489408c25314) {
  var_2a527f9b81fa7569 = var_627489408c25314.var_2a527f9b81fa7569;

  if(!isDefined(var_2a527f9b81fa7569)) {
    return;
  }

  var_2a527f9b81fa7569.e_mover = utility::spawn_model("tag_origin", var_2a527f9b81fa7569.origin, var_2a527f9b81fa7569.angles);
  var_2a527f9b81fa7569 scriptablesetparententity(var_2a527f9b81fa7569.e_mover);
  self.var_2a527f9b81fa7569 = var_2a527f9b81fa7569;
  var_2a527f9b81fa7569.e_mover.origin += (0, 0, 124);
  var_5534ee0990246282 = (0, -5, 0);
  var_cd42b2a7832a77a8 = var_2a527f9b81fa7569.e_mover localtoworldcoords(var_5534ee0990246282);
  targetposworld = var_2a527f9b81fa7569.e_mover localtoworldcoords((0, 8, 0));
  var_2a527f9b81fa7569.e_mover.origin = var_cd42b2a7832a77a8;
  var_2a527f9b81fa7569.e_mover moveTo(targetposworld, 1);
  playsoundatpos(self.origin, "evt_zm_core_wallbuy_purchase");
  var_627489408c25314.var_2a527f9b81fa7569 = var_2a527f9b81fa7569;
  level callback::remove(#"player_used_item", &function_32b11eb7f8d8ff88, var_627489408c25314);
  level callback::add(#"player_used_item", &function_32b11eb7f8d8ff88, var_627489408c25314);
  wait 2;
  var_2a527f9b81fa7569.e_mover delete();
  var_2a527f9b81fa7569 thread function_aa04f0de7fd161cc();
}

function private function_aa04f0de7fd161cc() {
  self endon(#"death");

  while(true) {
    foreach(player in level.players) {
      var_2cf3e98170fcfc86 = function_bab2e52d54846f71(player);

      if(var_2cf3e98170fcfc86) {
        self disablescriptableplayeruse(player);
        continue;
      }

      self enablescriptableplayeruse(player);
    }

    wait 1;
  }
}

function private function_32b11eb7f8d8ff88(sparams, var_627489408c25314) {
  self endon(#"death_or_disconnect", #"scarab_cor_weap_pl_restore");

  if(!(isDefined(sparams) && isDefined(sparams.item.weaponobj))) {
    return;
  }

  if(self.interactions_disabled) {
    return;
  }

  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(self)) {
    return;
  }

  if(!arraycontains(["sat_dm_tasman_mp", "sat_sh_terrier_mp"], sparams.itembundle.baseweapon)) {
    return;
  }

  if(var_627489408c25314 && var_627489408c25314.var_2a527f9b81fa7569 != sparams.item) {
    return;
  }

  var_627489408c25314 utility::ent_flag_set("is_cw_t_from_gwy_t");
  self canceloffhands();
  self releaseoffhand();
  killstreakdeploy::streakdeploy_cancelalldeployments();
  self notify(#"equip_deploy_cancel");
  self switchtoweaponimmediate(sparams.item.weaponobj);

  if(!self.var_6e0ef4595783b19b) {
    self.var_6e0ef4595783b19b = 1;
    level thread player_banter::function_3b5ae9db63bad39(#"hash_51441f287470dfc9", [self]);
  }

  level.var_db52bcfd04d45a7a[0].var_370acb837a3a86c3.interact.var_30d174d0f64b3709 = &function_5c2046ec0beb4d1c;
  self.var_64959b130d778640 = [sparams.item.weaponobj];
  self notify(#"equip_finished_with_deploy_weapon");
  val::set_array("is_cw_t_from_gwy_t", ["weapon_pickup", "weapon_switch", "allow_scripted_bgb_use", "supers", "killstreaks"], 0);
  val::set_array("is_cw_t_from_gwy_t", ["disallow_weapon_wallbuy", "disallow_magicbox"], 1);
  self.var_bf04dca5dc0d2edc = 1;

  if(!isDefined(self.var_b8f7685b92948edf)) {
    self.var_b8f7685b92948edf = [];
  }

  self.var_b8f7685b92948edf[self.var_b8f7685b92948edf.size] = &function_72a8e3b2588248bb;
  utility::thread_on_notify("death", &function_72a8e3b2588248bb, self, self, ["scarab_cor_weap_pl_restore"], undefined, 1);
  utility::thread_on_notify("last_stand_enter", &function_72a8e3b2588248bb, self, self, ["death_or_disconnect", "scarab_cor_weap_pl_restore"], undefined, 1);
  utility::thread_on_notify("weapon_switch_started", &function_72a8e3b2588248bb, self, self, ["death_or_disconnect", "scarab_cor_weap_pl_restore"]);
  thread function_50fb1117c3eb8839();
  utility::function_7c10ea82c1e305b8("corrupted_fx", "unstable_on");
  self.var_3c6c5d22d924de00 = 1;
  thread function_28d1daba18cef62a(sparams.item.weaponobj);
  player = undefined;

  while(player != self) {
    level waittill(#"hash_b2701c15341273e2", player, var_579b0337ef215f84, var_101633ed971732ba);
  }

  if(!level callback::exists(#"player_used_item", &function_54dbafbce87cb13c)) {
    level callback::add(#"player_used_item", &function_54dbafbce87cb13c);
  }

  level.var_d40b4f254f286068 utility::ent_flag_set("fork_insert");
  level.var_d40b4f254f286068 notify(#"fork_insert");
  level.var_db52bcfd04d45a7a[0].var_370acb837a3a86c3.interact.var_30d174d0f64b3709 = undefined;
  self.var_64959b130d778640 = undefined;

  if(!self.var_99750288e275d312) {
    self.var_99750288e275d312 = 1;
    level thread player_banter::function_3b5ae9db63bad39(#"hash_de509228c5070931", [self]);
  }

  utility::delaycallendon(1, "corrupted_weapon_dropped", &forceweaponinspect);
  function_72a8e3b2588248bb(undefined, undefined, 1);
}

function private function_28d1daba18cef62a(var_314dc2f0270b7f13) {
  wait 3;
  w_current = self getcurrentweapon();

  if(w_current != var_314dc2f0270b7f13) {
    thread function_72a8e3b2588248bb();
    return;
  }
}

function private function_54dbafbce87cb13c(sparams) {
  self endon(#"death_or_disconnect", #"scarab_cor_weap_pl_restore");

  if(!(isDefined(sparams) && isDefined(sparams.item.weaponobj))) {
    return;
  }

  if(self.interactions_disabled) {
    return;
  }

  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(self)) {
    return;
  }

  if(!function_990f0605ed12ecf6(sparams.item.weaponobj)) {
    return;
  }

  if(function_d7c5362769797706(sparams.item.weaponobj)) {
    return;
  }

  function_72a8e3b2588248bb(undefined, undefined, 1);
}

function private function_bab2e52d54846f71(player) {
  var_3df86f0b126863ab = player getweaponslistall();

  foreach(weapon in var_3df86f0b126863ab) {
    if(!function_990f0605ed12ecf6(weapon)) {
      continue;
    }

    return weapon;
  }
}

function function_990f0605ed12ecf6(weaponobj) {
  if(!arraycontains(["sat_dm_tasman_mp", "sat_sh_terrier_mp"], weaponobj.basename)) {
    return false;
  }

  var_8ba0caf06a755539 = function_f02c63b99c9614c9(["sat_dm_tasman_mp", "sat_sh_terrier_mp"], weaponobj.basename);

  if(!weaponobj hasattachment(["sat_zm_dm_corrupted_tasman", "sat_zm_sh_corrupted_terrier"][var_8ba0caf06a755539]) && !weaponobj hasattachment(["sat_zm_dm_corrupted_tasman_pack", "sat_zm_sh_corrupted_terrier_pack"][var_8ba0caf06a755539]) && !weaponobj hasattachment(["sat_zm_dm_corrupted_tasman_pack4", "sat_zm_sh_corrupted_terrier_pack4"][var_8ba0caf06a755539])) {
    return false;
  }

  return true;
}

function function_d7c5362769797706(weaponobj) {
  if(!arraycontains(["sat_dm_tasman_mp", "sat_sh_terrier_mp"], weaponobj.basename)) {
    return false;
  }

  var_8ba0caf06a755539 = function_f02c63b99c9614c9(["sat_dm_tasman_mp", "sat_sh_terrier_mp"], weaponobj.basename);

  if(!weaponobj hasattachment(["sat_zm_dm_corrupted_tasman", "sat_zm_sh_corrupted_terrier"][var_8ba0caf06a755539])) {
    return false;
  }

  if(weaponobj hasattachment(["sat_zm_dm_corrupted_tasman_pack", "sat_zm_sh_corrupted_terrier_pack"][var_8ba0caf06a755539]) || weaponobj hasattachment(["sat_zm_dm_corrupted_tasman_pack4", "sat_zm_sh_corrupted_terrier_pack4"][var_8ba0caf06a755539])) {
    return false;
  }

  return true;
}

function private function_5c2046ec0beb4d1c(usable, player, hintstring_obj, cost) {
  w_current = player getcurrentweapon();
  var_951c89546ec50477 = player pack_a_punch::get_pap_level(w_current);
  var_8ba0caf06a755539 = function_f02c63b99c9614c9(["sat_dm_tasman_mp", "sat_sh_terrier_mp"], w_current.basename);

  if(arraycontains(["sat_dm_tasman_mp", "sat_sh_terrier_mp"], w_current.basename) && w_current hasattachment(["sat_zm_dm_corrupted_tasman", "sat_zm_sh_corrupted_terrier"][var_8ba0caf06a755539]) && var_951c89546ec50477 == 0) {
    hintstring_obj.var_2947462488e8ec80 = 1;
    hintstring_obj.var_776a268784e089af = undefined;
    hintstring_obj.var_d3e5c3e8160e26e1 = undefined;
    hintstring_obj.description = &"ZM_SAT_SCARAB/CORRUPTED_STABILIZE";
    hintstring_obj.buttoncallout = &"ZM_SAT_SCARAB/CORRUPTED_STABILIZE_BUTTON";
  }

  return hintstring_obj;
}

function private function_50fb1117c3eb8839() {
  self endon(#"death_or_disconnect", #"scarab_cor_weap_pl_restore", #"last_stand_enter");
  var_cd3c16cf48d2d22f = self.maxhealth * 5 * 0.01;
  tickinterval = 1;

  while(true) {
    self dodamage(var_cd3c16cf48d2d22f, self.origin, self, undefined, "MOD_UNKNOWN", undefined, undefined, undefined, 536936448);
    wait tickinterval;
  }
}

function function_72a8e3b2588248bb(check_volume, fromlaststand, var_8524a28c6d549805) {
  self endon(#"disconnect");

  if(self.var_b8f7685b92948edf) {
    self.var_b8f7685b92948edf = arrayremove(self.var_b8f7685b92948edf, &function_72a8e3b2588248bb);
  }

  val::reset_all("is_cw_t_from_gwy_t");
  self.var_bf04dca5dc0d2edc = 0;
  self.var_3c6c5d22d924de00 = 0;

  if(!var_8524a28c6d549805 && isalive(self)) {
    var_2cf3e98170fcfc86 = function_bab2e52d54846f71(self);

    if(var_2cf3e98170fcfc86) {
      weaponinfo = item_weapon::function_d5633f7b51532440({
        #var_5156a93210ad2807: 1, #dontdrop: 1, #weapon: var_2cf3e98170fcfc86
      });

      if(issameweapon(var_2cf3e98170fcfc86, self.var_3bf72dcd2775aa78)) {
        self.var_3bf72dcd2775aa78 = undefined;
        self.var_1dbdf5cd10dc5432 = undefined;
      }
    }

    currentweapon = self getcurrentweapon();

    if(currentweapon.basename == "none") {
      inventory_utility::forcevalidweapon();
    }

    if(fromlaststand) {
      self.var_fba35c30b168d4c = 1;
      self.laststandoldweaponobj = self getcurrentweapon();
      self.var_a380e9ac7f707d5c = undefined;

      foreach(weapon in self getweaponslistprimaries()) {
        if(isweapon(weapon) && !weapon.ismelee) {
          self.var_a380e9ac7f707d5c = weapon;
          self.var_8e2afd0861231a4f = pack_a_punch::get_pap_level(weapon) ?? 0;
          self.var_60f5281f5c14dd96 = item_weapon::function_fb81bd2fe070faa6(weapon) ?? 0;
          break;
        }
      }
    }

    level.var_db52bcfd04d45a7a[0].var_370acb837a3a86c3.interact.var_30d174d0f64b3709 = undefined;
    self.var_64959b130d778640 = undefined;
  } else if(isalive(self)) {
    function_e222e0cf2540f313();
  }

  if(isalive(self)) {
    utility::function_7c10ea82c1e305b8("corrupted_fx", "unstable_off");
  }

  self notify(#"scarab_cor_weap_pl_restore");
}

function private function_e222e0cf2540f313() {
  if(!callback::exists(#"hash_474490f7ce8b74d0", &function_8474fa222fdbf169)) {
    callback::add(#"hash_474490f7ce8b74d0", &function_8474fa222fdbf169);
  }

  if(!callback::exists(#"player_item_drop", &function_ee92a724c61ab89c)) {
    callback::add(#"player_item_drop", &function_ee92a724c61ab89c);
  }
}

function private function_ee92a724c61ab89c(sparams) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();

  if(!(isDefined(sparams) && isDefined(sparams.item.weaponobj))) {
    return;
  }

  if(!function_990f0605ed12ecf6(sparams.item.weaponobj)) {
    return;
  }

  sparams.item thread function_aa04f0de7fd161cc();
  sparams.item.weaponobj notify(#"corrupted_weapon_dropped");
  self.var_e4873fd259ae5ed4 = 0;
  callback::remove(#"hash_474490f7ce8b74d0", &function_8474fa222fdbf169);
  callback::remove(#"player_item_drop", &function_ee92a724c61ab89c);
}

function private function_c17c9b1d061563d1() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  w_current = self getcurrentweapon();
  var_2cf3e98170fcfc86 = function_bab2e52d54846f71(self);

  if(!isDefined(var_2cf3e98170fcfc86)) {
    return;
  }

  var_2cf3e98170fcfc86 endon(#"corrupted_weapon_dropped");

  if(w_current == var_2cf3e98170fcfc86) {
    self givemaxammo(var_2cf3e98170fcfc86);
  }

  while(var_2cf3e98170fcfc86) {
    self waittill(#"weapon_change", new_weapon);
    var_2cf3e98170fcfc86 = function_bab2e52d54846f71(self);

    if(new_weapon != var_2cf3e98170fcfc86) {
      self notify(#"hash_d9a98a355733692f");
      continue;
    }

    thread function_fa19762924cba50f(var_2cf3e98170fcfc86);
  }
}

function private function_fa19762924cba50f(var_2cf3e98170fcfc86) {
  self endon(#"death_or_disconnect", #"hash_d9a98a355733692f");
  var_2cf3e98170fcfc86 endon(#"corrupted_weapon_dropped");

  while(true) {
    self waittill(#"hash_ef47b53296157ce6");
    var_f40d3888c3a0cd44 = utility::get_max_stock_ammo(var_2cf3e98170fcfc86);
    var_7a98ae64be9c0943 = self getweaponammostock(var_2cf3e98170fcfc86);

    if(var_7a98ae64be9c0943 >= var_f40d3888c3a0cd44) {
      continue;
    }

    var_15d5097abd846ed4 = var_f40d3888c3a0cd44 - var_7a98ae64be9c0943;
    stockammo = var_15d5097abd846ed4 + var_7a98ae64be9c0943;
    self setweaponammostock(var_2cf3e98170fcfc86, stockammo);
  }
}

function private function_8474fa222fdbf169(sparams) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_ad385e2e45c92fc9 = sparams.objweapon;

  if(self.var_e4873fd259ae5ed4) {
    return;
  }

  if(!function_990f0605ed12ecf6(var_ad385e2e45c92fc9)) {
    var_2cf3e98170fcfc86 = function_bab2e52d54846f71(self);

    if(!var_2cf3e98170fcfc86) {
      callback::remove(#"hash_474490f7ce8b74d0", &function_8474fa222fdbf169);
    }

    return;
  }

  var_ad385e2e45c92fc9 endon(#"corrupted_weapon_dropped");
  self.var_e4873fd259ae5ed4 = 1;

  if(!isDefined(self.var_aa4741d9de5a3a66)) {
    self.var_aa4741d9de5a3a66 = 0;
  }

  if(!isDefined(self.var_7b434fb27fec5383)) {
    self.var_7b434fb27fec5383 = 0;
  }

  if(["sat_dm_tasman_mp", "sat_sh_terrier_mp"][0] == var_ad385e2e45c92fc9.basename) {
    wait 0.5;
  } else {
    wait 0.2;
  }

  self.var_e4873fd259ae5ed4 = 0;
  var_f485a2c9a458e19a = self.pers["weap_shotFired"][var_ad385e2e45c92fc9.basename] ?? 0;
  shothit = self.pers["weap_shotHit"][var_ad385e2e45c92fc9.basename] ?? 0;
  var_701b291133f6c8ea = shothit - self.var_7b434fb27fec5383;
  var_154533317b385267 = var_f485a2c9a458e19a - self.var_aa4741d9de5a3a66;
  var_fdd5941279c20928 = var_701b291133f6c8ea > 0;
  var_d2a9deb54fddaa95 = var_154533317b385267 > 0;
  self.var_aa4741d9de5a3a66 = var_f485a2c9a458e19a;
  self.var_7b434fb27fec5383 = shothit;
  var_7eb0ecb5814c8b85 = var_701b291133f6c8ea / max(var_154533317b385267, 1) * 100;

  if(var_d2a9deb54fddaa95 && (var_fdd5941279c20928 || var_7eb0ecb5814c8b85 >= 80)) {
    return;
  }

  damage = self.maxhealth * 10 * 0.01;
  var_e65f2c92d267a8d3 = self.health - damage;

  if(var_e65f2c92d267a8d3 <= 0) {
    damage = self.health - 1;
  }

  self dodamage(damage, self.origin, self, self, "MOD_UNKNOWN", "<explicitweaponnone>", "none", undefined, 536936448);
  self.var_e4873fd259ae5ed4 = 0;
  utility::function_32b24db3127bff40("corrupted_fx", "on");
  self notify(#"playing_corrupted_fx");
  utility::delaythreadendon(0.75, "playing_corrupted_fx", &utility::function_32b24db3127bff40, "corrupted_fx", "off");
}

function function_cde01ce6369a03c2() {
  zm_quest::function_bc99f123a684344f(#"hash_653e5e819076b55a");
  devgui::function_cd4e263c1f3018ae("<dev string:x24>", "<dev string:x41>", &function_59bb0530c0d91f80);
  devgui::function_cd4e263c1f3018ae("<dev string:x5a>", "<dev string:x7b>", &function_59bb0530c0d91f80);
  zm_quest::function_394bdba74beda0aa();
}

# /