/****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly.gsc
****************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_rb.gsc;
#using script_1fdf637d053ba2b6;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_powerups_ee_create_script.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_audio.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_game_over_scenes_cs.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_lighting.gsc;
#using script_5e7dba7c18c08f5a;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_accelerant.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_quest_create_script.gsc;
#using scripts\mp\zm\traps\saw_blade_trap.gsc;
#using scripts\mp\zm\systems\zm_fog_spawning.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_saw_blade_trap_cs.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_fx.gsc;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace zm_sat_firefly;

function main() {
  namespace_65bb125cbc3674e4::main();
  namespace_b99e0c2744e67ff9::main();
  namespace_639712c2e4cf3b27::main();
  namespace_6377d8b03a23257b::main();
  load::main();
  namespace_9de26f647a7c90d0::main();
  namespace_9147c824c9d9f3fe::main();
  namespace_c1d5b4184033f588::main();
  namespace_276f6858e7b5d8dd::main();
  level callback::callback("create_script_initialized");
  level callback::add("special_round_start", &function_6a557739a5670f03);
  level callback::add("special_round_end", &function_67676c5dcf086796);
  level callback::add("on_round_start", &on_round_start);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_8f0df026fe58ba32", &function_44d40f41feea2acf);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"Directed", &function_44d40f41feea2acf);
  level function_3a6e4e7e05ca4008();
  level utility::flag_set("quest_guidance_default_on_checked");
  function_1f6e194dc0f23ae0();

  if(game_utility::function_21211f3255f8ea58()) {
    level thread function_9047b1a8249cec19();
  }

  compass::setupminimap("compass_map_zm_sat_firefly");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level callback::add("zone_changed", &function_50102e6d6b9832c9);
  level callback::add("player_entered_fog", &function_dc9fecd81cbe521d);
  level.var_7a5a3a48204781da = &function_3fe60bf56876108d;
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  level.var_4798e0076da78416 = ["hellstorm_missile", "chopper_door_gunner", "toma_strike"];
  level.var_82608d37301e46de = ["zone_lakefront_cabin", "zone_lakefront_cabin_floor2", "zone_exit115_gas", "zone_exit115_diner", "zone_farm_house", "zone_farm_barn", "zone_farm_garage", "zone_farm_cellar", "zone_launchpad_underground", "zone_launchpad_underground_02", "zone_launchpad_maintenance", "zone_launchpad_control_room", "zone_sunken_brothel", "zone_janus_warehouse", "zone_sunken_garage", "zone_sunken_shops_mercantile", "zone_sunken_brothel_shops", "zone_sunken_shops_interior", "zone_sunken_sheriff_interior"];
  level.var_14f114e0c14850f8 = ["vtol_warship", "hellstorm_missile", "chopper_door_gunner", "toma_strike", "ground_drone_unit"];
  level.var_227f7ba40322bd7a = ["zone_boss_arena"];
  level.var_796be4543cb83fec = ["zone_sunken_garage"];
  level.ttlos_suppressasserts = 1;
  level.vending_machines_powered_on_at_start = 1;
  level thread zm_round_spawning::function_c134fd55f45903e6(%"hash_54cc4f423a562da7");
  level thread namespace_9f30f5390242b251::function_84fea488c9cd2064();
  level.var_e19bd13057298f1e = &function_c21e5583b1888a1c;
  level.var_5eadbec443282eb6 = &function_8f2c65e29331e3cc;
  level.var_f1588a2f34367fab = &function_e70c9567a16f753d;
  level.var_41b52e54c6e6ac2c = &function_2f385f4a5343288e;
  level thread namespace_b9691a2744ac19af::init();
  level thread namespace_c56dee34ea6899f8::init();
  level thread function_980e8bb694dd527();
  level thread function_7b19654a20b6e706();
  level thread function_2b0173b3f19cc5a3();
  level thread function_faae1c5bf40fde1b();
  level thread namespace_fc27622d9019ee2f::init();
  level thread function_f1a57d3cd8b53a23();
  level thread function_7e775b8840beb218();
  level thread function_89959621274f23c7();
  level thread function_169d1f2c0912c723();
  level thread function_f6e387873eda0ce9();
  level thread function_fe5e5c53fcdf85bf();
  level thread function_4f3f711eb132a9a5();
  level thread function_18d7a0868d0f3dc0();
  level thread function_49a05da18b24108e();
  level.var_b9b5070bae70d850 = 1;

  if(getdvarint(@ "hash_af9f3b894ff6a556", 0)) {
    level thread function_31368ac71ce2dc62();
  }

  level.var_59abd25eeb5b2fed = &function_b00fc8e1982a35b3;
  level utility::registersharedfunc(#"hash_704eb0156b6e091", #"hash_8b339850716b466f", &function_7eedd495f34b4085);
}

function private function_b00fc8e1982a35b3(var_ec5aa195d3ea1ca3) {
  if(!isDefined(var_ec5aa195d3ea1ca3)) {
    return !isPlayer(self);
  }

  var_9d6c6e34adba6c8e = utility::function_b3fc2f9ce7786d99("fww_v", #targetname);

  if(var_9d6c6e34adba6c8e && distancesquared(var_ec5aa195d3ea1ca3, var_9d6c6e34adba6c8e.origin) < squared(50)) {
    return false;
  }

  foreach(var_47aa52fbfb03fb03 in level.var_29dee4dd5bc6e9a0) {
    if(var_47aa52fbfb03fb03 && distancesquared(var_ec5aa195d3ea1ca3, var_47aa52fbfb03fb03.origin) < squared(50)) {
      return false;
    }
  }

  foreach(var_daa3d3ee44cd3aae in level.var_fb4ce2ccb8add9ab) {
    if(var_daa3d3ee44cd3aae && distancesquared(var_ec5aa195d3ea1ca3, var_daa3d3ee44cd3aae.origin) < squared(50)) {
      return false;
    }
  }

  return true;
}

function function_49a05da18b24108e() {
  level endon(#"game_ended");

  while(!level.var_a16b5dd6fd77ddf3) {
    wait 1;
  }

  level.var_a16b5dd6fd77ddf3 = utility::function_6ed29b1b786df49a(level.var_a16b5dd6fd77ddf3, &function_1d58ec450f248ff1);
}

function private function_1d58ec450f248ff1(key, val) {
  if(val.target == "zone_lakefront_cliffs_south" && (val.script_noteworthy == "hvt_large" || val.script_noteworthy == "zombie_callisto")) {
    return true;
  }

  return false;
}

function function_169d1f2c0912c723() {
  utility::flag_wait("magicbox_ready");

  foreach(s_magic_box in level.var_1bbb5557537e2c0c) {
    if(s_magic_box.script_noteworthy == "survival_magicbox_zone_lakefront" || s_magic_box.script_noteworthy == "survival_magicbox_zone_exit115") {
      while(!isDefined(s_magic_box.mdl_magicbox)) {
        waitframe();
      }

      s_magic_box.mdl_magicbox utility::function_7c10ea82c1e305b8("material", "snow");
    }
  }
}

function function_31368ac71ce2dc62() {
  utility::flag_wait("magicbox_ready");
  var_8484cf1933e8cf14 = [];
  var_ac7f7b4f1dffaa57 = [];
  var_6a2460eb956438be = ["survival_magicbox_zone_jplaza", "survival_magicbox_zone_farm", "survival_magicbox_zone_lakefront", "survival_magicbox_zone_sunken"];

  foreach(var_93e4a0a8514ca47e, var_7f1e9760f9078d5d in level.var_e0e84452fe117b5f) {
    if(!isDefined(var_ac7f7b4f1dffaa57[var_93e4a0a8514ca47e])) {
      var_ac7f7b4f1dffaa57[var_93e4a0a8514ca47e] = [];
    }

    foreach(s_magic_box in var_7f1e9760f9078d5d) {
      if(isDefined(s_magic_box.script_noteworthy) && arraycontains(var_6a2460eb956438be, s_magic_box.script_noteworthy)) {
        var_ac7f7b4f1dffaa57[var_93e4a0a8514ca47e][var_ac7f7b4f1dffaa57[var_93e4a0a8514ca47e].size] = s_magic_box;
        var_8484cf1933e8cf14[var_8484cf1933e8cf14.size] = s_magic_box;
      }
    }
  }

  level.var_1bbb5557537e2c0c = var_8484cf1933e8cf14;
  level.var_e0e84452fe117b5f = var_ac7f7b4f1dffaa57;
}

function private function_3fe60bf56876108d(streakitem, slotnumber) {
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
    if(arraycontains(level.var_82608d37301e46de, params.zone_struct.script_zone_name)) {
      self.var_b43d27527f482c08 = 1;
    } else {
      self.var_b43d27527f482c08 = undefined;
    }

    if(arraycontains(level.var_227f7ba40322bd7a, params.zone_struct.script_zone_name)) {
      self.var_163ee79762bc0a64 = 1;
      return;
    }

    self.var_163ee79762bc0a64 = undefined;
  }
}

function function_faae1c5bf40fde1b() {
  if(getdvarint(@ "hash_af9f3b894ff6a556", 0) || !getdvarint(@ "hash_e0341a7c41406166", 0)) {
    var_9d6c6e34adba6c8e = utility::function_b3fc2f9ce7786d99("fww_v", #targetname);

    if(isent(var_9d6c6e34adba6c8e) && var_9d6c6e34adba6c8e.model == "sat_zm_vault_flesh_01_active_fxanim") {
      level utility::flag_wait("scriptables_ready");
      var_9d6c6e34adba6c8e utility::function_32b24db3127bff40("anim", "close_idle");
    }
  }

  clip = getEnt("axr_clip", "script_noteworthy");

  if(clip) {
    clip notsolid();
    clip hide();
  }

  clip = getEnt("axr_plt_clip", "script_noteworthy");

  if(clip) {
    clip notsolid();
    clip hide();
  }

  var_d69e4eb311b10cc7 = getEntArray("wwq_clip", #targetname);

  foreach(clip in var_d69e4eb311b10cc7) {
    clip connectpaths();
    clip notsolid();
  }
}

function function_7e775b8840beb218() {
  waitframe();
  namespace_5b9fabaf45ac05c0::function_3c04f00e718dd3f9("zmfogspawning:zm_sat_fog_spawning_firefly");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_monoliths", undefined, "zone_ts_monoliths_close_to_lakefront", "zone_ts_monoliths_close_to_jplaza");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_monoliths_close_to_lakefront", "zone_ts_monoliths_close_to_jplaza");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_monoliths_close_to_jplaza", "zone_ts_monoliths_close_to_lakefront");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_boat", undefined, "zone_ts_boat_close_to_farm", "zone_ts_boat_close_to_sunken");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_boat_close_to_farm", "zone_ts_boat_close_to_sunken");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_boat_close_to_sunken", "zone_ts_boat_close_to_farm");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_boat_deck", undefined, "zone_ts_boat_close_to_farm", "zone_ts_boat_close_to_sunken");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_orda", undefined, "zone_ts_orda_close_to_exit115", "zone_ts_orda_close_to_sunken");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_orda_close_to_exit115", "zone_ts_orda_close_to_sunken");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_orda_close_to_sunken", "zone_ts_orda_close_to_exit115");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_plane", undefined, "zone_ts_plane_close_to_exit115", "zone_ts_plane_close_to_launchpad");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_plane_close_to_exit115", "zone_ts_plane_close_to_launchpad");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_plane_close_to_launchpad", "zone_ts_plane_close_to_exit115");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_rocket", undefined, "zone_ts_rocket_close_to_sunken", "zone_ts_rocket_close_to_launchpad");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_rocket_close_to_sunken", "zone_ts_rocket_close_to_launchpad");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_rocket_close_to_launchpad", "zone_ts_rocket_close_to_sunken");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_tower", undefined, "zone_ts_tower_close_to_farm", "zone_ts_tower_close_to_janus");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_tower_close_to_farm", "zone_ts_tower_close_to_janus");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_tower_close_to_janus", "zone_ts_tower_close_to_farm");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_w_lakefront", undefined, "zone_ts_w_lakefront_close_to_lakefront", "zone_ts_w_lakefront_close_to_sunken");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_w_lakefront_close_to_lakefront", "zone_ts_w_lakefront_close_to_sunken");
  namespace_5b9fabaf45ac05c0::function_c0a53e236ef8a35b("zone_ts_w_lakefront_close_to_sunken", "zone_ts_w_lakefront_close_to_lakefront");
}

function private function_89959621274f23c7() {
  if(level.gametypebundle.var_690bd39082a5d6b0) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_wait_any("door_from_farm_to_jplaza_enabled", "door_from_sunken_to_farm_enabled");
  a_doors = getEntArray("farm_garage_db", #targetname);

  foreach(door in a_doors) {
    door doorbuy::function_f3160e450543b4f1();
  }
}

function function_9047b1a8249cec19() {
  a_clips = getEntArray("perk_clip_to_removed_survival", #script_noteworthy);

  foreach(clip in a_clips) {
    clip connectpaths();
    clip notsolid();
  }

  level utility::flag_wait("firefly_pap_doors_init");
  level utility::flag_wait("firefly_zone_unlocks_init");
  var_e5ccbf542c55e9dd = getnoentvolumearray("zone_unlock_trig", #targetname);

  foreach(trig in var_e5ccbf542c55e9dd) {
    var_ed7447cc1a106ad8 = getEnt(trig.target, #target);

    if(isDefined(var_ed7447cc1a106ad8)) {
      var_ed7447cc1a106ad8.var_a0d364b16ee53ab6 = &"";
      var_ed7447cc1a106ad8.var_df00f5fbf4a6d195 = 1;
    }

    foreach(sbl in trig.var_80b057e698a00a7f) {
      sbl utility::function_7c10ea82c1e305b8("icon", "off");
    }
  }

  var_3f946f362023172 = getnoentvolumearray("pap_wood_barrier_trig", #targetname);

  foreach(trig in var_3f946f362023172) {
    var_ed7447cc1a106ad8 = getEnt(trig.target, #target);

    if(isDefined(var_ed7447cc1a106ad8)) {
      var_ed7447cc1a106ad8.var_a0d364b16ee53ab6 = &"";
      var_ed7447cc1a106ad8.var_df00f5fbf4a6d195 = 1;
    }

    foreach(sbl in trig.var_80b057e698a00a7f) {
      sbl utility::function_7c10ea82c1e305b8("icon", "off");
    }
  }

  level utility::flag_set("survival_map_setup_finished");
  level utility::flag_wait("begin_round_logic");
  activateworldevent("we_sat_survival_hidden_arrows");
}

function private function_c21e5583b1888a1c(var_1fa72d1e70ce08a3) {
  switch (var_1fa72d1e70ce08a3) {
    case #"hash_7e2d277ad8631e8b":
      return "power_on2";
    case #"hash_6c34dd2c0d08e2b3":
      return "power_on1";
    case #"hash_374ab4e6aeafc48b":
    case #"hash_afa01f4fce57e78c":
    case #"hash_b47fff9af76fccd5":
    case #"hash_ba5f8024feb2af3b":
      return "power_on3";
    default:
      break;
  }
}

function private function_8f2c65e29331e3cc(var_1fa72d1e70ce08a3) {
  switch (var_1fa72d1e70ce08a3) {
    case #"hash_60082bff96677cf2":
      return 1;
    case #"hash_7e2d277ad8631e8b":
      return 2;
    case #"hash_6c34dd2c0d08e2b3":
      return 4;
    case #"hash_374ab4e6aeafc48b":
      return 3;
    case #"hash_ba5f8024feb2af3b":
      return 7;
    case #"hash_afa01f4fce57e78c":
      return 5;
    case #"hash_b47fff9af76fccd5":
      return 6;
    default:
      break;
  }
}

function private function_e70c9567a16f753d(var_22217b91e8b9eeed) {
  switch (var_22217b91e8b9eeed) {
    case #"hash_16775007c8c1ad06":
      return &"zm_sat_firefly/callout_janus_tower";
    case #"hash_6cda8e5a62155ba7":
      return &"zm_sat_firefly/callout_farm";
    case #"hash_42b6ea8687452627":
      return &"zm_sat_firefly/callout_lakefront";
    case #"hash_6c551b99f4a89c1f":
    case #"hash_e17e23c9c072c2f7":
      return &"zm_sat_firefly/callout_sunken";
    case #"hash_29fbff58769531f8":
      return &"zm_sat_firefly/callout_exit115";
    case #"hash_909eaec96022f9f9":
      return &"zm_sat_firefly/callout_launchpad";
    default:
      break;
  }
}

function function_980e8bb694dd527() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  var_3f7ff9993c92ef7 = utility::getStruct("ts_ee_tv_loc", "script_noteworthy");

  if(!getdvarint(@ "hash_dfe5227c40e9c4e0", 0)) {
    var_47d876f551fe4de8 = spawnscriptable("equipment_tv_01_scriptable", var_3f7ff9993c92ef7.origin, var_3f7ff9993c92ef7.angles);
  } else {
    level.var_eafc3735139d91e1 = spawnscriptable("zm_sat_firefly_two_sister_ee_tv", var_3f7ff9993c92ef7.origin, var_3f7ff9993c92ef7.angles);
    level.var_eafc3735139d91e1 setscriptablepartstate("model", "noise");
  }

  level utility::flag_set("ts_ee_tv_spawned");
}

function function_7b19654a20b6e706() {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_af9f3b894ff6a556", 0)) {
    var_d437beac8d91e119 = getEnt("europa_unlock_device", "script_noteworthy");
    var_c74f63e0e1da7d9 = getEnt("europa_unlock_chip", "script_noteworthy");
    var_6dbf3794f4a87841 = utility::getStruct("viper_box_deactivated", "script_noteworthy");
    var_cdee6c37427e5634 = utility::spawn_model("sat_zm_uber_k_box_full_fxanim", var_6dbf3794f4a87841.origin, var_6dbf3794f4a87841.angles);
    var_c74f63e0e1da7d9 hide();
    level utility::flag_wait("scriptables_ready");
    var_d437beac8d91e119 utility::function_32b24db3127bff40("screen", "power_off");
    var_cdee6c37427e5634 utility::function_32b24db3127bff40("box_indicator", "deactivated");
  }
}

function hide_clip() {
  level utility::flag_wait("begin_round_logic");

  if(self) {
    self notsolid();
  }
}

function function_1f6e194dc0f23ae0() {
  if(!isDefined(level.var_a07e60759c20be4c)) {
    level.var_a07e60759c20be4c = [];
  }

  var_5a19f001737e07f7 = utility::getStructArray("vdm_ee_machine", "script_noteworthy");

  foreach(loc in var_5a19f001737e07f7) {
    mdl = spawnscriptable("zm_sat_firefly_vdm_ee_vd_machine", loc.origin, loc.angles);

    if(!isDefined(level.var_a07e60759c20be4c)) {
      level.var_a07e60759c20be4c = [];
    }

    level.var_a07e60759c20be4c[level.var_a07e60759c20be4c.size] = mdl;
  }

  a_clips = getEntArray("vdm_ee_clip", "script_noteworthy");

  foreach(clip in a_clips) {
    clip solid();
    clip disconnectPaths();
  }

  level utility::flag_set("ee_vdm_models_spawned");
}

function function_2b0173b3f19cc5a3() {
  if(!getdvarint(@ "hash_e0113e7c411a68da", 0)) {
    level endon(#"game_ended");
    setdvarifuninitialized(@ "hash_d1bc81df4ca8ffd7", 1);
    level utility::flag_wait("scriptables_ready");
    var_5e751b6f057f813e = utility::getStructArray("rob_mon", "targetname");

    foreach(struct in var_5e751b6f057f813e) {
      spawnscriptable(%"sat_zm_firefly_mon", struct.origin, struct.angles);
      temp = utility::spawn_model(%"sat_zm_possible_code_monitor_fxanim", struct.origin, struct.angles);
      waitframe();
      spawnscriptable(%"zm_sat_firefly_mon_cir", temp gettagorigin("tag_button"), temp gettagangles("tag_button"));
      temp delete();
    }

    var_467cc65e7d16745e = utility::getStructArray("rob_mon_y", "targetname");

    foreach(struct in var_467cc65e7d16745e) {
      spawnscriptable(%"sat_zm_firefly_mon", struct.origin, struct.angles);
    }

    var_b80bd72ecfdb3628 = utility::getStruct("grom_r", "targetname");
    spawnscriptable(%"sat_zm_firefly_roc", var_b80bd72ecfdb3628.origin, var_b80bd72ecfdb3628.angles);
    var_d28056ee9abb94a4 = utility::getStruct("ro_cl_le", "targetname");
    spawnscriptable(%"sat_zm_firefly_r_cl", var_d28056ee9abb94a4.origin, var_d28056ee9abb94a4.angles);
    var_74f040991e7f2ff1 = utility::getStruct("ro_cl_ri", "targetname");
    spawnscriptable(%"sat_zm_firefly_r_cr", var_74f040991e7f2ff1.origin, var_74f040991e7f2ff1.angles);
    level.SC = getEnt("lt_c", #targetname);

    if(isDefined(level.SC)) {
      level.SC connectpaths();
      level.SC notsolid();
    }

    level.var_b98c927f4155408e = getEnt("eb_c", #targetname);

    if(isDefined(level.var_b98c927f4155408e)) {
      level.var_b98c927f4155408e connectpaths();
      level.var_b98c927f4155408e notsolid();
    }

    var_818011e4e9050900 = utility::getStruct("rm_r", "targetname");
    var_629662e7cf4e76a1 = utility::getStruct("exit_ch_1", "targetname");
    var_62965fe7cf4e7008 = utility::getStruct("exit_ch_2", "targetname");
    var_d84ff3993c3e3bbe = utility::getStruct("m_j", "targetname");
    var_5b9e70999cc2fae5 = utility::getStruct("f_he", "targetname");
    var_bf06a81702052b54 = utility::getStruct("bb_hang", "targetname");
    var_f6e80484a1a9348d = utility::getStruct("lf_p", "targetname");
    var_2fa04e885f6a283f = utility::getStruct("exit_c_1", "targetname");
    var_2fa04f885f6a2a72 = utility::getStruct("exit_c_2", "targetname");
    var_d84fef993c3e32f2 = utility::getStruct("s_mm", "targetname");
    var_bf188117021912eb = utility::getStruct("f_c", "targetname");
    utility::spawn_model("c_sat_zmb_corpse_vandorn_skull", var_5b9e70999cc2fae5.origin, var_5b9e70999cc2fae5.angles);
    spawnscriptable(%"sat_zm_firefly_mm", var_d84fef993c3e32f2.origin, var_d84fef993c3e32f2.angles);
    spawnscriptable(%"sat_zm_firefly_mj", var_d84ff3993c3e3bbe.origin, var_d84ff3993c3e3bbe.angles);
    spawnscriptable(%"sat_zm_firefly_pro", var_f6e80484a1a9348d.origin, var_f6e80484a1a9348d.angles);
    spawnscriptable(%"sat_zm_firefly_reg", var_818011e4e9050900.origin, var_818011e4e9050900.angles);
    var_479a5af551b96c92 = utility::spawn_model(%"sat_zm_firefly_farm_barn_body_hanging_01_c_fxsim", var_bf06a81702052b54.origin, var_bf06a81702052b54.angles);
    var_479a56f551b963c6 = utility::spawn_model(%"c_sat_zmb_corpse_charred_male_foot", var_bf06a81702052b54.origin, var_bf06a81702052b54.origin);
    var_479a56f551b963c6 setscriptablepartstate("vfx", "off");
    var_479a56f551b963c6 linkTo(var_479a5af551b96c92, "tag_foot_ri", (0, 0, 0), (0, 0, 0));
    var_479a5af551b96c92 scriptmodelplayanim("sat_zm_firefly_farm_barn_body_hanging_01_c_fxsim", undefined, 0);
    utility::spawn_model(%"sat_zm_decor_clock_pointer_minute", var_629662e7cf4e76a1.origin, var_629662e7cf4e76a1.angles);
    utility::spawn_model(%"sat_zm_decor_clock_pointer_minute", var_62965fe7cf4e7008.origin, var_62965fe7cf4e7008.angles);
    spawnscriptable(%"sat_zm_firefly_g_c", var_2fa04e885f6a283f.origin, var_2fa04e885f6a283f.angles);
    spawnscriptable(%"sat_zm_firefly_g_c", var_2fa04f885f6a2a72.origin, var_2fa04f885f6a2a72.angles);
    spawnscriptable(%"sat_zm_firefly_fc", var_bf188117021912eb.origin, var_bf188117021912eb.angles);
    var_d8d236f863607ad = utility::getStructArray("m_a_q", "targetname");

    foreach(struct in var_d8d236f863607ad) {
      spawnscriptable(%"zm_sat_firefly_mq_at", struct.origin, struct.angles);
    }

    var_6094ff75331c5265 = utility::getStruct("fmq_p", "targetname");
    var_6094ff75331c5265.sbl = spawnscriptable(%"sat_zm_firefly_mq_projections_reactive", var_6094ff75331c5265.origin, var_6094ff75331c5265.angles);
    var_766a71b8f84c0a8c = utility::getStruct("tag_align_europa_retrievable", "targetname");
    var_766a71b8f84c0a8c thread scene::play(undefined, "closed", "sat_cin_zm_death_whistle_box");
    var_f5faf167b9b3cb0c = var_766a71b8f84c0a8c scene::get_entity("Prop 2");

    if(var_f5faf167b9b3cb0c) {
      var_f5faf167b9b3cb0c hide();
    }
  }
}

function function_2f385f4a5343288e(s_exfil) {
  return ["zone_farm", "zone_farm_house", "zone_farm_barn", "zone_farm_garage", "zone_farm_cellar", "zone_exit115", "zone_exit115_gas", "zone_exit115_diner"];
}

function function_f1a57d3cd8b53a23() {
  var_95b6d59473871cdb = getnodearray("dynamic_traversal", #script_noteworthy);

  if(var_95b6d59473871cdb.size < 0) {
    return;
  }

  foreach(var_85b597ea50b4bcc7 in var_95b6d59473871cdb) {
    function_30dc1efdafe7681e(var_85b597ea50b4bcc7, 0);
    var_85b597ea50b4bcc7 thread function_f1115d0c53240e07();
  }
}

function function_f1115d0c53240e07() {
  level endon(#"game_ended");

  if(self.script_flag_wait) {
    utility::flag_wait(self.script_flag_wait);
  }

  function_30dc1efdafe7681e(self, 1);
}

function function_6a557739a5670f03(sparams) {
  Tendrils = getEntArray("firefly_farm_streamer", "targetname");

  foreach(tendril in Tendrils) {
    tendril utility::function_7c10ea82c1e305b8("base", "normal_to_special");
  }
}

function function_67676c5dcf086796(sparams) {
  Tendrils = getEntArray("firefly_farm_streamer", "targetname");

  foreach(tendril in Tendrils) {
    tendril utility::function_7c10ea82c1e305b8("base", "special_to_normal");
  }
}

function on_round_start(params) {
  if(params.roundnumber >= 31) {
    level.var_e89fe60e34cb36f1 = 1;
    return;
  }

  level.var_e89fe60e34cb36f1 = undefined;
}

function private function_44d40f41feea2acf(params) {
  if(params[0] == "0") {
    level utility::flag_clear("dev_quest_guidance_enabled");
    iprintlnbold("Quest guidance disabled.");
    return;
  }

  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    level.var_1e1564f4cf6aa674 = spawnStruct();
    level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3 = [];
  }

  level utility::flag_set("dev_quest_guidance_enabled");
  iprintlnbold("Quest guidance enabled!");
}

function private function_3a6e4e7e05ca4008() {
  if(getdvarint(@ "hash_8926097318777973", 0)) {
    function_44d40f41feea2acf();
  }
}

function function_24006873400b7a8() {
  if(level utility::flag("dev_quest_guidance_enabled")) {
    return true;
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return true;
  }

  return false;
}

function private function_dc9fecd81cbe521d(params) {
  if(!vehicle::is_in_vehicle()) {
    level thread function_520b65c26e34f73a();
    return;
  }

  if(vehicle::is_in_vehicle()) {
    level thread function_40b9581c5022c9f0();
  }
}

function private function_520b65c26e34f73a() {
  level endon(#"game_ended");

  if(!level utility::flag("firefly_players_entered_fog_on_foot_first_time")) {
    wait 10;
    a_players = arrayrandomize(level.players);

    foreach(player in a_players) {
      if(player zm_vo::function_c8eac744bb525580() && player.var_cc1677771f64fd22 && !level utility::flag("firefly_players_entered_fog_on_foot_first_time") && !isDefined(player.var_22b2d8efdd28e8cb)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_dc37d689cee3c5cf");

        if(var_db75d3de862ce072) {
          level utility::flag_set("firefly_players_entered_fog_on_foot_first_time");
          return;
        }
      }
    }
  }
}

function private function_40b9581c5022c9f0() {
  level endon(#"game_ended");

  if(!level utility::flag("firefly_players_entered_fog_with_tessie_first_time")) {
    var_db75d3de862ce072 = level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_b39742bfc04a3120");

    if(var_db75d3de862ce072) {
      level utility::flag_set("firefly_players_entered_fog_with_tessie_first_time");
      return;
    }
  }
}

function private function_f6e387873eda0ce9() {
  var_2924de1bc41e9fd9 = ["zone_farm_close_to_sunken", "zone_farm_road", "zone_farm_close_to_tower", "zone_sunken", "zone_sunken_north", "zone_sunken_south", "zone_lakefront_path_south", "zone_lakefront_path_north", "zone_jplaza_close_to_ts_tower", "zone_jplaza_ramp", "zone_jplaza_close_to_monolith"];
  var_e5e4cffa68fca07d = 51;

  while(true) {
    if(zm_utility::get_round_number() < var_e5e4cffa68fca07d) {
      waitframe();
      continue;
    }

    all_ai = getaiarray();

    foreach(ai in all_ai) {
      if(!isalive(ai)) {
        continue;
      }

      if(!issubstr(ai.subclass, "zombie_base")) {
        continue;
      }

      if(ai.var_410b07cf6df95bc2 != "sprint") {
        continue;
      }

      var_31a025cdd36577c7 = ai zone_manager::get_current_zone();

      if(var_31a025cdd36577c7 && arraycontains(var_2924de1bc41e9fd9, var_31a025cdd36577c7.zone_name)) {
        ai zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "firefly_spacious_zone", 8);
      } else {
        ai zombie_utils::function_a8ce00e0448cb6f0(undefined, "firefly_spacious_zone", 8);
      }

      waitframe();
    }

    waitframe();
  }
}

function function_fe5e5c53fcdf85bf() {
  level endon(#"game_ended");
  level utility::flag_wait("begin_round_logic");
  item_bundle = getscriptbundle("itemspawnentry:" + "zm_sat_item_combataxe");
  var_f144346027c675dd = utility::getStructArray("g_combataxe", "targetname");

  if(var_f144346027c675dd) {
    foreach(s_loc in var_f144346027c675dd) {
      angles = s_loc.angles - (90, 0, 0);
      var_3eebad4f7884c91a = zm_quest::function_ad467a9e3a104c8e(s_loc.origin, angles, item_bundle);
    }
  }
}

function function_7eedd495f34b4085(var_d5e505e9e95f2d3b) {
  if(var_d5e505e9e95f2d3b == "zone_exit115") {
    var_d5e505e9e95f2d3b = "zone_diner_roof";
  } else if(var_d5e505e9e95f2d3b == "zone_launchpad") {
    var_d5e505e9e95f2d3b = "zone_rocket_facility";
  }

  return var_d5e505e9e95f2d3b;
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

function private function_4f3f711eb132a9a5() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_init_done");
  level utility::flag_wait("begin_round_logic");
  level.var_69e42e2885a61400 = getEnt("rh_col_rock", #targetname);

  if(!isDefined(level.var_69e42e2885a61400)) {
    return;
  }

  level.var_69e42e2885a61400 connectpaths();
  level.var_69e42e2885a61400 notsolid();
}