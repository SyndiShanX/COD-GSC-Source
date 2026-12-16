/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_169bdade354e8571.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using script_3ee737e622a49ddb;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;

#namespace namespace_f56500c5c92c7217;

function private autoexec __init__system__() {
  system::register(#"hash_47f052ab9b3bcf2f", undefined, undefined, &post_main);
}

function post_main() {
  if(game_utility::function_21211f3255f8ea58()) {
    return;
  }

  if(!getdvarint(@ "hash_bb9c6e9d56b8b577", 0)) {
    return;
  }

  zm_quest::register_quest_step(#"hash_e1a6fa833758a68c", #"find_materials", &function_62abef68214859c9, &function_e0197dd686d26c2e);
  zm_quest::register_quest_step(#"hash_e1a6fa833758a68c", #"feed_cyst", &function_62abec6821485330, &function_e0197cd686d269fb);
  zm_quest::register_quest_step(#"hash_e1a6fa833758a68c", #"kill_zombie", &function_62abed6821485563, &function_e0197bd686d267c8);
  zm_quest::register_quest_step(#"hash_e1a6fa833758a68c", #"kill_hvt", &function_62abf26821486062, &function_e01982d686d2772d);

  while(function_88019988a923b7b0()) {
    if(getdvarint(@ "hash_1ef28e19509f7f3e", 0)) {
      break;
    }

    wait 1;
  }

  level thread function_a4e8a5224cffacae();
  level thread zm_quest::start_quest(#"hash_e1a6fa833758a68c");
  level thread function_90dfdb8bb5b587bc();

  function_b87b0f27df117b9();
}

function private function_88019988a923b7b0() {
  wwq = level.var_d5276f667352396b[#"hash_14b84c237e411165"];
  return wwq && !wwq.completed;
}

function function_a4e8a5224cffacae() {
  level.alchemy_ee = spawnStruct();
  level utility::flag_wait("scriptables_ready");
  level thread function_475e03dd01a488af();
  level thread function_f8302c0e3d0cecd2();
  level thread function_9fe68ecd941a07dd();
}

function function_9fe68ecd941a07dd() {
  var_9a5157d0ca3cd36f = utility::getStruct("alchemy_cyst", "script_noteworthy");
  var_9a5157d0ca3cd36f.sbl = spawnscriptable("sat_destructible_souleater_cyst_alchemy_ee", var_9a5157d0ca3cd36f.origin, var_9a5157d0ca3cd36f.angles);

  if(!var_9a5157d0ca3cd36f.interact) {
    var_9a5157d0ca3cd36f.interact = zm_quest::function_91f9590e98d57ff6(var_9a5157d0ca3cd36f.origin, &function_1850db5fff77be77, &function_588b48ed63184537, "small");
    var_9a5157d0ca3cd36f.interact.parent = var_9a5157d0ca3cd36f;
  }

  level.alchemy_ee.cyst = var_9a5157d0ca3cd36f;
}

function function_f8302c0e3d0cecd2() {
  var_e6bff873de487c70 = utility::getStruct("alchemy_bowl", "script_noteworthy");
  var_e4bf844e9c7c8c0c = utility::getStructArray(var_e6bff873de487c70.target);
  var_e6bff873de487c70.mdl = utility::spawn_model("fence_wood_planks_01_64", var_e6bff873de487c70.origin, var_e6bff873de487c70.angles);
  var_e6bff873de487c70.var_e4bf844e9c7c8c0c = var_e4bf844e9c7c8c0c;
  var_5b1775a672e308c7 = utility::getStruct("alchemy_bowl_interact", "script_noteworthy");

  if(!var_e6bff873de487c70.interact) {
    var_e6bff873de487c70.interact = zm_quest::function_91f9590e98d57ff6(var_5b1775a672e308c7.origin, &function_580cefefc327f377, &function_7302d9bace6f091f, "small");
    var_e6bff873de487c70.interact.parent = var_e6bff873de487c70;
  }

  level.alchemy_ee.var_28db986f401c2f4e = var_e6bff873de487c70;
}

function function_475e03dd01a488af() {
  level.var_9d8bab492621b48 = [];
  level.var_cb950293ce77991a = [];
  level.var_77247bfdb5c8dbd0 = [];
  level.var_4c15d74beb83d29c["formula_1"] = ["meat", "bone", "metal"];
  level.var_4c15d74beb83d29c["formula_2"] = ["meat", "bone", "collar"];
  level.var_4c15d74beb83d29c["formula_3"] = ["meat", "bone", "blood", "battery"];
  level.var_4c15d74beb83d29c["formula_4"] = ["meat", "bone", "skull", "blood"];
  level.var_4c15d74beb83d29c["formula_5"] = ["meat", "bone", "skull", "blood", "battery", "metal", "collar"];
  level.var_fd5e7f04bf7582cb[0] = [];
  level.var_fd5e7f04bf7582cb[1] = "zombie_base_armored_heavy";
  level.var_fd5e7f04bf7582cb[2] = "zombie_methone";
  level.var_fd5e7f04bf7582cb[3] = "zombie_mimic_hvt";
  level.var_fd5e7f04bf7582cb[4] = "zombie_ghoul_hvt";
  level.var_fd5e7f04bf7582cb[5] = "all";
  level.var_52df2de48eff5cda = [];
  level.var_52df2de48eff5cda["meat"] = "t10_food_market_goods_raw_meat_04";
  level.var_52df2de48eff5cda["bone"] = "p7_skulls_bones_arm_lower";
  level.var_52df2de48eff5cda["battery"] = "uk_automotive_car_battery_01";
  level.var_52df2de48eff5cda["blood"] = "t10_zm_gore_organs_pile_11";
  level.var_52df2de48eff5cda["collar"] = "jup_zm_relic_hunt_collar";
  level.var_52df2de48eff5cda["skull"] = "c_sat_zmb_corpse_vandorn_skull";
  level.var_52df2de48eff5cda["metal"] = "decor_misc_props_01_bucket_metal";
}

function function_a4f0f30adb7895d8(var_7cc8750aa7cac27b = 1) {
  level thread function_e0842d42466aa7ab("alchemy_ee_material_battery", "battery", "uk_automotive_car_battery_01", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
  level thread function_e0842d42466aa7ab("alchemy_ee_material_blood", "blood", "t10_zm_gore_organs_pile_11", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
  level thread function_e0842d42466aa7ab("alchemy_ee_material_bone", "bone", "p7_skulls_bones_arm_lower", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
  level thread function_e0842d42466aa7ab("alchemy_ee_material_collar", "collar", "jup_zm_relic_hunt_collar", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
  level thread function_e0842d42466aa7ab("alchemy_ee_material_meat", "meat", "t10_food_market_goods_raw_meat_04", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
  level thread function_e0842d42466aa7ab("alchemy_ee_material_metal", "metal", "decor_misc_props_01_bucket_metal", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
  level thread function_e0842d42466aa7ab("alchemy_ee_material_skull", "skull", "c_sat_zmb_corpse_vandorn_skull", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
}

function function_88bbb676b286190(var_7cc8750aa7cac27b) {
  function_e1242234d311fb26("battery", zm_quest::function_73720cdf21c3cfd7(#"hash_e1a6fa833758a68c", #"battery"));
  function_e1242234d311fb26("blood", zm_quest::function_73720cdf21c3cfd7(#"hash_e1a6fa833758a68c", #"blood"));
  function_e1242234d311fb26("bone", zm_quest::function_73720cdf21c3cfd7(#"hash_e1a6fa833758a68c", #"bone"));
  function_e1242234d311fb26("collar", zm_quest::function_73720cdf21c3cfd7(#"hash_e1a6fa833758a68c", #"COLLAR"));
  function_e1242234d311fb26("meat", zm_quest::function_73720cdf21c3cfd7(#"hash_e1a6fa833758a68c", #"meat"));
  function_e1242234d311fb26("metal", zm_quest::function_73720cdf21c3cfd7(#"hash_e1a6fa833758a68c", #"metal"));
  function_e1242234d311fb26("skull", zm_quest::function_73720cdf21c3cfd7(#"hash_e1a6fa833758a68c", #"skull"));
}

function function_e1242234d311fb26(var_21ea2a5f47371b4b, state = 1) {
  switch (state) {
    case 1:
      level thread function_e0842d42466aa7ab("alchemy_ee_material_" + var_21ea2a5f47371b4b, var_21ea2a5f47371b4b, level.var_52df2de48eff5cda[var_21ea2a5f47371b4b], "uin_zm_common_pickup_item_important", 1);
      break;
    case 2:
      level.var_9d8bab492621b48[level.var_9d8bab492621b48.size] = var_21ea2a5f47371b4b;
      break;
    case 3:
      level thread function_6d5d28b4f263b89a(var_21ea2a5f47371b4b);
      break;
    case 4:
      break;
  }
}

function function_6d5d28b4f263b89a(var_21ea2a5f47371b4b) {
  foreach(pos in level.alchemy_ee.var_28db986f401c2f4e.var_e4bf844e9c7c8c0c) {
    if(pos.script_label == var_21ea2a5f47371b4b) {
      mdl = utility::spawn_model(level.var_52df2de48eff5cda[var_21ea2a5f47371b4b], pos.origin, pos.angles);
      level.var_77247bfdb5c8dbd0 = arraycombineunique(level.var_77247bfdb5c8dbd0, [mdl]);

      printtoscreen2d(500, 500, "<dev string:x24>" + var_21ea2a5f47371b4b);

      break;
    }
  }

  level.var_cb950293ce77991a = arraycombineunique(level.var_cb950293ce77991a, [var_21ea2a5f47371b4b]);
  level.var_9d8bab492621b48 = arrayremove(level.var_9d8bab492621b48, var_21ea2a5f47371b4b);
}

function function_e0842d42466aa7ab(struct, var_21ea2a5f47371b4b, mdl, sound, var_7cc8750aa7cac27b = 1, var_4fc19e7c0b29a031 = "small") {
  var_124a442b8f6d3fe7 = utility::getStruct(struct, "script_noteworthy");

  if(!var_124a442b8f6d3fe7) {
    return;
  }

  if(!var_124a442b8f6d3fe7.mdl) {
    var_124a442b8f6d3fe7.mdl = utility::spawn_model(mdl, var_124a442b8f6d3fe7.origin, var_124a442b8f6d3fe7.angles);
  }

  if(!var_124a442b8f6d3fe7.var_21ea2a5f47371b4b) {
    var_124a442b8f6d3fe7.var_21ea2a5f47371b4b = var_21ea2a5f47371b4b;
  }

  if(!var_7cc8750aa7cac27b) {
    return;
  }

  if(!var_124a442b8f6d3fe7.interact) {
    var_124a442b8f6d3fe7.interact = zm_quest::function_91f9590e98d57ff6(var_124a442b8f6d3fe7.origin, &function_5ba6bd37d0d2a6ae, &function_29c58890dd0ff38c, var_4fc19e7c0b29a031);
    var_124a442b8f6d3fe7.interact.sound = sound;
    var_124a442b8f6d3fe7.interact.parent = var_124a442b8f6d3fe7;
  }

  if(getdvarint(@ "hash_a883b7c57ffb5b3b", 0)) {
    var_124a442b8f6d3fe7 thread function_822a5f648dece918();
  }

  while(!level.alchemy_ee) {
    wait 1;
  }

  if(!isDefined(level.alchemy_ee.materials)) {
    level.alchemy_ee.materials = [];
  }

  level.alchemy_ee.materials[level.alchemy_ee.materials.size] = var_124a442b8f6d3fe7;
  function_d4903f0e601640e3(var_124a442b8f6d3fe7.var_21ea2a5f47371b4b, 1);
}

function function_5ba6bd37d0d2a6ae(player) {
  if(!self.parent) {
    return;
  }

  var_124a442b8f6d3fe7 = self.parent;

  printtoscreen2d(500, 500, "<dev string:x36>" + var_124a442b8f6d3fe7.var_21ea2a5f47371b4b);

  player playlocalsound(self.sound);
  level.var_9d8bab492621b48[level.var_9d8bab492621b48.size] = var_124a442b8f6d3fe7.var_21ea2a5f47371b4b;
  level.alchemy_ee.materials = arrayremove(level.alchemy_ee.materials, var_124a442b8f6d3fe7);
  utility::flag_set("collected_material");

  if(var_124a442b8f6d3fe7.mdl) {
    var_124a442b8f6d3fe7.mdl delete();
  }

  zm_quest::function_9170db4686f796e2();
  function_d4903f0e601640e3(var_124a442b8f6d3fe7.var_21ea2a5f47371b4b, 2);
}

function function_d4903f0e601640e3(var_21ea2a5f47371b4b, value) {
  if(isDefined(var_21ea2a5f47371b4b)) {
    zm_quest::function_4eefe6de31f5ddab(#"hash_e1a6fa833758a68c", getxhash(var_21ea2a5f47371b4b), value);
  }
}

function function_29c58890dd0ff38c(interact, player) {
  sphere(interact.origin, 10, (0, 1, 0), 0);

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_1850db5fff77be77(player) {
  context = function_dc23ca251a135240(level.var_cb950293ce77991a);

  if(!context) {
    return;
  }

  if(context.var_be5bbe1c10d613fb) {
    printtoscreen2d(500, 500, "<dev string:x45>" + context.var_f63dc96b19c7ba4);

    level.alchemy_ee.spawn_aitype = level.var_fd5e7f04bf7582cb[context.var_f63dc96b19c7ba4];
    zm_quest::function_4eefe6de31f5ddab(#"hash_e1a6fa833758a68c", #"hash_6944177a249fd083", context.var_f63dc96b19c7ba4);

    switch (level.alchemy_ee.spawn_aitype) {
      case #"hash_99a38be9e88b5244":
        level.alchemy_ee.var_30c3cb60795e9abc = 20;
        break;
      case #"hash_e54f647382ba2db2":
        level.alchemy_ee.var_30c3cb60795e9abc = 20;
        break;
      case #"hash_c1fa8721b046b258":
        level.alchemy_ee.var_30c3cb60795e9abc = 30;
        break;
      case #"hash_818f3678466848ec":
        level.alchemy_ee.var_30c3cb60795e9abc = 30;
        break;
      case #"hash_c482c6c109150a4":
        level.alchemy_ee.var_30c3cb60795e9abc = 50;
        break;
    }

    zm_quest::function_4eefe6de31f5ddab(#"hash_e1a6fa833758a68c", #"hash_aeed6ca2f388259", level.alchemy_ee.var_30c3cb60795e9abc);
    zm_quest::function_9170db4686f796e2();
    level.alchemy_ee.var_28db986f401c2f4e.interact zm_quest::function_9170db4686f796e2();

    foreach(mdl in level.var_77247bfdb5c8dbd0) {
      playFXOnTag(utility::getfx(#"hash_88f6d1ad054f367a"), mdl, "tag_origin");
      mdl playSound(#"hash_91a1a82002fddba0");
      mdl moveTo(level.alchemy_ee.cyst.sbl.origin, 1, 0, 0);
      mdl rotatepitch(45, 1);
      mdl waittill(#"movedone");

      if(mdl) {
        playsoundatpos(mdl.origin, #"hash_641d78b87b726117");
        stopFXOnTag(utility::getfx(#"hash_88f6d1ad054f367a"), mdl, "tag_origin");
        mdl delete();
      }

      level.alchemy_ee.cyst.sbl setscriptablepartstate("effect", "harvest");
    }

    foreach(material in level.var_cb950293ce77991a) {
      function_d4903f0e601640e3(material, 4);
    }

    level.var_77247bfdb5c8dbd0 = undefined;
    level.var_9d8bab492621b48 = undefined;
    level.var_cb950293ce77991a = undefined;

    foreach(material in level.alchemy_ee.materials) {
      if(material.mdl) {
        material.mdl delete();
      }

      if(material.interact) {
        material.interact zm_quest::function_9170db4686f796e2();
      }
    }

    level.alchemy_ee.materials = undefined;
    utility::flag_set("feeded_cyst");
  }
}

function function_588b48ed63184537(interact, player) {
  sphere(interact.origin, 10, (0, 1, 0), 0);

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_580cefefc327f377(player) {
  var_e6bff873de487c70 = self.parent;

  if(!var_e6bff873de487c70) {
    return;
  }

  if(level.var_9d8bab492621b48.size == 0) {
    return;
  }

  var_2719dfbca99ced7e = level.var_9d8bab492621b48[0];

  foreach(pos in var_e6bff873de487c70.var_e4bf844e9c7c8c0c) {
    if(pos.script_label == var_2719dfbca99ced7e) {
      mdl = utility::spawn_model(level.var_52df2de48eff5cda[var_2719dfbca99ced7e], pos.origin, pos.angles);
      level.var_77247bfdb5c8dbd0[level.var_77247bfdb5c8dbd0.size] = mdl;
      mdl playSound(#"hash_94fdb8b27ff3af84");
      function_d4903f0e601640e3(var_2719dfbca99ced7e, 3);

      printtoscreen2d(500, 500, "<dev string:x24>" + var_2719dfbca99ced7e);

      break;
    }
  }

  level.var_cb950293ce77991a = arraycombineunique(level.var_cb950293ce77991a, [var_2719dfbca99ced7e]);
  level.var_9d8bab492621b48 = arrayremove(level.var_9d8bab492621b48, var_2719dfbca99ced7e);
}

function function_7302d9bace6f091f(interact, player) {
  sphere(interact.origin, 10, (0, 1, 0), 0);

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_dc23ca251a135240(var_d5cfdd36ac65251b) {
  context = spawnStruct();
  context.var_be5bbe1c10d613fb = 0;
  context.var_f63dc96b19c7ba4 = undefined;

  if(function_2064bd6885e0f891(var_d5cfdd36ac65251b, level.var_4c15d74beb83d29c["formula_5"])) {
    context.var_be5bbe1c10d613fb = 1;
    context.var_f63dc96b19c7ba4 = 5;
    return context;
  } else if(function_2064bd6885e0f891(var_d5cfdd36ac65251b, level.var_4c15d74beb83d29c["formula_4"])) {
    context.var_be5bbe1c10d613fb = 1;
    context.var_f63dc96b19c7ba4 = 4;
    return context;
  } else if(function_2064bd6885e0f891(var_d5cfdd36ac65251b, level.var_4c15d74beb83d29c["formula_3"])) {
    context.var_be5bbe1c10d613fb = 1;
    context.var_f63dc96b19c7ba4 = 3;
    return context;
  } else if(function_2064bd6885e0f891(var_d5cfdd36ac65251b, level.var_4c15d74beb83d29c["formula_2"])) {
    context.var_be5bbe1c10d613fb = 1;
    context.var_f63dc96b19c7ba4 = 2;
    return context;
  } else if(function_2064bd6885e0f891(var_d5cfdd36ac65251b, level.var_4c15d74beb83d29c["formula_1"])) {
    context.var_be5bbe1c10d613fb = 1;
    context.var_f63dc96b19c7ba4 = 1;
    return context;
  }

  return context;
}

function function_2064bd6885e0f891(arraya, arrayb) {
  foreach(value in arrayb) {
    if(!arraycontains(arraya, value)) {
      return false;
    }
  }

  return true;
}

function function_62abef68214859c9(b_skipped, var_97787b06ac7d7c0f) {
  wait 1;
  level.var_52c6d92e2b1b482b = 1;
  zm_quest::function_4eefe6de31f5ddab(#"hash_e1a6fa833758a68c", #"hash_6ff9e2ca8b407794", 1);
  level thread function_a4f0f30adb7895d8(1);
  utility::flag_wait("collected_material");
}

function function_e0197dd686d26c2e(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    while(!isDefined(level.alchemy_ee.cyst)) {
      wait 1;
    }

    level thread function_88bbb676b286190(1);
  }
}

function function_62abec6821485330(b_skipped, var_97787b06ac7d7c0f) {
  level.var_52c6d92e2b1b482b = 2;
  zm_quest::function_4eefe6de31f5ddab(#"hash_e1a6fa833758a68c", #"hash_6ff9e2ca8b407794", 2);
  utility::flag_wait("feeded_cyst");
}

function function_e0197cd686d269fb(b_skipped, var_97787b06ac7d7c0f) {
  foreach(material in level.alchemy_ee.materials) {
    if(material.mdl) {
      material.mdl delete();
    }

    if(material.interact) {
      material.interact zm_quest::function_9170db4686f796e2();
    }
  }

  level.alchemy_ee.cyst.interact zm_quest::function_9170db4686f796e2();

  if(b_skipped || var_97787b06ac7d7c0f) {
    if(zm_quest::function_73720cdf21c3cfd7(#"hash_e1a6fa833758a68c", #"hash_6944177a249fd083")) {
      var_f63dc96b19c7ba4 = zm_quest::function_73720cdf21c3cfd7(#"hash_e1a6fa833758a68c", #"hash_6944177a249fd083");
      level.alchemy_ee.spawn_aitype = level.var_fd5e7f04bf7582cb[var_f63dc96b19c7ba4];
    } else {
      level.alchemy_ee.spawn_aitype = "zombie_base_armored_heavy";
    }

    if(zm_quest::function_73720cdf21c3cfd7(#"hash_e1a6fa833758a68c", #"hash_aeed6ca2f388259")) {
      level.alchemy_ee.var_30c3cb60795e9abc = zm_quest::function_73720cdf21c3cfd7(#"hash_e1a6fa833758a68c", #"hash_aeed6ca2f388259");
    } else {
      level.alchemy_ee.var_30c3cb60795e9abc = 20;
    }

    level thread function_9464570ccdf080fd();

    if(!level callback::exists(#"on_ai_killed", &function_8c5e06ee1e60aeb7)) {
      level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
    }

    return;
  }
}

function function_62abed6821485563(b_skipped, var_97787b06ac7d7c0f) {
  printtoscreen2d(500, 500, "<dev string:x4f>");

  level.var_52c6d92e2b1b482b = 3;
  zm_quest::function_4eefe6de31f5ddab(#"hash_e1a6fa833758a68c", #"hash_6ff9e2ca8b407794", 3);
  level thread function_9464570ccdf080fd();

  if(!level callback::exists(#"on_ai_killed", &function_8c5e06ee1e60aeb7)) {
    level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
  }

  utility::flag_wait("harvest_soul_complete");
}

function function_e0197bd686d267c8(b_skipped, var_97787b06ac7d7c0f) {
  level notify(#"hash_3fe6b2a1e329b07d");
  level.alchemy_ee.cyst.sbl destructible::destroy();

  foreach(zombie in level.var_b460f69918d4d908) {
    if(!zombie || !isalive(zombie)) {
      continue;
    }

    zombie kill();
  }

  level.var_b460f69918d4d908 = undefined;
}

function function_62abf26821486062(b_skipped, var_97787b06ac7d7c0f) {
  level.var_52c6d92e2b1b482b = 4;
  zm_quest::function_4eefe6de31f5ddab(#"hash_e1a6fa833758a68c", #"hash_6ff9e2ca8b407794", 4);

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level.alchemy_ee.var_98f0977550cc9110 = [];

  switch (level.alchemy_ee.spawn_aitype) {
    case #"hash_818f3678466848ec":
    case #"hash_99a38be9e88b5244":
    case #"hash_c1fa8721b046b258":
    case #"hash_e54f647382ba2db2":
      level thread function_ca324608b1b53bec(level.alchemy_ee.spawn_aitype);
      break;
    case #"hash_c482c6c109150a4":
      level thread function_ca324608b1b53bec("zombie_base_armored_heavy", 0.5);
      level thread function_ca324608b1b53bec("zombie_methone", 0.5);
      level thread function_ca324608b1b53bec("zombie_mimic_hvt", 0.5);
      level thread function_ca324608b1b53bec("zombie_ghoul_hvt", 0.5);
      break;
  }

  utility::flag_wait("ee_alchemy_complete");
}

function function_e01982d686d2772d(b_skipped, var_97787b06ac7d7c0f) {
  level.var_52c6d92e2b1b482b = 5;

  if(b_skipped || var_97787b06ac7d7c0f) {
    level notify(#"hash_4a060e44bd20ca92");
  }
}

function function_9464570ccdf080fd() {
  self notify(#"hash_80bfd2b94713ff62");
  self endon(#"hash_80bfd2b94713ff62");
  level endon(#"game_ended");
  level endon(#"hash_3fe6b2a1e329b07d");
  level endon(#"boss_fight_started");
  var_6469c1e4d3ac4060 = utility::getStruct("alchemy_spawner", "script_noteworthy");
  a_s_spawners = utility::getStructArray(var_6469c1e4d3ac4060.target, "targetname");

  if(!a_s_spawners) {
    return;
  }

  if(!level.var_b460f69918d4d908) {
    level.var_b460f69918d4d908 = [];
  }

  while(true) {
    var_d5c9266919f2d68 = 0;

    foreach(player in level.players) {
      if(distance2dsquared(player.origin, a_s_spawners[0].origin) < 360000) {
        var_d5c9266919f2d68 = 1;
      }
    }

    if(!var_d5c9266919f2d68) {
      wait 1;
      continue;
    }

    foreach(s_spawn_loc in a_s_spawners) {
      spawn_origin = getclosestpointonnavmesh(s_spawn_loc.origin);

      if(!spawn_origin) {
        continue;
      }

      zombie = agent_manager::spawn_agent("zombie_base", spawn_origin);

      if(!zombie) {
        continue;
      }

      zombie.no_powerups = 1;
      zombie val::set("alchemy_ee", "ignore_cleanup", 1);
      zombie.ignore_enemy_count = 1;
      zombie.var_772c1d46c61305f8 = 1;
      zombie.var_825b17c932865df = 1;
      zombie.b_ignore_cleanup = 1;
      zombie.var_a13bed1ac47e1b2c = 1;
      zombie.var_7ee152b43c7188e1 = 1;
      zombie.var_33d9fb83f023e633 = 1;
      zombie.var_71a4563f1e7109f0 = 1;
      zombie thread zone_spawner::function_ce10e453e7f7bb8e(s_spawn_loc);
      zombie zombie_utils::function_a8ce00e0448cb6f0("sprint", "alchemy_ee", 6);
      zombie setscriptablepartstate("base", "base_purple_eyes");

      if(!isDefined(level.var_b460f69918d4d908)) {
        level.var_b460f69918d4d908 = [];
      }

      level.var_b460f69918d4d908[level.var_b460f69918d4d908.size] = zombie;
      wait 1;
    }

    level.var_b460f69918d4d908 = function_46f9072493651dc9(level.var_b460f69918d4d908);
    waitframe();
  }
}

function function_8c5e06ee1e60aeb7(var_b19ce51dfc12b7f8) {
  cyst = level.alchemy_ee.cyst.sbl;

  if(distance2d(self.origin, cyst.origin) < 300) {
    cyst thread function_964378bebf28e413(self, 5);
  }
}

function function_5b55de462aaa6694() {
  level endon(#"game_ended");
  level endon(#"boss_fight_started");
  level endon(#"hash_4a060e44bd20ca92");
  self waittill(#"death", attacker);

  if(attacker.classname == "worldspawn") {
    return;
  }

  level.alchemy_ee.var_98f0977550cc9110 = arrayremove(level.alchemy_ee.var_98f0977550cc9110, self);
  level.alchemy_ee.var_98f0977550cc9110 = function_46f9072493651dc9(level.alchemy_ee.var_98f0977550cc9110);

  if(level.alchemy_ee.var_98f0977550cc9110.size > 0) {
    return;
  }

  if(attacker zm_vo::function_c8eac744bb525580()) {
    attacker thread zm_vo::function_8c1a12974bd11f01(#"alchemy_ee_end");
  } else {
    level thread battlechatter_mp::trysaylocalsound(attacker, #"bc_flavor_player_negative", undefined, undefined, undefined, undefined, undefined, undefined, 1);
  }

  level thread spawn_rewards(self.origin, attacker.origin);
  utility::flag_set("ee_alchemy_complete");
}

function function_ca324608b1b53bec(aitype, var_eab9d49b6c271d50 = 1) {
  level endon(#"game_ended");
  level endon(#"boss_fight_started");
  s_spawn_loc = utility::getStruct("alchemy_" + aitype, "script_noteworthy");
  spawn_origin = getclosestpointonnavmesh(s_spawn_loc.origin);
  cyst = level.alchemy_ee.cyst.sbl;
  var_d5c9266919f2d68 = 0;

  while(!var_d5c9266919f2d68) {
    foreach(player in level.players) {
      if(distance2dsquared(player.origin, s_spawn_loc.origin) < 360000) {
        var_d5c9266919f2d68 = 1;
      }
    }

    wait 1;
  }

  level notify(#"hash_429f9f61546fbfd0");
  var_76ff015046c9aa1 = utility::spawn_model("tag_origin", cyst.origin);
  waitframe();

  if(utility::fxexists(#"hash_604cfaa80b608b89")) {
    playFX(utility::getfx(#"hash_604cfaa80b608b89"), cyst.origin);
  }

  var_76ff015046c9aa1 utility::playsoundontag(#"evt_zm_cyst_loot_soul_wisp", "tag_origin", 1);
  var_76ff015046c9aa1 thread zm_quest::function_b8743f5a9219cf9b(cyst.origin, spawn_origin, #"hash_88f6d1ad054f367a", 0, undefined, 0, 5, undefined, undefined, 0);
  var_76ff015046c9aa1 waittill(#"curve_done");

  if(utility::fxexists(#"hash_604cfaa80b608b89")) {
    playFXOnTag(utility::getfx(#"hash_929c5a896f6cb634"), var_76ff015046c9aa1, "tag_origin");
  }

  var_76ff015046c9aa1 delete();
  playsoundatpos(cyst.origin, #"evt_zm_cyst_loot_soul_impact");
  playFX(level._effect["exfil_hvt_spawn_portal_vfx"], spawn_origin);
  playsoundatpos(spawn_origin, #"hash_99e75f4c3fcc421c");
  wait 2;
  zombie = agent_manager::spawn_agent(aitype, spawn_origin, s_spawn_loc.angles, "team_two_hundred");

  if(!zombie) {
    return;
  }

  if(zombie) {
    zombie.no_powerups = 1;
    zombie val::set("alchemy_ee", "ignore_cleanup", 1);
    zombie.ignore_enemy_count = 1;
    zombie.var_772c1d46c61305f8 = 1;
    zombie.var_825b17c932865df = 1;
    zombie.b_ignore_cleanup = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie.var_7ee152b43c7188e1 = 1;
    zombie.var_33d9fb83f023e633 = 1;
    var_49f7091014d2c59 = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(zombie.origin);
    zombie zombie_utils::function_b9f07a39b299f9d6(var_49f7091014d2c59 + 10);

    switch (aitype) {
      case #"hash_99a38be9e88b5244":
        zombie.health = int(zombie.maxhealth * 4 * var_eab9d49b6c271d50);
        zombie.maxhealth = int(zombie.maxhealth * 4 * var_eab9d49b6c271d50);
        break;
      case #"hash_e54f647382ba2db2":
        zombie.health = int(zombie.maxhealth * 32 * var_eab9d49b6c271d50);
        zombie.maxhealth = int(zombie.maxhealth * 32 * var_eab9d49b6c271d50);
        break;
      case #"hash_c1fa8721b046b258":
        zombie.health = int(zombie.maxhealth * 1 * var_eab9d49b6c271d50);
        zombie.maxhealth = int(zombie.maxhealth * 1 * var_eab9d49b6c271d50);
        break;
      case #"hash_818f3678466848ec":
        zombie.health = int(zombie.maxhealth * 1 * var_eab9d49b6c271d50);
        zombie.maxhealth = int(zombie.maxhealth * 1 * var_eab9d49b6c271d50);
        break;
    }
  }

  zombie thread function_5b55de462aaa6694();
  level.alchemy_ee.var_98f0977550cc9110[level.alchemy_ee.var_98f0977550cc9110.size] = zombie;
  return zombie;
}

function spawn_rewards(var_282f5d37962482d6, var_eab3ff792b4a5c89) {
  if(distance2dsquared(var_282f5d37962482d6, var_eab3ff792b4a5c89) > 1000000) {
    var_282f5d37962482d6 = var_eab3ff792b4a5c89;
  }

  var_dd2e2c2ff10ba73c = getclosestpointonnavmesh(var_282f5d37962482d6);
  itemorigin = var_dd2e2c2ff10ba73c + (0, 0, 60);
  var_8b5270de14dff72e = undefined;
  var_dc18e50aceb5b73f = undefined;

  switch (level.alchemy_ee.spawn_aitype) {
    case #"hash_99a38be9e88b5244":
      var_dc18e50aceb5b73f = "formula_1";
      break;
    case #"hash_e54f647382ba2db2":
      var_dc18e50aceb5b73f = "formula_2";
      break;
    case #"hash_c1fa8721b046b258":
      var_dc18e50aceb5b73f = "formula_3";
      break;
    case #"hash_818f3678466848ec":
      var_dc18e50aceb5b73f = "formula_4";
      break;
    case #"hash_c482c6c109150a4":
      var_dc18e50aceb5b73f = "formula_5";
      break;
  }

  params = spawnStruct();
  params.timestamp = gettime();
  params.questname = #"alchemy_ee";
  params.var_be82617e5e8087bd = level.players;
  params.event = #"hash_4e0c5e5e46ea8fef";
  level callback::callback(#"hash_6c71d319dc089c27", params);
  level callback::callback(#"hash_4e0c5e5e46ea8fef", params);

  foreach(player in level.players) {
    player playsoundtoplayer("evt_ee_complete_success_stinger", player);
  }

  var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_alchemy_ee_rewards", var_dc18e50aceb5b73f);

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    if(var_8b5270de14dff72e[i]) {
      random_point = getrandomnavpoint(var_dd2e2c2ff10ba73c, 200);
      common_item::function_47324f290423b2d1(var_8b5270de14dff72e[i], itemorigin, random_point, undefined, 1);
      waitframe();
    }
  }
}

function private function_964378bebf28e413(var_579d142925d33b08, speed = 5) {
  level endon(#"boss_fight_started");

  if(level.alchemy_ee.var_30c3cb60795e9abc <= 0) {
    return;
  }

  var_ea53ea8e1746f725 = var_579d142925d33b08 gettagorigin("j_spineupper", 1) ?? var_579d142925d33b08.origin;
  var_76ff015046c9aa1 = utility::spawn_model("tag_origin", var_ea53ea8e1746f725);
  waitframe();

  if(utility::fxexists(#"hash_604cfaa80b608b89")) {
    playFX(utility::getfx(#"hash_604cfaa80b608b89"), var_ea53ea8e1746f725);
  }

  var_76ff015046c9aa1 utility::playsoundontag(#"evt_zm_cyst_loot_soul_wisp", "tag_origin", 1);
  var_76ff015046c9aa1 thread zm_quest::function_b8743f5a9219cf9b(var_76ff015046c9aa1.origin, self.origin, #"hash_88f6d1ad054f367a", 0, undefined, 0, speed, undefined, undefined, 0);
  var_76ff015046c9aa1 waittill(#"curve_done");

  if(utility::fxexists(#"hash_604cfaa80b608b89")) {
    playFXOnTag(utility::getfx(#"hash_929c5a896f6cb634"), var_76ff015046c9aa1, "tag_origin");
  }

  var_76ff015046c9aa1 delete();

  if(isDefined(self.var_be660d5924a1eaaf) && isDefined(self.var_8522d40367bee98b)) {
    self setscriptablepartstate(self.var_be660d5924a1eaaf, self.var_8522d40367bee98b);
  }

  playsoundatpos(self.origin, #"evt_zm_cyst_loot_soul_impact");
  level.alchemy_ee.var_30c3cb60795e9abc--;

  if(level.alchemy_ee.var_30c3cb60795e9abc <= 0) {
    destructible::destroy();
    wait 0.6;
    utility::flag_set("harvest_soul_complete");
  }
}

function private function_90dfdb8bb5b587bc() {
  level endon(#"game_ended");

  while(!utility::flag("start_boss_fight")) {
    wait 1;
  }

  level notify(#"boss_fight_started");

  foreach(material in level.alchemy_ee.materials) {
    if(material.mdl) {
      material.mdl hide();
    }

    if(material.interact) {
      material.interact zm_quest::function_9170db4686f796e2();
    }
  }

  if(level.alchemy_ee.var_28db986f401c2f4e.mdl) {
    level.alchemy_ee.var_28db986f401c2f4e.mdl hide();
  }

  level.alchemy_ee.var_28db986f401c2f4e.interact zm_quest::function_9170db4686f796e2();

  if(level.alchemy_ee.cyst.sbl) {
    level.alchemy_ee.cyst.sbl freescriptable();
  }

  level.alchemy_ee.cyst.interact zm_quest::function_9170db4686f796e2();

  foreach(mdl in level.var_77247bfdb5c8dbd0) {
    if(mdl) {
      mdl hide();
    }
  }

  a_clips = getEntArray("alchemy_clip", #targetname);

  foreach(clip in a_clips) {
    clip hide();
    clip connectpaths();
  }

  if(level callback::exists(#"on_ai_killed", &function_8c5e06ee1e60aeb7)) {
    level callback::remove(#"on_ai_killed", &function_8c5e06ee1e60aeb7);

    foreach(zombie in level.var_b460f69918d4d908) {
      if(!zombie || !isalive(zombie)) {
        continue;
      }

      zombie kill();
    }

    level.var_b460f69918d4d908 = [];
  }

  if(level.alchemy_ee.var_98f0977550cc9110) {
    foreach(zombie in level.alchemy_ee.var_98f0977550cc9110) {
      if(!zombie || !isalive(zombie)) {
        continue;
      }

      zombie kill();
    }
  }

  level.alchemy_ee.var_98f0977550cc9110 = [];

  while(!utility::flag("boss_fight_done")) {
    wait 1;
  }

  foreach(material in level.alchemy_ee.materials) {
    if(material.mdl) {
      material.mdl show();
    }

    if(!material.interact) {
      material.interact = zm_quest::function_91f9590e98d57ff6(material.origin, &function_5ba6bd37d0d2a6ae, &function_29c58890dd0ff38c, "small");
      material.interact.sound = "uin_zm_common_pickup_item_important";
      material.interact.parent = material;
    }
  }

  foreach(mdl in level.var_77247bfdb5c8dbd0) {
    if(mdl) {
      mdl show();
    }
  }

  if(level.alchemy_ee.var_28db986f401c2f4e.mdl) {
    level.alchemy_ee.var_28db986f401c2f4e.mdl show();
  }

  if(level.alchemy_ee.cyst) {
    level.alchemy_ee.cyst.sbl = spawnscriptable("sat_destructible_souleater_cyst_alchemy_ee", level.alchemy_ee.cyst.origin, level.alchemy_ee.cyst.angles);
  }

  a_clips = getEntArray("alchemy_clip", #targetname);

  foreach(clip in a_clips) {
    clip show();
    clip disconnectPaths();
  }

  if(level.var_52c6d92e2b1b482b <= 2) {
    if(!level.alchemy_ee.var_28db986f401c2f4e.interact) {
      var_5b1775a672e308c7 = utility::getStruct("alchemy_bowl_interact", "script_noteworthy");
      level.alchemy_ee.var_28db986f401c2f4e.interact = zm_quest::function_91f9590e98d57ff6(var_5b1775a672e308c7.origin, &function_580cefefc327f377, &function_7302d9bace6f091f, "small");
      level.alchemy_ee.var_28db986f401c2f4e.interact.parent = level.alchemy_ee.var_28db986f401c2f4e;
    }

    if(!level.alchemy_ee.cyst.interact) {
      level.alchemy_ee.cyst.interact = zm_quest::function_91f9590e98d57ff6(level.alchemy_ee.cyst.origin, &function_1850db5fff77be77, &function_588b48ed63184537, "small");
      level.alchemy_ee.cyst.interact.parent = level.alchemy_ee.cyst;
    }

    return;
  }

  if(level.var_52c6d92e2b1b482b == 3) {
    level thread function_9464570ccdf080fd();

    if(!level callback::exists(#"on_ai_killed", &function_8c5e06ee1e60aeb7)) {
      level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
    }

    return;
  }

  if(level.var_52c6d92e2b1b482b == 4) {
    switch (level.alchemy_ee.spawn_aitype) {
      case #"hash_818f3678466848ec":
      case #"hash_99a38be9e88b5244":
      case #"hash_c1fa8721b046b258":
      case #"hash_e54f647382ba2db2":
        level thread function_ca324608b1b53bec(level.alchemy_ee.spawn_aitype);
        break;
      case #"hash_c482c6c109150a4":
        level thread function_ca324608b1b53bec("zombie_base_armored_heavy", 0.5);
        level thread function_ca324608b1b53bec("zombie_methone", 0.5);
        level thread function_ca324608b1b53bec("zombie_mimic_hvt", 0.5);
        level thread function_ca324608b1b53bec("zombie_ghoul_hvt", 0.5);
        break;
    }

    level.alchemy_ee.cyst.sbl destructible::destroy();
    return;
  }

  if(level.var_52c6d92e2b1b482b == 5) {
    level.alchemy_ee.cyst.sbl destructible::destroy();
  }
}

function function_822a5f648dece918() {
  self notify(#"hash_4cf61e728d7b288a");
  self endon(#"hash_4cf61e728d7b288a");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    sphere(self.origin, 10, (1, 0, 0), 0);
    print3d(self.origin, self.var_21ea2a5f47371b4b);
    waitframe();
  }
}

function private function_b87b0f27df117b9() {
  level utility::flag_wait("<dev string:x62>");
  waitframe();
  root = "<dev string:x77>";
  devgui::function_9082edeb5db93280(root);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x93>", "<dev string:x9c>", &debug_vo);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root + "<dev string:xa5>");
  devgui::function_cd4e263c1f3018ae("<dev string:xb3>", "<dev string:xce>" + "<dev string:xe3>", &function_e8036314a4626c30);
  devgui::function_cd4e263c1f3018ae("<dev string:xfd>", "<dev string:xce>" + "<dev string:x118>", &function_e8036314a4626c30);
  devgui::function_cd4e263c1f3018ae("<dev string:x127>", "<dev string:xce>" + "<dev string:x14a>", &function_e8036314a4626c30);
  devgui::function_cd4e263c1f3018ae("<dev string:x15b>", "<dev string:xce>" + "<dev string:x178>", &function_e8036314a4626c30);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root + "<dev string:x189>");
  devgui::function_cd4e263c1f3018ae("<dev string:x199>", "<dev string:x1b0>" + "<dev string:x1c1>", &function_8b2df3fc0874ed12);
  devgui::function_cd4e263c1f3018ae("<dev string:x1cb>", "<dev string:x1b0>" + "<dev string:x1e2>", &function_8b2df3fc0874ed12);
  devgui::function_cd4e263c1f3018ae("<dev string:x1ec>", "<dev string:x1b0>" + "<dev string:x20b>", &function_8b2df3fc0874ed12);
  devgui::function_cd4e263c1f3018ae("<dev string:x215>", "<dev string:x1b0>" + "<dev string:x22e>", &function_8b2df3fc0874ed12);
  devgui::function_77df7fe7dd273e10();
}

function debug_vo() {
  player = level.players[0];

  if(player zm_vo::function_c8eac744bb525580()) {
    player thread zm_vo::function_8c1a12974bd11f01(#"alchemy_ee_end");
    return;
  }

  level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_negative", undefined, undefined, undefined, undefined, undefined, undefined, 1);
}

function function_e8036314a4626c30(params) {
  var_ff75798b22968d50 = params[0];
  function_ca324608b1b53bec(var_ff75798b22968d50);
}

function function_8b2df3fc0874ed12(params) {
  var_f4755a6e5e83677c = params[0];
  level.var_9d8bab492621b48 = level.var_4c15d74beb83d29c[var_f4755a6e5e83677c];
}

# /