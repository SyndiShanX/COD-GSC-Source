/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ww_quest.gsc
***********************************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\crafting_table.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_weather_ash.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\loot\common_item_database.gsc;
#using script_5560f3066718e34c;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\anim\utility;
#using scripts\asm\asm;
#using scripts\asm\shared\mp\utility;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\supers;

#namespace namespace_3b23b231de663429;

function private autoexec __init__system__() {
  system::register(#"hash_bb48b0394380d8c5", #"zm_quest", &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function function_7cf8dacb278a2665() {
  if(!getdvarint(@ "hash_a848de4270c1778d", 0) || game_utility::function_21211f3255f8ea58()) {
    return;
  }

  level._effect["beam_capture"] = loadfxasset("vfx_sat_hornet_wwq_hair_beam");
  level utility::flag_wait("zm_quest_initialized");
  level.var_afc41a2d6e357a98 = zm_quest::get_quest(#"hash_bb48b0394380d8c5");
  level.var_3e5ca5a028ad7ad2 = spawnStruct();
  zm_quest::register_quest_step(#"hash_bb48b0394380d8c5", #"hash_b558f899bc689382", &function_b6562f5032f3dada, &function_cbc503a769bb3717);
  zm_quest::register_quest_step(#"hash_bb48b0394380d8c5", #"hash_4023588a60038bb1", &function_b6562e5032f3d8a7, &function_cbc504a769bb394a);
  zm_quest::register_quest_step(#"hash_bb48b0394380d8c5", #"hash_8b293adb2459f326", &function_b6562d5032f3d674, &function_cbc505a769bb3b7d);
  zm_quest::register_quest_step(#"hash_bb48b0394380d8c5", #"hash_d1d76ffd13697bac", &function_b6562c5032f3d441, &function_cbc4fea769bb2c18);
  zm_quest::register_quest_step(#"hash_bb48b0394380d8c5", #"capture_nekomata", &function_b6562b5032f3d20e, &function_cbc4ffa769bb2e4b);
  zm_quest::register_quest_step(#"hash_bb48b0394380d8c5", #"save_nekomata", &function_b6562a5032f3cfdb, &function_cbc500a769bb307e);
  equipment_mp::function_2e4e9b7492b36578("equip_carrier");
  level thread function_bfad22a0d43eb483();
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"wwq", &function_2eb45098b7a8810d);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"cat_cage", &function_26cd1565cc73c321);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"abom", &function_dfe492d5ff917b33);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"prints", &function_ffec2500434a13d);
}

function function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_a848de4270c1778d", 0)) {
    return;
  }
}

function function_bfad22a0d43eb483() {
  zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  function_1f2c696de7627167();
  function_c1e6e512afcfc27f();
  function_9a1f1850fb7b514b();
  level thread function_4a8655babd6afba8();
  level thread function_ee325cbc86d42594();
  level thread function_692d32354a003b2b();
  level thread function_99ad79b9bdbab5e8();
  level thread function_4093f994963436b7();
  level.var_30c6488505ccf63f = utility::getStructArray("nekomata_sleep");
  callback::add(#"player_used_item", &function_4fdaa33c0b4032c1);
  callback::add(#"hash_c4b3f6231bd9326d", &function_e56f21f226a4498b);
  level utility::flag_wait("power_on");
  level thread zm_quest::start_quest(#"hash_bb48b0394380d8c5");
  callback::add(#"hash_9456270bf9577eb1", &function_e50bcdcd85f38cc1);
  callback::add(#"hash_4cc399a485ab171d", &function_136fc86690f5969d);
  callback::add(#"hash_c677129e3ed530bc", &function_bf63101e04707fa7);
  callback::add(#"player_disconnect", &function_f4a8a2e11376936c);
  callback::add(#"player_death", &function_2b5b36568e9c1ed8);
  callback::add(#"player_laststand", &function_f89f89e6dc9178d3);
  level thread function_d5ca58ab02c4ccc6();
  level thread function_b3ab472670fb3e26();
}

function function_4093f994963436b7() {
  v_pos = (1629, -23222, 243);
  var_7c00f823b7c297d4 = createnavobstaclebybounds(v_pos, (35, 35, 1000), (0, 0, 0));
}

function function_27d080fec39a978f(v_start, v_end, var_51ef870503967f06, n_time) {
  self endon(#"death");
  var_c92fd117651f9a60 = vectortoangles(vectorNormalize(v_end - v_start));
  var_c92fd117651f9a60 = (0, var_c92fd117651f9a60[1], 0);
  self.var_8d21ca07b4ff1b6f.angles = var_c92fd117651f9a60;
  wait 1;
  self setscriptablepartstate("visual", "leap_in");
  var_af18b3855614b3a8 = (v_start + v_end) / 2 + (0, 0, var_51ef870503967f06);
  self.var_8d21ca07b4ff1b6f thread utility::function_8001268940441423(v_start, v_end, var_af18b3855614b3a8, n_time, undefined, 1);
  self.var_8d21ca07b4ff1b6f thread function_e59fbc19bb3045ac(n_time);
  wait n_time - 1.1;
  self setscriptablepartstate("visual", "leap_out");
  wait 1.1;
  self.var_8d21ca07b4ff1b6f utility::waittill_any_timeout(0.1, "off_bezier_curve");
  self.var_8d21ca07b4ff1b6f notify(#"landed");
  self.var_8d21ca07b4ff1b6f.angles = var_c92fd117651f9a60;
  self setscriptablepartstate("visual", "dropped");
  self notify(#"hash_68f470c65736b944");
}

function function_e59fbc19bb3045ac(n_time) {
  self endon(#"landed");
  wait n_time * 0.5;
  self rotateroll(35, 1);
  self waittill(#"rotatedone");
  self rotateroll(-35, 1);
}

function function_b6562f5032f3dada(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_3806b8f9be349f5f();
    level thread function_45c94bbda041a73f();

    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      function_ecc91637c2a6fbb1();
    }
  }

  level utility::flag_wait("completed_ww_step_1");
}

function function_cbc503a769bb3717(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level thread function_6d9de09fa10323a2();
    level thread function_953de7a335074995();
    level thread function_b258440d0df12de6();
  }

  level utility::flag_set("completed_ww_step_1");
}

function function_b6562e5032f3d8a7(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("completed_ww_step_2");
}

function function_cbc504a769bb394a(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level thread function_23cb600efa09b24f();
    level utility::flag_set("collect_figurine");
    level utility::flag_set("collect_karakuri");
    level utility::flag_set("collect_furin");
    level utility::flag_set("crafted_maneki");
    level utility::flag_set("maneki_acquired");

    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      function_ecc91637c2a6fbb1();
    }
  }

  level utility::flag_set("completed_ww_step_2");
}

function function_b6562d5032f3d674(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("completed_ww_step_3");
}

function function_cbc505a769bb3b7d(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("ash_start");
    level utility::flag_set("ash_end");
    level utility::flag_set("prints_revealed");
    level utility::flag_set("maneki_lured");
    level utility::flag_set("lava_molten");

    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      function_ecc91637c2a6fbb1();
    }

    level thread function_4c8e9b1bdb1459b4();
  }

  level utility::flag_set("completed_ww_step_3");
}

function function_b6562c5032f3d441(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_35f0dfe6dcbb5bac();
  }

  level utility::flag_wait("completed_ww_step_4");
}

function function_cbc4fea769bb2c18(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("abom_defeated");
    level utility::flag_set("nekomata_sleeping");

    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      function_ecc91637c2a6fbb1();
    }
  }

  level utility::flag_set("completed_ww_step_4");
}

function function_b6562b5032f3d20e(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_bcb7cc08c0dcc70b();
  } else if(!var_97787b06ac7d7c0f && isDefined(level.players[0])) {
    level.players[0] thread function_de6cc82acf1fe6ac();
  }

  level utility::flag_wait("completed_ww_step_5");
}

function function_cbc4ffa769bb2e4b(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("locate_nekomata");
    level utility::flag_set("capture_nekomata");

    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      function_ecc91637c2a6fbb1();
    }
  }

  if(var_97787b06ac7d7c0f) {
    level thread function_b24c44d67d8f8597();
  }

  level utility::flag_clear("block_ar");
  level utility::flag_set("completed_ww_step_5");
}

function function_b6562a5032f3cfdb(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("completed_ww_step_6");
}

function function_cbc500a769bb307e(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("feed_nekomata");
    level utility::flag_set("save_nekomata");
    level utility::flag_set("nekomata_acquired");

    if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f)) {
      level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f delete();
    }

    if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba)) {
      level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba freescriptable();
    }

    if(!var_97787b06ac7d7c0f) {
      if(isDefined(level.players[0])) {
        level.players[0] thread function_f384ed0aee9245af();
      }
    }
  }

  level utility::flag_clear("block_ar");
  level utility::flag_set("completed_ww_step_6");
}

