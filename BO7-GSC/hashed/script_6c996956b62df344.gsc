/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6c996956b62df344.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_33b5501b1af0e7d9;
#using script_49e4a4c208f44b76;
#using scripts\mp\magicbox.gsc;
#using script_6592742921d4bd1c;
#using scripts\mp\zm\gametypes\zm_rb_survival.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_30ad94408026a422;

function private autoexec __init__system__() {
  system::register(#"hash_9672be64eea1edf5", undefined, &function_408dbe4a2e047034, &function_ca005139d3dfffeb);
}

function private function_408dbe4a2e047034() {
  if(!function_2ddb9cefb5ce928c()) {
    return;
  }

  function_a72e9a65e0b0ef94();
  setdvarifuninitialized(@ "hash_662dda9fa4eae3ed", "variant_survival_future");
  level utility::registersharedfunc(#"hash_69a26aa656916aca", #"hash_c87b411e7826157c", &function_13246bda60adc7eb);
}

function private function_ca005139d3dfffeb() {
  if(!function_2ddb9cefb5ce928c()) {
    return;
  }

  function_d8d6d68821403aed();
  wait 1;
  level.vending_machines_powered_on_at_start = 1;
  utility::flag_set("power_on");
  level thread function_d659fd183b077b34();
}

function private function_2ddb9cefb5ce928c() {
  if(!game_utility::function_21211f3255f8ea58()) {
    return false;
  }

  if(level.mapname != "zm_sat_mantis") {
    return false;
  }

  poiname = zm_rb_survival::function_64c3a9143299dacb();

  if(poiname != "future") {
    return false;
  }

  return true;
}

function private function_13246bda60adc7eb() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait_all("scriptables_ready", "destructibles_ready", "common_items_init");
  level zm_save::function_1f44a48caae2acbf();
  level.var_c5f7d1ce60726379 = zm_quest::get_quest(#"hash_69a26aa656916aca");
  namespace_575f4843912c9847::init();
  future_truck = level.var_c5f7d1ce60726379.var_1e5d973acb8a3591.future_truck;

  if(isDefined(future_truck)) {
    future_truck scriptmodelplayanimdeltamotionfrompos("sat_fxanim_zm_truck_mil_move", future_truck.origin, future_truck.angles);
    level utility::flag_set("future_truck_moved");
  }

  var_ed90a86bbbc8566e = getEnt("pap_quest_step_2_collision_truck_future", #script_noteworthy);

  if(isDefined(var_ed90a86bbbc8566e)) {
    var_ed90a86bbbc8566e connectpaths();
  }

  namespace_8d749fb13cfa52::function_979b1db26b3ca8f5();
  namespace_8d749fb13cfa52::function_619b51463e8f50a0();
}

function private function_a72e9a65e0b0ef94() {
  level.timetravel_disabled = 1;
  level.var_9317e385dbcadec8 = 1;
  var_ee1f08fa910d9cfa = getEntArray("ttm_clip", "script_noteworthy");

  if(var_ee1f08fa910d9cfa) {
    foreach(ent in var_ee1f08fa910d9cfa) {
      ent connectpaths();
      ent notsolid();
      ent hide();
    }
  }
}

function private function_d8d6d68821403aed() {
  level utility::flag_wait("scriptables_ready");
  var_e753dafe63961097 = getentitylessscriptablearray("ww_quest_step_3_spawn_node_mannequin_future", #script_noteworthy);

  foreach(Mannequin in var_e753dafe63961097) {
    Mannequin setscriptablepartstate("model", "burned");
  }
}

function private function_d659fd183b077b34() {
  utility::flag_wait("magicbox_ready");
  level.var_8b6bf63f61fe01f9 = "zm_sat_mantis_items_magicbox_weapon_wonder_list_survival";
  magicbox::function_b787d845dbbfa18e();
}