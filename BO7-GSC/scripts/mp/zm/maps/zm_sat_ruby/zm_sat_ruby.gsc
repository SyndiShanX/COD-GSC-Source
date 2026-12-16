/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby.gsc
**********************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\interaction.gsc;
#using script_282b563937b497ea;
#using script_3d250c1a364843aa;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_lighting.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_fx.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_script_game_over_scenes_cs.gsc;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_script_museum_interacts_cs.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_ee_clocks.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_rb.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_meteor_shower.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace zm_sat_ruby;

function main() {
  namespace_e3d297f25917d15f::main();
  namespace_7871b716b60e6d5c::main();
  namespace_bac3128642b8644a::main();
  zm_vo::function_55319be40b828f47(#"game_over", #"hash_3e1754ce616f9085");
  zm_vo::function_55319be40b828f47(#"full_ammo", #"hash_18ba0618b6270c3a");
  zm_vo::function_55319be40b828f47(#"double_points", #"hash_18c3fd18b62f5174");
  zm_vo::function_55319be40b828f47(#"insta_kill", #"hash_18d4e018b63d9360");
  zm_vo::function_55319be40b828f47(#"fire_sale", #"hash_18cae818b6354c73");
  zm_vo::function_55319be40b828f47(#"full_armor", #"hash_18b9e918b626daf3");
  zm_vo::function_55319be40b828f47(#"nuke", #"hash_18e5e018b64c0693");
  zm_vo::function_55319be40b828f47(#"bonus_points_team", #"hash_18bcf118b6291e62");
  zm_vo::function_55319be40b828f47(#"full_power", #"hash_18cae918b6354e26");
  zm_vo::function_55319be40b828f47(#"free_perk", #"hash_18f3f118b65860d2");
  zm_vo::function_55319be40b828f47(#"hash_82dd371e8c64b3f7", #"hash_8ffa54e0c42a52da");
  magicbox::function_193ed9e2a7303c24(#"bunny_sound_ruby");
  zm_vo::function_8464c50734af5965();
  load::main();
  namespace_6611b102fa04ea20::main();

  if(game_utility::function_21211f3255f8ea58()) {
    level thread function_9047b1a8249cec19();
  }

  if(game_utility::getgametype() == "zm_rb_battle") {
    level thread function_f7afc330c6f48a25();
  }

  compass::setupminimap("compass_map_zm_sat_ruby");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level.ttlos_suppressasserts = 1;
  level.vending_machines_powered_on_at_start = 0;
  level thread function_1c26fd953f31a67f();
  level thread function_f318d21658644c61();
  level thread namespace_78a6b916b648f6d6::init();
  level thread namespace_8a6b6b859e6fcad::init();
  level thread namespace_bebc84c222679f0d::init();
  level thread namespace_78a6b916b648f6d6::function_f1a57d3cd8b53a23();
  level thread function_d3a141d18bd0eceb();
  level thread function_9841adcaec4a01e2();
  callback::add("on_zombie_ai_spawned", &function_e22751f52eed7c7c);
  callback::add("zone_changed", &function_50102e6d6b9832c9);
  level thread function_18d7a0868d0f3dc0();
  utility::registersharedfunc(#"hash_f2451a0850e06732", #"hash_f2451a0850e06732", &function_7d67609e47cc44e5);
  level.var_7a5a3a48204781da = &function_8119d87ac1486f12;
  level.var_4798e0076da78416 = ["hellstorm_missile", "chopper_door_gunner", "toma_strike"];
  level.var_82608d37301e46de = ["zone_mainhall", "zone_planetarium", "zone_orrery", "zone_telescope", "zone_orrery_airlock", "zone_mainhall_left", "zone_planetarium_hallway_01", "zone_planetarium_hallway_02", "zone_planetarium_hallway_03", "zone_orrery_close_to_mainhall", "zone_orrery_upper_floor", "zone_orrery_close_to_courtyard", "zone_telescope_close_to_pathway", "zone_orrery_lower", "zone_sunken_garage", "zone_sunken_shops_mercantile", "zone_sunken_brothel_shops", "zone_sunken_shops_interior", "zone_sunken_sheriff_interior"];
  level thread function_75dd99bb99513a9();
  getEnt("ruby_ee_rocket", #targetname) hide();
}

function function_75dd99bb99513a9() {
  if(zm_save::function_1dda3554974a999e()) {
    var_19f3efffa816a9ab = getEnt("broken_museum_building_top", #targetname);

    if(var_19f3efffa816a9ab) {
      var_19f3efffa816a9ab delete();
    }

    return;
  }

  if(getdvarint(@ "hash_568824da69e7989", 0)) {
    return;
  }

  level utility::flag_wait("begin_round_logic");
  var_5f731e94098d1718 = utility::getStruct("meteor_strike");
  var_4ff8d139cc957ca8 = 0;

  while(!var_4ff8d139cc957ca8) {
    foreach(player in level.players) {
      if(distance2dsquared(player.origin, var_5f731e94098d1718.origin) <= squared(2200)) {
        var_4ff8d139cc957ca8 = 1;
      }
    }

    wait 0.1;
  }

  meteor = spawnscriptable(%"ruby_meteor_impact", (-465.2, 8.9, 1144.1), (0, 94, 0));
  meteor setscriptablepartstate("vfx", "meteor");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"meteor_event");
  wait 5;

  foreach(player in level.players) {
    if(isalive(player)) {
      player earthquakeforplayer(0.4, 3, player.origin, 2000);
      player playrumblelooponentity("ground_pound_land");
    }
  }

  var_19f3efffa816a9ab = getEnt("broken_museum_building_top", #targetname);

  if(var_19f3efffa816a9ab) {
    var_19f3efffa816a9ab delete();
  }

  wait 3;
  meteor freescriptable();

  foreach(player in level.players) {
    if(isalive(player)) {
      player stoprumble("ground_pound_land");
    }
  }
}

function function_7d67609e47cc44e5(var_1069f7456930c46b, var_499f1feeb9d67e34, var_5d0e2752401d5c18) {
  foreach(location in var_499f1feeb9d67e34) {
    if(location.script_location == "zone_temple") {
      var_499f1feeb9d67e34 = arrayremove(var_499f1feeb9d67e34, location);
      break;
    }
  }

  foreach(location in var_5d0e2752401d5c18) {
    if(location.script_location == "zone_temple") {
      var_5d0e2752401d5c18 = arrayremove(var_5d0e2752401d5c18, location);
      break;
    }
  }

  return [var_1069f7456930c46b, var_499f1feeb9d67e34, var_5d0e2752401d5c18];
}

function function_1c26fd953f31a67f() {}

function function_f318d21658644c61() {
  level thread namespace_881ce9d5b5bff745::main();
  level utility::flag_wait("zm_sat_ruby_script_museum_interacts_cs_completed");
  level utility::flag_wait("scriptables_ready");
  var_32a3107e997acd94 = utility::getStructArray("ruby_museum_interact", "targetname");

  foreach(var_be67add56e55d073 in var_32a3107e997acd94) {
    var_b00fa0335eb47f5d = spawnscriptable("ruby_scriptable_museum_interact", var_be67add56e55d073.origin, var_be67add56e55d073.angles);
    var_b00fa0335eb47f5d.var_b9831a011c9a507b = var_be67add56e55d073.script_noteworthy;
    var_b00fa0335eb47f5d.var_212148f87f1b2748 = var_be67add56e55d073.alias1;
    var_b00fa0335eb47f5d.var_21214bf87f1b2de1 = var_be67add56e55d073.alias2;
    var_b00fa0335eb47f5d = interaction::function_2558ae94964fd952(var_b00fa0335eb47f5d, &function_441599bbf43834d);
    var_be67add56e55d073.interact = var_b00fa0335eb47f5d;
    var_b00fa0335eb47f5d interaction::function_316e9b54139e4683(&function_879fc4bfe734fce9);
  }
}

function private function_441599bbf43834d(player) {
  self setscriptablepartstate("base", "off");
  params = spawnStruct();
  params.interact = self;
  params.var_b9831a011c9a507b = self.var_b9831a011c9a507b;
  level callback::callback("museum_exhibit_interact", params);

  if(!self.var_b9831a011c9a507b) {
    self setscriptablepartstate("audio", "static");
  } else if(self.var_b9831a011c9a507b != "vo_twins" && !self.var_6769eb6aa44f1537) {
    self setscriptablepartstate("audio", "activate");
    var_6a503c6607d20d8d = utility::spawn_model("tag_origin", self.origin);

    if(isDefined(self.var_212148f87f1b2748)) {
      var_6a503c6607d20d8d dialogue::say(self.var_212148f87f1b2748, 1);
    }

    if(isDefined(self.var_21214bf87f1b2de1)) {
      var_6a503c6607d20d8d dialogue::say(self.var_21214bf87f1b2de1, 1);
    }

    var_6a503c6607d20d8d delete();
  }

  wait 5;
  self setscriptablepartstate("base", "small");
}

function private function_879fc4bfe734fce9(usable, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/platform_button", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_9841adcaec4a01e2() {
  level utility::flag_init("l_g_active");
  level endon(#"game_ended");

  var_e0b5c03394a43351 = 0.25;
  var_d0e6a0c776934d86 = utility::getStruct("low_g_center", "targetname");
  level.var_31b35d5776e26551 = function_bddc4b01d91e703e(var_d0e6a0c776934d86.origin, var_d0e6a0c776934d86.radius, var_d0e6a0c776934d86.height);
  level.var_31b35d5776e26551 function_9e6dce8f55a09ff0(1, var_e0b5c03394a43351);
  level utility::flag_wait("power_on");
  function_7b0eb6e2b5731d0c(level.var_31b35d5776e26551, 1);
}

function function_7b0eb6e2b5731d0c(volume, setstate) {
  if(utility::flag("l_g_active") == setstate) {
    return;
  }

  if(!isDefined(volume) || !isDefined(setstate) || !(setstate == 0 || setstate == 1)) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!utility::flag("l_g_active") && (setstate == 1 || getdvarint(@ "hash_9708199d6a4e4bd4"))) {
    level utility::flag_set("l_g_active");
    volume function_76a9233685c24f79(1);
    volume forcenetfieldhighlod(1);

    if(getdvarint(@ "hash_9708199d6a4e4bd4")) {
      return;
    }

    return;
  }

  level utility::flag_clear("l_g_active");
  volume function_76a9233685c24f79(0);
  volume forcenetfieldhighlod(0);
}

function function_620114dd2340ecc4() {
  self notify(#"hash_3d0c5cf66ec44a1a");
  self endon(#"hash_3d0c5cf66ec44a1a");
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_646c703284cdb287 = utility::getStruct("step4_perfusion_mars_interact", "targetname");
  var_21a4d0c3cdc24f54 = getEnt("ruby_boss_uranus_panel_script_model", #targetname);

  while(true) {
    if(utility::flag("stop_mars_gravity_cycle_low_g_on") || utility::flag("stop_mars_gravity_cycle_low_g_off")) {
      break;
    }

    playsoundatpos(var_646c703284cdb287.origin + (0, 0, 50), "evt_low_grav_alarm");
    level utility::waittill_notify_or_timeout("stop_mars_gravity_cycle", 3.5);

    if(utility::flag("stop_mars_gravity_cycle_low_g_on") || utility::flag("stop_mars_gravity_cycle_low_g_off")) {
      break;
    }

    if(utility::flag("l_g_active")) {
      var_22ec78bd3e26f7df = 40;
      var_ffcce345e0285563 = 10;

      if(!utility::flag("ruby_boss_triggered")) {
        playsoundatpos(var_646c703284cdb287.origin + (0, 0, 50), "evt_low_grav_off");
        var_21a4d0c3cdc24f54 setscriptablepartstate("gravity", "off");
        var_21a4d0c3cdc24f54 setscriptablepartstate("anim", "closed");
      }
    } else {
      var_22ec78bd3e26f7df = 70;
      var_ffcce345e0285563 = 10;

      if(!utility::flag("ruby_boss_triggered")) {
        playsoundatpos(var_646c703284cdb287.origin + (0, 0, 50), "evt_low_grav_start");
        var_21a4d0c3cdc24f54 setscriptablepartstate("gravity", "on");
        var_21a4d0c3cdc24f54 setscriptablepartstate("anim", "open");
      }
    }

    function_7b0eb6e2b5731d0c(level.var_31b35d5776e26551, !utility::flag("l_g_active"));
    level utility::waittill_notify_or_timeout("stop_mars_gravity_cycle", var_22ec78bd3e26f7df + randomint(var_ffcce345e0285563));
  }

  if(utility::flag("stop_mars_gravity_cycle_low_g_on")) {
    function_7b0eb6e2b5731d0c(level.var_31b35d5776e26551, 1);
  } else if(utility::flag("stop_mars_gravity_cycle_low_g_off")) {
    function_7b0eb6e2b5731d0c(level.var_31b35d5776e26551, 0);
  }

  level utility::flag_clear("stop_mars_gravity_cycle_low_g_on");
  level utility::flag_clear("stop_mars_gravity_cycle_low_g_off");
}

function function_198c9c1c95647900(var_1a0454f659e1d5d2) {
  if(var_1a0454f659e1d5d2) {
    level utility::flag_set("stop_mars_gravity_cycle_low_g_on");
  } else {
    level utility::flag_set("stop_mars_gravity_cycle_low_g_off");
  }

  level notify(#"stop_mars_gravity_cycle");
}

function function_9047b1a8249cec19() {
  level utility::flag_set("survival_map_setup_finished");
  level utility::flag_wait("begin_round_logic");
  var_75ef6540d6776b8a = utility::getStructArray("zm_fasttravel", "targetname");

  foreach(fasttravel in var_75ef6540d6776b8a) {
    if(fasttravel.script_parameters == "orrery") {
      fasttravel.var_2efb9165f56da06d = 0;
    }
  }

  level thread namespace_2ba105a196344a42::function_913768573ef1a0c4();
  level callback::add(#"hash_8e2728470d1fa87a", &function_4b0d9da35e54b6a5);
  level callback::add(#"hash_b62f76b2e0896805", &function_4b0d9da35e54b6a5);
  function_620114dd2340ecc4();
}

function function_4b0d9da35e54b6a5(params) {
  mapinfo = getactivemapinfobundle();

  if(!isDefined(mapinfo.var_3280159b3d3f3a35)) {
    return false;
  }

  foreach(itemref in mapinfo.var_3280159b3d3f3a35) {
    itembundle = getscriptbundle(itemref.itemspawnentry);

    if(itembundle.ref == params.itembundle.ref) {
      return false;
    }
  }

  return true;
}

function function_e22751f52eed7c7c(params) {
  if(self.aicategory == "special" || self.subclass == "zombie_base") {
    thread function_4c077b58b4fd2d40();
  }

  thread function_996195ca6bd8fe58();
}

function function_4c077b58b4fd2d40() {
  self endon(#"death");
  var_8c4fe62d01999d1e = undefined;

  while(!isDefined(var_8c4fe62d01999d1e)) {
    var_8c4fe62d01999d1e = zone_manager::get_current_zone();
    waitframe();
  }

  if(var_8c4fe62d01999d1e.zone_name == "zone_temple" || var_8c4fe62d01999d1e.zone_name == "zone_temple_center" || var_8c4fe62d01999d1e.zone_name == "zone_temple_displays" || var_8c4fe62d01999d1e.zone_name == "zone_temple_left" || var_8c4fe62d01999d1e.zone_name == "zone_temple_left_middle" || var_8c4fe62d01999d1e.zone_name == "zone_temple_left_upper" || var_8c4fe62d01999d1e.zone_name == "zone_temple_middle_lower" || var_8c4fe62d01999d1e.zone_name == "zone_temple_right" || var_8c4fe62d01999d1e.zone_name == "zone_temple_right_middle" || var_8c4fe62d01999d1e.zone_name == "zone_temple_to_shrine" || var_8c4fe62d01999d1e.zone_name == "zone_temple_tech") {
    thread function_fce81d147946fd6e();
  }
}

function function_fce81d147946fd6e() {
  self endon(#"death");

  while(true) {
    if(self function_86ed482450424a47() < 1) {
      utility::ent_flag_set("in_low_grav");
    } else {
      utility::ent_flag_clear("in_low_grav");
    }

    wait 1;
  }
}

function function_996195ca6bd8fe58() {
  self endon(#"death");
  var_9923c2ff9d1096fb = utility::getStruct("mars_stairs_bottom").origin[2];
  var_9e33fff145c25623 = utility::getStruct("mars_stairs_top").origin[2];

  while(self.origin[2] > var_9923c2ff9d1096fb && self.origin[2] < var_9e33fff145c25623) {
    self.var_a13bed1ac47e1b2c = 1;
    wait 0.5;
  }

  self.var_a13bed1ac47e1b2c = 0;
}

function function_d3a141d18bd0eceb() {
  level.var_eafbf349af925860 = getEnt("step3_orrey_clip", "script_noteworthy");
  level.var_eafbf349af925860 notsolid();
  level.var_eafbf349af925860 connectpaths();
}

function function_50102e6d6b9832c9(params) {
  if(isDefined(params.zone_struct)) {
    if(isstartstr(params.zone_struct.script_zone_name, "zone_temple") && !self.var_dbc073cab2b3231e) {
      self.var_dbc073cab2b3231e = 1;
    } else if(!isstartstr(params.zone_struct.script_zone_name, "zone_temple") && self.var_dbc073cab2b3231e) {
      self.var_dbc073cab2b3231e = undefined;
    }

    if(utility::flag("ruby_mq_s3_orrery_defend_success")) {
      function_1b3de6ab79deb1b7(self);
    }

    if(arraycontains(level.var_82608d37301e46de, params.zone_struct.script_zone_name)) {
      self.var_b43d27527f482c08 = 1;
      return;
    }

    self.var_b43d27527f482c08 = undefined;
  }
}

function function_1b3de6ab79deb1b7(player) {
  if(level.var_18cae6c63b0f0662 && player.var_dbc073cab2b3231e || !level.var_18cae6c63b0f0662 && !player.var_dbc073cab2b3231e) {
    zm_quest::function_1a1a1e0bd84ac45e(player);
    return;
  }

  zm_quest::function_38cacc34ddb8431c(player);
}

function private function_8119d87ac1486f12(streakitem, slotnumber) {
  if(isDefined(self.var_b43d27527f482c08) && arraycontains(level.var_4798e0076da78416, streakitem.streakname)) {
    return 0;
  }

  return 1;
}

function function_f7afc330c6f48a25() {
  level utility::flag_wait("begin_round_logic");
  var_75ef6540d6776b8a = utility::getStructArray("zm_fasttravel", "targetname");

  foreach(fasttravel in var_75ef6540d6776b8a) {
    if(fasttravel.script_parameters == "orrery") {
      fasttravel.var_2efb9165f56da06d = 0;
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
}