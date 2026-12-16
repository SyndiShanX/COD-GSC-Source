/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_523d94bc87d08548.gsc
**********************************************/

#using scripts\aitypes\zombie_amalgam\zombie_amalgam_parts.gsc;
#using scripts\common\metabone;

#namespace namespace_9a66c28e727cc742;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_amalgam";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function private on_metabone_destroyed(params) {
  function_6f9f3a371b224bac(params.metabone_name);
}

function private function_6f9f3a371b224bac(metabone_name) {
  if(self getscriptablehaspart(metabone_name)) {
    namespace_ef593377fdc8b4e0::function_89631485e1e3ebec(metabone_name);
    return;
  }

  assertmsg("<dev string:x24>" + metabone_name);
}