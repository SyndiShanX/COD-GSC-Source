/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_602540919c7f6f7d.gsc
**********************************************/

#using scripts\mp\zm\gametypes\zm_rb_echo.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_ltm_echo_cs.gsc;
#using script_3ee737e622a49ddb;
#using script_49e4a4c208f44b76;
#using scripts\mp\perk_machines.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\systems\zm_sat_mantis_destructibles.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_729dc4e73869c357;

function private autoexec __init__system__() {
  system::register(#"hash_57d064258c711271", undefined, &pre_main, &post_main);
}

function private pre_main() {
  if(game_utility::getgametype() != "zm_rb_echo") {
    return;
  }

  level.var_2add2332a4635bbb = {
    #var_82ea5be5455d5401: ["zombie_ghoul_hvt", "zombie_mimic_hvt_emp", "zombie_karkinos_hvt", "zombie_orion_hvt"], #var_b6f7856c65e288f9: &function_7de32a1b35a15766, #var_1ea74a4676fa9871: % "hash_3d45f1248a3c50b9", #var_d23b400600effd18: 1, #var_f2ca359ba559c822: 1, #var_fa13ef47a8925257: 0, #var_8eac6e744e8c5bf1: function_1453b50f4841a1d8(), #var_ecaa27f35aef5b3c: % "hash_35fb7d95ec69b2", #var_4aa676077979d1dd: "boss", #var_8074703df595efae: "culdesac_f", #var_bcf87c357a7634ec: ["culdesac_p", "culdesac_f", "backyard2_p", "backyard2_f", "backyard1_p", "backyard1_f", "street_p", "street_f"], #create_script_func: &namespace_14b80f7ddf613212::main
  };
  level.timetravel_disabled = 1;
}

function private post_main() {
  if(game_utility::getgametype() != "zm_rb_echo") {
    return;
  }

  level thread function_a43852fea7c0f744();
  level thread function_37a4ad6da36482d4();
  level thread function_d80c6bb9dcef2a11();
  level thread function_ee62a733b7a51adc();
  var_386a865f5b22f5b5 = getEntArray("ttm_clip", "script_noteworthy");
  utility::array_delete(var_386a865f5b22f5b5);
}

function private function_ee62a733b7a51adc() {
  var_7877726dd10c7946 = utility::getStructArray("echo_add_model", "targetname");

  foreach(struct in var_7877726dd10c7946) {
    if(!isDefined(struct.script_noteworthy)) {
      continue;
    }

    model = spawn("script_model", struct.origin);
    model.angles = struct.angles;
    model setModel(struct.script_noteworthy);
    waitframe();
  }
}

function private function_1453b50f4841a1d8() {
  var_e1d246124da6bf1d = [];
  var_e1d246124da6bf1d["culdesac_p"] = ["zone_bus_top_p", "zone_culdesac_1_p", "zone_culdesac_2_p", "zone_culdesac_3_p", "zone_culdesac_4_p", "zone_truck_top_p"];
  var_e1d246124da6bf1d["culdesac_f"] = ["zone_bus_top_f", "zone_culdesac_1_f", "zone_culdesac_2_f", "zone_culdesac_3_f", "zone_culdesac_4_f", "zone_truck_top_f"];
  var_e1d246124da6bf1d["backyard2_p"] = ["zone_backyard2_a_p", "zone_backyard2_b_p"];
  var_e1d246124da6bf1d["backyard2_f"] = ["zone_backyard2_a_f", "zone_backyard2_b_f"];
  var_e1d246124da6bf1d["backyard1_p"] = ["zone_backyard1_a_p", "zone_backyard1_b_p"];
  var_e1d246124da6bf1d["backyard1_f"] = ["zone_backyard1_a_f", "zone_backyard1_b_f"];
  var_e1d246124da6bf1d["street_p"] = ["zone_street_1_p", "zone_street_2_p", "zone_street_3_p", "zone_street_4_p", "zone_street_5_p", "zone_street_6_p", "zone_street_7_p"];
  var_e1d246124da6bf1d["street_f"] = ["zone_street_1_f", "zone_street_2_f", "zone_street_3_f", "zone_street_4_f", "zone_street_5_f", "zone_street_6_f", "zone_street_7_f"];
  return var_e1d246124da6bf1d;
}

function private function_37a4ad6da36482d4() {
  level utility::flag_wait("begin_round_logic");
  doors = getentitylessscriptablearray("doorbuy_backyard_1_f", #targetname);

  foreach(door in doors) {
    door setscriptablepartstate("icon", "hide");
  }

  doors = getentitylessscriptablearray("doorbuy_backyard_3_f", #targetname);

  foreach(door in doors) {
    door setscriptablepartstate("icon", "hide");
  }

  doors = getentitylessscriptablearray("doorbuy_backyard_1_p", #targetname);

  foreach(door in doors) {
    door setscriptablepartstate("icon", "hide");
  }

  doors = getentitylessscriptablearray("doorbuy_backyard_3_p", #targetname);

  foreach(door in doors) {
    door setscriptablepartstate("icon", "hide");
  }

  doors = getentitylessscriptablearray("doorbuy_garage_1_f", #targetname);

  foreach(door in doors) {
    if(door getscriptablehaspart("icon")) {
      door setscriptablepartstate("icon", "hide");
    }
  }

  doors = getentitylessscriptablearray("doorbuy_garage_1_p", #targetname);

  foreach(door in doors) {
    if(door getscriptablehaspart("icon")) {
      door setscriptablepartstate("icon", "hide");
    }
  }

  doors = getentitylessscriptablearray("doorbuy_house_2_f", #targetname);

  foreach(door in doors) {
    if(door getscriptablehaspart("icon")) {
      door setscriptablepartstate("icon", "hide");
    }
  }

  doors = getentitylessscriptablearray("doorbuy_house_2_p", #targetname);

  foreach(door in doors) {
    if(door getscriptablehaspart("icon")) {
      door setscriptablepartstate("icon", "hide");
    }
  }
}

function private function_7de32a1b35a15766() {
  level utility::registersharedfunc(#"perk_machine", #"hash_5e022045e830ce8b", &function_a03da367ffefb522);
  function_7422799a7ef1ef59();
  function_bccb74c47129fb3c();
  level thread function_cc63daddd08beee9();
}

function private function_7422799a7ef1ef59() {
  if(!isDefined(level.var_2ad433898c7f6057) || !level.var_2ad433898c7f6057.size) {
    return;
  }

  foreach(s_perk_machine in level.var_2ad433898c7f6057) {
    function_68b97789922f1110(s_perk_machine);
  }
}

function private function_a03da367ffefb522(instance) {
  function_68b97789922f1110(self);
}

function private function_68b97789922f1110(s_perk_machine) {
  if(!function_c3f69f2ae673b27c(s_perk_machine)) {
    return;
  }

  if(s_perk_machine.var_780e50ed7e4dd3e3 === s_perk_machine.var_b69810c6c14b1634) {
    return;
  }

  namespace_34fc1661493f2405::function_d3eec0146d52a887(s_perk_machine);
  s_perk_machine.var_b69810c6c14b1634 thread zm_rb_echo::function_dae72b8886a70018();
  s_perk_machine.var_780e50ed7e4dd3e3 = s_perk_machine.var_b69810c6c14b1634;
}

function private function_c3f69f2ae673b27c(s_perk_machine) {
  if(!isDefined(s_perk_machine.var_b69810c6c14b1634)) {
    return false;
  }

  if(s_perk_machine.var_646a6e83c12f8d37 || s_perk_machine.content_key == "perk_machine_choice_spawn") {
    return false;
  }

  return true;
}

function private function_bccb74c47129fb3c() {
  if(!isDefined(level.var_f301c0b95ea728e2) || !level.var_f301c0b95ea728e2.size) {
    return;
  }

  foreach(var_ff879b2ba2ca991c in level.var_f301c0b95ea728e2) {
    if(!isDefined(var_ff879b2ba2ca991c.var_8cb293bbcf96b67)) {
      continue;
    }

    foreach(var_2b90838a040513bb in var_ff879b2ba2ca991c.var_8cb293bbcf96b67) {
      if(!isDefined(var_2b90838a040513bb.var_8622ed559ae149a4)) {
        continue;
      }

      if(!var_2b90838a040513bb.var_8622ed559ae149a4 getscriptablehaspart("icon")) {
        continue;
      }

      var_2b90838a040513bb.var_8622ed559ae149a4 setscriptablepartstate("icon", "idle");
    }
  }
}

function private function_cc63daddd08beee9() {
  utility::flag_wait("destructibles_ready");
  destructible::function_21cb832e0190a7a0("sat_destructible_souleater_cyst_01");
  wait 1;
  cysts = destructible::function_c28a5f35d1a84d43("sat_destructible_souleater_cyst_01");

  foreach(cyst in cysts) {
    cyst destructible::hide();
    cyst destructible::function_cd514c3fde86c821("destructible_destroyed", namespace_df7b8653b6e0a87d::function_c44fb2c07b6fd897());
  }
}

function private function_a43852fea7c0f744() {
  utility::flag_wait("scriptables_ready");
  getEnt("ww_quest_crafting_table_future", "script_noteworthy") delete();
  getEnt("ww_quest_crafting_table_past", "script_noteworthy") delete();
}

function private function_d80c6bb9dcef2a11() {
  utility::flag_wait("scriptables_ready");
  var_e753dafe63961097 = getentitylessscriptablearray("ww_quest_step_3_spawn_node_mannequin_future", #script_noteworthy);

  foreach(Mannequin in var_e753dafe63961097) {
    Mannequin setscriptablepartstate("model", "burned");
  }
}