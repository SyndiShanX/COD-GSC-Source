/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_25f60d241ab08921.gsc
**********************************************/

#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_d79e60c8a8de0591;

function function_5de80b69cadf84b8() {
  ob_gametype_story_mission::add_start("OB_ARIES_RIVER_INTRO", {
    #loadout: {
      #rarity: 1, #index: 0
    }, #joinspawn: 1, #power: "aries_launch", #difficulty: 1
  });
  ob_gametype_story_mission::add_start("OB_ARIES_RIVER_JUNGLE", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_ARIES_RIVER_WATERFALL", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_ARIES_RIVER_MINEFIELD", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_ARIES_RIVER_BARGE", {
    #joinspawn: 1
  });
}

function function_962c4f9cb7a921e9() {
  ob_gametype_story_mission::add_start("OB_ARIES_NIGHTMARE_INTRO", {
    #loadout: {
      #rarity: 1, #index: 1
    }, #progressspawn: 0, #difficulty: 2
  });
  ob_gametype_story_mission::add_start("OB_ARIES_NIGHTMARE_CORRIDOR", {
    #joinspawn: 1, #power: "sag_intro"});
  ob_gametype_story_mission::add_start("OB_ARIES_NIGHTMARE_MAZE", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_ARIES_NIGHTMARE_CONTAINERTOWER");
  ob_gametype_story_mission::add_start("OB_ARIES_NIGHTMARE_CRASHSITE", {
    #joinspawn: 1
  });
}

function function_26078fc52e194559() {
  ob_gametype_story_mission::add_start("OB_ARIES_BOSS_INTRO", {
    #loadout: {
      #rarity: 1, #index: 2
    }, #progressspawn: 0
  });
  ob_gametype_story_mission::add_start("OB_ARIES_BOSS_PHASEONE", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_ARIES_BOSS_PHASETWO", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_ARIES_BOSS_PHASETHREE", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_ARIES_BOSS_OUTRO");
}

function function_e436133437cda485() {
  ob_gametype_story_mission::add_start("ACTIVITY_STORY_RETURN", {
    #storycontract: #"aries_complete"});
}

function function_3fd951b2f2b783a1() {
  ob_gametype_story_mission::add_start("OB_ARIES_NM_JUNGLE", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_ARIES_NM_BARGE", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_ARIES_NM_BOSS", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_ARIES_NM_REWARD");
}