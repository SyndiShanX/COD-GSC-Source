/****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_summon.gsc
****************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_move.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_aetheric_energy.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_metabones.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_546589ffe99e2ae7;

function function_cc3d5d4de2143b0a() {}

function function_5e86efa0ac721b24() {
  self.var_80fb20b86ca91310 = [[0, 0, 0, 0], [20, 20, 8, 8], [12, 12, 6, 6]];
  self.var_613bd8f462ce6cf4 = [[0, 0, 0, 0], [8, 8, 12, 12], [10, 10, 14, 14]];
  self.var_79124dbaa1f8423b = [];
  self.var_79124dbaa1f8423b["head_middle_le"] = 0;
  self.var_79124dbaa1f8423b["head_middle_ri"] = 0;
  self.var_b224d63d85ac0a22 = [];
  self.var_b224d63d85ac0a22["head_middle_le"] = 0;
  self.var_b224d63d85ac0a22["head_middle_ri"] = 0;
  function_dba6dce400bfced5(self, "head_middle_le", 0);
  function_dba6dce400bfced5(self, "head_middle_ri", 0);
  function_20830766f3579f29(self, "head_middle_le");
  function_20830766f3579f29(self, "head_middle_ri");
  thread function_ba1caf517b0ea822();
  self.var_c4232d120a7c5235 = [];
  thread function_24ed1c5ee56f1c21(self);

  thread function_9866fcd31edb51d4();
}

function private function_ba1caf517b0ea822() {
  self endon(#"death");

  while(true) {
    if(!isDefined(self.enemy)) {
      waitframe();
      continue;
    }

    if(self.var_3196011060b46013 <= 1) {
      waitframe();
      continue;
    }

    if(getdvarint(@ "hash_c18341c662683b7d", 0) > 0) {
      waitframe();
      continue;
    }

    var_45e5efde83e789f8 = function_d5a27038399449c2(self);
    allies = getaiarrayinradius(self.origin, 4000, self.team);

    if(allies.size > 40 - var_45e5efde83e789f8) {
      waitframe();
      continue;
    }

    if(namespace_899cc3c11244cf86::is_stunned(self)) {
      waitframe();
      continue;
    }

    if(utility::ent_flag("hermes_new_phase_set_recently")) {
      waitframe();
      continue;
    }

    target_ent = undefined;

    if(!utility::time_has_passed(self.last_dmg_struct.timehit, 1) && namespace_1f09b8ce1a35ed60::function_66c215ed142159(self.last_dmg_struct.metabonename)) {
      target_ent = self.last_dmg_struct.eattacker;
    }

    function_997a6b5bb65ff7bc(target_ent);
    wait_time = function_c2ab3ea979f674c4(self);
    start_time = gettime();

    while(true) {
      var_7292a43eafefdec6 = wait_time;

      if(!utility::time_has_passed(self.last_dmg_struct.timehit, 1) && namespace_1f09b8ce1a35ed60::function_66c215ed142159(self.last_dmg_struct.metabonename)) {
        var_7292a43eafefdec6 *= 0.5;
      }

      if(utility::time_has_passed(start_time, var_7292a43eafefdec6)) {
        break;
      }

      waitframe();
    }
  }
}

function private function_997a6b5bb65ff7bc(target_ent, head) {
  self endon(#"death");

  if(!isDefined(target_ent)) {
    enemies = self function_f017e352a29a57a1(self.origin, 4000, 1);
    target_ent = utility::array_random(enemies);
  }

  if(!head) {
    if(target_ent) {
      head = function_13a2661e90b30364(self, target_ent);
    } else {
      head = utility::array_random(["head_middle_le", "head_middle_ri"]);
    }
  }

  anim_index = head == "head_middle_le" ? 0 : 2;
  function_dba6dce400bfced5(self, head, 1);
  utility::ent_flag_set("hermes_summon_zombies");
  utility::function_32b24db3127bff40(head + "_spawner", "on");
  wait 0.1;
  thread namespace_d1e0088068405af1::function_b7220f627ff98dd5(self, head, target_ent);
  thread utility::thread_on_notify("nade_swallowed", &function_c926e9dfbe1d25d4, self, self, "hermes_summon_zombies", head);
  self endon(#"nade_swallowed");
  utility::waittill_notify_or_timeout("hermes_can_summon", 2);
  var_1927e31dc21dbf1e = function_d5a27038399449c2(self);
  var_a43349070108740d = 0;

  while(var_a43349070108740d < var_1927e31dc21dbf1e) {
    function_3c7f060126cd0d5(target_ent, head);
    wait randomfloatrange(0.05, 0.2);
    var_a43349070108740d += 1;
  }

  wait 1.5;
  utility::ent_flag_clear("hermes_summon_zombies");
  function_dba6dce400bfced5(self, head, 0);
  utility::function_32b24db3127bff40(head + "_spawner", "off");
}

function private function_c926e9dfbe1d25d4(head) {
  utility::ent_flag_clear("hermes_summon_zombies");
  function_dba6dce400bfced5(self, head, 0);
  utility::function_32b24db3127bff40(head + "_spawner", "off");
}

function function_dba6dce400bfced5(var_cdca89bc3ffd7e2c, head, is_open) {
  var_cdca89bc3ffd7e2c.var_b224d63d85ac0a22[head] = is_open;
  function_20830766f3579f29(var_cdca89bc3ffd7e2c, head);
}

function function_3e9d171d015f586a(var_cdca89bc3ffd7e2c, head) {
  return var_cdca89bc3ffd7e2c.var_b224d63d85ac0a22[head] ?? 0;
}

function function_4862cc542f273305(var_cdca89bc3ffd7e2c, head, var_10d0a3499da11fd0) {
  var_cdca89bc3ffd7e2c.var_79124dbaa1f8423b[head] = var_10d0a3499da11fd0;
  function_20830766f3579f29(var_cdca89bc3ffd7e2c, head);
}

function function_20830766f3579f29(var_cdca89bc3ffd7e2c, head) {
  var_10d0a3499da11fd0 = var_cdca89bc3ffd7e2c.var_79124dbaa1f8423b[head];
  var_a49a2e4be21cb949 = var_cdca89bc3ffd7e2c.var_b224d63d85ac0a22[head];

  if(!(isDefined(var_10d0a3499da11fd0) && isDefined(var_a49a2e4be21cb949))) {
    return;
  }

  anim_index = head == "head_middle_le" ? 0 : 2;

  if(var_10d0a3499da11fd0) {
    self function_68f2f6fd8a4ffcae(anim_index, 3);
    return;
  }

  if(var_a49a2e4be21cb949) {
    self function_68f2f6fd8a4ffcae(anim_index, 2);
    return;
  }

  self function_68f2f6fd8a4ffcae(anim_index, 1);
}

function private function_3c7f060126cd0d5(target_ent, head) {
  var_d4592650d8734f9b = self.origin;
  spawn_angles = (0, 0, 0);
  spawn_origin = var_d4592650d8734f9b;

  if(!head) {
    if(target_ent) {
      head = function_13a2661e90b30364(self, target_ent);
    } else {
      head = utility::array_random(["head_middle_le", "head_middle_ri"]);
    }
  }

  if(head) {
    var_b8d38d811bdbb4d3 = namespace_1f09b8ce1a35ed60::function_fd9c57b4e99c1b3e(head);
    spawn_angles = self gettagangles(var_b8d38d811bdbb4d3);
    spawn_origin = self gettagorigin(var_b8d38d811bdbb4d3) + anglestoup(spawn_angles) * getdvarfloat(@ "hash_3a34f808ea0b17b7", -50);
  }

  if(!head) {
    if(isDefined(target_ent)) {
      spawn_angles = vectortoangles(utility::flatten_vector(target_ent.origin - self.origin));
    } else {
      spawn_angles = self.angles + (0, utility::array_random([-90, 90]), 0);
    }
  }

  spawn_angles = (getdvarfloat(@ "hash_e1be253b167a12b7", 0), spawn_angles[1], spawn_angles[2]);
  spawn_angles += (randomintrange(-10, 10), randomintrange(-10, 10), 0);
  var_bfb1081d7fa64bed = anglesToForward(spawn_angles);

  if(!isDefined(spawn_origin)) {
    spawn_origin = var_d4592650d8734f9b + var_bfb1081d7fa64bed * 400;
  }

  subclass = utility::array_random(["zombie_base", "zombie_base_armored_heavy", "zombie_shade"]);
  aitype = function_b3988325430ce242(subclass);
  zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, spawn_origin, spawn_angles, self.team);

  if(isDefined(zombie)) {
    var_a4dca45d7b13ca6a = getdvarfloat(@ "hash_3fbe84d876276ac5", 700);
    var_a4dca45d7b13ca6a += randomfloatrange(-100, 100);
    var_9497266774268ded = vectordot(self.var_6bb79406062b039e, var_bfb1081d7fa64bed) * getdvarfloat(@ "hash_5a014b6d0b333491", 1);
    var_a4dca45d7b13ca6a += var_9497266774268ded;
    var_a4dca45d7b13ca6a = max(var_a4dca45d7b13ca6a, 100);
    zombie namespace_5ab1d264026f6371::function_24f16fda82b04529(var_bfb1081d7fa64bed, var_a4dca45d7b13ca6a, namespace_5ab1d264026f6371::function_7675d8c512712a21(0.8, 10, 0, 400), "roll_forward");
    zombie utility::function_32b24db3127bff40("hermes_spawn_fx", "in_air");
    zombie thread function_ca4809403c03a9ee();
    zombie thread utility::thread_on_notify("cannonball_end", &utility::function_32b24db3127bff40, zombie, undefined, undefined, "hermes_spawn_fx", "off");
    zombie thread utility::thread_on_notify("cannonball_hit_wall", &function_308121f6f1228086, zombie, zombie, "cannonball_end");
    zombie zombie_utils::function_b9f07a39b299f9d6(zombie_utils::function_4bf8f8029470b1a(), 1, 1);
    zombie utility::ent_flag_set("hermes_spawn");

    if(isDefined(self.var_7b6457a80abc9e9c)) {
      zombie.var_50c96a5c56dab386 = self.var_7b6457a80abc9e9c;
    }

    zombie.no_powerups = 1;
    speed = utility::cointoss() ? "sprint" : "run";

    if(isDefined(self.var_32ea6ebf8381db91)) {
      speed = zombie[[self.var_32ea6ebf8381db91]]();
    }

    zombie zombie_utils::function_a8ce00e0448cb6f0(speed, "hermes_base", 6);

    if(!isDefined(self.var_c4232d120a7c5235)) {
      self.var_c4232d120a7c5235 = [];
    }

    self.var_c4232d120a7c5235[self.var_c4232d120a7c5235.size] = zombie;

    if(function_a971308a3d672129()) {
      line(var_d4592650d8734f9b, var_d4592650d8734f9b + var_bfb1081d7fa64bed * 400, (1, 0, 0));
    }
  }
}

function private function_308121f6f1228086() {
  velocity = self getvelocity();
  veh = undefined;
  var_66e096c8a8777bd9 = self getcentroid();
  trace = trace::ray_trace(var_66e096c8a8777bd9, var_66e096c8a8777bd9 + velocity, self, physics_createcontents(["physicscontents_vehicle"]));

  if(trace && trace["entity"] && trace["entity"].vehicletype) {
    veh = trace["entity"];
    var_819900377c0b9478 = coordtransformtranspose(trace["position"], veh.origin, veh.angles);
    var_668e72dc9108eff5 = getdvarfloat(@ "hash_c612accf0050bd66", 500);
    var_3af8104146c25e5 = utility::flat_origin(velocity);
    veh vehphys_force(var_3af8104146c25e5 * var_668e72dc9108eff5, var_819900377c0b9478, 0);
  }

  if(self._blackboard.var_3939ee2f53498a2e && !veh) {
    return;
  }

  self kill();
  corpse = self getcorpseentity();

  if(corpse) {
    corpse startragdollfromimpact("torso_upper", velocity * 10);
  }
}

function private function_ca4809403c03a9ee() {
  self endon(#"cannonball_end");
  self endon(#"death");

  while(true) {
    velocity = self getvelocity();
    var_d3d10fbd56987b9c = vectorNormalize(velocity);
    veh = undefined;
    var_66e096c8a8777bd9 = self getcentroid();
    trace = trace::ray_trace(var_66e096c8a8777bd9, var_66e096c8a8777bd9 + var_d3d10fbd56987b9c * 20, self, physics_createcontents(["physicscontents_vehicle"]));

    if(trace && trace["entity"] && trace["entity"].vehicletype) {
      veh = trace["entity"];
      var_819900377c0b9478 = coordtransformtranspose(trace["position"], veh.origin, veh.angles);
      var_668e72dc9108eff5 = getdvarfloat(@ "hash_d408cff899bd84a9", 500);
      veh vehphys_force(velocity * var_668e72dc9108eff5, var_819900377c0b9478, 0);
    }

    waitframe();
  }
}

function private function_13a2661e90b30364(var_cdca89bc3ffd7e2c, target_ent) {
  var_5902e97979567e03 = utility::flatten_vector(target_ent.origin - self.origin);
  var_6a1cfc5c28a478f4 = vectortoangles(var_5902e97979567e03);
  var_e03a976980256ff1 = ["head_middle_le", "head_middle_ri"];
  var_2a03d84b17696473 = undefined;
  var_4840952ce0bd8d9 = undefined;
  var_e8b483d049d7276b = 0;

  while(var_e8b483d049d7276b < var_e03a976980256ff1.size) {
    var_b8d38d811bdbb4d3 = namespace_1f09b8ce1a35ed60::function_fd9c57b4e99c1b3e(var_e03a976980256ff1[var_e8b483d049d7276b]);
    var_cbae022e329d2a51 = var_cdca89bc3ffd7e2c gettagangles(var_b8d38d811bdbb4d3);
    angle_delta = anglesdelta(var_cbae022e329d2a51, var_6a1cfc5c28a478f4);

    if(!var_4840952ce0bd8d9 || angle_delta < var_4840952ce0bd8d9) {
      var_4840952ce0bd8d9 = angle_delta;
      var_2a03d84b17696473 = var_e8b483d049d7276b;
    }

    var_e8b483d049d7276b += 1;
  }

  return var_e03a976980256ff1[var_2a03d84b17696473];
}

function private function_24ed1c5ee56f1c21(var_cdca89bc3ffd7e2c) {
  self notify(#"hash_a699c727e796f4f9");
  self endon(#"hash_a699c727e796f4f9");
  var_cdca89bc3ffd7e2c endon(#"death");

  while(true) {
    var_daae332bb407e542 = 10;
    var_d37cd04e79413d2e = 10000;
    var_f83fc9c50c223ae4 = cos(65);
    var_cdca89bc3ffd7e2c.var_c4232d120a7c5235 = function_46f9072493651dc9(var_cdca89bc3ffd7e2c.var_c4232d120a7c5235);

    if(var_cdca89bc3ffd7e2c.var_c4232d120a7c5235.size <= var_daae332bb407e542) {
      waitframe();
      continue;
    }

    var_4b007e44d88cce6a = undefined;
    var_57fae8fd37b99e4c = undefined;

    foreach(zombie in var_cdca89bc3ffd7e2c.var_c4232d120a7c5235) {
      if(!zombie utility::ent_flag("hermes_spawn")) {
        continue;
      }

      if(gettime() - zombie.birthtime < var_d37cd04e79413d2e) {
        continue;
      }

      is_visible = 0;

      foreach(player in level.players) {
        if(player math::point_in_fov(zombie.origin, var_f83fc9c50c223ae4, 0)) {
          is_visible = 1;
          break;
        }
      }

      if(is_visible) {
        continue;
      }

      var_8381076120d05628 = getinfluencedistanceatposition(zombie.origin);

      if(!isDefined(var_57fae8fd37b99e4c) || var_57fae8fd37b99e4c > var_8381076120d05628) {
        var_8381076120d05628 = var_57fae8fd37b99e4c;
        var_4b007e44d88cce6a = zombie;
      }
    }

    if(isDefined(var_4b007e44d88cce6a)) {
      var_4b007e44d88cce6a.var_b6fba264632f0984 = "hermes_cleanup";
      var_4b007e44d88cce6a ai::function_dd7b3233e5b07718(1);
    }

    wait 1;
  }
}

function private function_d5a27038399449c2(var_cdca89bc3ffd7e2c) {
  phase = namespace_899cc3c11244cf86::function_1421ccc41884851d(var_cdca89bc3ffd7e2c);
  player_num = int(clamp(getplayersinradius(var_cdca89bc3ffd7e2c.origin, 4000).size - 1, 0, 4));
  num = var_cdca89bc3ffd7e2c.var_613bd8f462ce6cf4[phase - 1][player_num];
  return int(num);
}

function private function_c2ab3ea979f674c4(var_cdca89bc3ffd7e2c) {
  phase = namespace_899cc3c11244cf86::function_1421ccc41884851d(var_cdca89bc3ffd7e2c);
  player_num = int(clamp(getplayersinradius(var_cdca89bc3ffd7e2c.origin, 4000).size - 1, 0, 4));
  time_s = var_cdca89bc3ffd7e2c.var_80fb20b86ca91310[phase - 1][player_num];

  if(var_cdca89bc3ffd7e2c.var_2ce10a01582b08b0 > 0) {
    var_68aa1f0e2bb8de50 = var_cdca89bc3ffd7e2c.var_2ce10a01582b08b0 * 20;
    time_s += var_68aa1f0e2bb8de50;
  }

  if(time_s == 0) {
    time_s = level.framedurationseconds;
  }

  return time_s;
}

function private function_a971308a3d672129() {
  return getdvarint(@ "hash_776b21c6f6ed6b82", 0) > 0;
}

function private function_9866fcd31edb51d4() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c>", "<dev string:x4a>", &function_dd7d98d21941999c, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5e>", "<dev string:x71>", &function_794c08e01c71b659);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x85>", "<dev string:xa8>", &function_bebe3253046866c7);
  devgui::function_77df7fe7dd273e10();

  if(function_a971308a3d672129()) {
    level thread function_ed39acc685eef4bb();
  }
}

function private function_794c08e01c71b659() {
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xcc>");

  if(!isDefined(var_cdca89bc3ffd7e2c)) {
    return;
  }

  var_cdca89bc3ffd7e2c function_3c7f060126cd0d5();
}

function private function_bebe3253046866c7() {
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xcc>");

  if(!isDefined(var_cdca89bc3ffd7e2c)) {
    return;
  }

  var_cdca89bc3ffd7e2c function_997a6b5bb65ff7bc(level.players[0]);
}

function private function_dd7d98d21941999c(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xda>", @ "hash_776b21c6f6ed6b82");

  if(function_a971308a3d672129()) {
    level thread function_ed39acc685eef4bb();
    return;
  }

  level notify(#"hash_932c3ca3171c1f62");
}

function private function_ed39acc685eef4bb() {
  level endon(#"hash_932c3ca3171c1f62");

  while(true) {
    var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xcc>");

    if(!isDefined(var_cdca89bc3ffd7e2c)) {
      waitframe();
      continue;
    }

    waitframe();
  }
}

# /