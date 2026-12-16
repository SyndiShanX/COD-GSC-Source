/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2304453c69e996e2.gsc
**********************************************/

#using script_20a226c24f1585bf;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_695729716dc6f653;
#using script_7b1e082b2533e255;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_spawn;
#using scripts\common\vehicle_tracking;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\vehicles\damage;

#namespace namespace_28acf6540b1bc740;

function function_49253856b6828e7e(spawn_ref, is_landed, preventrespawn, var_300037d32586873c, var_382a357bc5e77ba4) {
  heli = undefined;

  if(!isDefined(is_landed)) {
    is_landed = 0;
  }

  if(!isDefined(preventrespawn)) {
    preventrespawn = 1;
  }

  if(!isDefined(var_300037d32586873c)) {
    var_300037d32586873c = getscriptbundle("helicoptersettings:default_helicopter_settings");
  }

  if(!isDefined(var_300037d32586873c)) {
    assertmsg("<dev string:x24>");
    return;
  }

  spawndata = spawnStruct();
  spawndata.origin = spawn_ref.origin + (0, 0, 128);
  spawndata.angles = (0, 0, 0);

  if(isDefined(spawn_ref.angles)) {
    spawndata.angles = (0, spawn_ref.angles[1], 0);
  }

  spawndata.team = "team_hundred_ninety";
  heli_ref = var_300037d32586873c.helicopterref;

  switch (heli_ref) {
    case #"hash_174ce9a6344b18a4":
      spawndata.model = "veh9_mil_air_heli_hind_vehphys_mp";
      break;
    case #"hash_66c8846b85d8c948":
      spawndata.model = "veh9_mil_air_heli_palfa_vehphys_mp";
      break;
    case #"hash_64b0f978ac4433ac":
      spawndata.model = "veh9_mil_air_heli_blima_mp";
      spawndata.initai = 1;
      break;
    default:
      if(!isDefined(spawndata.model)) {
        spawndata.model = "veh9_mil_air_heli_hind_vehphys_mp";
      }

      break;
  }

  if(isDefined(var_300037d32586873c.initai)) {
    spawndata.initai = var_300037d32586873c.initai;
  }

  heli = vehicle::spawn(heli_ref, spawndata);
  heli vehicle_spawn::prevent_respawn();

  if(isDefined(var_382a357bc5e77ba4)) {
    heli.var_f44976ce3d7a444b = var_382a357bc5e77ba4;
  } else {
    heli.var_f44976ce3d7a444b = &function_f871d7fe4f7b127c;
  }

  assert(isDefined(heli), "<dev string:x90>");

  if(getdvarint(@ "hash_1a8fc884f08fce8", 0) == 1) {
    heli function_23e279078bfd5c73();
    heli function_e8321f15d6f4b439();
    heli function_8ae160a4fd9dd21b();
    heli function_97b656b4a02e1db1();
    heli function_c9b82577c4e44bdc();
    heli function_5fcf52a0670a7f2b();
  } else {
    heli function_8dde15bdb73a4af3(var_300037d32586873c);
  }

  heli.is_landed = is_landed;
  heli function_2a29c9a4cf300465(heli_ref);
  heli function_b3828638860fe5f0();

  if(heli.hasmissiles) {
    heli.missileweapon = makeweapon(heli.var_a0861aec2e22596f);
  }

  if(heli.hasturret) {
    heli namespace_29dc0e7dd0232a5f::function_c096301eee95e66a(var_300037d32586873c.turretsettings, "team_hundred_ninety", ["allies", "team_two_hundred"], heli.var_f44976ce3d7a444b, 1);
  }

  heli vehicle_damage::set_vehicle_hit_damage_data("veh_jup_hind", 20);
  heli.flaresreservecount = 1;
  heli.flareslive = [];

  if(utility::issharedfuncdefined(#"flares", #"hash_c8c23ade5da7f4bb")) {
    heli thread[[utility::getsharedfunc(#"flares", #"hash_c8c23ade5da7f4bb")]](&function_92aad60fee6bc23a);
  }

  return heli;
}

function function_6e45a2d6c3928441(spawn_ref, heli_ref, is_landed, preventrespawn) {
  heli = undefined;

  if(!isDefined(is_landed)) {
    is_landed = 0;
  }

  if(!isDefined(preventrespawn)) {
    preventrespawn = 1;
  }

  spawndata = spawnStruct();
  spawndata.origin = spawn_ref.origin;
  spawndata.angles = (0, 0, 0);

  if(isDefined(spawn_ref.angles)) {
    spawndata.angles = (0, spawn_ref.angles[1], 0);
  }

  if(!is_landed) {
    spawndata vehicle_spawn::set_flag(10);
  }

  spawndata.team = "team_hundred_ninety";
  heli = vehicle::spawn(heli_ref, spawndata);
  assert(isDefined(heli), "<dev string:x90>");

  if(preventrespawn) {
    heli vehicle_spawn::prevent_respawn();
  }

  heli.is_landed = is_landed;
  heli function_2a29c9a4cf300465(heli_ref);
  heli function_b3828638860fe5f0();
  return heli;
}

function function_b3828638860fe5f0() {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"entitydeleted");

  childthread function_a6252a223adbba4e();
}

function private function_2a29c9a4cf300465(heli_ref) {
  self.usedpositions = [];

  if(!isDefined(self.speed)) {
    self.speed = 40;
  }

  self.originalspeed = self.speed;
  self.accel = 50;
  self.lifetime = 9999;
  self.team = "team_hundred_ninety";

  if(!isDefined(self.var_cba0a291b124c7cb)) {
    self.var_cba0a291b124c7cb = 256;
  }

  self.heightoffset = (0, 0, self.var_cba0a291b124c7cb);
  self.var_24954f14e27b448d = 1;
  self.attackers = [];

  if(!isDefined(self.pathgoaldistance)) {
    self.pathgoaldistance = 256;
  }

  if(!isDefined(self.var_25ced6dafb5b15f0)) {
    self.var_25ced6dafb5b15f0 = 3;
  }

  if(!isDefined(self.takeoffspeed)) {
    self.takeoffspeed = 10;
  }

  if(!isDefined(self.takeoffaccel)) {
    self.takeoffaccel = 5;
  }

  if(!isDefined(self.var_5de21a10a873b53b)) {
    self.var_5de21a10a873b53b = 50;
  }

  if(!isDefined(self.var_5f9f663db6f0dea8)) {
    self.var_5f9f663db6f0dea8 = 5;
  }

  if(!isDefined(self.var_9f60eaf7ca90150b)) {
    self.var_9f60eaf7ca90150b = 2.5;
  }

  if(!isDefined(self.var_b31db762dfa1733a)) {
    self.var_b31db762dfa1733a = 65536;
  }

  self setmaxpitchroll(30, 30);
  self vehicle_setspeed(self.speed, self.accel);

  if(self.is_landed) {
    self sethoverparams(0, 0, 0);
  } else {
    self sethoverparams(self.var_5de21a10a873b53b, self.var_5f9f663db6f0dea8, self.var_9f60eaf7ca90150b);
  }

  self setturningability(self.var_25ced6dafb5b15f0);
  self setyawspeed(100, 25, 25, 0.1);
  self setCanDamage(1);
  self setneargoalnotifydist(self.pathgoaldistance);
  self setvehicleteam(self.team);
  self.ignorelist = [self];
  self.crashoffset = self.var_cba0a291b124c7cb - 250;
  self.var_19a36b17776e8e85 = 1;
  self.damagestate = 3;
  sentientpoolmanager::registersentient("Level_Vehicle", self.team);
  thread function_77ff3b53958403a5();
  damage::set_death_callback(vehicle::get_ref(), &function_9afa310cd0ae16ec);

  if(self.var_929589dd4e96703) {
    self.var_d62ad5bfd64ba592 = "tag_origin";
    damage::set_post_mod_damage_callback(vehicle::get_ref(), &function_17e7940b8f6a5ce8);
  }
}

function function_ab8015f87929167(var_300037d32586873c) {
  foreach(turret in self.turrets) {
    turret namespace_29dc0e7dd0232a5f::function_23e279078bfd5c73(var_300037d32586873c);
  }
}

function function_ee3f66cb01878073(var_804bd022dd245b4a) {
  if(!isDefined(self.deathcallbacks)) {
    self.deathcallbacks = [];
  }

  self.deathcallbacks[self.deathcallbacks.size] = var_804bd022dd245b4a;
}

function function_8b3a316055cf0794() {}

function function_f871d7fe4f7b127c(vehicle) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"entitydeleted");
  self endon(#"hash_e470ff479bc5c465");
  canseetarget = 0;
  contentsoverride = trace::create_contents(0, 1, 0, 1, 0, 1, 0, 1, 1);
  var_847f780b10d918e5 = [self];
  childthread function_7f192460dc2d58a8();
  targets = vehicle function_ce5b48c134b440cc(["team_two_hundred", "allies"]);

  foreach(target_ent in targets) {
    if(!isDefined(target_ent)) {
      waitframe();
      continue;
    }

    if(isPlayer(target_ent) && isalive(target_ent)) {
      if(function_d5089a332907e199(target_ent)) {
        return target_ent;
      }

      continue;
    }

    if(isalive(target_ent) && function_fb0e721df8b42022(target_ent)) {
      return target_ent;
    }

    waitframe();
  }
}

function function_a2bb5fac9279568c() {
  var_69ba50cc7f26c085 = 0;
  var_d40694d0f53c3c40 = undefined;

  foreach(ent_num, damage in self.attackers) {
    if(damage > var_69ba50cc7f26c085) {
      var_69ba50cc7f26c085 = damage;
      var_d40694d0f53c3c40 = getentbynum(ent_num);
    }
  }

  return var_d40694d0f53c3c40;
}

function function_d5089a332907e199(player, var_1f9796c825620045) {
  if(player::isinlaststand(player) || player.ignoreme || player.notarget) {
    return 0;
  }

  if(!var_1f9796c825620045 && function_4de57a6807875242(self, player) < self.var_359a527374fa8064) {
    return 0;
  }

  contentsoverride = trace::create_contents(0, 1, 0, 1, 0, 0, 0, 1, 1);
  var_847f780b10d918e5 = [self];

  if(isDefined(player.vehicle)) {
    var_847f780b10d918e5[var_847f780b10d918e5.size] = player.vehicle;
    linkedmodels = player.vehicle getlinkedchildren();

    if(linkedmodels.size > 0) {
      var_847f780b10d918e5 = arraycombine(var_847f780b10d918e5, linkedmodels);
    }
  }

  if(player tagexists("j_head")) {
    return trace::ray_trace_passed(self gettagorigin("tag_origin"), player gettagorigin("j_head"), var_847f780b10d918e5, contentsoverride);
  }

  return 0;
}

function function_fb0e721df8b42022(ai) {
  if(function_4de57a6807875242(self, ai) < self.var_359a527374fa8064) {
    return 0;
  }

  contentsoverride = trace::create_contents(0, 1, 0, 1, 0, 1, 0, 1, 1);
  var_847f780b10d918e5 = [self];

  if(isDefined(ai.vehicle) && isDefined(ai.vehicle_position)) {
    var_847f780b10d918e5[var_847f780b10d918e5.size] = ai.vehicle;
    linkedmodels = ai.vehicle getlinkedchildren();

    if(linkedmodels.size > 0) {
      var_847f780b10d918e5 = arraycombine(var_847f780b10d918e5, linkedmodels);
    }
  }

  return trace::ray_trace_passed(self gettagorigin("tag_origin"), ai getEye(), var_847f780b10d918e5, contentsoverride);
}

function function_7f192460dc2d58a8() {
  self notify(#"hash_9febb889e954f706");
  self endon(#"hash_9febb889e954f706");

  while(true) {
    self waittill(#"damage", idamage, eattacker);

    iprintlnbold("<dev string:xb8>");

    self.current_target = eattacker;
    self notify(#"hash_e470ff479bc5c465");
  }
}

function function_f43e4dc4bbf516f0(time) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"entitydeleted");

  if(!isDefined(time)) {
    time = 20;
  }

  self.var_add5c69623c3a9 = 1;
  wait time;
  self.var_add5c69623c3a9 = 0;
}

function function_ce5b48c134b440cc(teams) {
  if(!isDefined(teams)) {
    return [];
  }

  ai_array = [];

  foreach(var_acbd4516ae449911 in teams) {
    ai_array = arraycombine(ai_array, getaiarrayinradius(self.origin, self.var_24960c03fa7f9b9c, var_acbd4516ae449911));
  }

  return ai_array;
}

function function_74400b8d26d65fb4() {
  return player_utility::script_getplayersinradius(self.origin, self.var_24960c03fa7f9b9c);
}

function function_6d46ead7c12232ba() {}

function function_46aecd01789f50b9(start_node, forceheight, var_d2050607532bf167, var_8b67179c3b84956d, var_42a8262bdaccca7b, var_d62118dea3cf792f, var_9b5d5e72d8b67e7f = 0) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"stop_patrol_behavior");
  self endon(#"hash_f51aead73b982c4c");

  while(true) {
    namespace_29dc0e7dd0232a5f::function_f8cbfe58b1b9a626(self.var_f44976ce3d7a444b);
    childthread function_9eae318628bb4e5();
    childthread function_5960ece031d4d1de(start_node, forceheight, var_d2050607532bf167);
    self waittill(#"hash_e470ff479bc5c465");

    if(!isDefined(var_42a8262bdaccca7b) || isDefined(var_42a8262bdaccca7b) && [[var_42a8262bdaccca7b]](self, self.current_target)) {
      if(isDefined(var_d62118dea3cf792f)) {
        childthread function_9109f194b3ddf5ec(var_d62118dea3cf792f);
      }

      function_6df0a9fd10a79f2d(undefined, var_8b67179c3b84956d, var_9b5d5e72d8b67e7f);
    }

    start_node = self.next_target;
    self setturningability(self.var_25ced6dafb5b15f0);
    self setneargoalnotifydist(self.pathgoaldistance);
  }
}

function private function_9eae318628bb4e5(var_14488693c3cfb214) {
  self notify(#"hash_e5bc78ebaf65fd8c");
  self endon(#"hash_e5bc78ebaf65fd8c");

  while(true) {
    if(isDefined(var_14488693c3cfb214)) {
      targ = [[var_14488693c3cfb214]](self);
    } else {
      targ = [[self.var_f44976ce3d7a444b]](self);
    }

    if(isDefined(targ)) {
      self notify(#"hash_e470ff479bc5c465");
      self.current_target = targ;
    }

    targ = undefined;
    wait 10;
  }
}

function private function_9109f194b3ddf5ec(callback) {
  self waittill(#"start_combat");

  while(true) {
    if([[callback]](self)) {
      self clearlookatent();
      self notify(#"hash_e60ecc6ac7fedc01");
      return;
    }

    waitframe();
  }
}

function function_a0ccdefb38a14e5a() {}

function function_ff1ffdc836938991(target_ent) {
  self endon(#"hash_f51aead73b982c4c");
  self.circlespeed = 80;
  self.hasmissiles = 0;
  self setmaxpitchroll(20, 30);
  thread function_f955e88a08827aa1(target_ent);

  if(isDefined(target_ent)) {
    self.current_target = target_ent;
  }

  if(self.hasmissiles) {
    childthread function_61a18f294c889071();
  }

  thread function_f347f75e5fc7c455(target_ent);

  while(true) {
    if(isDefined(self.current_target)) {
      function_123871f45b2ba0a1(self.current_target, 1, 0, 0, undefined, 2000, 1000, undefined, undefined);
    }

    waitframe();
  }
}

function private function_f347f75e5fc7c455(target_ent) {
  var_48ee71281f56f926 = gettime();

  while(true) {
    if(gettime() - var_48ee71281f56f926 > 15000) {
      self notify(#"hash_213cd6ade9e9aa20");
      function_5fb75177ce189204(target_ent);
      var_48ee71281f56f926 = gettime();
    }

    waitframe();
  }
}

function private function_f955e88a08827aa1(target_ent) {
  while(true) {
    self notify(#"hash_86ee8e43d2d01263");
    self.var_3e9ed643a34060ec = target_ent.origin;
    wait 1;
  }
}

function function_92aad60fee6bc23a(player, missileteam, missiletarget, fxtagoverride) {
  self endon(#"death");

  while(true) {
    if(!isDefined(missiletarget)) {
      break;
    }

    center = missiletarget getpointinbounds(0, 0, 0);
    curdist = distance(self.origin, center);

    if(curdist < 4000 && missiletarget.flaresreservecount > 0) {
      missiletarget.flaresreservecount--;
      missiletarget thread function_503ecb0c94067e45(fxtagoverride);
      newtarget = undefined;

      if(utility::issharedfuncdefined(#"flares", #"deploy")) {
        newtarget = missiletarget[[utility::getsharedfunc(#"flares", #"deploy")]]();
      }

      self.var_458d8d6ca334fa52 = 1;
      self missile_settargetEnt(newtarget);
      self notify(#"missile_pairedwithflare");
      level notify(#"flares", player);
      return;
    }

    waitframe();
  }
}

function function_503ecb0c94067e45(fxtagoverride) {
  flarestag = "tag_origin";

  if(isDefined(fxtagoverride)) {
    flarestag = fxtagoverride;
  }

  playsoundatpos(self gettagorigin(flarestag), "ks_ac130_flares");
  playFXOnTag(utility::getfx("gunship_flares"), self, flarestag);
}

function function_31494e8ccb409974() {}

function function_6f3a67aecb0f773d(target_position, var_6fddb8eb9453f721, var_14488693c3cfb214, var_9b5d5e72d8b67e7f = 0) {
  self endon(#"hash_e60ecc6ac7fedc01");
  self endon(#"hash_f51aead73b982c4c");
  self endon(#"crashing");
  self endon(#"death");
  self notify(#"start_combat");

  if(!isDefined(target_position)) {
    return;
  }

  self.var_da70eaab8c150c82 = 1;
  function_9b51c82324df2ab0(var_14488693c3cfb214, var_9b5d5e72d8b67e7f);
  function_5c2b3bf48e5f88e1(target_position, 1, 1, 0, undefined, var_6fddb8eb9453f721, undefined, undefined, undefined);
  self.var_da70eaab8c150c82 = 0;
}

function function_6df0a9fd10a79f2d(target_ent, var_14488693c3cfb214, var_9b5d5e72d8b67e7f = 0) {
  self endon(#"hash_e60ecc6ac7fedc01");
  self endon(#"hash_f51aead73b982c4c");
  self endon(#"crashing");
  self endon(#"death");
  self notify(#"start_combat");
  self.var_da70eaab8c150c82 = 1;
  function_9b51c82324df2ab0(var_14488693c3cfb214, var_9b5d5e72d8b67e7f);

  if(isDefined(target_ent)) {
    self.current_target = target_ent;
  }

  while(true) {
    if(isDefined(self.current_target)) {
      function_123871f45b2ba0a1(self.current_target, 1, 1, 0, undefined, undefined, undefined, undefined, undefined);
    }

    waitframe();
  }

  self.var_da70eaab8c150c82 = 0;
}

function function_9b51c82324df2ab0(var_14488693c3cfb214, var_9b5d5e72d8b67e7f = 0) {
  if(isDefined(var_14488693c3cfb214)) {
    namespace_29dc0e7dd0232a5f::function_f8cbfe58b1b9a626(&function_857cd9daf5a97105);
  }

  childthread function_9eae318628bb4e5(var_14488693c3cfb214);

  if(self.hasmissiles) {
    childthread function_61a18f294c889071(var_9b5d5e72d8b67e7f);
  }
}

function private function_857cd9daf5a97105(vehicle) {
  return vehicle.current_target;
}

function private function_61a18f294c889071(require_los = 0) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self.var_bca7b230064b0a4d = gettime();

  while(true) {
    time_elapsed = gettime() - self.var_bca7b230064b0a4d;

    if(time_elapsed > self.missileinterval) {
      var_6d459758e3503c2e = self.current_target;

      if(require_los) {
        if(isPlayer(var_6d459758e3503c2e) && !function_d5089a332907e199(var_6d459758e3503c2e)) {
          wait 1;
          continue;
        } else if(isai(var_6d459758e3503c2e) && !function_fb0e721df8b42022(var_6d459758e3503c2e)) {
          wait 1;
          continue;
        }
      }

      if(isDefined(var_6d459758e3503c2e)) {
        pitch = utility::getpitchtospot3d(var_6d459758e3503c2e.origin);

        if(pitch > self.var_be9c0cb162230c9c) {
          waitframe();
          continue;
        }

        vector_to_target = vectornormalize2(var_6d459758e3503c2e.origin - self.origin);
        var_5e511bb44c6ee311 = self.origin + vector_to_target * 4000;
        obstructiontrace = function_a2c10097b42acff0(self.origin, var_5e511bb44c6ee311, 325, self.ignorelist);
        var_2e2c6e392d6675fb = obstructiontrace["hittype"] == "hittype_none";

        if(!var_2e2c6e392d6675fb) {
          wait 1;
          continue;
        }

        self notify(#"hash_8ceaaec8e150c060");
        thread function_aa9098f4acf1fa3e(undefined, 1);
        self waittill(#"hash_b6a2c6d87d81b361");
        wait 1;
        function_7c71d7f38afca7d6(var_6d459758e3503c2e);
        utility::waittill_any_ents(self, "strafe_complete", var_6d459758e3503c2e, "death");
        self.var_bca7b230064b0a4d = gettime();
        self notify(#"hash_8ceaaec8e150c060");
      }
    }

    waitframe();
  }
}

function function_6548f8d23d1fef0() {}

function function_5960ece031d4d1de(start_node, forceheight, speedoverride, isdrone, var_80dbe74d75ca3a2c) {
  self notify(#"hash_86ee8e43d2d01263");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"hash_86ee8e43d2d01263");
  self endon(#"hash_f51aead73b982c4c");

  if(!isDefined(start_node)) {
    assertmsg("<dev string:xd1>");
    return;
  }

  self.next_target = start_node;
  path_end = 0;
  self setturningability(self.var_25ced6dafb5b15f0);
  self setneargoalnotifydist(self.pathgoaldistance);

  while(!path_end) {
    if(isDefined(self.next_target)) {
      function_7fb408948b1225e0(self.next_target, path_end, forceheight, 1, undefined, undefined, speedoverride, undefined, undefined, isdrone, 0);
    }

    if(self.next_target.target) {
      if(utility::issharedfuncdefined(#"hash_bd3211c9481a757d", #"hash_4e9284bb6b290f31")) {
        self.next_target = utility::callsharedfunc(#"hash_bd3211c9481a757d", #"hash_4e9284bb6b290f31", self, self.next_target.target);
      } else if(isstruct(self.next_target)) {
        self.next_target = utility::getStruct(self.next_target.target, "targetname");
      } else if(isent(self.next_target)) {
        self.next_target = getEnt(self.next_target.target, #targetname);
      } else {
        self.next_target = getvehiclenode(self.next_target.target, #targetname);
      }
    } else {
      self.next_target = undefined;
    }

    if(!isDefined(self.next_target) || !var_80dbe74d75ca3a2c && !isDefined(self.next_target.target)) {
      path_end = 1;
    }

    waitframe();
  }

  self notify(#"hash_719621ffa0a26410");
}

function function_e4b3e93ed1c741fc(position, var_51ef870503967f06, var_5e7126de91636ee5, isdrone) {
  self endon(#"hash_f51aead73b982c4c");
  wait 0.5;
  var_241efc7b886a40e2 = 80;
  var_ae6923acd2ff2503 = 18;
  self.current_angle += 180;
  self.current_angle = angleclamp(self.current_angle);
  vector_to_target = vectornormalize2(position - self.origin);
  var_5e511bb44c6ee311 = self.origin + vector_to_target * var_5e7126de91636ee5;
  function_7fb408948b1225e0(var_5e511bb44c6ee311, undefined, var_51ef870503967f06, 0, undefined, undefined, var_241efc7b886a40e2, var_ae6923acd2ff2503, 1, isdrone);
  self notify(#"strafe_complete");
}

function function_73e84a1a6c093401(var_6506c9c43682325, var_54373a5feb0e71de = 100, var_5ed697a028e3f8dc = 15000, var_a0a87769a6c0dd6c = 15000, var_e4df2f5352397c9c = 1) {
  if(var_6506c9c43682325) {
    self notify(#"hash_f51aead73b982c4c");
  }

  self endon(#"hash_f51aead73b982c4c");

  if(var_e4df2f5352397c9c) {
    foreach(turret in self.turrets) {
      turret namespace_29dc0e7dd0232a5f::function_c5e47f89c2e5b5c9();
    }
  }

  self clearlookatent();
  function_7fb408948b1225e0(self.origin + (0, 0, 1500), 0, 0, 0, undefined, undefined, var_54373a5feb0e71de, undefined, 1);
  result = 0;
  var_d036c3c32cb241ad = [anglesToForward(self.angles), anglestoleft(self.angles), anglestoright(self.angles), anglesToForward(self.angles) * -1, anglestoup(self.angles)];
  idx = 0;

  while(!result && idx < var_d036c3c32cb241ad.size) {
    direction = var_d036c3c32cb241ad[idx];
    var_d4c9214ea7d37b50 = self.origin + direction * (var_5ed697a028e3f8dc, var_5ed697a028e3f8dc, 0) + (0, 0, var_a0a87769a6c0dd6c);
    result = function_7fb408948b1225e0(var_d4c9214ea7d37b50, 0, 0, 0, undefined, undefined, 70, undefined, 1);
    idx++;
    wait 0.3;
  }

  self delete();
}

function function_123871f45b2ba0a1(var_65e4ed9785fc9d25, var_f0186f961f5edbbc, var_c3a1ceb988b275d4, var_60f177453a50e1cc, var_4e7d074c770492a, var_c4b0558ab653e589, var_7ffff597a6f3f40e, var_3003cb5bcb323e19, var_a312f43cba340a6a, isdrone) {
  self.var_5bef37d3cbf96de8 = var_65e4ed9785fc9d25;
  function_e66f40034d8b45fc(var_65e4ed9785fc9d25.origin, var_f0186f961f5edbbc, var_c3a1ceb988b275d4, var_60f177453a50e1cc, var_4e7d074c770492a, &function_6d9f4da4f49a6f15, var_c4b0558ab653e589, var_7ffff597a6f3f40e, var_3003cb5bcb323e19, var_a312f43cba340a6a, 1, isdrone);
}

function function_6d9f4da4f49a6f15(heli) {
  if(utility::is_dead_or_dying(heli.var_5bef37d3cbf96de8)) {
    heli.var_5bef37d3cbf96de8 = undefined;
    heli notify(#"stop_circling");
    return;
  }

  return heli.var_5bef37d3cbf96de8.origin;
}

function function_5c2b3bf48e5f88e1(var_ff3024f4fa399451, var_f0186f961f5edbbc, var_c3a1ceb988b275d4, var_60f177453a50e1cc, var_4e7d074c770492a, var_6fddb8eb9453f721, var_c4b0558ab653e589, var_7ffff597a6f3f40e, var_3003cb5bcb323e19, var_a312f43cba340a6a, isdrone) {
  function_e66f40034d8b45fc(var_ff3024f4fa399451, var_f0186f961f5edbbc, var_c3a1ceb988b275d4, var_60f177453a50e1cc, var_4e7d074c770492a, var_6fddb8eb9453f721, var_c4b0558ab653e589, var_7ffff597a6f3f40e, var_3003cb5bcb323e19, var_a312f43cba340a6a, isdrone);
}

function private function_e66f40034d8b45fc(var_ff3024f4fa399451, var_f0186f961f5edbbc, var_c3a1ceb988b275d4, var_60f177453a50e1cc, var_4e7d074c770492a, var_6fddb8eb9453f721, var_c4b0558ab653e589, var_7ffff597a6f3f40e, var_3003cb5bcb323e19, var_a51e1e2fa5039d79, var_b7fbe991efa022ac, isdrone) {
  self notify(#"hash_86ee8e43d2d01263");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"stop_circling");
  self endon(#"hash_f51aead73b982c4c");
  self setneargoalnotifydist(self.circlegoaldist);
  self setturningability(self.var_c80756b7848967f9);
  var_3a381989f1da2145 = getdvarint(@ "hash_2c1d3a8768e5e585", 0);
  self.var_3e9ed643a34060ec = var_ff3024f4fa399451 + (0, 0, self.circleheight);
  var_b7793e7b5fcec255 = undefined;
  var_b8c9cac4c2b33c8b = undefined;

  if(!isDefined(var_f0186f961f5edbbc)) {
    var_f0186f961f5edbbc = 0;
  }

  if(!isDefined(var_c3a1ceb988b275d4)) {
    var_c3a1ceb988b275d4 = 0;
  }

  if(isDefined(var_7ffff597a6f3f40e)) {
    self.circleheight = var_7ffff597a6f3f40e;
  }

  assert(isDefined(self.var_3e9ed643a34060ec), "<dev string:xf6>");
  var_4c261efd47b93c6c = distance2d(self.origin, self.var_3e9ed643a34060ec);
  var_ebca301714e2ec5c = randomintrange(self.circleradiusmin, self.circleradiusmax);

  if(isDefined(var_c4b0558ab653e589)) {
    var_ebca301714e2ec5c = var_c4b0558ab653e589;
  }

  if(var_4c261efd47b93c6c < var_ebca301714e2ec5c) {
    var_ebca301714e2ec5c = max(var_4c261efd47b93c6c, self.circleradiusmin);
  }

  var_77d7a466731c3f2 = self.var_b4626596a35ba4eb;

  if(isDefined(var_a51e1e2fa5039d79)) {
    var_77d7a466731c3f2 = var_a51e1e2fa5039d79 * var_a51e1e2fa5039d79;
  } else if(isDefined(self.var_77d7a466731c3f2)) {
    var_77d7a466731c3f2 = self.var_77d7a466731c3f2 * self.var_77d7a466731c3f2;
  }

  var_2e2c6e392d6675fb = 0;
  var_fb4baeea3f45de3b = 0;

  while(!var_2e2c6e392d6675fb) {
    self.current_angle = function_2c23da24d4b3f4e(self.var_3e9ed643a34060ec, var_ebca301714e2ec5c, var_fb4baeea3f45de3b);
    var_653ed91ecc6af9bc = 32;
    var_c8b94ca090f5bb27 = 360 / var_653ed91ecc6af9bc;
    starttime = gettime();
    self.lastattackedtime = gettime();
    newgoal = self.var_3e9ed643a34060ec + anglesToForward((0, self.current_angle, 0)) * var_ebca301714e2ec5c;
    obstructiontrace = function_a2c10097b42acff0(self.origin, newgoal, 325, self.ignorelist);
    var_2e2c6e392d6675fb = obstructiontrace["hittype"] == "hittype_none";
    var_bb4635df3800979f = 0;

    if(var_3a381989f1da2145 == 1) {
      duration = 200;

      if(!var_2e2c6e392d6675fb) {
        sphere(obstructiontrace["<dev string:x116>"], 325, (1, 0, 0), 0, duration);
        line(self.origin, obstructiontrace["<dev string:x116>"], (1, 0, 0), 1, 0, duration);
        line(self.origin, newgoal, (0, 1, 0), 1, 0, duration);
        sphere(newgoal, 325, (0, 1, 0), 0, duration);
      } else {
        line(self.origin, newgoal, (0, 1, 0), 1, 0, duration);
        sphere(newgoal, 325, (0, 1, 0), 0, duration);
      }
    }

    var_fb4baeea3f45de3b++;
    wait 0.25;
  }

  while(var_2e2c6e392d6675fb) {
    if(isDefined(var_3003cb5bcb323e19)) {
      var_8be444144e4c068e = gettime() - starttime;

      if(utility::function_6f5d2e1f1ff70482(var_8be444144e4c068e) > var_3003cb5bcb323e19) {
        break;
      }
    }

    if(var_3a381989f1da2145 == 1) {
      thread function_f6aeb2efc441e4b8(var_ebca301714e2ec5c, self.var_3e9ed643a34060ec);
    }

    newgoal = self.var_3e9ed643a34060ec + anglesToForward((0, self.current_angle, 0)) * var_ebca301714e2ec5c;

    if(!var_bb4635df3800979f) {
      if(var_3a381989f1da2145 == 1) {
        duration = 200;
        line(self.origin, newgoal, (0, 1, 0), 1, 0, duration);
        sphere(newgoal, 325, (0, 1, 0), 0, duration);
      }

      obstructiontrace = function_a2c10097b42acff0(self.origin, newgoal, 325, self.ignorelist);

      if(obstructiontrace["hittype"] != "hittype_none") {
        if(var_3a381989f1da2145 == 1) {
          duration = 200;
          sphere(obstructiontrace["<dev string:x116>"], 325, (1, 0, 0), 0, duration);
          line(self.origin, obstructiontrace["<dev string:x116>"], (1, 0, 0), 1, 0, duration);
        }

        self.var_14f2fa0e268c45c = !self.var_14f2fa0e268c45c;
        self.current_angle += (self.var_14f2fa0e268c45c ? var_c8b94ca090f5bb27 * -1 : var_c8b94ca090f5bb27) * 2;
        self.current_angle = angleclamp(self.current_angle);
        self.var_3e9ed643a34060ec = (self.var_3e9ed643a34060ec[0], self.var_3e9ed643a34060ec[1], self.var_3e9ed643a34060ec[2] + 100);
        var_bb4635df3800979f = 1;
        continue;
      }
    }

    self.current_angle += self.var_14f2fa0e268c45c ? var_c8b94ca090f5bb27 * -1 : var_c8b94ca090f5bb27;
    self.current_angle = angleclamp(self.current_angle);
    var_bb4635df3800979f = 0;

    if(var_3a381989f1da2145 == 1) {
      duration = 200;
      print3d(self.origin, string(self.current_angle), (1, 1, 1), 1, 1, duration, 1);
    }

    if(var_f0186f961f5edbbc) {
      if(isDefined(self.current_target)) {
        self clearlookatent();
        waitframe();
        self setlookatent(self.current_target);
      }
    }

    var_b77ee1669de9b9a5 = self.circlespeed;

    if(isDefined(self.var_b77ee1669de9b9a5)) {
      var_b77ee1669de9b9a5 = self.var_b77ee1669de9b9a5;
    }

    function_7fb408948b1225e0(newgoal, var_60f177453a50e1cc, self.circleheight, 1, undefined, undefined, var_b77ee1669de9b9a5, undefined, undefined, isdrone);

    while(self.circle_paused) {
      self notify(#"hash_b6a2c6d87d81b361");
      var_dd2beb1524621153 = 1;
      waitframe();
    }

    if(var_c3a1ceb988b275d4 && isDefined(self.current_target) && !var_dd2beb1524621153) {
      if(trace::ray_trace_passed(self.current_target getEye(), self.origin, [self.current_target, self])) {
        function_aa9098f4acf1fa3e(randomfloatrange(0, 5));
      }
    } else if(var_dd2beb1524621153) {
      var_dd2beb1524621153 = 0;
    }

    if(isDefined(var_6fddb8eb9453f721)) {
      var_b566f4625566eb4c = [[var_6fddb8eb9453f721]](self);

      if(isDefined(var_b566f4625566eb4c)) {
        self.var_3e9ed643a34060ec = (var_b566f4625566eb4c[0], var_b566f4625566eb4c[1], var_b566f4625566eb4c[2] + self.circleheight);
      }
    }

    waitframe();
  }

  self clearlookatent();
  self.var_c6e65a7a13e3c203 = undefined;
  self.var_4ba494da3b235c5a = undefined;
  self notify(#"stop_circling");
}

function function_aa9098f4acf1fa3e(pause_time, var_9f4caedfd8bb8198) {
  self notify(#"hash_48fd4248127190c9");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"stop_circling");
  self endon(#"hash_48fd4248127190c9");
  self.circle_paused = 1;

  if(var_9f4caedfd8bb8198) {
    self sethoverparams(100, 10, 5);
    self waittill(#"hash_8ceaaec8e150c060");
    self sethoverparams(self.var_5de21a10a873b53b, self.var_5f9f663db6f0dea8, self.var_9f60eaf7ca90150b);
  } else if(isDefined(pause_time)) {
    self sethoverparams(100, 10, 5);
    wait pause_time;
    self sethoverparams(self.var_5de21a10a873b53b, self.var_5f9f663db6f0dea8, self.var_9f60eaf7ca90150b);
  }

  self.circle_paused = 0;
}

function function_7fb408948b1225e0(target, forcestopatgoal, forceheight, ignoreblocks, goalyaw, var_e9ca5aa21db2f7d0, speedoverride, acceloverride, var_fa6ff957b3a44683, isdrone, var_c6f9f9e5e46cf569 = 1) {
  self notify(#"state_change");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"hash_86ee8e43d2d01263");
  self endon(#"state_change");
  self endon(#"hash_f51aead73b982c4c");
  newpos = undefined;
  var_86df004d2aa1e17b = undefined;
  unload = 0;
  var_e16e53b6a3b7749d = 0;
  var_5bdcdba698716361 = 0;

  if(!isDefined(goalyaw)) {
    goalyaw = undefined;
  }

  var_3a381989f1da2145 = getdvarint(@ "hash_2c1d3a8768e5e585", 0);
  testtarget = target;
  assert(isDefined(target), "<dev string:x11f>");

  if(!isvector(target)) {
    testtarget = target.origin;

    if(isDefined(target.script_goalyaw)) {
      goalyaw = target.script_goalyaw;
    }

    if(isDefined(target.script_anglevehicle)) {
      var_86df004d2aa1e17b = target.script_anglevehicle;
    }

    if(isDefined(target.script_unload)) {
      unload = target.script_unload;
    }

    var_e16e53b6a3b7749d = isDefined(target.script_flag_wait);
    var_5bdcdba698716361 = !isDefined(target.target);
  }

  min_height = forceheight ?? self.var_cba0a291b124c7cb;
  traceradius = isdrone ? 32 : 325;
  ignorelist = self.ignorelist;

  while(true) {
    xpos = testtarget[0];
    ypos = testtarget[1];
    zpos = testtarget[2];

    if(var_c6f9f9e5e46cf569 || isDefined(forceheight)) {
      ground_point = getgroundposition(testtarget, traceradius, min_height);

      if(isDefined(ground_point)) {
        zpos = ground_point[2] + min_height;

        if(var_3a381989f1da2145) {
          sphere((xpos, ypos, ground_point[2]), traceradius, (1, 0, 1), undefined, 100);
        }
      }
    }

    currentpos = self.origin;
    initialgoalpos = (xpos, ypos, zpos);
    obstructed = 0;

    if(!ignoreblocks) {
      obstructiontrace = function_a2c10097b42acff0(currentpos, initialgoalpos, traceradius, ignorelist);

      if(isDefined(obstructiontrace)) {
        if(obstructiontrace["hittype"] != "hittype_none") {
          if(var_fa6ff957b3a44683) {
            return false;
          }

          xpos = obstructiontrace["position"][0];
          ypos = obstructiontrace["position"][1];
          obstructed = 1;
          ground_point = getgroundposition(obstructiontrace["position"], traceradius, 2500, 2000);
          var_eb0dc1e5b36e5699 = isDefined(ground_point) ? ground_point[2] : 2000;

          if(var_3a381989f1da2145) {
            sphere(obstructiontrace["<dev string:x116>"], traceradius, (1, 0, 0), undefined, 100);
            sphere((xpos, ypos, var_eb0dc1e5b36e5699), traceradius, (1, 0, 1), undefined, 100);
          }
        }
      }
    }

    if(obstructed) {
      zpos = var_eb0dc1e5b36e5699 + min_height;
    }

    zpos = clamp(zpos, 0, 8000);
    newpos = (xpos, ypos, zpos);

    if(var_3a381989f1da2145) {
      sphere(newpos, traceradius, (1, 1, 0), undefined, 100);
    }

    stopatgoal = 0;

    if(forcestopatgoal && !obstructed) {
      stopatgoal = forcestopatgoal;
    }

    if(var_3a381989f1da2145 == 1) {
      thread function_de283d7dd885a5b2(newpos);
      thread function_de283d7dd885a5b2(initialgoalpos, (0, 1, 0));
    }

    speed = undefined;

    if(isDefined(speedoverride)) {
      speed = speedoverride;
    } else if(!isvector(target) && isDefined(target.script_speed)) {
      speed = target.script_speed;

      if(self.var_af22f742bd257db6) {
        speed *= self.var_af22f742bd257db6;
        self.var_677dfac95a9a8a5f = speed;
      }
    } else {
      speed = self.speed;
    }

    self vehicle_helisetai(newpos, speed, acceloverride, 50, isDefined(goalyaw) ? 1 : undefined, var_86df004d2aa1e17b, goalyaw ?? 0, undefined, 0, stopatgoal, unload, var_e16e53b6a3b7749d, var_5bdcdba698716361);
    msg = utility::waittill_any_return("near_goal", "begin_evasive_maneuvers");

    if(!obstructed) {
      break;
    }
  }

  return true;
}

function function_c261b0193c82f3bd(target_location) {
  self notify(#"hash_86ee8e43d2d01263");
  self endon(#"hash_86ee8e43d2d01263");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");

  if(!isDefined(target_location)) {
    target_location = self.origin;
  }

  self sethoverparams(self.var_5de21a10a873b53b, self.var_5f9f663db6f0dea8, self.var_9f60eaf7ca90150b);
  self vehicle_setspeed(self.takeoffspeed, self.takeoffaccel);
  wait 2;
  function_7fb408948b1225e0(target_location, 1);
  self.is_landed = 0;

  if(self.turrets.size > 0) {
    foreach(turret in self.turrets) {
      turret.turreton = 1;
    }
  }

  self vehicle_setspeed(self.originalspeed, self.accel);
}

function function_b92f0b19a435f196(target_location) {
  self notify(#"hash_86ee8e43d2d01263");
  self endon(#"hash_86ee8e43d2d01263");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");

  if(!isDefined(target_location)) {
    target_location = self.origin;
  }

  function_7fb408948b1225e0(target_location, 1, undefined, 1);
  target_origin = !isvector(target_location) ? target_location.origin : target_location;

  while(distance2dsquared(self.origin, target_origin) > self.var_b31db762dfa1733a) {
    waitframe();
  }

  self vehicle_setspeed(self.takeoffspeed, self.takeoffaccel);
  function_7fb408948b1225e0(target_location, 1, undefined, 1, undefined, 1, undefined, undefined, undefined, undefined, 0);
  self.is_landed = 1;

  if(self.turrets.size > 0) {
    foreach(turret in self.turrets) {
      turret.turreton = 0;
    }
  }

  self sethoverparams(0, 0, 0);
}

function function_7732fddf39a39d74() {}

function function_5fb75177ce189204(target_ent) {
  self endon(#"hash_213cd6ade9e9aa20");
  self setlookatent(target_ent);
  dot = 0;

  while(dot < 0.98) {
    vector_to_target = target_ent.origin - self.origin;
    var_e3eb0afdf490177f = anglesToForward(self.angles);
    dot = vectordot2(vector_to_target, var_e3eb0afdf490177f, 1);
    waitframe();
  }

  thread function_f63373677bfdf7c9(target_ent);
}

function private function_7c71d7f38afca7d6(target_ent) {
  self setlookatent(target_ent);
  target_ent endon(#"death");
  dot = 0;

  while(dot < 0.98) {
    vector_to_target = target_ent.origin - self.origin;
    var_e3eb0afdf490177f = anglesToForward(self.angles);
    dot = vectordot2(vector_to_target, var_e3eb0afdf490177f, 1);
    waitframe();
  }

  childthread function_e4b3e93ed1c741fc(target_ent.origin, 0, 4000);
  childthread function_f63373677bfdf7c9(target_ent);
}

function private function_f63373677bfdf7c9(target_ent) {
  self endon(#"strafe_complete");
  childthread function_4e4e1de5e536dc97(target_ent);
  childthread function_307735a2b81d6fc7();
  dot = 0;

  while(dot < 0.98) {
    vector_to_target = vectorNormalize(target_ent.origin - self.origin);
    var_e3eb0afdf490177f = vectorNormalize(anglesToForward(self.angles));
    dot = vectordot(vector_to_target, var_e3eb0afdf490177f);
    waitframe();
  }

  function_c81c81b0813d5a7c();
}

function private function_307735a2b81d6fc7() {
  self waittill(#"hash_d433a3dd0a54b81f");
  function_2e5f86468baab203(self.angles[0], 0);
}

function private function_4e4e1de5e536dc97(target_ent) {
  self endon(#"hash_d433a3dd0a54b81f");
  self endon(#"strafe_complete");
  function_59487e919b0a6b82(target_ent);
}

function private function_c81c81b0813d5a7c() {
  self.gunattacks = 0;
  self.team = "team_hundred_ninety";
  missiletags = ["tag_gun_right1", "tag_gun_left1", "tag_gun_right2", "tag_gun_left2"];
  var_cffd7743119e8726 = 4;
  wait 1;

  for(i = 0; i < var_cffd7743119e8726; i++) {
    missilestart = self gettagorigin(missiletags[i % 4]) + anglesToForward(self.angles + (0, 0, 0)) * 200;
    missileend = self gettagorigin(missiletags[i % 4]) + anglesToForward(self.angles + (6, 0, 0)) * 1000;
    missile = weapon_utility::_magicbullet(self.missileweapon, missilestart, missileend, self);
    wait 0.3;
  }

  self notify(#"hash_d433a3dd0a54b81f");
}

function function_a2cbb14475f593f6() {}

function private function_a2c10097b42acff0(start, end, radius, ignore, contentoverride, getsurfacetype, allowscriptables) {
  dist = distance(start, end);
  println("<dev string:x148>" + start + "<dev string:x163>" + end + "<dev string:x16a>" + radius + "<dev string:x174>" + dist);

  if(getdvarint(@ "hash_2c1d3a8768e5e585", 0) || getdvarint(@ "hash_9aa835d8fcd3b58d", 0)) {
    sphere(start, radius, (1, 0, 0), undefined, 100);
    line(start, end, (1, 0, 0), 1, undefined, 100);
    sphere(end, radius, (1, 0, 0), undefined, 100);

    if(!isDefined(level.var_4721e7dc1cdeddc8)) {
      level.var_4721e7dc1cdeddc8 = 0;
    } else {
      level.var_4721e7dc1cdeddc8++;
    }

    iprintln("<dev string:x180>" + level.var_4721e7dc1cdeddc8 + "<dev string:x174>" + dist);
  }

  return trace::sphere_trace(start, end, radius, ignore, contentoverride, getsurfacetype, allowscriptables);
}

function private function_2c23da24d4b3f4e(circleorigin, circleradius, interval) {
  var_1974c128668ff48b = anglesToForward(self.angles);
  var_e031e97496849a0d = vectorNormalize(var_1974c128668ff48b * (1, 1, 0));
  var_1f7f5743bf70a83 = anglestoleft(self.angles);
  var_6bcd39a48446ec5 = vectorNormalize(var_1f7f5743bf70a83 * (1, 1, 0));
  var_6b0625dc0e52d3e1 = circleorigin - self.origin;
  var_2ec4b382d7a32ab7 = vectorNormalize(var_6b0625dc0e52d3e1 * (1, 1, 0));
  var_2e9b9b1136e2fd49 = vectordot(var_e031e97496849a0d, var_2ec4b382d7a32ab7);
  var_fada0e714ea79291 = vectordot(var_6bcd39a48446ec5, var_2ec4b382d7a32ab7);

  if(var_2e9b9b1136e2fd49 > 0) {
    self.var_14f2fa0e268c45c = var_fada0e714ea79291 > 0 ? 0 : 1;
  } else {
    self.var_14f2fa0e268c45c = var_fada0e714ea79291 > 0 ? 1 : 0;
  }

  rotationangle = var_fada0e714ea79291 > 0 ? (0, -90, 0) : (0, 90, 0);
  var_23230fd41d82d289 = rotatevector(var_e031e97496849a0d, rotationangle);

  var_3a381989f1da2145 = getdvarint(@ "hash_2c1d3a8768e5e585", 0);

  if(var_3a381989f1da2145) {
    duration = 8000;
    var_c434259132da2463 = circleorigin + var_23230fd41d82d289 * circleradius;
    var_20b3436a8a94847b = 200;
    spherecolor = var_2e9b9b1136e2fd49 > 0 ? (0, 1, 0) : (1, 0, 0);
    line(self.origin, self.origin + var_e031e97496849a0d * var_20b3436a8a94847b, (1, 0, 0), 1, 0, duration);
    line(self.origin, self.origin + var_6bcd39a48446ec5 * var_20b3436a8a94847b, (0, 0, 1), 1, 0, duration);
    line(self.origin, self.origin + var_23230fd41d82d289 * var_20b3436a8a94847b, (0.01, 0.85, 1), 1, 0, duration);
    line(self.origin, self.origin + var_6b0625dc0e52d3e1, (1, 0.92, 0.16), 1, 0, duration);
    line(circleorigin, var_c434259132da2463, (0.98, 0.75, 0.79), 1, 0, duration);
    sphere(circleorigin, 10, spherecolor, 0, duration);
    debugtext = "<dev string:x19b>";
    debugtext = var_2e9b9b1136e2fd49 > 0 ? "<dev string:x19c>" : "<dev string:x1a2>";
    debugtext += var_fada0e714ea79291 > 0 ? "<dev string:x1a7>" : "<dev string:x1ad>";
    debugtext += self.var_14f2fa0e268c45c ? "<dev string:x1b4>" : "<dev string:x1b8>";
    print3d(circleorigin, debugtext, (1, 1, 1), 1, 1, duration, 1);
  }

  var_c2dfac95331ce2a3 = vectortoangles(var_23230fd41d82d289);
  return var_c2dfac95331ce2a3[1] - 15 * interval;
}

function private function_4de57a6807875242(attacker, targ) {
  target_direction = targ.origin - attacker.origin;
  return vectordot2(target_direction, anglesToForward(attacker.angles), 1);
}

function private function_de283d7dd885a5b2(newpos, color) {
  self notify(#"hash_a2603b3c5838f989");
  self endon(#"hash_a2603b3c5838f989");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"near_goal");
  self endon(#"begin_evasive_maneuvers");

  if(!isDefined(color)) {
    color = (1, 0, 0);
  }

  while(true) {
    sphere(newpos, 32, color, 0, 1);
    line(self.origin, newpos, color, 1, 0, 0, 1);
    waitframe();
  }
}

function private function_f6aeb2efc441e4b8(var_ebca301714e2ec5c, var_410b365306977f6) {
  self notify(#"hash_3a65e27b55678b41");
  self endon(#"hash_3a65e27b55678b41");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"near_goal");
  self endon(#"begin_evasive_maneuvers");

  while(true) {
    level thread utility::draw_circle(var_410b365306977f6, var_ebca301714e2ec5c, (1, 0, 0), 1, 0, 10);
    wait 0.5;
  }
}

function private function_59487e919b0a6b82(target_ent) {
  self setmaxpitchroll(self.var_f892efa18edbb8c9, 30);
  function_2e5f86468baab203(self.angles[0], utility::getpitchtospot3d(target_ent.origin));
}

function private function_2e5f86468baab203(var_1ee3c44b7a43d3f3, var_bb9ab72377a23a58, var_4d4b3d78bf8ab9db = 13) {
  if(var_1ee3c44b7a43d3f3 > 180) {
    var_bb9ab72377a23a58 += 360;
  }

  var_be5c31887ed486f4 = abs(var_bb9ab72377a23a58 - self.angles[0]);
  total_time = var_be5c31887ed486f4 / var_4d4b3d78bf8ab9db;
  start_time = gettime();
  time_elapsed = 0;

  if(total_time <= 0) {
    return;
  }

  while(true) {
    time_elapsed = (gettime() - start_time) / 1000;
    pitch = math::lerp(var_1ee3c44b7a43d3f3, var_bb9ab72377a23a58, clamp(time_elapsed / total_time, 0, 1)) % 360;
    self.angles = (pitch, self.angles[1], self.angles[2]);
    waitframe();
  }
}

function function_77ff3b53958403a5() {
  level endon(#"game_ended");
  self endon(#"choppersupport_gone");
  owner = self.owner;

  while(isDefined(self) && self.health > 0) {
    waitframe();
  }

  if(!isDefined(self)) {
    return;
  }

  if(self.turrets.size > 0) {
    foreach(turret in self.turrets) {
      turret.turreton = 0;
    }
  }

  if(utility::issharedfuncdefined(#"killstreak", #"iskillstreakweapon")) {
    if(!utility::callsharedfunc(#"killstreak", #"iskillstreakweapon", self.killedbyweapon)) {
      heli_crash(100);
    }
  }

  heli_explode();
}

function private heli_explode() {
  self notify(#"explode");
  self notify(#"state_change");
  self radiusdamage(self.origin, 1000, 200, 200, undefined, "MOD_EXPLOSIVE", "chopper_support_turret_mp");
  self setscriptablepartstate("explode", "on", 0);
  wait 0.35;
  function_8a0c596232d6169d(1);
}

function function_8a0c596232d6169d(wasdestroyed) {
  if(self.turrets.size > 0) {
    foreach(turret in self.turrets) {
      if(isDefined(turret)) {
        turret setentityowner(undefined);
        turret.groundtargetent delete();
        turret delete();
      }
    }
  }

  vehicle_tracking::deregister_instance(self);
  vehicle_tracking::delete_vehicle(self);
}

function private heli_crash(speed) {
  self endon(#"explode");
  self setscriptablepartstate("crash", "on", 0);

  if(isDefined(self.killcament)) {
    self.killcament unlink();
    self.killcament.origin = self.origin + (0, 0, 100);
  }

  self clearlookatent();
  self notify(#"crashing");
  self.iscrashing = 1;
  self vehicle_setspeed(speed, 20, 20);
  self setneargoalnotifydist(100);
  var_61f902b2dd6fc262 = function_4dfe843fd5df94aa(2000, 500, 1000);

  if(!isDefined(var_61f902b2dd6fc262)) {
    return;
  }

  self setvehgoalpos(var_61f902b2dd6fc262, 0);
  thread function_9fc5fe400e0d18a9(speed);
  self vehicle_turnengineoff();
  utility::waittill_any("collision", "near_goal");
}

function private function_4dfe843fd5df94aa(crashdist, var_21829f1a765d61f3, var_21a5b51a7683da0d) {
  crashstart = self.origin;
  crashoffset = self.crashoffset;
  crashpos = undefined;
  jetforward = anglesToForward(self.angles);
  jetright = anglestoright(self.angles);
  crashend = crashstart + jetforward * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart - jetforward * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + jetright * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart - jetright * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetforward + jetright) - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetforward - jetright) - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetright - jetforward) - (0, 0, crashoffset);
  crashtrace = trace::ray_trace(crashstart, crashend, self);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (-1 * jetforward - jetright) - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  return crashpos;
}

function private function_9fc5fe400e0d18a9(speed) {
  self endon(#"death");
  self setyawspeed(speed, 50, 50, 0.5);

  while(isDefined(self)) {
    self settargetyaw(self.angles[1] + speed * 0.4);
    wait 0.5;
  }
}

function function_ef3d6f49b43160f6(starttrace) {
  droplocation = undefined;
  endtrace = starttrace - (0, 0, 20000);
  ignorelist = [self];
  trace = trace::ray_trace(starttrace, endtrace, ignorelist);

  if(isDefined(trace) && trace["hittype"] != "hittype_none") {
    droplocation = trace["position"];
  }

  return droplocation;
}

function private function_17e7940b8f6a5ce8(data) {
  if(isDefined(data.attacker)) {
    ent_num = data.attacker getentitynumber();

    if(!isDefined(self.attackers[ent_num])) {
      self.attackers[ent_num] = 0;
    }

    self.attackers[ent_num] += data.damage;
    mp_agent_damage::function_eb8ba16055d6da7c(data.attacker, self, data.hitloc, data.meansofdeath, data.objweapon, int(data.damage), data.point, 0, undefined, 0, 0);
  }

  return true;
}

function private function_9afa310cd0ae16ec(data) {
  chopper_support::choppersupport_handledeathdamage(data);

  foreach(deathcallback in self.deathcallbacks) {
    self thread[[deathcallback]](self, data);
  }

  self notify(#"death");
  return true;
}

function function_8dde15bdb73a4af3(var_300037d32586873c = getscriptbundle("helicoptersettings:default_helicopter_settings")) {
  if(isDefined(var_300037d32586873c)) {
    assert(var_300037d32586873c.bundletype == "<dev string:x1bd>", "<dev string:x1d1>");
  }

  function_3ab5679eb668c36(var_300037d32586873c.var_a79b66fd24b67af6);
  function_23e279078bfd5c73(var_300037d32586873c.hasturret, var_300037d32586873c.turretsettings);
  function_e8321f15d6f4b439(var_300037d32586873c.hoverradius, var_300037d32586873c.hoverspeed, var_300037d32586873c.hoveraccel, var_300037d32586873c.hoverminheight);
  function_8ae160a4fd9dd21b(var_300037d32586873c.helihealth, var_300037d32586873c.var_929589dd4e96703);
  function_97b656b4a02e1db1(var_300037d32586873c.circlegoaldist, var_300037d32586873c.circlespeed, var_300037d32586873c.circleradiusmin, var_300037d32586873c.circleradiusmax, var_300037d32586873c.circleheight, var_300037d32586873c.var_c80756b7848967f9, var_300037d32586873c.var_b4626596a35ba4eb, var_300037d32586873c.var_fa55169cf8fdcde5, var_300037d32586873c.var_b5d6972d7d1d0ceb);
  function_c9b82577c4e44bdc(var_300037d32586873c.var_25ced6dafb5b15f0, var_300037d32586873c.pathgoaldistance, var_300037d32586873c.basespeed, var_300037d32586873c.takeoffspeed, var_300037d32586873c.takeoffaccel, var_300037d32586873c.groundoffset, var_300037d32586873c.var_b31db762dfa1733a);
  function_5fcf52a0670a7f2b(var_300037d32586873c.hasmissiles, var_300037d32586873c.missileinterval, var_300037d32586873c.missileweapon, var_300037d32586873c.var_f892efa18edbb8c9, var_300037d32586873c.var_be9c0cb162230c9c, var_300037d32586873c.var_9f21cc48de7b2e1b);
}

function function_a6252a223adbba4e() {
  while(true) {
    helihealth = getdvarint(@ "hash_39512dcad0dfbf5a", -1);

    if(helihealth != -1 && self.helihealth != helihealth) {
      self.helihealth = helihealth;
      function_8376a0292a0f6ef2(self.helihealth);
    }

    missileinterval = getdvarfloat(@ "hash_61b0eb8825f9e210", -1);

    if(missileinterval != -1 && self.missileinterval != missileinterval) {
      self.missileinterval = missileinterval;
    }

    waitframe();
  }
}

function private function_3ab5679eb668c36(var_52284971217c2932 = 45) {
  self.var_359a527374fa8064 = cos(var_52284971217c2932);
}

function private function_23e279078bfd5c73(hasturret = 1, turretsettings) {
  self.hasturret = hasturret;
  self.turretsettings = turretsettings;
}

function private function_8ae160a4fd9dd21b(helihealth = 2000, var_929589dd4e96703 = 0) {
  self.helihealth = helihealth;
  self.var_929589dd4e96703 = var_929589dd4e96703;
}

function private function_e8321f15d6f4b439(var_5de21a10a873b53b = 50, var_5f9f663db6f0dea8 = 5, var_9f60eaf7ca90150b = 2.5, var_cba0a291b124c7cb = 256) {
  self.var_5de21a10a873b53b = var_5de21a10a873b53b;
  self.var_5f9f663db6f0dea8 = var_5f9f663db6f0dea8;
  self.var_9f60eaf7ca90150b = var_9f60eaf7ca90150b;
  self.var_cba0a291b124c7cb = var_cba0a291b124c7cb;
}

function private function_c9b82577c4e44bdc(var_25ced6dafb5b15f0 = 3, pathgoaldistance = 256, basespeed = 40, takeoffspeed = 10, takeoffaccel = 5, groundoffset = 128, var_b31db762dfa1733a = 65536) {
  self.var_25ced6dafb5b15f0 = var_25ced6dafb5b15f0;
  self.pathgoaldistance = pathgoaldistance;
  self.speed = basespeed;
  self.takeoffspeed = takeoffspeed;
  self.takeoffaccel = takeoffaccel;
  self.groundoffset = groundoffset;
  self.var_b31db762dfa1733a = var_b31db762dfa1733a;
}

function private function_97b656b4a02e1db1(circlegoaldist = 128, circlespeed = 30, circleradiusmin = 1500, circleradiusmax = 2560, circleheight = 768, var_c80756b7848967f9 = 1, var_b4626596a35ba4eb = 4194304, var_fa55169cf8fdcde5 = 3, var_b5d6972d7d1d0ceb = 8) {
  self.circlegoaldist = circlegoaldist;
  self.circlespeed = circlespeed;
  self.circleradiusmin = circleradiusmin;
  self.circleradiusmax = circleradiusmax;
  self.circleheight = circleheight;
  self.var_c80756b7848967f9 = var_c80756b7848967f9;
  self.var_b4626596a35ba4eb = var_b4626596a35ba4eb;
  self.var_fa55169cf8fdcde5 = var_fa55169cf8fdcde5;
  self.var_b5d6972d7d1d0ceb = var_b5d6972d7d1d0ceb;
}

function private function_5fcf52a0670a7f2b(hasmissiles = 1, missileinterval = 15000, var_a0861aec2e22596f = "chopper_gunner_proj_dmz", var_f892efa18edbb8c9 = 60, var_be9c0cb162230c9c = 30, var_24960c03fa7f9b9c = 5500) {
  self.hasmissiles = hasmissiles;
  self.missileinterval = missileinterval;
  self.var_a0861aec2e22596f = var_a0861aec2e22596f;
  self.var_f892efa18edbb8c9 = var_f892efa18edbb8c9;
  self.var_be9c0cb162230c9c = var_be9c0cb162230c9c;
  self.var_24960c03fa7f9b9c = var_24960c03fa7f9b9c;
}

function function_8376a0292a0f6ef2(helihealth) {
  self.health = helihealth;
  self.maxhealth = helihealth;
}