/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_19f348fd45897bb3.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2304453c69e996e2;
#using script_2a9058c1321cd25d;
#using script_3455b106458253e7;
#using script_3ec57c71b0b61f00;
#using script_48619caa0ec627d8;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_5a7f5653d552ce86;
#using script_5f4167d72f7173b;
#using script_636bd827a012af12;
#using script_6e05fdc2c6f5fa06;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\damagefeedback;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;

#namespace namespace_d735b26ffb28d82a;

function function_f49ccfbbc71553fd(target) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"state_change");

  if(!isDefined(target)) {
    return;
  }

  self.playertarget = target;
  childthread function_496838ff66182e37();
  childthread function_db44033aea50eaad();
  childthread function_a196f20a9f739378();
  self.var_a91376b02be4b323 = undefined;
  self.shouldshoot = 1;
  self.var_7d1f6ca04002be2c = 0;

  if(self.var_28183f43f947bb56 >= self.var_870d2c8a0d634a5e) {
    self.currentstate = "bombing_run";
    self notify(#"state_change");
  } else if(self.var_28183f43f947bb56 == 0) {
    self.var_870d2c8a0d634a5e = randomintrange(3, 3);
  }

  while(true) {
    while(self.canreposition) {
      waitframe();
    }

    if(level utility::flag_exist("flag_step_plant_emp_started")) {
      return;
    }

    self setturrettargetvec(self.playertarget.origin);
    self setturretscriptcontrolled(1, 0);

    if(function_7c6e2be476afb687(self.playertarget)) {
      self.var_a91376b02be4b323 = undefined;
      function_da5f11bd012f3aac(self.playertarget);
      self.var_28183f43f947bb56++;
      var_aa3f93beee231f44 = getdvarint(@ "hash_cffec8e232ed41ff", 1) && self.funcs["bombing_run"];

      if(var_aa3f93beee231f44 && self.var_28183f43f947bb56 >= self.var_870d2c8a0d634a5e && !level.Capricorn.var_44d8dab742939c6c.var_4fe9c7e216477665) {
        self.currentstate = "bombing_run";
        self notify(#"state_change");
      }

      wait level.var_99790c03689d056;
      var_2f9df7e8d6a3fd99 = arrayrandomize(level.players);

      foreach(player in var_2f9df7e8d6a3fd99) {
        if(self.currenttarget == player.guid) {
          continue;
        }

        cantarget = !(namespace_7161222aac9ca916::function_15ef53278f060bfe(player) || player::isinlaststand(player));

        if(cantarget) {
          namespace_7161222aac9ca916::function_c585f17cc1fba955(player, 420);
          self.currenttarget = player.guid;
          self.playertarget = self.threatlist[self.currenttarget].player;
          break;
        }
      }

      self.canreposition = 1;
    } else {
      if(!self.var_a91376b02be4b323) {
        self.var_a91376b02be4b323 = gettime() + 3000;
      }

      if(!function_3397c6ad45473a58()) {
        if(gettime() > self.var_a91376b02be4b323) {
          self.canreposition = 1;
          self.var_a91376b02be4b323 = undefined;
        }
      } else if(self.currenttarget != target.guid) {
        self.playertarget = self.threatlist[self.currenttarget].player;
      }
    }

    waitframe();
  }
}

function private function_7c6e2be476afb687(target) {
  while(length(self vehicle_getvelocity()) * 0.056818 > 5) {
    waitframe();
  }

  if(namespace_7161222aac9ca916::chopper_canseetarget(target)) {
    function_dd1f33638eed1c98(0);
    wait 0.1;
    self setscriptablepartstate("turret_snd", "prefire_snd", 1);
    wait level.var_146d94309e2e75bb;
    return true;
  }

  return false;
}

function private function_da5f11bd012f3aac(target) {
  namespace_a3ded3dd139b27f7::function_9cde1a77d22afe7f(self, 1);
  var_5c5cdf55fa434e5c = randomfloatrange(level.var_9275920438b54a87, level.var_9298800438db6aa9);
  namespace_a3ded3dd139b27f7::function_86c1334ea4ea9021(target, var_5c5cdf55fa434e5c);
}

function private function_496838ff66182e37() {
  self notify(#"hash_57e6787b170b4a19");
  self endon(#"hash_57e6787b170b4a19");
  current_speed = length(self vehicle_getvelocity()) * 0.056818;

  if(current_speed > 5) {
    function_dd1f33638eed1c98(1);
  }

  while(true) {
    var_c22b04ad429a2911 = self.var_49696bc140d789dc || !self.canreposition;

    if(!var_c22b04ad429a2911) {
      current_speed = length(self vehicle_getvelocity()) * 0.056818;

      if(current_speed > 5) {
        function_dd1f33638eed1c98(1);
      }
    }

    waitframe();
  }
}

function private function_db44033aea50eaad() {
  while(true) {
    if(!self.strafing) {
      target = self.playertarget;

      if(!target) {
        waitframe();
        continue;
      }

      contentsoverride = trace::create_contents(0, 1, 0, 1, 0, 0, 0, 1, 1, 1, 0);
      canseetarget = trace::ray_trace_passed(target.origin, self.origin, self.ignorelist, contentsoverride);
      var_994355e8fda85bfe = distance2dsquared(target.origin, self.origin) < 2250000;
      var_e06200c499ec874c = distance2dsquared(target.origin, self.origin) > 20250000;
      var_74e53d893941ec4e = self.canreposition && (var_e06200c499ec874c || var_994355e8fda85bfe);

      if(self.canreposition || var_74e53d893941ec4e) {
        if(function_c13f4a854b7f6082(target, 3000, 8, randomint(360))) {
          self.canreposition = 0;
          self.var_7d1f6ca04002be2c = 0;
          self.shouldshoot = 1;
        }
      } else {
        self.var_7d1f6ca04002be2c = 0;
        self.shouldshoot = 1;
      }
    }

    wait 0.5;
  }
}

function private function_a196f20a9f739378() {
  var_93eee3eddddf4879 = gettime();
  var_2c08a47f9e1e8b36 = 0;

  while(true) {
    targetplayer = namespace_a3ded3dd139b27f7::chopper_getcurrenttargetplayer(self);

    if(namespace_7161222aac9ca916::function_15ef53278f060bfe(targetplayer) || targetplayer.inlaststand) {
      if(gettime() > var_93eee3eddddf4879 + 0) {
        namespace_7161222aac9ca916::function_d3d7a122e05f263a(targetplayer);
        var_2c08a47f9e1e8b36 = 1;
      }
    }

    if(!namespace_7161222aac9ca916::chopper_canseetarget(targetplayer)) {
      if(gettime() > var_93eee3eddddf4879 + 10000) {
        var_2c08a47f9e1e8b36 = 1;
      }
    } else {
      var_93eee3eddddf4879 = gettime();
    }

    if(var_2c08a47f9e1e8b36) {
      if(!function_3397c6ad45473a58()) {
        function_dd1f33638eed1c98(0);
        self.currentstate = "patrol";
      }

      self notify(#"state_change");
    }

    waitframe();
  }
}

function private function_c13f4a854b7f6082(target, dist, checks, startrot) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"state_change");

  if(!isDefined(startrot)) {
    startrot = 0;
  }

  toheli = self gettagorigin("tag_flash") - target.origin;
  toheli = vectorNormalize((toheli[0], toheli[1], 0)) * dist;
  rot = startrot;

  while(rot < startrot + 360) {
    testpos = rotatevector(toheli, (0, rot, 0));
    testpos += target.origin + self.heightoffset;

    if(outofbounds::ispointinoutofbounds(testpos)) {} else {
      contentsoverride = trace::create_contents(0, 1, 0, 1, 0, 0, 0, 1, 1);
      canseetarget = namespace_7161222aac9ca916::chopper_canseetarget(target, testpos);

      if(canseetarget) {
        self setlookatent(target);
        function_7694268097d90a8a(testpos, 1);
        return true;
      }
    }

    rot += 360 / checks;
  }

  return false;
}

function private function_7694268097d90a8a(targetorigin, forcestopatgoal) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"state_change");
  self notify(#"stop_shooting");
  var_f1145fb28d18ff30 = targetorigin[2];
  diff = self.minheight - var_f1145fb28d18ff30;
  namespace_7161222aac9ca916::chopper_movetolocation(targetorigin, 1, (0, 0, diff));
}

function function_dd1d8bbc401ca04f() {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"state_change");

  if(level utility::flag_exist("flag_step_plant_emp_started")) {
    function_dd1f33638eed1c98(1);
    self notify(#"stop_shooting");
    function_6f77f392c7cd923f();
  } else {
    childthread function_b1cffc987fa83610();
  }

  var_28233ea002ed6c85 = utility::spawn_script_origin((-11945, -47940, 3400));
  self setlookatent(var_28233ea002ed6c85);
  self notify(#"stop_shooting");

  while(true) {
    function_b3246a89933b5713();
    wait 2;
  }
}

function private function_b1cffc987fa83610() {
  while(true) {
    if(function_3397c6ad45473a58()) {
      self.canreposition = 0;
      self.currentstate = "attack";
      self notify(#"state_change");
    }

    wait 0.5;
  }
}

function private function_b3246a89933b5713() {
  center_point = (-11945, -47940, 3400);
  random_dist = randomintrange(2000, 4000);
  var_47a8bf3b386be5a5 = randomint(360);
  x = center_point[0] + random_dist * cos(var_47a8bf3b386be5a5);
  y = center_point[1] + random_dist * sin(var_47a8bf3b386be5a5);
  z = 4000;
  namespace_7161222aac9ca916::chopper_movetolocation((x, y, z), 1, (0, 0, 0));
  self waittill(#"near_goal");
}

function function_5a4d67a3b86998b() {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"state_change");
  self clearlookatent();
  self.var_b1e200832fd554ae = 1;
  self.var_49696bc140d789dc = 1;
}

function function_a56bb82d86720824() {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"state_change");
  self clearlookatent();
  function_dd1f33638eed1c98(1);
  function_f1cfa9d9656a9a34();
}

function private function_f1cfa9d9656a9a34() {
  thread function_6f77f392c7cd923f();
  wait 5;
  level.var_966950a5c19422d = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.var_9f517cd4839d8ab2, 1, 1, 1, 1);
  level.var_ce7c1527cf145710 = 0;
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_966950a5c19422d, &function_2b56d64e18cd9100, self);
  level utility::flag_wait("flag_reinforcement_spawn_completed");
  level utility::flag_clear("flag_reinforcement_spawn_completed");
  requestdata = function_9b649316adcccbaa(level.var_966950a5c19422d);

  if(requestdata.ai) {
    var_39df1bf293efdad7 = arraycopy(requestdata.ai);

    while(var_39df1bf293efdad7.size > 0) {
      foreach(agent in var_39df1bf293efdad7) {
        if(agent.health < 1) {
          var_39df1bf293efdad7 = arrayremove(var_39df1bf293efdad7, agent);
        }
      }

      if(var_39df1bf293efdad7.size <= 2 && !level.var_ce7c1527cf145710) {
        foreach(agent in var_39df1bf293efdad7) {
          agent thread namespace_56c17948148b183f::player_seek_enable();
        }

        level.var_ce7c1527cf145710 = 1;
      }

      waitframe();
    }
  }

  self notify(#"hash_e680b406256730f5");
  level utility::flag_set("flag_reinforcement_over");
  self vehicle_setspeed(self.originalspeed, self.originalaccel);
  self.currentstate = "bombing_run";
  self.canreposition = 1;
  self notify(#"state_change");
}

function function_37352202e33dfe63() {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"state_change");
  topspeed = 100;
  accel = 50;
  decel = 5;
  self clearlookatent();
  var_e4d34722482ef2c3 = function_1262e0433f4a5e47();
  var_ec80b561407f6c95 = utility::spawn_script_origin(var_e4d34722482ef2c3.endpoint);
  function_dd1f33638eed1c98(0);
  self setlookatent(var_ec80b561407f6c95);
  namespace_7161222aac9ca916::chopper_movetolocation(var_e4d34722482ef2c3.startpoint, 1, (0, 0, 0));
  waittime = 1;

  foreach(var_1d3f9e00c21b18e4 in var_e4d34722482ef2c3.var_336c019a00ba8f41) {
    utility::delaythread(waittime, &function_ea9aca52fed0b7dc, var_1d3f9e00c21b18e4);
    waittime++;
  }

  level notify(#"hash_e2db2c6c80297263");
  wait 2;
  self vehicle_setspeed(topspeed, accel, decel);
  thread namespace_7161222aac9ca916::chopper_movetolocation(var_e4d34722482ef2c3.endpoint, 0, (0, 0, 0));
  childthread function_a6541de05dcea2d(undefined, 0.15, 1, undefined, undefined);
  self waittill(#"near_goal");
  self notify(#"hash_945bed270c8cb369");
  namespace_a3ded3dd139b27f7::function_9cde1a77d22afe7f(self, 0);
  self vehicle_setspeed(self.originalspeed, self.originalaccel);
  self.var_870d2c8a0d634a5e = randomintrange(3, 3);
  function_51d8823629fa8a69();
}

function private function_51d8823629fa8a69() {
  function_dd1f33638eed1c98(1);
  yaw_angle = vectortoyaw(self.origin - (-11945, -47940, 3400));
  yaw_angle = function_63a2ef74ebcc6413(utility::cointoss() ? yaw_angle + 30 : yaw_angle - 30);
  var_eeff182e14d1f972 = 3000;
  var_51f922b14b7c3517 = (0, yaw_angle, 0);
  var_53436ccfa5409a1c = (-11945, -47940, 3400) + anglesToForward(var_51f922b14b7c3517) * var_eeff182e14d1f972;
  var_53436ccfa5409a1c = (var_53436ccfa5409a1c[0], var_53436ccfa5409a1c[1], 4000);
  namespace_7161222aac9ca916::chopper_movetolocation(var_53436ccfa5409a1c, 1, (0, 0, 0));
  self.currentstate = "attack";
  self.var_28183f43f947bb56 = 0;
  self.canreposition = !function_3397c6ad45473a58();

  if(!self.canreposition) {
    self setlookatent(self.threatlist[self.currenttarget].player);
  }
}

function private function_1262e0433f4a5e47() {
  closestspot = self.var_7b942bc84ec34dee;
  closestdistance = 2147483647;

  foreach(var_8ed682f4783c2e6d in self.var_7b942bc84ec34dee) {
    currentdist = distancesquared(self.origin, var_8ed682f4783c2e6d.startpoint);

    if(currentdist < closestdistance) {
      closestspot = var_8ed682f4783c2e6d;
      closestdistance = currentdist;
    }
  }

  return closestspot;
}

function private function_a6541de05dcea2d(target, fire_rate, var_1bd9da94f912c11d, missile_count, var_2d0d9d5a5bf5952f) {
  self endon(#"hash_945bed270c8cb369");
  self endon(#"delete");
  missiletags = ["tag_fx_missiles_right", "tag_fx_rockets_right", "tag_fx_missiles_left", "tag_fx_rockets_left"];
  var_71ffb3b5903d6ac0 = ["fire_missile_4", "fire_missile_4", "fire_missile_1", "fire_missile_1"];

  if(!isDefined(var_1bd9da94f912c11d)) {
    var_1bd9da94f912c11d = getdvarint(@ "hash_dff14fb793279d7b", 0);
  }

  if(!isDefined(missile_count)) {
    missile_count = 2147483647;
  }

  if(!isDefined(fire_rate)) {
    fire_rate = getdvarfloat(@ "hash_2b911cdfac237ef", 0.5);
  }

  num_shots = 0;

  if(var_2d0d9d5a5bf5952f) {
    missile_count = var_2d0d9d5a5bf5952f.size;
  }

  while(num_shots < missile_count) {
    forwardvector = vectornormalize2(anglesToForward(self.angles));
    var_e804f0a5dce2fe2e = length(self vehicle_getvelocity()) * 0.056818;
    forwardoffset = forwardvector * var_e804f0a5dce2fe2e * 3;
    var_614260aaf8f69a08 = self gettagorigin(missiletags[1]) + forwardoffset;
    var_5d88509d1ece9b99 = (var_2d0d9d5a5bf5952f ? var_2d0d9d5a5bf5952f[num_shots] : self gettagorigin(missiletags[1]) + anglesToForward(self.angles + (35, 0, 0)) * 1000) + forwardoffset;
    missileright = weapon_utility::_magicbullet(self.missileweapon, var_614260aaf8f69a08, var_5d88509d1ece9b99, self);
    self setscriptablepartstate(var_71ffb3b5903d6ac0[1], "on", 0);
    num_shots++;

    if(num_shots >= missile_count) {
      break;
    }

    if(var_1bd9da94f912c11d) {
      wait fire_rate;
    }

    forwardvector = vectornormalize2(anglesToForward(self.angles));
    var_e804f0a5dce2fe2e = length(self vehicle_getvelocity()) * 0.056818;
    forwardoffset = forwardvector * var_e804f0a5dce2fe2e * 3;
    var_baece2beb8c3f959 = self gettagorigin(missiletags[3]) + forwardoffset;
    var_8cac471c45ae8448 = (var_2d0d9d5a5bf5952f ? var_2d0d9d5a5bf5952f[num_shots] : self gettagorigin(missiletags[3]) + anglesToForward(self.angles + (35, 0, 0)) * 1000) + forwardoffset;
    var_9fda9c8a137c36fb = weapon_utility::_magicbullet(self.missileweapon, var_baece2beb8c3f959, var_8cac471c45ae8448, self);
    self setscriptablepartstate(var_71ffb3b5903d6ac0[3], "on", 0);
    num_shots++;
    wait fire_rate;
  }
}

function private function_ea9aca52fed0b7dc(origin) {
  marker = spawn("script_model", origin);
  marker setModel("sat_ob_machete_attack_marker");
  marker setscriptablepartstate("target", "on", 1);
  playsoundatpos(origin, "veh_warning_missile_incoming");
  wait 5;
  marker delete();
}

function function_3397c6ad45473a58() {
  var_2f9df7e8d6a3fd99 = arrayrandomize(level.players);

  foreach(player in var_2f9df7e8d6a3fd99) {
    var_b26d3d982589cabb = namespace_7161222aac9ca916::function_15ef53278f060bfe(player);
    var_852fa09935084146 = namespace_7161222aac9ca916::chopper_canseetarget(player);
    var_401412adf638d23c = player::isinlaststand(player);

    if(!var_b26d3d982589cabb && var_852fa09935084146 && !var_401412adf638d23c) {
      namespace_7161222aac9ca916::function_c585f17cc1fba955(player, 420);
      self.currenttarget = player.guid;
      return true;
    }
  }

  return false;
}

function function_dd1f33638eed1c98(value) {
  namespace_cf9a4f547edbca10::function_495220db898177a0(value);

  foreach(player in level.players) {
    if(value) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
      continue;
    }

    player ob_story_mission_utils::function_8461cd72518a3a5b();
  }
}

function private function_f5bb5fcff414095f(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid) {
  if(self.health - damage <= 0) {
    return;
  }

  [[level.vehicles.damagecallback]](inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid);
}

function private function_cf93665547ce031d(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid) {
  if(namespace_7161222aac9ca916::function_bcc82514dd1dd6ff()) {
    if(level.var_9fe4187b1b7cd52e) {
      attacker damagefeedback::updatedamagefeedback("hitimmune", 0, 0);
    }

    return;
  }

  if(attacker == self) {
    return;
  }

  if(1 && objweapon.classname == "rocketlauncher") {
    damage = self.maxhealth * 0.05;

    if(true) {
      penalty = 1 + (level.players.size - 1) / 3;
      damage /= max(penalty, 1);
    }
  }

  if(self.health - damage < self.thresholdhealth) {
    damage = self.health - self.thresholdhealth;
    damage = max(damage, 0);
  }

  [[level.vehicles.damagecallback]](inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid);
}

function private function_d158eacdf2995e22(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2) {
  if(eattacker == level.Capricorn.var_44d8dab742939c6c && objweapon.classname != "rocketlauncher") {
    damagemultiplier = level.players.size > 2 ? 1.5 : 1;
    return (idamage * damagemultiplier);
  }

  return idamage;
}

function private function_6f77f392c7cd923f() {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"state_change");
  self endon(#"hash_e680b406256730f5");
  var_28233ea002ed6c85 = utility::spawn_script_origin((-11945, -47940, 3400));
  self setlookatent(var_28233ea002ed6c85);
  angles = vectortoangles(self.origin - var_28233ea002ed6c85.origin);
  var_55e1678532c0bfc6 = angles[1];
  var_eeff182e14d1f972 = 3000;
  var_28233ea002ed6c85.angles = (0, var_55e1678532c0bfc6, 0);
  var_53436ccfa5409a1c = var_28233ea002ed6c85.origin + anglesToForward(var_28233ea002ed6c85.angles) * var_eeff182e14d1f972;
  var_53436ccfa5409a1c = (var_53436ccfa5409a1c[0], var_53436ccfa5409a1c[1], 5000);
  namespace_7161222aac9ca916::chopper_movetolocation(var_53436ccfa5409a1c, 0, (0, 0, 0), 1);
  self vehicle_setspeed(20);

  while(true) {
    var_55e1678532c0bfc6 = function_63a2ef74ebcc6413(var_55e1678532c0bfc6 + 45);
    var_28233ea002ed6c85.angles = (0, var_55e1678532c0bfc6, 0);
    var_ad902e9721904fb3 = var_28233ea002ed6c85.origin + anglesToForward(var_28233ea002ed6c85.angles) * var_eeff182e14d1f972;
    var_ad902e9721904fb3 = (var_ad902e9721904fb3[0], var_ad902e9721904fb3[1], 5000);
    namespace_7161222aac9ca916::chopper_movetolocation(var_ad902e9721904fb3, 0, (0, 0, 0), 1);
    waitframe();
  }
}

function private function_d4e592c8fb8f46ef(var_e47a9edb8bd5d971, attacker) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"hash_329b7df83eae9ecf");
  var_63497b77519b2635 = false ? var_e47a9edb8bd5d971.var_3a75845dc2e014fb : self.maxhealth * 0.1;
  damage = var_63497b77519b2635 / max(level.players.size, 1);
  function_cf93665547ce031d(attacker, attacker, damage, 0, "MOD_UNKNOWN", attacker.currentweapon, self.origin, undefined, "", 0, 0, "", "tag_origin");
  thread function_39edc5ccd8031679(var_e47a9edb8bd5d971);
}

function private function_39edc5ccd8031679(var_e47a9edb8bd5d971) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"hash_329b7df83eae9ecf");

  if(!var_e47a9edb8bd5d971.hackduration) {
    return;
  }

  self.var_581b660634431be8 = 1;
  self.var_c3c4d711e69d5ab9 = 1;
  wait var_e47a9edb8bd5d971.hackduration * 0.001;
  self.var_c3c4d711e69d5ab9 = 0;
  self.var_581b660634431be8 = 0;
}

function function_9bc266c82649deef() {
  foreach(player in level.players) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_advanced_guild_vtol", self);
    player ob_story_mission_utils::function_e231206f1628d4c6(1);
  }
}

