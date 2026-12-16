/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5aa0b7e2c0b07987.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\values;

#namespace namespace_35f8b28e85470b2c;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_b721ae262117cb06)) {
    return;
  }

  level.var_b721ae262117cb06 = 1;
  level callback::add("on_zombie_weyward_spawned", &on_zombie_weyward_spawned);
}

function on_zombie_weyward_spawned(params) {
  callback::add("new_weyward_phase", &function_a91d3e8a43ae8814);
  val::set("zombie_weyward", "trigger_hurt_damage", 0);
  val::set("zombie_weyward", "ignore_cleanup", 1);
  val::set("zombie_weyward", "allow_dismember", 0);
  self.var_772c1d46c61305f8 = 1;
  self.var_825b17c932865df = 1;
  self.var_15598d8e493afe88 = 1;
  self.ignore_enemy_count = 1;
  self.var_317816f65dd8fd6c = 2;
  self.var_dfe404a5b854dd0c = 1;
  self.var_1bc1a37495c8ca04 = 1;
  self.var_bfa7ca2a8740bf7b = 1;
  self.var_e85287a13ff33eba = 1;
  self.var_f4fe407b99f5aa39 = 1;
  self.var_1dee334bf7b8a2d9 = 1;
  self.no_powerups = 1;
  self.var_a8fa61d92872fc74 = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.var_190f8e8daa83f8c = 1;
  self.var_7ee152b43c7188e1 = 1;
  self.var_5a9c952260ab1cf = 1;
  self.var_33d9fb83f023e633 = 1;
  self.var_d868f31e16e155ae = 100;
  self.var_6cd3687f6622091c = "j_spineupper";
  callback::add("on_summoned_by_weyward", &on_summoned_by_weyward);
}

function private function_a91d3e8a43ae8814(params) {
  var_28755b2381cf7597 = int(self.var_aebba24aed9f1efd[self.var_96eb4eec60875abc - 1] * self.maxhealth);
  self.var_d200801f77f0de0 = var_28755b2381cf7597;
}

function private on_summoned_by_weyward(params) {
  ent = params.ent;
  assert(ent);
  ent val::set("zombie_weyward_summon", "ignore_cleanup", 1);
}