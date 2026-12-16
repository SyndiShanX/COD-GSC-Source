/***********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_disciple\zombie_disciple_metabones.gsc
***********************************************************************************/

#using scripts\common\metabone;

#namespace zombie_disciple_metabones;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_disciple";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function private on_metabone_destroyed(params) {
  metabone_name = params.metabone_name;

  if(self getscriptablehaspart(metabone_name)) {
    self setscriptablepartstate(metabone_name, "destroyed");
    metabone::set_metabone_state(metabone_name, "destroyed");
    metabone::function_169ab69956ed127(metabone_name, 1);

    if(!self.var_e3ff6b5a34e23c16) {
      self function_786bb6aa1b76c7ee("in_head_pain", 1);
    }

    self notify(#"hash_bbc17a460056247c");
    return;
  }

  assertmsg("<dev string:x24>" + metabone_name);
}