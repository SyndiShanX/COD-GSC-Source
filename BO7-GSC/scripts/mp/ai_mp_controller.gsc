/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ai_mp_controller.gsc
*******************************************/

#using script_1069786fefca321e;
#using script_27f25067f25f18e3;
#using script_30a611dc97bb45c;
#using script_33e3590e7eb028f3;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\agents\agent_juggernaut.gsc;
#using script_47921c3b43f0ab85;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_50689c1d9e3ef00a;
#using script_56e2519a4d33f9a2;
#using script_728c42c3a24edb82;
#using script_7980b6b79a1821a0;
#using script_7af4b8f37e520205;
#using script_d63697598f8e713;
#using scripts\anim\battlechatter;
#using scripts\anim\squadmanager;
#using scripts\common\ai;
#using scripts\common\ai_formation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_fortress;
#using scripts\mp\ai_reinforcements;
#using scripts\mp\flags;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\mp_agent;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\mp_dialogue;
#using scripts\mp\mp_gameskill;
#using scripts\mp\operator;
#using scripts\mp\poi;
#using scripts\mp\weapons;

#namespace ai_mp_controller;

function init() {
  if(level.supportsai) {
    return;
  }

  if(getdvarint(@ "hash_544b3ba28c5f683e", 0) > 0) {
    while(!isDefined(level.struct_class_names)) {
      waitframe();
    }

    waitframe();
    function_b50f545dc4a7e563();
    aibudget_init();
    flags::gameflaginit("<dev string:x24>", 1);
    level.var_12432cff12cc38ec = 0;
    return;
  }

  level.supportsai = 1;

  if(!isDefined(level.var_6721bad5ee3a000e)) {
    level.var_6721bad5ee3a000e = &function_c19c505141ec3b3;
  }

  level.var_df336712f37ebfc0 = getdvarint(@ "hash_acf59b5e363165c0", isbrgamemode() || isDefined(level.gametypebundle) && level.gametypebundle.var_1871344e2bf24e24);
  level.var_2d69be251661fd85 = gettime();
  level.var_a86c082b7074bf97 = -1;
  battlechatter::init_battlechatter();
  mp_dialogue::main();
  utility::registersharedfunc(#"ai_mp_controller", #"hash_87d113f09dbe31bb", &function_1b5040888fcd52e1);
  utility::registersharedfunc(#"ai_mp_controller", #"hash_35dcbf8d092b58a2", &function_d5798cf0bfdab8d8);
  utility::registersharedfunc(#"ai_mp_controller", #"priority_removebydormancyid", &priority_removebydormancyid);
  utility::registersharedfunc(#"ai_mp_controller", #"priority_setbydormancyid", &priority_setbydormancyid);
  utility::registersharedfunc(#"ai_mp_controller", #"hash_1a919983fa6cb7b2", &priority_set);
  utility::registersharedfunc(#"ai_mp_controller", #"priority_remove", &priority_remove);
  utility::registersharedfunc(#"ai_mp_controller", #"hash_9af2ef785ead0adb", &processagentspawned);
  utility::registersharedfunc(#"ai_mp_controller", #"hash_eef1e1b9713bdbdf", &ai_behavior::behavior_executebehaviorpackage);
  utility::registersharedfunc(#"ai_mp_controller", #"ai_mp_requestspawnagent", &ai_mp_requestspawnagent);
  utility::registersharedfunc(#"ai_mp_controller", #"hash_cbe331215c7d5cdf", &agent_utils::function_d77442145c568a4e);
  utility::registersharedfunc(#"ai_mp_controller", #"hash_8bc70bcda391eb5b", &agent_utils::function_86157c3fbf5fdea2);
  utility::registersharedfunc(#"ai_mp_controller", #"hash_6ecc3979ca9e3ce5", &agent_utils::function_585134f4744c6f80);
  utility::registersharedfunc(#"damage", #"hash_d6fbc570c8d76b1b", &function_1817416dc969f7da);
  utility::registersharedfunc(#"tier", #"hash_2cef2ff38ede644e", &agent_utils::function_baae17b379cbf627);
  utility::registersharedfunc(#"tier", #"hash_7f4313e5bd22fca0", &agent_utils::overridetier1, 1);
  utility::registersharedfunc(#"tier", #"hash_7f4316e5bd2301b9", &agent_utils::overridetier2, 1);
  utility::registersharedfunc(#"tier", #"hash_7f4315e5bd230006", &agent_utils::overridetier3, 1);
  utility::registersharedfunc(#"tier", #"hash_3eff69e4f7d1946", &agent_utils::function_b2a6b18b708b3149, 1);
  utility::registersharedfunc(#"tier", #"hash_dcb70b5c1e709956", &agent_utils::overridetier3, 1);
  utility::registersharedfunc(#"tier", #"hash_ab66859af3456a4d", &agent_utils::function_f9382e10c82dfc88, 1);
  utility::registersharedfunc(#"hash_7f3306f82c401483", #"hash_618a75dc298bbef6", &agent_utils::function_ae6f0da4f7ad0d7d, 1);
  utility::registersharedfunc(#"hash_7f3306f82c401483", #"hash_28787cc02985b77e", &agent_utils::function_c5a3c9817f49ef90, 1);
  level.var_962c97feafeead0d = getdvarint(@ "hash_935057b8878ca60c", 1);
  level.var_a5af60fbe5a82e8b = getdvarint(@ "hash_db81671bbb108b36", 2);
  level.agentmaxdamage = utility::function_edc4cc03e9e60b3e(@ "scr_agent_maxdamage", 22, level.gametypebundle.agentmaxdamage);
  level.agentmaxdamage_assault = utility::function_edc4cc03e9e60b3e(@ "scr_agent_maxdamage_assault", 24, level.gametypebundle.var_cb05aa5cf6615a91);
  level.var_cbad58ee40f08d58 = utility::function_edc4cc03e9e60b3e(@ "hash_a0e4fae35860ceca", 12, level.gametypebundle.var_e497094ade5f8373);
  level.agentmaxdamage_sniper = utility::function_edc4cc03e9e60b3e(@ "scr_agent_maxdamage_sniper", 95, level.gametypebundle.var_ec517403a4e31a2d);
  level.agentmaxdamage_shotgun = utility::function_edc4cc03e9e60b3e(@ "scr_agent_maxdamage_shotgun", 15, level.gametypebundle.var_fc573893f9ffe96c);
  level.agentmaxdamage_melee = utility::function_edc4cc03e9e60b3e(@ "scr_agent_maxdamage_melee", 90, level.gametypebundle.var_7a9347629a1f3d3e);
  level.agentmaxdamage_explosive = utility::function_edc4cc03e9e60b3e(@ "scr_agent_maxdamage_explosive", 75, level.gametypebundle.var_a5335999779d2dc5);
  level.var_973576b7b9b719fa = utility::function_48f723fdc612ec65(@ "hash_b98593547931ba38", 0.6, level.gametypebundle.var_c4a53f3183c3ccae);
  level.var_27992b614e2aed12 = [];
  level.var_7c80ccb6f168b387 = [];
  level.var_27992b614e2aed12["unset"]["default"] = -1;
  level.var_27992b614e2aed12["unset"]["assault"] = -1;
  level.var_27992b614e2aed12["unset"]["smg"] = -1;
  level.var_27992b614e2aed12["unset"]["sniper"] = -1;
  level.var_27992b614e2aed12["unset"]["shotgun"] = -1;
  level.var_27992b614e2aed12["unset"]["melee"] = -1;
  level.var_27992b614e2aed12["unset"]["explosive"] = -1;
  level.var_27992b614e2aed12["zero"]["default"] = 0;
  level.var_27992b614e2aed12["zero"]["assault"] = 0;
  level.var_27992b614e2aed12["zero"]["smg"] = 0;
  level.var_27992b614e2aed12["zero"]["sniper"] = 0;
  level.var_27992b614e2aed12["zero"]["shotgun"] = 0;
  level.var_27992b614e2aed12["zero"]["melee"] = 0;
  level.var_27992b614e2aed12["zero"]["explosive"] = 0;
  level.var_27992b614e2aed12["tier1"]["default"] = 22;
  level.var_27992b614e2aed12["tier1"]["assault"] = 24;
  level.var_27992b614e2aed12["tier1"]["smg"] = 12;
  level.var_27992b614e2aed12["tier1"]["sniper"] = 95;
  level.var_27992b614e2aed12["tier1"]["shotgun"] = 15;
  level.var_27992b614e2aed12["tier1"]["melee"] = 75;
  level.var_27992b614e2aed12["tier1"]["explosive"] = 70;
  level.var_27992b614e2aed12["tier2"]["default"] = 25;
  level.var_27992b614e2aed12["tier2"]["assault"] = 28;
  level.var_27992b614e2aed12["tier2"]["smg"] = 15;
  level.var_27992b614e2aed12["tier2"]["sniper"] = 95;
  level.var_27992b614e2aed12["tier2"]["shotgun"] = 20;
  level.var_27992b614e2aed12["tier2"]["melee"] = 85;
  level.var_27992b614e2aed12["tier2"]["explosive"] = 70;
  level.var_27992b614e2aed12["tier3"]["default"] = 27;
  level.var_27992b614e2aed12["tier3"]["assault"] = 32;
  level.var_27992b614e2aed12["tier3"]["smg"] = 19;
  level.var_27992b614e2aed12["tier3"]["sniper"] = 95;
  level.var_27992b614e2aed12["tier3"]["shotgun"] = 22;
  level.var_27992b614e2aed12["tier3"]["melee"] = 95;
  level.var_27992b614e2aed12["tier3"]["explosive"] = 80;
  level.var_27992b614e2aed12["weak"]["default"] = 18;
  level.var_27992b614e2aed12["weak"]["assault"] = 19;
  level.var_27992b614e2aed12["weak"]["smg"] = 7;
  level.var_27992b614e2aed12["weak"]["sniper"] = 76;
  level.var_27992b614e2aed12["weak"]["shotgun"] = 9;
  level.var_27992b614e2aed12["weak"]["melee"] = 72;
  level.var_27992b614e2aed12["weak"]["explosive"] = 60;
  level.var_27992b614e2aed12["strong"]["default"] = 38;
  level.var_27992b614e2aed12["strong"]["assault"] = 48;
  level.var_27992b614e2aed12["strong"]["smg"] = 30;
  level.var_27992b614e2aed12["strong"]["sniper"] = 95;
  level.var_27992b614e2aed12["strong"]["shotgun"] = 30;
  level.var_27992b614e2aed12["strong"]["melee"] = 140;
  level.var_27992b614e2aed12["strong"]["explosive"] = 140;
  level.var_27992b614e2aed12["lethal"]["default"] = 48;
  level.var_27992b614e2aed12["lethal"]["assault"] = 58;
  level.var_27992b614e2aed12["lethal"]["smg"] = 24;
  level.var_27992b614e2aed12["lethal"]["sniper"] = 200;
  level.var_27992b614e2aed12["lethal"]["shotgun"] = 24;
  level.var_27992b614e2aed12["lethal"]["melee"] = 175;
  level.var_27992b614e2aed12["lethal"]["explosive"] = 175;
  level.var_27992b614e2aed12["unbound"]["default"] = -2;
  level.var_27992b614e2aed12["unbound"]["assault"] = -2;
  level.var_27992b614e2aed12["unbound"]["smg"] = -2;
  level.var_27992b614e2aed12["unbound"]["sniper"] = -2;
  level.var_27992b614e2aed12["unbound"]["shotgun"] = -2;
  level.var_27992b614e2aed12["unbound"]["melee"] = -2;
  level.var_27992b614e2aed12["unbound"]["explosive"] = -2;
  level.var_4bf7c002c2c0e0a8 = getdvarint(@ "hash_8a59524527d46b22", 300);
  level.var_be00c685d7099d10 = getdvarint(@ "hash_63dce1152bb58b16", 65);
  level.var_a959ed5cd2b0fb0a = getdvarint(@ "hash_da44b8831307450b", 1);
  level.var_8c351edc899ab15e = getdvarint(@ "hash_d3907cde9245b595", 1);
  level.var_85b3b139b14e4343 = getdvarint(@ "hash_fb2f8a1043ba19ae", 3);
  level.var_b678d24a0aec8f54 = getdvarint(@ "hash_c50d996d34978b41", 25);
  level.var_5e310e55990fb19d = utility::function_edc4cc03e9e60b3e(@ "hash_dd4b78a52dda1944", 0, level.gametypebundle.var_236f2c716efab9d6);
  level.var_12432cff12cc38ec = 0;
  function_b50f545dc4a7e563();
  setDvar(@ "ai_accuracy_attackercountdecrease", 0.85);
  setDvar(@ "ai_accuracy_attackercountmax", 3);
  function_a9c8ea63c69e7eb4(getdvarint(@ "hash_39fe1e5fe7d89e6e", 8) * 1000);
  function_6edb2482fec4dbc7(getdvarint(@ "hash_fa88bd128990512b", 200));
  level.ai_badPathHandler = &ai_behavior::ai_badPathHandler;

  if(!level.var_88b3cfa83abf5242) {
    utility::callsharedfunc(#"tier", #"hash_618a75dc298bbef6");
  }

  if(!level.var_dd60cff6560fb12b) {
    utility::callsharedfunc(#"tier", #"hash_2cef2ff38ede644e");
  }

  ai_reinforcements::reinforce_init();
  agent_utils::dormancy_init();
  aibudget_init();
  callback::add(#"on_ai_killed", &on_ai_killed);
  callback::add(#"hash_10831fc4ff641282", &ai_behavior::function_95907b4a97fb73ca);
  function_6556068e5d3a2fe5();
  function_141f09ffc03beb1f();
  function_73c9c3d8234c49f();
  level thread function_e597fa23157bd4cb();
  function_c41f3735fb9f0dee();

  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  if(getdvarint(@ "hash_98d02294a9885211", 0) > 0) {
    level thread function_3cf10f713e8c73a4();
  }

  level thread function_b18ed6d433e55711();
  level thread function_93c8600eb211249a();
  level thread debug_categories();
  level thread function_c485ec4757aa42c9();
  level thread function_3f7338ed91a78eb0();
  level thread function_f72d260c31341293();
  level thread debug_nuke();
  level thread function_e8e589db23ae9971();
  level thread function_27e0e65f0c900ae1();
  level thread function_18c64c1f24043900();

  if(poi::poi_issystemactive()) {
    level thread function_306b91bd37bec667();
  }

  ai_behavior::behavior_init();

  if(getdvarint(@ "hash_5a01142d62d08a10", 1) == 1) {
    function_f03b4790912a8e21(1);
  }

  flags::gameflaginit("ai_controller_init", 1);

  level thread ai_behavior::function_2272871b72e71f8c();
  level thread function_29cbb450c6f0ad35();

  level thread function_f6fe0ea547011708();
  level thread spawn_spawnai();
  level thread function_ef732a9a0e8daff8();
}

function private function_ef732a9a0e8daff8() {
  level.var_1b1a764b5a2ea44f = [];

  if(common_item::items_isenabled() && isDefined(level.gametypebundle.var_eb7205440f51ec93)) {
    foreach(entry in level.gametypebundle.var_eb7205440f51ec93) {
      level.var_1b1a764b5a2ea44f[entry.type] = entry.list;
    }
  }
}

function function_7415f2b98f305b24(val) {
  assert(isDefined(val));
  level.var_df336712f37ebfc0 = val;

  foreach(agent in level.agentarray) {
    if(agent && !agent.var_a497abde3dd04e22) {
      agent.ignoreall = val;
    }
  }
}

function function_37d99639a8500c2f(val) {
  assert(isDefined(val));
  level.agentmaxdamage_override = val;
}

function function_e61fc070bb8a111e() {
  level.agentmaxdamage_override = undefined;
}

function function_1817416dc969f7da(evictim, initial_damage, armordelta, helmetdelta) {
  return armordelta + helmetdelta;
}

function function_73c9c3d8234c49f() {
  level.spawnset = [];
  level.var_3aa713bdc3cb58ab = [];
  level.var_bc73fe1f3e6ab90e = "guard";

  if(isDefined(level.gamemodebundle)) {
    if(isDefined(level.gamemodebundle.var_8546ba3d27ef53ca)) {
      level.var_afcf9bea8dc5ff2 = getDvar(@ "hash_63c67beb18bd058d", level.gamemodebundle.var_8546ba3d27ef53ca);
    }
  }

  if(!isDefined(level.var_afcf9bea8dc5ff2)) {
    level.var_afcf9bea8dc5ff2 = getDvar(@ "hash_63c67beb18bd058d", "mp/spawnset_tuning_base.csv");
  }

  if(!tableexists(level.var_afcf9bea8dc5ff2)) {
    println("<dev string:x37>" + level.var_afcf9bea8dc5ff2 + "<dev string:x77>");
    return;
  }

  table = level.var_afcf9bea8dc5ff2;
  numrows = tablelookupgetnumrows(table);

  for(i = 0; i < numrows; i++) {
    var_b0e4ce106e051380 = tolower(tablelookupbyrow(table, i, 0));

    if(!isDefined(level.spawnset[var_b0e4ce106e051380])) {
      level.spawnset[var_b0e4ce106e051380] = [];
    }

    aitype = tolower(tablelookupbyrow(table, i, 1));
    typechance = tablelookupbyrow(table, i, 2);

    if(typechance == "0") {
      continue;
    }

    if(isDefined(typechance)) {
      if(!isDefined(level.var_3aa713bdc3cb58ab[var_b0e4ce106e051380])) {
        level.var_3aa713bdc3cb58ab[var_b0e4ce106e051380] = [];
      }

      level.var_3aa713bdc3cb58ab[var_b0e4ce106e051380][aitype] = int(typechance);
    }

    level.spawnset[var_b0e4ce106e051380][level.spawnset[var_b0e4ce106e051380].size] = aitype;
  }

  foreach(index, var_f0ce706e52f68847 in level.var_3aa713bdc3cb58ab) {
    var_d57d0671b52e7e75 = 0;

    foreach(chance in var_f0ce706e52f68847) {
      if(chance != 0) {
        var_d57d0671b52e7e75 = 1;
      }
    }

    if(!var_d57d0671b52e7e75) {
      level.var_3aa713bdc3cb58ab[index] = undefined;
    }
  }
}

function isvalidboss(aitype) {
  if(isDefined(level.gamemodebundle.var_119e6e41f96ce845)) {
    if(!issubstr(aitype, "boss")) {
      return false;
    }

    if(issubstr(aitype, "jugg_minigun")) {
      return istrue(level.gamemodebundle.var_d7d46cc8b32a9617);
    }

    if(issubstr(aitype, "jugg_grenade")) {
      return istrue(level.gamemodebundle.var_539b26d76c9ef0ba);
    }
  }

  return false;
}

function function_a7802a3d4292c781(basetype) {
  return tolower(basetype) == "pow";
}

function function_b50f545dc4a7e563() {
  level.var_e811ca27bdb3f3a0 = strtok(getDvar(@ "hash_dc8bd21525b46322", ""), " ");
  level.var_cd4e803e8bacf910 = strtok(getDvar(@ "hash_303c35ad66a81232", ""), " ");
  level.var_afd11bf80d0b43eb = getDvar(@ "hash_61b167251c9aa724", "ar");
}

function function_c82ad53bf69763f4(type) {
  if(!isDefined(type)) {
    return 0;
  }

  return arraycontains(level.var_e811ca27bdb3f3a0, type);
}

function function_a02f38a7d728e0b5(type) {
  if(!isDefined(type)) {
    return 0;
  }

  return arraycontains(level.var_cd4e803e8bacf910, type);
}

function function_6a6ed7333d6575c3(aitype) {
  if(!isDefined(aitype)) {
    return false;
  }

  tokens = strtok(aitype, "_");

  foreach(basetype in level.var_e811ca27bdb3f3a0) {
    if(arraycontains(tokens, basetype)) {
      return true;
    }
  }

  return false;
}

function function_32b7182f3fd68764(aitype) {
  if(!isDefined(aitype)) {
    return false;
  }

  tokens = strtok(aitype, "_");

  foreach(basetype in level.var_cd4e803e8bacf910) {
    if(arraycontains(tokens, basetype)) {
      return true;
    }
  }

  return false;
}

function function_f7aef6871cda828(basetype = level.var_afd11bf80d0b43eb, tiernum = 1, nationality) {
  if(tiernum > 3) {
    tiernum = 3;
  } else if(tiernum < 1) {
    tiernum = 1;
  }

  if(!isDefined(nationality)) {
    nationality = function_d8829485c05e8c1(basetype);
  }

  if(basetype == "jugg") {
    return (level.agentprefix + basetype + "_" + nationality);
  }

  if(!isDefined(level.agentprefix)) {
    level.agentprefix = "enemy_mp_";
  }

  if(function_a7802a3d4292c781(basetype)) {
    prefix = level.var_8ec3fb17bc60a3dd;
  } else {
    prefix = level.agentprefix;
  }

  if(level.var_5eb32b40214cd2f0) {
    tiername = level.var_1b758c2cba77ad6d[tiernum] ?? "soldier";
    return (prefix + tiername + "_" + basetype + "_" + nationality);
  }

  return level.agentprefix + basetype + "_tier" + tiernum + "_" + nationality;
}

function function_ac54b3e73517562e(subarea, var_f1d5f5b769f5fb43, groupname, var_c205895358ef94da = 1) {
  if(level.var_15fb757c9b81d8c4) {
    if(!isDefined(subarea)) {
      subarea = function_f6661c324ccb3836(var_f1d5f5b769f5fb43, undefined, undefined, 1);
    }

    groupid = function_7c4eb2a03864d853(function_194ab657916a88db(subarea), 1, groupname, var_c205895358ef94da, undefined, undefined, 1);
  }

  return groupid;
}

function private function_6af1673c64d38889(subarea, var_f1d5f5b769f5fb43) {
  if(level.var_15fb757c9b81d8c4 && getdvarint(@ "hash_520514762c795b5f", 1) == 1) {
    groupid = function_ac54b3e73517562e(subarea, var_f1d5f5b769f5fb43, "default_group");
  }

  return groupid;
}

function private function_141f09ffc03beb1f() {
  level.agent_funcs["soldier"]["on_damaged"] = &namespace_3d78262d89dbe647::callbacksoldieragentdamaged;
  level.agent_funcs["soldier"]["gametype_on_killed"] = &mp_agent_damage::callbacksoldieragentgametypekilled;
  level.agent_funcs["juggernaut"]["on_damaged"] = &agent_juggernaut::function_627f8022f4c1c67b;
  level.agent_funcs["juggernaut"]["gametype_on_killed"] = &mp_agent_damage::callbacksoldieragentgametypekilled;
  level.agent_funcs["dog"]["on_damaged"] = &namespace_3d78262d89dbe647::callbacksoldieragentdamaged;
  level.agent_funcs["dog"]["gametype_on_killed"] = &mp_agent_damage::callbacksoldieragentgametypekilled;
}

function spawn(params) {
  if(!level.supportsai) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "Spawn failed because the level doesn't support AI" ?? "undefined"]);
    assert(getdvarint(@ "hash_544b3ba28c5f683e", 0) == 1, "<dev string:x86>");
    return;
  }

  if(!isstring(params.agenttype)) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "Spawn failed because the agentType was undefined or not a string" ?? "undefined"]);
    assertmsg("<dev string:xb8>");
    return;
  }

  if(!isstring(params.priority)) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "Spawn failed because the priority was undefined or not a string" ?? "undefined"]);
    assertmsg("<dev string:xf9>");
    return;
  }

  if(!isstring(params.category)) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "Spawn failed because the category was undefined or not a string" ?? "undefined"]);
    assertmsg("<dev string:x139>");
    return;
  }

  if(!isvector(params.groundspawnorigin)) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "Spawn failed because the groundSpawnOrigin was undefined or not a vector" ?? "undefined"]);
    assertmsg("<dev string:x179>");
    return;
  }

  if(function_32b7182f3fd68764(params.agenttype)) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "Spawn failed because the agentType: " + params.agenttype + (" has been banned with with dvar scr_ai_remove" ?? "undefined")]);
    return;
  }

  if(!function_9054551769234331(params.agenttype)) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "Spawn failed because the agentType: " + params.agenttype + (" is invalid. Perhaps it is not included in the map?" ?? "undefined")]);
    assertmsg("<dev string:x1c2>" + params.agenttype + "<dev string:x1e7>");
    return;
  }

  if(params.var_a79f90eb7b145708 && !function_70e37a6815917e5f(1, 0)) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "Spawn failed because it was a revive from dormancy, but we were at max agents. This shouldn't be possible" ?? "undefined"]);
    assertmsg("<dev string:x21b>");
    return;
  }

  if(poi::poi_issystemactive()) {
    if(!isDefined(params.subarea)) {
      params.subarea = function_f6661c324ccb3836(params.groundspawnorigin, undefined, undefined, 1);
    }

    if(params.subarea && !utility::callsharedfunc(#"poi", #"hash_9b17147de3c397e2", params.subarea.areaname)) {
      dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "Spawn failed because this area is not active: " + (params.subarea.areaname ?? "undefined")]);
      assertmsg("<dev string:x285>" + params.subarea.areaname);
      return;
    }

    if(params.subarea.poiname && !utility::callsharedfunc(#"poi", #"poi_ispoiactive", params.subarea.poiname)) {
      dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "Spawn failed because this POI is not active: " + (params.subarea.poiname ?? "undefined")]);
      assertmsg("<dev string:x2b4>" + params.subarea.poiname);
      return;
    }

    if(params.subarea) {
      if(!isDefined(params.subarea.var_a81a24188ad05f66)) {
        params.subarea.var_a81a24188ad05f66 = 0;
      }
    }
  }

  if(!isDefined(params.team)) {
    params.team = agent_utils::function_25b40f5accbca0dd(undefined, params.agenttype);
  }

  if(!params.insidegoalvolume && (!flags::gameflag("prematch_done") || level.var_6c32e5d8baac049b)) {
    params.insidegoalvolume = utility::callsharedfunc(#"hash_5d54e1705b88815c", #"hash_52dba1b85cf38a4", params.groundspawnorigin);

    if(params.insidegoalvolume.targetname) {
      linkednode = utility::getStruct(params.insidegoalvolume.targetname, "target");

      if(linkednode.script_noteworthy && issubstr(linkednode.script_noteworthy, "cluster")) {
        params.var_9798188c1cb9a97b = 0;
      }
    }
  }

  if(!params.var_a79f90eb7b145708) {
    if(!isDefined(params.groupid)) {
      params.groupid = function_6af1673c64d38889(params.subarea, params.groundspawnorigin);
    }
  }

  params.groundspawnorigin = getclosestpointonnavmesh(params.groundspawnorigin);

  if(!isDefined(params.var_6fa67e79a0942892)) {
    params.var_6fa67e79a0942892 = 0;
  }

  if(isstring(params.var_6fa67e79a0942892)) {
    if(params.var_6fa67e79a0942892 == "Defend Position") {
      params.var_6fa67e79a0942892 = 1;
    } else {
      params.var_6fa67e79a0942892 = 0;
    }
  }

  if(!isDefined(params.category)) {
    params.category = "unassigned";
  }

  if(!isDefined(params.subcategory)) {
    params.subcategory = "unassigned";
  }

  if(!isDefined(params.var_4f8a92ebabf37ee)) {
    params.var_4f8a92ebabf37ee = 1;
  }

  if(!isDefined(params.var_9798188c1cb9a97b)) {
    params.var_9798188c1cb9a97b = 1;
  }

  params.priorityint = agent_utils::function_d6d4e4f85ad3876c(params.priority);
  spawndormant = params.forcedormant || !params.var_a79f90eb7b145708 && level.allowdormancy && params.var_4f8a92ebabf37ee && (!flags::gameflagexists("prematch_done") || !flags::gameflag("prematch_done"));

  if(spawndormant) {
    if(isDefined(params.subarea)) {
      var_36724054957fbcc9 = 1;
      params.subarea.var_a81a24188ad05f66++;
    }

    if(!function_9054551769234331(params.agenttype)) {
      dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "ERROR: validateAITypeName: Trying to spawn aiType " + params.agenttype + (" that doesn't exist, please add aitype to level csv" ?? "undefined")]);
      assertmsg("<dev string:x2e2>" + params.agenttype + "<dev string:x315>");
      return;
    }

    level.var_da421a2c7bc7a428.var_b86f9258513f2261++;
    dormancyid = agent_utils::function_83ec6d81ae3010dd(params.agenttype, params.groundspawnorigin, params.spawnangles, params.priority, params.category, params.subcategory, params.groupname, params.team, params.destination, params.subarea, params.skipstealth, undefined, undefined, undefined, params.var_7c3d2067c04172bc, params.insidegoalvolume, params.var_6fa67e79a0942892, params.var_9798188c1cb9a97b, params.groupid, params.var_95ac5561735900db, params.var_de7f7876b1020497);
    processagentspawned(dormancyid, params.var_7fdb4b2f6d5b70fc);
    utility::callsharedfunc(#"poi", #"hash_c9d6c5f47427d6a7", params.groundspawnorigin, params.subarea, params.destination, dormancyid);
    priority_setbydormancyid(dormancyid, params.priority);
    function_d5798cf0bfdab8d8(dormancyid, params.category, params.subcategory, params.subarea);

    if(var_36724054957fbcc9) {
      params.subarea.var_a81a24188ad05f66--;
    }

    utility::callsharedfunc(#"analytics", #"hash_1b43a4c3481d4020", params.groundspawnorigin, params.agenttype);
    return dormancyid;
  }

  if(params.var_a79f90eb7b145708) {
    params.spawnattempts = 1;
  } else {
    if(!isDefined(level.var_ffc70913a984203d)) {
      level.var_ffc70913a984203d = [];
    }

    level.var_ffc70913a984203d[level.var_ffc70913a984203d.size] = params;
    level thread function_5f420d7fc9be796b();
    params utility::ent_flag_wait("spawn");
  }

  if(params.subarea) {
    var_36724054957fbcc9 = 1;
    params.subarea.var_a81a24188ad05f66++;
  }

  for(i = 0; i < 3 && params.spawnattempts > 0; i++) {
    var_806f9532c17f4724 = !params.var_a79f90eb7b145708 && !function_5c695081e6879c5f(1, params.category, params.groundspawnorigin, params.subarea, spawndormant);

    if(var_806f9532c17f4724) {
      [success, _] = function_5bfa6c76d9ee8a56(params.priority, params.groundspawnorigin, params.subarea, level.var_12432cff12cc38ec);

      if(!success) {
        message = "tryToMakeSpaceForAgent failed for " + params.agenttype + " at " + params.groundspawnorigin + " priority: " + params.priority + " because there were no agents to kill with a lower priority. AI Count: " + function_6c8e1135c28125d0("everybody");
        println(message);
        dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", message ?? "undefined"]);
        params.spawnattempts = 0;

        if(var_36724054957fbcc9) {
          params.subarea.var_a81a24188ad05f66--;
        }

        return;
      } else {
        println("<dev string:x349>" + params.agenttype + "<dev string:x36f>" + params.groundspawnorigin + "<dev string:x374>" + params.priority + "<dev string:x380>" + function_6c8e1135c28125d0("<dev string:x38b>"));
      }
    }

    agent = function_a19eb749238534b3(params.agenttype, params.groundspawnorigin, params.spawnangles, params.priority, params.category, params.subcategory, params.groupname, params.team, params.destination, params.subarea, params.skipstealth, params.var_7c3d2067c04172bc, params.var_cae8263562118c46);

    if(agent) {
      params.spawnattempts = 0;
      break;
    }

    waitframe();
  }

  if(!agent) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", params.agenttype ?? "undefined", "ground_spawn_origin_x", params.groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", params.groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", params.groundspawnorigin[2] ?? 0, "spawn_angles_x", params.spawnangles[0] ?? 0, "spawn_angles_y", params.spawnangles[1] ?? 0, "spawn_angles_z", params.spawnangles[2] ?? 0, "priority", params.priority ?? "undefined", "category", params.category ?? "undefined", "subcategory", params.subcategory ?? "undefined", "group_name", params.groupname ?? "undefined", "team", params.team ?? "undefined", "destination_x", params.destination[0] ?? 0, "destination_y", params.destination[1] ?? 0, "destination_z", params.destination[2] ?? 0, "sub_area_name", params.subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", params.skipstealth ?? 0, "revive_from_dormancy", params.var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", params.var_4f8a92ebabf37ee ?? 1, "agent_override_types", params.var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", params.forcedormant ?? 0, "result", "ERROR: Max spawn attempts exceeded of aiType: " + (params.agenttype ?? "undefined")]);
    assertmsg("<dev string:x395>" + params.agenttype);
    return;
  }

  if(!params.var_a79f90eb7b145708 && level.var_15fb757c9b81d8c4) {
    function_b44bc58cb5fea251(agent, params.groupid);
  }

  if(!params.var_4f8a92ebabf37ee) {
    agent.var_4f8a92ebabf37ee = 0;
  }

  agent.groupid = params.groupid;
  agent.var_95ac5561735900db = params.var_95ac5561735900db;
  agent.var_de7f7876b1020497 = params.var_de7f7876b1020497;
  agent.var_7c3d2067c04172bc = params.var_7c3d2067c04172bc;
  agent.var_6fa67e79a0942892 = params.var_6fa67e79a0942892;
  agent.var_9798188c1cb9a97b = params.var_9798188c1cb9a97b;
  agent.insidegoalvolume = params.insidegoalvolume;
  agent.spawn_loc = agent.origin;

  if(params.skipstealth) {
    agent.script_groupname = params.groupname;
  }

  if(var_36724054957fbcc9) {
    params.subarea.var_a81a24188ad05f66--;
  }

  utility::callsharedfunc(#"analytics", #"hash_a108c16468a5b31e", agent);

  if(0 && params.category == "<dev string:x3c4>") {
    thread debug::drawsphere(params.groundspawnorigin, 64, 500, (0, 1, 0));
  }

  utility::callsharedfunc(#"logging", #"addevent", "<dev string:x3cc>", "<dev string:x3d8>" + params.priority, params.category + "<dev string:x3e2>" + params.subcategory, undefined, undefined, undefined, undefined, params.groundspawnorigin);

  if(var_806f9532c17f4724 && getdvarint(@ "hash_bcbe3309344bb6d2", 0) == 1) {
    level thread utility::draw_arrow_time(agent.origin + (0, 0, 250), agent.origin + (0, 0, 3000), (0, 1, 0), 120);
    print3d(agent.origin + (0, 0, 105), "<dev string:x3e4>", (0, 1, 0), 1, 0.6, 6000);
    print3d(agent.origin + (0, 0, 90), "<dev string:x400>" + params.priority, (0, 1, 0), 1, 0.4, 6000);
    print3d(agent.origin + (0, 0, 80), "<dev string:x40b>" + params.category, (0, 1, 0), 1, 0.4, 6000);
    print3d(agent.origin + (0, 0, 70), "<dev string:x416>" + params.subcategory, (0, 1, 0), 1, 0.4, 6000);
    println("<dev string:x424>" + params.priority + "<dev string:x449>" + params.category + "<dev string:x458>" + params.subcategory);
  }

  if(gettime() == level.var_a86c082b7074bf97) {
    assertmsg("<dev string:x46a>");
  }

  level.var_a86c082b7074bf97 = gettime();

  processagentspawned(agent, params.var_7fdb4b2f6d5b70fc);
  utility::callsharedfunc(#"hash_7f3306f82c401483", #"hash_28787cc02985b77e", agent, params.agenttype);
  agent.revive_bleedouttime = 12000;
  agent.var_a2591b7b6a16fd5d = 1;
  agent.var_91ede26d566695da = 1000;
  return agent;
}

function private function_5f420d7fc9be796b() {
  if(level.var_17f3fe4c496fe1ea) {
    return;
  }

  level.var_17f3fe4c496fe1ea = 1;

  if(level.var_15fb757c9b81d8c4) {
    function_a05013fdf74ddefa();
  }

  var_68e929eb8ae1058 = undefined;

  while(level.var_ffc70913a984203d.size) {
    if(!var_68e929eb8ae1058) {
      foreach(params in level.var_ffc70913a984203d) {
        if(!var_68e929eb8ae1058 || params.priorityint < var_68e929eb8ae1058.priorityint) {
          var_68e929eb8ae1058 = params;
        }
      }
    }

    if(!isDefined(var_68e929eb8ae1058.spawnattempts)) {
      var_68e929eb8ae1058.spawnattempts = 3;
      var_68e929eb8ae1058 utility::ent_flag_set("spawn");
    }

    waittillframeend();
    var_68e929eb8ae1058.spawnattempts -= 1;

    if(var_68e929eb8ae1058.spawnattempts <= 0) {
      level.var_ffc70913a984203d = arrayremove(level.var_ffc70913a984203d, var_68e929eb8ae1058);
      var_68e929eb8ae1058 = undefined;
    }

    waitframe();
  }

  level.var_17f3fe4c496fe1ea = undefined;

  if(level.var_15fb757c9b81d8c4) {
    function_50eaa7bac1992d13();
  }
}

function function_539a41091505b15b() {
  self notify(#"hash_db43d3fffc68f85f");
  self endon(#"hash_db43d3fffc68f85f");
  function_a05013fdf74ddefa();
  wait(level.var_2d69be251661fd85 + level.frameduration - gettime()) / 1000;
  function_50eaa7bac1992d13();
}

function ai_mp_requestspawnagent(agenttype, groundspawnorigin, spawnangles, priority, category = "unassigned", subcategory = "unassigned", groupname, team, destination, subarea, skipstealth, var_a79f90eb7b145708, var_4f8a92ebabf37ee = 1, var_7fdb4b2f6d5b70fc, forcedormant, var_7c3d2067c04172bc, insidegoalvolume, var_6fa67e79a0942892, var_9798188c1cb9a97b = 1, groupid, var_95ac5561735900db, var_cae8263562118c46, var_de7f7876b1020497) {
  if(isdmzgamemode() && getdvarint(@ "hash_82c557f1c5dcf777", 1) == 1) {
    return spawn({
      #var_de7f7876b1020497: var_de7f7876b1020497, #var_cae8263562118c46: var_cae8263562118c46, #var_95ac5561735900db: var_95ac5561735900db, #groupid: groupid, #var_9798188c1cb9a97b: var_9798188c1cb9a97b, #var_6fa67e79a0942892: var_6fa67e79a0942892, #insidegoalvolume: insidegoalvolume, #var_7c3d2067c04172bc: var_7c3d2067c04172bc, #forcedormant: forcedormant, #var_7fdb4b2f6d5b70fc: var_7fdb4b2f6d5b70fc, #var_4f8a92ebabf37ee: var_4f8a92ebabf37ee, #var_a79f90eb7b145708: var_a79f90eb7b145708, #skipstealth: skipstealth, #subarea: subarea, #destination: destination, #team: team, #groupname: groupname, #subcategory: subcategory, #category: category, #priority: priority, #spawnangles: spawnangles, #groundspawnorigin: groundspawnorigin, #agenttype: agenttype
    });
  }

  if(!level.supportsai) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", agenttype ?? "undefined", "ground_spawn_origin_x", groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", groundspawnorigin[2] ?? 0, "spawn_angles_x", spawnangles[0] ?? 0, "spawn_angles_y", spawnangles[1] ?? 0, "spawn_angles_z", spawnangles[2] ?? 0, "priority", priority ?? "undefined", "category", category ?? "undefined", "subcategory", subcategory ?? "undefined", "group_name", groupname ?? "undefined", "team", team ?? "undefined", "destination_x", destination[0] ?? 0, "destination_y", destination[1] ?? 0, "destination_z", destination[2] ?? 0, "sub_area_name", subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", skipstealth ?? 0, "revive_from_dormancy", var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", var_4f8a92ebabf37ee ?? 1, "agent_override_types", var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", forcedormant ?? 0, "result", "Spawn failed because the level doesn't support AI" ?? "undefined"]);
    return;
  }

  if(!isDefined(agenttype)) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", agenttype ?? "undefined", "ground_spawn_origin_x", groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", groundspawnorigin[2] ?? 0, "spawn_angles_x", spawnangles[0] ?? 0, "spawn_angles_y", spawnangles[1] ?? 0, "spawn_angles_z", spawnangles[2] ?? 0, "priority", priority ?? "undefined", "category", category ?? "undefined", "subcategory", subcategory ?? "undefined", "group_name", groupname ?? "undefined", "team", team ?? "undefined", "destination_x", destination[0] ?? 0, "destination_y", destination[1] ?? 0, "destination_z", destination[2] ?? 0, "sub_area_name", subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", skipstealth ?? 0, "revive_from_dormancy", var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", var_4f8a92ebabf37ee ?? 1, "agent_override_types", var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", forcedormant ?? 0, "result", "Spawn failed because the agentType was undefined" ?? "undefined"]);
    return;
  }

  if(function_32b7182f3fd68764(agenttype)) {
    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", agenttype ?? "undefined", "ground_spawn_origin_x", groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", groundspawnorigin[2] ?? 0, "spawn_angles_x", spawnangles[0] ?? 0, "spawn_angles_y", spawnangles[1] ?? 0, "spawn_angles_z", spawnangles[2] ?? 0, "priority", priority ?? "undefined", "category", category ?? "undefined", "subcategory", subcategory ?? "undefined", "group_name", groupname ?? "undefined", "team", team ?? "undefined", "destination_x", destination[0] ?? 0, "destination_y", destination[1] ?? 0, "destination_z", destination[2] ?? 0, "sub_area_name", subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", skipstealth ?? 0, "revive_from_dormancy", var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", var_4f8a92ebabf37ee ?? 1, "agent_override_types", var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", forcedormant ?? 0, "result", "Spawn failed because the agentType: " + agenttype + (" has been banned with with dvar scr_ai_remove" ?? "undefined")]);
    return;
  }

  assert(isDefined(groundspawnorigin) && isDefined(priority) && isDefined(category), "<dev string:x507>");
  assert(isstring(category), "<dev string:x55a>");

  if(!isDefined(subarea)) {
    subarea = function_f6661c324ccb3836(groundspawnorigin, undefined, undefined, 1);
  }

  if(isDefined(subarea) && poi::poi_issystemactive()) {
    isareaactive = utility::callsharedfunc(#"poi", #"hash_9b17147de3c397e2", subarea.areaname);

    if(!isareaactive) {
      println("<dev string:x58d>" + subarea.areaname + "<dev string:x5b7>");
      dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", agenttype ?? "undefined", "ground_spawn_origin_x", groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", groundspawnorigin[2] ?? 0, "spawn_angles_x", spawnangles[0] ?? 0, "spawn_angles_y", spawnangles[1] ?? 0, "spawn_angles_z", spawnangles[2] ?? 0, "priority", priority ?? "undefined", "category", category ?? "undefined", "subcategory", subcategory ?? "undefined", "group_name", groupname ?? "undefined", "team", team ?? "undefined", "destination_x", destination[0] ?? 0, "destination_y", destination[1] ?? 0, "destination_z", destination[2] ?? 0, "sub_area_name", subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", skipstealth ?? 0, "revive_from_dormancy", var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", var_4f8a92ebabf37ee ?? 1, "agent_override_types", var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", forcedormant ?? 0, "result", "Spawn failed because this area is not active: " + (subarea.areaname ?? "undefined")]);
      return;
    }

    if(isDefined(subarea.poiname)) {
      ispoiactive = utility::callsharedfunc(#"poi", #"poi_ispoiactive", subarea.poiname);

      if(!ispoiactive) {
        println("<dev string:x5c8>" + subarea.poiname + "<dev string:x5b7>");
        dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", agenttype ?? "undefined", "ground_spawn_origin_x", groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", groundspawnorigin[2] ?? 0, "spawn_angles_x", spawnangles[0] ?? 0, "spawn_angles_y", spawnangles[1] ?? 0, "spawn_angles_z", spawnangles[2] ?? 0, "priority", priority ?? "undefined", "category", category ?? "undefined", "subcategory", subcategory ?? "undefined", "group_name", groupname ?? "undefined", "team", team ?? "undefined", "destination_x", destination[0] ?? 0, "destination_y", destination[1] ?? 0, "destination_z", destination[2] ?? 0, "sub_area_name", subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", skipstealth ?? 0, "revive_from_dormancy", var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", var_4f8a92ebabf37ee ?? 1, "agent_override_types", var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", forcedormant ?? 0, "result", "Spawn failed because this POI is not active: " + (subarea.poiname ?? "undefined")]);
        return;
      }
    }
  }

  if(!isDefined(team)) {
    team = agent_utils::function_25b40f5accbca0dd(undefined, agenttype);
  }

  spawndormant = !var_a79f90eb7b145708 && level.allowdormancy && var_4f8a92ebabf37ee;

  if(spawndormant && !forcedormant) {
    spawndormant = !flags::gameflagexists("prematch_done") || flags::gameflagexists("prematch_done") && !flags::gameflag("prematch_done");
  }

  var_36724054957fbcc9 = 0;

  if(isDefined(subarea) && !isDefined(subarea.var_a81a24188ad05f66)) {
    subarea.var_a81a24188ad05f66 = 0;
  }

  success = 0;
  groundspawnorigin = getclosestpointonnavmesh(groundspawnorigin);

  if(!isDefined(insidegoalvolume) && (!flags::gameflag("prematch_done") || level.var_6c32e5d8baac049b)) {
    insidegoalvolume = utility::callsharedfunc(#"hash_5d54e1705b88815c", #"hash_52dba1b85cf38a4", groundspawnorigin);

    if(insidegoalvolume && insidegoalvolume.targetname) {
      linkednode = utility::getStruct(insidegoalvolume.targetname, "target");

      if(linkednode.script_noteworthy && issubstr(linkednode.script_noteworthy, "cluster")) {
        var_9798188c1cb9a97b = 0;
      }
    }
  }

  if(!var_a79f90eb7b145708) {
    if(!isDefined(groupid)) {
      groupid = function_6af1673c64d38889(subarea, groundspawnorigin);
    }
  }

  var_89281547acb19ed9 = level.var_15fb757c9b81d8c4;
  var_31cd142b069f25e3 = var_89281547acb19ed9 && var_a79f90eb7b145708;

  if(spawndormant) {
    if(isDefined(subarea)) {
      var_36724054957fbcc9 = 1;
      subarea.var_a81a24188ad05f66++;
    }

    if(!function_9054551769234331(agenttype)) {
      return;
    }

    level.var_da421a2c7bc7a428.var_b86f9258513f2261++;
    dormancyid = agent_utils::function_83ec6d81ae3010dd(agenttype, groundspawnorigin, spawnangles, priority, category, subcategory, groupname, team, destination, subarea, skipstealth, undefined, undefined, undefined, var_7c3d2067c04172bc, insidegoalvolume, var_6fa67e79a0942892, var_9798188c1cb9a97b, groupid, var_95ac5561735900db, var_de7f7876b1020497);
    processagentspawned(dormancyid, var_7fdb4b2f6d5b70fc);
    utility::callsharedfunc(#"poi", #"hash_c9d6c5f47427d6a7", groundspawnorigin, subarea, destination, dormancyid);
    priority_setbydormancyid(dormancyid, priority);
    function_d5798cf0bfdab8d8(dormancyid, category, subcategory, subarea);

    if(var_36724054957fbcc9) {
      subarea.var_a81a24188ad05f66--;
    }

    if(utility::issharedfuncdefined(#"analytics", #"hash_1b43a4c3481d4020")) {
      [[utility::getsharedfunc(#"analytics", #"hash_1b43a4c3481d4020")]](groundspawnorigin, agenttype);
    }

    return dormancyid;
  }

  assert(!var_31cd142b069f25e3 || function_70e37a6815917e5f(1, 0));
  var_7a6d859df4c2ee8 = 1;

  if(!var_a79f90eb7b145708) {
    var_7a6d859df4c2ee8 = function_5c695081e6879c5f(1, category, groundspawnorigin, subarea, spawndormant);
  }

  if(!var_7a6d859df4c2ee8) {
    [success, var_ab0e886cd95a1b2d] = function_5bfa6c76d9ee8a56(priority, groundspawnorigin, subarea, level.var_12432cff12cc38ec);

    if(!success) {
      println("<dev string:x5f1>" + agenttype + "<dev string:x614>");
      dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", agenttype ?? "undefined", "ground_spawn_origin_x", groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", groundspawnorigin[2] ?? 0, "spawn_angles_x", spawnangles[0] ?? 0, "spawn_angles_y", spawnangles[1] ?? 0, "spawn_angles_z", spawnangles[2] ?? 0, "priority", priority ?? "undefined", "category", category ?? "undefined", "subcategory", subcategory ?? "undefined", "group_name", groupname ?? "undefined", "team", team ?? "undefined", "destination_x", destination[0] ?? 0, "destination_y", destination[1] ?? 0, "destination_z", destination[2] ?? 0, "sub_area_name", subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", skipstealth ?? 0, "revive_from_dormancy", var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", var_4f8a92ebabf37ee ?? 1, "agent_override_types", var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", forcedormant ?? 0, "result", "tryToMakeSpaceForAgent failed because there were no agents to kill with a lower priority" ?? "undefined"]);
      return;
    }

    println("<dev string:x650>" + var_ab0e886cd95a1b2d);

    if(level.var_2d69be251661fd85 <= gettime()) {
      level.var_2d69be251661fd85 = gettime() + 2 * level.frameduration;
    }
  }

  if(level.var_2d69be251661fd85 > gettime() && !var_31cd142b069f25e3 || !var_7a6d859df4c2ee8) {
    level.var_2d69be251661fd85 += level.frameduration;

    if(var_89281547acb19ed9) {
      level thread function_539a41091505b15b();
    }

    level.var_12432cff12cc38ec++;
    wait(level.var_2d69be251661fd85 - gettime()) / 1000;
    level.var_12432cff12cc38ec--;
  }

  if(isDefined(subarea)) {
    var_36724054957fbcc9 = 1;
    subarea.var_a81a24188ad05f66++;
  }

  agent = function_a19eb749238534b3(agenttype, groundspawnorigin, spawnangles, priority, category, subcategory, groupname, team, destination, subarea, skipstealth, var_7c3d2067c04172bc, var_cae8263562118c46);

  if(!isDefined(agent)) {
    var_91cc72b623e68406 = agenttype;

    if(isDefined(level.var_1e2c07e345d293d1)) {
      var_91cc72b623e68406 = [[level.var_1e2c07e345d293d1]](var_91cc72b623e68406);
    }

    dlog_recordevent("dlog_event_ai_spawn_attempt_fail", ["agent_type", agenttype ?? "undefined", "ground_spawn_origin_x", groundspawnorigin[0] ?? 0, "ground_spawn_origin_y", groundspawnorigin[1] ?? 0, "ground_spawn_origin_z", groundspawnorigin[2] ?? 0, "spawn_angles_x", spawnangles[0] ?? 0, "spawn_angles_y", spawnangles[1] ?? 0, "spawn_angles_z", spawnangles[2] ?? 0, "priority", priority ?? "undefined", "category", category ?? "undefined", "subcategory", subcategory ?? "undefined", "group_name", groupname ?? "undefined", "team", team ?? "undefined", "destination_x", destination[0] ?? 0, "destination_y", destination[1] ?? 0, "destination_z", destination[2] ?? 0, "sub_area_name", subarea.var_fc6b0ef2b452122e ?? "undefined", "skip_stealth", skipstealth ?? 0, "revive_from_dormancy", var_a79f90eb7b145708 ?? 0, "can_spawn_dormant", var_4f8a92ebabf37ee ?? 1, "agent_override_types", var_7fdb4b2f6d5b70fc ?? "undefined", "force_dormant", forcedormant ?? 0, "result", "_spawnAgent returned undefined, type: " + var_91cc72b623e68406 + ", IsAITypeNameValid: " + isaitypenamevalid(var_91cc72b623e68406) + (". check the console.log for: Failed to spawn agent of ai type..." ?? "undefined")]);
    return;
  }

  if(!var_a79f90eb7b145708 && level.var_15fb757c9b81d8c4) {
    function_b44bc58cb5fea251(agent, groupid);
  }

  if(!var_4f8a92ebabf37ee) {
    agent.var_4f8a92ebabf37ee = 0;
  }

  agent.groupid = groupid;
  agent.var_95ac5561735900db = var_95ac5561735900db;
  agent.var_de7f7876b1020497 = var_de7f7876b1020497;
  agent.var_7c3d2067c04172bc = var_7c3d2067c04172bc;
  agent.spawn_loc = agent.origin;

  if(!isDefined(var_6fa67e79a0942892)) {
    var_6fa67e79a0942892 = 0;
  } else if(isstring(var_6fa67e79a0942892)) {
    if(var_6fa67e79a0942892 == "Defend Position") {
      var_6fa67e79a0942892 = 1;
    } else {
      var_6fa67e79a0942892 = 0;
    }
  }

  agent.var_6fa67e79a0942892 = var_6fa67e79a0942892;
  agent.var_9798188c1cb9a97b = var_9798188c1cb9a97b;
  agent.insidegoalvolume = insidegoalvolume;

  if(skipstealth) {
    agent.script_groupname = groupname;
  }

  if(var_36724054957fbcc9) {
    subarea.var_a81a24188ad05f66--;
  }

  if(utility::issharedfuncdefined(#"analytics", #"hash_a108c16468a5b31e")) {
    [[utility::getsharedfunc(#"analytics", #"hash_a108c16468a5b31e")]](agent);
  }

  if(0 && category == "<dev string:x3c4>") {
    thread debug::drawsphere(groundspawnorigin, 64, 500, (0, 1, 0));
  }

  if(utility::issharedfuncdefined(#"logging", #"addevent")) {
    [[utility::getsharedfunc(#"logging", #"addevent")]]("<dev string:x3cc>", "<dev string:x3d8>" + priority, category + "<dev string:x3e2>" + subcategory, undefined, undefined, undefined, undefined, groundspawnorigin);
  }

  if(!var_7a6d859df4c2ee8 && getdvarint(@ "hash_bcbe3309344bb6d2", 0) == 1) {
    level thread utility::draw_arrow_time(agent.origin + (0, 0, 250), agent.origin + (0, 0, 3000), (0, 1, 0), 120);
    print3d(agent.origin + (0, 0, 105), "<dev string:x3e4>", (0, 1, 0), 1, 0.6, 6000);
    print3d(agent.origin + (0, 0, 90), "<dev string:x400>" + priority, (0, 1, 0), 1, 0.4, 6000);
    print3d(agent.origin + (0, 0, 80), "<dev string:x40b>" + category, (0, 1, 0), 1, 0.4, 6000);
    print3d(agent.origin + (0, 0, 70), "<dev string:x416>" + subcategory, (0, 1, 0), 1, 0.4, 6000);
    println("<dev string:x424>" + priority + "<dev string:x449>" + category + "<dev string:x458>" + subcategory);
  }

  if(level.var_2d69be251661fd85 <= gettime()) {
    level.var_2d69be251661fd85 = gettime() + level.frameduration;
  }

  if(gettime() == level.var_a86c082b7074bf97) {
    println("<dev string:x46a>");
  }

  level.var_a86c082b7074bf97 = gettime();
  processagentspawned(agent, var_7fdb4b2f6d5b70fc);
  utility::callsharedfunc(#"hash_7f3306f82c401483", #"hash_28787cc02985b77e", agent, agenttype);
  agent.revive_bleedouttime = 12000;
  agent.var_a2591b7b6a16fd5d = 1;
  agent.var_91ede26d566695da = 1000;
  return agent;
}

function function_9054551769234331(agenttype) {
  if(!isaitypenamevalid(agenttype)) {
    println("<dev string:x2e2>" + agenttype + "<dev string:x315>");
    return false;
  }

  return true;
}

function private function_a19eb749238534b3(agenttype, groundspawnorigin, spawnangles, priority, category, subcategory, groupname, team, destination, subarea, skipstealth, var_7c3d2067c04172bc, var_cae8263562118c46) {
  if(!isDefined(groundspawnorigin)) {
    return;
  }

  agent = mp_agent::spawnnewagentaitype(agenttype, groundspawnorigin, spawnangles, team, undefined, undefined, undefined, var_cae8263562118c46);

  if(!isDefined(agent)) {
    return;
  }

  agent.baseaccuracy = getdvarfloat(@ "hash_8aa5333ca3f377e5", 0.72);
  agent.accuracy = agent.baseaccuracy;

  if(agent.behaviortreeasset != % "rusher" && agent.unittype != "dog") {
    agent.pathenemylookahead = 50;
    agent.pathenemyfightdist = 192;
    agent.meleechargedistvsplayer = 120;
  }

  agent pushplayer(1);

  if(!getdvarint(@ "hash_cb7e65d3dff416a6", 1)) {
    agent setplayeradvanceduavdot(1);
  }

  if(poi::poi_issystemactive()) {
    utility::callsharedfunc(#"poi", #"hash_ff67e64a1cc4f956", agent, subarea, destination);
  }

  agent agent_utility::initplayerscriptvariables(1);
  agent.var_c6ac93c72ca9ad5e = getdvarint(@ "hash_45a2b4489e57d085", 0);
  function_d5798cf0bfdab8d8(agent, category, subcategory, subarea);
  priority_set(agent, priority);
  overridehealth = agent_utils::gethealthmax(agenttype);

  if(overridehealth > 0) {
    agent mp_agent::set_agent_health(overridehealth);
  }

  if(!level.var_dedc9aa98a73db9c) {
    agent thread ai_behavior::function_f9ddb917447a3aee(agent);
  }

  if(!function_228c61aaad28be29(agenttype).iscivilian) {
    if(!skipstealth) {
      function_eaa1a7e8a93ead9f(agent, groupname, subarea);
    } else {
      agent thread function_84f4b660279c3105();
    }

    agent_utils::function_b2aa0272588a7cdb(agent, 0);
    agent thread squadmanager::addtosquad();
    agent thread weapons::watchgrenadeusage();
  }

  agent thread ai_behavior::function_5a3ac98c90419d38();

  agenttier = agent.tier;

  if(!isDefined(agenttier)) {
    agenttier = "undefined";
  }

  dlog_recordevent("dlog_event_dmz_ai_spawn", ["spawn_id", agent.persistent_unique_id, "ai_pos_x", groundspawnorigin[0], "ai_pos_y", groundspawnorigin[1], "ai_pos_z", groundspawnorigin[2], "ai_type", agenttype, "ai_tier", agenttier, "ai_status", "unknown", "ai_category", category, "ai_subcat", subcategory, "priority", priority, "ai_weapon_primary", agent.primaryweapon.basename, "ai_weapon_secondary", agent.secondaryweapon.basename, "ai_weapon_grenade", agent.grenadeweapon.basename, "match_time_elapsed", gettime()]);
  return agent;
}

function function_b86341658788836c(node, areaname, subarea, var_b0e4ce106e051380, basetype, tier, nationality, optionalorigin) {
  if(!isDefined(basetype) && isDefined(node.aitype) && !issubstr(tolower(node.aitype), "none")) {
    basetype = tolower(node.aitype);
  }

  if(isDefined(basetype) && function_c82ad53bf69763f4(basetype)) {
    basetype = level.var_afd11bf80d0b43eb;
  }

  if(isDefined(node) && isDefined(node.script_noteworthy) && !issubstr(node.script_noteworthy, "<custom")) {
    aitype = node.script_noteworthy;

    if(function_32b7182f3fd68764(aitype)) {
      return;
    }

    if(function_6a6ed7333d6575c3(aitype)) {
      aitype = function_f7aef6871cda828(level.var_afd11bf80d0b43eb, tier, nationality);
    }
  } else {
    if(!isDefined(tier)) {
      tier = function_b5b96d25a6551932(node, subarea);
    }

    if(!isDefined(nationality)) {
      nationality = function_5e289eb1f49885c4(node, subarea);
    }

    if(!isDefined(basetype)) {
      if(!isDefined(var_b0e4ce106e051380)) {
        var_b0e4ce106e051380 = node.script_spawnset;
      }

      if(!(isDefined(node) && isDefined(node.script_noteworthy))) {
        basetype = function_e0390bd2e60129e2(var_b0e4ce106e051380, tier);
      } else {
        basetype = function_c432e43e66484b0f(node, tier);
      }
    }

    if(function_c82ad53bf69763f4(basetype)) {
      basetype = level.var_afd11bf80d0b43eb;
    }

    if(level.var_bc9012f254b7c104 && tier == 1) {
      if(optionalorigin) {
        var_16ba410437a14cd3 = optionalorigin;
      } else if(node) {
        var_16ba410437a14cd3 = node.origin;
      }

      if(var_16ba410437a14cd3) {
        var_f4a7329f6cb09ca1 = ai_fortress::function_a38917c33bb50ae3(var_16ba410437a14cd3);

        if(!var_f4a7329f6cb09ca1 && (basetype == "smg" || basetype == "shotgun")) {
          basetype = "ar";
        } else if(var_f4a7329f6cb09ca1 && basetype == "ar") {
          basetype = utility::cointoss() ? "smg" : "shotgun";
        }
      }
    }

    [basetype, tier] = function_645f17b4110b6735(basetype, tier);
    aitype = function_f7aef6871cda828(basetype, tier, nationality);
  }

  if(!isaitypenamevalid(aitype)) {
    basetype = "ar";
    aitype = function_f7aef6871cda828(basetype, tier, nationality);
  }

  return aitype;
}

function function_c432e43e66484b0f(node, tier) {
  if(isDefined(node.aitype) && !issubstr(tolower(node.aitype), "none")) {
    return node.aitype;
  }

  if(isDefined(node.script_spawnset)) {
    return function_e0390bd2e60129e2(node.script_spawnset, tier);
  }

  if(!isDefined(node.script_noteworthy)) {
    return function_e0390bd2e60129e2(undefined, tier);
  }

  tokens = strtok(tolower(node.script_noteworthy), "_");

  if(tokens.size == 1 || tokens.size == 2 && tokens[1] == "stationary") {
    return function_e0390bd2e60129e2(undefined, tier);
  } else if(tolower(tokens[0]) == "spawnset" || tolower(tokens[1]) == "spawnset") {
    var_b0e4ce106e051380 = function_cbac12bacf43b992(node);
    return function_e0390bd2e60129e2(var_b0e4ce106e051380, tier);
  } else if(tokens.size >= 3 && tokens[1] == "stationary") {
    if(tolower(tokens[2]) == "spawnset") {
      var_b0e4ce106e051380 = function_cbac12bacf43b992(node);
      return function_e0390bd2e60129e2(var_b0e4ce106e051380, tier);
    } else {
      return tokens[2];
    }
  }

  return tokens[1];
}

function function_645f17b4110b6735(type, tier) {
  if(!(isDefined(type) && isDefined(tier))) {
    return [type, tier];
  }

  if(!level.var_5eb32b40214cd2f0) {
    if(type == "firebug" && tier != 1) {
      return ["firebug", 1];
    }

    if(type == "strikeunit" && tier != 3) {
      return ["ar", 1];
    }

    if(type == "wolf" && tier != 1) {
      return ["wolf", 1];
    }

    if(type == "dog" && tier != 1) {
      return ["dog", 1];
    }

    return [type, tier];
  }

  if(type == "strikeunit" && tier != 3) {
    return [level.var_afd11bf80d0b43eb, tier];
  }

  if(type == "lmg" && tier == 1) {
    return [level.var_afd11bf80d0b43eb, 1];
  }

  if(type == "rifleman" && tier == 3) {
    return ["rifleman", 2];
  }

  if(type == "sniper" && tier != 3) {
    return ["rifleman", tier];
  }

  if(type == "rpg" && tier == 3) {
    return ["rpg", 2];
  }

  if(type == "antiair" && tier == 1) {
    return [level.var_afd11bf80d0b43eb, 1];
  }

  if(type == "squadlead" && tier == 1) {
    return [level.var_afd11bf80d0b43eb, 1];
  }

  if(type == "recon" && tier == 1) {
    return [level.var_afd11bf80d0b43eb, 1];
  }

  if(type == "wolf" && tier != 1) {
    return ["wolf", 1];
  }

  if(type == "dog" && tier != 1) {
    return ["dog", 1];
  }

  if(type == "robotdogspot" && tier != 1) {
    return ["robotdogspot", 1];
  }

  if(type == "robotdogtase" && tier != 1) {
    return ["robotdogtase", 1];
  }

  if(type == "robotdogexpl" && tier != 1) {
    return ["robotdogexpl", 1];
  }

  if(type == "pow" && tier != 1) {
    return ["pow", 1];
  }

  if(type == "riotshield" && tier == 1) {
    return [level.var_afd11bf80d0b43eb, 1];
  }

  if(type == "jugg" && tier != 3) {
    return ["jugg", 3];
  }

  return [type, tier];
}

function function_cbac12bacf43b992(node) {
  var_7237854e3be197ca = node.script_spawnset;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(!isDefined(node.script_noteworthy)) {
    return;
  }

  tokens = strtok(node.script_noteworthy, "_");
  stringstart = 15;

  if(tokens[0] == "spawnset") {
    stringstart = 9;
  } else if(tokens[1] == "stationary") {
    stringstart = 26;
  }

  return getsubstr(node.script_noteworthy, stringstart, node.script_noteworthy.size);
}

function function_b5b96d25a6551932(node, subarea, origin) {
  if(!isDefined(node) && isDefined(origin)) {
    node = spawnStruct();
    node.origin = origin;
  }

  if(isDefined(node)) {
    if(!isDefined(subarea)) {
      subarea = function_f6661c324ccb3836(node.origin);
    }

    if(level.var_f8b1e9d1d264f480) {
      var_7237854e3be197ca = utility::callsharedfunc(#"poi", #"hash_e883651dbecf55b4", node.origin);

      if(isDefined(var_7237854e3be197ca)) {
        return var_7237854e3be197ca;
      }
    }

    var_5df1f2431183d69d = 0;

    if(isstring(node.script_tier)) {
      var_5df1f2431183d69d = node.script_tier == "Top Tier";
    }

    if(isDefined(node.script_tier) && !var_5df1f2431183d69d) {
      if(isstring(node.script_tier)) {
        switch (node.script_tier) {
          case #"hash_a3b6a381e3787b0e":
            return 1;
          case #"hash_a3b6a281e378797b":
            return 2;
          case #"hash_a3b6a181e37877e8":
            return 3;
        }
      } else {
        switch (node.script_tier) {
          case 1:
            return 1;
          case 2:
            return 2;
          case 3:
            return 3;
        }
      }
    }

    if(isDefined(subarea)) {
      if(!subarea.poiname) {
        tier = 1;
      } else if(!flags::gameflagexists("prematch_done") || flags::gameflagexists("prematch_done") && !flags::gameflag("prematch_done")) {
        tier = subarea.tuning.var_81e486e1b0e9d93a;
      } else {
        starlevel = utility::callsharedfunc(#"hash_8a74d17ec6fe4a70", #"hash_e7536c049ffc3673", subarea.poiname);
        tier = function_7063710b1014b9d0(starlevel);
      }
    } else {
      return 1;
    }

    if(!isDefined(tier) || tier != 1 && tier != 2 && tier != 3) {
      tier = 1;
    }

    return tier;
  }

  return 1;
}

function function_7063710b1014b9d0(starlevel = 0) {
  switch (starlevel) {
    case 0:
    case 1:
    case 2:
    case 3:
      return 1;
    case 4:
      return 2;
    case 5:
      return 3;
  }

  return 1;
}

function function_5e289eb1f49885c4(node, subarea) {
  if(isDefined(node)) {
    if(isDefined(node.nationality)) {
      return node.nationality;
    }

    if(!isDefined(subarea)) {
      subarea = function_f6661c324ccb3836(node.origin);
    }

    if(isDefined(subarea) && isDefined(subarea.tuning.nationalityoverride)) {
      return subarea.tuning.nationalityoverride;
    }
  }
}

function function_f01ba6e0f900ed5a(spawnset, tier) {
  var_babac23e77d4b67 = [];
  var_243d481af7b6c290 = [];

  foreach(tierkey, tiertypes in level.var_88b3cfa83abf5242) {
    if(tierkey == tier) {
      continue;
    }

    var_243d481af7b6c290 = arraycombine(var_243d481af7b6c290, tiertypes);
  }

  foreach(aitype in spawnset) {
    if(!arraycontains(var_243d481af7b6c290, aitype)) {
      var_babac23e77d4b67[var_babac23e77d4b67.size] = aitype;
    }
  }

  return var_babac23e77d4b67;
}

function function_e0390bd2e60129e2(var_b0e4ce106e051380, tier) {
  savedname = var_b0e4ce106e051380;

  if(isDefined(var_b0e4ce106e051380)) {
    var_b0e4ce106e051380 = utility::string_replace(tolower(var_b0e4ce106e051380), " ", "_", 10);
    var_b0e4ce106e051380 = utility::string_replace(var_b0e4ce106e051380, "+", "plus", 10);
  } else if(!(isDefined(var_b0e4ce106e051380) && isDefined(level.spawnset[var_b0e4ce106e051380]))) {
    var_b0e4ce106e051380 = level.var_bc73fe1f3e6ab90e;
  }

  spawnset = level.spawnset[var_b0e4ce106e051380];

  if(!isDefined(spawnset) || spawnset.size == 0) {
    spawnset = level.spawnset[level.var_bc73fe1f3e6ab90e];
  }

  if(isDefined(tier)) {
    spawnset = function_f01ba6e0f900ed5a(spawnset, tier);
  }

  if(isDefined(level.var_3aa713bdc3cb58ab[var_b0e4ce106e051380])) {
    var_c8c9425598346308 = [];

    foreach(index, itemtickets in level.var_3aa713bdc3cb58ab[var_b0e4ce106e051380]) {
      if(arraycontains(spawnset, index)) {
        var_c8c9425598346308[index] = itemtickets;
      }
    }

    totaltickets = 0;

    foreach(index, itemtickets in var_c8c9425598346308) {
      totaltickets += itemtickets;
    }

    roll = randomint(totaltickets);
    chancetotal = 0;

    foreach(index, itemtickets in var_c8c9425598346308) {
      chancetotal += itemtickets;

      if(roll <= chancetotal) {
        return index;
      }
    }
  }

  if(spawnset.size > 0) {
    return spawnset[randomint(spawnset.size)];
  }
}

function function_8d299531f8485be9(node) {
  stealth_group = getDvar(@ "hash_a839371d8b7bad64", "<dev string:x682>");

  if(stealth_group != "<dev string:x682>") {
    return stealth_group;
  }

  if(level.var_b42d35a5025b38b9 && isDefined(node.script_stealthgroup)) {
    return node.script_stealthgroup;
  }
}

function function_3a4bd0fc4d6012b0() {
  return function_e0390bd2e60129e2("guard");
}

function function_d8829485c05e8c1(basetype) {
  if(basetype && function_a7802a3d4292c781(basetype)) {
    return "sk";
  }

  var_7237854e3be197ca = level.var_6c24585cf7e38ab9;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return "nk";
}

function function_6556068e5d3a2fe5(nationalityid) {
  if(!isDefined(nationalityid)) {
    if(issubstr(level.mapname, "cruce")) {
      nationalityid = "mx";
    } else if(issubstr(level.mapname, "saba")) {
      nationalityid = "aq";
    } else if(issubstr(level.mapname, "bio_lab")) {
      nationalityid = "biolab";
    } else if(issubstr(level.mapname, "delta")) {
      nationalityid = "ru";
    } else if(issubstr(level.mapname, "sealion")) {
      nationalityid = "merc";
    } else if(issubstr(level.mapname, "x01")) {
      nationalityid = "ru";
    } else {
      nationalityid = "nk";
    }
  }

  level.var_6c24585cf7e38ab9 = nationalityid;
}

function function_5bfa6c76d9ee8a56(priority, requestedspawnorigin, subarea, var_4c7c74755620c668) {
  [success, var_ab0e886cd95a1b2d] = function_6fbf885620910c65(priority, 0, requestedspawnorigin, subarea, var_4c7c74755620c668);

  if(!success) {
    [success, var_ab0e886cd95a1b2d] = function_6fbf885620910c65(priority, 1, requestedspawnorigin, subarea, var_4c7c74755620c668);
  }

  return [success, var_ab0e886cd95a1b2d];
}

function private function_6fbf885620910c65(priority, ruthless, requestedspawnorigin, subarea, var_4c7c74755620c668) {
  priorityint = function_f02c63b99c9614c9(level.var_71a38c386291491e.priorities, priority);
  assert(isDefined(priorityint), "<dev string:x683>");
  var_d027382df50e048c = 0;

  if(!isDefined(subarea)) {
    subarea = function_f6661c324ccb3836(requestedspawnorigin);
  }

  if(isDefined(subarea)) {
    var_de62473675e8961f = subarea.var_a81a24188ad05f66 ?? 0;
  } else {
    var_de62473675e8961f = 0;
  }

  if(isDefined(subarea) && isDefined(subarea.tuning) && isarray(subarea.var_78bcabc0658b4d55) && subarea.var_78bcabc0658b4d55.size + 1 + var_de62473675e8961f <= subarea.tuning.var_2fdda594ff89a52d) {
    var_d027382df50e048c = 1;
  }

  numchecked = 0;
  agentlist = [];

  if(isDefined(subarea) && !var_d027382df50e048c) {
    foreach(agent in subarea.var_78bcabc0658b4d55) {
      if(isagent(agent)) {
        agentpriority = priority_get(agent);

        if(isDefined(agentpriority) && function_f02c63b99c9614c9(level.var_71a38c386291491e.priorities, agentpriority) > priorityint) {
          agentlist[agentlist.size] = agent;
        }

        continue;
      }

      if(isint(agent)) {
        if(agent_utils::function_d77442145c568a4e(agent).priority > priorityint) {
          agentlist[agentlist.size] = agent;
        }
      }
    }
  } else {
    foreach(testpriority in level.var_71a38c386291491e.var_433fb689ac1fc4ec) {
      if(function_f02c63b99c9614c9(level.var_71a38c386291491e.priorities, testpriority) <= priorityint) {
        break;
      }

      agentlist = arraycombine(agentlist, function_785a96ce23c71388(testpriority));
    }

    if(isDefined(subarea)) {
      agentlist = utility::callsharedfunc(#"poi", #"subarea_orderagentarraysubareafirst", subarea, agentlist);
    }
  }

  foreach(agent in agentlist) {
    if(!isagent(agent)) {
      if(function_4924ec5c785bcae7() + 1 + var_4c7c74755620c668 >= aibudget_maxagents()) {
        var_4649db5699a36bb0 = function_f60467f531120dab(priority, 1, requestedspawnorigin, subarea);

        if(!var_4649db5699a36bb0) {
          return [0, undefined];
        }
      }

      agent_utils::function_585134f4744c6f80(agent);
      return [1, 1];
    } else if(agent function_d8ab643a577b6072(ruthless)) {
      agent function_4e92866e05e4c204(subarea);
      return [1, 0];
    }

    numchecked++;

    if(numchecked % 30 == 0) {
      waitframe();
    }
  }

  return [0, undefined];
}

function function_f60467f531120dab(priority, ruthless, requestedspawnorigin, subarea) {
  numchecked = 0;
  priorityint = function_f02c63b99c9614c9(level.var_71a38c386291491e.priorities, priority);
  assert(isDefined(priorityint), "<dev string:x6aa>");

  if(!isDefined(subarea)) {
    subarea = function_f6661c324ccb3836(requestedspawnorigin);
  }

  foreach(testpriority in level.var_71a38c386291491e.var_433fb689ac1fc4ec) {
    if(function_f02c63b99c9614c9(level.var_71a38c386291491e.priorities, testpriority) <= priorityint) {
      break;
    }

    agentlist = function_cabd4c7205695f09(testpriority);
    agentlist = arrayrandomize(agentlist);
    agentlist = utility::callsharedfunc(#"poi", #"subarea_orderagentarraysubareafirst", subarea, agentlist);

    foreach(agent in agentlist) {
      if(agent function_d8ab643a577b6072(ruthless)) {
        agent function_4e92866e05e4c204(subarea);
        return true;
      }

      numchecked++;

      if(numchecked % 30 == 0) {
        waitframe();
      }
    }
  }

  return false;
}

function function_4e92866e05e4c204(subarea) {
  if(utility::issharedfuncdefined(#"logging", #"addevent")) {
    [[utility::getsharedfunc(#"logging", #"addevent")]]("<dev string:x6e5>", "<dev string:x3d8>" + priority_get(self), self.category + "<dev string:x3e2>" + self.subcategory, undefined, undefined, undefined, self.poiname, self.origin);
  }

  if(getdvarint(@ "hash_bcbe3309344bb6d2", 0) == 1) {
    level thread utility::draw_arrow_time(self.origin + (0, 0, 250), self.origin + (0, 0, 3000), (1, 0, 0), 120);
    print3d(self.origin + (0, 0, 105), "<dev string:x6f0>", (1, 0, 0), 1, 0.6, 6000);
    print3d(self.origin + (0, 0, 90), "<dev string:x400>" + priority_get(self), (1, 0, 0), 1, 0.4, 6000);
    print3d(self.origin + (0, 0, 80), "<dev string:x40b>" + self.category, (1, 0, 0), 1, 0.4, 6000);
    print3d(self.origin + (0, 0, 70), "<dev string:x416>" + self.subcategory, (1, 0, 0), 1, 0.4, 6000);
    print3d(self.origin + (0, 0, 60), "<dev string:x702>" + aibudget_maxagents() + "<dev string:x70b>" + function_4924ec5c785bcae7(), (1, 0, 0), 1, 0.4, 6000);
    print3d(self.origin + (0, 0, 50), "<dev string:x717>" + (subarea.var_fc6b0ef2b452122e ?? "<dev string:x71c>") + "<dev string:x726>" + (subarea.tuning.var_2fdda594ff89a52d ?? "<dev string:x71c>") + "<dev string:x70b>" + (subarea.var_78bcabc0658b4d55.size ?? "<dev string:x71c>"), (1, 0, 0), 1, 0.4, 6000);
    iprintlnbold("<dev string:x72c>" + priority_get(self) + "<dev string:x449>" + self.category + "<dev string:x458>" + self.subcategory);
  }

  self.skipdeathcount = 1;
  self.nocorpse = 1;
  self kill();
}

function private function_d8ab643a577b6072(ruthless) {
  if(!isalive(self)) {
    return false;
  }

  if(self.health < 1) {
    return false;
  }

  if(self.dontkilloff) {
    return false;
  }

  if(self.playing_skit) {
    return false;
  }

  if(ai_behavior::is_specified_unittype("juggernaut")) {
    return false;
  }

  if(is_riding_vehicle()) {
    return false;
  }

  if(!ruthless) {
    if(isDefined(self.enemy) && self canshootenemy()) {
      return false;
    }
  }

  if(self.birthtime >= gettime()) {
    return false;
  }

  if(ruthless) {
    return true;
  }

  var_18dfc05f9b3dfbb6 = get_see_recently_time_overrides();

  if(isDefined(self.group) && self.group.cqb_module) {
    var_586fe565fd077582 = 1000000;
  } else {
    var_586fe565fd077582 = 4000000;
  }

  for(i = 0; i < level.players.size; i++) {
    eplayer = level.players[i];

    if(distancesquared(eplayer.origin, self.origin) < var_586fe565fd077582) {
      return false;
    }

    if(self seerecently(eplayer, var_18dfc05f9b3dfbb6)) {
      return false;
    }
  }

  return true;
}

function get_see_recently_time_overrides() {
  if(isDefined(self.see_recently_override)) {
    return self.see_recently_override;
  }

  if(isDefined(self.group)) {
    if(isDefined(self.group.last_seen_time_override)) {
      return self.group.last_seen_time_override;
    } else if(self.group.cqb_module) {
      return 2;
    } else {
      return 6;
    }

    return;
  }

  return 6;
}

function is_riding_vehicle() {
  return isDefined(self.ridingvehicle);
}

function function_2b1cc53b284373(function, context) {
  callback::add(#"on_ai_killed", function, context);
}

function function_52ec288d11c14408(function, context) {
  callback::remove(#"on_ai_killed", function, context);
}

function function_f682ec2dc94e0c15(agent) {
  thread function_7d043230d3386c14(agent);
}

function function_7d043230d3386c14(agent) {
  while(true) {
    contents = physics_createcontents(["physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_ainosight"]);
    castresult = physics_raycast(level.player getEye(), agent getEye(), contents, undefined, 0, "physicsquery_closest", 0);

    if(distance(level.player.origin, agent.origin) < 1500 && !agent cansee(level.player) && !player::function_4ec00e606da98a80(level.player)) {
      level.player function_b68f0aa05562405c(agent);
      wait 5;
    }

    wait 0.5;
  }
}

function function_b68f0aa05562405c(agent) {
  var_4b8a233530ceb0cd = magicgrenademanual("rex_bunkerbuster_mp", agent.origin + (0, 0, 100), (level.player.origin - agent.origin) * 3 + (0, 0, 50), 100);
  var_4b8a233530ceb0cd.weapon_name = "rex_bunkerbuster_mp";
  var_4b8a233530ceb0cd.owner = var_4b8a233530ceb0cd;
  var_4b8a233530ceb0cd.weapon_object = makeweapon("rex_bunkerbuster_mp");
  weapons::grenadeused(var_4b8a233530ceb0cd);
}

function function_29cbb450c6f0ad35() {
  while(true) {
    waitframe();

    if(getdvarint(@ "hash_d054932c3f2f177b", 0) != 0) {
      tier = getdvarint(@ "hash_d054932c3f2f177b", 0);
      aitype = function_f7aef6871cda828("<dev string:x743>", tier);
      agent = spawn({
        #forcedormant: 0, #var_4f8a92ebabf37ee: 0, #var_a79f90eb7b145708: 0, #skipstealth: 0, #subcategory: "<dev string:x756>", #category: "<dev string:x74f>", #priority: "<dev string:x746>", #spawnangles: (0, 0, 0), #groundspawnorigin: level.players[0].origin, #agenttype: aitype
      });
      agent_utils::overridetier3(agent);
      setDvar(@ "hash_d054932c3f2f177b", 0);
    }
  }
}

function private function_f6661c324ccb3836(origin, areaname, var_203430924a533062, var_e44426dd870f3753) {
  return utility::callsharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", origin, areaname, var_203430924a533062, var_e44426dd870f3753);
}

function function_e597fa23157bd4cb() {
  game_utility::function_c4ff84a7288ed707();

  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  if(isDefined(level.var_c4303b727f0cc395)) {
    [[level.var_c4303b727f0cc395]]();
  }

  function_748bfa4a5d87c300();
  function_453f92a1b13b7b9();
  function_cd96662e7d9cfff1();
  function_e559ab7cd630fae5();
  ai_behavior::skit_init();
  game_utility::function_48cf7b776b9642d3();
}

function function_748bfa4a5d87c300() {
  var_6936719d5b9ca8c = utility::getStructArray("agent_spawnpackageselector", "script_agent_noteworthy");
  var_4a0926a9512b25b3 = [];
  var_82efa7afbbedad5e = [];

  foreach(spawnpackageselector in var_6936719d5b9ca8c) {
    if(!isDefined(spawnpackageselector)) {
      continue;
    }

    if(!isDefined(spawnpackageselector.target)) {
      continue;
    }

    var_6c1782c23e9eb740 = utility::getStructArray(spawnpackageselector.target, "targetname");

    if(!isDefined(var_6c1782c23e9eb740) || var_6c1782c23e9eb740.size <= 0) {
      continue;
    }

    if(isDefined(level.var_6c32e5d8baac049b) && isDefined(spawnpackageselector.groupid) && tolower(level.var_6c32e5d8baac049b) != tolower(spawnpackageselector.groupid)) {
      continue;
    }

    subarea = undefined;

    if(poi::poi_issystemactive()) {
      subarea = function_f6661c324ccb3836(spawnpackageselector.origin, undefined, 1, 1);

      if(isDefined(subarea)) {
        var_fc6b0ef2b452122e = subarea.var_fc6b0ef2b452122e;
      }
    }

    if(!isDefined(subarea)) {
      continue;
    }

    spawnpackageselector.subarea = subarea;
    spawnpackageselector.spawnpackages = [];

    foreach(var_32151ba0db47abb3 in var_6c1782c23e9eb740) {
      spawnpackage = function_a130c2ad39c4de09(var_32151ba0db47abb3, subarea);
      spawnpackage.script_required = var_32151ba0db47abb3.script_required;
      spawnpackageselector.spawnpackages[spawnpackageselector.spawnpackages.size] = spawnpackage;
    }

    var_4a0926a9512b25b3[var_4a0926a9512b25b3.size] = spawnpackageselector;
    var_82efa7afbbedad5e = arraycombine(var_82efa7afbbedad5e, var_6c1782c23e9eb740);
  }

  var_b3c19331f0bfa319 = utility::getStructArray("agent_spawnpackage", "script_agent_noteworthy");

  foreach(var_32151ba0db47abb3 in var_b3c19331f0bfa319) {
    if(!isDefined(var_32151ba0db47abb3.target)) {
      continue;
    }

    if(arraycontains(var_82efa7afbbedad5e, var_32151ba0db47abb3)) {
      continue;
    }

    if(isDefined(level.var_6c32e5d8baac049b) && isDefined(var_32151ba0db47abb3.groupid) && tolower(level.var_6c32e5d8baac049b) != tolower(var_32151ba0db47abb3.groupid)) {
      continue;
    }

    subarea = undefined;

    if(poi::poi_issystemactive()) {
      subarea = function_f6661c324ccb3836(var_32151ba0db47abb3.origin, undefined, 1, 1);

      if(isDefined(subarea)) {
        var_fc6b0ef2b452122e = subarea.var_fc6b0ef2b452122e;
      }
    }

    if(!isDefined(subarea)) {
      continue;
    }

    spawnpackage = function_a130c2ad39c4de09(var_32151ba0db47abb3, subarea);
    var_1926ea72d65cde1d = 0;

    if(isDefined(var_32151ba0db47abb3.script_required)) {
      var_1926ea72d65cde1d = istrue(int(var_32151ba0db47abb3.script_required));
    } else if(isDefined(var_32151ba0db47abb3.required)) {
      var_1926ea72d65cde1d = var_32151ba0db47abb3.required == "1";
    }

    connectednodes = utility::getStructArray(spawnpackage.target, "targetname");
    spawnpackage.connectednodes = connectednodes.size > 0 ? connectednodes : [];

    if(var_1926ea72d65cde1d) {
      subarea.var_1926ea72d65cde1d[subarea.var_1926ea72d65cde1d.size] = spawnpackage;
      continue;
    }

    subarea.spawnpackage_optional[subarea.spawnpackage_optional.size] = spawnpackage;
  }

  foreach(spawnpackageselector in var_4a0926a9512b25b3) {
    var_9783496c71d43999 = [];

    if(!isDefined(spawnpackageselector)) {
      continue;
    }

    if(!spawnpackageselector.spawnpackages) {
      spawnpackageselector.spawnpackages = [];
      var_b0d361dc76139225 = 1;
    }

    var_6c1782c23e9eb740 = utility::getStructArray(spawnpackageselector.target, "targetname");

    foreach(var_32151ba0db47abb3 in var_6c1782c23e9eb740) {
      if(isDefined(var_32151ba0db47abb3.script_agent_noteworthy)) {
        agent_noteworthy = tolower(var_32151ba0db47abb3.script_agent_noteworthy);

        if(agent_noteworthy == "agent_spawnpackage") {
          if(isDefined(level.var_6c32e5d8baac049b) && isDefined(var_32151ba0db47abb3.groupid) && tolower(level.var_6c32e5d8baac049b) != tolower(var_32151ba0db47abb3.groupid)) {
            continue;
          }

          if(var_b0d361dc76139225) {
            spawnpackage = function_a130c2ad39c4de09(var_32151ba0db47abb3, subarea);
            spawnpackage.script_required = var_32151ba0db47abb3.script_required;
            spawnpackageselector.spawnpackages[spawnpackageselector.spawnpackages.size] = spawnpackage;
          }

          var_9783496c71d43999[var_9783496c71d43999.size] = var_32151ba0db47abb3;
        }
      }
    }

    if(var_9783496c71d43999.size == 0) {
      continue;
    }

    var_706d900bbb95c0bc = function_d5d4e9af3f136085(spawnpackageselector);

    if(var_706d900bbb95c0bc) {
      var_d9747c5c313fe8a0 = [];

      foreach(var_842e2823a8e60170 in var_9783496c71d43999) {
        if(function_d5d4e9af3f136085(var_842e2823a8e60170)) {
          if(isDefined(level.var_6c32e5d8baac049b) && isDefined(var_842e2823a8e60170.groupid) && tolower(level.var_6c32e5d8baac049b) != tolower(var_842e2823a8e60170.groupid)) {
            continue;
          }

          spawnpackage = function_a130c2ad39c4de09(var_842e2823a8e60170, spawnpackageselector.subarea);
          spawnpackageselector.subarea.var_1926ea72d65cde1d[spawnpackageselector.subarea.var_1926ea72d65cde1d.size] = spawnpackage;
          continue;
        }

        var_d9747c5c313fe8a0[var_d9747c5c313fe8a0.size] = var_842e2823a8e60170;
      }

      if(isDefined(level.var_6c32e5d8baac049b)) {
        var_d9747c5c313fe8a0 = arrayrandomize(var_d9747c5c313fe8a0);

        foreach(var_c5fab338d36b837a in var_d9747c5c313fe8a0) {
          if(isDefined(level.var_6c32e5d8baac049b) && isDefined(var_c5fab338d36b837a.groupid) && tolower(level.var_6c32e5d8baac049b) != tolower(var_c5fab338d36b837a.groupid)) {
            continue;
          }

          spawnpackage = function_a130c2ad39c4de09(var_c5fab338d36b837a, spawnpackageselector.subarea);
          break;
        }
      } else {
        var_2fddde68b8ed1a3b = utility::array_random(var_d9747c5c313fe8a0);
        spawnpackage = function_a130c2ad39c4de09(var_2fddde68b8ed1a3b, spawnpackageselector.subarea);
      }

      spawnpackageselector.subarea.var_1926ea72d65cde1d[spawnpackageselector.subarea.var_1926ea72d65cde1d.size] = spawnpackage;
      continue;
    }

    if(isDefined(level.var_6c32e5d8baac049b)) {
      if(isDefined(level.var_6c32e5d8baac049b) && isDefined(spawnpackageselector.groupid) && tolower(level.var_6c32e5d8baac049b) != tolower(spawnpackageselector.groupid)) {
        continue;
      } else {
        spawnpackageselector.subarea.spawnpackage_optional[spawnpackageselector.subarea.spawnpackage_optional.size] = spawnpackageselector;
        connectednodes = utility::getStructArray(spawnpackageselector.target, "targetname");
        spawnpackageselector.connectednodes = connectednodes.size > 0 ? connectednodes : [];
      }

      continue;
    }

    spawnpackageselector.subarea.spawnpackage_optional[spawnpackageselector.subarea.spawnpackage_optional.size] = spawnpackageselector;
    connectednodes = utility::getStructArray(spawnpackageselector.target, "targetname");
    spawnpackageselector.connectednodes = connectednodes.size > 0 ? connectednodes : [];
  }
}

function function_a130c2ad39c4de09(spawnpackagemainnode, subarea) {
  var_9006e3c30a579b23 = utility::getStructArray(spawnpackagemainnode.target, "targetname");
  spawnpackage = spawnStruct();
  spawnpackage.origin = spawnpackagemainnode.origin;
  spawnpackage.guardnodes = [];
  spawnpackage.pathstructs = [];
  spawnpackage.subarea = subarea;

  foreach(connectednode in var_9006e3c30a579b23) {
    if(isDefined(connectednode.script_agent_noteworthy)) {
      agent_noteworthy = tolower(connectednode.script_agent_noteworthy);
      connectednode.var_fc6b0ef2b452122e = spawnpackage.subarea.var_fc6b0ef2b452122e;

      if(agent_noteworthy == "agent_spawnnode_guard") {
        spawnpackage.guardnodes[spawnpackage.guardnodes.size] = connectednode;
        continue;
      }

      if(agent_noteworthy == "agent_spawnnode_patrolstart") {
        pathstruct = function_ad7994ce0f8a6d54(connectednode);
        spawnpackage.pathstructs[spawnpackage.pathstructs.size] = pathstruct;
      }
    }
  }

  return spawnpackage;
}

function function_d5d4e9af3f136085(node) {
  isrequired = 0;

  if(isDefined(node.script_required)) {
    isrequired = istrue(int(node.script_required));
  } else if(isDefined(node.required)) {
    isrequired = node.required == "1";
  }

  return isrequired;
}

function function_cd96662e7d9cfff1() {
  var_e9817f4793cad59a = utility::getStructArray("agent_roofpackage", "script_agent_noteworthy");

  foreach(roofpackagemainnode in var_e9817f4793cad59a) {
    if(!isDefined(roofpackagemainnode.target)) {
      continue;
    }

    subarea = undefined;

    if(poi::poi_issystemactive()) {
      subarea = function_f6661c324ccb3836(roofpackagemainnode.origin);
      roofpackagemainnode.subarea = subarea;
    }

    if(!isDefined(subarea)) {
      continue;
    }

    subarea.var_4dd2465177822d5c = utility::getStructArray(roofpackagemainnode.target, "targetname");
  }
}

function function_453f92a1b13b7b9() {
  var_eec9bbf0a58b31be = utility::getStructArray("agent_patrolpackage", "script_agent_noteworthy");

  foreach(patrolpackagemainnode in var_eec9bbf0a58b31be) {
    if(!isDefined(patrolpackagemainnode.target)) {
      continue;
    }

    subarea = undefined;

    if(poi::poi_issystemactive()) {
      subarea = function_f6661c324ccb3836(patrolpackagemainnode.origin);
      patrolpackagemainnode.subarea = subarea;
    }

    if(!isDefined(subarea)) {
      continue;
    }

    subarea.var_173533fa4f4e7c30 = utility::getStructArray(patrolpackagemainnode.target, "targetname");
  }
}

function function_e559ab7cd630fae5() {
  level.patrolpaths = [];

  if(poi::poi_issystemactive()) {
    utility::callsharedfunc(#"poi", #"hash_ae3b0323c778ab2f", "patrolPaths");
  }

  patrolnodes = utility::getStructArray("agent_spawnnode_patrolstart", "script_agent_noteworthy");

  foreach(node in patrolnodes) {
    pathstruct = function_ad7994ce0f8a6d54(node);

    if(isDefined(pathstruct)) {
      pathstruct.origin = node.origin;
      level.patrolpaths[level.patrolpaths.size] = pathstruct;

      if(poi::poi_issystemactive()) {
        areaname = utility::callsharedfunc(#"poi", #"area_findoriginisin", node.origin, 0);
        subarea = utility::callsharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", node.origin);

        if(!(isDefined(areaname) && isDefined(subarea))) {
          return;
        }

        utility::callsharedfunc(#"poi", #"hash_e25b7a3716cc4f02", areaname, subarea.var_fc6b0ef2b452122e, "patrolPaths", pathstruct);
      }
    }
  }
}

function function_3577bddb3d2f6b8() {
  if(utility::issharedfuncdefined(#"fortress", #"spawn")) {
    level waittill(#"hash_c5b02a04adb4ecce");
    level.patrolpaths = undefined;
    return;
  }

  while(!flags::gameflagexists("prematch_done") || flags::gameflagexists("prematch_done") && !flags::gameflag("prematch_done")) {
    waitframe();
  }

  level.patrolpaths = undefined;
}

function function_ad7994ce0f8a6d54(node, forcelooped, var_d66824964601d0bb) {
  var_7237854e3be197ca = node.pathstruct;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  path = [];
  index = 0;
  path[index] = node;
  var_2818465d31df4fa3 = 0;

  if(!forcelooped && isDefined(node.var_f01621ea92a41a10) && tolower(node.var_f01621ea92a41a10) == "ping pong") {
    var_2818465d31df4fa3 = 1;
  }

  if(!isDefined(node.target)) {
    return;
  }

  nextnodes = utility::getStructArray(path[index].target, "targetname");

  if(var_d66824964601d0bb) {
    foreach(var_9837421609a21404 in nextnodes) {
      if(var_9837421609a21404.script_noteworthy == var_d66824964601d0bb) {
        nextnode = var_9837421609a21404;
      }
    }
  } else {
    nextnode = utility::array_random(nextnodes);
  }

  if(!isDefined(nextnode)) {
    return;
  }

  while(true) {
    if(!isDefined(path[index].target)) {
      break;
    }

    nextnodes = utility::getStructArray(path[index].target, "targetname");

    if(var_d66824964601d0bb) {
      foreach(var_9837421609a21404 in nextnodes) {
        if(var_9837421609a21404.script_noteworthy == var_d66824964601d0bb) {
          nextnode = var_9837421609a21404;
        }
      }
    } else {
      nextnode = utility::array_random(nextnodes);
    }

    if(!isDefined(nextnode) || node == nextnode || path[index] == nextnode) {
      break;
    }

    index++;
    path[index] = nextnode;
  }

  pathstruct = spawnStruct();
  pathstruct.path = path;
  pathstruct.claimed = 0;
  pathstruct.var_2818465d31df4fa3 = var_2818465d31df4fa3;
  return pathstruct;
}

function function_92c5eb497593092e() {
  level.var_c7c218e1b1b63e7f = level.looseguardnodes;

  foreach(pathstruct in level.patrolpaths) {
    foreach(node in pathstruct.path) {
      level.var_c7c218e1b1b63e7f[level.var_c7c218e1b1b63e7f.size] = node;
    }
  }
}

function aibudget_init() {
  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  waittillframeend();
  level.var_71a38c386291491e = spawnStruct();
  level.var_71a38c386291491e.var_98c621455dab1223 = 0;
  level.var_71a38c386291491e.var_c5414fd1aca6585e = [];
  function_56d1f269587ffc64("everybody");
  priority_init();

  if(isDefined(level.var_6721bad5ee3a000e)) {
    [[level.var_6721bad5ee3a000e]]();
  }

  if(level.var_15fb757c9b81d8c4) {
    level.var_71a38c386291491e.maxagents = getmaxagents();
  } else {
    level.var_71a38c386291491e.maxagents = getmaxagents() - 1;
  }

  if(isDefined(level.areas) && isDefined(level.subareas)) {
    level.var_71a38c386291491e.areas = [];

    foreach(areaname, area in level.areas) {
      level.var_71a38c386291491e.areas[areaname] = [];

      foreach(var_fc6b0ef2b452122e, subarea in level.areas[areaname]["subAreas"]) {
        struct = spawnStruct();
        struct.agentdeaths = 0;
        function_17bbb7bf0dab18d0(areaname + "_" + var_fc6b0ef2b452122e, "everybody");
        level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e] = struct;
      }
    }
  }
}

function function_c19c505141ec3b3() {
  function_73f5a63cb36c4c7(["mission", "fortressGuards", "fortressPatrols", "reinforcements", "spawnPackage", "vehiclePatrol", "bosses", "bossMinions", "convoy_attack", "missions_ops"]);
}

function function_7f833bacb64445a6() {
  while(!isDefined(level.agentarray)) {
    waitframe();
  }

  while(!isDefined(level.var_71a38c386291491e.maxagents)) {
    waitframe();
  }

  maxagents = aibudget_maxagents();

  while(level.agentarray.size < maxagents) {
    waitframe();
  }

  if(poi::poi_issystemactive()) {
    while(!level.var_156349d932aabc45) {
      waitframe();
    }
  }

  if(getdvarint(@ "sv_ai_spawn_director_enabled", 0) == 1) {
    utility::flag_wait("ai_spawn_director_initialized");
  }

  waitframe();
}

function function_73f5a63cb36c4c7(categoryarray) {
  assert(isDefined(level.var_71a38c386291491e), "<dev string:x761>");
  function_bca47dac6fd8350(categoryarray);
}

function function_66158f2c23037bef(category, maxagents) {
  assert(isDefined(level.var_71a38c386291491e) && isDefined(level.var_71a38c386291491e.var_c5414fd1aca6585e), "<dev string:x7a7>");
  assert(isDefined(category), "<dev string:x7eb>");

  if(isDefined(maxagents)) {
    level.var_71a38c386291491e.var_c5414fd1aca6585e[category] = maxagents;
  }

  function_56d1f269587ffc64(category);
}

function function_d5798cf0bfdab8d8(agent, category, subcategory, subarea) {
  assert(isDefined(agent), "<dev string:x7fe>");
  assert(isDefined(level.var_71a38c386291491e), "<dev string:x829>");
  assert(isDefined(agent) && isDefined(category) && isDefined(subcategory), "<dev string:x86a>");

  if(isagent(agent)) {
    agent.category = category;
    agent.subcategory = subcategory;
  }

  function_18a4cb5507def460(agent, category);

  if(category != "everybody") {
    function_18a4cb5507def460(agent, "everybody");
  }

  if(poi::poi_issystemactive()) {
    if(isagent(agent) && isDefined(agent.subarea)) {
      subarea = agent.subarea;
    }

    if(!isDefined(subarea)) {
      return;
    }

    if(category != "everybody") {
      function_b26f6c697c8c4e3c(agent, subarea.areaname + "_" + subarea.var_fc6b0ef2b452122e, "everybody");
    }
  }
}

function private function_1b5040888fcd52e1(agent, var_704ccb49308e887d) {
  if(!isDefined(agent)) {
    return;
  }

  assert(isDefined(level.var_71a38c386291491e), "<dev string:x89d>");
  category = undefined;
  subcategory = undefined;
  subarea = undefined;

  if(isagent(agent)) {
    category = agent.category;
    subcategory = agent.subcategory;
    subarea = agent.subarea;
  } else if(isint(agent)) {
    if(!isDefined(var_704ccb49308e887d)) {
      var_704ccb49308e887d = agent_utils::function_d77442145c568a4e(agent);
    }

    category = var_704ccb49308e887d.category;
    subcategory = var_704ccb49308e887d.subcategory;
    subarea = var_704ccb49308e887d.subarea;
  }

  assert(isDefined(category), "<dev string:x8e0>");
  assert(isDefined(subcategory), "<dev string:x925>");
  function_8fb6dffb4a67c2a6(agent, category);

  if(category != "everybody") {
    function_8fb6dffb4a67c2a6(agent, "everybody");
  }

  if(poi::poi_issystemactive() && isDefined(subarea)) {
    if(function_eca0162064733e98(subarea.areaname + "_" + subarea.var_fc6b0ef2b452122e, category)) {
      function_8b6cdf337c46498a(agent, subarea.areaname + "_" + subarea.var_fc6b0ef2b452122e, category);
    }

    if(category != "everybody") {
      function_8b6cdf337c46498a(agent, subarea.areaname + "_" + subarea.var_fc6b0ef2b452122e, "everybody");
    }
  }
}

function function_62448bd2c6f12ae9(category) {
  assert(isDefined(level.var_71a38c386291491e), "<dev string:x96d>");
  assert(isDefined(category), "<dev string:x9b6>");
  return function_7c7f41d3fd5028a5(category);
}

function private function_c770a300a5ce87c(category) {
  assert(isDefined(level.var_71a38c386291491e) && isDefined(level.var_71a38c386291491e.var_c5414fd1aca6585e) && isDefined(level.var_71a38c386291491e.var_c5414fd1aca6585e), "<dev string:x9fb>");
  assert(isDefined(category), "<dev string:xa48>");
  var_9abe005393d3996f = level.var_71a38c386291491e.var_c5414fd1aca6585e[category];

  if(!isDefined(var_9abe005393d3996f)) {
    return;
  }

  return var_9abe005393d3996f - function_62448bd2c6f12ae9(category);
}

function function_70e37a6815917e5f(number, spawndormant) {
  var_10a6c774b3faed20 = !spawndormant && function_4924ec5c785bcae7() + number <= aibudget_maxagents() || spawndormant && agent_utils::function_2ea3462d6f1960e7() + number <= agent_utils::function_771f3b959117f4e5();
  return var_10a6c774b3faed20;
}

function function_5c695081e6879c5f(number, category, origin, subarea, spawndormant) {
  assert(isDefined(level.var_71a38c386291491e) && isDefined(level.var_71a38c386291491e.var_c5414fd1aca6585e) && isDefined(level.var_71a38c386291491e.var_c5414fd1aca6585e), "<dev string:xa91>");
  assert(isDefined(number), "<dev string:xad6>");
  var_10a6c774b3faed20 = function_70e37a6815917e5f(number + level.var_12432cff12cc38ec, spawndormant);

  if(getdvarint(@ "hash_a0cb2262bebb424b", 0)) {
    if(!var_10a6c774b3faed20) {
      dlog_recordevent("dlog_event_cannot_spawn_agent", ["number", number ?? 0, "category", category ?? "undefined", "origin_x", origin[0] ?? 0, "origin_y", origin[1] ?? 0, "origin_z", origin[2] ?? 0, "subarea_name", subarea.var_fc6b0ef2b452122e ?? "undefined", "spawn_dormant", spawndormant ?? 0, "total_alive_agents", function_4924ec5c785bcae7(), "max_agents", aibudget_maxagents(), "dormant_agent_count", agent_utils::function_2ea3462d6f1960e7(), "max_dormant_agent_count", agent_utils::function_771f3b959117f4e5(), "reserved_subarea_count", subarea.var_a81a24188ad05f66 ?? 0, "starting_agents_max", subarea.tuning.var_2fdda594ff89a52d ?? 0, "living_agents_size", subarea.var_78bcabc0658b4d55.size ?? 0, "result", "isUnderMaxAgents: " + (var_10a6c774b3faed20 ?? "undefined")]);
    }

    return var_10a6c774b3faed20;
  }

  if(!level.supportsai) {
    return 0;
  }

  var_d027382df50e048c = undefined;

  if(poi::poi_issystemactive()) {
    var_d027382df50e048c = 0;

    if(!isDefined(subarea)) {
      subarea = function_f6661c324ccb3836(origin);
    }

    if(isDefined(subarea)) {
      var_de62473675e8961f = subarea.var_a81a24188ad05f66 ?? 0;
    } else {
      var_de62473675e8961f = 0;
    }

    if(getdvarint(@ "hash_9f36593603489c07", 0) == 1) {
      var_d027382df50e048c = 1;
    }

    if(level.var_74e2abf79caab113 && subarea.poiname) {
      var_63f018695fbd675a = level.poi[subarea.poiname]["players"].size ?? 0;
      var_de62473675e8961f += function_b25817cae82671d3(var_63f018695fbd675a * getdvarfloat(@ "hash_73fa867b3deb0275", 1));
    }

    if(isint(number) && isDefined(subarea.tuning.var_2fdda594ff89a52d) && isarray(subarea.var_78bcabc0658b4d55) && subarea.var_78bcabc0658b4d55.size + number + var_de62473675e8961f <= subarea.tuning.var_2fdda594ff89a52d) {
      var_d027382df50e048c = 1;
    }
  }

  var_cdc0a55085b533c6 = undefined;

  if(isDefined(category)) {
    var_cdc0a55085b533c6 = function_c770a300a5ce87c(category);
  }

  var_3fe7c0c8c43d2ff6 = !isDefined(var_cdc0a55085b533c6) || var_cdc0a55085b533c6 >= number;

  if(!(var_10a6c774b3faed20 && var_3fe7c0c8c43d2ff6 && (!isDefined(var_d027382df50e048c) || var_d027382df50e048c))) {
    dlog_recordevent("dlog_event_cannot_spawn_agent", ["number", number ?? 0, "category", category ?? "undefined", "origin_x", origin[0] ?? 0, "origin_y", origin[1] ?? 0, "origin_z", origin[2] ?? 0, "subarea_name", subarea.var_fc6b0ef2b452122e ?? "undefined", "spawn_dormant", spawndormant ?? 0, "total_alive_agents", function_4924ec5c785bcae7(), "max_agents", aibudget_maxagents(), "dormant_agent_count", agent_utils::function_2ea3462d6f1960e7(), "max_dormant_agent_count", agent_utils::function_771f3b959117f4e5(), "reserved_subarea_count", subarea.var_a81a24188ad05f66 ?? 0, "starting_agents_max", subarea.tuning.var_2fdda594ff89a52d ?? 0, "living_agents_size", subarea.var_78bcabc0658b4d55.size ?? 0, "result", "isUnderMaxAgents: " + var_10a6c774b3faed20 + ", isUnderCategoryAgents: " + var_3fe7c0c8c43d2ff6 + ", subAreaHasRoom: " + (var_d027382df50e048c ?? "undefined")]);
    println("<dev string:xb09>" + var_10a6c774b3faed20 + "<dev string:xb1c>" + var_3fe7c0c8c43d2ff6 + "<dev string:xb36>" + var_d027382df50e048c);
  }

  return var_10a6c774b3faed20 && var_3fe7c0c8c43d2ff6 && (!isDefined(var_d027382df50e048c) || var_d027382df50e048c);
}

function function_a9d2650816d388e1(number, priority) {
  assert(isDefined(priority) && isDefined(number), "<dev string:xb49>");
  var_e864be3b84bf302b = 0;
  priorityint = function_f02c63b99c9614c9(level.var_71a38c386291491e.priorities, priority);
  assert(isDefined(priorityint), "<dev string:xb82>");

  foreach(testpriority in level.var_71a38c386291491e.var_433fb689ac1fc4ec) {
    if(function_f02c63b99c9614c9(level.var_71a38c386291491e.priorities, testpriority) <= priorityint) {
      break;
    }

    var_e864be3b84bf302b += function_cabd4c7205695f09(testpriority).size;
  }

  return function_4924ec5c785bcae7() + number - var_e864be3b84bf302b <= aibudget_maxagents();
}

function function_8ffeea94656ed772() {
  return function_7c7f41d3fd5028a5("everybody");
}

function function_4924ec5c785bcae7() {
  return function_6c8e1135c28125d0("everybody");
}

function aibudget_spawnedagents(array) {
  if(!isDefined(array)) {
    return function_4924ec5c785bcae7();
  }

  totalspawned = 0;

  foreach(agent in array) {
    if(isagent(agent)) {
      totalspawned++;
    }
  }

  return totalspawned;
}

function aibudget_maxagents() {
  return level.var_71a38c386291491e.maxagents;
}

function function_ab457ae07d38091a(agent, killer, meansofdeath) {
  vehiclekiller = agent.vehiclekiller;

  if(isDefined(vehiclekiller)) {
    killer = vehiclekiller;
  }

  if(isPlayer(killer)) {
    var_38bc3480d17bd20f = "none";
    var_ade52017486414fe = 0;

    if(isDefined(meansofdeath)) {
      var_38bc3480d17bd20f = meansofdeath;

      if(meansofdeath == "MOD_HEAD_SHOT") {
        var_ade52017486414fe = 1;
      }
    }

    var_ff7de4a0484e4af8 = killer getcurrentweapon();
    killer dlog_recordplayerevent("dlog_event_dmz_player_killed_ai", ["means_of_death", var_38bc3480d17bd20f, "playerweapon", var_ff7de4a0484e4af8.basename, "isheadshot", var_ade52017486414fe, "ai_pos_x", agent.origin[0], "ai_pos_y", agent.origin[1], "ai_pos_z", agent.origin[2], "player_pos_x", killer.origin[0], "player_pos_y", killer.origin[1], "player_pos_z", killer.origin[2], "match_time_elapsed", gettime()]);
  }

  subarea = agent.subarea;

  if(!agent.skipdeathcount) {
    team = agent.team;
    assignedobjective = agent.objectivetarget;

    if(isDefined(assignedobjective)) {
      assignedobjective.var_7b869fe5fd722c6c[team] = arrayremove(assignedobjective.var_7b869fe5fd722c6c[team], agent);
    }

    agentstruct = agent.agentstruct;

    if(isDefined(agentstruct.fortress) && isDefined(level.var_3a951f5b8d4ab9c7) && isDefined(level.var_3a951f5b8d4ab9c7.ondeath)) {
      [[level.var_3a951f5b8d4ab9c7.ondeath]](agent, killer);
    }
  }

  agent.var_498ac56714a55fa = 0;
}

function function_dbc2aed56a183c6b(areaname, var_fc6b0ef2b452122e) {
  idle = 0;
  investigate = 0;
  combat = 0;
  hunt = 0;

  if(isDefined(areaname) && isDefined(level.areas[areaname]["subAreas"])) {
    foreach(subarea in level.areas[areaname]["subAreas"]) {
      foreach(agent in subarea.var_78bcabc0658b4d55) {
        if(!isagent(agent)) {
          idle++;
          continue;
        }

        if(!agent.stealth_enabled) {
          if(isDefined(agent.enemy)) {
            combat++;
          } else {
            idle++;
          }

          continue;
        }

        if(agent[[agent.fnisinstealthidle]]()) {
          idle++;
          continue;
        }

        if(agent[[agent.fnisinstealthinvestigate]]()) {
          investigate++;
          continue;
        }

        if(agent[[agent.fnisinstealthcombat]]()) {
          combat++;
          continue;
        }

        if(agent[[agent.fnisinstealthhunt]]()) {
          hunt++;
        }
      }
    }
  } else if(isDefined(areaname) && isDefined(level.poi[areaname]["subAreas"])) {
    foreach(subarea in level.poi[areaname]["subAreas"]) {
      foreach(agent in subarea.var_78bcabc0658b4d55) {
        if(!isagent(agent)) {
          idle++;
          continue;
        }

        if(!agent.stealth_enabled) {
          if(isDefined(agent.enemy)) {
            combat++;
          } else {
            idle++;
          }

          continue;
        }

        if(agent[[agent.fnisinstealthidle]]()) {
          idle++;
          continue;
        }

        if(agent[[agent.fnisinstealthinvestigate]]()) {
          investigate++;
          continue;
        }

        if(agent[[agent.fnisinstealthcombat]]()) {
          combat++;
          continue;
        }

        if(agent[[agent.fnisinstealthhunt]]()) {
          hunt++;
        }
      }
    }
  } else if(isDefined(level.agentarray)) {
    foreach(agent in level.agentarray) {
      if(!isalive(agent)) {
        continue;
      }

      if(agent[[agent.fnisinstealthidle]]()) {
        idle++;
        continue;
      }

      if(agent[[agent.fnisinstealthinvestigate]]()) {
        investigate++;
        continue;
      }

      if(agent[[agent.fnisinstealthcombat]]()) {
        combat++;
        continue;
      }

      if(agent[[agent.fnisinstealthhunt]]()) {
        hunt++;
      }
    }
  }

  return [idle, investigate, combat, hunt];
}

function function_f6fe0ea547011708() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_27877364a9af40a5", 0) == 1) {
      var_cfab57eb7b16bc44 = getaicount();
      logstring("Current agent count = " + var_cfab57eb7b16bc44);
      wait 30;
      continue;
    }

    wait 1;
  }
}

function private priority_init() {
  level.var_71a38c386291491e.priorities = ["absolute", "high", "medium", "low", "filler"];
  level.var_71a38c386291491e.var_433fb689ac1fc4ec = arrayreverse(level.var_71a38c386291491e.priorities);
  function_bca47dac6fd8350(level.var_71a38c386291491e.priorities);
}

function private priority_set(agent, priority) {
  assert(isDefined(priority) && arraycontains(level.var_71a38c386291491e.priorities, priority), "<dev string:xbba>" + priority);
  assert(isDefined(agent), "<dev string:xbf6>");
  agent.priority = priority;
  function_18a4cb5507def460(agent, priority);
}

function private priority_setbydormancyid(dormancyid, priority) {
  assert(isDefined(priority) && arraycontains(level.var_71a38c386291491e.priorities, priority), "<dev string:xc28>" + priority);
  assert(isDefined(dormancyid), "<dev string:xc70>");
  function_18a4cb5507def460(dormancyid, priority);
}

function private on_ai_killed(params) {
  agent = self;

  if(isDefined(agent.var_829a4ef0c3cc0775)) {
    return;
  }

  killerteam = undefined;

  if(isDefined(params.eattacker) && isDefined(params.eattacker.team)) {
    killerteam = params.eattacker.team;
  }

  function_1b5040888fcd52e1(agent);
  function_ab457ae07d38091a(agent, params.eattacker, params.smeansofdeath);
  priority_remove(agent);

  if(isDefined(agent.subarea)) {
    utility::callsharedfunc(#"poi", #"subarea_removeagentfrom", agent, agent.subarea);
  }

  if(isDefined(agent.cqbnode)) {
    ai_behavior::cqb_releasenode(agent.cqbnode);
  }

  agent thread function_2c4515f96787e20e(params.smeansofdeath);
  var_dd9449b988f98f43 = undefined;
  level.var_71a38c386291491e.var_98c621455dab1223++;

  if(isDefined(params.sweapon)) {
    var_dd9449b988f98f43 = params.sweapon issilenced();
  }

  if(isDefined(agent.subarea)) {
    if(!agent.skipdeathcount) {
      level thread utility::callsharedfunc(#"reinforcement", #"hash_3872d7819878df58", agent, agent.subarea, var_dd9449b988f98f43, params.eattacker, killerteam);
      ai_reinforcements::function_6f6dd03e6762a8ca(agent.subarea, agent.origin, gettime());
    }
  }

  utility::callsharedfunc(#"analytics", #"agent_killed", agent, 1, undefined);
}

function private priority_remove(agent) {
  assert(isDefined(agent), "<dev string:xcad>");
  priority = priority_get(agent);
  assert(isDefined(priority) && arraycontains(level.var_71a38c386291491e.priorities, priority), "<dev string:xce2>" + priority);
  function_8fb6dffb4a67c2a6(agent, priority);
}

function private priority_removebydormancyid(dormancyid, priorityint) {
  assert(isDefined(dormancyid), "<dev string:xd21>");

  if(!isDefined(priorityint)) {
    assert(isDefined(level.var_87bd0b3632631717[dormancyid]), "<dev string:xd61>" + dormancyid);
    infopackage = agent_utils::function_d77442145c568a4e(dormancyid);
    priorityint = infopackage.priority;
  }

  priority = agent_utils::function_ae9005e87c0d5b0b(priorityint);
  assert(isDefined(priority) && arraycontains(level.var_71a38c386291491e.priorities, priority), "<dev string:xce2>" + priority);
  function_8fb6dffb4a67c2a6(dormancyid, priority);
}

function priority_get(agent) {
  assert(isDefined(agent), "<dev string:xda5>");
  return agent.priority;
}

function function_785a96ce23c71388(priority) {
  assert(isDefined(priority) && arraycontains(level.var_71a38c386291491e.priorities, priority), "<dev string:xdd7>" + priority);
  return function_8e8b213809f3c0ef(priority);
}

function function_cabd4c7205695f09(priority) {
  assert(isDefined(priority) && arraycontains(level.var_71a38c386291491e.priorities, priority), "<dev string:xdd7>" + priority);
  return function_3b71aa1bfab81002(priority);
}

function function_fc603baafcd2056e(priority) {
  assert(isDefined(priority) && arraycontains(level.var_71a38c386291491e.priorities, priority), "<dev string:xdd7>" + priority);
  return function_d396e3986bace4ee(priority);
}

function debug_categories() {
  while(true) {
    if(getdvarint(@ "hash_9e9be127028294d2", 0) == 1) {
      agents = utility::function_1b1340a94b43b874(level.players[0].origin, 3000, 0);

      foreach(agent in agents) {
        if(isagent(agent) && isalive(agent)) {
          print3d(agent.origin + (0, 0, 100), "<dev string:xe22>" + agent.poiname, (1, 0, 1), 1, 0.4);
          print3d(agent.origin + (0, 0, 90), "<dev string:x400>" + priority_get(agent), (1, 0, 1), 1, 0.4);
          print3d(agent.origin + (0, 0, 80), "<dev string:x40b>" + agent.category, (1, 0, 1), 1, 0.4);
          print3d(agent.origin + (0, 0, 70), "<dev string:x416>" + agent.subcategory, (1, 0, 1), 1, 0.4);
        }
      }
    }

    waitframe();
  }
}

function spawn_spawnai() {
  if(isDefined(level.var_888f8f16f88b82cd)) {
    [[level.var_888f8f16f88b82cd]]();
  } else {
    function_7f833bacb64445a6();
  }

  flags::gameflaginit("spawn_packages_spawned", 0);
  spawn_spawnpackages();
  flags::gameflagset("spawn_packages_spawned");
}

function spawn_spawnpackages() {
  if(isDefined(level.areas)) {
    foreach(area in level.areas) {
      isareaactive = utility::callsharedfunc(#"poi", #"hash_9b17147de3c397e2", area["name"]);

      if(!isareaactive) {
        continue;
      }

      foreach(subarea in area["subAreas"]) {
        if(isDefined(subarea.poiname)) {
          ispoiactive = utility::callsharedfunc(#"poi", #"poi_ispoiactive", subarea.poiname);

          if(!ispoiactive) {
            continue;
          }
        }

        utility::callsharedfunc(#"poi", #"subarea_spawnagentpackages", subarea);
      }
    }
  }
}

function spawnguard(node, isstationaryoverride = 0, priority, category, subcategory, subarea = function_f6661c324ccb3836(node.origin, undefined, undefined, 1), groupid) {
  aitype = function_b86341658788836c(node, undefined, subarea);
  groupname = function_8d299531f8485be9(node);
  skipstealth = function_a557960e05a57b6d(node);
  var_a06632730e9da099 = function_2bfef73bc80d5a49(node);
  team = agent_utils::function_25b40f5accbca0dd(function_5e289eb1f49885c4(node, subarea), aitype);
  var_6fa67e79a0942892 = 0;

  if(isDefined(node.script_combatrole)) {
    if(node.script_combatrole == "Defend Position") {
      var_6fa67e79a0942892 = 1;
    }
  }

  var_9798188c1cb9a97b = node.var_2171bac374a38945 ?? 1;
  var_4f8a92ebabf37ee = var_a06632730e9da099 ?? node.var_6331c41de4b915c6 ?? 1;
  var_ed05a6ff2eb73b4 = node.var_28d09cc6e577252c;
  agent = spawn({
    #var_de7f7876b1020497: node.var_c4b4b87fb0ddca43, #var_95ac5561735900db: node.var_9c9df5c3a2792113, #groupid: groupid, #var_9798188c1cb9a97b: var_9798188c1cb9a97b, #var_6fa67e79a0942892: var_6fa67e79a0942892, #var_7c3d2067c04172bc: node.var_5e4a1c5596f25470, #var_7fdb4b2f6d5b70fc: node.agent_type, #var_4f8a92ebabf37ee: var_4f8a92ebabf37ee, #skipstealth: skipstealth, #subarea: subarea, #team: team, #groupname: groupname, #subcategory: subcategory, #category: category, #priority: priority, #spawnangles: node.angles, #groundspawnorigin: node.origin, #agenttype: aitype
  });
  wander_range = isDefined(node.script_wander_range) && node.script_wander_range != "" ? node.script_wander_range : node.wander_range;
  var_ce65ee1983c13aac = isstationaryoverride || isDefined(wander_range) && tolower(wander_range) == "none";
  var_b3cb278c6c92fb22 = !isstationaryoverride && isDefined(wander_range) && tolower(wander_range) == "inplace";

  if(isDefined(agent)) {
    var_92b1a3b684bf39fb = undefined;
    var_928e99b68498dc45 = undefined;
    script_interactionuseradius = undefined;

    if(isDefined(node.var_92b1a3b684bf39fb)) {
      var_92b1a3b684bf39fb = int(node.var_92b1a3b684bf39fb);
    }

    if(isDefined(node.var_928e99b68498dc45)) {
      var_928e99b68498dc45 = int(node.var_928e99b68498dc45);
    }

    if(isDefined(node.script_interactionuseradius)) {
      script_interactionuseradius = int(node.script_interactionuseradius);
    }

    if(var_ed05a6ff2eb73b4) {
      namespace_c42c14c8b3506c17::function_452f7cba22550779(agent, %"hash_3f7577244affadeb", 1, 1);
    }

    if(isagent(agent)) {
      if(isDefined(node.script_interactionmode) && (node.script_interactionmode == "Endless One Node" || node.script_interactionmode == "Endless Multi-Node")) {
        agent thread ai_behavior::function_5c6cec6f0ce57f4(agent, node.origin, node.script_requiredtags, node.var_b6302b531260c98a, node.script_interactionmode, var_92b1a3b684bf39fb, var_928e99b68498dc45, script_interactionuseradius);
      } else if(var_ce65ee1983c13aac) {
        agent thread ai_behavior::behavior_GuardStationary(agent, 1, undefined, node.script_interactionmode == "Don't Use Random", var_92b1a3b684bf39fb, var_928e99b68498dc45, script_interactionuseradius, node.var_d0f995bbe1c0c967);
      } else if(var_b3cb278c6c92fb22) {
        agent thread ai_behavior::behavior_GuardStationary(agent, undefined, undefined, node.script_interactionmode == "Don't Use Random", var_92b1a3b684bf39fb, var_928e99b68498dc45, script_interactionuseradius, node.var_d0f995bbe1c0c967);
      } else if(isDefined(level.var_ecf8ab39abf75cfb)) {
        agent thread[[level.var_ecf8ab39abf75cfb]](agent);
      } else {
        if(isDefined(wander_range)) {
          switch (tolower(wander_range)) {
            case #"hash_1f528a3efce186b5":
              radius = 32;
              break;
            case #"hash_c71b112fe04823d6":
              radius = 128;
              break;
            case #"hash_29ed96c0ae9b5ce":
              radius = 512;
              break;
            case #"hash_37a528543c204fc2":
              radius = 1024;
              break;
          }
        } else {
          radius = 128;
        }

        agent thread ai_behavior::behavior_GuardWander(agent, radius, 0);
      }
    } else if(isint(agent)) {
      if(isDefined(node.script_interactionmode) && (node.script_interactionmode == "Endless One Node" || node.script_interactionmode == "Endless Multi-Node")) {
        ai_behavior::function_4ac94b7dfaad6e92(agent, node.origin, node.script_requiredtags, node.var_b6302b531260c98a, node.script_interactionmode, var_92b1a3b684bf39fb, var_928e99b68498dc45, script_interactionuseradius, node.var_d0f995bbe1c0c967);
      } else if(var_ce65ee1983c13aac) {
        ai_behavior::function_2aa2d25463c152b4(agent, node.origin, var_ce65ee1983c13aac, undefined, undefined, node.script_interactionmode == "Don't Use Random", var_92b1a3b684bf39fb, var_928e99b68498dc45, script_interactionuseradius, node.var_d0f995bbe1c0c967);
      } else if(var_b3cb278c6c92fb22) {
        ai_behavior::function_7b154a7c7eb87672(agent, node.origin, 25, 5, node.script_interactionmode == "Don't Use Random", var_92b1a3b684bf39fb, var_928e99b68498dc45, script_interactionuseradius, node.var_d0f995bbe1c0c967);
      } else {
        ai_behavior::function_7b154a7c7eb87672(agent, node.origin, radius, 0, node.script_interactionmode == "Don't Use Random", var_92b1a3b684bf39fb, var_928e99b68498dc45, script_interactionuseradius, node.var_d0f995bbe1c0c967);
      }
    }
  }

  return agent;
}

function spawnpatrol(pathstruct, minagents, maxagents, var_adf085532c9fac8e, priority, category, subcategory, subarea, groupid) {
  agents = [];
  path = pathstruct.path;
  angles = (0, 0, 0);

  if(isDefined(path[0].angles)) {
    angles = path[0].angles;
  }

  if(isDefined(path[0].var_f33efdd5ce648efc)) {
    minagents = int(path[0].var_f33efdd5ce648efc);
  }

  if(!isDefined(minagents)) {
    minagents = 1;
  } else {
    minagents = int(minagents);
  }

  if(isDefined(path[0].script_maxagents)) {
    maxagents = int(path[0].script_maxagents);
  }

  if(!isDefined(maxagents)) {
    maxagents = 1;
  } else {
    maxagents = int(maxagents);
  }

  numagents = minagents;

  if(minagents < maxagents) {
    numagents = randomintrange(minagents, maxagents + 1);
  }

  patroltier = path[0].var_58a9237ef2346f68;
  var_45ed60fc22e6ae52 = [];
  var_45ed60fc22e6ae52[0] = path[0].script_aitype1;
  var_45ed60fc22e6ae52[1] = path[0].script_aitype2;
  var_45ed60fc22e6ae52[2] = path[0].script_aitype3;
  var_45ed60fc22e6ae52[3] = path[0].script_aitype4;
  var_45ed60fc22e6ae52[4] = path[0].script_aitype5;
  var_5b58f1fb760bb82a = [];
  var_5b58f1fb760bb82a[0] = path[0].var_ac0bdf392493e77c ?? patroltier;
  var_5b58f1fb760bb82a[1] = path[0].var_87611d2ca2b7713f ?? patroltier;
  var_5b58f1fb760bb82a[2] = path[0].var_4f90afd899f9fee ?? patroltier;
  var_5b58f1fb760bb82a[3] = path[0].var_3c3f250270ff9e19 ?? patroltier;
  var_5b58f1fb760bb82a[4] = path[0].var_a546e3b887216930 ?? patroltier;
  skipstealth = function_a557960e05a57b6d(path[0]);
  min = 40;
  max = 85;
  var_b0e4ce106e051380 = path[0].script_patrolspawnset ?? "guard";
  var_be072bcf2c26687b = 0;

  if(!isDefined(path[0].var_9ae83111370e2734) || path[0].var_9ae83111370e2734 == "Any Node") {
    var_be072bcf2c26687b = randomintrange(0, path.size);
  }

  var_6fa67e79a0942892 = 0;

  if(isDefined(path[0].script_combatrole)) {
    if(path[0].script_combatrole == "Defend Position") {
      var_6fa67e79a0942892 = 1;
    }
  }

  var_9798188c1cb9a97b = path[0].var_2171bac374a38945 ?? 1;
  var_4f8a92ebabf37ee = function_2bfef73bc80d5a49(path[0]) ?? path[0].var_6331c41de4b915c6 ?? 1;
  var_95ac5561735900db = path[0].var_9c9df5c3a2792113;
  var_de7f7876b1020497 = path[0].var_c4b4b87fb0ddca43;
  var_7c3d2067c04172bc = path[0].var_5e4a1c5596f25470;
  var_ed05a6ff2eb73b4 = path[0].var_28d09cc6e577252c;

  if(!subarea) {
    subarea = utility::callsharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", path[0].origin, undefined, 0, 1);
  }

  var_16e43d5c4659be5b = function_16e43d5c4659be5b(var_45ed60fc22e6ae52, minagents);

  if(var_16e43d5c4659be5b) {
    category = function_1895bccbfa57a096();
  }

  if(isDefined(groupid)) {
    function_7ac170c0429491c1(groupid, 0);
  }

  for(i = 0; i < numagents; i++) {
    basetype = undefined;

    if(isDefined(var_45ed60fc22e6ae52[i])) {
      basetype = tolower(var_45ed60fc22e6ae52[i]);
    }

    tier = undefined;

    if(isDefined(var_5b58f1fb760bb82a[i])) {
      tier = var_5b58f1fb760bb82a[i];
    } else if(isDefined(patroltier)) {
      tier = patroltier;
    }

    if(isDefined(path[0].script_nationality_override) && !issubstr(path[0].script_nationality_override, "<nationality")) {
      nationality = path[0].script_nationality_override;
    }

    tempnode = spawnStruct();
    tempnode.script_poi = path[0].poiname;
    tempnode.var_fc6b0ef2b452122e = path[0].var_fc6b0ef2b452122e;
    tempnode.origin = path[var_be072bcf2c26687b].origin;
    tempnode.script_tier = var_5b58f1fb760bb82a[i];

    if(!isDefined(nationality)) {
      nationality = function_5e289eb1f49885c4(tempnode, path[0].subarea);
    }

    aitype = function_b86341658788836c(tempnode, undefined, path[0].subarea, var_b0e4ce106e051380, basetype, undefined, nationality);
    team = agent_utils::function_25b40f5accbca0dd(nationality, aitype);
    angles = (angles[0], randomint(360), angles[2]);
    random_x = randomfloatrange(min, max) * (utility::cointoss() ? 1 : -1);
    random_y = randomfloatrange(min, max) * (utility::cointoss() ? 1 : -1);
    spawnloc = ai_behavior::function_b49820d3792f8b12(path[var_be072bcf2c26687b].origin + (random_x, random_y, 0));
    agent = spawn({
      #var_de7f7876b1020497: var_de7f7876b1020497, #var_95ac5561735900db: var_95ac5561735900db, #groupid: groupid, #var_9798188c1cb9a97b: var_9798188c1cb9a97b, #var_6fa67e79a0942892: var_6fa67e79a0942892, #var_7c3d2067c04172bc: var_7c3d2067c04172bc, #var_7fdb4b2f6d5b70fc: path[0].agent_type, #var_4f8a92ebabf37ee: var_4f8a92ebabf37ee, #skipstealth: skipstealth, #subarea: subarea, #team: team, #subcategory: subcategory, #category: category, #priority: priority, #spawnangles: angles, #groundspawnorigin: spawnloc, #agenttype: aitype
    });

    if(isDefined(agent)) {
      agents[i] = agent;

      if(var_ed05a6ff2eb73b4) {
        namespace_c42c14c8b3506c17::function_452f7cba22550779(agent, %"hash_3f7577244affadeb", 1, 1);
      }
    }
  }

  if(isDefined(groupid)) {
    function_7ac170c0429491c1(groupid, 1);
  }

  waitframe();

  if(agents.size == 0) {
    return;
  }

  if(agents.size == 1) {
    level thread ai_behavior::behavior_patrol([agents[0]], pathstruct, var_be072bcf2c26687b);
    return agents;
  } else {
    var_48aeb0b31e4544cc = ai_formation::function_e9aabb85b0d12949();
    level thread ai_behavior::behavior_patrol(agents, pathstruct, var_be072bcf2c26687b, undefined, undefined, var_48aeb0b31e4544cc);
  }

  return agents;
}

function function_16e43d5c4659be5b(var_afba6b80c150f293, minagents) {
  var_9bcdbd7f32a86c41 = 0;
  var_df1727450d008959 = 0;
  var_dcba9a4e7d93d9aa = 0;

  foreach(type in var_afba6b80c150f293) {
    type = tolower(type);

    if(issubstr(type, "dog") && !issubstr(type, "robot")) {
      var_9bcdbd7f32a86c41++;
      var_df1727450d008959 = 1;
      continue;
    }

    var_dcba9a4e7d93d9aa = 1;
  }

  if(minagents > var_9bcdbd7f32a86c41) {
    var_dcba9a4e7d93d9aa = 1;
  }

  return var_df1727450d008959 && var_dcba9a4e7d93d9aa;
}

function function_1895bccbfa57a096() {
  if(!level.var_158836bdc1542a1) {
    level.var_158836bdc1542a1 = 0;
  }

  categoryname = "dog_human_patrol_" + level.var_158836bdc1542a1;
  level.var_158836bdc1542a1++;
  namespace_287664c3b016b734::register(categoryname);
  namespace_287664c3b016b734::add(categoryname, #"hash_98b734f452d7891e", &function_bd61938353540233);
  return categoryname;
}

function function_bd61938353540233(params) {
  if(!issubstr(self.agent_type, "dog")) {
    return;
  }

  dog = self;
  dog endon(#"death");

  for(var_8e61c54d8624dd5b = 5; var_8e61c54d8624dd5b > 0; var_8e61c54d8624dd5b--) {
    var_727c4f47275d244f = function_8e8b213809f3c0ef(dog.category);

    foreach(agent in var_727c4f47275d244f) {
      if(isint(agent)) {
        continue;
      }

      if(issubstr(agent.agent_type, "dog")) {
        continue;
      }

      dog setdoghandler(agent);
      return;
    }

    wait 1;
  }
}

function function_a557960e05a57b6d(node) {
  if(isDefined(node.script_label)) {
    return issubstr(node.script_label, "isCQB");
  }

  return 0;
}

function function_2bfef73bc80d5a49(node) {
  if(node.aitype && level.var_e3876b806d20f16f[node.aitype]) {
    return 0;
  }
}

function function_16e3651d08c8f54e(node) {
  if(node.aitype && level.var_3330f53ae8d1adae[node.aitype]) {
    return 0;
  }
}

function spawnpackage_spawn(spawnpackage, priorityoverride) {
  spawnednum = 0;

  if(!spawnpackage) {
    return spawnednum;
  }

  if(spawnpackage.spawned) {
    return spawnednum;
  }

  priority = "low";

  if(isDefined(priorityoverride)) {
    priority = priorityoverride;
  }

  spawnpackage.spawned = 1;

  if(level.var_15fb757c9b81d8c4) {
    var_f2b057bf0e982f1d = function_23093472391d772f(spawnpackage.subarea);
    var_f8853134eaa6b96d = "guards|" + var_f2b057bf0e982f1d;
    var_48aeb0b31e4544cc = "patrols|" + var_f2b057bf0e982f1d;
    var_65cf73bcbbfe372 = function_194ab657916a88db(spawnpackage.subarea, undefined, spawnpackage);
  }

  foreach(guardnode in spawnpackage.guardnodes) {
    if(level.var_15fb757c9b81d8c4) {
      var_599d450bd1f7dd3b = function_29dc8dd695322183(spawnpackage.subarea, var_f8853134eaa6b96d, guardnode.origin, var_65cf73bcbbfe372);
    }

    agent = spawnguard(guardnode, undefined, priority, "spawnPackage", undefined, spawnpackage.subarea, var_599d450bd1f7dd3b);

    if(isDefined(agent)) {
      function_ba2cc99aa3662225(agent);
      spawnednum++;
    }
  }

  foreach(pathstruct in spawnpackage.pathstructs) {
    if(level.var_15fb757c9b81d8c4) {
      var_599d450bd1f7dd3b = function_29dc8dd695322183(spawnpackage, var_48aeb0b31e4544cc, pathstruct.path[0].origin, var_65cf73bcbbfe372, 1);
    }

    agents = spawnpatrol(pathstruct, undefined, undefined, undefined, priority, "spawnPackage", undefined, spawnpackage.subarea, var_599d450bd1f7dd3b);

    if(isDefined(agents)) {
      function_ba2cc99aa3662225(agents);
      spawnednum += agents.size;
      level notify(#"hash_a5226a2e72448913", agents, spawnpackage);
    }
  }

  return spawnednum;
}

function function_ba2cc99aa3662225(agents, var_e7a34f5d4d14a6ac = 1, var_b74d4bb2b6aba097 = undefined) {
  if(!utility::issharedfuncdefined(#"hash_f58dbb01e8e99825", #"hash_be0e47b8ee8968ef")) {
    return;
  }

  if(!var_e7a34f5d4d14a6ac && !isDefined(var_b74d4bb2b6aba097)) {
    assertmsg("<dev string:xe28>");
    return;
  }

  if(!isarray(agents)) {
    agents = [agents];
  }

  if(var_e7a34f5d4d14a6ac) {
    if(!utility::issharedfuncdefined(#"poi", #"hash_c33a6c3f85387862")) {
      return;
    }

    for(i = 0; i < agents.size; i++) {
      if(!isagent(agents[i]) || !isalive(agents[i])) {
        break;
      }

      poiname = utility::callsharedfunc(#"poi", #"hash_aef520fb6136be05", agents[i].origin, 0);

      if(!isDefined(poiname)) {
        assertmsg("<dev string:xe86>");
        return;
      }

      starlevel = utility::callsharedfunc(#"hash_8a74d17ec6fe4a70", #"hash_e7536c049ffc3673", poiname);

      if(!isDefined(starlevel)) {
        assertmsg("<dev string:xebc>");
        return;
      }

      if(isDefined(level.var_1d43e6e89a526030.var_f7861862eccd2c65[starlevel])) {
        var_26cfadacd50d5f3 = level.var_1d43e6e89a526030.var_f7861862eccd2c65[starlevel];
      } else {
        var_26cfadacd50d5f3 = "ai_token_dmz_shoot_poi_0star";
        println("<dev string:xef4>");
      }

      agents[i].var_25be60eed058e478 = var_26cfadacd50d5f3;
    }

    return;
  }

  for(i = 0; i < agents.size; i++) {
    if(!isagent(agents[i]) || !isalive(agents[i])) {
      break;
    }

    agents[i].var_25be60eed058e478 = var_b74d4bb2b6aba097;
  }
}

function function_194ab657916a88db(subarea, position, spawnpackage) {
  var_c5636eefaa6f5f1 = getDvar(@ "hash_dd7d103d4d0f655c", "");

  if(!isDefined(subarea) && isDefined(position)) {
    subarea = utility::callsharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", position);
  }

  if(spawnpackage && spawnpackage.guardnodes && spawnpackage.guardnodes.size > 0) {
    foreach(node in spawnpackage.guardnodes) {
      var_7d1cd5bc4bf7db9d = function_16e3651d08c8f54e(node);

      if(var_7d1cd5bc4bf7db9d == 0) {
        return false;
      }
    }
  }

  return var_c5636eefaa6f5f1 == "" || var_c5636eefaa6f5f1 == subarea.poiname;
}

function function_23093472391d772f(subarea) {
  return subarea.areaname + "|" + subarea.var_fc6b0ef2b452122e;
}

function function_29dc8dd695322183(struct, name, origin, var_65cf73bcbbfe372, ispatrol = 0) {
  assert(level.var_15fb757c9b81d8c4);

  if(ispatrol) {
    if(!isDefined(struct.var_4fcd79e903ebbb45)) {
      struct.var_4fcd79e903ebbb45 = [];
    }

    groups = struct.var_4fcd79e903ebbb45;
  } else {
    if(!isDefined(struct.var_7734234b0c320def)) {
      struct.var_7734234b0c320def = [];
    }

    groups = struct.var_7734234b0c320def;
  }

  var_1fcf9ccb240c6415 = getdvarfloat(@ "hash_d6e0e658a4275608", 1500);
  var_9a16f1dcb380f0f9 = squared(var_1fcf9ccb240c6415);
  var_17ca16f37f982f98 = getdvarfloat(@ "hash_ded97b5e3c7917c9", 150);
  var_5d30ca2ff98a165e = getdvarfloat(@ "hash_cbb2d974dae989f3", 15);

  foreach(var_34dd5cac03346126 in groups) {
    groupdata = function_9b649316adcccbaa(var_34dd5cac03346126);

    if(isDefined(groupdata)) {
      var_78a9bbaea0e11692 = abs(origin[2] - groupdata.origin[2]);

      if(groupdata.var_f05db2e05804484d < var_5d30ca2ff98a165e && distancesquared(origin, groupdata.origin) < var_9a16f1dcb380f0f9 && var_78a9bbaea0e11692 < var_17ca16f37f982f98) {
        return var_34dd5cac03346126;
      }
    }
  }

  name = name + "|" + groups.size;
  groupid = function_7c4eb2a03864d853(istrue(var_65cf73bcbbfe372), 1, name, 1, undefined, undefined, 1);
  groups[groups.size] = groupid;
  return groupid;
}

function function_12fe2e7ce331e005() {
  if(isDefined(level.gamemodebundle)) {
    if(level.gamemodebundle.var_d7d46cc8b32a9617) {
      return true;
    } else if(level.gamemodebundle.var_539b26d76c9ef0ba) {
      return true;
    }
  }

  return false;
}

function private function_228c61aaad28be29(agenttype) {
  if(isDefined(level.var_7c80ccb6f168b387[agenttype])) {
    return level.var_7c80ccb6f168b387[agenttype];
  }

  isjugg = issubstr(agenttype, "jugg");
  isdog = issubstr(agenttype, "dog");
  var_c8bcc0329aa8eef0 = issubstr(agenttype, "robotdog");
  var_32a504c0cc7ed792 = issubstr(agenttype, "wolf");
  isriotshield = issubstr(agenttype, "riotshield");
  var_eaf377968945fea6 = issubstr(agenttype, "sniper") || issubstr(agenttype, "marksman");
  var_bf865bd2fe4d12e1 = issubstr(agenttype, "rpg");
  var_9dae7e73a7266ae0 = undefined;

  if(issubstr(agenttype, "tier1") || issubstr(agenttype, "soldier") && !isdog) {
    var_9dae7e73a7266ae0 = #"hash_7f4313e5bd22fca0";
  } else if(issubstr(agenttype, "tier2") || issubstr(agenttype, "specialforces")) {
    var_9dae7e73a7266ae0 = #"hash_7f4316e5bd2301b9";
  } else if(issubstr(agenttype, "tier3") || issubstr(agenttype, "elite")) {
    var_9dae7e73a7266ae0 = #"hash_7f4315e5bd230006";
  } else if(issubstr(agenttype, "pow")) {
    var_9dae7e73a7266ae0 = #"hash_ab66859af3456a4d";
  }

  var_edef13f77f1b5ea1 = !isjugg && !isriotshield && !var_32a504c0cc7ed792 && !isdog && !var_c8bcc0329aa8eef0;
  var_fbae9d4508b57e4f = !isjugg;
  var_8ee00f3ddce2d520 = var_eaf377968945fea6 || var_bf865bd2fe4d12e1;
  var_84295ce750c5165 = undefined;

  if(isjugg && issubstr(agenttype, "merc")) {
    var_84295ce750c5165 = "merc";
  }

  var_76e4211500eeffd2 = {
    #iscivilian: issubstr(agenttype, "civilian"), #var_8ee00f3ddce2d520: var_8ee00f3ddce2d520, #var_fbae9d4508b57e4f: var_fbae9d4508b57e4f, #var_edef13f77f1b5ea1: var_edef13f77f1b5ea1, #var_c8bcc0329aa8eef0: var_c8bcc0329aa8eef0, #isdog: isdog, #var_32a504c0cc7ed792: var_32a504c0cc7ed792, #isriotshield: isriotshield, #var_9dae7e73a7266ae0: var_9dae7e73a7266ae0, #var_bf865bd2fe4d12e1: var_bf865bd2fe4d12e1, #var_eaf377968945fea6: var_eaf377968945fea6, #var_84295ce750c5165: var_84295ce750c5165, #isjugg: isjugg
  };
  level.var_7c80ccb6f168b387[agenttype] = var_76e4211500eeffd2;
  return var_76e4211500eeffd2;
}

function processagentspawned(agent, var_7fdb4b2f6d5b70fc) {
  if(!isDefined(agent)) {
    return;
  }

  agent_utils::function_b102de469af94500(agent, var_7fdb4b2f6d5b70fc);

  if(isint(agent)) {
    agent_utils::function_3d1ccb7ed2f7c332(agent, "processSpawnedDormantAgent", &processspawneddormantagent);
    return;
  }

  var_76e4211500eeffd2 = function_228c61aaad28be29(agent.agent_type);
  var_edef13f77f1b5ea1 = var_76e4211500eeffd2.var_edef13f77f1b5ea1;
  var_fbae9d4508b57e4f = var_76e4211500eeffd2.var_fbae9d4508b57e4f;
  utility::callsharedfunc(#"threatbias", #"hash_c8b5e65ed584c59c", agent);
  agent ai::function_44db761e7499dbd(500, 2400, 8000, 0);

  if(var_76e4211500eeffd2.isjugg) {
    utility::callsharedfunc(#"tier", #"hash_3eff69e4f7d1946", agent);
    agent agent_juggernaut::function_f8400804ad5435ab(var_76e4211500eeffd2.var_84295ce750c5165);
  }

  if(var_76e4211500eeffd2.var_8ee00f3ddce2d520) {
    agent.var_8ee00f3ddce2d520 = 1;
  }

  if(var_76e4211500eeffd2.var_eaf377968945fea6) {
    agent.var_f0c4fffdbcc16166 = 1;
  }

  if(var_76e4211500eeffd2.var_bf865bd2fe4d12e1) {
    agent.var_a85521434d6ba8bd = 0;
  }

  if(!isDefined(agent.damagecategory)) {
    agent.damagecategory = level.var_27992b614e2aed12["unset"];
  }

  if(isDefined(var_76e4211500eeffd2.var_9dae7e73a7266ae0)) {
    utility::callsharedfunc(#"tier", var_76e4211500eeffd2.var_9dae7e73a7266ae0, agent);
  }

  if(var_76e4211500eeffd2.isriotshield) {
    utility::callsharedfunc(#"tier", #"hash_dcb70b5c1e709956", agent);
  }

  agent utility::callsharedfunc(#"ai", #"overrideagent");

  if(var_76e4211500eeffd2.var_32a504c0cc7ed792) {
    utility::callsharedfunc(#"wolf", #"hash_55a4513351830581", agent);
  }

  if(var_76e4211500eeffd2.isdog) {
    agent.skipdeathcount = 1;
    agent.shoulddropweapon = 0;
    agent.unarmedmeleedamageoverride = 90;
    agent.tier = 1;
  }

  if(var_76e4211500eeffd2.var_c8bcc0329aa8eef0) {
    agent.shoulddropweapon = 0;
    agent.tier = 2;
  }

  if(var_edef13f77f1b5ea1) {
    agent function_5c50b48c0c81d566("all", 1);
    agent function_5dd647bf875159d9(0);
  }

  if(namespace_287664c3b016b734::exists(agent.category)) {
    agent callback::function_99edd620ee45cd95(agent.category);
  }

  agent callback::callback(#"hash_98b734f452d7891e", {});

  if(isagent(agent)) {
    if(isDefined(agent.insidegoalvolume) && var_fbae9d4508b57e4f) {}
  }

  if(isDefined(level.var_16782cb64c4c1abb)) {
    [[level.var_16782cb64c4c1abb]](agent);
  }

  var_f541fbe0960178e9 = getxhashasset(getsubstr(agent.agent_type, 6, agent.agent_type.size));

  if(isDefined(level.var_1b1a764b5a2ea44f[var_f541fbe0960178e9])) {
    weaponbundle = function_c11af7a197679429(level.var_1b1a764b5a2ea44f[var_f541fbe0960178e9], 1);
    weaponobj = item_weapon::function_477bf1207c6672a5(getscriptbundle(weaponbundle[0]));
    agent agent_utils::function_9275172816b38166(undefined, undefined, weaponobj);
  }

  agent.var_c37a94dd3608bf47 = 1;

  if(isDefined(agent.var_de7f7876b1020497) && agent.var_de7f7876b1020497 != "<None>") {
    function_6d786dbafe1e3133(agent, agent.var_de7f7876b1020497);
  }
}

function function_db2ffb8d9982a194(subarea, var_733fb0445d635b1d) {
  if(!isDefined(subarea)) {
    return;
  }

  areaname = subarea.areaname;
  var_fc6b0ef2b452122e = subarea.var_fc6b0ef2b452122e;
  var_d57f6caea938a49 = level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e];
  var_d57f6caea938a49.agentdeaths++;

  if(isDefined(var_d57f6caea938a49.var_95dc014d252d1fe8)) {
    var_d57f6caea938a49.var_95dc014d252d1fe8++;
  }

  if(!var_733fb0445d635b1d && !var_d57f6caea938a49.isshutdown) {
    utility::callsharedfunc(#"poi", #"hash_f6d41e05b52f7915", subarea);
  }
}

function function_63600eb8d7065a8b(agent) {}

function processspawneddormantagent(agent) {}

function set_maxsightdistsquared(value) {
  self.maxsightdistsqrd = value;
}

function function_fa975b780e4b54cd(agent, origin) {
  agent endon(#"hash_e50272a44df0733f");

  while(true) {
    thread debug::drawsphere(agent.origin, 64, 0.05, (0, 1, 0));
    thread debug_utility::drawline(agent.origin, origin, 0.05, (1, 1, 1));
    waitframe();
  }
}

function function_c8f909171bf40f06() {
  wait 5;
  player = level.players[0];
  follower = spawn({
    #team: player.team, #skipstealth: 1, #category: "mission", #spawnangles: player.angles, #groundspawnorigin: player.origin, #agenttype: function_f7aef6871cda828("ar")
  });
  agent_utils::overridetier3(follower);

  if(isDefined(follower)) {
    behavior_followent(follower, player);
  }
}

function behavior_followent(agent, player) {
  level endon(#"game_ended");
  agent endon(#"death");

  while(true) {
    agent ai_behavior::function_4a3c03bb49dd5d76(player.origin, 128, 1);
    agent enemy::bt_set_stealth_state("combat", undefined);
    wait 3;
  }
}

function function_3e85df1e4dc319f0(agent) {
  while(true) {
    random_x = randomfloatrange(85, 150) * (randomint(100) > 50 ? 1 : -1);
    random_y = randomfloatrange(85, 150) * (randomint(100) > 50 ? 1 : -1);
    var_cbf0098919b9f972 = (agent.origin[0] + random_x, agent.origin[1] + random_y, agent.origin[2]);
    agent ai_behavior::_setgoalpos(ai_behavior::function_b49820d3792f8b12(var_cbf0098919b9f972), 10);
    wait 5;
  }
}

function function_eaa1a7e8a93ead9f(agent, groupname, subarea) {
  if(!isDefined(level.var_bf6fa15b420c2700)) {
    level.var_bf6fa15b420c2700 = 0;
  }

  if(!isDefined(groupname)) {
    if(!isDefined(subarea)) {
      subarea = function_f6661c324ccb3836(agent.origin);
    }

    groupname = function_1431967d3cce97bf(subarea.areaname, subarea.var_fc6b0ef2b452122e);
  }

  if(isDefined(agent.group) && isDefined(agent.group.group_name)) {
    agent.script_stealthgroup = agent.group.group_name;
  } else if(isDefined(groupname)) {
    agent.script_stealthgroup = groupname;
  } else {
    if(!isDefined(groupname)) {
      groupname = "group_" + level.var_bf6fa15b420c2700;
      level.var_bf6fa15b420c2700++;
    }

    agent.script_stealthgroup = groupname;
  }

  if(isDefined(agent.spawnpoint)) {
    if(isDefined(agent.spawnpoint.script_stealthgroup)) {
      agent.script_stealthgroup = agent.spawnpoint.script_stealthgroup;
    }

    if(isDefined(agent.spawnpoint.script_sightrange)) {
      agent.stealth.override_damage_auto_range = int(agent.script_sightrange);
    }
  }

  agent thread enemy::main();
  agent thread stealth_manager_cpmp::monitor_death_thread(level.stealth.damage_auto_range, level.stealth.damage_sight_range, level.stealth.var_4819c1af33f93f1e);
}

function function_1431967d3cce97bf(areaname, var_fc6b0ef2b452122e, numagents = 1) {
  if(isDefined(areaname) && isDefined(level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e])) {
    if(!isDefined(level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].var_cf9c28e3a2625275)) {
      struct = spawnStruct();
      struct.var_bf6fa15b420c2700 = 1;
      struct.stealthgroup_agentcount = 0;
      level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].var_cf9c28e3a2625275 = struct;
    }

    if(level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].var_cf9c28e3a2625275.stealthgroup_agentcount >= 30) {
      level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].var_cf9c28e3a2625275.var_bf6fa15b420c2700 = level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].var_cf9c28e3a2625275.var_bf6fa15b420c2700 + 1;
      level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].var_cf9c28e3a2625275.stealthgroup_agentcount = 0;
    }

    level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].var_cf9c28e3a2625275.stealthgroup_agentcount = level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].var_cf9c28e3a2625275.stealthgroup_agentcount + numagents;
    return (areaname + "_" + var_fc6b0ef2b452122e + "_" + level.areas[areaname]["subAreas"][var_fc6b0ef2b452122e].var_cf9c28e3a2625275.var_bf6fa15b420c2700);
  }
}

function function_f200be478b4dc64b(agent) {
  if(!isDefined(level.var_bbaacd5d5f2ae19a)) {
    level.var_bbaacd5d5f2ae19a = [];
    level.var_d6aba613c0cd3657 = [];
  }

  if(!isDefined(level.var_bbaacd5d5f2ae19a[agent.team])) {
    level.var_bbaacd5d5f2ae19a[agent.team] = 1;
    level.var_d6aba613c0cd3657[agent.team] = 0;
  }

  if(level.var_d6aba613c0cd3657[agent.team] >= 4) {
    level.var_bbaacd5d5f2ae19a[agent.team] += 1;
    level.var_d6aba613c0cd3657[agent.team] = 0;
  }

  level.var_d6aba613c0cd3657[agent.team] += 1;
  return "stealthGroup_" + agent.team + "_" + level.var_bbaacd5d5f2ae19a[agent.team];
}

function function_71bf1a00b0b8d267() {
  level.default_goalradius = 2048;
  stealth_manager_cpmp::main();
  utility::flag_set("level_stealth_initialized");

  if(isDefined(level.var_a4033e6fdafc927)) {
    var_8f4f6d8176151753 = level.var_a4033e6fdafc927;
  } else {
    var_8f4f6d8176151753 = "defaultaieventlist";
  }

  level.nopathnodes = 1;
  level.brenableagents = 1;
  mp_gameskill::init_gameskill();
}

function function_6cd3090858f1d8d9(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  if(isDefined(self.callbackdamaged)) {
    [[self.callbackdamaged]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf);
    return;
  }

  namespace_3d78262d89dbe647::common_callbacksoldieragentdamaged(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf);
}

function function_7f44688efd90d4e4() {
  agent = spawn({
    #subcategory: "debug", #category: "elites", #priority: "high", #spawnangles: (0, 0, 0), #groundspawnorigin: (-14, 488, 106), #agenttype: "enemy_mp_jugg_base"});

  if(!isDefined(agent)) {
    return;
  }
}

function function_391d43ea550a7a49(origin, numagents) {
  if(isDefined(origin)) {
    poiname = poi::poi_findpoioriginisin(origin);
    return function_1431967d3cce97bf(poiname, numagents);
  }

  if(!isDefined(level.reinforceindex)) {
    level.reinforceindex = 1;
  } else {
    level.reinforceindex++;
  }

  return "reinforce_" + level.reinforceindex;
}

function function_f37696b807a7c5e(origin, radius) {
  if(!isDefined(origin)) {
    return;
  }

  if(!isDefined(radius)) {
    radius = 64;
  }

  pathnodes = getnodesinradius(origin, radius, 0, radius);

  foreach(node in pathnodes) {
    if(node.type == "Begin") {
      destroynavlink(node);
    }
  }
}

function function_6d786dbafe1e3133(agent, var_f24d4848cfd144f7) {
  agent.var_c92a7956029e02a5 = agent getsightconfigtemplateoverride();
  agent thread function_fc12764dd595bcc(agent);

  if(var_f24d4848cfd144f7 == "OBLIVIOUS") {
    function_e054dd1fa33a600a(agent, "rex_oblivious");
    function_bf9bb72d2188dfbf(agent, "rex_dmz_eventlist_oblivious");
    return;
  }

  if(var_f24d4848cfd144f7 == "TUNNELVISION") {
    function_e054dd1fa33a600a(agent, "rex_tunnelvision");
    function_bf9bb72d2188dfbf(agent, "rex_dmz_eventlist_oblivious");
  }
}

function function_fc12764dd595bcc(agent) {
  self notify(#"hash_827e4307b7e4677c");
  self endon(#"hash_827e4307b7e4677c");
  agent endon(#"death");
  agent endon(#"hash_b59e8a3c4ad9f1bc");
  events = ["bulletwhizby", "damage", "grenade_danger", "explosion", "gunshot", "gunshot_impact"];
  agent utility::waittill_any_in_array(events);
  agent thread function_5e5e47ecbf6befd4(agent);
}

function function_5e5e47ecbf6befd4(agent) {
  agent notify(#"hash_b59e8a3c4ad9f1bc");

  if(agent.var_c92a7956029e02a5) {
    function_e054dd1fa33a600a(agent, agent.var_c92a7956029e02a5);
  }

  bundle = getgamemodescriptbundle();

  if(isxhashasset(bundle.stealthbundle)) {
    stealthbundle = getscriptbundle(bundle.stealthbundle);
  } else if(isstring(bundle.stealthbundle) && bundle.stealthbundle != "") {
    stealthbundle = getscriptbundle("stealthbundle:" + bundle.stealthbundle);
  }

  agent.var_5265a81780ee3337 = stealthbundle.eventlist;
}

function function_e054dd1fa33a600a(agent, var_eee6b641213731cc) {
  if(!(isDefined(agent) && isDefined(var_eee6b641213731cc))) {
    return;
  }

  agent setsightconfigtemplateoverride(var_eee6b641213731cc);
}

function function_bf9bb72d2188dfbf(agent, var_f088dcef8bb84721) {
  if(!(isDefined(agent) && isDefined(var_f088dcef8bb84721))) {
    return;
  }

  agent.var_5265a81780ee3337 = var_f088dcef8bb84721;
}

function function_f1fca4c3e2e0dad1(agent, time) {
  if(!(isDefined(agent) && isDefined(time))) {
    return;
  }

  agent.timetolosetargetatlkp = time * 1000;
  agent.timetolosetargetnotatlkp = time * 1000;
}

function function_ed6f05faebe30e55(agent) {
  if(isDefined(level.var_ee8e529a935fc76b) && isDefined(level.var_7a0e6c6ceb0a589b)) {
    if(issubstr(agent.agent_type, "ar") || issubstr(agent.agent_type, "smg") || issubstr(agent.agent_type, "lmg")) {
      agenttier = agent.tier;

      if(randomfloat(1) <= level.var_ee8e529a935fc76b * agenttier) {
        function_fd9894d3dd274e28(agent);
      }
    }
  }
}

function function_fd9894d3dd274e28(agent) {
  agent agent_utils::function_9275172816b38166(undefined, undefined, level.br_lootiteminfo[utility::array_random(level.var_7a0e6c6ceb0a589b)].fullweaponobj);
}

function function_c41f3735fb9f0dee() {
  badlocs = utility::getStructArray("traversal_invalid", "script_noteworthy");

  foreach(loc in badlocs) {
    function_f37696b807a7c5e(loc.origin);
  }
}

function function_3d6581dd2c928fbc(team, category) {
  if(!isDefined(level.var_c7822dfb62fad6b7)) {
    level.var_c7822dfb62fad6b7 = [];
  }

  hiddenpos = level.var_3bb3ec4b209a069e ?? (0, 0, 0);
  level thread spawnhiddenagent(team, hiddenpos, category);

  while(!isDefined(level.var_c7822dfb62fad6b7[team])) {
    waitframe();
  }

  return level.var_c7822dfb62fad6b7[team];
}

function spawnhiddenagent(team, hiddenpos, category) {
  if(isDefined(level.var_c7822dfb62fad6b7[team])) {
    return;
  }

  if(!isDefined(category)) {
    category = "reinforcements";
  }

  level notify("spawn_hidden_agent_" + team);
  level endon("spawn_hidden_agent_" + team);
  function_7f833bacb64445a6();
  agenttype = function_f7aef6871cda828("ar");
  agent = spawn({
    #var_4f8a92ebabf37ee: 0, #skipstealth: 1, #team: team, #subcategory: "hidden", #category: category, #priority: "absolute", #spawnangles: (0, 0, 0), #groundspawnorigin: hiddenpos, #agenttype: agenttype
  });

  if(!isDefined(agent)) {
    return;
  }

  agent.ignoreall = 1;
  agent.dontevershoot = 1;
  agent.var_4f8a92ebabf37ee = 0;
  agent.invulnerable = 1;
  agent.speedscalemult = 0;
  agent forceteleport(hiddenpos, (0, 0, 0));
  agent hide();
  level.var_c7822dfb62fad6b7[team] = agent;
}

function function_2c4515f96787e20e(meansofdeath) {
  if(level.skip_death_vo || meansofdeath == "MOD_EXECUTION" || meansofdeath == "MOD_MELEE_TAKEDOWN" || isDefined(self.agentteam) && self.agentteam == "civilian") {
    return;
  }

  rand = randomintrange(1, 8);
  type = "generic";

  if(operator::isfemale()) {
    type = "female";
  }

  if(isagent(self)) {
    if(self.unittype == "dog") {
      if(self.animsetname == "robodog") {
        self playSound("dog_death_robo");
      } else {
        self playSound("anml_dog_death");
      }

      return;
    }

    if(isDefined(self.team) && self.team == "allies" && game_utility::getgametype() != "dmz") {
      self playSound(type + "_death_friendly_" + rand);
      return;
    }

    if(game_utility::getgametype() != "dmz") {
      self playSound(type + "_death_enemy_" + rand);
    }
  }
}

function function_dd1124d17053d71(owner, origin, radius) {
  owner endon(#"death");
  streakname = "precision_airstrike";
  animname = level.scr_anim["precision_airstrike"]["airstrike_flyby"];
  strikeanimlength = getanimlength(animname);
  var_f2b8f790428b478f = strikeanimlength - 5;

  if(!isDefined(radius)) {
    radius = 0;
  }

  origin += (randomfloatrange(-1 * radius, radius), randomfloatrange(-1 * radius, radius), 0);
  streakinfo = killstreak_utility::createstreakinfo(streakname, owner);
  killstreak_utility::killstreak_dangernotifyplayersinrange(owner, owner.team, 2048, streakname, origin);
  airstrike::callstrike(owner, origin, undefined, undefined, streakinfo, animname);
}

function function_1fe12a63ed00ea08(owner, origin, radius) {
  owner endon(#"death");
  streakname = "toma_strike";
  var_5b98b9c4e91a8ec0 = randomintrange(3, 6);
  striketype = 1;
  streakinfo = killstreak_utility::createstreakinfo(streakname, owner);
  var_147ece74855f6277 = anglesToForward(owner.angles);
  ownerforward = anglesToForward(owner.angles);
  ownerright = anglestoright(owner.angles);

  if(!isDefined(radius)) {
    radius = 0;
  }

  origin += (randomfloatrange(-1 * radius, radius), randomfloatrange(-1 * radius, radius), 0);
  killstreak_utility::killstreak_dangernotifyplayersinrange(owner, owner.team, 2048, streakname, origin);

  for(j = 0; j < var_5b98b9c4e91a8ec0; j++) {
    var_4d99e8552caf305a = owner toma_strike::findunobstructedfiringinfo(origin, 1024, var_147ece74855f6277, ownerforward, ownerright);
    owner thread toma_strike::tomastrike_firestrike(striketype, var_4d99e8552caf305a, streakinfo);
    timetowait = randomfloatrange(0.25, 1);
    wait timetowait;
  }
}

function function_f254e7a09d8ec5e(var_e614eae48cc1a97e, infiltype) {
  tempstruct = spawnStruct();
  tempstruct.spawnorigin = var_e614eae48cc1a97e.origin;
  tempstruct.var_c4d9ffe8c332861f = var_e614eae48cc1a97e.reinforceorigin;
  tempstruct.arrivalorigin = var_e614eae48cc1a97e.unloadorigin;
  tempstruct.infiltype = infiltype;
  tempstruct.locationsprocessed = 0;
  level.var_b4abff16eca9ceb4 = tempstruct;
}

function function_3cf10f713e8c73a4() {
  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  wait 1;
  level.var_a3d8d00b531341a6 = utility::getStructArray("<dev string:xf95>", "<dev string:xfa3>");
  numtospawn = getdvarint(@ "hash_98d02294a9885211", 0);

  for(i = 0; i < numtospawn; i++) {
    if(isDefined(level.var_a3d8d00b531341a6[i])) {
      agent = function_fd749a43f3d581bf(level.var_a3d8d00b531341a6[i]);
    }
  }
}

function function_fd749a43f3d581bf(node) {
  agenttype = function_b86341658788836c(node);
  agent = spawn({
    #subcategory: "<dev string:xfc6>", #category: "<dev string:xfba>", #priority: "<dev string:xfb5>", #spawnangles: node.angles, #groundspawnorigin: node.origin, #agenttype: agenttype
  });

  if(isDefined(agent)) {
    agent thread ai_behavior::behavior_GuardWander(agent);
  }

  return agent;
}

function function_42fcb5a6853b0d7b() {
  while(true) {
    foreach(agent in level.agentarray) {
      if(!isalive(agent)) {
        continue;
      }

      foreach(player in level.players) {
        if(agent cansee(player)) {
          println("<dev string:xfcc>");
          continue;
        }

        see = 0;
      }
    }

    waitframe();
  }
}

function function_40ff4ed84b45f48c(textx, texty, poiname, enabledcolor) {
  printtoscreen2d(textx, texty, poiname, enabledcolor, 2);
  printtoscreen2d(textx, texty + 20, "<dev string:xfda>", enabledcolor, 1);
  printtoscreen2d(textx, texty + 40, "<dev string:xff9>" + function_e46c3145a894aba3(poiname, "<dev string:x38b>"), (0, 0, 1), 1);
  printtoscreen2d(textx, texty + 60, "<dev string:x1005>" + function_e46c3145a894aba3(poiname, "<dev string:x1011>"), (0, 1, 1), 1);
  printtoscreen2d(textx, texty + 80, "<dev string:x101a>" + function_e46c3145a894aba3(poiname, "<dev string:x74f>"), (1, 0.5, 0), 1);
  printtoscreen2d(textx, texty + 160, "<dev string:x1023>" + function_e46c3145a894aba3(poiname, "<dev string:x1035>"), (1, 1, 1), 1);
  printtoscreen2d(textx, texty + 180, "<dev string:x1044>" + function_e46c3145a894aba3(poiname, "<dev string:x1057>"), (1, 1, 1), 1);
  printtoscreen2d(textx, texty + 200, "<dev string:x1067>" + function_e46c3145a894aba3(poiname, "<dev string:x1078>"), (0, 0, 1), 1);
}

function function_3cc925a04f6d2845(poiinfo) {
  textx = 100;
  texty = 100;
  var_a7098bb711c60fc3 = [];
  var_a7098bb711c60fc3["<dev string:x1011>"] = "<dev string:x1087>";
  var_a7098bb711c60fc3["<dev string:x74f>"] = "<dev string:x109c>";
  var_a7098bb711c60fc3["<dev string:x1035>"] = "<dev string:x10b3>";
  var_a7098bb711c60fc3["<dev string:x1057>"] = "<dev string:x10b3>";
  var_a7098bb711c60fc3["<dev string:x1078>"] = "<dev string:x10c9>";
  var_a7098bb711c60fc3["<dev string:x3c4>"] = "<dev string:x10de>";
  var_a7098bb711c60fc3["<dev string:x10f5>"] = "<dev string:x10b3>";

  foreach(poiname in level.poi_names) {
    dvarstring = hashcat(@ "hash_831b14ba4dbdd316", poiname, "<dev string:x1102>");

    if(getdvarint(dvarstring, 0) == 1 || getdvarint(@ "hash_6e6e9391065dc426", 0)) {
      assert(isDefined(level.var_71a38c386291491e.poi[poiname]), poiname + "<dev string:x1109>");

      if(isDefined(level.var_71a38c386291491e.poi[poiname])) {
        if(!poiinfo.var_ff1a341dd56efac2[poiname].outlined) {
          poiinfo.var_ff1a341dd56efac2[poiname].outlined = 1;

          foreach(agent in function_a664b3eb3bcb4e15(poiname, "<dev string:x38b>")) {
            if(isalive(agent)) {
              outlineasset = "<dev string:x1145>";

              if(isDefined(agent.category) && isDefined(var_a7098bb711c60fc3[agent.category])) {
                outlineasset = var_a7098bb711c60fc3[agent.category];
              } else {
                assertmsg("<dev string:x115b>" + poiname + "<dev string:x118a>" + agent.category);
              }

              id = outline::outlineenableforall(agent, outlineasset, "<dev string:x11a7>");

              if(!isDefined(poiinfo.var_ff1a341dd56efac2[poiname].agents[id])) {
                poiinfo.var_ff1a341dd56efac2[poiname].agents[id] = agent;
                agent.outlined = 1;
              }
            }
          }
        } else if(poiinfo.var_ff1a341dd56efac2[poiname].numagents != function_e46c3145a894aba3(poiname, "<dev string:x38b>")) {
          if(poiinfo.var_ff1a341dd56efac2[poiname].numagents < function_e46c3145a894aba3(poiname, "<dev string:x38b>")) {
            foreach(agent in function_a664b3eb3bcb4e15(poiname, "<dev string:x38b>")) {
              if(isalive(agent) && !agent.outlined) {
                outlineasset = "<dev string:x1145>";

                if(isDefined(agent.category) && isDefined(var_a7098bb711c60fc3[agent.category])) {
                  outlineasset = var_a7098bb711c60fc3[agent.category];
                } else {
                  assertmsg("<dev string:x115b>" + poiname + "<dev string:x11b4>" + agent.category);
                }

                id = outline::outlineenableforall(agent, outlineasset, "<dev string:x11a7>");

                if(!isDefined(poiinfo.var_ff1a341dd56efac2[poiname].agents[id])) {
                  poiinfo.var_ff1a341dd56efac2[poiname].agents[id] = agent;
                  agent.outlined = 1;
                }
              }
            }
          }

          poiinfo.var_ff1a341dd56efac2[poiname].numagents = function_e46c3145a894aba3(poiname, "<dev string:x38b>");
        }
      }

      if(arraycontains(level.var_e38f0af66eb58ff2, poiname)) {
        enabledcolor = (1, 0, 0);
      } else {
        enabledcolor = (0, 1, 0);
      }

      if(isDefined(level.var_71a38c386291491e.poi[poiname])) {
        function_40ff4ed84b45f48c(textx, texty, poiname, enabledcolor);
      }

      textx += 200;

      if(textx == 1700) {
        textx = 100;
        texty = 400;
      }

      continue;
    }

    if(isDefined(level.var_71a38c386291491e.poi[poiname])) {
      if(getdvarint(dvarstring, 0) == 0 && poiinfo.var_ff1a341dd56efac2[poiname].outlined) {
        foreach(id, agent in poiinfo.var_ff1a341dd56efac2[poiname].agents) {
          if(isalive(agent)) {
            outline::outlinedisable(id, agent);
          }

          poiinfo.var_ff1a341dd56efac2[poiname].agents[id] = undefined;
          poiinfo.var_ff1a341dd56efac2[poiname].outlined = 0;
          agent.outlined = undefined;
        }
      }
    }
  }
}

function function_e8e589db23ae9971() {
  level endon(#"game_ended");

  while(!isDefined(level.player)) {
    waitframe();
  }

  aiinfo = spawnStruct();
  aiinfo.aioutlines = [];
  aiinfo.disabledoutlines = 1;

  while(true) {
    aiinfo.disabledoutlines = !getdvarint(@ "ai_outline_enabled", 0);

    if(!aiinfo.disabledoutlines) {
      if(!isDefined(level.agentarray)) {
        return;
      }

      foreach(agent in level.agentarray) {
        if(isalive(agent)) {
          if(isDefined(agent.outlines) && agent.outlines.size > 0) {
            continue;
          }

          id = outline::outlineenableforall(agent, "<dev string:x11cf>", "<dev string:x11a7>");
          aiinfo.aioutlines[id] = agent;
        }
      }
    } else {
      foreach(id, agent in aiinfo.aioutlines) {
        if(isalive(agent)) {
          outline::outlinedisable(id, agent);
        }

        aiinfo.aioutlines[id] = undefined;
      }
    }

    wait 0.1;
  }
}

function function_18c64c1f24043900() {
  level endon(#"game_ended");
  setdvarifuninitialized(@ "hash_2bf1ed7ec810aa2a", 0);

  while(!isDefined(level.player)) {
    waitframe();
  }

  var_2a7368dc64837422 = "<dev string:x11ea>";

  while(true) {
    var_6518ca9e0101ce37 = getdvarint(@ "hash_2bf1ed7ec810aa2a", 0);

    if(var_6518ca9e0101ce37) {
      if(var_2a7368dc64837422 != "<dev string:x11f2>") {
        setDvar(@ "ai_outline_enabled", 1);
        setDvar(@ "ai_showpaths", 1);
        var_2a7368dc64837422 = "<dev string:x11f2>";
      } else if(var_2a7368dc64837422 == "<dev string:x11f2>") {
        if(var_2a7368dc64837422 != "<dev string:x11f9>") {
          setDvar(@ "ai_outline_enabled", 0);
          setDvar(@ "ai_showpaths", 0);
          var_2a7368dc64837422 = "<dev string:x11f9>";
        }
      }

      setDvar(@ "hash_2bf1ed7ec810aa2a", 0);
    }

    wait 0.1;
  }
}

function function_b29534d38d176b67(var_67e189e15ab7aad7) {
  if(getdvarint(@ "hash_eea0b8db6857e8e1", 0) == 1) {
    if(var_67e189e15ab7aad7.var_47a58bfbe1ea9a10) {
      var_67e189e15ab7aad7.var_47a58bfbe1ea9a10 = 0;

      foreach(agent in function_3b71aa1bfab81002("<dev string:x1011>")) {
        if(isalive(agent) && distance(level.player.origin, agent.origin) < getdvarint(@ "hash_354e12ea3dd218ff", 5000)) {
          id = outline::outlineenableforall(agent, "<dev string:x1201>", "<dev string:x11a7>");

          if(!isDefined(var_67e189e15ab7aad7.var_a4914938b92fb4b2[id])) {
            var_67e189e15ab7aad7.var_a4914938b92fb4b2[id] = agent;
          }
        }
      }
    }
  } else if(!var_67e189e15ab7aad7.var_47a58bfbe1ea9a10) {
    var_67e189e15ab7aad7.var_47a58bfbe1ea9a10 = 1;

    foreach(id, agent in var_67e189e15ab7aad7.var_a4914938b92fb4b2) {
      if(isalive(agent)) {
        outline::outlinedisable(id, agent);
      }

      var_67e189e15ab7aad7.var_a4914938b92fb4b2[id] = undefined;
    }
  }

  if(getdvarint(@ "hash_98991913f1b99ae3", 0) == 1) {
    if(var_67e189e15ab7aad7.enabledenemies) {
      var_67e189e15ab7aad7.enabledenemies = 0;

      foreach(agent in function_3b71aa1bfab81002("<dev string:x38b>")) {
        if(isalive(agent) && agent.category != "<dev string:x1011>" && distance(level.player.origin, agent.origin) < getdvarint(@ "hash_354e12ea3dd218ff", 5000)) {
          id = outline::outlineenableforall(agent, "<dev string:x121b>", "<dev string:x11a7>");

          if(!isDefined(var_67e189e15ab7aad7.var_a4914938b92fb4b2[id])) {
            var_67e189e15ab7aad7.var_a4914938b92fb4b2[id] = agent;
          }
        }
      }
    }

    return;
  }

  if(!var_67e189e15ab7aad7.enabledenemies) {
    var_67e189e15ab7aad7.enabledenemies = 1;

    foreach(id, agent in var_67e189e15ab7aad7.var_a4914938b92fb4b2) {
      if(isalive(agent)) {
        outline::outlinedisable(id, agent);
      }

      var_67e189e15ab7aad7.var_a4914938b92fb4b2[id] = undefined;
    }
  }
}

function function_27e0e65f0c900ae1() {
  level endon(#"game_ended");
  setdvarifuninitialized(@ "hash_72c75d69fc797f8b", 0);
  setdvarifuninitialized(@ "hash_18ee9a9b9c484ae9", 4096);
  var_ff1a341dd56efac2 = [];

  while(!isDefined(level.players[0])) {
    wait 0.2;
  }

  while(true) {
    if(getdvarint(@ "hash_72c75d69fc797f8b", 0) == 0) {
      if(var_ff1a341dd56efac2.size > 0) {
        foreach(guy in var_ff1a341dd56efac2) {
          if(guy.outlineid) {
            outline::outlinedisable(guy.outlineid, guy);
            guy.outlineid = undefined;
          }
        }

        var_ff1a341dd56efac2 = [];
      }

      while(getdvarint(@ "hash_72c75d69fc797f8b", 0) == 0) {
        wait 1;
      }
    } else {
      var_4a132c342bed6a41 = getaiarrayinradius(level.players[0].origin, getdvarfloat(@ "hash_18ee9a9b9c484ae9", 4096));

      foreach(enemy in var_4a132c342bed6a41) {
        if(enemy isincombat() && enemy.enemy && enemy.enemy == level.players[0]) {
          if(arraycontains(var_ff1a341dd56efac2, enemy)) {
            continue;
          }

          outlineid = enemy outline::outlineenableforplayer(enemy, level.players[0], "<dev string:x1233>", "<dev string:x11a7>");
          var_ff1a341dd56efac2[var_ff1a341dd56efac2.size] = enemy;
          enemy.outlineid = outlineid;
          continue;
        }

        if(enemy.outlineid) {
          var_ff1a341dd56efac2 = arrayremove(var_ff1a341dd56efac2, enemy);
          outline::outlinedisable(enemy.outlineid, enemy);
          enemy.outlineid = undefined;
        }
      }

      var_16c8c47da5f3ab6b = arrayremove(var_ff1a341dd56efac2, var_4a132c342bed6a41);

      foreach(var_afd968417e0f49e9 in var_16c8c47da5f3ab6b) {
        if(var_afd968417e0f49e9.outlineid) {
          var_ff1a341dd56efac2 = arrayremove(var_ff1a341dd56efac2, var_afd968417e0f49e9);
          outline::outlinedisable(var_afd968417e0f49e9.outlineid, var_afd968417e0f49e9);
          var_afd968417e0f49e9.outlineid = undefined;
        }
      }

      wait 0.5;
    }

    waitframe();
  }
}

function function_43c730e1012bf749() {
  level endon(#"game_ended");
  setdvarifuninitialized(@ "hash_6e6e9391065dc426", 0);
  poiinfo = spawnStruct();
  poiinfo.var_ff1a341dd56efac2 = [];
  wait 2;

  foreach(poiname in level.poi_names) {
    if(!isDefined(level.var_71a38c386291491e.poi[poiname])) {
      continue;
    }

    command = "<dev string:x1247>" + poiname + "<dev string:x1275>" + poiname + "<dev string:x1288>";
    adddebugcommand(command);
    poiinfo.var_ff1a341dd56efac2[poiname] = spawnStruct();
    poiinfo.var_ff1a341dd56efac2[poiname].outlined = 0;
    poiinfo.var_ff1a341dd56efac2[poiname].agents = [];
    poiinfo.var_ff1a341dd56efac2[poiname].numagents = function_e46c3145a894aba3(poiname, "<dev string:x38b>");
    setdvarifuninitialized(hashcat(@ "hash_831b14ba4dbdd316", poiname, "<dev string:x1102>"), 0);
    wait 0.1;
    command = "<dev string:x1294>" + poiname + "<dev string:x1275>" + poiname + "<dev string:x12d1>";
    adddebugcommand(command);
    wait 0.1;
    setdvarifuninitialized(hashcat(@ "hash_831b14ba4dbdd316", poiname, "<dev string:x12e5>"), 0);
    command = "<dev string:x12f4>" + poiname + "<dev string:x1275>" + poiname + "<dev string:x132f>";
    adddebugcommand(command);
    wait 0.1;
    setdvarifuninitialized(hashcat(@ "hash_831b14ba4dbdd316", poiname, "<dev string:x1341>"), 0);
    command = "<dev string:x134e>" + poiname + "<dev string:x1275>" + poiname + "<dev string:x138a>";
    adddebugcommand(command);
    wait 0.1;
    setdvarifuninitialized(hashcat(@ "hash_831b14ba4dbdd316", poiname, "<dev string:x139d>"), 0);
    command = "<dev string:x13ab>" + poiname + "<dev string:x1275>" + poiname + "<dev string:x13eb>";
    adddebugcommand(command);
    wait 0.1;
    setdvarifuninitialized(hashcat(@ "hash_831b14ba4dbdd316", poiname, "<dev string:x13fb>"), 0);
    wait 0.2;
  }

  level thread function_bc2c85c0577b1799();
  level thread function_728fc472eb3fc4af();

  while(true) {
    function_3cc925a04f6d2845(poiinfo);
    waitframe();
  }
}

function function_306b91bd37bec667() {
  level endon(#"game_ended");
  setdvarifuninitialized(@ "hash_eea0b8db6857e8e1", 0);
  setdvarifuninitialized(@ "hash_98991913f1b99ae3", 0);
  setdvarifuninitialized(@ "hash_eea0b8db6857e8e1", 0);
  setdvarifuninitialized(@ "hash_bcbe3309344bb6d2", 0);
  setdvarifuninitialized(@ "hash_9e9be127028294d2", 0);
  setdvarifuninitialized(@ "hash_354e12ea3dd218ff", 5000);
  var_67e189e15ab7aad7 = spawnStruct();
  var_67e189e15ab7aad7.var_a4914938b92fb4b2 = [];
  var_67e189e15ab7aad7.var_47a58bfbe1ea9a10 = 1;
  var_67e189e15ab7aad7.enabledenemies = 1;

  while(true) {
    function_b29534d38d176b67(var_67e189e15ab7aad7);
    waitframe();
  }
}

function function_b18ed6d433e55711() {
  level endon(#"game_ended");
  setdevdvar(@ "ai_sightdisplayshapes", 0);
  flags::function_2f3408423ccc9b2e("<dev string:x1406>");

  while(true) {
    if(getdvarint(@ "hash_7e32df0ad3c385c1", 0) == 1) {
      setdevdvar(@ "debug_stealth", 0);
      setdevdvar(@ "hash_3493aa8adc34457e", 0);
      setdevdvar(@ "hash_2b47d7c6e19149b9", 0);
      setdevdvar(@ "ai_sightdisplayshapes", 0);
      setdevdvar(@ "hash_7f1d33bb4719a3c2", 0);
      setdevdvar(@ "ai_outline_enabled", 0);
      setdevdvar(@ "hash_eea0b8db6857e8e1", 0);
      setdevdvar(@ "hash_98991913f1b99ae3", 0);
      setdevdvar(@ "hash_1d8682eb59219492", 0);
      setdevdvar(@ "hash_bcbe3309344bb6d2", 0);
      setdevdvar(@ "hash_9e9be127028294d2", 0);
      setdevdvar(@ "hash_7e32df0ad3c385c1", 0);

      foreach(poiname, poi in level.poi) {
        setdevdvar(hashcat(@ "hash_831b14ba4dbdd316", poiname, "<dev string:x12e5>"), 0);
      }
    }

    var_1a766a86e4eec725 = getdvarint(@ "hash_7f1d33bb4719a3c2", 0);
    var_d70ace34f3624627 = getDvar(@ "hash_9c1d2ea2dcaa3296", "<dev string:x1414>");

    if(var_1a766a86e4eec725 == 1) {
      if(!level.supportsai) {
        printtoscreen2d(1000, 100, "<dev string:x1435>", (0, 0, 1), 2.5);
      } else {
        topxpos = 50;
        function_722739a18d1e5f1a(topxpos, 54, "<dev string:x1445>" + function_8ffeea94656ed772(), (0, 0, 1), 2.5);
        topxpos += 250;
        function_722739a18d1e5f1a(topxpos, 50, "<dev string:x144d>" + function_4924ec5c785bcae7() + "<dev string:x1457>" + level.var_71a38c386291491e.maxagents, (0, 0, 1), 1.5);
        topxpos += 250;
        function_722739a18d1e5f1a(topxpos, 50, "<dev string:x1459>" + getdormantaicount(), (0, 0, 1), 1.5);
        topxpos += 200;
        function_722739a18d1e5f1a(topxpos, 50, "<dev string:x1463>" + function_62448bd2c6f12ae9("<dev string:x3c4>"), (0, 0, 1), 1.5);
        topxpos += 200;
        function_722739a18d1e5f1a(topxpos, 50, "<dev string:x146d>" + function_62448bd2c6f12ae9("<dev string:x1078>"), (0, 0, 1), 1.5);
        topxpos += 200;
        function_722739a18d1e5f1a(topxpos, 50, "<dev string:x1479>" + level.var_71a38c386291491e.var_98c621455dab1223, (0, 0, 1), 1.5);

        if(poi::poi_issystemactive()) {
          function_722739a18d1e5f1a(topxpos + 300, 50, "<dev string:x1488>" + level.poi_names.size, (0, 0, 1), 1.5);
          numlines = 0;
          x = 50;
          y = 90;

          foreach(poiname, poi in level.poi) {
            if(poi["<dev string:x148f>"] != 0) {
              continue;
            }

            if(isDefined(poi["<dev string:x1498>"]) && isDefined(poi["<dev string:x1498>"].size > 0)) {
              if(arraycontains(level.var_8851f2c94661cea1, utility::array_random(poi["<dev string:x1498>"]).areaname)) {
                continue;
              }
            }

            if(arraycontains(level.var_e38f0af66eb58ff2, poiname)) {
              continue;
            }

            var_61571700e7a671a7 = function_e92cca1e1f7f8faf(poi, x, y);

            if(var_61571700e7a671a7 > numlines) {
              numlines = var_61571700e7a671a7;
            }

            x += 230;

            if(x > 1600) {
              y += numlines * 22;
              x = 50;
              numlines = 0;
            }
          }
        }
      }
    }

    if(var_1a766a86e4eec725 == 2) {
      function_722739a18d1e5f1a(50, 54, "<dev string:x1445>" + function_8ffeea94656ed772() + "<dev string:x14a1>" + level.var_71a38c386291491e.maxagents, (0, 0, 1), 2.5);
      function_722739a18d1e5f1a(450, 50, "<dev string:x1463>" + function_62448bd2c6f12ae9("<dev string:x3c4>"), (0, 0, 1), 1.5);
      function_722739a18d1e5f1a(750, 50, "<dev string:x146d>" + function_62448bd2c6f12ae9("<dev string:x1078>"), (0, 0, 1), 1.5);
      function_722739a18d1e5f1a(1050, 50, "<dev string:x1479>" + level.var_71a38c386291491e.var_98c621455dab1223, (0, 0, 1), 1.5);

      if(poi::poi_issystemactive()) {
        function_722739a18d1e5f1a(1300, 50, "<dev string:x14a5>" + abs(level.area_names.size - level.var_8851f2c94661cea1.size), (0, 0, 1), 1.5);
        x = 50;
        y = 90;
        numlines = 0;
        var_7fe64663133e8186 = utility::callsharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", level.players[0].origin);

        foreach(subarea in level.subareas) {
          if(arraycontains(level.var_8851f2c94661cea1, subarea.areaname)) {
            continue;
          }

          if(var_d70ace34f3624627 != "<dev string:x1414>" && !issubstr(subarea.var_fc6b0ef2b452122e, var_d70ace34f3624627)) {
            continue;
          }

          var_61571700e7a671a7 = function_4be0cc49a6734ae4(subarea, x, y, var_7fe64663133e8186 == subarea);

          if(var_61571700e7a671a7 > numlines) {
            numlines = var_61571700e7a671a7;
          }

          x += 230;

          if(x > 1600) {
            y += numlines * 22;
            x = 50;
            numlines = 0;
          }
        }
      }
    }

    if(var_1a766a86e4eec725 == 5) {
      if(!level.supportsai) {
        printtoscreen2d(750, 100, "<dev string:x14ad>", (0, 0, 1), 2.5);
      } else if(isDefined(level.startracker)) {
        if(poi::poi_issystemactive()) {
          startx = 450;
          starty = 100;
          x = startx;
          y = starty;

          foreach(poiname, poi in level.poi) {
            if(poi["<dev string:x148f>"] != 0) {
              continue;
            }

            if(!isDefined(level.startracker[poiname])) {
              continue;
            }

            if(var_d70ace34f3624627 != "<dev string:x1414>" && !issubstr(poiname, var_d70ace34f3624627)) {
              continue;
            }

            pos = y;
            printtoscreen2d(x, pos, poiname, (0, 0, 1), 2);
            pos += 12;
            printtoscreen2d(x, pos, "<dev string:xfda>", (0, 0, 1), 1);
            pos += 20;
            color = (0, 1, 0);

            switch (level.startracker[poiname].starlevel) {
              case 1:
                color = (1, 1, 0);
                break;
              case 2:
                color = (1, 0.75, 0);
                break;
              case 3:
                color = (1, 0.35, 0);
                break;
              case 4:
                color = (1, 0, 0);
                break;
            }

            printtoscreen2d(x, pos, "<dev string:x14d5>" + level.startracker[poiname].starlevel, color, 1.5);
            pos += 12;
            printtoscreen2d(x, pos, "<dev string:xfda>", (0, 0, 1), 1);
            pos += 16;
            points = level.startracker[poiname].var_a1611c67c26aa022 ?? "<dev string:x14e2>";
            printtoscreen2d(x, pos, "<dev string:x14e4>" + level.startracker[poiname].var_a1611c67c26aa022, (0, 0, 1), 1);
            pos += 20;
            x += 250;

            if(x > 1750) {
              x = startx;
              starty += 325;
              y = starty;
            }
          }
        } else {
          printtoscreen2d(400, 50, "<dev string:x14d5>" + level.startracker.starlevel, (1, 1, 1), 1);
          printtoscreen2d(400, 70, "<dev string:x14f3>" + level.startracker.var_fd3e8442de884d11, (1, 1, 1), 1);
        }
      } else {
        printtoscreen2d(750, 100, "<dev string:x14fe>", (0, 0, 1), 2.5);
      }
    }

    if(var_1a766a86e4eec725 == 6) {
      foreach(agent in level.agentarray) {
        if(isDefined(agent.category) && isagent(agent) && isalive(agent)) {
          print3d(agent.origin + (0, 0, 64), agent.category, (1, 1, 1), 1, 1, 1);
        }
      }
    }

    if(var_1a766a86e4eec725 == 7) {
      foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
        function_680cec4a6c8b4751(fortress, "<dev string:x1515>", fortress.poiname, fortress.subarea.var_fc6b0ef2b452122e);
      }
    }

    if(getdvarint(@ "hash_959247ebc7eac6b5", 0) == 1) {
      println("<dev string:x151e>");
      println("<dev string:x1544>");
      println("<dev string:x151e>");

      if(!poi::poi_issystemactive()) {
        println("<dev string:x1562>" + function_7c7f41d3fd5028a5("<dev string:x38b>") + "<dev string:x14a1>" + level.var_71a38c386291491e.maxagents);
        println("<dev string:x1570>" + function_7c7f41d3fd5028a5("<dev string:x1011>"));
      }

      println("<dev string:x151e>");
      println("<dev string:x157e>");
      println("<dev string:x151e>");
      setdevdvar(@ "hash_959247ebc7eac6b5", 0);
    }

    if(var_1a766a86e4eec725 == 4) {
      playercolor = (0, 1, 0);
      othercolor = (0, 0, 1);
      var_7fe64663133e8186 = utility::callsharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", level.players[0].origin);

      if(poi::poi_issystemactive()) {
        x = 250;
        pos = 100;

        foreach(subarea in level.subareas) {
          var_fc6b0ef2b452122e = subarea.var_fc6b0ef2b452122e;
          areaname = subarea.areaname;

          if(arraycontains(level.var_8851f2c94661cea1, areaname)) {
            continue;
          }

          if(var_d70ace34f3624627 != "<dev string:x1414>" && !issubstr(subarea.var_fc6b0ef2b452122e, var_d70ace34f3624627)) {
            continue;
          }

          color = othercolor;

          if(subarea == var_7fe64663133e8186) {
            color = playercolor;
          }

          function_722739a18d1e5f1a(x, pos, subarea.areaname + "<dev string:x3e2>" + subarea.var_fc6b0ef2b452122e, (1, 1, 1), 1.5);
          temppos = pos + 5;
          printtoscreen2d(x, temppos, "<dev string:x159a>", color, 1.3);
          pos += 24;

          if(subarea.tuning.var_22c3e564e5b0795d && subarea.tuning.var_22c3e564e5b0795d == 0) {
            statustext = "<dev string:x15bb>";
          } else if(!isDefined(level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e].var_f20b3aa2ef5b6d6c)) {
            statustext = "<dev string:x15da>";
          } else {
            statustext = level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e].var_f20b3aa2ef5b6d6c;
          }

          printtoscreen2d(x, pos, "<dev string:x15f2>" + statustext, color, 1.4);
          pos += 17;

          if(!isDefined(level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e].var_5d8751db294ae491)) {
            level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e].var_5d8751db294ae491 = 0;
          }

          printtoscreen2d(x, pos, "<dev string:x15fb>" + level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e].var_5d8751db294ae491, color, 1.4);
          pos += 17;

          if(!isDefined(level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e].var_f69986e46c50ba53)) {
            level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e].var_f69986e46c50ba53 = 0;
          }

          printtoscreen2d(x, pos, "<dev string:x1611>" + level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e].var_f69986e46c50ba53, color, 1.4);
          pos += 17;
          extratext = "<dev string:x682>";

          if(subarea.isshutdown) {
            var_d57f6caea938a49 = level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e];

            if(subarea.var_8c14effb189f3c38 && var_d57f6caea938a49.shutdowntime) {
              var_c6f6596ab9159007 = (var_d57f6caea938a49.shutdowntime + level.var_f15ee21b463afe2b - gettime()) / 1000;
              extratext = "<dev string:x161f>" + var_c6f6596ab9159007;
            } else {
              extratext = "<dev string:x162c>";
            }
          }

          printtoscreen2d(x, pos, "<dev string:x163b>" + level.var_71a38c386291491e.areas[areaname][var_fc6b0ef2b452122e].var_95dc014d252d1fe8 + extratext, color, 1.4);
          pos += 40;

          if(pos > 1000) {
            x += 450;
            pos = 100;
          }
        }
      } else {
        pos = 50;
        printtoscreen2d(700, pos, "<dev string:x164f>", (1, 1, 1), 1);
        pos += 20;
        printtoscreen2d(700, pos, "<dev string:x165d>", (1, 1, 1), 1);
        pos += 20;
        printtoscreen2d(700, pos, level.var_f20b3aa2ef5b6d6c, (1, 1, 1), 1);
        pos += 40;
        printtoscreen2d(700, pos, "<dev string:x166c>", (1, 1, 1), 1);
        pos += 20;
        printtoscreen2d(700, pos, "<dev string:x1680>", (1, 1, 1), 1);
        pos += 20;
        reinforcementstring = "<dev string:x682>";

        if(level.var_71a38c386291491e.reinforcementqueue.size == 0) {
          reinforcementstring = "<dev string:x1695>";
        } else {
          foreach(numagents in level.var_71a38c386291491e.reinforcementqueue) {
            reinforcementstring = reinforcementstring + "<dev string:x16a1>" + numagents;
          }
        }

        printtoscreen2d(700, pos, reinforcementstring, (1, 1, 1), 1);
      }
    }

    if(var_1a766a86e4eec725 == 8) {
      if(!level.supportsai) {
        function_722739a18d1e5f1a(1000, 100, "<dev string:x1435>", (0, 0, 1), 2.5);
      } else {
        var_5cd0a78645728631 = utility::callsharedfunc(#"poi", #"area_findoriginisin", level.players[0].origin);
        topxpos = 50;
        function_722739a18d1e5f1a(topxpos, 54, "<dev string:x1445>" + function_8ffeea94656ed772(), (0, 0, 1), 2.5);
        topxpos += 250;
        function_722739a18d1e5f1a(topxpos, 50, "<dev string:x144d>" + function_4924ec5c785bcae7() + "<dev string:x1457>" + level.var_71a38c386291491e.maxagents, (0, 0, 1), 1.5);
        topxpos += 250;
        function_722739a18d1e5f1a(topxpos, 50, "<dev string:x1459>" + getdormantaicount(), (0, 0, 1), 1.5);
        topxpos += 200;
        function_722739a18d1e5f1a(topxpos, 50, "<dev string:x1463>" + function_62448bd2c6f12ae9("<dev string:x3c4>"), (0, 0, 1), 1.5);
        topxpos += 200;
        function_722739a18d1e5f1a(topxpos, 50, "<dev string:x146d>" + function_62448bd2c6f12ae9("<dev string:x1078>"), (0, 0, 1), 1.5);
        topxpos += 200;
        function_722739a18d1e5f1a(topxpos, 50, "<dev string:x1479>" + level.var_71a38c386291491e.var_98c621455dab1223, (0, 0, 1), 1.5);

        if(poi::poi_issystemactive()) {
          function_722739a18d1e5f1a(topxpos + 300, 50, "<dev string:x14a5>" + abs(level.area_names.size - level.var_8851f2c94661cea1.size), (0, 0, 1), 1.5);
          numlines = 0;
          x = 50;
          y = 90;

          foreach(areaname, area in level.areas) {
            if(arraycontains(level.var_8851f2c94661cea1, areaname)) {
              continue;
            }

            var_61571700e7a671a7 = function_89e0a04fa9553aa(area, x, y, var_5cd0a78645728631 == areaname);

            if(var_61571700e7a671a7 > numlines) {
              numlines = var_61571700e7a671a7;
            }

            x += 230;

            if(x > 1600) {
              y += numlines * 22;
              x = 50;
              numlines = 0;
            }
          }
        }
      }
    }

    waitframe();
  }
}

function function_89e0a04fa9553aa(area, x, y, var_38708587378827a1) {
  pos = y;
  numlines = 0;
  colorheading = (0, 0, 1);
  colorbody = (0, 0, 1);

  if(var_38708587378827a1) {
    colorheading = (1, 1, 0);
    colorbody = (1, 1, 0);
  }

  spawnedagents = 0;
  var_fb35dfd2dade2673 = 0;
  areaname = area["<dev string:x16a3>"];

  foreach(subarea in area["<dev string:x1498>"]) {
    if(!isDefined(area["<dev string:x16a3>"])) {
      areaname = subarea.areaname;
    }

    var_7cd56733e84cd460 = areaname + "<dev string:x3e2>" + subarea.var_fc6b0ef2b452122e;
    spawnedagents += aibudget_spawnedagents(function_a664b3eb3bcb4e15(var_7cd56733e84cd460, "<dev string:x38b>"));
    var_fb35dfd2dade2673 += function_e46c3145a894aba3(var_7cd56733e84cd460, "<dev string:x38b>");
  }

  pos += 10;
  function_722739a18d1e5f1a(x, pos, "<dev string:x16a8>", colorbody, 1);
  pos += 12;
  function_722739a18d1e5f1a(x, pos, areaname, colorbody, 1);
  pos += 12;
  function_722739a18d1e5f1a(x, pos, "<dev string:x16a8>", colorbody, 1);
  pos += 16;
  firststring = "<dev string:x16c3>";
  secondstring = spawnedagents;
  thirdstring = "<dev string:x1457>" + var_fb35dfd2dade2673;
  function_722739a18d1e5f1a(x, pos, firststring, (0, 0, 1), 1);
  tempx = x + 150;
  function_722739a18d1e5f1a(tempx, pos, secondstring, (0, 1, 0), 1);
  tempx += string(secondstring).size * 10;
  function_722739a18d1e5f1a(tempx, pos, thirdstring, (0, 0, 1), 1);
  numlines += 4;
  return numlines;
}

function function_e92cca1e1f7f8faf(poi, x, y) {
  numlines = 0;
  pos = y;
  colorheading = (0, 0, 1);
  colorbody = (0, 0, 1);
  pos += 10;
  function_722739a18d1e5f1a(x, pos, "<dev string:x16a8>", colorbody, 1);
  pos += 12;
  function_722739a18d1e5f1a(x, pos, poi["<dev string:x16a3>"], colorbody, 1);
  pos += 12;
  function_722739a18d1e5f1a(x, pos, "<dev string:x16a8>", colorbody, 1);
  pos += 16;
  numlines += 4;

  if(!isDefined(poi["<dev string:x1498>"]) || poi["<dev string:x1498>"].size <= 0) {
    return numlines;
  }

  keylist = [];
  keyentries = [];

  foreach(subarea in poi["<dev string:x1498>"]) {
    var_7cd56733e84cd460 = subarea.areaname + "<dev string:x3e2>" + subarea.var_fc6b0ef2b452122e;

    foreach(key in function_925ab1c5682ff554(var_7cd56733e84cd460)) {
      if(!arraycontains(keylist, key)) {
        keylist[keylist.size] = key;
        keyentries[key + "<dev string:x16cc>"] = 0;
        keyentries[key + "<dev string:x16d5>"] = 0;
      }

      keyentries[key + "<dev string:x16cc>"] = keyentries[key + "<dev string:x16cc>"] + aibudget_spawnedagents(function_a664b3eb3bcb4e15(var_7cd56733e84cd460, key));
      keyentries[key + "<dev string:x16d5>"] = keyentries[key + "<dev string:x16d5>"] + function_e46c3145a894aba3(var_7cd56733e84cd460, key);
    }
  }

  foreach(key in keylist) {
    firststring = key + "<dev string:x16dc>";
    secondstring = keyentries[key + "<dev string:x16cc>"];
    thirdstring = "<dev string:x1457>" + keyentries[key + "<dev string:x16d5>"];
    function_722739a18d1e5f1a(x, pos, firststring, (0, 0, 1), 1);
    tempx = x + 150;
    function_722739a18d1e5f1a(tempx, pos, secondstring, (0, 1, 0), 1);
    tempx += string(secondstring).size * 10;
    function_722739a18d1e5f1a(tempx, pos, thirdstring, (0, 0, 1), 1);
    pos += 20;
    numlines += 1;
  }

  return numlines;
}

function function_4be0cc49a6734ae4(subarea, x, y, var_6f887e7fb316b03f) {
  numlines = 0;
  pos = y;
  colorheading = (0, 0, 1);
  colorbody = (0, 0, 1);

  if(var_6f887e7fb316b03f) {
    colorheading = (1, 1, 0);
    colorbody = (1, 1, 0);
  }

  pos += 10;
  function_722739a18d1e5f1a(x, pos, "<dev string:x16a8>", colorbody, 1);
  pos += 12;
  function_722739a18d1e5f1a(x, pos, subarea.areaname, colorbody, 1);
  pos += 14;
  color = colorbody;
  extratext = "<dev string:x682>";

  if(subarea.isshutdown) {
    color = (1, 0, 0);
    extratext = "<dev string:x16df>";
  }

  function_722739a18d1e5f1a(x, pos, subarea.var_fc6b0ef2b452122e + extratext, colorbody, 1);
  pos += 12;
  function_722739a18d1e5f1a(x, pos, "<dev string:x16a8>", colorbody, 1);
  pos += 16;
  numlines += 4;
  var_7cd56733e84cd460 = subarea.areaname + "<dev string:x3e2>" + subarea.var_fc6b0ef2b452122e;

  foreach(key in function_925ab1c5682ff554(var_7cd56733e84cd460)) {
    if(key != "<dev string:x38b>") {
      firststring = key + "<dev string:x16dc>";
      secondstring = aibudget_spawnedagents(function_a664b3eb3bcb4e15(var_7cd56733e84cd460, key));
      thirdstring = "<dev string:x1457>" + function_e46c3145a894aba3(var_7cd56733e84cd460, key);
      function_722739a18d1e5f1a(x, pos, firststring, colorbody, 1);
      tempx = x + 150;
      function_722739a18d1e5f1a(tempx, pos, secondstring, (0, 1, 0), 1);
      tempx += string(secondstring).size * 10;
      function_722739a18d1e5f1a(tempx, pos, thirdstring, (0, 0, 1), 1);
      pos += 20;
      numlines++;
    }
  }

  function_722739a18d1e5f1a(x, pos, "<dev string:x1445>" + function_e46c3145a894aba3(var_7cd56733e84cd460, "<dev string:x38b>"), colorbody, 1);
  pos += 12;
  function_722739a18d1e5f1a(x, pos, "<dev string:x16a8>", colorbody, 1);
  numlines += 2;
  return numlines;
}

function function_6a86ea4a8dde4159() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_65814f5c10de603d", 0) == 1) {
      foreach(area in level.var_b831dca69efa7e34) {
        thread debug::drawsphere(area.origin, 128, 1, (1, 0, 1));

        if(!isDefined(area.agents)) {
          continue;
        }

        foreach(agent in area.agents) {
          thread debug_utility::drawline(agent.origin, area.origin, 1, (1, 1, 1));
        }
      }
    }

    wait 1;
  }
}

function function_93c8600eb211249a() {
  level endon(#"game_ended");

  while(true) {
    var_a1816436373de6a6 = getdvarint(@ "hash_1d8682eb59219492", 0);
    var_d70ace34f3624627 = getDvar(@ "hash_9c1d2ea2dcaa3296", "<dev string:x1414>");

    if(var_a1816436373de6a6 == 1) {
      if(utility::callsharedfunc(#"poi", #"poi_issystemactive")) {
        foreach(poi in level.poi) {
          poiname = poi["<dev string:x16a3>"];
          poiorigin = utility::callsharedfunc(#"poi", #"hash_fc858bd1017130aa", poiname);

          if(!isDefined(poiorigin)) {
            continue;
          }

          color = (0, 1, 0);
          thread debug::drawsphere(poiorigin, 512, 1, color);
          print3d(poiorigin + (0, 0, 552), poiname, (1, 1, 1), 1, 10, 20);
        }

        foreach(poiname in level.var_e38f0af66eb58ff2) {
          poiorigin = utility::callsharedfunc(#"poi", #"hash_fc858bd1017130aa", poiname);

          if(!isDefined(poiorigin)) {
            continue;
          }

          color = (1, 0, 0);
          thread debug::drawsphere(poiorigin, 512, 1, color);
          print3d(poiorigin + (0, 0, 552), poiname, (1, 1, 1), 1, 10, 20);
        }
      }
    }

    if(var_a1816436373de6a6 == 2) {
      if(utility::callsharedfunc(#"poi", #"poi_issystemactive")) {
        foreach(subarea in level.subareas) {
          origin = utility::callsharedfunc(#"poi", #"hash_a7fdd38a7b68c4cd", subarea);

          if(!isDefined(origin)) {
            continue;
          }

          color = (1, 0, 0);
          var_1721393e668f0d19 = 0;

          if(utility::callsharedfunc(#"poi", #"hash_9b17147de3c397e2", subarea.areaname)) {
            color = (0, 1, 0);
          }

          if(isDefined(subarea.poiname)) {
            var_1721393e668f0d19 = 1;

            if(!utility::callsharedfunc(#"poi", #"poi_ispoiactive", subarea.poiname)) {
              color = (1, 0, 0);
            }
          }

          thread debug::drawsphere(origin, 768, 1, color);
          var_6c72f15282cfc5d5 = var_1721393e668f0d19 ? (1, 1, 0) : (0, 0, 1);
          thread debug::drawsphere(origin, 256, 1, var_6c72f15282cfc5d5);
          print3d(origin + (0, 0, 550), subarea.areaname + "<dev string:x16dc>" + subarea.var_fc6b0ef2b452122e, (1, 1, 1), 1, 2, 20);
        }
      }
    }

    if(var_a1816436373de6a6 == 3) {
      if(poi::poi_issystemactive()) {
        foreach(areaname, area in level.areas) {
          foreach(subarea in area["<dev string:x1498>"]) {
            if(var_d70ace34f3624627 != "<dev string:x1414>" && !issubstr(subarea.var_fc6b0ef2b452122e, var_d70ace34f3624627)) {
              continue;
            }

            foreach(spawnpackage in subarea.var_1926ea72d65cde1d) {
              function_680cec4a6c8b4751(spawnpackage, "<dev string:x1515>", poiname, subarea.var_fc6b0ef2b452122e);
            }

            foreach(spawnpackage in subarea.spawnpackage_optional) {
              function_680cec4a6c8b4751(spawnpackage, "<dev string:x16eb>", poiname, subarea.var_fc6b0ef2b452122e);
            }

            if(!isDefined(subarea.var_8ede83a5380440fe) && isDefined(subarea.var_173533fa4f4e7c30)) {
              subarea.var_8ede83a5380440fe = [];

              foreach(patrolnode in subarea.var_173533fa4f4e7c30) {
                subarea.var_8ede83a5380440fe[subarea.var_8ede83a5380440fe.size] = function_ad7994ce0f8a6d54(patrolnode);
              }
            }

            if(isDefined(subarea.var_8ede83a5380440fe)) {
              foreach(pathstruct in subarea.var_8ede83a5380440fe) {
                for(i = 0; i < pathstruct.path.size; i++) {
                  node01 = pathstruct.path[i];
                  node02 = pathstruct.path[i + 1];
                  sphere(node01.origin, 32, (1, 0, 1));

                  if(isDefined(node02)) {
                    line(node01.origin, node02.origin, (1, 0, 1));
                    continue;
                  }

                  if(!pathstruct.var_2818465d31df4fa3) {
                    line(node01.origin, pathstruct.path[0].origin, (1, 1, 0));
                  }
                }
              }
            }

            if(isDefined(subarea.var_4dd2465177822d5c)) {
              foreach(roofnode in subarea.var_4dd2465177822d5c) {
                sphere(roofnode.origin, 32, (1, 1, 1));
              }
            }
          }
        }
      }
    }

    if(var_a1816436373de6a6 == 4) {
      if(poi::poi_issystemactive()) {
        foreach(areaname, area in level.areas) {
          origin = utility::callsharedfunc(#"poi", #"hash_483ff42943707fbd", areaname);

          if(!isDefined(origin)) {
            continue;
          }

          thread debug::drawsphere(origin, 512, 1, (0, 1, 0));
          print3d(origin + (0, 0, 550), areaname, (1, 1, 1), 1, 2, 20);
        }
      }
    }

    waitframe();
  }
}

function function_680cec4a6c8b4751(spawnpackage, type, poiname, var_fc6b0ef2b452122e) {
  color = undefined;

  if(type == "<dev string:x1515>") {
    color = (0, 1, 0);
  } else if(type == "<dev string:x16eb>") {
    color = (0, 0, 1);
  } else {
    color = (1, 0, 0);
  }

  sphere(spawnpackage.origin, 64, color);

  if(isDefined(spawnpackage.var_218723d50113dfa3)) {
    sphere(spawnpackage.origin, 128, (1, 1, 1));
  }

  print3d(spawnpackage.origin + (0, 0, 104), type, (1, 1, 1), 1, 2, 20);

  if(isDefined(var_fc6b0ef2b452122e)) {
    print3d(spawnpackage.origin + (0, 0, 84), var_fc6b0ef2b452122e, (1, 1, 1), 1, 1.25, 20);
  }

  if(isDefined(poiname)) {
    print3d(spawnpackage.origin + (0, 0, 64), poiname, (1, 1, 1), 1, 1.25, 20);
  }

  if(isDefined(spawnpackage.guardnodes)) {
    foreach(spawnloc in spawnpackage.guardnodes) {
      sphere(spawnloc.origin, 32, (1, 1, 0));
      line(spawnpackage.origin, spawnloc.origin, (1, 1, 0));
    }
  }

  if(isDefined(spawnpackage.pathstructs)) {
    foreach(pathstruct in spawnpackage.pathstructs) {
      line(spawnpackage.origin, pathstruct.path[0].origin, (1, 1, 0));

      for(i = 0; i < pathstruct.path.size; i++) {
        node01 = pathstruct.path[i];
        node02 = pathstruct.path[i + 1];
        sphere(node01.origin, 32, (1, 0, 1));

        if(isDefined(node02)) {
          line(node01.origin, node02.origin, (1, 0, 1));
          continue;
        }

        if(!pathstruct.var_2818465d31df4fa3) {
          line(node01.origin, pathstruct.path[0].origin, (1, 1, 0));
        }
      }
    }
  }
}

function function_d458418a8ca584f0() {
  while(true) {
    x = getdvarfloat(@ "scr_test_x", -20051);
    y = getdvarfloat(@ "scr_test_y", 42445.5);
    z = getdvarfloat(@ "scr_test_z", -157.5);
    origin = (x, y, z);
    thread debug::drawsphere(origin, 512, 1, (0, 1, 0));
    wait 1;
  }
}

function function_e80323ddb1596e93() {
  startorigin = (-18414, 20137, -237);
  xinterval = 128;
  yinterval = 128;

  for(i = 0; i < 20; i++) {
    origin = startorigin + (0, yinterval * (i + 1), 0);

    for(j = 0; j < 20; j++) {
      safeorigin = ai_behavior::function_b49820d3792f8b12(origin + (0, 0, 200));
      safeorigin = utility::drop_to_ground(safeorigin);
      spawn({
        #subcategory: "<dev string:xfc6>", #category: "<dev string:x1078>", #priority: "<dev string:xfb5>", #groundspawnorigin: safeorigin, #agenttype: "<dev string:x16f4>"});
      origin += (xinterval, 0, 0);
    }
  }
}

function function_ff61b7c159373eb0() {
  while(true) {
    foreach(agent in level.specialforces) {
      if(isalive(agent)) {
        thread debug::drawsphere(agent.origin, 32, 1, (0, 1, 0));
      }
    }

    wait 1;
  }
}

function function_a74e4884a578074b() {
  while(true) {
    foreach(agent in level.agentarray) {
      if(isalive(agent)) {
        print3d(agent.origin + (0, 0, 64), agent.agent_type, (1, 1, 1), 1, 1.25, 1);
      }
    }

    waitframe();
  }
}

function function_bc2c85c0577b1799() {
  level endon(#"game_ended");

  while(true) {
    foreach(poiname, poi in level.poi) {
      if(getdvarint(hashcat(@ "hash_831b14ba4dbdd316", poiname, "<dev string:x12e5>"), 0) == 1) {
        foreach(subarea in poi["<dev string:x1498>"]) {
          if(subarea.var_fc6b0ef2b452122e != "<dev string:x1705>") {
            foreach(spawnpackage in subarea.var_1926ea72d65cde1d) {
              function_680cec4a6c8b4751(spawnpackage, "<dev string:x1515>", poiname, subarea.var_fc6b0ef2b452122e);
            }

            foreach(spawnpackage in subarea.spawnpackage_optional) {
              function_680cec4a6c8b4751(spawnpackage, "<dev string:x16eb>", poiname, subarea.var_fc6b0ef2b452122e);
            }

            continue;
          }

          foreach(spawnpackage in subarea.var_1926ea72d65cde1d) {
            function_680cec4a6c8b4751(spawnpackage, "<dev string:x1515>", poiname, subarea.var_fc6b0ef2b452122e);
          }

          foreach(spawnpackage in subarea.spawnpackage_optional) {
            function_680cec4a6c8b4751(spawnpackage, "<dev string:x16eb>", poiname, subarea.var_fc6b0ef2b452122e);
          }
        }
      }
    }

    waitframe();
  }
}

function function_728fc472eb3fc4af() {
  level endon(#"game_ended");

  while(true) {
    foreach(poiname, poi in level.poi) {
      if(getdvarint(hashcat(@ "hash_831b14ba4dbdd316", poiname, "<dev string:x13fb>"), 0) == 1) {
        foreach(agent in function_a664b3eb3bcb4e15(poiname, "<dev string:x38b>")) {
          if(isalive(agent)) {
            str = "<dev string:x170c>" + agent.agent_type;

            if(agent.var_7fdb4b2f6d5b70fc == "<dev string:x1719>") {
              str += "<dev string:x171f>";
            }

            print3d(agent.origin + (0, 0, 100), str, (1, 0, 1), 1, 0.4);
          }
        }
      }
    }

    waitframe();
  }
}

function function_9ce087cb087ed8fc() {
  while(true) {
    sphere(level.players[0].origin, 512, (1, 0, 0));
    sphere(level.players[0].origin, 1024, (0, 1, 0));
    sphere(level.players[0].origin, 2048, (0, 0, 1));
    waitframe();
  }
}

function function_ece27a57464ce1de(ent, time, radius, color) {
  if(!isDefined(ent) && !isDefined(time)) {
    return;
  }

  drawframes = int(time / level.framedurationseconds);

  if(!isDefined(radius)) {
    radius = 256;
  }

  if(!isDefined(color)) {
    color = (0, 0, 1);
  }

  for(frame = 0; frame < drawframes; frame++) {
    if(!ent) {
      return;
    }

    sphere(ent.origin, radius, color);
    waitframe();
  }
}

function function_c485ec4757aa42c9() {
  level endon(#"game_ended");
  setdevdvarifuninitialized(@ "hash_f9e17cb98b253864", 0);
  var_9af8f7d39b96adac = 1;

  while(true) {
    if(debug::function_79d2f03ff8ef58af() && var_9af8f7d39b96adac) {
      var_9af8f7d39b96adac = 0;
      setDvar(@ "hash_f51f34be092e6691", 1);
      setDvar(@ "debug_stealth", 1);
      setDvar(@ "ai_showpaths", 1);
      setDvar(@ "bg_entinfo", 1);
    }

    if(!debug::function_79d2f03ff8ef58af() && !var_9af8f7d39b96adac) {
      var_9af8f7d39b96adac = 1;
      setDvar(@ "hash_f51f34be092e6691", 0);
      setDvar(@ "debug_stealth", 0);
      setDvar(@ "ai_showpaths", 0);
      setDvar(@ "bg_entinfo", 0);
    }

    waitframe();
  }
}

function function_84f4b660279c3105() {
  self endon(#"death");

  while(true) {
    if(debug::function_79d2f03ff8ef58af()) {
      count = debug::function_1d6eb9f521f230bc();
      print3d(self.origin - (0, 0, count * 20), "<dev string:x1727>", (1, 1, 0), 1, 1.25);
    }

    waitframe();
  }
}

function function_d946bafa3eff9504(player, event, radius) {
  if(isDefined(radius)) {
    stealtheventbroadcastsimple(event, player, player.origin, radius);
    return;
  }

  stealtheventbroadcastsimple(event, player, player.origin);
}

function function_8c3452f3e7664c12(bossname) {
  point = getclosestpointonnavmesh(level.players[0].origin + anglesToForward(level.players[0].angles) * 128);
  nearestnode = level.players[0] getnearestnode();
  agenttype = function_f7aef6871cda828(bossname);
  boss = spawn({
    #skipstealth: 0, #var_80bd04f03b9def8b: "<dev string:x38b>", #priority: "<dev string:x746>", #spawnangles: level.players[0].angles, #groundspawnorigin: point, #agenttype: agenttype
  });
}

function function_722739a18d1e5f1a(x, y, string, color, scale) {
  printtoscreen2d(x + 1, y + 1, string, color, scale);
  printtoscreen2d(x, y, string, (1, 1, 1), scale);
}

function function_3f7338ed91a78eb0() {
  self endon(#"death");

  while(true) {
    agenttype = getDvar(@ "hash_3744daed0d2892f5", "<dev string:x16a1>");

    if(agenttype == "<dev string:x16a1>") {
      waitframe();
      continue;
    }

    agenttier = getdvarint(@ "hash_4c0a45ec5f980151", 1);
    agentnationality = getDvar(@ "hash_32554d2ce70b8e21", "<dev string:x173c>");

    if(agenttier == 4 && agenttype != "<dev string:x173f>") {
      agenttier = 3;
      var_8c60a6b000ec1e2 = 1;
    }

    aitype = function_b86341658788836c(undefined, undefined, undefined, undefined, agenttype, agenttier, agentnationality);
    spawnorigin = getclosestpointonnavmesh(level.players[0].origin + anglesToForward(level.players[0].angles) * 512);
    agent = spawn({
      #category: "<dev string:x1078>", #priority: "<dev string:x746>", #spawnangles: (0, 0, 0), #groundspawnorigin: spawnorigin, #agenttype: aitype
    });

    if(!issubstr(agent.agent_type, "<dev string:x3e2>" + agenttype + "<dev string:x3e2>")) {
      print3d(agent.origin + (0, 0, 80), "<dev string:x1744>" + aitype, (0, 1, 0), 1, 0.6, 30, 1);
    } else {
      print3d(agent.origin + (0, 0, 80), "<dev string:x1756>" + aitype, (1, 1, 1), 1, 0.6, 30, 1);
    }

    if(agenttype == "<dev string:x175e>") {
      spawnorigin = getclosestpointonnavmesh(spawnorigin + anglestoright(level.players[0].angles) * 150);
      aitype = function_b86341658788836c(undefined, undefined, undefined, undefined, "<dev string:x743>", agenttier, agentnationality);
      handler = spawn({
        #category: "<dev string:x1078>", #priority: "<dev string:x746>", #spawnangles: (0, 0, 0), #groundspawnorigin: spawnorigin, #agenttype: aitype
      });
      agent setdoghandler(handler);
    }

    setDvar(@ "hash_3744daed0d2892f5", "<dev string:x16a1>");
    waitframe();

    if(var_8c60a6b000ec1e2) {
      utility::callsharedfunc(#"tier", #"hash_7f4318e5bd23051f", agent);
      var_8c60a6b000ec1e2 = 0;
    }
  }
}

function private function_f72d260c31341293() {
  level.var_1825bd49a40d1f41 = 0;
  level.var_dce7925c2a7a4c36 = 0;
  level.var_9d6bd3c7bba605de = 0;
  level.var_8fcdcd9fab19394c = 0;
  level.var_3e1364efbcd5175e = [];
  level.var_d7c13b5bac94a1eb = [];
  devgui::function_9082edeb5db93280("<dev string:x1762>");
  thread devgui::function_502a7d5e4d9dfa5b("<dev string:x1786>", "<dev string:x179a>", &function_486e946d923d7bef, 0);
  thread devgui::function_502a7d5e4d9dfa5b("<dev string:x17b2>", "<dev string:x17c7>", &function_457634aaa2e1c9dd, 0);
  thread devgui::function_502a7d5e4d9dfa5b("<dev string:x17e0>", "<dev string:x17f6>", &function_c50d482cbfbc1ea5, 0);
  thread devgui::function_502a7d5e4d9dfa5b("<dev string:x1815>", "<dev string:x182b>", &function_185a790134cc9046, 0);
  thread devgui::function_eaac4ba4b3caf621("<dev string:x1845>", @ "hash_cd2a202ccf770735");
  devgui::function_77df7fe7dd273e10();
}

function private function_185a790134cc9046(var_ddbd76b019b62928) {
  self notify(#"hash_61e2a98a5334a007");
  self endon(#"hash_61e2a98a5334a007");
  level.var_b72bced306285b1a = var_ddbd76b019b62928 ?? !level.var_b72bced306285b1a;

  foreach(agent in level.var_d7c13b5bac94a1eb) {
    agent ai_behavior::function_283c0c5c3be67d23(level.var_b72bced306285b1a, undefined, 1);
  }
}

function private function_d0f7f59c169f0717(var_ddbd76b019b62928) {
  self notify(#"hash_2716ccf5d0dc984e");
  self endon(#"hash_2716ccf5d0dc984e");
  level.var_8fcdcd9fab19394c = var_ddbd76b019b62928 ?? !level.var_8fcdcd9fab19394c;
}

function private function_16c584b61a9d3da(var_ddbd76b019b62928) {
  self notify(#"hash_d919feb6e6e5fe51");
  self endon(#"hash_d919feb6e6e5fe51");
  level.var_9d6bd3c7bba605de = var_ddbd76b019b62928 ?? !level.var_9d6bd3c7bba605de;

  if(level.var_9d6bd3c7bba605de) {
    function_37b9b3d7ee998fe2(0);
    function_d0f7f59c169f0717(0);
  }
}

function private function_37b9b3d7ee998fe2(var_ddbd76b019b62928) {
  self notify(#"hash_d5758b7aabb56d7e");
  self endon(#"hash_d5758b7aabb56d7e");
  level.var_3e1364efbcd5175e = [];
  level.var_dce7925c2a7a4c36 = var_ddbd76b019b62928 ?? !level.var_dce7925c2a7a4c36;

  if(level.var_dce7925c2a7a4c36) {
    function_16c584b61a9d3da(0);
    function_d0f7f59c169f0717(0);
  }
}

function private function_c50d482cbfbc1ea5(var_ddbd76b019b62928) {
  self notify(#"hash_c478820204aa2559");
  self endon(#"hash_c478820204aa2559");
  level.var_1825bd49a40d1f41 = var_ddbd76b019b62928 ?? !level.var_1825bd49a40d1f41;

  foreach(agent in level.var_d7c13b5bac94a1eb) {
    agent function_8dea53a2dfc74f94(level.var_1825bd49a40d1f41);
  }
}

function private debug_nuke(var_ddbd76b019b62928) {
  self notify(#"hash_f8f9f6f3beb13ae0");
  self endon(#"hash_f8f9f6f3beb13ae0");
  level endon(#"game_ended");

  while(!isDefined(level.player)) {
    waitframe();
  }

  while(true) {
    dvar = getDvar(@ "debug_nuke");

    if(dvar == "<dev string:x1860>") {
      ai = getaispeciesarray("<dev string:x1863>", "<dev string:x186c>");

      for(i = 0; i < ai.size; i++) {
        ai[i] function_713875e02db942b8();
      }

      if(isDefined(level.bosses)) {
        foreach(bossstruct in level.bosses) {
          foreach(boss in bossstruct.instances) {
            if(!boss.damageshield) {
              if(isalive(boss)) {
                boss kill((0, 0, -500), level.player, level.player);
              }
            }
          }
        }
      }

      setDvar(@ "debug_nuke", "<dev string:x1870>");
    } else if(dvar == "<dev string:x1874>") {
      ai = getaiarray("<dev string:x1863>");

      for(i = 0; i < ai.size; i++) {
        ai[i] function_713875e02db942b8();
      }

      setDvar(@ "debug_nuke", "<dev string:x1870>");
    } else if(dvar == "<dev string:x1877>") {
      ai = getaispeciesarray("<dev string:x1863>", "<dev string:x175e>");

      for(i = 0; i < ai.size; i++) {
        ai[i] function_713875e02db942b8();
      }

      setDvar(@ "debug_nuke", "<dev string:x1870>");
    } else if(dvar == "<dev string:x187c>") {
      vehicles = vehicle_getarray();

      foreach(vehicle in vehicles) {
        if(vehicle.script_team == "<dev string:x1885>" && !vehicle vehicle::is_god()) {
          vehicle kill();
        }
      }

      setDvar(@ "debug_nuke", "<dev string:x1870>");
    }

    waitframe();
  }
}

function private function_713875e02db942b8() {
  if(!self.damageshield) {
    if(self.unittype == "<dev string:x188a>") {
      self kill((0, 0, -500), level.player);
      return;
    }

    self kill((0, 0, -500), level.player, level.player);
  }
}

function private function_486e946d923d7bef() {
  self notify(#"hash_a34b38c8f8e74228");
  self endon(#"hash_a34b38c8f8e74228");
  player = level.players[0];
  level endon(#"game_ended");
  player endon(#"disconnect");
  spawn_loc = player trace::player_viewangles();
  groundspawnorigin = getgroundposition(getclosestpointonnavmesh(spawn_loc["<dev string:x188e>"]), 32);
  agenttype = "<dev string:x1897>";
  agent = spawn({
    #category: "<dev string:x1078>", #priority: "<dev string:x746>", #spawnangles: (0, 0, 0), #groundspawnorigin: groundspawnorigin, #agenttype: agenttype
  });
  agent.var_4f8a92ebabf37ee = 0;
  agent.dontevershoot = 1;
  agent.ignoreme = 1;
  agent.ignoreall = 1;
  agent.nocorpse = 1;
  agent.var_70fbc1727d54c322 = 1;
  agent.battlechatterallowed = 0;
  agent.skipdeathcount = 1;
  function_2a41d6540a5f0837(agent);
}

function private function_457634aaa2e1c9dd() {
  self notify(#"hash_abaf5b9e513ec1b6");
  self endon(#"hash_abaf5b9e513ec1b6");
  player = level.players[0];
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(isDefined(level.var_c46f58591dbaa761)) {
    level.var_c46f58591dbaa761 delete();
  }

  spawn_loc = player trace::player_viewangles();
  spawnorigin = getgroundposition(getclosestpointonnavmesh(spawn_loc["<dev string:x188e>"]), 32);
  trigger = spawn("<dev string:x18b2>", spawnorigin, 0, 512, 256);
  level.var_c46f58591dbaa761 = trigger;

  if(getdvarint(@ "hash_d9a853c7623e83d7")) {
    thread utility::draw_entity_bounds(trigger, 10000, undefined, 1, 0.1);
  }

  player notifyonplayercommand("<dev string:x18c1>", "<dev string:x18d4>");
  player notifyonplayercommand("<dev string:x18c1>", "<dev string:x18df>");

  while(true) {
    player waittill(#"hash_7ce31c9fb7267704");
    results = player trace::player_viewangles();

    if(results["<dev string:x188e>"]) {
      trigger dontinterpolate();
      trigger.origin = results["<dev string:x188e>"] + (0, 0, -128);
      var_84bc16043524e6c3 = function_46c97d1a7b2e662d(trigger);
      temp_array = [];
      var_69a2d68d431b9fa1 = [];

      if(var_84bc16043524e6c3.size) {
        foreach(id in var_84bc16043524e6c3) {
          struct = {
            #index: temp_array.size, #id: id, #origin: getinteractionorigin(id)
          };
          temp_array[temp_array.size] = struct;

          if(getdvarint(@ "hash_2f0ef3751eeb97d5")) {
            thread utility::draw_line_for_time(struct.origin, struct.origin + (0, 0, 128), 1, 1, 1, 1000, "<dev string:x18e9>");
          }

          if(level.var_8fcdcd9fab19394c) {
            if(!function_19bf8779c34eef6d(struct.id, "<dev string:xfc6>", "<dev string:x18f4>")) {}
          }
        }

        var_69a2d68d431b9fa1 = sortbydistance(temp_array, results["<dev string:x188e>"]);
      }

      if(level.var_8fcdcd9fab19394c) {
        if(!arraycontains(level.var_3e1364efbcd5175e, var_69a2d68d431b9fa1[0])) {
          level.var_3e1364efbcd5175e[level.var_3e1364efbcd5175e.size] = var_69a2d68d431b9fa1[0];

          if(function_19bf8779c34eef6d(struct.id, "<dev string:xfc6>", "<dev string:x18f4>")) {}

          if(!function_19bf8779c34eef6d(var_69a2d68d431b9fa1[0].id, "<dev string:xfc6>", "<dev string:x1902>")) {}
        }

        var_69a2d68d431b9fa1 = level.var_3e1364efbcd5175e;
      }

      foreach(agent in level.var_d7c13b5bac94a1eb) {
        if(temp_array.size) {
          agent.var_88af750d8cd349c1 = istrue(getdvarint(@ "hash_fb3ec8a412a2283d"));
          agent.var_2a83cd5a466893d4 = undefined;
          player thread function_a9b5faeb6270436a(agent, var_69a2d68d431b9fa1);
          continue;
        }

        agent ai_behavior::function_4a3c03bb49dd5d76(results["<dev string:x188e>"], 8, 1);
        agent waittill(#"goal");
      }
    }
  }
}

function private function_2a41d6540a5f0837(agent) {
  if(!isDefined(level.var_d7c13b5bac94a1eb)) {
    level.var_d7c13b5bac94a1eb = [];
  }

  level.var_d7c13b5bac94a1eb[level.var_d7c13b5bac94a1eb.size] = agent;
  agent thread function_6ed91e871e34a399(agent);
}

function private function_6ed91e871e34a399(agent) {
  level endon(#"game_ended");
  agent waittill(#"death");
  level.var_d7c13b5bac94a1eb = arrayremove(level.var_d7c13b5bac94a1eb, agent);
}

function function_b97e9b0f0008c7c5(agent, interaction) {
  agent endon(#"death");
  self endon(#"hash_7ce31c9fb7267704");
  agent ai_behavior::function_4a3c03bb49dd5d76(interaction.origin, 8, 1, "<dev string:x190f>");
  agent waittill(#"goal");
  agent function_895b16b8fcd857ba(interaction.id);
}

function function_e4dd09e3ffa3520d(agent, origin) {
  self endon(#"hash_7ce31c9fb7267704");
  ai_behavior::function_2bed913502e8e410(agent, origin);
}

function private function_a9b5faeb6270436a(agent, interactions) {
  self notify(#"hash_409d51843d188cec");
  self endon(#"hash_409d51843d188cec");
  self endon(#"disconnect");
  self endon(#"hash_7ce31c9fb7267704");
  agent endon(#"death");
  level endon(#"game_ended");
  agent function_c50d482cbfbc1ea5(0);

  if(!isarray(interactions)) {
    interactions = [interactions];
  }

  if(agent ai_behavior::function_f2b0e1b62f57ce9()) {
    agent waittill(#"hash_1b58ec57c4a565a8");
  }

  foreach(interaction in interactions) {
    bundle = function_a81da1a0011b447e(interaction.id);
    agent function_895b16b8fcd857ba(interaction.id);
    agent ai_behavior::function_4a3c03bb49dd5d76(interaction.origin, 8, 1);
    agent waittill(#"goal");
    agent waittill(#"hash_1b58ec57c4a565a8");
  }
}

# /