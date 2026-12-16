/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4b40bba4d4dd4093.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\values;

#namespace namespace_b3883ddfa6522f08;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_13c52b7600779fe2)) {
    return;
  }

  level.var_13c52b7600779fe2 = 1;
  level callback::add("on_zombie_aeon_spawned", &on_zombie_aeon_spawned);
}

function on_zombie_aeon_spawned(params) {
  val::set("zombie_aeon", "trigger_hurt_damage", 0);
  val::set("zombie_aeon", "ignore_cleanup", 1);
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
  self.var_a8fa61d92872fc74 = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.var_33d9fb83f023e633 = 1;
}