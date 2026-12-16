/****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_wunderbarrage.gsc
****************************************************************************/

#using script_16ea1b94f0f381b3;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\killstreaks\zm_robot_controller.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\damage;

#namespace namespace_fd6e7881c1ce461f;

function autoexec function_98f57e10a268a5f9() {
  level.var_10efc9d9dc11859a = {
    #var_691f31174463458: getdvarfloat(@ "hash_56d60427f7baa14d", 0.1), #var_42215dc2ad353b3d: getdvarfloat(@ "hash_6e0bbf8264c760ec", 0.12), #var_90a40062d8a4ae5d: getdvarfloat(@ "hash_f84a9bab075154a8", 0.15), #var_27626c299c1be510: 0, #is_active: 0, #var_98842084da384dd7: 0, #map_circle: {}
  };
  level.var_10efc9d9dc11859a.defaults = {
    #var_991e405c8748a065: 15000, #var_8e0c26679c09073: 200, #var_7725a85501c8adf: 1, #var_763844b3b672e0c: 0, #var_31e5c2b466a0410e: 1, #var_f9c3b05777df4fb3: getdvarint(@ "hash_3dfdfed394930525", 250) * (getdvarint(@ "hash_b8b2fbd228d1104d", 4) - 2), #var_c6318ece6fa18364: getdvarfloat(@ "hash_33f746b6c707743f", 1.5), #var_2a1b17b60632a51d: getdvarint(@ "hash_b8b2fbd228d1104d", 4), #var_cc48735c9f8faaca: getdvarint(@ "hash_77c45c6824cbaa3f", 5), #var_5e7c18e164f57b3e: getdvarint(@ "hash_a8244137889b4685", 200), #var_6ed34c49f5baf418: getdvarint(@ "hash_3dfdfed394930525", 250), #var_a0ac878e7d67dc58: &function_69bb472459497e90, #var_cf575fe32b17bb8d: 0.75, #var_7dcc0bcf790949c4: 50, #var_44cc186d7e0914d5: []
  };
  level thread function_3c42e1ec41fe441c();
  damage::function_53c615e576394a8e(&function_ca0cba33379a47d6);
  level callback::add("on_zombie_ai_damaged", &function_aa182f086ff4b866);
  level callback::add(#"on_ai_killed_medal", &on_killed_medal);

  level thread function_31ef032d3cc7d0be();
}

function private function_3c42e1ec41fe441c() {
  waitframe();
  var_58ce0e97d79cabbc = utility::getStructArray("robot_rocket_tube");

  foreach(var_68668f1c01bf4127 in var_58ce0e97d79cabbc) {
    level.var_10efc9d9dc11859a.defaults function_16feb079ca810058(var_68668f1c01bf4127);
  }
}

function function_16feb079ca810058(var_22146f9f98ed4dd6) {
  if(isstruct(var_22146f9f98ed4dd6)) {
    var_22146f9f98ed4dd6.angles = (-90, 0, 90);
    var_eb59d196461a2446 = [var_22146f9f98ed4dd6];

    while(isDefined(var_22146f9f98ed4dd6.target)) {
      var_22146f9f98ed4dd6 = utility::getStruct(var_22146f9f98ed4dd6.target);
      var_eb59d196461a2446[var_eb59d196461a2446.size] = var_22146f9f98ed4dd6;
    }

    assert(var_eb59d196461a2446.size == level.var_10efc9d9dc11859a.defaults.var_2a1b17b60632a51d, "<dev string:x24>");
  } else {
    var_22146f9f98ed4dd6 = function_f5f289e5b9bac6bc(var_22146f9f98ed4dd6);
    var_eb59d196461a2446 = [var_22146f9f98ed4dd6];
  }

  self.var_44cc186d7e0914d5[self.var_44cc186d7e0914d5.size] = var_eb59d196461a2446;
}

function private function_f5f289e5b9bac6bc(position) {
  var_bdbfdeec2ff7d4a4 = {
    #angles: (-90, 0, 90), #origin: position
  };
  return var_bdbfdeec2ff7d4a4;
}

function function_a7c497cce084d54f() {
  foreach(var_bdbfdeec2ff7d4a4 in self.var_44cc186d7e0914d5) {
    if(isDefined(var_bdbfdeec2ff7d4a4.var_994fc73dc8d731e9)) {
      var_bdbfdeec2ff7d4a4.var_994fc73dc8d731e9 delete();
    }

    var_bdbfdeec2ff7d4a4.var_2163b1aeec81b9ca delete();
    var_bdbfdeec2ff7d4a4 delete();
  }

  self.var_44cc186d7e0914d5 = [];
}

function function_4da539d788e7778f(var_a7b26daee63d35b3) {
  assert(isfunction(var_a7b26daee63d35b3));
  self.var_a0ac878e7d67dc58 = var_a7b26daee63d35b3;
}

function function_eeab64c5ad43e1ed(var_7a479174b4ae0616 = level.var_10efc9d9dc11859a.defaults, var_95828f99936a3b76, var_bcc67706b1cfd911, var_58814cbf423e1ce5, var_7308e4058fd91ecc) {
  level endon(#"game_ended");
  level notify(#"hash_25e7cd7b02931ba");

  if(!isDefined(var_95828f99936a3b76)) {
    var_95828f99936a3b76 = level.players[0];
  }

  if(!isDefined(var_58814cbf423e1ce5)) {
    var_58814cbf423e1ce5 = [[var_7a479174b4ae0616.var_a0ac878e7d67dc58]](var_7a479174b4ae0616, var_95828f99936a3b76);
  }

  if(!isDefined(var_7308e4058fd91ecc)) {
    var_7308e4058fd91ecc = var_7a479174b4ae0616.var_f9c3b05777df4fb3;
  }

  level notify(#"hash_c26a6ae0c948f76a");

  var_48dc7ab83b4d941a = isDefined(var_bcc67706b1cfd911) ? [var_bcc67706b1cfd911] : var_7a479174b4ae0616.var_44cc186d7e0914d5[randomint(var_7a479174b4ae0616.var_44cc186d7e0914d5.size)];

  if(isfunction(var_7a479174b4ae0616.var_f3a4685889898e41)) {
    var_48dc7ab83b4d941a = var_7a479174b4ae0616[[var_7a479174b4ae0616.var_f3a4685889898e41]]();
  }

  var_36a8951995293d7a = function_1447e58042cd61c6(var_7a479174b4ae0616, var_95828f99936a3b76, var_48dc7ab83b4d941a[0].origin, var_58814cbf423e1ce5);

  if(var_7a479174b4ae0616.var_31e5c2b466a0410e) {
    var_7a479174b4ae0616 thread function_93a8feb1dfa0e052(var_58814cbf423e1ce5, var_7308e4058fd91ecc);
  }

  var_2cfee48077cdfc76 = 0;
  var_7a479174b4ae0616.var_e9163adf66c43255 = 0;
  level.var_10efc9d9dc11859a.var_27626c299c1be510 = 0;
  level.var_10efc9d9dc11859a.is_active = 1;
  level.var_10efc9d9dc11859a.owner = var_95828f99936a3b76;
  level.var_10efc9d9dc11859a.kills = 0;

  while(var_7a479174b4ae0616.var_e9163adf66c43255 < var_7a479174b4ae0616.var_cc48735c9f8faaca * var_7a479174b4ae0616.var_2a1b17b60632a51d) {
    var_2b594ae1ca52c48 = var_48dc7ab83b4d941a.size == 1 ? var_48dc7ab83b4d941a[0] : var_48dc7ab83b4d941a[var_2cfee48077cdfc76];
    landing_pos = var_36a8951995293d7a[var_7a479174b4ae0616.var_e9163adf66c43255];
    function_ca1a296b77ac2411(var_7a479174b4ae0616, var_95828f99936a3b76, var_2b594ae1ca52c48, var_58814cbf423e1ce5, landing_pos);
    var_7a479174b4ae0616.var_e9163adf66c43255++;
    wait randomfloatrange(0.1, 0.2);
    var_2cfee48077cdfc76++;

    if(var_2cfee48077cdfc76 == var_7a479174b4ae0616.var_2a1b17b60632a51d) {
      var_2cfee48077cdfc76 = 0;
      wait var_7a479174b4ae0616.var_c6318ece6fa18364;
    }
  }

  level.var_10efc9d9dc11859a.var_27626c299c1be510 = 1;

  while(level.var_10efc9d9dc11859a.var_98842084da384dd7 > 0) {
    waitframe();
  }

  level.var_10efc9d9dc11859a.is_active = 0;

  if(level.var_10efc9d9dc11859a.kills >= 5) {
    if(level.var_10efc9d9dc11859a.owner && isPlayer(level.var_10efc9d9dc11859a.owner) && isalive(level.var_10efc9d9dc11859a.owner)) {
      namespace_80492c4ac06f8c69::function_a06cc02c493cb1(#"hash_f737622b095ae20e", level.var_10efc9d9dc11859a.owner);
    }
  }

  level.var_10efc9d9dc11859a.kills = 0;
  level.var_10efc9d9dc11859a.owner = undefined;
  level notify(#"hash_6f072cd3f4b76a1f");
}

function function_1447e58042cd61c6(var_7a479174b4ae0616 = level.var_10efc9d9dc11859a.defaults, var_95828f99936a3b76 = level.players[0], var_468233604538850d, var_58814cbf423e1ce5 = [[var_7a479174b4ae0616.var_a0ac878e7d67dc58]](var_7a479174b4ae0616, var_95828f99936a3b76), var_8e5f4ab61d5d66ab = 1) {
  var_36a8951995293d7a = [];
  var_6ed34c49f5baf418 = var_7a479174b4ae0616.var_6ed34c49f5baf418;
  var_5e7c18e164f57b3e = var_7a479174b4ae0616.var_5e7c18e164f57b3e;
  var_cc48735c9f8faaca = var_7a479174b4ae0616.var_cc48735c9f8faaca;
  var_2a1b17b60632a51d = var_7a479174b4ae0616.var_2a1b17b60632a51d;
  var_b9c2ff51e4457cdf = (var_58814cbf423e1ce5[0], var_58814cbf423e1ce5[1], 0);
  var_65430a0be3987929 = (var_468233604538850d[0], var_468233604538850d[1], 0);
  var_a816758614db7a8b = vectorNormalize(var_b9c2ff51e4457cdf - var_65430a0be3987929);
  var_12e01f444f6985a1 = anglestoleft(vectortoangles(var_a816758614db7a8b));
  var_254e6fa9737272de = var_2a1b17b60632a51d % 2 == 0;
  var_3e9b4ad12f11a839 = var_254e6fa9737272de ? var_5e7c18e164f57b3e * 0.5 : 0;
  var_2992976397735c80 = var_8e5f4ab61d5d66ab ? var_a816758614db7a8b : var_12e01f444f6985a1;
  starting_pos = var_58814cbf423e1ce5 + var_2992976397735c80 * var_6ed34c49f5baf418 * -2;
  is_left = var_254e6fa9737272de;
  var_e01c8a0e805afdd1 = {
    #origin: starting_pos
  };

  for(i = 0; i < var_cc48735c9f8faaca; i++) {
    var_c081d63f225e83b6 = var_6ed34c49f5baf418 * i;
    is_left = var_254e6fa9737272de;

    for(idx = 0; idx < var_2a1b17b60632a51d; idx++) {
      if(var_254e6fa9737272de) {
        var_489ef1e6e9ddf8cc = is_left ? var_5e7c18e164f57b3e * idx : var_5e7c18e164f57b3e * idx * -1;

        if(idx == 0 || idx == 1) {
          var_489ef1e6e9ddf8cc += var_3e9b4ad12f11a839;
        } else if(idx % 2 == 0) {
          multiplier = idx / 2 + 0.5;
          var_489ef1e6e9ddf8cc = is_left ? var_5e7c18e164f57b3e * multiplier : var_5e7c18e164f57b3e * multiplier * -1;
        } else {
          multiplier = idx / 2;
          var_489ef1e6e9ddf8cc = is_left ? var_5e7c18e164f57b3e * multiplier : var_5e7c18e164f57b3e * multiplier * -1;
        }
      } else {
        var_489ef1e6e9ddf8cc = is_left ? var_5e7c18e164f57b3e * idx : var_5e7c18e164f57b3e * idx * -1;

        if(idx > 0) {
          if(idx % 2 == 0) {
            multiplier = idx / 2;
            var_489ef1e6e9ddf8cc = is_left ? var_5e7c18e164f57b3e * multiplier : var_5e7c18e164f57b3e * multiplier * -1;
          } else {
            multiplier = (idx + 1) / 2;
            var_489ef1e6e9ddf8cc = is_left ? var_5e7c18e164f57b3e * multiplier : var_5e7c18e164f57b3e * multiplier * -1;
          }
        }
      }

      var_85e5c9177dabe454 = var_8e5f4ab61d5d66ab ? var_a816758614db7a8b : var_12e01f444f6985a1;
      var_f791a8a5ca9c35f6 = var_8e5f4ab61d5d66ab ? var_12e01f444f6985a1 : var_a816758614db7a8b;
      new_origin = var_e01c8a0e805afdd1.origin + var_85e5c9177dabe454 * var_c081d63f225e83b6 + var_f791a8a5ca9c35f6 * var_489ef1e6e9ddf8cc;
      var_674903a9ec146334 = {
        #origin: new_origin
      };
      var_36a8951995293d7a[var_36a8951995293d7a.size] = var_674903a9ec146334;

      is_left = !is_left;
    }
  }

  return var_36a8951995293d7a;
}

function function_ca1a296b77ac2411(var_7a479174b4ae0616 = level.var_10efc9d9dc11859a.defaults, var_95828f99936a3b76 = level.players[0], var_2b594ae1ca52c48 = var_7a479174b4ae0616.var_44cc186d7e0914d5[randomint(var_7a479174b4ae0616.var_44cc186d7e0914d5.size)][0], var_58814cbf423e1ce5 = [[var_7a479174b4ae0616.var_a0ac878e7d67dc58]](var_7a479174b4ae0616, var_95828f99936a3b76), landing_pos = {
  #origin: var_58814cbf423e1ce5
}) {
  var_2b594ae1ca52c48 = var_2b594ae1ca52c48.origin;
  target_pos = landing_pos.origin;

  if(isvector(target_pos)) {
    dist = distance2d(var_2b594ae1ca52c48, target_pos);
    var_cc633b2319430276 = var_7a479174b4ae0616.var_59684fc8ebfb0a2d ?? 5;
    var_4792661724eaaadc = var_7a479174b4ae0616.var_f6dd48944f5ba833 ?? 7;
    traveltime = mapfloat(var_7a479174b4ae0616.var_8e0c26679c09073, var_7a479174b4ae0616.var_991e405c8748a065, var_cc633b2319430276, var_4792661724eaaadc, dist);
    var_525b91f29bde2845 = 25;
    gravity = getdvarfloat(@ "bg_gravity", 800);
    var_767868433d46bb8 = (0, 0, -1 * gravity);
    launch_velocity = (target_pos - 0.5 * var_767868433d46bb8 * squared(traveltime) - var_2b594ae1ca52c48) / traveltime + (0, 0, var_525b91f29bde2845);
    missile = magicgrenademanual("sat_zm_wunderbarrage_missile_proj", var_2b594ae1ca52c48, launch_velocity, traveltime, var_95828f99936a3b76);
    missile setentityowner(var_95828f99936a3b76);
    missile setotherent(var_95828f99936a3b76);
    missile setmagicgrenadecollision(0);
    missile forcenetfieldhighlod(1);
    missile.owner = var_95828f99936a3b76;
    missile utility::delaycall(traveltime * 0.666667, &setmagicgrenadecollision, 1);
    missile setscriptablepartstate("launch", "active", 0);
    missile setscriptablepartstate("trail", "active", 0);
    missile.angles = generateaxisanglesfromforwardvector(launch_velocity, missile.angles);
    missile thread function_4594c3fd58e1f088();
    missile thread function_a6366552f5a4554e();
    missile thread function_f39a2447b698cf95(1, vectortoangles(launch_velocity), gettime(), launch_velocity);
    level.var_10efc9d9dc11859a.var_98842084da384dd7++;
  }
}

function function_380301741164ece8(params) {
  var_7a479174b4ae0616 = params.var_7a479174b4ae0616;
  var_95828f99936a3b76 = params.var_95828f99936a3b76;
  var_bcc67706b1cfd911 = params.var_bcc67706b1cfd911;
  var_58814cbf423e1ce5 = params.var_58814cbf423e1ce5;
  var_7308e4058fd91ecc = params.var_7308e4058fd91ecc;
  function_eeab64c5ad43e1ed(var_7a479174b4ae0616, var_95828f99936a3b76, var_bcc67706b1cfd911, var_58814cbf423e1ce5, var_7308e4058fd91ecc);
}

function private on_killed_medal(params) {
  if(!level.var_10efc9d9dc11859a.is_active) {
    return;
  }

  if(params.sweapon.basename == "sat_zm_wunderbarrage_missile_proj") {
    level.var_10efc9d9dc11859a.kills++;
  }
}

function private function_4594c3fd58e1f088() {
  self endon(#"death");
  self endon(#"hash_67f9d59cdcb60bfe");
  self endon(#"missile_stuck");
  self endon(#"missile_water_impact");
  self endon(#"hash_7419a6ae62fb730b");
  self endon(#"hash_f0d4a2ca833ee95c");
  wait 10;
  thread missile_explode();
}

function private function_a6366552f5a4554e() {
  self endon(#"death");
  self endon(#"hash_67f9d59cdcb60bfe");
  self endon(#"missile_stuck");
  self endon(#"missile_water_impact");
  self endon(#"hash_7419a6ae62fb730b");
  self endon(#"hash_f0d4a2ca833ee95c");
  prevloc = self getorigin();

  while(true) {
    if(!isDefined(prevloc)) {
      prevloc = self getorigin();
      waitframe();
      continue;
    }

    currloc = self getorigin();

    if(!isDefined(currloc)) {
      waitframe();
      continue;
    }

    self.angles = vectortoangles(currloc - prevloc);
    prevloc = currloc;
    waitframe();
  }
}

function private function_f39a2447b698cf95(explosiontype, launchangles, launchtimems, launchvelocity) {
  self endon(#"death");
  self endon(#"hash_f0d4a2ca833ee95c");
  stuckto = function_34c62f2875ff70c8();

  if(explosiontype != 1 && gettime() - launchtimems < self.var_ca5dd26ab39d925b * 1000) {
    self notify(#"hash_f0d4a2ca833ee95c");
    return;
  }

  wait 0.05;
  gravityaccel = -1 * getdvarfloat(@ "bg_gravity", 800);
  traveltime = (gettime() - launchtimems) / 1000;
  impactvelocity = launchvelocity + (0, 0, gravityaccel * traveltime);
  missile_stuck(explosiontype, stuckto, launchangles, impactvelocity);
  self notify(#"hash_7419a6ae62fb730b");
}

function private function_34c62f2875ff70c8() {
  self endon(#"death");
  self endon(#"hash_f0d4a2ca833ee95c");
  impactinfo = killstreak_shared::killstreak_waittillexplode("missile_stuck", "missile_water_impact");
  stuckto = undefined;

  if(isDefined(impactinfo)) {
    if(impactinfo.msg == "missile_stuck") {
      stuckto = impactinfo.param1;
    } else if(impactinfo.msg == "missile_water_impact") {
      self.waterimpact = 1;
    }
  }

  return stuckto;
}

function private missile_stuck(explosiontype, stuckto, launchangles, impactvelocity) {
  angles = undefined;
  forward = vectorNormalize(impactvelocity);
  up = anglestoup(self.angles);
  right = anglestoright(launchangles);

  if(self.waterimpact) {
    up = (0, 0, 1);
  }

  if(abs(vectordot(forward, up)) >= 0.9848) {
    angles = function_fa92cda591b32007(up, right);
  } else {
    angles = function_bfd836141a7179e8(up, forward);
  }

  self.angles = angles;
  thread missile_explode(self.origin, angles, stuckto, self.owner, gettime(), self.streakinfo);
}

function private missile_explode(groundexplodepos, var_1e4591e5c045a586, stuckto, owner, starttime, streakinfo) {
  level endon(#"game_ended");
  self setscriptablepartstate("explode", "active", 1);
  self setscriptablepartstate("visibility", "hide");
  namespace_9d8e359c3b1041e5::function_4e560ec0be671ce3(3);
  level.var_10efc9d9dc11859a.var_98842084da384dd7--;
  self delete();
}

function private function_fa92cda591b32007(up, right) {
  forward = vectorNormalize(vectorcross(up, right));
  right = vectorcross(forward, up);
  return axistoangles(forward, right, up);
}

function private function_bfd836141a7179e8(up, forward) {
  right = vectorNormalize(vectorcross(forward, up));
  forward = vectorcross(up, right);
  return axistoangles(forward, right, up);
}

function private function_93a8feb1dfa0e052(circle_origin, circle_radius) {
  level endon(#"game_ended");
  level.var_10efc9d9dc11859a.map_circle game_utility::questcircle_create("Airstrike", circle_origin, circle_radius);
  level.var_10efc9d9dc11859a.map_circle game_utility::questcircle_showtoall();
  level waittill(#"hash_6f072cd3f4b76a1f");
  level.var_10efc9d9dc11859a.map_circle game_utility::questcircle_delete();
  self.var_e9163adf66c43255 = 0;
}

function private function_98ba5a96d62352c0(origin) {
  marker = spawnscriptable("scriptable_hermes_missile_marker", origin, (0, 0, 0));

  if(isDefined(marker)) {
    marker utility::function_32b24db3127bff40("target", "on");
  }

  return marker;
}

function private function_69bb472459497e90(var_7a479174b4ae0616, var_95828f99936a3b76) {
  level endon(#"game_ended");
  var_95828f99936a3b76 endon(#"death_or_disconnect");
  var_c9af18156aaa96ed = undefined;
  contents = trace::create_contents(0, 1);

  while(!isDefined(var_c9af18156aaa96ed)) {
    trace_start = var_95828f99936a3b76 getcamerathirdperson() ? var_95828f99936a3b76 getcamerathirdpersonorigin() : var_95828f99936a3b76 getvieworigin();
    trace_end = trace_start + anglesToForward(var_95828f99936a3b76 getplayerangles()) * 10000;
    var_595a5c4f00a0b47b = trace::ray_trace(trace_start, trace_end, undefined, contents);
    var_595a5c4f00a0b47b = trace::convert_surface_flag(var_595a5c4f00a0b47b);
    target_position = var_595a5c4f00a0b47b["position"];
    target_normal = var_595a5c4f00a0b47b["normal"];

    if(isDefined(target_position) && var_595a5c4f00a0b47b["surfacetype"] != "surftype_water" && vectordot(target_normal, (0, 0, 1)) > var_7a479174b4ae0616.var_cf575fe32b17bb8d) {
      var_c9af18156aaa96ed = var_7a479174b4ae0616.var_7725a85501c8adf ? getclosestpointonnavmesh(target_position) : target_position;

      cylinder(var_c9af18156aaa96ed, var_c9af18156aaa96ed + target_normal * 3, var_7a479174b4ae0616.var_7dcc0bcf790949c4, (0, 1, 0), 0, 1);

      return var_c9af18156aaa96ed;
    } else {
      if(length(target_normal) > 0) {
        cylinder(target_position, target_position + target_normal * 3, var_7a479174b4ae0616.var_7dcc0bcf790949c4, (1, 0, 0), 0, 1);
      } else {
        sphere(target_position, var_7a479174b4ae0616.var_7dcc0bcf790949c4, (1, 0, 0), 0, 1);
      }
    }

    waitframe();
  }

  assertmsg("<dev string:x80>");
}

function private function_ca0cba33379a47d6(einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir, shitloc, psoffsettime) {
  assert(isPlayer(self));

  if(objweapon.basename == "sat_zm_wunderbarrage_missile_proj") {
    return 0;
  }

  return idamage;
}

function private function_aa182f086ff4b866(params) {
  if(params.objweapon.basename == "sat_zm_wunderbarrage_missile_proj" && self.aicategory != "boss") {
    if(self.aicategory == "special" || self.aicategory == "elite" || self.aicategory == "hvt") {
      var_8d2325a3c1b80415 = level.var_10efc9d9dc11859a.var_691f31174463458;

      if(self.aicategory == "special") {
        var_8d2325a3c1b80415 = level.var_10efc9d9dc11859a.var_90a40062d8a4ae5d;
      } else if(self.aicategory == "elite") {
        var_8d2325a3c1b80415 = level.var_10efc9d9dc11859a.var_42215dc2ad353b3d;
      }

      self dodamage(self.maxhealth * var_8d2325a3c1b80415, self.origin, undefined, undefined, "MOD_EXPLOSIVE", undefined, "torso_upper", undefined, 65536);
      return;
    }

    if(self.magic_bullet_shield) {
      return;
    }

    level callback::callback(#"hash_da250d07463a0a6c", {
      #zombie: self
    });
    self.var_e797f68de73ece4e = "_wunderbarrage";
    namespace_b76ff2659823e89d::function_61b75f09c6601780();
    self kill(params.vpoint, params.eattacker, params.einflictor, params.smeansofdeath, params.objweapon);
  }
}

function function_f1556efc42a99b53() {
  return level.var_10efc9d9dc11859a.is_active == 0;
}

function private function_31ef032d3cc7d0be() {
  devgui::function_9082edeb5db93280("<dev string:xc7>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfb>", "<dev string:x111>", &function_ca1a296b77ac2411);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x127>", "<dev string:x142>", &function_eeab64c5ad43e1ed);
  devgui::function_77df7fe7dd273e10();
}

# /