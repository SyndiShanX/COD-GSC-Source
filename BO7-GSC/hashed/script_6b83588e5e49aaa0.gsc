/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b83588e5e49aaa0.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;

#namespace namespace_1bd1f3bc20420f65;

function private autoexec __init__system__() {
  system::register(#"hash_2ef980f8f858292a", undefined, undefined, &post_main);
}

function post_main() {
  if(!getdvarint(@ "hash_dfe5227c40e9c4e0", 0) && !getdvarint(@ "hash_27d7efd0e2e51e81", 0)) {
    return;
  }

  level utility::flag_wait("zm_sat_firefly_script_vdm_ee_cs_completed");
  level utility::flag_wait("begin_round_logic");
  level thread function_c46ca6213831fd();
  scriptable::scriptable_adddamagedcallback(&function_4491ac1742162b54);
  level callback::add("on_round_start", &on_round_start);

  if(game_utility::getgametype() == "zm_rb_daisy") {
    level.var_b5eb6fbb656a34da = ["zmloot_daisy_cans_01", "zmloot_daisy_cans_01_rad", "zmloot_daisy_cans_02", "zmloot_daisy_cans_02_rad", "zmloot_daisy_cans_03", "zmloot_daisy_cans_03_rad", "zmloot_daisy_cans_04", "zmloot_daisy_cans_04_rad"];
  } else {
    level.var_b5eb6fbb656a34da = ["zm_sat_firefly_vdm_food_sponge_cake_box_01", "zm_sat_firefly_vdm_food_bread_bag_01", "zm_sat_firefly_vdm_food_candy_bar_box_01", "zm_sat_firefly_vdm_food_candy_bar_box_03", "zm_sat_firefly_vdm_food_chips_large_bag_01", "zm_sat_firefly_vdm_food_chips_large_bag_02"];
  }

  init_debug();
}

function function_c46ca6213831fd() {
  level endon(#"game_ended");
  level utility::flag_wait("ee_vdm_models_spawned");
  var_5a19f001737e07f7 = utility::getStructArray("vdm_ee_machine", "script_noteworthy");

  foreach(loc in var_5a19f001737e07f7) {
    mdl = function_47c86977a18df38b(level.var_a07e60759c20be4c, loc.origin);

    switch (loc.script_label) {
      case #"hash_b70226fbf48bb9f8":
        if(zm_quest::function_73720cdf21c3cfd7(#"hash_27a6249b3d3faa28", #"hash_b9daa02fcf0d060c") == 1) {
          mdl setscriptablepartstate("model", "destroyed");
          continue;
        }

        break;
      case #"hash_71ab6ace4e59faac":
        if(zm_quest::function_73720cdf21c3cfd7(#"hash_27a6249b3d3faa28", #"hash_eb527f0fae2429c8") == 1) {
          mdl setscriptablepartstate("model", "destroyed");
          continue;
        }

        break;
    }

    mdl.var_9fdd2673a48332d0 = loc;

    if(!isDefined(level.var_a07e60759c20be4c)) {
      level.var_a07e60759c20be4c = [];
    }

    level.var_a07e60759c20be4c[level.var_a07e60759c20be4c.size] = mdl;

    if(getdvarint(@ "hash_3b49fb0009160ae1", 0)) {
      mdl thread drawsphere();
    }
  }
}

function function_4491ac1742162b54(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!isDefined(instance) || !instance getscriptablehaspart("vdm_health")) {
    return;
  }

  if(instance getscriptablepartstate("model") == "destroyed") {
    return;
  }

  if(!isPlayer(eattacker)) {
    return;
  }

  if(eattacker.var_23c08b8d00196b63 || eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_panic_knife")) {
    instance thread function_eb7ee44cc16f20f3("m_mod");
    instance setscriptablepartstate("model", "destroyed");

    switch (instance.var_9fdd2673a48332d0.script_label) {
      case #"hash_b70226fbf48bb9f8":
        zm_quest::function_4eefe6de31f5ddab(#"hash_27a6249b3d3faa28", #"hash_b9daa02fcf0d060c", 1);
        break;
      case #"hash_71ab6ace4e59faac":
        zm_quest::function_4eefe6de31f5ddab(#"hash_27a6249b3d3faa28", #"hash_eb527f0fae2429c8", 1);
        break;
    }

    return;
  }

  if(smeansofdeath != "MOD_MELEE") {
    return;
  }

  if(instance.var_8a252012b028c3c4 && !getdvarint(@ "hash_e4bbea896cc65611", 0)) {
    return;
  }

  if(eattacker getstance() != "prone" && eattacker getstance() != "crouch") {
    return;
  }

  instance.var_8a252012b028c3c4 = 1;
  eattacker namespace_9d8e359c3b1041e5::updatehitmarker_sharedfunc("standard", 0);
  instance setscriptablepartstate("audio", "drop_item");
  instance thread function_eb7ee44cc16f20f3("default");
}

function on_round_start(params) {
  foreach(var_213774f87f33bb3f in level.var_a07e60759c20be4c) {
    if(isDefined(var_213774f87f33bb3f.var_8a252012b028c3c4)) {
      var_213774f87f33bb3f.var_8a252012b028c3c4 = 0;
    }
  }
}

function function_eb7ee44cc16f20f3(var_c9a582c111824eee) {
  level endon(#"game_ended");
  var_8c35aece39872854 = utility::getStructArray("vdm_ee_drop_source", "script_noteworthy");
  var_8e30e51dff04d2c3 = utility::getStructArray("vdm_ee_drop_destination", "script_noteworthy");
  var_c93ff0ba6fb5078d = utility::getStructArray("vdm_ee_food_drop_source", "script_noteworthy");
  var_1e892d0d21ed56e3 = function_47c86977a18df38b(var_8c35aece39872854, self.origin);
  var_df9b7b4d04f56312 = function_47c86977a18df38b(var_8e30e51dff04d2c3, self.origin);
  var_fe01cac6afa79420 = function_47c86977a18df38b(var_c93ff0ba6fb5078d, self.origin);
  var_4cb55e34b607c0c9 = randomint(1000);

  if(var_4cb55e34b607c0c9 < 10) {
    weap = equipment_mp::getweaponfromequipmentref("equip_frag");
    magicgrenademanual(weap.basename, var_df9b7b4d04f56312.origin, (0, 0, 0));
    return;
  }

  if(var_c9a582c111824eee == "default") {
    var_4c331cb15673c026 = randomint(100);

    if(var_4c331cb15673c026 < 30) {
      str_food = utility::array_random(level.var_b5eb6fbb656a34da);
      food = spawnscriptable(str_food, var_fe01cac6afa79420.origin, var_fe01cac6afa79420.angles);
      food thread function_4114c06f455442b4();
      return;
    }
  }

  var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_firefly_vdm_ee_rewards", var_c9a582c111824eee);

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    drop_point = var_8b5270de14dff72e.size > 1 ? getclosestpointonnavmesh(var_df9b7b4d04f56312.origin + (randomfloatrange(-50, 50), randomfloatrange(-50, 50), 0)) : var_df9b7b4d04f56312.origin;
    droppeditem = common_item::function_47324f290423b2d1(var_8b5270de14dff72e[i], var_1e892d0d21ed56e3.origin, drop_point);
  }
}

function function_4114c06f455442b4() {
  level endon(#"game_ended");
  wait 60;

  if(isDefined(self)) {
    self freescriptable();
  }
}

function init_debug() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3d>", "<dev string:x55>", &function_887290043431f9a6);
  devgui::function_77df7fe7dd273e10();
}

function private function_887290043431f9a6() {
  if(!isDefined(level.var_a07e60759c20be4c) || level.var_a07e60759c20be4c.size == 0) {
    return;
  }

  foreach(mdl in level.var_a07e60759c20be4c) {
    mdl setscriptablepartstate("<dev string:x6d>", "<dev string:x73>");
    mdl.var_8a252012b028c3c4 = 1;
  }
}

function drawsphere() {
  self notify(#"hash_115cbc2ff928e56b");
  self endon(#"hash_115cbc2ff928e56b");
  level endon(#"game_ended");

  while(true) {
    color = (1, 1, 1);
    sphere(self.origin, 20, color, 0);
    waitframe();
  }
}

# /