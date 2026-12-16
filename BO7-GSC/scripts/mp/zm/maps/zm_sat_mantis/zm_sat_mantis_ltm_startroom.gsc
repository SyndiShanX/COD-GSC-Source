/****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_ltm_startroom.gsc
****************************************************************************/

#using scripts\mp\zm\maps\zm_sat_mantis\systems\zm_sat_mantis_time_travel.gsc;
#using script_3ee737e622a49ddb;
#using scripts\mp\zm\gametypes\zm_rb_startroom_sat.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\systems\zm_sat_mantis_destructibles.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\compass;

#namespace namespace_b84a6a8830189749;

function private autoexec __init__system__() {
  system::register(#"hash_6aac2dcac918ee3", #"zm_rb_startroom_sat", &pre_main, &post_main);
}

function private pre_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }

  iprintlnbold("<dev string:x24>");

  function_19eea64bfb0db8cf();
}

function private post_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }

  iprintlnbold("<dev string:x45>");

  level thread function_14c0b60fa27632f3();
}

function function_19eea64bfb0db8cf() {
  level.var_9317e385dbcadec8 = 1;
  level.var_14327a33af94412c = 1;
  utility::registersharedfunc(#"zombie", #"hash_ba1f273364ecd5ca", &function_aebfa889060b0a35);
  level thread function_3105035ba12fa22e();
}

function function_14c0b60fa27632f3() {
  function_a5557ecd2892850f();
  function_79307f687e440a88();
  level thread function_7053fef8c1a98161();
  level thread function_a43852fea7c0f744();
  level thread function_cdb0a13fc33f45ca();
  level thread function_fcf1ab269b2f12e6();
  level thread function_aa963d9bcf25cb00();
  level thread function_d80c6bb9dcef2a11();
}

function private function_3105035ba12fa22e() {
  var_13fa4c3412019234 = getEntArray("trigger_multiple_set_minimap_floor", #classname);

  foreach(trigger in var_13fa4c3412019234) {
    if(trigger.target == "minimap_past") {
      trigger thread compass::function_8c888382369ffced(5);
      continue;
    }

    if(trigger.target == "minimap_future") {
      trigger thread compass::function_8c888382369ffced(4);
      continue;
    }

    assertmsg("<dev string:x67>" + trigger.target);
  }
}

function private function_a5557ecd2892850f() {
  truck = utility::getent_or_struct("pap_quest_step_2_spawn_node_truck_past", "script_noteworthy");

  if(!isDefined(truck)) {
    assertmsg("<dev string:xa6>");
    return;
  }

  truck scriptmodelplayanimdeltamotionfrompos("sat_fxanim_zm_truck_mil_move_start", truck.origin, truck.angles);
}

function private function_79307f687e440a88() {
  truck = utility::getent_or_struct("pap_quest_step_2_spawn_node_truck_future", "script_noteworthy");

  if(!isDefined(truck)) {
    assertmsg("<dev string:xed>");
    return;
  }

  truck scriptmodelplayanimdeltamotionfrompos("sat_fxanim_zm_truck_mil_move_start", truck.origin, truck.angles);
}

function private function_7053fef8c1a98161() {
  utility::flag_wait("scriptables_ready");
  wall_01 = destructible::function_a6a7be5792dac66d("clean::sat_destructible_wall_mantis_01")[0];
  wall_02 = destructible::function_a6a7be5792dac66d("clean::sat_destructible_wall_mantis_02")[0];
  wall_03 = destructible::function_a6a7be5792dac66d("clean::sat_destructible_wall_mantis_03")[0];
  wall_04 = destructible::function_a6a7be5792dac66d("sat_destructible_wall_mantis_01_hardened")[0];
  var_254991092cf29fd4 = destructible::function_a6a7be5792dac66d("sat_destructible_wall_mantis_02_hardened")[0];
  wall_06 = destructible::function_a6a7be5792dac66d("sat_destructible_wall_mantis_03_hardened")[0];
  wall_01 destructible::hide();
  wall_02 destructible::hide();
  wall_03 destructible::hide();
  wall_04 destructible::hide();
  var_254991092cf29fd4 destructible::hide();
  wall_06 destructible::hide();
}

function private function_a43852fea7c0f744() {
  utility::flag_wait("scriptables_ready");
  getEnt("ww_quest_crafting_table_future", "script_noteworthy") delete();
  getEnt("ww_quest_crafting_table_past", "script_noteworthy") delete();
}

function private function_aebfa889060b0a35(var_1bbb5557537e2c0c) {
  foreach(var_349a0723ed9ac19c in var_1bbb5557537e2c0c) {
    if(utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", var_349a0723ed9ac19c.origin) && var_349a0723ed9ac19c.script_start) {
      return var_349a0723ed9ac19c;
    }
  }
}

function private function_cdb0a13fc33f45ca() {
  level waittill(#"hash_3c00bc13d8b0818d");
  wait 1;
  level namespace_9a20dba1af9f3f14::function_78b6017858b1a275();
}

function private function_fcf1ab269b2f12e6() {
  utility::flag_wait("destructibles_ready");
  cysts = destructible::function_c28a5f35d1a84d43("sat_destructible_souleater_cyst_01");
  destructible::function_21cb832e0190a7a0("sat_destructible_souleater_cyst_01");
  wait 1;

  foreach(cyst in cysts) {
    if(!zone_manager::function_65305a611c6226d9(cyst.origin)) {
      cyst destructible::hide();
      cyst destructible::function_cd514c3fde86c821("destructible_destroyed", namespace_df7b8653b6e0a87d::function_c44fb2c07b6fd897());
    }
  }
}

function private function_aa963d9bcf25cb00() {
  var_386a865f5b22f5b5 = getEntArray("ttm_clip", "script_noteworthy");
  utility::array_delete(var_386a865f5b22f5b5);
}

function private function_d80c6bb9dcef2a11() {
  utility::flag_wait("scriptables_ready");
  var_e753dafe63961097 = getentitylessscriptablearray("ww_quest_step_3_spawn_node_mannequin_future", #script_noteworthy);

  foreach(Mannequin in var_e753dafe63961097) {
    Mannequin setscriptablepartstate("model", "burned");
  }
}