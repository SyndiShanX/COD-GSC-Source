/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1571a6a7bce5d5c9.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\player_utility;

#namespace engineer_minimap;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_83d319ef300bc6c5);
}

function function_83d319ef300bc6c5(params) {
  bundle = level.perkbundles["specialty_engineer_minimap"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_engineer_minimap", &function_f90b02b092ad28ea, &function_c9fa0dc49a0d5059, ["specialty_engineer"], &function_984ce7bbb928d664);
  }
}

function function_984ce7bbb928d664() {
  if(!isDefined(level.var_9b088d39aebb092d)) {
    level.var_9b088d39aebb092d = [];
  }
}

function function_f90b02b092ad28ea() {
  level function_2c9e075be8c78b1c(self);
}

function function_c9fa0dc49a0d5059() {
  level function_65e3cb7c6ab8ac73(self);
}

function function_2c9e075be8c78b1c(player) {
  if(!isDefined(level.var_9b088d39aebb092d[player.name])) {
    level.var_9b088d39aebb092d[player.name] = player;
  }

  foreach(killstreakobjid, var_1ec6fa80ababbdd in level.var_2a5b98496d5d09a1) {
    if(player_utility::playersareenemies(player, var_1ec6fa80ababbdd.owner)) {
      objidpoolmanager::objective_playermask_addshowplayer(killstreakobjid, player);
    }
  }
}

function function_65e3cb7c6ab8ac73(player) {
  level.var_9b088d39aebb092d[player.name] = undefined;

  foreach(killstreakobjid, var_1ec6fa80ababbdd in level.var_2a5b98496d5d09a1) {
    objidpoolmanager::objective_playermask_hidefrom(killstreakobjid, player);
  }
}