function function_cb1062292dff9b6a() {
  foreach(player in level.players) {
    player ob_story_mission_utils::function_e231206f1628d4c6(1);
  }
}

function function_395ca69e4bd74f7b(damage, max_health) {
  health_frac = self.health / self.maxhealth;

  foreach(player in level.players) {
    if(self.health > 0) {
      player ob_story_mission_utils::function_e231206f1628d4c6(1, health_frac * 100, 100);
      continue;
    }

    player ob_story_mission_utils::function_3b2d60bb28baec16();
  }
}

function function_f6098d122e2499e3(hide) {
  foreach(player in level.players) {
    if(hide) {
      player ob_story_mission_utils::function_3b2d60bb28baec16();
      continue;
    }

    player ob_story_mission_utils::function_8461cd72518a3a5b();
    player ob_story_mission_utils::function_e231206f1628d4c6(0);
  }
}

function function_aec87cf75ef5fbc4() {
  namespace_f2445a4de17ee25::function_316cb76449f3acf7("vtol", &function_d158eacdf2995e22);
  namespace_a3ded3dd139b27f7::chopper_init();
  function_b4e57201bf2904e3();
  var_e8fcf8ac16ac26a9 = utility::getStruct("gunship_roofboss_start", "targetname");
  var_5a7e3e179363b41b = var_e8fcf8ac16ac26a9 namespace_be3150865da9d2f1::get_linked_struct();
  var_27e831c98e50e8f8 = spawnStruct();
  var_27e831c98e50e8f8.var_b2596b0f06a9e7a1 = [];
  var_27e831c98e50e8f8.bossname = "chopper";
  var_27e831c98e50e8f8.var_cb5c81589a3b29d2 = "veh_sat_mil_vtol_ob_gunship_capricorn";
  var_27e831c98e50e8f8.spawned = 0;
  var_27e831c98e50e8f8.activity = self;
  var_27e831c98e50e8f8.var_8c78435105a9f582 = 1;
  var_27e831c98e50e8f8.spawnloc = var_e8fcf8ac16ac26a9.origin;
  var_27e831c98e50e8f8.patrolpath = var_5a7e3e179363b41b;
  var_27e831c98e50e8f8 namespace_a3ded3dd139b27f7::chopper_spawn();
  waitframe();
  var_27e831c98e50e8f8.boss function_9bc266c82649deef();
  objidpoolmanager::returnobjectiveid(var_27e831c98e50e8f8.chopper.objidnum);
  var_27e831c98e50e8f8.chopper setturningability(1);
  var_27e831c98e50e8f8.chopper setyawspeed(250, 100, 50, 0.1);
  var_27e831c98e50e8f8.chopper.spawndata = var_27e831c98e50e8f8;
  vehicle_occupancy::register_instance(var_27e831c98e50e8f8.chopper);
  var_27e831c98e50e8f8.chopper.attackfunc = &function_f49ccfbbc71553fd;
  var_27e831c98e50e8f8.chopper.funcs["bombing_run"] = &function_37352202e33dfe63;
  var_27e831c98e50e8f8.chopper.funcs["animation"] = &function_5a4d67a3b86998b;
  var_27e831c98e50e8f8.chopper.funcs["reinforcement"] = &function_a56bb82d86720824;
  var_27e831c98e50e8f8.chopper.funcs["patrol"] = &function_dd1d8bbc401ca04f;
  var_27e831c98e50e8f8.chopper.damagecallback = &function_cf93665547ce031d;
  var_27e831c98e50e8f8.chopper.flaresreservecount = 0;
  var_27e831c98e50e8f8.chopper function_dd1f33638eed1c98(0);
  var_27e831c98e50e8f8.chopper.var_9bd743060e96497e = 1;
  var_27e831c98e50e8f8.boss.var_39ecac29b0a5f2b = 1;
  var_27e831c98e50e8f8.boss.var_eb1bfd65428b7b41 = 1;
  var_27e831c98e50e8f8.boss.var_359ce29c63efe084 = [0.7, 0.05, 0.02];
  var_27e831c98e50e8f8.boss.minheight = 4250;
  var_27e831c98e50e8f8.boss.var_19a36b17776e8e85 = 1;
  var_27e831c98e50e8f8.boss.var_28183f43f947bb56 = 0;
  var_27e831c98e50e8f8.boss function_614a20fbc0dd7404();
  var_27e831c98e50e8f8.boss.originalspeed = 200;
  var_27e831c98e50e8f8.boss.originalaccel = 75;
  var_27e831c98e50e8f8.boss vehicle_setspeed(var_27e831c98e50e8f8.boss.originalspeed, var_27e831c98e50e8f8.boss.originalaccel);
  var_27e831c98e50e8f8.chopper.missileweapon = makeweapon("sat_vtol_warship_proj_ob_capricorn");
  var_27e831c98e50e8f8.boss utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "veh_sat_mil_vtol_ob_gunship_capricorn");
  utility::registersharedfunc(#"vtol", #"hack", &function_d4e592c8fb8f46ef);
  return var_27e831c98e50e8f8.boss;
}

