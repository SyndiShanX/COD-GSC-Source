/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_16555c1140262e45.gsc
**********************************************/

#using script_61b40095fd0502f0;
#using script_6995a3eb7d571a9f;
#using script_7b1e082b2533e255;
#using scripts\common\trace;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\common\vehicle_compass;
#using scripts\common\vehicle_tracking;
#using scripts\mp\emp_debuff;

#namespace dawg_turret;

function function_32b910e01be89a47(vehicle, xmodel) {
  dawg = self;
  dawg endon(#"death");
  spawndata = {
    #angles: (0, 0, 0), #targetname: vehicle, #vehicletype: vehicle, #modelname: xmodel, #origin: dawg.origin
  };
  faildata = spawnStruct();
  turret = vehicle_tracking::spawn_vehicle(spawndata, faildata);

  if(!turret) {
    assertmsg("<dev string:x24>" + faildata);
    return;
  }

  turret.var_f03df248f063c1c7 = turret gettagorigin("tag_gunner_flash1") - turret.origin;
  turret thread function_1f75ac4ee47c8c3f(dawg);
  turret.dawg = dawg;
  dawg.turret = turret;
  turret.team = dawg.team;
  turret.script_team = dawg.team;
  turret.killcament = dawg.killcament;
  turret.var_8affbb79c07337fb = 0;
  turret.owner = dawg;

  if(turret.team) {
    turret setvehicleteam(turret.team);
  }

  turret setnodeploy(1);
  turret setturretscriptcontrolled(1, 0);
  turret.damagecallback = &function_aa0d3965dc29d54f;
  turret setturrettargetlocalangles(dawg.angles, 0, 1);

  if(dawg.health > 0) {
    turret function_609516267ed6c6b3();
  }

  bundle = self.streakinfo.bundle ?? level.streakglobals.streakbundles["dawg"];

  if(bundle.var_94c8f39d76329f98) {
    dawg emp_debuff::set_apply_emp_callback(&dawg::function_6370ac38d5ee2ad8);
    emp_debuff::add_emp_ent(dawg);
    dawg emp_debuff::set_clear_emp_callback(&dawg::function_2fa2fb155fd9df11);
  }

  turret thread function_670979714216d655(dawg);
}

function function_1f75ac4ee47c8c3f(dawg) {
  waitframe();

  if(self) {
    self linkTo(dawg, "tag_turret_null", (0, 0, 0), (0, 0, 0));
  }
}

function function_a75141665eb9c25d(owner) {
  turret = self.turret;
  turret.owner = owner;
  turret.team = owner.team;
  turret.script_team = owner.team;
  turret.dawg = self;
  turret setotherent(owner);
  turret setvehicleteam(owner.team);
  level notify(#"hash_323ddea58a826636", owner.team, [turret], 1);
  turret enableplayermarks(#"killstreak");
  vehicle_compass::vehicle_show(self.turret);

  if(level.teambased) {
    turret filteroutplayermarks(owner.team);
  } else {
    turret filteroutplayermarks(owner);
  }

  if(self.mode == "inactive") {
    turret function_d9ca94ef39061c53();
  }
}

function function_609516267ed6c6b3() {
  function_d9ca94ef39061c53();
  thread function_a5d5df0778eccb9b();
  thread turret::function_912c602e8d3066fe(0);
  thread turret::function_1210e1b3a51df4a(0);
  turret::function_99ed6a1bb065a301(1);
  utility::function_32b24db3127bff40("behavior", "idle");
}

function function_d9ca94ef39061c53() {
  self notify(#"hash_81a6924aeef76d08");
  turret::function_9a0fa09f3acbc0cd(0);
  self.visibletarget = undefined;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("behavior", "off");
  }
}

function function_1943eb45c441101d() {
  turret::function_99ed6a1bb065a301(0);
}

function function_84db7c188ab0137f() {
  turret::function_99ed6a1bb065a301(1);
}

function function_d226628e33964c39() {
  function_d9ca94ef39061c53();
  self setturrettargetlocalangles((0, 0, 0), 0);
}

function private function_aa0d3965dc29d54f(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid) {
  self.dawg dodamage(damage, point, attacker, inflictor, meansofdeath, objweapon, hitloc);
}

function private function_670979714216d655(dawg) {
  dawg waittill(#"death");

  if(isDefined(self)) {
    vehicle_tracking::delete_vehicle(self);
  }
}

function function_6fde3b7a86fceb16(dawg) {
  var_a6cc0e69a3ee461f = dawg.team == "axis" ? dawg.var_128d0f326e6e2418.var_6a7a70f3ad78ede2 : dawg.var_128d0f326e6e2418.var_a6cc0e69a3ee461f;
  var_1e5b09e7ee3aa1ca = dawg.team == "axis" ? dawg.var_128d0f326e6e2418.var_8c93ab488fd24de5 : dawg.var_128d0f326e6e2418.var_1e5b09e7ee3aa1ca;
  bundle = level.streakglobals.streakbundles["dawg"];

  foreach(model_override in bundle.var_5aec7880d7929a2b) {
    if(getdvarint(model_override.dvarstring, 0)) {
      var_1e5b09e7ee3aa1ca = (dawg.team == "axis" ? model_override.var_8c93ab488fd24de5 : model_override.var_1e5b09e7ee3aa1ca) ?? var_1e5b09e7ee3aa1ca;
      break;
    }
  }

  function_32b910e01be89a47(var_a6cc0e69a3ee461f, var_1e5b09e7ee3aa1ca);
  var_5d9554d97272ef8a = combineanglesinverted(dawg.angles, dawg.turret getturretworldangles(0));
  self.turret setturrettargetlocalangles(var_5d9554d97272ef8a, 0, 1);

  if(dawg.owner && dawg.owner.team) {
    self.turret.owner = dawg.owner;
    self.turret.team = dawg.owner.team;
    self.turret setotherent(dawg.owner);
    self.turret setvehicleteam(dawg.owner.team);
  }

  self.turret utility::function_32b24db3127bff40(#"body_damage", #"heavy");
}

function function_cbd07507a6ea7c13(target, targetpos) {
  if(!target || !isalive(target) || !targetpos) {
    return 0;
  }

  if(distancesquared(self.dawg.origin, target.origin) > self.dawg.var_128d0f326e6e2418.var_43320c63df966406 * self.dawg.var_128d0f326e6e2418.var_43320c63df966406) {
    var_29f7e92317bca10d = function_23e7dcb26e87530a(target);

    if(!var_29f7e92317bca10d || !var_29f7e92317bca10d.var_dac2ec922e3d562f) {
      return 0;
    }
  }

  fov = self.dawg.mode == "sentry" ? self.dawg.var_128d0f326e6e2418.var_747d367c2f7c580b : self.dawg.var_128d0f326e6e2418.var_db96981a1cfe18f6;

  if(!withinfov2d(self.dawg.origin, self.dawg.angles, target.origin, cos(fov / 2))) {
    return 0;
  }

  if(isPlayer(target) && isDefined(target.perks["specialty_blindeye"])) {
    return 0;
  }

  if(!self isturrettargetvalid(target)) {
    return 0;
  }

  if(utility::issharedfuncdefined(#"dawg", #"hash_fb52d96970c127ce")) {
    var_cea7c9868d7b2738 = utility::callsharedfunc(#"dawg", #"hash_fb52d96970c127ce", target);

    if(!var_cea7c9868d7b2738) {
      return 0;
    }
  }

  ignore = target.vehicle ?? target;
  return self vehicle_canturrettargetpoint(targetpos, 1, ignore, self.var_83a435b41bf8a8d6);
}

function function_5127e75d2d0785fc(pos, targetpos, target) {
  if(!pos) {
    pos = self.dawg.origin;
  }

  contents = trace::create_contents(0, 1, 1, 1, 1, 1, 0, 1, 1, 0, 0);
  ignorelist = [self.dawg];
  ignorelist = arraycombine(ignorelist, self.dawg getlinkedchildren(1));

  if(target) {
    ignorelist[ignorelist.size] = target;
    ignorelist = arraycombine(ignorelist, target getlinkedchildren(1));
  }

  targetdir = targetpos - pos;
  dirangles = vectortoangles(targetdir);
  offset = rotatevector(self.var_f03df248f063c1c7, dirangles);
  startpos = pos + (0, 0, 24) + offset;
  endpos = targetpos;
  result = physics_spherecast(startpos, endpos, self.dawg.var_128d0f326e6e2418.var_ab2742213984266a, contents, ignorelist, "physicsquery_any");
  return !result;
}

function private function_a5d5df0778eccb9b() {
  self endon(#"death");
  dawg = self.dawg;
  bundle = level.streakglobals.streakbundles["dawg"];
  dawg endon(#"death");
  self endon(#"hash_81a6924aeef76d08");
  self.var_c4c081ead807080e = gettime() + self.dawg.var_128d0f326e6e2418.var_53a9953f93533 * 1000;
  self.var_bc78abf1e3128c84 = 0;
  self.var_5961ea846473b0bc = 0;
  self.var_83a435b41bf8a8d6 = 0;
  function_832f350dfec1ef64();

  while(true) {
    target = function_f56c3efc95431066();

    if(getdvarint(@ "hash_354af68d1313857f", 0) && self.visibletarget) {
      self.var_83a435b41bf8a8d6 = 1;
    }

    targetpos = function_2670602032fe9baa(target);

    if(function_cbd07507a6ea7c13(target, targetpos)) {
      self setturrettargetEnt(target, targetpos - target.origin, 0);

      if(self.var_83a435b41bf8a8d6 == 0) {
        if(!(self.visibletarget === target)) {
          self function_d143ff6924adc05f(1, 0);
          self.var_bc78abf1e3128c84 = max(self.var_bc78abf1e3128c84, gettime() + function_b3ed6561156c7601(target));

          if(!function_c1b53b55277dc1cb(target) && self getscriptablepartstate("behavior") == "idle") {
            utility::function_32b24db3127bff40("behavior", "minigun_warning");
          }

          function_3a7aa61f352c92bf(target, 0);
        }

        if(self getscriptablepartstate("behavior") != "minigun_warning") {
          utility::function_32b24db3127bff40("behavior", "minigun_aiming");
        }
      } else if(self.var_83a435b41bf8a8d6 == 1) {
        if(!(self.visibletarget === target)) {
          function_3a7aa61f352c92bf(target, 0);
        }

        self function_d143ff6924adc05f(1, 0);

        if(gettime() - function_fc97080ff8390508(target) > self.dawg.var_128d0f326e6e2418.var_eba7e927c5c2c8df * 1000 && function_5127e75d2d0785fc(self.dawg dawg::function_9e69e54edba11c79(), targetpos, target)) {
          self.missiletargetpos = targetpos;
          self.dawg dawg::function_58c0d015f8ec4204();
        }
      }

      self.visibletarget = target;
    } else {
      if(self.visibletarget && !self.missiletargetpos) {
        utility::function_32b24db3127bff40("behavior", "disengaged");
      }

      if(self.missiletargetpos && self.var_83a435b41bf8a8d6 == 1) {
        self setturrettargetvec(self.missiletargetpos, 0);
      } else if(self.dawg.mode == "sentry") {
        if(self getturrettargetEnt(0)) {
          self clearturrettarget(0);
        }
      } else {
        self setturrettargetlocalangles((0, 0, 0), 0);
      }

      self.visibletarget = undefined;
    }

    if(function_f1026959cc5e668e()) {
      if(!self.var_91409da47ef63795) {
        var_13b2c075f2c86e0b = self.dawg asmgetcurrentstate(self.dawg.asmname) == "sentry_mode";

        if(var_13b2c075f2c86e0b) {
          self.var_91409da47ef63795 = 1;
          self.var_bc78abf1e3128c84 = max(self.var_bc78abf1e3128c84, gettime() + function_b3ed6561156c7601(target));
          utility::function_32b24db3127bff40("behavior", "missile_aiming");
          self laseron();

          if(bundle.var_af1c62a26ad1eacf && isPlayer(target)) {
            target playsoundtoplayer(bundle.var_af1c62a26ad1eacf, target);
          }
        }
      }
    } else {
      self laseroff();
      self.missiletargetpos = undefined;
    }

    if(function_3d898a6e6245584()) {
      if(self.var_83a435b41bf8a8d6 == 0) {
        self function_d143ff6924adc05f(0, 0);
        utility::function_32b24db3127bff40("behavior", "firing");
      } else if(self.var_83a435b41bf8a8d6 == 1) {
        function_2338f8b03601f0ce();
        self.var_91409da47ef63795 = undefined;
        utility::function_32b24db3127bff40("behavior", "disengaged");
      }

      function_3a7aa61f352c92bf(self.visibletarget, 1);
      self.var_5961ea846473b0bc = gettime();
    }

    function_b334d4c618e8aa03();

    if(getdvarint(@ "hash_d4ff542145583a4b", 0) == 1) {
      if(self.var_83a435b41bf8a8d6 == 0) {
        self requestfireweapon(0);
      }
    } else if(getdvarint(@ "hash_d4ff542145583a4b", 0) == 2) {
      self function_d143ff6924adc05f(1, 0);
      self.var_c4c081ead807080e = gettime() + 1000;
    }

    wait 0.1;
  }
}

function private function_f56c3efc95431066() {
  if(function_ad45319fa35f9caa()) {
    if(!function_93f102af1ac25c29()) {
      self.var_83a435b41bf8a8d6 = 0;
      return self.dawg dawg::function_3f8db38ff773ac8d();
    }

    if(function_f1026959cc5e668e() || function_b1234368dcc2ced7(self.visibletarget)) {
      return self.visibletarget;
    }

    self.var_83a435b41bf8a8d6 = 1;

    if(gettime() - 0.1 < self.var_c4c081ead807080e) {
      var_dabedd7494abfdc4 = function_70e979d744427e8b();

      if(var_dabedd7494abfdc4) {
        return var_dabedd7494abfdc4;
      }
    }

    enemy = self.dawg dawg::function_3f8db38ff773ac8d();

    if(enemy) {
      if(function_b1234368dcc2ced7(enemy)) {
        if(function_cbd07507a6ea7c13(enemy)) {
          return enemy;
        }
      } else {
        self.var_83a435b41bf8a8d6 = 0;
        return enemy;
      }
    }

    var_dabd3167ce5f93f1 = function_8fc46193ce84982e();

    if(var_dabd3167ce5f93f1) {
      return var_dabd3167ce5f93f1;
    }

    return;
  }

  self.var_83a435b41bf8a8d6 = 0;
  return self.dawg dawg::function_3f8db38ff773ac8d();
}

function private function_2670602032fe9baa(target) {
  if(self.force_target && target.var_e4951b26b66770ee) {
    return target.var_e4951b26b66770ee;
  } else if(isPlayer(target)) {
    return (target gettagorigin("j_spine4", 1) ?? target.origin);
  } else if(isagent(target)) {
    if(target utility::issharedfuncdefined(#"dawg", #"hash_68c0b8ef4583cbb9")) {
      target_loc = target utility::callsharedfunc(#"dawg", #"hash_68c0b8ef4583cbb9");

      if(isDefined(target_loc)) {
        return target_loc;
      }
    }

    if(target.var_1e0c6c188b1cfd56) {
      return target gettagorigin(target.var_1e0c6c188b1cfd56);
    }

    return target getcentroid();
  } else if(target.streakname) {
    return function_793940d5a5b11936(target);
  } else if(target && target gettagorigin("tag_base", 1)) {
    return target gettagorigin("tag_base", 1);
  }

  return target.origin;
}

function private function_793940d5a5b11936(target) {
  var_29f7e92317bca10d = function_23e7dcb26e87530a(target);

  if(var_29f7e92317bca10d) {
    if(var_29f7e92317bca10d.ref == "remote_robot") {
      return (target gettagorigin("j_spine4", 1) ?? target.origin);
    }

    pos = target.origin;

    if(var_29f7e92317bca10d.var_5a2c99b33cbd1274) {
      pos = target getcentroid();
    }

    pos += var_29f7e92317bca10d.zoffset * (0, 0, 1);
    return pos;
  }
}

function private function_b3ed6561156c7601(target) {
  if(self.var_83a435b41bf8a8d6 == 0) {
    targetinfo = function_c1b53b55277dc1cb(target);

    if(getdvarint(@ "hash_74ddabe695e8478", 0)) {
      delay = 0;
    } else if(targetinfo.var_c7c9f000f8a62b38) {
      delay = self.dawg.var_128d0f326e6e2418.var_d28e878d2a0e2811;
    } else if(gettime() - self.var_5961ea846473b0bc < self.dawg.var_128d0f326e6e2418.var_661ea1fdb3b0e70d * 1000) {
      delay = self.dawg.var_128d0f326e6e2418.var_88ee7431f26db99a;
    } else {
      delay = self.dawg.var_128d0f326e6e2418.var_908a4957f43e8a8a;
    }
  } else if(self.var_83a435b41bf8a8d6 == 1) {
    delay = self.dawg.var_128d0f326e6e2418.var_6e93cfb667806276;
  }

  if(self.dawg.var_af81e0df169020e8) {
    delay *= self.dawg.var_af81e0df169020e8;
  }

  return delay * 1000;
}

function function_3d898a6e6245584() {
  if(getdvarint(@ "hash_d4ff542145583a4b", 0) && self.var_83a435b41bf8a8d6 == 1 && self.var_bc78abf1e3128c84 < gettime()) {
    return 1;
  }

  if(self.var_bc78abf1e3128c84 > gettime()) {
    return 0;
  }

  if(self.var_83a435b41bf8a8d6 == 0) {
    return turret::function_d2a9430b5ab39ab1(0);
  } else if(self.var_83a435b41bf8a8d6 == 1) {
    return self.var_91409da47ef63795;
  }

  return 0;
}

function private function_ad45319fa35f9caa() {
  if(self.var_91409da47ef63795) {
    return true;
  }

  return self.var_c7cd9bd2026b2f99 && self.var_c4c081ead807080e && self.var_c4c081ead807080e < gettime() && self function_4a982264b67c1076(1) > 0;
}

function private function_b1234368dcc2ced7(target) {
  return target && distance2dsquared(target.origin, self.dawg.origin) >= self.dawg.var_128d0f326e6e2418.var_5d8f188f4860eb1e * self.dawg.var_128d0f326e6e2418.var_5d8f188f4860eb1e;
}

function function_f1026959cc5e668e() {
  return self.var_83a435b41bf8a8d6 == 1 && self.missiletargetpos;
}

function private function_93f102af1ac25c29() {
  target = self.visibletarget;

  if(function_f1026959cc5e668e()) {
    return true;
  }

  lastseen = function_fc97080ff8390508(target);

  if(lastseen && gettime() - lastseen >= self.dawg.var_128d0f326e6e2418.var_10444dd5203a45b0 * 1000) {
    return false;
  }

  return true;
}

function private function_2338f8b03601f0ce() {
  thread function_fd14050eec2cafe6();
  self fireweapon(1);
}

function private function_fd14050eec2cafe6() {
  self waittill(#"vehicle_turret_fire", index, firebarrel, projectile);
  missile = projectile;

  if(missile) {
    missile.streakinfo = self.streakinfo;
    missile.killcament = self.killcament;

    if(self.visibletarget) {
      missile missile_settargetEnt(self.visibletarget, function_2670602032fe9baa(self.visibletarget) - self.visibletarget.origin);
    } else if(self.missiletargetpos) {
      missile missile_settargetpos(self.missiletargetpos);
    } else {
      missile missile_settargetpos(self.origin);
    }

    function_9eef91098ee1e371(self function_4a982264b67c1076(1));
    self.var_c4c081ead807080e = gettime() + self.dawg.var_128d0f326e6e2418.missilecooldown * 1000;
    self.var_bc78abf1e3128c84 = gettime() + self.dawg.var_128d0f326e6e2418.var_93d81c17f963b491 * 1000;
  }

  self notify(#"missile_fired");
}

function private function_70e979d744427e8b() {
  missileweapon = self getturretweapon(1);
  var_3bdbbc4f8b614402 = getweaponexplosionradius(missileweapon.basename);
  besttarget = undefined;
  var_9ac785c10d59f6ca = 1;
  targetlist = turret::function_59f86fe04b48ff46(1);

  foreach(player in targetlist) {
    if(player.team == self.team) {
      continue;
    }

    if(!function_b1234368dcc2ced7(player)) {
      continue;
    }

    group = player_utility::script_getplayersinradius(player.origin, var_3bdbbc4f8b614402, player.team);

    if(group.size < var_9ac785c10d59f6ca) {
      continue;
    }

    if(group.size == var_9ac785c10d59f6ca && besttarget && distance2dsquared(player.origin, self.origin) > distance2dsquared(besttarget.origin, self.origin)) {
      continue;
    }

    if(!function_cbd07507a6ea7c13(player)) {
      continue;
    }

    besttarget = player;
    var_9ac785c10d59f6ca = group.size;
  }

  return besttarget;
}

function private function_8fc46193ce84982e() {
  killstreaklist = [];

  foreach(killstreak in level.activekillstreaks) {
    if(killstreak.team == self.team) {
      continue;
    }

    killstreaklist[killstreaklist.size] = killstreak;
  }

  foreach(killstreak in killstreaklist) {
    targetpos = function_793940d5a5b11936(killstreak);

    if(targetpos && function_cbd07507a6ea7c13(killstreak, targetpos)) {
      self.var_2e3ef3d421a8ac45 = targetpos;
      return killstreak;
    }
  }
}

function private function_23e7dcb26e87530a(target) {
  if(isPlayer(target) && target.isjuggernaut && killstreaks::function_b5fe8b8e8c5ce798("remote_robot") && target.takedamage) {
    ref = "remote_robot";
  } else if(target.streakname) {
    ref = target.streakname;
  }

  if(self.var_42239aeecd0ca25f.ref == ref) {
    return self.var_42239aeecd0ca25f;
  }

  if(ref) {
    foreach(var_29f7e92317bca10d in self.dawg.var_128d0f326e6e2418.var_2bc63f39aa397507) {
      if(var_29f7e92317bca10d.ref == ref) {
        self.var_42239aeecd0ca25f = var_29f7e92317bca10d;
        return self.var_42239aeecd0ca25f;
      }
    }
  }
}

function private function_9eef91098ee1e371(count) {
  state = "";

  switch (count) {
    case 0:
      state = "zero";
      break;
    case 1:
      state = "one";
      break;
    case 2:
      state = "two";
      break;
    case 3:
      state = "three";
      break;
    default:
      state = "four";
      break;
  }

  utility::function_32b24db3127bff40("missile_count", state);
}

function function_832f350dfec1ef64(var_c7cd9bd2026b2f99) {
  if(self.dawg.var_128d0f326e6e2418.var_c7cd9bd2026b2f99) {
    self.var_c7cd9bd2026b2f99 = var_c7cd9bd2026b2f99 ?? 1;
  }
}

function private function_3a7aa61f352c92bf(target, var_c7c9f000f8a62b38) {
  if(!target) {
    return;
  }

  key = target getentitynumber();

  if(!isDefined(self.var_e700b17ca56d28d2)) {
    self.var_e700b17ca56d28d2 = [];
  }

  self.var_e700b17ca56d28d2[key] = spawnStruct();
  self.var_e700b17ca56d28d2[key].entity = target;
  self.var_e700b17ca56d28d2[key].timestamp = gettime();
  self.var_e700b17ca56d28d2[key].var_c7c9f000f8a62b38 = var_c7c9f000f8a62b38;
}

function private function_c1b53b55277dc1cb(target) {
  if(target) {
    return self.var_e700b17ca56d28d2[target getentitynumber()];
  }

  return;
}

function private function_fc97080ff8390508(target) {
  info = function_c1b53b55277dc1cb(target);
  return info.timestamp ?? gettime();
}

function private function_b334d4c618e8aa03() {
  if(!isDefined(self.var_e700b17ca56d28d2)) {
    self.var_e700b17ca56d28d2 = [];
  }

  foreach(key in getarraykeys(self.var_e700b17ca56d28d2)) {
    targetinfo = self.var_e700b17ca56d28d2[key];

    if(targetinfo.entity == self.visibletarget) {
      continue;
    }

    if(!isalive(targetinfo.entity) || gettime() - targetinfo.timestamp > self.dawg.var_128d0f326e6e2418.var_c613cf7df77793de * 1000) {
      self.var_e700b17ca56d28d2[key] = undefined;
    }
  }
}