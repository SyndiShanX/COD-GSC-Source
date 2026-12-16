/************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_mantis\systems\zm_sat_mantis_destructibles.gsc
************************************************************************************/

#using script_3ee737e622a49ddb;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_df7b8653b6e0a87d;

function private autoexec __init__system__() {
  system::register(#"hash_55347e07429e3bf8", #"destructibles", undefined, &init);
}

function init() {
  if(level.mapname != "zm_sat_mantis") {
    return;
  }

  utility::flag_wait("destructibles_ready");
  thread function_8fb1715b7b626dd6();
}

function private function_8fb1715b7b626dd6() {
  destructible::function_21cb832e0190a7a0("sat_destructible_souleater_cyst_01");
  cysts = destructible::function_c28a5f35d1a84d43("sat_destructible_souleater_cyst_01");

  foreach(cyst in cysts) {
    if(!cyst destructible::function_31ba46fce3c9ee93()) {
      cyst destructible::function_12e4a9779677a8b8("destructible_destroyed", {
        #execute: &function_f20d47192d6eabe6
      });
    }
  }
}

function private function_f20d47192d6eabe6(params) {
  if(function_b901aa28ccca4505()) {
    thread function_745c123f3b76858e();
  }
}

function function_c44fb2c07b6fd897() {
  return {
    #execute: &function_f20d47192d6eabe6
  };
}

function private function_b901aa28ccca4505() {
  cysts = destructible::function_c28a5f35d1a84d43("sat_destructible_souleater_cyst_01");

  foreach(cyst in cysts) {
    if(!cyst destructible::is_destroyed() && !cyst destructible::function_31ba46fce3c9ee93()) {
      return false;
    }
  }

  return true;
}

function private function_745c123f3b76858e() {
  level waittill(#"timetravel_done", timeline);

  if(timeline == "past") {
    level notify(#"mantis_souleater_cyst_respawn");
    return;
  }

  function_745c123f3b76858e();
}