/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_barnacle.gsc
*************************************************/

#using scripts\mp\zm\systems\loot_drops.gsc;
#using script_30a611dc97bb45c;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;

#namespace namespace_c810dd0b16e03366;

function private autoexec __init__system__() {
  system::register(#"hash_1322a125c1cb9b27", undefined, undefined, &post_init);
}

function post_init() {
  if(!getdvarint(@ "hash_b71c846bc20eb1c8", 1)) {
    return;
  }

  level._effect["vfx_barnacle_reward_essence"] = utility::load_fx("vfx_sat_zm_weak_barnacle_cache_screen_fx_essence_gain");
  level._effect["vfx_barnacle_bashed_essence"] = utility::load_fx("vfx_sat_zm_weak_barnacle_cache_bash_through_essence");
  level._effect["vfx_barnacle_reward_salvage"] = utility::load_fx("vfx_sat_zm_weak_barnacle_cache_screen_fx_salvage_gain");
  level._effect["vfx_barnacle_bashed_salvage"] = utility::load_fx("vfx_sat_zm_weak_barnacle_cache_bash_through_salvage");
  level._effect["vfx_barnacle_bashed_heal"] = utility::load_fx("vfx_sat_zm_weak_barnacle_cache_ol_tessie_heal");
  level utility::flag_wait("create_script_initialized");
  level utility::flag_wait("scriptables_ready");
  level thread function_5d0168291b55be30();

  function_c0802e1e869ddcf1();
  level thread function_f16a98a5cb7e9adb();
}

function private function_5d0168291b55be30() {
  level endon(#"game_ended");
  var_4ae95a2ddd411fb = utility::getStructArray("barnacle_set", "script_noteworthy");
  var_b7fad173ac288f7a = utility::getStructArray("barnacle_overgrown_set", "script_noteworthy");
  level.var_dd4934634f10572f = [];
  level.var_4f33051d6c2cdc3b = [];
  level.var_27f7b165ac055579 = [];

  if(utility::issharedfuncdefined(#"zombie", #"hash_818fba7b4cde9cfc")) {
    level.var_570468b01c3ac308 = utility::callsharedfunc(#"zombie", #"hash_818fba7b4cde9cfc");
  }

  foreach(root in var_4ae95a2ddd411fb) {
    zone = zone_manager::function_90e5c3e2272b0130(root.origin);
    level.var_27f7b165ac055579[zone.script_zone_name] = utility::getStructArray(root.target, "targetname");
    var_ee5a571dfc639021 = arrayrandomize(level.var_27f7b165ac055579[zone.script_zone_name]);
    var_79df569b85e5e05f = 0;

    foreach(var_613f97f90edbdbe8 in var_ee5a571dfc639021) {
      var_613f97f90edbdbe8.sbl = spawnscriptable(%"zm_loot_veh_barnacle", var_613f97f90edbdbe8.origin, var_613f97f90edbdbe8.angles);
      var_613f97f90edbdbe8.sbl.var_d7b8bd7f80a05bd8 = int(var_613f97f90edbdbe8.script_noteworthy);
      var_613f97f90edbdbe8.sbl.zone = zone.script_zone_name;
      var_613f97f90edbdbe8.sbl.var_e879fe825d235c88 = &function_b5a6e7fa243d677e;
      level.var_dd4934634f10572f[level.var_dd4934634f10572f.size] = var_613f97f90edbdbe8.sbl;

      if(isDefined(level.var_570468b01c3ac308)) {
        if(level.var_570468b01c3ac308[var_613f97f90edbdbe8.sbl.var_d7b8bd7f80a05bd8].var_6406b411db6be5c4) {
          level.var_4f33051d6c2cdc3b[level.var_4f33051d6c2cdc3b.size] = var_613f97f90edbdbe8.sbl;

          level thread debug::drawsphere(var_613f97f90edbdbe8.sbl.origin, 50, 10, (0, 1, 0));

          continue;
        }
      } else if(var_79df569b85e5e05f < 3) {
        var_79df569b85e5e05f++;
        level.var_4f33051d6c2cdc3b[level.var_4f33051d6c2cdc3b.size] = var_613f97f90edbdbe8.sbl;

        level thread debug::drawsphere(var_613f97f90edbdbe8.sbl.origin, 50, 10, (0, 1, 0));

        continue;
      }

      var_613f97f90edbdbe8.sbl setscriptablepartstate("body", "dead");

      level thread debug::drawsphere(var_613f97f90edbdbe8.sbl.origin, 50, 10, (0, 0, 1));
    }
  }

  level.var_58811afe83422174 = [];
  level.var_bb5b506ca2aa7e9c = 4;

  foreach(root in var_b7fad173ac288f7a) {
    zone = zone_manager::function_90e5c3e2272b0130(root.origin);
    level.var_58811afe83422174[zone.script_zone_name] = spawnStruct();
    level.var_58811afe83422174[zone.script_zone_name].var_79df569b85e5e05f = 0;
    level.var_58811afe83422174[zone.script_zone_name].var_395649a1ecde9e39 = utility::getStructArray(root.target, "targetname");
  }

  var_5f49a3a13cf33901 = 0;
  var_dc7547b1e945782f = arrayrandomize(getarraykeys(level.var_58811afe83422174));

  foreach(zonename in var_dc7547b1e945782f) {
    var_83a33bf8622a40fc = level.var_58811afe83422174[zonename];

    if(var_5f49a3a13cf33901 < 4) {
      var_e7abc2951b98f090 = arrayrandomize(var_83a33bf8622a40fc.var_395649a1ecde9e39);

      foreach(var_e66db791ea75a85d in var_e7abc2951b98f090) {
        var_e66db791ea75a85d.sbl = function_e8571680daf60ca2(var_e66db791ea75a85d, zonename);

        if(isDefined(level.var_570468b01c3ac308)) {
          if(level.var_570468b01c3ac308[var_e66db791ea75a85d.sbl.var_d7b8bd7f80a05bd8].var_6406b411db6be5c4) {
            var_83a33bf8622a40fc.var_79df569b85e5e05f++;
            level.var_4f33051d6c2cdc3b[level.var_4f33051d6c2cdc3b.size] = var_e66db791ea75a85d.sbl;

            level thread debug::drawsphere(var_e66db791ea75a85d.sbl.origin, 50, 10, (1, 0, 0));

            continue;
          }
        } else if(var_83a33bf8622a40fc.var_79df569b85e5e05f < 1) {
          var_83a33bf8622a40fc.var_79df569b85e5e05f++;
          level.var_4f33051d6c2cdc3b[level.var_4f33051d6c2cdc3b.size] = var_e66db791ea75a85d.sbl;

          level thread debug::drawsphere(var_e66db791ea75a85d.sbl.origin, 50, 10, (1, 0, 0));

          continue;
        }

        var_e66db791ea75a85d.sbl setscriptablepartstate("body", "dead");

        level thread debug::drawsphere(var_e66db791ea75a85d.sbl.origin, 50, 10, (1, 1, 0));
      }

      var_5f49a3a13cf33901++;
      continue;
    }

    foreach(var_e66db791ea75a85d in var_83a33bf8622a40fc.var_395649a1ecde9e39) {
      var_e66db791ea75a85d.sbl = function_e8571680daf60ca2(var_e66db791ea75a85d, zonename);

      if(isDefined(level.var_570468b01c3ac308)) {
        if(level.var_570468b01c3ac308[var_e66db791ea75a85d.sbl.var_d7b8bd7f80a05bd8].var_6406b411db6be5c4) {
          var_83a33bf8622a40fc.var_79df569b85e5e05f++;
          level.var_4f33051d6c2cdc3b[level.var_4f33051d6c2cdc3b.size] = var_e66db791ea75a85d.sbl;

          level thread debug::drawsphere(var_e66db791ea75a85d.sbl.origin, 50, 10, (1, 0, 0));

          continue;
        }
      }

      var_e66db791ea75a85d.sbl setscriptablepartstate("body", "dead");

      level thread debug::drawsphere(var_e66db791ea75a85d.sbl.origin, 50, 10, (1, 1, 0));
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_b6da8d713483a2e")) {
    var_25c437f400d4409e = utility::callsharedfunc(#"zombie", #"hash_b6da8d713483a2e");

    if(var_25c437f400d4409e) {
      level.var_bb5b506ca2aa7e9c = var_25c437f400d4409e;
    }
  }

  level.var_ca6311f9c52b70f = [];

  if(isDefined(level.var_570468b01c3ac308)) {
    foreach(var_54d5a8867e651f60 in level.var_dd4934634f10572f) {
      if(level.var_570468b01c3ac308[var_54d5a8867e651f60.var_d7b8bd7f80a05bd8].respawn_round != 0) {
        var_54d5a8867e651f60.respawn_round = level.var_570468b01c3ac308[var_54d5a8867e651f60.var_d7b8bd7f80a05bd8].respawn_round;
        level.var_ca6311f9c52b70f[level.var_ca6311f9c52b70f.size] = var_54d5a8867e651f60;
      }
    }
  }

  level callback::add("on_round_start", &function_a3661dcc5612d745);
  level thread function_9e12daed54bc6f53();
  scriptable::scriptable_adddamagedcallback(&function_a2527717095ff816);
  scriptable::scriptable_adddamagedcallback(&function_b5a6e7fa243d677e);
  level utility::flag_set("zm_barnacle_init_complete");
}

function function_9e12daed54bc6f53() {
  level utility::flag_wait("begin_round_logic");
  vehicles = vehicle_getarray();

  foreach(veh in vehicles) {
    veh thread function_649ec225d6a718b6();
  }
}

function function_649ec225d6a718b6() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    corner_a = self.origin + vectorNormalize(anglesToForward(self.angles)) * 160 + vectorNormalize(anglestoright(self.angles)) * 64;
    corner_b = self.origin + vectorNormalize(anglesToForward(self.angles)) * 160 - vectorNormalize(anglestoright(self.angles)) * 64;
    corner_c = self.origin - vectorNormalize(anglesToForward(self.angles)) * 128 - vectorNormalize(anglestoright(self.angles)) * 64;
    corner_d = self.origin - vectorNormalize(anglesToForward(self.angles)) * 128 + vectorNormalize(anglestoright(self.angles)) * 64;

    if(getdvarint(@ "hash_5177480d02001f3d", 0)) {
      level thread debug::drawsphere(self.origin, 8, level.framedurationseconds, (1, 1, 1));
      level thread debug::drawsphere(corner_a, 8, level.framedurationseconds, (1, 0, 0));
      level thread debug::drawsphere(corner_b, 8, level.framedurationseconds, (0, 1, 0));
      level thread debug::drawsphere(corner_c, 8, level.framedurationseconds, (1, 1, 0));
      level thread debug::drawsphere(corner_d, 8, level.framedurationseconds, (0, 0, 1));
    }

    foreach(var_54d5a8867e651f60 in level.var_4f33051d6c2cdc3b) {
      if(utility::function_3fa3de7c5aef7907(var_54d5a8867e651f60.origin, corner_a, corner_b, corner_c, corner_d)) {
        thread do_speed_check(self, var_54d5a8867e651f60);
      }
    }

    foreach(var_54d5a8867e651f60 in level.var_257994e11b71973e) {
      if(utility::function_3fa3de7c5aef7907(var_54d5a8867e651f60.origin, corner_a, corner_b, corner_c, corner_d)) {
        thread do_speed_check(self, var_54d5a8867e651f60);
      }
    }

    waitframe();
  }
}

function function_e0a7c25e7e61ac5d() {
  if(!isDefined(level.var_ef3b5df7e1d9edfb)) {
    level.var_ef3b5df7e1d9edfb = utility::getStructArray("barnacle_boss_spawn", "targetname");
  }

  level.var_f9514325b215257b = [];
  level.var_257994e11b71973e = [];

  foreach(var_613f97f90edbdbe8 in level.var_ef3b5df7e1d9edfb) {
    var_613f97f90edbdbe8.sbl = spawnscriptable(%"zm_loot_veh_barnacle_boss", var_613f97f90edbdbe8.origin, var_613f97f90edbdbe8.angles);
    var_613f97f90edbdbe8.sbl setscriptablepartstate("body", "dead");
    var_613f97f90edbdbe8.var_c8a574dcc617c25b = 1;
    var_613f97f90edbdbe8.sbl.var_613f97f90edbdbe8 = var_613f97f90edbdbe8;
    var_613f97f90edbdbe8.sbl.var_e879fe825d235c88 = &function_b5a6e7fa243d677e;
    level.var_f9514325b215257b[level.var_f9514325b215257b.size] = var_613f97f90edbdbe8;
  }

  level utility::flag_set("zm_barnacle_boss_init_complete");
}

function function_b2c54b98dc238f9(num_to_spawn) {
  var_f6735c373cf4ee10 = arrayrandomize(getarraykeys(level.var_f9514325b215257b));

  foreach(key in var_f6735c373cf4ee10) {
    var_613f97f90edbdbe8 = level.var_f9514325b215257b[key];

    if(level.var_257994e11b71973e.size >= num_to_spawn) {
      return;
    }

    if(var_613f97f90edbdbe8.sbl getscriptablepartstate("body") == "dead" || var_613f97f90edbdbe8.sbl getscriptablepartstate("body") == "hide") {
      var_613f97f90edbdbe8.sbl setscriptablepartstate("body", "healthy");
      level.var_257994e11b71973e[level.var_257994e11b71973e.size] = var_613f97f90edbdbe8.sbl;
      level.var_4f33051d6c2cdc3b[level.var_4f33051d6c2cdc3b.size] = var_613f97f90edbdbe8.sbl;

      level thread debug::drawsphere(var_613f97f90edbdbe8.sbl.origin, 50, 10, (0, 1, 0));
    }
  }
}

function function_6fed9da0baa0a24() {
  foreach(var_613f97f90edbdbe8 in level.var_f9514325b215257b) {
    level.var_4f33051d6c2cdc3b = arrayremove(level.var_4f33051d6c2cdc3b, var_613f97f90edbdbe8.sbl);
    level.var_f9514325b215257b = arrayremove(level.var_f9514325b215257b, var_613f97f90edbdbe8);
    var_613f97f90edbdbe8.sbl freescriptable();
  }

  level.var_257994e11b71973e = function_5713d46873b29625(level.var_257994e11b71973e);
}

function private function_e8571680daf60ca2(var_e66db791ea75a85d, zonename) {
  sbl = spawnscriptable(%"zm_loot_veh_barnacle_grown", var_e66db791ea75a85d.origin, var_e66db791ea75a85d.angles);
  sbl.zone = zonename;
  sbl.health = 1;
  sbl.var_e879fe825d235c88 = &function_a2527717095ff816;
  sbl.spawn_struct = var_e66db791ea75a85d;
  sbl.var_d7b8bd7f80a05bd8 = int(var_e66db791ea75a85d.script_noteworthy);
  sbl.var_ede088213d44873b = 1;

  if(var_e66db791ea75a85d.script_label == "turret") {
    sbl.var_628c20d6dce0f = 1;
  }

  level.var_dd4934634f10572f[level.var_dd4934634f10572f.size] = sbl;
  return sbl;
}

function do_speed_check(var_7159fc685e2c5c34, instance, note, param, var_64ffacba090c91be) {
  if(instance.var_613f97f90edbdbe8.var_c8a574dcc617c25b) {
    if(instance.type == "zm_loot_veh_barnacle_boss" && instance getscriptablepartstate("body") != "dead") {
      function_2ea20038561dc763(var_7159fc685e2c5c34, instance);
    }

    return;
  }

  if(instance.type == "zm_loot_veh_barnacle" && instance getscriptablepartstate("body") != "dead") {
    function_e5397e6e9004315e(var_7159fc685e2c5c34, instance);
  }
}

function private function_2ea20038561dc763(var_7159fc685e2c5c34, instance, var_c63013acd02dce4b) {
  function_b88e933c97427c5d(var_7159fc685e2c5c34);
  instance setscriptablepartstate("body", "dead");
  level.var_257994e11b71973e = arrayremove(level.var_257994e11b71973e, instance);
  level.var_4f33051d6c2cdc3b = arrayremove(level.var_4f33051d6c2cdc3b, instance);

  foreach(pingplayer in level.players) {
    if(pingplayer function_333d9cb29c9abb4f(instance.index)) {
      instance calloutmarkerping::function_608710c894185549(pingplayer);
    }
  }

  function_b9b01504a6da80a3(var_7159fc685e2c5c34, 50 * randomintrange(3, 7), instance, var_c63013acd02dce4b);
  function_562acd29839753a0(var_7159fc685e2c5c34);
  thread function_2764b9c5c2d64d50(!level.var_81dc9de2fda86a3f);
  thread function_b3c7d76f562ef5a3(instance);
}

function private function_b3c7d76f562ef5a3(instance) {
  if(level.var_81dc9de2fda86a3f) {
    return;
  }

  var_a712fa995ed763f3 = getdvarint(@ "hash_2628a45f8bffd4f7", 60);
  wait var_a712fa995ed763f3;

  if(instance && (instance getscriptablepartstate("body") == "dead" || instance getscriptablepartstate("body") == "hide")) {
    instance setscriptablepartstate("body", "healthy");
    level.var_257994e11b71973e[level.var_257994e11b71973e.size] = instance;
    level.var_4f33051d6c2cdc3b[level.var_4f33051d6c2cdc3b.size] = instance;

    level thread debug::drawsphere(instance.origin, 50, 10, (0, 1, 0));
  }
}

function private function_e5397e6e9004315e(var_7159fc685e2c5c34, instance, var_c63013acd02dce4b) {
  function_b88e933c97427c5d(var_7159fc685e2c5c34);
  instance setscriptablepartstate("body", "dead");
  level.var_4f33051d6c2cdc3b = arrayremove(level.var_4f33051d6c2cdc3b, instance);

  foreach(pingplayer in level.players) {
    if(pingplayer function_333d9cb29c9abb4f(instance.index)) {
      instance calloutmarkerping::function_608710c894185549(pingplayer);
    }
  }

  instance function_5d6f878c0c9e16f4(2);
  function_8f1be50175bfa5b1(var_7159fc685e2c5c34, 100 * randomintrange(1, 4), instance, var_c63013acd02dce4b);
  thread function_2764b9c5c2d64d50();
  level thread function_2f61319394992bb8();
}

function function_b88e933c97427c5d(var_7159fc685e2c5c34) {
  occupants = vehicle_occupancy::get_all_occupants(var_7159fc685e2c5c34, 0);

  if(!isDefined(occupants)) {
    occupants = [];
  }

  foreach(player in level.players) {
    if(player getmovingplatformparent() == var_7159fc685e2c5c34 && !arraycontains(occupants, player)) {
      occupants[occupants.size] = player;
    }
  }

  foreach(player in occupants) {
    player thread function_b1627778f704d25d(1);
  }
}

function function_b1627778f704d25d(time, var_42f4561b3067cd42) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(var_42f4561b3067cd42)) {
    var_42f4561b3067cd42 = "damage_light";
  }

  start_time = gettime();

  while(true) {
    lasttime = utility::function_6f5d2e1f1ff70482(gettime() - start_time);
    self playRumbleOnEntity(var_42f4561b3067cd42);

    if(lasttime > time) {
      break;
    }

    wait 0.1;
  }
}

function function_2764b9c5c2d64d50(var_dd6c5256c89aeb89) {
  if(isDefined(self.health) && isDefined(self.maxhealth)) {
    if(self.vehiclename == "veh_sat_firefly_pluto") {
      var_9584548a32ab7a3a = randomintrange(10, 16) * self.maxhealth / 100;

      if(var_dd6c5256c89aeb89) {
        var_9584548a32ab7a3a = randomintrange(12, 20) * self.maxhealth / 100;
      }

      var_be778dcbb8ee1dc6 = self.health + var_9584548a32ab7a3a;
      var_8075cf7ba03c56d3 = var_be778dcbb8ee1dc6 < self.maxhealth ? var_be778dcbb8ee1dc6 : self.maxhealth;
      vehicle_damage::set_health(var_8075cf7ba03c56d3);
      playFXOnTag(utility::getfx("vfx_barnacle_bashed_heal"), self, "tag_origin");
      self setscriptablepartstate("upgrades", "partialhealthrestore");

      if(isDefined(self.var_b59ff7c648465b45)) {
        [[self.var_b59ff7c648465b45]](self, 1);
      }
    }
  }
}

function private function_a2527717095ff816(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "zm_loot_veh_barnacle_grown") {
    return;
  }

  if(objweapon.basename == "sat_pluto_dg2") {
    if(isPlayer(eattacker.occupants["gunner"])) {
      eattacker.occupants["gunner"] damagefeedback::updatehitmarker("standard", 1, 0, 0, undefined);
    }

    function_2f3c6dcc58460653(instance);
    return;
  }

  if(einflictor == level.wonder_veh && smeansofdeath == "MOD_ELEMENTAL_ELEC") {
    if(instance.var_ee2d73d6133b6b5c) {
      return;
    }

    instance.var_ee2d73d6133b6b5c = 1;
    wait 0.5;

    if(isPlayer(eattacker)) {
      eattacker damagefeedback::updatehitmarker("standard", 1, 0, 0, undefined);
    }

    function_2f3c6dcc58460653(instance);
    instance.var_ee2d73d6133b6b5c = undefined;
    return;
  }

  instance setscriptablepartstate("audio_repel", "on");
}

function private function_b5a6e7fa243d677e(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "zm_loot_veh_barnacle" && instance.type != % "zm_loot_veh_barnacle_boss") {
    return;
  }

  if(objweapon.basename == "sat_pluto_dg2") {
    if(isPlayer(eattacker.occupants["gunner"])) {
      eattacker.occupants["gunner"] damagefeedback::updatehitmarker("standard", 1, 0, 0, undefined);
    }

    if(instance.type == % "zm_loot_veh_barnacle_boss") {
      eattacker function_2ea20038561dc763(eattacker, instance, 1);
    } else {
      eattacker function_e5397e6e9004315e(eattacker, instance, 1);
    }

    return;
  }

  if(einflictor == level.wonder_veh && smeansofdeath == "MOD_ELEMENTAL_ELEC") {
    if(instance.var_ee2d73d6133b6b5c) {
      return;
    }

    instance.var_ee2d73d6133b6b5c = 1;
    wait 0.5;

    if(isPlayer(eattacker)) {
      eattacker damagefeedback::updatehitmarker("standard", 1, 0, 0, undefined);
    }

    if(instance.type == % "zm_loot_veh_barnacle_boss") {
      einflictor function_2ea20038561dc763(einflictor, instance, 1);
    } else {
      einflictor function_e5397e6e9004315e(einflictor, instance, 1);
    }

    instance.var_ee2d73d6133b6b5c = undefined;
  }
}

