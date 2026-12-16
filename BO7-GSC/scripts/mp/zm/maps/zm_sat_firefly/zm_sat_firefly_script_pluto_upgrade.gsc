/*************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_pluto_upgrade.gsc
*************************************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_garage.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_ww_quest.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\mp_agent;

#namespace namespace_8d3fb147d606cf6;

function private autoexec __init__system__() {
  system::register(#"hash_f166c2382c98655b", undefined, undefined, &init);
}

function private init() {
  if(!getdvarint(@ "hash_e0341a7c41406166", 0)) {
    return;
  }

  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("zm_sat_firefly_script_pluto_upgrade_cs_completed");
  level.var_7a9189a1c01f00be = zm_quest::get_quest(#"firefly_pluto_upgrade");
  level.var_7a9189a1c01f00be.key = #"firefly_pluto_upgrade";
  zm_quest::register_quest_step(#"firefly_pluto_upgrade", #"reach_diner", &function_88f7b7a803898fa4, &function_c88a44f8fde4c6bb);
  zm_quest::register_quest_step(#"firefly_pluto_upgrade", #"get_freezer_key", &function_88f7baa80389963d, &function_c88a45f8fde4c8ee);
  zm_quest::register_quest_step(#"firefly_pluto_upgrade", #"pickup_abom_carcass", &function_88f7b9a80389940a, &function_c88a46f8fde4cb21);
  zm_quest::register_quest_step(#"firefly_pluto_upgrade", #"hash_173b92792d6221e1", &function_88f7b4a80389890b, &function_c88a47f8fde4cd54);
  zm_quest::register_quest_step(#"firefly_pluto_upgrade", #"pickup_mg_part", &function_88f7b3a8038986d8, &function_c88a48f8fde4cf87);
  zm_quest::register_quest_step(#"firefly_pluto_upgrade", #"hash_173b93792d622394", &function_88f7b6a803898d71, &function_c88a49f8fde4d1ba);
  level callback::add("quest_item_used", &function_134b765317c2aed6);
  level thread function_b50c436c1a8714d9();

  thread function_d25da2a0f1e1a4e5();
  setup_devgui();
}

function private function_b50c436c1a8714d9() {
  level endon(#"game_ended");
  level.var_7156c06f01c3bbcb = spawnStruct();
  level function_c9f6f76c6691d672();
  level zm_save::function_1f44a48caae2acbf();

  if(zm_sat_firefly::function_24006873400b7a8()) {
    level utility::flag_wait("europa_first_activation_finished");
  }

  level thread zm_quest::start_quest(#"firefly_pluto_upgrade");
}

function private function_c9f6f76c6691d672() {
  var_eb1cbe6d31019e91 = getEnt("freezer_door_l", #targetname);
  var_eb1cc86d3101b48f = getEnt("freezer_door_r", #targetname);
  var_37bfe8157b62bd6b = getEnt("clip_freezer_door_l", #script_noteworthy);
  var_37bff6157b62dc35 = getEnt("clip_freezer_door_r", #script_noteworthy);

  if(var_37bfe8157b62bd6b && var_eb1cbe6d31019e91) {
    var_37bfe8157b62bd6b linkTo(var_eb1cbe6d31019e91);
    var_37bfe8157b62bd6b notsolid();
  }

  if(var_37bff6157b62dc35 && var_eb1cc86d3101b48f) {
    var_37bff6157b62dc35 linkTo(var_eb1cc86d3101b48f);
    var_37bff6157b62dc35 notsolid();
  }

  level.var_7156c06f01c3bbcb.lock = getEnt("pluto_upgrade_lock", "script_noteworthy");
}

function private function_88f7b7a803898fa4(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level endon(#"open_sesame");

  if(var_97787b06ac7d7c0f) {
    return;
  }

  if(!b_skipped) {
    level thread function_51f12524c830dd09();
  }

  level utility::flag_wait("zone_exit115_diner_active");
}

function private function_c88a44f8fde4c6bb(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !var_97787b06ac7d7c0f && level.wonder_veh) {
    level.wonder_veh namespace_dfdafd23f30f0cfc::function_d696b1e2e8b90e1d();
  }
}

function private function_88f7baa80389963d(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_51f12524c830dd09();
  }

  level.var_40d4e79a4348918c = getdvarint(@ "hash_122b428ec538d4d7", 0);
  level.var_da6fc76b2f0d0594 = getdvarint(@ "hash_e8f26a743f1b7a6a", 0);

  if(!level callback::exists(#"on_ai_killed", &function_10d1f97b530ef722)) {
    level callback::add(#"on_ai_killed", &function_10d1f97b530ef722);
  }

  level callback::add("on_round_start", &function_a7e0e1022cbc022c);
  common_item::function_13398f0f1186a3f8("zmloot_quest_firefly_pluto_freezer_key", &function_b190a58d96c55ce6);
  s_loc = utility::getStruct("pluto_freezer_interact", "script_noteworthy");

  if(level zm_sat_firefly::function_24006873400b7a8()) {
    level.var_7156c06f01c3bbcb.var_151380b90be54a1c = zm_quest::function_91f9590e98d57ff6(s_loc.origin, &function_bc3a788a0ab4e045, &function_57b79c71805bb1cb, "small");
  } else {
    level.var_7156c06f01c3bbcb.var_151380b90be54a1c = zm_quest::function_91f9590e98d57ff6(s_loc.origin, &function_bc3a788a0ab4e045, &function_57b79c71805bb1cb, "extrasmallnohint");
  }

  if(var_97787b06ac7d7c0f) {
    return;
  }

  var_10483588cc9ba8b7 = zm_quest::function_73720cdf21c3cfd7(#"firefly_pluto_upgrade", #"get_freezer_key");

  if(var_10483588cc9ba8b7) {
    function_f9bde6174d271557(3);
    level utility::flag_set("pickup_freezer_key");
  }

  level utility::flag_wait("pickup_freezer_key");

  if(!b_skipped) {
    level thread function_51f12524c830dd09();
  }

  level utility::flag_wait("freezer_open");
}

function private function_c88a45f8fde4c8ee(b_skipped, var_97787b06ac7d7c0f) {
  level callback::remove("on_round_start", &function_a7e0e1022cbc022c);
  level callback::remove(#"on_ai_killed", &function_10d1f97b530ef722);
  common_item::function_134b9624f3886a06(getxhashasset("zmloot_quest_firefly_pluto_freezer_key"), &function_b190a58d96c55ce6);

  if(b_skipped || var_97787b06ac7d7c0f) {
    function_f9bde6174d271557(3);
    level utility::flag_set("pickup_freezer_key");
    function_d87ff6b26179862f(1);
  }
}

function function_10d1f97b530ef722(params) {
  if(isPlayer(params.eattacker)) {
    if(!isDefined(level.var_f9a8aeb32ab2105f)) {
      level.var_f9a8aeb32ab2105f = 0;
    }

    level.var_f9a8aeb32ab2105f++;
  }
}

function function_b190a58d96c55ce6(params) {
  if(level.var_7156c06f01c3bbcb.var_dd28b7404d1826e1) {
    level.var_7156c06f01c3bbcb.var_dd28b7404d1826e1 freescriptable();
  }

  level.var_7156c06f01c3bbcb.var_dd28b7404d1826e1 = params.item;
}

function private function_f5fcf3656a8e327b() {
  if(level utility::flag("drop_freezer_key")) {
    return false;
  }

  if(level utility::flag("pickup_freezer_key")) {
    return false;
  }

  return true;
}

function private function_a7e0e1022cbc022c(params) {
  level endon(#"game_ended");
  level endon(#"on_round_end");
  level endon(#"drop_freezer_key");
  level endon(#"freezer_open");

  if(!level.var_4167c56f077e1806.completed) {
    return;
  }

  if(!function_f5fcf3656a8e327b()) {
    return;
  }

  utility::flag_clear("kill_the_zomibe");

  if(!level.var_40d4e79a4348918c) {
    while(true) {
      if(!(isDefined(level.var_f9a8aeb32ab2105f) && isDefined(level.var_a009ab14ee0d3223.var_5c8829ccd69f3862))) {
        wait 1;
        continue;
      }

      if(level.var_f9a8aeb32ab2105f >= level.var_a009ab14ee0d3223.var_5c8829ccd69f3862 / 2) {
        break;
      }

      wait 1;
    }
  }

  percent = randomintrange(1, 100);

  if(!level.var_da6fc76b2f0d0594) {
    percent = 0;
  }

  utility::flag_wait("zone_exit115_diner_active");

  if(percent <= 60) {
    s_spawn_loc = utility::getStruct("freezer_key_zombie_spawner", "script_noteworthy");
    aitype = "sat_spawner_zombie_base_zm_firefly_cook";
    zombie = mp_agent::spawnnewagentaitype(aitype, s_spawn_loc.origin, s_spawn_loc.angles, "team_two_hundred");

    if(isDefined(zombie)) {
      zombie.no_powerups = 1;
      zombie val::set("firefly_pluto", "ignore_cleanup", 1);
      zombie.ignore_enemy_count = 1;
      zombie.var_772c1d46c61305f8 = 1;
      zombie.var_825b17c932865df = 1;
      zombie.b_ignore_cleanup = 1;
      zombie.var_a13bed1ac47e1b2c = 1;
      zombie.var_7ee152b43c7188e1 = 1;
      zombie.var_33d9fb83f023e633 = 1;
      zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("sprint" == "super_sprint" || "sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "sprint" == "sprint" ? "run" : "sprint", "zm_quest", 6);
      zombie thread zone_spawner::function_ce10e453e7f7bb8e(s_spawn_loc);
      zombie thread zone_spawner::function_f9d3af30e993a949();
      zombie thread function_6b5db4e14d893ad8();
      level.var_7156c06f01c3bbcb.var_cbdf78f4e9f87985 = zombie;
      utility::flag_set("kill_the_zomibe");
      level thread function_51f12524c830dd09();
    }
  }
}

function function_bc3a788a0ab4e045(player) {
  function_d87ff6b26179862f(0);
}

function function_d87ff6b26179862f(var_97787b06ac7d7c0f) {
  if(!level utility::flag("pickup_freezer_key")) {
    return;
  }

  level utility::flag_set("freezer_open");
  s_loc = utility::getStruct("abom_carcass_itemspawn", "script_noteworthy");
  level.var_7156c06f01c3bbcb.var_f0dbe26ccd792e6e = zm_quest::function_ad467a9e3a104c8e(s_loc.origin, s_loc.angles, %"hash_7130b9e2c7db5079");
  level.var_7156c06f01c3bbcb.var_f0dbe26ccd792e6e.disable_dragged = 1;
  level thread function_583f8dd6f87921a2(1, var_97787b06ac7d7c0f);

  if(isDefined(level.var_7156c06f01c3bbcb.var_151380b90be54a1c)) {
    level.var_7156c06f01c3bbcb.var_151380b90be54a1c zm_quest::function_9170db4686f796e2();
  }
}

function function_57b79c71805bb1cb(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level utility::flag("freezer_open")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level utility::flag("pickup_freezer_key")) {
    if(level zm_sat_firefly::function_24006873400b7a8()) {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_firefly_post/pluto_upgrade_step_4_hint", #type: "HINT_BUTTON"};
    } else {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    }
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_583f8dd6f87921a2(duration, var_97787b06ac7d7c0f) {
  var_eb1cbe6d31019e91 = getEnt("freezer_door_l", #targetname);
  var_eb1cc86d3101b48f = getEnt("freezer_door_r", #targetname);
  var_37bfe8157b62bd6b = getEnt("clip_freezer_door_l", #script_noteworthy);
  var_37bff6157b62dc35 = getEnt("clip_freezer_door_r", #script_noteworthy);

  if(level.var_7156c06f01c3bbcb.lock) {
    var_53e4be8dcc8e3a38 = utility::getStruct(level.var_7156c06f01c3bbcb.lock.target);

    if(var_97787b06ac7d7c0f) {
      level.var_7156c06f01c3bbcb.lock.origin = var_53e4be8dcc8e3a38.origin;
    } else {
      level.var_7156c06f01c3bbcb.lock zm_quest::fake_physicslaunch(var_53e4be8dcc8e3a38.origin, 120);
    }
  }

  if(!var_97787b06ac7d7c0f) {
    wait 0.5;
  }

  if(var_eb1cbe6d31019e91) {
    var_7319bc9fc568fd94 = (var_eb1cbe6d31019e91.angles[0], 187, var_eb1cbe6d31019e91.angles[2]);

    if(var_97787b06ac7d7c0f || duration <= 0) {
      var_eb1cbe6d31019e91.angles = var_7319bc9fc568fd94;
    } else {
      var_eb1cbe6d31019e91 rotateTo(var_7319bc9fc568fd94, duration);
    }
  }

  if(!var_97787b06ac7d7c0f) {
    playsoundatpos(var_eb1cbe6d31019e91.origin + (-5, -5, 10), "evt_zm_freezer_open");
  }

  if(!var_97787b06ac7d7c0f) {
    wait duration;
  }

  if(var_37bfe8157b62bd6b) {
    var_37bfe8157b62bd6b solid();
  }

  if(var_37bff6157b62dc35) {
    var_37bff6157b62dc35 solid();
  }
}

function function_6b5db4e14d893ad8() {
  level endon(#"game_ended");
  level endon(#"drop_freezer_key");
  self waittill(#"death", attacker);

  if(!function_f5fcf3656a8e327b()) {
    return;
  }

  v_drop = self.origin + (0, 0, 48);
  droppoint = undefined;
  trigger = getEnt("trigger_freezer_key_drop_check", "targetname");

  if(self.var_66f3cbed3259b86f || trigger && self istouching(trigger)) {
    s_loc = utility::getStruct("freezer_key_default_drop");
    droppoint = getclosestpointonnavmesh(s_loc.origin) + (0, 0, 4);
  } else {
    pos = self.origin + anglesToForward(self.angles) * 10;
    droppoint = getclosestpointonnavmesh(pos) + (0, 0, 4);
  }

  if(isPlayer(attacker) || isPlayer(attacker.owner) || isPlayer(attacker.var_bd22ba6c600a23a3) || isPlayer(attacker.europa.owner)) {
    if(zone_manager::function_ac62281be3d43322(droppoint, self)) {
      level thread drop_freezer_key(v_drop, droppoint);
      playsoundatpos(v_drop, "uin_zm_common_drop_item_key");
    }
  }

  level.var_7156c06f01c3bbcb.var_cbdf78f4e9f87985 = undefined;
}

function drop_freezer_key(position, droppoint) {
  key = common_item::function_47324f290423b2d1(%"hash_12b4042050eae0dc", position, droppoint, 1, 1);

  if(!key) {
    return;
  }

  level utility::flag_set("drop_freezer_key");
  key thread function_1008e97d6b2bac68();
  key thread function_8ddb52991374fe39();
  level thread function_51f12524c830dd09();
}

function function_31e2ecdc9225e953(player) {
  if(player) {
    player playsoundtoplayer("uin_zm_common_pickup_item_important", player);
  }

  if(level utility::flag("pickup_freezer_key")) {
    return;
  }

  function_f9bde6174d271557(3);

  if(player) {
    zm_quest::function_55fa563df88a2834(#"pluto_upgrade", #"stage", 3, player);
  }

  level utility::flag_set("pickup_freezer_key");
  zm_quest::function_4eefe6de31f5ddab(#"firefly_pluto_upgrade", #"get_freezer_key", 1);
}

function private function_8ddb52991374fe39() {
  var_dd28b7404d1826e1 = self;
  var_dd28b7404d1826e1 endon(#"entitydeleted");
  wait getdvarint(@ "hash_7e4a47961c8f94ec", 300);
  level notify(#"hash_c02e085edbd2452e");
  common_item::function_869d7676e359a627(var_dd28b7404d1826e1);
}

function private function_1008e97d6b2bac68() {
  level waittill(#"hash_c02e085edbd2452e");
  level utility::flag_clear("drop_freezer_key");
  level.var_7156c06f01c3bbcb.var_dd28b7404d1826e1 = undefined;
  level thread function_51f12524c830dd09();
}

function private function_88f7b9a80389940a(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_51f12524c830dd09();
  }

  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb", &function_ae66dee91b378330);

  if(var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("pickup_abom_carcass");
}

function private function_c88a46f8fde4cb21(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !var_97787b06ac7d7c0f && level.wonder_veh) {
    level.wonder_veh namespace_dfdafd23f30f0cfc::function_d696b1e2e8b90e1d();
  }

  if(b_skipped || var_97787b06ac7d7c0f) {
    if(level.var_7156c06f01c3bbcb.var_f0dbe26ccd792e6e) {
      thread common_item::function_869d7676e359a627(level.var_7156c06f01c3bbcb.var_f0dbe26ccd792e6e);
    }

    function_b6a64d2755f80e2c();
  }
}

function private function_b6a64d2755f80e2c(player) {
  function_f9bde6174d271557(4);

  if(isDefined(player)) {
    zm_quest::function_55fa563df88a2834(#"pluto_upgrade", #"stage", 4, player);
    player playsoundtoplayer("fly_zm_item_pickup_generic", player);
  }

  level namespace_dfdafd23f30f0cfc::function_51dc48d237696103();
  level utility::flag_set("pickup_abom_carcass");
}

function private function_ae66dee91b378330() {
  if(utility::flag("pickup_abom_carcass")) {
    return 3;
  }

  return 0;
}

function private function_88f7b4a80389890b(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_51f12524c830dd09();
  }

  level utility::flag_set("pause_tessie_task_wvq_1");

  if(isDefined(level.var_8cff5e93e7f5e8) && (level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_292de6481f568fc8" || level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_118650abf6b05f4f")) {
    level val::set("task_wvq", "task_logic_activate", 0);
  }

  if(var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("upgraded_pluto_to_stage_" + 3);
}

function private function_c88a47f8fde4cd54(b_skipped, var_97787b06ac7d7c0f) {
  utility::clearsharedfunc(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb");
  level utility::flag_clear("pause_tessie_task_wvq_1");

  if(!level val::get("task_logic_activate")) {
    level val::set("task_wvq", "task_logic_activate");
  }

  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("upgraded_pluto_to_stage_" + 3);
    level.wonder_veh.var_e1230b4b12571ca0 = 3;
    level namespace_dfdafd23f30f0cfc::function_e3c9a4bcb7b0a8c2();

    if(level utility::flag("pause_tessie_task_wvq_1")) {
      level utility::flag_clear("pause_tessie_task_wvq_1");

      if(!level val::get("task_logic_activate")) {
        level val::set("task_wvq", "task_logic_activate");
      }
    }
  }

  level thread zm_quest::function_ad7936cf139a7fd7(10);

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    function_d8a66fd0a435c488();
  }
}

function private function_d8a66fd0a435c488() {
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_657dda0bbf76633b", #"reach_diner");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_657dda0bbf76633b", #"hash_616dc070e68244c1");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_657dda0bbf76633b", #"hash_9bc4afb03d05d168");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_657dda0bbf76633b", #"get_freezer_key");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_657dda0bbf76633b", #"open_freezer");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_657dda0bbf76633b", #"pickup_abom_carcass");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_657dda0bbf76633b", #"hash_173b92792d6221e1");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_657dda0bbf76633b", #"reach_diner");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_657dda0bbf76633b", #"hash_616dc070e68244c1");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_657dda0bbf76633b", #"hash_9bc4afb03d05d168");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_657dda0bbf76633b", #"get_freezer_key");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_657dda0bbf76633b", #"open_freezer");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_657dda0bbf76633b", #"pickup_abom_carcass");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_657dda0bbf76633b", #"hash_173b92792d6221e1");
}

function private function_88f7b3a8038986d8(b_skipped, var_97787b06ac7d7c0f) {
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb", &function_a6bd52ff5426ce61);

  if(var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("mg_part_picked_up");
}

function private function_c88a48f8fde4cf87(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    function_62e5ff7e85e126a4(undefined, 1);
  }
}

function private function_62e5ff7e85e126a4(player, var_97787b06ac7d7c0f) {
  function_f9bde6174d271557(5);
  level utility::flag_set("mg_part_picked_up");

  if(!var_97787b06ac7d7c0f) {
    if(isDefined(player)) {
      zm_quest::function_55fa563df88a2834(#"pluto_upgrade", #"stage", 5, player);
      player playsoundtoplayer("uin_zm_common_pickup_item_mechanical", player);
    }

    overlord::playevent(#"hash_5d88defed742c38a", level.players);
    wait 1;

    if(player) {
      player thread zm_vo::function_8c1a12974bd11f01(#"turret_barrel_response", #"bc_flavor_player_positive");
    }
  }

  if(level.var_2b5fa68e6a533218.var_249df699cacaa6d3) {
    destroynavobstacle(level.var_2b5fa68e6a533218.var_249df699cacaa6d3);
  }

  if(!var_97787b06ac7d7c0f) {
    foreach(other_player in level.players) {
      other_player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_firefly_artifact_3");
    }

    zm_quest::function_4eefe6de31f5ddab(#"firefly_pluto_upgrade", #"hash_c03ed964990dd2bc", 1);
  }

  level namespace_dfdafd23f30f0cfc::function_8ec246c4c83d94a0();
}

function private function_a6bd52ff5426ce61() {
  if(utility::flag("mg_part_picked_up")) {
    return 4;
  }

  return 0;
}

function private function_88f7b6a803898d71(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("pause_tessie_task_wvq_2");

  if(isDefined(level.var_8cff5e93e7f5e8) && (level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_292de6481f568fc8" || level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_118650abf6b05f4f")) {
    level val::set("task_wvq", "task_logic_activate", 0);
  }

  if(var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("upgraded_pluto_to_stage_" + 4);
}

function private function_c88a49f8fde4d1ba(b_skipped, var_97787b06ac7d7c0f) {
  utility::clearsharedfunc(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb");
  level utility::flag_clear("pause_tessie_task_wvq_2");

  if(!level val::get("task_logic_activate")) {
    level val::set("task_wvq", "task_logic_activate");
  }

  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("upgraded_pluto_to_stage_" + 4);
    level.wonder_veh.var_e1230b4b12571ca0 = 4;
    level namespace_dfdafd23f30f0cfc::function_715b7b9d85eaa0b7();

    if(level utility::flag("pause_tessie_task_wvq_2")) {
      level utility::flag_clear("pause_tessie_task_wvq_2");

      if(!level val::get("task_logic_activate")) {
        level val::set("task_wvq", "task_logic_activate");
      }
    }
  }

  level utility::flag_set("pluto_upgrade_finished");
}

function private function_134b765317c2aed6(params) {
  itembundle = params.bundle;

  switch (itembundle.ref) {
    case #"hash_7cd2afde7bd70cb":
      level function_31e2ecdc9225e953(self);
      break;
    case #"hash_ce630d7b3b29d61b":
      level function_b6a64d2755f80e2c(self);
      break;
    case #"hash_45b54c85d0730fc9":
      level function_62e5ff7e85e126a4(self);
      break;
    default:
      break;
  }
}

function function_51f12524c830dd09() {
  self notify(#"hash_c940db527c46200");
  self endon(#"hash_c940db527c46200");
  level endon(#"game_ended");
  var_dd7c19dbdfeef2f2 = level.var_7a9189a1c01f00be.steps[level.var_7a9189a1c01f00be.steps.size - 1];

  if(var_dd7c19dbdfeef2f2.completed) {
    return;
  }

  while(!level.var_e31c12da3fb0b953.started) {
    waitframe();
  }

  var_fa2fcbad5cf5ed09 = zm_quest::function_878e500f7d327f32(level.var_7a9189a1c01f00be.ref, #"hash_173b92792d6221e1");
  var_fa2fcbad5cf5ed09 endon(#"hash_2c4eefaf7e2b24b6");
  level.var_7a9189a1c01f00be utility::function_adae3a467e19ce3("block_update_guidance");
  var_55523848b5db4b9e = level zm_quest::get_quest(#"hash_29e7a4529a5615ed");
  var_55523848b5db4b9e utility::ent_flag_wait("zm_quest_completed");
  var_f1fda4194b5323db = level.var_7a9189a1c01f00be.steps[level.var_7a9189a1c01f00be.var_7be076c9078045aa];
  ref = zm_quest::function_4616ff5bc47ea2f7(#"hash_657dda0bbf76633b");

  if(!isDefined(ref)) {
    return;
  }

  if(level zm_sat_firefly::function_24006873400b7a8()) {
    if(var_f1fda4194b5323db.ref == #"reach_diner") {
      s_loc = utility::getStruct("pluto_upgrade_abom_step1");
      zm_quest::update_guidance([[s_loc.origin, 150, s_loc.radius]], #"hash_657dda0bbf76633b", #"reach_diner");
      return;
    }

    if(var_f1fda4194b5323db.ref == #"get_freezer_key") {
      if(!utility::flag("kill_the_zomibe")) {
        s_loc = utility::getStruct("pluto_upgrade_abom_step2");
        zm_quest::update_guidance([[s_loc.origin, 0, s_loc.radius], [s_loc.origin, 100]], #"hash_657dda0bbf76633b", #"hash_616dc070e68244c1", 1);
      } else if(utility::flag("kill_the_zomibe") && !utility::flag("drop_freezer_key")) {
        s_loc = utility::getStruct("pluto_upgrade_abom_step2");
        zm_quest::update_guidance([[s_loc.origin, 0, s_loc.radius], [level.var_7156c06f01c3bbcb.var_cbdf78f4e9f87985, 70]], #"hash_657dda0bbf76633b", #"hash_9bc4afb03d05d168", 1);
      } else if(!level utility::flag("pickup_freezer_key")) {
        utility::delaythread(1.5, &function_4671f74873a0bc1a);
      } else {
        zm_quest::update_guidance([[level.var_7156c06f01c3bbcb.var_151380b90be54a1c, 0]], #"hash_657dda0bbf76633b", #"open_freezer", 1);
      }

      return;
    }

    if(var_f1fda4194b5323db.ref == #"pickup_abom_carcass") {
      var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(level.var_7156c06f01c3bbcb.var_f0dbe26ccd792e6e, 0, undefined, level.var_7156c06f01c3bbcb.var_f0dbe26ccd792e6e);
      zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_657dda0bbf76633b", #"open_freezer");
      return;
    }

    if(var_f1fda4194b5323db.ref == #"hash_173b92792d6221e1") {
      if(zm_quest::function_625cc874b6861487(#"hash_657dda0bbf76633b", #"hash_173b92792d6221e1")) {
        return;
      }

      zm_quest::update_guidance([[level.s_garage.var_f6e7c40f830138d1.interaction, 55]], #"hash_657dda0bbf76633b", #"hash_173b92792d6221e1");
    }
  }
}

function private function_4671f74873a0bc1a() {
  if(!level.var_7156c06f01c3bbcb.var_dd28b7404d1826e1) {
    return;
  }

  var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(level.var_7156c06f01c3bbcb.var_dd28b7404d1826e1, 2, undefined, level.var_7156c06f01c3bbcb.var_dd28b7404d1826e1);
  zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_657dda0bbf76633b", #"get_freezer_key", 1);
}

function private function_a54c943c42f71a87() {
  if(!level zm_sat_firefly::function_24006873400b7a8()) {
    return false;
  }

  if(!namespace_f8e49ea48e14e7d0::function_bb129b51b3f383ae()) {
    return false;
  }

  return true;
}

function private function_f9bde6174d271557(stage) {
  zm_quest::function_b57dfe9625966b0b(#"pluto_upgrade", 0, #"stage", stage);
}

function private function_288fb21b76dbbe94(var_8d3073d69d0ee3d1, offset = undefined, radius = undefined, var_895bdd0db4c4515 = undefined, str_label = undefined, var_7658622ac37ea4e5 = undefined) {
  assert(var_8d3073d69d0ee3d1, "<dev string:x24>");
  return [[var_8d3073d69d0ee3d1, offset, radius, str_label, var_7658622ac37ea4e5, var_895bdd0db4c4515]];
}

function private function_d25da2a0f1e1a4e5() {
  if(level.var_7156c06f01c3bbcb.lock) {
    var_53e4be8dcc8e3a38 = utility::getStruct(level.var_7156c06f01c3bbcb.lock.target);

    while(true) {
      sphere(level.var_7156c06f01c3bbcb.lock.origin, 10, (1, 0, 0));
      sphere(var_53e4be8dcc8e3a38.origin, 10, (0, 1, 1));
      waitframe();
    }
  }
}

function private setup_devgui() {
  zm_quest::function_bc99f123a684344f(#"firefly_pluto_upgrade");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x43>", "<dev string:x4e>", &function_3431b4fa2b5442f4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5d>", "<dev string:x7a>", &function_ef3ef36620a1b49c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8d>", "<dev string:xa7>", &function_a8104bad831767bf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc7>", "<dev string:xda>", &function_5a603e3aeb3fd044);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf3>", "<dev string:x105>", &function_22817b49a22b55b6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x11d>", "<dev string:x132>", &function_7ee1910e9bdd9cfc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14d>", "<dev string:x167>", &function_2ddfab42c88b7529);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x186>", "<dev string:x19e>", &function_a55822bb485ad859);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1bc>", "<dev string:x1d0>", &function_da9d499ffa7af359);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ea>", "<dev string:x203>", &function_65cc2e37fbc078de);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x222>", "<dev string:x203>", &function_36dfbe41b4bf88b8);
  devgui::function_cd4e263c1f3018ae("<dev string:x234>", "<dev string:x24b>" + "<dev string:x267>", &function_a8ea77390d3ddd6d);
  devgui::function_cd4e263c1f3018ae("<dev string:x26b>", "<dev string:x283>" + "<dev string:x2a0>", &function_a8ea77390d3ddd6d);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_3431b4fa2b5442f4() {
  self notify(#"hash_eed281131ee1d3b0");
  self endon(#"hash_eed281131ee1d3b0");

  if(level.var_9ac2ccd4800217b5) {
    level notify(#"hash_1855e527140b3173");
    level.var_9ac2ccd4800217b5 = undefined;
    return;
  }

  level.var_9ac2ccd4800217b5 = 1;
  level utility::flag_set("<dev string:x2a5>");
  iprintlnbold("<dev string:x2bf>");
  waitframe();
  function_ef3ef36620a1b49c();
  iprintlnbold("<dev string:x2df>");
  level.var_40d4e79a4348918c = getdvarint(@ "hash_122b428ec538d4d7", 0);
  level.var_da6fc76b2f0d0594 = getdvarint(@ "hash_e8f26a743f1b7a6a", 0);
  function_a7e0e1022cbc022c();
  waitframe();
  function_a8104bad831767bf();
  level utility::flag_wait("<dev string:x2ff>");
  iprintlnbold("<dev string:x30f>");
  function_2ddfab42c88b7529();
  level utility::flag_wait("<dev string:x32a>");
  waitframe();
  function_a55822bb485ad859();
  level utility::flag_wait("<dev string:x33b>");
  iprintlnbold("<dev string:x34e>");
  function_da9d499ffa7af359();
  level utility::flag_wait("<dev string:x369>");
  waitframe();
  level notify(#"hash_3d67d894f2ef19e7");
  iprintlnbold("<dev string:x376>");
  function_65cc2e37fbc078de();
  level utility::flag_wait("<dev string:x38e>");
  wait 2;
  iprintlnbold("<dev string:x3a2>");
  waitframe();
  function_22817b49a22b55b6();
  waitframe();
  function_7ee1910e9bdd9cfc();
  function_36dfbe41b4bf88b8();
  waitframe();
  function_5a603e3aeb3fd044();
}

function private function_ef3ef36620a1b49c() {
  self notify(#"hash_bc97dd2810dfd5f0");
  self endon(#"hash_bc97dd2810dfd5f0");

  while(!level.var_4167c56f077e1806) {
    iprintlnbold("<dev string:x3bc>");
    waitframe();
  }

  if(level.var_4167c56f077e1806.completed) {
    return;
  }

  iprintlnbold("<dev string:x3d1>");
  zm_quest::start_quest(#"firefly_pap_quest");
  i = 0;

  while(i < level.var_4167c56f077e1806.steps.size) {
    zm_quest::function_e65609834444650c(level.var_4167c56f077e1806.steps[i], 0);
    i += 1;
  }

  level.var_4167c56f077e1806 utility::ent_flag_wait("<dev string:x3ee>");
}

function private function_a8104bad831767bf() {
  player = level.players[0];
  player setOrigin((-12161, 3532, 548));
  player setplayerangles((0, 131, 0));
}

function private function_5a603e3aeb3fd044() {
  player = level.players[0];
  player setOrigin((3977, -996, -270));
  player setplayerangles((0, 94, 0));
}

function private function_22817b49a22b55b6() {
  level thread namespace_dfdafd23f30f0cfc::function_4aaca8864b49d3b7();
}

function private function_7ee1910e9bdd9cfc() {
  if(level.wonder_veh) {
    level.wonder_veh thread namespace_dfdafd23f30f0cfc::function_d696b1e2e8b90e1d();
  }
}

function private function_2ddfab42c88b7529() {
  player = level.players[0];
  player thread function_4641de835d2d7cb(level.var_7156c06f01c3bbcb.var_cbdf78f4e9f87985, "<dev string:x401>");
}

function private function_a55822bb485ad859() {
  if(level.var_7156c06f01c3bbcb.var_dd28b7404d1826e1) {
    player = level.players[0];
    player thread function_4641de835d2d7cb(level.var_7156c06f01c3bbcb.var_dd28b7404d1826e1, "<dev string:x267>");
  }
}

function private function_da9d499ffa7af359() {
  player = level.players[0];
  var_69a65ef3de46fc95 = utility::getStruct("<dev string:x414>", "<dev string:x42b>");
  player thread function_4641de835d2d7cb(var_69a65ef3de46fc95, "<dev string:x43d>");
}

function private function_65cc2e37fbc078de() {
  player = level.players[0];
  player thread function_4641de835d2d7cb(level.var_7156c06f01c3bbcb.var_f0dbe26ccd792e6e, "<dev string:x44b>");
}

function private function_36dfbe41b4bf88b8() {
  player = level.players[0];
  player thread function_4641de835d2d7cb(level.wonder_veh, "<dev string:x45e>");
}

function private function_4641de835d2d7cb(target, var_487c7510603edfd9, color, sphere_radius) {
  if(!isDefined(var_487c7510603edfd9)) {
    var_487c7510603edfd9 = "<dev string:x464>";
  }

  if(!isDefined(color)) {
    color = (1, 0, 0);
  }

  if(!isDefined(sphere_radius)) {
    sphere_radius = 10;
  }

  if(!target) {
    return;
  }

  target endon(#"death_or_disconnect");
  level endon(#"hash_1855e527140b3173");
  level endon(#"hash_3d67d894f2ef19e7");

  while(true) {
    if(!target || !target.origin || !self) {
      return;
    }

    line(self.origin, target.origin, color);
    sphere(target.origin, sphere_radius, color);
    print3d(target.origin, var_487c7510603edfd9 + "<dev string:x465>" + length(target.origin - self.origin) + "<dev string:x468>", color);
    waitframe();
  }
}

function private function_a8ea77390d3ddd6d(params) {
  var_b603a7fc89cd1871 = params[0];
  player = level.players[0];
  origin = player.origin + anglesToForward(player.angles) * 30;

  switch (var_b603a7fc89cd1871) {
    case #"hash_4ece991e4b3621f6":
      origin = player.origin + anglesToForward(player.angles) * 30;
      zm_quest::function_ad467a9e3a104c8e(origin, player.angles, %"hash_7130b9e2c7db5079");
      break;
    case #"hash_55425b6c36803a4c":
      origin = player.origin + anglesToForward(player.angles) * 30;
      zm_quest::function_ad467a9e3a104c8e(origin, player.angles, %"hash_12b4042050eae0dc");
      break;
    default:
      break;
  }
}

# /