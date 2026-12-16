/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\active_env\utility.gsc
*************************************************/

#using scripts\mp\common\equipment\ammo_box.gsc;
#using scripts\mp\common\equipment\proximity_alarm.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\damage;

#namespace utility;

function function_9fc28d50a2652cd7(var_2a8e42ed430f1185) {
  if(!isDefined(level.var_ff28e0c14ba90179)) {
    level.var_ff28e0c14ba90179 = [];
  }

  level.var_ff28e0c14ba90179[level.var_ff28e0c14ba90179.size] = var_2a8e42ed430f1185;
  registersharedfunc(#"game", #"registerentincrushzones", &function_f6d2b1924fca249);
  registersharedfunc(#"game", #"unregisterentfromcrushzones", &function_6bff702e28b22a8f);
}

function function_e73b16a1b35af044(var_8f02ffaa7cc7316e) {
  if(!isDefined(level.var_ff28e0c14ba90179)) {
    level.var_ff28e0c14ba90179 = [];
  }

  foreach(var_2a8e42ed430f1185 in var_8f02ffaa7cc7316e) {
    level.var_ff28e0c14ba90179[level.var_ff28e0c14ba90179.size] = var_2a8e42ed430f1185;
  }

  registersharedfunc(#"game", #"registerentincrushzones", &function_f6d2b1924fca249);
  registersharedfunc(#"game", #"unregisterentfromcrushzones", &function_6bff702e28b22a8f);
}

function function_5ca354a4734a1bd8() {
  level endon(#"game_ended");
  self endon(#"hash_316019751c651d01");

  while(true) {
    function_3fcc72db54ef9ce(self);
    waitframe();
  }
}

function function_6949f16f10cfdbee(e_ent) {
  level endon(#"game_ended");
  self endon(#"hash_316019751c651d01");

  while(true) {
    function_91cfc363ac2bb680(self, e_ent);
    waitframe();
  }
}

function function_9074f7fdf422f8e5() {
  self notify(#"hash_316019751c651d01");
}

function function_91cfc363ac2bb680(var_2a8e42ed430f1185, e_ent_touch) {
  if(isDefined(var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64)) {
    foreach(e_ent in var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64) {
      if(isDefined(e_ent) && e_ent istouching(e_ent_touch)) {
        function_a159923982374987(var_2a8e42ed430f1185, e_ent);
      }
    }
  }
}

function function_3fcc72db54ef9ce(var_2a8e42ed430f1185) {
  if(isDefined(var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64)) {
    foreach(e_ent in var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64) {
      if(isDefined(e_ent)) {
        function_a159923982374987(var_2a8e42ed430f1185, e_ent);
      }
    }
  }
}

function private function_a159923982374987(var_2a8e42ed430f1185, e_ent) {
  if(isDefined(var_2a8e42ed430f1185) && isDefined(e_ent)) {
    var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64 = arrayremove(var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64, e_ent);
    e_ent destroy_ent();
  }
}

function function_f6d2b1924fca249(e_ent) {
  if(!(isDefined(e_ent) && isDefined(level.var_ff28e0c14ba90179))) {
    return;
  }

  foreach(var_2a8e42ed430f1185 in level.var_ff28e0c14ba90179) {
    var_d7f6256315a70ff6 = isent(e_ent) && e_ent istouching(var_2a8e42ed430f1185);
    var_f141d3e6c8e83040 = ispointinvolume(e_ent.origin, var_2a8e42ed430f1185);
    var_10e83b2691e13475 = var_d7f6256315a70ff6 || var_f141d3e6c8e83040;

    if(!var_10e83b2691e13475) {
      continue;
    }

    if(!isDefined(var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64)) {
      var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64 = [];
    }

    var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64[var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64.size] = e_ent;
  }
}

function function_6bff702e28b22a8f(e_ent) {
  if(!(isDefined(e_ent) && isDefined(level.var_ff28e0c14ba90179))) {
    return;
  }

  foreach(var_2a8e42ed430f1185 in level.var_ff28e0c14ba90179) {
    if(!isDefined(var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64)) {
      continue;
    }

    var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64 = arrayremove(var_2a8e42ed430f1185.var_d1a9e2ca4ba96c64, [e_ent]);
  }
}

function function_535c706febceeb30(e_attacker, var_ac6bbd197805b70d) {
  level endon(#"game_ended");
  self endon(#"hash_5f80eb6dacae9e86");

  while(true) {
    self waittill(#"trigger", e_ent);
    e_inflictor = self;

    if(!isDefined(var_ac6bbd197805b70d)) {
      e_ent destroy_ent(e_attacker, e_inflictor);
      continue;
    }

    foreach(var_33fe4e3a06b21c77 in var_ac6bbd197805b70d) {
      if(e_ent istouching(var_33fe4e3a06b21c77)) {
        e_ent destroy_ent(e_attacker, e_inflictor);
      }
    }
  }
}

function private destroy_ent(e_attacker, e_inflictor) {
  var_4f976f4af41f874a = [];
  var_4f976f4af41f874a["t10_proximity_alarm"] = &proximity_alarm::proximity_alarm_destroy;
  var_4f976f4af41f874a["t10_semtex_mp"] = &function_fa524d3dc0dd7614;
  var_4f976f4af41f874a["t10_assault_pack_mp"] = &ammo_box::ammobox_destroy;
  var_4f976f4af41f874a["t10_jammer_plantable"] = &function_45a6ecc6462251b8;
  var_4f976f4af41f874a["rc_xd"] = &function_6c7683a1e5bd3d8f;
  var_4f976f4af41f874a["missile_turret"] = &function_a21202b8ca68ee2e;

  if(isDefined(self.var_a21f47f6f7811618)) {
    self[[self.var_a21f47f6f7811618]]();
    return;
  }

  if(isDefined(self.weapon_name) && arraycontains(var_4f976f4af41f874a, self.weapon_name)) {
    self[[var_4f976f4af41f874a[self.weapon_name]]]();
    return;
  }

  if(isDefined(self.streakname) && arraycontains(var_4f976f4af41f874a, self.streakname)) {
    self[[var_4f976f4af41f874a[self.streakname]]]();
    return;
  }

  if(isPlayer(self)) {
    e_player = self;

    if(!isDefined(e_attacker) || e_player.team == e_attacker.team) {
      e_attacker = e_player;
    }

    e_player.var_62a8e010c7611cda = 1;
    damage::addattacker(e_player, e_attacker, undefined, nullweapon(), 0, undefined, undefined, undefined, undefined, "MOD_UNKNOWN");
    e_player kill(self.origin, e_attacker, self, "MOD_CRUSH");
  }
}

function private function_6c7683a1e5bd3d8f() {}

function private function_45a6ecc6462251b8() {}

function private function_fa524d3dc0dd7614() {
  magicgrenademanual(self.weapon_name, self.origin, (0, 0, 0), 0);
  self delete();
}

function private function_a21202b8ca68ee2e() {
  self notify(#"kill_turret");
}

function function_4e5ab2f37bcfee0f(weaponfilter, triggername = "no_equipment_zone", var_96e4374cc59d368d = #script_noteworthy) {
  var_619d6a48f5a56867 = getEntArray(triggername, var_96e4374cc59d368d);

  foreach(var_4f16c60769e4f39a in var_619d6a48f5a56867) {
    var_4f16c60769e4f39a.weaponfilter = weaponfilter;
  }

  callback::callback(#"hash_500e33f5505ca842", {
    #var_619d6a48f5a56867: var_619d6a48f5a56867
  });
}

function function_a2927c1bbf44f0c8(var_54ab98a98b57d4a3, var_9fbf8c91b4222a27, var_84a00ea674f4d7ab, var_dc47444ccdded684) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_3292de529f270916");
  var_cf6eb94f01e66fd6 = self.origin;

  if(var_84a00ea674f4d7ab + var_dc47444ccdded684 > var_9fbf8c91b4222a27) {
    k = var_9fbf8c91b4222a27 / (var_84a00ea674f4d7ab + var_dc47444ccdded684);
    var_84a00ea674f4d7ab *= k;
    var_dc47444ccdded684 *= k;
  }

  var_e1194e2fe89ca514 = var_9fbf8c91b4222a27 - var_84a00ea674f4d7ab - var_dc47444ccdded684;
  var_5323a4602f16195d = 1 / (var_e1194e2fe89ca514 + 0.5 * (var_84a00ea674f4d7ab + var_dc47444ccdded684));
  var_81c2bb4dfe4e0ea7 = var_84a00ea674f4d7ab > 0 ? var_5323a4602f16195d / var_84a00ea674f4d7ab : 0;
  var_fc5fc0a54fda8b4e = (var_dc47444ccdded684 > 0 ? var_5323a4602f16195d / var_dc47444ccdded684 : 0) * -1;
  var_c59cfd70d92bf8c8 = function_6a613af315ab0e4c(0, var_81c2bb4dfe4e0ea7, var_84a00ea674f4d7ab);
  var_c15c4032c5170483 = var_5323a4602f16195d * var_e1194e2fe89ca514;
  var_55b6bc99c3c0dc55 = var_c59cfd70d92bf8c8 + var_c15c4032c5170483;
  var_63e477e32545e2be = gettime();
  var_ddcea53a625e900d = 0;

  while(var_ddcea53a625e900d <= var_9fbf8c91b4222a27) {
    var_ddcea53a625e900d = (gettime() - var_63e477e32545e2be) / 1000;

    if(var_ddcea53a625e900d < var_84a00ea674f4d7ab) {
      var_3471316e3ec32d4a = function_6a613af315ab0e4c(0, var_81c2bb4dfe4e0ea7, var_ddcea53a625e900d);
    } else if(var_ddcea53a625e900d < var_84a00ea674f4d7ab + var_e1194e2fe89ca514) {
      var_678d0228f3f2c387 = var_ddcea53a625e900d - var_84a00ea674f4d7ab;
      var_3471316e3ec32d4a = var_c59cfd70d92bf8c8 + var_5323a4602f16195d * var_678d0228f3f2c387;
    } else {
      var_57c921c39539f5f2 = var_ddcea53a625e900d - var_84a00ea674f4d7ab - var_e1194e2fe89ca514;
      var_3471316e3ec32d4a = var_55b6bc99c3c0dc55 + function_6a613af315ab0e4c(var_5323a4602f16195d, var_fc5fc0a54fda8b4e, var_57c921c39539f5f2);
    }

    var_3471316e3ec32d4a = clamp(var_3471316e3ec32d4a, 0, 1);
    self.origin = vectorlerp(var_cf6eb94f01e66fd6, var_54ab98a98b57d4a3, var_3471316e3ec32d4a);
    waitframe();
  }
}

function private function_6a613af315ab0e4c(var_2daa048adc2c1c03, var_c3b47bc557abe0e9, n_time) {
  n_displacement = var_2daa048adc2c1c03 * n_time + 0.5 * var_c3b47bc557abe0e9 * pow(n_time, 2);
  return n_displacement;
}

function function_6b6c127afa12d17(pivot, point, angles) {
  var_fff3978f38c5be = point;
  var_fff3978f38c5be = function_ca8552b091c9f560(pivot, var_fff3978f38c5be, angles);
  var_fff3978f38c5be = function_ca8553b091c9f793(pivot, var_fff3978f38c5be, angles);
  return var_fff3978f38c5be;
}

function private function_ca8552b091c9f560(pivot, point, angles) {
  point -= pivot;
  s = sin(angles[0]);
  c = cos(angles[0]);
  var_acc646c187d71cee = point[1] * s + point[2] * c;
  point = (point[0] + pivot[0], point[1] + pivot[1], var_acc646c187d71cee + pivot[2]);
  return point;
}

function private function_ca8553b091c9f793(pivot, point, angles) {
  point -= pivot;
  s = sin(angles[1]);
  c = cos(angles[1]);
  var_329c713d8d09c77c = point[0] * c - point[1] * s;
  var_4693408357397735 = point[0] * s + point[1] * c;
  point = (var_329c713d8d09c77c + pivot[0], var_4693408357397735 + pivot[1], point[2] + pivot[2]);
  return point;
}

function function_95d696d596171e4e(source, target, var_993f6ba2c0205452 = 180, maxdistance = 0) {
  distancetotarget = length(target.origin - source.origin);
  vectortotarget = vectorNormalize(target.origin - source.origin);
  sourceforward = anglesToForward(source.angles);
  dot = vectordot(sourceforward, vectortotarget);
  angle = acos(dot);

  if(angle <= var_993f6ba2c0205452 * 0.5 && distancetotarget < maxdistance) {
    if(maxdistance > 0 && distancetotarget < maxdistance) {
      return true;
    } else if(maxdistance === 0) {
      return true;
    }
  }

  return false;
}

function function_44aeb7d4ac101a71(var_2e34ba1a54f6092e = "sc_unresolved_collision") {
  var_6bb93d65b70b4592 = getEntArray(var_2e34ba1a54f6092e, #script_noteworthy);

  foreach(var_570223af4b25d1ed in var_6bb93d65b70b4592) {
    var_570223af4b25d1ed.unresolved_collision_func = &function_9dd19eb4dd4bf00a;
  }

  flag_wait("scriptables_ready");
  var_8eb9aaab7c3da12d = getscriptablearray(var_2e34ba1a54f6092e, #script_noteworthy);

  foreach(var_84f3f7b3403ff6e8 in var_8eb9aaab7c3da12d) {
    var_84f3f7b3403ff6e8.unresolved_collision_func = &function_9dd19eb4dd4bf00a;
  }
}

function function_92ef15feec9f0bc(str_tag = "veh_") {
  flag_wait("scriptables_ready");
  var_fe8457cf1a700ea6 = getscriptablearray("scriptable", #code_classname);

  foreach(scriptable in var_fe8457cf1a700ea6) {
    if(issubstr(scriptable.classname, str_tag)) {
      scriptable.unresolved_collision_func = &function_9dd19eb4dd4bf00a;
    }
  }
}

function private function_9dd19eb4dd4bf00a(hitent, penetration) {}

function function_136bd9aeb8121a6b(var_722754a1d6e8ebe6, var_5da50d0bd99288e6) {
  var_b78a4d168d50058a = vectordot(var_722754a1d6e8ebe6, anglestoright(var_5da50d0bd99288e6));
  var_b78a4e168d5007bd = vectordot(var_722754a1d6e8ebe6, anglestoup(var_5da50d0bd99288e6));
  var_b78a4b168d500124 = vectordot(var_722754a1d6e8ebe6, anglesToForward(var_5da50d0bd99288e6));
  return (var_b78a4d168d50058a, var_b78a4e168d5007bd, var_b78a4b168d500124);
}