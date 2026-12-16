/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_779c5bc9f671bedd.gsc
**********************************************/

#using scripts\mp\zm\gametypes\zm_rb_startroom_sat.gsc;
#using scripts\common\scriptable_ascender;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_3911986aa0f5a373;

function private autoexec __init__system__() {
  system::register(#"hash_9d78d37a123d9185", #"zm_rb_startroom_sat", &pre_main, &post_main);
}

function private pre_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }

  iprintlnbold("<dev string:x24>");

  level thread function_79fdc05c5155eb5();
}

function private post_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }

  iprintlnbold("<dev string:x45>");

  level thread function_943a429aace76e91();
  level thread function_5b5ea88dcb2a6b4d();
}

function private function_943a429aace76e91() {
  level.vending_machines_powered_on_at_start = 1;

  if(!isDefined(level.var_1d3d915cc555bf38)) {
    level.var_1d3d915cc555bf38 = [];
  }

  level.var_1d3d915cc555bf38["specialty_quickrevive"] = 1;
}

function function_ff0d344a498f81d5() {}

function function_79fdc05c5155eb5() {
  while(!isDefined(level.var_4a2b136251e33414)) {
    wait 1;
  }

  var_8f384e04d48758bd = getEntArray("db_power_start_to_lighthouse_instance", "target");

  foreach(trig in var_8f384e04d48758bd) {
    trig delete();
  }

  scriptable_ascender::function_432ef320b0c53fcd(&function_5e9d43cfc0aaaabe);
  scriptable_ascender::function_959621fba91be23a(&function_1ffddd8163753ba5);
}

function private function_5b5ea88dcb2a6b4d() {
  level utility::flag_wait("common_items_init");
  common_item::function_f77c7eedea4fc99f(%"itemspawnentry:zm_t10_item_salvage_green", %"none");
  common_item::function_f77c7eedea4fc99f(%"hash_6fcc2003910121a8", %"none");
  common_item::function_f77c7eedea4fc99f(%"hash_76b88ec469fed206", %"none");
}

function private function_5e9d43cfc0aaaabe(instance, player, edgeindex, isinverted, isvertical) {
  return false;
}

function private function_1ffddd8163753ba5(instance, player, edgeindex, isvertical, isinverted, isgoingup) {
  s = spawnStruct();
  s.type = "HINT_NOBUTTON";
  s.string = &"";
  return s;
}