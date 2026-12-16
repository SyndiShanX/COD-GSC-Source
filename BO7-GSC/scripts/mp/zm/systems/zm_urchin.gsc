/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_urchin.gsc
***********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\damagefeedback;
#using scripts\mp\mp_agent_damage;

#namespace zm_urchin;

function private autoexec __init__system__() {
  system::register(#"zm_urchin", undefined, undefined, &post_init);
}

function post_init() {
  if(!getdvarint(@ "hash_fc0433fd5e334486", 1)) {
    return;
  }

  switch (level.mapname) {
    case #"hash_d1e9cb99e049e058":
      level utility::flag_wait("zm_sat_firefly_script_urchin_cs_completed");
      break;
    case #"hash_416455efd904f83e":
      level utility::flag_wait("zm_sat_feature_test_script_urchin_cs_completed");
      break;
  }

  level function_7d38fd27322b7e23();
}

function private function_7d38fd27322b7e23() {
  level endon(#"game_ended");
  level utility::flag_wait("zone_setup_finished");
  level utility::flag_wait("scriptables_ready");
  level.zm_urchin = spawnStruct();
  level.zm_urchin.var_59940160f954ba22 = [];
  level.zm_urchin.var_77bef6d862561b95 = [];
  var_5d6db0bc7cd2b6d8 = getentitylessscriptablearray("urchin_spawn", #targetname);
  var_27fcbf25c61c5e4 = [];

  foreach(var_f37d8d5150ecf924 in var_5d6db0bc7cd2b6d8) {
    struct = spawnStruct();
    struct.origin = var_f37d8d5150ecf924.origin;
    struct.angles = var_f37d8d5150ecf924.angles;
    struct.var_bd37ab4613ebb3a8 = var_f37d8d5150ecf924;
    var_27fcbf25c61c5e4[var_27fcbf25c61c5e4.size] = struct;
  }

  utility::registersharedfunc(#"dark_flare", #"hash_d3bbf1093b70aec7", &function_c855b4c34a54c5c2);
  level scriptable::scriptable_adddamagedcallback(&function_356394b09b90bf69);
  level thread function_1f946950fb613e80();

  if(!isDefined(var_27fcbf25c61c5e4)) {
    return;
  }

  foreach(var_8d542c5c7f407b in var_27fcbf25c61c5e4) {
    zone = zone_manager::function_90e5c3e2272b0130(var_8d542c5c7f407b.origin);
    assert(isDefined(zone), "<dev string:x24>" + var_8d542c5c7f407b.origin + "<dev string:x42>");

    if(!isDefined(zone)) {
      continue;
    }

    if(!isDefined(level.zm_urchin.var_59940160f954ba22[zone.script_zone_name])) {
      var_ecac355e4beddb63 = spawnStruct();
      var_ecac355e4beddb63.zone_struct = zone;
      var_ecac355e4beddb63.var_27fcbf25c61c5e4 = [];
      var_ecac355e4beddb63.var_ab7b4c13d12ce7fa = [];
      var_ecac355e4beddb63.var_7922fdf486dcf776 = var_8d542c5c7f407b.target;
      level.zm_urchin.var_59940160f954ba22[zone.script_zone_name] = var_ecac355e4beddb63;
    }

    level.zm_urchin.var_59940160f954ba22[zone.script_zone_name].var_27fcbf25c61c5e4[level.zm_urchin.var_59940160f954ba22[zone.script_zone_name].var_27fcbf25c61c5e4.size] = var_8d542c5c7f407b;
    level.zm_urchin.var_77bef6d862561b95 = arraycombineunique(level.zm_urchin.var_77bef6d862561b95, [zone]);
  }

  devgui::function_9082edeb5db93280("<dev string:x86>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa4>", "<dev string:xb6>", &function_d1841b9692f6066a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xce>", "<dev string:xe2>", &function_e2ed43b22237e72f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfc>", "<dev string:x10e>", &function_f1b2d79b51b68003);
  devgui::function_77df7fe7dd273e10();

  level function_2063c790ff75ccbe();
}

function private function_2063c790ff75ccbe() {
  foreach(group in level.zm_urchin.var_59940160f954ba22) {
    group function_56074a06b2bfb793();
  }
}

function private function_56074a06b2bfb793(var_2400c606d2b4d614 = 0) {
  level endon(#"game_ended");

  if(!var_2400c606d2b4d614) {
    self.var_27fcbf25c61c5e4 = arrayrandomize(self.var_27fcbf25c61c5e4);
    var_7693d3e8a3cd095d = function_1206601bc0dc7f32();
  }

  foreach(index, struct in self.var_27fcbf25c61c5e4) {
    if(isDefined(var_7693d3e8a3cd095d)) {
      if(index >= var_7693d3e8a3cd095d) {
        break;
      }
    }

    if(struct.var_918dfe40e4ccc2a1) {
      continue;
    }

    var_918dfe40e4ccc2a1 = function_78fe860521c86a25(struct);
    self.var_ab7b4c13d12ce7fa[self.var_ab7b4c13d12ce7fa.size] = var_918dfe40e4ccc2a1;
    var_918dfe40e4ccc2a1 thread function_7d44dd02af11ea61();
  }

  thread function_8856185cd6c8a3d2();
}

function private function_8856185cd6c8a3d2() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"on_round_start");
    self.var_ab7b4c13d12ce7fa = function_5713d46873b29625(self.var_ab7b4c13d12ce7fa);
    var_7693d3e8a3cd095d = function_1206601bc0dc7f32();

    if(self.var_ab7b4c13d12ce7fa.size >= var_7693d3e8a3cd095d) {
      continue;
    }

    var_7693d3e8a3cd095d -= self.var_ab7b4c13d12ce7fa.size;
    self.var_27fcbf25c61c5e4 = arrayrandomize(self.var_27fcbf25c61c5e4);

    foreach(struct in self.var_27fcbf25c61c5e4) {
      if(var_7693d3e8a3cd095d <= 0) {
        break;
      }

      if(struct.var_918dfe40e4ccc2a1) {
        continue;
      }

      var_918dfe40e4ccc2a1 = function_78fe860521c86a25(struct);
      self.var_ab7b4c13d12ce7fa[self.var_ab7b4c13d12ce7fa.size] = var_918dfe40e4ccc2a1;
      var_918dfe40e4ccc2a1 thread function_7d44dd02af11ea61();
      var_7693d3e8a3cd095d--;
    }
  }
}

function private function_1206601bc0dc7f32() {
  n_round = zm_utility::get_round_number();

  if(n_round < 10) {
    var_7693d3e8a3cd095d = randomintrange(2, 4);
  } else if(n_round >= 10 && n_round < 25) {
    var_7693d3e8a3cd095d = randomintrange(3, 5);
  } else {
    var_7693d3e8a3cd095d = randomintrange(4, 6);
  }

  return var_7693d3e8a3cd095d;
}

function function_f87b050676de139f(player) {
  if(distancesquared(self.origin, player.origin) < 18225) {
    return true;
  }

  return false;
}

function function_2c2731ea2471aa6e() {
  thread function_85be62527427f3af();
}

function private function_78fe860521c86a25(struct) {
  var_918dfe40e4ccc2a1 = function_1ecf4d67f85c6909(struct);

  if(level.players.size > 2) {
    var_a8961487dbac3afd = utility::percent_chance(80);
  } else {
    var_a8961487dbac3afd = utility::percent_chance(50);
  }

  if(var_a8961487dbac3afd) {
    var_918dfe40e4ccc2a1 function_2cc8ee0f9291103a();
  }

  return var_918dfe40e4ccc2a1;
}

function private function_1ecf4d67f85c6909(struct) {
  var_d38f47dff2989c6 = (randomintrange(-2, 2), randomintrange(-2, 2), 0);
  var_918dfe40e4ccc2a1 = spawnscriptable(%"zm_sat_urchin_large", struct.origin + var_d38f47dff2989c6, struct.angles);
  var_918dfe40e4ccc2a1.var_e879fe825d235c88 = &function_356394b09b90bf69;
  var_918dfe40e4ccc2a1 scriptable::scriptable_addnotifycallback("explo_complete", &function_7e2eb5a483c5552);
  var_918dfe40e4ccc2a1.var_bd37ab4613ebb3a8 = struct.var_bd37ab4613ebb3a8;
  var_918dfe40e4ccc2a1.health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_shade", zm_utility::get_round_number());
  struct.var_918dfe40e4ccc2a1 = var_918dfe40e4ccc2a1;
  utility::callsharedfunc(#"mutant_injection", #"hash_e7b746f6b1c554e2", var_918dfe40e4ccc2a1, &function_f87b050676de139f, &function_2c2731ea2471aa6e);
  var_918dfe40e4ccc2a1.var_12aadf5d8bbfdafd = createnavobstaclebybounds(var_918dfe40e4ccc2a1.origin, (20, 20, 75), var_918dfe40e4ccc2a1.angles);
  return var_918dfe40e4ccc2a1;
}

function private function_2361717fcec55925() {
  var_918dfe40e4ccc2a1 = self;
  var_918dfe40e4ccc2a1.script_origin = var_918dfe40e4ccc2a1 utility::spawn_script_origin();
  var_918dfe40e4ccc2a1.script_origin.team = "team_hundred_ninety";
  var_918dfe40e4ccc2a1.script_origin.parent = var_918dfe40e4ccc2a1;
  var_918dfe40e4ccc2a1.script_origin.targetname = "zm_urchin";
}

function private function_2cc8ee0f9291103a() {
  var_918dfe40e4ccc2a1 = self;
  var_918dfe40e4ccc2a1.var_ac5869d94d52023c = [];
  var_f75df51cb6f43691 = randomintrange(1, 4);
  var_8d5048f13f05347f = utility::function_950fed9c7e18b522(var_918dfe40e4ccc2a1.origin + (0, 0, 0), 30, var_f75df51cb6f43691, 0, 10);
  var_88dbcbcd973faf06 = (0, 0, 0) * -1;

  foreach(var_afa6f56144d5d18a in var_8d5048f13f05347f) {
    start_point = (var_afa6f56144d5d18a[0], var_afa6f56144d5d18a[1], 0);
    end_point = (var_918dfe40e4ccc2a1.origin[0], var_918dfe40e4ccc2a1.origin[1], 0);
    angles = vectortoangles(vectorNormalize(end_point - start_point));
    var_25e5121dcacdffa4 = utility::drop_to_ground(var_afa6f56144d5d18a);

    if(abs(var_918dfe40e4ccc2a1.origin[2] - var_25e5121dcacdffa4[2]) >= 3) {
      continue;
    }

    var_d443355c12473bde = spawnscriptable(%"zm_sat_urchin_small", var_25e5121dcacdffa4 + var_88dbcbcd973faf06, angles);
    var_d443355c12473bde scriptable::scriptable_addnotifycallback("explo_complete", &function_7e2eb5a483c5552);
    var_d443355c12473bde.parent = var_918dfe40e4ccc2a1;
    var_918dfe40e4ccc2a1.var_ac5869d94d52023c[var_918dfe40e4ccc2a1.var_ac5869d94d52023c.size] = var_d443355c12473bde;
  }
}

function private function_43fceac37b5df554() {
  self notify(#"hash_bebae3aca9b3ee21");
  self endon(#"hash_bebae3aca9b3ee21");

  if(getdvarint(@ "hash_4b544e41f332b943", 0)) {
    return;
  }

  level endon(#"game_ended");

  foreach(group in level.zm_urchin.var_59940160f954ba22) {
    if(group.var_7922fdf486dcf776 == self.var_7922fdf486dcf776) {
      group thread function_aace67177413681b();
    }
  }
}

function private function_aace67177413681b() {
  level endon(#"game_ended");
  self.var_ab7b4c13d12ce7fa = function_5713d46873b29625(self.var_ab7b4c13d12ce7fa);

  foreach(var_918dfe40e4ccc2a1 in self.var_ab7b4c13d12ce7fa) {
    var_918dfe40e4ccc2a1 thread function_e03e0048472e0e60();
  }
}

function private function_7d44dd02af11ea61(var_216c9257adee2d2b = 0) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_181b11e9fee9a2c3");
  self endon(#"hash_979b57a148f7f777");

  if(var_216c9257adee2d2b) {
    thread function_63eeb90c65b229d3();

    foreach(var_d443355c12473bde in self.var_ac5869d94d52023c) {
      var_d443355c12473bde thread function_63eeb90c65b229d3();
    }
  } else {
    function_a7707d8792d9d945();
    self.origin += (0, 0, 0);

    foreach(var_d443355c12473bde in self.var_ac5869d94d52023c) {
      var_d443355c12473bde.origin += (0, 0, 0);
    }
  }

  if(var_216c9257adee2d2b) {
    var_26e64b364924a968 = [self];
    var_26e64b364924a968 = arraycombine(var_26e64b364924a968, self.var_ac5869d94d52023c);
    level utility::array_wait(var_26e64b364924a968, "urchin_move_done");
  }

  utility::ent_flag_set("active");
  thread function_3b4d1b5cac7341f();
}

function private function_a7707d8792d9d945() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    var_745f79f43e093fb2 = 0;

    foreach(player in level.players) {
      if(distance2dsquared(player.origin, self.origin) <= 2000 && utility::within_fov(player getEye(), player.angles, self.origin, cos(60))) {
        var_745f79f43e093fb2 = 1;
      }
    }

    if(!var_745f79f43e093fb2) {
      return;
    }

    waitframe();
  }
}

function private function_3b4d1b5cac7341f() {
  self endon(#"death");
  self endon(#"hash_181b11e9fee9a2c3");
  self endon(#"hash_979b57a148f7f777");

  while(true) {
    if(level utility::flag("<dev string:x10e>")) {
      utility::draw_circle(self.origin, 135);
      utility::draw_circle(self.origin, 100);
    }

    a_players = getplayersinradius(self.origin, 135);

    if(a_players.size > 0) {
      thread function_85be62527427f3af(1);
      return;
    }

    var_add18175a5765096 = vehicle_getarrayinradius(self.origin, 300);

    foreach(veh in var_add18175a5765096) {
      x1 = veh.origin[0];
      y1 = veh.origin[1];
      r1 = 150;
      x2 = self.origin[0];
      y2 = self.origin[1];
      r2 = 100;
      dx = x2 - x1;
      dy = y2 - y1;
      distsquared = dx * dx + dy * dy;
      var_23b9598a71332b79 = r1 + r2;
      var_dea5ebd9b6ed5eaa = var_23b9598a71332b79 * var_23b9598a71332b79;

      if(distsquared <= var_dea5ebd9b6ed5eaa) {
        thread function_85be62527427f3af(1);
        return;
      }
    }

    waitframe();
  }
}

function private function_63eeb90c65b229d3(var_1a28649ecaa6b545 = 0, var_bce1ec06f19a819a = 0) {
  self notify(#"hash_d61d49e66e722be7");
  self endon(#"hash_d61d49e66e722be7");
  level endon(#"game_ended");
  self endon(#"hash_181b11e9fee9a2c3");

  if(isDefined(self.ent)) {
    self.ent waittill(#"movedone");
    utility::scriptable_clearparententity();
  }

  var_a41626b75a5ac181 = 0;
  var_bd37ab4613ebb3a8 = self.var_bd37ab4613ebb3a8;

  if(self.type == % "zm_sat_urchin_small") {
    var_a41626b75a5ac181 = 0;

    if(isDefined(self.parent)) {
      self.parent endon(#"hash_181b11e9fee9a2c3");
      var_bd37ab4613ebb3a8 = self.parent.var_bd37ab4613ebb3a8;
    }
  }

  self.ent = utility::spawn_model("tag_origin", self.origin, self.angles);
  self.ent thread utility::delete_on_notify("movedone");
  utility::scriptable_setparententity(self.ent);
  time = randomfloatrange(1, 1);

  if(var_1a28649ecaa6b545) {
    self.ent moveTo(self.origin + (0, 0, var_a41626b75a5ac181 * -1), time);
  } else {
    var_bd37ab4613ebb3a8 setscriptablepartstate("fx", "spawn_in");
    self.ent moveTo(self.origin + (0, 0, var_a41626b75a5ac181), time);
  }

  self.ent waittill(#"movedone");

  if(!var_1a28649ecaa6b545) {
    var_bd37ab4613ebb3a8 utility::function_32b24db3127bff40("fx", "idle");
    self setscriptablepartstate("fx", "idle");
  }

  utility::scriptable_clearparententity();

  if(var_bce1ec06f19a819a) {
    self freescriptable();
  }

  self notify(#"urchin_move_done");
}

function private function_356394b09b90bf69(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "zm_sat_urchin_large" && instance.type != % "zm_sat_urchin_small") {
    return;
  }

  if(isDefined(instance.parent)) {
    var_918dfe40e4ccc2a1 = instance.parent;
    var_1449e31cb856ccd2 = instance;
  } else {
    var_918dfe40e4ccc2a1 = instance;
  }

  if(!var_918dfe40e4ccc2a1 utility::ent_flag("active") && !var_918dfe40e4ccc2a1 utility::ent_flag("doing_warning_state") || var_918dfe40e4ccc2a1 utility::ent_flag("doing_force_explo")) {
    return;
  }

  damage = idamage;

  if(einflictor vehicle::is_vehicle()) {
    var_fd242002f8d93fa0 = einflictor.owner;

    if(var_fd242002f8d93fa0) {
      eattacker = var_fd242002f8d93fa0;
    }

    if(!isPlayer(eattacker)) {
      eattacker = undefined;
    }

    var_918dfe40e4ccc2a1 thread function_85be62527427f3af(undefined, eattacker, var_1449e31cb856ccd2);
    return;
  } else if(eattacker vehicle::is_vehicle()) {
    if(isPlayer(eattacker.occupants["gunner"])) {
      eattacker = eattacker.occupants["gunner"];
    }

    if(!isPlayer(eattacker) && isPlayer(eattacker.owner)) {
      eattacker = eattacker.owner;
    }

    damage = var_918dfe40e4ccc2a1.health;
  }

  if(isPlayer(eattacker)) {
    if(isDefined(var_918dfe40e4ccc2a1.health)) {
      eattacker damagefeedback::updatehitmarker("standard", var_918dfe40e4ccc2a1.health <= 0, 0, 0, undefined);
      var_918dfe40e4ccc2a1.health -= damage;

      if(var_918dfe40e4ccc2a1.health <= 0 || smeansofdeath == "MOD_EXPLOSIVE") {
        var_918dfe40e4ccc2a1 thread function_85be62527427f3af(undefined, eattacker, var_1449e31cb856ccd2);
      }
    }
  }
}

function function_85be62527427f3af(var_1d523d95b2bbdd93 = 0, player, var_1449e31cb856ccd2, var_be6d353519a84e36 = 0) {
  if(utility::ent_flag("doing_force_explo")) {
    return;
  }

  function_2361717fcec55925();

  if(isPlayer(player)) {
    self.script_origin.var_456d7e952c40ccba = player;
  }

  self notify(#"hash_181b11e9fee9a2c3");
  self notify(#"hash_979b57a148f7f777");
  utility::ent_flag_clear("active");
  level endon(#"game_ended");

  if(var_1d523d95b2bbdd93) {
    self endon(#"hash_d48cdb7579de2c75");
    utility::ent_flag_set("doing_warning_state");
    self setscriptablepartstate("fx", "explo_warning");
    thread function_2b7a9b0ff4845242();
    self.var_bd37ab4613ebb3a8 setscriptablepartstate("fx", "explo_warning");
  } else {
    self notify(#"hash_d48cdb7579de2c75");
    utility::ent_flag_set("doing_force_explo");
    self setscriptablepartstate("fx", "explode");
    self.var_bd37ab4613ebb3a8 setscriptablepartstate("fx", "off");
  }

  level function_aa969bfb2206e6a6(self, var_1d523d95b2bbdd93, var_1449e31cb856ccd2);
  self waittill(#"explo_complete");

  if(var_1d523d95b2bbdd93) {
    utility::ent_flag_clear("doing_warning_state");
    self.var_bd37ab4613ebb3a8 setscriptablepartstate("fx", "off");
  }

  if(!var_be6d353519a84e36) {
    function_77cc51fc61d37d2b();
    function_99d9c94e18bcf00();
    function_d3766b618a755e77(player);
  }

  if(self.script_origin) {
    self.script_origin delete();
  }

  if(isDefined(self.var_12aadf5d8bbfdafd)) {
    destroynavobstacle(self.var_12aadf5d8bbfdafd);
  }

  self notify(#"hash_286b9f27abb2a1bf");
  self freescriptable();
}

function private function_aa969bfb2206e6a6(var_918dfe40e4ccc2a1, var_1d523d95b2bbdd93, var_1449e31cb856ccd2) {
  var_ac5869d94d52023c = var_918dfe40e4ccc2a1.var_ac5869d94d52023c;

  if(isDefined(var_1449e31cb856ccd2)) {
    var_1449e31cb856ccd2 thread function_ac9581bb21944071(0, 1);
    var_ac5869d94d52023c = arrayremove(var_ac5869d94d52023c, var_1449e31cb856ccd2);
  }

  foreach(var_d443355c12473bde in var_ac5869d94d52023c) {
    var_d443355c12473bde thread function_ac9581bb21944071(var_1d523d95b2bbdd93);
  }
}

function private function_ac9581bb21944071(var_1d523d95b2bbdd93, var_a54fc8c132ad96ae = 0) {
  if(var_1d523d95b2bbdd93) {
    self.parent endon(#"hash_d48cdb7579de2c75");

    if(!var_a54fc8c132ad96ae) {
      wait randomfloatrange(0.05, 0.2);
    }

    self setscriptablepartstate("fx", "explo_warning");
    thread function_2b7a9b0ff4845242(1);
  } else {
    if(!var_a54fc8c132ad96ae) {
      wait randomfloatrange(0.05, 0.2);
    }

    self setscriptablepartstate("fx", "explode");
  }

  self waittill(#"explo_complete");
  self freescriptable();
}

function private function_2b7a9b0ff4845242(var_a8961487dbac3afd = 0) {
  self.ent = utility::spawn_model("tag_origin", self.origin, self.angles);
  self.ent thread utility::delete_on_notify("movedone");
  utility::scriptable_setparententity(self.ent);

  if(var_a8961487dbac3afd) {
    self.ent moveTo(self.origin + (0, 0, 0), 0.7);
    return;
  }

  self.ent moveTo(self.origin + (0, 0, 0), 0.7);
}

function private function_7e2eb5a483c5552(instance, notif, param, var_64ffacba090c91be) {
  waitframe();
  instance notify(#"explo_complete");
}

function private function_77cc51fc61d37d2b() {
  a_players = getplayersinradius(self.origin, 125);
  level thread function_295ede2d3c98ccf0(a_players);

  foreach(player in a_players) {
    if(player vehicle::is_in_vehicle()) {
      continue;
    }

    n_damage = int(player.maxhealth * 0.5);
    player dodamage(n_damage, self.origin, self, self.script_origin, "MOD_EXPLOSIVE");
    player playRumbleOnEntity("damage_heavy");
    player thread function_3c76b1c9c8e0e4c1();
  }
}

function private function_3c76b1c9c8e0e4c1() {
  self notify(#"hash_33d954db6c4c9d5e");
  self endon(#"hash_33d954db6c4c9d5e");
  level endon(#"game_ended");
  self endon(#"death");
  val::set("zm_urchin", "move_speed_scale", 0.6);
  wait 2;
  val::reset("zm_urchin", "move_speed_scale");
}

function private function_99d9c94e18bcf00() {
  var_22f2ba557caf1adf = vehicle_getarrayinradius(self.origin, 260);

  foreach(veh in var_22f2ba557caf1adf) {
    if(veh.var_b6a3f46ec4332fd8) {
      n_damage = function_a5613c64156f81a2(veh);
      n_damage += 1;
      veh dodamage(n_damage, self.origin, self, self.script_origin, "MOD_EXPLOSIVE");
      level thread function_faa18b586a796ced();
      continue;
    }

    veh dodamage(veh.maxhealth, self.origin, self, self.script_origin, "MOD_EXPLOSIVE");
  }
}

function private function_a5613c64156f81a2(veh) {
  if(zm_utility::get_round_number() < 10) {
    if(veh.var_7493baa2cd62443 >= 3) {
      n_damage = int(veh.maxhealth * 0.143);
    } else {
      n_damage = int(veh.maxhealth * 0.2);
    }
  } else if(veh.var_7493baa2cd62443 >= 3) {
    n_damage = int(veh.maxhealth * 0.167);
  } else {
    n_damage = int(veh.maxhealth * 0.25);
  }

  return n_damage;
}

function private function_d3766b618a755e77(player) {
  a_ai = getaiarrayinradius(self.origin, 160);

  foreach(ai in a_ai) {
    if(isDefined(ai.aicategory)) {
      switch (ai.aicategory) {
        case #"hash_7b0e2f2ed84f34":
        case #"hash_4e47eb6c32f5b165":
        case #"hash_8c089e813083e510":
          function_a6f89c8fbb6ff056(ai, player);
          break;
        default:
          function_c4b03902b80e5e4c(ai, player);
          break;
      }
    }
  }
}

function private function_c4b03902b80e5e4c(zmb, player) {
  if(zmb.subclass == "zombie_shade") {
    n_damage = zmb.maxhealth * 1 + 1;
  } else {
    n_damage = zmb.maxhealth * 0.5 + 1;
  }

  zmb dodamage(n_damage, self.origin, self, self.script_origin, "MOD_EXPLOSIVE");
  level function_678e31043258fb0f(zmb, player, n_damage);
}

function private function_a6f89c8fbb6ff056(zmb, player) {
  zmb endon(#"death");

  if(zmb.aicategory == "hvt") {
    n_damage = zmb.maxhealth * 0.08 + 1;
  } else {
    n_damage = zmb.maxhealth * 0.2 + 1;
  }

  zmb dodamage(n_damage, self.origin, self, self.script_origin, "MOD_EXPLOSIVE");
  level function_678e31043258fb0f(zmb, player, n_damage);

  if(isalive(zmb)) {
    zmb thread function_82753cb11b9bee4();
  }
}

function private function_678e31043258fb0f(zmb, player, n_damage) {
  if(isDefined(player)) {
    if(isalive(zmb)) {
      mp_agent_damage::function_eb8ba16055d6da7c(player, zmb, "none", "MOD_EXPLOSIVE", undefined, int(n_damage), zmb gettagorigin("j_head"));
      return;
    }

    level function_2771caf93d52862a(player, zmb.aicategory);
  }
}

function private function_82753cb11b9bee4() {
  self notify(#"hash_7d3ec773c8babf2f");
  self endon(#"hash_7d3ec773c8babf2f");
  level endon(#"game_ended");
  self endon(#"death");
  effect_slow::slow("zm_urchin", 0.5, 3);
}

function private function_e03e0048472e0e60(var_35714cd495f921e5 = 0) {
  level endon(#"game_ended");
  self notify(#"hash_979b57a148f7f777");

  if(utility::ent_flag("doing_warning_state") || utility::ent_flag("doing_force_explo")) {
    return;
  }

  utility::ent_flag_clear("active");

  if(var_35714cd495f921e5) {
    function_85be62527427f3af(0, undefined, undefined, 1);
  } else {
    self endon(#"hash_d48cdb7579de2c75");
    self endon(#"hash_181b11e9fee9a2c3");
    function_a7707d8792d9d945();

    foreach(var_d443355c12473bde in self.var_ac5869d94d52023c) {
      var_d443355c12473bde freescriptable();
    }

    if(isDefined(self.var_12aadf5d8bbfdafd)) {
      destroynavobstacle(self.var_12aadf5d8bbfdafd);
    }

    self.var_bd37ab4613ebb3a8 setscriptablepartstate("fx", "off");
    self freescriptable();
  }

  self notify(#"hash_286b9f27abb2a1bf");
}

function private function_2771caf93d52862a(player, var_850d369a7d081a11) {
  params = spawnStruct();

  if(isDefined(var_850d369a7d081a11)) {
    switch (var_850d369a7d081a11) {
      case #"hash_8c089e813083e510":
        params.scoreevent = #"hash_4b094005ce10d4bb";
        break;
      case #"hash_7b0e2f2ed84f34":
      case #"hash_4e47eb6c32f5b165":
        params.scoreevent = #"hash_76147bf43079d09b";
        break;
      default:
        params.scoreevent = #"zombie_kia_urchin";
        break;
    }
  } else {
    params.scoreevent = #"zombie_kia_urchin";
  }

  player callback::callback("zombie_score_event", params);
}

function private function_c855b4c34a54c5c2(potential_enemies) {
  foreach(enemy in potential_enemies) {
    if(isDefined(enemy["scriptable"])) {
      if(enemy["scriptable"].type == "zm_sat_urchin_large" || enemy["scriptable"].type == "zm_sat_urchin_small") {
        level function_356394b09b90bf69(self, self, enemy["scriptable"], 50, undefined, undefined);
      }
    }
  }
}

function private function_1f946950fb613e80() {
  level.zm_urchin.var_1b0e224e8153b6da = utility::getStructArray("urchin_spawn_boss", "targetname");

  foreach(var_8d542c5c7f407b in level.zm_urchin.var_1b0e224e8153b6da) {
    var_8d542c5c7f407b.var_bd37ab4613ebb3a8 = spawnscriptable(%"zm_sat_urchin_fx", var_8d542c5c7f407b.origin, var_8d542c5c7f407b.angles);
  }

  level.zm_urchin.var_19d825cfd72fc833 = [];

  devgui::function_9082edeb5db93280("<dev string:x86>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x121>", "<dev string:x138>", &function_9d7ec453676bb034);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14f>", "<dev string:x168>", &function_f903fabf23d1463f);
  devgui::function_77df7fe7dd273e10();

  level utility::flag_set("zm_urchin_boss_init_complete");
}

function function_9dcc3820f6db0b(num_to_spawn) {
  assert(level.zm_urchin.var_1b0e224e8153b6da.size >= num_to_spawn, "<dev string:x181>");
  level.zm_urchin.var_19d825cfd72fc833 = function_5713d46873b29625(level.zm_urchin.var_19d825cfd72fc833);
  level.zm_urchin.var_1b0e224e8153b6da = arrayrandomize(level.zm_urchin.var_1b0e224e8153b6da);

  foreach(struct in level.zm_urchin.var_1b0e224e8153b6da) {
    if(level.zm_urchin.var_19d825cfd72fc833.size >= num_to_spawn) {
      break;
    }

    if(struct.var_918dfe40e4ccc2a1) {
      continue;
    }

    var_918dfe40e4ccc2a1 = function_78fe860521c86a25(struct);
    var_918dfe40e4ccc2a1 thread function_7d44dd02af11ea61(1);
    level.zm_urchin.var_19d825cfd72fc833[level.zm_urchin.var_19d825cfd72fc833.size] = var_918dfe40e4ccc2a1;
  }
}

function function_f5d3679bd21a64b() {
  level.zm_urchin.var_19d825cfd72fc833 = function_5713d46873b29625(level.zm_urchin.var_19d825cfd72fc833);

  foreach(var_918dfe40e4ccc2a1 in level.zm_urchin.var_19d825cfd72fc833) {
    var_918dfe40e4ccc2a1 thread function_e03e0048472e0e60(1);
  }
}

function private function_9d7ec453676bb034() {
  function_9dcc3820f6db0b(level.zm_urchin.var_1b0e224e8153b6da.size);
}

function private function_f903fabf23d1463f() {
  function_f5d3679bd21a64b();
}

function private function_faa18b586a796ced() {
  level endon(#"game_ended");

  if(!level.wonder_veh.tedd) {
    return;
  }

  if(!level.wonder_veh.tedd.var_5467acb7ccb7bedb) {
    level.wonder_veh.tedd.var_5467acb7ccb7bedb = 0;
  }

  if(level.wonder_veh.tedd.var_5467acb7ccb7bedb >= 4) {
    return;
  }

  if(utility::percent_chance(25)) {
    level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_8d7e2e1f33fead57");
    level.wonder_veh.tedd.var_5467acb7ccb7bedb++;
  }
}

function private function_295ede2d3c98ccf0(a_players) {
  level endon(#"game_ended");

  if(!player_banter::function_59ab3c2fe1424d34(#"hash_b8976a24968b7aa4")) {
    return;
  }

  var_db75d3de862ce072 = 0;

  foreach(player in a_players) {
    if(!isalive(player) || player utility::ent_flag("urchin_damage_first_time_vo") || !player zm_vo::function_c8eac744bb525580() || player vehicle::is_in_vehicle()) {
      continue;
    }

    player utility::ent_flag_set("urchin_damage_first_time_vo");
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_b8976a24968b7aa4");

    if(var_db75d3de862ce072) {
      return;
    }
  }

  if(!var_db75d3de862ce072) {
    a_players = arrayrandomize(a_players);

    foreach(player in a_players) {
      if(!isalive(player) || player utility::ent_flag("urchin_damage_first_time_vo") || player vehicle::is_in_vehicle()) {
        continue;
      }

      player utility::ent_flag_set("urchin_damage_first_time_vo");
      player zm_vo::function_8c1a12974bd11f01(#"hash_b8976a24968b7aa4", #"bc_flavor_player_negative");
      break;
    }
  }
}

function private function_d1841b9692f6066a() {
  foreach(group in level.zm_urchin.var_59940160f954ba22) {
    group function_bd5110a59752f2bc();
  }
}

function private function_bd5110a59752f2bc() {
  foreach(struct in self.var_27fcbf25c61c5e4) {
    if(struct.var_918dfe40e4ccc2a1) {
      continue;
    }

    var_918dfe40e4ccc2a1 = function_78fe860521c86a25(struct);
    self.var_ab7b4c13d12ce7fa[self.var_ab7b4c13d12ce7fa.size] = var_918dfe40e4ccc2a1;
    var_918dfe40e4ccc2a1 thread function_7d44dd02af11ea61();
  }
}

function private function_e2ed43b22237e72f() {
  foreach(group in level.zm_urchin.var_59940160f954ba22) {
    group function_43fceac37b5df554();
  }
}

function private function_f1b2d79b51b68003() {
  if(!level utility::flag("<dev string:x10e>")) {
    level utility::flag_set("<dev string:x10e>");
    return;
  }

  level utility::flag_clear("<dev string:x10e>");
}

# /