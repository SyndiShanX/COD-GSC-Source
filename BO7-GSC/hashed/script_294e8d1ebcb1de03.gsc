/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_294e8d1ebcb1de03.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace namespace_8aff24d5f9f2964;

function init() {
  if(!utility::flag_exist("elite_ironclad_dialogs_init")) {
    utility::flag_init("elite_ironclad_dialogs_init");
    level thread function_32709a2b22617486();
    level callback::add(#"player_connect", &on_player_connect);
  }
}

function function_32709a2b22617486() {
  level endon(#"game_ended");
  game["dialog"]["elite_ironclad_contract_start_team"] = "dx_br_brcq_cque_wzan_cqit";
  game["dialog"]["elite_ironclad_contract_start_enemy"] = "dx_br_brcq_cque_wzan_cqie";
  game["dialog"]["elite_ironclad_isotope_step_start"] = "dx_br_brcq_cque_wzan_cp1t";
  game["dialog"]["elite_ironclad_isotope_stolen"] = "dx_br_brcq_cque_wzan_cist";
  game["dialog"]["elite_ironclad_isotope_extract_start"] = "dx_br_brcq_cque_wzan_cise";
  game["dialog"]["elite_ironclad_isotope_enemy_extract_start"] = "dx_br_brcq_cque_wzan_ciea";
  game["dialog"]["elite_ironclad_isotope_extracted_cq_failed"] = "dx_br_brcq_cque_wzan_ciet";
  game["dialog"]["elite_ironclad_isotope_extract_success"] = "dx_br_brcq_cque_wzan_ciee";
  game["dialog"]["elite_ironclad_isotope_enemy_secured"] = "dx_br_brcq_cque_wzan_cice";
  game["dialog"]["elite_ironclad_isotope_recovered"] = "dx_br_brcq_cque_wzan_cirt";
  game["dialog"]["elite_ironclad_isotope_reacquired"] = "dx_br_brcq_cque_wzan_cire";
  game["dialog"]["elite_ironclad_isotope_secured"] = "dx_br_brcq_cque_wzan_p1et";
  game["dialog"]["elite_ironclad_chopper_step_start"] = "dx_br_brcq_cque_wzan_p2st";
  game["dialog"]["elite_ironclad_chopper_enemy_step_start"] = "dx_br_brcq_cque_wzan_p2se";
  game["dialog"]["elite_ironclad_drive_stolen"] = "dx_br_brcq_cque_wzan_cdst";
  game["dialog"]["elite_ironclad_drive_extract_start"] = "dx_br_brcq_cque_wzan_cdse";
  game["dialog"]["elite_ironclad_drive_enemy_extract_start"] = "dx_br_brcq_cque_wzan_cdea";
  game["dialog"]["elite_ironclad_drive_extracted_cq_failed"] = "dx_br_brcq_cque_wzan_cdet";
  game["dialog"]["elite_ironclad_drive_extract_success"] = "dx_br_brcq_cque_wzan_cdee";
  game["dialog"]["elite_ironclad_drive_enemy_secured"] = "dx_br_brcq_cque_wzan_cdce";
  game["dialog"]["elite_ironclad_drive_recovered"] = "dx_br_brcq_cque_wzan_cdrt";
  game["dialog"]["elite_ironclad_drive_reacquired"] = "dx_br_brcq_cque_wzan_cdre";
  game["dialog"]["elite_ironclad_drive_secured"] = "dx_br_brcq_cque_wzan_p2et";
  game["dialog"]["elite_ironclad_bunker_step_start"] = "dx_br_brcq_cque_wzan_p3st";
  game["dialog"]["elite_ironclad_bunker_enemy_step_start"] = "dx_br_brcq_cque_wzan_p2ee";
  game["dialog"]["elite_ironclad_bunker_secured"] = "dx_br_brcq_cque_wzan_cktp";
  game["dialog"]["elite_ironclad_bunker_enemy_secured"] = "dx_br_brcq_cque_wzan_p3se";
  game["dialog"]["elite_ironclad_payload_step_start"] = "dx_br_brcq_cque_wzan_cmct";
  game["dialog"]["elite_ironclad_payload_enemy_step_start"] = "dx_br_brcq_cque_wzan_cmce";
  game["dialog"]["elite_ironclad_payload_isotope_delivered"] = "dx_br_brcq_cque_wzan_cest";
  game["dialog"]["elite_ironclad_payload_enemy_isotope_delivered"] = "dx_br_brcq_cque_wzan_cese";
  game["dialog"]["elite_ironclad_payload_secured"] = "dx_br_brcq_cque_wzan_cflt";
  game["dialog"]["elite_ironclad_payload_enemy_secured"] = "dx_br_brcq_cque_wzan_cfle";
  game["dialog"]["elite_ironclad_cq_team_failed"] = "dx_br_brcq_cque_wzan_cmdt";
  game["dialog"]["elite_ironclad_missile_disabled_saviors"] = "dx_br_brcq_cque_wzan_cmdi";
  game["dialog"]["elite_ironclad_missile_disabled"] = "dx_br_brcq_cque_wzan_cmde";
  game["dialog"]["elite_ironclad_missile_launched"] = "dx_br_brcq_cque_wzan_cmdf";
  game["dialog"]["elite_ironclad_enemy_missile_launched"] = "dx_br_brcq_cque_wzan_mide";
}

function private on_player_connect(params) {
  if(!isbot(self)) {
    thread function_17715133f6c0f7ba();
  }
}

function function_86e69830b4062c31(params) {
  level endon(#"game_ended");
  players = function_f81ca1b90e8b97d6(params);
  delay = params.delay ?? 0;

  foreach(player in players) {
    if(isbot(player)) {
      continue;
    }

    player thread br_public::brleaderdialogplayer(params.var_22392512aa68e918, player, undefined, undefined, delay, undefined, "");
  }
}

function private function_f81ca1b90e8b97d6(params) {
  assert(isDefined(params.scope), "<dev string:x24>");
  var_9e40a5a4915e509b = [];

  if(level.elite_ironclad.var_d87e380efda88326) {
    var_9e40a5a4915e509b = teams::getteamdata(level.elite_ironclad.var_d87e380efda88326, "players");
  }

  switch (params.scope) {
    case 0:
      return level.players;
    case 1:
      return var_9e40a5a4915e509b;
    case 2:
      var_2f0e7e6815a92743 = arraycopy(level.players);
      return arrayremove(var_2f0e7e6815a92743, var_9e40a5a4915e509b);
    case 3:
      assert(isDefined(params.team), "<dev string:x41>");
      return teams::getteamdata(params.team, "players");
  }
}

function private function_17715133f6c0f7ba() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");
  level flags::function_2f3408423ccc9b2e("infil_animatic_complete");
}