/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\aitypes\zm_zombie_ghoul.gsc
*************************************************************/

#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\zm_utility.gsc;

#namespace namespace_5a60cf4e32d28e8c;

function precache(classname, aitypescriptbundle) {
  level.var_601b5149340f96ae = &function_601b5149340f96ae;
}

function private function_601b5149340f96ae() {
  n_round = zm_utility::get_round_number();
  var_674e91ac9e52a4ee = level.var_a009ab14ee0d3223.var_75817f97ecc62f4[self.evolution.var_8dd703ea5686c692] ?? 999;
  return n_round >= var_674e91ac9e52a4ee && zone_spawner::function_5231afaf02b56212(self.evolution.var_8dd703ea5686c692);
}