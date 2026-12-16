/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_viper\zombie_viper_metabones.gsc
*****************************************************************************/

#using script_338ec3ea121b70eb;
#using scripts\common\ai\aitypes\zombie_viper\zombie_viper_shield.gsc;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace zombie_viper_metabones;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_viper";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
  metabone::function_7b57cab1f2311c7b(var_fb56e56d94279338, &on_metabone_damaged_not_destroyed);
}

function private on_metabone_destroyed(params) {
  if(params.metabone_name == "tesla_coil_left" || params.metabone_name == "tesla_coil_right") {
    namespace_55d309d02637a41::function_db73948dc02ab553(params.metabone_name);
  }

  metabone::set_metabone_state(params.metabone_name, "destroyed");
  utility::function_32b24db3127bff40(params.metabone_name, "destroyed");
  namespace_74153a8beab672ef::function_78cd6de62f87cb3a();

  if(params.metabone_name == "helmet") {
    metabone::function_169ab69956ed127("head_bot", 1);
  }
}

function private on_metabone_damaged_not_destroyed(params) {
  if((params.metabone_name == "tesla_coil_left" || params.metabone_name == "tesla_coil_right") && metabone::function_81906360882441d4(params.metabone_name) == "on") {
    namespace_55d309d02637a41::function_6628f4ddea2e4b67(params);
  }
}