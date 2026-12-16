/***************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_disciple\zombie_disciple_passive_spawn.gsc
***************************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_81011b553af20788;

function function_8beffe11995644ce(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("portal_ground_spawn", settings.var_61440a02c4b0723d);
    utility::add_fx("portal_ground_spawn_light", settings.var_9006cf1bf62049fb);
    utility::add_fx("mq_trail_kill_trail", settings.var_9edaacd6298460ca);
  }
}

function function_5012296bfc157445() {
  if(self getaiblackboarddynamic("can_passive_spawn")) {
    self.var_7b40098f6851862a = [];
    self.var_8fd3784100f0ba0a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9088e567c4951a6c;
    self.passive_spawn_cooldown = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_dc8c7bf74af573c9));
    self.var_810566bec15e9a21 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3618302912931fbc;
    self.var_787aa5c9a0417a86 = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3011c9ac5302bfaa));
    self function_786bb6aa1b76c7ee("in_passive_spawn", 0);
    ai::function_b60d6069848011a2("passive_spawn_cooldown", int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_2caeeb59c003972d)));
    thread function_b0bde3771324b603();

    if(!getdvarint(@ "hash_dca6c5032ce96fa0", 0)) {
      thread function_558303ba3a7cacfe();
    }

    self.var_b1717d2a69306843 = function_b3988325430ce242(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_136584d2dbe389b4);
    assert(isDefined(self.var_b1717d2a69306843), "<dev string:x24>");
  }
}

function function_e5b935ab2d04526c() {
  level endon(#"game_ended");
  self endon(#"death");
  self function_786bb6aa1b76c7ee("in_passive_spawn", 1);
  function_dd1b94b9eed682c7(1);
  ai::function_b60d6069848011a2("passive_spawn_cooldown", self.passive_spawn_cooldown);
  self function_786bb6aa1b76c7ee("in_passive_spawn", 0);
}

function function_ee0d10cbd1ffeb7b(params) {
  if(isDefined(self.disciple_parent) && isarray(self.disciple_parent.var_7b40098f6851862a)) {
    self.disciple_parent.var_7b40098f6851862a = arrayremove(self.disciple_parent.var_7b40098f6851862a, self);
  }
}

function function_dd1b94b9eed682c7(spawn_count) {
  self endon(#"death");
  self.var_fadea7cb564eab83 = gettime() + self.var_787aa5c9a0417a86;
  spawn_points = function_7b4b8b31f1904127(spawn_count);

  if(!isDefined(spawn_points) || spawn_points.size <= 0) {
    return;
  }

  assert(spawn_points.size <= spawn_count);

  for(var_c9c4716b91484733 = 0; var_c9c4716b91484733 < spawn_points.size; var_c9c4716b91484733++) {
    thread function_c802d7bc15794851(spawn_points[var_c9c4716b91484733]);
    waitframe();
  }
}

function function_c802d7bc15794851(spawn_point) {
  self endon(#"death");
  function_9e515ec7c02f6568(spawn_point);
  var_44db200c79fcbcba = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(self.var_b1717d2a69306843, spawn_point, self.angles, self.team);

  if(isDefined(var_44db200c79fcbcba)) {
    var_44db200c79fcbcba thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn_end", undefined, undefined, "spawn_animating");
    var_44db200c79fcbcba utility::function_32b24db3127bff40("injected", "injected_on");

    if(issubstr(var_44db200c79fcbcba.subclass, "zombie_vermin")) {
      var_44db200c79fcbcba utility::function_32b24db3127bff40("eyes", "injected_on");
    }

    var_44db200c79fcbcba callback::add("on_zombie_ai_killed", &function_ee0d10cbd1ffeb7b);
    var_44db200c79fcbcba.disciple_parent = self;
    var_b3098453ac2fee44 = spawnStruct();
    var_b3098453ac2fee44.disciple_parent = self;
    var_b3098453ac2fee44.var_9ad7cc5d07653ebc = 1;
    var_b3098453ac2fee44.var_b3e176999aae46d7 = &function_6251d09755416b0a;
    var_44db200c79fcbcba namespace_659599414270bd0a::function_2cc7b958a83d151b("disciple_parent", var_b3098453ac2fee44);
    self.var_7b40098f6851862a[self.var_7b40098f6851862a.size] = var_44db200c79fcbcba;
    var_44db200c79fcbcba.var_5d3022108c155ed4 = #"hash_b5393e6bcc451e49";

    if(zombie_utils::function_bf1464d09f4e4b40()) {
      var_44db200c79fcbcba zombie_utils::function_c2cee1190760989c(self);
      var_44db200c79fcbcba.forceannihilate = 1;
    }
  }
}

function function_b3bb07a8e4c3985b() {
  self endon(#"death");
  self waittill(#"unlink_spawned_ai");
  self unlink();
}

function function_6251d09755416b0a(disciple_parent, var_9ad7cc5d07653ebc) {
  assert(isDefined(disciple_parent));

  if(isalive(disciple_parent)) {
    self.disciple_parent = disciple_parent;

    if(var_9ad7cc5d07653ebc && isarray(disciple_parent.var_7b40098f6851862a)) {
      disciple_parent.var_7b40098f6851862a[disciple_parent.var_7b40098f6851862a.size] = self;
      self.var_9ad7cc5d07653ebc = 1;
      callback::add("on_zombie_ai_killed", &function_ee0d10cbd1ffeb7b);
    }
  }

  if(self.aicategory != "special" && self.aicategory != "elite" && self.aicategory != "hvt") {
    self.var_5d3022108c155ed4 = #"hash_b5393e6bcc451e49";
  }
}

function function_b0bde3771324b603() {
  self endon(#"death");
  self waittill(#"hash_bbc17a460056247c");
  self.passive_spawn_cooldown = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e28d81cb44d24253));
}

function function_558303ba3a7cacfe() {
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_dca6c5032ce96fa0", 0) > 0) {
      waitframe();
      continue;
    }

    self waittill(#"hash_929016c302152e7f");
    var_7ed4f55e9c7dad6 = getdvarint(@ "hash_4b493d00882d3469", -1);

    if(var_7ed4f55e9c7dad6 > -1) {
      num_to_spawn = var_7ed4f55e9c7dad6;
    } else {
      num_to_spawn = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5c33d1ac4b18a9f2 ?? 0;
    }

    num_to_spawn -= self.var_7b40098f6851862a.size;
    self function_786bb6aa1b76c7ee("in_passive_spawn", 1);

    if(num_to_spawn > 0) {
      function_dd1b94b9eed682c7(num_to_spawn);
    }

    ai::function_b60d6069848011a2("passive_spawn_cooldown", self.passive_spawn_cooldown);
    self function_786bb6aa1b76c7ee("in_passive_spawn", 0);
  }
}

function function_1a7fe5db9a045d2b(delay_time) {
  var_81780e0ae227b9cf = playFXOnTag(utility::getfx("portal_ground_spawn"), self, "tag_origin");
  wait delay_time;
  var_f7cb56250830cbe4 = playFXOnTag(utility::getfx("portal_ground_spawn_light"), self, "tag_origin");

  if(isDefined(self)) {
    self notify(#"hash_67a488352ddcb26d");
    self delete();
  }
}

function function_7b4b8b31f1904127(spawn_count) {
  self endon(#"death");
  var_79392259ed1bc925 = [];
  var_4d020ff6a53caedb = spawn_count * 3;
  bounds = self getboundshalfsize();
  var_9cdf9e102abb7292 = squared(length(bounds) + 15);

  for(attempts = 0; attempts < var_4d020ff6a53caedb && var_79392259ed1bc925.size < spawn_count; attempts++) {
    random_point = utility::function_724309a65022770f(self.origin, self.var_8fd3784100f0ba0a, 180, self.angles[1], self);

    if(!isDefined(random_point)) {
      continue;
    }

    if(distancesquared(random_point, self.origin) <= var_9cdf9e102abb7292) {
      continue;
    }

    var_36d9fdadbfd71dff = getclosestpointonnavmesh(random_point, self, 0, 0, 0);

    if(!isDefined(var_36d9fdadbfd71dff)) {
      continue;
    }

    blocked = navtrace(self.origin, var_36d9fdadbfd71dff, self);

    if(blocked) {
      continue;
    }

    var_e368d6bfb3f53f03 = utility::drop_to_ground(var_36d9fdadbfd71dff, 32, -100);

    if(!isDefined(var_e368d6bfb3f53f03)) {
      continue;
    }

    if(!callback::response(2, "disciple_check_passive_spawn_location", {
        #location: var_e368d6bfb3f53f03
      })) {
      continue;
    }

    var_79392259ed1bc925[var_79392259ed1bc925.size] = var_e368d6bfb3f53f03;
  }

  return var_79392259ed1bc925;
}

function function_9e515ec7c02f6568(random_spawn) {
  self endon(#"death");
  vfx_start = utility::spawn_model("tag_origin", self.origin, self.angles);
  utility::thread_on_notify_no_endon_death("death", &function_1b2200b453c1e2a9, vfx_start);
  var_fc7ae3b912e4e9a8 = utility::spawn_model("tag_origin", random_spawn);
  utility::thread_on_notify_no_endon_death("death", &function_1b2200b453c1e2a9, var_fc7ae3b912e4e9a8);
  vfx_start thread function_b8743f5a9219cf9b(random_spawn, "mq_trail_kill_trail", 30, undefined, undefined, 10, 200);
  var_6aa2b88774afbb40 = spawnscriptable(%"scriptable_zombie_disciple_skoll_portal_energy_orb", random_spawn);
  utility::thread_on_notify_no_endon_death("death", &function_9fbb277c1b9d07bc, var_6aa2b88774afbb40);
  var_6aa2b88774afbb40 function_b66475eacda70e4d("sfx_activate", vfx_start);
  vfx_start waittill(#"curve_done");
  self notify(#"curve_done");
  var_6aa2b88774afbb40 function_b66475eacda70e4d("sfx_deactivate");
  var_6aa2b88774afbb40 thread function_523032ca6541bcd0();
  var_fc7ae3b912e4e9a8 thread function_1a7fe5db9a045d2b(self.var_810566bec15e9a21);
}

function function_523032ca6541bcd0() {
  wait 2;

  if(isDefined(self) && utility::function_de1f80d93273abf5()) {
    self notify(#"hash_94bd42350d4324d7");
    self freescriptable();
  }
}

function function_7065f910e4bdaea6(var_56489aff5be59416) {
  var_ddbbfa8a9fdc4e5 = [];

  foreach(idx, point in var_56489aff5be59416) {
    var_be8f5bf7e318b293 = anglesToForward(self.angles);
    var_93f84863b98a404c = vectorNormalize(point - self.origin);
    dot_product = vectordot(var_93f84863b98a404c, var_be8f5bf7e318b293);

    if(dot_product > 0.5) {
      var_ddbbfa8a9fdc4e5[var_ddbbfa8a9fdc4e5.size] = idx;
    }
  }

  return var_ddbbfa8a9fdc4e5;
}

function function_b66475eacda70e4d(str_state, var_867c33b81952285d) {
  if(isDefined(var_867c33b81952285d)) {
    utility::scriptable_setparententity(var_867c33b81952285d);
  }

  self setscriptablepartstate("orb_audio", str_state);
}

function function_1b2200b453c1e2a9() {
  self endon(#"hash_67a488352ddcb26d");

  if(isDefined(self) && !isagent(self)) {
    self delete();
  }
}

function function_9fbb277c1b9d07bc() {
  self endon(#"hash_94bd42350d4324d7");

  if(isDefined(self) && utility::function_de1f80d93273abf5()) {
    self freescriptable();
  }
}

function function_b8743f5a9219cf9b(targetpos, var_521d025b303e59da, var_fcd1c04fd78692bc, var_45b9225d3dbef0f2, var_99dfa1bd6d86270a, var_bb08488146c540f, var_c813105f9c7e6ffc) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"delete");
  self.angles = vectortoangles((0, 0, 1));
  waitframe();

  if(isDefined(var_521d025b303e59da) && utility::getfx(var_521d025b303e59da)) {
    playFXOnTag(utility::getfx(var_521d025b303e59da), self, "tag_origin");
  }

  if(!isDefined(var_fcd1c04fd78692bc)) {
    var_fcd1c04fd78692bc = 100;
  }

  if(var_fcd1c04fd78692bc > 0) {
    self movez(var_fcd1c04fd78692bc, 0.1);
    self waittill(#"movedone");
  }

  if(!isDefined(var_45b9225d3dbef0f2)) {
    var_45b9225d3dbef0f2 = 0.02;
  }

  fly_speed = var_bb08488146c540f ?? 10;
  angles_blend = 0;

  while(true) {
    face_angles = vectortoangles(targetpos - self.origin);
    new_angles = anglelerpquatfrac(self.angles, face_angles, angles_blend);
    self.angles = new_angles;
    self.origin = anglesToForward(self.angles) * fly_speed + self.origin;

    if(angles_blend <= 1) {
      angles_blend += var_45b9225d3dbef0f2;
      angles_blend = clamp(angles_blend, 0, 1);
    }

    dis = distancesquared(targetpos, self.origin);

    if(isDefined(var_c813105f9c7e6ffc)) {
      if(dis <= var_c813105f9c7e6ffc) {
        break;
      }
    } else if(dis <= 100) {
      break;
    }

    waitframe();
  }

  self notify(#"curve_done");

  if(isDefined(self)) {
    self notify(#"hash_67a488352ddcb26d");
    self delete();
  }
}