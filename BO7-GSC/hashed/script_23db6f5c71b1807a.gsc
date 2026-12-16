/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_23db6f5c71b1807a.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_596b87215f1ff115;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\content_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace fw_ammomod;

function private autoexec __init__system__() {
  system::register("fw_ammomod", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_1234f599590adab2();
}

function function_1234f599590adab2() {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  level endon(#"game_ended");
  var_72ad2adbe682d439 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"];
  utility::flag_wait("ammo_mods_ready");
  utility::flag_init("fw_ready");
  procpercent = var_72ad2adbe682d439.procpercent ?? 0.15;
  var_a3e31d9c9d0c8ca6 = var_72ad2adbe682d439.var_9225566c1a61c6ca ?? 0.03;
  cooldownentity = var_72ad2adbe682d439.cooldownentity ?? 0;
  cooldownattacker = var_72ad2adbe682d439.cooldownattacker ?? 40;
  cooldownglobal = var_72ad2adbe682d439.cooldownglobal ?? 1;
  var_92c00cb857963986 = var_72ad2adbe682d439.occursondeath ?? 1;
  var_2d38a15555828531 = var_72ad2adbe682d439.var_2d38a15555828531 ?? "";
  var_1c73b60ea00808df = var_72ad2adbe682d439.var_1c73b60ea00808df ?? "";
  element = var_72ad2adbe682d439.element ?? "dark";
  level.var_b79594ea0c5b7d6f = throttle::throttle_initialize("fw_ammomod", 2);
  level._effect["temp_beam"] = loadfxasset("vfx_jup_ob_summon_beam");
  level._effect["fx_trail"] = loadfxasset("vfx_sat_zm_weapons_fireworks_trail_zmb");
  level._effect["fx_burst"] = loadfxasset("vfx_sat_zm_weapons_fireworks_burst_ch");
  level._effect["fx_small"] = loadfxasset("vfx_sat_zm_weapons_fireworks_zmb_impact_small");
  level._effect["fx_middle"] = loadfxasset("vfx_sat_zm_weapons_fireworks_zmb_impact_middle");
  level._effect["fx_large"] = loadfxasset("vfx_sat_zm_weapons_fireworks_zmb_impact_large");
  level._effect["fx_weeping_willow"] = loadfxasset("vfx_sat_zm_weapons_fireworks_weeping_willow_purple_01");
  level._effect["fx_fire_wheel"] = loadfxasset("vfx_sat_zm_weapons_fireworks_fire_wheel_purple");
  level._effect["fx_trail_yellow"] = loadfxasset("vfx_sat_zm_weapons_fireworks_trail_zmb_yellow");
  level._effect["fx_burst_yellow"] = loadfxasset("vfx_sat_zm_weapons_fireworks_burst_ch_yellow");
  level._effect["fx_small_yellow"] = loadfxasset("vfx_sat_zm_weapons_fireworks_zmb_impact_small_yellow");
  level._effect["fx_middle_yellow"] = loadfxasset("vfx_sat_zm_weapons_fireworks_zmb_impact_middle_yellow");
  level._effect["fx_large_yellow"] = loadfxasset("vfx_sat_zm_weapons_fireworks_zmb_impact_large_yellow");
  level._effect["fx_weeping_willow_yellow"] = loadfxasset("vfx_sat_zm_weapons_fireworks_weeping_willow_yellow_01");
  level._effect["fx_fire_wheel_yellow"] = loadfxasset("vfx_sat_zm_weapons_fireworks_fire_wheel_yellow");
  level._effect["fx_trail_green"] = loadfxasset("vfx_sat_zm_weapons_fireworks_trail_zmb_green");
  level._effect["fx_burst_green"] = loadfxasset("vfx_sat_zm_weapons_fireworks_burst_ch_green");
  level._effect["fx_small_green"] = loadfxasset("vfx_sat_zm_weapons_fireworks_zmb_impact_small_green");
  level._effect["fx_middle_green"] = loadfxasset("vfx_sat_zm_weapons_fireworks_zmb_impact_middle_green");
  level._effect["fx_large_green"] = loadfxasset("vfx_sat_zm_weapons_fireworks_zmb_impact_large_green");
  level._effect["fx_weeping_willow_green"] = loadfxasset("vfx_sat_zm_weapons_fireworks_weeping_willow_green_01");
  level._effect["fx_fire_wheel_green"] = loadfxasset("vfx_sat_zm_weapons_fireworks_fire_wheel_green");
  level._effect["firework_vfx"] = loadfxasset("vfx_sat_zm_weapons_fireworks_ground");
  level.var_a514debfcdaa0643 = [];
  level.var_b217707e7d9798a5 = [];
  level.var_825bf66413ecba43 = 0;
  ammo_mod::function_6375ba921e1ad6ed("fw_ammomod", var_72ad2adbe682d439.id ?? 8, procpercent, var_a3e31d9c9d0c8ca6, cooldownentity, cooldownattacker, cooldownglobal, var_92c00cb857963986, &function_80f2e0db26abd781, var_2d38a15555828531, var_1c73b60ea00808df, &function_e9931a59fd74bcbb, element);
  callback::add(#"on_ai_killed", &function_9b0055fdba809108);
  utility::flag_set("fw_ready");

  level thread function_f94b609ce0b285b6();
}

function function_7d2ed88e3e2bee8d(damage) {
  var_508b8e476f4ac9a9 = self.health - damage < 1;

  if(var_508b8e476f4ac9a9) {
    self.var_e797f68de73ece4e = "_fworks";
  }
}

function function_e595ac2ffb7cd0e0() {
  var_d49a24a0f2cfda93 = randomintrange(1, 4);

  switch (var_d49a24a0f2cfda93) {
    case 1:
      return "";
    case 2:
      return "_yellow";
    case 3:
      return "_green";
    default:
      return "";
  }
}

function function_234e1d6e5e1f3850(func) {
  level.var_a514debfcdaa0643[level.var_a514debfcdaa0643.size] = func;
}

function function_6c4fe0655748c82e(func) {
  level.var_b217707e7d9798a5[level.var_b217707e7d9798a5.size] = func;
}

function function_e9931a59fd74bcbb() {
  if(level.ammo_mods["fw_ammomod"].var_619b827d8f50a2bf[self.basearchetype]) {
    return false;
  }

  if(isDefined(self.var_2d15dfafdf82acc7)) {
    var_81241b7230a734b8 = [[self.var_2d15dfafdf82acc7]]();

    if(!var_81241b7230a734b8) {
      return false;
    }
  }

  foreach(var_511d306b51d343a2 in level.var_b217707e7d9798a5) {
    if(![[var_511d306b51d343a2]]()) {
      return false;
    }
  }

  return true;
}

function function_80f2e0db26abd781(var_496ddc075f150eb2) {
  death = var_496ddc075f150eb2.death;
  attacker = var_496ddc075f150eb2.attacker;
  mod = var_496ddc075f150eb2.mod;
  sweapon = var_496ddc075f150eb2.sweapon;
  vpoint = var_496ddc075f150eb2.vpoint;
  shitloc = var_496ddc075f150eb2.shitloc;
  modelindex = var_496ddc075f150eb2.modelindex;
  var_b121bc46582c97be = var_496ddc075f150eb2.var_b121bc46582c97be;

  if(level.var_a514debfcdaa0643.size > 0) {
    foreach(var_511d306b51d343a2 in level.var_a514debfcdaa0643) {
      [[var_511d306b51d343a2]](death, attacker, mod, sweapon, vpoint, shitloc, modelindex);
    }

    return;
  }

  thread function_5429750f788a9e59(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, undefined, undefined, undefined, undefined, var_b121bc46582c97be);
}

function function_5429750f788a9e59(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8, var_b121bc46582c97be) {
  if(!isPlayer(attacker)) {
    return;
  }

  var_d65403cb5e8d0346 = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"fw_big_game");
  var_47e904631943f3ec = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"fw_farfalle");
  var_bc697ed20567b32 = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"fw_big_bang");
  var_a468199485ca842f = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"fw_weeping_willow");
  var_11f8a7de0ef3eb81 = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"fw_fire_wheel");
  var_35e804150e9f8cf9 = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"fw_starlight");
  var_1d7359f489e35164 = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"fw_condensed_yield");
  var_1d821a845ac20b8f = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_33045a30e554b4b9");
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();
  var_5e43b809132e2d4f = content_manager::spawn_script_model(self, "tag_fw_center", 0, 1);
  var_5e43b809132e2d4f.origin = self gettagorigin(function_801d9c8d1eff0323());

  if(var_d65403cb5e8d0346) {
    if(ai_tier == 3) {
      var_9f3f2a4b4ff74794 = level.zombie_augments[#"fw_big_game"].var_5c9f8d3e4285a6f1 ?? 4;
      var_a78ed65624d13ab0 = level.zombie_augments[#"fw_big_game"].var_896ab5a3ddf6c08f ?? 3;
      var_335c0276c05ca7bf = level.zombie_augments[#"fw_big_game"].var_16b6439fde2126ad ?? 2;

      for(i = 0; i < var_9f3f2a4b4ff74794; i++) {
        if(isalive(self)) {
          var_5e43b809132e2d4f.origin = self gettagorigin(function_801d9c8d1eff0323());
          thread function_2b2e4497e6ffdd0c(attacker, sweapon);
        }

        var_c3acb2f3955ba187 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_c3acb2f3955ba187 ?? 100;
        var_2c7cb514b6c7f524 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_2c7cb514b6c7f524 ?? 5;
        upvec = vectorNormalize(anglestoup(var_5e43b809132e2d4f.angles));
        var_defae6d22c078755 = var_5e43b809132e2d4f.origin + upvec * var_c3acb2f3955ba187;
        var_5e43b809132e2d4f function_64c1b30c96718dd1(var_defae6d22c078755, var_a78ed65624d13ab0, var_d65403cb5e8d0346, var_35e804150e9f8cf9, var_1d7359f489e35164, var_1d821a845ac20b8f, var_5e43b809132e2d4f, attacker, 0);
        wait var_335c0276c05ca7bf;
      }

      if(isDefined(var_5e43b809132e2d4f)) {
        var_5e43b809132e2d4f delete();
      }
    } else {
      var_c3acb2f3955ba187 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_c3acb2f3955ba187 ?? 100;
      var_2c7cb514b6c7f524 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_2c7cb514b6c7f524 ?? 5;
      upvec = vectorNormalize(anglestoup(var_5e43b809132e2d4f.angles));
      var_defae6d22c078755 = var_5e43b809132e2d4f.origin + upvec * var_c3acb2f3955ba187;
      var_5e43b809132e2d4f thread function_64c1b30c96718dd1(var_defae6d22c078755, var_2c7cb514b6c7f524, var_d65403cb5e8d0346, var_35e804150e9f8cf9, var_1d7359f489e35164, var_1d821a845ac20b8f, var_5e43b809132e2d4f, attacker);
      thread function_2b2e4497e6ffdd0c(attacker, sweapon);
    }
  } else if(var_11f8a7de0ef3eb81) {
    var_5e43b809132e2d4f thread function_2f19a9ff87b47982(var_5e43b809132e2d4f.origin, var_5e43b809132e2d4f, attacker, var_bc697ed20567b32, var_35e804150e9f8cf9, var_1d7359f489e35164, sweapon);
  } else if(ai_tier == 1 || ai_tier == 2) {
    if(var_47e904631943f3ec) {
      var_2c7cb514b6c7f524 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_2c7cb514b6c7f524 ?? 5;
      var_5e43b809132e2d4f thread function_6bfc34d0d74bcae9(var_2c7cb514b6c7f524, var_35e804150e9f8cf9, var_1d7359f489e35164, var_5e43b809132e2d4f, attacker, sweapon);
    } else if(var_a468199485ca842f) {
      var_2c7cb514b6c7f524 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_2c7cb514b6c7f524 ?? 5;
      var_5e43b809132e2d4f thread function_7a8cbca50265675c(var_2c7cb514b6c7f524, var_35e804150e9f8cf9, var_1d7359f489e35164, var_5e43b809132e2d4f, attacker, sweapon);
    } else {
      var_c3acb2f3955ba187 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_c3acb2f3955ba187 ?? 100;
      var_2c7cb514b6c7f524 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_2c7cb514b6c7f524 ?? 5;
      upvec = vectorNormalize(anglestoup(var_5e43b809132e2d4f.angles));
      var_defae6d22c078755 = var_5e43b809132e2d4f.origin + upvec * var_c3acb2f3955ba187;
      var_5e43b809132e2d4f thread function_64c1b30c96718dd1(var_defae6d22c078755, var_2c7cb514b6c7f524, var_d65403cb5e8d0346, var_35e804150e9f8cf9, var_1d7359f489e35164, var_1d821a845ac20b8f, var_5e43b809132e2d4f, attacker, undefined, sweapon, var_b121bc46582c97be);
    }
  }

  if(!var_d65403cb5e8d0346) {
    thread function_2b2e4497e6ffdd0c(attacker, sweapon);
  }
}

function function_2b2e4497e6ffdd0c(attacker, sweapon) {
  self endon(#"death");
  level endon(#"game_ended");

  if(self.aicategory == "elite") {
    var_2b5d1dc7ccc7c88 = level.zombie_augments[#"fw_big_game"].var_28d12277bd509a2a ?? 1.5;
  } else {
    var_2b5d1dc7ccc7c88 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_35bf0db939ed38fb ?? 2;
  }

  waitframe();

  if(isalive(self)) {
    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
    function_7d2ed88e3e2bee8d(var_1a1c333cb875e7e1 * var_2b5d1dc7ccc7c88);
    function_f64bd7aba260e5c5(var_1a1c333cb875e7e1 * var_2b5d1dc7ccc7c88, self.origin, attacker, attacker, "MOD_UNKNOWN", sweapon, undefined, undefined, 1610678272);
  }
}

function function_801d9c8d1eff0323() {
  str_tag = "tag_origin";

  if(self tagexists("j_spineupper")) {
    str_tag = "j_spineupper";
  } else if(self tagexists("j_spine4")) {
    str_tag = "j_spine4";
  }

  return str_tag;
}

function function_3430515fe314df28(potential_enemies, var_5e43b809132e2d4f, radius, var_3b88955ecb0e18cc, loopcount, attacker, sweapon) {
  contents = trace::create_character_contents();

  if(!isDefined(potential_enemies)) {
    potential_enemies = [];
  }

  ignore_list = function_1ded0c1c9f14f10b(potential_enemies, []);
  var_9b2ba4c48afd9aeb = 360 / var_3b88955ecb0e18cc;
  current_angle = 0;
  var_9bc3f0bfa712053a = level.zombie_augments[#"fw_farfalle"].var_3e89cf80636063b6 ?? 0.5;
  var_a86a699e221b3d61 = level.zombie_augments[#"fw_farfalle"].var_3bc7036d157551d ?? 75;

  while(current_angle < 360 * loopcount) {
    potential_enemies = [];
    new_angle = anglesToForward((0, var_5e43b809132e2d4f.angles[1] + current_angle, 0));
    end_point = var_5e43b809132e2d4f.origin + new_angle * radius;
    var_4850f74fd4f47aef = physics_raycast(var_5e43b809132e2d4f.origin, end_point, contents, ignore_list, 0, "physicsquery_all", 0, 1);
    ignore_list = function_1ded0c1c9f14f10b(var_4850f74fd4f47aef, ignore_list);
    potential_enemies = arraycombine(potential_enemies, var_4850f74fd4f47aef);

    if(getdvarint(@ "hash_d783e7a13e686fd8", 0)) {
      var_d4618b70ea2e3eee = int(3 / level.framedurationseconds);
      line(var_5e43b809132e2d4f.origin, end_point, var_4850f74fd4f47aef.size > 0 ? (0, 1, 0) : (1, 0, 0), 1, 1, var_d4618b70ea2e3eee);
    }

    var_81d6cff25d8ae3db = content_manager::spawn_script_model(self, "tag_fw_center", 0, 1);
    var_81d6cff25d8ae3db.origin = var_5e43b809132e2d4f.origin;
    color = function_e595ac2ffb7cd0e0();
    playFX(utility::getfx("fx_burst" + color), var_81d6cff25d8ae3db.origin);
    playFXOnTag(utility::getfx("fx_trail" + color), var_81d6cff25d8ae3db, "tag_origin");
    var_81d6cff25d8ae3db playSound(#"hash_bb0f5959b16c6e90");
    var_81d6cff25d8ae3db moveTo(end_point, 0.75);
    var_81d6cff25d8ae3db thread function_bbd1a8c25ede3db1(0.75, color);
    current_angle += var_9b2ba4c48afd9aeb;

    if(!isDefined(var_81d6cff25d8ae3db.origin) || !isDefined(var_a86a699e221b3d61) || !isDefined(contents) || !isDefined(ignore_list)) {
      continue;
    }

    spherecasts = physics_querypoint(var_81d6cff25d8ae3db.origin, var_a86a699e221b3d61, contents, ignore_list, "physicsquery_all");
    potential_enemies = arraycombine(potential_enemies, spherecasts);
    color = function_e595ac2ffb7cd0e0();
    playFX(utility::getfx("fx_large" + color), var_81d6cff25d8ae3db.origin);

    foreach(zombie in potential_enemies) {
      if(isai(zombie["entity"]) && isalive(zombie["entity"]) && !zombie["entity"] zombie_utils::function_bf1464d09f4e4b40()) {
        zombie["entity"] thread function_a886ab23b7d2f151(attacker, sweapon);
      }
    }

    wait var_9bc3f0bfa712053a;
  }
}

function function_bbd1a8c25ede3db1(time, color) {
  wait time;

  if(isDefined(self)) {
    playFX(utility::getfx("fx_burst" + color), self.origin);
    playsoundatpos(self.origin, #"hash_a5c0495e78d77572");
    self delete();
  }
}

function function_1ded0c1c9f14f10b(var_ca4611d8547ec442, ignore_list) {
  foreach(result in var_ca4611d8547ec442) {
    if(!isDefined(result["entity"])) {
      continue;
    }

    ignore_list[ignore_list.size] = result["entity"];
  }

  return ignore_list;
}

function function_7a8cbca50265675c(var_114c8bd089ea949d, var_35e804150e9f8cf9, var_1d7359f489e35164, var_5e43b809132e2d4f, attacker, sweapon) {
  attacker endon(#"disconnect");
  level endon(#"game_ended");
  var_8019fd06b7c85a49 = var_114c8bd089ea949d;

  if(var_35e804150e9f8cf9) {
    var_8019fd06b7c85a49 = var_114c8bd089ea949d + 2;
  }

  scriptable = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_376a9551acf0e492 ?? "ammomod_proc_fw";
  var_5e43b809132e2d4f.var_b605e0406c104f1d = spawnscriptable(scriptable, var_5e43b809132e2d4f.origin);

  if(isDefined(var_5e43b809132e2d4f.var_b605e0406c104f1d)) {
    var_5e43b809132e2d4f.var_b605e0406c104f1d setscriptablepartstate("fw", "fire");
  }

  wait 1;

  if(isDefined(var_5e43b809132e2d4f.var_b605e0406c104f1d)) {
    var_5e43b809132e2d4f.var_b605e0406c104f1d setscriptablepartstate("fw", "idle");
    var_5e43b809132e2d4f.var_b605e0406c104f1d freescriptable();
  }

  var_dd75b96fa2381048 = level.zombie_augments[#"fw_weeping_willow"].var_47f40a8518d24850 ?? 500;
  duration = level.zombie_augments[#"fw_weeping_willow"].var_58ffc733ad2007de ?? 10;

  if(var_1d7359f489e35164) {
    var_8f53734bf423dd5f = level.zombie_augments[#"fw_condensed_yield"].var_2aa8e1eac74b0711 ?? 0.35;
    var_dd75b96fa2381048 *= 1 + var_8f53734bf423dd5f;
  }

  var_803ea8d304e3f41e = level.zombie_augments[#"fw_weeping_willow"].var_2ec208777cf59ced ?? 500;

  for(i = 0; i < var_8019fd06b7c85a49; i++) {
    rand_dist = randomfloatrange(0, var_dd75b96fa2381048);
    rand_dir = anglesToForward((0, randomint(360), 0));
    point_picked = var_5e43b809132e2d4f.origin + rand_dir * rand_dist;
    navmesh_point = getclosestpointonnavmesh(point_picked);

    if(isDefined(navmesh_point)) {
      upvec = vectorNormalize(anglestoup(var_5e43b809132e2d4f.angles));
      var_defae6d22c078755 = var_5e43b809132e2d4f.origin + upvec * 100;
      var_46e46e7e7783a5e4 = vectorNormalize(var_defae6d22c078755 - navmesh_point);
      scalar = rand_dist / var_803ea8d304e3f41e * 0.001;
      var_46e46e7e7783a5e4 = var_46e46e7e7783a5e4 * scalar / 2;
      var_81d6cff25d8ae3db = magicgrenademanual("fw_ammomod_missile", var_defae6d22c078755, var_46e46e7e7783a5e4, 99999);
      var_81d6cff25d8ae3db playSound(#"hash_bb0f5959b16c6e90");

      if(isDefined(var_81d6cff25d8ae3db)) {
        new_color = function_e595ac2ffb7cd0e0();
        playFXOnTag(utility::getfx("fx_trail" + new_color), var_81d6cff25d8ae3db, "tag_origin");
        wait randomintrange(200, 800) * 0.001;
        var_81d6cff25d8ae3db thread function_7257b0b3c78b0e86(attacker, navmesh_point, duration, var_803ea8d304e3f41e, var_81d6cff25d8ae3db, new_color, sweapon);
      }
    }
  }
}

function function_6bfc34d0d74bcae9(var_114c8bd089ea949d, var_35e804150e9f8cf9, var_1d7359f489e35164, var_5e43b809132e2d4f, attacker, sweapon) {
  var_8019fd06b7c85a49 = var_114c8bd089ea949d;

  if(var_35e804150e9f8cf9) {
    var_8019fd06b7c85a49 = var_114c8bd089ea949d + 2;
  }

  scriptable = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_376a9551acf0e492 ?? "ammomod_proc_fw";
  var_5e43b809132e2d4f.var_b605e0406c104f1d = spawnscriptable(scriptable, var_5e43b809132e2d4f.origin);

  if(isDefined(var_5e43b809132e2d4f.var_b605e0406c104f1d)) {
    var_5e43b809132e2d4f.var_b605e0406c104f1d setscriptablepartstate("fw", "fire");
  }

  wait 1;

  if(isDefined(var_5e43b809132e2d4f.var_b605e0406c104f1d)) {
    var_5e43b809132e2d4f.var_b605e0406c104f1d setscriptablepartstate("fw", "idle");
    var_5e43b809132e2d4f.var_b605e0406c104f1d freescriptable();
  }

  var_dd75b96fa2381048 = level.zombie_augments[#"fw_farfalle"].var_85015e0213188388 ?? 500;

  if(var_1d7359f489e35164) {
    var_8f53734bf423dd5f = level.zombie_augments[#"fw_condensed_yield"].var_2aa8e1eac74b0711 ?? 0.35;
    var_dd75b96fa2381048 *= 1 + var_8f53734bf423dd5f;
  }

  var_2663409424874d7b = level.zombie_augments[#"fw_farfalle"].var_a7d1b6941bdf626a ?? 1;
  var_3e5df7c437647749 = [];
  function_3430515fe314df28(var_3e5df7c437647749, var_5e43b809132e2d4f, var_dd75b96fa2381048, var_8019fd06b7c85a49, var_2663409424874d7b, attacker, sweapon);
  self delete();
}

function function_2f19a9ff87b47982(position, var_5e43b809132e2d4f, attacker, var_bc697ed20567b32, var_35e804150e9f8cf9, var_1d7359f489e35164, sweapon) {
  var_d01d41646eb91b26 = level.zombie_augments[#"fw_fire_wheel"].var_f350bcb744d635c2 ?? 75;
  var_24af5809fd29fc7b = level.zombie_augments[#"fw_fire_wheel"].var_806e5c2bdd2c327 ?? 75;
  var_a9b958233852d5f1 = level.zombie_augments[#"fw_fire_wheel"].var_4ef362b43139e17d ?? 1;
  var_dc683137557d27ab = level.zombie_augments[#"fw_fire_wheel"].var_81492b47117fe3f7 ?? 360;

  if(var_1d7359f489e35164) {
    var_8f53734bf423dd5f = level.zombie_augments[#"fw_condensed_yield"].var_2aa8e1eac74b0711 ?? 0.35;
    var_d01d41646eb91b26 *= 1 + var_8f53734bf423dd5f;
  }

  scriptable = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_376a9551acf0e492 ?? "ammomod_proc_fw";
  var_5e43b809132e2d4f.var_b605e0406c104f1d = spawnscriptable(scriptable, var_5e43b809132e2d4f.origin);
  var_9b2ba4c48afd9aeb = 180;

  if(var_35e804150e9f8cf9) {
    var_9b2ba4c48afd9aeb = 120;
  }

  current_angle = 0;

  while(current_angle < 360) {
    new_angle = anglesToForward((0, var_5e43b809132e2d4f.angles[1] + current_angle, 0));
    end_point = var_5e43b809132e2d4f.origin + new_angle * var_24af5809fd29fc7b;
    var_5e43b809132e2d4f thread function_bdaf400e763c3ca7(var_5e43b809132e2d4f, end_point, var_d01d41646eb91b26, var_a9b958233852d5f1, var_dc683137557d27ab, attacker, var_bc697ed20567b32, sweapon);
    current_angle += var_9b2ba4c48afd9aeb;
    waitframe();
  }

  var_5e43b809132e2d4f.var_b605e0406c104f1d freescriptable();
  self delete();
}

function function_bdaf400e763c3ca7(var_5e43b809132e2d4f, origin, var_d01d41646eb91b26, var_a9b958233852d5f1, var_dc683137557d27ab, attacker, var_bc697ed20567b32, sweapon) {
  start_time = gettime();
  current_time = 0;
  var_c21998e45f4938ab = content_manager::spawn_script_model(var_5e43b809132e2d4f, "tag_fw_center", 0, 1);
  var_c21998e45f4938ab.origin = origin;
  var_c21998e45f4938ab playSound(#"hash_fc2673ceef7f7afc");
  color = function_e595ac2ffb7cd0e0();
  playFXOnTag(utility::getfx("fx_fire_wheel" + color), var_c21998e45f4938ab, "tag_origin");

  iprintlnbold(color);

  thread function_a60243e252eeb48e(var_c21998e45f4938ab, var_d01d41646eb91b26, var_a9b958233852d5f1, attacker, color, var_bc697ed20567b32, sweapon);

  while(current_time < 500) {
    current_time += utility::function_6f5d2e1f1ff70482(gettime() - start_time);
    waitframe();
  }

  var_c21998e45f4938ab delete();
}

function function_a60243e252eeb48e(center, radius, damage, attacker, color, var_bc697ed20567b32, sweapon) {
  while(isDefined(center)) {
    var_6f5c0bece5deb66e = getaiarrayinradius(center.origin, radius);

    foreach(ai in var_6f5c0bece5deb66e) {
      if(attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
        if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](attacker, ai)) {
          continue;
        }
      }

      if(isalive(ai) && isDefined(ai.maxhealth) && !ai zombie_utils::function_bf1464d09f4e4b40()) {
        ai_tier = ai namespace_56c17948148b183f::function_feef09f91455fd5a();
        round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(ai.origin);
        var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

        if(var_bc697ed20567b32 && (ai_tier == 2 || ai_tier == 3)) {
          var_b148295f865d019 = level.zombie_augments[#"fw_big_bang"].var_e8b0492496ff6ce6 ?? 1.5;
          ai function_7d2ed88e3e2bee8d(var_1a1c333cb875e7e1 * var_b148295f865d019);
          ai function_f64bd7aba260e5c5(var_1a1c333cb875e7e1 * var_b148295f865d019, self.origin, attacker, attacker, "MOD_UNKNOWN", sweapon, undefined, undefined, 1610678272);

          if(isDefined(level.var_b79594ea0c5b7d6f)) {
            throttle::throttle_wait_in_queue(level.var_b79594ea0c5b7d6f, ai);
          }

          continue;
        }

        ai function_7d2ed88e3e2bee8d(var_1a1c333cb875e7e1 * damage);
        ai function_f64bd7aba260e5c5(var_1a1c333cb875e7e1 * damage, center.origin, attacker, attacker, "MOD_UNKNOWN", sweapon, undefined, undefined, 1610678272);

        if(isDefined(level.var_b79594ea0c5b7d6f)) {
          throttle::throttle_wait_in_queue(level.var_b79594ea0c5b7d6f, ai);
        }
      }
    }

    if(isDefined(center)) {
      center playSound(#"hash_4493ce1494ecc83d");
    }

    wait 0.5;
  }
}

function function_64c1b30c96718dd1(position, var_114c8bd089ea949d, var_d65403cb5e8d0346, var_35e804150e9f8cf9, var_1d7359f489e35164, var_1d821a845ac20b8f, var_5e43b809132e2d4f, attacker, var_d12a9c0b221f1223 = 1, sweapon, var_b121bc46582c97be) {
  var_8019fd06b7c85a49 = var_114c8bd089ea949d;

  if(var_35e804150e9f8cf9) {
    var_8019fd06b7c85a49 = var_114c8bd089ea949d + 2;
  }

  scriptable = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_376a9551acf0e492 ?? "ammomod_proc_fw";
  var_5e43b809132e2d4f.var_b605e0406c104f1d = spawnscriptable(scriptable, var_5e43b809132e2d4f.origin);

  if(isDefined(var_5e43b809132e2d4f.var_b605e0406c104f1d)) {
    var_5e43b809132e2d4f.var_b605e0406c104f1d setscriptablepartstate("fw", "fire");
  }

  wait 1;

  if(isDefined(var_5e43b809132e2d4f.var_b605e0406c104f1d)) {
    var_5e43b809132e2d4f.var_b605e0406c104f1d setscriptablepartstate("fw", "idle");
    var_5e43b809132e2d4f.var_b605e0406c104f1d freescriptable();
  }

  var_dd75b96fa2381048 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_dd75b96fa2381048 ?? 500;

  if(var_1d7359f489e35164) {
    var_8f53734bf423dd5f = level.zombie_augments[#"fw_condensed_yield"].var_2aa8e1eac74b0711 ?? 0.35;
    var_dd75b96fa2381048 *= 1 + var_8f53734bf423dd5f;
  }

  if(var_b121bc46582c97be) {
    nearby_players = getplayersinradius(position, var_dd75b96fa2381048, undefined, undefined, undefined, team_utility::getotherteam(attacker.team));
  }

  var_3e5df7c437647749 = getaiarrayinradius(position, var_dd75b96fa2381048);

  if(isPlayer(attacker)) {
    if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
      var_3e5df7c437647749 = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_3e5df7c437647749, attacker);
    }
  }

  var_ebe5b1c95865802b = [];
  var_b8c6febba9316c5f = [];
  var_f9429974aeea6b33 = [];
  var_dee03cdcfaa19a68 = [];

  if(var_d65403cb5e8d0346) {
    foreach(zombie in var_3e5df7c437647749) {
      if(zombie.var_1b42fde5e2f63855) {
        continue;
      }

      ai_tier = zombie namespace_56c17948148b183f::function_feef09f91455fd5a();

      switch (ai_tier) {
        case 1:
          var_ebe5b1c95865802b[var_ebe5b1c95865802b.size] = zombie;
          break;
        case 2:
          var_b8c6febba9316c5f[var_b8c6febba9316c5f.size] = zombie;
          break;
        case 3:
          var_f9429974aeea6b33[var_f9429974aeea6b33.size] = zombie;
          break;
        default:
          break;
      }
    }

    var_ebe5b1c95865802b = arrayrandomize(var_ebe5b1c95865802b);
    var_b8c6febba9316c5f = arrayrandomize(var_b8c6febba9316c5f);
    var_f9429974aeea6b33 = arrayrandomize(var_f9429974aeea6b33);
    var_3e5df7c437647749 = [];
    var_3e5df7c437647749 = arraycombine(var_3e5df7c437647749, var_f9429974aeea6b33);
    var_3e5df7c437647749 = arraycombine(var_3e5df7c437647749, var_b8c6febba9316c5f);
    var_3e5df7c437647749 = arraycombine(var_3e5df7c437647749, var_ebe5b1c95865802b);
    var_dee03cdcfaa19a68 = utility::array_slice(var_3e5df7c437647749, 0, minint(var_8019fd06b7c85a49, var_3e5df7c437647749.size));
  } else {
    foreach(zombie in var_3e5df7c437647749) {
      if(zombie.var_1b42fde5e2f63855) {
        var_3e5df7c437647749 = arrayremove(var_3e5df7c437647749, zombie);
      }
    }

    var_dee03cdcfaa19a68 = var_3e5df7c437647749;

    if(nearby_players.size > 0) {
      var_dee03cdcfaa19a68 = arraycombine(var_dee03cdcfaa19a68, nearby_players);
    }

    if(var_8019fd06b7c85a49 < var_dee03cdcfaa19a68.size) {
      var_dee03cdcfaa19a68 = utility::array_random_slice(var_dee03cdcfaa19a68, minint(var_8019fd06b7c85a49, var_dee03cdcfaa19a68.size));
    }
  }

  var_5883c0aecc2cca37 = var_8019fd06b7c85a49;
  var_9a2a8d1c672c7efa = 0;
  var_3c82a541e87599ee = 0;

  while(var_9a2a8d1c672c7efa < var_5883c0aecc2cca37) {
    if(var_3c82a541e87599ee >= var_dee03cdcfaa19a68.size) {
      var_3c82a541e87599ee = 0;
    }

    enemy = var_dee03cdcfaa19a68[var_3c82a541e87599ee];

    if(isalive(enemy) && !enemy zombie_utils::function_bf1464d09f4e4b40() && enemy.team != attacker.team && !enemy.var_be5ccf6d16f6b59e) {
      enemy function_7ed3399de80badb6(position, attacker, sweapon);
    }

    var_3c82a541e87599ee += 1;
    var_9a2a8d1c672c7efa += 1;
    waitframe();
  }

  if(isDefined(self) && var_d12a9c0b221f1223) {
    self delete();
  }
}

function function_7ed3399de80badb6(position, attacker, sweapon) {
  var_bc697ed20567b32 = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"fw_big_bang");
  var_81d6cff25d8ae3db = content_manager::spawn_script_model(self, "tag_fw_center", 0, 1);
  range = 25;
  x = randomfloatrange(position[0] - 25, position[0] + 25);
  y = randomfloatrange(position[1] - 25, position[1] + 25);
  z = randomfloatrange(position[2] - 25, position[2] + 25);
  var_81d6cff25d8ae3db.origin = (x, y, z);
  color = function_e595ac2ffb7cd0e0();
  playFX(utility::getfx("fx_burst" + color), var_81d6cff25d8ae3db.origin);
  playFXOnTag(utility::getfx("fx_trail" + color), var_81d6cff25d8ae3db, "tag_origin");
  var_81d6cff25d8ae3db playSound(#"hash_c58d0e9856257ce4");

  iprintlnbold(color);

  if(!isalive(self)) {
    var_81d6cff25d8ae3db delete();
    return;
  }

  delay = randomfloatrange(0.25, 0.5);
  var_81d6cff25d8ae3db moveTo(self gettagorigin(function_801d9c8d1eff0323()), delay);
  wait delay;
  playsoundatpos(var_81d6cff25d8ae3db.origin, #"hash_a5c0495e78d77572");
  var_81d6cff25d8ae3db delete();

  if(!isalive(self)) {
    return;
  }

  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  switch (ai_tier) {
    case 1:
      playFXOnTag(utility::getfx("fx_small" + color), self, function_801d9c8d1eff0323());
      break;
    case 2:
      playFXOnTag(utility::getfx("fx_middle" + color), self, function_801d9c8d1eff0323());
      break;
    case 3:
      playFXOnTag(utility::getfx("fx_large" + color), self, function_801d9c8d1eff0323());
      break;
    default:
      playFXOnTag(utility::getfx("fx_small" + color), self, function_801d9c8d1eff0323());
      break;
  }

  var_c440588fd2fd2422 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_c440588fd2fd2422 ?? 1;

  if(isalive(self) && isDefined(self.maxhealth)) {
    throttle::throttle_wait_in_queue(level.var_b79594ea0c5b7d6f, self);
    var_640e9b432132445f = 0;

    if(ai_tier == 1) {
      var_640e9b432132445f = 1;
      self.forceannihilate = 1;
    }

    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

    if(var_bc697ed20567b32 && (ai_tier == 2 || ai_tier == 3)) {
      var_b148295f865d019 = level.zombie_augments[#"fw_big_bang"].var_e8b0492496ff6ce6 ?? 1.5;
      function_7d2ed88e3e2bee8d(var_1a1c333cb875e7e1 * var_b148295f865d019);
      function_f64bd7aba260e5c5(var_1a1c333cb875e7e1 * var_b148295f865d019, self.origin, attacker, attacker, "MOD_UNKNOWN", sweapon, undefined, undefined, 1610678272);
    } else {
      function_7d2ed88e3e2bee8d(var_1a1c333cb875e7e1 * var_c440588fd2fd2422);
      function_f64bd7aba260e5c5(var_1a1c333cb875e7e1 * var_c440588fd2fd2422, self.origin, attacker, attacker, "MOD_UNKNOWN", sweapon, undefined, undefined, 1610678272);
    }

    if(isalive(self) && var_640e9b432132445f) {
      self.forceannihilate = 0;
    }
  }

  wait 0.1;
}

function function_a886ab23b7d2f151(attacker, sweapon) {
  var_bc697ed20567b32 = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"fw_big_bang");
  var_c440588fd2fd2422 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["fw_ammomod"].var_c440588fd2fd2422 ?? 1;

  if(!isalive(self) || !isDefined(self.maxhealth)) {
    return;
  }

  throttle::throttle_wait_in_queue(level.var_b79594ea0c5b7d6f, self);

  if(!isalive(self)) {
    return;
  }

  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

  if(var_bc697ed20567b32 && (ai_tier == 2 || ai_tier == 3)) {
    var_b148295f865d019 = level.zombie_augments[#"fw_big_bang"].var_e8b0492496ff6ce6 ?? 1.5;
    function_7d2ed88e3e2bee8d(var_1a1c333cb875e7e1 * var_b148295f865d019);
    function_f64bd7aba260e5c5(var_1a1c333cb875e7e1 * var_b148295f865d019, self.origin, attacker, attacker, "MOD_UNKNOWN", sweapon, undefined, undefined, 1610678272);
    return;
  }

  function_7d2ed88e3e2bee8d(var_1a1c333cb875e7e1 * var_c440588fd2fd2422);
  function_f64bd7aba260e5c5(var_1a1c333cb875e7e1 * var_c440588fd2fd2422, self.origin, attacker, attacker, "MOD_UNKNOWN", sweapon, undefined, undefined, 1610678272);
}

function function_7257b0b3c78b0e86(attacker, navmesh_point, duration, var_803ea8d304e3f41e, var_81d6cff25d8ae3db, new_color, sweapon) {
  attacker endon(#"disconnect");
  level endon(#"game_ended");
  var_c6debc020d389b3 = level.zombie_augments[#"fw_weeping_willow"].var_8095c61a054aa273 ?? 64;
  var_c0a05e25e481d580 = level.zombie_augments[#"fw_weeping_willow"].var_dec35977043a2ad7 ?? 0.2;
  var_bc697ed20567b32 = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"fw_big_bang");
  start_time = gettime();
  current_time = 0;

  if(!var_81d6cff25d8ae3db) {
    return;
  }

  playFXOnTag(utility::getfx("fx_weeping_willow" + new_color), var_81d6cff25d8ae3db, "tag_origin");
  var_81d6cff25d8ae3db playLoopSound(#"hash_419ed84aaea9f3a2");

  while(current_time < duration) {
    if(!var_81d6cff25d8ae3db) {
      return;
    }

    var_6f5c0bece5deb66e = getaiarrayinradius(var_81d6cff25d8ae3db.origin, var_c6debc020d389b3);

    foreach(ai in var_6f5c0bece5deb66e) {
      if(attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
        if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](attacker, ai)) {
          continue;
        }
      }

      if(isalive(ai) && isDefined(ai.maxhealth) && !ai zombie_utils::function_bf1464d09f4e4b40()) {
        ai_tier = ai namespace_56c17948148b183f::function_feef09f91455fd5a();
        round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(ai.origin);
        var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

        if(var_bc697ed20567b32 && (ai_tier == 2 || ai_tier == 3)) {
          var_b148295f865d019 = level.zombie_augments[#"fw_big_bang"].var_eb734ac0334b359d ?? 0.5;
          ai function_7d2ed88e3e2bee8d(var_1a1c333cb875e7e1 * var_b148295f865d019);
          ai function_f64bd7aba260e5c5(var_1a1c333cb875e7e1 * var_b148295f865d019, var_81d6cff25d8ae3db.origin, attacker, attacker, "MOD_UNKNOWN", sweapon, undefined, undefined, 1610678272);
        } else {
          ai function_7d2ed88e3e2bee8d(var_1a1c333cb875e7e1 * var_c0a05e25e481d580);
          ai function_f64bd7aba260e5c5(var_1a1c333cb875e7e1 * var_c0a05e25e481d580, var_81d6cff25d8ae3db.origin, attacker, attacker, "MOD_UNKNOWN", sweapon, undefined, undefined, 1610678272);
        }

        if(isDefined(level.var_b79594ea0c5b7d6f)) {
          throttle::throttle_wait_in_queue(level.var_b79594ea0c5b7d6f, ai);
        }
      }
    }

    current_time = utility::function_6f5d2e1f1ff70482(gettime() - start_time);
    wait var_803ea8d304e3f41e * 0.001;
  }

  if(var_81d6cff25d8ae3db) {
    var_81d6cff25d8ae3db delete();
  }
}

function private function_f64bd7aba260e5c5(damage, position, attacker, inflictor, var_9eed6a3309bc05d4, weapon, hitloc, distance, dflags) {
  utility::ent_flag_set("fw_damage");

  if(isDefined(position)) {
    self dodamage(damage, position, attacker, inflictor, var_9eed6a3309bc05d4, weapon, "torso_upper", distance, dflags);
  }

  if(isalive(self)) {
    utility::ent_flag_clear("fw_damage");
  }
}

function private function_9b0055fdba809108(params) {
  if(isagent(self) && isPlayer(params.eattacker) && utility::ent_flag("fw_damage")) {
    if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
      params.eattacker utility::callsharedfunc(#"medal", #"track_rapid_kill", "fw_ammomod");
    }

    if(isDefined(params.eattacker.rapidkill_data)) {
      if(isDefined(params.eattacker.rapidkill_data["fw_ammomod"]) && params.eattacker.rapidkill_data["fw_ammomod"].rapidkill_count === 5) {
        params.eattacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_poppingoff");
      }
    }
  }
}

function function_8f110e32779c195b() {
  foreach(player in level.players) {
    currentweapon = player getcurrentweapon();
    player ammo_mod::add_ammo_mod_to_weapon(currentweapon, "<dev string:x24>");
    player iprintlnbold("<dev string:x2f>");
  }
}

function function_f94b609ce0b285b6() {
  devgui::function_9082edeb5db93280("<dev string:x40>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x51>", "<dev string:x59>", &function_8f110e32779c195b, 0);
  devgui::function_77df7fe7dd273e10();
}

# /