function function_ecc91637c2a6fbb1() {
  if(!level utility::flag("completed_pap_step_7")) {
    return;
  }

  if(level utility::flag("completed_ww_step_6")) {
    return;
  }

  if(level utility::flag("ar_active")) {
    return;
  }

  if(!level utility::flag("phd_flop")) {
    var_df64b38670adf090 = utility::getStruct("cage_post");
    level thread zm_quest::update_guidance([[var_df64b38670adf090, 48]], #"hash_2801da15b5dfd6cf", #"hash_abfa8c8440616b3");
    return;
  }

  if(!level utility::flag("pickup_cage")) {
    level thread zm_quest::update_guidance([[level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae, 48]], #"hash_2801da15b5dfd6cf", #"pickup_cage");
    return;
  }

  if(!level utility::flag("drop_cage")) {
    level thread zm_quest::update_guidance([[level.var_34df41d75806f90e, 140]], #"hash_2801da15b5dfd6cf", #"drop_cage");
    return;
  }

  if(!level utility::flag("collect_figurine")) {
    level thread zm_quest::update_guidance([[level.var_3e5ca5a028ad7ad2.var_21139584162648a7, 16]], #"hash_2801da15b5dfd6cf", #"collect_figurine");
    return;
  }

  if(!level utility::flag("collect_furin")) {
    level thread zm_quest::update_guidance([[level.var_3e5ca5a028ad7ad2.var_dc9c886e24921184, 16]], #"hash_2801da15b5dfd6cf", #"collect_furin");
    return;
  }

  if(!level utility::flag("collect_karakuri")) {
    level thread zm_quest::update_guidance([[level.var_3e5ca5a028ad7ad2.var_68158fa8ec4e235a, 24]], #"hash_2801da15b5dfd6cf", #"collect_karakuri");
    return;
  }

  if(!level utility::flag("crafted_maneki")) {
    level thread zm_quest::update_guidance([[level.var_3e5ca5a028ad7ad2.var_13e1a61500d2e202.interact, 16]], #"hash_2801da15b5dfd6cf", #"hash_d1bb085f7d1ce0dd");
    return;
  }

  if(!level utility::flag("maneki_acquired")) {
    level thread zm_quest::update_guidance([[level.var_3e5ca5a028ad7ad2.var_13e1a61500d2e202.interact, 16]], #"hash_2801da15b5dfd6cf", #"hash_7c28718b49c884c9");
    return;
  }

  if(!level utility::flag("ash_start")) {
    level thread zm_quest::update_guidance([[level.var_afc41a2d6e357a98.var_93e395d51558319a]], #"hash_2801da15b5dfd6cf", #"hash_d05db07a69976dba");
    return;
  }

  if(!level utility::flag("ash_end")) {
    level thread zm_quest::update_guidance([[level.var_afc41a2d6e357a98.var_93e395d51558319a]], #"hash_2801da15b5dfd6cf", #"hash_4d0927b63f73e12f");
    return;
  }

  if(!level utility::flag("prints_revealed")) {
    level thread zm_quest::update_guidance([[level.var_afc41a2d6e357a98.var_93e395d51558319a], [level.var_afc41a2d6e357a98.var_93e395d51558319a, 0, level.var_e3c8731c458d8627]], #"hash_2801da15b5dfd6cf", #"hash_fa82bc13754e0699");
    return;
  }

  if(!level utility::flag("lava_molten")) {
    level thread zm_quest::update_guidance([[level.var_afc41a2d6e357a98.var_22de07ad7c5823c5, 16]], #"hash_2801da15b5dfd6cf", #"hash_5f2772f4a3663a13");
    return;
  }

  if(!level utility::flag("maneki_lured")) {
    level thread zm_quest::update_guidance([[level.var_afc41a2d6e357a98.var_22de07ad7c5823c5, 16]], #"hash_2801da15b5dfd6cf", #"hash_c4deea1f73cab6db");
    return;
  }

  if(!level utility::flag("abom_defeated")) {
    level thread zm_quest::update_guidance([[level.var_8b20e2541cec4ff6, 82]], #"hash_2801da15b5dfd6cf", #"hash_d1d76ffd13697bac");
    return;
  }

  if(!level utility::flag("nekomata_sleeping")) {
    level thread zm_quest::update_guidance(undefined, #"hash_2801da15b5dfd6cf", #"hash_2114a0ef9a40c071");
    return;
  }

  if(!level utility::flag("capture_nekomata")) {
    level thread zm_quest::update_guidance([[level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f, 16]], #"hash_2801da15b5dfd6cf", #"capture_nekomata");
    return;
  }

  if(!level utility::flag("feed_nekomata")) {
    level thread zm_quest::update_guidance([[level.var_6ad5ce6098db9099.var_254898f77e247928, 28]], #"hash_2801da15b5dfd6cf", #"feed_nekomata");
    return;
  }

  if(!level utility::flag("save_nekomata")) {
    level zm_quest::function_9f49b2a045ece8ae(level.var_6ad5ce6098db9099.var_254898f77e247928.n_hits, 1, #"hash_2801da15b5dfd6cf", #"save_nekomata");
    level thread zm_quest::update_guidance([[level.var_6ad5ce6098db9099.var_254898f77e247928, 28]], #"hash_2801da15b5dfd6cf", #"save_nekomata");
    return;
  }

  if(!level utility::flag("nekomata_acquired")) {
    level thread zm_quest::update_guidance([[level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f, 28]], #"hash_2801da15b5dfd6cf", #"hash_311981fe8cf142ec");
  }
}

function function_d5ca58ab02c4ccc6() {
  level.var_2893957a6bc9f49b = utility::getStructArray("lf_parent", "targetname");
  level.var_2893957a6bc9f49b[level.var_2893957a6bc9f49b.size] = utility::getStruct("border_lv");

  foreach(var_a316aeac0904096 in level.var_2893957a6bc9f49b) {
    var_a316aeac0904096.trigger = getEnt(var_a316aeac0904096.target, "targetname");
  }
}

function function_4a8655babd6afba8() {
  level endon(#"completed_pap_step_6");
  var_dc7256ad7676a59 = utility::getStructArray("cat_swim");
  var_2893957a6bc9f49b = utility::getStructArray("lf_parent", "targetname");

  foreach(var_2d22f399799b338c in var_dc7256ad7676a59) {
    foreach(var_a316aeac0904096 in var_2893957a6bc9f49b) {
      if(var_2d22f399799b338c.script_noteworthy == var_a316aeac0904096.script_noteworthy) {
        var_2d22f399799b338c.var_a316aeac0904096 = var_a316aeac0904096;
      }
    }
  }

  while(!level utility::flag("completed_pap_step_6")) {
    var_dc7256ad7676a59 = arrayrandomize(var_dc7256ad7676a59);

    for(i = 0; i < var_dc7256ad7676a59.size; i++) {
      var_dc7256ad7676a59[i] function_abf7d3852c128cc9();
      wait randomfloatrange(5, 8);
    }

    wait 1;
  }
}

function function_abf7d3852c128cc9() {
  self endon(#"hash_889dba652a45d47c");

  if(self.var_1705bbee73a2ffec) {
    return;
  }

  thread function_9e947c17653369ee();
  thread function_ce4d410edaac8e6f();
  self.var_63335e35a1f763ba = spawnscriptable(%"hash_31a17826198958f3", self.origin, self.angles);
  self.var_4df21a4fe911a5c1 = spawnscriptable(%"zm_sat_hornet_ww_vfx", self.origin, self.angles);
  waitframe();
  self.var_63335e35a1f763ba setscriptablepartstate("visual", "run");
  self.var_4df21a4fe911a5c1 setscriptablepartstate("visual", "lava_wake");
  waitframe();
  self.var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", self.origin, self.angles);
  self.var_707db66077138a3e = utility::spawn_model("tag_origin", self.origin, self.angles);
  waitframe();
  self.var_63335e35a1f763ba scriptablesetparententity(self.var_2b0c20cebe23ba0b);
  waitframe();
  self.var_4df21a4fe911a5c1 scriptablesetparententity(self.var_707db66077138a3e, (0, 0, 10));
  waitframe();
  self.var_707db66077138a3e linkTo(self.var_2b0c20cebe23ba0b);
  waitframe();
  n_speed = 35;
  var_be17fae8e83d6e7b = utility::getStruct(self.target);

  while(true) {
    var_b6081b1b6ba5e8b5 = distance2d(self.var_2b0c20cebe23ba0b.origin, var_be17fae8e83d6e7b.origin);
    n_time = var_b6081b1b6ba5e8b5 / n_speed;
    self.var_2b0c20cebe23ba0b moveTo(var_be17fae8e83d6e7b.origin, n_time);
    self.var_2b0c20cebe23ba0b rotateTo(var_be17fae8e83d6e7b.angles, n_time * 0.2);
    self.var_2b0c20cebe23ba0b waittill(#"movedone");

    if(isDefined(var_be17fae8e83d6e7b.target)) {
      var_be17fae8e83d6e7b = utility::getStruct(var_be17fae8e83d6e7b.target);
      continue;
    }

    function_a0565bbc8222f23f(self.var_63335e35a1f763ba);
    function_a0565bbc8222f23f(self.var_4df21a4fe911a5c1);
    function_a0565bbc8222f23f(self.var_707db66077138a3e);
    function_a0565bbc8222f23f(self.var_2b0c20cebe23ba0b);
    self notify(#"swim_done");
    break;
  }
}

function function_9e947c17653369ee() {
  self endon(#"swim_done");

  while(true) {
    if(self.var_a316aeac0904096.var_720d76073251b89a && isDefined(self)) {
      self notify(#"hash_889dba652a45d47c");

      if(isDefined(self.var_2b0c20cebe23ba0b)) {
        self.var_2b0c20cebe23ba0b movez(-100, 1);
        self.var_2b0c20cebe23ba0b waittill(#"movedone");
      }

      function_a0565bbc8222f23f(self.var_63335e35a1f763ba);
      function_a0565bbc8222f23f(self.var_4df21a4fe911a5c1);
      function_a0565bbc8222f23f(self.var_707db66077138a3e);
      function_a0565bbc8222f23f(self.var_2b0c20cebe23ba0b);
      self notify(#"swim_done");
    }

    wait 1;
  }
}

function function_ce4d410edaac8e6f() {
  self endon(#"swim_done");
  level utility::flag_wait("completed_pap_step_6");

  if(isDefined(self.var_2b0c20cebe23ba0b)) {
    self.var_2b0c20cebe23ba0b movez(-100, 1);
    self.var_2b0c20cebe23ba0b waittill(#"movedone");
  }

  function_a0565bbc8222f23f(self.var_63335e35a1f763ba);
  function_a0565bbc8222f23f(self.var_4df21a4fe911a5c1);
  function_a0565bbc8222f23f(self.var_707db66077138a3e);
  function_a0565bbc8222f23f(self.var_2b0c20cebe23ba0b);
  self notify(#"swim_done");
}

function function_ee325cbc86d42594() {
  level.var_3e5ca5a028ad7ad2.var_3f5a99125501442b = 0;
  var_df64b38670adf090 = utility::getStruct("cage_post");
  var_df64b38670adf090.var_c248546cf5d46a73 = utility::getStruct(var_df64b38670adf090.target);
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae = utility::spawn_model(%"sat_zm_cat_cage", var_df64b38670adf090.origin, var_df64b38670adf090.angles);
  level utility::flag_set("cage_ready");
}

function function_6d9de09fa10323a2() {
  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba)) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba freescriptable();
  }

  var_7be30511bb8d4ccf = utility::getStruct("wilson");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba = spawnscriptable(%"hash_31a17826198958f3", var_7be30511bb8d4ccf.origin, var_7be30511bb8d4ccf.angles);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f = utility::spawn_model("tag_origin", var_7be30511bb8d4ccf.origin, var_7be30511bb8d4ccf.angles);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::scriptable_setparententity(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f, (0, 0, 0), (0, 90, 0));

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae)) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f linkTo(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae);
  }
}

function function_3806b8f9be349f5f() {
  level utility::flag_wait("power_on");
  level utility::flag_wait("cage_ready");
  function_6d9de09fa10323a2();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "sit_cage");
  var_15b946c82750c4b7 = utility::getStruct("cage_hanger");
  var_a5ce53f004880651 = spawn("script_model", var_15b946c82750c4b7.origin);
  var_a5ce53f004880651 setscale(3);
  var_a5ce53f004880651 setModel("t10_vfx_debris_tools_nail_01");
  var_a5ce53f004880651.angles = var_15b946c82750c4b7.angles;
  var_171486dfccf667f1 = utility::getStruct("cage_linkto");
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", var_171486dfccf667f1.origin, var_171486dfccf667f1.angles);
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae linkTo(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.var_2b0c20cebe23ba0b);
  waitframe();
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.var_2b0c20cebe23ba0b thread function_83e59cd413296e6f();
  level utility::flag_set("cage_setup");
}

function function_83e59cd413296e6f() {
  level endon(#"phd_flop");

  for(n_count = 0; true; n_count = 0) {
    self rotateroll(10, 0.6, 0.2, 0.1);
    wait 0.55;
    self rotateroll(-10, 0.6, 0.2, 0.1);
    wait 0.55;
    n_count++;

    if(n_count == 2) {
      self playSound(#"evt_wwq_cage_jostle");
    }
  }
}

function function_e50bcdcd85f38cc1(params) {
  if(isDefined(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae) && distance2dsquared(self.origin, level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.origin) <= 90000 && !level utility::flag("phd_flop") && self.origin[2] < level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.origin[2] - 8) {
    level utility::flag_set("phd_flop");
    level thread function_87e39a3b40cac997();
  }
}

function function_87e39a3b40cac997() {
  var_df64b38670adf090 = utility::getStruct("cage_post");
  var_df64b38670adf090.var_c248546cf5d46a73 = utility::getStruct(var_df64b38670adf090.target);
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae utility::function_32b24db3127bff40("visual", "break");
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae unlink();
  waitframe();
  level thread function_ab01fabe4eec582a(var_df64b38670adf090.var_c248546cf5d46a73.origin);
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae rotateTo(var_df64b38670adf090.var_c248546cf5d46a73.angles, 0.8, 0.2);
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae moveTo(var_df64b38670adf090.var_c248546cf5d46a73.origin, 0.8, 0.2);
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae waittill(#"movedone");
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.var_2b0c20cebe23ba0b delete();
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae playSound(#"hash_3f8ca544a98b706f");
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae utility::function_32b24db3127bff40("visual", "impact");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "stand_cage");
  wait 1;
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae function_edd06abd7c26434a();
  wait 0.5;

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }
}

function function_ab01fabe4eec582a(v_pos) {
  wait 0.75;
  var_91cffc440e2463e = utility::getStructArray("cage_repos");
  a_players = getplayersinradius(v_pos, 60);

  foreach(player in a_players) {
    if(isDefined(player)) {
      player setOrigin(var_91cffc440e2463e[player getentitynumber()].origin);
    }
  }
}

function function_edd06abd7c26434a() {
  self.interact = interaction::register_interact(self.origin + (0, 0, 64), 64, &function_b24eae0a617c968, undefined, undefined, undefined, 1, undefined, 1);
  self.interact interaction::function_316e9b54139e4683(&function_b16e755fc855c0b2);
  self.interact linkTo(self);
  self.interact setuseprioritymax();
}

function function_b24eae0a617c968(player) {
  if(player.interactions_disabled || level.var_3e5ca5a028ad7ad2.var_3f5a99125501442b || !player function_cb3371acb48d259()) {
    return;
  }

  playsoundatpos(player.origin, #"evt_wwq_cage_pickup");
  player thread cage_carry();
  level.var_3e5ca5a028ad7ad2.var_3f5a99125501442b = 1;
  level utility::flag_set("pickup_cage");

  if(!level.var_777969319d8b23e0) {
    level.var_777969319d8b23e0 = 1;
    level thread function_3e09828e57f63911(player);
  }

  var_dea15b23e832f4be = utility::getStructArray("print_leap");

  foreach(s_drop in var_dea15b23e832f4be) {
    if(s_drop.script_noteworthy == "se") {
      level.var_34df41d75806f90e = s_drop;
    }
  }

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }
}

function private function_b16e755fc855c0b2(usable, player) {
  if(player.interactions_disabled || level.var_3e5ca5a028ad7ad2.var_3f5a99125501442b || !player function_cb3371acb48d259()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/WW_QUEST_PICK_UP", #type: "HINT_BUTTON"};
}

function function_cb3371acb48d259() {
  if(self.origin[2] > level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.origin[2] + 16 || self isjumping() || self issprinting() || self issprintsliding() || weapon::iskillstreakweapon(self.currentweapon)) {
    return false;
  }

  return true;
}

function cage_carry() {
  self.var_3f5a99125501442b = 1;
  function_6a50ec9e66020603(0);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "hidden");
  function_1fd23cb175a9dab9(1);
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae delete();

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.interact)) {
    level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.interact delete();
  }

  self playRumbleOnEntity("damage_heavy");
  self notifyonplayercommand("drop_cage_input", "+stance");
  self notifyonplayercommand("drop_cage_input", "+prone");
  self notifyonplayercommand("drop_cage_input", "+movedown");
  self setclientomnvar("ui_hud_carried_item_index", 8);
  self setclientomnvar("ui_hud_carried_item_count", 1);
  self setstance("stand");
  thread function_db342e77c894c481();
  thread function_d182a31e2e4851b1();
}

function function_6a50ec9e66020603(var_b0e144194be51c26) {
  val::set("cage_carry", "crouch", var_b0e144194be51c26);
  val::set("cage_carry", "gesture", var_b0e144194be51c26);
  val::set("cage_carry", "interactions", var_b0e144194be51c26);
  val::set("cage_carry", "allow_jump", var_b0e144194be51c26);
  val::set("cage_carry", "killstreaks", var_b0e144194be51c26);
  val::set("cage_carry", "melee", var_b0e144194be51c26);
  val::set("cage_carry", "prone", var_b0e144194be51c26);
  val::set("cage_carry", "sprint", var_b0e144194be51c26);
  val::set("cage_carry", "fire", var_b0e144194be51c26);
  val::set("cage_carry", "allow_scripted_bgb_use", var_b0e144194be51c26);

  if(var_b0e144194be51c26) {
    self enableoffhandweapons();
    return;
  }

  self disableoffhandweapons();
}

function function_1fd23cb175a9dab9(var_6a8390f12c65981d) {
  self endon(#"death");

  if(var_6a8390f12c65981d) {
    zm_utility::function_d47920bb0d5fa327("hornet_wwquest_cageswitch");
    zm_utility::function_92275a9d3969d91d();
    supers_mp::clearsuper(1, undefined, undefined, undefined, 1);
    weapon = weapon_utility::function_d2c8356dc369d9ce("sat_cat_cage_zm");
    self giveweapon(weapon);
    self switchtoweapon(weapon);
    self.var_238c6c98729d198d = self.var_9c6db090585d2df2;
    self.var_51f00190b08c44e0 = self.a_saved_weapons;
    return;
  }

  if(!self.inlaststand) {
    self giveweapon(level.defaultfist, undefined, 0, 0, 1, 1);
    self switchtoweaponimmediate(level.defaultfist);
    utility::waittill_any_timeout(1, "weapon_change");
    waitframe();

    if(isweapon(self.currentweapon) && !isnullweapon(self.currentweapon)) {
      self forceplaygestureviewmodel("t10_ges_offhand_1h_steerable_knife_toss");
    }

    waitframe();
    self takeweapon(level.defaultfist);
  } else {
    self waittill(#"last_stand_finished");
    self.var_9c6db090585d2df2 = self.var_238c6c98729d198d;
    self.a_saved_weapons = self.var_51f00190b08c44e0;
    self.var_238c6c98729d198d = undefined;
    self.var_51f00190b08c44e0 = undefined;
  }

  zm_utility::function_663d59490abc834f();
}

function function_62a37407fd347a7a(var_ba277e7621e74713 = 1) {
  self endon(#"death");
  v_pos = self.origin;
  v_ang = self.angles;
  level.var_3e5ca5a028ad7ad2.var_3f5a99125501442b = 0;

  if(var_ba277e7621e74713) {
    self.var_3f5a99125501442b = undefined;
    thread function_1fd23cb175a9dab9(0);
    self notifyonplayercommandremove("drop_cage_input", "+stance");
    self notifyonplayercommandremove("drop_cage_input", "+prone");
    self notifyonplayercommandremove("drop_cage_input", "+movedown");
    self setclientomnvar("ui_hud_carried_item_index", 8);
    self setclientomnvar("ui_hud_carried_item_count", 0);
    thread function_65bee0d289ac4437();
  }

  if(isDefined(v_pos) && isDefined(v_ang)) {
    level thread function_ae7e05c256a501fe(v_pos, v_ang);
  }
}

function function_ae7e05c256a501fe(v_pos, v_ang) {
  var_354e4af6c1a9498b = vectorNormalize(anglesToForward(v_ang)) * 100 + v_pos;
  v_start = v_pos + (0, 0, 48);
  var_354e4af6c1a9498b += (0, 0, 48);
  a_zombies = getaiarrayinradius(var_354e4af6c1a9498b, 250, "team_two_hundred");
  results = trace::ray_trace(v_start, var_354e4af6c1a9498b, a_zombies, undefined, 1);

  if(isDefined(results["position"]) && isDefined(results["surfacetype"]) && trace::ray_trace_passed(v_start, results["position"])) {
    if(distance2dsquared(results["position"], v_pos) >= distance2dsquared(var_354e4af6c1a9498b, v_pos) && results["surfacetype"] == "surftype_none") {
      v_ground_pos = utility::function_5918594658d3ffba(var_354e4af6c1a9498b, 40);

      if(isDefined(v_ground_pos)) {
        v_ground_pos = utility::drop_to_ground(v_ground_pos, 40);
      }
    }
  }

  v_start = vectorNormalize(anglestoright(v_ang)) * 8 + v_pos + (0, 0, 48);

  if(function_eebc26d3ebcc3852(v_ground_pos) && isDefined(v_ground_pos)) {
    if(v_ground_pos[2] > v_pos[2] + 80) {
      var_5c7cebcd003936e0 = function_f75ceeb835c1441d(v_pos, var_354e4af6c1a9498b, 32);
    } else {
      var_5c7cebcd003936e0 = v_ground_pos;
    }
  } else {
    var_5c7cebcd003936e0 = function_f75ceeb835c1441d(v_pos, var_354e4af6c1a9498b, 32);
  }

  waitframe();

  if(isDefined(var_5c7cebcd003936e0)) {
    level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae = utility::spawn_model(%"sat_zm_cat_cage", v_start, v_ang + (0, 90, 0));
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin = level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.origin + (0, 0, 5.5);
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.angles = level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.angles + (0, 180, 0);
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f linkTo(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae);
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "sit_cage");
    var_af18b3855614b3a8 = (v_start + var_5c7cebcd003936e0) / 2 + (0, 0, 50);
    level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae thread utility::function_8001268940441423(v_start, var_5c7cebcd003936e0, var_af18b3855614b3a8, 0.5, undefined, 1);
    level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae thread function_f502842f07d8daf8();
    level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae utility::waittill_any_timeout(0.6, "off_bezier_curve");
    waitframe();
    level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae solid();

    foreach(var_b201ffbe35ab99e7 in level.var_2893957a6bc9f49b) {
      if(isDefined(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae) && level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae istouching(var_b201ffbe35ab99e7.trigger)) {
        if(!var_b201ffbe35ab99e7.var_720d76073251b89a) {
          if(isDefined(var_b201ffbe35ab99e7.trigger.name)) {
            if(var_b201ffbe35ab99e7.trigger.name == "damage_trig_westbailey") {
              var_321ab01b0a71c1e8 = 10;
            } else if(var_b201ffbe35ab99e7.trigger.name == "damage_trig_secondbailey") {
              var_321ab01b0a71c1e8 = 2;
            } else {
              var_321ab01b0a71c1e8 = 4;
            }
          } else {
            var_321ab01b0a71c1e8 = 4;
          }

          level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae movez(var_321ab01b0a71c1e8, 0.05);
          level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae rotateroll(15, 0.05);
          level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae waittill(#"movedone");
          level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae function_f087ac54fd87cbfa(v_pos, v_ang, 1, var_321ab01b0a71c1e8);
          return;
        }
      }
    }

    if(!level utility::flag("drop_cage") && isDefined(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae)) {
      level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae function_f087ac54fd87cbfa(v_pos, v_ang, 0, var_321ab01b0a71c1e8);
    }
  }
}

function function_cf8a5b7d6fbcc3d2(var_5fb4fe43f49ba675, var_5aefb2099cdb9cc5) {
  v_up = var_5fb4fe43f49ba675 + (var_5fb4fe43f49ba675[0], var_5fb4fe43f49ba675[1], var_5fb4fe43f49ba675[2] + 20);

  for(i = 0; i < 20; i++) {
    v_up += (v_up[0], v_up[1], v_up[2] - i);

    if(ispointinvolume(v_up, var_5aefb2099cdb9cc5)) {
      return v_up;
    }
  }

  return var_5fb4fe43f49ba675;
}

function function_f502842f07d8daf8() {
  self endon(#"off_bezier_curve", #"death");

  while(true) {
    a_zombies = getaiarrayinradius(self.origin, 50, "team_two_hundred");

    for(i = 0; i < a_zombies.size; i++) {
      if(!isDefined(a_zombies[i].var_cbf08e4c1cdd8f47) && isDefined(a_zombies[i])) {
        a_zombies[i].var_cbf08e4c1cdd8f47 = 1;
        a_zombies[i] dodamage(15, self.origin, self);
        a_zombies[i] thread zombie_knockdown::function_6fc167d4a3590991(self.origin);
        a_zombies[i] thread function_3c9de0b735fe260e();
      }

      waitframe();
    }

    waitframe();
  }
}

function function_3c9de0b735fe260e() {
  self endon(#"death");
  wait 1;
  self.var_cbf08e4c1cdd8f47 = undefined;
}

function function_eebc26d3ebcc3852(v_pos) {
  return zone_manager::function_65305a611c6226d9(v_pos);
}

function function_f07912223414a850(v_pos) {
  level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.angles = (0, 0, 0);
  var_49d8c523e3e822b5 = vectorNormalize(anglesToForward(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.angles)) * 7 + level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.origin;
  var_9bce021147990610 = vectorNormalize(anglestoright(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.angles)) * 10 + level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.origin;
  var_9860c5ddeb8fe37 = utility::groundpos(var_49d8c523e3e822b5);
  var_ff775e89890090e4 = utility::groundpos(var_9bce021147990610);
  utility::spawn_model(%"hash_14a43cd5aa21998c", var_9860c5ddeb8fe37, level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.angles);
  utility::spawn_model(%"hash_14a43cd5aa21998c", var_ff775e89890090e4, level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.angles);
  var_47c8be68532c6813 = function_6973eb1a1c72e7de(v_pos, var_49d8c523e3e822b5);
  var_47c8bf68532c6a46 = function_6973eb1a1c72e7de(v_pos, var_9bce021147990610);
  return (var_47c8be68532c6813, 0, var_47c8bf68532c6a46);
}

function function_6973eb1a1c72e7de(v_pos, var_2a6788a28416ced1) {
  var_dc0b08bf265f7d84 = v_pos - (var_2a6788a28416ced1[0], var_2a6788a28416ced1[1], v_pos[2]);
  v_delta = v_pos - var_2a6788a28416ced1;
  var_4df7db8d01e4372c = vectordot(var_dc0b08bf265f7d84, v_delta);
  var_c5bb925b7396cfcc = length(var_dc0b08bf265f7d84);
  var_c5bb955b7396d665 = length(v_delta);
  v_ang = acos(var_4df7db8d01e4372c / abs(var_c5bb925b7396cfcc) * abs(var_c5bb955b7396d665));
  return v_ang;
}

function function_65bee0d289ac4437() {
  self endon(#"death");

  while(self stancebuttonPressed()) {
    waitframe();
  }

  waitframe();
  function_6a50ec9e66020603(1);
}

function function_f087ac54fd87cbfa(v_pos, v_ang, var_ea2f34dea101e373 = 0, var_321ab01b0a71c1e8) {
  self notify(#"hash_7bd74c342eb7e90d");
  self endon(#"hash_7bd74c342eb7e90d");

  if(var_ea2f34dea101e373) {
    v_pos = function_c2aa84d816d1dd8b(v_pos, v_ang, 60);
    playsoundatpos(self.origin, #"hash_d25a77e1a1810b8e");
    level utility::flag_set("pickup_cage");
    level utility::flag_set("drop_cage");
    level utility::flag_set("completed_ww_step_1");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::function_ad7936cf139a7fd7(10);
    }

    wait 0.5;
    utility::function_32b24db3127bff40("visual", "sink");
    self rotatepitch(25, 1);
    self movez(-40, 2.5);
    wait 0.5;
    a_players = getplayersinradius(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin, 1000);

    if(isDefined(a_players) && a_players.size) {
      player = function_47c86977a18df38b(a_players, level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin);

      if(isDefined(player)) {
        player thread zm_vo::function_8c1a12974bd11f01("hornet_hw1_place_cage");
      }
    }

    self waittill(#"movedone");
    v_start = self.origin;
    level thread function_953de7a335074995();
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f thread function_f0ece3819a8e3421(v_start, v_pos, var_321ab01b0a71c1e8);
    zm_quest::function_317ab028e5aff982();
    return;
  }

  playsoundatpos(self.origin, #"evt_wwq_cage_drop");
  function_edd06abd7c26434a();
  level utility::flag_clear("pickup_cage");
  thread function_7401ed30e32f7bd2(v_pos, v_ang);
  thread function_423ae5a84d6b4947();
  thread function_b6334c7e3c00e6c5();
  wait 0.25;

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }
}

function function_b6334c7e3c00e6c5() {
  var_89d17147d5f4aec7 = createnavobstaclebyent(self);
  level utility::flag_wait("pickup_cage");
  destroynavobstacle(var_89d17147d5f4aec7);
}

function function_423ae5a84d6b4947() {
  level endon(#"pickup_cage", #"drop_cage");
  self endon(#"death");

  while(true) {
    foreach(player in level.players) {
      if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player) && player istouching(self) && player.origin[2] > self.origin[2] + 8) {
        var_408e0c7d8bfc99ad = utility::function_8ae0ea62537eafc5(self.origin, 20, 0);
        v_pos = getclosestpointonnavmesh(var_408e0c7d8bfc99ad);

        if(isDefined(v_pos) && function_eebc26d3ebcc3852(v_pos)) {
          if(isDefined(player)) {
            player setOrigin(var_408e0c7d8bfc99ad);
          }
        }
      }
    }

    wait 0.5;
  }
}

function function_7401ed30e32f7bd2(v_pos, v_ang) {
  level endon(#"pickup_cage", #"sinking", #"drop_cage");
  var_5fb4fe43f49ba675 = self.origin + (0, 0, -20);

  while(true) {
    foreach(var_b201ffbe35ab99e7 in level.var_2893957a6bc9f49b) {
      if(ispointinvolume(var_5fb4fe43f49ba675, var_b201ffbe35ab99e7.trigger)) {
        if(!var_b201ffbe35ab99e7.var_720d76073251b89a) {
          thread function_f087ac54fd87cbfa(v_pos, v_ang, 1);
          level notify(#"sinking");
        }
      }
    }

    wait 0.5;
  }
}

function function_db342e77c894c481() {
  self endon(#"death", #"cage_dropped");

  while(true) {
    self waittill(#"drop_cage_input");

    if(self isonascender() || !self isonground() || self isonladder() || self isjumping() || self ishighjumping() || self.var_d1c4c78b9fb7d153) {
      continue;
    }

    if(isDefined(self.var_3f5a99125501442b)) {
      function_62a37407fd347a7a();
    }
  }
}

function function_953de7a335074995() {
  level utility::flag_wait("cage_ready");
  wait 0.1;

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.interact)) {
    level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae.interact delete();
  }

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae)) {
    level.var_3e5ca5a028ad7ad2.var_3d521e9563c257ae delete();
  }
}

function function_f0ece3819a8e3421(v_start, v_pos, var_321ab01b0a71c1e8) {
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba endon(#"death");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba thread function_732986ffa92a09cc(v_start, v_pos, var_321ab01b0a71c1e8);
  thread function_9d5b19cafae53641();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba waittill(#"swim");
  thread function_1028d182f8975a3c();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba waittill(#"hash_5ef30d54ba07c88c");

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }
}

function function_732986ffa92a09cc(v_start, v_pos, var_321ab01b0a71c1e8) {
  self.var_8d21ca07b4ff1b6f unlink();
  waitframe();
  var_8cac7bf9247561a8 = utility::getStructArray("swim", "script_label");
  var_1eec2302f3401d94 = function_47c86977a18df38b(var_8cac7bf9247561a8, self.origin);
  var_7b660b5aefa25964 = var_1eec2302f3401d94.origin[2] - 4 - v_start[2];
  var_c92fd117651f9a60 = vectortoangles(vectorNormalize(v_pos - v_start));
  var_c92fd117651f9a60 = (0, var_c92fd117651f9a60[1], 0);
  self.var_8d21ca07b4ff1b6f.angles = var_c92fd117651f9a60;
  self setscriptablepartstate("visual", "flail");
  self.var_8d21ca07b4ff1b6f rotatepitch(-60, 0.05);
  waitframe();
  self.var_8d21ca07b4ff1b6f movez(var_7b660b5aefa25964, 2);
  self.var_8d21ca07b4ff1b6f waittill(#"movedone");
  wait 1;
  self setscriptablepartstate("visual", "run");
  self.var_4df21a4fe911a5c1 = spawnscriptable(%"zm_sat_hornet_ww_vfx", self.origin, self.angles);
  waitframe();
  self.var_4df21a4fe911a5c1 setscriptablepartstate("visual", "lava_wake");
  self.var_4df21a4fe911a5c1 scriptablesetparententity(self.var_8d21ca07b4ff1b6f, (0, 0, 10));

  if(isDefined(var_1eec2302f3401d94.target)) {
    var_1eec2302f3401d94 = utility::getStruct(var_1eec2302f3401d94.target);
  } else {
    self.var_8d21ca07b4ff1b6f movez(var_7b660b5aefa25964 * -1, 1);
    self.var_8d21ca07b4ff1b6f waittill(#"movedone");
    self notify(#"swim");
    function_a0565bbc8222f23f(self.var_4df21a4fe911a5c1);
    self function_da3bdbe814b866ea();
    self notify(#"hash_5ef30d54ba07c88c");
    self setscriptablepartstate("visual", "hidden");
    return;
  }

  n_speed = 50;
  self notify(#"swim");

  while(true) {
    var_b6081b1b6ba5e8b5 = distance2d(self.var_8d21ca07b4ff1b6f.origin, var_1eec2302f3401d94.origin);
    n_time = var_b6081b1b6ba5e8b5 / n_speed;
    self.var_8d21ca07b4ff1b6f moveTo(var_1eec2302f3401d94.origin, n_time);
    self.var_8d21ca07b4ff1b6f rotateTo(var_1eec2302f3401d94.angles + (0, -90, 0), n_time * 0.2);
    self.var_8d21ca07b4ff1b6f waittill(#"movedone");

    if(isDefined(var_1eec2302f3401d94.target)) {
      var_1eec2302f3401d94 = utility::getStruct(var_1eec2302f3401d94.target);
      continue;
    }

    function_a0565bbc8222f23f(self.var_4df21a4fe911a5c1);
    self function_da3bdbe814b866ea();
    self.var_8d21ca07b4ff1b6f movez(var_7b660b5aefa25964 * -1, 1);
    self.var_8d21ca07b4ff1b6f waittill(#"movedone");
    break;
  }

  self notify(#"hash_5ef30d54ba07c88c");
  self setscriptablepartstate("visual", "hidden");
}

function function_1028d182f8975a3c() {
  self endon(#"death");
  level utility::flag_set("twins_dialogue_playing");
  dialogue::say(#"hash_e3fd6dc33a74aed", 99, 0, 0, 1.5);
  wait 1;
  a_players = getplayersinradius(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin, 1000);

  if(isDefined(a_players) && a_players.size) {
    player = function_47c86977a18df38b(a_players, level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin);

    if(isDefined(player)) {
      player thread zm_vo::function_8c1a12974bd11f01("hornet_hw1_free_nekomata_response");
    }
  }

  level utility::flag_clear("twins_dialogue_playing");
}

function function_9d5b19cafae53641() {
  self endon(#"death");
  wait 3;
  self playsoundonmovingent(#"hash_616b0c9703c577a4");
}

function function_3417e8dd47303c9e(v_start, v_end) {
  self endon(#"hash_426b0d1f069b6bfb");
  v_offset = (0, 0, 0);
  v_ang = vectortoangles(v_end - v_start + v_offset);
  self setscriptablepartstate("visual", "run");
  self.var_8d21ca07b4ff1b6f rotateTo(v_ang, 0.25);
  wait 0.2;
  thread function_b6ad9ae0dacb7772();
  var_5e29f7a2306a2b69 = findpathcustom(v_start, v_end);

  for(i = 1; i < var_5e29f7a2306a2b69.size; i++) {
    var_b6081b1b6ba5e8b5 = distance2d(var_5e29f7a2306a2b69[i], self.var_8d21ca07b4ff1b6f.origin);
    n_time = var_b6081b1b6ba5e8b5 / 120;

    if(n_time <= 0.1) {
      n_time = 0.1;
    }

    var_44616205278e62f2 = var_5e29f7a2306a2b69[i] + (0, 0, 0);
    var_ebf8d9f8f0a6b5f = distance2d(var_44616205278e62f2, self.var_8d21ca07b4ff1b6f.origin);
    n_time = var_ebf8d9f8f0a6b5f / 120;

    if(n_time <= 0.1) {
      n_time = 0.1;
    }

    v_ang = vectortoangles(var_44616205278e62f2 - self.var_8d21ca07b4ff1b6f.origin);
    self.var_8d21ca07b4ff1b6f rotateTo(v_ang + v_offset, n_time * 0.25);
    self.var_8d21ca07b4ff1b6f moveTo(var_44616205278e62f2, n_time);
    self.var_8d21ca07b4ff1b6f waittill(#"movedone");
  }

  self notify(#"hash_426b0d1f069b6bfb");
}

function function_7f0c92ca048bfa7e(var_be17fae8e83d6e7b) {
  self endon(#"hash_426b0d1f069b6bfb", #"turned");
  v_offset = (0, -90, 0);
  var_e356b6c51eb4ed14 = 20;

  while(true) {
    var_b6081b1b6ba5e8b5 = distance2d(self.origin, var_be17fae8e83d6e7b.origin);

    if(var_b6081b1b6ba5e8b5 <= var_e356b6c51eb4ed14) {
      self rotateTo(var_be17fae8e83d6e7b.angles + v_offset, 0.2);
      self notify(#"turned");
    }

    wait 0.1;
  }
}

function function_b258440d0df12de6() {
  level utility::flag_wait("power_on");
  level utility::flag_wait("maneki_neko_ready");

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f)) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f unlink();
  }

  level utility::flag_set("phd_flop");
  level utility::flag_set("pickup_cage");
  level utility::flag_set("drop_cage");

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }

  wait 0.5;

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba) && !level utility::flag("nekomata_sleeping")) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "hidden");
  }
}

function function_c1e6e512afcfc27f() {
  var_e6256cded2ef17a9 = utility::array_random(utility::getStructArray("hornet_ww_figurine"));
  var_d8c1059a1d133604 = utility::array_random(utility::getStructArray("hornet_ww_karakuri"));
  var_8d4bdc8b3df22e66 = utility::array_random(utility::getStructArray("hornet_ww_furin"));
  var_8c6af4441aab050c = utility::getStruct("hornet_ww_table");
  var_891aef1cc0bd2103 = utility::getStruct("hornet_ww_table_interact");
  level.var_afc41a2d6e357a98.var_8549d09a1a0329da = 0;
  function_1ce0229da9638e05("figurine", var_e6256cded2ef17a9.origin, var_e6256cded2ef17a9.angles);
  function_1ce0229da9638e05("furin", var_8d4bdc8b3df22e66.origin, var_8d4bdc8b3df22e66.angles);
  function_1ce0229da9638e05("automaton", var_d8c1059a1d133604.origin, var_d8c1059a1d133604.angles);
  level.var_3e5ca5a028ad7ad2.var_13e1a61500d2e202 = utility::spawn_model(%"hash_16e88147aa43f786", var_8c6af4441aab050c.origin, var_8c6af4441aab050c.angles);
  level.var_3e5ca5a028ad7ad2.var_13e1a61500d2e202.interact = interaction::register_interact(var_891aef1cc0bd2103.origin, 40, &function_7e027038a13d9667, undefined, undefined, undefined, 1, undefined, 1);
  level.var_3e5ca5a028ad7ad2.var_13e1a61500d2e202.interact interaction::function_316e9b54139e4683(&function_12c1b304909f1df3);
  level.var_3e5ca5a028ad7ad2.var_13e1a61500d2e202.interact.var_b603a7fc89cd1871 = "table";
  level utility::flag_set("maneki_neko_ready");
}

function function_1ce0229da9638e05(var_b603a7fc89cd1871, v_pos, v_ang) {
  if(var_b603a7fc89cd1871 == "figurine" && !zm_quest::function_73720cdf21c3cfd7(#"hash_bb48b0394380d8c5", #"maneki")) {
    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      itembundle = getscriptbundle(%"hash_637da351ef2df62a");
    } else {
      itembundle = getscriptbundle(%"hash_451850d90efb6001");
    }
  } else if(var_b603a7fc89cd1871 == "automaton" && !zm_quest::function_73720cdf21c3cfd7(#"hash_bb48b0394380d8c5", #"hash_217aec971fb99631")) {
    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      itembundle = getscriptbundle(%"hash_1f5cdc23acfafabf");
    } else {
      itembundle = getscriptbundle(%"hash_7b49677981c2c2c6");
    }
  } else if(var_b603a7fc89cd1871 == "furin" && !zm_quest::function_73720cdf21c3cfd7(#"hash_bb48b0394380d8c5", #"Furin")) {
    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      itembundle = getscriptbundle(%"hash_17e40470096b5427");
    } else {
      itembundle = getscriptbundle(%"hash_5665faf5d174afde");
    }
  }

  if(isDefined(itembundle)) {
    spawnoptions = common_item::function_bc5ff2958b71a708(v_pos, v_ang);
    spawnoptions.critical = 1;
    spawnoptions.var_fd47e835523b473f = 1;
    positioningdata = common_item::function_b4bee4333994e45a(v_pos, v_ang);
    item = common_item::function_2352d25db9e97696(itembundle, 1, positioningdata, spawnoptions);

    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      item setscriptablepartstate("zmloot_quest_hornet_ww_" + var_b603a7fc89cd1871 + "_lootcard", "visible_directed");
    } else {
      item setscriptablepartstate("zmloot_quest_hornet_ww_" + var_b603a7fc89cd1871, "visible_standard");
    }

    if(var_b603a7fc89cd1871 == "figurine") {
      level.var_3e5ca5a028ad7ad2.var_21139584162648a7 = item;
      return;
    }

    if(var_b603a7fc89cd1871 == "furin") {
      level.var_3e5ca5a028ad7ad2.var_dc9c886e24921184 = item;
      return;
    }

    if(var_b603a7fc89cd1871 == "automaton") {
      level.var_3e5ca5a028ad7ad2.var_68158fa8ec4e235a = item;
    }
  }
}

function private function_12c1b304909f1df3(usable, player) {
  if(player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  if(usable.var_b603a7fc89cd1871 == "table") {
    if(!level utility::flag("collect_figurine") || !level utility::flag("collect_karakuri") || !level utility::flag("collect_furin")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/WW_QUEST_NEED_ITEMS", #type: "HINT_NOBUTTON"};
    } else if(!level utility::flag("crafted_maneki")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/WW_QUEST_CRAFT_INTERACT", #type: "HINT_BUTTON"};
    } else if(player weapon::getequipmentammo("equip_attractor")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/WW_QUEST_INVENTORY_FULL", #type: "HINT_NOBUTTON"};
    } else if(level utility::flag("crafted_maneki") && level utility::flag("maneki_acquired")) {
      return function_4fea12fd22086dcb(player);
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
    }
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/WW_QUEST_PICK_UP", #type: "HINT_BUTTON"};
}

function private function_7e027038a13d9667(player) {
  if(level.var_afc41a2d6e357a98.var_8549d09a1a0329da < 3 || level utility::flag("craft_cooldown") || player.interactions_disabled || self.var_41ee188bd6fdabde) {
    return;
  }

  if(!level utility::flag("crafted_maneki")) {
    self.var_41ee188bd6fdabde = 1;
  }

  if(level utility::flag("nya_needs_crafting")) {
    player playrumblelooponentity("low_highfreq");
    params = {
      #var_ab427d3665ee48f7: 0, #var_53e80457bcd11c41: self, #var_c606ae2ef145f67e: &"hash_13f1ab4a9bad547b", #use_object: self, #hold_time: 5, #var_d7c6a535c5ff30e1: #"hash_7a4be9bbf8b8856b"};
    result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);

    if(result) {
      if(!level utility::flag("nya_crafted")) {
        level utility::flag_set("nya_crafted");
        level utility::flag_clear("nya_needs_crafting");
      }

      function_9240b63fce790d59(1);
    }

    if(isalive(player)) {
      player stoprumble("low_highfreq");
    }

    return;
  }

  if(level utility::flag("crafted_maneki")) {
    if(level utility::flag("maneki_acquired")) {
      var_bcfe0ed5ba4c9e74 = level.var_cbb4e23ce86f290a.var_f11ef9f21f5bf1da ?? 500;

      if(player weapon::getequipmentammo("equip_attractor")) {
        return;
      } else if(player currency::attempt_purchase(#"salvage", var_bcfe0ed5ba4c9e74, 1, 0, #"hash_72ba03b70615ed86")) {
        item_bundle_name = common_item_database::function_a4f0a21951180013("equip_attractor");

        if(isDefined(item_bundle_name)) {
          player crafting_table::function_6da43ede35295d5b("equip_attractor", "secondary");
        }
      } else {
        return;
      }
    }

    return;
  }

  player playrumblelooponentity("low_highfreq");
  params = {
    #var_ab427d3665ee48f7: 1, #var_53e80457bcd11c41: self, #var_c606ae2ef145f67e: &"ZM_SAT_HORNET_POST/WW_QUEST_CRAFT_PROGRESS", #use_object: self, #hold_time: 5, #var_d7c6a535c5ff30e1: #"hash_11330aac0bdfd672"};
  result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);

  if(result) {
    if(!level utility::flag("crafted_maneki")) {
      level utility::flag_set("crafted_maneki");
    }

    function_9240b63fce790d59();

    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      function_ecc91637c2a6fbb1();
    }

    self.var_41ee188bd6fdabde = undefined;
  } else {
    self.var_41ee188bd6fdabde = undefined;
  }

  if(isalive(player)) {
    player stoprumble("low_highfreq");
  }
}

function private function_4fea12fd22086dcb(player) {
  var_bcfe0ed5ba4c9e74 = level.var_cbb4e23ce86f290a.var_f11ef9f21f5bf1da ?? 500;
  obj = {
    #icon: "sat_ui_icon_zm_support_beckoning_cat", #var_d3e5c3e8160e26e1: var_bcfe0ed5ba4c9e74, #var_776a268784e089af: &"shared_hintstrings/cost_salvage", #description: &"ZM_SAT_HORNET_POST/WW_QUEST_MANEKI_NEKO_PURCHASE", #title: &"ZM_SAT_HORNET_POST/WW_QUEST_MANEKI_NEKO", #buttoncallout: &"shared_hintstrings/hint_buy", #type: "HINT_BUTTON"};

  if(level utility::flag("craft_cooldown")) {
    obj.description = &"shared_hintstrings/trap_cooldown_hint";
    obj.interactable = 0;
    return obj;
  }

  if(player currency::function_a1686337d9f29f1f(#"salvage", var_bcfe0ed5ba4c9e74)) {
    return obj;
  }

  obj.description = &"shared_hintstrings/not_enough_salvage";
  obj.var_776a268784e089af = &"shared_hintstrings/cost_salvage_not_enough";
  obj.interactable = 0;
  return obj;
}

function craft_cooldown() {
  level utility::flag_set("craft_cooldown");
  wait 30;
  level utility::flag_clear("craft_cooldown");
}

function function_9240b63fce790d59(var_4007b4bdf4d495ec = 0) {
  var_c5fb7b9c0ca383b7 = utility::getStruct("hornet_ww_crafted_item");
  var_8a61d4195b4b6e64 = getscriptbundle("itemspawnentry:zm_sat_item_tactical_maneki_neko");
  spawnoptions = common_item::function_bc5ff2958b71a708(var_c5fb7b9c0ca383b7.origin, var_c5fb7b9c0ca383b7.angles);
  spawnoptions.var_fd47e835523b473f = 1;
  var_e32fed8cd3e8861a = spawnscriptable("zm_sat_hornet_ww_vfx", var_c5fb7b9c0ca383b7.origin + (0, 0, 2.5), var_c5fb7b9c0ca383b7.angles);
  var_e32fed8cd3e8861a setscriptablepartstate("visual", "maneki_spawn");
  waitframe();
  var_7e03606c14a6558a = common_item::items_spawnitemfromscriptable(var_8a61d4195b4b6e64.scriptable, undefined, spawnoptions);

  if(var_4007b4bdf4d495ec && var_7e03606c14a6558a) {
    var_7e03606c14a6558a setscriptablepartstate("zmloot_sat_offhand_maneki_neko", "glow");
  }

  foreach(player in level.players) {
    player utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_hornet_artifact_2");
  }

  wait 0.5;
  var_e32fed8cd3e8861a freescriptable();
}

function function_9a4d0ba32b118c59(player) {
  level thread craft_cooldown();
  player crafting_table::function_6da43ede35295d5b("equip_attractor", "secondary");
  self.var_b405cdc1bb8788a6 delete();
  self delete();
}

function private function_4fdaa33c0b4032c1(params) {
  if(!issubstr(params.itembundle.ref, "sat_zm_quest_hornet_figurine") && !issubstr(params.itembundle.ref, "sat_zm_quest_hornet_automaton") && !issubstr(params.itembundle.ref, "sat_zm_quest_hornet_furin")) {
    return;
  }

  if(issubstr(params.itembundle.ref, "sat_zm_quest_hornet_figurine")) {
    playsoundatpos(params.item.origin, #"evt_wwq_maneki_pickup");
    level utility::flag_set("collect_figurine");
    level.var_afc41a2d6e357a98.var_8549d09a1a0329da++;
    zm_quest::function_b57dfe9625966b0b(#"wwq", 0, #"hash_e1881bd4bcbeb80e", 1);
    zm_quest::function_55fa563df88a2834(#"wwq", #"hash_e1881bd4bcbeb80e", 1, self);
    wait 0.5;
    thread zm_vo::function_8c1a12974bd11f01("hornet_hw1_pick_up_figurine", #"bc_flavor_player_positive");
  } else if(issubstr(params.itembundle.ref, "sat_zm_quest_hornet_automaton")) {
    playsoundatpos(params.item.origin, #"hash_840ba21156acedb2");
    level utility::flag_set("collect_karakuri");
    level.var_afc41a2d6e357a98.var_8549d09a1a0329da++;
    zm_quest::function_b57dfe9625966b0b(#"wwq", 0, #"hash_cb32d9e98e43f5d", 1);
    zm_quest::function_55fa563df88a2834(#"wwq", #"hash_cb32d9e98e43f5d", 1, self);
    wait 0.5;
    thread zm_vo::function_8c1a12974bd11f01("hornet_hw1_pick_up_karakuri", #"bc_flavor_player_positive");
  } else if(issubstr(params.itembundle.ref, "sat_zm_quest_hornet_furin")) {
    playsoundatpos(params.item.origin, #"hash_e528099dee66e64e");
    level utility::flag_set("collect_furin");
    level.var_afc41a2d6e357a98.var_8549d09a1a0329da++;
    zm_quest::function_b57dfe9625966b0b(#"wwq", 0, #"hash_41929f3ebd40a391", 1);
    zm_quest::function_55fa563df88a2834(#"wwq", #"hash_41929f3ebd40a391", 1, self);
    wait 0.5;
    thread zm_vo::function_8c1a12974bd11f01("hornet_hw1_pick_up_furin", #"bc_flavor_player_positive");
  }

  if(level utility::flag("power_on")) {
    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      function_ecc91637c2a6fbb1();
    }
  }
}

function function_3adc6f07c6721115() {
  function_a0565bbc8222f23f(level.var_3e5ca5a028ad7ad2.var_21139584162648a7);
  function_a0565bbc8222f23f(level.var_3e5ca5a028ad7ad2.var_68158fa8ec4e235a);
  function_a0565bbc8222f23f(level.var_3e5ca5a028ad7ad2.var_dc9c886e24921184);
}

function function_a0565bbc8222f23f(ent) {
  if(isDefined(ent)) {
    if(isent(ent)) {
      ent delete();
      return;
    }

    ent freescriptable();
  }
}

function function_3338d439812d6391() {
  level endon(#"game_ended", #"completed_ww_step_3");
  var_15f5536ed05dd399 = utility::getStructArray("escape_pt");
  var_bf44921702499eb4 = function_47c86977a18df38b(var_15f5536ed05dd399, level.var_afc41a2d6e357a98.var_796de1b6e84c411f.origin);
  var_8a93c8d541818cdf = spawnscriptable(%"hash_24d65acbbfd880a7", var_bf44921702499eb4.origin, var_bf44921702499eb4.angles);
  var_8a93c8d541818cdf utility::function_32b24db3127bff40("visual", "print_reveal");
  var_8a93c8d541818cdf thread delete_after_time(3);
  self.var_8d21ca07b4ff1b6f.origin = var_bf44921702499eb4.origin;
  self setscriptablepartstate("visual", "run");
  var_be17fae8e83d6e7b = utility::getStruct(var_bf44921702499eb4.target);

  while(true) {
    thread function_b6ad9ae0dacb7772();
    self.var_8d21ca07b4ff1b6f function_40efcdc7476a6f67(self.origin, var_be17fae8e83d6e7b.origin, 150, 10);
    var_be17fae8e83d6e7b = utility::getStruct(var_be17fae8e83d6e7b.target);

    if(level utility::flag("ash_ending")) {
      break;
    }
  }

  var_15f5536ed05dd399 = utility::getStructArray("escape_pt");
  var_bf44921702499eb4 = function_47c86977a18df38b(var_15f5536ed05dd399, self.origin);
  thread function_b6ad9ae0dacb7772();
  self.var_8d21ca07b4ff1b6f function_40efcdc7476a6f67(self.origin, var_bf44921702499eb4.origin, 150, 10);
  utility::function_32b24db3127bff40("visual", "hidden");
}

function function_b3ab472670fb3e26() {
  if(level utility::flag("prints_revealed")) {
    return;
  }

  level endon(#"completed_ww_step_3");
  level utility::flag_wait_all("completed_ww_step_1", "completed_ww_step_2");
  level utility::flag_set("pause_ambient_ash");
  var_97a37d35f857ef4f = utility::getStructArray("print_marker");
  level.var_afc41a2d6e357a98.var_ce0f3411499ab2da = [];
  level.var_afc41a2d6e357a98.var_c01f58ba04e32ad8 = utility::getStructArray("print_start");

  foreach(var_796de1b6e84c411f in level.var_afc41a2d6e357a98.var_c01f58ba04e32ad8) {
    zone = zone_manager::function_90e5c3e2272b0130(var_796de1b6e84c411f.origin);
    var_796de1b6e84c411f.zone_name = zone.script_zone_name;
  }

  level.var_afc41a2d6e357a98.var_796de1b6e84c411f = utility::array_random(level.var_afc41a2d6e357a98.var_c01f58ba04e32ad8);
  var_594b7f328332de91 = level.var_afc41a2d6e357a98.var_796de1b6e84c411f.origin;

  foreach(var_16d134d4f25a2a2 in var_97a37d35f857ef4f) {
    if(var_16d134d4f25a2a2.script_noteworthy === level.var_afc41a2d6e357a98.var_796de1b6e84c411f.script_noteworthy) {
      v_pos = var_16d134d4f25a2a2.origin;
      n_radius = var_16d134d4f25a2a2.radius;
      level.var_afc41a2d6e357a98.var_93e395d51558319a = var_16d134d4f25a2a2;
    }
  }

  zone_name = function_fbb7d4c98261e273(level.var_afc41a2d6e357a98.var_796de1b6e84c411f.zone_name);
  var_9734dc1a8bbd6a9a = namespace_c885ed79305d37ad::function_8928ea3a422bbcaf();

  if(arraycontains(var_9734dc1a8bbd6a9a, zone_name)) {
    level utility::flag_set("ash_start");

    iprintlnbold("<dev string:x24>");

    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      function_ecc91637c2a6fbb1();
    }

    level waittill("sh_" + zone_name + "_end");
  } else {
    wait randomintrange(10, 16);
    namespace_c885ed79305d37ad::function_6f9a9c8f4f91f3a4(zone_name);
    level utility::flag_set("ash_start");

    iprintlnbold("<dev string:x30>");

    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      function_ecc91637c2a6fbb1();
    }

    n_wait = randomintrange(60, 76);

    if(getdvarint(@ "hash_a11abfc65330260c", 0)) {
      n_wait = 10;
    }

    wait n_wait - 5;
    level utility::flag_set("ash_ending");
    wait 5;
    namespace_c885ed79305d37ad::function_502a6d0994562459(zone_name);
  }

  level utility::flag_set("ash_end");
  level utility::flag_clear("pause_ambient_ash");

  iprintlnbold("<dev string:x3a>");

  level.var_afc41a2d6e357a98.var_93e395d51558319a.origin = var_594b7f328332de91;
  level.var_e3c8731c458d8627 = 200;

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }

  callback::add(#"on_ai_killed", &function_1d6c5e4473c008df);
  level.var_afc41a2d6e357a98.var_796de1b6e84c411f function_a4d7e3c9487c86e5();
  level.var_e3c8731c458d8627 = 200;
  var_7b97f011bb3a6659 = level.var_afc41a2d6e357a98.var_796de1b6e84c411f;

  while(true) {
    if(isDefined(var_7b97f011bb3a6659.target)) {
      level.var_afc41a2d6e357a98.var_796de1b6e84c411f = utility::getStruct(var_7b97f011bb3a6659.target);
      level.var_afc41a2d6e357a98.var_93e395d51558319a.origin = level.var_afc41a2d6e357a98.var_796de1b6e84c411f.origin;

      if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
        function_ecc91637c2a6fbb1();
      }

      level.var_afc41a2d6e357a98.var_796de1b6e84c411f function_a4d7e3c9487c86e5();
      var_7b97f011bb3a6659 = level.var_afc41a2d6e357a98.var_796de1b6e84c411f;
    } else {
      level.var_afc41a2d6e357a98.var_22de07ad7c5823c5 = var_7b97f011bb3a6659;
      level utility::flag_set("prints_revealed");
      level thread function_500b3f8a817e65fb(level.var_afc41a2d6e357a98.var_22de07ad7c5823c5.script_label);

      if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
        level thread function_240244504ce1a917(level.var_afc41a2d6e357a98.var_22de07ad7c5823c5);
      }

      break;
    }

    wait 1;
  }
}

function function_500b3f8a817e65fb(str_dir) {
  var_c01f58ba04e32ad8 = utility::getStructArray("circle_print");
  var_11b04dc47a3a3b01 = undefined;

  foreach(var_796de1b6e84c411f in var_c01f58ba04e32ad8) {
    if(var_796de1b6e84c411f.script_noteworthy == str_dir) {
      var_b8891ac9962fa644 = spawnscriptable(%"hash_1d7fc025c5627093", var_796de1b6e84c411f.origin, var_796de1b6e84c411f.angles);

      if(isDefined(var_b8891ac9962fa644)) {
        var_b8891ac9962fa644 thread function_f1ac99b48c1137b4();
        var_b8891ac9962fa644 utility::function_32b24db3127bff40("visual", "reveal");
      }

      if(!isDefined(var_11b04dc47a3a3b01)) {
        var_11b04dc47a3a3b01 = 1;

        if(isDefined(var_b8891ac9962fa644)) {
          playsoundatpos(var_b8891ac9962fa644.origin, #"hash_4381553684a40022");
        }
      }
    }
  }

  if(function_505060ac20c4e09(var_b8891ac9962fa644)) {
    level utility::flag_set("lava_molten");

    if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
      function_ecc91637c2a6fbb1();
    }

    return;
  }

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }

  while(!function_505060ac20c4e09(var_b8891ac9962fa644)) {
    wait 1;
  }

  level utility::flag_set("lava_molten");

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }
}

function private function_fbb7d4c98261e273(zone_name) {
  var_93d84a67723d6fe6 = strtok(zone_name, "_");

  if(var_93d84a67723d6fe6.size > 3) {
    var_ed0268456daaf2df = var_93d84a67723d6fe6[0] + "_" + var_93d84a67723d6fe6[1] + "_" + var_93d84a67723d6fe6[2];
    return var_ed0268456daaf2df;
  }

  return zone_name;
}

function function_a4d7e3c9487c86e5() {
  level endon(#"game_ended", #"completed_ww_step_3");
  self waittill(#"Revealed");

  if(!isDefined(self.target)) {
    return;
  }

  var_b8891ac9962fa644 = spawnscriptable(%"hash_1d7fc025c5627093", level.var_afc41a2d6e357a98.var_796de1b6e84c411f.origin, level.var_afc41a2d6e357a98.var_796de1b6e84c411f.angles);
  playsoundatpos(var_b8891ac9962fa644.origin, #"hash_4381553684a40022");
  wait 0.5;
  var_b8891ac9962fa644 utility::function_32b24db3127bff40("visual", "reveal");
  var_b8891ac9962fa644 thread function_f1ac99b48c1137b4();
}

function function_f1ac99b48c1137b4() {
  level endon(#"game_ended");
  level utility::flag_wait("maneki_lured");
  self freescriptable();
}

function function_1d6c5e4473c008df(sparams) {
  if(isPlayer(sparams.eattacker) && !isDefined(level.var_afc41a2d6e357a98.var_796de1b6e84c411f.var_11b04dc47a3a3b01)) {
    var_92b21ca8efb6aef2 = distancesquared(level.var_afc41a2d6e357a98.var_796de1b6e84c411f.origin, self.origin);

    if(var_92b21ca8efb6aef2 <= 10000) {
      level.var_afc41a2d6e357a98.var_796de1b6e84c411f.var_11b04dc47a3a3b01 = 1;
      level.var_afc41a2d6e357a98.var_796de1b6e84c411f notify(#"Revealed");

      if(isalive(sparams.eattacker) && !level.var_707c713f0b47a4e2) {
        level.var_707c713f0b47a4e2 = 1;
        wait 0.5;
        sparams.eattacker thread zm_vo::function_8c1a12974bd11f01("hornet_hw1_reveal_paw_print_first_time");
      }
    }
  }
}

function function_50f69d4ac3457119() {
  level endon(#"game_ended");

  while(true) {
    foreach(var_796de1b6e84c411f in level.var_afc41a2d6e357a98.var_c01f58ba04e32ad8) {
      foreach(var_4e6d90bf783a5546 in level.var_5393d0ee668cd203.var_110f8886053692a9) {
        if(issubstr(var_796de1b6e84c411f.zone_name, var_4e6d90bf783a5546)) {
          return var_796de1b6e84c411f;
        }
      }
    }

    wait 1;
  }
}

function function_136fc86690f5969d(params) {}

function function_bf63101e04707fa7(params) {
  if(isDefined(params.owner)) {
    params.owner endon(#"death");

    if(!params.owner.var_84b209983c7ea012) {
      params.owner.var_84b209983c7ea012 = 1;
      params.owner thread function_c4a1a53a64653d04();
    }
  }

  level endon(#"maneki_lured");

  if(!level utility::flag("maneki_lured")) {
    if(isDefined(params.owner.maneki_neko) && isDefined(level.var_afc41a2d6e357a98.var_22de07ad7c5823c5) && distance2dsquared(params.owner.maneki_neko.origin, level.var_afc41a2d6e357a98.var_22de07ad7c5823c5.origin) <= 22500) {
      if(!function_505060ac20c4e09(level.var_afc41a2d6e357a98.var_22de07ad7c5823c5) && (zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0))) {
        level utility::flag_clear("lava_molten");
        function_ecc91637c2a6fbb1();
        level.var_afc41a2d6e357a98.var_22de07ad7c5823c5 thread function_d2bd0555032e5fe4();
        return;
      }

      var_f7cc760c0a31eb8a = utility::getStructArray("lf_parent");
      var_a316aeac0904096 = function_47c86977a18df38b(var_f7cc760c0a31eb8a, params.owner.maneki_neko.origin);

      if(level.var_afc41a2d6e357a98.var_22de07ad7c5823c5.script_label == "nw" || level.var_afc41a2d6e357a98.var_22de07ad7c5823c5.script_label == "se") {
        params.owner.maneki_neko thread function_e8b0bff6c38c12b(level.var_afc41a2d6e357a98.var_22de07ad7c5823c5);
        return;
      }

      if(!var_a316aeac0904096.var_720d76073251b89a) {
        params.owner.maneki_neko thread function_e8b0bff6c38c12b(level.var_afc41a2d6e357a98.var_22de07ad7c5823c5);
      }
    }
  }
}

function function_d2bd0555032e5fe4() {
  level endon(#"maneki_lured");

  while(!function_505060ac20c4e09(self)) {
    wait 1;
  }

  level utility::flag_set("lava_molten");
  function_ecc91637c2a6fbb1();
}

function function_240244504ce1a917(var_22de07ad7c5823c5) {
  level endon(#"maneki_lured");

  while(function_505060ac20c4e09(var_22de07ad7c5823c5)) {
    wait 1;
  }

  level utility::flag_clear("lava_molten");
  function_ecc91637c2a6fbb1();
}

function function_c4a1a53a64653d04() {
  self endon(#"death");
  wait 2;

  if(isDefined(self)) {
    thread zm_vo::function_8c1a12974bd11f01("hornet_hw1_deploy_maneki_neko", #"bc_flavor_player_positive");
  }
}

function function_e8b0bff6c38c12b(var_b97a4aeb417cfe4a) {
  level endon(#"game_ended");
  level utility::flag_set("block_ar");

  if(!isDefined(self)) {
    return;
  }

  var_af18b3855614b3a8 = (self.origin + var_b97a4aeb417cfe4a.origin) / 2 + (0, 0, 10);
  thread utility::function_8001268940441423(self.origin, var_b97a4aeb417cfe4a.origin, var_af18b3855614b3a8, 0.3, undefined, 1);
  utility::waittill_any_timeout(0.5, "off_bezier_curve");
  wait 2;
  var_33b6210c36cdbdce = utility::getStructArray("print_leap");
  var_ce50cdea93feabca = function_47c86977a18df38b(var_33b6210c36cdbdce, var_b97a4aeb417cfe4a.origin);
  level.var_afc41a2d6e357a98.var_986c865f94b81793 = var_ce50cdea93feabca;
  level.var_e696ba84722684af = utility::getStruct(var_ce50cdea93feabca.target);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin = var_ce50cdea93feabca.origin;
  var_ad8b274417815b62 = utility::getStructArray("maneki_lure", "script_noteworthy");
  var_5990ce3727e634d1 = function_47c86977a18df38b(var_ad8b274417815b62, var_ce50cdea93feabca.origin);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba thread function_ef85b40bcd131c0e();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba function_27d080fec39a978f(var_ce50cdea93feabca.origin, var_5990ce3727e634d1.origin, 200, 2.5);
  [n_index] = utility::function_b104528d84ca3561(var_ce50cdea93feabca.script_int, "");
  zm_quest::function_4eefe6de31f5ddab(#"hash_bb48b0394380d8c5", #"hash_e5af0836fd09978e", n_index);
  a_players = getplayersinradius(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin, 1000);

  if(isDefined(a_players) && a_players.size) {
    player = function_47c86977a18df38b(a_players, level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin);

    if(isDefined(player)) {
      player thread zm_vo::function_8c1a12974bd11f01("hornet_hw1_reveal_nekomata");
    }
  }

  if(isDefined(self)) {
    self notify(#"hash_da8a4908fbc5fa65");
    playsoundatpos(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin, #"hash_cd05013d2d905761");
  }

  wait 1;
  zm_quest::function_317ab028e5aff982();
  level utility::flag_set("maneki_lured");
  level utility::flag_set("completed_ww_step_3");

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }
}

function function_ef85b40bcd131c0e() {
  var_2fd2cf51d0e82f2f = spawnscriptable(%"zm_sat_hornet_ww_vfx", self.var_8d21ca07b4ff1b6f.origin, self.var_8d21ca07b4ff1b6f.angles);
  var_2fd2cf51d0e82f2f utility::scriptable_setparententity(self.var_8d21ca07b4ff1b6f);
  var_2fd2cf51d0e82f2f setscriptablepartstate("visual", "lava_trail");
  wait 1.75;
  var_c3a59cabcc969629 = spawnscriptable(%"zm_sat_hornet_ww_vfx", self.var_8d21ca07b4ff1b6f.origin, self.var_8d21ca07b4ff1b6f.angles);
  var_c3a59cabcc969629 setscriptablepartstate("visual", "lava_exit");

  iprintlnbold();

  self.var_8d21ca07b4ff1b6f playsoundonmovingent(#"hash_73b3056861d889cf");
  wait 5;
  var_2fd2cf51d0e82f2f freescriptable();
  var_c3a59cabcc969629 freescriptable();
}

function function_35f0dfe6dcbb5bac() {
  level endon(#"game_ended");
  level utility::flag_wait("power_on");
  wait 1.1;
  aitype = subclass_to_aitype_map::function_427ae77ce1056e01("zombie_abom", ["stam_zm_sat_hornet_abom"]);
  level.var_8b20e2541cec4ff6 = undefined;

  if(!isDefined(level.var_afc41a2d6e357a98.var_986c865f94b81793)) {
    level.var_afc41a2d6e357a98.var_986c865f94b81793 = utility::array_random(utility::getStructArray("print_leap"));
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin = level.var_afc41a2d6e357a98.var_986c865f94b81793.origin;
  }

  while(!isDefined(level.var_8b20e2541cec4ff6)) {
    level.var_8b20e2541cec4ff6 = agent_manager::spawn_agent(aitype, level.var_afc41a2d6e357a98.var_986c865f94b81793.origin, level.var_afc41a2d6e357a98.var_986c865f94b81793.angles, "team_two_hundred");

    if(isDefined(level.var_8b20e2541cec4ff6)) {
      if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
        function_ecc91637c2a6fbb1();
      }

      level.var_8b20e2541cec4ff6.var_e7095781f14d8c2d = 1;
      level.var_8b20e2541cec4ff6 thread function_fa2729fa362bdfad(level.var_afc41a2d6e357a98.var_986c865f94b81793);
      level.var_8b20e2541cec4ff6 thread abom_swallow();
      level.var_8b20e2541cec4ff6 thread function_90d1d520bf73c75b();
      level.var_8b20e2541cec4ff6 zombie_utils::function_dfae6a5bd222c586(&function_9e3eb44aeb57118d);
    }

    waitframe();
  }
}

function private function_9e3eb44aeb57118d(params) {
  if(isDefined(self.var_60c99a09945a608e)) {
    return 0;
  }

  return params.idamage;
}

function abom_swallow() {
  self endon(#"death");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_2fd2cf51d0e82f2f = spawnscriptable(%"zm_sat_hornet_ww_vfx", level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.origin, level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.angles);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_2fd2cf51d0e82f2f utility::scriptable_setparententity(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f);
  thread function_b1c0718c0e4711d7(1);
  level thread function_a943388ccf28e862(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin);
  level thread function_e905fda692dde801();
  self.var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", self.origin, self.angles);
  self linkTo(self.var_2b0c20cebe23ba0b);
  self.var_c862629dd23da56a = utility::spawn_model("tag_origin", self gettagorigin("j_spine4"));
  self.var_c862629dd23da56a linkTo(self, "j_spine4");
  waitframe();
  var_2fd2cf51d0e82f2f = spawnscriptable(%"hash_7c8203ab82685f42", self.var_2b0c20cebe23ba0b.origin, self.var_2b0c20cebe23ba0b.angles);
  var_2fd2cf51d0e82f2f utility::scriptable_setparententity(self.var_2b0c20cebe23ba0b, (-7, 0, 66));
  var_2fd2cf51d0e82f2f thread delete_after_time(15);
  thread function_9a8808b42ce9cf95();

  if(asm::asm_lookupanimfromalias("animscripted", "leap_out")) {
    thread utility::animscripted_single("leap_out");
  }

  var_af18b3855614b3a8 = vectorNormalize(anglesToForward(self.angles)) * 80 + self.origin + (0, 0, 250);
  var_2fd2cf51d0e82f2f utility::function_32b24db3127bff40("visual", "trail");

  if(isDefined(self.var_2b0c20cebe23ba0b) && isDefined(level.var_e696ba84722684af.origin)) {
    self.var_2b0c20cebe23ba0b thread utility::function_8001268940441423(self.var_2b0c20cebe23ba0b.origin, level.var_e696ba84722684af.origin, var_af18b3855614b3a8, 1, undefined, 1);
    self.var_2b0c20cebe23ba0b utility::waittill_any_timeout(1.1, "off_bezier_curve");
  }

  var_4aba4433db85554b = spawnscriptable(%"hash_7c8203ab82685f42", self.var_2b0c20cebe23ba0b.origin, self.var_2b0c20cebe23ba0b.angles);
  var_4aba4433db85554b utility::function_32b24db3127bff40("visual", "lava_exit");
  earthquakeadvanced(0.4, 0.3, 0.2, 0.5, self.var_2b0c20cebe23ba0b.origin, 400, 500, 600);
  level thread function_cd8911ed82fa49c(self.var_2b0c20cebe23ba0b.origin, 800, "ground_pound_land");
  function_b0649b3528b861be();
  thread function_b1c0718c0e4711d7(0);
  wait 2.5;

  if(isDefined(self.var_2b0c20cebe23ba0b)) {
    self.var_2b0c20cebe23ba0b delete();
  }

  if(isDefined(self.var_c862629dd23da56a)) {
    self.var_c862629dd23da56a delete();
  }

  self notify(#"Fight");
}

function function_b0649b3528b861be() {
  var_468ea283b58f2758 = vectorNormalize(anglesToForward(self.var_2b0c20cebe23ba0b.angles)) * 50 + self.var_2b0c20cebe23ba0b.origin + (0, 0, 60);
  var_af18b3855614b3a8 = (level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin + var_468ea283b58f2758) / 2 + (0, 0, 200);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f thread utility::function_8001268940441423(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin, var_468ea283b58f2758, var_af18b3855614b3a8, 2, undefined, 1);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "flail");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_2fd2cf51d0e82f2f utility::function_32b24db3127bff40("visual", "lava_trail");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f utility::waittill_any_timeout(2.1, "off_bezier_curve");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_2fd2cf51d0e82f2f freescriptable();

  if(isDefined(self)) {
    thread utility::animscripted_single("gulp");
  }

  wait 0.1;
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "hidden");
  level thread function_e9a669708cad340d();
  wait 5.45;
  level utility::flag_set("abom_swallow");

  if(isDefined(self)) {
    utility::animscripted_clear();
  }
}

function function_e9a669708cad340d() {
  level endon(#"abom_swallow");
  wait 2;

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f)) {
    a_players = getplayersinradius(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin, 1000);

    if(isDefined(a_players) && a_players.size) {
      player = function_47c86977a18df38b(a_players, level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin);

      if(isDefined(player)) {
        player thread zm_vo::function_8c1a12974bd11f01("hornet_hw2_abomination_swallows_nekomata");
      }
    }
  }
}

function function_b1c0718c0e4711d7(var_b0e144194be51c26) {
  if(isDefined(self)) {
    if(var_b0e144194be51c26) {
      val::set("ww_abom", "death", 0);
      val::set("ww_abom", "allow_brot", 0);
      val::set("ww_abom", "ignoreall", 1);
      val::set("ww_abom", "ignore_cleanup", 1);
      return;
    }

    val::reset("ww_abom", "death");
    val::reset("ww_abom", "ignoreall");
  }
}

function function_9a8808b42ce9cf95() {
  self endon(#"death");
  var_8a93c8d541818cdf = spawnscriptable(%"hash_7c8203ab82685f42", self.origin + (0, 0, 128));
  var_37917000f6d19cd7 = self.origin[2];

  while(true) {
    if(self.origin[2] > var_37917000f6d19cd7 + 16) {
      playsoundatpos(self.origin, #"hash_600c0093b503cb4f");
      break;
    }

    wait 0.25;
  }

  var_8a93c8d541818cdf utility::function_32b24db3127bff40("visual", "jump");
  wait 5;
  var_8a93c8d541818cdf freescriptable();
}

function function_a943388ccf28e862(v_org) {
  level endon(#"game_ended");
  var_a24b06ee08924b7e = squared(500);

  while(!level utility::flag("abom_swallow")) {
    foreach(player in level.players) {
      if(isalive(player) && distance2dsquared(v_org, player.origin) <= var_a24b06ee08924b7e) {
        player val::set("abom_swallow", "ignoreme", 1);
        continue;
      }

      if(isalive(player)) {
        player val::reset("abom_swallow", "ignoreme");
      }
    }

    wait 0.5;
  }

  wait 1;

  foreach(player in level.players) {
    if(isDefined(player)) {
      player val::set("abom_swallow", "ignoreme", 0);
    }
  }
}

function function_e905fda692dde801() {
  level utility::flag_wait("abom_swallow");
  wait 1;

  foreach(player in level.players) {
    if(isalive(player)) {
      player val::set("abom_swallow", "ignoreme", 0);
    }
  }
}

function function_4c8e9b1bdb1459b4() {
  if(isDefined(level.var_8b20e2541cec4ff6)) {
    level.var_8b20e2541cec4ff6 kill();
  }

  level utility::flag_wait("power_on");
  wait 1;
  var_96b9ad8d374e9468 = zm_quest::function_73720cdf21c3cfd7(#"hash_bb48b0394380d8c5", #"hash_e5af0836fd09978e");

  if(!isDefined(var_96b9ad8d374e9468)) {
    return;
  }

  if(var_96b9ad8d374e9468 == 1) {
    str_key = "1";
  } else if(var_96b9ad8d374e9468 == 2) {
    str_key = "2";
  } else if(var_96b9ad8d374e9468 == 3) {
    str_key = "3";
  } else {
    str_key = "4";
  }

  foreach(var_ba39b89925cb2697 in utility::getStructArray("print_leap")) {
    if(var_ba39b89925cb2697.script_int == str_key) {
      var_ce50cdea93feabca = var_ba39b89925cb2697;
    }
  }

  if(!isDefined(var_ce50cdea93feabca)) {
    var_ce50cdea93feabca = utility::array_random(utility::getStructArray("print_leap"));
  }

  level.var_afc41a2d6e357a98.var_986c865f94b81793 = utility::getStruct(var_ce50cdea93feabca.target);

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba)) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f unlink();
    waitframe();
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin = var_ce50cdea93feabca.origin;
  }
}

function delete_after_time(n_time) {
  wait n_time;

  if(isent(self)) {
    self delete();
    return;
  }

  self freescriptable();
}

function function_cd8911ed82fa49c(v_pos, n_radius, var_2c9997925f5b83e7) {
  a_players = getplayersinradius(v_pos, n_radius);

  foreach(player in a_players) {
    if(isalive(player)) {
      player playRumbleOnEntity(var_2c9997925f5b83e7);
    }
  }
}

function function_f75ceeb835c1441d(v_pos, var_354e4af6c1a9498b, n_radius) {
  level endon(#"game_ended");
  v_start = v_pos + (0, 0, 48);
  v_end = var_354e4af6c1a9498b + (0, 0, 48);
  n_count = 0;

  while(true) {
    results = trace::ray_trace(v_start, v_end, undefined, undefined, 1);

    if(isDefined(results["position"])) {
      var_92b21ca8efb6aef2 = distance2dsquared(results["position"], v_pos);
      n_radius = int(sqrt(var_92b21ca8efb6aef2));
      var_408e0c7d8bfc99ad = utility::function_8ae0ea62537eafc5(v_pos, n_radius, 0);
      var_408e0c7d8bfc99ad = utility::drop_to_ground(var_408e0c7d8bfc99ad, 50);
      b_passed = trace::ray_trace_passed(v_start, var_408e0c7d8bfc99ad);

      if(function_eebc26d3ebcc3852(var_408e0c7d8bfc99ad) && b_passed) {
        return var_408e0c7d8bfc99ad;
      }
    }

    waitframe();
    n_count++;

    if(n_count > 30) {
      return utility::function_8ae0ea62537eafc5(v_pos, 16, 0);
    }
  }
}

function function_fa2729fa362bdfad(s_spawn) {
  self.var_1c0e0c6ae48aa459 = 1;
  s_spawn.spawning = 1;

  if(!isDefined(s_spawn.script_animation)) {
    if(issubstr(self.subclass, "zombie_base")) {
      s_spawn.script_animation = "spawn_hop";
    } else {
      s_spawn.script_animation = "";
    }
  }

  zone_spawner::function_ce10e453e7f7bb8e(s_spawn);
  s_spawn.spawning = undefined;
}

function function_90d1d520bf73c75b() {
  level endon(#"game_ended");
  self waittill(#"death");

  if(isDefined(self.var_2b0c20cebe23ba0b)) {
    self.var_2b0c20cebe23ba0b delete();
  }

  if(isDefined(self.var_c862629dd23da56a)) {
    self.var_c862629dd23da56a delete();
  }

  if(!level.var_17f99a3acc07b271) {
    level.var_17f99a3acc07b271 = 1;
    level thread function_657f86eb5c98b36c();
  }

  level utility::flag_set("abom_swallow");
  v_pos = self.origin;
  level utility::flag_set("abom_defeated");
  level utility::flag_set("completed_ww_step_4");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread zm_quest::function_ad7936cf139a7fd7(11);
  }

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f)) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin = v_pos;
  }

  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "sit");
  zm_quest::function_317ab028e5aff982();
  wait 5;

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f)) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f thread function_1e21999b0d30294a();
  }

  level utility::flag_clear("block_ar");
}

function function_657f86eb5c98b36c() {
  wait 1;
  level utility::flag_set("twins_dialogue_playing");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f dialogue::say(#"hash_8118ba8a80d998a2");
  wait 1.5;
  a_players = getplayersinradius(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin, 1000);

  if(isDefined(a_players) && a_players.size) {
    player = function_47c86977a18df38b(a_players, level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin);

    if(isDefined(player)) {
      player thread zm_vo::function_8c1a12974bd11f01("hornet_hw2_abomination_barfs_up_nekomata_response");
    }
  }

  level utility::flag_clear("twins_dialogue_playing");
}

function function_1e21999b0d30294a() {
  level endon(#"game_ended");
  var_df99ab323147edf4 = utility::getStructArray("escape_pt");
  var_bdbbdbe8e7d867ab = function_47c86977a18df38b(var_df99ab323147edf4, self.origin);
  self playsoundonmovingent(#"evt_wwq_neko_meow");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "run");
  thread function_291e83cdf727a04();
  self playLoopSound(#"hash_f81b599550290db3");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba thread function_b6ad9ae0dacb7772();
  function_40efcdc7476a6f67(self.origin, var_bdbbdbe8e7d867ab.origin, 150, 10);
  self stoploopsound(#"hash_f81b599550290db3");

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }

  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "hidden");
  wait 0.5;
  level waittill(#"on_round_start");
  level utility::flag_set("nekomata_sleeping");
  wait 3;

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }
}

function function_291e83cdf727a04() {
  self endon(#"hash_9419acc42e72ae1b");
  self.var_8a93c8d541818cdf = spawnscriptable(%"zm_sat_hornet_ww_vfx", self.origin, self.angles);
  self.var_8a93c8d541818cdf utility::scriptable_setparententity(self);
  self.var_8a93c8d541818cdf utility::function_32b24db3127bff40("visual", "cat_drip");
}

function function_e56f21f226a4498b(params) {
  if(params.ref == "equip_attractor") {
    self playsoundtoplayer(#"hash_c906546bc888ceb8", self);

    if(!level utility::flag("maneki_acquired")) {
      level utility::flag_set("maneki_acquired");
    }

    if(!level utility::flag("completed_ww_step_2")) {
      level utility::flag_set("completed_ww_step_2");

      if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
        function_ecc91637c2a6fbb1();
      }
    }

    if(!level.var_9107f533a4c43200) {
      level.var_9107f533a4c43200 = 1;
      thread zm_vo::function_8c1a12974bd11f01("hornet_hw1_pick_up_maneki_neko", #"bc_flavor_player_positive");
    }
  }
}

function function_599cbcea46396590(params) {
  item = params.scriptable;

  switch (item.type) {
    case #"hash_6b4b312dc3e1dbce":
      break;
  }

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }
}

function function_f4a8a2e11376936c(params) {
  v_org = self.origin;
  v_ang = self.angles;

  if(self.var_3f5a99125501442b) {
    thread function_62a37407fd347a7a(0);
  }

  if(function_913484f6c0aefd27()) {
    function_813931708191e162(v_org);
  }

  if(self.var_21705a2222b59815) {
    self.var_21705a2222b59815 = undefined;

    if(self isgestureplaying()) {
      self stopgestureviewmodel();
    }

    function_26d1df96e7b94179(v_org, v_ang);
  }

  level utility::flag_clear("twins_dialogue_playing");
}

function function_2b5b36568e9c1ed8(params) {
  v_org = self.origin;
  v_ang = self.angles;

  if(self.var_3f5a99125501442b) {
    thread function_62a37407fd347a7a();
  }

  if(function_913484f6c0aefd27()) {
    function_813931708191e162(self.origin);
  }

  if(self.var_21705a2222b59815) {
    self.var_21705a2222b59815 = undefined;

    if(self isgestureplaying()) {
      self stopgestureviewmodel();
    }

    function_26d1df96e7b94179(v_org, v_ang);
  }

  level utility::flag_clear("twins_dialogue_playing");
}

function function_813931708191e162(v_pos) {
  itembundle = getscriptbundle("itemspawnentry:zm_sat_item_weapon_ww_hornet");
  spawnoptions = common_item::function_65c7b093a7001815(v_pos);
  item = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);
  return item;
}

function function_913484f6c0aefd27() {
  var_d7af5ef4e698cccc = weapon::getweaponrootname("sat_ww_hornet_mp");
  var_3df86f0b126863ab = self getweaponslistall();

  foreach(weap in var_3df86f0b126863ab) {
    weapname = weapon::getweaponrootname(weap);

    if(weapname == var_d7af5ef4e698cccc) {
      return true;
    }
  }

  return false;
}

function function_34c031570593d00b() {
  switch (level.players.size) {
    case 1:
      var_13499fc5a3a2f18c = 5;
      break;
    case 2:
      var_13499fc5a3a2f18c = 7;
      break;
    case 3:
      var_13499fc5a3a2f18c = 10;
      break;
    default:
      var_13499fc5a3a2f18c = 12;
      break;
  }

  return var_13499fc5a3a2f18c;
}

function function_3698bad1f66976b6() {
  self waittill(#"death");

  if(level.var_ab4c49769a763880) {
    level.var_ab4c49769a763880--;
  }
}

function nekomata_sleep() {
  level utility::flag_set("pause_ambient_ash");
  level utility::flag_set("block_ar");
  level utility::flag_wait("nekomata_sleeping");
  level.var_30c6488505ccf63f = utility::getStructArray("nekomata_sleep");
  var_e9f968a7301f36db = function_a46028b9c271f9b1();

  if(!isDefined(var_e9f968a7301f36db)) {
    var_e9f968a7301f36db = utility::array_random(level.var_30c6488505ccf63f);
    var_e9f968a7301f36db.var_8a79b13766da265c = 1;
  }

  foreach(var_d6603d02be124c70 in level.var_30c6488505ccf63f) {
    if(var_d6603d02be124c70 != var_e9f968a7301f36db) {
      var_d6603d02be124c70.var_8a79b13766da265c = undefined;
    }
  }

  if(!isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba)) {
    function_6d9de09fa10323a2();
  }

  wait 1;
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin = var_e9f968a7301f36db.origin;
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.angles = var_e9f968a7301f36db.angles;
  waitframe();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.interact = interaction::register_interact(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.origin + (0, 0, 42), 40, &function_cab0645867782645, undefined, undefined, undefined, 1, undefined, 1);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.interact interaction::function_316e9b54139e4683(&function_44253bdb3bef87a3);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba thread function_eaf03cd181b0d1c5();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba thread function_25d253ec55f9c561();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_48bfea3d0b39b29c = var_e9f968a7301f36db.script_noteworthy;
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_e9f968a7301f36db = var_e9f968a7301f36db;
  var_2f4ad7ffbcedb52b = spawnscriptable(%"zm_sat_hornet_ww_vfx", var_e9f968a7301f36db.origin, var_e9f968a7301f36db.angles);
  var_2f4ad7ffbcedb52b setscriptablepartstate("visual", "maneki_spawn");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "sleep");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba setscriptablepartstate("ping", "sleeping");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f playLoopSound(#"hash_a88172df409800b7");

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.var_3136939e5076d0d)) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.var_3136939e5076d0d freescriptable();
  }

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }

  wait 3;
  var_2f4ad7ffbcedb52b freescriptable();
}

function function_a46028b9c271f9b1() {
  foreach(var_e9f968a7301f36db in level.var_30c6488505ccf63f) {
    var_e9f968a7301f36db.current_zone = zone_manager::function_90e5c3e2272b0130(var_e9f968a7301f36db.origin);
    var_e9f968a7301f36db.occupants = zone_manager::function_91bf10cdf9f58492(var_e9f968a7301f36db.current_zone.zone_name);
  }

  level.var_30c6488505ccf63f = arrayrandomize(level.var_30c6488505ccf63f);

  for(i = 0; i < level.var_30c6488505ccf63f.size; i++) {
    if(!level.var_30c6488505ccf63f[i].occupants.size) {
      level.var_30c6488505ccf63f[i].var_8a79b13766da265c = 1;
      return level.var_30c6488505ccf63f[i];
    }
  }

  for(i = 0; i < level.var_30c6488505ccf63f.size; i++) {
    if(!isDefined(level.var_30c6488505ccf63f[i].var_8a79b13766da265c)) {
      level.var_30c6488505ccf63f[i].var_8a79b13766da265c = 1;
      return level.var_30c6488505ccf63f[i];
    }
  }
}

function function_bcb7cc08c0dcc70b() {
  wait 1;
  level thread nekomata_sleep();
}

function function_692d32354a003b2b() {
  var_448c55d8df3bca9a = getEntArray("trigger_board", "targetname");

  foreach(var_e4e1722754eb7c59 in var_448c55d8df3bca9a) {
    var_e4e1722754eb7c59 thread function_6e73e1ab977e6d02();
    level.var_afc41a2d6e357a98.var_448c55d8df3bca9a[level.var_afc41a2d6e357a98.var_448c55d8df3bca9a.size] = var_e4e1722754eb7c59;
  }
}

function function_2dc4ec268091ac5c() {
  level endon(#"game_ended", #"capture_nekomata");

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.interact)) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.interact delete();
  }

  level utility::flag_clear("pause_ambient_ash");
  level utility::flag_clear("block_ar");
  level utility::flag_clear("nekomata_sleeping");
  zm_quest::function_317ab028e5aff982();
  wait 1;
  level utility::flag_clear("locate_nekomata");

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }

  level waittill(#"on_round_start");
  wait randomfloatrange(10, 15);
  level utility::flag_clear("awake");
  wait 1;
  level utility::flag_set("nekomata_sleeping");

  iprintlnbold("<dev string:x42>");

  level thread nekomata_sleep();
}

function function_25d253ec55f9c561() {
  level endon(#"capture_nekomata", #"located", #"awake");

  while(true) {
    if(!level utility::flag("locate_nekomata")) {
      foreach(player in level.players) {
        if(isalive(player) && isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba)) {
          if(player function_5bf510005480ab04(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.origin, 0.7)) {
            level utility::flag_set("locate_nekomata");

            if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
              function_ecc91637c2a6fbb1();
            }

            level notify(#"located");
          }
        }
      }
    }

    wait 0.25;
  }
}

function function_cab0645867782645(player) {
  player endon(#"death");
  level thread function_bd08b6231622d2a7();

  if(self.var_41ee188bd6fdabde) {
    return;
  }

  self.var_41ee188bd6fdabde = 1;

  if(level utility::flag("awake")) {
    return;
  }

  w_current = player getcurrentweapon();

  if(isDefined(w_current) && class::ismeleeweapon(w_current)) {
    var_3df86f0b126863ab = player getweaponslistprimaries();

    if(isDefined(var_3df86f0b126863ab[0])) {
      player switchtoweapon(var_3df86f0b126863ab[0]);
      player waittill(#"weapon_change");
    }
  }

  if(isDefined(player)) {
    player function_de6cc82acf1fe6ac();
  } else {
    level thread function_2dc4ec268091ac5c();
  }

  level utility::flag_set("locate_nekomata");
  level utility::flag_set("capture_nekomata");
  level utility::flag_set("completed_ww_step_5");
  level utility::flag_clear("pause_ambient_ash");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba function_da3bdbe814b866ea();

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f)) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f stoploopsound(#"evt_wwq_neko_run_lp");
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f playsoundonmovingent(#"evt_wwq_neko_meow");
  }

  if(!level.var_a2b6efaf70a751fd) {
    level.var_a2b6efaf70a751fd = 1;
    player thread zm_vo::function_8c1a12974bd11f01("hornet_hw2_capture_nekomata_success", #"bc_flavor_player_positive");
  }

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }

  if(isDefined(self)) {
    self delete();
  }
}

function function_bd08b6231622d2a7() {
  level endon(#"capture_nekomata");
  wait 5;

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba)) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f stoploopsound(#"hash_a88172df409800b7");
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba setscriptablepartstate("visual", "hidden");
    var_2f4ad7ffbcedb52b = spawnscriptable(%"zm_sat_hornet_ww_vfx", level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.origin, level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.angles);
    var_2f4ad7ffbcedb52b setscriptablepartstate("visual", "maneki_spawn");
    level thread function_2dc4ec268091ac5c();
    wait 2;
    var_2f4ad7ffbcedb52b freescriptable();
  }
}

function function_de6cc82acf1fe6ac() {
  self playRumbleOnEntity("damage_heavy");
  self notifyonplayercommand("drop_cage_input", "+stance");
  self notifyonplayercommand("drop_cage_input", "+prone");
  self notifyonplayercommand("drop_cage_input", "+movedown");
  self setclientomnvar("ui_hud_carried_item_index", 30);
  self setclientomnvar("ui_hud_carried_item_count", 1);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "hidden");
  self.var_21705a2222b59815 = 1;
  val::set("cat_carry", "crouch", 0);
  val::set("cat_carry", "killstreaks", 0);
  val::set("cat_carry", "prone", 0);
  val::set("cat_carry", "allow_scripted_bgb_use", 0);
  val::set("cat_carry", "supers", 0);
  thread function_daba9b1a3a8aa1f8();
  thread function_82226890ae59dfb3();
  utility::function_72b6372d2d8c997("sat_zm_vm_ges_hold_cat");
}

function function_82226890ae59dfb3() {
  self endon(#"death", #"hash_41f67d4ba078898e");

  while(true) {
    self waittill(#"drop_cage_input");

    if(self isonascender() || !self isonground() || self isonladder() || self isjumping() || self ishighjumping() || self.var_d1c4c78b9fb7d153) {
      continue;
    }

    if(isDefined(self.var_21705a2222b59815)) {
      function_145d155cb15ffc10();
    }
  }
}

function function_145d155cb15ffc10() {
  self endon(#"death");
  v_org = self.origin;
  v_ang = self.angles;
  function_9566b590c0879aa8();
  function_26d1df96e7b94179(v_org, v_ang);
}

function function_9566b590c0879aa8() {
  self.var_21705a2222b59815 = undefined;
  val::reset_all("cat_carry");
  self notifyonplayercommandremove("drop_cage_input", "+stance");
  self notifyonplayercommandremove("drop_cage_input", "+prone");
  self notifyonplayercommandremove("drop_cage_input", "+movedown");
  self setclientomnvar("ui_hud_carried_item_index", 30);
  self setclientomnvar("ui_hud_carried_item_count", 0);
  self stopgestureviewmodel();
}

function function_26d1df96e7b94179(v_pos, v_ang) {
  var_354e4af6c1a9498b = vectorNormalize(anglesToForward(v_ang)) * 100 + v_pos;
  v_ground_pos = utility::drop_to_ground(var_354e4af6c1a9498b, 50);

  if(isDefined(v_ground_pos) && function_eebc26d3ebcc3852(v_ground_pos)) {
    var_7e751c750d09f346 = v_ground_pos;
  } else {
    var_7e751c750d09f346 = function_f75ceeb835c1441d(v_pos, var_354e4af6c1a9498b, 64);
  }

  if(isDefined(var_7e751c750d09f346) && isDefined(v_ang)) {
    wait 0.5;
    var_63335e35a1f763ba = spawnscriptable(%"hash_31a17826198958f3", var_7e751c750d09f346, v_ang + (0, -90, 0));
    var_63335e35a1f763ba setscriptablepartstate("visual", "dropped");
    var_2f4ad7ffbcedb52b = spawnscriptable(%"zm_sat_hornet_ww_vfx", var_7e751c750d09f346, v_ang);
    wait 2;
    var_63335e35a1f763ba freescriptable();
    var_2f4ad7ffbcedb52b setscriptablepartstate("visual", "maneki_spawn");
    playsoundatpos(var_7e751c750d09f346, #"hash_616b0c9703c577a4");
  }

  level utility::flag_clear("capture_nekomata");
  level thread function_2dc4ec268091ac5c();
  wait 2;

  if(isDefined(var_2f4ad7ffbcedb52b)) {
    var_2f4ad7ffbcedb52b freescriptable();
  }
}

function function_b24c44d67d8f8597() {
  level utility::flag_wait("initial_player_spawned");

  if(level utility::flag("nekomata_acquired")) {
    return;
  }

  while(!isDefined(level.players[0])) {
    waitframe();
  }

  level.players[0] thread function_de6cc82acf1fe6ac();
}

function function_f384ed0aee9245af() {
  self endon(#"death");
  wait 0.1;
  function_9566b590c0879aa8();
  function_16b70d67fc04ac62();
}

function function_f89f89e6dc9178d3(params) {
  if(self.var_3f5a99125501442b) {
    thread function_62a37407fd347a7a();
  }

  if(self.var_21705a2222b59815) {
    self.var_21705a2222b59815 = undefined;

    if(self isgestureplaying()) {
      self stopgestureviewmodel();
    }

    function_9566b590c0879aa8();
    function_26d1df96e7b94179(self.origin, self.angles);
  }
}

function private function_44253bdb3bef87a3(usable, player) {
  if(player.interactions_disabled || level utility::flag("awake") || !zm_quest::function_b0a5181ebe7bb905()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/WW_QUEST_PICKUP_NEKOMATA", #type: "HINT_BUTTON"};
}

function function_eaf03cd181b0d1c5() {
  level endon(#"game_ended", #"capture_nekomata");
  self endon(#"death");
  thread function_9638e5c959fb1f4a();
  thread function_729ae536a3f7c1b5();
  level utility::flag_wait("awake");
  function_e6c2edfdbe6eb7a0();
}

function function_e6c2edfdbe6eb7a0() {
  level endon(#"game_ended", #"capture_nekomata");
  self endon(#"death");
  self.var_8d21ca07b4ff1b6f stoploopsound(#"hash_a88172df409800b7");

  if(isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_e9f968a7301f36db) && isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_e9f968a7301f36db.target)) {
    var_5d791f62a96d8ab = utility::getStruct(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_e9f968a7301f36db.target);
  }

  if(!isDefined(var_5d791f62a96d8ab)) {
    level thread function_2dc4ec268091ac5c();
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba setscriptablepartstate("visual", "hidden");
    return;
  }

  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "dropped");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f rotateTo(var_5d791f62a96d8ab.angles, 0.05);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f moveTo(var_5d791f62a96d8ab.origin, 0.05);
  wait 0.5;
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f playsoundonmovingent(#"hash_616b0c9703c577a4");
  wait 1;
  var_be17fae8e83d6e7b = utility::getStruct(var_5d791f62a96d8ab.target);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba function_93e86fde642379fe(var_be17fae8e83d6e7b);
  level thread function_2dc4ec268091ac5c();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba setscriptablepartstate("visual", "hidden");

  if(!level.var_95caf4ffec1b424c) {
    level.var_95caf4ffec1b424c = 1;
    level.players[randomint(level.players.size)] thread zm_vo::function_8c1a12974bd11f01("hornet_hw2_capture_nekomata_fail", #"bc_flavor_player_negative");
  }

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }
}

function function_93e86fde642379fe(var_be17fae8e83d6e7b) {
  self endon(#"death", #"reached_goal");
  v_offset = (0, 0, 0);
  v_ang = vectortoangles(var_be17fae8e83d6e7b.origin - self.origin + v_offset);
  self setscriptablepartstate("visual", "run");
  self.var_8d21ca07b4ff1b6f rotateTo(v_ang, 0.25);
  thread function_b6ad9ae0dacb7772();
  self.var_8d21ca07b4ff1b6f playLoopSound(#"evt_wwq_neko_run_lp");

  while(true) {
    var_b6081b1b6ba5e8b5 = distance2d(self.var_8d21ca07b4ff1b6f.origin, var_be17fae8e83d6e7b.origin);
    n_time = var_b6081b1b6ba5e8b5 / 180;

    if(n_time <= 0.1) {
      n_time = 0.1;
    }

    self.var_8d21ca07b4ff1b6f thread function_7f0c92ca048bfa7e(var_be17fae8e83d6e7b);
    self.var_8d21ca07b4ff1b6f moveTo(var_be17fae8e83d6e7b.origin, n_time);
    self.var_8d21ca07b4ff1b6f waittill(#"movedone");

    if(var_be17fae8e83d6e7b.script_noteworthy === "jump") {
      var_be17fae8e83d6e7b = utility::getStruct(var_be17fae8e83d6e7b.target);
      var_af18b3855614b3a8 = (self.var_8d21ca07b4ff1b6f.origin + var_be17fae8e83d6e7b.origin) / 2 + (0, 0, 120);
      utility::function_32b24db3127bff40("visual", "leap_in");
      self.var_8d21ca07b4ff1b6f thread utility::function_8001268940441423(self.var_8d21ca07b4ff1b6f.origin, var_be17fae8e83d6e7b.origin, var_af18b3855614b3a8, 2, undefined, 1);
      wait 0.9;
      utility::function_32b24db3127bff40("visual", "leap_out");
      self.var_8d21ca07b4ff1b6f utility::waittill_any_timeout(1.1, "off_bezier_curve");
      self setscriptablepartstate("visual", "run");
    }

    if(isDefined(var_be17fae8e83d6e7b.target)) {
      var_be17fae8e83d6e7b = utility::getStruct(var_be17fae8e83d6e7b.target);
      continue;
    }

    self setscriptablepartstate("visual", "hidden");
    self.var_8d21ca07b4ff1b6f notify(#"hash_9419acc42e72ae1b");
    self notify(#"reached_goal");
  }
}

function function_9a1f1850fb7b514b() {
  var_22c6ca4bb9538755 = utility::getStructArray("floor_board");
  level.var_afc41a2d6e357a98.var_2f166dcd83b163b7 = [];
  level.var_afc41a2d6e357a98.var_448c55d8df3bca9a = [];

  foreach(var_bbf1a8d11a71ed08 in var_22c6ca4bb9538755) {
    if(var_bbf1a8d11a71ed08.script_noteworthy == "san") {
      var_345a6baec4b8783a = "sat_zm_floorboard_wood_02";
    } else {
      var_345a6baec4b8783a = "sat_zm_floorboard_wood";
    }

    var_6f8868b491389ac6 = utility::spawn_model(var_345a6baec4b8783a, var_bbf1a8d11a71ed08.origin, var_bbf1a8d11a71ed08.angles);
    var_6f8868b491389ac6 thread function_2bc2958badcb30fb();
    level.var_afc41a2d6e357a98.var_2f166dcd83b163b7[level.var_afc41a2d6e357a98.var_2f166dcd83b163b7.size] = var_6f8868b491389ac6;
  }
}

function function_6e73e1ab977e6d02() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      if(level utility::flag("nekomata_sleeping") && isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_48bfea3d0b39b29c) && self.script_noteworthy == level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_48bfea3d0b39b29c) {
        level utility::flag_set("awake");
      }

      if(!isDefined(self.var_c2de5aa6d833360a)) {
        thread function_a17789f0edb4ea74();
      }
    }
  }
}

function function_a17789f0edb4ea74() {
  level endon(#"game_ended");
  self.var_c2de5aa6d833360a = 1;
  playsoundatpos(self.origin, #"hash_c03db9c4fcc392cc");

  while(true) {
    var_3773b5f3cf1455d2 = 0;

    foreach(player in level.players) {
      if(isDefined(player) && player istouching(self)) {
        var_3773b5f3cf1455d2 = 1;
      }
    }

    if(!var_3773b5f3cf1455d2) {
      self.var_c2de5aa6d833360a = undefined;
      break;
    }

    wait 0.25;
  }
}

function function_9638e5c959fb1f4a() {
  level endon(#"awake", #"capture_nekomata", #"game_ended", #"completed_ww_step_5");
  self endon(#"death");

  while(true) {
    foreach(player in level.players) {
      if(isDefined(player) && distance2dsquared(self.origin, player.origin) <= 360000) {
        if(player issprinting() || player issprintsliding() || player isjumping()) {
          level utility::flag_set("awake");

          iprintlnbold("<dev string:x54>");
        }
      }
    }

    wait 1;
  }
}

function function_729ae536a3f7c1b5() {
  foreach(player in level.players) {
    if(isDefined(player)) {
      thread function_d54e421eab38fb91(player);
    }
  }
}

function function_d54e421eab38fb91(player) {
  level endon(#"awake", #"capture_nekomata", #"game_ended");
  self endon(#"death");
  player endon(#"death");
  var_7f3375288c5c43c8 = ["weapon_fired", "grenade_fire", "special_weapon_fired"];

  while(true) {
    if(isDefined(player)) {
      player utility::waittill_any_in_array_return(var_7f3375288c5c43c8);

      if(isDefined(player) && distance2dsquared(self.origin, player.origin) <= 360000) {
        level utility::flag_set("awake");

        iprintlnbold("<dev string:x54>");
      }
    }
  }
}

function function_2bc2958badcb30fb() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    foreach(player in level.players) {
      if(player hasperk("specialty_death_perception") && distance2dsquared(self.origin, player.origin) <= 75625) {
        self showtoplayer(player);
        self hudoutlineenableforclient(player, "death_perception");
        continue;
      }

      self hidefromplayer(player);
      self hudoutlinedisableforclient(player);
    }

    wait 1;
  }
}

function function_5bf510005480ab04(start, dot = 0.8, ignore_ent) {
  end = self getEye();
  angles = vectortoangles(start - end);
  forward = anglesToForward(angles);
  player_angles = self getplayerangles();
  player_forward = anglesToForward(player_angles);
  new_dot = vectordot(forward, player_forward);

  if(new_dot < dot) {
    return 0;
  }

  return trace::ray_trace_detail_passed(start, end, ignore_ent, trace::create_default_contents(1));
}

function function_c2aa84d816d1dd8b(v_pos, v_ang, n_distance = 100) {
  player_angles = v_ang;
  player_angles = (0, player_angles[1], 0);
  forward = anglesToForward(player_angles);
  return v_pos - forward * n_distance;
}

function function_40efcdc7476a6f67(var_cc71a25d9a14e8ab, var_dc530be9f5fe46f6, n_speed, n_offset) {
  level endon(#"game_ended");
  self endon(#"death");
  var_5e29f7a2306a2b69 = findpathcustom(var_cc71a25d9a14e8ab, var_dc530be9f5fe46f6);

  for(i = 1; i < var_5e29f7a2306a2b69.size; i++) {
    var_b6081b1b6ba5e8b5 = distance2d(var_5e29f7a2306a2b69[i], self.origin);
    n_time = var_b6081b1b6ba5e8b5 / n_speed;

    if(n_time <= 0.1) {
      n_time = 0.1;
    }

    var_44616205278e62f2 = var_5e29f7a2306a2b69[i] + (0, 0, n_offset);
    var_ebf8d9f8f0a6b5f = distance2d(var_44616205278e62f2, self.origin);
    n_time = var_ebf8d9f8f0a6b5f / n_speed;

    if(n_time <= 0.1) {
      n_time = 0.1;
    }

    v_ang = vectortoangles(var_44616205278e62f2 - self.origin);
    self rotateTo(v_ang, n_time * 0.25);
    self moveTo(var_44616205278e62f2, n_time);
    self waittill(#"movedone");
  }

  self notify(#"hash_9419acc42e72ae1b");
  var_2f4ad7ffbcedb52b = spawnscriptable(%"zm_sat_hornet_ww_vfx", self.origin, self.angles);
  var_2f4ad7ffbcedb52b setscriptablepartstate("visual", "maneki_spawn");

  if(isDefined(self.var_8a93c8d541818cdf)) {
    self.var_8a93c8d541818cdf freescriptable();
  }
}

function function_b6ad9ae0dacb7772() {
  self endon(#"death", #"escaped", #"hash_426b0d1f069b6bfb");
  self.var_3136939e5076d0d = spawnscriptable(%"zm_sat_hornet_ww_vfx", self.origin, self.angles);
  self.var_3136939e5076d0d utility::scriptable_setparententity(self.var_8d21ca07b4ff1b6f);

  while(true) {
    waitframe();
    var_5fb4fe43f49ba675 = self.origin + (0, 0, -20);

    foreach(var_b201ffbe35ab99e7 in level.var_2893957a6bc9f49b) {
      if(ispointinvolume(var_5fb4fe43f49ba675, var_b201ffbe35ab99e7.trigger)) {
        self.var_3136939e5076d0d utility::function_32b24db3127bff40("visual", "cat_lava");
        continue;
      }

      self.var_3136939e5076d0d utility::function_32b24db3127bff40("visual", "cat_step");
    }
  }
}

function function_daba9b1a3a8aa1f8() {
  level endon(#"feed_nekomata");
  self endon(#"death");

  while(isDefined(self.var_21705a2222b59815)) {
    if(isDefined(level.var_6ad5ce6098db9099.var_254898f77e247928) && isDefined(self) && distance2dsquared(level.var_6ad5ce6098db9099.var_254898f77e247928.origin, self.origin) <= 40000) {
      thread function_9566b590c0879aa8();
      level.var_6ad5ce6098db9099.var_254898f77e247928 function_35d707ec4f8cd91b(self);
      level utility::flag_set("feed_nekomata");
      zm_quest::function_317ab028e5aff982();
      break;
    }

    wait 0.1;
  }
}

function function_35d707ec4f8cd91b(player) {
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba endon(#"death");
  player stopgestureviewmodel();
  player.var_21705a2222b59815 = undefined;
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f unlink();
  waitframe();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin = player.origin + (0, 0, 60);
  v_start = level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin;
  waitframe();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba function_27d080fec39a978f(v_start, self.origin + (0, 0, 18), 100, 1.3);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "drain_loop");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba setscriptablepartstate("ping", "active");
  zm_quest::function_317ab028e5aff982();
  player function_3955f2d841c19971();
  wait 1;
  thread function_4495268f54f11ff8();
}

function function_3955f2d841c19971() {
  self endon(#"death");
  level utility::flag_set("twins_dialogue_playing");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f dialogue::say(#"hash_1462803f52456996");
  thread zm_vo::function_8c1a12974bd11f01("hornet_hw2_feed_nekomata_response");
  level utility::flag_clear("twins_dialogue_playing");
}

function function_4495268f54f11ff8() {
  wait 8;
  var_1aa42e0234c5d37d = utility::getStruct("seed");
  var_be17fae8e83d6e7b = utility::getStruct("ww_feed_over");
  var_254898f77e247928 = spawnscriptable(%"zm_sat_hornet_ww_vfx", var_1aa42e0234c5d37d.origin + (0, 0, 9.75));
  var_254898f77e247928 utility::function_32b24db3127bff40("visual", "feed");
  wait 0.5;
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::scriptable_clearparententity();
  waitframe();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f rotateYaw(90, 0.05);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f waittill(#"rotatedone");
  waitframe();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::scriptable_setparententity(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f);
  var_8a93c8d541818cdf = spawnscriptable(%"zm_sat_hornet_ww_vfx", level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.origin + (0, 0, 6), level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.angles);
  var_8a93c8d541818cdf utility::function_32b24db3127bff40("visual", "fed");
  var_8a93c8d541818cdf thread delete_after_time(2);
  wait 2;
  thread function_7e2469a83fb9cba7();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f playsoundonmovingent(#"hash_616b0c9703c577a4");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f playLoopSound(#"evt_wwq_neko_run_lp");
  var_af18b3855614b3a8 = (level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin + var_be17fae8e83d6e7b.origin) / 2 + (0, 0, 100);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "leap_in");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f rotateTo(vectortoangles(var_be17fae8e83d6e7b.origin - level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin) + (0, 90, 0), 0.25);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f thread utility::function_8001268940441423(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin, var_be17fae8e83d6e7b.origin, var_af18b3855614b3a8, 2, undefined, 1);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f utility::waittill_any_timeout(1, "off_bezier_curve");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f notify(#"off_bezier_curve");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "flail");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.var_e2eabc131e74854f = 1;
}

function function_7e2469a83fb9cba7() {
  e_fx = utility::spawn_model("tag_origin", self.origin + (0, 0, 9.75));
  var_f7d55c9381f8371e = utility::spawn_model("tag_origin", e_fx.origin);
  wait 0.25;
  var_f9e940222a3863f1 = playfxontagsbetweenclients(level._effect["beam_capture"], e_fx, "tag_origin", var_f7d55c9381f8371e, "tag_origin");
  self playSound(#"hash_64fda4fb11dd4a74");
  self playLoopSound(#"hash_6fb8dc5ae2c79147");

  while(!isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.var_e2eabc131e74854f)) {
    if(!(isDefined(level.var_3e5ca5a028ad7ad2) && isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba) && isDefined(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f))) {
      return;
    }

    var_f7d55c9381f8371e moveTo(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin + (0, 0, 12), 0.05);
    waitframe();
  }

  var_f7d55c9381f8371e moveTo(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin + (0, 0, 12), 0.05);
  var_f7d55c9381f8371e waittill(#"movedone");
  var_f7d55c9381f8371e linkTo(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f, "tag_origin", (0, 0, 12), (0, 0, 0));
  var_2f4ad7ffbcedb52b = spawnscriptable(%"zm_sat_hornet_ww_vfx", var_f7d55c9381f8371e.origin);
  var_2f4ad7ffbcedb52b utility::scriptable_setparententity(var_f7d55c9381f8371e);
  var_2f4ad7ffbcedb52b setscriptablepartstate("visual", "cat_capture");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f stoploopsound(#"evt_wwq_neko_run_lp");
  wait 1;
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f moveTo(self.origin + (0, 0, 50), 1.5);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f waittill(#"movedone");
  function_72ab72e0e8aee270();
  level utility::flag_wait("cat_free");
  self stoploopsound(#"hash_6fb8dc5ae2c79147");
  var_2f4ad7ffbcedb52b freescriptable();
  var_f7d55c9381f8371e unlink();
  var_f7d55c9381f8371e moveTo(e_fx.origin + (0, 0, 9.75), 1);
  var_f7d55c9381f8371e waittill(#"movedone");
  var_f9e940222a3863f1 delete();
}

function function_72ab72e0e8aee270() {
  self.health = 12000;
  thread function_4660eb09ee0ecaa4();
  thread function_492e9a08650aee38();
  thread function_67e9f062ba394b66();

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }
}

function function_4660eb09ee0ecaa4() {
  self endon(#"released");
  self waittill(#"pulse");
  wait 0.5;
  level.var_6ad5ce6098db9099.var_254898f77e247928.n_hits = 0;
  var_8a93c8d541818cdf = spawnscriptable(%"zm_sat_hornet_ww_vfx", self.origin + (0, 0, 9.75));
  self setCanDamage(1);

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(attacker) && meansofdeath === "MOD_MELEE") {
      attacker damagefeedback::updatehitmarker("standard");
      playsoundatpos(self.origin, #"hash_f52f3cdf0bb698c3");

      if(!level.var_6f044124ae142b1) {
        level.var_6f044124ae142b1 = 1;
        attacker thread zm_vo::function_8c1a12974bd11f01("hornet_hw2_world_seed_melee_first_time");
      }

      var_8a93c8d541818cdf setscriptablepartstate("visual", "seed_impact");
      waitframe();
      var_8a93c8d541818cdf setscriptablepartstate("visual", "hidden");
      level.var_6ad5ce6098db9099.var_254898f77e247928.n_hits++;

      if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
        function_ecc91637c2a6fbb1();
      }

      if(level.var_6ad5ce6098db9099.var_254898f77e247928.n_hits >= 3) {
        level utility::flag_set("cat_free");
        var_8a93c8d541818cdf setscriptablepartstate("visual", "seed_done");
        wait 0.5;
        playsoundatpos(self.origin, #"hash_42b08b822e062362");
        var_817f60fa24e6d165 = spawnscriptable(%"zm_sat_hornet_pap_fx", level.var_6ad5ce6098db9099.var_254898f77e247928.origin);
        var_817f60fa24e6d165 utility::function_32b24db3127bff40("visual", "attuned");
        var_817f60fa24e6d165 thread delete_after_time(2);
        var_8a93c8d541818cdf thread delete_after_time(2);
        level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba thread function_5a00440a597c7a15();
        level utility::flag_set("released");
        self notify(#"released");
      }
    }
  }
}

function function_492e9a08650aee38() {
  self endon(#"released");
  var_1aa42e0234c5d37d = utility::getStruct("seed");
  var_a85d3faf8108e120 = squared(160);
  var_8bbf663b3cde1aa2 = int(var_a85d3faf8108e120 * 0.5);
  var_87bee3f43377a6be = spawnscriptable("zm_sat_hornet_ww_vfx", var_1aa42e0234c5d37d.origin + (0, 0, 9.75));
  n_delay = 1;

  while(true) {
    for(i = 0; i < 3; i++) {
      self notify(#"pulse");
      var_87bee3f43377a6be setscriptablepartstate("visual", "seed_pulse");
      playsoundatpos(self.origin, #"hash_c8ae62b53ea63b7f");
      thread function_a2ffd8995926ec72(var_a85d3faf8108e120, var_8bbf663b3cde1aa2);
      wait 0.1;
      var_87bee3f43377a6be setscriptablepartstate("visual", "hidden");

      if(i < 2) {
        wait n_delay;
      }
    }

    n_delay += 0.5;

    if(n_delay == 2) {
      n_delay = 1;
    }

    wait 1;
  }
}

function function_a2ffd8995926ec72(var_a85d3faf8108e120, var_8bbf663b3cde1aa2) {
  a_zombies = getaiarrayinradius(self.origin, 150, "team_two_hundred");

  for(i = 0; i < a_zombies.size; i++) {
    if(isDefined(a_zombies[i]) && distancesquared(self.origin, a_zombies[i].origin) <= var_8bbf663b3cde1aa2) {
      a_zombies[i].forceannihilate = 1;
      a_zombies[i] kill(self.origin, self);
    } else if(isDefined(a_zombies[i]) && distancesquared(self.origin, a_zombies[i].origin) <= var_a85d3faf8108e120) {
      a_zombies[i] thread zombie_knockdown::function_6fc167d4a3590991(self.origin, 150);
      a_zombies[i] dodamage(50, self.origin, self);
    }

    waitframe();
  }
}

function function_67e9f062ba394b66() {
  self endon(#"released");
  var_92b21ca8efb6aef2 = squared(150);

  while(true) {
    self waittill(#"pulse");

    foreach(player in level.players) {
      var_4589704325768ab8 = distance2dsquared(self.origin, player.origin);

      if(var_4589704325768ab8 < var_92b21ca8efb6aef2) {
        thread function_525670122618d8af(player, var_4589704325768ab8);
      }
    }
  }
}

function function_525670122618d8af(player, var_b6081b1b6ba5e8b5) {
  if(var_b6081b1b6ba5e8b5 <= squared(40)) {
    var_48549a864c5bb621 = 1500;
  } else if(var_b6081b1b6ba5e8b5 <= squared(80)) {
    var_48549a864c5bb621 = 1100;
  } else {
    var_48549a864c5bb621 = 800;
  }

  if(isDefined(self) && isDefined(player)) {
    v_dir = vectortoangles(self.origin + player getcentroid());
    player playsoundtoplayer(#"hash_99924a1fb249455f", player);
    player knockback(v_dir, var_48549a864c5bb621, 0);
    player dodamage(int(var_48549a864c5bb621 * 0.02), self.origin, self);
    player earthquakeforplayer(0.3, 0.5, player.origin, 64);
    player playRumbleOnEntity("damage_heavy");
  }
}

function function_5a00440a597c7a15() {
  level endon(#"game_ended");
  self endon(#"death");
  var_be17fae8e83d6e7b = utility::getStruct("ww_feed_over");
  var_af18b3855614b3a8 = (self.var_8d21ca07b4ff1b6f.origin + var_be17fae8e83d6e7b.origin) / 2 + (0, 0, 100);
  utility::function_32b24db3127bff40("visual", "leap_in");
  self.var_8d21ca07b4ff1b6f thread utility::function_8001268940441423(self.var_8d21ca07b4ff1b6f.origin, var_be17fae8e83d6e7b.origin, var_af18b3855614b3a8, 1.5, undefined, 1);
  wait 0.9;
  utility::function_32b24db3127bff40("visual", "leap_out");
  self.var_8d21ca07b4ff1b6f utility::waittill_any_timeout(0.7, "off_bezier_curve");
  self.var_8d21ca07b4ff1b6f.angles = var_be17fae8e83d6e7b.angles + (0, -90, 0);
  self.var_8d21ca07b4ff1b6f.origin = var_be17fae8e83d6e7b.origin;
  self setscriptablepartstate("visual", "weapon");
  waitframe();
  var_e9839f69e0edea0f = spawnscriptable(%"zm_sat_hornet_ww_vfx", self.origin);
  var_e9839f69e0edea0f setscriptablepartstate("visual", "cat_transform");
  wait 1;
  var_e9839f69e0edea0f freescriptable();
  level utility::flag_set("save_nekomata");
  playsoundatpos(self.origin, #"evt_wwq_neko_meow");
  self.interact = interaction::register_interact(self.origin + (0, 0, 42), 40, &function_ce94ea93aec48eda, undefined, undefined, undefined, 1, undefined, 1);
  self.interact interaction::function_316e9b54139e4683(&function_1f9c4e9e60fcb894);

  if(zm_quest::function_b0a5181ebe7bb905() || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    function_ecc91637c2a6fbb1();
  }

  level utility::flag_wait("nekomata_acquired");
  self freescriptable();
}

function function_ce94ea93aec48eda(player) {
  if(player.interactions_disabled) {
    return;
  }

  player playsoundtoplayer("uin_zm_weapon_legendary_pickup", player);
  player function_16b70d67fc04ac62();
  zm_quest::function_317ab028e5aff982();
  player thread function_c1586cc4c75c0225();
  self delete();
}

function function_16b70d67fc04ac62() {
  item = function_813931708191e162((0, 0, 0));
  common_item::function_2b5e2ff57d5f392(item, 0);
  level utility::flag_set("nekomata_acquired");
  level utility::flag_set("completed_ww_step_6");

  foreach(player in level.players) {
    player utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_hornet_artifact_3");
  }
}

function function_c1586cc4c75c0225() {
  self endon(#"death");

  if(!level.var_3ff30211a7f345d7) {
    level utility::flag_set("twins_dialogue_playing");
    level.var_3ff30211a7f345d7 = 1;
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f dialogue::say(#"hash_598faefbe8b80740");
    zm_vo::function_8c1a12974bd11f01("hornet_hw2_pick_up_wonder_weapon_response");
    level utility::flag_clear("twins_dialogue_playing");
  }
}

function private function_1f9c4e9e60fcb894(usable, player) {
  if(player.interactions_disabled || level utility::flag("nekomata_acquired")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/WW_QUEST_PICKUP", #type: "HINT_BUTTON"};
}

function private function_3e09828e57f63911(player) {
  level endon(#"game_ended");
  level utility::flag_set("twins_dialogue_playing");
  var_32d7310b7c94c555 = utility::spawn_model("tag_origin", player.origin, player.angles);
  var_32d7310b7c94c555 dialogue::say(#"hash_2ac2e8b22da9d482");
  player thread zm_vo::function_8c1a12974bd11f01("hornet_hw1_pick_up_cage_response");
  level utility::flag_clear("twins_dialogue_playing");
  wait 5;
  var_32d7310b7c94c555 delete();
}

function private function_45c94bbda041a73f() {
  level endon(#"game_ended", #"completed_ww_step_1");
  level utility::flag_wait_all("power_on", "cage_setup");

  while(true) {
    foreach(player in level.players) {
      if(isDefined(player) && distance2dsquared(player.origin, level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin) <= 160000) {
        if(!level utility::flag("completed_ww_step_1")) {
          level utility::flag_set("twins_dialogue_playing");
          level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f thread dialogue::say(#"hash_74ac46eca51fc8c4");
          level utility::flag_clear("twins_dialogue_playing");
        }

        return;
      }
    }

    wait 0.1;
  }
}

function private function_d182a31e2e4851b1() {
  self endon(#"cage_dropped", #"death", #"game_ended");
  var_d9662461fbddd8e6 = utility::getStructArray("lava_proximity", "targetname");

  while(isDefined(self.var_3f5a99125501442b)) {
    foreach(var_b201ffbe35ab99e7 in var_d9662461fbddd8e6) {
      if(!level.var_fc3ea1cc78fee73f && distance2dsquared(self.origin, var_b201ffbe35ab99e7.origin) <= squared(var_b201ffbe35ab99e7.radius) && function_505060ac20c4e09(var_b201ffbe35ab99e7)) {
        level.var_fc3ea1cc78fee73f = 1;
        var_32d7310b7c94c555 = utility::spawn_model("tag_origin", self.origin + (0, 0, 64));
        var_32d7310b7c94c555 linkTo(self);
        level utility::flag_set("twins_dialogue_playing");
        var_32d7310b7c94c555 dialogue::say(#"hash_eb481e0a51716342");
        var_32d7310b7c94c555 thread delete_after_time(3);
        playsoundatpos(var_32d7310b7c94c555.origin, #"evt_wwq_neko_purr");
        level utility::flag_clear("twins_dialogue_playing");
        return;
      }
    }

    wait 0.5;
  }
}

function function_505060ac20c4e09(var_bf71b84707134267) {
  var_f7cc760c0a31eb8a = utility::getStructArray("lf_parent");
  var_c4d7ba0ca135419b = utility::getStructArray("maneki_lure", "script_noteworthy");

  if(isDefined(var_bf71b84707134267)) {
    var_a316aeac0904096 = function_47c86977a18df38b(var_f7cc760c0a31eb8a, var_bf71b84707134267.origin);
    s_loc = function_47c86977a18df38b(var_c4d7ba0ca135419b, var_bf71b84707134267.origin);

    if(isDefined(s_loc.script_label) && (s_loc.script_label == "nw" || s_loc.script_label == "se")) {
      return true;
    } else if(!var_a316aeac0904096.var_720d76073251b89a) {
      return true;
    }
  }

  return false;
}

function function_99ad79b9bdbab5e8() {
  level utility::flag_wait("crafted_maneki");
  level utility::flag_wait("maneki_acquired");
  zm_quest::function_4eefe6de31f5ddab(#"hash_bb48b0394380d8c5", #"maneki", 1);
  zm_quest::function_4eefe6de31f5ddab(#"hash_bb48b0394380d8c5", #"hash_217aec971fb99631", 1);
  zm_quest::function_4eefe6de31f5ddab(#"hash_bb48b0394380d8c5", #"Furin", 1);
  zm_quest::function_4eefe6de31f5ddab(#"hash_bb48b0394380d8c5", #"hash_7d0c719e5c5b0492", 1);
}

function function_1f2c696de7627167() {
  if(zm_quest::function_73720cdf21c3cfd7(#"hash_bb48b0394380d8c5", #"maneki")) {
    zm_quest::function_b57dfe9625966b0b(#"wwq", 0, #"hash_e1881bd4bcbeb80e", 1);
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_bb48b0394380d8c5", #"hash_217aec971fb99631")) {
    zm_quest::function_b57dfe9625966b0b(#"wwq", 0, #"hash_cb32d9e98e43f5d", 1);
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_bb48b0394380d8c5", #"Furin")) {
    zm_quest::function_b57dfe9625966b0b(#"wwq", 0, #"hash_41929f3ebd40a391", 1);
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_bb48b0394380d8c5", #"hash_7d0c719e5c5b0492")) {
    level utility::flag_set("crafted_maneki");
    level utility::flag_set("maneki_acquired");
    level utility::flag_set("completed_ww_step_2");
  }
}

function function_23cb600efa09b24f() {
  level utility::flag_wait("maneki_neko_ready");
  level.var_afc41a2d6e357a98.var_8549d09a1a0329da = 3;
  level utility::flag_set("collect_figurine");
  level utility::flag_set("collect_karakuri");
  level utility::flag_set("collect_furin");
  level utility::flag_set("crafted_maneki");
  level utility::flag_set("maneki_acquired");
  function_3adc6f07c6721115();
}

function function_2eb45098b7a8810d(params) {
  var_be23179a031bd2e5 = utility::getStructArray("hornet_ww_figurine");
  var_f6ea89721784a2a0 = utility::getStructArray("hornet_ww_karakuri");
  var_b3408a06036a404a = utility::getStructArray("hornet_ww_furin");

  foreach(var_8d4bdc8b3df22e66 in var_b3408a06036a404a) {
    utility::spawn_model(%"hash_49972bb793499bca", var_8d4bdc8b3df22e66.origin, var_8d4bdc8b3df22e66.angles);
  }

  foreach(var_d8c1059a1d133604 in var_f6ea89721784a2a0) {
    utility::spawn_model(%"hash_fcc986ce0cf98ed", var_d8c1059a1d133604.origin, var_d8c1059a1d133604.angles);
  }

  foreach(var_e6256cded2ef17a9 in var_be23179a031bd2e5) {
    utility::spawn_model(%"hash_14a43cd5aa21998c", var_e6256cded2ef17a9.origin, var_e6256cded2ef17a9.angles);
  }
}

function function_26cd1565cc73c321(params) {
  level.var_777969319d8b23e0 = 1;
  level.players[0] thread cage_carry();
}

function function_ffec2500434a13d(params) {
  level thread function_22d287b76849e2e0();
}

function function_dfe492d5ff917b33(params) {
  foreach(param in params) {
    if(issubstr(param, "loc")) {
      var_48bfea3d0b39b29c = removesubstr(param, "loc_");
    }
  }

  var_e18560f330123dac = utility::getStructArray("maneki_lure", "script_noteworthy");
  var_10aa478ebb9cb2bc = utility::getStructArray("print_leap");

  foreach(var_986c865f94b81793 in var_10aa478ebb9cb2bc) {
    if(var_986c865f94b81793.script_noteworthy == var_48bfea3d0b39b29c) {
      s_spawn = var_986c865f94b81793;
    }
  }

  var_be17fae8e83d6e7b = utility::getStruct(s_spawn.target);
  var_2d22f399799b338c = function_47c86977a18df38b(var_e18560f330123dac, s_spawn.origin);
  var_33b6210c36cdbdce = utility::getStructArray("print_leap");
  var_ce50cdea93feabca = function_47c86977a18df38b(var_33b6210c36cdbdce, var_2d22f399799b338c.origin);
  var_ad8b274417815b62 = utility::getStructArray("maneki_lure", "script_noteworthy");
  var_5990ce3727e634d1 = function_47c86977a18df38b(var_ad8b274417815b62, var_ce50cdea93feabca.origin);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f unlink();
  waitframe();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.origin = var_ce50cdea93feabca.origin;
  waitframe();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba utility::function_32b24db3127bff40("visual", "stand");
  wait 5;
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba thread function_ef85b40bcd131c0e();
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba function_27d080fec39a978f(var_ce50cdea93feabca.origin, var_5990ce3727e634d1.origin, 200, 2.5);
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f.angles += (0, 90, 0);
  aitype = subclass_to_aitype_map::function_427ae77ce1056e01("zombie_abom", ["stam_zm_sat_hornet_abom"]);
  level.var_8b20e2541cec4ff6 = agent_manager::spawn_agent(aitype, s_spawn.origin, s_spawn.angles, "team_two_hundred");
  level.var_8b20e2541cec4ff6 thread function_fa2729fa362bdfad(s_spawn);
  level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", level.var_8b20e2541cec4ff6.origin, level.var_8b20e2541cec4ff6.angles);
  level.var_8b20e2541cec4ff6 linkTo(level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b);
  wait 3;
  var_2fd2cf51d0e82f2f = spawnscriptable(%"hash_7c8203ab82685f42", level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b.origin, level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b.angles);
  var_2fd2cf51d0e82f2f utility::scriptable_setparententity(level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b, (-7, 0, 66));
  level.var_8b20e2541cec4ff6 thread function_9a8808b42ce9cf95();
  level.var_8b20e2541cec4ff6 thread utility::animscripted_single("leap_out");
  var_af18b3855614b3a8 = vectorNormalize(anglesToForward(level.var_8b20e2541cec4ff6.angles)) * 80 + level.var_8b20e2541cec4ff6.origin + (0, 0, 250);
  var_2fd2cf51d0e82f2f utility::function_32b24db3127bff40("visual", "trail");
  level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b thread utility::function_8001268940441423(level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b.origin, var_be17fae8e83d6e7b.origin, var_af18b3855614b3a8, 1, undefined, 1);
  level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b utility::waittill_any_timeout(1.1, "off_bezier_curve");
  var_4aba4433db85554b = spawnscriptable(%"hash_7c8203ab82685f42", level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b.origin, level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b.angles);
  var_4aba4433db85554b utility::function_32b24db3127bff40("visual", "lava_exit");
  earthquakeadvanced(0.4, 0.3, 0.2, 0.5, level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b.origin, 400, 500, 600);
  level thread function_cd8911ed82fa49c(level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b.origin, 800, "ground_pound_land");
  level.var_8b20e2541cec4ff6 thread function_49f0174bbbfd4de6(level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba);
  wait 2.5;
  level.var_8b20e2541cec4ff6 utility::animscripted_clear();
  wait 5;
  level.var_8b20e2541cec4ff6 unlink();
  level.var_8b20e2541cec4ff6.var_2b0c20cebe23ba0b delete();
  level.var_8b20e2541cec4ff6 kill();
  var_2fd2cf51d0e82f2f freescriptable();
  var_4aba4433db85554b freescriptable();
}

function function_49f0174bbbfd4de6(var_fc7186fedb33b91b) {
  var_468ea283b58f2758 = self gettagorigin("tag_fx_jaw_center");

  if(!isDefined(var_468ea283b58f2758)) {
    var_468ea283b58f2758 = vectorNormalize(anglesToForward(self.var_2b0c20cebe23ba0b.angles)) * 50 + self.var_2b0c20cebe23ba0b.origin + (0, 0, 60);
  }

  var_af18b3855614b3a8 = (var_fc7186fedb33b91b.var_8d21ca07b4ff1b6f.origin + var_468ea283b58f2758) / 2 + (0, 0, 200);
  var_fc7186fedb33b91b.var_8d21ca07b4ff1b6f thread utility::function_8001268940441423(var_fc7186fedb33b91b.var_8d21ca07b4ff1b6f.origin, var_468ea283b58f2758, var_af18b3855614b3a8, 2, undefined, 1);
  var_fc7186fedb33b91b utility::function_32b24db3127bff40("visual", "flail");
  level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f utility::waittill_any_timeout(2.1, "off_bezier_curve");

  if(self tagexists("tag_fx_jaw_center")) {
    level.var_3e5ca5a028ad7ad2.var_63335e35a1f763ba.var_8d21ca07b4ff1b6f linkTo(self, "tag_fx_jaw_center");
  }

  wait 1;
  thread utility::animscripted_single("gulp");
  wait 0.1;
  var_fc7186fedb33b91b utility::function_32b24db3127bff40("visual", "hidden");
  wait 5;
  utility::animscripted_clear();
}

function function_c6a858a2b2943227(str_endon) {
  level endon(#"game_ended", str_endon);
  self endon(#"death");

  while(true) {
    sphere(self.origin, 64, (1, 0, 0), 0, 1);
    wait 1;
  }
}

function function_22d287b76849e2e0() {
  var_c01f58ba04e32ad8 = utility::getStructArray("<dev string:x5b>");

  foreach(var_796de1b6e84c411f in var_c01f58ba04e32ad8) {
    var_796de1b6e84c411f thread function_17d90afd1404fb9c();
  }

  var_c01f58ba04e32ad8 = utility::getStructArray("<dev string:x67>");

  foreach(var_796de1b6e84c411f in var_c01f58ba04e32ad8) {
    var_b8891ac9962fa644 = spawnscriptable(%"hash_1d7fc025c5627093", var_796de1b6e84c411f.origin, var_796de1b6e84c411f.angles);
    var_b8891ac9962fa644 utility::function_32b24db3127bff40("<dev string:x74>", "<dev string:x7b>");
  }
}

function function_17d90afd1404fb9c() {
  function_d6a9649878c798d3();
  var_7b97f011bb3a6659 = self;

  while(true) {
    if(isDefined(var_7b97f011bb3a6659.target)) {
      var_796de1b6e84c411f = utility::getStruct(var_7b97f011bb3a6659.target);

      if(isDefined(var_796de1b6e84c411f.target)) {
        var_796de1b6e84c411f function_d6a9649878c798d3();
      }

      var_7b97f011bb3a6659 = var_796de1b6e84c411f;
    }

    wait 1;
  }
}

function function_d6a9649878c798d3() {
  var_b8891ac9962fa644 = spawnscriptable(%"hash_1d7fc025c5627093", self.origin, self.angles);
  var_b8891ac9962fa644 utility::function_32b24db3127bff40("<dev string:x74>", "<dev string:x7b>");
}

# /