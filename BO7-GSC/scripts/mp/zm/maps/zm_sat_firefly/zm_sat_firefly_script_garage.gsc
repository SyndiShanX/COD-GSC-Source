/******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_garage.gsc
******************************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\zm_interaction.gsc;
#using scripts\mp\interaction.gsc;
#using script_2ed27b7aecded97e;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_54d7585f0a1791e6;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\gametypes\zm_rb_survival.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_pap_quest.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\loot\common_item;

#namespace namespace_dfdafd23f30f0cfc;

function private autoexec init() {
  if(zm_rb_survival::function_5a5fb9bdfa292b02("ashwood")) {
    level function_8c4ebd807b2b2e6a();
    return;
  } else if(!getdvarint(@ "hash_f7b9b049c411f899", 1) || !namespace_9154afce9aa785d8::function_bdd68e56b5bb1269()) {
    level function_2063b819233f3b35();
    return;
  }

  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_4b9482ccfc73d4d2", &function_8faa213388e59619);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_c662103c9de1c046", &function_d696b1e2e8b90e1d);
  level thread function_4d05e252b954eecf();

  level function_ef03e6fd16e74ac5();
}

function private function_4d05e252b954eecf() {
  level endon(#"game_ended");
  level._effect["firefly_vehicle_teleport_in"] = loadfxasset("vfx_sat_levels_zm_firefly_vehicle_show");
  level._effect["firefly_vehicle_teleport_out"] = loadfxasset("vfx_sat_levels_zm_firefly_vehicle_teleport_out");
  level._effect["garage_player_teleport_out"] = loadfxasset("vfx_sat_firefly_player_teleporting_out");
  level._effect["garage_player_teleport_in"] = loadfxasset("vfx_sat_firefly_player_teleporting_into_seat");
  level utility::flag_wait("zm_sat_firefly_script_garage_cs_completed");
  level.s_garage = utility::getStruct("s_garage", "targetname");
  assert(isDefined(level.s_garage), "<dev string:x24>");
  level.s_garage.var_64351f3b4aa0fe0e = utility::getStruct("garage_pluto_spawn", "targetname");
  level function_e4d36684131fad97();
  level.s_garage function_d194004d8c5f2f4b();
  level.s_garage function_dd4f88bc8f1f5e6c();
  level.s_garage function_a03cb1d9c17d115a();
  level.s_garage function_ffaf721bc3485a78();
  level utility::flag_set("firefly_garage_init");
}

function private function_8c4ebd807b2b2e6a() {
  level endon(#"game_ended");
  level._effect["firefly_vehicle_teleport_in"] = loadfxasset("vfx_sat_levels_zm_firefly_vehicle_show");
  level._effect["firefly_vehicle_teleport_out"] = loadfxasset("vfx_sat_levels_zm_firefly_vehicle_teleport_out");
  level._effect["garage_player_teleport_out"] = loadfxasset("vfx_sat_firefly_player_teleporting_out");
  level._effect["garage_player_teleport_in"] = loadfxasset("vfx_sat_firefly_player_teleporting_into_seat");
  level utility::flag_wait("zm_sat_firefly_script_garage_cs_completed");
  level.s_garage = utility::getStruct("s_garage", "targetname");
  level.s_garage.var_64351f3b4aa0fe0e = utility::getStruct("garage_pluto_spawn", "targetname");
  level.s_garage.a_doors = [];
  var_c226516d84c30fb5 = utility::getStructArray("garage_door", "targetname");

  foreach(struct in var_c226516d84c30fb5) {
    var_4a028b7b0d3d10c2 = spawnscriptable(%"zm_sat_firefly_garage_door", struct.origin, struct.angles);
    var_4a028b7b0d3d10c2.obstacleid = createnavobstaclebybounds(var_4a028b7b0d3d10c2.origin, (200, 10, 200), var_4a028b7b0d3d10c2.angles);
    var_4a028b7b0d3d10c2 setscriptablepartstate("body", struct.script_noteworthy);
    level.s_garage.a_doors[level.s_garage.a_doors.size] = var_4a028b7b0d3d10c2;
  }

  var_d4a9e26a73462858 = utility::getStruct("garage_summon_station", "targetname");
  var_3fdbdd679636dc9a = spawnscriptable(%"zm_sat_firefly_garage_summon_station", var_d4a9e26a73462858.origin, var_d4a9e26a73462858.angles);
  var_3fdbdd679636dc9a setscriptablepartstate("zm_sat_firefly_garage_summon_station_button", "unusable");
  var_26537bdfc7c3b757 = utility::getStruct("garage_upgrade_station", "targetname");
  spawnscriptable(%"zm_sat_firefly_garage_upgrade_station", var_26537bdfc7c3b757.origin, var_26537bdfc7c3b757.angles);
  var_2c9f172dc634ca7e = utility::getStruct("garage_player_teleport_station", "targetname");
  spawnscriptable(%"zm_sat_firefly_garage_player_teleport_station", var_2c9f172dc634ca7e.origin, var_2c9f172dc634ca7e.angles);
  level thread function_ef681de447c0f3d3();
}

function private function_2063b819233f3b35() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_sat_firefly_script_garage_cs_completed");
  s_garage = utility::getStruct("s_garage", "targetname");
  s_garage.a_doors = [];
  var_c226516d84c30fb5 = utility::getStructArray("garage_door", "targetname");

  foreach(struct in var_c226516d84c30fb5) {
    var_4a028b7b0d3d10c2 = spawnscriptable(%"zm_sat_firefly_garage_door", struct.origin, struct.angles);
    var_4a028b7b0d3d10c2.obstacleid = createnavobstaclebybounds(var_4a028b7b0d3d10c2.origin, (200, 10, 200), var_4a028b7b0d3d10c2.angles);
    var_4a028b7b0d3d10c2 setscriptablepartstate("body", struct.script_noteworthy);
  }

  var_d4a9e26a73462858 = utility::getStruct("garage_summon_station", "targetname");
  var_3fdbdd679636dc9a = spawnscriptable(%"zm_sat_firefly_garage_summon_station", var_d4a9e26a73462858.origin, var_d4a9e26a73462858.angles);
  var_3fdbdd679636dc9a setscriptablepartstate("zm_sat_firefly_garage_summon_station_button", "unusable");
  var_26537bdfc7c3b757 = utility::getStruct("garage_upgrade_station", "targetname");
  var_f6e7c40f830138d1 = spawnscriptable(%"zm_sat_firefly_garage_upgrade_station", var_26537bdfc7c3b757.origin, var_26537bdfc7c3b757.angles);
  var_2c9f172dc634ca7e = utility::getStruct("garage_player_teleport_station", "targetname");
  var_61dad2b49e65ed64 = spawnscriptable(%"zm_sat_firefly_garage_player_teleport_station", var_2c9f172dc634ca7e.origin, var_2c9f172dc634ca7e.angles);
}

function private function_e4d36684131fad97() {
  level.s_garage.a_doors = [];
  var_c226516d84c30fb5 = utility::getStructArray("garage_door", "targetname");

  foreach(struct in var_c226516d84c30fb5) {
    var_4a028b7b0d3d10c2 = spawnscriptable(%"zm_sat_firefly_garage_door", struct.origin, struct.angles);
    var_4a028b7b0d3d10c2.obstacleid = createnavobstaclebybounds(var_4a028b7b0d3d10c2.origin, (200, 10, 200), var_4a028b7b0d3d10c2.angles);
    var_4a028b7b0d3d10c2 setscriptablepartstate("body", struct.script_noteworthy);
    level.s_garage.a_doors[level.s_garage.a_doors.size] = var_4a028b7b0d3d10c2;
  }

  level thread function_674b9aafcba3b2fa();
}

function private function_674b9aafcba3b2fa() {
  level endon(#"game_ended");
  level endon(#"hash_fcd5fe312810e911");

  if(zm_save::function_1dda3554974a999e()) {
    level zm_save::function_1f44a48caae2acbf();
  }

  level utility::flag_wait("power_on3");
  level function_3fc1fa26f0da7cdc();
  level function_92a7d28d38f64bb();
}

function private function_ef681de447c0f3d3() {
  level endon(#"game_ended");
  level endon(#"hash_fcd5fe312810e911");

  if(zm_save::function_1dda3554974a999e()) {
    level zm_save::function_1f44a48caae2acbf();
  }

  level utility::flag_wait("power_on3");
  level function_3fc1fa26f0da7cdc();
  level utility::flag_set("garage_opened");

  foreach(door in level.s_garage.a_doors) {
    door thread function_38c2aca0fec5db();
  }

  level notify(#"hash_9dbe2e17bffd3b9");
}

function private function_3fc1fa26f0da7cdc() {
  level endon(#"game_ended");
  level endon(#"hash_fcd5fe312810e911");

  while(true) {
    n_players = getplayersinradius(level.s_garage.origin, 600);

    if(n_players.size > 0) {
      return;
    }

    wait 0.2;
  }
}

function private function_92a7d28d38f64bb() {
  if(level.var_6f60871b44475daa) {
    return;
  }

  level utility::flag_set("garage_opened");
  level utility::flag_set("enable_shed_repair");
  level namespace_9d47e1ec96f27741::function_8e273bcb09200a19();
  level.s_garage.var_f6e7c40f830138d1 setscriptablepartstate("body", "usable");
  level.s_garage.var_61dad2b49e65ed64 setscriptablepartstate("body", "usable");
  level.s_garage.var_3fdbdd679636dc9a utility::function_32b24db3127bff40("fx", "unavailable");
  level.s_garage.var_61dad2b49e65ed64 utility::function_32b24db3127bff40("fx", "available");

  foreach(door in level.s_garage.a_doors) {
    door thread function_38c2aca0fec5db();
  }

  if(!level callback::exists("tessie_task_initiated", &function_d696b1e2e8b90e1d)) {
    callback::add("tessie_task_initiated", &function_d696b1e2e8b90e1d);
  }
}

function private function_38c2aca0fec5db() {
  level endon(#"game_ended");

  if(utility::ent_flag("moving")) {
    return;
  }

  utility::ent_flag_set("moving");
  ent = utility::spawn_model("tag_origin", self.origin, self.angles);
  waitframe();
  utility::scriptable_setparententity(ent);
  self setscriptablepartstate("audio", "open");
  ent moveTo(ent.origin + (0, 0, -172), 2.5);
  ent waittill(#"movedone");
  self setscriptablepartstate("audio", "open_complete");
  waitframe();
  utility::scriptable_clearparententity();
  ent delete();
  destroynavobstacle(self.obstacleid);
  utility::ent_flag_clear("moving");
  self freescriptable();
}

function function_4aaca8864b49d3b7() {
  level endon(#"game_ended");
  level utility::flag_wait("firefly_garage_init");

  if(zm_save::function_1dda3554974a999e()) {
    level zm_save::function_1f44a48caae2acbf();
  }

  if(level utility::flag("garage_opened")) {
    return;
  }

  level notify(#"hash_fcd5fe312810e911");
  level function_92a7d28d38f64bb();
}

function private function_d194004d8c5f2f4b() {
  var_26537bdfc7c3b757 = utility::getStruct("garage_upgrade_station", "targetname");

  if(!isDefined(var_26537bdfc7c3b757)) {
    logprint("No upgrade station set up for garage");
    return;
  }

  var_f6e7c40f830138d1 = spawnscriptable(%"zm_sat_firefly_garage_upgrade_station", var_26537bdfc7c3b757.origin, var_26537bdfc7c3b757.angles);
  level.s_garage.var_f6e7c40f830138d1 = var_f6e7c40f830138d1;
  var_f6e7c40f830138d1.interaction = interaction::function_2558ae94964fd952(var_f6e7c40f830138d1, &function_c4894d05efc131fd, undefined, undefined, &function_62c76e65b5633f83);
  var_8c3f6071b4e7e5b = utility::getStruct("garage_pap_hanging_part", "targetname");
  self.var_7b3b1a63ff84d495 = spawnscriptable(%"zm_sat_firefly_garage_pap_part", var_8c3f6071b4e7e5b.origin, var_8c3f6071b4e7e5b.angles);
}

function private function_62c76e65b5633f83(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(interact.b_in_use) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level.wonder_veh.var_7493baa2cd62443 == 4) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  hintstring_obj = {
    #icon: "ui_icon_zm_ping_work_bench", #buttoncallout: &"zm_sat_firefly/pluto_install", #description: &"zm_sat_firefly/shed_upgrade_desc", #title: &"zm_sat_firefly/shed_upgrade_title", #type: "HINT_BUTTON"};

  if(!function_8faa213388e59619()) {
    hintstring_obj.aux_text = &"zm_sat_firefly/shed_upgrade_aux_pluto";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  if(!utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb")) {
    hintstring_obj.aux_text = &"zm_sat_firefly/shed_need_parts";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  } else if(!utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb")) {
    hintstring_obj.aux_text = &"zm_sat_firefly/shed_need_parts";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  } else {
    var_e78d4c1d6e9cddbb = utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb");

    switch (var_e78d4c1d6e9cddbb) {
      case 2:
        hintstring_obj.description = &"zm_sat_firefly/shed_upgrade_pluto_stage_2";
        break;
      case 3:
        hintstring_obj.description = &"zm_sat_firefly/shed_upgrade_pluto_stage_3";
        break;
      case 4:
        hintstring_obj.description = &"zm_sat_firefly/shed_upgrade_pluto_stage_4";
        break;
      default:
        assertmsg("<dev string:x3d>");
        break;
    }
  }

  return hintstring_obj;
}

function private function_c4894d05efc131fd(player) {
  level endon(#"game_ended");

  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(level.wonder_veh.var_7493baa2cd62443 == 4) {
    return;
  }

  if(self.b_in_use) {
    return;
  }

  PLUTO = function_8faa213388e59619();

  if(!PLUTO) {
    return;
  }

  if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb")) {
    stage = utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb");
  }

  if(!stage) {
    return;
  }

  level function_eac021fc543541e2(stage);
  level vehicle_occupancy::eject_all_occupants(PLUTO);
  level namespace_9154afce9aa785d8::function_43afee96b40257ac(PLUTO, 0);
  self.b_in_use = 1;
  player function_9a9f1780b2aba82b();
  result = function_f97ec173d2ad762d(&"zm_sat_firefly/shed_upgrade_caption", undefined, self, player);

  if(isDefined(player)) {
    player val::reset_all("upgrading_pluto");
  }

  if(result) {
    PLUTO thread function_59b20dd58f1292f1(stage, player);
    playsoundatpos(PLUTO.origin + (0, 0, 50), "evt_zm_vehicle_upgrade_oneshot");
  } else {
    wait 0.25;
  }

  level namespace_9154afce9aa785d8::function_43afee96b40257ac(PLUTO, 1);
  self.b_in_use = 0;
}

function private function_9a9f1780b2aba82b() {
  val::set("upgrading_pluto", "killstreaks", 0);
}

function private function_eac021fc543541e2(stage) {
  switch (stage) {
    case 2:
      break;
    case 3:
      break;
    case 4:
      break;
    default:
      assertmsg("<dev string:x3d>");
      break;
  }
}

function private function_59b20dd58f1292f1(stage, player) {
  level endon(#"game_ended");
  PLUTO = self;
  level vehicle_occupancy::eject_all_occupants(PLUTO);
  PLUTO.var_e1230b4b12571ca0 = stage;
  PLUTO.var_17aacd04863e2127 = player;
  level function_f5663dbfa260bd4f(stage);
}

function private function_f5663dbfa260bd4f(stage) {
  switch (stage) {
    case 2:
      level thread function_6aa7df51af5971f1();
      level thread function_102a2b6455cb506a();
      break;
    case 3:
      level thread function_bb0b3f782f531fa9();
      level thread function_e3c9a4bcb7b0a8c2();
      break;
    case 4:
      level thread function_d960c5dc887630e0();
      level thread function_715b7b9d85eaa0b7();
      break;
    default:
      assertmsg("<dev string:x3d>");
      break;
  }
}

function function_51dc48d237696103() {
  if(isDefined(level.s_garage.var_61aaeb1dd6855b47)) {
    return;
  }

  s_loc = utility::getStruct("garage_abom_part", "targetname");
  spawnoptions = common_item::function_bc5ff2958b71a708(s_loc.origin, s_loc.angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;
  positioningdata = common_item::function_b4bee4333994e45a(s_loc.origin, s_loc.angles);
  itembundle = getscriptbundle(%"hash_7130b9e2c7db5079");
  level.s_garage.var_61aaeb1dd6855b47 = common_item::function_2352d25db9e97696(itembundle, 1, positioningdata, spawnoptions);
  level.s_garage.var_61aaeb1dd6855b47 setscriptablepartstate("zmloot_quest_firefly_pluto_abom_carcass", "visible_unusable");
}

function function_8ec246c4c83d94a0() {
  if(isDefined(level.s_garage.var_80b577a504d11050)) {
    return;
  }

  s_part = utility::getStruct("garage_turret_part", "targetname");
  level.s_garage.var_80b577a504d11050 = spawnscriptable(%"zm_sat_firefly_garage_turret_part", s_part.origin, s_part.angles);
}

function function_102a2b6455cb506a() {
  level endon(#"game_ended");

  if(isDefined(level.s_garage.var_7b3b1a63ff84d495)) {
    level.s_garage.var_7b3b1a63ff84d495 setscriptablepartstate("body", "clean_up");
    wait 0.2;

    if(level.s_garage.var_7b3b1a63ff84d495) {
      level.s_garage.var_7b3b1a63ff84d495 freescriptable();
    }
  }
}

function function_e3c9a4bcb7b0a8c2() {
  level endon(#"game_ended");

  if(isDefined(level.s_garage.var_61aaeb1dd6855b47)) {
    level.s_garage.var_61aaeb1dd6855b47 setscriptablepartstate("zmloot_quest_firefly_pluto_abom_carcass", "garage_clean_up");
    wait 0.2;
    level thread common_item::function_869d7676e359a627(level.s_garage.var_61aaeb1dd6855b47);
  }
}

function function_715b7b9d85eaa0b7() {
  level endon(#"game_ended");

  if(isDefined(level.s_garage.var_80b577a504d11050)) {
    level.s_garage.var_80b577a504d11050 setscriptablepartstate("body", "clean_up");
    wait 0.2;
    level.s_garage.var_80b577a504d11050 freescriptable();
  }
}

function private function_dd4f88bc8f1f5e6c() {
  var_d4a9e26a73462858 = utility::getStruct("garage_summon_station", "targetname");

  if(!isDefined(var_d4a9e26a73462858)) {
    logprint("No summon station set up for garage");
    return;
  }

  var_3fdbdd679636dc9a = spawnscriptable(%"zm_sat_firefly_garage_summon_station", var_d4a9e26a73462858.origin, var_d4a9e26a73462858.angles);
  level.s_garage.var_3fdbdd679636dc9a = var_3fdbdd679636dc9a;
  var_3fdbdd679636dc9a.interaction = interaction::function_2558ae94964fd952(var_3fdbdd679636dc9a, &function_be367aedef9c1b0, undefined, undefined, &function_528f18ce37d0240e);
  level thread function_faf428e6e9d26b01();
}

function private function_faf428e6e9d26b01() {
  level endon(#"game_ended");

  while(true) {
    if(level utility::flag("warping_pluto")) {
      wait 1;
      continue;
    }

    var_371f1ab71cabbc5b = zone_manager::function_90e5c3e2272b0130(level.wonder_veh.origin);

    if(!level utility::flag("garage_opened")) {
      waitframe();
      continue;
    }

    if(!isDefined(var_371f1ab71cabbc5b)) {
      level utility::flag_set("garage_summon_available");

      if(level.s_garage.var_3fdbdd679636dc9a getscriptablepartstate("fx") != "cooldown") {
        if(level function_9e072546e720b7d6()) {
          level.s_garage.var_3fdbdd679636dc9a utility::function_32b24db3127bff40("fx", "ready");
        } else {
          level.s_garage.var_3fdbdd679636dc9a utility::function_32b24db3127bff40("fx", "unavailable");
        }
      }
    } else if(level.wonder_veh.occupants.size == 0 && var_371f1ab71cabbc5b.occupants.size == 0) {
      level utility::flag_set("garage_summon_available");

      if(level.s_garage.var_3fdbdd679636dc9a getscriptablepartstate("fx") != "cooldown") {
        if(level function_9e072546e720b7d6()) {
          level.s_garage.var_3fdbdd679636dc9a utility::function_32b24db3127bff40("fx", "ready");
        } else {
          level.s_garage.var_3fdbdd679636dc9a utility::function_32b24db3127bff40("fx", "unavailable");
        }
      }
    } else if(level.wonder_veh.occupants.size > 0 || var_371f1ab71cabbc5b.occupants.size > 0) {
      level utility::flag_clear("garage_summon_available");

      if(level.s_garage.var_3fdbdd679636dc9a getscriptablepartstate("fx") != "cooldown") {
        level.s_garage.var_3fdbdd679636dc9a utility::function_32b24db3127bff40("fx", "unavailable");
      }
    }

    wait 1;
  }
}

function private function_528f18ce37d0240e(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  hintstring_obj = {
    #var_d3e5c3e8160e26e1: 1000, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: "sat_ui_icon_zm_vehicle_summoning_station", #buttoncallout: &"shared_hintstrings/buy", #description: &"zm_sat_firefly/shed_summon_desc", #title: &"zm_sat_firefly/shed_summon_title", #type: "HINT_BUTTON"};

  if(!level utility::flag("garage_opened")) {
    hintstring_obj.aux_text = &"shared_hintstrings/need_power_red";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  if(level utility::flag("garage_summon_cooling_down")) {
    hintstring_obj.aux_text = &"zm_sat_firefly/shed_summon_cooldown_aux";
    hintstring_obj.var_776a268784e089af = &"zm_sat_firefly/shed_summon_timer_text";
    hintstring_obj.var_d3e5c3e8160e26e1 = level.s_garage.var_1b29769ac8e13b72;
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  if(level function_8faa213388e59619()) {
    hintstring_obj.aux_text = &"zm_sat_firefly/shed_pluto_here_aux";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  if(!level utility::flag("garage_summon_available")) {
    hintstring_obj.aux_text = &"zm_sat_firefly/shed_summon_pluto_abandon";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  if(!player currency::function_a1686337d9f29f1f(#"essence", 1000)) {
    hintstring_obj.aux_text = &"shared_hintstrings/not_enough_essence";
    hintstring_obj.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  return hintstring_obj;
}

function private function_be367aedef9c1b0(player) {
  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(!level function_9e072546e720b7d6(player)) {
    return;
  }

  player currency::attempt_purchase(#"essence", 1000);
  level thread function_f267de13efa4d91b();
  level thread function_dc659749a37ca47(player);
  level.wonder_veh function_d696b1e2e8b90e1d();
}

function private function_f267de13efa4d91b() {
  level endon(#"game_ended");
  level.s_garage.var_1b29769ac8e13b72 = 30;
  level utility::flag_set("garage_summon_cooling_down");
  level.s_garage.var_3fdbdd679636dc9a utility::function_32b24db3127bff40("fx", "cooldown");

  while(true) {
    if(level.s_garage.var_1b29769ac8e13b72 <= 0) {
      level utility::flag_clear("garage_summon_cooling_down");
      level.s_garage.var_3fdbdd679636dc9a setscriptablepartstate("additional_sfx", "cooldown_finished");

      if(function_9e072546e720b7d6()) {
        level.s_garage.var_3fdbdd679636dc9a utility::function_32b24db3127bff40("fx", "ready");
        return;
      }

      level.s_garage.var_3fdbdd679636dc9a utility::function_32b24db3127bff40("fx", "unavailable");
      return;
    }

    level.s_garage.var_1b29769ac8e13b72--;
    wait 1;
  }
}

function private function_9e072546e720b7d6(player) {
  if(!level utility::flag("garage_summon_available")) {
    return false;
  }

  if(level utility::flag("garage_summon_cooling_down")) {
    return false;
  }

  if(isDefined(player)) {
    if(!player currency::function_a1686337d9f29f1f(#"essence", 1000)) {
      return false;
    }
  }

  if(level function_8faa213388e59619()) {
    return false;
  }

  if(!level utility::flag("garage_opened")) {
    return false;
  }

  if(level.wonder_veh utility::ent_flag("hermes_ufo_activated")) {
    return false;
  }

  return true;
}

function private function_a03cb1d9c17d115a() {
  var_2c9f172dc634ca7e = utility::getStruct("garage_player_teleport_station", "targetname");

  if(!isDefined(var_2c9f172dc634ca7e)) {
    logprint("No player teleport station set up for garage");
    return;
  }

  var_61dad2b49e65ed64 = spawnscriptable(%"zm_sat_firefly_garage_player_teleport_station", var_2c9f172dc634ca7e.origin, var_2c9f172dc634ca7e.angles);
  level.s_garage.var_61dad2b49e65ed64 = var_61dad2b49e65ed64;
  var_61dad2b49e65ed64.interaction = interaction::function_2558ae94964fd952(var_61dad2b49e65ed64, &function_6a148ae0a87b28d2, undefined, undefined, &function_905cad6388d7b098);
  var_61dad2b49e65ed64.interaction thread function_2dd8cd70df65453d();
}

function private function_ffaf721bc3485a78() {
  var_8615e948578b90d = [];
  var_8615e948578b90d = utility::getStructArray("boss_garage_player_teleport_station", "targetname");

  foreach(struct in var_8615e948578b90d) {
    if(!isDefined(struct)) {
      logprint("No Boss player teleport station set up for garage");
      return;
    }

    var_6550a2279a3c6572 = spawnscriptable(%"zm_sat_firefly_garage_player_teleport_station", struct.origin, struct.angles);
    level.s_garage.var_6550a2279a3c6572 = var_6550a2279a3c6572;
    level.s_garage.var_6550a2279a3c6572 setscriptablepartstate("Body", "usable");
    var_6550a2279a3c6572.interaction = interaction::function_2558ae94964fd952(var_6550a2279a3c6572, &function_6a148ae0a87b28d2, undefined, undefined, &function_905cad6388d7b098);
    var_6550a2279a3c6572.interaction thread function_2dd8cd70df65453d();
  }
}

function private function_905cad6388d7b098(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  hintstring_obj = {
    #var_d3e5c3e8160e26e1: 500, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: "sat_ui_icon_zm_player_teleport_station", #buttoncallout: &"shared_hintstrings/buy", #description: &"zm_sat_firefly/shed_player_desc", #title: &"zm_sat_firefly/shed_player_title", #type: "HINT_BUTTON"};

  if(level.wonder_veh utility::ent_flag("hermes_ufo_activated")) {
    hintstring_obj.aux_text = &"zm_sat_firefly/shed_player_pluto_boss";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  if(level.wonder_veh getscriptablepartstate("single") == "vehicle_unusable") {
    hintstring_obj.aux_text = &"zm_sat_firefly/shed_teleport_pad_pluto_broken_aux";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  if(level.var_e31c12da3fb0b953.var_7beabd5eecea599c.player == player) {
    hintstring_obj.aux_text = &"zm_sat_firefly/shed_player_has_ab";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  if(level utility::flag("warping_pluto")) {
    hintstring_obj.aux_text = &"zm_sat_firefly/shed_player_pluto_go_in_progress";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  if(level function_8faa213388e59619()) {
    hintstring_obj.aux_text = &"zm_sat_firefly/shed_player_pluto_here_aux";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  if(!player currency::function_a1686337d9f29f1f(#"essence", 500)) {
    hintstring_obj.aux_text = &"shared_hintstrings/not_enough_essence";
    hintstring_obj.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  return hintstring_obj;
}

function private function_6a148ae0a87b28d2(player) {
  if(!function_148c0ab67efbda01(player)) {
    return;
  }

  if(player currency::attempt_purchase(#"essence", 500, 0)) {
    level.s_garage.var_61dad2b49e65ed64 setscriptablepartstate("sfx", "activate");
    player thread function_e754ea0c2844aedc(self);
    level thread function_4aea76ff16b1ab8b(player);
  }
}

function private function_148c0ab67efbda01(player) {
  if(isDefined(player) && player.interactions_disabled) {
    return false;
  }

  if(level.var_e31c12da3fb0b953.var_7beabd5eecea599c.player == player) {
    return false;
  }

  if(!function_600acd31f16ed0f9()) {
    return false;
  }

  return true;
}

function private function_600acd31f16ed0f9() {
  if(!level.wonder_veh) {
    return false;
  }

  if(level utility::flag("warping_pluto")) {
    return false;
  }

  if(level function_8faa213388e59619()) {
    return false;
  }

  if(level.wonder_veh getscriptablepartstate("single") == "vehicle_unusable") {
    return false;
  }

  return true;
}

function private function_2dd8cd70df65453d() {
  level endon(#"game_ended");

  while(true) {
    if(self getscriptablepartstate("fx") == "teleport_in_progress") {
      waitframe();
      continue;
    }

    if(!function_600acd31f16ed0f9()) {
      utility::function_32b24db3127bff40("fx", "unavailable");
    } else {
      utility::function_32b24db3127bff40("fx", "available");
    }

    waitframe();
  }
}

function private function_e754ea0c2844aedc(var_aae200445a3d7332) {
  if(!isDefined(level.wonder_veh)) {
    logprint("<dev string:x69>");

    return;
  }

  level endon(#"game_ended");

  if(isDefined(var_aae200445a3d7332)) {
    var_aae200445a3d7332 disablescriptableplayeruse(self);
  }

  player = self;
  player endon(#"death_or_disconnect");
  player val::set("garage_teleport", "allow_movement", 0);
  player val::set("garage_teleport", "damage", 0);
  player val::set("garage_teleport", "killstreaks", 0);

  if(isDefined(var_aae200445a3d7332)) {
    var_aae200445a3d7332 setscriptablepartstate("fx", "teleport_in_progress");
  }

  player thread zm_utility::function_9cf333522f114129(1, 0.2);
  player playsoundtoplayer(#"evt_player_teleport_out", player);
  playFX(level._effect["garage_player_teleport_out"], player.origin);
  wait 0.25;
  player function_ac0b2ab76cef42d2();
  player val::reset_all("garage_teleport");

  if(isDefined(var_aae200445a3d7332)) {
    var_aae200445a3d7332 enablescriptableplayeruse(self);
  }
}

function private function_ac0b2ab76cef42d2() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(level.wonder_veh getscriptablepartstate("single") == "vehicle_unusable") {
    logprint("<dev string:xa7>");

    return;
  }

  self playsoundtoplayer(#"evt_player_teleport_in", self);

  if(vehicle_occupancy::function_42362fb16a07025e(level.wonder_veh, "driver", self) && getdvarint(@ "hash_6e854b0e361d667c") == 0) {
    seat_id = "driver";
  } else {
    seat_id = vehicle_occupancy::function_79f80964bb18e6c6(level.wonder_veh, self, "driver");
  }

  if(!isDefined(seat_id)) {
    seat_id = "driver";
  }

  self function_b14dead5d492aa48(1);
  thread vehicle_occupancy::enter(level.wonder_veh, seat_id, self);
  currtime = 0;

  while(!vehicle::is_in_vehicle()) {
    if(currtime >= 3) {
      return;
    }

    wait 0.1;
    currtime += 0.1;
  }

  self function_b14dead5d492aa48(0);

  switch (seat_id) {
    case #"hash_1c567a9fd8fadb0a":
      tag = "tag_gunner_turret1";
      break;
    case #"hash_b19724c2fdfb9d3f":
      tag = "tag_seat_0";
      break;
    case #"hash_d483a45eab71d645":
      tag = "tag_seat_1";
      break;
    case #"hash_5173951ca5f38fce":
      tag = "tag_seat_2";
      break;
    case #"hash_d3214a911a48d323":
      tag = "tag_seat_3";
      break;
  }

  playFXOnTag(level._effect["garage_player_teleport_in"], level.wonder_veh, tag);
}

function private function_b81057cc8a07039a() {
  var_a16811a742ca0143 = [];

  for(i = 1; i <= 4; i++) {
    str_tag = "tag_passenger_" + i;
    var_24efaf9a2fadc0b8 = spawnStruct();
    var_24efaf9a2fadc0b8.origin = level.wonder_veh gettagorigin(str_tag);
    var_24efaf9a2fadc0b8.angles = level.wonder_veh gettagangles(str_tag);
    var_a16811a742ca0143[var_a16811a742ca0143.size] = var_24efaf9a2fadc0b8;
  }

  assert(var_a16811a742ca0143.size > 0, "<dev string:xe8>");
  var_467b69be7f5411fb = var_a16811a742ca0143[0];
  furthest_dist = 0;

  foreach(var_24efaf9a2fadc0b8 in var_a16811a742ca0143) {
    closest_player = utility::function_4325398d215ecda5(var_24efaf9a2fadc0b8.origin, level.players);
    var_9095b99005681d0 = distance2d(closest_player.origin, var_24efaf9a2fadc0b8.origin);

    if(var_9095b99005681d0 > furthest_dist) {
      furthest_dist = var_9095b99005681d0;
      var_467b69be7f5411fb = var_24efaf9a2fadc0b8;
    }
  }

  return var_467b69be7f5411fb;
}

function function_82f0c80b5da6df1d() {
  self notify(#"hash_2a16ad9df2fb60a8");
  self endon(#"hash_2a16ad9df2fb60a8");
  level endon(#"game_ended");
}

function private function_42bfb931b6829384() {
  level endon(#"game_ended");

  while(true) {
    if(level.wonder_veh.health > 50) {
      level.s_garage.var_61dad2b49e65ed64 utility::function_32b24db3127bff40("fx", "available");
      return;
    }

    waitframe();
  }
}

function function_d696b1e2e8b90e1d(params) {
  level endon(#"game_ended");
  level utility::flag_clear("garage_summon_available");
  PLUTO = self;
  level.wonder_veh namespace_9154afce9aa785d8::function_934c783b411fa6cc(level.s_garage.var_64351f3b4aa0fe0e.origin, level.s_garage.var_64351f3b4aa0fe0e.angles, (0, 20, 0));
}

function private function_8faa213388e59619() {
  var_add18175a5765096 = vehicle_getarrayinradius(level.s_garage.origin, level.s_garage.radius);

  foreach(veh in var_add18175a5765096) {
    if(veh.var_b6a3f46ec4332fd8) {
      var_371f1ab71cabbc5b = zone_manager::function_90e5c3e2272b0130(veh.origin);

      if(var_371f1ab71cabbc5b.script_zone_name == "zone_sunken_garage") {
        return veh;
      }
    }
  }

  return 0;
}

function private function_f97ec173d2ad762d(var_3f77d5fa92c1edbb, var_cd4667836c1fcc24, interact_ent, player) {
  level endon(#"game_ended");
  player.var_461bbd46ebde67fa = 1;
  waitframe();
  player thread zm_interaction::function_307c21197e0798d4(var_3f77d5fa92c1edbb, var_cd4667836c1fcc24);
  player zm_quest::function_eb3a5a6c3f4f3ba6({
    #var_d7c6a535c5ff30e1: "upgrading_pluto"});
  player playLoopSound("amb_zm_garage_upgrade_station_craft_lp");
  result = player zm_interaction::function_df340931f1a0fe6e(undefined, interact_ent, 128);

  if(isDefined(player.var_a0de55e36be21b7a)) {
    player thread zm_interaction::function_7c7ed762cd4d0333();
  }

  player.var_461bbd46ebde67fa = 0;
  player zm_quest::function_b94186b3fb991490({
    #var_d7c6a535c5ff30e1: "upgrading_pluto"});
  player stoploopsound("amb_zm_garage_upgrade_station_craft_lp");
  return result;
}

function private function_6aa7df51af5971f1() {
  level endon(#"game_ended");

  foreach(flag in level.var_bbe2ae9963c25f75) {
    if(level utility::flag(flag)) {
      return;
    }
  }

  if(utility::percent_chance(50)) {
    var_fbc538b4eee613f2 = #"hash_cee4ccd360375d2d";
  } else {
    var_fbc538b4eee613f2 = #"hash_c625682c7e13a507";
  }

  level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", var_fbc538b4eee613f2, 1);
  a_players = getplayersinradius(level.wonder_veh.origin, 500);

  foreach(player in a_players) {
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_d9b0f7f9f6c1fc8");

    if(var_db75d3de862ce072) {
      break;
    }
  }

  overlord::playevent(#"entity_first_time", level.players, 5);

  while(true) {
    if(!overlord::function_dce0a14273dfa0a8()) {
      break;
    }

    waitframe();
  }

  a_players = arrayrandomize(level.players);

  foreach(player in a_players) {
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_4420aa51cdc0a459");

    if(var_db75d3de862ce072) {
      return;
    }
  }

  foreach(player in a_players) {
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_4420aa51cdc0a459", #"hash_5212ed7ec42f115a");

    if(var_db75d3de862ce072) {
      return;
    }
  }
}

function private function_bb0b3f782f531fa9() {
  level endon(#"game_ended");
  level.wonder_veh endon(#"death");

  if(utility::percent_chance(50)) {
    var_fbc538b4eee613f2 = #"hash_cee4ccd360375d2d";
  } else {
    var_fbc538b4eee613f2 = #"hash_c625572c7e138824";
  }

  level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", var_fbc538b4eee613f2, 1);
  a_players = getplayersinradius(level.wonder_veh.origin, 500);
  a_players = arrayrandomize(a_players);

  foreach(player in a_players) {
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"pluto_upgrade_response");

    if(var_db75d3de862ce072) {
      return;
    }
  }
}

function private function_d960c5dc887630e0() {
  level endon(#"game_ended");
  level.wonder_veh endon(#"death");

  if(utility::percent_chance(50)) {
    var_fbc538b4eee613f2 = #"hash_ced8771285b7948d";
  } else {
    var_fbc538b4eee613f2 = #"hash_131a1fd3868ad1a8";
  }

  level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", var_fbc538b4eee613f2, 1);
  a_players = getplayersinradius(level.wonder_veh.origin, 500);
  a_players = arrayrandomize(a_players);

  foreach(player in a_players) {
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"pluto_upgrade_response");

    if(var_db75d3de862ce072) {
      return;
    }
  }
}

function private function_dc659749a37ca47(var_dd682273ab8c4a44) {
  level endon(#"game_ended");
  wait 0.1;
  level utility::flag_waitopen("warping_pluto");
  wait 0.5;

  if(!level.s_garage.var_35c9924182ecb07) {
    level.s_garage.var_35c9924182ecb07 = 0;
  }

  if(gettime() - level.s_garage.var_35c9924182ecb07 <= utility::function_4b74c15943231980(180)) {
    return;
  }

  if(isalive(var_dd682273ab8c4a44) && var_dd682273ab8c4a44 zm_vo::function_c8eac744bb525580()) {
    var_db75d3de862ce072 = var_dd682273ab8c4a44 zm_vo::function_8c1a12974bd11f01(#"pluto_summon");

    if(var_db75d3de862ce072) {
      return;
    }
  }

  a_players = getplayersinradius(level.s_garage.var_64351f3b4aa0fe0e.origin, 500);

  foreach(player in a_players) {
    if(player zm_vo::function_c8eac744bb525580()) {
      var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"pluto_summon");

      if(var_db75d3de862ce072) {
        break;
      }
    }
  }

  if(var_db75d3de862ce072) {
    level.s_garage.var_35c9924182ecb07 = gettime();
  }
}

function private function_4aea76ff16b1ab8b(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  wait 0.75;

  if(!level.s_garage.var_911a07bc8493433c) {
    level.s_garage.var_911a07bc8493433c = 0;
  }

  if(gettime() - level.s_garage.var_911a07bc8493433c <= utility::function_4b74c15943231980(30)) {
    return;
  }

  var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_f74ddb3bbdc48dbb");

  if(var_db75d3de862ce072) {
    level.s_garage.var_911a07bc8493433c = gettime();
  }
}

function private function_ef03e6fd16e74ac5() {
  devgui::function_9082edeb5db93280("<dev string:x114>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12b>", "<dev string:x141>", &function_4519df615bf6d071);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x156>", "<dev string:x16c>", &function_e0ab4db43131a3c9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x181>", "<dev string:x199>", &function_d710859227cac1d2);
  devgui::function_77df7fe7dd273e10();
}

function private function_4519df615bf6d071() {
  var_1df3fb4d168db8af = level.players[0].origin;
  a_players = getplayersinradius(level.players[0].origin, 115);

  foreach(player in a_players) {
    v_dir = vectorNormalize(player.origin - level.players[0].origin + (1, 0, 0));
    player knockback(v_dir, 350);
  }

  wait 0.2;
  level.wonder_veh vehicle_teleport(var_1df3fb4d168db8af, level.wonder_veh.angles);
}

function private function_d710859227cac1d2() {
  player = level.players[getdvarint(@ "hash_a21345761e50cec9", 0)];
  player endon(#"death_or_disconnect");
  player function_e754ea0c2844aedc();
}

function private function_e0ab4db43131a3c9() {
  level.wonder_veh function_d696b1e2e8b90e1d();
}

# /