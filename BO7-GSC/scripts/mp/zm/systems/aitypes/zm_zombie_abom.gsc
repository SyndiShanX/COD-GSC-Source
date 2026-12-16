/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\aitypes\zm_zombie_abom.gsc
************************************************************/

#using scripts\mp\zm\spawners\zone_spawner.gsc;

#namespace namespace_4d091ddf5ad792a8;

function precache(classname, aitypescriptbundle) {
  zone_spawner::function_ca7b5a1450c13c10("zombie_abom", &function_44239f2fc68d807e);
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