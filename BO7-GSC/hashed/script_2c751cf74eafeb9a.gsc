/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2c751cf74eafeb9a.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_ac28d65e8605696;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_6a69763416b9116f;

function private autoexec __init__system__() {
  system::register(#"hash_20abb664dc40cc64", undefined, undefined, &init);
}

function init() {
  if(game_utility::function_21211f3255f8ea58()) {
    function_8f61645575558381();
    return;
  }

  if(!getdvarint(@ "hash_e0341a7c41406166", 0)) {
    var_d437beac8d91e119 = getEnt("europa_unlock_device", "script_noteworthy");
    var_c74f63e0e1da7d9 = getEnt("europa_unlock_chip", "script_noteworthy");
    var_6dbf3794f4a87841 = utility::getStruct("viper_box_deactivated", "script_noteworthy");
    viper_box = utility::spawn_model("sat_zm_uber_k_box_full_fxanim", var_6dbf3794f4a87841.origin, var_6dbf3794f4a87841.angles);
    var_c74f63e0e1da7d9 hide();
    level utility::flag_wait("scriptables_ready");
    var_d437beac8d91e119 utility::function_32b24db3127bff40("screen", "power_off");
    viper_box utility::function_32b24db3127bff40("box_indicator", "deactivated");
    var_7e92747a6c4d5344 = utility::getStruct("europa_spawner", "script_noteworthy");
    var_930af36215fc7c5f = utility::spawn_model("sat_zm_torture_chair_fxanim", var_7e92747a6c4d5344.origin, var_7e92747a6c4d5344.angles);
    return;
  }

  level._effect["europa_unlock_spark"] = loadfxasset("vfx_sat_levels_zm_firefly_klaus_wires_elec");
  level._effect["europa_unlock_terminla_spark"] = loadfxasset("vfx_sat_levels_zm_firefly_klaus_terminal_elec");
  level._effect["europa_unlock_torso"] = loadfxasset("vfx_sat_levels_zm_firefly_klaus_elec_shock_torso");
  level._effect["europa_unlock_arms"] = loadfxasset("vfx_sat_levels_zm_firefly_klaus_elec_shock_arms");
  level._effect["europa_unlock_legs"] = loadfxasset("vfx_sat_levels_zm_firefly_klaus_elec_shock_legs");
  level._effect["europa_stun"] = loadfxasset("vfx_t10_gameplay_zm_weapons_flashbang_stun_head");
  level utility::flag_wait("zm_sat_firefly_europa_unlock_quest_create_script_completed");
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("zm_quest_initialized");
  zm_quest::register_quest_step(#"hash_29e7a4529a5615ed", #"find_klaus", &function_737cb34124562d92, &function_38b405a4067415fd);
  zm_quest::register_quest_step(#"hash_29e7a4529a5615ed", #"approach_viper", &function_8e0d22f1157a427f, &function_96bd96eca4c6f7a4);
  zm_quest::register_quest_step(#"hash_29e7a4529a5615ed", #"hash_e6d2991f8688bd9b", &function_b40697dd5cfe89ea, &function_1f493ffbf84a94d5);
  zm_quest::register_quest_step(#"hash_29e7a4529a5615ed", #"hash_62467328fcb57cc6", &function_b9d25db9d0aa4957, &function_37e1c01192595378);
  zm_quest::register_quest_step(#"hash_29e7a4529a5615ed", #"hash_d7ed766c3c6c69cf", &function_4277654187df36e2, &function_f61064fafcd30089);
  zm_quest::register_quest_step(#"hash_29e7a4529a5615ed", #"stabilize_europa", &function_9bab8f8f7f9585c0, &function_28254e413e46340f);
  zm_quest::register_quest_step(#"hash_29e7a4529a5615ed", #"reboot_europa", &function_a5b0260804b4a93c, &function_914d770880f87019);
  level callback::add("quest_item_used", &function_10d5490574837f85);
  level utility::flag_wait("begin_round_logic");
  level thread function_45bfd1bf453313d6();
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_29e7a4529a5615ed");

  level thread function_cf059f0f6284a13a();
}

function function_8f61645575558381() {
  level.europa_unlock_ee = spawnStruct();
  level utility::flag_init("europa_assets_ready");
  level utility::flag_wait("begin_round_logic");
  level.europa_unlock_ee.var_15bcb3e0fb9f42a7 = utility::getStruct("europa_spawner", "script_noteworthy");
  level.europa_unlock_ee.var_15bcb3e0fb9f42a7 thread scene::play(undefined, "looping_idle_1", "sat_cin_zm_europa_chained");
  scene::add_scene_func(level.europa_unlock_ee.var_15bcb3e0fb9f42a7, &function_cbc6ccf6a40cf6f7, "looping_idle_1");
  level utility::flag_wait("europa_scene_played");
  level.europa_unlock_ee.europa = level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::get_entity("Actor 1");
  level.europa_unlock_ee.europa.team = game["attackers"];
  level.europa_unlock_ee.europa.var_eb92c31552620100 = 1;
  level.europa_unlock_ee.var_d437beac8d91e119 = getEnt("europa_unlock_device", "script_noteworthy");
  level.europa_unlock_ee.var_c74f63e0e1da7d9 = getEnt("europa_unlock_chip", "script_noteworthy");
  level.europa_unlock_ee.var_4eb592212c063f6 = getEnt("europa_unlock_wire", "script_noteworthy");
  level.europa_unlock_ee.var_7c61a76d1c4dbd41 = getEntArray("europa_summon", "script_noteworthy");
  level.europa_unlock_ee.europa utility::callsharedfunc(#"europa", #"hash_52318df3b22daaa2", level.europa_unlock_ee.europa.origin, level.europa_unlock_ee.europa.angles);
  level.europa_unlock_ee.europa setscriptablepartstate("madness", "activated");
  level thread function_9603d40ae36badd4("power_on3");
  level utility::flag_set("europa_assets_ready");
  level utility::flag_wait("power_on3");
  level.europa_unlock_ee.var_d437beac8d91e119 setscriptablepartstate("screen", "install_complete");
  level.europa_unlock_ee.europa europa::function_6b94112594b72bf4(1);
  level waittill(#"europa_first_activation_finished", params);
  level utility::flag_set("disable_europa_interaction");
  level thread function_91ffcd5de381188f();
  level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::play(level.europa_unlock_ee.var_bdd6f8bc19ccd8d7, "first_activated", "sat_cin_zm_europa_chained");
  level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::stop_object("Actor 1");
  level utility::flag_clear("disable_europa_interaction");
  waitframe();

  if(!params.owner) {
    iprintlnbold("setup_reboot_europa - Europa Owner Deleted!");
    level.europa_unlock_ee.europa utility::callsharedfunc(#"europa", #"hash_5a10c74557470ade");
  } else {
    level.europa_unlock_ee.europa utility::callsharedfunc(#"europa", #"hash_cc6a196accc3d6bf", params);
  }

  if(isDefined(params.owner)) {
    params.owner zm_vo::function_8c1a12974bd11f01(#"hash_dc71102e59bb8035", #"bc_flavor_player_positive");
  }
}

function function_cbc6ccf6a40cf6f7() {
  level utility::flag_set("europa_scene_played");
}

function function_45bfd1bf453313d6() {
  level.europa_unlock_ee = spawnStruct();
  level utility::flag_init("europa_assets_ready");
  level.europa_unlock_ee.var_15bcb3e0fb9f42a7 = utility::getStruct("europa_spawner", "script_noteworthy");
  level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::init(undefined, "looping_idle_1", "sat_cin_zm_europa_chained");
  level.europa_unlock_ee.europa = level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::get_entity("Actor 1");
  level.europa_unlock_ee.europa.team = game["attackers"];
  level.europa_unlock_ee.europa.var_eb92c31552620100 = 1;
  level.europa_unlock_ee.europa.sceneobjectdata = level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::get_object("Actor 1");
  level.europa_unlock_ee.europa.sceneobjectdata.existingentity = 1;
  level.europa_unlock_ee.var_b4ea5a7cc6ed6df2 = level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::get_entity("Prop 1");
  level.europa_unlock_ee.var_bdd6f8bc19ccd8d7 = [level.europa_unlock_ee.europa, level.europa_unlock_ee.var_b4ea5a7cc6ed6df2];
  level.europa_unlock_ee.var_15bcb3e0fb9f42a7 thread scene::play(level.europa_unlock_ee.var_bdd6f8bc19ccd8d7, "chip_installed", "sat_cin_zm_europa_chained");
  level.europa_unlock_ee.europa utility::callsharedfunc(#"europa", #"hash_52318df3b22daaa2", level.europa_unlock_ee.europa.origin, level.europa_unlock_ee.europa.angles);
  level.europa_unlock_ee.europa setscriptablepartstate("madness", "activated");
  level.europa_unlock_ee.var_163444e1336b6859 = utility::getStruct("viper_box", "script_noteworthy");
  level.europa_unlock_ee.var_163444e1336b6859 scene::init(undefined, "looping_idle", "sat_cin_zm_viper_break_out");
  level.europa_unlock_ee.VIPER = level.europa_unlock_ee.var_163444e1336b6859 scene::get_entity("Actor 1");
  level.europa_unlock_ee.viper_box = level.europa_unlock_ee.var_163444e1336b6859 scene::get_entity("Prop 1");
  level.europa_unlock_ee.var_163444e1336b6859 thread scene::play(undefined, "looping_idle", "sat_cin_zm_viper_break_out");
  level.europa_unlock_ee.VIPER.ignoreme = 1;
  level.europa_unlock_ee.VIPER.var_dfe404a5b854dd0c = 1;
  level.europa_unlock_ee.VIPER.var_2902ca09e32bd7d8 = 1;
  level.europa_unlock_ee.VIPER.ignore_enemy_count = 1;
  level.europa_unlock_ee.VIPER.b_ignore_cleanup = 1;
  level.europa_unlock_ee.VIPER.var_825b17c932865df = 1;
  level.europa_unlock_ee.VIPER.var_bfbdd882fff3fed0 = 1;
  level.europa_unlock_ee.VIPER.var_7ee152b43c7188e1 = 1;
  level.europa_unlock_ee.VIPER.var_a13bed1ac47e1b2c = 1;
  level.europa_unlock_ee.VIPER.var_dea940150826c88d = 1;
  level.europa_unlock_ee.VIPER.var_e7095781f14d8c2d = 1;
  level.europa_unlock_ee.VIPER.var_2fc3a5fb762afb6e = 1;
  level.europa_unlock_ee.VIPER function_66dc8b6ae969f66d(1);
  level.europa_unlock_ee.VIPER.var_be5ccf6d16f6b59e = 1;
  level.europa_unlock_ee.VIPER.var_8b8cea407e5fee86 = 1;
  level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "damage", 0);
  level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "death", 0);
  level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "allow_dismember", 0);
  level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "allow_brot", 0);
  level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "show_healthbar", 0);
  level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "allow_vo", 0);
  level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "allow_aim_assist", 0);

  if(level.europa_unlock_ee.VIPER isscriptable()) {
    level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("base", "base_off");
    level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("icon", "idle");
    level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("tesla_coil_left", "off");
    level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("tesla_coil_right", "off");
  }

  level callback::add("on_zombie_viper_eject", &function_b6855e090d96eab0);
  level.europa_unlock_ee.VIPER callback::add("on_zombie_ai_killed", &function_9992242babee92d0);
  level.europa_unlock_ee.var_d437beac8d91e119 = getEnt("europa_unlock_device", "script_noteworthy");
  level.europa_unlock_ee.var_c74f63e0e1da7d9 = getEnt("europa_unlock_chip", "script_noteworthy");
  level.europa_unlock_ee.var_4eb592212c063f6 = getEnt("europa_unlock_wire", "script_noteworthy");
  level.europa_unlock_ee.var_c74f63e0e1da7d9 hide();
  level.europa_unlock_ee.var_d437beac8d91e119 setscriptablepartstate("screen", "power_off");
  level.europa_unlock_ee.var_d437beac8d91e119.interact = zm_quest::function_91f9590e98d57ff6(level.europa_unlock_ee.var_d437beac8d91e119, &function_43dff1c1282d638c, &function_d6496090aab8d3c, "small");
  level.europa_unlock_ee.var_7c61a76d1c4dbd41 = getEntArray("europa_summon", "script_noteworthy");
  level thread function_9603d40ae36badd4();
  var_64b09bd789421c9d = utility::getStructArray("europa_quest_stun", "script_noteworthy");

  foreach(struct in var_64b09bd789421c9d) {
    stun = zm_quest::function_ad467a9e3a104c8e(struct.origin + (0, 0, -3), struct.angles, %"hash_268cec26a054a1a3");
  }

  level utility::flag_set("europa_assets_ready");
}

function private function_9992242babee92d0(params) {
  if(!level utility::flag("viper_mini_killed")) {
    zm_quest::function_4eefe6de31f5ddab(#"hash_29e7a4529a5615ed", #"hash_266efe8b3c3f2799", 1);
  }

  if(isDefined(level.europa_unlock_ee) && isDefined(level.europa_unlock_ee.VIPER)) {
    level.europa_unlock_ee.VIPER callback::remove("on_zombie_ai_killed", &function_9992242babee92d0);
  }
}

function function_b6855e090d96eab0(params) {
  if(isDefined(params.var_2b369b25435c6dbe)) {
    var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(params.var_2b369b25435c6dbe, 100, undefined, params.var_2b369b25435c6dbe);
    level thread function_d8d8737d2a3fc57(var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"hash_62467328fcb57cc6");
    params.var_2b369b25435c6dbe.var_a13bed1ac47e1b2c = 1;
    params.var_2b369b25435c6dbe val::set("europa_unlock_ee", "allow_brot", 0);
    params.var_2b369b25435c6dbe.var_dfe404a5b854dd0c = 1;
    params.var_2b369b25435c6dbe.var_2902ca09e32bd7d8 = 1;
    params.var_2b369b25435c6dbe.ignore_enemy_count = 1;
    params.var_2b369b25435c6dbe.b_ignore_cleanup = 1;
    params.var_2b369b25435c6dbe.var_825b17c932865df = 1;
    params.var_2b369b25435c6dbe.var_bfbdd882fff3fed0 = 1;
    params.var_2b369b25435c6dbe.var_7ee152b43c7188e1 = 1;
    params.var_2b369b25435c6dbe.var_e7095781f14d8c2d = 1;
    params.var_2b369b25435c6dbe.var_8b8cea407e5fee86 = 1;
    params.var_2b369b25435c6dbe callback::add("on_zombie_ai_killed", &function_fe56a90e8acb3a11);
    zm_quest::function_4eefe6de31f5ddab(#"hash_29e7a4529a5615ed", #"hash_266efe8b3c3f2799", 1);
    level callback::remove("on_zombie_viper_eject", &function_b6855e090d96eab0);
    level.europa_unlock_ee.viper_mini = params.var_2b369b25435c6dbe;
  }
}

function private function_288fb21b76dbbe94(var_8d3073d69d0ee3d1, offset = undefined, radius = undefined, var_895bdd0db4c4515 = undefined, str_label = undefined, var_7658622ac37ea4e5 = undefined) {
  return [[var_8d3073d69d0ee3d1, offset, radius, str_label, var_7658622ac37ea4e5, var_895bdd0db4c4515]];
}

function private function_d8d8737d2a3fc57(var_5b26823cf1b5c5fc, var_42d0d026ca87eb78, var_f1fda4194b5323db, var_cdb665c03b873a33, var_ca908a6a83b8fb50) {
  self notify(#"hash_6e5b3c7119c17278");
  self endon(#"hash_6e5b3c7119c17278");
  level endon(#"game_ended");
  var_d965b180c2700c60 = zm_quest::get_quest(#"hash_29e7a4529a5615ed");
  var_dd7c19dbdfeef2f2 = var_d965b180c2700c60.steps[var_d965b180c2700c60.steps.size - 1];

  if(var_dd7c19dbdfeef2f2.completed) {
    return;
  }

  if(isDefined(level.europa_unlock_ee)) {
    level.europa_unlock_ee endon(#"zm_quest_completed");
  }

  level.var_4167c56f077e1806 utility::ent_flag_wait("zm_quest_completed");
  level.var_759d027eca7a10d1 utility::ent_flag_wait("zm_quest_completed");

  if(isDefined(var_ca908a6a83b8fb50)) {
    level utility::flag_wait(var_ca908a6a83b8fb50);
  }

  if(level zm_sat_firefly::function_24006873400b7a8()) {
    if(!isDefined(level.var_d5276f667352396b[var_42d0d026ca87eb78])) {
      return;
    }

    if(var_f1fda4194b5323db == #"hash_d7ed766c3c6c69cf" && !level.europa_unlock_ee.var_8c60d4b20cb8cb4e) {
      return;
    }

    if(!zm_quest::function_73720cdf21c3cfd7(#"hash_29e7a4529a5615ed", #"klaus_found") && var_f1fda4194b5323db == #"approach_viper") {
      var_5b26823cf1b5c5fc = function_8a4d3856c3cf09c8();
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, var_42d0d026ca87eb78, #"find_klaus");
    } else {
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, var_42d0d026ca87eb78, var_f1fda4194b5323db);
    }
  }

  if(isDefined(var_cdb665c03b873a33)) {
    level utility::flag_set(var_cdb665c03b873a33);
  }
}

function function_9603d40ae36badd4(var_72f50e25f76d39e1) {
  level endon(#"game_ended");

  if(isDefined(var_72f50e25f76d39e1)) {
    level utility::flag_wait(var_72f50e25f76d39e1);
  } else {
    level utility::flag_wait("europa_first_activation_finished");
  }

  foreach(Device in level.europa_unlock_ee.var_7c61a76d1c4dbd41) {
    Device.interact = interaction::register_interact(Device, 64, &function_8bde35a2d8cc0e7f, &function_f636bd9519c020d7, undefined, undefined, undefined, "HINT_BUTTON");
    Device sethintonobstruction("hide");
    Device sethintdisplayrange(64);
    level.europa_unlock_ee.script_cost = 2000;
    Device.script_currency = #"essence";
    Device setscriptablepartstate("screen", "red");
    Device setscriptablepartstate("objective", "activated");
    Device thread function_209d79ecfa55b44d();
  }
}

function function_8bde35a2d8cc0e7f(player, var_1f2813f40900b92c) {
  if(level utility::flag("disable_europa_interaction")) {
    return;
  }

  if(!level.europa_unlock_ee.europa europa::is_activated() && !level utility::flag("europa_is_recharging")) {
    if(var_1f2813f40900b92c) {
      if(player currency::function_a1686337d9f29f1f(self.script_currency, int(level.europa_unlock_ee.script_cost / 2)) && !level.europa_unlock_ee.var_6b6c1bfda2809bae) {
        var_55ee15cc85b242c1 = int(level.europa_unlock_ee.script_cost / 2);
        level.europa_unlock_ee.script_cost -= var_55ee15cc85b242c1;
        level.europa_unlock_ee.var_6b6c1bfda2809bae = 1;
        level.europa_unlock_ee.var_82715ba80990f81e = player;
        player currency::function_b5fe1e05c892a7f3(self.script_currency, var_55ee15cc85b242c1);
        player playsoundtoplayer("ui_zm_core_door_purchase_partial", player);
        player thread function_cfd7e9d343b2ce00();
        return;
      }
    }

    if(player currency::function_a1686337d9f29f1f(#"essence", level.europa_unlock_ee.script_cost)) {
      player currency::function_b5fe1e05c892a7f3(self.script_currency, level.europa_unlock_ee.script_cost);
      player playsoundtoplayer("ui_zm_core_door_purchase_success", player);
      params = spawnStruct();
      params.owner = player;

      if(!params.owner) {
        iprintlnbold("summon_used - Europa Owner Deleted!");
        return;
      }

      if(game_utility::function_21211f3255f8ea58() && !utility::flag("europa_first_activation_finished")) {
        level utility::flag_set("europa_first_activation_finished", params);
      } else {
        level.europa_unlock_ee.europa utility::callsharedfunc(#"europa", #"hash_cc6a196accc3d6bf", params);
        level.europa_unlock_ee.europa utility::callsharedfunc(#"europa", #"hash_5c619c99b9d2e4bb", params);
      }

      foreach(Device in level.europa_unlock_ee.var_7c61a76d1c4dbd41) {
        Device thread function_e404ac536fed1113();
        Device thread function_209d79ecfa55b44d();
      }

      player thread function_cfd7e9d343b2ce00();
      level.europa_unlock_ee.script_cost = 2000;
      level.europa_unlock_ee.var_6b6c1bfda2809bae = 0;
      level.europa_unlock_ee.var_82715ba80990f81e = undefined;
    } else {
      player playsoundtoplayer("ui_zm_core_door_purchase_deny", player);
    }

    return;
  }

  player playsoundtoplayer("ui_zm_core_door_purchase_deny", player);
}

function function_e404ac536fed1113() {
  level endon(#"game_ended");
  level utility::flag_set("sum_kls_delay");
  wait 3;
  self setscriptablepartstate("screen", "red");
  level utility::flag_clear("sum_kls_delay");
}

function function_209d79ecfa55b44d() {
  self notify(#"hash_9fedb705a04e2b82");
  self endon(#"hash_9fedb705a04e2b82");
  level endon(#"game_ended");
  state = level.europa_unlock_ee.europa europa::function_ca25de86aea75a8c() ? "green" : "red";
  self setscriptablepartstate("screen", state);

  while(true) {
    msg = level.europa_unlock_ee.europa utility::waittill_any_return("europa_sit_on_chair", "europa_activated", "europa_recharge_finished");

    switch (msg) {
      case #"hash_20841f628a74516b":
        self setscriptablepartstate("screen", "red");
        break;
      case #"hash_a9c53fa48acd7922":
        level utility::flag_set("europa_is_recharging");
        self setscriptablepartstate("screen", "red");
        break;
      case #"hash_bc38a9527b35e674":
        level utility::flag_clear("europa_is_recharging");
        self setscriptablepartstate("screen", "green");
        break;
    }
  }
}

function function_f636bd9519c020d7(interact, player) {
  if(player.interactions_disabled || level utility::flag("disable_europa_interaction")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level.var_a93ba697bc9fda85 && !player.var_b6031aa232aa5e95 && !level.europa_unlock_ee.var_6b6c1bfda2809bae) {
    player function_f39a2bb4a5f19185(interact);
  }

  hint_data = function_f8ad4dc8f114dc5a(interact, player);

  if(utility::flag("sum_kls_delay")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #var_492f94db590aab17: hint_data.var_492f94db590aab17, #var_8057007f1447410b: hint_data.var_8057007f1447410b, #interactable: hint_data.interactable, #var_d3e5c3e8160e26e1: hint_data.var_d3e5c3e8160e26e1, #var_776a268784e089af: hint_data.var_776a268784e089af, #buttoncallout: hint_data.buttoncallout, #icon: "ui_icon_zm_minimap_klaus", #aux_text: hint_data.aux_text, #description: hint_data.description, #title: hint_data.title, #params: [level.europa_unlock_ee.script_cost], #string: hint_data.var_ca8523ea008acd97, #type: "HINT_BUTTON"};
}

function function_f8ad4dc8f114dc5a(interact, player) {
  hint_data = {};
  hint_data.buttoncallout = &"shared_hintstrings/hint_buy";
  hint_data.var_776a268784e089af = &"shared_hintstrings/cost_essence";
  hint_data.var_d3e5c3e8160e26e1 = level.europa_unlock_ee.script_cost;
  hint_data.interactable = 1;

  if(isPlayer(player)) {
    if(level.europa_unlock_ee.europa europa::is_activated() || !level.europa_unlock_ee.europa europa::function_ca25de86aea75a8c()) {
      hint_data.var_ca8523ea008acd97 = &"";
      hint_data.var_776a268784e089af = "";
      hint_data.title = &"shared_hintstrings/europa_activated_title";
      hint_data.description = &"shared_hintstrings/europa_already_summoned";
      hint_data.interactable = 0;
      return hint_data;
    }

    if(level utility::flag("europa_is_recharging")) {
      hint_data.var_ca8523ea008acd97 = &"";
      hint_data.var_776a268784e089af = &"shared_hintstrings/europa_cooldown_time";
      var_5bc10c242dc1bc74 = level.europa_unlock_ee.europa europa::function_b85fde7cbf122619("recharge");
      var_debb5998cc3c4e49 = level.europa_unlock_ee.europa.europa.cooldowns["recharge"] / 1000;
      var_bf053867d192f76e = var_debb5998cc3c4e49 + var_5bc10c242dc1bc74;
      hint_data.var_d3e5c3e8160e26e1 = int(floor(var_bf053867d192f76e - gettime() / 1000));
      hint_data.title = &"shared_hintstrings/europa_recharging_title";
      hint_data.description = &"shared_hintstrings/europa_not_available_aux";
      hint_data.interactable = 0;
      return hint_data;
    }

    if(player currency::function_a1686337d9f29f1f(#"essence", level.europa_unlock_ee.script_cost)) {
      hint_data.var_ca8523ea008acd97 = &"";

      if(level.var_a93ba697bc9fda85 && !level.europa_unlock_ee.var_6b6c1bfda2809bae) {
        hint_data.var_8057007f1447410b = &"shared_hintstrings/hint_buy_half";
        hint_data.var_492f94db590aab17 = 1;
        player setclientomnvar("ui_zm_doorbuy_is_doorbuy", 1);
        player setclientomnvar("ui_zm_doorbuy_can_afford_only_half_buy", 0);
      }
    } else if(level.var_a93ba697bc9fda85 && player currency::function_a1686337d9f29f1f(interact.script_currency, 1000) && !level.europa_unlock_ee.var_6b6c1bfda2809bae) {
      hint_data.var_8057007f1447410b = &"shared_hintstrings/hint_buy_half";
      hint_data.var_492f94db590aab17 = 1;
      player setclientomnvar("ui_zm_doorbuy_is_doorbuy", 1);
      player setclientomnvar("ui_zm_doorbuy_can_afford_only_half_buy", 1);
    } else {
      hint_data.var_ca8523ea008acd97 = &"";
      hint_data.aux_text = &"shared_hintstrings/not_enough_essence";
      hint_data.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
      hint_data.var_d3e5c3e8160e26e1 = level.europa_unlock_ee.script_cost;
      hint_data.interactable = 0;
    }

    hint_data.title = &"shared_hintstrings/europa_ready";
    hint_data.description = &"shared_hintstrings/europa_ready_to_summon";
  }

  return hint_data;
}

function private function_f39a2bb4a5f19185(var_2ade5effbd3556c8) {
  if(!function_b6031aa232aa5e95(var_2ade5effbd3556c8)) {
    return;
  }

  self.var_b6031aa232aa5e95 = 1;
  thread function_1af47c82061e99a8(var_2ade5effbd3556c8);
  thread function_ea570d6a951a7cff(var_2ade5effbd3556c8);

  if(!isbot(self)) {
    self notifyonplayercommand("try_partial_summon_kbm", "+reload");
    self notifyonplayercommand("try_partial_summon_gpad", "-usereload");
  }
}

function private function_1af47c82061e99a8(var_2ade5effbd3556c8) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_ef6f3ba1a4094b15");

  while(function_b6031aa232aa5e95(var_2ade5effbd3556c8)) {
    wait 0.1;
  }
}

function private function_ea570d6a951a7cff(var_2ade5effbd3556c8) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_398558f16bf47058");

  while(true) {
    notifies = ["try_partial_summon_kbm", "try_partial_summon_gpad"];
    event = utility::waittill_any_in_array_return(notifies);
    isvalidinput = 0;

    if(event == "try_partial_summon_kbm" && !self usinggamepad()) {
      isvalidinput = 1;
    }

    if(event == "try_partial_summon_gpad" && self usinggamepad()) {
      isvalidinput = 1;
    }

    if(isvalidinput && isDefined(var_2ade5effbd3556c8)) {
      var_2ade5effbd3556c8 function_8bde35a2d8cc0e7f(self, 1);
    }

    wait 0.2;
  }
}

function private function_cfd7e9d343b2ce00() {
  self notify(#"hash_7230a520010fb9cb");
  self endon(#"hash_7230a520010fb9cb");
  self.var_b6031aa232aa5e95 = 0;
  self setclientomnvar("ui_zm_doorbuy_can_afford_only_half_buy", 0);
  self setclientomnvar("ui_zm_doorbuy_is_doorbuy", 0);

  if(!isbot(self)) {
    self notifyonplayercommandremove("try_partial_summon_kbm", "+reload");
    self notifyonplayercommandremove("try_partial_summon_gpad", "-usereload");
  }

  self notify(#"hash_ef6f3ba1a4094b15");
  self notify(#"hash_398558f16bf47058");
}

function private function_b6031aa232aa5e95(var_2ade5effbd3556c8) {
  if(isDefined(var_2ade5effbd3556c8) && distancesquared(self.origin, var_2ade5effbd3556c8.origin) <= squared(90)) {
    return 1;
  }

  thread function_cfd7e9d343b2ce00();
  return 0;
}

function function_fe56a90e8acb3a11(params) {
  v_drop = utility::function_7afe366c29a77c34(self.origin, 32);
  v_drop = utility::function_5918594658d3ffba(v_drop, 100);
  var_5f8b52b422edf55f = utility::getStruct("stabilizer_fallback_loc", "script_noteworthy");
  var_d8e901957c9be86e = utility::function_7afe366c29a77c34(var_5f8b52b422edf55f.origin, 64);
  var_dff9b8d2cec821db = utility::drop_to_ground(var_d8e901957c9be86e + (0, 0, 100));
  droppeditem = undefined;

  if(zone_manager::function_65305a611c6226d9(v_drop)) {
    droppeditem = common_item::function_47324f290423b2d1(%"hash_1e10a02191886472", self.origin, v_drop, undefined, 1);
    level thread function_cd746d8bd7e7b2c0(v_drop, v_drop);
  } else {
    droppeditem = common_item::function_47324f290423b2d1(%"hash_1e10a02191886472", var_d8e901957c9be86e, var_dff9b8d2cec821db, undefined, 1);
    level thread function_cd746d8bd7e7b2c0(var_d8e901957c9be86e, var_dff9b8d2cec821db);
  }

  var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(droppeditem, 30, undefined, droppeditem);
  level utility::delaythread(0.5, &function_d8d8737d2a3fc57, var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"hash_d7ed766c3c6c69cf", "chip_objective_updated");
  callback::remove("on_zombie_ai_killed", &function_fe56a90e8acb3a11);
  utility::flag_set("viper_mini_killed");
  zm_quest::function_4eefe6de31f5ddab(#"hash_29e7a4529a5615ed", #"hash_266efe8b3c3f2799", 0);
  level.europa_unlock_ee.var_8c60d4b20cb8cb4e = droppeditem;
  level.europa_unlock_ee.VIPER = undefined;
}

function function_737cb34124562d92(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("europa_assets_ready");

  if(!level callback::exists("on_round_start", &function_e9db885ad1e0b509)) {
    level callback::add("on_round_start", &function_e9db885ad1e0b509);
  }

  level thread function_58f91c86af6a0e3c();
  var_5b26823cf1b5c5fc = function_8a4d3856c3cf09c8();
  level thread function_d8d8737d2a3fc57(var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"find_klaus");
  utility::flag_wait_any("klaus_found", "viper_box_ready");
}

function function_38b405a4067415fd(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_wait("europa_assets_ready");

    if(!level callback::exists("on_round_start", &function_e9db885ad1e0b509)) {
      level callback::add("on_round_start", &function_e9db885ad1e0b509);
    }

    level thread function_58f91c86af6a0e3c();
  }
}

function private function_8a4d3856c3cf09c8() {
  var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(level.europa_unlock_ee.var_b4ea5a7cc6ed6df2.origin + (-20, 175, 0), 70, undefined, level.europa_unlock_ee.var_d437beac8d91e119);
  var_ec9f7866b833b77 = [level.europa_unlock_ee.var_b4ea5a7cc6ed6df2.origin + (-20, 175, 0), undefined, 325];
  var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_ec9f7866b833b77;
  return var_5b26823cf1b5c5fc;
}

function function_e9db885ad1e0b509(params) {
  round_num = zm_utility::get_round_number();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    switch (round_num) {
      case 1:
        level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "two_lights");
        break;
      case 2:
        level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "three_lights");
        break;
      case 3:
        level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "four_lights");
        break;
      case 4:
        level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "five_lights");
        break;
      case 5:
        level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "six_lights");
        break;
      case 6:
        level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "seven_lights");
        break;
      case 7:
        level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "eight_lights");
        level utility::flag_set("viper_box_ready");
        break;
      default:
        level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "eight_lights");
        level utility::flag_set("viper_box_ready");
        break;
    }

    return;
  }

  switch (round_num) {
    case 1:
      level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "one_light");
      break;
    case 2:
      level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "two_lights");
      break;
    case 3:
      level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "three_lights");
      break;
    case 4:
      level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "four_lights");
      break;
    case 5:
      level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "five_lights");
      break;
    case 6:
      level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "six_lights");
      break;
    case 7:
      level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "seven_lights");
      break;
    case 8:
      level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "eight_lights");
      level utility::flag_set("viper_box_ready");
      break;
    default:
      level.europa_unlock_ee.viper_box utility::function_32b24db3127bff40("box_indicator", "eight_lights");
      level utility::flag_set("viper_box_ready");
      break;
  }
}

function function_58f91c86af6a0e3c() {
  level endon(#"game_ended");

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_29e7a4529a5615ed", #"klaus_found") == 1) {
    level utility::flag_set("klaus_found");
    return;
  }

  var_4603f846f034faa0 = getEnt("europa_unlock_device", "script_noteworthy");

  while(true) {
    foreach(player in level.players) {
      if(distance(player.origin, var_4603f846f034faa0.origin) < 200) {
        level utility::flag_set("klaus_found");
        level zm_quest::function_4eefe6de31f5ddab(#"hash_29e7a4529a5615ed", #"klaus_found", 1);
        level thread function_3a5ad58e37634f06();
        var_d965b180c2700c60 = zm_quest::get_quest(#"hash_29e7a4529a5615ed");
        var_f1fda4194b5323db = var_d965b180c2700c60.steps[var_d965b180c2700c60.var_7be076c9078045aa];

        if(var_f1fda4194b5323db.ref == #"approach_viper") {
          var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(level.europa_unlock_ee.viper_box.origin + (-200, -450, 0), 20, 1200);
          var_89338a0837498936 = [level.europa_unlock_ee.viper_box.origin + (-200, -450, 0), 350];
          var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_89338a0837498936;
          level thread function_d8d8737d2a3fc57(var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"approach_viper");
        }

        return;
      }
    }

    wait 1;
  }
}

function function_3a5ad58e37634f06() {
  level endon(#"game_ended");
  level endon(#"viper_box_ready");

  if(utility::flag("viper_box_ready")) {
    return;
  }

  while(true) {
    if(level.europa_unlock_ee.europa) {
      foreach(player in level.players) {
        if(distance(player.origin, level.europa_unlock_ee.europa.origin) < 500 && !utility::flag("find_klaus_vo_in_cd")) {
          level.europa_unlock_ee.europa dialogue::say(#"hash_9ba883c456e444d9");
          level thread function_41e167fcfbc730ee();
          break;
        }
      }
    }

    wait 1;
  }
}

function function_41e167fcfbc730ee() {
  level endon(#"game_ended");
  level endon(#"viper_box_ready");
  utility::flag_set("find_klaus_vo_in_cd");
  wait 45;
  utility::flag_clear("find_klaus_vo_in_cd");
}

function function_8e0d22f1157a427f(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("europa_assets_ready");
  var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(level.europa_unlock_ee.viper_box.origin + (-200, -450, 0), 20, 1200);
  var_89338a0837498936 = [level.europa_unlock_ee.viper_box.origin + (-200, -450, 0), 350];
  var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_89338a0837498936;
  level thread function_d8d8737d2a3fc57(var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"approach_viper");
  level thread function_d5a1170b9b08e60f();
  level utility::flag_wait("viper_box_found");
}

function function_96bd96eca4c6f7a4(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("viper_box_found");
  }
}

function function_d5a1170b9b08e60f() {
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.players) {
      if(distance(player.origin, level.europa_unlock_ee.viper_box.origin) < 500) {
        level utility::flag_set("viper_box_found");
        return;
      }
    }

    wait 1;
  }
}

function function_b40697dd5cfe89ea(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("europa_assets_ready");
  var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(level.europa_unlock_ee.VIPER, 120, undefined, level.europa_unlock_ee.VIPER);
  level thread function_d8d8737d2a3fc57(var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"hash_e6d2991f8688bd9b");

  if(isDefined(level.europa_unlock_ee) && isDefined(level.europa_unlock_ee.viper_box)) {
    if(!level.europa_unlock_ee.viper_box utility::function_9f2c41c1dcc8c94("box_indicator", "ready")) {
      level utility::flag_wait("viper_box_ready");
    }
  }

  if(isDefined(level.europa_unlock_ee) && isDefined(level.europa_unlock_ee.viper_box)) {
    level.europa_unlock_ee.viper_box thread function_a45149e64567d3b(800);
  }

  level utility::flag_wait("viper_activated");
  a_players = getplayersinradius(level.europa_unlock_ee.viper_box.origin, 1500);
  a_players = arrayrandomize(a_players);

  foreach(player in a_players) {
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_d3a60fe73f1eb1f1", #"bc_flavor_player_negative");

    if(var_db75d3de862ce072) {
      return;
    }
  }
}

function function_1f493ffbf84a94d5(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_wait("europa_assets_ready");

    while(!isDefined(level.europa_unlock_ee.VIPER)) {
      waitframe();
    }

    round_num = zm_utility::get_round_number();
    level.europa_unlock_ee.VIPER zombie_utils::function_b9f07a39b299f9d6(round_num);

    if(level.europa_unlock_ee.VIPER isscriptable()) {
      level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("base", "base_on");
      level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("icon", "active");
      level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("tesla_coil_left", "on");
      level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("tesla_coil_right", "on");
    }

    level.europa_unlock_ee.VIPER.var_2fc3a5fb762afb6e = 0;
    level.europa_unlock_ee.VIPER function_66dc8b6ae969f66d(0);

    if(!var_97787b06ac7d7c0f) {
      level.europa_unlock_ee.var_163444e1336b6859 scene::play([level.europa_unlock_ee.VIPER, level.europa_unlock_ee.viper_box], "jump_out", "sat_cin_zm_viper_break_out");
    } else {
      level.europa_unlock_ee.var_163444e1336b6859 scene::stop_object("Actor 1");
      level.europa_unlock_ee.VIPER val::reset_all("scene_shot");
      level.europa_unlock_ee.var_163444e1336b6859 thread scene::play(level.europa_unlock_ee.viper_box, "jump_out", "sat_cin_zm_viper_break_out");
      wait level.framedurationseconds;
      var_13adad661346a2f6 = utility::getStruct("viper_respawn_loc", "script_noteworthy");
      level.europa_unlock_ee.VIPER forceteleport(var_13adad661346a2f6.origin, var_13adad661346a2f6.angles);
    }

    level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "show_healthbar", 1);
    level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "damage", 1);
    level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "death", 1);
    level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "allow_dismember", 1);
    level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "allow_vo", 1);
    level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "allow_aim_assist", 1);
    level.europa_unlock_ee.VIPER.ignoreme = 0;
    level.europa_unlock_ee.VIPER.var_dfe404a5b854dd0c = 0;
    level.europa_unlock_ee.VIPER.var_2902ca09e32bd7d8 = 0;
    level.europa_unlock_ee.VIPER.var_7ee152b43c7188e1 = 0;
    level.europa_unlock_ee.VIPER.b_ignore_cleanup = 0;
    level.europa_unlock_ee.VIPER.var_bfbdd882fff3fed0 = 0;
    level.europa_unlock_ee.VIPER.var_be5ccf6d16f6b59e = 0;
    utility::flag_set("viper_activated");

    if(zm_quest::function_73720cdf21c3cfd7(#"hash_29e7a4529a5615ed", #"hash_266efe8b3c3f2799")) {
      wait level.framedurationseconds;
      level.europa_unlock_ee.VIPER kill();
    }

    return;
  }
}

function function_b9d25db9d0aa4957(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  if(!zm_quest::function_73720cdf21c3cfd7(#"hash_29e7a4529a5615ed", #"hash_266efe8b3c3f2799")) {
    var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(level.europa_unlock_ee.VIPER, 120, undefined, level.europa_unlock_ee.VIPER);
    level thread function_d8d8737d2a3fc57(var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"hash_62467328fcb57cc6");
    zm_quest::function_4eefe6de31f5ddab(#"hash_29e7a4529a5615ed", #"hash_266efe8b3c3f2799", 0);
  }

  level utility::flag_wait("viper_mini_killed");
  level thread function_e7691528e83e9e4e();
}

function private function_e7691528e83e9e4e() {
  var_13cd7fef4a9e932e = level.europa_unlock_ee.viper_mini.origin;
  wait 2;

  if(var_13cd7fef4a9e932e) {
    a_players = getplayersinradius(var_13cd7fef4a9e932e, 1500);
    a_players = arrayrandomize(a_players);

    foreach(player in a_players) {
      var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_7ffc0d7cb027ffc3", #"bc_flavor_player_positive");

      if(var_db75d3de862ce072) {
        return;
      }
    }
  }
}

function function_37e1c01192595378(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_wait("europa_assets_ready");
    var_ca47e1218488d906 = level.europa_unlock_ee.VIPER;

    if(isDefined(level.europa_unlock_ee.viper_mini)) {
      var_ca47e1218488d906 = level.europa_unlock_ee.viper_mini;
    } else {
      var_ca47e1218488d906.var_c3746c711044489d = 1;
      var_ca47e1218488d906 callback::add("on_zombie_ai_killed", &function_fe56a90e8acb3a11);
    }

    utility::flag_set("viper_mini_killed");
    var_ca47e1218488d906.nocorpse = 1;
    var_ca47e1218488d906 kill();
  }
}

function function_4277654187df36e2(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("got_stabilizer_chip");
}

function function_f61064fafcd30089(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    zm_quest::function_b57dfe9625966b0b(#"europa_unlock", 0, #"hash_e506d37f41105885", 1, 1);

    if(isDefined(level.europa_unlock_ee.var_8c60d4b20cb8cb4e)) {
      level.europa_unlock_ee.var_8c60d4b20cb8cb4e freescriptable();
    }

    level utility::flag_set("chip_objective_updated");
    level utility::flag_set("got_stabilizer_chip");
    return;
  }
}

function function_a45149e64567d3b(radius) {
  level endon(#"game_ended");
  level endon(#"viper_activated");
  radiussq = radius * radius;

  while(true) {
    foreach(player in level.players) {
      if(distance2dsquared(self.origin, player.origin) <= radiussq && distance2dsquared(level.wonder_veh.origin, self.origin) >= squared(300)) {
        if(!isDefined(level.europa_unlock_ee) || !isDefined(level.europa_unlock_ee.VIPER)) {
          continue;
        }

        var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(level.europa_unlock_ee.VIPER, 120, undefined, level.europa_unlock_ee.VIPER);
        level thread function_d8d8737d2a3fc57(var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"hash_62467328fcb57cc6");
        level.europa_unlock_ee.VIPER.var_2fc3a5fb762afb6e = 0;
        level.europa_unlock_ee.VIPER function_66dc8b6ae969f66d(0);

        if(level.europa_unlock_ee.VIPER isscriptable()) {
          level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("base", "base_on");
          level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("icon", "active");
          level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("tesla_coil_left", "on");
          level.europa_unlock_ee.VIPER utility::function_32b24db3127bff40("tesla_coil_right", "on");
        }

        level.europa_unlock_ee.var_163444e1336b6859 scene::play([level.europa_unlock_ee.VIPER, level.europa_unlock_ee.viper_box], "jump_out", "sat_cin_zm_viper_break_out");
        level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "show_healthbar", 1);
        level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "damage", 1);
        level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "death", 1);
        level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "allow_dismember", 1);
        level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "allow_vo", 1);
        level.europa_unlock_ee.VIPER val::set("europa_unlock_ee", "allow_aim_assist", 1);
        level.europa_unlock_ee.VIPER.ignoreme = 0;
        level.europa_unlock_ee.VIPER.var_dfe404a5b854dd0c = 0;
        level.europa_unlock_ee.VIPER.var_2902ca09e32bd7d8 = 0;
        level.europa_unlock_ee.VIPER.var_7ee152b43c7188e1 = 0;
        level.europa_unlock_ee.VIPER.b_ignore_cleanup = 0;
        level.europa_unlock_ee.VIPER.var_bfbdd882fff3fed0 = 0;
        level.europa_unlock_ee.VIPER.var_be5ccf6d16f6b59e = 0;
        level.europa_unlock_ee.VIPER.var_dea940150826c88d = 0;
        round_num = zm_utility::get_round_number();
        level.europa_unlock_ee.VIPER zombie_utils::function_b9f07a39b299f9d6(round_num);
        utility::flag_set("viper_activated");
        return;
      }
    }

    wait 0.1;
  }
}

function function_cd746d8bd7e7b2c0(var_2c0625b7e579894f, var_4ebe9504de72977a) {
  wait 60;

  if(!utility::flag("got_stabilizer_chip")) {
    if(isDefined(level.europa_unlock_ee.var_8c60d4b20cb8cb4e)) {
      level.europa_unlock_ee.var_8c60d4b20cb8cb4e freescriptable();
    }

    droppeditem = common_item::function_47324f290423b2d1(%"hash_1e10a02191886472", var_2c0625b7e579894f, var_4ebe9504de72977a, undefined, 1);
    var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(droppeditem, 30, undefined, droppeditem);
    level utility::delaythread(0.5, &function_d8d8737d2a3fc57, var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"hash_d7ed766c3c6c69cf", "chip_objective_updated");
  }
}

function function_10d5490574837f85(params) {
  itembundle = params.bundle;
  item = params.scriptable;
  player = params.player;

  switch (itembundle.ref) {
    case #"hash_f676d96a49eead19":
      zm_quest::function_b57dfe9625966b0b(#"europa_unlock", 0, #"hash_e506d37f41105885", 1, 1);

      if(isDefined(player)) {
        zm_quest::function_55fa563df88a2834(#"europa_unlock", #"hash_e506d37f41105885", 1, player);
      }

      playsoundatpos(item.origin, #"hash_accb3360749c2f6");
      level utility::flag_set("got_stabilizer_chip");
      wait 1;

      if(player) {
        player zm_vo::function_8c1a12974bd11f01(#"hash_ea6ac83d2ea722a1", #"hash_5212ed7ec42f115a");
      }

      break;
  }
}

function function_9bab8f8f7f9585c0(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("europa_assets_ready");
  var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(level.europa_unlock_ee.var_d437beac8d91e119.origin + (-3, 4, 0), 30, undefined, level.europa_unlock_ee.var_d437beac8d91e119);
  level thread function_d8d8737d2a3fc57(var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"stabilize_europa", undefined, "chip_objective_updated");

  foreach(player in level.players) {
    player utility::player_prestream_assets("firefly_europa_quest", "model", "sat_zm_torture_chair_conect_console_fxanim", 2000);
  }

  utility::flag_wait("stabilizer_chip_install_complete");
  level.europa_unlock_ee.var_15bcb3e0fb9f42a7 thread scene::play(level.europa_unlock_ee.var_bdd6f8bc19ccd8d7, "looping_idle_1", "sat_cin_zm_europa_chained");
  level.europa_unlock_ee.europa setscriptablepartstate("madness", "deactivated");
}

function function_28254e413e46340f(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.europa_unlock_ee.var_c1cb9ff6380016c0 = level.players[0];
    level.europa_unlock_ee.var_c74f63e0e1da7d9 show();
    level.europa_unlock_ee.var_d437beac8d91e119 setscriptablepartstate("screen", "require_restart");
    utility::flag_set("stabilizer_chip_install_complete");
    level.europa_unlock_ee.var_15bcb3e0fb9f42a7 thread scene::play(level.europa_unlock_ee.var_bdd6f8bc19ccd8d7, "looping_idle_1", "sat_cin_zm_europa_chained");
    level.europa_unlock_ee.europa setscriptablepartstate("madness", "deactivated");
    return;
  }
}

function function_43dff1c1282d638c(player) {
  if(utility::flag("got_stabilizer_chip") && !utility::flag("stabilizer_chip_install_complete")) {
    function_1a71e89866903354(player);
  }
}

function function_d6496090aab8d3c(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(!utility::flag("got_stabilizer_chip")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(utility::flag("stabilizer_chip_install_complete")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(utility::flag("stabilizer_chip_used")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_firefly/europa_unlock_setp_stabilize_europa_hint", #type: "HINT_NOICON"};
}

function function_1a71e89866903354(player) {
  utility::flag_set("stabilizer_chip_used");
  level.europa_unlock_ee.var_c74f63e0e1da7d9 show();
  level.europa_unlock_ee.var_d437beac8d91e119 setscriptablepartstate("screen", "installing");
  level.europa_unlock_ee.var_c1cb9ff6380016c0 = player;

  if(player) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_26c945e9027fdf91", #"hash_5212ed7ec42f115a");
  }

  wait 5;
  utility::flag_set("stabilizer_chip_install_complete");
  level.europa_unlock_ee.var_d437beac8d91e119 setscriptablepartstate("screen", "require_restart");

  if(isDefined(level.europa_unlock_ee.var_d437beac8d91e119.interact)) {
    level.europa_unlock_ee.var_d437beac8d91e119.interact zm_quest::function_9170db4686f796e2();
  }
}

function function_a5b0260804b4a93c(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("europa_assets_ready");
  level.europa_unlock_ee.var_b4ea5a7cc6ed6df2 thread function_aeab4ef4278cb26d();
  var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(level.europa_unlock_ee.europa.origin + (5, 8, 0), 85, undefined, level.europa_unlock_ee.europa);
  level thread function_d8d8737d2a3fc57(var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"reboot_europa", undefined, "chip_objective_updated");
  level utility::flag_wait("reboot_europa_success");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"awaken");
  playFXOnTag(utility::getfx("europa_stun"), level.europa_unlock_ee.europa, "j_head");
  wait 3;
  stopFXOnTag(utility::getfx("europa_stun"), level.europa_unlock_ee.europa, "j_head");
  var_5b26823cf1b5c5fc = function_288fb21b76dbbe94(level.europa_unlock_ee.europa.origin + (5, 8, 0), 85, undefined, level.europa_unlock_ee.europa);
  level thread function_d8d8737d2a3fc57(var_5b26823cf1b5c5fc, #"hash_7f40fbc392cb9208", #"hash_d05d946dd29e0d7d");
  utility::delaythread(14, &zm_quest::function_b5d75b34f712db9a);
  level.europa_unlock_ee.var_d437beac8d91e119 setscriptablepartstate("screen", "install_complete");
  level thread function_91ffcd5de381188f();
  level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::play(level.europa_unlock_ee.var_bdd6f8bc19ccd8d7, "first_activated", "sat_cin_zm_europa_chained");
  level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::stop_object("Actor 1");
  waitframe();
  params = spawnStruct();
  params.owner = level.europa_unlock_ee.var_c1cb9ff6380016c0;

  if(!params.owner) {
    iprintlnbold("setup_reboot_europa - Europa Owner Deleted!");
    level.europa_unlock_ee.europa utility::callsharedfunc(#"europa", #"hash_5a10c74557470ade");
  } else {
    level.europa_unlock_ee.europa utility::callsharedfunc(#"europa", #"hash_cc6a196accc3d6bf", params);
  }

  level utility::flag_set("europa_first_activation_finished");

  if(level.europa_unlock_ee.var_c1cb9ff6380016c0) {
    level.europa_unlock_ee.var_c1cb9ff6380016c0 zm_vo::function_8c1a12974bd11f01(#"hash_dc71102e59bb8035", #"bc_flavor_player_positive");
  }
}

function function_914d770880f87019(b_skipped, var_97787b06ac7d7c0f) {
  level callback::remove("on_zombie_ai_killed", &function_63a425e091580c3f);

  if(b_skipped || var_97787b06ac7d7c0f) {
    level thread function_d8d8737d2a3fc57(undefined, #"hash_7f40fbc392cb9208", #"reboot_europa", undefined, "chip_objective_updated");
    level.europa_unlock_ee.var_d437beac8d91e119 setscriptablepartstate("screen", "install_complete");
    level.europa_unlock_ee.europa setscriptablepartstate("madness", "deactivated");

    if(var_97787b06ac7d7c0f || getdvarint(@ "hash_a6558a9705dc2754", 0)) {
      level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::stop_object("Actor 1");
      level.europa_unlock_ee.europa val::reset_all("scene_shot");
      level.europa_unlock_ee.europa utility::callsharedfunc(#"europa", #"hash_5a10c74557470ade", "none");
      level.europa_unlock_ee.var_15bcb3e0fb9f42a7 thread scene::play(level.europa_unlock_ee.var_b4ea5a7cc6ed6df2, "first_activated", "sat_cin_zm_europa_chained");
      level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::skip("first_activated");

      if(!getdvarint(@ "hash_a6558a9705dc2754", 0)) {
        level utility::flag_set("reboot_europa_success");
        level utility::flag_set("europa_first_activation_finished");
        level.europa_unlock_ee.europa utility::delay_notify(level.framedurationseconds, "europa_deactivated");
        return;
      }
    } else {
      level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::play(level.europa_unlock_ee.var_bdd6f8bc19ccd8d7, "first_activated", "sat_cin_zm_europa_chained");
      level.europa_unlock_ee.var_15bcb3e0fb9f42a7 scene::stop_object("Actor 1");
      waitframe();
    }

    params = spawnStruct();
    params.owner = level.europa_unlock_ee.var_c1cb9ff6380016c0;

    if(!params.owner) {
      iprintlnbold("cleanup_reboot_europa - Europa Owner Deleted!");
      level.europa_unlock_ee.europa utility::callsharedfunc(#"europa", #"hash_5a10c74557470ade", "none");
    } else {
      level.europa_unlock_ee.europa utility::callsharedfunc(#"europa", #"hash_cc6a196accc3d6bf", params);
    }

    level utility::flag_set("reboot_europa_success");
    level utility::flag_set("europa_first_activation_finished");
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    function_a7ba43e1369c1825();
  }

  iprintlnbold("Reboot Europa Success!");
}

function private function_a7ba43e1369c1825() {
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_7f40fbc392cb9208", #"find_klaus");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_7f40fbc392cb9208", #"approach_viper");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_7f40fbc392cb9208", #"hash_e6d2991f8688bd9b");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_7f40fbc392cb9208", #"hash_62467328fcb57cc6");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_7f40fbc392cb9208", #"hash_d7ed766c3c6c69cf");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_7f40fbc392cb9208", #"stabilize_europa");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_7f40fbc392cb9208", #"reboot_europa");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_7f40fbc392cb9208", #"hash_d05d946dd29e0d7d");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_7f40fbc392cb9208", #"find_klaus");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_7f40fbc392cb9208", #"approach_viper");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_7f40fbc392cb9208", #"hash_e6d2991f8688bd9b");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_7f40fbc392cb9208", #"hash_62467328fcb57cc6");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_7f40fbc392cb9208", #"hash_d7ed766c3c6c69cf");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_7f40fbc392cb9208", #"stabilize_europa");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_7f40fbc392cb9208", #"reboot_europa");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_7f40fbc392cb9208", #"hash_d05d946dd29e0d7d");
}

function function_12951809290cbbc() {
  playFXOnTag(utility::getfx("europa_unlock_torso"), self, "j_spine4");
  waitframe();
  playFXOnTag(utility::getfx("europa_unlock_arms"), self, "j_shouldertwist_le");
  playFXOnTag(utility::getfx("europa_unlock_arms"), self, "j_shouldertwist_ri");
  playFXOnTag(utility::getfx("europa_unlock_arms"), self, "j_elbow_le");
  playFXOnTag(utility::getfx("europa_unlock_arms"), self, "j_elbow_ri");
  waitframe();
  playFXOnTag(utility::getfx("europa_unlock_legs"), self, "j_hip_le");
  playFXOnTag(utility::getfx("europa_unlock_legs"), self, "j_hip_ri");
  playFXOnTag(utility::getfx("europa_unlock_legs"), self, "j_knee_le");
  playFXOnTag(utility::getfx("europa_unlock_legs"), self, "j_knee_ri");
}

function function_aeab4ef4278cb26d() {
  level endon(#"game_ended");
  level endon(#"reboot_europa_success");
  self.var_d8c82a780e26fe4b = 0;
  self.var_91e815a3c3577e51 = getEnt("europa_t_d", #targetname);
  self.var_7ccf3c26aa3522cb = 0;

  while(true) {
    self.var_91e815a3c3577e51 waittill(#"damage", amount, attacker, direction_vec, point, type, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isDefined(objweapon) && objweapon.basename == "sat_concussion_grenade_zm" && type == "MOD_GRENADE_SPLASH") {
      curr_time = gettime();

      if(curr_time - self.var_7ccf3c26aa3522cb >= utility::function_4b74c15943231980(2.5)) {
        self.var_7ccf3c26aa3522cb = curr_time;
        self.var_d8c82a780e26fe4b = 0;
      }

      self.var_d8c82a780e26fe4b++;
    }

    if(self.var_d8c82a780e26fe4b >= 2) {
      self.var_91e815a3c3577e51 delete();
      level utility::flag_set("reboot_europa_success");
      return;
    }
  }
}

function function_e077374194abd515(radius) {
  level endon(#"game_ended");
  level endon(#"reboot_europa_success");
  radiussq = radius * radius;

  while(true) {
    foreach(player in level.players) {
      distancesq = distance2dsquared(self.origin, player.origin);

      if(distancesq <= radiussq && player utility::ent_flag("tesla_storm_active")) {
        player.var_58d346226bf188f6 = playfxontagsbetweenclients(utility::getfx("tesla_storm_beam_effect"), player, "j_spineupper", self, "tag_origin");
        player.var_58d346226bf188f6 utility::delaycall(3, &delete);
        level utility::flag_set("reboot_europa_success");
        return;
      }
    }

    wait 0.1;
  }
}

function function_a1cad9d303f1f2b() {
  level endon(#"game_ended");
  level endon(#"reboot_europa_success");
  self setCanDamage(1);
  self.var_d8c82a780e26fe4b = 0;

  while(true) {
    self waittill(#"damage", amount, attacker, direction_vec, point, type, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isDefined(objweapon) && objweapon.basename == "sat_shock_stick_zm" && (!isDefined(self.var_ad54beac273edbb7) || inflictor != self.var_ad54beac273edbb7)) {
      while(isDefined(inflictor)) {
        if(!inflictor utility::function_9f2c41c1dcc8c94("beacon", "active")) {
          waitframe();
          continue;
        }

        break;
      }

      if(!isDefined(inflictor)) {
        continue;
      }

      inflictor setscriptablepartstate("electric", "active", 0);
      inflictor setscriptablepartstate("detonate", "detonate", 0);
      inflictor thread shock_stick::function_1d426c8b1b9484bb();
      self.var_ad54beac273edbb7 = inflictor;
      self.var_d8c82a780e26fe4b++;
      utility::delaythread(5, &function_883348377fa047c);
    }

    if(self.var_d8c82a780e26fe4b >= 2) {
      level utility::flag_set("reboot_europa_success");
      return;
    }
  }
}

function function_883348377fa047c() {
  self.var_d8c82a780e26fe4b--;
}

function function_63a425e091580c3f(params) {
  if(isagent(self) && (utility::ent_flag("deadwire_stun_kill") || utility::ent_flag("deadwire_stunned")) && isPlayer(params.eattacker)) {
    Device = level.europa_unlock_ee.var_d437beac8d91e119;
    distancesq = distance2dsquared(Device.origin, self.origin);

    if(distancesq < 22500) {
      Device.var_3e2ed3e89829cbd8 = playfxontagsbetweenclients(utility::getfx("tesla_storm_beam_effect"), self.var_a185a4690f0742be, "tag_origin", Device, "tag_origin");
      Device.var_3e2ed3e89829cbd8 utility::delaycall(3, &delete);
      level utility::flag_set("reboot_europa_success");
      level callback::remove("on_zombie_ai_killed", &function_63a425e091580c3f);
    }
  }
}

function function_91ffcd5de381188f() {
  level endon(#"game_ended");
  wait 3;
  level.europa_unlock_ee.europa dialogue::say(#"hash_86f751121b4558ab");
}

function function_cf059f0f6284a13a() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x40>", "<dev string:x4c>", &function_fe2665363a3b6327, 0);
  devgui::function_77df7fe7dd273e10();
}

function function_fe2665363a3b6327(params) {
  playFXOnTag(utility::getfx("<dev string:x6b>"), level.europa_unlock_ee.var_d437beac8d91e119, "<dev string:x88>");
  playFXOnTag(utility::getfx("<dev string:x93>"), level.europa_unlock_ee.var_4eb592212c063f6, "<dev string:x88>");
  wait 1;
  level.europa_unlock_ee.europa function_12951809290cbbc();
}

# /