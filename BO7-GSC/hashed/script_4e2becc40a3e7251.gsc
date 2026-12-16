/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e2becc40a3e7251.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using script_2304453c69e996e2;
#using script_24ca45b70d66c3c3;
#using script_30a611dc97bb45c;
#using script_3c8ea7f78632414c;
#using scripts\mp\loot\common_cache.gsc;
#using script_e9bca00ec07d3c6;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scriptable;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\events;
#using scripts\mp\mp_agent_damage;

#namespace namespace_a7a9f4ecc1918e3e;

function function_59b395d041b89cd3() {}

function function_e42b96423718d54d() {
  function_bf0e6638bb00cbae();
  function_7acfd63b41d757a9();
  function_1e9dd5eaa72463ce();
  level thread function_322eff68ce1f23e();
  level thread function_3b8c62b55fd36d55();
  utility::flag_set("scorpio_exterior_setup_complete");
}

function private function_bf0e6638bb00cbae() {
  level.var_bf8d1e3625de37c0 = utility::getStructArray("s_scorpio_exterior_spawn", "targetname");
  level.var_9209738322af425c = [];
  level.var_3a70453ca82b19d3 = [];
}

function private function_980bd3bb8e4074d4(spawn_point) {
  if(spawn_point.script_parameters) {
    var_e3401dca86b5c745 = getEnt(spawn_point.script_parameters, #targetname);

    if(var_e3401dca86b5c745) {
      self linkTo(var_e3401dca86b5c745);
    }

    return;
  }

  assertmsg("<dev string:x24>" + spawn_point.script_noteworthy + "<dev string:x67>" + spawn_point.origin);
}

function function_b64c323c1034ffb0() {
  foreach(item in level.var_9209738322af425c) {
    item notify(#"hash_73537c07898a047a");

    if(isent(item)) {
      item delete();
      continue;
    }

    item freescriptable();
  }

  foreach(turret in level.var_3a70453ca82b19d3) {
    turret notify(#"kill_turret");

    if(turret.var_8b9cc257eac24028) {
      turret.var_8b9cc257eac24028 delete();
    }

    vehicle_tracking::deregister_instance(turret);
    vehicle_occupancy::deregister_instance(turret);
    turret vehicle_tracking::delete_vehicle(turret);
  }

  utility::flag_set("scorpio_exterior_clean_up_complete");
}

function function_3f2c28196579d5d0() {
  scriptable::function_dc174fecebb79952(&function_7c415ed72d687241);

  foreach(item in level.var_9209738322af425c) {
    item notify(#"hash_73537c07898a047a");

    if(isent(item) && item.var_83ea2dc483fcf2e1) {
      item delete();
    }

    if(item.var_2eca07890fe97c4) {
      if(item getscriptablepartstate("model") == "destroyed") {
        item setscriptablepartstate("model", "disabled");
      }
    }
  }
}

function function_50d2d399689da874() {
  foreach(turret in level.var_3a70453ca82b19d3) {
    turret notify(#"kill_turret");
    vehicle_tracking::deregister_instance(turret);
    vehicle_occupancy::deregister_instance(turret);
  }
}

function function_be4986120ef269b5() {}

function function_b0ed025fd9f64b5e(var_e4ba10a1e917c26b = 1) {
  if(var_e4ba10a1e917c26b) {
    var_fcc2cefaa663a3f7 = ai_spawn_director::function_80502e55e6a8229a("ai_enc_vol_minions_right");

    if(isDefined(var_fcc2cefaa663a3f7)) {
      function_ef57f478f96b050c(var_fcc2cefaa663a3f7, 1);
      function_fbe9bb47edbe2d7c(var_fcc2cefaa663a3f7);
      ai_spawn_director::function_71b3c575c1426546(var_fcc2cefaa663a3f7, &function_23c54261ef7afc6a);
    }
  }
}

function function_64e281352de54639(var_e4ba10a1e917c26b = 1) {
  if(var_e4ba10a1e917c26b) {
    var_fcc2cefaa663a3f7 = ai_spawn_director::function_80502e55e6a8229a("ai_enc_vol_minions_right");

    if(isDefined(var_fcc2cefaa663a3f7)) {
      function_ef57f478f96b050c(var_fcc2cefaa663a3f7, 0);
      function_b57e44ce9d93be80(var_fcc2cefaa663a3f7);
    }
  }
}

function function_23c54261ef7afc6a(requestid, instance, agent, ai_data) {
  agent val::set("scorpio_minion", "dont_evolve", 1);
  agent.evolution = undefined;
}

function function_6d225301d3a11b0e() {}

function function_880d772e5f5913a(var_d9db159c2b82bfa4) {
  var_753e895b1925ae64 = utility::getStruct("s_start_heli_test", "targetname");
  level.players[0] setOrigin(var_753e895b1925ae64.origin, 1);
  level.players[0] setplayerangles(var_753e895b1925ae64.angles, 1);

  if(var_d9db159c2b82bfa4) {
    var_61fda374fe76a4e7 = ai_spawn_director::function_80502e55e6a8229a("ai_enc_vol_heli_reinforcements");

    if(isDefined(var_61fda374fe76a4e7)) {
      function_ef57f478f96b050c(var_61fda374fe76a4e7, 1);
      function_fbe9bb47edbe2d7c(var_61fda374fe76a4e7);
      ai_spawn_director::function_b28d0dc6aeb87f0b(var_61fda374fe76a4e7, &function_a6f6cfc5ad2c548e);
    }

    return;
  }

  level thread function_55769a5f5847c5d1();
}

function function_55769a5f5847c5d1() {
  var_92119275301f05cd = getvehiclenode("nd_veh_heli_reinforcements", #targetname);
  var_300037d32586873c = getscriptbundle("helicoptersettings:blima_helicopter_settings_wc_sat");
  heli = namespace_28acf6540b1bc740::function_49253856b6828e7e(var_92119275301f05cd, 0, 1, var_300037d32586873c);
  v_pos = (-8420, -4515, 0);
  heli thread function_13512290f48e46d2(v_pos, heli.origin);
}

function function_13512290f48e46d2(target_pos, var_82e2dfb358e930e9) {
  self.usedpositions = [0, 0, 0, 0, 0, 0, 0];
  passengers = ai_spawn_director::function_80502e55e6a8229a("ai_enc_vol_heli_passengers_reinforcements");
  function_c505198907e0d306(passengers, self, 1);

  if(isDefined(passengers)) {
    function_ef57f478f96b050c(passengers, 1);
    function_fbe9bb47edbe2d7c(passengers);
    function_64ac8c4e752f4dca(passengers, 0);
    self.directorrequestid = passengers;
    b_success = ai_spawn_director::function_3ce5298df1143d67("FinishedSpawningBucket", self.directorrequestid);

    if(b_success) {
      foreach(rider in self.riders) {
        self.ignorelist[self.ignorelist.size] = rider;
      }
    } else {
      iprintlnbold("<dev string:x69>");
    }
  }

  if(isvector(target_pos)) {
    target = utility::spawn_tag_origin(target_pos);
  } else {
    target = target_pos;
  }

  var_bbbdaae914ba702d = 0;
  namespace_28acf6540b1bc740::function_7fb408948b1225e0(target, undefined, 512, var_bbbdaae914ba702d);
  thread namespace_37f5741ccbccb7a::function_d3c71c9947aada0b(target);
  self waittill(#"unloaded");
  wait 3;
  target delete();
  var_33c6ec0c8950dc0 = utility::spawn_tag_origin(var_82e2dfb358e930e9);
  namespace_28acf6540b1bc740::function_7fb408948b1225e0(var_33c6ec0c8950dc0, undefined, 512, var_bbbdaae914ba702d);
  wait 3;
  var_33c6ec0c8950dc0 delete();
  namespace_37f5741ccbccb7a::function_f04f59d2046db4a1();
}

function function_a6f6cfc5ad2c548e(requestid, userdata, heli) {
  v_pos = (4480, -2752, 0);
  target = utility::spawn_tag_origin(v_pos);
  heli thread namespace_28acf6540b1bc740::function_7fb408948b1225e0(target, undefined, 256);
}

function function_7acc6c449e67163() {}

function function_d007508f5fd420e0() {
  charge_time = 10;
  cooldown = 5;
  var_cdfbcc753abffc6f = 80;

  foreach(point in level.var_bf8d1e3625de37c0) {
    if(point.script_noteworthy == "scorpio_pylon") {
      level thread function_12f9aaa3168d4b63(var_cdfbcc753abffc6f, point, charge_time, cooldown);
    }
  }
}

function function_12f9aaa3168d4b63(var_cdfbcc753abffc6f, var_401a0d709fa1779c, charge_time, cooldown, var_bd1d97fb80b8bfc1) {
  if(!isDefined(var_bd1d97fb80b8bfc1)) {
    var_6139eb0380e5cf88 = level.var_12293405e87c42f3;
    var_bd1d97fb80b8bfc1 = (0, 0, 0);
  }

  var_180f67b49f31a8ca = spawnscriptable(%"hash_36f5268156dbde7f", var_bd1d97fb80b8bfc1);
  scriptable::scriptable_addnotifycallback("pylon_charging", &function_4c7fa6fc7a737c31);
  scriptable::scriptable_addnotifycallback("pylon_damaged", &function_43638978ae07b115);
  scriptable::scriptable_addnotifycallback("pylon_discharged", &function_a2551e9ebfff939a);

  if(isDefined(var_401a0d709fa1779c) && isDefined(var_6139eb0380e5cf88)) {
    var_180f67b49f31a8ca thread function_531b436ab8887dea(var_6139eb0380e5cf88, var_401a0d709fa1779c, "pylon_destroyed");
  }

  var_180f67b49f31a8ca.var_cdfbcc753abffc6f = var_cdfbcc753abffc6f;
  var_180f67b49f31a8ca setscriptablepartstate(#"body", #"Discharged");
  var_180f67b49f31a8ca setscriptablepartstate(#"health", #"shootable");
}

function function_4c7fa6fc7a737c31(instance, note, param, var_64ffacba090c91be) {
  if(isDefined(instance)) {}
}

function function_43638978ae07b115(instance, note, param, var_64ffacba090c91be) {
  if(isDefined(instance)) {
    instance.var_cdfbcc753abffc6f--;

    if(!instance.dead && instance.var_cdfbcc753abffc6f <= 0) {
      instance.dead = 1;
      instance notify(#"pylon_destroyed");
      instance setscriptablepartstate(#"body", #"destroyed");
      waitframe();
      instance freescriptable();
    }
  }
}

function function_a2551e9ebfff939a(instance, note, param, var_64ffacba090c91be) {
  circle_radius = 256;
  var_c8cf90daee0f67a3 = 800;
  var_a545a66c9ef71eef = 50;
  z_offset = (0, 0, 110);

  if(isDefined(instance)) {
    thread function_d9a145e4a9356418(instance);
    players = getplayersinradius(instance.origin, circle_radius);

    foreach(player in players) {
      player knockback(player.origin - instance.origin, circle_radius * var_c8cf90daee0f67a3 / length(player.origin - instance.origin));
      player dodamage(var_a545a66c9ef71eef, instance.origin, undefined, instance);
    }
  }
}

function function_d9a145e4a9356418(instance) {
  var_c16e8946d253c0ce = spawnfx(level._effect["dust_kickup"], instance.origin);
  triggerfx(var_c16e8946d253c0ce);
  wait 5;
  var_c16e8946d253c0ce delete();
}

function function_531b436ab8887dea(var_6139eb0380e5cf88, var_401a0d709fa1779c, var_dfd0f194d683b1f8) {
  if(!isDefined(var_6139eb0380e5cf88)) {
    iprintln("<dev string:xa8>");

    return;
  }

  if(!isDefined(var_401a0d709fa1779c)) {
    iprintln("<dev string:xda>");

    return;
  }

  if(!isDefined(var_dfd0f194d683b1f8)) {
    var_dfd0f194d683b1f8 = "game_ended";
  }

  self endon(var_dfd0f194d683b1f8);

  while(true) {
    self.origin = var_401a0d709fa1779c.origin;
    self.angles = var_401a0d709fa1779c.angles;
    waitframe();
  }
}

function function_16c90bce8e09c8ef() {}

function private function_1e9dd5eaa72463ce() {
  foreach(spawnpoint in level.var_bf8d1e3625de37c0) {
    if(spawnpoint.script_noteworthy == "scorpio_loot") {
      function_4a3181381306f6e2(spawnpoint.origin, spawnpoint.angles, spawnpoint);
    }
  }
}

function function_4a3181381306f6e2(loot_origin, var_1d71d60919352611, spawnpoint) {
  var_e63a16379750c056 = spawnscriptable("sat_ob_loot_cache", loot_origin, var_1d71d60919352611);
  var_e63a16379750c056 setscriptablepartstate("body", "closed_usable");
  clip_brush = getEnt(spawnpoint.script_parameters, #targetname);

  if(clip_brush) {
    var_e63a16379750c056 scriptablesetparententity(clip_brush, var_e63a16379750c056.origin - clip_brush.origin, var_1d71d60919352611 ?? (0, 0, 0));
  }

  common_cache::function_a136b84fc5c0dfab(var_e63a16379750c056, hashcat(%"itemspawnlist:", "ob_sat_items_scorpio_exterior_cache"), 5, 1);
  level.var_9209738322af425c[level.var_9209738322af425c.size] = var_e63a16379750c056;
}

function function_8d8ac4cd6dd788b1() {}

function private function_2988555ee3a06466() {
  level thread function_c51d4aa9789ac471();

  foreach(var_a7e49f8991fb0848 in level.var_bf8d1e3625de37c0) {
    if(var_a7e49f8991fb0848.script_noteworthy == "scorpio_jump_pad") {
      var_a7e49f8991fb0848.var_d315f0fe90c1c4bf = 0;
      var_a7e49f8991fb0848 thread function_c414bc98ae2181d9();
      var_8a212e0e7bd1570a = spawn("script_model", var_a7e49f8991fb0848.origin);
      var_8a212e0e7bd1570a setModel("sat_zm_ztron_props_spring_platform");
      var_8a212e0e7bd1570a.angles = var_a7e49f8991fb0848.angles;
      var_a7e49f8991fb0848.var_9bd5a841113ddac8 = var_8a212e0e7bd1570a;
      var_8a212e0e7bd1570a function_980bd3bb8e4074d4(var_a7e49f8991fb0848);
      level.var_9209738322af425c[level.var_9209738322af425c.size] = var_8a212e0e7bd1570a;
    }
  }
}

function private function_c414bc98ae2181d9() {
  level endon(#"game_ended");
  level.var_12293405e87c42f3 endon(#"scorpio_reached_end");
  utility::flag_wait("scorpio_setup_complete");
  thread function_803935eb5c0a254b();
  var_20409a9b6c36803 = getdvarfloat(@ "hash_c3a620836ac4d015", 1700);
  var_4b19aed85961dede = getdvarfloat(@ "hash_f7fdc050ac4e2c55", 500);
  var_63d2c0b77d486304 = self.angles;

  while(true) {
    if(self.radius) {
      var_4ec328e85d3f730d = getplayersinradius(self.origin, self.radius);
    } else {
      var_4ec328e85d3f730d = getplayersinradius(self.origin, 64);
    }

    if(self.target == "jump_pad_1_ri") {
      var_20409a9b6c36803 = getdvarfloat(@ "hash_da5c2b121d892435", 0);
      var_4b19aed85961dede = getdvarfloat(@ "hash_dbf8ebc0e2bb51f5", 0);
      var_765f73788f2f06a4 = getdvarvector(@ "hash_3919853dc75fb59e", (0, 0, 0));
      var_63d2c0b77d486304 = self.angles + var_765f73788f2f06a4;
    }

    if(self.target == "jump_pad_2_ri") {
      var_20409a9b6c36803 = getdvarfloat(@ "hash_c0dca61b513b267e", 0);
      var_4b19aed85961dede = getdvarfloat(@ "hash_4d2c4b2e8acc02d0", 0);
      var_765f73788f2f06a4 = getdvarvector(@ "hash_cde9e6a744096a0f", (0, 0, 0));
      var_63d2c0b77d486304 = self.angles + var_765f73788f2f06a4;
    }

    if(self.target == "jump_pad_1_le") {
      var_20409a9b6c36803 = getdvarfloat(@ "hash_5582d04dbb6eb92a", 0);
      var_4b19aed85961dede = getdvarfloat(@ "hash_e494f5253709544c", 0);
      var_765f73788f2f06a4 = getdvarvector(@ "hash_97bf1fc03af989c3", (0, 0, 0));
      var_63d2c0b77d486304 = self.angles + var_765f73788f2f06a4;
    }

    if(self.target == "jump_pad_2_le") {
      var_20409a9b6c36803 = getdvarfloat(@ "hash_2c216d149f792fbb", 0);
      var_4b19aed85961dede = getdvarfloat(@ "hash_df28f9729fb5c1cb", 0);
      var_765f73788f2f06a4 = getdvarvector(@ "hash_dea98a6ededf9c18", (0, 0, 0));
      var_63d2c0b77d486304 = self.angles + var_765f73788f2f06a4;
    }

    if(getdvarint(@ "hash_9204606aec37e6a2", 0)) {
      thread function_930bb54a1718bfee(self, var_63d2c0b77d486304, var_20409a9b6c36803, var_4b19aed85961dede, var_765f73788f2f06a4);
    }

    if(isDefined(var_4ec328e85d3f730d) && self.var_d315f0fe90c1c4bf) {
      var_4ec328e85d3f730d function_fa66211e2d683dee(self.origin, var_63d2c0b77d486304, var_20409a9b6c36803, var_4b19aed85961dede);
    }

    waitframe();
  }
}

function private function_c51d4aa9789ac471() {
  level endon(#"game_ended");
  level.var_12293405e87c42f3 endon(#"scorpio_reached_end");
  utility::flag_wait("scorpio_setup_complete");

  while(true) {
    msg = level.var_12293405e87c42f3 utility::waittill_any_return("scorpio_stomp_a", "scorpio_stomp_b", "scorpio_laser_a", "scorpio_laser_b");

    if(msg == "scorpio_stomp_a") {
      setDvar(@ "hash_da5c2b121d892435", 1650);
      setDvar(@ "hash_dbf8ebc0e2bb51f5", 430);
      setDvar(@ "hash_3919853dc75fb59e", (0, 26, 0));
      setDvar(@ "hash_c0dca61b513b267e", 1550);
      setDvar(@ "hash_4d2c4b2e8acc02d0", 400);
      setDvar(@ "hash_cde9e6a744096a0f", (0, -29, 0));
      setDvar(@ "hash_5582d04dbb6eb92a", 840);
      setDvar(@ "hash_e494f5253709544c", 780);
      setDvar(@ "hash_97bf1fc03af989c3", (0, -50, 0));
      setDvar(@ "hash_2c216d149f792fbb", 1040);
      setDvar(@ "hash_df28f9729fb5c1cb", 600);
      setDvar(@ "hash_dea98a6ededf9c18", (0, -50, 0));
      continue;
    }

    if(msg == "scorpio_stomp_b") {
      setDvar(@ "hash_da5c2b121d892435", 1650);
      setDvar(@ "hash_dbf8ebc0e2bb51f5", 430);
      setDvar(@ "hash_3919853dc75fb59e", (0, 30, 0));
      setDvar(@ "hash_c0dca61b513b267e", 1600);
      setDvar(@ "hash_4d2c4b2e8acc02d0", 390);
      setDvar(@ "hash_cde9e6a744096a0f", (0, -29, 0));
      setDvar(@ "hash_5582d04dbb6eb92a", 620);
      setDvar(@ "hash_e494f5253709544c", 840);
      setDvar(@ "hash_97bf1fc03af989c3", (0, -52, 0));
      setDvar(@ "hash_2c216d149f792fbb", 910);
      setDvar(@ "hash_df28f9729fb5c1cb", 560);
      setDvar(@ "hash_dea98a6ededf9c18", (0, -50, 0));
      continue;
    }

    if(msg == "scorpio_laser_a") {
      setDvar(@ "hash_da5c2b121d892435", 1480);
      setDvar(@ "hash_dbf8ebc0e2bb51f5", 670);
      setDvar(@ "hash_3919853dc75fb59e", (0, 38, 0));
      setDvar(@ "hash_c0dca61b513b267e", 1650);
      setDvar(@ "hash_4d2c4b2e8acc02d0", 530);
      setDvar(@ "hash_cde9e6a744096a0f", (0, 18, 0));
      setDvar(@ "hash_5582d04dbb6eb92a", 1100);
      setDvar(@ "hash_e494f5253709544c", 900);
      setDvar(@ "hash_97bf1fc03af989c3", (0, 12, 0));
      setDvar(@ "hash_2c216d149f792fbb", 1240);
      setDvar(@ "hash_df28f9729fb5c1cb", 550);
      setDvar(@ "hash_dea98a6ededf9c18", (0, 45, 0));
      continue;
    }

    if(msg == "scorpio_laser_b") {
      setDvar(@ "hash_da5c2b121d892435", 1440);
      setDvar(@ "hash_dbf8ebc0e2bb51f5", 670);
      setDvar(@ "hash_3919853dc75fb59e", (0, 40, 0));
      setDvar(@ "hash_c0dca61b513b267e", 1650);
      setDvar(@ "hash_4d2c4b2e8acc02d0", 530);
      setDvar(@ "hash_cde9e6a744096a0f", (0, 18, 0));
      setDvar(@ "hash_5582d04dbb6eb92a", 1000);
      setDvar(@ "hash_e494f5253709544c", 900);
      setDvar(@ "hash_97bf1fc03af989c3", (0, 12, 0));
      setDvar(@ "hash_2c216d149f792fbb", 1240);
      setDvar(@ "hash_df28f9729fb5c1cb", 550);
      setDvar(@ "hash_dea98a6ededf9c18", (0, 45, 0));
    }
  }
}

function private function_803935eb5c0a254b() {
  level endon(#"game_ended");
  level.var_12293405e87c42f3 endon(#"scorpio_reached_end");

  while(true) {
    waitframe();
    playFXOnTag(level._effect["scorpio_pad_disabled"], self, "tag_origin");
    msg = level.var_12293405e87c42f3 utility::waittill_any("scorpio_stomp_loop", "scorpio_attack_beam");

    if(msg == "scorpio_stomp_loop") {
      wait 3.7;
    } else if(msg == "scorpio_attack_beam") {
      wait 1.8;
    }

    stopFXOnTag(level._effect["scorpio_pad_disabled"], self, "tag_origin");
    waitframe();
    playFXOnTag(level._effect["scorpio_pad_enabled"], self, "tag_origin");
    self.var_d315f0fe90c1c4bf = 1;
    level.var_12293405e87c42f3 utility::waittill_any("scorpio_beam_start", "scorpio_stomp");
    stopFXOnTag(level._effect["scorpio_pad_enabled"], self, "tag_origin");
    self.var_d315f0fe90c1c4bf = 0;
  }
}

function private function_fa66211e2d683dee(var_f49cc22da835d26c, var_63d2c0b77d486304, var_20409a9b6c36803, var_4b19aed85961dede) {
  foreach(entity in self) {
    if(isPlayer(entity) && !events::function_853f2fa3d548d7ec(entity)) {
      up = anglestoup(entity.angles);
      forward = anglesToForward(var_63d2c0b77d486304);
      entity setOrigin(var_f49cc22da835d26c + (0, 0, 20));
      entity setvelocity(forward * var_4b19aed85961dede + up * var_20409a9b6c36803);

      if(getdvarint(@ "hash_9204606aec37e6a2", 0)) {
        entity thread function_b079cea001492f2d();
      }
    }
  }
}

function private function_b079cea001492f2d() {
  self endon(#"death");
  self endon(#"game_ended");
  level.var_12293405e87c42f3 endon(#"scorpio_reached_end");
  timer = 120;

  while(timer > 0) {
    vel = self getvelocity();

    if(isDefined(vel)) {
      speed = length(vel);

      if(speed != 0) {
        velnorm = vel / speed;
        speed = clamp(speed, 0, 350);
        lineratio = speed / 350;
        thread debug::drawline(self.origin, self.origin + velnorm * lineratio * 25, 60, (0.91, 0.118, 0.961));
      }
    }

    waitframe();

    if(self isonground()) {
      thread debug::drawsphere(self.origin, 60, 60, (1, 1, 0));
      break;
    }

    foreach(ent in level.var_fbf7cc0b4bd1550e) {
      if(self istouching(ent)) {
        thread debug::drawsphere(self.origin, 60, 60, (1, 0, 0));
      }
    }

    timer--;

    if(timer == 0) {
      thread debug::drawsphere(self.origin, 60, 60, (0, 1, 1));
    }
  }
}

function function_930bb54a1718bfee(var_9bd5a841113ddac8, var_63d2c0b77d486304, var_20409a9b6c36803, var_4b19aed85961dede, var_765f73788f2f06a4) {
  self notify(#"hash_adc36333755afd9d");
  self endon(#"hash_adc36333755afd9d");

  if(var_9bd5a841113ddac8.var_d315f0fe90c1c4bf) {
    thread utility::draw_circle(var_9bd5a841113ddac8.origin, var_9bd5a841113ddac8.radius, (0, 1, 0), 1, 0, 1);
  } else {
    thread utility::draw_circle(var_9bd5a841113ddac8.origin, var_9bd5a841113ddac8.radius, (1, 0, 0), 1, 0, 1);
    return;
  }

  up = (0, 0, 1);
  forward = anglesToForward(var_63d2c0b77d486304);
  var_d8a1028bfb515319 = var_9bd5a841113ddac8.origin + (0, 0, 20);
  var_9a26f240e04f33a2 = forward * var_4b19aed85961dede + up * var_20409a9b6c36803;
  var_bf0c931e9e8487c6 = var_d8a1028bfb515319 + var_9a26f240e04f33a2;
  thread debug::drawline(var_d8a1028bfb515319, var_bf0c931e9e8487c6, 0.05, (1, 1, 0));
  thread debug::drawline(var_d8a1028bfb515319, var_d8a1028bfb515319 + up * 20, 0.05, (0, 0, 1));
  thread debug::drawline(var_d8a1028bfb515319, var_d8a1028bfb515319 + forward * 20, 0.05, (1, 0, 0));
  thread function_f5347b60eecd0e8f(var_9bd5a841113ddac8, forward, var_20409a9b6c36803, var_4b19aed85961dede, var_765f73788f2f06a4);
}

function private function_f5347b60eecd0e8f(var_9bd5a841113ddac8, var_63d2c0b77d486304, var_20409a9b6c36803, var_4b19aed85961dede, var_765f73788f2f06a4) {
  print3d(var_9bd5a841113ddac8.origin, var_9bd5a841113ddac8.target, undefined, 1, 1, 1, 1);
  print3d(var_9bd5a841113ddac8.origin + (10, 0, 40), "<dev string:x10d>" + var_20409a9b6c36803, undefined, 0.5, 0.4, 1, 1);
  print3d(var_9bd5a841113ddac8.origin + (10, 0, 30), "<dev string:x118>" + var_4b19aed85961dede, undefined, 0.5, 0.4, 1, 1);
  print3d(var_9bd5a841113ddac8.origin + (10, 0, 20), "<dev string:x122>" + var_765f73788f2f06a4, undefined, 0.5, 0.4, 1, 1);
}

function function_929763ff9d3392eb() {}

function private function_322eff68ce1f23e() {
  var_dfd261369588c018 = getEntArray("scorpio_foot_portal_entrance", #targetname);
  scriptable::scriptable_addnotifycallback("scorpio_foot_door_destroyed", &scorpio_foot_door_destroyed);
  scriptable::scriptable_adddamagedcallback(&function_7c415ed72d687241);

  foreach(ent in var_dfd261369588c018) {
    clip_brush = getEnt(ent.target, #targetname);
    ent enablelinkTo();
    ent linkTo(clip_brush);
    var_ba258b042580bc9f = spawnscriptable(%"sat_ob_scorpio_exterior_foot_door", ent.origin);
    var_ba258b042580bc9f.door = ent;
    var_ba258b042580bc9f.clip = clip_brush;
    var_ba258b042580bc9f.var_ab8007f32d8a3abe = getdvarint(@ "hash_40a2a11b4e66151a", 10000);
    clip_brush.entrance_trigger = ent;
    ent.var_83ea2dc483fcf2e1 = 1;
    var_ba258b042580bc9f.var_2eca07890fe97c4 = 1;
    level thread function_f0f15bb3426aad8d(var_ba258b042580bc9f);
    level.var_9209738322af425c[level.var_9209738322af425c.size] = ent;
    level.var_9209738322af425c[level.var_9209738322af425c.size] = var_ba258b042580bc9f;
    level.var_2269853965fd4bfd[level.var_2269853965fd4bfd.size] = ent;
    level.var_2269853965fd4bfd[level.var_2269853965fd4bfd.size] = clip_brush;
  }
}

function private function_f0f15bb3426aad8d(var_ba258b042580bc9f) {
  utility::flag_wait("scorpio_setup_complete");

  if(var_ba258b042580bc9f.door.target == "j_ankle_ri") {
    var_ba258b042580bc9f scriptablesetparententity(level.var_fbf7cc0b4bd1550e[17], (-5, -90, -160), (0, 0, 0));
    return;
  }

  if(var_ba258b042580bc9f.door.target == "j_ankle_le") {
    var_ba258b042580bc9f scriptablesetparententity(level.var_fbf7cc0b4bd1550e[18], (-5, -90, -160), (0, 0, 0));
  }
}

function private function_7c415ed72d687241(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!isDefined(instance) || instance.type != "sat_ob_scorpio_exterior_foot_door") {
    return;
  }

  if(instance.var_ab8007f32d8a3abe == 0) {
    return;
  }

  if(isPlayer(eattacker)) {
    instance.var_ab8007f32d8a3abe = max(instance.var_ab8007f32d8a3abe - idamage, 0);
    level mp_agent_damage::function_eb8ba16055d6da7c(eattacker, instance, eattacker.point, undefined, undefined, idamage, vpoint);
    eattacker damagefeedback::updatehitmarker("standard", instance.var_ab8007f32d8a3abe == 0, 1, 1);
    eattacker utility::callsharedfunc(#"hud", #"hash_84d4f784de00c6af", 0, self);
  }

  if(instance.var_ab8007f32d8a3abe == 0) {
    instance setscriptablepartstate("health", "inactive");
  }
}

function private scorpio_foot_door_destroyed(scriptable, notif, params, var_64ffacba090c91be) {
  trigger::makeenterexittrigger(scriptable.door, &function_2c9da2856380dfe8);
  scriptable.door.var_9c54733e3ae2758e = 1;
  scriptable scriptableclearparententity();
  scriptable scriptablesetparententity(scriptable.clip, (-6, 85, -208), (0, 0, 180));
}

function private function_2c9da2856380dfe8(ent, trigger) {
  level.var_12293405e87c42f3 endon(#"scorpio_reached_end");

  if(isPlayer(ent)) {
    scorpio_interior::function_f9500965257e57b(ent);
    scorpio_interior::teleport_player(ent, "entrance", level.var_12293405e87c42f3.var_4b28b33885579127);
  }
}

function function_f67515301fc949b() {}

function private function_3b8c62b55fd36d55() {
  utility::flag_wait("scorpio_setup_complete");
  entrance_origin = level.var_12293405e87c42f3 gettagorigin("tag_portal");
  var_73463c2f400dd892 = spawn("script_model", entrance_origin);
  var_73463c2f400dd892 setModel("c_sat_scorpio_portal");
  var_73463c2f400dd892 linkTo(level.var_fbf7cc0b4bd1550e[4], "tag_origin", (0, 554, -498), (0, 0, -90));
  var_73463c2f400dd892.var_83ea2dc483fcf2e1 = 1;
  var_73463c2f400dd892 playLoopSound("evt_scorpio_back_door_portal_lp");
  level.var_9209738322af425c[level.var_9209738322af425c.size] = var_73463c2f400dd892;
}

function function_ae8c3bba5d9df2d3() {}

function private function_7acfd63b41d757a9() {
  foreach(var_44bb5e2d2f5251d7 in level.var_bf8d1e3625de37c0) {
    if(var_44bb5e2d2f5251d7.script_noteworthy == "scorpio_turret") {
      turret = function_ceb255828490e916(var_44bb5e2d2f5251d7);

      if(isDefined(turret)) {
        turret function_980bd3bb8e4074d4(var_44bb5e2d2f5251d7);
        turret function_980bd3bb8e4074d4(var_44bb5e2d2f5251d7);
        turret.var_8b9cc257eac24028 function_980bd3bb8e4074d4(var_44bb5e2d2f5251d7);
        level.var_3a70453ca82b19d3[level.var_3a70453ca82b19d3.size] = turret;
      }
    }
  }
}

function function_ceb255828490e916(struct) {
  spawndata = {
    #angles: struct.angles ?? (0, 0, 0), #targetname: "veh_sat_scorpio_turret_ob", #vehicletype: "veh_scorpio_turret_ob", #origin: struct.origin + (0, 0, 35)
  };
  faildata = spawnStruct();
  turret = vehicle_tracking::spawn_vehicle(spawndata, faildata);
  vehicle_tracking::register_instance(turret);
  vehicle_occupancy::register_instance(turret);
  var_8b9cc257eac24028 = spawn("script_model", struct.origin);
  var_8b9cc257eac24028 setModel("j_turret_geo_base_high");
  var_8b9cc257eac24028.angles = struct.angles ?? (0, 0, 0);
  turret.var_8b9cc257eac24028 = var_8b9cc257eac24028;
  turret setturretscriptcontrolled(1, 0);
  turret turret::function_9b1f535339c80a4();
  turret.maxhealth = turret.health;
  turret thread damage::monitordamage(turret.maxhealth, "hitequip", &function_6ed8a3a945c75018, &function_bb405e8ffa6b44d4, 1);
  turret thread function_c16bfec9247f2e80();
  return turret;
}

function private function_6ed8a3a945c75018(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  idflags = data.idflags;
  explosivedamage = 0;

  if(type == "MOD_EXPLOSIVE" || type == "MOD_PROJECTILE" || type == "MOD_PROJECTILE_SPLASH" || type == "MOD_GRENADE_SPLASH") {
    explosivedamage = 1;
  }

  if(isDefined(attacker)) {
    guy = attacker.owner ?? attacker;

    if(isPlayer(guy)) {
      eventinfo = {
        #var_ef32324b503188b8: 1, #isdestroyedkillstreak: 1
      };
      guy thread points::doscoreevent(#"kill_ss_sentry_gun", objweapon, undefined, undefined, self, undefined, undefined, undefined, undefined, 0, eventinfo);
    }
  }

  self.var_24954f14e27b448d = 0;
  self.stopfiring = 1;
  self laseroff();
  self notify(#"kill_turret", explosivedamage, 1);
}

function private function_d4793041860abd74() {
  self endon(#"death");
  self endon(#"kill_turret");
  level.var_12293405e87c42f3 endon(#"scorpio_reached_end");

  while(true) {
    currenthealth = self.maxhealth - self.damagetaken;

    if(currenthealth < 0) {
      currenthealth = 0;
    }

    self.var_cce7c67ea2da8902 = currenthealth;
    waitframe();
  }
}

function private function_bb405e8ffa6b44d4(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  idflags = data.idflags;

  if(self.var_b712c270b3e6cfd4 && isDefined(attacker.team) && self.team == attacker.team) {
    return 0;
  }

  return damage;
}

function private function_c16bfec9247f2e80() {
  self waittill(#"kill_turret", skipshutdown, wasdestroyed);

  if(!isDefined(self)) {
    return;
  }

  turret::function_9a0fa09f3acbc0cd();
  self setturretscriptcontrolled(0, 0);
  self setModel("j_turret_dest_geo_high_a");
  self setCanDamage(0);
  self setscriptablepartstate("explode", "violent");
  self playSound("mp_equip_destroyed");

  if(isDefined(self.minimapid)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
    }

    self.minimapid = undefined;
  }

  wait 0.2;
  vehicle_tracking::deregister_instance(self);
  vehicle_occupancy::deregister_instance(self);
}