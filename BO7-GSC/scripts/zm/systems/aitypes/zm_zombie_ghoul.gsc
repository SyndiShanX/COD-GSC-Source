/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\zm\systems\aitypes\zm_zombie_ghoul.gsc
**********************************************************/

#using script_3845c36a88cfa78b;
#using scripts\zm\systems\zm_cleanup_mgr;
#using scripts\zm\zm_utility;

#namespace zm_zombie_ghoul;

function precache(classname, aitypescriptbundle) {
  zm_cleanup_manager::function_f4275f0bbf17cbf6(aitypescriptbundle.subclass, &function_93ad410025107433);
  level.var_601b5149340f96ae = &function_601b5149340f96ae;
}

function private function_93ad410025107433(var_5cb4f8bc8ebba77, var_46159e2772b2df4) {
  return zm_cleanup_manager::function_e7f55a272f7de788(var_46159e2772b2df4);
}

function private function_601b5149340f96ae() {
  n_round = zm_utility::get_round_number();
  var_674e91ac9e52a4ee = level.var_a009ab14ee0d3223.var_75817f97ecc62f4[self.evolution.var_8dd703ea5686c692] ?? 999;
  return n_round >= var_674e91ac9e52a4ee && zone_spawner::function_5231afaf02b56212(self.evolution.var_8dd703ea5686c692);
}