function function_2f3c6dcc58460653(instance) {
  instance setscriptablepartstate("body", "dead");
  level.var_4f33051d6c2cdc3b = arrayremove(level.var_4f33051d6c2cdc3b, instance);

  foreach(pingplayer in level.players) {
    if(pingplayer function_333d9cb29c9abb4f(instance.index)) {
      instance calloutmarkerping::function_608710c894185549(pingplayer);
    }
  }

  level.var_58811afe83422174[instance.zone].var_79df569b85e5e05f--;

  if(level.var_bb5b506ca2aa7e9c < getdvarint(@ "hash_4ba5de7746f1f6ae", 12)) {
    instance function_5d6f878c0c9e16f4(randomintrange(2, 4));
  }

  level thread spawn_barnacle_grown_loot(instance);
}

function private spawn_barnacle_grown_loot(instance) {
  var_69ab5ed235b7ff80 = utility::getStruct(instance.spawn_struct.target, "targetname");
  spawnoptions = common_item::function_f5dfaa3bbdf99a33(var_69ab5ed235b7ff80.origin, instance.origin);
  spawnoptions.var_9161cf0784b6951d = 0;
  spawnoptions.var_2321e933cbdf46d8 = 25;
  spawnoptions.var_34444f0dda11f0d5 = 30;
  spawnoptions.var_18608bd8660b3a19 = 2;
  spawnoptions.var_aec43e9d95b191f9 = 2;
  spawnoptions.var_12d76a8b35ac875d = 6;
  spawnoptions.var_8934e0ace9b7d996 = -5;
  spawnoptions.var_8958d2ace9e03584 = 5;
  spawnoptions.var_d72f168a0f299753 = -1;
  spawnoptions.var_d7522c8a0f500f6d = 1;
  spawnoptions.var_8f2dd74e9b3d807d = 1;
  spawnoptions.var_789c456dda9c8572 = instance.origin + (0, 0, 50);
  var_2dafb15abbd6a4e8 = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_loot_barnacle_rewards", "Default");
  var_9513d02deaaa43da = randomintrange(1, 3);
  var_8b5270de14dff72e = [];

  for(i = 0; i < var_9513d02deaaa43da; i++) {
    var_9db546dd475c8eea = utility::array_random(var_2dafb15abbd6a4e8);
    var_2dafb15abbd6a4e8 = arrayremove(var_2dafb15abbd6a4e8, var_9db546dd475c8eea);
    var_8b5270de14dff72e[var_8b5270de14dff72e.size] = var_9db546dd475c8eea;
  }

  var_9ae4a89795d931b2 = 100 * randomintrange(3, 6);

  if(level utility::percent_chance(50)) {
    for(i = 0; i < var_9ae4a89795d931b2 / 100; i++) {
      var_8b5270de14dff72e[var_8b5270de14dff72e.size] = % "itemspawnentry:zm_t10_item_essence_small";
    }
  } else {
    for(i = 0; i < var_9ae4a89795d931b2 / 50; i++) {
      var_8b5270de14dff72e[var_8b5270de14dff72e.size] = % "itemspawnentry:zm_t10_item_salvage_green";
      namespace_540fdcba6b27a70d::function_5964c3492575c741(spawnoptions, level.players, instance.origin);
    }
  }

  if(utility::issharedfuncdefined(#"hash_1322a125c1cb9b27", #"hash_78226dc4738cf984")) {
    var_cfb3ac195b0d1594 = utility::callsharedfunc(#"hash_1322a125c1cb9b27", #"hash_78226dc4738cf984");
    var_8b5270de14dff72e = arraycombine(var_8b5270de14dff72e, var_cfb3ac195b0d1594);
  }

  spawnoptions.var_44d5025c8cfbd48e = var_8b5270de14dff72e.size;
  var_7a56979567a4da9c = [];

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    var_c46478ea26ca5613 = var_8b5270de14dff72e[i];

    if(!var_c46478ea26ca5613) {
      continue;
    }

    itembundle = getscriptbundle(var_c46478ea26ca5613);
    assert(itembundle, "<dev string:x24>" + getxhashsourcename(var_c46478ea26ca5613) + "<dev string:x57>");

    if(!itembundle) {
      continue;
    }

    spawneditem = common_item::function_61c2c0251e742ffd(var_c46478ea26ca5613, undefined, spawnoptions);
    var_7a56979567a4da9c[var_7a56979567a4da9c.size] = spawneditem;
    wait 0.25;
  }

  level callback::callback("spawn_barnacle_grown_loot", {
    #itemsspawned: var_7a56979567a4da9c
  });
}

function function_4d511e20971212d3(item, instance, var_7159fc685e2c5c34) {
  from_origin = instance.origin + (0, 0, 100);
  var_e02bf8684385ee2e = vectorNormalize(instance.origin - var_7159fc685e2c5c34.origin);
  var_21c3b67f1a74cd8e = getrandomnavpoint(instance.origin + var_e02bf8684385ee2e * 256, 64);

  if(!isDefined(var_21c3b67f1a74cd8e)) {
    var_21c3b67f1a74cd8e = instance.origin;
  }

  var_c477ea5dd3e4590c = utility::drop_to_ground(var_21c3b67f1a74cd8e, 100);
  spawnoptions = common_item::function_f5dfaa3bbdf99a33(var_c477ea5dd3e4590c, from_origin);
  spawnoptions = namespace_540fdcba6b27a70d::function_5964c3492575c741(spawnoptions, level.players, instance.origin);
  item = common_item::function_61c2c0251e742ffd(item, undefined, spawnoptions);
}

function function_562acd29839753a0(var_7159fc685e2c5c34) {
  occupants = vehicle_occupancy::get_all_occupants(var_7159fc685e2c5c34, 0);

  if(!isDefined(occupants)) {
    occupants = [];
  }

  foreach(player in level.players) {
    if(player getmovingplatformparent() == var_7159fc685e2c5c34 && !arraycontains(occupants, player)) {
      occupants[occupants.size] = player;
    }
  }

  foreach(player in occupants) {
    function_fc0ba377b4b5b73e(player);
  }
}

function private function_fc0ba377b4b5b73e(player) {
  primary_weapons = player getweaponslistprimaries();

  foreach(primary_weapon in primary_weapons) {
    var_64693abe4f97988f = 0.1;

    if(primary_weapon.inventorytype == "primary" && !weapon::iskillstreakweapon(primary_weapon)) {
      var_7ee2cd26e86a1ceb = weapon::iswonderweapon(primary_weapon);

      if(var_7ee2cd26e86a1ceb) {
        var_64693abe4f97988f = 0.02;

        if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"vulture_aid_parting_gift")) {
          var_64693abe4f97988f = level.zombie_augments[#"vulture_aid_parting_gift"].var_6406bc09d53992e7 ?? 0.02;
        }
      }

      if(primary_weapon.reloaddisabled) {
        maxclipammo = weaponclipsize(primary_weapon);
        new_amount = int(min(player getweaponammoclip(primary_weapon) + maxclipammo * var_64693abe4f97988f, maxclipammo));
        player setweaponammoclip(primary_weapon, new_amount);
        continue;
      }

      var_5d0c831b13e279b6 = player getweaponammostock(primary_weapon);
      new_amount = var_5d0c831b13e279b6 + max(1, primary_weapon.maxammo * var_64693abe4f97988f);
      new_amount = min(new_amount, primary_weapon.maxammo);
      player setweaponammostock(primary_weapon, int(new_amount));
    }
  }
}

