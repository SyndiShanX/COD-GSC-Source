/***********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_base\zombie_base_armored_metabones.gsc
***********************************************************************************/

#using scripts\common\metabone;

#namespace zombie_base_armored_metabones;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_base_armored";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function private on_metabone_destroyed(params) {
  function_6f9f3a371b224bac(params.metabone_name);
}

function private function_6f9f3a371b224bac(metabone_name) {
  if(self getscriptablehaspart(metabone_name)) {
    self setscriptablepartstate(metabone_name, "destroyed");
    metabone::set_metabone_state(metabone_name, "exposed");

    if(metabone_name == "armored_head") {
      metabone::function_169ab69956ed127(metabone_name, 1);
    }

    return;
  }

  assertmsg("<dev string:x24>" + metabone_name);
}