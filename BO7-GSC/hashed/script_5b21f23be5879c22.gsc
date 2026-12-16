/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5b21f23be5879c22.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\values;

#namespace namespace_51b7f0aeafc89d55;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_c5d89fd6604d20cc)) {
    return;
  }

  level.var_c5d89fd6604d20cc = 1;
  level callback::add("on_zombie_weyward_stinger_spawned", &on_zombie_weyward_stinger_spawned);
}

function on_zombie_weyward_stinger_spawned(params) {
  val::set("zombie_weyward_stinger", "trigger_hurt_damage", 0);
  val::set("zombie_weyward_stinger", "ignore_cleanup", 1);
  val::set("zombie_weyward_stinger", "allow_dismember", 0);
  self.var_772c1d46c61305f8 = 1;
  self.var_825b17c932865df = 1;
  self.var_15598d8e493afe88 = 1;
  self.ignore_enemy_count = 1;
  self.var_317816f65dd8fd6c = 2;
  self.var_dfe404a5b854dd0c = 1;
  self.var_1bc1a37495c8ca04 = 1;
  self.var_e85287a13ff33eba = 1;
  self.var_f4fe407b99f5aa39 = 1;
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.var_190f8e8daa83f8c = 1;
  self.var_7ee152b43c7188e1 = 1;
  self.var_5a9c952260ab1cf = 1;
  self.var_33d9fb83f023e633 = 1;
  self.var_6cd3687f6622091c = "j_tail_04";
}