/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_base\zombie_base_emergence_spawning.gsc
**************************************************************************/

#using script_a12e958c96b6c57;
#using scripts\aitypes\zombie_base\zombie_base_dismemberment;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_base_emergence_spawning;

function function_5424383cc2c5d969() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_b8dd450d998338d4);
}

function function_de7926672c25ab95() {
  namespace_659599414270bd0a::function_61c4aec85295529b(&function_88fe73b39bedf2ee);
  thread function_2fdec2227163a8e6();
}

function private function_2fdec2227163a8e6() {
  self endon(#"death");
  utility::ent_flag_wait("post_host_spawn_enable_emergence_spawning_through_death_finished");
  callback::add("on_zombie_ai_damaged", &function_c9ae28ffcc107c8);
}

function private function_c9ae28ffcc107c8(dmg_struct) {
  if(dmg_struct.idamage >= self.health && gettime() != self._blackboard.var_d922503bad49d017) {
    if(gettime() - self._blackboard.var_d922503bad49d017 <= 500) {
      self._blackboard.var_1499c965638cbfd7 = 0;
    }
  }
}

function private function_88fe73b39bedf2ee(corpse, var_69fffd9a7ce5d05d) {
  if(var_69fffd9a7ce5d05d == "zombie_vermin") {
    corpse zombie_base_dismemberment::function_a6a09861ae148e04();
  }
}

function private function_b8dd450d998338d4(params) {
  if(zombie_base_dismemberment::function_29164cae62119e2f(params.eattacker, params.shitloc, params.eattacker.currentprimaryweapon, params.idamage)) {
    namespace_659599414270bd0a::function_80623a2279a4d888();
  }
}