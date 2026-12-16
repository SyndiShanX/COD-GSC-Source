/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3fad5eaeaec2f5d2.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_c4a9fc8e3fd004ac;

function private autoexec __init__system__() {
  system::register(#"hash_380aa5d40a921fab", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"droplight", #"create", &function_507a3c9c1817738b);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"droplight", #"hash_8cebbcca8d2f6a77", &function_9806b1229b190935);
  namespace_c6844df2197438db::function_4ac735395b173fe("droplight_explosion_OS", "evt_ztron_hazard_droplight_explo");
}

function function_507a3c9c1817738b(trap, page = 0) {
  if(page) {
    level.ztron.var_f0eadc2d67dd8591[level.ztron.var_f0eadc2d67dd8591.size] = trap;
    return;
  }

  function_89887d6003a712cc(trap, page);
}

function function_9806b1229b190935() {
  level.ztron.var_f0eadc2d67dd8591 = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("droplight");

  foreach(trap in traps) {
    function_507a3c9c1817738b(trap);
  }
}

function function_89887d6003a712cc(trap, var_d8cb42de70d3ce43) {
  var_4d080f710fb8349e = utility::spawn_model(%"t10_lighting_chandelier_iron_01_double_short_ztron", trap.origin, trap.angles);
  var_4d080f710fb8349e setCanDamage(1);
  var_4d080f710fb8349e.maxhealth = 80;
  var_4d080f710fb8349e.health = var_4d080f710fb8349e.maxhealth;
  var_4d080f710fb8349e solid();
  trap.var_4d080f710fb8349e = var_4d080f710fb8349e;
  vfxscriptable = spawnscriptable("ztron_droplight_vfx", trap.origin + (0, 0, -110), trap.angles);
  vfxscriptable setscriptablepartstate("light", "on");
  trap.vfxscriptable = vfxscriptable;
  var_4d080f710fb8349e thread function_2c587df6e340c28d(trap);
}

function private function_530ce0277561a6b() {
  self notify(#"hash_c0e87b737ab1fc2d");
  self endon(#"hash_c0e87b737ab1fc2d");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");
  waitframe();

  if(isDefined(self.var_4d080f710fb8349e)) {
    self.var_4d080f710fb8349e delete();
  }

  if(isDefined(self.vfxscriptable)) {
    self.vfxscriptable setscriptablepartstate("light", "off");
    self.vfxscriptable freescriptable();
  }
}

function function_2c587df6e340c28d(trap) {
  trap endon(#"destroy_hazard");
  trap thread function_530ce0277561a6b();

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, dflags, objweapon);

    if(isDefined(attacker) && damage >= 0) {
      var_3f23721405e49c19 = damage > self.health ? self.health : damage;
      namespace_52aba2f352ef9408::function_eb8ba16055d6da7c(attacker, self, "none", meansofdeath, objweapon, var_3f23721405e49c19, point, undefined, undefined, 0, 0);
    }

    if(self.health <= 0) {
      if(isDefined(trap.vfxscriptable)) {
        trap.vfxscriptable setscriptablepartstate("light", "off");
        trap.vfxscriptable freescriptable();
      }

      var_6d04013031258c55 = namespace_52aba2f352ef9408::function_3fe38741460a4a49(self.origin, -8);
      traveltime = sqrt((self.origin[2] - var_6d04013031258c55[2] - 160) * 384 * 2 + squared(10)) / 384 - 0.0260417;
      self movegravity((0, 0, 10), traveltime);
      wait traveltime;
      playFX(utility::getfx("ztron_nuke"), var_6d04013031258c55);
      namespace_c6844df2197438db::function_877f67a87f79e14d("droplight_explosion_OS", var_6d04013031258c55);
      function_9490ef10972cc39d(var_6d04013031258c55, 200);

      if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
        namespace_9b1aa3bb57fcf203::drawsphere(var_6d04013031258c55, 180, 3, (1, 0, 0));
      }

      thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(0.1);
      break;
    }
  }
}

function private function_9490ef10972cc39d(origin, radius) {
  aigroup = getaiarrayinradius(origin, radius);
  processed = 0;

  foreach(ai in aigroup) {
    if(ai.ztron.boss) {
      continue;
    }

    ai thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(0.1, undefined, "MOD_ELEMENTAL_ELEC", 0);
    processed++;

    if(processed > 5) {
      processed = 0;
      waitframe();
    }
  }
}