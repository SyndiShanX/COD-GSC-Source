/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a0535a22cc426b3.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_7eb5303cfcacf30b;

function private function_358c64f6ac74e0d3() {}

function function_b3311d566fd42efc(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_358c64f6ac74e0d3);
  self animmode("noclip");
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {}