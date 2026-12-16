/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ef17c442d76c9b9.gsc
**********************************************/

#using scripts\mp\doorbuy.gsc;
#using scripts\mp\zm\gametypes\zm_rb_startroom_sat.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b997a78cef97db03;

function private autoexec __init__system__() {
  system::register(#"hash_ee0e6c58fe9458e9", #"zm_rb_startroom_sat", &pre_main, &post_main);
}

function private pre_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }

  iprintlnbold("<dev string:x24>");

  function_e03c3a28d693ea59();
}

function private post_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }

  iprintlnbold("<dev string:x45>");

  level thread function_35d4896326fa4e79();
}

function function_e03c3a28d693ea59() {
  level utility::flag_set("only_scarab_phone_visuals");
  utility::registersharedfunc(#"zombie", #"hash_ba1f273364ecd5ca", &function_78b93332b0cab973);
  level.var_73a9d94b186eeab5 = 1;
}

function function_35d4896326fa4e79() {
  level endon(#"game_ended");
  level utility::flag_wait("doorbuy_init_complete");
  function_8a6e905f9cc4fb6a("doorbuy_safehouse_bedroom_1");
  function_8a6e905f9cc4fb6a("doorbuy_safehouse_bedroom_2");
  level utility::flag_set("safehouse_bedroom_1_door_bought");
  level utility::flag_set("safehouse_bedroom_2_door_bought");
}

function private function_8a6e905f9cc4fb6a(str_targetname) {
  a_doors = getentitylessscriptablearray(str_targetname, #targetname);
  a_doors = arraycombineunique(a_doors, getscriptablearray(str_targetname, #targetname));
  a_doors = arraycombineunique(a_doors, getEntArray(str_targetname, #targetname));

  foreach(door in a_doors) {
    door thread doorbuy::function_f3160e450543b4f1();
  }
}

function private function_78b93332b0cab973(var_1bbb5557537e2c0c) {
  foreach(var_349a0723ed9ac19c in var_1bbb5557537e2c0c) {
    if(utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", var_349a0723ed9ac19c.origin)) {
      return var_349a0723ed9ac19c;
    }
  }
}