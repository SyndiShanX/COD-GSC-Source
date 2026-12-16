/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b738847f7dd92e.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_28903b44edf078c7;
#using script_7671571f1806ec9f;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\damage;
#using scripts\mp\mp_agent;
#using scripts\mp\utility\damage_utility;

#namespace namespace_90d86326059fbd12;

function autoexec main() {
  utility::registersharedfunc(#"escort", #"hash_f9d8201518da76c4", &function_407b17cc2abbd132);
  utility::registersharedfunc(#"escort", #"hash_1416e3f64b880e8d", &function_46df076b7ece3d0f);
  utility::registersharedfunc(#"escort", #"hash_b501f4d1d15bdf75", &function_114a1d08d484202b);
  utility::registersharedfunc(#"escort", #"hash_b2d41febe9815cd5", &function_b952f553074e6937);
  utility::registersharedfunc(#"escort", #"hash_20041b95f95e7b68", &function_70f328d8d8d8ad31);
  utility::registersharedfunc(#"escort", #"hash_6edd39baefe275f9", &function_7e69ee4937df3193);
  utility::registersharedfunc(#"escort", #"hash_b26b29f31e71b27a", &function_26b709ed8c293e8);
  utility::registersharedfunc(#"escort", #"hash_b33c46a72a3bd370", &function_daeb0a8bf7fe4186);
}

function function_407b17cc2abbd132(origin, angles, team) {
  if(team == "axis") {
    aitype = "sat_dawg_safeguard_guild";
  } else {
    aitype = "sat_dawg_safeguard";
  }

  ai = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, origin, angles, team);
  return ai;
}

function function_d240f26407b2ae69(taskid) {
  level.var_de0074d9320cc42f[dawg::function_8e41f13f8b7fd338()] = getscriptbundle("dawgaisettings:dawgsettings_mp_dawg_safeguard");
  self.var_128d0f326e6e2418 = level.var_de0074d9320cc42f[dawg::function_8e41f13f8b7fd338()];
  callback::add("on_first_ai_init", &dawg::function_3816177cd7f1739);
  callback::add(#"on_ai_killed", &dawg::function_3da5bc18fd85ec6b);
  self.var_e404556cbd0d36fd = &function_ee4fa57a639fdf53;
  self.var_e8f6b03121a2f56d = [ &function_f1ef6d672b726c75];
  self.var_85111bb9ad8b0dba = [ &function_a95ca15e8d15889b];
  self.var_c5ccf9dff3b5e393 = &dawg::function_9f089068acd13af1;
  self.var_485899a46494a80f = &dawg::function_115a1f5c5af2816d;
  self.allowstrafe = 0;
  self setcanusecover(0);
  self.lookfordoorsalongpath = 1;
  self.var_27b2b7f3e5ca4eb6 = 0;
  self allowvehiclepredictiveragdoll(0);
  self pushplayer(1);
  self enableavoidance(0, 1);
  self setavoidanceradius(100);
  self.var_f9c94f16f6e7c13c = 1;
  self.badplaceawareness = 0;
  self function_2c77f73acbc98a74(1);
  self function_92b65f4d4fed5356(1);

  if(!level.var_1094bbb6422bd39a) {
    self function_90b3ed62e6d125e9(3);
  }

  self.var_7bd2fc702f01b407 = 1;
  self.mode = "DawgSafeguardStoppedMode";
  self.disablearrivals = 1;
  self.var_71dba0bd59e7569b = "sat_dawg_safeguard";
  self.script_team = self.team;
  self function_74b305f055e8341d("metal_thick");
  createthreatbiasgroup("dawg");
  self setthreatbiasgroup("dawg");
  thread function_b75457573b23705b();
  self.var_d1167ce565a3e0d4 = 0;
  self.var_501d6c91a13cab0d = 0;
  self.var_9385a2c5dacdad2a = 1;
  return anim.success;
}

function function_e3304562f513e3b0(taskid) {
  if(self.var_a65b2a1757fc0e25 && !self.var_bac46cd9ef72db23) {
    self.mode = "DawgSafeguardMarchMode";
    return "DawgSafeguardMarchMode";
  }

  self.mode = "DawgSafeguardStoppedMode";
  return "DawgSafeguardStoppedMode";
}

function function_8e4b371cbfa9f9b2(taskid) {
  return anim.success;
}

function function_ed4c0375677527b1(taskid) {
  dawg::function_1a1c4403f9842fea();
  return anim.running;
}

function function_24df8ba59bc2c2fa(taskid) {
  return anim.success;
}

function function_169ccb9fbc37e2b4(taskid) {
  function_ef7375d84421eea4();
  return anim.success;
}

function function_9d2a1492a3b38e57(taskid) {
  if(self.var_a65b2a1757fc0e25 && self.var_d1167ce565a3e0d4 < self.var_a65b2a1757fc0e25.size && self.var_d1167ce565a3e0d4 >= 0) {
    if(distance2dsquared(self.origin, self.var_a65b2a1757fc0e25[self.var_d1167ce565a3e0d4]) < 1225) {
      self.var_501d6c91a13cab0d = self.var_d1167ce565a3e0d4;
      self.var_d1167ce565a3e0d4 += self.var_9385a2c5dacdad2a;
    }
  }

  function_ef7375d84421eea4();

  if(self.var_a65b2a1757fc0e25 && getdvarint(@ "hash_5db66820fb05e65", 0) == 1) {
    function_e9669fd2b2579b02(self.var_a65b2a1757fc0e25, (0.5, 0, 0));

    if(self.var_c748084b6e1c2a6f) {
      sphere(self.var_c748084b6e1c2a6f, 8, (0.9, 0.8, 0.2), 0, 1);
    }
  }

  return anim.running;
}

function function_16846f2545ef7d0(taskid) {
  return anim.success;
}

function function_e832a40305cf881f(taskid) {
  if(self.mode == "DawgSafeguardDisabledMode") {
    return anim.success;
  }

  return anim.failure;
}

function function_117f7cd740883513(taskid) {
  if(isalive(self)) {
    asm::function_7256f5ba459c840b("stun_in");
    utility::function_32b24db3127bff40(#"disabled", #"disabled");
  }

  return anim.success;
}

function function_e9b292873f09d854(taskid) {
  dawg::function_1a1c4403f9842fea();
  return anim.running;
}

function function_d43a433b64a4578b(taskid) {
  if(isalive(self)) {
    asm::function_7256f5ba459c840b("stun_end");
    utility::function_32b24db3127bff40(#"disabled", #"rebooted");
  }

  return anim.success;
}

function function_1255516062212339(duration) {
  attackerlist = [];

  foreach(attackerdata in self.attackerdata) {
    attackerlist[attackerlist.size] = attackerdata.attackerent;
  }

  self notify(#"hash_9c6510e06841e8b6", attackerlist);
  self.mode = "DawgSafeguardDisabledMode";
  self setCanDamage(0);
  wait duration;
  self.mode = "DawgSafeguardStoppedMode";
  self setCanDamage(1);
  self.attackerdata = undefined;
}

function function_e9669fd2b2579b02(path, pathcolor) {
  if(path.size > 0) {
    for(index = 1; index < path.size; index++) {
      line(path[index - 1], path[index], pathcolor, 1, 0, 1);
      sphere(path[index], 5, pathcolor, 0, 1);
    }
  }
}

function function_46df076b7ece3d0f(path, startnode, pathdirection) {
  self.var_a65b2a1757fc0e25 = path;

  if(pathdirection && self.var_9385a2c5dacdad2a != pathdirection) {
    self.var_d1167ce565a3e0d4 += pathdirection;
  }

  self.var_d1167ce565a3e0d4 = startnode ?? self.var_d1167ce565a3e0d4;
  self.var_9385a2c5dacdad2a = pathdirection ?? self.var_9385a2c5dacdad2a;
  self.var_bac46cd9ef72db23 = undefined;
}

function private function_ef7375d84421eea4(path) {
  if(path) {
    function_46df076b7ece3d0f(path);
  }

  var_313a800b52f3c19b = self.var_a65b2a1757fc0e25;

  if(!var_313a800b52f3c19b || var_313a800b52f3c19b.size <= self.var_d1167ce565a3e0d4 || self.var_d1167ce565a3e0d4 < 0) {
    return;
  }

  nextnode = var_313a800b52f3c19b[self.var_d1167ce565a3e0d4];
  prevnode = var_313a800b52f3c19b[self.var_501d6c91a13cab0d];
  var_d5ca5ddc242beb4c = navtrace(prevnode, nextnode, self, 1);
  endpos = var_d5ca5ddc242beb4c["position"];
  endpos = self getclosestreachablepointonnavmesh(endpos, 0);

  if(endpos) {
    if(getdvarint(@ "hash_1ae638cab9d29912", 0) == 0) {
      dawg::function_1a1c4403f9842fea(endpos);
    }
  }
}

function function_114a1d08d484202b() {
  self.var_bac46cd9ef72db23 = 1;
}

function private function_b75457573b23705b() {
  level endon(#"game_ended");
  self endon(#"death");
  waitframe();
  self.var_7ebcfe2aa6620601 = "walk";
  namespace_aafbaa6bf95d91a9::function_a8ce00e0448cb6f0(self.var_7ebcfe2aa6620601);
}

function function_ee4fa57a639fdf53(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon) {
  attackerplayer = isPlayer(eattacker) ? eattacker : eattacker.owner;

  if(mp_agent::is_friendly_damage(self, eattacker, smeansofdeath, sweapon)) {
    return 0;
  }

  if(isPlayer(attackerplayer)) {
    if(isDefined(level.sharedfuncs[#"damage"][#"updatedamagefeedback"])) {
      attackerplayer[[level.sharedfuncs[#"damage"][#"updatedamagefeedback"]]]("hitequip", 0, 0, "hitequip");
    }
  }

  if(level.var_deb9d2b3de25799b && isDefined(level.sharedfuncs[#"killstreak"][#"getmodifieddamageusingdamagetuning"])) {
    data = damage_utility::packdamagedata(eattacker, self, idamage, sweapon, smeansofdeath, einflictor, vpoint, vdir, modelindex, partname, undefined, idflags, undefined, shitloc);
    idamage = self[[level.sharedfuncs[#"killstreak"][#"getmodifieddamageusingdamagetuning"]]](eattacker, sweapon, smeansofdeath, idamage, self.maxhealth, self.var_128d0f326e6e2418.var_9c59609516a7fa81, data);
  }

  damage::addattacker(self, eattacker, einflictor, objweapon, idamage, vpoint, vdir, shitloc, timeoffset, smeansofdeath);

  if(idamage >= self.health) {
    self.health = self.maxhealth;
    idamage = 0;
    thread function_1255516062212339(self.var_e49b62084c9ea3e ?? 15);
  }

  return idamage;
}

function function_f1ef6d672b726c75(dmgstruct) {
  dmgstruct.idamage = function_ee4fa57a639fdf53(dmgstruct.einflictor, dmgstruct.eattacker, dmgstruct.idamage, dmgstruct.idflags, dmgstruct.smeansofdeath, dmgstruct.sweapon, dmgstruct.vpoint, dmgstruct.vdir, dmgstruct.shitloc, dmgstruct.timeoffset, dmgstruct.modelindex, dmgstruct.partname, dmgstruct.objweapon);
  return dmgstruct.idamage;
}

function function_a95ca15e8d15889b(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, stun_fraction, modelindex, partname) {
  data = spawnStruct();
  data.escortent = self;
  callback::callback(#"hash_44831cd44167723d", data);
}

function function_b952f553074e6937(multiplier, pathdirection) {
  if(pathdirection) {
    self.var_9385a2c5dacdad2a = pathdirection;
  }

  var_b3a8de2a35c57053 = self.var_128d0f326e6e2418.walkanimrate * (multiplier ?? 1);
  asm::function_d82cb83c9c260d49(var_b3a8de2a35c57053);
}

function function_70f328d8d8d8ad31(var_96b7236dcc59e372) {
  self.var_e49b62084c9ea3e = var_96b7236dcc59e372;
}

function function_7e69ee4937df3193() {
  if(!self.var_a65b2a1757fc0e25) {
    return;
  }

  return self.var_501d6c91a13cab0d;
}

function function_26b709ed8c293e8() {
  if(!self.var_a65b2a1757fc0e25) {
    return;
  }

  return self.var_d1167ce565a3e0d4;
}

function function_daeb0a8bf7fe4186() {
  if(!self.var_a65b2a1757fc0e25) {
    return false;
  }

  return self.var_501d6c91a13cab0d <= 0 && self.var_9385a2c5dacdad2a < 0 || self.var_501d6c91a13cab0d + 1 >= self.var_a65b2a1757fc0e25.size && self.var_9385a2c5dacdad2a > 0;
}