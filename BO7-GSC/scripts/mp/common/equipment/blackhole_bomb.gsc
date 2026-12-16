/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\blackhole_bomb.gsc
**********************************************************/

#using script_13865ca76df87ea;
#using script_16ea1b94f0f381b3;
#using script_2b51dca51198db31;
#using scripts\anim\shared;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vortex;
#using scripts\common\weapon;
#using scripts\mp\flags;
#using scripts\mp\weapons;

#namespace blackhole_bomb;

function private autoexec __init__system__() {
  system::register(#"blackhole_bomb", undefined, &pre_main, &post_main);
}

function private pre_main() {
  level.var_1d1bb8dbd7952b70["pull"]["zombie"] = &function_3be377f9adc4f40c;
  level.var_1d1bb8dbd7952b70["pull"]["soldier"] = &function_c1c2f2a1e9c42068;
  level.var_1d1bb8dbd7952b70["pull"]["dog"] = &function_3be377f9adc4f40c;
  level.var_1d1bb8dbd7952b70["damage"]["zombie"] = &function_c6b33300a29814d6;
  level.var_1d1bb8dbd7952b70["damage"]["soldier"] = &function_e05f357b0d6a7276;
  level.var_1d1bb8dbd7952b70["damage"]["dog"] = &function_c6b33300a29814d6;
  level.var_645ba0511a4ca970 = throttle::throttle_initialize("blackhole_portal_player_search", 1, 0.5);
  level vortex::function_f4f0cdba66ca90c1("blackhole", 1);
}

function private post_main() {
  level endon(#"game_ended");
  weapons::registerusedcallback("blackhole_bomb", &function_a44afbb615418a3c);
  weapons::registeragentusedcallback("blackhole_bomb", &function_a44afbb615418a3c);
  flags::function_2f3408423ccc9b2e("prematch_done");
  waittillframeend();
  assert(isDefined(level.equipment.callbacks));
  level.equipment.callbacks["equip_blackhole_bomb"]["onGive"] = &function_7fbd7ae5c7b71410;
  level.equipment.callbacks["equip_blackhole_bomb"]["onTake"] = &function_224ff04440917dc2;
  assert(isDefined(level.equipment.table));

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0) && isDefined(level.equipment.table["equip_blackhole_bomb"].weaponname)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", level.equipment.table["equip_blackhole_bomb"].weaponname, &function_9c37dab83025b0c2);
  }

  level callback::add(#"on_ai_killed_medal", &function_bbd5ce0e67f46847);
}

function private function_7fbd7ae5c7b71410(equipment_ref, slot, variant_id, attachments) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_5a2e21e1e7d7f46b");

  while(true) {
    self waittill(#"offhand_pullback", objweapon);

    if(getweaponrootstring(objweapon) == "blackhole_bomb") {
      utility::function_7c10ea82c1e305b8("blackhole_bomb_fx", "grenade_pullback");

      while(self getheldoffhand() == objweapon && !self function_a6d700f2335edc93()) {
        waitframe();
      }

      utility::function_7c10ea82c1e305b8("blackhole_bomb_fx", "off");
    }
  }
}

function private function_224ff04440917dc2(equipment_ref, slot) {
  self notify(#"hash_5a2e21e1e7d7f46b");
  utility::function_32b24db3127bff40("blackhole_bomb_fx", "off");
}

function function_a44afbb615418a3c(grenade) {
  grenade endon(#"death");
  grenade utility::registersharedfunc(#"blackhole_bomb", #"end_vortex", &function_e78db70eeb4a676c);
  grenade thread function_69ee950950db488c();
  var_2096094c4703a515 = grenade utility::waittill_any_return_params("missile_stuck", "missile_water_impact");

  if(var_2096094c4703a515["message"] == "missile_water_impact") {
    grenade[[level.var_3f5d2a9c52592654]]();
    grenade thread function_e78db70eeb4a676c();
    return;
  } else {
    hitent = var_2096094c4703a515[0];
  }

  var_3703a3a51b185a29 = 1;
  var_8e15385d63c7be71 = hitent && hitent vehicle::is_vehicle();
  grenade.var_71926f64e81b08dd = var_8e15385d63c7be71 ? 0.1 : 0.5;

  while(true) {
    navmesh_point = grenade function_d279b3fce7bd86f();
    grenade.var_25346c448bb89a37 = navmesh_point;

    if(utility::issharedfuncdefined(#"equipment", #"hash_e0ab82e8a3d12d1d") && !grenade utility::callsharedfunc(#"equipment", #"hash_e0ab82e8a3d12d1d", grenade.origin, 0, ["navobstacle_nonblocking", "navobstacle_fire"], 1)) {
      break;
    }

    if(!isDefined(navmesh_point)) {
      break;
    }

    if(!isDefined(grenade.var_be3ddb862deb0056)) {
      grenade.var_be3ddb862deb0056 = grenade function_259eadb8cbb1422f(navmesh_point, 60, 1000, 275, 10, 32, !var_8e15385d63c7be71);

      if(!grenade.var_2854c8bd7babbe4c) {
        grenade thread function_8f3c979df66aa378(!var_8e15385d63c7be71);
      }

      grenade thread function_a838115d717af7b2();
      grenade thread function_97482c68a6fe6018();
    } else {
      grenade.var_be3ddb862deb0056.var_acefecea26e4c38d = navmesh_point;
    }

    grenade.var_be3ddb862deb0056 thread function_55d044c7cb253a62();

    wait grenade.var_71926f64e81b08dd;
    var_3703a3a51b185a29 = 0;
  }

  if(var_3703a3a51b185a29) {
    if(isDefined(level.var_3f5d2a9c52592654)) {
      grenade[[level.var_3f5d2a9c52592654]]();
    }
  }

  grenade function_e78db70eeb4a676c();
}

function private function_d279b3fce7bd86f() {
  var_25346c448bb89a37 = getclosestpointonnavmesh(self.origin, undefined, 1, 0, 0, 0, 0, 0, ["navobstacle_nonblocking", "navobstacle_fire"], 1);

  if(getdvarint(@ "scr_debug_vortex", 0)) {
    half_height = (0, 0, 80);
    cylinder(self.origin - half_height, self.origin + half_height, sqrt(16384), (0, 1, 1), 1, int(self.var_71926f64e81b08dd * 20));
  }

  if(isDefined(var_25346c448bb89a37)) {
    if(distance2dsquared(var_25346c448bb89a37, self.origin) <= 16384 && abs(var_25346c448bb89a37[2] - self.origin[2]) <= 80) {
      return var_25346c448bb89a37;
    }
  }
}

function private function_a838115d717af7b2() {
  self endon(#"death");

  while(true) {
    var_9adc7f978678a72a = vectordot(anglestoup(self.angles), (0, 0, 1));

    if(var_9adc7f978678a72a < 0.7) {
      function_e78db70eeb4a676c();
      break;
    }

    waitframe();
  }
}

function private function_97482c68a6fe6018() {
  if(isDefined(self)) {
    self waittill(#"death");
  }

  function_e78db70eeb4a676c();
}

function private function_e78db70eeb4a676c() {
  if(isDefined(self.var_be3ddb862deb0056)) {
    self.var_be3ddb862deb0056 notify(#"vortex_implode");
  }

  if(isDefined(self)) {
    utility::delaycallendon(1.2, "death", &delete);
  }
}

function private function_69ee950950db488c() {
  self endon(#"death");
  self endon(#"missile_stuck");
  wait 10;

  if(isDefined(self)) {
    self delete();
  }
}

function private function_97c63eee9493bd1e() {
  level endon(#"game_ended");
  callback::callback("blackhole_bomb_start", self);
  thread function_88092fbe2b8dc3f3();
  thread function_846099c9d101fe8d();
  thread function_67108439b8a291f8();
  thread function_da55e9ccd3ff703c();
  self.grenade waittill(#"death");
  callback::callback("blackhole_bomb_end");

  foreach(agent in self.var_1463ab6a4d79a773) {
    if(!isalive(agent)) {
      continue;
    }

    agent function_c421bc7468f607df(self);
  }

  self.var_1463ab6a4d79a773 = [];
}

function private function_4332649577eefb5(params) {
  if(isDefined(params) && params.mode === "blackhole") {
    if(self.unittype == "soldier") {
      self.var_5495786d5f162cdd["left"] = shared::getweaponforpos("left");
      self.var_5495786d5f162cdd["right"] = shared::getweaponforpos("right");

      foreach(var_dc098d5212f5a2e1 in self.var_5495786d5f162cdd) {
        if(isDefined(var_dc098d5212f5a2e1)) {
          shared::dropaiweapon(var_dc098d5212f5a2e1);
        }
      }

      self.var_a13bed1ac47e1b2c = 1;
    }

    utility::function_7c10ea82c1e305b8("blackhole_pulled", "blackhole_pulled_on");

    if(self.noragdoll || self.script_noragdoll || self.type == "zombie" && self.aicategory == "normal") {
      self.forceannihilate = 1;
    } else {
      self.do_immediate_ragdoll = 1;
    }

    return;
  }

  if(self.unittype == "soldier") {
    if(isDefined(self.var_5495786d5f162cdd)) {
      foreach(var_e4d881ac5d33010f, var_dc098d5212f5a2e1 in self.var_5495786d5f162cdd) {
        if(isDefined(var_dc098d5212f5a2e1)) {
          shared::placeweaponon(var_dc098d5212f5a2e1, var_e4d881ac5d33010f);
        }
      }
    }

    self.var_5495786d5f162cdd = undefined;
    self.var_a13bed1ac47e1b2c = undefined;
  }

  utility::function_7c10ea82c1e305b8("blackhole_pulled", "blackhole_pulled_off");

  if(self.noragdoll || self.script_noragdoll) {
    self.forceannihilate = undefined;
    return;
  }

  self.do_immediate_ragdoll = undefined;
}

function private function_c421bc7468f607df(var_be3ddb862deb0056) {
  var_6badcf985ecff301 = vortex::function_e21a69b0888bd12a("blackhole", var_be3ddb862deb0056);

  if(vortex::function_7e9f78caee66e33d("blackhole") == 0) {
    callback::remove("on_vortex_pull_changed", &function_4332649577eefb5);
    callback::remove("on_vortex_pull_ended", &function_4332649577eefb5);
  }

  return var_6badcf985ecff301;
}

function function_8a0e4d915f64425c(var_be3ddb862deb0056, is_pulled) {
  assert(isagent(self));

  if(is_pulled) {
    pull_origin = var_be3ddb862deb0056.var_acefecea26e4c38d;

    if(!vortex::is_pulled()) {
      if(self._blackboard.onTheWall) {
        pull_origin = var_be3ddb862deb0056.vortex_center;
      }
    } else if(self.var_507d3f5433b78f74) {
      pull_origin = var_be3ddb862deb0056.vortex_center;
    }

    if(vortex::function_7e9f78caee66e33d("blackhole") == 0) {
      callback::add("on_vortex_pull_changed", &function_4332649577eefb5);
      callback::add("on_vortex_pull_ended", &function_4332649577eefb5);
    }

    vortex_height = max(var_be3ddb862deb0056.vortex_center[2] - var_be3ddb862deb0056.var_acefecea26e4c38d[2], 0);
    vortex_payload = {
      #mode: "blackhole", #height: vortex_height, #grenade: var_be3ddb862deb0056.grenade
    };
    is_new = vortex::function_34fd2b2cf9be7c91("blackhole", var_be3ddb862deb0056, pull_origin, var_be3ddb862deb0056.death_range, vortex_payload);

    if(is_new) {
      var_be3ddb862deb0056.var_1463ab6a4d79a773[var_be3ddb862deb0056.var_1463ab6a4d79a773.size] = self;
      self.var_4489c3598c4d53e4 = var_be3ddb862deb0056.owner;
    }

    return;
  }

  var_6badcf985ecff301 = function_c421bc7468f607df(var_be3ddb862deb0056);

  if(var_6badcf985ecff301) {
    var_be3ddb862deb0056.var_1463ab6a4d79a773 = arrayremove(var_be3ddb862deb0056.var_1463ab6a4d79a773, self);
  }
}

function function_5fb80118ae8ab3b2(var_be3ddb862deb0056, damage_ratio) {
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
  var_749ae3de5300181e = 1;
  current_time = gettime();

  if(!isDefined(self.var_b287e00b12445162) || self.var_b287e00b12445162 + 1000 <= current_time) {
    if(isDefined(var_1a1c333cb875e7e1) && isent(self) && isalive(self)) {
      idflags = 536936448 | (var_749ae3de5300181e ? 1073741824 : 0);
      var_aaf762617e3baf8d = var_1a1c333cb875e7e1 * damage_ratio;
      self dodamage(var_aaf762617e3baf8d, var_be3ddb862deb0056.vortex_center, var_be3ddb862deb0056.grenade.owner, var_be3ddb862deb0056.grenade, "MOD_CRUSH", var_be3ddb862deb0056.grenade.weapon_object, "none", undefined, idflags);
      self.var_b287e00b12445162 = current_time;
    }
  }
}

function private function_3be377f9adc4f40c(zombie, is_pulled) {
  if(!zombie.var_19238dbcc969affa || !zombie.var_5927d2279779cec0 || !zombie val::get("allow_secondary_attack_damage")) {
    is_pulled = 0;
  }

  zombie thread function_8a0e4d915f64425c(self, is_pulled);
}

function private function_c6b33300a29814d6(zombie) {
  if(!zombie.var_19238dbcc969affa) {
    return;
  }

  if(zombie.var_5927d2279779cec0) {
    return;
  }

  var_2ccdea04caafd94a = 0;
  var_8f69c955fdeea3da = 1;

  if(isDefined(zombie.aicategory)) {
    if(zombie.subclass == "zombie_viper_mini_popcorn") {
      var_8f69c955fdeea3da = 0.8;
    } else if(zombie.aicategory == "normal") {
      var_8f69c955fdeea3da = 0.6;
    } else if(zombie.aicategory == "special") {
      var_8f69c955fdeea3da = 0.7;
    } else if(zombie.aicategory == "elite" || zombie.aicategory == "hvt") {
      var_8f69c955fdeea3da = 0.7;
    } else if(zombie.aicategory == "boss") {
      var_8f69c955fdeea3da = 1;
    }

    var_2ccdea04caafd94a = 2;
  }

  if(var_8f69c955fdeea3da < 1) {
    zombie effect_slow::slow("blackhole", var_8f69c955fdeea3da, 0.5, self.grenade.owner, undefined, undefined, "dark");
  }

  zombie function_5fb80118ae8ab3b2(self, var_2ccdea04caafd94a);
}

function private function_c1c2f2a1e9c42068(soldier, is_pulled) {
  if(soldier ai::is_warlord()) {
    is_pulled = 0;
  }

  if(soldier.bhasriotshieldattached && isDefined(soldier.deathfunction)) {
    soldier[[soldier.deathfunction]]();
  }

  soldier thread function_8a0e4d915f64425c(self, is_pulled);
}

function private function_e05f357b0d6a7276(soldier) {
  if(soldier ai::is_warlord()) {
    soldier effect_slow::slow("blackhole", 0.7, 0.5, self.grenade.owner, undefined, undefined, "dark");
    soldier function_5fb80118ae8ab3b2(self, 0.02);
  }
}

function private function_88092fbe2b8dc3f3() {
  level endon(#"game_ended");
  self.grenade endon(#"death");
  childthread function_2a53a7d6af18643c();

  while(true) {
    var_4fc2a9a74f9ebedd = getaiarrayinradius(self.vortex_center, self.var_1584d560f0aac804);

    if(isPlayer(self.grenade.owner) && utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
      var_4fc2a9a74f9ebedd = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_4fc2a9a74f9ebedd, self.grenade.owner);
    }

    self.var_1463ab6a4d79a773 = function_46f9072493651dc9(self.var_1463ab6a4d79a773);
    var_4fc2a9a74f9ebedd = arraycombineunique(var_4fc2a9a74f9ebedd, self.var_1463ab6a4d79a773);

    if(var_4fc2a9a74f9ebedd.size == 0) {
      waitframe();
      continue;
    }

    var_6d285696aa4b9d53 = squared(self.var_1584d560f0aac804 + 200);
    var_3ae58588ddfc1990 = 0;

    foreach(agent in var_4fc2a9a74f9ebedd) {
      if(!isalive(agent)) {
        continue;
      }

      if(agent.team == self.team) {
        continue;
      }

      if(agent val::get("ignore_blackhole_bomb")) {
        continue;
      }

      var_b96b03906adea51d = distancesquared(agent.origin, self.vortex_center) <= var_6d285696aa4b9d53;

      if(var_b96b03906adea51d && agent val::get("postpone_vortex_pull") && !agent.vortex_pull_triggered_while_postponed) {
        agent.vortex_pull_triggered_while_postponed = 1;
        agent notify(#"vortex_pull_triggered_while_postponed");
        continue;
      } else if(!agent val::get("postpone_vortex_pull") && agent.vortex_pull_triggered_while_postponed) {
        agent.vortex_pull_triggered_while_postponed = undefined;
      }

      if(var_b96b03906adea51d && getdvarint(@ "hash_b85ad3ef347d0ba4", 0)) {
        var_46f1e4595cbe1609 = agent getcentroid();
        var_b96b03906adea51d = sighttracepassed(self.vortex_center, var_46f1e4595cbe1609, 0, agent, undefined, 1);

        if(getdvarint(@ "scr_debug_vortex", 0)) {
          line(self.vortex_center, var_46f1e4595cbe1609, var_b96b03906adea51d ? (0, 1, 0) : (1, 0, 0));
        }
      }

      var_73e8ec783c3c04b0 = level.var_1d1bb8dbd7952b70["pull"][agent.unittype];

      if(isDefined(var_73e8ec783c3c04b0)) {
        self[[var_73e8ec783c3c04b0]](agent, var_b96b03906adea51d);
      }

      var_3ae58588ddfc1990++;

      if(var_3ae58588ddfc1990 % 10 == 0) {
        waitframe();
      }
    }

    if(var_3ae58588ddfc1990 == 0 || var_3ae58588ddfc1990 % 10 > 0) {
      waitframe();
    }
  }
}

function private function_2a53a7d6af18643c() {
  while(true) {
    foreach(agent in self.var_1463ab6a4d79a773) {
      if(!isalive(agent)) {
        continue;
      }

      if(agent vortex::function_9fe39de8aadab2b9("blackhole", self)) {
        agent.do_immediate_ragdoll = undefined;

        if(isDefined(self.vortex)) {
          self.vortex setscriptablepartstate("fake_gib_audio", "play_gib_audio");
        }

        if(agent.var_fe7f2e477eb71311 && isDefined(agent.asmname)) {
          agent.var_fe7f2e477eb71311 = undefined;
          agent.var_56886d1cc8a39b2 = 1;
          agent asm::asm_fireevent(agent.asmname, "vortex_death");
        } else if(!agent.var_56886d1cc8a39b2) {
          agent kill(self.vortex_center, self.grenade.owner, self.grenade, "MOD_CRUSH");
        }

        if(!isDefined(self.agents_killed)) {
          self.agents_killed = 0;
        }

        self.agents_killed++;
      }
    }

    self.var_1463ab6a4d79a773 = function_46f9072493651dc9(self.var_1463ab6a4d79a773);
    waitframe();
  }
}

function private function_846099c9d101fe8d() {
  level endon(#"game_ended");
  self.grenade endon(#"death");

  while(true) {
    var_4fc2a9a74f9ebedd = getaiarrayinradius(self.vortex_center, self.damage_radius);

    foreach(agent in var_4fc2a9a74f9ebedd) {
      if(!isalive(agent)) {
        continue;
      }

      if(agent.team == self.team) {
        continue;
      }

      damage_func = level.var_1d1bb8dbd7952b70["damage"][agent.unittype];

      if(isDefined(damage_func)) {
        self[[damage_func]](agent);
      }
    }

    waitframe();
  }
}

function private function_67108439b8a291f8() {
  level endon(#"game_ended");
  self.grenade endon(#"death");

  while(true) {
    var_cfa9f54569c2398a = vehicle_getarrayinradius(self.vortex_center, self.damage_radius);

    foreach(vehicle in var_cfa9f54569c2398a) {
      if(!isalive(vehicle)) {
        continue;
      }

      if(vehicle vehicle::is_destroyed()) {
        continue;
      }

      if(vehicle.team == self.team) {
        continue;
      }

      vehicle function_5fb80118ae8ab3b2(self, 0.05);
    }

    waitframe();
  }
}

function private function_da55e9ccd3ff703c() {
  level endon(#"game_ended");
  self.grenade endon(#"death");
  var_385af019de758c7b = self.damage_radius * self.damage_radius;

  while(true) {
    var_9ec6366ca5c51885 = damage_utility::function_cf1c753aefa70ea1(self.team);

    foreach(ent in var_9ec6366ca5c51885) {
      if(distancesquared(ent.origin, self.vortex_center) <= var_385af019de758c7b) {
        ent function_5fb80118ae8ab3b2(self, 2);
      }
    }

    waitframe();
  }
}

function private function_8e94cb708ba5ef56() {
  level endon(#"game_ended");
  var_c10b1d464f282634 = self.grenade.origin + (0, 0, 4);
  self.grenade hideallparts();
  var_78ca9538691cea61 = spawn("script_model", var_c10b1d464f282634);
  var_78ca9538691cea61.angles = self.grenade.angles;
  blueprintindex = self.grenade.weapon_object.variantid;

  if(!isDefined(blueprintindex)) {
    blueprintindex = 0;
  }

  tableinfo = weapon::getequipmenttableinfo("equip_blackhole_bomb");
  bundle = tableinfo.bundle;
  genericblueprintname = namespace_de7b719e85d98dcc::function_9800c005d17e1d42(bundle, blueprintindex);

  if(isDefined(genericblueprintname)) {
    var_78ca9538691cea61 setgenericblueprintmodel(genericblueprintname, #"hash_13239327fd97153e");
  } else {
    self.grenade function_aa8ac009edde3f04();
  }

  self.vortex = spawnscriptable("equip_blackhole_bomb_vortex_t10_mp", self.grenade.origin, self.grenade.angles);
  self.vortex scriptablesetparententity(self.grenade);

  if(isDefined(self.vortex)) {
    self.vortex setscriptablepartstate("vortex", "loop");
  }

  owner = self.owner;

  if(owner) {
    assert(!owner callback::exists(#"hash_c01295ba6fceedef", &function_cb9f69af4215b8b1, self));
    owner callback::add(#"hash_c01295ba6fceedef", &function_cb9f69af4215b8b1, self);
  }

  utility::waittill_notify_or_timeout("vortex_implode", self.duration);

  if(isDefined(var_78ca9538691cea61)) {
    var_78ca9538691cea61 delete();
  }

  if(isDefined(self.vortex)) {
    self.vortex setscriptablepartstate("vortex", "implode");
  }

  if(isDefined(self.grenade)) {
    self.grenade radiusdamage(self.vortex_center, 300, 500, 250, self.grenade.owner ?? self.grenade, "MOD_EXPLOSIVE", self.grenade.weapon_object);
    playrumbleonposition("blackhole_bomb_implode", self.grenade.origin);
    earthquake(0.8, 0.3, self.grenade.origin, 300);

    foreach(var_7791e52c3feddc1 in self.grenade.var_be3ddb862deb0056.var_1463ab6a4d79a773) {
      if(var_7791e52c3feddc1.var_507d3f5433b78f74) {
        var_7791e52c3feddc1.forceannihilate = 1;
        var_7791e52c3feddc1 kill(self.vortex_center, self.grenade.owner, self.grenade, "MOD_CRUSH");
      }
    }

    self.grenade utility::delaycallendon(1, "death", &delete);
  }

  if(isDefined(self.vortex)) {
    self.vortex utility::delaycallendon(7, "death", &freescriptable);
  }

  if(owner) {
    assert(owner callback::exists(#"hash_c01295ba6fceedef", &function_cb9f69af4215b8b1, self));
    owner callback::remove(#"hash_c01295ba6fceedef", &function_cb9f69af4215b8b1, self);
  }
}

function private function_cb9f69af4215b8b1(params, var_be3ddb862deb0056) {
  if(var_be3ddb862deb0056.vortex) {
    var_be3ddb862deb0056.vortex freescriptable();
  }

  var_be3ddb862deb0056 notify(#"vortex_implode");
}

function private function_f444fc83d5936889(var_d2dd063ccc9340a7) {
  return self.origin + var_d2dd063ccc9340a7 * anglestoup(self.angles);
}

function function_259eadb8cbb1422f(vortex_origin, var_d2dd063ccc9340a7, var_48cf51e94b4db63, var_7ef0a99d32759ce9, duration, death_range, is_static) {
  var_be3ddb862deb0056 = spawnStruct();
  var_be3ddb862deb0056.var_acefecea26e4c38d = vortex_origin;
  var_be3ddb862deb0056.var_d2dd063ccc9340a7 = var_d2dd063ccc9340a7;
  var_be3ddb862deb0056.grenade = self;
  var_be3ddb862deb0056.team = self.team;
  var_be3ddb862deb0056.var_1584d560f0aac804 = var_48cf51e94b4db63;
  var_be3ddb862deb0056.damage_radius = var_7ef0a99d32759ce9;
  var_be3ddb862deb0056.death_range = death_range ?? 0;
  var_be3ddb862deb0056.duration = duration;
  var_be3ddb862deb0056.owner = self.owner;
  var_be3ddb862deb0056.var_1463ab6a4d79a773 = [];

  if(is_static) {
    var_be3ddb862deb0056.vortex_center = var_be3ddb862deb0056.grenade function_f444fc83d5936889(var_be3ddb862deb0056.var_d2dd063ccc9340a7);
  } else {
    var_be3ddb862deb0056 thread function_b1610ccaa7204284();
  }

  var_be3ddb862deb0056 thread function_97c63eee9493bd1e();
  var_be3ddb862deb0056 thread function_8e94cb708ba5ef56();
  return var_be3ddb862deb0056;
}

function private function_b1610ccaa7204284() {
  self.grenade endon(#"death");

  while(true) {
    self.vortex_center = self.grenade function_f444fc83d5936889(self.var_d2dd063ccc9340a7);
    waitframe();
  }
}

function function_55d044c7cb253a62() {
  if(getdvarint(@ "scr_debug_vortex", 0)) {
    var_67cd65d2791b341a = (0, 0, 0);
    var_ab762c5daa88719f = int(self.grenade.var_71926f64e81b08dd * 20);
    debugstar(self.var_acefecea26e4c38d, var_67cd65d2791b341a, var_ab762c5daa88719f, "<dev string:x24>");
    debugstar(self.vortex_center, var_67cd65d2791b341a, var_ab762c5daa88719f, "<dev string:x33>");
    utility::draw_circle(self.vortex_center, self.var_1584d560f0aac804, var_67cd65d2791b341a, 1, 0, var_ab762c5daa88719f);
    utility::draw_circle(self.vortex_center, self.damage_radius, var_67cd65d2791b341a, 1, 0, var_ab762c5daa88719f);
  }
}

function function_54f540c482b9ebca(var_1b293fdb25b93796) {
  self notify(#"hash_8caabc3af6c23f9a");
  self endon(#"hash_8caabc3af6c23f9a");
  self.anchor endon(#"death");
  var_e23e7dbd5b176a13 = self.var_5fe730c4214b38ad;
  self.var_5fe730c4214b38ad = 0;

  for(i = 0; i < var_e23e7dbd5b176a13; i++) {
    var_457dec5d1f96dac7 = self.var_406c0fba251a0542[i];
    assert(isvector(var_457dec5d1f96dac7));
    var_d8531ee3a6026a07 = distance2dsquared(self.anchor.origin, var_457dec5d1f96dac7);

    if(var_d8531ee3a6026a07 < 1000 || var_d8531ee3a6026a07 > 2000) {
      continue;
    }

    self.var_406c0fba251a0542[self.var_5fe730c4214b38ad] = var_457dec5d1f96dac7;
    self.var_5fe730c4214b38ad++;
  }

  while(self.var_5fe730c4214b38ad < var_1b293fdb25b93796) {
    throttle_count = min(var_1b293fdb25b93796 - self.var_5fe730c4214b38ad, 2);
    var_6ac984cc78c2f9dc = ai::function_7bcb54b16c07d1ec(throttle_count, self.anchor.origin, 160, 2000, 1000, 0);

    foreach(var_457dec5d1f96dac7 in var_6ac984cc78c2f9dc) {
      self.var_406c0fba251a0542[self.var_5fe730c4214b38ad] = var_457dec5d1f96dac7;
      self.var_5fe730c4214b38ad++;
    }

    waitframe();
  }
}

function private function_b01850e92f2d2d52() {
  self.anchor endon(#"death");

  while(true) {
    if(getdvarint(@ "scr_debug_blackhole_teleport", 0)) {
      for(i = 0; i < self.var_5fe730c4214b38ad; i++) {
        debugstar(self.var_406c0fba251a0542[i], (1, 1, 1), 1, "<dev string:x41>");
      }
    }

    waitframe();
  }
}

function private function_3cb2e3fce066667a() {
  return !self isonascender() && !self isonladder() && !self ismantling() && !isDefined(self.vehicle) && val::get("allow_movement") && val::get("allow_teleport");
}

function private function_807303090200376d() {
  self.anchor endon(#"death");

  while(true) {
    throttle::throttle_wait_in_queue(level.var_645ba0511a4ca970, self);
    var_bdc146d92862cbb8 = self.anchor function_f444fc83d5936889(self.var_d2dd063ccc9340a7);
    self.nearby_players = getplayersinradius(var_bdc146d92862cbb8, 512);

    if(getdvarint(@ "scr_debug_blackhole_teleport", 0)) {
      duration = int(0.5 / level.framedurationseconds);
      sphere(var_bdc146d92862cbb8, 512, (1, 1, 1), 1, duration);
    }
  }
}

function private function_6e4bc65fe95ab552(player) {
  if(!isDefined(self.var_406c0fba251a0542) || self.var_5fe730c4214b38ad <= 0) {
    return;
  }

  var_b9d56ba956688d36 = utility::array_slice(self.var_406c0fba251a0542, 0, self.var_5fe730c4214b38ad);
  var_b45f0c69a2f522cb = arrayrandomize(var_b9d56ba956688d36);
  var_2f9a3f2b525c0dda = [];

  foreach(var_457dec5d1f96dac7 in var_b45f0c69a2f522cb) {
    if(namespace_9d8e359c3b1041e5::ispointinoutofboundssharedfunc(var_457dec5d1f96dac7, player.team)) {
      continue;
    }

    var_2f9a3f2b525c0dda[0] = var_457dec5d1f96dac7;

    if(positionwouldtelefrag(var_457dec5d1f96dac7)) {
      continue;
    }

    var_2f9a3f2b525c0dda[1] = var_457dec5d1f96dac7;
    var_3a0d28ac40a2195b = getplayersandaiarrayinradius(var_457dec5d1f96dac7, 250);
    var_af032e7ac465d49c = 1;

    foreach(var_93637d803e02c1ec in var_3a0d28ac40a2195b) {
      if(isDefined(var_93637d803e02c1ec.team) && var_93637d803e02c1ec.team != player.team) {
        var_af032e7ac465d49c = 0;
        break;
      }
    }

    if(var_af032e7ac465d49c) {
      return var_457dec5d1f96dac7;
    }
  }

  return var_2f9a3f2b525c0dda[1] ?? var_2f9a3f2b525c0dda[0] ?? var_b45f0c69a2f522cb[0];
}

function private function_4f114eeb98c21273() {
  self notify(#"hash_6dd9bab0b449f29d");
  self endon(#"hash_6dd9bab0b449f29d");
  level endon(#"game_ended");

  if(!isalive(self)) {
    return;
  }

  if(!isDefined(self.var_92bb716790215978)) {
    self.var_92bb716790215978 = newclienthudelem(self);
    self.var_92bb716790215978.x = 0;
    self.var_92bb716790215978.y = 0;
    self.var_92bb716790215978 setshader("white", 640, 480);
    self.var_92bb716790215978.alignx = "left";
    self.var_92bb716790215978.aligny = "top";
    self.var_92bb716790215978.sort = 1;
    self.var_92bb716790215978.horzalign = "fullscreen";
    self.var_92bb716790215978.vertalign = "fullscreen";
    self.var_92bb716790215978.alpha = 0;
    self.var_92bb716790215978.foreground = 1;
    self.var_92bb716790215978.archived = 0;
  }

  var_92bb716790215978 = self.var_92bb716790215978;
  var_748d21f0ae3805f1 = 0.15;
  var_92bb716790215978 fadeovertime(var_748d21f0ae3805f1);
  var_92bb716790215978.alpha = 1;
  wait 0.7;
  var_748d21f0ae3805f1 = 0.7;

  if(isDefined(var_92bb716790215978)) {
    var_92bb716790215978 fadeovertime(var_748d21f0ae3805f1);
    var_92bb716790215978.alpha = 0;
  }

  wait var_748d21f0ae3805f1;

  if(isDefined(var_92bb716790215978)) {
    var_92bb716790215978 destroy();
  }
}

function private function_6e9b58da84cf840(var_457dec5d1f96dac7) {
  self endon(#"death");
  portal = spawnscriptable("equip_blackhole_bomb_portal_exit_t10_mp", var_457dec5d1f96dac7);
  portal utility::delaycallendon(7, "death", &freescriptable);
  destination = var_457dec5d1f96dac7 + (0, 0, 16);
  val::set("blackhole_teleport", "freezecontrols", 1);
  val::set("blackhole_teleport", "offhand_weapons", 0);
  val::set("blackhole_teleport", "fire", 0);
  self playsoundevent(%"sndevent_kasimir_teleport");
  thread function_4f114eeb98c21273();
  wait 0.2;
  self setOrigin(destination, 1);
  waitframe();

  if(isDefined(self)) {
    val::reset_all("blackhole_teleport");
    utility::ent_flag_clear("blackhole_teleporting");
  }

  wait 0.2;
  playrumbleonposition("blackhole_bomb_portal", var_457dec5d1f96dac7);
  earthquake(0.1, 0.5, var_457dec5d1f96dac7, 256);
  callback::callback("on_blackhole_bomb_teleport", {
    #var_457dec5d1f96dac7: var_457dec5d1f96dac7
  });
}

function private teleport_players() {
  self.anchor endon(#"death");

  while(true) {
    foreach(player in self.nearby_players) {
      if(!level.var_bc75d47c88b4c3cc && self.var_5fe730c4214b38ad == 0) {
        break;
      }

      if(!isalive(player) || !player jumpbuttonPressed() || !player function_3cb2e3fce066667a()) {
        continue;
      }

      var_f701773818298fb4 = 1;

      if(isPlayer(self.anchor.owner) && utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
        var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self.anchor.owner, player);
      }

      if(!var_f701773818298fb4) {
        continue;
      }

      if(player utility::ent_flag("blackhole_teleporting")) {
        continue;
      }

      player_eye = player getEye();
      var_bdc146d92862cbb8 = self.anchor function_f444fc83d5936889(self.var_d2dd063ccc9340a7);

      if(distancesquared(player_eye, var_bdc146d92862cbb8) > 4096) {
        continue;
      }

      if(!trace::ray_trace_passed(player_eye, var_bdc146d92862cbb8, player)) {
        continue;
      }

      var_457dec5d1f96dac7 = undefined;

      if(isDefined(level.var_38c5fa2d18ab8362)) {
        var_457dec5d1f96dac7 = self[[level.var_38c5fa2d18ab8362]](player);
      } else {
        var_457dec5d1f96dac7 = function_6e4bc65fe95ab552(player);
      }

      if(isDefined(var_457dec5d1f96dac7) && isalive(player)) {
        player utility::ent_flag_set("blackhole_teleporting");
        player thread function_6e9b58da84cf840(var_457dec5d1f96dac7);

        if(isDefined(self.anchor.var_be3ddb862deb0056) && self.anchor.owner == player) {
          self.anchor.var_be3ddb862deb0056.var_57f414b27eb1f59f = 1;
        }

        wait 0.1;
      }
    }

    waitframe();
  }
}

function private function_998d90b86a1d3909() {
  self.anchor endon(#"death");

  while(true) {
    playrumbleonposition("blackhole_bomb_portal", self.anchor.origin);
    earthquake(0.1, 0.5, self.anchor.origin, 256);
    wait 0.5;
  }
}

function function_8f3c979df66aa378(is_static) {
  level endon(#"game_ended");
  var_5489a0edbdfeebfc = spawnStruct();
  var_5489a0edbdfeebfc.anchor = self;
  var_5489a0edbdfeebfc.var_d2dd063ccc9340a7 = 60;
  var_5489a0edbdfeebfc.nearby_players = [];
  var_5489a0edbdfeebfc.var_406c0fba251a0542 = [];
  var_5489a0edbdfeebfc.var_5fe730c4214b38ad = 0;

  if(!level.var_bc75d47c88b4c3cc) {
    if(is_static) {
      var_5489a0edbdfeebfc thread function_54f540c482b9ebca(16);
    } else {
      var_5489a0edbdfeebfc thread function_a18d7f7c09e76f74();
    }

    var_5489a0edbdfeebfc thread function_b01850e92f2d2d52();
  }

  var_5489a0edbdfeebfc thread function_998d90b86a1d3909();
  var_5489a0edbdfeebfc thread function_807303090200376d();
  var_5489a0edbdfeebfc thread teleport_players();
}

function private function_a18d7f7c09e76f74() {
  self.anchor endon(#"death");
  var_7dfb97cb604f008 = undefined;

  while(true) {
    if(!isDefined(var_7dfb97cb604f008) || distancesquared(self.anchor.origin, var_7dfb97cb604f008) > 65536) {
      thread function_54f540c482b9ebca(16);
      var_7dfb97cb604f008 = self.anchor.origin;
    }

    waitframe();
  }
}

function private function_9c37dab83025b0c2(victim, einflictor, smeansofdeath, sweapon) {
  if(!isDefined(einflictor.birthtime)) {
    return;
  }

  if(!isDefined(self.grenade_kills)) {
    self.grenade_kills = [];
  }

  if(!isDefined(self.grenade_kills[einflictor.birthtime])) {
    self.grenade_kills[einflictor.birthtime] = 0;
  }

  victim.var_61902caaf7e51ea = 1;

  if(self.grenade_kills[einflictor.birthtime] == 0) {
    thread function_90a02e964e5bdd73(einflictor.birthtime);
  }

  self.grenade_kills[einflictor.birthtime]++;

  if(self.grenade_kills[einflictor.birthtime] == 10) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_eventhorizon");
  }
}

function private function_90a02e964e5bdd73(birth_time) {
  self endon(#"death_or_disconnect");
  wait 10;

  if(isDefined(self)) {
    self.grenade_kills[birth_time] = undefined;
  }
}

function private function_bbd5ce0e67f46847(params) {
  if(isDefined(params.victim) && params.victim vortex::is_pulled()) {
    if(isPlayer(params.victim.var_4489c3598c4d53e4) && !(params.attacker === params.victim.var_4489c3598c4d53e4)) {
      params.victim.var_4489c3598c4d53e4 namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"pull_assist");
    }
  }
}