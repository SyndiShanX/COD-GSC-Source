/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\aries_boss\aries_boss_metabones.gsc
*************************************************************************/

#using scripts\common\ai\aitypes\aries_boss\aries_boss;
#using scripts\common\metabone;

#namespace aries_boss_metabones;

function autoexec main() {
  var_fb56e56d94279338 = "aries_boss";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
  metabone::function_7b57cab1f2311c7b(var_fb56e56d94279338, &function_7af73e5c3e2c4b17);
}

function on_metabone_destroyed(params) {
  metabone_name = params.metabone_name;
  metabone::function_169ab69956ed127(metabone_name, "true");
  metabone::set_metabone_state(metabone_name, "disabled");
  aries_boss::function_10287b60f902efb2(-1);
  metabone::set_metabone_state(metabone_name, "active");
  metabone::function_13685edc76d22c67(metabone_name, 800, "active");
}

function function_7af73e5c3e2c4b17(params) {
  metabone = params.metabone_name;
}