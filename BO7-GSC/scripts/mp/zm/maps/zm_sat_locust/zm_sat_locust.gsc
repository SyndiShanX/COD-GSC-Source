/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust.gsc
**************************************************************/

#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_floating_rocks.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_fx.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_lighting.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_audio.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_rb.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\shadow_rift_common.gsc;
#using script_65fce064e9f42d6e;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace zm_sat_locust;

function main() {
  namespace_ec3cd915dda3a739::main();
  namespace_2107c5828a1d567a::main();
  namespace_d9504d7d4b688ce0::main();
  namespace_4bfabf086cfd943e::main();
  zm_vo::function_8464c50734af5965();
  load::main();
  compass::setupminimap("compass_map_zm_sat_locust");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level callback::add("zone_changed", &function_50102e6d6b9832c9);
  level.var_7a5a3a48204781da = &function_40d7e60e0d7d4884;
  level.var_4798e0076da78416 = ["vtol_warship", "hellstorm_missile", "chopper_door_gunner", "toma_strike", "ground_drone_unit", "dawg", "rcxd", "sentry_gun"];
  level.var_82608d37301e46de = ["zone_lighthouse_int_puzzle", "zone_lighthouse_int_puzzle_3"];
  level.var_796be4543cb83fec = ["zone_lighthouse_int_puzzle", "zone_lighthouse_int_puzzle_3"];
  level.var_cc4f3ae072c8b107 = ["zone_lighthouse_int_puzzle", "zone_lighthouse_int_puzzle_3"];
  namespace_6aaa7d28b5034da8::function_99944af57c3d2c54("zone_robot_head");
  level.ttlos_suppressasserts = 1;
  level thread namespace_215fa3828a7dd880::init();
  level thread function_b3d56864913cf338();
  level thread function_169d1f2c0912c723();
  level thread function_952d713e75d3b16b();
  level thread function_96736d3459fe734b();
  level thread function_18d7a0868d0f3dc0();
  setDvar(@ "hash_44a9f0f91a98f576", 20);
  setDvar(@ "hash_37f05b20e6e2b254", 15);
  setDvar(@ "hash_3bdc2896f05e40ac", 0.5);
}

function function_169d1f2c0912c723() {
  utility::flag_wait("magicbox_ready");

  foreach(s_magic_box in level.var_1bbb5557537e2c0c) {
    while(!isDefined(s_magic_box.mdl_magicbox)) {
      waitframe();
    }

    zone = zone_manager::function_90e5c3e2272b0130(s_magic_box.mdl_magicbox.origin);
    state = zone.zone_name != "zone_shipyard_warehouse_2" ? "snow" : "default";
    s_magic_box.mdl_magicbox utility::function_32b24db3127bff40("material", state);
  }
}

function function_b3d56864913cf338() {
  utility::flag_wait("begin_round_logic");
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, 268, 0), #spawnorigin: (4078, 588, 276), #asset: % "zmloot_sat_offhand_molotov"};
  molotov = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, 262.199, 0), #spawnorigin: (2401, 6392, 286), #asset: % "zmloot_sat_offhand_molotov"};
  molotov = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, 214.299, 0), #spawnorigin: (-359, 2827, -140), #asset: % "zmloot_sat_offhand_molotov"};
  molotov = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, 268, 0), #spawnorigin: (3196, 3892, 135), #asset: % "zmloot_sat_offhand_molotov"};
  molotov = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, 185.798, 0), #spawnorigin: (6497, 1086, 218), #asset: % "zmloot_sat_offhand_molotov"};
  molotov = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);

  if(!utility::flag("zone_fishery_lab_opened")) {
    params = {
      #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, 0, 0), #spawnorigin: (4232, 3218, 175), #asset: % "zmloot_sat_killstreak_rcxd"};
    rcxd = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
    rcxd.var_e78811eec0c27aa = 1;
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_4683ec9e64b0231", rcxd);
  }

  if(!utility::flag("mq_rl_step_03_d")) {
    params = {
      #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (328.865, 51.6628, 56.2438), #spawnorigin: (4826, 6820, 284), #asset: % "zmloot_killstreak_zm_dinj"};
    var_8a8e0927d9e47e1a = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
    var_8a8e0927d9e47e1a.var_e78811eec0c27aa = 1;
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_2d0603d205a66b71", var_8a8e0927d9e47e1a);
  }

  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, -90, 0), #spawnorigin: (6536, 9852, 705), #asset: % "zmloot_sat_offhand_monkey_bomb"};
  monkey_bomb = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, 73.8995, 0), #spawnorigin: (6430, 9628, 708), #asset: % "zmloot_sat_offhand_mini_sentry"};
  var_2508c98fb4949f = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, 33.8993, 0), #spawnorigin: (6890, 9662, 670), #asset: % "zmloot_sat_offhand_blackhole_bomb"};
  kazimir = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (-90, 180, 90), #spawnorigin: (7021, 9864, 710), #asset: % "zmloot_sat_offhand_combataxe"};
  combat_axe = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  var_70117b04419ae6db = [];
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, 357.5, 0), #spawnorigin: (6801, 10356, 676), #asset: % "zmloot_sat_offhand_gas_grenade"};
  var_5f851547bb8c1954 = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  var_70117b04419ae6db[var_70117b04419ae6db.size] = var_5f851547bb8c1954;
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, 0, 24.2993), #spawnorigin: (6169.5, 10227, 675), #asset: % "zmloot_sat_offhand_thermobaric_grenade"};
  var_14e3d8b32899d9a4 = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  var_70117b04419ae6db[var_70117b04419ae6db.size] = var_14e3d8b32899d9a4;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_67940ffe36651660", var_70117b04419ae6db);
}

