/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_livingworld.gsc
****************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_livingworld_vo.gsc;
#using scripts\mp\zm\systems\loot_drops.gsc;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\mp\zm\events.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_5560f3066718e34c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\anim\shared;
#using scripts\anim\utility_common;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\ai_lookat;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\ai_behavior;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;

#namespace namespace_2304945b2f8bccb;

function private autoexec __init__system__() {
  system::register(#"zm_livingworld", undefined, undefined, &function_9978826678ddf24);
}

function function_9978826678ddf24() {
  if(function_cf77e4227ca435ff()) {
    return;
  }

  if(isDefined(level.var_1fcdd8ed8f961e97)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level.var_1fcdd8ed8f961e97 = spawnStruct();
  level.var_1fcdd8ed8f961e97.script_funcs = [];
  var_35440c70bb0ec650 = getscriptbundle(hashcat(%"zmlivingworld:", level.gametypebundle.zmlivingworld));
  var_467e8972d25d65ee = "zmlivingworld_" + level.mapname;
  var_a30ca9b6543586b0 = getscriptbundle("zmlivingworld:" + var_467e8972d25d65ee);
  assert(isDefined(var_35440c70bb0ec650), "<dev string:x24>");
  var_aa03ac61c853979d = var_a30ca9b6543586b0 ?? var_35440c70bb0ec650;
  level.var_1fcdd8ed8f961e97.var_1ba91bfc52ee46f3 = isDefined(var_a30ca9b6543586b0);

  if(!isDefined(var_aa03ac61c853979d.var_939c8b2cfefb86e0)) {
    var_aa03ac61c853979d.var_939c8b2cfefb86e0 = 0;
  }

  if(!isDefined(var_aa03ac61c853979d.var_939c8e2cfefb8d79)) {
    var_aa03ac61c853979d.var_939c8e2cfefb8d79 = 0;
  }

  if(!isDefined(var_aa03ac61c853979d.var_f670b2081fe497e9)) {
    var_aa03ac61c853979d.var_f670b2081fe497e9 = 0;
  }

  if(!isDefined(var_aa03ac61c853979d.var_1762d6b7b834058d)) {
    var_aa03ac61c853979d.var_1762d6b7b834058d = 0;
  }

  if(!isDefined(var_aa03ac61c853979d.var_f9c65d952ff11e60)) {
    var_aa03ac61c853979d.var_f9c65d952ff11e60 = 0;
  }

  if(!isDefined(var_aa03ac61c853979d.var_f0e7077dafd0a727)) {
    var_aa03ac61c853979d.var_f0e7077dafd0a727 = 0;
  }

  if(!isDefined(var_aa03ac61c853979d.var_6192e0a84b9b8db6)) {
    var_aa03ac61c853979d.var_6192e0a84b9b8db6 = 0;
  }

  level.var_1fcdd8ed8f961e97.itemspawnlist = var_aa03ac61c853979d.itemspawnlist;
  level.var_1fcdd8ed8f961e97.var_939c8b2cfefb86e0 = var_aa03ac61c853979d.var_939c8b2cfefb86e0;
  level.var_1fcdd8ed8f961e97.var_939c8e2cfefb8d79 = var_aa03ac61c853979d.var_939c8e2cfefb8d79;
  level.var_1fcdd8ed8f961e97.var_f670b2081fe497e9 = var_aa03ac61c853979d.var_f670b2081fe497e9;
  level.var_1fcdd8ed8f961e97.var_1762d6b7b834058d = var_aa03ac61c853979d.var_1762d6b7b834058d;
  level.var_1fcdd8ed8f961e97.var_f9c65d952ff11e60 = var_aa03ac61c853979d.var_f9c65d952ff11e60;
  level.var_1fcdd8ed8f961e97.var_f0e7077dafd0a727 = var_aa03ac61c853979d.var_f0e7077dafd0a727;
  level.var_1fcdd8ed8f961e97.var_6192e0a84b9b8db6 = var_aa03ac61c853979d.var_6192e0a84b9b8db6;
  level thread function_93dbb9caa6a6d326(var_aa03ac61c853979d, var_35440c70bb0ec650, var_a30ca9b6543586b0);
  level.var_1fcdd8ed8f961e97.var_5fdeb72e7240c31c = [];
  level.var_1fcdd8ed8f961e97.var_5fdeb72e7240c31c["head"] = &namespace_b76ff2659823e89d::dismember_head;
  level.var_1fcdd8ed8f961e97.var_5fdeb72e7240c31c["both_legs"] = &namespace_b76ff2659823e89d::function_6903092d09bd9aa8;
  level.var_1fcdd8ed8f961e97.var_5fdeb72e7240c31c["both_arms"] = &namespace_b76ff2659823e89d::function_ea9f5a702fae84ee;
  level.var_1fcdd8ed8f961e97.var_5fdeb72e7240c31c["left_leg"] = &namespace_b76ff2659823e89d::function_5ffc67d5fab935e3;
  level.var_1fcdd8ed8f961e97.var_5fdeb72e7240c31c["right_leg"] = &namespace_b76ff2659823e89d::function_23662fef6059e456;
  level.var_1fcdd8ed8f961e97.var_5fdeb72e7240c31c["left_arm"] = &namespace_b76ff2659823e89d::function_a3c15cd570e1bb61;
  level.var_1fcdd8ed8f961e97.var_5fdeb72e7240c31c["right_arm"] = &namespace_b76ff2659823e89d::function_6b9f02ef952ce7bc;
  level.var_c6b29c2e9d1e7ce5 = throttle::throttle_initialize("livingworld_throttle");
  level callback::add("on_round_start", &on_round_start);
  level callback::add("special_round_start", &function_b488eb0feb03048c, 1);
  level callback::add("special_round_end", &function_b488eb0feb03048c, 0);
  level agent_utils::function_168d65b5587f8d40(&function_140a69275d80d3c9);
  level._effect["vfx_t10_levels_zm_quartz_human_teleport_out"] = loadfxasset("vfx_t10_levels_zm_quartz_human_teleport_out");

  thread function_c511481050e00ed4();

  level thread function_d366a78868737acd();
}

function private function_d366a78868737acd() {
  utility::flag_wait("zm_quest_initialized");
  level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351 = utility::getStructArray("zm_living_world", "targetname");

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351) || level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351.size < 1) {
    return;
  }

  zm_quest::register_quest_step(#"zm_livingworld", #"zm_livingworld", &function_f123229ffd010463, undefined);
  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"zm_livingworld");
}

function function_cf77e4227ca435ff(var_98e6102798a3d573, level_name) {
  if(getdvarint(@ "hash_29ded262cb290f2e", 0)) {
    return true;
  }

  if(level.var_2877abcdb93fa63e) {
    return true;
  }

  if(isDefined(var_98e6102798a3d573) && getprojectname() != var_98e6102798a3d573) {
    return true;
  }

  if(isDefined(level_name) && level.mapname != level_name && !issubstr(level_name, level.mapname)) {
    return true;
  }

  return false;
}

function private function_93dbb9caa6a6d326(var_aa03ac61c853979d, var_35440c70bb0ec650, var_a30ca9b6543586b0) {
  if(isDefined(var_a30ca9b6543586b0)) {
    level.var_1fcdd8ed8f961e97.var_6777f3bb24f08530 = function_55b13d1cb3cd5ab9(var_a30ca9b6543586b0.var_6777f3bb24f08530, var_35440c70bb0ec650.var_6777f3bb24f08530);
    level.var_1fcdd8ed8f961e97.var_fa33a1122ef89e = function_55b13d1cb3cd5ab9(var_a30ca9b6543586b0.var_fa33a1122ef89e, var_35440c70bb0ec650.var_fa33a1122ef89e);
    level.var_1fcdd8ed8f961e97.var_cbb4589c276948cc = function_55b13d1cb3cd5ab9(var_a30ca9b6543586b0.var_cbb4589c276948cc, var_35440c70bb0ec650.var_cbb4589c276948cc);

    if(isDefined(var_a30ca9b6543586b0.var_a66b05201982691e)) {
      level utility::flag_wait("init_" + level.mapname + "_anim_func_pairs");
    }
  } else {
    level.var_1fcdd8ed8f961e97.var_6777f3bb24f08530 = var_aa03ac61c853979d.var_6777f3bb24f08530;
    level.var_1fcdd8ed8f961e97.var_fa33a1122ef89e = var_aa03ac61c853979d.var_fa33a1122ef89e;
    level.var_1fcdd8ed8f961e97.var_cbb4589c276948cc = var_aa03ac61c853979d.var_cbb4589c276948cc;
    level utility::flag_wait("init_" + getprojectname() + "_anim_func_pairs");
  }

  level.var_1fcdd8ed8f961e97.var_5ff8434ee6eb2e70 = [];
  level.var_1fcdd8ed8f961e97.var_659022666414929f = [];
  level.var_1fcdd8ed8f961e97.var_404d633ef6a0c46d = [];
  level.var_1fcdd8ed8f961e97.var_98cc45f371fe5065 = [];
  level.var_1fcdd8ed8f961e97.var_8db4fdb9dfb56026 = [];
  level.var_1fcdd8ed8f961e97.var_cfec75c2287ad6a4 = [];
  level.var_1fcdd8ed8f961e97.var_55090b6244c73553 = [];
  level.var_1fcdd8ed8f961e97.var_2ad47e74edc3a9f4 = [];
  level.var_1fcdd8ed8f961e97.var_c71cabaaa80ba3b2 = [];

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_404d633ef6a0c46d)) {
    level.var_1fcdd8ed8f961e97.var_404d633ef6a0c46d = 0;
  }

  foreach(var_7196936b4dc1beea in level.var_1fcdd8ed8f961e97.var_6777f3bb24f08530) {
    level.var_1fcdd8ed8f961e97.var_404d633ef6a0c46d[var_7196936b4dc1beea.scenebundle] = 0;

    if(isDefined(var_a30ca9b6543586b0)) {
      var_bcae998dd0203a2e = function_3f1a3dabf7957b55(var_a30ca9b6543586b0.var_6777f3bb24f08530, var_7196936b4dc1beea);
      var_7196936b4dc1beea.var_1ba91bfc52ee46f3 = isDefined(var_bcae998dd0203a2e);
    }
  }

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_cfec75c2287ad6a4)) {
    level.var_1fcdd8ed8f961e97.var_cfec75c2287ad6a4 = 0;
  }

  foreach(var_9c4623451f441ea4 in level.var_1fcdd8ed8f961e97.var_fa33a1122ef89e) {
    level.var_1fcdd8ed8f961e97.var_cfec75c2287ad6a4[var_9c4623451f441ea4.scenebundle] = 0;

    if(isDefined(var_a30ca9b6543586b0)) {
      var_bcae998dd0203a2e = function_3f1a3dabf7957b55(var_a30ca9b6543586b0.var_fa33a1122ef89e, var_9c4623451f441ea4);
      var_9c4623451f441ea4.var_1ba91bfc52ee46f3 = isDefined(var_bcae998dd0203a2e);
    }
  }

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_c71cabaaa80ba3b2)) {
    level.var_1fcdd8ed8f961e97.var_c71cabaaa80ba3b2 = 0;
  }

  foreach(var_c4dd800b0511578e in level.var_1fcdd8ed8f961e97.var_cbb4589c276948cc) {
    level.var_1fcdd8ed8f961e97.var_c71cabaaa80ba3b2[var_c4dd800b0511578e.stringid] = 0;

    if(isDefined(var_a30ca9b6543586b0)) {
      var_bcae998dd0203a2e = function_3f1a3dabf7957b55(var_a30ca9b6543586b0.var_cbb4589c276948cc, var_c4dd800b0511578e);
      var_c4dd800b0511578e.var_1ba91bfc52ee46f3 = isDefined(var_bcae998dd0203a2e);
    }
  }
}

function private function_55b13d1cb3cd5ab9(var_d08f8db00bbb08c6, var_2afdc9cf66c4b366) {
  var_cd0c4ee0bbdafeae = arraycopy(var_d08f8db00bbb08c6);

  foreach(bundle in var_2afdc9cf66c4b366) {
    var_bcae998dd0203a2e = function_3f1a3dabf7957b55(var_cd0c4ee0bbdafeae, bundle);

    if(!isDefined(var_bcae998dd0203a2e)) {
      var_cd0c4ee0bbdafeae[var_cd0c4ee0bbdafeae.size] = bundle;
    }
  }

  return var_cd0c4ee0bbdafeae;
}

function private function_3f1a3dabf7957b55(var_3588b8db589bf253, var_eaacfe3de66a5e56) {
  if(!isDefined(var_3588b8db589bf253)) {
    return;
  }

  foreach(bundle in var_3588b8db589bf253) {
    if(var_eaacfe3de66a5e56.scenebundle == bundle.scenebundle) {
      return bundle;
    }

    if(var_eaacfe3de66a5e56.stringid == bundle.stringid) {
      return bundle;
    }
  }
}

function function_f123229ffd010463(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level utility::flag_wait("initial_player_connected");
  waitframe();

  if(game_utility::function_21211f3255f8ea58()) {
    level utility::flag_wait("survival_map_zone_setup_finished");
    level.var_1fcdd8ed8f961e97.var_c7e0a28ad8822ccc = [level.poiname];
    all_zones = zone_manager::function_3a8bdac72d732eda();
    var_c9b2499180c5596f = all_zones[level.poiname].var_c96b1c3cfbbd6aac;

    foreach(zone_name, zone_struct in var_c9b2499180c5596f) {
      level.var_1fcdd8ed8f961e97.var_c7e0a28ad8822ccc[level.var_1fcdd8ed8f961e97.var_c7e0a28ad8822ccc.size] = zone_name;
    }
  }

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0)) {
    level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0 = [];
  }

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_24564acc6b089a67)) {
    level.var_1fcdd8ed8f961e97.var_24564acc6b089a67 = [];
  }

  var_c747a82fdcf79fc5 = arrayrandomize(level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351);
  var_e5233046c34bf4ae = [];
  var_f8373945efaf680a = [];

  foreach(player in level.players) {
    var_9dc9273e9326d8bf = utility::function_b7f3d374aa10aa51("zm_living_world", "targetname", player.origin, 600);
    var_e5233046c34bf4ae = arraycombineunique(var_e5233046c34bf4ae, var_9dc9273e9326d8bf);
  }

  foreach(var_23c2913362468818 in var_c747a82fdcf79fc5) {
    function_61f09189cdf2181c(var_23c2913362468818);

    if(var_23c2913362468818.script_forcespawn || arraycontains(var_e5233046c34bf4ae, var_23c2913362468818)) {
      var_e5233046c34bf4ae = arraycombineunique(var_e5233046c34bf4ae, [var_23c2913362468818]);
      var_23c2913362468818 function_1482104447960bbb(1);
    } else {
      var_f8373945efaf680a = arraycombineunique(var_f8373945efaf680a, [var_23c2913362468818]);
    }

    waitframe();
  }

  foreach(var_23c2913362468818 in var_f8373945efaf680a) {
    var_23c2913362468818 function_1482104447960bbb();
  }

  level utility::flag_set("init_level_living_world_bundles");
  level waittill(#"never");
}

function private function_1482104447960bbb(var_dac3154a0455533b) {
  var_23c2913362468818 = self;
  var_23c2913362468818.var_102b4c59fb321c29 = function_b7ca6023cf06dd74(var_23c2913362468818);

  if(!var_23c2913362468818.var_102b4c59fb321c29 && !isDefined(var_23c2913362468818.var_e470bfcb4e99da5f["living_world_swap_no_spawned"])) {
    return;
  }

  if(var_23c2913362468818.var_102b4c59fb321c29) {
    var_23c2913362468818 function_9c08b38c56704764();
    var_23c2913362468818 function_1c202629fc51a01b();
  } else if(isDefined(var_23c2913362468818.var_e470bfcb4e99da5f["living_world_swap_no_spawned"])) {
    var_23c2913362468818 function_f96e4a67c7c1168c();
  }

  if(!var_dac3154a0455533b) {
    waitframe();
  }
}

function function_f96e4a67c7c1168c() {
  var_cb2380b261be371c = self.var_e470bfcb4e99da5f["living_world_swap_no_spawned"];

  foreach(info_struct in var_cb2380b261be371c) {
    if(isDefined(info_struct.object) || info_struct.var_2f54aeaff63fbdee) {
      continue;
    }

    if(!isDefined(info_struct.script_modelname) && !isDefined(info_struct.scriptbundlename)) {
      assertmsg("<dev string:x8e>" + info_struct.targetname + "<dev string:xd2>");
      continue;
    }

    if(info_struct.script_modelname) {
      var_1588a901a08b20dc = utility::spawn_model(info_struct.script_modelname, info_struct.origin, info_struct.angles);
    } else {
      var_1588a901a08b20dc = spawnscriptable(info_struct.scriptbundlename, info_struct.origin, info_struct.angles);
    }

    info_struct.object = var_1588a901a08b20dc;
    info_struct.object.info_struct = info_struct;
  }
}

function function_61f09189cdf2181c(var_23c2913362468818) {
  var_23c2913362468818.zone = var_23c2913362468818 function_9753765cca6fffe5();

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_5ff8434ee6eb2e70[var_23c2913362468818.zone.script_zone_name])) {
    level.var_1fcdd8ed8f961e97.var_5ff8434ee6eb2e70[var_23c2913362468818.zone.script_zone_name] = 0;
  }

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_98cc45f371fe5065[var_23c2913362468818.zone.script_zone_name])) {
    level.var_1fcdd8ed8f961e97.var_98cc45f371fe5065[var_23c2913362468818.zone.script_zone_name] = 0;
  }

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_55090b6244c73553[var_23c2913362468818.zone.script_zone_name])) {
    level.var_1fcdd8ed8f961e97.var_55090b6244c73553[var_23c2913362468818.zone.script_zone_name] = 0;
  }

  var_23c2913362468818.encounterstruct = var_23c2913362468818 function_6aa06979e69f1b41();
  var_23c2913362468818 function_4e7a5dbd4c7cdae2();
  var_23c2913362468818 function_d51d8f79399e315b();
  var_d78e3a62924a0413 = isDefined(var_23c2913362468818.script_linkto) && isDefined(var_23c2913362468818.script_linkname);
  var_23c2913362468818 function_82ee724a9afe2ff6(var_d78e3a62924a0413);

  if(!isDefined(var_23c2913362468818.var_94d1ab5da995e573) && (isDefined(var_23c2913362468818.script_linkto) || isDefined(var_23c2913362468818.script_linkname))) {
    var_5ab965960962f972 = var_23c2913362468818.var_6f04221b8622b4d1["linkto"];
    var_5a6e5e96091031c6 = var_23c2913362468818.var_6f04221b8622b4d1["linked"];
    var_2d094f70cabb3cf7 = 0;

    foreach(var_a79673d0adb64a9 in var_5ab965960962f972) {
      if(function_b7ca6023cf06dd74(var_a79673d0adb64a9)) {
        var_2d094f70cabb3cf7++;
      }
    }

    var_26c2842ab28283e3 = 0;

    foreach(var_a79673d0adb64a9 in var_5a6e5e96091031c6) {
      if(function_b7ca6023cf06dd74(var_a79673d0adb64a9)) {
        var_26c2842ab28283e3++;
      }
    }

    var_9ba22c7d099bb95 = var_2d094f70cabb3cf7 > var_26c2842ab28283e3 ? var_5ab965960962f972 : var_5a6e5e96091031c6;
    var_9ba22c7d099bb95 = var_d78e3a62924a0413 ? [utility::array_random(var_9ba22c7d099bb95)] : var_9ba22c7d099bb95;
    var_a4d02376332e73c6 = arraycombineunique(var_5ab965960962f972, var_5a6e5e96091031c6);

    foreach(var_a79673d0adb64a9 in var_a4d02376332e73c6) {
      if(var_a79673d0adb64a9.var_94d1ab5da995e573) {
        continue;
      }

      var_a79673d0adb64a9.var_94d1ab5da995e573 = !arraycontains(var_9ba22c7d099bb95, var_a79673d0adb64a9);
    }
  }

  level.var_1fcdd8ed8f961e97.var_24564acc6b089a67[level.var_1fcdd8ed8f961e97.var_24564acc6b089a67.size] = var_23c2913362468818;
}

