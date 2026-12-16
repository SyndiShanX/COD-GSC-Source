/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_441ed1e831256735.gsc
**********************************************/

#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_3d0e89fcae161ec7;

function function_7c9d046e3ec59f53() {
  ob_gametype_story_mission::add_start("OB_LEO_FACILITY_INTRO_IGC", {
    #loadout: {
      #var_f91170067a6d805c: 1, #rarity: 0, #index: 0
    }, #joinspawn: 1, #power: "leo_launch", #difficulty: 1
  });
  ob_gametype_story_mission::add_start("OB_LEO_FACILITY_INTRO", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_LEO_FACILITY_PRESENTATION");
  ob_gametype_story_mission::add_start("OB_LEO_FACILITY_LABS", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_LEO_FACILITY_MACGUFFIN");
  ob_gametype_story_mission::add_start("OB_LEO_FACILITY_MACGUFFIN_CORE", {
    #loadout: {
      #var_f91170067a6d805c: 1, #rarity: 1, #index: 0
    }, #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_LEO_FACILITY_ESCAPE_1", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_LEO_FACILITY_CRADLE");
  ob_gametype_story_mission::add_start("OB_LEO_FACILITY_ESCAPE_2");
  ob_gametype_story_mission::add_start("OB_LEO_FACILITY_TO_JUNGLE");
}

function function_8efae75b2bbd10f() {
  ob_gametype_story_mission::add_start("OB_LEO_JUNGLE_INTRO", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_LEO_JUNGLE_VILLAGE", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_LEO_JUNGLE_MANSION");
  ob_gametype_story_mission::add_start("OB_LEO_JUNGLE_MANSION_DEFEND");
}

function function_d64c96fadd5aae1b() {
  ob_gametype_story_mission::add_start("OB_LEO_NM_ATRIUM", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_LEO_NM_MACGUFFIN", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_LEO_NM_JUNGLE", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_LEO_NM_REWARD");
}

function function_26c9c0f6bd70a428() {
  ob_gametype_story_mission::add_start("ACTIVITY_STORY_RETURN", {
    #storycontract: #"leo_complete"
  });
}