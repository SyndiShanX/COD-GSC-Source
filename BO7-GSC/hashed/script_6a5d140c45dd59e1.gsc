/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6a5d140c45dd59e1.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\time_travel.gsc;
#using scripts\mp\weaponmetadata.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_aea5a1566beb211f;

function private autoexec __init__system__() {
  system::register(#"hash_1b4fd7272e3d32a4", undefined, undefined, &post_main);
}

function private post_main() {
  if(!getdvarint(@ "hash_bb9c6e9d56b8b577", 0)) {
    return;
  }

  level._effect["bunker_vfx_break"] = loadfxasset("vfx_sat_levels_zm_mantis_doorbuy_debris_aether_window_unlock");
  level._effect["vfx_meat_cooked"] = loadfxasset("vfx_t10_levels_zm_quartz_smoke_light_ee");
  zm_quest::register_quest_step(#"hash_3fd38e49a0c0f36d", #"hash_e38462977157a9c2", &function_8e1f229fbe8d8c38, &function_c7eb5cec3ff9bcc1);
  zm_quest::register_quest_step(#"hash_3fd38e49a0c0f36d", #"cook_food", &function_ef12daf13094f4f1, &function_b9f27c8654d64a68);
  zm_quest::register_quest_step(#"hash_3fd38e49a0c0f36d", #"hash_50d2c9243b1f0ce0", &function_a1c30eab64be5090, &function_e42f8691df155a39);
  zm_quest::register_quest_step(#"hash_3fd38e49a0c0f36d", #"open_bunker", &function_3927cc7f806715e6, &function_cde1e22001b576c3);
  level utility::flag_wait("begin_round_logic");
  level thread function_881455e938264871();

  function_2e521f175c1b7f2e();
}

function function_881455e938264871() {
  level endon(#"game_ended");

  while(function_76849116fd0c51ff()) {
    if(getdvarint(@ "hash_4b4e34f5a1bb8d1", 0)) {
      break;
    }

    wait 1;
  }

  level thread zm_quest::start_quest(#"hash_3fd38e49a0c0f36d");
}

function function_76849116fd0c51ff() {
  wwq = level.var_d5276f667352396b[#"hash_14b84c237e411165"];
  return wwq && !wwq.completed;
}

function function_8e1f229fbe8d8c38(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(!isDefined(level.var_5fc7b1ff93191543)) {
    level.var_5fc7b1ff93191543 = spawnStruct();
  }

  if(var_97787b06ac7d7c0f) {
    var_661a432ea925a1b0 = utility::getStruct("mannequin_first_meet_loc", "script_noteworthy");
    var_31ebe9efe35efded = spawnscriptable("sat_zm_mantis_mannequin_wish_ee_mannequin", var_661a432ea925a1b0.origin, var_661a432ea925a1b0.angles);
    level.var_5fc7b1ff93191543.var_db405a3c00a166d0 = var_31ebe9efe35efded;
    level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip = getEnt(var_661a432ea925a1b0.targetname, "target");

    if(level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip) {
      level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip solid();
      level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip show();
      level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip disconnectPaths();
    }

    return;
  }

  function_8a2f38bbbdc7d0ff("past");
  function_aa111474553aeb11();
  function_9a23bd1f910022bb();
}

function function_aa111474553aeb11() {
  level endon(#"game_ended");
  var_661a432ea925a1b0 = utility::getStruct("mannequin_first_meet_loc", "script_noteworthy");
  var_31ebe9efe35efded = spawnscriptable("sat_zm_mantis_mannequin_wish_ee_mannequin", var_661a432ea925a1b0.origin, var_661a432ea925a1b0.angles);
  level.var_5fc7b1ff93191543.var_db405a3c00a166d0 = var_31ebe9efe35efded;
  level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip = getEnt(var_661a432ea925a1b0.targetname, "target");

  if(level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip) {
    level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip solid();
    level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip show();
    level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip disconnectPaths();
  }

  var_cf09701b7d8d69c4 = ["zone_house2_downstairs_f"];
  level thread function_e37b458522446d43(var_cf09701b7d8d69c4, "mannequin_uncovered");
  level waittill(#"mannequin_uncovered");
}

function function_e37b458522446d43(var_cfdcb332178e0755, var_dafdd6e681e04ce7) {
  level endon(#"game_ended");

  while(true) {
    foreach(zone in var_cfdcb332178e0755) {
      if(zone_manager::function_91bf10cdf9f58492(zone).size > 0) {
        level notify(var_dafdd6e681e04ce7);
        return;
      }

      wait 0.5;
    }
  }
}

function function_14bc001d037b21e5() {
  var_8fe5248f757dad60 = utility::getStruct("mw_pan_loc", "script_noteworthy");
  level.var_5fc7b1ff93191543.var_691ad10148a80cc = spawn("script_model", var_8fe5248f757dad60.origin);
  level.var_5fc7b1ff93191543.var_691ad10148a80cc.angles = var_8fe5248f757dad60.angles;
  level.var_5fc7b1ff93191543.var_691ad10148a80cc setModel("kitchen_cookware_pan_01");
}

function function_9a23bd1f910022bb() {
  level endon(#"game_ended");
  function_14bc001d037b21e5();
  level.var_5fc7b1ff93191543.var_cbf009dd78df9771 = 0;
  level callback::add("on_zombie_ai_killed", &function_50c65c1f87e18296);
  level waittill(#"hash_c8d66ee50e2f69e1");
}

function function_50c65c1f87e18296(params) {
  var_287182f544859cff = utility::getStruct("pan_kill_distance_check", "script_noteworthy");

  if(distancesquared(params.origin, var_287182f544859cff.origin) < 3600) {
    level.var_5fc7b1ff93191543.var_cbf009dd78df9771 += 1;

    if(level.var_5fc7b1ff93191543.var_cbf009dd78df9771 >= 3) {
      var_a380f12d0c864292 = utility::getStruct("pan_meat_loc", "script_noteworthy");
      var_fea8de71ec616065 = min(params.origin[2] + 40, -60);
      var_8f90d33385aaf158 = (params.origin[0], params.origin[1], var_fea8de71ec616065);
      level.var_5fc7b1ff93191543.var_21ae15d47851e43a = spawn("script_model", var_8f90d33385aaf158);
      level.var_5fc7b1ff93191543.var_21ae15d47851e43a.angles = var_a380f12d0c864292.angles;
      level.var_5fc7b1ff93191543.var_21ae15d47851e43a setModel("food_meat_01");
      playFXOnTag(utility::getfx(#"hash_88f6d1ad054f367a"), level.var_5fc7b1ff93191543.var_21ae15d47851e43a, "tag_origin");
      playsoundatpos(level.var_5fc7b1ff93191543.var_21ae15d47851e43a.origin, #"evt_zm_cyst_loot_soul_wisp");
      var_d524330523e6df2d = level.var_5fc7b1ff93191543.var_21ae15d47851e43a zm_quest::fake_physicslaunch(var_a380f12d0c864292.origin, 150);
      level callback::remove("on_zombie_ai_killed", &function_50c65c1f87e18296);
      wait var_d524330523e6df2d;
      playsoundatpos(level.var_5fc7b1ff93191543.var_21ae15d47851e43a.origin, #"evt_zm_cyst_loot_soul_impact");
      stopFXOnTag(utility::getfx(#"hash_88f6d1ad054f367a"), level.var_5fc7b1ff93191543.var_21ae15d47851e43a, "tag_origin");
      level.var_5fc7b1ff93191543.var_21ae15d47851e43a delete();
      level notify(#"hash_c8d66ee50e2f69e1");
    }
  }
}

function function_c7eb5cec3ff9bcc1(b_skipped, var_97787b06ac7d7c0f) {
  if(!isDefined(level.var_5fc7b1ff93191543)) {
    level.var_5fc7b1ff93191543 = spawnStruct();
  }

  if(!level.var_5fc7b1ff93191543.var_691ad10148a80cc) {
    function_14bc001d037b21e5();
  }

  var_a380f12d0c864292 = utility::getStruct("pan_meat_loc", "script_noteworthy");
  level.var_5fc7b1ff93191543.var_21ae15d47851e43a = spawn("script_model", var_a380f12d0c864292.origin);
  level.var_5fc7b1ff93191543.var_21ae15d47851e43a.angles = var_a380f12d0c864292.angles;
  level.var_5fc7b1ff93191543.var_21ae15d47851e43a setModel("food_meat_01");
}

function function_ef12daf13094f4f1(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    level.var_5fc7b1ff93191543.var_21ae15d47851e43a setModel("cooked::" + "food_meat_01");
    level thread function_31523a990e603bbf();
    return;
  }

  level.var_5fc7b1ff93191543.var_21ae15d47851e43a setCanDamage(1);
  level.var_5fc7b1ff93191543.var_21ae15d47851e43a thread function_f3e974ff79733b51();
  level waittill(#"hash_85bf2f28114b1ba8");
}

function function_f3e974ff79733b51() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isPlayer(attacker)) {
      if(utility::shouldburnfromdamage(objweapon)) {
        level.var_5fc7b1ff93191543.var_21ae15d47851e43a setCanDamage(0);
        wait 1;
        level.var_5fc7b1ff93191543.var_21ae15d47851e43a setModel("cooked::" + "food_meat_01");
        level thread function_31523a990e603bbf();
        attacker thread zm_vo::function_8c1a12974bd11f01(#"hash_523560dbeee001f7", #"bc_flavor_player_positive");
        level notify(#"hash_85bf2f28114b1ba8");
        return;
      }
    }
  }
}

function function_31523a990e603bbf() {
  level endon(#"game_ended");
  level.var_5fc7b1ff93191543.var_21ae15d47851e43a endon(#"death");
  waitframe();

  if(level.var_5fc7b1ff93191543.var_21ae15d47851e43a) {
    playsoundatpos(level.var_5fc7b1ff93191543.var_21ae15d47851e43a.origin, #"hash_4921ffb199428d4f");
    playFXOnTag(level._effect["vfx_meat_cooked"], level.var_5fc7b1ff93191543.var_21ae15d47851e43a, "tag_origin");
  }
}

function function_b9f27c8654d64a68(b_skipped, var_97787b06ac7d7c0f) {
  if(!isDefined(level.var_5fc7b1ff93191543)) {
    level.var_5fc7b1ff93191543 = spawnStruct();
  }

  level thread function_9a2e74043e071dac([level.var_5fc7b1ff93191543.var_21ae15d47851e43a, level.var_5fc7b1ff93191543.var_691ad10148a80cc], "future");

  if(level.var_5fc7b1ff93191543.var_db405a3c00a166d0) {
    level.var_5fc7b1ff93191543.var_db405a3c00a166d0 freescriptable();

    if(level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip) {
      level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip notsolid();
      level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip connectpaths();
      level.var_5fc7b1ff93191543.var_db405a3c00a166d0.clip delete();
    }
  }
}

function function_a1c30eab64be5090(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(var_97787b06ac7d7c0f) {
    return;
  }

  var_cd890af3a4e96a88 = utility::getStruct("mannequin_eat_food_loc", "script_noteworthy");
  level.var_5fc7b1ff93191543.var_835d4472b199c02 = spawnscriptable("sat_zm_mantis_mannequin_wish_ee_mannequin_sit", var_cd890af3a4e96a88.origin, var_cd890af3a4e96a88.angles);
  var_47d43f284b3cb6a7 = utility::getStruct("food_plate_loc", "script_noteworthy");
  steak_loc = utility::getStruct("steak_loc", "script_noteworthy");
  fork_loc = utility::getStruct("fork_loc", "script_noteworthy");
  glasses_loc = utility::getStruct("glasses_loc", "script_noteworthy");
  level.var_5fc7b1ff93191543.var_2fd009835393ced8 = utility::spawn_model("accessory_table_vintage_plate_metal", var_47d43f284b3cb6a7.origin, var_47d43f284b3cb6a7.angles);
  level.var_5fc7b1ff93191543.var_f9d2c7f819b3251f = utility::spawn_model("cooked::food_meat_01", steak_loc.origin, steak_loc.angles);
  level.var_5fc7b1ff93191543.var_2319c57e8a496287 = utility::spawn_model("t10_tableware_cutlery_fork_dinner_01_silver", fork_loc.origin, fork_loc.angles);
  level.var_5fc7b1ff93191543.var_8d0fc4ebf8051ee5 = utility::spawn_model("c_t10_gear_aviator_sunglasses_02_brown", glasses_loc.origin, glasses_loc.angles);
  var_7854a4fcf8b7da9c = ["zone_house2_downstairs_f"];
  level thread function_e37b458522446d43(var_7854a4fcf8b7da9c, "sit_mannequin_uncovered");
  level waittill(#"sit_mannequin_uncovered");
  function_8a2f38bbbdc7d0ff("past");
  level.var_5fc7b1ff93191543.var_835d4472b199c02 freescriptable();
  level.var_5fc7b1ff93191543.var_f9d2c7f819b3251f delete();
  level.var_5fc7b1ff93191543.var_2319c57e8a496287 delete();
  level.var_5fc7b1ff93191543.var_8d0fc4ebf8051ee5 delete();
  level thread function_e37b458522446d43(var_7854a4fcf8b7da9c, "return_to_sit_mannequin");
  level waittill(#"return_to_sit_mannequin");
  powerups::function_7275e99e3c9ca9a2("bonus_points_team", level.var_5fc7b1ff93191543.var_2fd009835393ced8.origin, "quest");
}

function function_9a2e74043e071dac(var_f0110ccab3f4a8a6, timeline) {
  level endon(#"game_ended");
  function_8a2f38bbbdc7d0ff(timeline);

  foreach(item in var_f0110ccab3f4a8a6) {
    if(item) {
      if(item.clip) {
        item.clip notsolid();
        item.clip connectpaths();
        item.clip delete();
      }

      if(item isscriptableinstance()) {
        item freescriptable();
        continue;
      }

      item delete();
    }
  }
}

function function_8a2f38bbbdc7d0ff(timeline) {
  level endon(#"game_ended");
  utility::flag_wait("timetravel_system_ready");

  if(utility::flag("timetravel_ongoing")) {
    utility::flag_waitopen("timetravel_ongoing");
  }

  while(isstruct(namespace_45988aed0166403c::function_c81048da0a68bc6e()) && isstring(namespace_45988aed0166403c::function_c81048da0a68bc6e().name) && namespace_45988aed0166403c::function_c81048da0a68bc6e().name != timeline) {
    wait 1;
  }
}

function function_e42f8691df155a39(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_9a2e74043e071dac([level.var_5fc7b1ff93191543.var_2fd009835393ced8], "past");
}

function function_3927cc7f806715e6(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  var_2cfc2bcc7e162cc1 = utility::getStruct("mannequin_bunker_meet_loc", "script_noteworthy");
  level.var_5fc7b1ff93191543.var_3377088708509c1b = spawnscriptable("sat_zm_mantis_mannequin_wish_ee_mannequin", var_2cfc2bcc7e162cc1.origin, var_2cfc2bcc7e162cc1.angles);
  level.var_5fc7b1ff93191543.var_3377088708509c1b.clip = getEnt(var_2cfc2bcc7e162cc1.targetname, "target");

  if(level.var_5fc7b1ff93191543.var_3377088708509c1b.clip) {
    level.var_5fc7b1ff93191543.var_3377088708509c1b.clip solid();
    level.var_5fc7b1ff93191543.var_3377088708509c1b.clip show();
    level.var_5fc7b1ff93191543.var_3377088708509c1b.clip disconnectPaths();
  }

  if(!isDefined(level.var_5fc7b1ff93191543.var_5d3cf75b2b75e175)) {
    level.var_5fc7b1ff93191543.var_5d3cf75b2b75e175 = 0;
  }

  var_5d86c4d5d0e7bc94 = utility::getStruct("mw_zombie_attaractor", "script_noteworthy");
  var_c1fa958f38d7bd3 = [utility::getStruct("lure_zombie_attack_location", "script_noteworthy")];
  ent = utility::spawn_tag_origin(var_5d86c4d5d0e7bc94.origin, var_5d86c4d5d0e7bc94.angles);
  ent setCanDamage(1);
  ent.health = 10000;
  attractor = zombie_attractor_manager::add_attractor(ent, 0, 600, 1, undefined, &function_2c23b36115b721ca, undefined, zm_utility::function_bd2c15d9f0354e97());
  zombie_attractor_manager::function_a46b4b348405aec3(attractor, var_c1fa958f38d7bd3);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(attractor, 360);
  zombie_attractor_manager::function_a2aab3762aaa055f(attractor, var_5d86c4d5d0e7bc94.origin, (30, 30, 30), (0, 30, 0));
  level thread function_2dca3113e0ce5d9f(ent);
  level waittill(#"hash_459a5930eea026a0");
  playsoundatpos(ent.origin, #"hash_bedf18cc982ec02d");
  playFX(level._effect["bunker_vfx_break"], ent.origin);
  bunker_door = getEnt("bunker_door", "script_noteworthy");
  original_angles = bunker_door.angles;

  if(bunker_door) {
    var_db849b97f9ecdb72 = utility::getStruct(bunker_door.target, "targetname");
    bunker_door rotateTo(var_db849b97f9ecdb72.angles, 0.5);
    bunker_door thread function_3f846fa9b4b605ea(original_angles);
  }

  var_a973697b8fe90e80 = utility::get_array_of_closest(var_5d86c4d5d0e7bc94.origin, level.players, undefined, undefined, 300);

  foreach(player in var_a973697b8fe90e80) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_2aafeb998b41c784", #"bc_flavor_player_positive");
    player playsoundtoplayer("evt_ee_complete_success_stinger", player);
  }

  ent delete();
  function_6248b4a94e8ee2c5();
}

function function_3f846fa9b4b605ea(angles) {
  level endon(#"game_ended");
  self endon(#"death");
  function_8a2f38bbbdc7d0ff("future");

  if(self) {
    self rotateTo(angles, 0.5);
  }
}

function function_6248b4a94e8ee2c5() {
  var_4c2e06924cf3cc6a = % "hash_30d1f71d3877d096";
  var_51e7762161c87a69 = utility::getStruct("final_reward_cache", "script_noteworthy");
  level.var_5fc7b1ff93191543.reward_cache = utility::spawn_model("decor_christmas_gift_04_big", var_51e7762161c87a69.origin, var_51e7762161c87a69.angles);
  var_da6fb44cbe49338d = [];

  foreach(player in level.players) {
    var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_manngeuqin_wish_ee_rewards", "Default");
    interact = common_cache::function_74364c32a1e82886(var_4c2e06924cf3cc6a, var_51e7762161c87a69.origin, 50, &function_20c57d37ed73018a);
    interact sethintonobstruction("show");
    common_cache::function_61ef9e0b74e10aaf(interact.cache, var_8b5270de14dff72e);

    for(i = 0; i < var_8b5270de14dff72e.size; i++) {
      item_name = var_8b5270de14dff72e[i];
      weapondata = undefined;

      if(common_item::function_3cba34a99d02cd9(item_name) == "weapon") {
        var_7459e788130a8c38 = getscriptbundlefieldvalues(item_name, [#"baseweapon", #"rarity"]);
        weaponname = var_7459e788130a8c38.baseweapon;
        rarity = var_7459e788130a8c38.rarity;
        var_45e2a5990e58404e = player weaponmetadata::function_c68204eff69ed046(weaponname);

        if(isDefined(var_45e2a5990e58404e)) {
          item_name = item_weapon::function_3da93a43aae4473d(var_45e2a5990e58404e.basename, rarity);
          weapondata = item_weapon::function_fdc74b9be99fda2f(var_45e2a5990e58404e);
          weapondata.rarity = rarity;
          weapondata.weaponobj = var_45e2a5990e58404e;
        }
      }

      var_af5796be0851ac17 = !isDefined(weapondata);
      common_cache::function_990ee9d9acd2d1d5(interact.cache, player, item_name, undefined, var_af5796be0851ac17, undefined, weapondata);
    }

    interact enableplayeruse(player);
    var_da6fb44cbe49338d[var_da6fb44cbe49338d.size] = interact;
    interact.owner = player;

    foreach(otherplayer in level.players) {
      if(otherplayer != player) {
        interact disableplayeruse(otherplayer);
      }
    }
  }

  level thread function_fdf18b61df226cc3(var_da6fb44cbe49338d);
}

function function_fdf18b61df226cc3(var_da6fb44cbe49338d) {
  level endon(#"game_ended");

  while(var_da6fb44cbe49338d.size > 0) {
    var_42f35ac52d984286 = [];

    foreach(cache_interact in var_da6fb44cbe49338d) {
      if(cache_interact) {
        if(common_cache::iscontainerempty(cache_interact.cache) || !isPlayer(cache_interact.owner)) {
          cache_interact notify(#"death");
          cache_interact delete();
          continue;
        }

        var_42f35ac52d984286[var_42f35ac52d984286.size] = cache_interact;
      }
    }

    var_da6fb44cbe49338d = var_42f35ac52d984286;
    wait 0.5;
  }

  level thread function_9a2e74043e071dac([level.var_5fc7b1ff93191543.reward_cache], "past");
}

function function_20c57d37ed73018a(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_cde1e22001b576c3(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_9a2e74043e071dac([level.var_5fc7b1ff93191543.var_3377088708509c1b], "future");
}

function function_2c23b36115b721ca(attractor, zombie) {
  return function_649077c2f6188850(zombie);
}

function function_649077c2f6188850(zombie) {
  return isalive(zombie) && zombie zombie_utils::function_bf1464d09f4e4b40() && issubstr(zombie.subclass, "zombie_base");
}

function function_2dca3113e0ce5d9f(source) {
  level endon(#"death");

  if(!isDefined(level.var_5fc7b1ff93191543.var_5d3cf75b2b75e175)) {
    level.var_5fc7b1ff93191543.var_5d3cf75b2b75e175 = 0;
  }

  while(true) {
    source waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(function_649077c2f6188850(attacker)) {
      playsoundatpos(source.origin, #"hash_aaa1119e29f964bc");
      level.var_5fc7b1ff93191543.var_5d3cf75b2b75e175++;

      if(level.var_5fc7b1ff93191543.var_5d3cf75b2b75e175 >= 7) {
        level notify(#"hash_459a5930eea026a0");
        return;
      }
    }
  }
}

function function_2e521f175c1b7f2e() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x41>", "<dev string:x41>", &function_e328ed74e37f63c2);
  devgui::function_cd4e263c1f3018ae("<dev string:x52>", "<dev string:x52>", &function_610e8e62af632aff);
  devgui::function_cd4e263c1f3018ae("<dev string:x64>", "<dev string:x64>", &function_90e8c4291531fb95);
  devgui::function_cd4e263c1f3018ae("<dev string:x73>", "<dev string:x73>", &function_19afb910a766b0c1);
  devgui::function_cd4e263c1f3018ae("<dev string:x83>", "<dev string:x83>", &function_b9edf1d7eba11488);
  devgui::function_77df7fe7dd273e10();
}

function function_e328ed74e37f63c2(params) {
  var_661bfb29780f497d = spawn("<dev string:x96>", (79043, -31671, -81));
  var_661bfb29780f497d setModel("<dev string:xa3>");
  circle(var_661bfb29780f497d.origin, 10, undefined, (1, 0, 0), undefined, 20);
  var_a380f12d0c864292 = utility::getStruct("<dev string:xb0>", "<dev string:xbd>");
  var_661bfb29780f497d.angles = var_a380f12d0c864292.angles;
  playFXOnTag(utility::getfx(#"hash_88f6d1ad054f367a"), var_661bfb29780f497d, "<dev string:xcf>");
  var_d524330523e6df2d = var_661bfb29780f497d zm_quest::fake_physicslaunch(var_a380f12d0c864292.origin, 150);
  wait var_d524330523e6df2d;
  stopFXOnTag(utility::getfx(#"hash_88f6d1ad054f367a"), var_661bfb29780f497d, "<dev string:xcf>");
  var_661bfb29780f497d delete();
  var_661bfb29780f497d = spawn("<dev string:x96>", var_a380f12d0c864292.origin);
  var_661bfb29780f497d.angles = var_a380f12d0c864292.angles;
  var_661bfb29780f497d setModel("<dev string:xda>" + "<dev string:xa3>");
  var_661bfb29780f497d setCanDamage(1);
  var_661bfb29780f497d function_f3e974ff79733b51();
}

function function_610e8e62af632aff(params) {
  var_5d86c4d5d0e7bc94 = utility::getStruct("<dev string:xe3>", "<dev string:xbd>");
  var_c1fa958f38d7bd3 = [utility::getStruct("<dev string:xf8>", "<dev string:xbd>")];
  ent = utility::spawn_tag_origin(var_5d86c4d5d0e7bc94.origin, var_5d86c4d5d0e7bc94.angles);
  ent setCanDamage(1);
  ent.health = 10000;
  attractor = zombie_attractor_manager::add_attractor(ent, 0, 600, 1, undefined, &function_2c23b36115b721ca, undefined, zm_utility::function_bd2c15d9f0354e97());
  zombie_attractor_manager::function_a46b4b348405aec3(attractor, var_c1fa958f38d7bd3);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(attractor, 360);
  zombie_attractor_manager::function_a2aab3762aaa055f(attractor, var_5d86c4d5d0e7bc94.origin, (30, 30, 30), (0, 30, 0));
  level thread function_2dca3113e0ce5d9f(ent);
}

function function_90e8c4291531fb95(params) {
  if(!isDefined(level.var_5fc7b1ff93191543.var_5d3cf75b2b75e175)) {
    level.var_5fc7b1ff93191543.var_5d3cf75b2b75e175 = 0;
  }

  level.var_5fc7b1ff93191543.var_5d3cf75b2b75e175++;
}

function function_19afb910a766b0c1(params) {
  function_6248b4a94e8ee2c5();
}

function function_b9edf1d7eba11488(params) {
  bunker_door = getEnt("<dev string:x114>", "<dev string:xbd>");
  original_angles = bunker_door.angles;
  var_db849b97f9ecdb72 = utility::getStruct(bunker_door.target, "<dev string:x120>");
  bunker_door rotateTo(var_db849b97f9ecdb72.angles, 0.5);
  wait 5;
  bunker_door rotateTo(bunker_door.angles, 0.5);
}

# /