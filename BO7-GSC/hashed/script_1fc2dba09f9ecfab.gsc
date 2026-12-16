/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1fc2dba09f9ecfab.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_4c1c79908638037;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_9a813daf5ab3432e;

function private autoexec __init__system__() {
  system::register(#"hash_ee754642c62ea65a", undefined, &__init__, undefined);
}

function __init__() {
  if(!getdvarint(@ "hash_bb4d4e9d5661c0f9", 0)) {
    return;
  }

  level thread function_25226fd67ec6c870();
}

function function_25226fd67ec6c870() {
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("zm_sat_mantis_intel_create_script_completed");
  zm_save::function_1f44a48caae2acbf();
  level.var_576311e16725542b = utility::getStruct("chalk_d_1");
  level.var_576312e16725565e = utility::getStruct("chalk_d_2");
  level.var_576313e167255891 = utility::getStruct("chalk_d_3");
  level.var_576314e167255ac4 = utility::getStruct("chalk_d_4");
  utility::spawn_model("sat_zm_intel_mantis_doc_05", level.var_576311e16725542b.origin, level.var_576311e16725542b.angles);
  wait 5;
  level.var_b977508ae7c0e4c8 = zm_quest::function_91f9590e98d57ff6(level.var_576311e16725542b.origin, &function_9407baa28b9d4c8f, &function_2cf236ca8bc2a4ef, "medium_anyanglefov");
}

function function_2cf236ca8bc2a4ef(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_intel/chalk_interact", #type: "HINT_BUTTON"};
}

function function_9407baa28b9d4c8f(player) {
  level.var_b977508ae7c0e4c8 freescriptable();
  intel::function_b5b0f2028390608c(undefined, undefined, level.var_576311e16725542b.origin, level.var_576311e16725542b.angles, "zmintel_sat_mantis_audiolog_7");
  utility::spawn_model("sat_zm_intel_mantis_doc_08", level.var_576312e16725565e.origin, level.var_576312e16725565e.angles);
  level.var_b977538ae7c0eb61 = zm_quest::function_91f9590e98d57ff6(level.var_576312e16725565e.origin, &function_db602eb2641aac94, &function_2cf236ca8bc2a4ef, "medium_anyanglefov");
}

function function_db602eb2641aac94(player) {
  level.var_b977538ae7c0eb61 freescriptable();
  intel::function_b5b0f2028390608c(undefined, undefined, level.var_576312e16725565e.origin, level.var_576312e16725565e.angles, "zmintel_sat_mantis_audiolog_8");
  utility::spawn_model("sat_zm_intel_mantis_doc_07", level.var_576313e167255891.origin, level.var_576313e167255891.angles);
  level.var_b977528ae7c0e92e = zm_quest::function_91f9590e98d57ff6(level.var_576313e167255891.origin, &function_56ba94979f94ddf9, &function_2cf236ca8bc2a4ef, "medium_anyanglefov");
}

function function_56ba94979f94ddf9(player) {
  level.var_b977528ae7c0e92e freescriptable();
  intel::function_b5b0f2028390608c(undefined, undefined, level.var_576313e167255891.origin, level.var_576313e167255891.angles, "zmintel_sat_mantis_audiolog_9");
  utility::spawn_model("sat_zm_intel_mantis_doc_06", level.var_576314e167255ac4.origin, level.var_576314e167255ac4.angles);
  intel::function_b5b0f2028390608c(undefined, undefined, level.var_576314e167255ac4.origin, level.var_576314e167255ac4.angles, "zmintel_sat_mantis_audiolog_10");
}