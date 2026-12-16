/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1005a9f8fa0fdb60.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using script_208a12cbcccbfa63;
#using script_2b51dca51198db31;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\utility;
#using scripts\mp\mp_agent_damage;

#namespace namespace_cf0d4e89fe9acb1a;

function function_dac9152f7581d586() {
  function_a09a902e357bbb3a();

  callback::get_template(self.animsetname) callback::add("out_playable_space", &out_playable_space);
  callback::get_template(self.animsetname) callback::add("in_playable_space", &in_playable_space);
  level callback::add(#"hash_1cdd3a0e6dfd9860", &function_8657ac31bba7764d);
}

function init() {
  self.var_cc3b300ea0b9e91d = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f6684b80a03e534b * self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f6684b80a03e534b;
  self.var_4f69a803a59f0bd = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d0b3c06543ce8588 / 100;

  if(!isDefined(self.var_b80666b93897c691)) {
    self.var_b80666b93897c691 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b80666b93897c691;
  }

  if(!isDefined(self.var_a2755b751509465a)) {
    self.var_a2755b751509465a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a2755b751509465a;
  }

  if(!isDefined(self.var_f25455524d1cc27b)) {
    self.var_f25455524d1cc27b = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f25455524d1cc27b;
  }

  if(!isDefined(self.var_8ecd18f1031f8fa9)) {
    self.var_8ecd18f1031f8fa9 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d484a895d442738f * self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d484a895d442738f;
  }

  self.var_48c6225189b2a5d = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_48c6225189b2a5d));
  self.var_c380bb748c9031d6 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_84a0609d2e4d4103;
  self.var_ca89eaa9de14d2a8 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7c5384c27c00f715;
  self.var_bc03d6aab61458e2 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e3a5fe9b47b9dc9f;
  self.var_f5addc86f7bff752 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f5addc86f7bff752;
  thread function_fc196e070f411dbd();
  thread function_22bcae3b6736f765();
  thread function_cd755ff8b5fdea2a();
}

function private function_c360af1f7a0fd893(var_f1fbc291f2430b1e) {
  if(var_f1fbc291f2430b1e) {
    self function_f2df0257c63f229("disable_doorbuy_attack");
    return;
  }

  self function_786bb6aa1b76c7ee("disable_doorbuy_attack", 1);
}

function private out_playable_space(params) {
  function_c360af1f7a0fd893(0);
}

function private in_playable_space(params) {
  function_c360af1f7a0fd893(1);
}

function function_a01977d473c63806(taskid, params) {
  if(self.var_4531cd9cbd33850d && !self.var_67c4480f6a9f6683) {
    self.var_67c4480f6a9f6683 = self.var_4531cd9cbd33850d;
    return anim.success;
  }

  return anim.failure;
}