function function_1da6426434fdf6b() {
  namespace_ce85cc21d0b1c0d8::function_fb53b392296c145c();
  var_f4a3774933a4ada = utility::getStruct("roji_trail_vtol_1", "targetname");
  var_f03913b8805c9127 = spawnStruct();
  var_f03913b8805c9127.start_location = var_f4a3774933a4ada;
  var_f03913b8805c9127.start_location.origin = var_f4a3774933a4ada.origin + (0, 0, 10);
  var_f03913b8805c9127.var_2a47db6ce749f4a9 = namespace_28acf6540b1bc740::function_6e45a2d6c3928441(var_f03913b8805c9127.start_location, %"hash_3de08ee4ce53144f", 1, 1);
  var_f03913b8805c9127.var_2a47db6ce749f4a9 forcenetfieldhighlod(1);
  var_f03913b8805c9127.var_2a47db6ce749f4a9 vehicleshowonminimap(1);
  var_f03913b8805c9127.var_2a47db6ce749f4a9 thread namespace_ce85cc21d0b1c0d8::function_ff5870f68a2a6d1f(1);
  var_f03913b8805c9127.var_2a47db6ce749f4a9 setmaxpitchroll(15, 15);
  var_f03913b8805c9127.var_2a47db6ce749f4a9 setneargoalnotifydist(128);
  var_f03913b8805c9127.var_2a47db6ce749f4a9 setturningability(0.02);
  var_f03913b8805c9127.var_2a47db6ce749f4a9.var_3385081c0a479f21 = 0;
  var_f03913b8805c9127.var_2a47db6ce749f4a9.var_cba0a291b124c7cb = 0;
  var_f03913b8805c9127.var_2a47db6ce749f4a9.heightoffset = (0, 0, 0);
  var_f03913b8805c9127.var_2a47db6ce749f4a9.damagestate = 0;
  var_f03913b8805c9127.var_2a47db6ce749f4a9.var_24954f14e27b448d = 0;
  var_f03913b8805c9127.var_2a47db6ce749f4a9.pathgoaldistance = 256;
  var_f03913b8805c9127.var_2a47db6ce749f4a9.health = 100000;
  var_f03913b8805c9127.var_2a47db6ce749f4a9 thread namespace_28acf6540b1bc740::function_7fb408948b1225e0(var_f4a3774933a4ada.origin, 1, undefined, 1, self.var_2a47db6ce749f4a9.angles[1], 1, 5, 5, undefined, undefined, 1);
  var_f03913b8805c9127.var_2a47db6ce749f4a9.damagecallback = &function_f5bb5fcff414095f;
  var_f03913b8805c9127.var_2a47db6ce749f4a9 setscriptablepartstate("engine", "on_all", 0);
  var_f03913b8805c9127.var_2a47db6ce749f4a9 setscriptablepartstate("thrusters", "horizontal", 0);
  var_f03913b8805c9127.var_2a47db6ce749f4a9 setscriptablepartstate("spotlight", "on_lightcast");
  var_f03913b8805c9127.var_2a47db6ce749f4a9 vehicle_cleardrivingstate();
  var_f03913b8805c9127.var_2a47db6ce749f4a9 function_d2b8ee2e1275daaf(1);
  var_f03913b8805c9127.var_2a47db6ce749f4a9 vehphys_forcekeyframedmotion();
  return var_f03913b8805c9127.var_2a47db6ce749f4a9;
}

