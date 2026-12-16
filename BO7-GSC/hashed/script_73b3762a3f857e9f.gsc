/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73b3762a3f857e9f.gsc
**********************************************/

#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_2a93e3dea6adc42e;

function function_3e73da858166a840() {
  ob_gametype_story_mission::add_start("OB_GEMINI_TUNNELS_INTRO", {
    #loadout: {
      #rarity: 2, #index: 0
    }, #forceloadout: 1, #var_8504ec12ea75e5d0: 1, #joinspawn: 1, #power: "gemini_launch", #difficulty: 3
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_TUNNELS_SOLITARY", {
    #forceloadout: 1, #var_8504ec12ea75e5d0: 1, #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_TUNNELS_PRISON", {
    #var_8504ec12ea75e5d0: 1, #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_TUNNELS_ANTEROOM", {
    #loadout: {
      #rarity: 2, #index: 4
    }, #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_TUNNELS_ELEVATOR");
  ob_gametype_story_mission::add_start("OB_GEMINI_TUNNELS_MINE", {
    #loadout: {
      #rarity: 2, #index: 1
    }, #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_TUNNELS_PIT", {
    #joinspawn: 1
  });
}

function function_c4b14cf6527efb77() {
  ob_gametype_story_mission::add_start("OB_GEMINI_CABIN_INTRO", {
    #loadout: {
      #rarity: 3, #index: 2
    }, #progressspawn: 0, #power: "gemini_launch", #difficulty: 3
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_CABIN_WILDERNESS", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_CABIN_INITIALMEMORY", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_CABIN_MEMORYCAPTURE", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_CABIN_BARRAGE", {
    #joinspawn: 1
  });
}

function function_e49a3335192f8ba2() {
  ob_gametype_story_mission::add_start("OB_GEMINI_PRISON_INTRO", {
    #difficulty: 3
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_PRISON_UNDERGROUND", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_PRISON_MINECARTS", {
    #loadout: {
      #rarity: 3, #index: 3
    }, #joinspawn: 1, #power: "taurus_intro"});
  ob_gametype_story_mission::add_start("OB_GEMINI_PRISON_ARMORY", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_PRISON_TOPSIDE", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_PRISON_FINALPUSH");
}

function function_9f3cf62b9569d0d8() {
  ob_gametype_story_mission::add_start("ACTIVITY_STORY_RETURN", {
    #storycontract: #"gemini_complete"});
}

function function_de670c7a031e6ad6() {
  ob_gametype_story_mission::add_start("OB_GEMINI_NM_1", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_NM_2", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_NM_3", {
    #joinspawn: 1
  });
  ob_gametype_story_mission::add_start("OB_GEMINI_NM_REWARD");
}