function private function_82ee724a9afe2ff6(var_d78e3a62924a0413) {
  var_23c2913362468818 = self;
  var_23c2913362468818.var_6f04221b8622b4d1 = [];
  var_23c2913362468818.var_6f04221b8622b4d1["linkto"] = [];
  var_23c2913362468818.var_6f04221b8622b4d1["linked"] = [];

  if(!isDefined(var_23c2913362468818.script_linkto) && !isDefined(var_23c2913362468818.script_linkname)) {
    return;
  }

  if(var_d78e3a62924a0413) {
    var_23c2913362468818.var_6f04221b8622b4d1["linkto"] = utility::getStructArray(var_23c2913362468818.script_linkto, "script_linkname");
    var_5a6e5e96091031c6 = function_830cd9ddd370dc80(var_23c2913362468818.script_linkname);
    var_23c2913362468818.var_6f04221b8622b4d1["linked"] = arraycombineunique(var_5a6e5e96091031c6, [var_23c2913362468818]);
    return;
  }

  if(isDefined(var_23c2913362468818.script_linkto)) {
    var_23c2913362468818.var_6f04221b8622b4d1["linkto"] = utility::getStructArray(var_23c2913362468818.script_linkto, "script_linkname");
    var_23c2913362468818.var_6f04221b8622b4d1["linked"] = function_830cd9ddd370dc80(var_23c2913362468818.script_linkto);
    return;
  }

  var_23c2913362468818.var_6f04221b8622b4d1["linkto"] = function_830cd9ddd370dc80(var_23c2913362468818.script_linkname);
  var_23c2913362468818.var_6f04221b8622b4d1["linked"] = utility::getStructArray(var_23c2913362468818.script_linkname, "script_linkname");
}

function private function_4e7a5dbd4c7cdae2() {
  if((isDefined(self.target) || isDefined(self.target2)) && !isDefined(self.var_e470bfcb4e99da5f)) {
    var_3b3a96ca0d5b57dd = utility::getStructArray(self.target, "targetname");
    var_501386e2d439f1f5 = utility::getStructArray(self.target2, "targetname");
    var_e470bfcb4e99da5f = arraycombineunique(var_3b3a96ca0d5b57dd, var_501386e2d439f1f5);

    foreach(var_af6ad501c4923d18 in var_e470bfcb4e99da5f) {
      if(isDefined(var_af6ad501c4923d18.script_string)) {
        if(!isDefined(self.var_e470bfcb4e99da5f[var_af6ad501c4923d18.script_string])) {
          self.var_e470bfcb4e99da5f[var_af6ad501c4923d18.script_string] = [];
        }

        self.var_e470bfcb4e99da5f[var_af6ad501c4923d18.script_string][self.var_e470bfcb4e99da5f[var_af6ad501c4923d18.script_string].size] = var_af6ad501c4923d18;
      }
    }
  }
}

function private function_830cd9ddd370dc80(type) {
  var_5a6e5e96091031c6 = [];

  foreach(var_23c2913362468818 in level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351) {
    if(var_23c2913362468818.script_linkto === type) {
      var_5a6e5e96091031c6[var_5a6e5e96091031c6.size] = var_23c2913362468818;
    }
  }

  return var_5a6e5e96091031c6;
}

function private function_9753765cca6fffe5() {
  if(isDefined(self.script_zone_name)) {
    zone = zone_manager::function_14488b22d0abde53(self.script_zone_name);
  } else {
    closest_pos = isnavmeshloaded() ? getclosestpointonnavmesh(self.origin + (0, 0, 10)) : self.origin + (0, 0, 10);
    zone = zone_manager::function_90e5c3e2272b0130(closest_pos);

    if(!isDefined(zone)) {
      zone = function_47c86977a18df38b(level.zone_manager.inited_defs, self.origin + (0, 0, 10));
    }
  }

  assert(isDefined(zone), "<dev string:xe4>" + self.origin);
  return zone;
}

function private function_d51d8f79399e315b() {
  if(isDefined(self.var_3920f827ef511acd)) {
    return;
  }

  var_64f0f064484ee769 = self.script_scenescriptbundle ?? self.script_string;
  self.var_3920f827ef511acd = [var_64f0f064484ee769 + "_cancel_living_world_encounter_" + self.origin];

  if(isDefined(self.script_ender)) {
    self.var_3920f827ef511acd = arraycombine(self.var_3920f827ef511acd, strtok(self.script_ender, ","));
  }

  self.var_3920f827ef511acd[self.var_3920f827ef511acd.size] = "game_ended";
}

function function_b7ca6023cf06dd74(var_23c2913362468818) {
  if(getdvarint(@ "hash_d8fb6b2d69a0cffb", 0)) {
    if(!function_734891ebaa49335f(var_23c2913362468818, "only_living_world")) {
      return false;
    }
  }

  if(function_734891ebaa49335f(var_23c2913362468818, "no_living_world")) {
    return false;
  }

  if(var_23c2913362468818.var_94d1ab5da995e573) {
    return false;
  }

  encounterstruct = var_23c2913362468818.encounterstruct ?? var_23c2913362468818 function_6aa06979e69f1b41();
  zone = var_23c2913362468818.zone ?? var_23c2913362468818 function_9753765cca6fffe5();

  if(!(isDefined(encounterstruct) && isDefined(zone))) {
    return false;
  }

  if(game_utility::function_21211f3255f8ea58() && !arraycontains(level.var_1fcdd8ed8f961e97.var_c7e0a28ad8822ccc, zone.script_zone_name)) {
    return false;
  }

  var_23c2913362468818 function_d51d8f79399e315b();

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_5ff8434ee6eb2e70[zone.script_zone_name])) {
    level.var_1fcdd8ed8f961e97.var_5ff8434ee6eb2e70[zone.script_zone_name] = 0;
  }

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_98cc45f371fe5065[zone.script_zone_name])) {
    level.var_1fcdd8ed8f961e97.var_98cc45f371fe5065[zone.script_zone_name] = 0;
  }

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_55090b6244c73553[zone.script_zone_name])) {
    level.var_1fcdd8ed8f961e97.var_55090b6244c73553[zone.script_zone_name] = 0;
  }

  if(var_23c2913362468818.var_67c31f2a94afd9b1) {
    var_1537cffec31889d7 = level.var_1fcdd8ed8f961e97.var_5ff8434ee6eb2e70[zone.script_zone_name];
    var_8c715a5283580d38 = level.var_1fcdd8ed8f961e97.var_404d633ef6a0c46d[var_23c2913362468818.script_scenescriptbundle];
    var_ff70c1d124ff0985 = level.var_1fcdd8ed8f961e97.var_f670b2081fe497e9;
    spawnchance = var_1537cffec31889d7 < 1 ? level.var_1fcdd8ed8f961e97.var_939c8b2cfefb86e0 : level.var_1fcdd8ed8f961e97.var_939c8e2cfefb8d79;
  } else if(var_23c2913362468818.var_c2d5815a88c24edd) {
    var_1537cffec31889d7 = level.var_1fcdd8ed8f961e97.var_98cc45f371fe5065[zone.script_zone_name];
    var_8c715a5283580d38 = level.var_1fcdd8ed8f961e97.var_cfec75c2287ad6a4[var_23c2913362468818.script_scenescriptbundle];
    var_ff70c1d124ff0985 = level.var_1fcdd8ed8f961e97.var_f9c65d952ff11e60;
    spawnchance = level.var_1fcdd8ed8f961e97.var_1762d6b7b834058d;
  } else {
    var_1537cffec31889d7 = level.var_1fcdd8ed8f961e97.var_55090b6244c73553[zone.script_zone_name];
    var_8c715a5283580d38 = level.var_1fcdd8ed8f961e97.var_c71cabaaa80ba3b2[encounterstruct.stringid];
    var_ff70c1d124ff0985 = level.var_1fcdd8ed8f961e97.var_6192e0a84b9b8db6;
    spawnchance = level.var_1fcdd8ed8f961e97.var_f0e7077dafd0a727;
  }

  var_2db22a94c233b396 = 0;

  if(level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0.size > 0) {
    var_2db22a94c233b396 = level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0.size;
  }

  var_837d2836350030f9 = function_65635ca686a6f72a(var_23c2913362468818);
  var_2db22a94c233b396 += var_837d2836350030f9;

  if(var_2db22a94c233b396 > 36) {
    return false;
  }

  var_ded29784e23f88b9 = var_23c2913362468818 function_f53b19b14215d776();

  if(zm_save::function_1dda3554974a999e() && var_ded29784e23f88b9 != "2") {
    if(var_ded29784e23f88b9 == "1") {
      return false;
    }

    if(!var_23c2913362468818.script_forcespawn && zone.is_enabled && encounterstruct.var_218c76bb91c75016 != 999) {
      return false;
    }
  }

  var_f5b3c1fe8653669d = utility::percent_chance(spawnchance * 100);

  if(var_23c2913362468818.script_forcespawn || getdvarint(@ "hash_1bcbc97861f142e5", 0)) {
    return true;
  } else if((encounterstruct.var_89ca25b5d21b44a0 == 0 || var_8c715a5283580d38 < encounterstruct.var_89ca25b5d21b44a0) && var_1537cffec31889d7 < var_ff70c1d124ff0985 && var_f5b3c1fe8653669d) {
    return true;
  }

  return false;
}

function private function_65635ca686a6f72a(var_23c2913362468818) {
  if(isDefined(var_23c2913362468818.script_scenescriptbundle)) {
    scenescriptbundlename = var_23c2913362468818.script_scenescriptbundle;
    var_775c9d29657e0689 = isxhashasset(scenescriptbundlename) ? scenescriptbundlename : hashcat(%"scenescriptbundle:", scenescriptbundlename);
    scriptbundle = utility::function_dc226e1c2f06ea0b(var_775c9d29657e0689);
    var_837d2836350030f9 = 0;

    foreach(obj in scriptbundle.objects) {
      if(obj.variant_type === "Types_Actor") {
        var_837d2836350030f9++;
      }
    }
  } else {
    var_23c2913362468818 function_4e7a5dbd4c7cdae2();

    if(!isDefined(var_23c2913362468818.var_e470bfcb4e99da5f["living_world_spawner"])) {
      assertmsg("<dev string:x10f>" + var_23c2913362468818.script_string + "<dev string:x128>");
      var_837d2836350030f9 = 0;
    } else {
      var_837d2836350030f9 = var_23c2913362468818.var_e470bfcb4e99da5f["living_world_spawner"].size;
    }
  }

  return var_837d2836350030f9;
}

function private function_548a067eccee7343() {
  if(isDefined(self.script_scenescriptbundle)) {
    return self.scene_ents["actors"];
  } else {
    return arraycombine(self.var_8cdfbe729ebfdd80, self.var_b9dc955e2a0cb75f);
  }

  return [];
}

function function_734891ebaa49335f(var_23c2913362468818, var_294ec3f9c5ef8097) {
  if(isDefined(var_23c2913362468818.script_spawngroup)) {
    string = string(var_23c2913362468818.script_spawngroup);
    var_5b9da103ecb9718c = strtok(string, ",");

    foreach(spawn_group in var_5b9da103ecb9718c) {
      if(getdvarint(hashcat(@ "hash_ba13766d5687e876", "_", var_294ec3f9c5ef8097 + spawn_group), 0)) {
        return true;
      }
    }
  }

  return false;
}

function function_6aa06979e69f1b41() {
  if(!isDefined(level.var_1fcdd8ed8f961e97)) {
    return;
  }

  assert(isDefined(self.script_string) || isDefined(self.script_scenescriptbundle), "<dev string:x140>" + self.origin + "<dev string:x166>");
  var_bcae998dd0203a2e = undefined;

  if(isDefined(self.script_string)) {
    var_eaacfe3de66a5e56 = {
      #stringid: self.script_string
    };
    var_bcae998dd0203a2e = function_3f1a3dabf7957b55(level.var_1fcdd8ed8f961e97.var_cbb4589c276948cc, var_eaacfe3de66a5e56);
    self.var_4e0eb39dc8466ea7 = isDefined(var_bcae998dd0203a2e);
  } else if(isDefined(self.script_scenescriptbundle)) {
    var_eaacfe3de66a5e56 = {
      #scenebundle: self.script_scenescriptbundle
    };
    var_bcae998dd0203a2e = function_3f1a3dabf7957b55(level.var_1fcdd8ed8f961e97.var_6777f3bb24f08530, var_eaacfe3de66a5e56);
    self.var_67c31f2a94afd9b1 = isDefined(var_bcae998dd0203a2e);

    if(isDefined(var_bcae998dd0203a2e)) {
      return var_bcae998dd0203a2e;
    }

    var_bcae998dd0203a2e = function_3f1a3dabf7957b55(level.var_1fcdd8ed8f961e97.var_fa33a1122ef89e, var_eaacfe3de66a5e56);
    self.var_c2d5815a88c24edd = isDefined(var_bcae998dd0203a2e);
  }

  encounter = self.script_string ?? self.script_scenescriptbundle;
  assert(isDefined(encounter), "<dev string:x1a8>" + encounter);
  return var_bcae998dd0203a2e;
}

