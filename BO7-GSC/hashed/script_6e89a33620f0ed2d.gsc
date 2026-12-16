/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6e89a33620f0ed2d.gsc
**********************************************/

#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_23c896690c713ef2;

function function_f7cbd36156eb36b0() {
  ob_gametype_story_mission::add_start("OB_CAPRICORN_INTRO", {
    #loadout: {
      #var_f91170067a6d805c: 1, #rarity: 1, #index: 0
    }, #joinspawn: 1, #power: "capricorn_launch", #difficulty: 2
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_HIJACK", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_HIJACK_VIP");
  ob_gametype_story_mission::add_start("OB_CAPRICORN_HIJACK_BOSS");
  ob_gametype_story_mission::add_start("OB_CAPRICORN_HIJACK_THROTTLE");
  ob_gametype_story_mission::add_start("OB_CAPRICORN_FORGE", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_FORGE_01", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_FORGE_02");
  ob_gametype_story_mission::add_start("OB_CAPRICORN_FORGE_RETURN_TO_ELEVATOR", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_FORGE_RESTRICTED_AREA", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_FORGE_RESTRICTED_AREA_COMPUTER_START", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_FORGE_RESTRICTED_AREA_COMPUTER", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_FORGE_RESTRICTED_AREA_GARAGE_COMPLETED", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_ROJI", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_ROJI_GAME_CENTER", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_ROJI_ROOFTOP", {
    #joinspawn: 1, #power: "aqua_intro"});
  ob_gametype_story_mission::add_start("OB_CAPRICORN_ROJI_ROOFTOP_ELEVATOR", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_CAPRICORN_ROOF");
  ob_gametype_story_mission::add_start("OB_CAPRICORN_ROOF_EMP");
  ob_gametype_story_mission::add_start("ACTIVITY_STORY_RETURN", {
    #storycontract: #"capricorn_complete"
  });
}