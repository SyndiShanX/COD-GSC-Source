/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d5c1eed05b8a693.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\values;

#namespace namespace_8c792df6178af778;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_9cc636505b764762)) {
    return;
  }

  level.var_9cc636505b764762 = 1;
  level callback::add("on_zombie_phobos_spawned", &function_5fef688ae8f947fe);
  level callback::add("on_zombie_phobos_spawn_empowered", &function_707c7cfd3094f273);
}

function function_5fef688ae8f947fe(params) {
  val::set("phobos", "trigger_hurt_damage", 0);
  val::set("phobos", "ignore_cleanup", 1);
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
}

function private function_707c7cfd3094f273(params) {
  val::set("phobos", "ignore_cleanup", 1);
  self.var_772c1d46c61305f8 = 1;
  self.var_825b17c932865df = 1;
}