function private function_fc196e070f411dbd() {
  self endon(#"death");

  while(true) {
    self.var_4531cd9cbd33850d = function_6713c0884510a07f();
    wait 1;
  }
}

function private function_22bcae3b6736f765() {
  self endon(#"death");

  while(true) {
    self waittill(#"doorbuy_attack_requested");
    dir = anglesToForward(self.angles);

    if(self.var_67c4480f6a9f6683) {
      dir = self.var_67c4480f6a9f6683.origin - self.origin;
    }

    self orientmode("face direction", dir);
    asm::function_7256f5ba459c840b("doorbuy_attack_in");
  }
}

function private function_cd755ff8b5fdea2a() {
  self endon(#"death");

  while(true) {
    self waittill(#"doorbuy_attack_launched");
    fire_projectile();
  }
}

function private fire_projectile() {
  if(!isDefined(self)) {
    return;
  }

  startpos = self gettagorigin("tag_spinneret", 1) ?? (0, 0, 0);
  projectile = spawn("script_model", startpos);
  projectile setModel(self.var_80bdd5b7339864bd);
  projectile.owner = self;
  projectile utility::function_32b24db3127bff40("spit", "aerial");
  endpos = self.var_67c4480f6a9f6683.origin;
  distance = distance(startpos, endpos);
  traveltime = distance / 700;
  projectile moveTo(endpos, traveltime);
  utility::delaycall(traveltime, &function_ec9e5191a1a09198, self.var_67c4480f6a9f6683);
  utility::delaycall(traveltime, &function_b85c6ab357fe9bb9, projectile);
  self function_786bb6aa1b76c7ee("doorbuy_attack_time", gettime() + self.var_48c6225189b2a5d);
}

function private function_b85c6ab357fe9bb9(projectile) {
  impactvfx = utility::getfx("loom_cocoon_impact");

  if(impactvfx) {
    playFX(impactvfx, projectile.origin);
  }

  projectile delete();
}

function private function_ec9e5191a1a09198(door) {
  if(isalive(self)) {
    if(self) {
      self.var_67c4480f6a9f6683 = undefined;
    }

    var_d474c6d31c6cdf60 = door function_a90bdac8f11e670a(self);
    var_d474c6d31c6cdf60.isactive = 1;
    self.var_865aafa52f1e6798 = 1;

    while(var_d474c6d31c6cdf60.isactive) {
      wait 0.2;
    }

    door function_4bfa2251cd1776cf(self, var_d474c6d31c6cdf60);
  }
}

function private function_a90bdac8f11e670a(owner) {
  if(!isDefined(level.var_a9f25cfea1b7cf35)) {
    level.var_a9f25cfea1b7cf35 = [];
  }

  var_d474c6d31c6cdf60 = function_f6c006800fdc7b6b(owner);
  var_d474c6d31c6cdf60.var_b80666b93897c691 = owner.var_b80666b93897c691;
  var_d474c6d31c6cdf60.var_a2755b751509465a = owner.var_a2755b751509465a;
  var_d474c6d31c6cdf60.var_f25455524d1cc27b = owner.var_f25455524d1cc27b;
  var_d474c6d31c6cdf60.var_1355a2eee0e45cf0 = 1;
  self.var_452e5f2ace1f3b8f = 1;
  zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin));
  var_d474c6d31c6cdf60.var_2b5852f808241817 = owner.var_4f69a803a59f0bd * zombie_base_health;
  var_d474c6d31c6cdf60.maxhealth = 100000000;
  var_d474c6d31c6cdf60.health = var_d474c6d31c6cdf60.maxhealth;
  var_d474c6d31c6cdf60.team = owner.team;
  var_d474c6d31c6cdf60.var_a075da6848fb726e = owner.var_f5addc86f7bff752;
  damage_utility::function_f03cc5d85cc9cc1d(var_d474c6d31c6cdf60, var_d474c6d31c6cdf60.team);
  var_d474c6d31c6cdf60 setCanDamage(1);
  var_d474c6d31c6cdf60 thread function_1705c8c3a75c1af4();
  level.var_a9f25cfea1b7cf35[level.var_a9f25cfea1b7cf35.size] = var_d474c6d31c6cdf60;
  thread function_396a8eceb0dc31d5(var_d474c6d31c6cdf60);
  var_d474c6d31c6cdf60 thread function_91f9ab975bf0f360(owner);
  return var_d474c6d31c6cdf60;
}

function private function_4bfa2251cd1776cf(owner, var_d474c6d31c6cdf60) {
  self notify(#"hash_1e0a565333aad56b");
  var_d474c6d31c6cdf60 notify(#"hash_1e0a565333aad56b");
  var_d474c6d31c6cdf60.var_1355a2eee0e45cf0 = 0;
  var_d474c6d31c6cdf60 setCanDamage(0);
  damage_utility::function_b84e11c8ca9801fe(var_d474c6d31c6cdf60, var_d474c6d31c6cdf60.team);
  var_d474c6d31c6cdf60 utility::function_32b24db3127bff40("door", "explode");
  level.var_a9f25cfea1b7cf35 = arrayremove(level.var_a9f25cfea1b7cf35, var_d474c6d31c6cdf60);
  self.var_452e5f2ace1f3b8f = 0;
  waitframe();
  var_d474c6d31c6cdf60 delete();
}

function private function_1705c8c3a75c1af4() {
  self notify(#"hash_da234d104c05d5a6");
  self endon(#"hash_da234d104c05d5a6");
  self endon(#"hash_1e0a565333aad56b");
  self.elementalweakness["fire"] = 1;

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(!isDefined(objweapon)) {
      objweapon = level.weaponnone;
    }

    element = zombie_damage::get_element(objweapon, attacker, meansofdeath);
    dmgstruct = zombie_damage::function_a587aa40426102e2(inflictor, attacker, damage, idflags, meansofdeath, objweapon, point, direction_vec, undefined, undefined, undefined, undefined, objweapon);
    dmgstruct.idamage = damage;
    var_af3132f85e42f52 = utility::callsharedfunc(#"zombie_loom", #"hash_46c84f4e79aa1b36", dmgstruct);
    var_1f9094aa868e0513 = dmgstruct.var_11e45b42fe0bdb00;

    if(var_1f9094aa868e0513) {
      damage = var_af3132f85e42f52;
    }

    if(!var_1f9094aa868e0513) {
      dmgstruct.idamage = zombie_damage::function_881dfa87252ee0ea(dmgstruct);
      damage = zombie_damage::function_cef159ba09a96f98(dmgstruct);

      if(!var_1f9094aa868e0513 && !isDefined(self.var_b80666b93897c691[objweapon.var_25b0062cbe4d9c99]) && element != "fire" && meansofdeath != "MOD_MELEE") {
        damage *= self.var_f25455524d1cc27b;
      }

      if(element == "fire") {
        damage *= self.var_a2755b751509465a;
      }
    }

    self.var_2b5852f808241817 -= int(damage);
    var_c57ed7c52106c0f3 = 0;

    if(self.var_2b5852f808241817 <= 0) {
      var_c57ed7c52106c0f3 = 1;
    }

    if(isPlayer(attacker)) {
      attacker namespace_9d8e359c3b1041e5::updatehitmarker_sharedfunc("standard", var_c57ed7c52106c0f3);

      if(mp_agent_damage::function_e7d118eb7b017fa4()) {
        namespace_9d8e359c3b1041e5::displaydamagenumber_sharedfunc(attacker, self, "none", meansofdeath, objweapon, int(damage), point, 0, element, 0, 0);
      }
    }

    if(var_c57ed7c52106c0f3) {
      self.isactive = 0;
    }
  }
}

function private function_91f9ab975bf0f360(owner) {
  self notify(#"hash_c077ce20390ec859");
  self endon(#"hash_c077ce20390ec859");
  self endon(#"hash_1e0a565333aad56b");
  var_2ffc92cd0bdd7d8f = owner.var_8ecd18f1031f8fa9;
  owner waittill(#"death");
  pos = owner.origin;

  if(self.origin && pos && distancesquared(self.origin, pos) < var_2ffc92cd0bdd7d8f) {
    self.isactive = 0;
  }
}

function private function_f6c006800fdc7b6b(var_cf9a789caf7b3e13) {
  origin = self.var_6e3d63e00067b9b2;

  if(!isDefined(origin)) {
    origin = self.origin;
  }

  angles = self.var_65eb18e0b657e598;

  if(!isDefined(angles)) {
    angles = self.angles;
  }

  halfsize = (0, 0, 0);

  if(self.var_c582b88cb411c8fe == "doorbuy_small") {
    model = var_cf9a789caf7b3e13.var_c380bb748c9031d6;
    var_52bac88688424761 = (0, 0, 48);
    halfsize = (8, 56, 48);
  } else if(self.var_c582b88cb411c8fe == "doorbuy_medium") {
    model = var_cf9a789caf7b3e13.var_ca89eaa9de14d2a8;
    var_52bac88688424761 = (0, 0, 120);
    halfsize = (8, 88, 120);
  } else if(self.var_c582b88cb411c8fe == "doorbuy_large") {
    model = var_cf9a789caf7b3e13.var_bc03d6aab61458e2;
  }

  var_d474c6d31c6cdf60 = spawn("script_model", origin);
  var_d474c6d31c6cdf60 setModel(model);
  var_d474c6d31c6cdf60.angles = angles;
  var_d474c6d31c6cdf60.var_b196c5e6da89bfe8 = var_52bac88688424761;
  var_d474c6d31c6cdf60.halfsize = halfsize;
  var_d474c6d31c6cdf60.center = (var_d474c6d31c6cdf60.origin[0], var_d474c6d31c6cdf60.origin[1], var_d474c6d31c6cdf60.origin[2] + halfsize[2]);
  return var_d474c6d31c6cdf60;
}

function private function_396a8eceb0dc31d5(var_d474c6d31c6cdf60) {
  triggers = [];

  foreach(interact in self.var_fc824b622a52db8d) {
    trigger = spawn("noent_volume_trigger_brushmodel", interact.origin, 0, interact);
    trigger::makeenterexittrigger(trigger, &function_9b3dc97a097eab75, &function_d1a827af246b35ab, undefined, undefined, undefined, var_d474c6d31c6cdf60);
    triggers[triggers.size] = trigger;
  }

  self waittill(#"hash_1e0a565333aad56b");

  foreach(trigger in triggers) {
    trigger triggerdisable();
    trigger trigger::function_29686027a52afd93(self);
    trigger delete();
  }
}

function private function_9b3dc97a097eab75(ent, door, payload) {
  if(isai(ent) && ent.animsetname != "zombie_loom" && ent.animsetname != "zombie_vermin") {
    thread function_985f50707c549269(payload);
  }
}

function private function_d1a827af246b35ab(ent, door, payload) {
  if(isai(ent) && ent.animsetname != "zombie_loom" && ent.animsetname != "zombie_vermin") {
    self notify(#"hash_9adbc9a2d8ea53a2");
  }
}

function private function_985f50707c549269(var_d474c6d31c6cdf60) {
  self notify(#"hash_71a53e376288f395");
  self endon(#"hash_71a53e376288f395");
  var_d474c6d31c6cdf60 endon(#"hash_1e0a565333aad56b");
  self endon(#"hash_9adbc9a2d8ea53a2");
  self endon(#"death");

  while(var_d474c6d31c6cdf60.isactive) {
    if(self istouching(var_d474c6d31c6cdf60)) {
      effect_slow::slow("webbed_wall", var_d474c6d31c6cdf60.var_a075da6848fb726e, 0.75, var_d474c6d31c6cdf60, &function_c56003a2409a610d);
      utility::function_32b24db3127bff40("y_mod", "web_on");
    }

    wait 0.25;
  }
}

function private function_c56003a2409a610d(...) {
  if(self) {
    utility::function_32b24db3127bff40("y_mod", "off");
  }
}

function private function_6713c0884510a07f() {
  forward = anglesToForward(self.angles);

  foreach(var_8e7a0ec3ea433545 in level.var_22c88164c67477ae) {
    if(!var_8e7a0ec3ea433545.s_doorbuy.var_82e5b92a84918d29) {
      continue;
    }

    if(var_8e7a0ec3ea433545.var_452e5f2ace1f3b8f) {
      continue;
    }

    center = var_8e7a0ec3ea433545.origin;
    var_6e65cd2002f7c34c = center - self.origin;

    if(getdvarint(@ "hash_9e1fdc180739ee2e", 0) > 0) {
      sphere(center, 5, undefined, undefined, 60);
    }

    if(isent(var_8e7a0ec3ea433545) && self.var_cc3b300ea0b9e91d > vectordot(var_6e65cd2002f7c34c, var_6e65cd2002f7c34c)) {
      if(vectordot(var_6e65cd2002f7c34c, forward) < 0) {
        if(var_8e7a0ec3ea433545.var_20d670c166c6293c && level.var_cd93870ee4d04f72[var_8e7a0ec3ea433545.var_20d670c166c6293c]) {
          continue;
        }

        return var_8e7a0ec3ea433545;
      }
    }
  }
}

function private function_8657ac31bba7764d(params) {
  radius = 60;

  if(params.bundle.var_e49e62c5ddf71be1.triggerradius && params.bundle.var_394db5a246de59ce.triggerradius) {
    radius = params.bundle.var_e49e62c5ddf71be1.triggerradius + params.bundle.var_394db5a246de59ce.triggerradius;
  }

  radiussqrd = radius * radius;
  grenadepos = params.grenade.origin;

  foreach(var_d474c6d31c6cdf60 in level.var_a9f25cfea1b7cf35) {
    if(!var_d474c6d31c6cdf60) {
      continue;
    }

    if(distancesquared(var_d474c6d31c6cdf60.center, grenadepos) > 90000) {
      continue;
    }

    closestpoint = math::function_1243a6cc6a030f2a(grenadepos, var_d474c6d31c6cdf60.center, var_d474c6d31c6cdf60.halfsize, var_d474c6d31c6cdf60.angles);

    if(distancesquared(grenadepos, closestpoint) <= radiussqrd) {
      if(utility::issharedfuncdefined(#"molotov", #"hash_42699d8a779042f6")) {
        var_d474c6d31c6cdf60 thread[[utility::getsharedfunc(#"molotov", #"hash_42699d8a779042f6")]](params.bundle.var_f81d0343e92b24c6 ?? 6, self, params.grenade, params.grenade);
      }
    }
  }
}

function function_a09a902e357bbb3a() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a>", "<dev string:x49>", &function_b06928ed2e0350a8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x57>", "<dev string:x65>", &function_e494314967f8f15a);
  devgui::function_77df7fe7dd273e10();
}

function private function_b06928ed2e0350a8() {
  devgui::function_3f8a26ec96988e80("<dev string:x71>", @ "hash_9e1fdc180739ee2e");
}

function private function_e494314967f8f15a() {
  var_95296ebfef60e3c3 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x84>");

  if(!var_95296ebfef60e3c3) {
    var_95296ebfef60e3c3 = agent_manager::spawn_agent("<dev string:x84>", level.players[0].origin);
  }

  foreach(var_8e7a0ec3ea433545 in level.var_22c88164c67477ae) {
    if(!var_8e7a0ec3ea433545.s_doorbuy.var_82e5b92a84918d29) {
      continue;
    }

    if(var_8e7a0ec3ea433545.var_452e5f2ace1f3b8f) {
      continue;
    }

    var_95296ebfef60e3c3 thread function_ec9e5191a1a09198(var_8e7a0ec3ea433545);
  }
}

# /