function private function_f53b19b14215d776() {
  if(!isDefined(self.script_count)) {
    return;
  }

  var_52739af5a80011fa = ["2", "1"];

  for(i = 0; i < var_52739af5a80011fa.size; i++) {
    var_82a731556176587a = var_52739af5a80011fa[i];
    var_6141c41df6ce8f6d = function_bd716da69c68dd2e(var_82a731556176587a);
    storage_int = zm_quest::function_73720cdf21c3cfd7(#"zm_livingworld", var_6141c41df6ce8f6d);

    if(!isDefined(storage_int)) {
      continue;
    }

    index = utility::function_c73b75a176f26cf6(self.script_count);

    if(!isDefined(index)) {
      continue;
    }

    var_48f73d3122210fa4 = utility::function_e98a690ce7443031(storage_int, index);

    if(!var_48f73d3122210fa4) {
      continue;
    }

    return var_82a731556176587a;
  }
}

function private function_4cd7c660bedf807a(var_ded29784e23f88b9) {
  var_481e6ab3e163cedb = arraycombineunique([self], self.var_6f04221b8622b4d1["linkto"], self.var_6f04221b8622b4d1["linked"]);

  foreach(var_2c0d9f904fcea6b5 in var_481e6ab3e163cedb) {
    if(!(isDefined(var_2c0d9f904fcea6b5.script_count) && isDefined(var_ded29784e23f88b9))) {
      continue;
    }

    key = var_2c0d9f904fcea6b5 function_bd716da69c68dd2e(var_ded29784e23f88b9);
    index = utility::function_c73b75a176f26cf6(var_2c0d9f904fcea6b5.script_count);

    if(!(isDefined(key) && isDefined(index))) {
      continue;
    }

    storage_int = zm_quest::function_73720cdf21c3cfd7(#"zm_livingworld", key) ?? 0;
    storage_int = utility::function_5362640c80ccf9c5(storage_int, index);
    level zm_quest::function_4eefe6de31f5ddab(#"zm_livingworld", key, storage_int);
  }
}

function private function_3c898ee55a926e83(var_ded29784e23f88b9) {
  var_d16ca64e0b74f62a = arraycombineunique([self], self.var_6f04221b8622b4d1["linkto"], self.var_6f04221b8622b4d1["linked"]);

  foreach(var_2c0d9f904fcea6b5 in var_d16ca64e0b74f62a) {
    if(!(isDefined(var_2c0d9f904fcea6b5.script_count) && isDefined(var_ded29784e23f88b9))) {
      continue;
    }

    key = var_2c0d9f904fcea6b5 function_bd716da69c68dd2e(var_ded29784e23f88b9);
    index = utility::function_c73b75a176f26cf6(var_2c0d9f904fcea6b5.script_count);

    if(!(isDefined(key) && isDefined(index))) {
      continue;
    }

    storage_int = zm_quest::function_73720cdf21c3cfd7(#"zm_livingworld", key) ?? 0;
    storage_int = utility::function_911d2d3c6d773726(storage_int, index);
    level zm_quest::function_4eefe6de31f5ddab(#"zm_livingworld", key, storage_int);
  }
}

function private function_bd716da69c68dd2e(var_ded29784e23f88b9) {
  if(!isDefined(self.script_count)) {
    return;
  }

  var_78042192f6c685fd = utility::function_9ab002313e87d84c(self.script_count);
  var_a8d33a06f27f4ebb = string(var_78042192f6c685fd);
  return hashcat(#"zm_livingworld", var_ded29784e23f88b9, var_a8d33a06f27f4ebb);
}

function private function_9c08b38c56704764() {
  if(self.var_67c31f2a94afd9b1) {
    if(!isDefined(level.var_1fcdd8ed8f961e97.var_5ff8434ee6eb2e70[self.zone.script_zone_name])) {
      level.var_1fcdd8ed8f961e97.var_5ff8434ee6eb2e70[self.zone.script_zone_name] = 0;
    }

    level.var_1fcdd8ed8f961e97.var_5ff8434ee6eb2e70[self.zone.script_zone_name]++;
    level.var_1fcdd8ed8f961e97.var_659022666414929f[level.var_1fcdd8ed8f961e97.var_659022666414929f.size] = self;

    if(!isDefined(level.var_1fcdd8ed8f961e97.var_404d633ef6a0c46d)) {
      level.var_1fcdd8ed8f961e97.var_404d633ef6a0c46d = 0;
    }

    level.var_1fcdd8ed8f961e97.var_404d633ef6a0c46d[self.script_scenescriptbundle]++;
    return;
  }

  if(self.var_c2d5815a88c24edd) {
    if(!isDefined(level.var_1fcdd8ed8f961e97.var_98cc45f371fe5065[self.zone.script_zone_name])) {
      level.var_1fcdd8ed8f961e97.var_98cc45f371fe5065[self.zone.script_zone_name] = 0;
    }

    level.var_1fcdd8ed8f961e97.var_98cc45f371fe5065[self.zone.script_zone_name]++;
    level.var_1fcdd8ed8f961e97.var_8db4fdb9dfb56026[level.var_1fcdd8ed8f961e97.var_8db4fdb9dfb56026.size] = self;

    if(!isDefined(level.var_1fcdd8ed8f961e97.var_cfec75c2287ad6a4)) {
      level.var_1fcdd8ed8f961e97.var_cfec75c2287ad6a4 = 0;
    }

    level.var_1fcdd8ed8f961e97.var_cfec75c2287ad6a4[self.script_scenescriptbundle]++;
    return;
  }

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_55090b6244c73553[self.zone.script_zone_name])) {
    level.var_1fcdd8ed8f961e97.var_55090b6244c73553[self.zone.script_zone_name] = 0;
  }

  level.var_1fcdd8ed8f961e97.var_55090b6244c73553[self.zone.script_zone_name]++;
  level.var_1fcdd8ed8f961e97.var_2ad47e74edc3a9f4[level.var_1fcdd8ed8f961e97.var_2ad47e74edc3a9f4.size] = self;

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_c71cabaaa80ba3b2)) {
    level.var_1fcdd8ed8f961e97.var_c71cabaaa80ba3b2 = 0;
  }

  level.var_1fcdd8ed8f961e97.var_c71cabaaa80ba3b2[self.encounterstruct.stringid]++;
}

function function_1c202629fc51a01b() {
  self.isplaying = 0;
  self.var_47ea6ee6b1f5f5b7 = 0;
  self.var_94d1ab5da995e573 = 0;
  self.var_b409a727ea4063cc = 0;
  utility::ent_flag_clear("any_ent_scene_died");
  utility::ent_flag_clear("any_ent_scene_ended");
  utility::ent_flag_clear("block_trigger");
  level callback::callback("zm_living_world_encounter_spawned", self);
  logstring("Living World Info Scene:" + (self.encounterstruct.stringid ?? self.script_scenescriptbundle));

  iprintlnbold("<dev string:x1da>" + (self.encounterstruct.stringid ?? self.script_scenescriptbundle));

  logstring("Living World Info Location:" + self.origin + "iprintlnbold(" < dev string: x1f3 > " + self.origin + " < dev string: x20f > " + self.zone.script_zone_name);

    if(isDefined(level.var_1fcdd8ed8f961e97.itemspawnlist) && isDefined(self.script_noteworthy)) {
      function_bb20468909915a22();
    }

    if(isDefined(self.var_e470bfcb4e99da5f["living_world_swap_no_spawned"])) {
      var_cb2380b261be371c = self.var_e470bfcb4e99da5f["living_world_swap_no_spawned"];

      foreach(info_struct in var_cb2380b261be371c) {
        info_struct.var_2f54aeaff63fbdee = 1;

        if(!isDefined(info_struct.object)) {
          continue;
        }

        if(info_struct.object utility::function_de1f80d93273abf5()) {
          info_struct.object freescriptable();
          continue;
        }

        info_struct.object delete();
      }
    }

    if(isDefined(self.script_scenescriptbundle)) {
      callback::callback(self.script_scenescriptbundle + "_spawned");
      var_e32757d0c29da9ee = scene::function_837e044d37c5d180();
      self.shotnames = [];
      self.shotnames["action"] = [];
      self.shotnames["end"] = [];
      self.shotnames["attack"] = [];
      self.shotnames["return"] = [];
      self.shotnames["death"] = [];
      self.shotnames["looping_idle"] = [];
      self.shotnames["idle"] = [];
      self.shotnames["breakout"] = [];
      self.shotnames["directional"] = [];

      foreach(shot_name in var_e32757d0c29da9ee) {
        var_df04e7c5cab9792d = function_92e65fd6edbfac4e(shot_name);

        if(!isDefined(var_df04e7c5cab9792d)) {
          continue;
        }

        if(!isDefined(self.shotnames[var_df04e7c5cab9792d])) {
          self.shotnames[var_df04e7c5cab9792d] = [];
        }

        self.shotnames[var_df04e7c5cab9792d][self.shotnames[var_df04e7c5cab9792d].size] = shot_name;

        if(issubstr(shot_name, "breakout")) {
          if(!isDefined(self.shotnames["breakout"])) {
            self.shotnames["breakout"] = [];
          }

          self.shotnames["breakout"][self.shotnames["breakout"].size] = shot_name;
        }

        var_c6657815cc681e83 = issubstr(shot_name, "left") || issubstr(shot_name, "right") || issubstr(shot_name, "forward") || issubstr(shot_name, "behind");

        if(var_c6657815cc681e83) {
          if(!isDefined(self.shotnames["directional"])) {
            self.shotnames["directional"] = [];
          }

          self.shotnames["directional"][self.shotnames["directional"].size] = shot_name;
        }

        self.skip[var_df04e7c5cab9792d] = 0;
      }

      var_8d7b26791be96f1 = function_afddf62139dbeda();

      if(!isDefined(self.scene_root)) {
        if(self.var_58e6c0d1fd24de83.size == 1) {
          self.scene_root = self.var_58e6c0d1fd24de83[0];
        } else if(isDefined(self.var_e470bfcb4e99da5f["living_world_tag_align"])) {
          var_8316bae1b8340c08 = self.var_e470bfcb4e99da5f["living_world_tag_align"][0];
          self.scene_root = utility::spawn_model("tag_origin", var_8316bae1b8340c08.origin, var_8316bae1b8340c08.angles);
        } else {
          self.scene_root = self;
        }
      }

      self.scene_root.var_23c2913362468818 = self;
      self.scene_root.var_933bd2eba58b19dd = undefined;

      if(function_7c9493cb0c008bdb("looping_idle")) {
        self.scene_root.var_933bd2eba58b19dd = function_29337345ce38903e("looping_idle");
      } else if(function_7c9493cb0c008bdb("idle")) {
        self.scene_root.var_933bd2eba58b19dd = function_29337345ce38903e("idle");
      } else {
        self.scene_root.var_933bd2eba58b19dd = function_29337345ce38903e("action");
      }

      function_25a74db025a58ccb("_pre_play");

      if(isnavmeshloaded()) {
        self.scene_root scene::init(var_8d7b26791be96f1, self.scene_root.var_933bd2eba58b19dd, self.script_scenescriptbundle);
        self.scene_root callback::function_99edd620ee45cd95(getxhash(#"zm_livingworld"));
        self.scene_root function_aef9e0b80abf1246(1, "callback_death_anim", &function_81a561e9fdd18c94, self, #"zm_livingworld");
      }

      self.var_c0993ffe04a4ad27 = 0;
      self.var_3cd2eba2b7ff6812 = 0;
      self.scene_ents = [];
      self.scene_ents["actors"] = [];
      self.scene_ents["props"] = [];
      function_c3b7a0f5562679bc();

      foreach(var_61ea0c942e76233d in self.scene_ents) {
        foreach(ent in var_61ea0c942e76233d) {
          ent utility::ent_flag_clear("ent_scene_death_anim_playing");
        }
      }

      utility::ent_flag_clear("any_ent_scene_died");
      function_2035bfe862574dc();
      callback::callback(self.script_scenescriptbundle + "_idle");
      level callback::callback("zm_living_world_scene_idle", self);
    } else {
      callback::callback(self.encounterstruct.stringid + "_spawned");
      self.var_b9dc955e2a0cb75f = [];
      self.var_8cdfbe729ebfdd80 = [];
      sparams = spawnStruct();
      sparams.encounterstruct = self.encounterstruct;
      function_25a74db025a58ccb("_pre_play");
      function_d9800dd668183bf2();
      callback::callback(self.encounterstruct.stringid + "_idle");
      level callback::callback("zm_living_world_aicombat_idle", self);
    }

    thread function_692a554a03c5806a();
  }

  function private function_692a554a03c5806a() {
    level endon(#"game_ended");
    self endon(#"cancel_encounter");

    if(self.var_977ad303975b0292.var_aacbe22211b4a5db) {
      function_4cd7c660bedf807a("2");
    } else {
      function_3c898ee55a926e83("2");
    }

    function_c69e46798f3921ab();
    waittillframeend();

    if(isDefined(self.script_scenescriptbundle)) {
      var_36283ef90b288d6e = function_a7ba0b783fa73958();

      if(var_36283ef90b288d6e.size && !self.var_47ea6ee6b1f5f5b7) {
        callback::callback(self.script_scenescriptbundle + "_play");
        level callback::callback("zm_living_world_scene_play", self);
        function_168d64aabc6b69e8();
        callback::callback(self.script_scenescriptbundle + "_post_play");
        level callback::callback("zm_living_world_scene_post_play", self);
      }
    } else {
      callback::callback(self.encounterstruct.stringid + "_play");
      level callback::callback("zm_living_world_aicombat_play", self);
      function_2e154822ca458fa();
    }

    if(!self.var_9cba5668d77d088e.var_aacbe22211b4a5db && (self.var_9cba5668d77d088e.var_22a8df214305f621 || utility::ent_flag("all_ai_encounter_died"))) {
      function_4cd7c660bedf807a("1");
    } else {
      function_3c898ee55a926e83("1");
    }

    if(!self.var_47ea6ee6b1f5f5b7) {
      self notify(#"hash_30d11728ec87ccb");
    }
  }

  function function_afddf62139dbeda() {
    var_8d7b26791be96f1 = undefined;

    if(!isDefined(var_8d7b26791be96f1)) {
      var_8d7b26791be96f1 = [];
    }

    if(!isDefined(self.var_58e6c0d1fd24de83)) {
      self.var_58e6c0d1fd24de83 = [];
    }

    if(isDefined(self.target) || isDefined(self.target2)) {
      if(isDefined(self.target) && isDefined(self.target2)) {
        var_849bb26973408b4c = getscriptablearray(self.target, #targetname);
        var_322899394dc702a9 = getentitylessscriptablearray(self.target, #targetname);
        var_a1ac6e1fe5c9f434 = getscriptablearray(self.target2, #targetname);
        var_7ac5dbe1314a87d1 = getentitylessscriptablearray(self.target2, #targetname);
      } else if(isDefined(self.target)) {
        var_849bb26973408b4c = getscriptablearray(self.target, #targetname);
        var_322899394dc702a9 = getentitylessscriptablearray(self.target, #targetname);
      } else {
        var_a1ac6e1fe5c9f434 = getscriptablearray(self.target2, #targetname);
        var_7ac5dbe1314a87d1 = getentitylessscriptablearray(self.target2, #targetname);
      }

      var_add18175a5765096 = arraycombine(var_849bb26973408b4c, var_322899394dc702a9, var_a1ac6e1fe5c9f434, var_7ac5dbe1314a87d1);

      foreach(var_af6ad501c4923d18 in var_add18175a5765096) {
        if(!isDefined(var_af6ad501c4923d18.script_noteworthy) || arraycontains(var_8d7b26791be96f1, var_af6ad501c4923d18) || !isDefined(var_af6ad501c4923d18)) {
          continue;
        }

        var_1c8f055674ecbb46 = strtok(var_af6ad501c4923d18.script_noteworthy, ",");
        var_317d4963614f59d9 = var_1c8f055674ecbb46[0];
        objectname = var_1c8f055674ecbb46[1];

        if(!(isDefined(var_317d4963614f59d9) && isDefined(objectname)) || !isDefined(var_af6ad501c4923d18)) {
          continue;
        }

        if(var_317d4963614f59d9 != "living_world_vehicle" || !function_43698d627196312b(objectname) || !isDefined(var_af6ad501c4923d18)) {
          continue;
        }

        var_af6ad501c4923d18.animname = objectname;
        self.var_58e6c0d1fd24de83[self.var_58e6c0d1fd24de83.size] = var_af6ad501c4923d18;
      }
    }

    if(!self.encounterstruct.var_e4c1b229a4eca8d4 || !self.encounterstruct.objectoptions.size) {
      return var_8d7b26791be96f1;
    }

    foreach(option in self.encounterstruct.objectoptions) {
      if(!option.objects.size) {
        continue;
      }

      if(!function_43698d627196312b(option.objectname)) {
        continue;
      }

      objects = [];
      var_a0e639bd32587397 = [];

      foreach(objectoption in option.objects) {
        switch (option.objectoption) {
          case #"hash_739cd2e1fbaf389a":
            object = objectoption.model;
            break;
          case #"hash_fa7cd9f6bda5bc3f":
            object = objectoption.aitype;
            break;
          case #"hash_74de1937c8048866":
            object = objectoption.compositemodel;
            break;
          default:
            break;
        }

        if(!isDefined(object)) {
          assertmsg("<dev string:x21a>" + option.objectname + "<dev string:x23c>");
          continue;
        }

        objects[objects.size] = object;
        var_a0e639bd32587397[var_a0e639bd32587397.size] = objectoption.objectweight;
      }

      if(!objects.size) {
        continue;
      }

      var_b1a71145262b0f1d = utility::random_weighted(objects, var_a0e639bd32587397);

      if(option.objectoption == "MODEL" || option.objectoption == "COMPOSITE_MODEL") {
        scene_object = utility::spawn_model(var_b1a71145262b0f1d, self.origin, self.angles);
      } else if(option.objectoption == "AI") {
        scriptbundle = getaitypescriptbundle(var_b1a71145262b0f1d);
        team = isDefined(scriptbundle.type) && scriptbundle.type != "zombie" ? scriptbundle.team : "team_two_hundred";
        scene_object = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_b1a71145262b0f1d, self.origin, self.angles, team);
      } else {
        continue;
      }

      if(!scene_object) {
        continue;
      }

      scene_object.animname = option.objectname;
      var_8d7b26791be96f1[var_8d7b26791be96f1.size] = scene_object;
    }

    return var_8d7b26791be96f1;
  }

  function function_43698d627196312b(objectname) {
    if(!isDefined(objectname)) {
      assertmsg(objectname + "<dev string:x243>");
      return false;
    }

    if(!scene::function_91d4fb6d5b238f7c(self.script_scenescriptbundle, objectname)) {
      assertmsg(objectname + "<dev string:x254>" + self.script_scenescriptbundle);
      return false;
    }

    return true;
  }

  function function_c3b7a0f5562679bc() {
    var_79b4bbd3d96b7b4f = arraycombine(self.scene_ents["actors"], self.scene_ents["props"]);
    var_62c51d945678f0d3 = self.scene_root scene::get_entities();
    var_62c51d945678f0d3 = arraycombine(self.var_58e6c0d1fd24de83, var_62c51d945678f0d3);
    scene_ents = arraycombineunique(var_62c51d945678f0d3, var_79b4bbd3d96b7b4f);
    self.scene_ents["actors"] = [];
    self.scene_ents["props"] = [];

    foreach(ent in scene_ents) {
      if(!isDefined(ent)) {
        continue;
      }

      if(!isai(ent)) {
        self.scene_ents["props"] = arraycombineunique(self.scene_ents["props"], [ent]);
        continue;
      }

      if(!isalive(ent)) {
        continue;
      }

      self.scene_ents["actors"] = arraycombineunique(self.scene_ents["actors"], [ent]);

      if(!arraycontains(level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0, ent)) {
        level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0[level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0.size] = ent;
      }
    }
  }

  function private function_bb20468909915a22() {
    var_8c0e28a3e48d9834 = utility::getStructArray("zm_living_world_bait", "targetname");
    var_8c0e28a3e48d9834 = function_5713d46873b29625(var_8c0e28a3e48d9834);

    foreach(var_8bc1bf34a293cd72 in var_8c0e28a3e48d9834) {
      if(self.script_noteworthy == var_8bc1bf34a293cd72.script_noteworthy && !var_8bc1bf34a293cd72.var_243ca41699751598) {
        spawnoptions = common_item::function_65c7b093a7001815(var_8bc1bf34a293cd72.origin, var_8bc1bf34a293cd72.angles);
        self.Bait = common_item::function_38cde6a6acb68ea6(level.var_1fcdd8ed8f961e97.itemspawnlist, 1, spawnoptions);
        var_8bc1bf34a293cd72.var_243ca41699751598 = 1;
        level callback::add("on_round_start", &function_4dd1fa6ab0fc3543, self);
      }
    }
  }

  function private function_92e65fd6edbfac4e(shot_name) {
    if(issubstr(shot_name, "action")) {
      var_841f563fe6b2a263 = "action";
    } else if(issubstr(shot_name, "end")) {
      var_841f563fe6b2a263 = "end";
    } else if(issubstr(shot_name, "attack")) {
      var_841f563fe6b2a263 = "attack";
    } else if(issubstr(shot_name, "return")) {
      var_841f563fe6b2a263 = "return";
    } else if(issubstr(shot_name, "death")) {
      var_841f563fe6b2a263 = "death";
    } else if(issubstr(shot_name, "idle")) {
      if(issubstr(shot_name, "looping_idle")) {
        var_841f563fe6b2a263 = "looping_idle";
      } else {
        var_841f563fe6b2a263 = "idle";
      }
    }

    return var_841f563fe6b2a263;
  }

  function function_acae5c56639b6d5() {
    return self.type == "zombie";
  }

  function function_aef9e0b80abf1246(var_e4d8e5c71c7d61a2, event, func, var_82a9e1b3da572654, template_name) {
    if(isDefined(template_name)) {
      template_name = getxhash(template_name);
      var_ab82fa2378557d27 = callback::get_template(template_name);
    } else {
      var_ab82fa2378557d27 = self;
    }

    var_ab82fa2378557d27 callback::remove(event, func, var_82a9e1b3da572654);

    if(var_e4d8e5c71c7d61a2) {
      var_ab82fa2378557d27 callback::add(event, func, var_82a9e1b3da572654);
    }
  }

  function function_1d0b3d1864dce638(var_23c2913362468818) {
    if(self.var_f2bc035a31b7e81b != var_23c2913362468818) {
      return false;
    }

    return true;
  }

  function private on_round_start(sparams) {
    round_number = zm_round_logic::function_c00961f92fc28240();
    var_f6aa8f8da9bb7913 = arraycombine(level.var_1fcdd8ed8f961e97.var_659022666414929f, level.var_1fcdd8ed8f961e97.var_8db4fdb9dfb56026, level.var_1fcdd8ed8f961e97.var_2ad47e74edc3a9f4);

    foreach(var_23c2913362468818 in var_f6aa8f8da9bb7913) {
      if(!isDefined(var_23c2913362468818)) {
        continue;
      }

      if(!isDefined(var_23c2913362468818.var_b409a727ea4063cc)) {
        continue;
      }

      var_23c2913362468818.var_b409a727ea4063cc++;
      var_72f61e6858e1a01b = var_23c2913362468818.script_int ?? var_23c2913362468818.encounterstruct.var_9d3a969000aa4fac;
      var_8049f428d4b7d06e = function_548a067eccee7343();

      foreach(ent in var_8049f428d4b7d06e) {
        if(!isalive(ent) || !ent function_acae5c56639b6d5() || ent.health == ent.maxhealth) {
          continue;
        }

        if(ent.health != 0 && ent.maxhealth != 0) {
          var_4be989ee63587297 = ent.health / ent.maxhealth;
          ent zombie_utils::function_b9f07a39b299f9d6(round_number);
          ent.health = int(ceil(ent.health * var_4be989ee63587297));
        }
      }

      if(var_23c2913362468818.var_4321bdc43deb678f) {
        continue;
      }

      if(var_23c2913362468818.isplaying) {
        if(var_23c2913362468818.var_c2d5815a88c24edd) {
          continue;
        }

        if(var_23c2913362468818.encounterstruct.var_218c76bb91c75016 == 999) {
          continue;
        }

        if(var_23c2913362468818.encounterstruct.var_218c76bb91c75016 > var_23c2913362468818.var_b409a727ea4063cc) {
          continue;
        }
      } else if(round_number <= var_72f61e6858e1a01b || var_72f61e6858e1a01b == 0) {
        continue;
      }

      var_16b41a38be971eb5 = !var_23c2913362468818.var_4e0eb39dc8466ea7;

      foreach(ent in var_8049f428d4b7d06e) {
        if(!isalive(ent)) {
          continue;
        }

        var_23c2913362468818 thread function_a511b27ad5aa19e7(ent, var_16b41a38be971eb5);
      }

      var_23c2913362468818.var_4321bdc43deb678f = 1;
    }
  }

  function private function_a511b27ad5aa19e7(ent, var_16b41a38be971eb5) {
    level endon(#"game_ended");
    self endon(#"cancel_encounter");
    ent endon(#"death");
    zm_utility::function_157b74f7b9e1ef04(ent.origin);

    if(ent function_acae5c56639b6d5()) {
      function_7668bbd3077aa119(ent, undefined, var_16b41a38be971eb5);
      return;
    }

    function_7668bbd3077aa119(ent);
  }

  function private function_b488eb0feb03048c(sparams, var_d8114b74d05d7be0) {
    var_f6aa8f8da9bb7913 = arraycombine(level.var_1fcdd8ed8f961e97.var_659022666414929f, level.var_1fcdd8ed8f961e97.var_8db4fdb9dfb56026, level.var_1fcdd8ed8f961e97.var_2ad47e74edc3a9f4);

    foreach(var_23c2913362468818 in var_f6aa8f8da9bb7913) {
      if(!(isDefined(var_23c2913362468818) && isDefined(level.var_a009ab14ee0d3223))) {
        continue;
      }

      if(!isDefined(var_23c2913362468818.var_b409a727ea4063cc)) {
        continue;
      }

      if(var_23c2913362468818.var_4e0eb39dc8466ea7) {
        var_8049f428d4b7d06e = var_23c2913362468818.var_b9dc955e2a0cb75f;
      } else {
        var_8049f428d4b7d06e = var_23c2913362468818.scene_ents["actors"];
      }

      var_f7f4c360a2d395c1 = var_23c2913362468818.var_c0993ffe04a4ad27 || var_23c2913362468818.var_c2d5815a88c24edd || var_23c2913362468818.var_4e0eb39dc8466ea7;
      var_5aab60dd90d7398c = isDefined(var_23c2913362468818.var_9cba5668d77d088e.var_b93ffef3fae6de08) ? !var_23c2913362468818.var_9cba5668d77d088e.var_b93ffef3fae6de08 : !var_f7f4c360a2d395c1;

      foreach(ent in var_8049f428d4b7d06e) {
        if(!isalive(ent) || !ent function_acae5c56639b6d5()) {
          continue;
        }

        if(!var_5aab60dd90d7398c && var_23c2913362468818.isplaying) {
          if(var_d8114b74d05d7be0) {
            level.var_a009ab14ee0d3223.var_939db9ccafac43a7[level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size] = ent;
          } else {
            level.var_a009ab14ee0d3223.var_939db9ccafac43a7 = arrayremove(level.var_a009ab14ee0d3223.var_939db9ccafac43a7, ent);
          }

          continue;
        }

        if(var_5aab60dd90d7398c && !var_23c2913362468818.isplaying) {
          if(var_d8114b74d05d7be0) {
            var_23c2913362468818 utility::ent_flag_set("block_trigger");
            continue;
          }

          var_23c2913362468818 utility::ent_flag_clear("block_trigger");
        }
      }
    }
  }

  function private function_7668bbd3077aa119(ent, source_pos, var_16b41a38be971eb5 = 0, var_c2ae5d39e05237dc = 0) {
    if(!isalive(ent) || isalive(ent) && ent.var_fd5c989cd241b6c4 && !var_c2ae5d39e05237dc) {
      return;
    }

    ent.var_b5c8ab3210a8543 = 1;

    if(!var_16b41a38be971eb5) {
      ent val::function_fe5fe7cd67808fa1(1);
      ent setCanDamage(1);
    } else {
      ent val::set("living_world", "allow_dismember", 0);
    }

    if(!isDefined(source_pos)) {
      source_pos = ent.origin;
    }

    ent dodamage(ent.health, source_pos);
  }

  function private function_9bce79bcd64fcfb4(human) {
    level endon(#"game_ended");
    self endon(#"cancel_encounter");
    human endon(#"death");

    if(!isalive(human) || human.var_fd5c989cd241b6c4) {
      return;
    }

    if(self.var_4321bdc43deb678f && human.var_4321bdc43deb678f) {
      return;
    }

    human.var_4321bdc43deb678f = 1;
    self.var_4321bdc43deb678f = 1;
    human val::set("living_world", "death", 0);
    human val::set("living_world", "damage", 0);
    human val::set("living_world", "damageshield", 1);
    human val::set("living_world", "show_healthbar", 0);
    var_cd6d759b2c772946 = utility::function_dc226e1c2f06ea0b(hashcat(%"scenescriptbundle:", "t10_cin_zm_living_world_teleport_soldier"));
    human.animname = var_cd6d759b2c772946.objects[0].variant_object.name;
    scene_root = spawnStruct();
    scene_root.origin = human.origin;
    scene_root.angles = human.angles;
    shot_name = "action" + randomintrange(1, 4);
    scene_root thread scene::play(human, shot_name, "t10_cin_zm_living_world_teleport_soldier");
    thread namespace_592326a704e90ee3::function_fff44f2c6fb01ef3(human);
    human function_3e307dbfd237ea2f();
    playFX(level._effect["vfx_t10_levels_zm_quartz_human_teleport_out"], human.origin);
    playsoundatpos(human.origin, "evt_zm_living_world_human_teleport_out");
    var_d457fb6c4fe1838b = scene_root scene::function_b3c7b792a7a154fa(shot_name);
    wait var_d457fb6c4fe1838b - 0.5;
    human val::reset("living_world", "death");
    human val::reset("living_world", "damage");
    human val::reset("living_world", "damageshield");
    human.nocorpse = 1;
    human dialogue::stop_dialogue();
    waitframe();
    level function_7668bbd3077aa119(human);
  }

  function private function_140a69275d80d3c9(dmg_struct) {
    if(self.var_4321bdc43deb678f && !self.var_b5c8ab3210a8543) {
      return 0;
    }

    return dmg_struct.idamage;
  }

  function private function_4dd1fa6ab0fc3543(sparams, var_23c2913362468818) {
    if(!isDefined(var_23c2913362468818.Bait)) {
      level function_aef9e0b80abf1246(0, "on_round_start", &function_4dd1fa6ab0fc3543, var_23c2913362468818);
      return;
    }

    var_afe27ca34458140e = function_46f9072493651dc9(var_23c2913362468818.scene_ents["actors"]);

    if(var_afe27ca34458140e.size && !var_23c2913362468818.isplaying) {
      return;
    }

    level.var_6781718da4f78d1c waittill(#"hash_ebf555762278f138");
    level function_aef9e0b80abf1246(0, "on_round_start", &function_4dd1fa6ab0fc3543, var_23c2913362468818);

    if(!isDefined(var_23c2913362468818.Bait)) {
      return;
    }

    if(!isarray(var_23c2913362468818.Bait)) {
      var_23c2913362468818.Bait = [var_23c2913362468818.Bait];
    }

    foreach(Bait in var_23c2913362468818.Bait) {
      Bait thread common_item::function_869d7676e359a627(Bait);
    }
  }

  function private function_5acaf1d18c245a8f(var_23c2913362468818) {
    foreach(prop in var_23c2913362468818.scene_ents["props"]) {
      if(!isDefined(prop)) {
        continue;
      }

      throttle::throttle_wait_in_queue(level.var_c6b29c2e9d1e7ce5, prop);

      if(isDefined(prop) && !arraycontains(var_23c2913362468818.var_58e6c0d1fd24de83, prop)) {
        prop delete();
      }
    }
  }

  function private function_d9800dd668183bf2() {
    if(!isDefined(self.var_e470bfcb4e99da5f["living_world_spawner"])) {
      assertmsg("<dev string:x10f>" + self.script_string + "<dev string:x128>");
      return;
    }

    spawners = self.var_e470bfcb4e99da5f["living_world_spawner"];

    foreach(spawner in spawners) {
      if(isDefined(spawner.script_noteworthy)) {
        var_5544bd57802f6974 = spawner.script_noteworthy;
      } else if(self.var_b9dc955e2a0cb75f.size < 1) {
        var_5544bd57802f6974 = "zombie_base";
      } else if(self.var_8cdfbe729ebfdd80.size < 1) {
        var_5544bd57802f6974 = "soldier";
      } else {
        var_5544bd57802f6974 = utility::percent_chance(50) ? "soldier" : "zombie_base";
      }

      if(var_5544bd57802f6974 == "soldier") {
        aitype = function_b3988325430ce242(var_5544bd57802f6974);

        if(!isDefined(aitype)) {
          aitype = subclass_to_aitype_map::function_427ae77ce1056e01(var_5544bd57802f6974, ["stam_use_short_soldier"]);
        }

        team = "team_hundred_ninety_nine";
      } else {
        aitype = function_b3988325430ce242(var_5544bd57802f6974);
        team = "team_two_hundred";
      }

      var_7e9846d2a2ecae9e = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, spawner.origin, spawner.angles, team);

      if(!isDefined(var_7e9846d2a2ecae9e)) {
        continue;
      }

      if(var_7e9846d2a2ecae9e function_acae5c56639b6d5()) {
        self.var_b9dc955e2a0cb75f[self.var_b9dc955e2a0cb75f.size] = var_7e9846d2a2ecae9e;
        var_7e9846d2a2ecae9e.attractor = var_7e9846d2a2ecae9e zombie_attractor_manager::function_7eb1aaa8bc7cc15(spawner, 1, undefined, 0, undefined, &function_be01a8df0c488bb5);
      } else {
        self.var_8cdfbe729ebfdd80[self.var_8cdfbe729ebfdd80.size] = var_7e9846d2a2ecae9e;
        var_7e9846d2a2ecae9e ai_behavior::function_4a3c03bb49dd5d76(var_7e9846d2a2ecae9e.origin, 1, 1);
      }

      function_3e06225ab3320460(var_7e9846d2a2ecae9e, 1);
      var_7e9846d2a2ecae9e.living_world_spawner = spawner;
      var_7e9846d2a2ecae9e val::set("living_world", "death", 0);
      level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0[level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0.size] = var_7e9846d2a2ecae9e;
    }

    self.state = "idle";
    thread function_d7e6facba03842e4();
    function_25a74db025a58ccb();
  }

  function function_be01a8df0c488bb5(attractor, zombie) {
    if(zombie utility::function_9f2c41c1dcc8c94("brainrot", "brainrot_on") || zombie.var_f2bc035a31b7e81b.isplaying) {
      return false;
    }

    if(!isalive(zombie) || !isDefined(attractor)) {
      return false;
    }

    return true;
  }

  function function_3166c4778fc2ccd4(ent) {
    self notify(#"hash_919c3a450a953262");
    self endon(#"hash_919c3a450a953262");
    self endon(#"death");
    ent endon(#"death");
    self endon(#"cancel_encounter");

    if(self.var_47ea6ee6b1f5f5b7) {
      return;
    }

    if(isDefined(self.var_e470bfcb4e99da5f["living_world_bounds"])) {
      var_55beed97b9b8e8e7 = self.var_e470bfcb4e99da5f["living_world_bounds"][0];
    }

    var_f3a3eae9ab73b625 = isDefined(var_55beed97b9b8e8e7) ? var_55beed97b9b8e8e7.radius : 500;
    var_3b09e7d7a3983a29 = isDefined(var_55beed97b9b8e8e7) ? var_55beed97b9b8e8e7.origin : ent.living_world_spawner.origin;
    originalpos = ent.origin;
    var_5f58682c05ea50b2 = self.var_9cba5668d77d088e.var_1c10b8fee43e668 ?? 50;
    ai_behavior::function_95ada18faf94770a(ent, var_3b09e7d7a3983a29, var_f3a3eae9ab73b625, var_5f58682c05ea50b2);

    while(isalive(ent) && isagent(ent) && !ent.var_fd5c989cd241b6c4) {
      var_4b4ad1164fe485fb = 1;

      if(self.var_9cba5668d77d088e.var_c091d20360c631b2) {
        if(isPlayer(ent.enemy)) {
          var_599e26f4554b0d5 = ent.enemy zone_manager::get_current_zone();

          if(var_599e26f4554b0d5 === self.zone) {
            var_4b4ad1164fe485fb = ent cansee(ent.enemy);
            radiusvariance = 50;
            var_d9f66bd7ed48ffe1 = ent.enemy.origin;
          }
        }
      }

      if(var_4b4ad1164fe485fb) {
        if(isDefined(ent.var_43d29453d7dc425e) && isDefined(ent.var_cbf572a330b6e481)) {
          var_9a0122688441f2fa = utility::function_6f5d2e1f1ff70482(gettime() - ent.var_43d29453d7dc425e);

          if(var_9a0122688441f2fa < ent.var_cbf572a330b6e481) {
            waitframe();
            continue;
          }
        }

        radiusvariance = var_5f58682c05ea50b2;
        var_d9f66bd7ed48ffe1 = ent.origin;
      }

      random_x = randomfloatrange(radiusvariance * -1, radiusvariance);
      random_y = randomfloatrange(radiusvariance * -1, radiusvariance);
      var_d9f66bd7ed48ffe1 = (var_d9f66bd7ed48ffe1[0] + random_x, var_d9f66bd7ed48ffe1[1] + random_y, var_d9f66bd7ed48ffe1[2]);
      goalpos = ent getclosestreachablepointonnavmesh(var_d9f66bd7ed48ffe1, 0);
      var_1783b8d189c72907 = zone_manager::function_90e5c3e2272b0130(goalpos);

      if(isDefined(goalpos)) {
        height_difference = ent.origin[2] - goalpos[2];

        if(var_1783b8d189c72907 === self.zone && height_difference < 100 || height_difference < -100) {
          function_5279363c8ac94d04(ent, goalpos);
          waitframe();
          continue;
        }
      }

      function_5279363c8ac94d04(ent, originalpos);
    }
  }

  function private function_5279363c8ac94d04(ent, goalpos) {
    ent ai_behavior::_setgoalpos(goalpos, 8);
    ent thread ai_behavior::function_7d1c597e7c5c5b7b(ent);
    ent utility::waittill_any("goal", "refreshGoalPos");
    ent.var_43d29453d7dc425e = gettime();
    ent.var_cbf572a330b6e481 = randomfloatrange(7, 10);
  }

  function private function_2e154822ca458fa() {
    level endon(#"game_ended");
    self endon(#"cancel_encounter");

    if(!self.var_47ea6ee6b1f5f5b7) {
      self.isplaying = 1;

      foreach(enemyspawned in self.var_b9dc955e2a0cb75f) {
        if(!isalive(enemyspawned)) {
          continue;
        }

        if(isDefined(enemyspawned.attractor)) {
          zombie_attractor_manager::remove_attractor(enemyspawned.attractor);
        }

        var_8cdfbe729ebfdd80 = function_46f9072493651dc9(self.var_8cdfbe729ebfdd80);

        if(var_8cdfbe729ebfdd80.size < 1) {
          continue;
        }

        enemyspawned.favoriteenemy = utility::array_random(var_8cdfbe729ebfdd80);
        function_3e06225ab3320460(enemyspawned, 0);
        thread function_8ad951a9ce2ac4e5(enemyspawned);
        enemyspawned val::reset("living_world", "death");
      }

      foreach(enemyspawned in self.var_8cdfbe729ebfdd80) {
        if(!isalive(enemyspawned)) {
          continue;
        }

        var_b9dc955e2a0cb75f = function_46f9072493651dc9(self.var_b9dc955e2a0cb75f);

        if(var_b9dc955e2a0cb75f.size < 1) {
          continue;
        }

        enemyspawned.favoriteenemy = utility::array_random(var_b9dc955e2a0cb75f);
        enemyspawned aieventlistenerevent("combat", enemyspawned.favoriteenemy, enemyspawned.favoriteenemy.origin);
        enemyspawned.favoriteenemy = enemyspawned.favoriteenemy;
        enemyspawned getenemyinfo(enemyspawned.favoriteenemy);
        function_3e06225ab3320460(enemyspawned, 0);
        thread function_8ad951a9ce2ac4e5(enemyspawned);
        enemyspawned val::reset("living_world", "death");
      }

      self.state = "action";
    }
  }

  function private function_c69e46798f3921ab() {
    level endon(#"game_ended");
    self endon(#"death");
    self endon(#"cancel_encounter");
    self endon(#"hash_75df6a939e8d6845");
    self endon(#"hash_bfade9077f240b69");
    level utility::flag_wait("loading_screen_over");
    self.var_47ea6ee6b1f5f5b7 = 0;
    self.wait_array = [];

    if(isDefined(self.script_flag_wait)) {
      self.wait_array[self.wait_array.size] = "flag_wait";
      utility::ent_flag_clear("flag_wait");
      childthread function_c5f071873f50c7b0();
    }

    if(isDefined(self.var_e470bfcb4e99da5f["living_world_transition_check"])) {
      var_5ac0ba61d4941fc0 = self.var_e470bfcb4e99da5f["living_world_transition_check"][0];
      var_4b7c2ef354cb96fd = var_5ac0ba61d4941fc0.target;

      if(isDefined(var_4b7c2ef354cb96fd)) {
        var_7e0ffb33f6127004 = getEntArray(var_4b7c2ef354cb96fd, #targetname);
        var_3e319173f7071f57 = getnoentvolumearray(var_4b7c2ef354cb96fd, #targetname);
        var_56d0bd7291dd5c02 = utility::getStructArray(var_4b7c2ef354cb96fd, "targetname");
      }

      var_642518994e7f310d = arraycombine(var_7e0ffb33f6127004, var_3e319173f7071f57, var_56d0bd7291dd5c02);

      for(i = 0; i < var_642518994e7f310d.size; i++) {
        var_af6ad501c4923d18 = var_642518994e7f310d[i];

        if(!isDefined(var_af6ad501c4923d18)) {
          continue;
        }

        var_af6ad501c4923d18.var_d17a0a89a96dbdb8 = arraycontains(var_3e319173f7071f57, var_af6ad501c4923d18);
        var_fb97f8d3e0eca5e2 = var_af6ad501c4923d18.var_d17a0a89a96dbdb8 ? var_af6ad501c4923d18.struct.script_string : var_af6ad501c4923d18.script_string;

        if(var_fb97f8d3e0eca5e2 === "living_world_doorbuy") {
          self.wait_array[self.wait_array.size] = "STR_ENT_DOOR_WAIT" + i;
          utility::ent_flag_clear("STR_ENT_DOOR_WAIT" + i);
          childthread function_c9262418b3035cc6(var_af6ad501c4923d18, i);
          continue;
        }

        if(var_fb97f8d3e0eca5e2 === "living_world_trigger") {
          if(!var_af6ad501c4923d18.var_d17a0a89a96dbdb8) {
            var_af6ad501c4923d18 triggerenable();

            botdebugdrawtrigger(1, var_af6ad501c4923d18, (0, 0, 0), 0);
          }

          self.wait_array[self.wait_array.size] = "trigger_wait" + i;
          utility::ent_flag_clear("trigger_wait" + i);
          childthread function_d3020734c09eeb9a(var_af6ad501c4923d18, i);
        }
      }

      if(isDefined(var_5ac0ba61d4941fc0.radius)) {
        range_struct = var_5ac0ba61d4941fc0;
      }
    }

    if(isDefined(self.radius) || isDefined(var_5ac0ba61d4941fc0.radius)) {
      self.wait_array[self.wait_array.size] = "range_wait";
      utility::ent_flag_clear("range_wait");
      range_struct = self.radius > 0 ? self : range_struct;
      childthread function_b71e388771ea275(range_struct);
    }

    a_ents = function_548a067eccee7343();

    foreach(ent in a_ents) {
      if(!isalive(ent)) {
        continue;
      }

      template_name = self.script_scenescriptbundle ?? self.encounterstruct.stringid;
      ent function_aef9e0b80abf1246(1, "on_agent_ai_damaged", &function_c972dc55e65eb465, self, template_name);
    }

    if(isDefined(self.var_216f72eb6fa4980d)) {
      self[[self.var_216f72eb6fa4980d]]();
    }

    var_2aa1decfdeebe905 = self.var_990a994e4c7389a ? utility::percent_chance(self.var_990a994e4c7389a) : 0;
    var_2908974373e32d31 = self.var_727a0748d208ad92 ? randomintrange(1, 2) : 0;
    var_11e2da0b973b3967 = 0;

    while(true) {
      if(self.script_parameters == "or") {
        utility::function_bcfbbdb86d349f29(self.wait_array);
      } else {
        utility::function_c8aa9ca39ac53bd0(self.wait_array);
      }

      if(utility::ent_flag("block_trigger")) {
        waitframe();
        continue;
      }

      var_dd2364a6f64c0338 = self.var_727a0748d208ad92 ? utility::percent_chance(self.var_727a0748d208ad92) : 0;

      if(var_dd2364a6f64c0338 && isPlayer(self.triggeredent) && var_11e2da0b973b3967 < var_2908974373e32d31) {
        var_11e2da0b973b3967++;
        wait 2;
        continue;
      }

      if(var_2aa1decfdeebe905 && !function_c6ba028bb9abe15b()) {
        waitframe();
        continue;
      }

      break;
    }
  }

  function private function_c6ba028bb9abe15b() {
    if(!isPlayer(self.triggeredent)) {
      return true;
    }

    var_53f7dbeeb1242974 = 0;
    var_13f66f16b11ea0ea = getaiarrayinradius(self.triggeredent.origin, 350);

    foreach(ai in var_13f66f16b11ea0ea) {
      if(ai.team != zm_utility::function_bd2c15d9f0354e97() || ai utility::function_9f2c41c1dcc8c94("brainrot", "brainrot_on")) {
        continue;
      }

      if(ai namespace_b76ff2659823e89d::is_crawling() || !zm_utility::function_b93288512cab9b8c(ai)) {
        continue;
      }

      var_53f7dbeeb1242974++;

      if(var_53f7dbeeb1242974 > 2) {
        return false;
      }
    }

    return true;
  }

  function private function_c5f071873f50c7b0() {
    if(isDefined(self.script_flag_wait)) {
      self.var_c898aefa8ae0a6d1 = strtok(self.script_flag_wait, ",");

      if(arraycontains(self.var_c898aefa8ae0a6d1, "wait_all")) {
        self.var_c898aefa8ae0a6d1 = arrayremove(self.var_c898aefa8ae0a6d1, "wait_all");
        level utility::flag_wait_all_array(self.var_c898aefa8ae0a6d1);
      } else {
        level utility::flag_wait_any_array(self.var_c898aefa8ae0a6d1);
      }
    }

    utility::ent_flag_set("flag_wait");
  }

  function private function_d3020734c09eeb9a(trigger, var_f1bd5026449780af) {
    if(isDefined(trigger.script_flag_wait)) {
      level utility::flag_wait(trigger.script_flag_wait);
    } else if(trigger.var_d17a0a89a96dbdb8 && isDefined(trigger.struct.script_flag_wait)) {
      level utility::flag_wait(trigger.struct.script_flag_wait);
    }

    for(var_ba2e88aca366569b = 1; !self.isplaying; var_ba2e88aca366569b = 1) {
      if(var_ba2e88aca366569b) {
        utility::ent_flag_clear("trigger_wait" + var_f1bd5026449780af);
        self.triggeredent = undefined;

        if(isDefined(trigger.script_flag_set)) {
          level utility::flag_clear(trigger.script_flag_set);
        } else if(trigger.var_d17a0a89a96dbdb8 && isDefined(trigger.struct.script_flag_set)) {
          level utility::flag_clear(trigger.struct.script_flag_set);
        }

        trigger waittill(#"trigger", triggeredent);
      }

      if(!isPlayer(triggeredent) && !isPlayer(triggeredent.driver)) {
        var_ba2e88aca366569b = 1;
        waitframe();
        continue;
      }

      function_a292e0669dfbdbd0(triggeredent.origin);
      utility::ent_flag_set("trigger_wait" + var_f1bd5026449780af);
      self.triggeredent = triggeredent;

      if(isDefined(trigger.script_flag_set)) {
        level utility::flag_set(trigger.script_flag_set);
      } else if(trigger.var_d17a0a89a96dbdb8 && isDefined(trigger.struct.script_flag_set)) {
        level utility::flag_set(trigger.struct.script_flag_set);
      }

      results = trigger utility::function_61754ffd8e0a4959(2, "trigger");

      if(results["message"] == "trigger") {
        var_ba2e88aca366569b = 0;
        triggeredent = results[0];
        self.triggeredent = triggeredent;
        continue;
      }

      if(results["message"] == "timeout" && !self.isplaying) {}
    }
  }

  function private function_c9262418b3035cc6(door, var_b33a2a8797504559) {
    while(true) {
      level waittill(#"door_opened", result);

      if(result.targetname == door.targetname) {
        self.triggeredent = result.s_doorbuy.var_3afec3dad4f5df6;
        break;
      }
    }

    utility::ent_flag_set("door_wait" + var_b33a2a8797504559);
  }

  function private function_b71e388771ea275(ent) {
    var_3b105ab9d36dd44d = ent.radius;
    assert(isDefined(var_3b105ab9d36dd44d), "<dev string:x268>");
    var_8a129ef1e3c8fc67 = isDefined(self.script_targetoffset_z) ? ent.origin + (0, 0, int(self.script_targetoffset_z)) : ent.origin;
    trigger_height = isDefined(self.height) ? int(self.height) : var_3b105ab9d36dd44d;

    if(!isDefined(self.trigger)) {
      self.trigger = spawn("noent_volume_trigger_radius", var_8a129ef1e3c8fc67, 0, var_3b105ab9d36dd44d, trigger_height);
    }

    for(var_ba2e88aca366569b = 1; !self.isplaying; var_ba2e88aca366569b = 1) {
      if(var_ba2e88aca366569b) {
        utility::ent_flag_clear("range_wait");
        self.triggeredent = undefined;
        self.trigger waittill(#"trigger", triggeredent);
      }

      if(!isPlayer(triggeredent) && !isPlayer(triggeredent.driver)) {
        var_ba2e88aca366569b = 1;
        waitframe();
        continue;
      }

      function_a292e0669dfbdbd0(triggeredent.origin);
      self.triggeredent = triggeredent;
      utility::ent_flag_set("range_wait");
      results = self.trigger utility::function_61754ffd8e0a4959(2, "trigger");

      if(results["message"] == "trigger") {
        var_ba2e88aca366569b = 0;
        triggeredent = results[0];
        self.triggeredent = triggeredent;
        waitframe();
        continue;
      }

      if(results["message"] == "timeout" && !self.isplaying) {}
    }
  }

  function function_c972dc55e65eb465(sparams, var_23c2913362468818) {
    if(!function_1d0b3d1864dce638(var_23c2913362468818)) {
      return;
    }

    if(!isPlayer(sparams.eattacker) || isDefined(sparams.eattacker.driver) && !isPlayer(sparams.eattacker.driver)) {
      return;
    }

    function_99602bdbb9406b23(var_23c2913362468818);

    if(var_23c2913362468818.isplaying || utility::ent_flag("ent_scene_death_anim_playing")) {
      return;
    }

    if(var_23c2913362468818 utility::ent_flag("block_trigger") || !var_23c2913362468818.zone.is_enabled) {
      if(isPlayer(sparams.eattacker)) {
        events::function_92b70ecfc2f8e086(self, sparams.eattacker, sparams.einflictor, sparams.smeansofdeath, sparams.objweapon, sparams.vpoint, undefined, self.kiastring);
        namespace_d50fa30cd4ed0709::function_fd3a7fe5f596880d(sparams.eattacker, sparams.einflictor, sparams.objweapon, sparams.smeansofdeath);

        if(isai(self)) {
          events::function_d05be27bd12c0d11(sparams);
          val::set("living_world", "allow_give_point", 0);
        }
      }

      function_7668bbd3077aa119(self, undefined, 1);
      return;
    }

    if(isDefined(sparams.eattacker) && isDefined(sparams.eattacker.origin)) {
      var_23c2913362468818 function_a292e0669dfbdbd0(sparams.eattacker.origin);
    }

    function_8eee74786bedf399(var_23c2913362468818);
  }

  function private function_99602bdbb9406b23(var_23c2913362468818) {
    a_ents = function_548a067eccee7343();

    foreach(ent in a_ents) {
      if(!isalive(ent)) {
        continue;
      }

      template_name = self.script_scenescriptbundle ?? self.encounterstruct.stringid;
      ent function_aef9e0b80abf1246(0, "on_agent_ai_damaged", &function_c972dc55e65eb465, var_23c2913362468818, template_name);
    }
  }

  function private function_a292e0669dfbdbd0(var_a3c8f3393fdad220) {
    var_b6f761bcc4f8dde4 = vectorNormalize(var_a3c8f3393fdad220 - self.origin);
    var_78f2bc8ddbc84427 = anglestoright(self.angles);
    var_e94c5e9e0eedad34 = anglesToForward(self.angles);
    dotproduct = vectordot(var_b6f761bcc4f8dde4, var_78f2bc8ddbc84427);
    right_dir = vectorNormalize(var_78f2bc8ddbc84427);
    var_91abff83096b84b7 = vectorNormalize(var_e94c5e9e0eedad34);
    ang_perc = int(self.script_angle_max ?? 33) / 100;

    if(dotproduct > ang_perc) {
      self.dir = "right";
      return;
    }

    if(dotproduct < ang_perc * -1) {
      self.dir = "left";
      return;
    }

    var_d508f794945a7b86 = vectordot(var_b6f761bcc4f8dde4, var_e94c5e9e0eedad34);

    if(var_d508f794945a7b86 >= 0) {
      self.dir = "forward";
      return;
    }

    self.dir = "behind";
  }

  function function_2035bfe862574dc() {
    self endon(#"cancel_encounter");

    if(isDefined(self.encounterstruct)) {
      self notify(#"hash_e9b9d2fd50e6f404");
      successful = function_bfff922493583b30("looping_idle", 1);

      if(!successful) {
        self.state = "First Frame Init";
      }
    }

    foreach(prop in self.scene_ents["props"]) {
      prop.var_2fc3a5fb762afb6e = 1;
      level notify(#"hash_323ddea58a826636", undefined, [prop]);

      if(self.scene_ents["actors"].size <= 0 && self.scene_ents["props"].size) {
        thread function_3343a0e5814d7722(prop);
      }
    }

    foreach(ent in self.scene_ents["actors"]) {
      if(!isalive(ent)) {
        continue;
      }

      function_3e06225ab3320460(ent, 1);

      if(self.scene_ents["props"].size > 0) {
        template_name = self.script_scenescriptbundle ?? self.encounterstruct.stringid;
        ent function_aef9e0b80abf1246(1, "killed_body_cloned", &function_a60d472038498618, self, template_name);
      }
    }

    thread function_d7e6facba03842e4();
    function_25a74db025a58ccb();
  }

  function function_168d64aabc6b69e8() {
    self endon(#"cancel_encounter");
    self.isplaying = 1;
    self notify(#"isplaying");

    if(self.var_3cd2eba2b7ff6812) {
      self.scene_root thread scene::cleanup();
    } else {
      function_bfff922493583b30("idle");
      function_52a9cbf27644e298();
    }

    foreach(prop in self.scene_ents["props"]) {
      if(!isDefined(prop) || prop utility::ent_flag("ent_scene_death_anim_playing") || prop.sceneobjectdata.var_bf1c906895c88a1b) {
        continue;
      }

      prop.var_2fc3a5fb762afb6e = 0;
      level notify(#"hash_323ddea58a826636", undefined, [prop]);
    }

    foreach(ent in self.scene_ents["actors"]) {
      if(!isalive(ent)) {
        continue;
      }

      function_3e06225ab3320460(ent, 0);

      if(self.var_c0993ffe04a4ad27 || self.var_3cd2eba2b7ff6812 || self.var_c2d5815a88c24edd) {
        thread function_8ad951a9ce2ac4e5(ent);
        thread function_24d9d7857807eb51(ent);
        continue;
      }

      if(function_7c9493cb0c008bdb("attack")) {
        thread function_db74a75b90dcd62a(ent);
      }

      if(function_7c9493cb0c008bdb("return")) {
        level function_aef9e0b80abf1246(1, "zone_changed", &function_4963add1a7d22ab6, self);
      }
    }

    function_25a74db025a58ccb();
  }

  function private function_52a9cbf27644e298() {
    function_9c9d6559ee4ac8aa();

    if(function_7c9493cb0c008bdb("end")) {
      function_bfff922493583b30("action");
      function_bfff922493583b30("end", 1);
      return;
    }

    function_bfff922493583b30("action", 1);
  }

  function private function_9c9d6559ee4ac8aa(var_e36a37284ed4e038) {
    if(self.var_c0993ffe04a4ad27 || !function_7c9493cb0c008bdb("breakout")) {
      return;
    }

    if(utility::ent_flag("block_trigger")) {
      return;
    }

    self.var_c0993ffe04a4ad27 = var_e36a37284ed4e038 || isDefined(self.script_chance) && utility::percent_chance(float(self.script_chance));

    foreach(ent in self.scene_ents["actors"]) {
      if(isalive(ent) && self.var_c0993ffe04a4ad27) {
        function_3e06225ab3320460(ent, 0);
        thread function_8ad951a9ce2ac4e5(ent);
        thread function_24d9d7857807eb51(ent);
      }
    }
  }

  function private function_db74a75b90dcd62a(ent) {
    level endon(#"game_ended");
    self endon(#"death");
    ent endon(#"death");
    ent endon(#"ent_scene_death_anim_playing");
    self endon(#"any_ent_scene_died");
    self endon(#"cancel_encounter");
    var_78eaa4855e736f9f = ent gettagorigin("j_spine4", 1);

    if(!isDefined(var_78eaa4855e736f9f)) {
      var_78eaa4855e736f9f = ent.origin;
    }

    if(!isDefined(self.var_a0c0d7ed135e9b7e)) {
      self.var_a0c0d7ed135e9b7e = spawn("noent_volume_trigger_radius", var_78eaa4855e736f9f, 512, 75, 75);
    }

    var_d0ea2e2211f929a = 0;

    while(isalive(ent) && !self.var_c0993ffe04a4ad27 && !ent.var_fd5c989cd241b6c4 && !self.var_47ea6ee6b1f5f5b7) {
      self.var_a0c0d7ed135e9b7e waittill(#"trigger", triggeredent);

      if(isalive(ent) && !self.var_c0993ffe04a4ad27 && isPlayer(triggeredent) && !ent.var_fd5c989cd241b6c4) {
        ent waittill(#"end_of_anim");
        self notify(#"isattacking");
        thread function_71762b8930a41b18(ent);
        function_bfff922493583b30("attack");
        function_52a9cbf27644e298();
        function_25a74db025a58ccb();
        var_35fd1bc7ee12f62b = randomfloatrange(0.5, 2);
        wait var_35fd1bc7ee12f62b;
      }
    }
  }

  function function_71762b8930a41b18(ent) {
    self notify(#"hash_7d7edfcc4ff8eee5");
    self endon(#"hash_7d7edfcc4ff8eee5");
    level endon(#"game_ended");
    self endon(#"death");
    self endon(#"cancel_encounter");
    self endon(#"any_ent_scene_died");
    ent endon(#"death");
    ent endon(#"ent_scene_death_anim_playing");
    var_7e8d8a6ee2abc12b = function_c916b36dcaf4077a(ent);

    if(isDefined(var_7e8d8a6ee2abc12b)) {
      var_7e8d8a6ee2abc12b.target utility::knockback_flat(var_7e8d8a6ee2abc12b.var_efc8748fdbf5d5f8, 150);
    }

    ent waittill(#"damage_notify");
    var_7e8d8a6ee2abc12b = function_c916b36dcaf4077a(ent);

    if(isDefined(var_7e8d8a6ee2abc12b)) {
      ent.var_3eaa5cd097e43179 = var_7e8d8a6ee2abc12b.target;
      ent zombie_melee::function_d4a397a6f6cddafa(undefined, var_7e8d8a6ee2abc12b.var_efc8748fdbf5d5f8);
    }
  }

  function private function_c916b36dcaf4077a(ent) {
    var_7e8d8a6ee2abc12b = undefined;
    var_83029385237010f = getplayersinradius(self.var_a0c0d7ed135e9b7e.origin, 75, 75, 1);

    if(isalive(ent) && var_83029385237010f.size > 0) {
      var_400b0bf190e65aa2 = function_47c86977a18df38b(var_83029385237010f, self.var_a0c0d7ed135e9b7e.origin);
      var_d2f53153fcdbe2dc = var_400b0bf190e65aa2 getcentroid();
      var_58802932708e4e8b = ent gettagorigin("j_head");
      var_efc8748fdbf5d5f8 = vectorNormalize(var_d2f53153fcdbe2dc - var_58802932708e4e8b);
      var_7e8d8a6ee2abc12b = {
        #var_efc8748fdbf5d5f8: var_efc8748fdbf5d5f8, #target: var_400b0bf190e65aa2
      };
    }

    return var_7e8d8a6ee2abc12b;
  }

  function private function_4963add1a7d22ab6(params, var_23c2913362468818) {
    thread function_67cadcce52883e08(params, var_23c2913362468818);
  }

  function private function_67cadcce52883e08(params, var_23c2913362468818) {
    level endon(#"game_ended");
    var_23c2913362468818 endon(#"death");
    var_23c2913362468818 endon(#"cancel_encounter");

    if(var_23c2913362468818.var_a15ddedba49010e1 || var_23c2913362468818.var_47ea6ee6b1f5f5b7) {
      return;
    }

    var_36283ef90b288d6e = var_23c2913362468818 function_a7ba0b783fa73958();

    if(var_36283ef90b288d6e.size) {
      var_81a7163aba90bedd = zone_manager::function_91bf10cdf9f58492(var_23c2913362468818.zone);

      if(!isDefined(var_81a7163aba90bedd) || var_81a7163aba90bedd.size == 0) {
        var_23c2913362468818.var_a15ddedba49010e1 = 1;

        foreach(ent in self.scene_ents["actors"]) {
          if(isDefined(ent)) {
            var_23c2913362468818 thread function_bfff922493583b30("return");
          }
        }

        var_23c2913362468818 function_2035bfe862574dc();
        var_23c2913362468818 function_c69e46798f3921ab();
        var_36283ef90b288d6e = var_23c2913362468818 function_a7ba0b783fa73958();

        if(var_36283ef90b288d6e.size) {
          var_23c2913362468818 function_52a9cbf27644e298();
          var_23c2913362468818 function_25a74db025a58ccb();
          var_23c2913362468818.var_a15ddedba49010e1 = 0;
        }
      }

      return;
    }

    level function_aef9e0b80abf1246(0, "zone_changed", &function_4963add1a7d22ab6, var_23c2913362468818);
  }

  function private function_3343a0e5814d7722(prop) {
    level endon(#"game_ended");
    self endon(#"death");
    self endon(#"cancel_encounter");
    prop.var_f2bc035a31b7e81b = self;
    prop.health = 200;
    prop setCanDamage(1);
    sparams = spawnStruct();
    sparams.entity = prop;
    sparams.entity.kiastring = #"zombie_kia";

    while(prop.health > 1) {
      prop setCanDamage(1);
      results = utility::waittill_any_ents_return_params(prop, "damage", level, "powerup_nuke_pickup", prop, "death");
      var_5e94b7b011663cfd = results["message"] == "death";
      var_22507089210aa050 = results["message"] == "powerup_nuke_pickup";
      eattacker = var_5e94b7b011663cfd || var_22507089210aa050 ? results[0] : results[1];

      if(var_22507089210aa050) {
        var_405114090475aa1c = 0;

        for(i = 0; i < level.players.size; i++) {
          player = level.players[i];

          if(isDefined(player.origin) && isDefined(player.angles) && player zm_utility::function_9a02825c59859e49(self.origin)) {
            var_405114090475aa1c = 1;
          }
        }

        if(!self.zone.is_enabled && !var_405114090475aa1c) {
          continue;
        }

        if(!self.isplaying && self.var_48a02b6726ecd796 && self.var_933bd2eba58b19dd != "looping_idle") {
          continue;
        }

        if(prop.var_7ee152b43c7188e1 || prop.var_5fd54450fc8a5f1f) {
          continue;
        }
      }

      if(!isPlayer(eattacker) && !isPlayer(eattacker.driver) && !isPlayer(eattacker.owner)) {
        continue;
      }

      attacker = eattacker.owner ?? eattacker.driver ?? eattacker;
      sparams.eattacker = attacker;

      if(!var_22507089210aa050 && !var_5e94b7b011663cfd) {
        sparams.idamage = results[0];
        sparams.vdir = results[2];
        sparams.vpoint = results[3];
        sparams.smeansofdeath = results[4];
        sparams.objweapon = results[9];
        sparams.einflictor = results[13];
      }

      if(!self.isplaying && !var_22507089210aa050 && !var_5e94b7b011663cfd) {
        prop thread function_c972dc55e65eb465(sparams, self);
      }

      if(isPlayer(attacker) && isalive(attacker)) {
        if(!isDefined(prop.var_57700436ec65d38c)) {
          prop.var_57700436ec65d38c = [];
        }

        prop.var_57700436ec65d38c = arraycombineunique(prop.var_57700436ec65d38c, [attacker]);
      }

      isheadshot = 0;

      if(prop tagexists("j_head") && sparams.vpoint) {
        var_41585980c30527dd = prop gettagorigin("j_head");
        isheadshot = distancesquared(sparams.vpoint, var_41585980c30527dd) < squared(8);
      }

      if(var_22507089210aa050 || sparams.objweapon == level.equipment.table["equip_molotov"].objweapon || attacker utility::ent_flag("powerup_insta_kill_active") || sparams.objweapon.classname == "rocketlauncher" || var_5e94b7b011663cfd) {
        prop.health = 0;
      }

      if(!var_22507089210aa050 && !var_5e94b7b011663cfd) {
        prop.health -= sparams.idamage;
        attacker thread damagefeedback::updatedamagefeedback("standard", sparams.idamage >= prop.health, isheadshot);
        sparams.entity.kiastring = sparams.idamage >= prop.health && isheadshot ? #"zombie_kia_critical" : #"zombie_kia";
      }
    }

    self notify(#"hash_bfade9077f240b69");
    successful = function_bfff922493583b30("death", 1);
    self.scene_root function_81a561e9fdd18c94(sparams, self);
  }

  function private function_c31ca6ba9ff01f20() {
    var_23c2913362468818 = self.var_f2bc035a31b7e81b;
    var_405114090475aa1c = 0;

    for(i = 0; i < level.players.size; i++) {
      player = level.players[i];

      if(isDefined(player.origin) && isDefined(player.angles) && player zm_utility::function_9a02825c59859e49(self.origin)) {
        var_405114090475aa1c = 1;
        break;
      }
    }

    if(!var_23c2913362468818.zone.is_enabled && !var_405114090475aa1c) {
      return;
    }

    if(!var_23c2913362468818.isplaying && self.var_48a02b6726ecd796 && var_23c2913362468818.var_933bd2eba58b19dd != "looping_idle") {
      return;
    }

    self.var_7ee152b43c7188e1 = 0;
    self.var_5fd54450fc8a5f1f = 0;
    level function_7668bbd3077aa119(self, undefined, 1);
  }

  function private function_7c9493cb0c008bdb(var_224dcf25fb9b60e9) {
    if(var_224dcf25fb9b60e9 == "return" || var_224dcf25fb9b60e9 == "attack" || var_224dcf25fb9b60e9 == "breakout") {
      return (self.shotnames[var_224dcf25fb9b60e9].size > 0);
    }

    var_a2b501de618bd793 = arrayremove(self.shotnames[var_224dcf25fb9b60e9], self.shotnames["breakout"]);
    var_6a6a47e0ad4b0e6d = self.shotnames["breakout"];
    return self.var_c0993ffe04a4ad27 ? var_6a6a47e0ad4b0e6d.size > 0 : var_a2b501de618bd793.size > 0;
  }

  function private function_29337345ce38903e(var_224dcf25fb9b60e9) {
    if(self.shotnames[var_224dcf25fb9b60e9].size <= 0) {
      return;
    }

    var_a2b501de618bd793 = arrayremove(self.shotnames[var_224dcf25fb9b60e9], self.shotnames["breakout"]);
    var_6a6a47e0ad4b0e6d = self.shotnames["breakout"];
    var_5d373ce3d6540a3 = self.var_c0993ffe04a4ad27 ? var_6a6a47e0ad4b0e6d : var_a2b501de618bd793;

    if(isDefined(self.scenedata) && !isDefined(self.var_a90c6a202ba6a903)) {
      var_2417ea153f3aff58 = utility::function_f1933af772476229(self.scenedata.sceneplay);

      if(isDefined(var_2417ea153f3aff58.currentshot) && isDefined(self.scenedata.scenescriptbundle.shots)) {
        var_c6c0a65561f09c96 = self.scenedata.scenescriptbundle.shots[var_2417ea153f3aff58.currentshot].variant_object.name;
        self.var_a90c6a202ba6a903 = function_b1845c43b50d0f42(var_c6c0a65561f09c96);
      }
    }

    if(self.shotnames["directional"].size > 0) {
      var_9d8e6a8a57326e2a = 1;
    }

    var_b1b986268fd40bfa = isDefined(self.animation) && self.animation.size ? strtok(self.animation, ",") : [];
    var_7c31e36c255ebb79 = isDefined(self.script_exclude) && self.script_exclude.size ? strtok(self.script_exclude, ",") : [];

    if(var_b1b986268fd40bfa.size && var_6a6a47e0ad4b0e6d.size) {
      var_1fde63640430d02 = arrayintersection(var_b1b986268fd40bfa, var_6a6a47e0ad4b0e6d);

      if(var_1fde63640430d02.size) {
        function_9c9d6559ee4ac8aa(1);
      }
    }

    var_5d373ce3d6540a3 = arrayrandomize(var_5d373ce3d6540a3);

    if(isDefined(self.scene_root.var_933bd2eba58b19dd) && arraycontains(var_5d373ce3d6540a3, self.scene_root.var_933bd2eba58b19dd)) {
      var_5d373ce3d6540a3 = arrayremove(var_5d373ce3d6540a3, self.scene_root.var_933bd2eba58b19dd);
      arrayinsert(var_5d373ce3d6540a3, self.scene_root.var_933bd2eba58b19dd, 0);
    }

    for(i = 0; i < var_5d373ce3d6540a3.size; i++) {
      shot = var_5d373ce3d6540a3[i];

      if(!issubstr(shot, var_224dcf25fb9b60e9)) {
        continue;
      }

      if(isDefined(self.var_a90c6a202ba6a903) && shot != var_224dcf25fb9b60e9 + "_" + self.var_a90c6a202ba6a903) {
        continue;
      }

      if(var_9d8e6a8a57326e2a && isDefined(self.dir) && !issubstr(shot, self.dir)) {
        continue;
      }

      if(var_b1b986268fd40bfa.size && !arraycontains(var_b1b986268fd40bfa, shot)) {
        continue;
      }

      if(var_7c31e36c255ebb79.size && arraycontains(var_7c31e36c255ebb79, shot)) {
        continue;
      }

      var_d7102fd45869f2e1 = shot;
      break;
    }

    return var_d7102fd45869f2e1 ?? utility::array_random(var_a2b501de618bd793);
  }

  function private function_b1845c43b50d0f42(str) {
    if(!isDefined(str)) {
      return;
    }

    set_num = undefined;

    if(str.size > 1 && getsubstr(str, 0, 1) == "-") {
      str = getsubstr(str, 1, str.size);
    }

    for(var_9b09b44583feb12c = 0; var_9b09b44583feb12c < str.size; var_9b09b44583feb12c++) {
      var_9b81710de8e16ba6 = getsubstr(str, var_9b09b44583feb12c, var_9b09b44583feb12c + 1);

      if(utility::string_is_single_digit_integer(var_9b81710de8e16ba6)) {
        if(!isDefined(set_num)) {
          set_num = "";
        }

        set_num += var_9b81710de8e16ba6;
        continue;
      }

      if(isDefined(set_num)) {
        break;
      }
    }

    return set_num;
  }

  function private function_bfff922493583b30(str_shot_name, var_6b11ca4b7d2bf664 = 0, var_9785a1c227e5f26c) {
    var_88bdd18c9b327904 = isDefined(str_shot_name) && function_7c9493cb0c008bdb(str_shot_name) || isDefined(var_9785a1c227e5f26c);

    if(var_88bdd18c9b327904 && !self.var_47ea6ee6b1f5f5b7 && !self.skip[str_shot_name]) {
      shotname = var_9785a1c227e5f26c ?? function_29337345ce38903e(str_shot_name);
      self.state = shotname;

      foreach(ent in self.var_58e6c0d1fd24de83) {
        part = self.var_987da7ec49bd85eb ?? "living_world_scene";
        ent utility::function_32b24db3127bff40(part, shotname);
      }

      var_36283ef90b288d6e = function_a7ba0b783fa73958();

      if(var_36283ef90b288d6e.size == 0) {
        return 0;
      }

      foreach(ent in var_36283ef90b288d6e) {
        if(ent.voice == #"sasfemale") {
          ent setentitysoundcontext("gender", "female");
        }
      }

      function_1d44f32bbd313a67("LivingWorld_PlayAnim", self.script_scenescriptbundle + " : " + shotname);

      if(var_6b11ca4b7d2bf664) {
        self.scene_root thread scene::play(var_36283ef90b288d6e, shotname, self.script_scenescriptbundle);
      } else {
        shot_length = self.scene_root scene::function_b3c7b792a7a154fa(shotname);
        self.scene_root thread scene::play(var_36283ef90b288d6e, shotname, self.script_scenescriptbundle);
        wait shot_length;
      }

      function_c3b7a0f5562679bc();
      return 1;
    }

    return 0;
  }

  function function_a7ba0b783fa73958() {
    function_c3b7a0f5562679bc();
    var_56ad8ddbf4049379 = arraycombine(self.scene_ents["actors"], self.scene_ents["props"]);

    foreach(ent in var_56ad8ddbf4049379) {
      if(isai(ent) && !isalive(ent) || !isDefined(ent) || ent utility::ent_flag("ent_scene_death_anim_playing") || ent.sceneobjectdata.var_bf1c906895c88a1b) {
        var_56ad8ddbf4049379 = arrayremove(var_56ad8ddbf4049379, ent);
      }
    }

    return var_56ad8ddbf4049379;
  }

  function function_3e06225ab3320460(ent, var_b84028f2a0141008) {
    ent.var_75df36ef28a0d2cc = 1;
    ent.var_f2bc035a31b7e81b = self;
    ent.var_48a02b6726ecd796 = var_b84028f2a0141008;

    if(var_b84028f2a0141008) {
      template_name = self.script_scenescriptbundle ?? self.encounterstruct.stringid;

      if(!ent callback::function_494399dbf14431f0(getxhash(template_name))) {
        ent callback::function_99edd620ee45cd95(getxhash(template_name));
      }

      ent function_aef9e0b80abf1246(1, #"on_ai_killed", &function_d1cbd501a275f702, self, template_name);

      if(isDefined(self.script_scenescriptbundle)) {
        ent function_aef9e0b80abf1246(1, "killed_body_cloned", &function_39c6b614d4d298fa, self, template_name);

        if(!isDefined(ent.var_4c7d7e0b37ebeecd)) {
          ent.var_4c7d7e0b37ebeecd = createnavbadplacebyent(ent, undefined, ent.team);
        }
      }

      ent val::set("living_world", "play_ambient_vo", 0);
      ent val::set("living_world", "allow_vo", 0);
      ent.ignore_enemy_count = 1;
      ent utility::ent_flag_clear("ent_scene_death_anim_playing");
      function_2115cc9f415ec342(ent, 0);
      ent disableaimassist();

      if(!isDefined(ent.maxhealth)) {
        ent ai::function_38dbe69f03da5207(ent.health);
      }

      if(isDefined(self.encounterstruct.var_a54c927073815503)) {
        ent.health = int(ent.maxhealth * self.encounterstruct.var_a54c927073815503);
      }

      if(ent function_acae5c56639b6d5()) {
        ent.team = "team_two_hundred";
      } else {
        ent.primaryweapon = weapon_utility::function_66f7c63df61623d9(ent.primaryweapon);
        ent setcanusecover(0);
        ent allowedstances("stand");
        ent function_2ef9eb3349906d00(1000);
        ent.maxsightdistsqrd = squared(1000);
        ent.maxvisibledist = 1000;
        ent.maxfaceenemydist = 1000;
        ent.disablegrenaderesponse = 1;
        ent.grenadeammo = 0;
        ent.var_4d3dee2aa67fa6a0 = 0;
        ent.var_38a06ee92c60ee9e = 0;
        ent.dontevershoot = 1;
        ent.team = ent.force_team ?? "team_hundred_ninety_nine";
      }

      if(isDefined(ent.sceneobjectdata.sceneobject)) {
        ent.animname = ent.sceneobjectdata.sceneobject.variant_object.name;
      }

      if(isDefined(self.encounterstruct.var_3101da2d233f5f78) && self.encounterstruct.var_3101da2d233f5f78 != "") {
        ent.var_1e0c6c188b1cfd56 = self.encounterstruct.var_3101da2d233f5f78;
      }
    } else {
      if(isDefined(self.var_9cba5668d77d088e.var_e06192d7cc86631)) {
        self thread[[self.var_9cba5668d77d088e.var_e06192d7cc86631]](ent);
      }

      if(isDefined(ent.var_4c7d7e0b37ebeecd)) {
        destroynavobstacle(ent.var_4c7d7e0b37ebeecd);
        ent.var_4c7d7e0b37ebeecd = undefined;
      }

      ent enableaimassist();
    }

    if(self.var_933bd2eba58b19dd != "looping_idle") {
      ent.ignoreme = var_b84028f2a0141008;
    }

    ent.var_7ee152b43c7188e1 = var_b84028f2a0141008;
    ent.var_17e346ced9ac7924 = &function_c31ca6ba9ff01f20;
    ent.var_bfbdd882fff3fed0 = var_b84028f2a0141008;
    ent.var_2fc3a5fb762afb6e = var_b84028f2a0141008;
    level notify(#"hash_323ddea58a826636", undefined, [ent]);
    ent val::set("living_world", "ignoreme", var_b84028f2a0141008);
    ent val::set("living_world", "ignoreall", var_b84028f2a0141008);
    ent val::set("living_world", "show_healthbar", !var_b84028f2a0141008);
    ent function_66dc8b6ae969f66d(var_b84028f2a0141008);
  }

  function private function_2115cc9f415ec342(ent, var_b84028f2a0141008) {
    ent.noragdoll = !var_b84028f2a0141008 ? var_b84028f2a0141008 : undefined;
    ent.var_772c1d46c61305f8 = !var_b84028f2a0141008;
    ent.var_825b17c932865df = !var_b84028f2a0141008;
    ent.var_15598d8e493afe88 = !var_b84028f2a0141008;
    ent.var_1dee334bf7b8a2d9 = !var_b84028f2a0141008;
    ent.var_a13bed1ac47e1b2c = !var_b84028f2a0141008;
    ent.var_5fd54450fc8a5f1f = !var_b84028f2a0141008;
    ent.var_17e346ced9ac7924 = &function_c31ca6ba9ff01f20;
    ent.var_75177cf6264a1cb2 = !var_b84028f2a0141008;
    ent.var_5927d2279779cec0 = var_b84028f2a0141008;

    if(var_b84028f2a0141008) {
      ent val::reset("living_world", "ammomod_immune");
    } else {
      ent val::set("living_world", "ammomod_immune", !var_b84028f2a0141008);
    }

    ent.var_70fbc1727d54c322 = !var_b84028f2a0141008;

    if(var_b84028f2a0141008) {
      ent val::reset("living_world", "show_targetmarker");
    } else {
      ent val::set("living_world", "show_targetmarker", var_b84028f2a0141008);
    }

    if(!var_b84028f2a0141008 || !ent.var_5e308ccfeede087c) {
      if(!var_b84028f2a0141008) {
        ent val::set("living_world", "ignore_cleanup", !var_b84028f2a0141008);
      } else {
        ent val::reset("living_world", "ignore_cleanup");
      }
    }

    ent val::set("living_world", "allow_secondary_attack_damage", var_b84028f2a0141008);
    ent val::set("living_world", "allow_brot", var_b84028f2a0141008);
    ent val::set("living_world", "play_ambient_vo", var_b84028f2a0141008);
    ent val::set("living_world", "allow_vo", var_b84028f2a0141008);
    ent val::set("living_world", "allow_combat_attractors", var_b84028f2a0141008);
    ent val::set("living_world", "allow_dismember", var_b84028f2a0141008);

    if(var_b84028f2a0141008) {
      ent val::reset("living_world", "collide_with_ai_allies");
      ent function_7f8988ce63c1623d(1);
    }

    if(var_b84028f2a0141008) {
      ent clearbtgoal(0);
      return;
    }

    ent clearpath();
    ent setbtgoalstationary(0);
  }

  function function_a5bc5e898e260f92(ent) {
    if(!isDefined(ent) || !ent.var_75df36ef28a0d2cc || ent.var_fd5c989cd241b6c4) {
      return;
    }

    ent val::reset("living_world", "allow_dismember");
  }

  function function_8ad951a9ce2ac4e5(ent) {
    ent endon(#"death");

    if(ent.var_9686e1897a9ce028 || !isalive(ent) || ent.var_fd5c989cd241b6c4 || ent.health < 1 || ent.maxhealth < 1) {
      return;
    }

    if(!self.var_4e0eb39dc8466ea7) {
      ent utility::ent_flag_wait("anim_ended");

      if(!isalive(ent) || ent.var_fd5c989cd241b6c4 || ent.health < 1 || ent.maxhealth < 1) {
        return;
      }
    }

    ent.var_9686e1897a9ce028 = 1;

    if(!ent function_acae5c56639b6d5()) {
      thread function_3166c4778fc2ccd4(ent);

      if(utility_common::isshotgun(ent.weapon)) {
        ent.accuracy = randomfloatrange(0.65, 0.85);
      } else {
        ent.accuracy = randomfloatrange(0.15, 0.5);
      }

      ent.dontevershoot = 0;
    }

    thread function_67a0dafadded5989(ent, self.var_9cba5668d77d088e.var_ca12f09c9b43327);
    function_2115cc9f415ec342(ent, 1);
    ent.noragdoll = undefined;
    ent.favoriteenemy = function_3f8db38ff773ac8d(ent);

    if(ent function_acae5c56639b6d5()) {
      if(isDefined(level.var_a009ab14ee0d3223) && !level.var_a009ab14ee0d3223.var_3dc3592654238f63 && !ent.var_7cd97732ad3272bf) {
        var_e9cfca7b81e6b941 = zm_utility::function_cf67225ad7a03071();

        if(var_e9cfca7b81e6b941 >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
          level throttle::throttle_wait_in_queue(level.var_c6b29c2e9d1e7ce5, ent);

          if(level.var_21a155c9f2141948 == gettime()) {
            waitframe();
          }

          level zm_utility::function_71d7c0e7375ef487(1, ["normal"]);
        }

        level.var_a009ab14ee0d3223.var_939db9ccafac43a7[level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size] = ent;
        ent.ignore_enemy_count = 0;
      }

      ent val::reset("living_world", "allow_dismember");
      round_number = zm_round_logic::function_c00961f92fc28240();

      if(ent.health != 0 && ent.maxhealth != 0) {
        var_4be989ee63587297 = ent.health / ent.maxhealth;
        ent zombie_utils::function_b9f07a39b299f9d6(round_number);
        ent.health = int(ceil(ent.health * var_4be989ee63587297));
      }
    }

    wait 1;
    ent.favoriteenemy = undefined;

    if(ent function_acae5c56639b6d5() && level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
      sparams = spawnStruct();
      sparams.var_23c2913362468818 = self;
      ent thread function_236cafc608003a07(ent);
      return;
    }

    if(!ent function_acae5c56639b6d5() && !ent.var_fd5c989cd241b6c4) {
      utility::ent_flag_wait("encounter_over");
      thread namespace_592326a704e90ee3::function_897af5e2d6e4c0ce(ent);
      wait randomfloatrange(5, 8);
      thread function_9bce79bcd64fcfb4(ent);
    }
  }

  function private function_3f8db38ff773ac8d(ent) {
    ent.favoriteenemy = undefined;
    var_6f5c0bece5deb66e = ent function_f017e352a29a57a1(ent.origin, 1000);

    if(!var_6f5c0bece5deb66e.size) {
      return;
    }

    enemy = function_47c86977a18df38b(var_6f5c0bece5deb66e, self.origin);

    if(isPlayer(enemy)) {
      return enemy;
    }

    closest_player = utility::get_closest_player();

    if(!isDefined(closest_player)) {
      return enemy;
    }

    if(!isalive(enemy) || enemy.var_fd5c989cd241b6c4 || ent val::get("ignoreme") || isDefined(ent.var_fe5b48e832bc76f4) && !ent.var_fe5b48e832bc76f4.var_6a35108e1a2de195) {
      return closest_player;
    }

    var_9612e55d981ec3c6 = distancesquared(ent.origin, closest_player.origin);
    var_96c1a591786339c1 = distancesquared(ent.origin, enemy.origin);

    if(var_9612e55d981ec3c6 < var_96c1a591786339c1 || var_9612e55d981ec3c6 - var_96c1a591786339c1 < 300) {
      return closest_player;
    }

    return enemy;
  }

  function private function_236cafc608003a07(sparams) {
    ent = self;
    ent endon(#"death");

    if(sparams.var_116119b435cb0524 > 0 && sparams.var_d99e6683d333b772) {
      return;
    }

    round_number = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(ent.origin);

    if(sparams.var_116119b435cb0524 > 0 && !ent namespace_659599414270bd0a::function_5b6b730e9f21cb98(round_number)) {
      return;
    }

    ent namespace_659599414270bd0a::function_341313cbbc642e59(1);
    ent utility::function_32b24db3127bff40("transform", "transform_tell");
    wait randomfloatrange(1, 3);
    var_b3098453ac2fee44 = spawnStruct();
    var_b3098453ac2fee44.var_f1dfa51eaf014533 = &function_236cafc608003a07;
    var_b3098453ac2fee44.var_704873fd9437ee43 = spawnStruct();
    var_b3098453ac2fee44.var_704873fd9437ee43.var_23c2913362468818 = sparams.var_23c2913362468818;
    var_b3098453ac2fee44.var_704873fd9437ee43.var_d99e6683d333b772 = sparams.var_d99e6683d333b772;
    var_b3098453ac2fee44.var_704873fd9437ee43.var_116119b435cb0524 = sparams.var_116119b435cb0524 ?? 0;
    var_b3098453ac2fee44.var_704873fd9437ee43.var_116119b435cb0524++;
    ent namespace_659599414270bd0a::function_2cc7b958a83d151b("force_consecutive_spawn", var_b3098453ac2fee44);
    ent namespace_659599414270bd0a::function_be219a31cf6b00e1(1, 1);
  }

  function function_2c3c99b60e6050bf(ent) {
    ent endon(#"death");

    if(self.var_3cd2eba2b7ff6812 || self.var_47ea6ee6b1f5f5b7) {
      return;
    }

    var_36283ef90b288d6e = function_a7ba0b783fa73958();

    if(!var_36283ef90b288d6e.size) {
      return;
    }

    statename = ent asmgetcurrentstate(ent.asmname);
    asmname = ent.asmname;
    function_27163a1fce7f8c1c(ent, 1);
    thread function_6e5fd0fe4f204c8e(asmname, statename, ent);
    lastnotetrack = ent asm::asm_donotetracks(asmname, statename, &function_9dda21dad29b2066, self);

    if(!isalive(ent)) {
      return;
    }

    function_27163a1fce7f8c1c(ent, 0);

    if(ent.var_fe5b48e832bc76f4.var_9f0bc21496ea9fe5 && !ent.var_fe5b48e832bc76f4.var_6a35108e1a2de195) {
      self notify(#"hash_c8cac6c1e0b6669");
      ent.a.nodeath = 0;
      ent.var_f654ebe2aeab29f7 = 1;
      ent.noragdoll = 1;
      ent.disabledeathorient = 1;
      ent.var_fd5c989cd241b6c4 = 1;
      thread function_f4387e8267b53253(ent);
    }
  }

  function private function_27163a1fce7f8c1c(ent, var_b84028f2a0141008) {
    if(!isalive(ent)) {
      return;
    }

    if(var_b84028f2a0141008) {
      if(ent.var_fe5b48e832bc76f4.var_9f0bc21496ea9fe5) {
        ent animmode("nogravity");
      } else {
        ent animmode("zonly_physics");
      }

      ent val::set("living_world", "ignoreme", 1);
      ent.noragdoll = undefined;
      ent.script_noragdoll = undefined;
      return;
    }

    ent unlink();
    thread function_8ad951a9ce2ac4e5(ent);
    ent val::reset("living_world", "death");
    ent val::reset("living_world", "damage");
    ent val::reset("living_world", "ignoreme");

    if(!ent function_acae5c56639b6d5() && ent.var_fe5b48e832bc76f4.var_6a35108e1a2de195 && ent asm::asm_eventfired(ent.asmname, "weapon_drop")) {
      ent shared::default_weaponsetup();
      weaponname = ent.primaryweapon.basename ?? ent.lastweapon.basename;
      weapon = weapon_utility::function_d2c8356dc369d9ce(weaponname);
      ent shared::forceuseweapon(weapon, "primary");

      if(isDefined(ent.droppedweapon)) {
        ent.droppedweapon notify(#"death");

        if(ent.droppedweapon utility::function_de1f80d93273abf5()) {
          ent.droppedweapon freescriptable();
        } else {
          ent.droppedweapon delete();
        }

        ent.droppedweapon = undefined;
      }
    }
  }

  function private function_f4387e8267b53253(ent) {
    ent val::reset("living_world", "death");
    ent val::reset("living_world", "damage");

    if(!ent function_acae5c56639b6d5()) {
      function_7668bbd3077aa119(ent, ent.origin + anglesToForward(ent.angles), undefined, 1);
      return;
    }

    function_7668bbd3077aa119(ent, ent.origin, undefined, 1);
  }

  function private function_6e5fd0fe4f204c8e(asmname, statename, ent) {
    ent endon(#"death");
    self endon(#"hash_c8cac6c1e0b6669");
    self endon(#"cancel_encounter");
    ent.var_fe5b48e832bc76f4.target utility::waittill_any("death", "entitydeleted");
    ent unlink();

    if(ent.var_fe5b48e832bc76f4.var_9f0bc21496ea9fe5) {
      ent.var_fe5b48e832bc76f4.var_6a35108e1a2de195 = !ent asm::asm_eventfired(asmname, "melee_interact");

      if(!ent.var_fe5b48e832bc76f4.var_6a35108e1a2de195) {
        if(!ent asm::asm_eventfired(asmname, "death_ragdoll_delayed")) {
          thread function_f4387e8267b53253(ent);
        }

        return;
      }
    }

    function_27163a1fce7f8c1c(ent, 0);
    self.scene_root scene::cleanup();
    self.var_47ea6ee6b1f5f5b7 = 1;
    ent.var_fe5b48e832bc76f4.var_d1bba2e8c50bca69 = 1;
  }

  function function_9dda21dad29b2066(note, var_23c2913362468818) {
    ent = self;
    ent endon(#"death");
    var_23c2913362468818 endon(#"hash_c8cac6c1e0b6669");
    var_23c2913362468818 endon(#"cancel_encounter");

    if(note == "sync") {
      if(!ent.var_fe5b48e832bc76f4.var_d1bba2e8c50bca69 && isalive(ent.var_fe5b48e832bc76f4.target)) {
        ent unlink();
        ent.var_fe5b48e832bc76f4.target unlink();
        ent linktoblendtotag(ent.var_fe5b48e832bc76f4.target, "tag_sync", 1, 1);
      }

      return;
    }

    if(note == "unsync") {
      ent unlink();

      if(isalive(ent.var_fe5b48e832bc76f4.target)) {
        ent.var_fe5b48e832bc76f4.target unlink();
        ent.var_fe5b48e832bc76f4.target animmode("zonly_physics");
      }

      ent animmode("zonly_physics");

      if(!ent.var_fe5b48e832bc76f4.var_9f0bc21496ea9fe5) {
        ent notify(#"hash_b18bfc100d1db042");
        ent endon(#"hash_b18bfc100d1db042");
        ent utility::ent_flag_wait("anim_ended");
        return note;
      }

      return;
    }

    if(note == "melee_interact") {
      ent val::set("living_world", "death", 0);
      ent val::set("living_world", "damage", 0);
      ent function_7f8988ce63c1623d(0);
      ent val::set("living_world", "collide_with_ai_allies", 0);
      ent.var_fe5b48e832bc76f4.var_6a35108e1a2de195 = 0;
      ent.var_fd5c989cd241b6c4 = 1;
      ent dodamage(ent.health - 1, ent.origin, ent);
      waitframe();
      ent.var_f2bc035a31b7e81b function_3e06225ab3320460(ent, 1);
      return;
    }

    if(note == "weapon_drop") {
      function_3e307dbfd237ea2f();
      return;
    }

    if(note == "melee_death") {
      return note;
    }
  }

  function private function_3e307dbfd237ea2f() {
    if(function_acae5c56639b6d5() || !isalive(self)) {
      return;
    }

    shared::dropallaiweapons();

    if(isDefined(level.gametypebundle) && level.gametypebundle.var_d7bbf0445f1389c9) {
      return;
    }

    if(!self.alreadydroppedweapon && isDefined(level.var_b6c3ca068782a9cb) && isDefined(level.var_3836af4596707c8c)) {
      self.alreadydroppedweapon = 1;
      itembundle = namespace_540fdcba6b27a70d::function_1fa69e8c7540c2af();
      var_32273be465dc12ff = {
        #droppos: self.origin, #dropquantity: undefined, #droplist: "zm_t10_items_default_droplist"};
      thread[[level.var_3836af4596707c8c]](itembundle, var_32273be465dc12ff);
    }
  }

  function private function_d7e6facba03842e4() {
    self endon(#"death");
    self endon(#"hash_30d11728ec87ccb");
    self.var_cea63cc90963735c = undefined;
    function_a96567b410cccb4();
    self.isplaying = undefined;
    self.var_b409a727ea4063cc = undefined;
    self.var_47ea6ee6b1f5f5b7 = 1;
    self notify(#"cancel_encounter");
    function_99602bdbb9406b23(self);

    if(isDefined(self.encounterstruct.scenebundle) && (self.var_67c31f2a94afd9b1 || self.var_c2d5815a88c24edd)) {
      ents = self.scene_root scene::get_entities();

      if(!ents.size) {
        ents = self.scene_ents["actors"];
      } else {
        self.scene_root scene::stop();
        self.scene_root scene::cleanup();
      }
    } else {
      ents = function_548a067eccee7343();
    }

    foreach(ent in ents) {
      if(!isai(ent) || !isalive(ent)) {
        continue;
      }

      throttle::throttle_wait_in_queue(level.var_c6b29c2e9d1e7ce5, ent);
      ent.nocorpse = 1;
      function_7668bbd3077aa119(ent, undefined, undefined, 1);
    }

    if(self.var_977ad303975b0292.var_babc1a0cae37ad9a) {
      function_5acaf1d18c245a8f(self);
    }
  }

  function function_a96567b410cccb4() {
    childthread function_1324849c2661e78b();
    childthread function_652271f57eb80523();
    utility::ent_flag_wait("cancel_encounter");
  }

  function private function_1324849c2661e78b() {
    self endon(#"cancel_encounter");
    self.var_cea63cc90963735c = level utility::waittill_any_in_array_return(self.var_3920f827ef511acd);
    utility::ent_flag_set("cancel_encounter");
  }

  function private function_652271f57eb80523() {
    self endon(#"cancel_encounter");
    self.var_cea63cc90963735c = level utility::function_b50230bef1a7445a(self.var_3920f827ef511acd);
    utility::ent_flag_set("cancel_encounter");
  }

  function private function_24d9d7857807eb51(ent) {
    self endon(#"cancel_encounter");
    level endon(#"game_ended");
    self endon(#"death");

    if(isDefined(self.var_9cba5668d77d088e.var_60cdbd3a22149cf7) && !isarray(self.var_9cba5668d77d088e.var_60cdbd3a22149cf7)) {
      self.var_9cba5668d77d088e.var_60cdbd3a22149cf7 = [self.var_9cba5668d77d088e.var_60cdbd3a22149cf7];
    }

    if(isDefined(self.var_9cba5668d77d088e.var_60cdbd3a22149cf7) && arraycontains(self.var_9cba5668d77d088e.var_60cdbd3a22149cf7, ent)) {
      ent.var_fd5c989cd241b6c4 = 1;
      var_33493bb2b8e5bc33 = 1;
    }

    ent utility::function_adae3a467e19ce3("scene_ent_playing_anim");
    ent utility::ent_flag_set("anim_ended");
    ent notify(#"anim_ended");
    utility::ent_flag_set("any_ent_scene_ended");
    utility::ent_flag_set("encounter_over");

    if(!isalive(ent) || ent.var_fd5c989cd241b6c4 && !var_33493bb2b8e5bc33 || !isDefined(self.var_9cba5668d77d088e.var_60cdbd3a22149cf7)) {
      return;
    }

    if(!arraycontains(self.var_9cba5668d77d088e.var_60cdbd3a22149cf7, ent)) {
      return;
    }

    ent.var_772c1d46c61305f8 = 1;
    ent.var_f654ebe2aeab29f7 = 1;
    ent.noragdoll = 1;
    ent.disabledeathorient = 1;
    ent.var_fd5c989cd241b6c4 = 1;
    ent val::set("living_world", "allow_dismember", 0);
    function_7668bbd3077aa119(ent, undefined, undefined, 1);
  }

  function function_81a561e9fdd18c94(sparams, var_23c2913362468818) {
    level endon(#"game_ended");
    self endon(#"death");

    if(self.var_23c2913362468818 != var_23c2913362468818) {
      return;
    }

    if(sparams.entity utility::ent_flag("ent_scene_death_anim_playing")) {
      return;
    }

    if(isPlayer(sparams.eattacker)) {
      sweapon = sparams.objweapon ?? sparams.sweapon;
      sparams.entity events::function_92b70ecfc2f8e086(sparams.entity, sparams.eattacker, sparams.einflictor, sparams.smeansofdeath, sweapon, sparams.vpoint, undefined, sparams.entity.kiastring);
      sparams.entity namespace_d50fa30cd4ed0709::function_fd3a7fe5f596880d(sparams.eattacker, sparams.einflictor, sweapon, sparams.smeansofdeath);

      if(isai(sparams.entity)) {
        sparams.entity events::function_d05be27bd12c0d11(sparams);
        sparams.entity val::set("living_world", "allow_give_point", 0);
      }

      sparams.var_769b3a755c2cec3c = 1;
      sparams.entity callback::callback("on_living_world_prop_zombie_killed", sparams);
    }

    sparams.entity utility::ent_flag_set("ent_scene_death_anim_playing");
    sparams.entity notify(#"ent_scene_death_anim_playing");
    sparams.entity.var_2fc3a5fb762afb6e = 1;
    var_23935e08a0028d72 = [sparams.entity];
    sparams.entity val::set("living_world", "show_healthbar", 0);
    var_e281e21ab3250ccd = arraycombine(self.var_23c2913362468818.var_58e6c0d1fd24de83, sparams.var_1874a1a2711b696d);

    foreach(object in var_e281e21ab3250ccd) {
      entity = object.entity ?? object;
      entity utility::ent_flag_set("ent_scene_death_anim_playing");
      entity notify(#"ent_scene_death_anim_playing");
      entity.var_2fc3a5fb762afb6e = 1;
      entity val::set("living_world", "show_healthbar", 0);
      var_23935e08a0028d72[var_23935e08a0028d72.size] = entity;

      if(self.var_23c2913362468818.var_58e6c0d1fd24de83.size && arraycontains(self.var_23c2913362468818.var_58e6c0d1fd24de83, entity)) {
        successful = self.var_23c2913362468818 function_bfff922493583b30("death", 1);
      }
    }

    level notify(#"hash_323ddea58a826636", undefined, var_23935e08a0028d72);
    var_23c2913362468818 utility::ent_flag_set("any_ent_scene_died");
    var_23c2913362468818 notify(#"any_ent_scene_died");
  }

  function function_d1cbd501a275f702(sparams, var_650afee77554228c) {
    if(!self.var_75df36ef28a0d2cc) {
      return;
    }

    var_23c2913362468818 = var_650afee77554228c;

    if(!function_1d0b3d1864dce638(var_23c2913362468818)) {
      return;
    }

    sparams.var_23c2913362468818 = var_23c2913362468818;
    callback::callback("on_zm_living_world_ai_killed", sparams);

    if(isDefined(self.var_4c7d7e0b37ebeecd)) {
      destroynavobstacle(self.var_4c7d7e0b37ebeecd);
      self.var_4c7d7e0b37ebeecd = undefined;
    }

    var_66f828344b89a9be = var_23c2913362468818 function_548a067eccee7343();
    var_e6c50b4ff51fb50 = function_46f9072493651dc9(var_66f828344b89a9be);

    if(var_e6c50b4ff51fb50.size < 1) {
      var_fdc30d1f223e04f7 = var_23c2913362468818.script_scenescriptbundle ?? var_23c2913362468818.script_string;
      var_23c2913362468818 callback::callback(var_fdc30d1f223e04f7 + "_over", sparams);
      var_23c2913362468818 utility::ent_flag_set("encounter_over");
      var_23c2913362468818 utility::ent_flag_set("all_ai_encounter_died");
      var_23c2913362468818 notify(#"hash_c23c813b3c21d863");

      if(!var_23c2913362468818.var_9cba5668d77d088e.var_aacbe22211b4a5db) {
        var_23c2913362468818 function_4cd7c660bedf807a("1");
      }
    }

    level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0 = arrayremove(level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0, self);

    if(var_23c2913362468818.var_4e0eb39dc8466ea7) {
      if(var_23c2913362468818 utility::ent_flag("encounter_over")) {
        return;
      }

      var_23c2913362468818.var_8cdfbe729ebfdd80 = arrayremove(var_23c2913362468818.var_8cdfbe729ebfdd80, self);
      var_23c2913362468818.var_b9dc955e2a0cb75f = arrayremove(var_23c2913362468818.var_b9dc955e2a0cb75f, self);
      var_8cdfbe729ebfdd80 = var_23c2913362468818.var_8cdfbe729ebfdd80;
      var_b9dc955e2a0cb75f = var_23c2913362468818.var_b9dc955e2a0cb75f;

      if(var_8cdfbe729ebfdd80.size && var_b9dc955e2a0cb75f.size) {
        foreach(enemyspawned in var_b9dc955e2a0cb75f) {
          if(!isDefined(enemyspawned.favoriteenemy)) {
            enemyspawned.favoriteenemy = utility::array_random(var_8cdfbe729ebfdd80);
          }
        }

        foreach(enemyspawned in var_8cdfbe729ebfdd80) {
          if(!isDefined(enemyspawned.favoriteenemy)) {
            enemyspawned.favoriteenemy = utility::array_random(var_b9dc955e2a0cb75f);
          }
        }
      } else {
        var_23c2913362468818 callback::callback(var_23c2913362468818.encounterstruct.stringid + "_over", sparams);
        var_23c2913362468818 utility::ent_flag_set("encounter_over");

        if(var_b9dc955e2a0cb75f.size > 0) {
          foreach(zombie in var_b9dc955e2a0cb75f) {
            var_23c2913362468818 thread function_8ad951a9ce2ac4e5(zombie);
          }
        }

        if(var_8cdfbe729ebfdd80.size > 0) {
          foreach(human in var_8cdfbe729ebfdd80) {
            var_23c2913362468818 thread function_8ad951a9ce2ac4e5(human);
          }
        }
      }

      return;
    }

    var_23c2913362468818.var_91a9a93891a58803 = var_23c2913362468818 function_1b5b7623688beb63(var_23c2913362468818.var_2d6cf50c52a5088b);

    if(isDefined(var_23c2913362468818.var_91a9a93891a58803)) {
      function_8eee74786bedf399(var_23c2913362468818);
    }

    var_23c2913362468818.var_8c6f41d30c002ae3 = var_23c2913362468818 function_1b5b7623688beb63(var_23c2913362468818.var_a6f080feb7f474bb);

    if(isDefined(var_23c2913362468818.var_8c6f41d30c002ae3)) {
      level notify(var_23c2913362468818.script_scenescriptbundle + "_cancel_living_world_encounter_" + var_23c2913362468818.origin);
    }

    var_23c2913362468818.scene_ents["actors"] = arrayremove(var_23c2913362468818.scene_ents["actors"], self);

    if(!utility::ent_flag("ent_scene_death_anim_playing") && self.var_977ad303975b0292.var_babc1a0cae37ad9a) {
      function_5acaf1d18c245a8f(var_23c2913362468818);
    }
  }

  function function_39c6b614d4d298fa(sparams, var_23c2913362468818) {
    if(!function_1d0b3d1864dce638(var_23c2913362468818)) {
      return;
    }

    if(!var_23c2913362468818.isplaying || utility::ent_flag("anim_ended")) {
      return;
    }

    if(self.noragdoll || self.var_fd5c989cd241b6c4) {
      return;
    }

    if(asm::asm_eventfired(self.asmname, "death_ragdoll_delayed")) {
      return;
    }

    if(isDefined(self.last_dmg_struct.vdir)) {
      if(isDefined(self.var_fe5b48e832bc76f4.target)) {
        zombie = self.var_fe5b48e832bc76f4.target;
        vdir = vectorNormalize(self.origin - zombie.origin);
      }

      if(!isDefined(vdir)) {
        vdir = self.last_dmg_struct.vdir;
      }

      damagelocation = self.last_dmg_struct.shitloc == "none" ? "torso_upper" : self.damagelocation;
      sparams.body startragdollfromimpact(damagelocation, vdir);
      return;
    }

    sparams.body = self getcorpseentity();
    sparams.body startragdoll();
  }

  function private function_8eee74786bedf399(var_23c2913362468818) {
    if(var_23c2913362468818.isplaying) {
      return;
    }

    function_99602bdbb9406b23(var_23c2913362468818);
    var_23c2913362468818.var_3cd2eba2b7ff6812 = istrue(var_23c2913362468818.var_d474e24ade45d4ce);
    var_23c2913362468818 notify(#"hash_75df6a939e8d6845");
  }

  function private function_1b5b7623688beb63(ents) {
    if(!isDefined(ents)) {
      return;
    }

    foreach(scenarios in ents) {
      foreach(scenario in scenarios) {
        var_9d73017648043043 = 0;

        for(i = 0; i < scenario.size; i++) {
          ent = scenario[i];

          if(!isalive(ent) || ent.health <= 1) {
            var_9d73017648043043++;
          }
        }

        if(var_9d73017648043043 === scenario.size) {
          return scenario;
        }
      }
    }
  }

  function function_a60d472038498618(sparams, var_23c2913362468818) {
    if(self.var_f2bc035a31b7e81b != var_23c2913362468818) {
      return;
    }

    level endon(#"game_ended");

    if(isDefined(self.var_13d60e5f54c6db7)) {
      alignmentinfo = self.var_13d60e5f54c6db7;
      entity = sparams.body;

      if(isent(alignmentinfo.alignent) && entity != alignmentinfo.alignent) {
        entity unlink();
        entity.origin = self.origin;
        entity.angles = self.angles;
        entity enablelinkTo();

        if(!entity isragdoll()) {
          if(isDefined(alignmentinfo.aligntag)) {
            if(alignmentinfo.var_f35d0dd7130d5eea) {
              entity linktomoveoffset(alignmentinfo.alignent, alignmentinfo.aligntag, (0, 0, 0), (0, 0, 0));
            } else {
              entity linktomoveoffset(alignmentinfo.alignent, alignmentinfo.aligntag);
            }
          } else {
            entity linktomoveoffset(alignmentinfo.alignent);
          }
        }
      } else {
        entity.origin = self.origin;
        entity.angles = self.angles;
      }
    }

    sparams.body waittill(#"hash_11f59b57b3cf7b4f", position);

    if(var_23c2913362468818.var_977ad303975b0292.var_babc1a0cae37ad9a) {
      function_5acaf1d18c245a8f(var_23c2913362468818);
    }
  }

  function function_2976dc572653be5e(var_977ad303975b0292 = function_4e0281a19a4c0b05(), var_9cba5668d77d088e = function_f12923e6c991f0f1()) {
    var_8049f428d4b7d06e = function_548a067eccee7343();

    foreach(ent in var_8049f428d4b7d06e) {
      if(!isalive(ent) || !isagent(ent)) {
        continue;
      }

      if(!self.isplaying) {
        if(ent function_acae5c56639b6d5()) {
          if(var_977ad303975b0292.var_e62b2e161f3ee23d) {
            thread function_f583b71d8e3080fd(ent, var_977ad303975b0292.var_4ed3b0d48d08c39);
          }
        }

        if(isDefined(var_977ad303975b0292.var_4fbad4584ac0f3d0)) {
          ent function_66dc8b6ae969f66d(var_977ad303975b0292.var_4fbad4584ac0f3d0);
        }

        if(var_977ad303975b0292.var_b6641e665e9bbf17) {
          ent val::reset("living_world", "allow_dismember");
        }
      } else if(isDefined(var_9cba5668d77d088e.var_4fbad4584ac0f3d0)) {
        ent function_66dc8b6ae969f66d(var_9cba5668d77d088e.var_4fbad4584ac0f3d0);
      }

      if(var_977ad303975b0292.var_a98c0af3ae5662c4) {
        ent val::set("living_world", "toggle_eye_glow", self.isplaying);
      }
    }
  }

  function function_4e0281a19a4c0b05(var_e62b2e161f3ee23d, var_4ed3b0d48d08c39 = 250, var_4fbad4584ac0f3d0, var_babc1a0cae37ad9a = 1, var_a98c0af3ae5662c4, var_b6641e665e9bbf17, var_aacbe22211b4a5db) {
    var_977ad303975b0292 = {
      #var_aacbe22211b4a5db: var_aacbe22211b4a5db, #var_b6641e665e9bbf17: var_b6641e665e9bbf17, #var_a98c0af3ae5662c4: var_a98c0af3ae5662c4, #var_babc1a0cae37ad9a: var_babc1a0cae37ad9a, #var_4fbad4584ac0f3d0: var_4fbad4584ac0f3d0, #var_4ed3b0d48d08c39: var_4ed3b0d48d08c39, #var_e62b2e161f3ee23d: var_e62b2e161f3ee23d
    };
    return var_977ad303975b0292;
  }

  function function_f12923e6c991f0f1(var_ca12f09c9b43327, var_4fbad4584ac0f3d0, var_e06192d7cc86631, var_60cdbd3a22149cf7, var_22a8df214305f621, var_1c10b8fee43e668 = 50, var_b93ffef3fae6de08, var_c091d20360c631b2, var_aacbe22211b4a5db) {
    var_9cba5668d77d088e = {
      #var_aacbe22211b4a5db: var_aacbe22211b4a5db, #var_c091d20360c631b2: var_c091d20360c631b2, #var_b93ffef3fae6de08: var_b93ffef3fae6de08, #var_1c10b8fee43e668: var_1c10b8fee43e668, #var_22a8df214305f621: var_22a8df214305f621, #var_60cdbd3a22149cf7: var_60cdbd3a22149cf7, #var_e06192d7cc86631: var_e06192d7cc86631, #var_4fbad4584ac0f3d0: var_4fbad4584ac0f3d0, #var_ca12f09c9b43327: var_ca12f09c9b43327
    };
    return var_9cba5668d77d088e;
  }

  function function_f583b71d8e3080fd(ent, var_da1b4c3ef3365869) {
    if(!isalive(ent) || !isai(ent)) {
      return;
    }

    ent endon(#"anim_ended");
    ent endon(#"death");
    self endon(#"cancel_encounter");
    level endon(#"game_ended");
    var_8a129ef1e3c8fc67 = isDefined(self.height) ? ent.origin + (0, 0, int(self.height * -1)) : ent.origin;

    if(!isDefined(self.var_7e0515195aabdc34)) {
      self.var_7e0515195aabdc34 = spawn("noent_volume_trigger_radius", var_8a129ef1e3c8fc67, 0, var_da1b4c3ef3365869, var_da1b4c3ef3365869);
    }

    ent function_28b54d425ee6f778("player, enemy, random_directions", "prohibit");
    ent function_f90a9bf2ca30fdea("player, enemy, random_directions", "prohibit");
    ent waittill(#"lookat");
    var_19282c47393405be = undefined;

    while(isalive(ent) && !self.var_c0993ffe04a4ad27) {
      self.var_7e0515195aabdc34 waittill(#"trigger", triggerent);

      if(isPlayer(triggerent)) {
        closest_player = function_47c86977a18df38b(level.players, ent.origin, var_da1b4c3ef3365869);

        if(isDefined(closest_player)) {
          if(isDefined(var_19282c47393405be) && closest_player != var_19282c47393405be) {
            ent ai_lookat::disablelookatentity(var_19282c47393405be);
          }

          ent ai_lookat::enablelookatentity(closest_player);
          var_19282c47393405be = closest_player;
          ent function_28b54d425ee6f778("player, enemy, random_directions", "neutral");
          ent function_f90a9bf2ca30fdea("player, enemy, random_directions", "neutral");
        }

        wait 1;
        continue;
      }

      if(isDefined(var_19282c47393405be) && distancesquared(var_19282c47393405be.origin, ent.origin) > squared(var_da1b4c3ef3365869)) {
        ent ai_lookat::disablelookatentity(var_19282c47393405be);
        var_19282c47393405be = undefined;
        ent function_28b54d425ee6f778("player, enemy, random_directions", "prohibit");
        ent function_f90a9bf2ca30fdea("player, enemy, random_directions", "prohibit");
      }
    }
  }

  function function_67a0dafadded5989(ent, movespeed) {
    ent endon(#"death");

    if(!ent function_159f1fa4c098a1e8()) {
      return;
    }

    if(isDefined(level.var_3c6a4eee7184de4e)) {
      ent thread[[level.var_3c6a4eee7184de4e]]();
      return;
    }

    if(level utility::flag("rampage_inducer_activated")) {
      ent thread zombie_utils::function_a8ce00e0448cb6f0("sprint", "rampage_inducer", 25);
      return;
    }

    if(isDefined(movespeed)) {
      ent thread zombie_utils::function_a8ce00e0448cb6f0(movespeed, "living_world", 10002);
      return;
    }

    movespeed = zm_round_spawning::function_6211dbc10409aa10();
    ent thread zombie_utils::function_a8ce00e0448cb6f0(movespeed, "zm_round_spawning", 1);
    ent thread zm_round_spawning::function_34fc35b31cc5777a(movespeed);
  }

  function function_159f1fa4c098a1e8() {
    for(i = 0; i < 5; i++) {
      if(self.animsetname === self getbasearchetype()) {
        return true;
      }

      waitframe();
    }

    return false;
  }

  function function_fbbc42d14f371113(var_8a850de3fb5d8cc4, var_c23a2bef26438963, var_77fa987b6b84d1b2 = [], var_624dfccf2cb92d56 = 2, is_lethal = 0) {
    if(!self.var_f2bc035a31b7e81b.isplaying) {
      wait 1;
    }

    for(i = 0; i < var_624dfccf2cb92d56 + 1; i++) {
      chance = i == 0 ? var_8a850de3fb5d8cc4 : var_c23a2bef26438963;

      if(!utility::percent_chance(chance)) {
        return;
      }

      foreach(var_922e58010d71b4a0, var_f968b6164d377f93 in level.var_1fcdd8ed8f961e97.var_5fdeb72e7240c31c) {
        if(var_77fa987b6b84d1b2.size > 0 && arraycontains(var_77fa987b6b84d1b2, var_922e58010d71b4a0)) {
          continue;
        }

        if(var_922e58010d71b4a0 == "head") {
          self[[var_f968b6164d377f93]](is_lethal);
        } else {
          self[[var_f968b6164d377f93]]();
        }

        break;
      }
    }
  }

  function private function_25a74db025a58ccb(var_7dddc60e0205506b) {
    var_a26713baa15e6174 = self.encounterstruct.scenebundle ?? self.encounterstruct.stringid;

    if(isDefined(var_7dddc60e0205506b)) {
      var_a26713baa15e6174 += var_7dddc60e0205506b;
    }

    script_func = level.var_1fcdd8ed8f961e97.script_funcs[var_a26713baa15e6174];

    if(isDefined(script_func)) {
      self thread[[script_func]]();
      return;
    }

    if(isDefined(var_7dddc60e0205506b)) {
      return;
    }

    assertmsg("<dev string:x2c9>");
  }

  function private function_c511481050e00ed4() {
    level.var_1fcdd8ed8f961e97.var_4734fc996f874eff = spawnStruct();
    level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_68ec6e14dfd0bb10 = 1;
    level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_11221f8f083da643 = 6;
    level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_9223bb63ba63157f = 30;
    devgui::function_9082edeb5db93280("<dev string:x33d>");
    devgui::function_cd4e263c1f3018ae("<dev string:x34e>", "<dev string:x371>", &function_e6a0bdd5a44b51e2, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:x38a>", "<dev string:x3ab>", &function_e6a0bdd5a44b51e2, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:x3c6>", "<dev string:x3eb>", &function_e6a0bdd5a44b51e2, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:x406>", "<dev string:x42d>", &function_e6a0bdd5a44b51e2, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:x44a>", "<dev string:x46f>", &function_e6a0bdd5a44b51e2, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:x48e>", "<dev string:x4b7>", &function_e6a0bdd5a44b51e2, 0);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x4d6>", "<dev string:x503>", &function_65bf8e3351126797, 0, 1);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x516>", "<dev string:x543>", &function_13e80e427ca38aba, 0, 2);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x556>", "<dev string:x56c>", &function_e9a46932006a831b, 1);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x57e>", "<dev string:x59c>", &function_bfeab7d357aae994, 1);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x5b6>", "<dev string:x5d6>", &function_b3c1b6b25aa6c12b, 1);
    devgui::function_77df7fe7dd273e10();
    devgui::function_9082edeb5db93280("<dev string:x5ea>");
    devgui::function_cd4e263c1f3018ae("<dev string:x605>", "<dev string:x624>", &function_bb1467ec06294bd, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:x643>", "<dev string:x650>", &function_bb1467ec06294bd, 0);
    devgui::function_77df7fe7dd273e10();
  }

  function private function_bb1467ec06294bd(var_d5776f4006084051) {
    foreach(var_23c2913362468818 in level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351) {
      if(utility::string_to_bool(var_d5776f4006084051[0])) {
        if(var_23c2913362468818.script_forcespawn) {
          continue;
        }

        if(isDefined(level.var_1fcdd8ed8f961e97.script_funcs["<dev string:x663>"])) {
          [[level.var_1fcdd8ed8f961e97.script_funcs["<dev string:x663>"]]](var_d5776f4006084051);
        }
      }

      if(isDefined(var_23c2913362468818.script_scenescriptbundle)) {
        level notify(var_23c2913362468818.script_scenescriptbundle + "<dev string:x670>" + var_23c2913362468818.origin);
        continue;
      }

      level notify(var_23c2913362468818.encounterstruct.stringid + "<dev string:x670>" + var_23c2913362468818.origin);
    }
  }

  function private function_e6a0bdd5a44b51e2(params) {
    var_52887cb4808ed05a = params[0] ? utility::string_to_bool(params[0]) : undefined;
    var_3cf150109c793bb4 = params[1];

    if(isDefined(var_3cf150109c793bb4)) {
      if(!level utility::flag("<dev string:x690>")) {
        iprintlnbold("<dev string:x6a1>");
        return;
      }

      var_3cf150109c793bb4 = int(var_3cf150109c793bb4);
      var_68ec6e14dfd0bb10 = level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_68ec6e14dfd0bb10;
      var_68ec6e14dfd0bb10 += var_3cf150109c793bb4 ? 1 : -1;
      var_79e611d9ce40c08 = level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351.size / level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_9223bb63ba63157f;
      var_79e611d9ce40c08 = ceil(var_79e611d9ce40c08);
      clamp(var_68ec6e14dfd0bb10, 1, var_79e611d9ce40c08);

      if(var_68ec6e14dfd0bb10 < 1) {
        iprintlnbold("<dev string:x6d1>");
        return;
      }

      if(var_68ec6e14dfd0bb10 > var_79e611d9ce40c08) {
        iprintlnbold("<dev string:x6fb>");
        return;
      }

      level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_68ec6e14dfd0bb10 = var_68ec6e14dfd0bb10;
    }

    level thread function_31b22c337581b306(params);
  }

  function private function_31b22c337581b306(params) {
    setdvarifuninitialized(@ "hash_ee119ecc3a6bd2c9", 1.25);
    var_52887cb4808ed05a = params[0] ? utility::string_to_bool(params[0]) : undefined;
    var_3cf150109c793bb4 = params[1];

    if(isDefined(var_3cf150109c793bb4)) {
      level notify(#"hash_cc07663f3e7d77ae");
      level endon(#"hash_cc07663f3e7d77ae");
    } else if(level utility::flag("<dev string:x690>")) {
      level utility::flag_clear("<dev string:x690>");
      level notify(#"hash_cc07663f3e7d77ae");
      return;
    }

    level utility::flag_set("<dev string:x690>");
    level thread function_1a8ac638a3c0d509(var_52887cb4808ed05a);
  }

  function private function_1a8ac638a3c0d509(var_52887cb4808ed05a) {
    level endon(#"hash_cc07663f3e7d77ae");
    var_791dc85b8b477a4 = level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_11221f8f083da643;
    var_fad033a08dfc818 = level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_9223bb63ba63157f;
    var_e64b0ca442751c2f = level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_68ec6e14dfd0bb10 * var_fad033a08dfc818;
    var_e6281aa4424ef341 = var_e64b0ca442751c2f - var_fad033a08dfc818;

    while(true) {
      var_78d6606d597fb76e = 0;
      var_cd9f3bc1391b449f = 0;
      var_22dafd082c991c76 = 0;
      var_de5239ddc354072d = 0;

      foreach(var_2c0d9f904fcea6b5 in level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351) {
        if(var_52887cb4808ed05a) {
          if(!isDefined(var_2c0d9f904fcea6b5.var_b409a727ea4063cc)) {
            continue;
          }
        } else if(isDefined(var_2c0d9f904fcea6b5.var_b409a727ea4063cc)) {
          continue;
        }

        stringid = var_2c0d9f904fcea6b5.script_string ?? var_2c0d9f904fcea6b5.script_scenescriptbundle;
        var_c320d92a36781f14 = tolower(getprojectname());
        var_319c560c51eba1e = var_c320d92a36781f14 + "<dev string:x71c>";

        if(issubstr(stringid, var_319c560c51eba1e)) {
          stringid = removesubstr(stringid, var_319c560c51eba1e);
        }

        var_78d6606d597fb76e = int(max(var_78d6606d597fb76e, stringid.size));
        state = var_2c0d9f904fcea6b5.state ?? "<dev string:x732>";
        var_22dafd082c991c76 = int(max(var_22dafd082c991c76, state.size));
        var_cd9f3bc1391b449f = int(max(var_cd9f3bc1391b449f, var_2c0d9f904fcea6b5.zone.script_zone_name.size));
        org = string(var_2c0d9f904fcea6b5.origin);
        var_de5239ddc354072d = int(max(var_de5239ddc354072d, org.size));
        var_be558c4e6c515d8f = int(max(var_78d6606d597fb76e, var_cd9f3bc1391b449f + var_791dc85b8b477a4));
        var_56b7561ca27ea4c9 = int(max(var_22dafd082c991c76, var_de5239ddc354072d));
      }

      level debug::function_298a6c4895b8935d((800, 100, 0));

      for(i = 0; i < level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351.size; i++) {
        if(i < var_e6281aa4424ef341 || i > var_e64b0ca442751c2f) {
          continue;
        }

        var_2c0d9f904fcea6b5 = level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351[i];

        if(var_52887cb4808ed05a) {
          if(!isDefined(var_2c0d9f904fcea6b5.var_b409a727ea4063cc)) {
            continue;
          }
        } else if(isDefined(var_2c0d9f904fcea6b5.var_b409a727ea4063cc)) {
          continue;
        }

        function_d1d17dc435a3cd00(var_2c0d9f904fcea6b5, var_be558c4e6c515d8f, var_56b7561ca27ea4c9);
      }

      var_79e611d9ce40c08 = level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351.size / level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_9223bb63ba63157f;
      var_79e611d9ce40c08 = ceil(var_79e611d9ce40c08);
      text = "<dev string:x733>" + level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_68ec6e14dfd0bb10 + "<dev string:x73b>" + var_79e611d9ce40c08;
      text_scale = getdvarfloat(@ "hash_ee119ecc3a6bd2c9");
      text_color = (1, 1, 1);
      level debug::function_ce323c1a383e915(text, text_color, text_scale);
      level debug::function_9de8db536c079b2d();
      waitframe();
    }
  }

  function private function_d1d17dc435a3cd00(var_2c0d9f904fcea6b5, var_be558c4e6c515d8f, var_56b7561ca27ea4c9) {
    var_791dc85b8b477a4 = level.var_1fcdd8ed8f961e97.var_4734fc996f874eff.var_11221f8f083da643;
    var_430947b6c1e8dedd = function_fdddb5882e80bc5a(var_791dc85b8b477a4, 0);
    var_b44f33df2238d0bb = var_2c0d9f904fcea6b5.zone.script_zone_name;
    var_430947b6c1e8dedd += var_b44f33df2238d0bb;
    var_430947b6c1e8dedd += function_fdddb5882e80bc5a(var_be558c4e6c515d8f - var_791dc85b8b477a4, var_b44f33df2238d0bb.size);
    var_430947b6c1e8dedd += "<dev string:x73f>";
    org = string(var_2c0d9f904fcea6b5.origin);
    var_430947b6c1e8dedd += var_2c0d9f904fcea6b5.origin;
    var_430947b6c1e8dedd += function_fdddb5882e80bc5a(var_56b7561ca27ea4c9 - var_791dc85b8b477a4, org.size);
    stringid = var_2c0d9f904fcea6b5.script_string ?? var_2c0d9f904fcea6b5.script_scenescriptbundle;
    var_c320d92a36781f14 = tolower(getprojectname());
    var_319c560c51eba1e = var_c320d92a36781f14 + "<dev string:x71c>";

    if(issubstr(stringid, var_319c560c51eba1e)) {
      stringid = removesubstr(stringid, var_319c560c51eba1e);
    }

    text = stringid;
    var_a8cdb0aa83679f6e = function_b01a135275dc4983(var_be558c4e6c515d8f, var_b44f33df2238d0bb.size);
    text += function_fdddb5882e80bc5a(var_a8cdb0aa83679f6e + var_be558c4e6c515d8f, stringid.size);
    text += "<dev string:x73f>";
    state = var_2c0d9f904fcea6b5.state ?? "<dev string:x732>";
    text += state;
    text += function_fdddb5882e80bc5a(var_56b7561ca27ea4c9, state.size);
    text += "<dev string:x73f>";

    if(isDefined(var_2c0d9f904fcea6b5.var_102b4c59fb321c29)) {
      text_color = var_2c0d9f904fcea6b5.isplaying ? (0, 1, 0) : (1, 1, 0);
    } else {
      text_color = (1, 0, 0);
    }

    text_scale = getdvarfloat(@ "hash_ee119ecc3a6bd2c9");
    level debug::function_ce323c1a383e915(text, text_color, text_scale);
    level debug::function_ce323c1a383e915(var_430947b6c1e8dedd, text_color, text_scale);
  }

  function private function_fdddb5882e80bc5a(var_2b6277b123d1918, var_85f86ffffd4faf7) {
    text = "<dev string:x732>";

    for(i = 0; i < var_2b6277b123d1918 - var_85f86ffffd4faf7 + 1; i++) {
      text += "<dev string:x743>";
    }

    return text;
  }

  function private function_b01a135275dc4983(var_a2f13b0fbedc45b8, var_85f86ffffd4faf7) {
    var_6c9c1ac34286de5f = 0;
    var_791dc85b8b477a4 = 6;

    if(var_85f86ffffd4faf7 + var_791dc85b8b477a4 > var_a2f13b0fbedc45b8) {
      var_6c9c1ac34286de5f = var_85f86ffffd4faf7 + var_791dc85b8b477a4 - var_a2f13b0fbedc45b8;
    }

    return var_6c9c1ac34286de5f + 1;
  }

  function private function_65bf8e3351126797() {
    setdvarifuninitialized(@ "hash_ee119ecc3a6bd2c9", 1.25);
    scale = getdvarfloat(@ "hash_ee119ecc3a6bd2c9");
    scale += 0.25;
    scale = clamp(scale, 0.25, 3.75);
    setDvar(@ "hash_ee119ecc3a6bd2c9", scale);
  }

  function private function_13e80e427ca38aba() {
    setdvarifuninitialized(@ "hash_ee119ecc3a6bd2c9", 1.25);
    scale = getdvarfloat(@ "hash_ee119ecc3a6bd2c9");
    scale -= 0.25;
    scale = clamp(scale, 0.25, 3.75);
    setDvar(@ "hash_ee119ecc3a6bd2c9", scale);
  }

  function private function_e9a46932006a831b() {
    var_cf580a90fe9cec4d = (0, 0, 5);

    while(true) {
      foreach(var_2c0d9f904fcea6b5 in level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351) {
        stringid = var_2c0d9f904fcea6b5.script_string ?? var_2c0d9f904fcea6b5.script_scenescriptbundle;
        var_c320d92a36781f14 = tolower(getprojectname());
        var_319c560c51eba1e = var_c320d92a36781f14 + "<dev string:x71c>";

        if(issubstr(stringid, var_319c560c51eba1e)) {
          stringid = removesubstr(stringid, var_319c560c51eba1e);
        }

        if(isDefined(var_2c0d9f904fcea6b5.var_b409a727ea4063cc)) {
          print3d(var_2c0d9f904fcea6b5.origin + var_cf580a90fe9cec4d, stringid + "<dev string:x745>" + var_2c0d9f904fcea6b5.origin, (0, 1, 0), 1, 0.5);
          continue;
        }

        print3d(var_2c0d9f904fcea6b5.origin, stringid + "<dev string:x745>" + var_2c0d9f904fcea6b5.origin, (1, 0, 0), 1, 0.5);
      }

      waitframe();
    }
  }

  function private function_bfeab7d357aae994() {
    var_cf580a90fe9cec4d = (0, 0, 5);

    while(true) {
      foreach(var_2c0d9f904fcea6b5 in level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351) {
        if(isDefined(var_2c0d9f904fcea6b5.var_b409a727ea4063cc)) {
          stringid = var_2c0d9f904fcea6b5.script_string ?? var_2c0d9f904fcea6b5.script_scenescriptbundle;
          var_c320d92a36781f14 = tolower(getprojectname());
          var_319c560c51eba1e = var_c320d92a36781f14 + "<dev string:x71c>";

          if(issubstr(stringid, var_319c560c51eba1e)) {
            stringid = removesubstr(stringid, var_319c560c51eba1e);
          }

          print3d(var_2c0d9f904fcea6b5.origin + var_cf580a90fe9cec4d, stringid + "<dev string:x745>" + var_2c0d9f904fcea6b5.origin, (0, 1, 0), 1, 0.5);
        }
      }

      waitframe();
    }
  }

  function private function_b3c1b6b25aa6c12b() {
    while(true) {
      var_8e51d99478263b21 = utility::get_array_of_closest(level.players[0].origin, level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351, undefined, 3);

      foreach(var_2c0d9f904fcea6b5 in var_8e51d99478263b21) {
        if(isDefined(var_2c0d9f904fcea6b5.var_b409a727ea4063cc) && (isDefined(var_2c0d9f904fcea6b5.radius) || isDefined(var_2c0d9f904fcea6b5.var_e470bfcb4e99da5f["<dev string:x748>"]))) {
          range_struct = undefined;

          if(isDefined(var_2c0d9f904fcea6b5.var_e470bfcb4e99da5f["<dev string:x748>"]) && isDefined(var_2c0d9f904fcea6b5.var_e470bfcb4e99da5f["<dev string:x748>"][0].radius)) {
            range_struct = var_2c0d9f904fcea6b5.var_e470bfcb4e99da5f["<dev string:x748>"][0];
          }

          if(!isDefined(range_struct)) {
            range_struct = var_2c0d9f904fcea6b5;
          }

          ang_perc = int(range_struct.script_angle_max ?? 33);
          thread utility::function_dc36010b2b55e552(range_struct.origin, range_struct.radius, ang_perc, (1, 1, 1), 1, 0, 1);
          trigger_height = range_struct.origin[2] + (range_struct.height ?? range_struct.radius);
          cylinder_end = (range_struct.origin[0], range_struct.origin[1], trigger_height);
          thread debug::cylinder(range_struct.origin, cylinder_end, range_struct.radius, (1, 1, 1), 0.1);
        }
      }

      waitframe();
    }
  }

  # /