/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d5674d66b32200f.gsc
**********************************************/

#using script_451a85c4240fcc59;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_e75c308a3c565d13;

function private autoexec __init__system__() {
  system::register(#"hash_ff7043b8cc49d13e", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"oil_trap", #"create", &function_fb91e54bc822db5e);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"oil_trap", #"hash_8cebbcca8d2f6a77", &function_8a7187e7bbd2bd94);
}

function function_fb91e54bc822db5e(trap, page = 0) {
  if(page) {
    level.ztron.var_246b28cb2b4b1bc8[level.ztron.var_246b28cb2b4b1bc8.size] = trap;
    return;
  }

  function_1cec8313c0bcfef3(trap, page);
}

function function_8a7187e7bbd2bd94() {
  level.ztron.var_246b28cb2b4b1bc8 = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("oil_trap");

  foreach(trap in traps) {
    function_fb91e54bc822db5e(trap);
  }
}

function function_1cec8313c0bcfef3(trap, var_d8cb42de70d3ce43) {
  hazard = utility::spawn_model(%"t10_zm_oil_trap_full_fxanim", trap.origin, trap.angles);
  hazard setCanDamage(1);
  hazard.maxhealth = 100;
  hazard.health = hazard.maxhealth;
  hazard solid();
  trap.hazard = hazard;
  trap thread function_3085d13d8bce63fc();
}

function private function_530ce0277561a6b() {
  self notify(#"hash_525e6f36470d7ba3");
  self endon(#"hash_525e6f36470d7ba3");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");
  waitframe();

  if(isDefined(self.hazard)) {
    self.hazard delete();
  }

  if(isDefined(self.scriptable)) {
    self.scriptable freescriptable();
  }

  if(isDefined(self.trigger)) {
    self.trigger triggerdisable();
  }
}

function function_3085d13d8bce63fc() {
  self notify(#"hash_fb066fea9e456f21");
  self endon(#"hash_fb066fea9e456f21");
  self endon(#"destroy_hazard");
  thread function_530ce0277561a6b();

  while(true) {
    self.hazard waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, dflags, objweapon);

    if(isDefined(attacker) && damage >= 0) {
      var_3f23721405e49c19 = damage > self.hazard.health ? self.hazard.health : damage;
      namespace_52aba2f352ef9408::function_eb8ba16055d6da7c(attacker, self.hazard, "none", meansofdeath, objweapon, var_3f23721405e49c19, point, undefined, undefined, 0, 0);
    }

    if(self.hazard.health <= 0) {
      self.hazard thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa();
      self.scriptable = spawnscriptable(%"t10_zm_oil_trap_contraption", self.origin, self.angles);
      thread function_57f5c45fbab7529e();
      break;
    }
  }

  trigger = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("oil_trap_trigger_slow", #targetname);
  trigger triggerenable();
  self.trigger = trigger;
  trigger thread function_a98f25d5f136f545(self);
}

function function_57f5c45fbab7529e() {
  self endon(#"destroy_hazard");
  self.scriptable setscriptablepartstate("base", "activate");
  self.scriptable setscriptablepartstate("sound", "pour_on");
  self.scriptable setscriptablepartstate("sound_ground_pool", "sound_on");
  wait 22;
  self.scriptable setscriptablepartstate("base", "cooldown");
  self.scriptable setscriptablepartstate("sound", "pour_off");
  self.scriptable setscriptablepartstate("sound_ground_pool", "sound_off");
  self notify(#"hash_516c46751efb4567");
}

function private function_a98f25d5f136f545(trap) {
  trap endon(#"destroy_hazard");
  trap endon(#"hash_516c46751efb4567");

  while(true) {
    self waittill(#"trigger", ent);

    if(ent.var_3729e99427f12e73 || ent.ztron.boss) {
      continue;
    }

    if(isagent(ent)) {
      ent thread namespace_716664f8e46a5c3f::function_bc65bed6aed12009(3, 0.5);
    }
  }
}