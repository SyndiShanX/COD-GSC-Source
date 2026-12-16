/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_69f4d33d3fd550f5.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using script_5bb3a0801b10adf3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_9713bd8f2cc1f18;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"shattered_shield", &init);
}

function init() {
  utility::registersharedfunc(#"shattered_shield", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"shattered_shield", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"shattered_shield"][rarity];
  self.var_43a0a01206bfed05 = {
    #var_b2d856041e0088e: var_337abaf6a67108d0.var_135e7f2a8ec34fa0, #var_92e8c497b92db5a0: var_337abaf6a67108d0.var_c5aeb1392a7edb29, #var_66a509c947240fab: var_337abaf6a67108d0.var_2ed5df380e92e53e, #var_114df3c95a42cb8b: var_337abaf6a67108d0.var_126ef96728fbd556, #var_e8cfcaf23ff9fded: var_337abaf6a67108d0.var_49f028de4999a2c7, #var_5667a9ac20c8b8bf: var_337abaf6a67108d0.var_b8cad56fb8b9954e, #var_db631abb5e0f18e6: var_337abaf6a67108d0.var_36ae3478f7cf87b2, #var_81f3b7bf3ffade1e: var_337abaf6a67108d0.var_aaa42cd3750b696, #var_88e5812bbeba2168: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_1a78d3f553c27fce, "shatteredShieldSoldierDamage is not defined in skill_shattered_shield bundle"), #zombie_damage: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_c06ab922a8b34828, "shatteredShieldZombieDamage is not defined in skill_shattered_shield bundle"), #do_damage: var_337abaf6a67108d0.var_9237052c1068cfcd, #var_5455b005c974239a: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_5f469a4e24335059, "shatteredShieldStunScriptableState is not defined in skill_shattered_shield bundle"), #scriptable_part: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_2541b904b890264d, "shatteredShieldScriptablePart is not defined in skill_shattered_shield bundle"), #var_b7674fa3a53a67a2: var_337abaf6a67108d0.var_d83f59c6b85f557b, #var_e82c34ebcf237811: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_d95c563e7234c7c9, "shatteredShieldStunPerPlateBreak is not defined in skill_shattered_shield bundle"), #radius: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.shatteredshieldradius, "shatteredShieldRadius is not defined in skill_shattered_shield bundle")
  };
  self.var_43a0a01206bfed05.var_5e243bf66254dc2e = {
    #var_c27a2418f1d8f32d: 1, #aistunduration: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.shatteredshieldstunduration, "shatteredShieldStunDuration is not defined in skill_shattered_shield bundle"), #playersstunduration: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.shatteredshieldstunduration, "shatteredShieldStunDuration is not defined in skill_shattered_shield bundle"), #var_e5ce0701eab1c69c: self.var_43a0a01206bfed05.radius, #source: #"shattered_shield"};
  callback::add("on_armor_break", &function_33f16e46909fa3e5);
  callback::add(#"hash_a359ccbee608ee6f", &function_e64d8a669ca050df);
  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_4d1d462036ca3caf");
  self.var_43a0a01206bfed05 = undefined;

  if(callback::exists("on_armor_break", &function_33f16e46909fa3e5)) {
    callback::remove("on_armor_break", &function_33f16e46909fa3e5);
  }

  if(callback::exists(#"hash_a359ccbee608ee6f", &function_e64d8a669ca050df)) {
    callback::remove(#"hash_a359ccbee608ee6f", &function_e64d8a669ca050df);
  }
}

function private function_80af1b301cc54366() {
  dvar_state = getdvarint(@ "hash_3a672f7274b7c0af", -1);

  if(dvar_state != -1) {
    return dvar_state;
  }

  return self.var_43a0a01206bfed05.var_e82c34ebcf237811;
}

function private function_33f16e46909fa3e5(params) {
  if(self.var_43a0a01206bfed05.var_81f3b7bf3ffade1e) {
    var_217231e4e27f898a = {
      #duration: self.var_43a0a01206bfed05.var_db631abb5e0f18e6, #var_9ac1e827a58377e3: self.var_43a0a01206bfed05.var_e8cfcaf23ff9fded, #id: "shattered_shield_invulnerability"};
    thread utility::callsharedfunc(#"skills", #"hash_f097fe7d59e53293", var_217231e4e27f898a);
  }

  if(self.var_43a0a01206bfed05.var_114df3c95a42cb8b) {
    thread function_242d14352c43a777(params.attacker);
  }
}

function private function_e64d8a669ca050df(params) {
  if(params.var_1ec32d0361c6bb35 == params.var_84abc69dc7f8968d) {
    return;
  }

  if(function_80af1b301cc54366()) {
    var_fa7661a13cc83230 = params.var_1ec32d0361c6bb35 <= 0;
    var_f88c475a941204cc = self.var_43a0a01206bfed05.var_5455b005c974239a;
    var_b3553ee4f2219970 = self.var_43a0a01206bfed05.var_5667a9ac20c8b8bf;
    scriptable_state = var_fa7661a13cc83230 && self.var_43a0a01206bfed05.var_81f3b7bf3ffade1e ? var_b3553ee4f2219970 : var_f88c475a941204cc;
    function_632e884a7470fb29(scriptable_state);
    function_26396ae324269785();
    function_b7674fa3a53a67a2(params.attacker, params.smeansofdeath);
  }

  if(self.var_43a0a01206bfed05.do_damage) {
    potential_targets = getaiarrayinradius(self.origin, self.var_43a0a01206bfed05.radius);
    function_182a75ebef6556ec(self.var_43a0a01206bfed05, potential_targets);
  }
}

function private function_e2ec352106df1af6() {
  waitframe();
  self setclientomnvar("ui_skill_shatteredshield_activated", 0);
}

function private function_26396ae324269785() {
  self setclientomnvar("ui_skill_shatteredshield_activated", 1);
  thread namespace_1737a6b20b5b89c4::function_f3eb76017907e72f(self.var_43a0a01206bfed05.var_5e243bf66254dc2e);
  thread function_e2ec352106df1af6();
}

function private function_b7674fa3a53a67a2(attacker, smeansofdeath) {
  if(!self.var_43a0a01206bfed05.var_b7674fa3a53a67a2) {
    return;
  }

  if(!attacker) {
    return;
  }

  if(utility::ismeleedamage(smeansofdeath)) {
    return;
  }

  thread namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(self.var_43a0a01206bfed05.var_5e243bf66254dc2e, attacker);
}

function private function_632e884a7470fb29(scriptable_state) {
  scriptable_part = self.var_43a0a01206bfed05.scriptable_part;

  if(scriptable_part && scriptable_state) {
    utility::function_32b24db3127bff40(scriptable_part, scriptable_state);
  }
}

function private function_182a75ebef6556ec(data, potential_targets) {
  foreach(target in potential_targets) {
    if(target.team == self.team || target._blackboard.invehicle) {
      continue;
    }

    if(!isalive(target)) {
      utility::callsharedfunc(#"skills", #"hash_1b1f0da753019fa9", #"shattered_shield");
      continue;
    }

    if(target.type == "zombie") {
      target dodamage(data.zombie_damage, target.origin, self, self, undefined, "<explicitweaponnone>");
      continue;
    }

    if(target.type == "human") {
      target dodamage(data.var_88e5812bbeba2168, target.origin, self, self, undefined, "<explicitweaponnone>");
    }
  }
}

function private function_242d14352c43a777(entity) {
  if(function_53cde647e319559a(entity)) {
    player_forward = vectorNormalize(anglesToForward(self getplayerangles(1)));
    var_70f83d0893b6973a = self getEye() + player_forward * self.var_43a0a01206bfed05.var_66a509c947240fab;
    var_7bf66648a3f62aa9 = {
      #var_30d1e904fc7d78db: #"shattered_shield", #cooldown: self.var_43a0a01206bfed05.var_92e8c497b92db5a0, #var_3b55b60765b98d29: [1, 2], #var_37be93f6c213c614: self.var_43a0a01206bfed05.var_b2d856041e0088e, #shitloc: "none", #vpoint: var_70f83d0893b6973a, #idamage: 0, #inflictor: entity, #probability: self.var_43a0a01206bfed05.var_114df3c95a42cb8b, #player: self
    };

    if(utility::issharedfuncdefined(#"skills", #"hash_79530ea7319d30d6")) {
      entity utility::callsharedfunc(#"skills", #"hash_79530ea7319d30d6", var_7bf66648a3f62aa9);
    }
  }
}

function private function_53cde647e319559a(ent) {
  if(!isalive(self) || !isalive(ent) || !isagent(ent)) {
    return false;
  }

  return true;
}