/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56c614ebddc1ff7.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace namespace_860dba8e69f74f0;

function private function_69bc49ae1be3a626() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
}

function function_21563b860ead0e69(asmname, statename, params) {
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  callback::add("on_ai_init", &on_ai_init);
}

function private on_ai_init(params) {
  callback::remove("on_ai_init", &on_ai_init);
}