function private function_40d7e60e0d7d4884(streakitem, slotnumber) {
  if(isDefined(self.var_b43d27527f482c08) && arraycontains(level.var_4798e0076da78416, streakitem.streakname)) {
    return 0;
  }

  if(isDefined(self.var_163ee79762bc0a64) && arraycontains(level.var_14f114e0c14850f8, streakitem.streakname)) {
    return 0;
  }

  return 1;
}

function private function_50102e6d6b9832c9(params) {
  if(isDefined(params.zone_struct)) {
    if(level.var_82608d37301e46de && arraycontains(level.var_82608d37301e46de, params.zone_struct.script_zone_name)) {
      self.var_b43d27527f482c08 = 1;
    } else {
      self.var_b43d27527f482c08 = undefined;
    }

    if(level.var_227f7ba40322bd7a && arraycontains(level.var_227f7ba40322bd7a, params.zone_struct.script_zone_name)) {
      self.var_163ee79762bc0a64 = 1;
      return;
    }

    self.var_163ee79762bc0a64 = undefined;
  }
}

function private function_952d713e75d3b16b() {
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.outofboundstriggers = arraycombine(level.outofboundstriggers, getnoentvolumearray("OutOfBounds", #targetname));

  foreach(oob in level.outofboundstriggers) {
    oob.var_d20621085b2961c0 = &function_212f6456c77a65e9;
  }

  life_brush = getnoentvolumearray("fishery_island_life", #targetname)[0];
  namespace_af5a2e4a7277c1d::function_ff714b8751ab0002(life_brush);
}

function private function_212f6456c77a65e9(ent) {
  return false;
}

function function_80daf2f20b4e6e6d() {
  if(getdvarint(@ "hash_70ef86ad43e08120", 0)) {
    return true;
  }

  if(game_utility::function_d68874417f3eea5c()) {
    return true;
  }

  return false;
}

function function_96736d3459fe734b() {
  if(!function_80daf2f20b4e6e6d()) {
    var_9d5e6c6a6ded4a2c = utility::getStructArray("dh_1");
    var_9d5e6f6a6ded50c5 = utility::getStructArray("dh_2");
    var_9d5e6e6a6ded4e92 = utility::getStructArray("dh_3");
    var_9d5e696a6ded4393 = utility::getStructArray("dh_4");
    utility::spawn_model("t10_decor_deer_skull_01", var_9d5e6c6a6ded4a2c[1].origin, var_9d5e6c6a6ded4a2c[1].angles);
    utility::spawn_model("t10_decor_deer_skull_01", var_9d5e6f6a6ded50c5[1].origin, var_9d5e6f6a6ded50c5[1].angles);
    utility::spawn_model("t10_decor_deer_skull_01", var_9d5e6e6a6ded4e92[1].origin, var_9d5e6e6a6ded4e92[1].angles);
    utility::spawn_model("t10_decor_deer_skull_01", var_9d5e696a6ded4393[1].origin, var_9d5e696a6ded4393[1].angles);
    utility::spawn_model("sat_zm_locust_animal_fur_01", utility::getStruct("dh_gh_1").origin, utility::getStruct("dh_gh_1").angles);
    utility::spawn_model("sat_zm_locust_animal_fur_01", utility::getStruct("dh_gh_2").origin, utility::getStruct("dh_gh_2").angles);
    utility::spawn_model("sat_zm_locust_animal_fur_01", utility::getStruct("dh_gh_3").origin, utility::getStruct("dh_gh_3").angles);
    utility::spawn_model("sat_zm_locust_animal_fur_01", utility::getStruct("dh_gh_4").origin, utility::getStruct("dh_gh_4").angles);
  }
}

function function_3efce57265da8ada() {
  var_18b878691c33c73f = getnoentvolumearray("ww_kill_trigger", #targetname);
  utility::array_thread(var_18b878691c33c73f, &function_ba4223fc3cbfaf23);
}

function function_459d352ce27eca06() {
  ww_lighthouse_middle = getnoentvolumearray("ww_lighthouse_middle", #targetname)[0];
  ww_lighthouse_middle thread function_dfd3d34858418f3a();
}

function private function_dfd3d34858418f3a() {
  self notify(#"hash_5abd7056b50a9614");
  self endon(#"hash_5abd7056b50a9614");
  level endon(#"game_ended");

  for(;;) {
    self waittill(#"trigger", entity);

    if(isPlayer(entity)) {
      if(entity.var_7274aa95f3d0a24e) {
        continue;
      }

      spawn_point = entity zone_manager::function_aeaa8dd788ed9b16(undefined, 0, undefined, undefined, undefined, 1);
      entity namespace_ec1c163bfa0ead27::function_b8628007359aae67(spawn_point);
      wait 0.1;
    }
  }
}

function private function_ba4223fc3cbfaf23() {
  level endon(#"zm_game_over");
  wait 1.5;

  for(;;) {
    self waittill(#"trigger", entity);

    if(isscriptedai(entity)) {
      entity namespace_e495dd30b8e3f508::function_10bb9ac2b125d0cd();
    }
  }
}

function private function_18d7a0868d0f3dc0() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_init_done");
  level utility::flag_wait("begin_round_logic");
  level.var_4c33e1cd56ccc717 = getEnt("rh_col_coffin", #targetname);

  if(!isDefined(level.var_4c33e1cd56ccc717)) {
    return;
  }

  level.var_4c33e1cd56ccc717 connectpaths();
  level.var_4c33e1cd56ccc717 notsolid();
  level utility::flag_set("rh_col_set");
}