function function_b9b01504a6da80a3(var_7159fc685e2c5c34, var_9ae4a89795d931b2, instance, var_c63013acd02dce4b = 0) {
  if(var_c63013acd02dce4b) {
    for(i = 0; i < var_9ae4a89795d931b2 / 50; i++) {
      function_4d511e20971212d3(%"itemspawnentry:zm_t10_item_salvage_green", instance, var_7159fc685e2c5c34);
      playFX(utility::getfx("vfx_barnacle_bashed_salvage"), instance.origin);
      playsoundatpos(instance.origin, #"hash_779709ab48c1749f");
    }

    return;
  }

  occupants = vehicle_occupancy::get_all_occupants(var_7159fc685e2c5c34, 0);

  if(!isDefined(occupants)) {
    occupants = [];
  }

  foreach(player in level.players) {
    if(player getmovingplatformparent() == var_7159fc685e2c5c34 && !arraycontains(occupants, player)) {
      occupants[occupants.size] = player;
    }
  }

  if(occupants.size == 0) {
    for(i = 0; i < var_9ae4a89795d931b2 / 50; i++) {
      function_4d511e20971212d3(%"itemspawnentry:zm_t10_item_salvage_green", instance, var_7159fc685e2c5c34);
      playFX(utility::getfx("vfx_barnacle_bashed_salvage"), instance.origin);
      playsoundatpos(instance.origin, #"hash_779709ab48c1749f");
    }
  }

  foreach(player in occupants) {
    player currency::add_currency_amount(#"salvage", var_9ae4a89795d931b2);
    player thread function_7a5a1a9984bc67bb(var_9ae4a89795d931b2, 85221);
    playFX(utility::getfx("vfx_barnacle_bashed_salvage"), instance.origin);
    playfxontagforclients(utility::getfx("vfx_barnacle_reward_salvage"), player, "tag_origin", player);
    player playlocalsound(#"hash_25c3ba80d43d7840");
    player playsoundonmovingent(getxhash("evt_zm_core_pickup_salvage_pickup"));
  }
}

function function_8f1be50175bfa5b1(var_7159fc685e2c5c34, var_9ae4a89795d931b2, instance, var_c63013acd02dce4b = 0) {
  if(var_c63013acd02dce4b) {
    if(level utility::percent_chance(50)) {
      for(i = 0; i < var_9ae4a89795d931b2 / 100; i++) {
        function_4d511e20971212d3(%"itemspawnentry:zm_t10_item_essence_small", instance, var_7159fc685e2c5c34);
        playFX(utility::getfx("vfx_barnacle_bashed_essence"), instance.origin);
        playsoundatpos(instance.origin, #"hash_ff9803ec1908fbae");
      }

      return;
    }

    for(i = 0; i < var_9ae4a89795d931b2 / 50; i++) {
      function_4d511e20971212d3(%"itemspawnentry:zm_t10_item_salvage_green", instance, var_7159fc685e2c5c34);
      playFX(utility::getfx("vfx_barnacle_bashed_salvage"), instance.origin);
      playsoundatpos(instance.origin, #"hash_779709ab48c1749f");
    }

    return;
  }

  occupants = vehicle_occupancy::get_all_occupants(var_7159fc685e2c5c34, 0);

  if(!isDefined(occupants)) {
    occupants = [];
  }

  foreach(player in level.players) {
    if(player getmovingplatformparent() == var_7159fc685e2c5c34 && !arraycontains(occupants, player)) {
      occupants[occupants.size] = player;
    }
  }

  if(occupants.size == 0) {
    if(level utility::percent_chance(50)) {
      for(i = 0; i < var_9ae4a89795d931b2 / 100; i++) {
        function_4d511e20971212d3(%"itemspawnentry:zm_t10_item_essence_small", instance, var_7159fc685e2c5c34);
        playFX(utility::getfx("vfx_barnacle_bashed_essence"), instance.origin);
        playsoundatpos(instance.origin, #"hash_ff9803ec1908fbae");
      }
    } else {
      for(i = 0; i < var_9ae4a89795d931b2 / 50; i++) {
        function_4d511e20971212d3(%"itemspawnentry:zm_t10_item_salvage_green", instance, var_7159fc685e2c5c34);
        playFX(utility::getfx("vfx_barnacle_bashed_salvage"), instance.origin);
        playsoundatpos(instance.origin, #"hash_779709ab48c1749f");
      }
    }
  }

  foreach(player in occupants) {
    if(randomint(100) < 50) {
      player currency::add_currency_amount(#"essence", var_9ae4a89795d931b2);
      player thread function_7a5a1a9984bc67bb(var_9ae4a89795d931b2, 121443);
      playFX(utility::getfx("vfx_barnacle_bashed_essence"), instance.origin);
      playfxontagforclients(utility::getfx("vfx_barnacle_reward_essence"), player, "tag_origin", player);
      player playlocalsound(#"hash_9d38aa8a408f0b3b");
    } else {
      player currency::add_currency_amount(#"salvage", var_9ae4a89795d931b2);
      player thread function_7a5a1a9984bc67bb(var_9ae4a89795d931b2, 85221);
      playFX(utility::getfx("vfx_barnacle_bashed_salvage"), instance.origin);
      playfxontagforclients(utility::getfx("vfx_barnacle_reward_salvage"), player, "tag_origin", player);
      player playlocalsound(#"hash_25c3ba80d43d7840");
    }

    player playsoundonmovingent(getxhash("evt_zm_core_pickup_salvage_pickup"));
  }
}

function function_7a5a1a9984bc67bb(var_9ae4a89795d931b2, lootid) {
  self notify(#"hash_92ee10be2566118d");
  self endon(#"disconnect");
  self setclientomnvar("ui_loot_splash_item_quantity", var_9ae4a89795d931b2);
  self setclientomnvar("ui_loot_splash_item_id", lootid);
  self endon(#"hash_92ee10be2566118d");
  waitframe();
  common_item::function_dba5cd48d3cd08cb();
}

function function_5d6f878c0c9e16f4(var_d4b53d87a92f334a) {
  self.respawn_round = zm_utility::get_round_number() + var_d4b53d87a92f334a + 1;
  level.var_ca6311f9c52b70f[level.var_ca6311f9c52b70f.size] = self;
}

function function_a3661dcc5612d745(params, var_260fe40153fbe0fd) {
  current_round = zm_utility::get_round_number();
  var_ca6311f9c52b70f = arraycopy(level.var_ca6311f9c52b70f);

  foreach(var_54d5a8867e651f60 in var_ca6311f9c52b70f) {
    if(var_54d5a8867e651f60.respawn_round <= current_round || var_260fe40153fbe0fd) {
      if(var_54d5a8867e651f60.type == "zm_loot_veh_barnacle") {
        var_79014377ba71ee2a = arrayrandomize(level.var_27f7b165ac055579[var_54d5a8867e651f60.zone]);

        foreach(var_613f97f90edbdbe8 in var_79014377ba71ee2a) {
          if(var_613f97f90edbdbe8.sbl getscriptablepartstate("body") == "dead") {
            var_613f97f90edbdbe8.sbl setscriptablepartstate("body", "healthy");
            level.var_ca6311f9c52b70f = arrayremove(level.var_ca6311f9c52b70f, var_54d5a8867e651f60);
            var_54d5a8867e651f60.respawn_round = undefined;
            level.var_4f33051d6c2cdc3b[level.var_4f33051d6c2cdc3b.size] = var_613f97f90edbdbe8.sbl;

            level thread debug::drawsphere(var_613f97f90edbdbe8.sbl.origin, 50, 10, (0, 1, 0));

            break;
          }
        }

        continue;
      }

      var_dc7547b1e945782f = arrayrandomize(getarraykeys(level.var_58811afe83422174));

      foreach(key in var_dc7547b1e945782f) {
        var_83a33bf8622a40fc = level.var_58811afe83422174[key];

        if(var_83a33bf8622a40fc.var_79df569b85e5e05f >= 1) {
          continue;
        }

        var_3406cd8fa76cdf76 = 0;
        var_79014377ba71ee2a = arrayrandomize(var_83a33bf8622a40fc.var_395649a1ecde9e39);

        foreach(var_9b5e8e6c7b451c06 in var_79014377ba71ee2a) {
          if(var_9b5e8e6c7b451c06.sbl getscriptablepartstate("body") != "dead") {
            continue;
          }

          var_e7476cf4916b5a8 = zone_manager::function_90e5c3e2272b0130(var_9b5e8e6c7b451c06.origin);
          var_3c0a068fd7c14637 = 0;

          foreach(player in level.players) {
            if(zone_manager::function_9058d1a09243c6d1(var_e7476cf4916b5a8, player)) {
              break;
            }

            trace = player trace::player_viewangles();

            if(trace["scriptable"] == var_9b5e8e6c7b451c06.sbl) {
              break;
            }

            var_3c0a068fd7c14637 = 1;
          }

          if(var_3c0a068fd7c14637) {
            var_9b5e8e6c7b451c06.sbl setscriptablepartstate("body", "healthy");
            var_3406cd8fa76cdf76 = 1;
            level.var_bb5b506ca2aa7e9c++;
            var_83a33bf8622a40fc.var_79df569b85e5e05f++;
            level.var_ca6311f9c52b70f = arrayremove(level.var_ca6311f9c52b70f, var_54d5a8867e651f60);
            var_54d5a8867e651f60.respawn_round = undefined;
            level.var_4f33051d6c2cdc3b[level.var_4f33051d6c2cdc3b.size] = var_9b5e8e6c7b451c06.sbl;

            level thread debug::drawsphere(var_9b5e8e6c7b451c06.sbl.origin, 50, 10, (1, 0, 0));

            break;
          }
        }

        if(var_3406cd8fa76cdf76) {
          break;
        }
      }
    }
  }
}

function private function_2f61319394992bb8() {
  level endon(#"game_ended");
  player = level.wonder_veh.occupants["driver"];

  if(isPlayer(player) && !player utility::ent_flag("played_barnacle_bash_vo_first_time")) {
    player utility::ent_flag_set("played_barnacle_bash_vo_first_time");
    player namespace_c0b4f2882c9d100f::function_8c1a12974bd11f01(#"hash_2a784f31ff3b8b88");
  }
}

function private function_c0802e1e869ddcf1() {
  devgui::function_9082edeb5db93280("<dev string:x59>");
  devgui::function_cd4e263c1f3018ae("<dev string:x77>", "<dev string:x89>", &function_a538df86f6e32f0f, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa9>", "<dev string:xcc>", &function_3d437184de08e541);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe6>", "<dev string:x109>", &function_1ee77e872c62a468);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12c>", "<dev string:x146>", &function_b29e0c7ce27bbcfd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x160>", "<dev string:x17f>", &function_fd60267f804e4163);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x19e>", "<dev string:x1b9>", &function_72850f44694944c);
  devgui::function_cd4e263c1f3018ae("<dev string:x1d4>", "<dev string:x1e4>" + 121443, &function_52a3048492249d3e);
  devgui::function_cd4e263c1f3018ae("<dev string:x1fc>", "<dev string:x1e4>" + 85221, &function_52a3048492249d3e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x20c>", "<dev string:x21c>", &function_d8e4957d5dcebd42);
  devgui::function_77df7fe7dd273e10();
}

function function_a538df86f6e32f0f(params) {
  level function_a3661dcc5612d745(params, 1);
}

function private function_3d437184de08e541() {
  foreach(var_54d5a8867e651f60 in level.var_dd4934634f10572f) {
    var_54d5a8867e651f60 setscriptablepartstate("<dev string:x235>", "<dev string:x23a>");
    level.var_4f33051d6c2cdc3b[level.var_4f33051d6c2cdc3b.size] = var_54d5a8867e651f60;
  }
}

function private function_1ee77e872c62a468() {
  foreach(var_54d5a8867e651f60 in level.var_dd4934634f10572f) {
    if(var_54d5a8867e651f60.type == % "zm_loot_veh_barnacle_grown") {
      if(var_54d5a8867e651f60 getscriptablepartstate("<dev string:x235>") == "<dev string:x23a>") {
        function_2f3c6dcc58460653(var_54d5a8867e651f60);
      }
    }
  }
}

function private function_b29e0c7ce27bbcfd() {
  if(level utility::flag("<dev string:x242>")) {
    level utility::flag_clear("<dev string:x242>");
    return;
  }

  level utility::flag_set("<dev string:x242>");
}

function private function_f16a98a5cb7e9adb() {
  self notify(#"hash_719a00fbd89841eb");
  self endon(#"hash_719a00fbd89841eb");
  level endon(#"game_ended");

  while(true) {
    utility::flag_wait("<dev string:x242>");
    me = level.players[0];

    foreach(var_54d5a8867e651f60 in level.var_4f33051d6c2cdc3b) {
      if(var_54d5a8867e651f60.var_ede088213d44873b) {
        me thread function_4641de835d2d7cb(var_54d5a8867e651f60, "<dev string:x257>" + var_54d5a8867e651f60.zone, (1, 0, 0), 20);
        continue;
      }

      me thread function_4641de835d2d7cb(var_54d5a8867e651f60, "<dev string:x26b>" + var_54d5a8867e651f60.zone, (0, 0, 1), 20);
    }

    utility::flag_wait("<dev string:x242>");
    me notify(#"hash_3d3990b273e1f2e9");
    waitframe();
  }
}

function private function_fd60267f804e4163() {
  function_b2c54b98dc238f9(level.var_ef3b5df7e1d9edfb.size);
}

function private function_72850f44694944c() {
  function_6fed9da0baa0a24();
}

function private function_52a3048492249d3e(params) {
  player = level.players[0];
  loot_id = int(params[0]);
  var_9ae4a89795d931b2 = 100;
  player thread function_7a5a1a9984bc67bb(var_9ae4a89795d931b2, loot_id);
}

function private function_d8e4957d5dcebd42() {
  self notify(#"hash_e030126421b002d4");
  self endon(#"hash_e030126421b002d4");

  if(level utility::flag("<dev string:x275>")) {
    level utility::flag_clear("<dev string:x275>");
    level notify(#"hash_b8b0d06d58abe782");
    level notify(#"hash_37a7c03c9e345893");
    return;
  }

  level utility::flag_set("<dev string:x275>");
  function_2142218dc4047a24();
  function_3c4659e0caad7a46();
  line_height = 22;
  x = 460;
  var_9184cd01777d6b25 = 2;
  green = (0.2, 1, 0);
  red = (0.8, 0.2, 0);
  var_c6c02a6801e8f348 = (1, 1, 0.3);

  while(true) {
    var_5b35537680a30058 = 100;
    printtoscreen2d(x, var_5b35537680a30058, "<dev string:x292>", var_c6c02a6801e8f348, var_9184cd01777d6b25, 1);
    var_5b35537680a30058 += line_height;

    foreach(var_54d5a8867e651f60 in level.var_dd4934634f10572f) {
      if(var_54d5a8867e651f60.var_ede088213d44873b) {
        state = var_54d5a8867e651f60 getscriptablepartstate("<dev string:x235>");
        var_975e8571916b14f4 = state == "<dev string:x23a>";
        printtoscreen2d(x, var_5b35537680a30058, var_54d5a8867e651f60.zone + "<dev string:x297>" + state, var_975e8571916b14f4 ? green : red, var_9184cd01777d6b25, 1);
        var_5b35537680a30058 += line_height;
      }
    }

    var_5b35537680a30058 += 2 * line_height;
    printtoscreen2d(x, var_5b35537680a30058, "<dev string:x299>", var_c6c02a6801e8f348, var_9184cd01777d6b25, 1);
    var_5b35537680a30058 += line_height;

    foreach(var_54d5a8867e651f60 in level.var_4f33051d6c2cdc3b) {
      if(var_54d5a8867e651f60.var_ede088213d44873b) {
        string = "<dev string:x29f>" + var_54d5a8867e651f60.zone;
        printtoscreen2d(x, var_5b35537680a30058, string, green, var_9184cd01777d6b25, 1);
        var_5b35537680a30058 += line_height;
      }
    }

    waitframe();
  }
}

function private function_2142218dc4047a24() {
  var_442f27e37e9115a5 = [];
  r = 0.5;

  while(r <= 0.9) {
    g = 0.5;

    while(g <= 0.9) {
      var_442f27e37e9115a5[var_442f27e37e9115a5.size] = (r, g, 0.4);
      g += 0.2;
    }

    r += 0.2;
  }

  zone_index = 0;
  zones = [];

  foreach(var_54d5a8867e651f60 in level.var_dd4934634f10572f) {
    if(var_54d5a8867e651f60.var_ede088213d44873b) {
      if(!isDefined(zones[var_54d5a8867e651f60.zone])) {
        zones[var_54d5a8867e651f60.zone] = {};
        zones[var_54d5a8867e651f60.zone].var_f700b2c7f86356c9 = [];
        zones[var_54d5a8867e651f60.zone].color = var_442f27e37e9115a5[zone_index];
        zone_index++;
      }

      zones[var_54d5a8867e651f60.zone].var_f700b2c7f86356c9[zones[var_54d5a8867e651f60.zone].var_f700b2c7f86356c9.size] = var_54d5a8867e651f60;
    }
  }

  level thread function_61e760cbb6002b62(zones);
}

function private function_61e760cbb6002b62(zones) {
  self notify(#"hash_a780cfbc8d0dab14");
  self endon(#"hash_a780cfbc8d0dab14");
  level endon(#"game_ended", #"hash_b8b0d06d58abe782");

  while(true) {
    foreach(zone_name, var_1c6cdadde9310421 in zones) {
      mid = undefined;
      var_9256320fb1eb58cd = [];

      for(i = 0; i < var_1c6cdadde9310421.var_f700b2c7f86356c9.size; i++) {
        var_54d5a8867e651f60 = var_1c6cdadde9310421.var_f700b2c7f86356c9[i];
        sphere(var_54d5a8867e651f60.origin, 10, var_1c6cdadde9310421.color);
        print3d(var_54d5a8867e651f60.origin, zone_name, var_1c6cdadde9310421.color);

        if(i == 0 && var_1c6cdadde9310421.var_f700b2c7f86356c9.size > 1) {
          last = var_1c6cdadde9310421.var_f700b2c7f86356c9[var_1c6cdadde9310421.var_f700b2c7f86356c9.size - 1];
          line(last.origin, var_54d5a8867e651f60.origin, var_1c6cdadde9310421.color);
          var_9256320fb1eb58cd[var_1c6cdadde9310421.var_f700b2c7f86356c9.size - 1] = 0;
        } else if(i > 0 && var_9256320fb1eb58cd[i] != i - 1) {
          previous = var_1c6cdadde9310421.var_f700b2c7f86356c9[i - 1];
          line(previous.origin, var_54d5a8867e651f60.origin, var_1c6cdadde9310421.color);
          var_9256320fb1eb58cd[i - 1] = i;
        }

        if(!mid) {
          mid = var_54d5a8867e651f60.origin;
          continue;
        }

        mid += var_54d5a8867e651f60.origin;
      }

      if(var_1c6cdadde9310421.var_f700b2c7f86356c9.size > 0) {
        mid /= var_1c6cdadde9310421.var_f700b2c7f86356c9.size;
        print3d(mid, zone_name, var_1c6cdadde9310421.color, 1, 10, 1, 1);
      }
    }

    waitframe();
  }
}

function private function_3c4659e0caad7a46() {
  me = level.players[0];

  foreach(var_54d5a8867e651f60 in level.var_4f33051d6c2cdc3b) {
    if(var_54d5a8867e651f60.var_ede088213d44873b) {
      me thread function_4641de835d2d7cb(var_54d5a8867e651f60, "<dev string:x2a0>" + var_54d5a8867e651f60.zone, (0, 1, 0), 20, "<dev string:x2ab>");
    }
  }
}

function private function_4641de835d2d7cb(target, var_487c7510603edfd9, color, sphere_radius, var_70c924e39383a6dd) {
  if(!isDefined(var_487c7510603edfd9)) {
    var_487c7510603edfd9 = "<dev string:x29f>";
  }

  if(!isDefined(color)) {
    color = (1, 0, 0);
  }

  if(!isDefined(sphere_radius)) {
    sphere_radius = 10;
  }

  level endon(#"game_ended", #"hash_46463259080ca314");

  if(var_70c924e39383a6dd) {
    if(isarray(var_70c924e39383a6dd)) {
      foreach(var_b8ad7b6f5a4b42dc in var_70c924e39383a6dd) {
        level endon(var_b8ad7b6f5a4b42dc);
      }
    } else {
      level endon(var_70c924e39383a6dd);
    }
  }

  if(!target || !target.origin || !self || !self.origin) {
    return;
  }

  target endon(#"death_or_disconnect", #"hash_d7042e280707a8fa");
  self endon(#"death_or_disconnect", #"hash_3d3990b273e1f2e9");
  HOLDER = {};
  HOLDER childthread function_2123b431d9648500(self, target, color, sphere_radius, var_487c7510603edfd9);
  return HOLDER;
}

function private function_2123b431d9648500(from, to, color, sphere_radius, var_487c7510603edfd9) {
  self notify(#"hash_d0c8f43aa178b42d");
  self endon(#"hash_d0c8f43aa178b42d");
  HOLDER = self;
  HOLDER endon(#"hash_bfa179c2987a7594");

  if(!to || !to.origin || !from) {
    return;
  }

  to endon(#"death_or_disconnect");
  from endon(#"death_or_disconnect");

  while(true) {
    if(!to || !to.origin || !from || !from.origin) {
      return;
    }

    line(from.origin, to.origin, color);
    sphere(to.origin, sphere_radius, color);
    var_9cec051fed737595 = min(distance(to.origin, from.origin) / 6000, 1);
    scale = math::lerp(0.3, 10, var_9cec051fed737595);
    print3d(0.5 * (to.origin + from.origin), var_487c7510603edfd9 + "<dev string:x2c5>" + length(to.origin - from.origin) + "<dev string:x2c8>", color, 1, scale);
    waitframe();
  }
}

# /