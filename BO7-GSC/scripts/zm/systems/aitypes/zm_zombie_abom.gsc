/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\zm\systems\aitypes\zm_zombie_abom.gsc
*********************************************************/

#using script_3845c36a88cfa78b;
#using scripts\zm\systems\zm_cleanup_mgr;

#namespace zm_zombie_abom;

function precache(classname, aitypescriptbundle) {
  zm_cleanup_manager::function_f4275f0bbf17cbf6("zombie_abom", &function_233958050a8110e2);
  zone_spawner::function_ca7b5a1450c13c10("zombie_abom", &function_44239f2fc68d807e);
}

function private function_233958050a8110e2(var_5cb4f8bc8ebba77, var_46159e2772b2df4) {
  return zm_cleanup_manager::function_e7f55a272f7de788(var_46159e2772b2df4);
}

function private function_44239f2fc68d807e() {
  var_efe46fc4a3ad8f68 = zone_spawner::function_835973438f299e55("zombie_abom");
  var_7175eb0c319a9143 = function_dce75abc3198e5e5();

  if(var_efe46fc4a3ad8f68 >= var_7175eb0c319a9143) {
    return false;
  }

  return true;
}

function private function_dce75abc3198e5e5() {
  var_ac07512145efb190 = level.players.size;

  switch (var_ac07512145efb190) {
    case 1:
    default:
      return 1;
    case 2:
      return 2;
    case 3:
      return 3;
    case 4:
      return 4;
  }
}