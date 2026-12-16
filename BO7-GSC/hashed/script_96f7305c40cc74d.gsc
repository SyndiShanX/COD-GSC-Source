/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_96f7305c40cc74d.gsc
*********************************************/

#using script_60cc31ea91d0ad55;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;

#namespace namespace_1ce9f4c8d67c396e;

function function_d0eff41dd77b3b53() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
}

function function_829b97c27861c06b() {
  namespace_56081b33e0a40eac::function_d9c6262c2bdb331c();
  thread function_a1853ad38263327d();
}

function private function_a1853ad38263327d() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_cb236691c270877e");
    zombie_utils::function_a8ce00e0448cb6f0("patrol", "galileo_patrol", 22);
    self waittill(#"hash_34fce13e7f63226b");
    zombie_utils::function_a8ce00e0448cb6f0(undefined, "galileo_patrol", 22);
  }
}

function private on_move_speed_changed(params) {
  animset = self.animsetname;

  if(asm::asm_currentstatehasflag(self.asmname, "move")) {
    asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
  }
}