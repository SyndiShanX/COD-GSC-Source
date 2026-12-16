/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7da59fe9268858f3.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_699d3b456bfdd52f;
#using scripts\common\dev_menu;
#using scripts\common\utility;
#using scripts\mp\ai_mp_controller;

#namespace namespace_9e3a64b15429f7c9;

function init() {
  setdvarifuninitialized(@ "hash_5d83147342337f0b", 0);

  while(true) {
    if(getdvarint(@ "hash_5d83147342337f0b") > 0) {
      thread spawn_ai_mode();
    }

    waitframe();
  }
}

function spawn_ai_mode() {
  utility::registersharedfunc(#"poi", #"poi_issystemactive", &function_eedee6b4c371af29);
  setdvarifuninitialized(@ "hash_5d83147342337f0b", 0);
  dvar = @ "hash_5d83147342337f0b";
  var_e94ea66442aafa8b = @ "hash_f6ac786807a5e9cb";
  setDvar(@ "hash_bb1a296df27c0f74", 0);
  spawnaimode = spawnStruct();
  spawnaimode.nextusepress = 0;
  spawnaimode.gameon = 0;
  spawnaimode.gamestarted = 0;
  spawnaimode.var_7fbb41d0fd1eb9de = [];
  spawnaimode.var_e8ba4b436d5a04a1 = [];
  spawnaimode.selectedaitype = "<dev string:x24>";
  spawnaimode.mode = "<dev string:x2e>";
  spawnaimode.storedweapons = take_weapons_away();
  spawnaimode.goalradius = 64;
  level.debug.spawnaimode = spawnaimode;
  thread debug_cursor(1);
  dev_menu::init_menus();
  menu_default();

  while(getdvarint(dvar)) {
    input();
    waitframe();
  }

  give_weapons_back(spawnaimode.storedweapons);
  level.debug.spawnaimode = undefined;
  possible_menus = ["<dev string:x36>"];

  foreach(menuname in possible_menus) {
    dev_menu::disable_menu("<dev string:x43>");
    dev_menu::destroy_menu(menuname);
  }

  level notify(#"stop_debug_cursor");
}

function function_9f1b138b1311dc5c() {
  angles = (0, 0, 0);
  spawnaimode = level.debug.spawnaimode;
  numai = 2;
  airadius = 200;
  var_8f57f10cbd13264d = 128;
  var_1dc6b3b42983d850 = 4;
  enemydistance = 600;
  enemyradius = 300;
  var_c9e21bfa195e3f4f = 128;

  if(canpressuse()) {
    if(spawnaimode.mode != "default") {
      return;
    }

    level.player.ignoreme = 1;
    function_f2558192cd801ed4();
    spawnaimode.var_b68c29fc018b771f = level.debug.cursor_pos;
    tacpoints = function_62301cb6c3432997(level.debug.cursor_pos, airadius, var_8f57f10cbd13264d, numai);

    if(!isDefined(tacpoints) || tacpoints.size < numai) {
      iprintlnbold("Not enough tacpoints found");
      return;
    }

    for(i = 0; i < numai; i++) {
      point = tacpoints[randomint(tacpoints.size)];
      tacpoints = arrayremove(tacpoints, point);
      newai = function_62285a3fbf3ef134(point.groundpos, angles, function_79c823f7276acce1(1), "covernn_allies", level.player.team);

      if(isDefined(newai)) {
        spawnaimode.var_7fbb41d0fd1eb9de[spawnaimode.var_7fbb41d0fd1eb9de.size] = newai;
        spawnaimode.highlightent = newai;
      }

      waitframe();
    }

    player_forward = anglesToForward(level.player.angles);
    spawnaimode.enemy_origin = (level.debug.cursor_pos[0] + player_forward[0] * enemydistance, level.debug.cursor_pos[1] + player_forward[1] * enemydistance, level.debug.cursor_pos[2]);
    var_2af8e20639783a4e = function_62301cb6c3432997(spawnaimode.enemy_origin, enemyradius, var_c9e21bfa195e3f4f, var_1dc6b3b42983d850);

    for(i = 0; i < var_1dc6b3b42983d850; i++) {
      point = var_2af8e20639783a4e[randomint(var_2af8e20639783a4e.size)];
      var_2af8e20639783a4e = arrayremove(var_2af8e20639783a4e, point);
      newenemy = function_62285a3fbf3ef134(point.groundpos, angles, function_79c823f7276acce1(0), "covernn_enemies", "team_hundred_ninety_four");

      if(isDefined(newenemy)) {
        spawnaimode.var_e8ba4b436d5a04a1[spawnaimode.var_e8ba4b436d5a04a1.size] = newenemy;
        spawnaimode.highlightent = newenemy;
      }

      waitframe();
    }

    function_ae46b35c9dbb79cf();
    delayusetime();

    foreach(var_b1a515a410d1acd9 in spawnaimode.var_7fbb41d0fd1eb9de) {
      var_b1a515a410d1acd9 thread function_ef0aa4a050bec677(var_b1a515a410d1acd9.enemy);
      waitframe();
    }
  }
}

function function_62285a3fbf3ef134(origin, angles, type, subcategory, team) {
  ent = ai_mp_controller::ai_mp_requestspawnagent(type, origin, angles, "low", "everybody", subcategory, team, undefined, undefined, undefined, undefined, undefined, 0);

  if(!isDefined(ent)) {
    return;
  }

  ent.aitype = type;
  ent.agentteam = team;
  ent.team = team;
  ent.dontevershoot = 1;
  ent.var_f2b209eadf78deeb = 1;
  ent.disablepistol = 1;
  ent.dontmelee = 1;
  ent.var_d5fd37ace96a974 = 1;
  ent.ignoreall = 0;
  ent.ignoreme = 0;
  ent setgoalpos(ent.origin, 32);
  ent function_fa32376aaa88a7a2(ent.origin, 2048);
  ent thread function_4705bade66cfbb4b(type);
  return ent;
}

function function_f2558192cd801ed4() {
  spawnaimode = level.debug.spawnaimode;
  function_eabe625d234e4b42(spawnaimode.var_3eab264f0d736634);
  spawnaimode.var_eb8e690f0786f43b = undefined;
  agents = function_3b71aa1bfab81002("everybody");

  foreach(ai in spawnaimode.var_7fbb41d0fd1eb9de) {
    ai notify(#"hash_9d60c876021689b9");
    ai agent_utils::despawnagent();
  }

  spawnaimode.var_7fbb41d0fd1eb9de = [];

  foreach(ai in spawnaimode.var_e8ba4b436d5a04a1) {
    ai notify(#"hash_9d60c876021689b9");
    ai agent_utils::despawnagent();
  }

  spawnaimode.var_e8ba4b436d5a04a1 = [];
}

function menu_default() {
  spawnaimode = level.debug.spawnaimode;
  menu = "spawnai_main";
  options = "spawnai_options";
  dev_menu::add_menu(menu, "Main");
  dev_menu::add_menu(options, "Options");
  dev_menu::add_menuoptions(menu, "Spawn Scenario", &function_9f1b138b1311dc5c, spawnaimode.selectedaitype);
  dev_menu::enable_menu(menu);
}

function function_ae46b35c9dbb79cf() {
  spawnaimode = level.debug.spawnaimode;
  dev_menu::disable_menu("current_menu");
  options = "spawnai_options";

  if(dev_menu::menu_exists(options)) {
    dev_menu::destroy_menu(options);
  }

  dev_menu::add_menu(options, "Options");
  dev_menu::add_menuoptions(options, "Respawn Scenario", &function_9f1b138b1311dc5c);
  dev_menu::add_menuoptions(options, "Inc/Dec Soldier Padding", &function_3a30c828a3fd9c60, &function_8a387d80fd022de4, function_f9298c1604f9e65f(spawnaimode.var_7fbb41d0fd1eb9de, spawnaimode.var_b68c29fc018b771f));
  dev_menu::add_menuoptions(options, "Inc/Dec Enemy Padding", &function_91804b7fc4b1cf4a, &function_458646455426f5c6, function_f9298c1604f9e65f(spawnaimode.var_e8ba4b436d5a04a1, spawnaimode.enemy_origin));
  dev_menu::add_menuoptions(options, "Inc/Dec Engagement Dist", &function_ff04a67c8aa5a0bb, &function_9c7b688144bc1e2b, function_f9298c1604f9e65f(spawnaimode.var_e8ba4b436d5a04a1, spawnaimode.var_b68c29fc018b771f));
  dev_menu::add_menuoptions(options, "Record Data", &function_d95322f6d718605d);
  dev_menu::enable_menu(options);
}

function function_3a30c828a3fd9c60() {
  return function_7973bc6aa83754f0();
}

function function_8a387d80fd022de4() {
  return function_d8a17f8e640afb34();
}

function function_91804b7fc4b1cf4a() {
  return function_138c8ac9339e913a();
}

function function_458646455426f5c6() {
  return function_d50ca80033c9a7f6();
}

function function_ff04a67c8aa5a0bb() {
  return function_340236c8a810352f();
}

function function_9c7b688144bc1e2b() {
  return function_f2da74831e0f5a63();
}

function function_d95322f6d718605d() {
  function_45f9db6212ade90d();
}

function function_eedee6b4c371af29() {
  return false;
}