function private function_b4e57201bf2904e3() {
  var_5ac598bdbe7b1e66 = level.players.size > 0 ? level.players.size : 1;
  level.var_adaaa86b7b5a18b6 = 10000 * var_5ac598bdbe7b1e66;
  level.var_db391e86c6c1bbc2 = 250;
  level.var_c582f0f1f598788e = 2;
  level.var_da9d0112ff45d16b = 6;
  level.var_1c413c0f520b77a1 = 1000;
  level.var_ef819189ba3c6250 = 15000;
  level.var_1b807c86f79fc8d6 = 32;
  level.var_c15d0d0ad1e767fb = 18;
  level.var_3375c4f7793b4ccb = 8;
  level.var_be17f6f2696e1d1a = 2500;
  level.var_1be27c807e9e9d09 = 5.75;
  level.var_679b2cb4aec6cf81 = 0.7;
  level.var_9275920438b54a87 = 4;
  level.var_9298800438db6aa9 = 4;
  level.var_99790c03689d056 = 1.75;
  level.var_146d94309e2e75bb = 1.2;
  level.var_c915f7191eab3985 = 155;
  level.var_c915f4191eab32ec = 75;
  level.var_c915f5191eab351f = 10;
  level.var_e05429687d6711be = 1;
  level.var_9b32f3255542d1f7 = 12000;
  level.var_89ef72f6589587f0 = 0;
  level.var_99cc0ae0a9c90f54 = 1;
  level.var_a9f499aba9fe4113 = 0;
  level.var_59e1d7f72751378 = 1;
  level.var_6f9c69487979a715 = 1;
  level.var_ac384fdf4664f6cc = 1;
}

