/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7dfad52114571a85.gsc
**********************************************/

#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_ad09a443c9b6429e;

function function_dde497892d9a4eca() {
  ob_gametype_story_mission::add_start("OB_VIRGO_FREEWAY_INTRO", {
    #loadout: {
      #rarity: 2, #index: 0
    }, #joinspawn: 1, #power: "virgo_launch", #difficulty: 2
  });
  ob_gametype_story_mission::add_start("OB_VIRGO_FREEWAY_INVERTED");
  ob_gametype_story_mission::add_start("OB_VIRGO_FREEWAY_BROKEN");
  ob_gametype_story_mission::add_start("OB_VIRGO_FREEWAY_PARKOUR");
  ob_gametype_story_mission::add_start("OB_VIRGO_FREEWAY_CRASHSITE");
  ob_gametype_story_mission::add_start("OB_VIRGO_FREEWAY_DRONE");
}

function function_2410a69c1fa2d233() {
  ob_gametype_story_mission::add_start("OB_VIRGO_JAPAN_INTRO", {
    #power: "virgo_launch", #difficulty: 2
  });
  ob_gametype_story_mission::add_start("OB_VIRGO_JAPAN_FIGHT", {
    #power: "cancer_intro", #difficulty: 3
  });
}

function function_e15d9f76a8b270bd() {
  ob_gametype_story_mission::add_start("OB_VIRGO_CARRIER_INTRO", {
    #power: "cancer_intro", #difficulty: 3
  });
  ob_gametype_story_mission::add_start("OB_VIRGO_CARRIER_2");
  ob_gametype_story_mission::add_start("OB_VIRGO_CARRIER_3");
}

function function_b22efc63f5e59851() {
  ob_gametype_story_mission::add_start("OB_VIRGO_NM_JPN", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_VIRGO_NM_LA", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_VIRGO_NM_CARRIER", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_VIRGO_NM_REWARD");
}

function function_47f8cd4d310fc003() {
  ob_gametype_story_mission::add_start("ACTIVITY_STORY_RETURN", {
    #storycontract: #"virgo_complete"
  });
}