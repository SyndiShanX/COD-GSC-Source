/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_689cb4531fef0acb.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;

#namespace namespace_490594c1624661a9;

function private autoexec __init__system__() {
  system::register(#"zm_sat_mantis_ee_scarf", undefined, &pre_main, &post_main);
}

function private pre_main() {
  if(game_utility::function_21211f3255f8ea58()) {
    return;
  }

  if(!getdvarint(@ "hash_bb9c6e9d56b8b577", 0)) {
    return;
  }

  level thread function_9ab0b9b52b11d1b0();
  zm_quest::register_quest_step(#"hash_379448e9a9e9784e", #"found_scarf", &function_e5f0fad12ddd6bdb, &function_35e19cec8e96e224);
  zm_quest::register_quest_step(#"hash_379448e9a9e9784e", #"passing_mannequin", &function_e5f0fbd12ddd6e0e, &function_35e19fec8e96e8bd);
  zm_quest::register_quest_step(#"hash_379448e9a9e9784e", #"morse", &function_e5f0fcd12ddd7041, &function_35e19eec8e96e68a);
}

function private post_main() {
  clip = getEnt("scarf_mannequin_clip", "script_noteworthy");

  if(clip) {
    clip connectpaths();
    clip notsolid();
  }

  level utility::flag_wait("begin_round_logic");
  level utility::flag_wait("zm_sat_mantis_quest_ee_scarf_cs_completed");
  zm_save::function_1f44a48caae2acbf();

  while(function_88019988a923b7b0()) {
    if(getdvarint(@ "hash_1ef28e19509f7f3e", 0)) {
      break;
    }

    wait 1;
  }

  level thread zm_quest::start_quest(#"hash_379448e9a9e9784e");

  function_bf9bbd91af1a453();
}

function private function_88019988a923b7b0() {
  wwq = level.var_d5276f667352396b[#"hash_14b84c237e411165"];
  return wwq && !wwq.completed;
}

function private function_fff8803f7fcc8087() {
  level._effect["scarf_soul_impact"] = loadfxasset("vfx_jup_ob_gameplay_zm_hardcore_spawn");
  level._effect["scarf_soul_trail"] = loadfxasset("vfx_sat_mantis_loot_cyst_trail");
  level._effect["scarf_blast"] = loadfxasset("vfx_t10_gameplay_zm_device_blast_clean");
}

function function_9ab0b9b52b11d1b0() {
  function_fff8803f7fcc8087();
  level utility::flag_wait("scriptables_ready");
  var_8cd8bba775af10d7 = utility::getStructArray("scarf_mannequin_body", "script_noteworthy");

  if(!isDefined(level.scarf_ee)) {
    level.scarf_ee = spawnStruct();
  }

  level.scarf_ee.var_1b497e7ce34254ff = [];

  foreach(var_a55c75982cff1ac in var_8cd8bba775af10d7) {
    var_a55c75982cff1ac.mdl = utility::spawn_model("tag_origin", var_a55c75982cff1ac.origin, var_a55c75982cff1ac.angles);
    var_a55c75982cff1ac.mdl.Mannequin = spawnscriptable(%"zm_sat_mantis_scarf_ee_mannequin", var_a55c75982cff1ac.origin, var_a55c75982cff1ac.angles);
    var_a55c75982cff1ac.mdl.Mannequin utility::scriptable_setparententity(var_a55c75982cff1ac.mdl);

    if(var_a55c75982cff1ac.mdl.Mannequin) {
      var_a55c75982cff1ac.mdl.Mannequin setscriptablepartstate("base", var_a55c75982cff1ac.script_label);
    }

    var_14b301d56acf59ad = utility::getStructArray(var_a55c75982cff1ac.target);

    foreach(var_13acbe99683f0282 in var_14b301d56acf59ad) {
      if(var_13acbe99683f0282.script_parameters == "left") {
        var_a55c75982cff1ac.mdl.Mannequin.var_39d673f7c6bb81df = spawnscriptable(%"zm_sat_mantis_scarf_ee_mannequin_arm_l", var_13acbe99683f0282.origin, var_13acbe99683f0282.angles);

        if(var_a55c75982cff1ac.mdl.Mannequin.var_39d673f7c6bb81df) {
          var_a55c75982cff1ac.mdl.Mannequin.var_39d673f7c6bb81df setscriptablepartstate("base", var_a55c75982cff1ac.script_label);
        }

        continue;
      }

      if(var_13acbe99683f0282.script_parameters == "right") {
        var_a55c75982cff1ac.mdl.Mannequin.var_39d689f7c6bbb241 = spawnscriptable(%"zm_sat_mantis_scarf_ee_mannequin_arm_r", var_13acbe99683f0282.origin, var_13acbe99683f0282.angles);

        if(var_a55c75982cff1ac.mdl.Mannequin.var_39d689f7c6bbb241) {
          var_a55c75982cff1ac.mdl.Mannequin.var_39d689f7c6bbb241 setscriptablepartstate("base", var_a55c75982cff1ac.script_label);
        }
      }
    }

    level.scarf_ee.var_1b497e7ce34254ff[level.scarf_ee.var_1b497e7ce34254ff.size] = var_a55c75982cff1ac.mdl.Mannequin;
  }

  clip = getEnt("scarf_mannequin_clip", "script_noteworthy");

  if(clip) {
    clip disconnectPaths();
    clip solid();
  }

  while(function_88019988a923b7b0()) {
    if(getdvarint(@ "hash_1ef28e19509f7f3e", 0)) {
      break;
    }

    wait 1;
  }

  var_c5fb7b9c0ca383b7 = utility::getStruct("scarf_ee_item", "script_noteworthy");
  var_cc9dbb3fbaaec44e = utility::getStruct("scarf_ee_interact", "script_noteworthy");
  var_ae155c2ccb482f84 = utility::spawn_model("tag_origin", var_c5fb7b9c0ca383b7.origin, var_c5fb7b9c0ca383b7.angles);
  level.scarf_ee.var_25108d6546525fb = spawnscriptable(%"zm_sat_mantis_ee_scarf", var_c5fb7b9c0ca383b7.origin, var_c5fb7b9c0ca383b7.angles);
  level.scarf_ee.var_25108d6546525fb utility::scriptable_setparententity(var_ae155c2ccb482f84);
  level.scarf_ee.var_25108d6546525fb.parent = var_ae155c2ccb482f84;
  level.scarf_ee.var_25108d6546525fb.interact = zm_quest::function_91f9590e98d57ff6(var_cc9dbb3fbaaec44e.origin, &function_2fe8a0a177c50c92, &function_84949c8420ac2d16, "small");
  utility::flag_set("setup_scarf_quest_complete");
}

function function_e5f0fad12ddd6bdb(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level endon(#"game_ended");
  utility::flag_wait("scarf_touched");
}

function function_2fe8a0a177c50c92(player) {
  if(utility::flag("start_boss_fight")) {
    return;
  }

  if(player zm_vo::function_c8eac744bb525580()) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_a223f53930c65e3f");
  } else {
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive", undefined, undefined, undefined, undefined, undefined, undefined, 1);
  }

  utility::flag_set("scarf_touched");
}

function private function_b4321f3996e16026() {
  level endon(#"game_ended");
  level endon(#"scarf_ee_step_2_complete");

  while(true) {
    if(utility::flag("start_boss_fight") && level.scarf_ee.var_25108d6546525fb && level.scarf_ee.current_node.script_label) {
      level.scarf_ee.var_25108d6546525fb thread function_eb1c8d111500be72();
      break;
    }

    waitframe();
  }
}

function function_84949c8420ac2d16(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_35e19cec8e96e224(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    utility::flag_set("scarf_touched");
  }

  if(level.scarf_ee.var_25108d6546525fb.interact) {
    level.scarf_ee.var_25108d6546525fb.interact zm_quest::function_9170db4686f796e2();
  }
}

function function_e5f0fbd12ddd6e0e(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level endon(#"scarf_ee_step_2_complete");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  utility::flag_wait("setup_scarf_quest_complete");
  level thread function_b4321f3996e16026();
  next_target = utility::getStruct(utility::getStruct("scarf_ee_item", "script_noteworthy").target);

  if(!level callback::exists("on_zombie_ai_killed", &function_741b69329dc64c18)) {
    level callback::add("on_zombie_ai_killed", &function_741b69329dc64c18);
  }

  while(true) {
    if(b_skipped) {
      break;
    }

    level.scarf_ee.var_25108d6546525fb setscriptablepartstate("fx", "on");
    level.scarf_ee.var_25108d6546525fb.parent function_9d3f28e9d2aeeefc(next_target);

    if(next_target.script_label && next_target.script_label != "scarf_final_beat_node") {
      level.scarf_ee.current_node = next_target;
      level.scarf_ee.var_25108d6546525fb.parent thread function_9e9b12bf9706770f();
      function_7687dc526480c2ae(next_target.script_label);
      level.scarf_ee.var_25108d6546525fb function_7dd19c7687d0cb80(next_target.script_label);
      wait 2;
    }

    if(next_target.target) {
      next_target = utility::getStruct(next_target.target);
      continue;
    }

    break;
  }

  level utility::flag_set("scarf_ee_step_2_complete");
}

function function_7dd19c7687d0cb80(label) {
  level endon(#"game_ended");
  level endon(#"scarf_ee_step_2_complete");
  self setscriptablepartstate("fx", "absorbing");
  thread function_fc825e8543087003(label);

  switch (label) {
    case #"hash_f0d268e579e84827":
      thread function_9464570ccdf080fd("scarf_1st_beat_node_spawner", label, 20);
      break;
    case #"hash_722cdf0fd71ad8bf":
      thread function_9464570ccdf080fd("scarf_2nd_beat_node_spawner", label, 20);
      break;
    case #"hash_cd42b99ab6524a2c":
      thread function_9464570ccdf080fd("scarf_3rd_beat_node_spawner", label, 30);
      break;
  }

  utility::flag_wait_any(label + "_complete", label + "_failed");
  level.var_5eda1cda9455636 = function_46f9072493651dc9(level.var_5eda1cda9455636);

  foreach(zombie in level.var_5eda1cda9455636) {
    if(isalive(zombie)) {
      zombie kill();
    }
  }

  level.var_5eda1cda9455636 = [];

  if(utility::flag(label + "_failed")) {
    while(utility::flag(label + "_failed")) {
      waitframe();
    }

    function_7dd19c7687d0cb80(label);
  }
}

function function_741b69329dc64c18(params) {
  if(!params.eattacker || !isPlayer(params.eattacker) || !self.var_449325074a2f6522 || !level.scarf_ee.var_25108d6546525fb) {
    return;
  }

  if(distance(self.origin, level.scarf_ee.var_25108d6546525fb.origin) <= 500) {
    level.scarf_ee.var_25108d6546525fb thread function_1b7c1aed4435e9e4(self.origin);
  }
}

function private function_9464570ccdf080fd(var_fac9c6efcac66658, flag, amount = 20, var_64971a396b32cb6c = 0) {
  level endon(#"game_ended");
  level endon(#"scarf_ee_step_2_complete");
  level endon(flag + "_complete");
  level endon(flag + "_failed");

  if(!isDefined(level.var_5eda1cda9455636)) {
    level.var_5eda1cda9455636 = [];
  }

  amount = getdvarint(@ "hash_521d306c40b35e73", 20);

  var_6469c1e4d3ac4060 = utility::getStruct(var_fac9c6efcac66658);
  a_s_spawners = utility::getStructArray(var_6469c1e4d3ac4060.target, "targetname");
  self.var_31deca0e3c038208 = amount;
  self.flag = flag;

  while(true) {
    wait 2;

    foreach(spawner in a_s_spawners) {
      wait randomfloatrange(0.1, 0.7);
      zombie = agent_manager::spawn_agent("zombie_base", spawner.origin);

      if(!zombie) {
        continue;
      }

      zombie val::set("ee_scarf", "ignore_cleanup", 1);
      zombie.var_7ee152b43c7188e1 = 1;
      zombie.ignore_enemy_count = 1;
      zombie.var_eb92c31552620100 = 1;
      zombie.var_449325074a2f6522 = 1;
      zombie.var_a13bed1ac47e1b2c = 1;
      zombie.no_powerups = 1;
      zombie.kiastring = #"zombie_kia_mission_kill";
      zombie thread zone_spawner::function_ce10e453e7f7bb8e(spawner, spawner.origin);
      var_49f7091014d2c59 = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(spawner.origin);
      zombie zombie_utils::function_b9f07a39b299f9d6(var_49f7091014d2c59 + var_64971a396b32cb6c);
      zombie zombie_utils::function_a8ce00e0448cb6f0("sprint", "scarf_ee", 6);
      zombie setscriptablepartstate("base", "base_purple_eyes");

      if(!isDefined(level.var_5eda1cda9455636)) {
        level.var_5eda1cda9455636 = [];
      }

      level.var_5eda1cda9455636[level.var_5eda1cda9455636.size] = zombie;
      waitframe();
    }

    while(level.var_5eda1cda9455636.size >= a_s_spawners.size / 2) {
      level.var_5eda1cda9455636 = function_46f9072493651dc9(level.var_5eda1cda9455636);
      waitframe();
    }
  }
}

function private function_7687dc526480c2ae(label) {
  level endon(#"game_ended");
  level endon(#"scarf_ee_step_2_complete");

  foreach(player in level.players) {
    player thread function_2fcdca4533f23d85(label, 300);
  }

  utility::flag_wait(label + "_approach");
}

function private function_2fcdca4533f23d85(label, n_distance = 300) {
  level endon(#"game_ended");
  level endon(#"scarf_ee_step_2_complete");

  if(!self) {
    return;
  }

  self endon(#"death_or_disconnect");
  s_des = level.scarf_ee.current_node;
  level endon(level.scarf_ee.current_node.script_label + "_approach");

  while(isDefined(self)) {
    if(distance(s_des.origin, self.origin) < n_distance) {
      level utility::flag_set(level.scarf_ee.current_node.script_label + "_approach");
      return;
    }

    wait 0.5;
  }
}

function function_1b7c1aed4435e9e4(original_pos, target_pos, var_117dfaa1ddb9e0b7, str_notify) {
  level endon(#"game_ended");
  level endon(#"scarf_ee_step_2_complete");
  level endon(self.flag + "_complete");
  level endon(self.flag + "_failed");
  target_pos = level.scarf_ee.var_25108d6546525fb.origin;
  var_679b917165026a2f = utility::spawn_model("tag_origin", original_pos);
  var_679b917165026a2f playSound(#"evt_zm_cyst_loot_soul_wisp");
  var_679b917165026a2f thread zm_quest::function_b8743f5a9219cf9b(var_679b917165026a2f.origin, target_pos, "scarf_soul_trail", 0, undefined, 0, 15);
  var_679b917165026a2f waittill(#"curve_done");
  playsoundatpos(target_pos, #"evt_zm_cyst_loot_soul_impact");
  playFX(level._effect["scarf_soul_impact"], target_pos);

  if(var_679b917165026a2f) {
    var_679b917165026a2f delete();
  }

  self.var_31deca0e3c038208--;

  if(self.var_31deca0e3c038208 <= 0) {
    level.scarf_ee.var_25108d6546525fb.parent notify(#"stop_bobbing");
    utility::flag_set(self.flag + "_complete");
  }
}

function function_35e19fec8e96e8bd(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("scarf_ee_step_2_complete");
  }

  if(level callback::exists("on_zombie_ai_killed", &function_741b69329dc64c18)) {
    level callback::remove("on_zombie_ai_killed", &function_741b69329dc64c18);
  }
}

function function_e5f0fcd12ddd7041(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  if(level.scarf_ee.var_25108d6546525fb) {
    level.scarf_ee.var_25108d6546525fb thread function_d68a7070d22fb42(1000, 1);
  }

  zm_round_spawning::function_b1aacaee86092345(1, "mantis_scarf_ee");

  foreach(player in level.players) {
    if(zone_manager::function_9058d1a09243c6d1("zone_house2_upstairs_p", player)) {
      player val::set("scarf_ee_end", "ignoreme", 1);
    }
  }

  var_285fb9202668bdc6 = undefined;
  var_8cd8bba775af10d7 = utility::getStructArray("scarf_mannequin_body", "script_noteworthy");

  foreach(var_a55c75982cff1ac in var_8cd8bba775af10d7) {
    if(var_a55c75982cff1ac.script_label == "phase_3") {
      var_285fb9202668bdc6 = var_a55c75982cff1ac;
      break;
    }
  }

  if(var_285fb9202668bdc6.mdl) {
    var_285fb9202668bdc6.mdl.Mannequin.var_39d673f7c6bb81df freescriptable();
    var_285fb9202668bdc6.mdl.Mannequin.var_39d689f7c6bbb241 freescriptable();
    var_285fb9202668bdc6.mdl.Mannequin setscriptablepartstate("base", "reward");
  }

  if(level.scarf_ee.var_25108d6546525fb) {
    level.scarf_ee.var_25108d6546525fb setscriptablepartstate("base", "hide");
  }

  wait 2;

  if(var_285fb9202668bdc6.mdl) {
    var_5ab0a355db2f214e = 3240;

    if(var_285fb9202668bdc6.mdl) {
      var_285fb9202668bdc6.mdl rotateYaw(var_5ab0a355db2f214e, 3, 0.5, 0.5);
    }
  }

  wait 3.3;
  var_285fb9202668bdc6.mdl.Mannequin setscriptablepartstate("base", "hide");

  if(var_285fb9202668bdc6.mdl.Mannequin) {
    var_285fb9202668bdc6.mdl.Mannequin freescriptable();
  }

  function_21c48a3c32414000();
  zm_round_spawning::function_b1aacaee86092345(0, "mantis_scarf_ee");

  foreach(player in level.players) {
    player val::reset_all("scarf_ee_end");
  }

  clip = getEnt("scarf_mannequin_clip", "script_noteworthy");

  if(clip) {
    clip connectpaths();
    clip notsolid();
  }
}

function function_35e19eec8e96e68a(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    var_285fb9202668bdc6 = undefined;
    var_8cd8bba775af10d7 = utility::getStructArray("scarf_mannequin_body", "script_noteworthy");

    foreach(var_a55c75982cff1ac in var_8cd8bba775af10d7) {
      if(var_a55c75982cff1ac.script_label == "phase_3") {
        var_285fb9202668bdc6 = var_a55c75982cff1ac;
        break;
      }
    }

    if(var_285fb9202668bdc6.mdl) {
      var_285fb9202668bdc6.mdl.Mannequin.var_39d673f7c6bb81df freescriptable();
      var_285fb9202668bdc6.mdl.Mannequin.var_39d689f7c6bbb241 freescriptable();
      var_285fb9202668bdc6.mdl.Mannequin setscriptablepartstate("base", "hide");
    }

    if(level.scarf_ee.var_25108d6546525fb) {
      level.scarf_ee.var_25108d6546525fb freescriptable();
    }

    clip = getEnt("scarf_mannequin_clip", "script_noteworthy");

    if(clip) {
      clip connectpaths();
      clip notsolid();
    }
  }

  if(level.scarf_ee.current_node) {
    level.scarf_ee.current_node = undefined;
  }
}

function private function_d68a7070d22fb42(var_2a9029c4dff4dca, var_74292dbfd1a437c0) {
  playFX(level._effect["scarf_blast"], self.origin);
  playsoundatpos(self.origin, #"hash_f460cae5d1c27fc3");
  a_zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in a_zombies) {
    if(distance(zombie.origin, self.origin) < var_2a9029c4dff4dca) {
      if(zombie.var_448e341eabe9a3f5) {
        continue;
      }

      zombie.var_a13bed1ac47e1b2c = 1;

      if(var_74292dbfd1a437c0) {
        zombie zm_cleanup_manager::function_dd62e2042418b7e5(var_74292dbfd1a437c0);
      }

      zombie kill();
    }
  }

  foreach(player in level.players) {
    if(distance(player.origin, self.origin) < 1000) {
      player thread function_c473ef2ca3032767();
      player stoprumble("damage_light");
    }
  }
}

function private function_c473ef2ca3032767() {
  self notify(#"hash_31f34c053e21f6c3");
  self endon(#"death_or_disconnect");
  self endon(#"hash_31f34c053e21f6c3");

  if(!isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 = newclienthudelem(self);
    self.var_893a22cc81088643.x = 0;
    self.var_893a22cc81088643.y = 0;
    self.var_893a22cc81088643 setshader("white", 640, 480);
    self.var_893a22cc81088643.alignx = "left";
    self.var_893a22cc81088643.aligny = "top";
    self.var_893a22cc81088643.sort = 1;
    self.var_893a22cc81088643.horzalign = "fullscreen";
    self.var_893a22cc81088643.vertalign = "fullscreen";
    self.var_893a22cc81088643.alpha = 0;
    self.var_893a22cc81088643.foreground = 1;
    self.var_893a22cc81088643.archived = 0;
  }

  var_24c3037417857a23 = 0.2;
  n_target_alpha = 0.9;
  self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
  self.var_893a22cc81088643.alpha = n_target_alpha;
  wait 1;
  var_24c3037417857a23 = 0.5;
  self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
  self.var_893a22cc81088643.alpha = 0;
  wait var_24c3037417857a23;

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 destroy();
  }
}

function private function_21c48a3c32414000() {
  level endon(#"game_ended");
  var_25108d6546525fb = level.scarf_ee.var_25108d6546525fb;

  if(!var_25108d6546525fb) {
    return;
  }

  var_dd2e2c2ff10ba73c = getclosestpointonnavmesh(var_25108d6546525fb.origin);
  itemorigin = level.scarf_ee.current_node.origin;

  if(!var_dd2e2c2ff10ba73c) {
    var_dd2e2c2ff10ba73c = getclosestpointonnavmesh(level.scarf_ee.current_node.origin);
  }

  var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarf_ee_rewards", "Reward");
  params = spawnStruct();
  params.timestamp = gettime();
  params.questname = #"scarf_ee";
  params.var_be82617e5e8087bd = level.players;
  params.event = #"zm_sq_quest_complete";
  level callback::callback(#"hash_6c71d319dc089c27", params);
  level callback::callback(#"zm_sq_quest_complete", params);

  foreach(player in level.players) {
    player playsoundtoplayer("evt_ee_complete_success_stinger", player);
  }

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    if(var_8b5270de14dff72e[i]) {
      random_point = getrandomnavpoint(var_dd2e2c2ff10ba73c, 200) + (0, 0, 4);
      common_item::function_47324f290423b2d1(var_8b5270de14dff72e[i], itemorigin, random_point, undefined, 1);
      waitframe();
    }
  }
}

function private function_9d3f28e9d2aeeefc(s_des) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  dis = distance(self.origin, s_des.origin);
  n_time = dis / 200;

  if(s_des.script_parameters == "start") {
    n_time = dis / 30;
  }

  var_d45bd791a39e2d93 = n_time * 0.1;
  var_a367bb3bd81e5f8a = n_time * 0.1;
  self moveTo(s_des.origin, n_time, var_d45bd791a39e2d93, var_a367bb3bd81e5f8a);
  self rotateTo(s_des.angles, n_time, var_d45bd791a39e2d93, var_a367bb3bd81e5f8a);
  wait n_time;

  if(s_des.script_parameters == "start") {
    wait 1;
    return;
  }

  if(s_des.script_parameters) {
    function_b4d0ead0e577133e();
    thread function_9e9b12bf9706770f();
    level utility::flag_wait(self.targetname + "_arrived");
    level utility::flag_clear(self.targetname + "_arrived");
    self notify(#"stop_bobbing");
  }
}

function private function_9e9b12bf9706770f(n_offset, time) {
  level endon(#"game_ended");
  self endon(#"stop_bobbing");
  self endon(#"death");

  if(isDefined(n_offset)) {
    offset = n_offset;
  } else {
    offset = 12;
  }

  if(!isDefined(time)) {
    time = 2;
  }

  while(true) {
    self movez(offset, time, time / 2, time / 2);
    self waittill(#"movedone");
    self movez(offset * -1, time, time / 2, time / 2);
    self waittill(#"movedone");
  }
}

function function_fc825e8543087003(flag) {
  level endon(#"game_ended");
  level endon(flag + "_complete");
  time_remaining = 60;
  self.var_38673a94c0af7e7e = flag;

  while(time_remaining > 0) {
    wait 1;
    time_remaining--;
  }

  if(self) {
    thread function_eb1c8d111500be72();
  }
}

function function_eb1c8d111500be72() {
  level endon(#"game_ended");
  level endon(#"scarf_ee_step_2_complete");
  self setscriptablepartstate("fx", "off");
  self.parent notify(#"stop_bobbing");
  s_drop = utility::getStruct(self.var_38673a94c0af7e7e + "_drop", "script_noteworthy");

  if(level.scarf_ee.var_25108d6546525fb) {
    level.scarf_ee.var_25108d6546525fb thread function_d68a7070d22fb42(1000, 1);
  }

  self.parent moveTo(s_drop.origin, 0.5, 0.5);
  self.parent rotateTo(s_drop.angles, 0.5);
  utility::flag_set(self.var_38673a94c0af7e7e + "_failed");
  wait 10;
  level.scarf_ee.var_25108d6546525fb.interact = zm_quest::function_91f9590e98d57ff6(s_drop.origin, &function_9f297ed20fe53562, &function_84949c8420ac2d16, "small");
  level.scarf_ee.var_25108d6546525fb.interact.var_25108d6546525fb = self;
  level.scarf_ee.var_25108d6546525fb.interact.var_38673a94c0af7e7e = self.var_38673a94c0af7e7e + "_failed";
}

function function_9f297ed20fe53562(player) {
  next_target = level.scarf_ee.current_node;

  if(self.var_25108d6546525fb.parent) {
    self.var_25108d6546525fb.parent function_9d3f28e9d2aeeefc(next_target);

    if(self.var_25108d6546525fb.parent) {
      self.var_25108d6546525fb.parent thread function_9e9b12bf9706770f();
    }
  }

  utility::flag_clear(self.var_38673a94c0af7e7e);
  level.scarf_ee.var_25108d6546525fb.interact zm_quest::function_9170db4686f796e2();
}

function private function_b4d0ead0e577133e() {
  foreach(player in level.players) {
    if(player && isalive(player)) {
      player thread function_b83a9f5fcf61b682(self);
    }
  }
}

function private function_b83a9f5fcf61b682(var_e0def1a8caaa5ca9) {
  level endon(#"game_ended");
  level endon(var_e0def1a8caaa5ca9.targetname + "_arrived");
  self endon(#"death_or_disconnect");

  while(isDefined(self)) {
    if(distance(var_e0def1a8caaa5ca9.origin, self.origin) <= 200) {
      level utility::flag_set(var_e0def1a8caaa5ca9.targetname + "_arrived");
      break;
    }

    waitframe();
  }
}

function function_822a5f648dece918() {
  self endon(#"death_or_disconnect");

  while(true) {
    sphere(self.origin, 10, (1, 0, 0));
    waitframe();
  }
}

function private function_bf9bbd91af1a453() {
  level utility::flag_wait("<dev string:x24>");
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x39>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4c>", "<dev string:x4c>", &function_4b8453c7e18db829);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x57>", "<dev string:x57>", &function_f03df37b6656921b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x64>", "<dev string:x64>", &function_5e23783794691d27);
  devgui::function_77df7fe7dd273e10();
}

function function_4b8453c7e18db829() {
  level endon(#"game_ended");
  function_e5f0fad12ddd6bdb(0, 0);
}

function function_f03df37b6656921b() {
  player = level.players[0];
  player thread function_c473ef2ca3032767();
}

function function_5e23783794691d27() {
  var_c5fb7b9c0ca383b7 = utility::getStruct("<dev string:x6f>", "<dev string:x7d>");
  var_ae155c2ccb482f84 = utility::spawn_model("<dev string:x8f>", var_c5fb7b9c0ca383b7.origin, var_c5fb7b9c0ca383b7.angles);

  if(!level.scarf_ee.var_25108d6546525fb) {
    level.scarf_ee.var_25108d6546525fb = spawnscriptable(%"zm_sat_mantis_ee_scarf", (0, 0, 0), var_c5fb7b9c0ca383b7.angles, var_ae155c2ccb482f84);
  }

  if(!level.scarf_ee.var_25108d6546525fb.parent) {
    level.scarf_ee.var_25108d6546525fb.parent = var_ae155c2ccb482f84;
  }

  next_target = utility::getStruct(utility::getStruct("<dev string:x6f>", "<dev string:x7d>").target);

  while(true) {
    level.scarf_ee.var_25108d6546525fb setscriptablepartstate("<dev string:x9a>", "<dev string:x9d>");
    level.scarf_ee.var_25108d6546525fb.parent function_9d3f28e9d2aeeefc(next_target);

    if(next_target.script_label) {
      level.scarf_ee.current_node = next_target;
      wait 3;
    }

    if(next_target.target) {
      next_target = utility::getStruct(next_target.target);
      continue;
    }

    break;
  }
}

# /