function private function_614a20fbc0dd7404() {
  self.var_7b942bc84ec34dee = [];
  self.var_7b942bc84ec34dee[0] = spawnStruct();
  self.var_7b942bc84ec34dee[0].startpoint = (-12355, -51050, 4000);
  self.var_7b942bc84ec34dee[0].endpoint = (-12373, -46100, 4000);
  self.var_7b942bc84ec34dee[0].var_336c019a00ba8f41 = [];
  self.var_7b942bc84ec34dee[0].var_336c019a00ba8f41[0] = (-12400, -48560, 3344);
  self.var_7b942bc84ec34dee[0].var_336c019a00ba8f41[1] = (-12375, -47900, 3344);
  self.var_7b942bc84ec34dee[0].var_336c019a00ba8f41[2] = (-12406, -47250, 3204);
  self.var_7b942bc84ec34dee[4] = spawnStruct();
  self.var_7b942bc84ec34dee[4].startpoint = (-12373, -46100, 4000);
  self.var_7b942bc84ec34dee[4].endpoint = (-12355, -51050, 4000);
  self.var_7b942bc84ec34dee[4].var_336c019a00ba8f41 = [];
  self.var_7b942bc84ec34dee[4].var_336c019a00ba8f41[0] = (-12406, -47250, 3204);
  self.var_7b942bc84ec34dee[4].var_336c019a00ba8f41[1] = (-12375, -47900, 3344);
  self.var_7b942bc84ec34dee[4].var_336c019a00ba8f41[2] = (-12400, -48560, 3344);
  self.var_7b942bc84ec34dee[1] = spawnStruct();
  self.var_7b942bc84ec34dee[1].startpoint = (-11684, -45100, 4000);
  self.var_7b942bc84ec34dee[1].endpoint = (-11651, -50900, 4000);
  self.var_7b942bc84ec34dee[1].var_336c019a00ba8f41 = [];
  self.var_7b942bc84ec34dee[1].var_336c019a00ba8f41[0] = (-11751, -47250, 3204);
  self.var_7b942bc84ec34dee[1].var_336c019a00ba8f41[1] = (-11751, -47900, 3344);
  self.var_7b942bc84ec34dee[1].var_336c019a00ba8f41[2] = (-11751, -48560, 3340);
  self.var_7b942bc84ec34dee[5] = spawnStruct();
  self.var_7b942bc84ec34dee[5].startpoint = (-11651, -50900, 4000);
  self.var_7b942bc84ec34dee[5].endpoint = (-11684, -45100, 4000);
  self.var_7b942bc84ec34dee[5].var_336c019a00ba8f41 = [];
  self.var_7b942bc84ec34dee[5].var_336c019a00ba8f41[0] = (-11751, -48560, 3340);
  self.var_7b942bc84ec34dee[5].var_336c019a00ba8f41[1] = (-11751, -47900, 3344);
  self.var_7b942bc84ec34dee[5].var_336c019a00ba8f41[2] = (-11751, -47250, 3204);
  self.var_7b942bc84ec34dee[2] = spawnStruct();
  self.var_7b942bc84ec34dee[2].startpoint = (-14051, -47508, 4000);
  self.var_7b942bc84ec34dee[2].endpoint = (-10480, -47600, 4000);
  self.var_7b942bc84ec34dee[2].var_336c019a00ba8f41 = [];
  self.var_7b942bc84ec34dee[2].var_336c019a00ba8f41[0] = (-12406, -47570, 3204);
  self.var_7b942bc84ec34dee[2].var_336c019a00ba8f41[1] = (-11760, -47570, 3204);
  self.var_7b942bc84ec34dee[6] = spawnStruct();
  self.var_7b942bc84ec34dee[6].startpoint = (-10480, -47600, 4000);
  self.var_7b942bc84ec34dee[6].endpoint = (-14051, -47508, 4000);
  self.var_7b942bc84ec34dee[6].var_336c019a00ba8f41 = [];
  self.var_7b942bc84ec34dee[6].var_336c019a00ba8f41[0] = (-11760, -47570, 3204);
  self.var_7b942bc84ec34dee[6].var_336c019a00ba8f41[1] = (-12406, -47570, 3204);
  self.var_7b942bc84ec34dee[3] = spawnStruct();
  self.var_7b942bc84ec34dee[3].startpoint = (-10480, -48420, 4000);
  self.var_7b942bc84ec34dee[3].endpoint = (-13804, -48365, 4000);
  self.var_7b942bc84ec34dee[3].var_336c019a00ba8f41 = [];
  self.var_7b942bc84ec34dee[3].var_336c019a00ba8f41[0] = (-11686, -48427, 3344);
  self.var_7b942bc84ec34dee[3].var_336c019a00ba8f41[1] = (-12316, -48420, 3344);
  self.var_7b942bc84ec34dee[7] = spawnStruct();
  self.var_7b942bc84ec34dee[7].startpoint = (-13804, -48365, 4000);
  self.var_7b942bc84ec34dee[7].endpoint = (-10480, -48420, 4000);
  self.var_7b942bc84ec34dee[7].var_336c019a00ba8f41 = [];
  self.var_7b942bc84ec34dee[7].var_336c019a00ba8f41[0] = (-12316, -48420, 3344);
  self.var_7b942bc84ec34dee[7].var_336c019a00ba8f41[1] = (-11686, -48427, 3344);
}

function private function_2b56d64e18cd9100(requestid, activity_instance, agent) {
  level utility::flag_set("flag_reinforcement_spawn_completed");
}