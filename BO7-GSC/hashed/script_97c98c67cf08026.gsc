/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_97c98c67cf08026.gsc
*********************************************/

#using script_2b51dca51198db31;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\values;

#namespace namespace_289b48e1e3b92b8d;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_7cfacaf400d62693)) {
    return;
  }

  level.var_7cfacaf400d62693 = 1;
  level callback::add("on_zombie_hermes_spawned", &function_1dd58eaaee33391f);
  level callback::add("new_hermes_phase", &function_7fa20677621ff113);
}

function function_1dd58eaaee33391f(params) {
  val::set("hermes", "trigger_hurt_damage", 0);
  val::set("hermes", "ignore_cleanup", 1);
  self.var_772c1d46c61305f8 = 1;
  self.var_825b17c932865df = 1;
  self.var_15598d8e493afe88 = 1;
  self.var_e85287a13ff33eba = 1;
  self.var_f4fe407b99f5aa39 = 1;
  self.var_1dee334bf7b8a2d9 = 1;
  self.var_dfe404a5b854dd0c = 1;
  self.var_1bc1a37495c8ca04 = 1;
  self.var_bfa7ca2a8740bf7b = 1;
  self.ignore_enemy_count = 1;
  self.var_190f8e8daa83f8c = 1;
  self.var_7ee152b43c7188e1 = 1;
  self.var_5a9c952260ab1cf = 1;
  self.no_powerups = 1;
  self.var_870c37c6f0744773 = &function_5edc9c31b13a0fc7;

  if(self.var_2c7b11c81a3ee3b5["hermes_script_brushmodel"]) {
    damage_utility::function_f03cc5d85cc9cc1d(self.var_2c7b11c81a3ee3b5["hermes_script_brushmodel"], self.team);
  }
}

function private function_7fa20677621ff113(params) {
  phase = params.phase;
  var_28755b2381cf7597 = int(self.var_1a69b6b0a7582d0c[phase - 1] * self.maxhealth);
  self.var_d200801f77f0de0 = var_28755b2381cf7597;
}

function private function_5edc9c31b13a0fc7(pos) {
  zone = zone_manager::function_ac62281be3d43322(pos);

  if(!zone) {
    return false;
  }

  return true;
}