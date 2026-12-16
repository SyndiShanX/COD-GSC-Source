/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\robj.gsc
*****************************************/

#using script_11083f13727030d8;
#using script_26f5997b01261edd;
#using script_2bf5529af94c9a0;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4b675da9f6a1fd20;
#using scripts\mp\uav_tower.gsc;
#using scripts\mp\common\equipment\smoke_grenade.gsc;
#using script_596b87215f1ff115;
#using scripts\mp\anim_scene.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_paths;
#using scripts\common\weapon;
#using scripts\mp\anim;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\dev;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\koth;
#using scripts\mp\gametypes\obj_bombzone;
#using scripts\mp\gametypes\robj_ui;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\persistence;
#using scripts\mp\rank;
#using scripts\mp\spawnlogic;

#namespace robj;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();
  function_7c19e0459fd0af54();
  precachestring(&"jup_mp/secure_interact");
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  setdvarifuninitialized(@ "hash_50de136606fc41da", 0);
  callback::add(#"hash_244314ef9125e636", &function_8314535b81f548e);
  level.objectivebased = 1;
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &koth::getspawnpoint;
  level.onplayerconnect = &onplayerconnect;
  level.resetuiomnvargamemode = &obj_bombzone::resetuiomnvargamemode;
  level.getkothzonedeadzonedist = &koth::getkothzonedeadzonedist;
  level.var_348d716c11c353dc = &function_8368fb693f68cfed;
  level.var_815dcb3e1defb6aa = &function_cac2a71fcceb2353;
  level.disablebuddyspawn = 1;
  level.gamemodemaydropweapon = &game_utility_mp::isplayeroutsideofanybombsite;
  level.ontimelimit = &ontimelimit;
  level.var_b034cb248bfb6a7f = dvars::dvarfloatvalue("securecapturebottimemod", 1.35, 1.35, 1.35);
  level.var_3e02e08d03cf84c6 = &robj_ui::function_5117d066222d4bc2;
  game["dialog"]["gametype"] = "dx_mp_secu_game_tf141_name";
  game["dialog"]["robj_objective_intermission"] = "dx_mp_secu_game_tf141_sint";
  game["dialog"]["robj_enemy_took_objective"] = "dx_mp_secu_game_tf141_slos";
  game["dialog"]["robj_enemy_took_objective_helicopter"] = "dx_mp_secu_game_tf141_slsh";
  game["dialog"]["robj_enemy_took_objective_panels"] = "dx_mp_secu_game_tf141_slsp";
  game["dialog"]["robj_friendly_took_objective"] = "dx_mp_secu_game_tf141_swon";
  game["dialog"]["robj_friendly_took_objective_helicopter"] = "dx_mp_secu_game_tf141_swnh";
  game["dialog"]["robj_friendly_took_objective_panels"] = "dx_mp_secu_game_tf141_swnp";
  game["dialog"]["robj_objective_available"] = "dx_mp_secu_game_tf141_snew";
  game["dialog"]["robj_player_close_to_outdoor_objective"] = "dx_mp_secu_game_tf141_spra";
  game["dialog"]["robj_player_close_to_indoor_objective"] = "dx_mp_secu_game_tf141_sppc";
  game["dialog"]["robj_player_close_to_helicopter_objective"] = "dx_mp_secu_game_tf141_sphl";
  game["dialog"]["robj_player_close_to_panels_objective"] = "dx_mp_secu_game_tf141_sppn";
  game["dialog"]["boost"] = "dx_mp_secu_game_tf141_bost";
  game["dialog"]["offense_obj"] = "dx_mp_secu_game_tf141_bost";
  game["dialog"]["defense_obj"] = "dx_mp_secu_game_tf141_bost";

  level thread function_f399cf03b15450e2();
}

function onplayerconnect(player) {
  if(!isDefined(player.pers["captures"])) {
    player persistence::statsetchild("round", "captures", 0);

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
      if(isDefined(player.leaderboarddata["captures"])) {
        player.leaderboarddata["captures"] = player.leaderboarddata["captures"] + 0;
      }

      if(isDefined(level.leaderboardfunc["captures"])) {
        [[level.leaderboardfunc["captures"]]](player, 0);
      }

      assert(isint(0) || isfloat(0), "<dev string:x24>");

      if(isDefined(player.pers["captures"])) {
        player.pers["captures"] = player.pers["captures"] + 0;
      }
    }
  }

  player stats::setextrascore0(player.pers["captures"] ?? 0, "captures");
  player stats::setextrascore1(player.pers["defends"] ?? 0, "defends");
}

function function_8314535b81f548e(deathdata) {
  victim = deathdata.victim;
  attacker = deathdata.attacker;
  objweapon = deathdata.objweapon;
  killid = deathdata.lifeid;

  if(!isPlayer(attacker) || attacker.pers["team"] == victim.pers["team"]) {
    return;
  }

  if(isDefined(objweapon) && weapon::iskillstreakweapon(objweapon.basename)) {
    return;
  }

  attackerteam = attacker.pers["team"];
  var_3585c67984f0d918 = attacker isonobjective();
  var_9b43c11c6592a807 = victim isonobjective();
  ownerteam = level.current_objectives[0].ownerteam;

  if(attackerteam != ownerteam) {
    if(!level.scoreeventglobals.var_d25fb6c0265395c5 && level.bombtimer > 0 && var_3585c67984f0d918) {
      attacker thread points::function_aa3f27bc29d005fc(#"capture_kill");
      attacker codcasterclientmatchdata::function_8ecc753b54a5740f(11, 1);
    } else if(var_9b43c11c6592a807) {
      attacker thread rank::function_d2aa8986c506e985(#"assault");
      attacker events::function_58da673c1c3fc9f2();
      attacker codcasterclientmatchdata::function_8ecc753b54a5740f(11, 1);
      victim thread utility::trycall(level.matchdata_logvictimkillevent, killid, "defending");
    }

    return;
  }

  if(var_3585c67984f0d918) {
    attacker thread rank::function_d2aa8986c506e985(#"defend");
    attacker events::function_20a5f572df6afd43();

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
      if(isDefined(attacker.leaderboarddata["defends"])) {
        attacker.leaderboarddata["defends"] = attacker.leaderboarddata["defends"] + 1;
      }

      if(isDefined(level.leaderboardfunc["defends"])) {
        [[level.leaderboardfunc["defends"]]](attacker, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x24>");

      if(isDefined(attacker.pers["defends"])) {
        attacker.pers["defends"] = attacker.pers["defends"] + 1;
      }
    }

    attacker codcasterclientmatchdata::function_8ecc753b54a5740f(11, 1);
    attacker persistence::statsetchild("round", "defends", attacker.pers["defends"]);
    attacker stats::setextrascore1(attacker.pers["defends"]);
  }
}

function isonobjective() {
  foreach(objective in level.current_objectives) {
    if(distance2d(self.origin, objective.curorigin) < 200 && abs(self.origin[2] - objective.curorigin[2]) < 100) {
      return true;
    }
  }

  return false;
}

function function_7c19e0459fd0af54() {
  utility::registersharedfunc(#"robj", #"hash_ed9ed634b7443e47", &removeexistingcapturebot);
  utility::registersharedfunc(#"robj", #"setupnewcapturebot", &setupnewcapturebot);
  utility::registersharedfunc(#"robj", #"hash_b2448f7c43494159", &identifyobjtypforcapturebot);
}

function ontimelimit() {
  if(level.var_d9b977877c9dd8b7) {
    return;
  }

  winner = gamescore::gethighestscoringteam();

  if(winner == "tie") {
    foreach(player in level.players) {
      player thread hud_message::showsplash("robj_overtime_start");
    }

    level.var_d9b977877c9dd8b7 = 1;
    winner = function_41f61ce6808cb36b();
    thread gamelogic_mp::endgame(winner, game["end_reason"]["score_limit_reached"]);
    return;
  }

  thread gamelogic_mp::endgame(winner, game["end_reason"]["time_limit_reached"]);
}

function function_41f61ce6808cb36b() {
  level waittill(#"update_team_score", team);
  return team;
}

function function_f399cf03b15450e2() {
  level endon(#"game_ended");
  level thread function_e454ebbed11e36ab();
  level thread function_fee8c3e90afd2f1f();

  while(true) {
    function_fb1adf09ed545b6f();
    waitframe();
  }
}

function function_fee8c3e90afd2f1f() {
  while(true) {
    value = getdvarint(@ "hash_9cb2fff505145d23", 0);

    if(value && isDefined(level.objectives) && isDefined(level.player)) {
      objective = function_dfb2277145204ce4(level.player.origin);
      deadzonedist = [[level.getkothzonedeadzonedist]]();
      maxdist = [[level.var_348d716c11c353dc]]();
      fallbackdist = [[level.var_815dcb3e1defb6aa]]();
      cylinder(objective.trigger.originalpos, objective.trigger.originalpos + (0, 0, 1), deadzonedist, (1, 0, 0), 0, 25);
      cylinder(objective.trigger.originalpos, objective.trigger.originalpos + (0, 0, 1), maxdist, (1, 0, 0), 0, 25);
      cylinder(objective.trigger.originalpos, objective.trigger.originalpos + (0, 0, 1), fallbackdist, (1, 0, 1), 0, 25);

      foreach(spawner in arrayrandomize(objective.spawnpoints)) {
        line(objective.curorigin, spawner.origin, (0, 0, 1), 1, 0, 1);
        dev_mp::drawspawnpoint(spawner, spawner.classname, (1, 1, 1));
      }

      foreach(spawner in arrayrandomize(objective.fallbackspawnpoints)) {
        line(objective.curorigin, spawner.origin, (1, 1, 1), 1, 0, 1);
        dev_mp::drawspawnpoint(spawner, spawner.classname, (1, 1, 1), undefined, undefined, 1);
      }
    }

    waitframe();
  }
}

function function_e454ebbed11e36ab() {
  while(true) {
    value = getdvarint(@ "hash_45d4ff515c25258b", 0);

    if(value && isDefined(level.objectives)) {
      level.var_59b7e1e5c76a4a6 = [];

      foreach(objective in level.objectives) {
        if(!isDefined(level.var_59b7e1e5c76a4a6[objective.trigger.script_noteworthy])) {
          level.var_59b7e1e5c76a4a6[objective.trigger.script_noteworthy] = [];
        }

        level.var_59b7e1e5c76a4a6[objective.trigger.script_noteworthy][level.var_59b7e1e5c76a4a6[objective.trigger.script_noteworthy].size] = objective;
      }

      foreach(array in level.var_59b7e1e5c76a4a6) {
        color = (1, 1, 1);

        if(array.size > 1) {
          color = (1, 0, 0);

          for(i = 0; i < array.size; i++) {
            if(isDefined(array[i + 1])) {
              line(array[i].curorigin, array[i + 1].curorigin, (1, 0, 0), 1, 0, 1);
            }
          }
        }

        foreach(objective in array) {
          print3d(objective.curorigin + (0, 0, 64), objective.trigger.script_noteworthy, color, 1, 1, 1, 1);
        }
      }
    }

    waitframe();
  }
}

function function_fb1adf09ed545b6f() {
  value = getdvarint(@ "hash_e0fb8d4f2cc4a40c", 0);

  if(value && isDefined(level.objectives)) {
    setDvar(@ "hash_e0fb8d4f2cc4a40c", 0);
    setDvar(@ "bot_disableattack", 1);

    if(level.players.size <= 1) {
      setDvar(@ "dev_spawnbots", 1);
      level waittill(#"connected", player);
      player waittill(#"spawned");
      wait 1;
      player setOrigin(level.players[0].origin + 64 * vectorNormalize(vectortoangles(level.players[0].angles)));
      wait 1;
    } else {
      player = level.players[1];
    }

    level.current_objectives[0].trigger notify(#"trigger", player);
  }
}

function questcircle_run_vo_hint_when_close(player) {
  player notify(#"hash_e2bd06cc3e594d71");
  player endon(#"hash_e2bd06cc3e594d71");
  player endon(#"disconnect");

  if(!function_bf268e28b395e8ad(player)) {
    wait 3;

    while(!function_bf268e28b395e8ad(player)) {
      waitframe();
    }
  }

  foreach(objective in level.current_objectives) {
    dialogline = function_f33117649dcb8caa(objective.scriptable, "near");

    if(dialogline != "") {
      dialog::leaderdialogonplayers(dialogline, [player]);
      return;
    }
  }
}

function function_f33117649dcb8caa(scriptable, event) {
  scriptable_name = scriptable function_20aefb890ed68403();
  returnstr = "";

  switch (scriptable_name) {
    case #"hash_7461b582f15d5954":
      if(event == "near") {
        returnstr = "robj_player_close_to_indoor_objective";
      }

      if(event == "taken") {
        returnstr = "robj_friendly_took_objective";
      }

      if(event == "lost") {
        returnstr = "robj_enemy_took_objective";
      }

      break;
    case #"hash_7942b6b104bfd8d4":
      if(event == "near") {
        returnstr = "robj_player_close_to_panels_objective";
      }

      if(event == "taken") {
        returnstr = "robj_friendly_took_objective_panels";
      }

      if(event == "lost") {
        returnstr = "robj_enemy_took_objective_panels";
      }

      break;
    case #"hash_23316c7b6e9eee0a":
      if(event == "near") {
        returnstr = "robj_player_close_to_helicopter_objective";
      }

      if(event == "taken") {
        returnstr = "robj_friendly_took_objective_helicopter";
      }

      if(event == "lost") {
        returnstr = "robj_enemy_took_objective_helicopter";
      }

      break;
    case #"hash_a75e34b940af0387":
      if(event == "near") {
        returnstr = "robj_player_close_to_outdoor_objective";
      }

      if(event == "taken") {
        returnstr = "robj_friendly_took_objective";
      }

      if(event == "lost") {
        returnstr = "robj_enemy_took_objective";
      }

      break;
    default:
      break;
  }

  return returnstr;
}

function function_bf268e28b395e8ad(player) {
  points = [];

  if(!isDefined(level.current_objectives)) {
    return false;
  }

  foreach(objective in level.current_objectives) {
    points[points.size] = objective.curorigin;
  }

  origin = averagepoint(points);
  return distance2d(origin, player.origin) < 700;
}

function function_27cc479ffea7595(objective) {
  return objective.scriptable.model != "jup_military_secure_mode_station_01";
}

function function_19ff8f1626f96cb9() {
  while(!isDefined(level.objectives)) {
    waitframe();
  }

  if(isDefined(level.current_objectives)) {
    foreach(objective in level.current_objectives) {
      foreach(dangerid in objective.dangerzoneids) {
        spawnlogic::removespawninfluencer(dangerid);
      }
    }
  }

  level.robj_quest = spawnStruct();

  if(!isDefined(level.usedobjectives)) {
    level.usedobjectives = [];
  }

  if(level.objectives.size == level.usedobjectives.size) {
    return;
  }

  jumpiffalse(isDefined(level.current_objectives)) LOC_000002aa;

  foreach(objective in level.current_objectives) {
    function_847aa2742a85894a(objective.scriptable);
  }

  possibleobjectives = function_93f5335516bd9c64(level.current_objectives, !level.var_6fd54c1799e37bd3);

  if(possibleobjectives.size == 0) {
    objective = utility::array_random(arrayremove(level.objectives, level.usedobjectives));
  } else {
    objective = utility::array_random(arrayremove(possibleobjectives, level.usedobjectives));
  }

  if(!isDefined(objective)) {
    objective = utility::array_random(level.objectives);
  }

  if(objective.scriptable.model == "uk_electrical_box_medium_01_animated") {
    var_8e400c884f45d562 = 1;
  } else {
    var_8e400c884f45d562 = 0;
  }

  if(getdvarint(@ "hash_8707cc16234391", 0) && isDefined(level.player)) {
    objective = function_dfb2277145204ce4(level.player.origin);
  }

  level.var_6fd54c1799e37bd3 = 1;
  level.usedobjectives[level.usedobjectives.size] = objective;

  if(level.usedobjectives.size > 3) {
    level.usedobjectives = [level.usedobjectives[1], level.usedobjectives[2], level.usedobjectives[3]];
  }

  if(getDvar(@ "hash_ab8c774ce0027d59", "<dev string:x4a>") != "<dev string:x4a>") {
    level.usedobjectives = [objective];
  }

  level.bombtimer = dvars::dvarintvalue("bombtimer", 10, 1, 300);
  robj_ui::function_ae96f9bb6ab7f2f8();

  if(level.usedobjectives.size > 1) {
    foreach(entry in level.teamnamelist) {
      utility::delaythread(3, &dialog::leaderdialog, "robj_objective_intermission", entry);
    }

    wait level.var_fcf683b5cadfe24d;
  }

  off_x = pow(-1, randomint(2)) * 512 * randomintrange(15, 35) / 100;
  off_y = pow(-1, randomint(2)) * 512 * randomintrange(15, 35) / 100;
  origin = (objective.curorigin[0] + off_x, objective.curorigin[1] + off_y, objective.curorigin[2]);
  level thread function_fa41180e331d77d7("Assassination_Br", origin, 512);
  level.current_objectives = [objective];

  if(var_8e400c884f45d562) {
    closestobjective = function_dfb2277145204ce4(level.current_objectives[0].curorigin, level.current_objectives);
    level.current_objectives[1] = closestobjective;
  }

  if(!isDefined(level.var_ff8c75ecb684b728)) {
    robj_ui::function_344620f30a10644d(origin, "obscured");
    robj_ui::function_344620f30a10644d(origin, "on_point");
  } else {
    robj_ui::function_3a4dc47f7b40531e(origin);
  }

  if(var_8e400c884f45d562 && !isDefined(level.var_ff8c75ecb684b728["on_point_2"])) {
    robj_ui::function_344620f30a10644d(origin, "on_point_2");
  }

  robj_ui::function_52ac37be091e08f(level.players);

  foreach(entry in level.teamnamelist) {
    dialog::leaderdialog("robj_objective_available", entry);
  }

  robj_ui::function_197417edb07e5eef("on_point");

  if(var_8e400c884f45d562) {
    robj_ui::function_197417edb07e5eef("on_point_2", level.current_objectives[1]);
  }

  level notify(#"hash_bfa9f71bd4fcaa4d");

  if(flags::gameflag("prematch_done")) {
    objective play_objective_sound("new_location");
  }

  robj_ui::function_70eef1e633207b36("obscured");
  robj_ui::function_70eef1e633207b36("on_point");
  robj_ui::function_ffdcc8cd52a7e00f("obscured", 0);
  robj_ui::function_ffdcc8cd52a7e00f("on_point", 0);
  robj_ui::function_98c7aed2f3ef9b64("obscured", 1, 0);
  robj_ui::function_98c7aed2f3ef9b64("on_point", 0, 0);

  if(var_8e400c884f45d562) {
    robj_ui::function_70eef1e633207b36("on_point_2");
    robj_ui::function_ffdcc8cd52a7e00f("on_point_2", 0);
    robj_ui::function_98c7aed2f3ef9b64("on_point_2", 0, 0);
  }

  flags::gameflagwait("prematch_done");
  robj_ui::function_c769c485e4258910("obscured", level.var_e12326cfdca3177b);
  robj_ui::function_c769c485e4258910("on_point", level.var_e12326cfdca3177b);

  if(var_8e400c884f45d562) {
    robj_ui::function_c769c485e4258910("on_point_2", level.var_e12326cfdca3177b);
  }

  wait level.var_e12326cfdca3177b;

  if(flags::gameflag("prematch_done")) {
    objective play_objective_sound("objective_opened");
  }

  robj_ui::function_8183a85d0612c9a("obscured");
  robj_ui::function_8183a85d0612c9a("on_point");
  robj_ui::function_ffdcc8cd52a7e00f("obscured", 1);
  robj_ui::function_ffdcc8cd52a7e00f("on_point", 1);
  robj_ui::function_c769c485e4258910("obscured", 0);
  robj_ui::function_c769c485e4258910("on_point", 0);

  if(var_8e400c884f45d562) {
    robj_ui::function_8183a85d0612c9a("on_point_2");
    robj_ui::function_ffdcc8cd52a7e00f("on_point_2", 1);
    robj_ui::function_c769c485e4258910("on_point_2", 0);
  }

  foreach(objective in level.current_objectives) {
    objective gameobjects::setownerteam("neutral");
  }

  foreach(objective in level.current_objectives) {
    dangerzoneids = [];
    dangerzoneids[dangerzoneids.size] = spawnlogic::addspawninfluencer(#"hash_7cebf9e340111eb7", objective.curorigin);
    objective.dangerzoneids = dangerzoneids;
  }

  foreach(objective in level.current_objectives) {
    updateobjectivelights("idle", objective.trigger.script_noteworthy);
    objective play_objective_sound("neutral_tick");
    objective gameobjects::allowuse("any");
    function_2dc4c69b70ee9401(objective.scriptable);
    objective thread run_player_interact_logic();
  }
}

function robj_do_helicopter_sequence(bombzone, scriptable) {
  level notify(#"hash_b454a3c25c71cf02");
  level endon(#"hash_b454a3c25c71cf02");
  struct = bombzone.var_a9be36c9902f98e8;
  startstruct = utility::getStruct(struct.target, "targetname");
  midstruct = utility::getStruct(startstruct.target, "targetname");
  endstruct = utility::getStruct(midstruct.target, "targetname");
  bombzone thread function_7f70781b8b76541(struct);
  bombzone waittill(#"hack_progress_complete");
  vehicle = spawnVehicle("veh9_mil_air_heli_blima_mp", "robj_heli", "veh9_mil_air_heli_blima_physics_mp", startstruct.origin, (0, 0, 0));
  vehicle function_d2b8ee2e1275daaf(1);
  vehicle vehicleshowonminimap(0);
  vehicle.path_start_info = spawnStruct();
  vehicle.path_start_info.speed = 85;
  var_4bb073d3066534e4 = midstruct.target;
  midstruct.target = undefined;
  crates = getEntArray("robj_pickup_crate", #targetname);
  crate = function_47c86977a18df38b(crates, midstruct.origin);
  vehicle vehicle_paths::vehicle_paths_helicopter(midstruct);
  crate moveTo(vehicle.origin + (0, 0, -256), 5, 0, 0.1);
  crate vibrate((0, -100, 0), 3.1, 1.6, 20);
  wait 5;
  scriptable setscriptablepartstate("smoke", "off");
  crate thread followhelicopter(vehicle);
  var_78bb70fe91c5508f = endstruct.target;
  endstruct.target = undefined;
  vehicle vehicle_paths::vehicle_paths_helicopter(endstruct);
  midstruct.target = var_4bb073d3066534e4;
  endstruct.target = var_78bb70fe91c5508f;
  vehicle delete();
  crate delete();
}

function followhelicopter(vehicle) {
  vehicle endon(#"death");
  vehicle endon(#"entitydeleted");
  crate = self;

  while(true) {
    crate moveTo(vehicle.origin + (0, 0, -256), 0.7);
    wait 0.3;
  }
}

function function_879e243bfadc7cb7() {
  foreach(heli_light in getentitylessscriptablearray("scriptable_secure_lighting_helicopter_light_on_01", #classname)) {
    heli_light setscriptablepartstate("light_part", "off", 0);
  }
}

function function_7f70781b8b76541(struct) {
  self endon(#"hack_progress_complete");
  structs = utility::getStructArray("heli_flare_circle_start", "targetname");

  if(structs.size == 0) {
    return;
  }

  heli_flare_circle_start = function_47c86977a18df38b(structs, struct.origin);
  heli_scriptable = getentitylessscriptablearray(heli_flare_circle_start.target, #targetname)[0];
  heli_scriptable setscriptablepartstate("light_part", "on", 0);
  scriptable = heli_scriptable;
  scriptable_array = getentitylessscriptablearray("scriptable_secure_lighting_helicopter_light_on_01", #classname);
  scriptable_array = arrayremove(scriptable_array, scriptable);
  waittime = (level.bombtimer - 5) / scriptable_array.size / 2;

  while(true) {
    scriptable setscriptablepartstate("light_part", "on", 0);
    thread function_1f8432a2060c8e32(scriptable);
    wait waittime;
    scriptable_array = arrayremove(scriptable_array, scriptable);
    scriptable = function_47c86977a18df38b(scriptable_array, scriptable.origin, 64);

    if(!isDefined(scriptable)) {
      break;
    }

    if(scriptable_array.size == 0) {
      break;
    }
  }
}

function function_1f8432a2060c8e32(scriptable) {
  self waittill(#"hack_progress_complete");
  scriptable setscriptablepartstate("light_part", "off", 0);
}

function private function_82d47826cec37fb(pos, prevstruct, speed, angleoverride) {
  struct = spawnStruct();
  struct.speed = speed;
  struct.origin = pos;
  struct.angles = angleoverride ?? prevstruct.angles;
  struct.radius = 500;
  struct.target = prevstruct;
  struct.script_anglevehicle = "1";
  return struct;
}

function function_dfb2277145204ce4(origin, exclude) {
  array = [];
  objarray = level.objectives;
  script_noteworthy = exclude[0].trigger.script_noteworthy;

  if(isDefined(exclude)) {
    objarray = arrayremove(level.objectives, exclude);
  }

  foreach(element in objarray) {
    array[array.size] = element;
  }

  objectives = sortbydistance(array, origin);

  foreach(obj in objectives) {
    if(obj.trigger.script_noteworthy != script_noteworthy) {
      continue;
    }

    return obj;
  }

  return objectives[0];
}

function run_player_interact_logic() {
  self notify(#"hash_59d6cd591f67a3a0");
  self endon(#"hash_59d6cd591f67a3a0");
  trigger = self.trigger;

  while(true) {
    trigger waittill(#"trigger", player);

    if(getdvarint(@ "hash_50de136606fc41da", 0) && isDefined(self.var_25409c25b0e1b837)) {
      var_b1b0d6c914db7a73 = 0;

      foreach(team in self.var_25409c25b0e1b837) {
        if(team != player.team) {
          var_b1b0d6c914db7a73 = 1;
        }
      }

      if(var_b1b0d6c914db7a73 == 1) {
        player iprintlnbold(&"mp/bombsite_in_use_capture_bot");
      } else {
        onbeginuse(player);
      }

      continue;
    }

    onbeginuse(player);
  }
}

function function_93f5335516bd9c64(currentobjective, var_e17e547a064087cf) {
  array = [];

  if(getDvar(@ "hash_ab8c774ce0027d59", "<dev string:x4a>") != "<dev string:x4a>") {
    forcedobjective = getDvar(@ "hash_ab8c774ce0027d59", "<dev string:x4a>");

    if(forcedobjective == "<dev string:x4b>") {
      model = "<dev string:x51>";
    }

    if(forcedobjective == "<dev string:x6b>") {
      model = "<dev string:x74>";
    }

    if(forcedobjective == "<dev string:x98>") {
      model = "<dev string:xa3>";
    }

    if(forcedobjective == "<dev string:xba>") {
      model = "<dev string:xc0>";
    }

    foreach(struct in arrayrandomize(level.objectives)) {
      if(isDefined(struct.scriptable) && struct.scriptable.model != model) {
        continue;
      }

      array[array.size] = struct;
    }

    return array;
  }

  foreach(struct in arrayrandomize(level.objectives)) {
    if(var_e17e547a064087cf && !function_3c5b1abc38622b7a(struct)) {
      continue;
    }

    if(isDefined(currentobjective) && distance2d(currentobjective.curorigin, struct.curorigin) < 1000) {
      continue;
    }

    if(isDefined(currentobjective) && distance2d(currentobjective.curorigin, struct.curorigin) > 3500) {
      continue;
    }

    array[array.size] = struct;
  }

  return array;
}

function function_3c5b1abc38622b7a(struct) {
  return struct.trigger.script_label == "robj_start";
}

function function_fa41180e331d77d7(type, origin, size) {
  if(level.var_8780730bfec7403c > 0) {
    level.robj_quest game_utility::questcircle_create("SecureZone_Mp", origin, size * 3);
    wait level.var_8780730bfec7403c / 2;
    level.robj_quest game_utility::function_d46d8731ed9d281(size * 2);
    wait level.var_8780730bfec7403c / 2;
    level.robj_quest game_utility::function_d46d8731ed9d281(size);
    return;
  }

  level.robj_quest game_utility::questcircle_create("SecureZone_Mp", origin, size);
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
}

function onstartgametype() {
  level.usestartspawns = 1;
  koth::initspawns();
  setclientnamemode("auto_change");
  thread waittoprocess();
  setupobjectiveicons();
  initobjectives();
  level thread function_19ff8f1626f96cb9();
  uav_tower::init();
  script_model_anims();
  thread function_879e243bfadc7cb7();
}

#using_animtree("script_model");

function script_model_anims() {
  level.scr_animtree["uav_tower"] = #animtree;
  level.scr_anim["uav_tower"]["use_uav_tower_enter"] = % jup_uav_tower_enter;
  level.scr_eventanim["uav_tower"]["use_uav_tower_enter"] = % "use_jup_uav_tower_enter";
  level.scr_viewmodelanim["uav_tower"]["use_uav_tower_enter"] = "jup_uav_tower_enter";
  level.scr_anim["uav_tower"]["use_uav_tower_idle"] = % jup_uav_tower_idle;
  level.scr_eventanim["uav_tower"]["use_uav_tower_idle"] = % "use_jup_uav_tower_idle";
  level.scr_viewmodelanim["uav_tower"]["use_uav_tower_idle"] = "jup_uav_tower_idle";
  level.scr_anim["uav_tower"]["use_uav_tower_exit"] = % jup_uav_tower_exit;
  level.scr_eventanim["uav_tower"]["use_uav_tower_exit"] = % "use_jup_uav_tower_exit";
  level.scr_viewmodelanim["uav_tower"]["use_uav_tower_exit"] = "jup_uav_tower_exit";
  level.scr_animtree["player_rig"] = #animtree;
  level.scr_anim["player_rig"]["interact"] = % wm_eq_fusebox_plr;
  level.scr_eventanim["player_rig"]["interact"] = % "wm_eq_fusebox_plr";
  level.scr_anim["player_rig"]["interact_on"] = % wm_eq_fusebox_turn_on_plr;
  level.scr_eventanim["player_rig"]["interact_on"] = % "wm_eq_fusebox_turn_on_plr";
  level.scr_animtree["fusebox_prop"] = #animtree;
  level.scr_anim["fusebox_prop"]["interact"] = % wm_eq_fusebox_prop;
  level.scr_anim["fusebox_prop"]["interact_on"] = % wm_eq_fusebox_turn_on_prop;
}

function initobjectives() {
  var_20853192d8f0601d = utility::getStructArray("secure_uav_tower", "targetname");
  level.uavtowers = [];

  foreach(struct in var_20853192d8f0601d) {
    scriptable = uav_tower::function_848d717ef8204434(struct);
    scriptable setscriptablepartstate("uav_tower_antenna", "active");
  }

  var_113ed64a7d703715 = utility::getStructArray("secure_hostages", "targetname");
  level.hostages = [];

  foreach(struct in var_113ed64a7d703715) {
    hostage = spawn("script_model", struct.origin);
    hostage.angles = struct.angles;
    hostage setModel("fullbody_civ_me_male_1_1");
    hostage scriptmodelplayanimdeltamotion("cap_civ_prty_anxious_seat02");
    level.hostages[level.hostages.size] = hostage;
  }

  level.hostages[0] setModel("fullbody_civ_me_male_1_1");
  level.hostages[1] setModel("fullbody_civ_me_male_1_2");
  triggers = getEntArray("robj_interactzone", #targetname);
  level.objectives = [];

  foreach(trigger in triggers) {
    bombzone = setupobjective(trigger);

    if(isDefined(bombzone)) {
      level.objectives[bombzone.objectivekey] = bombzone;
    }
  }

  updateobjectivelights("off");
  function_879e243bfadc7cb7();
}

function function_847aa2742a85894a(scriptable) {
  scriptable setscriptablepartstate("uav_tower_laptop", "laptop_closed");
  scriptable setscriptablepartstate("uav_tower_antenna", "inactive");

  if(scriptable getscriptablehaspart("robj_screen_state")) {
    scriptable setscriptablepartstate("robj_screen_state", "off");
  }
}

function function_2dc4c69b70ee9401(scriptable) {
  scriptable setscriptablepartstate("uav_tower_laptop", "laptop_opened");
  scriptable setscriptablepartstate("uav_tower_antenna", "active");

  if(scriptable getscriptablehaspart("robj_screen_state")) {
    scriptable setscriptablepartstate("robj_screen_state", "on");
  }
}

function updateobjectivelights(state, script_noteworthy) {
  robj_lights = getentitylessscriptablearray("robj_light", #targetname);

  foreach(scriptable in robj_lights) {
    scriptable notify(#"hash_2bd37761d37557e8");

    if(isDefined(script_noteworthy) && scriptable.script_noteworthy != script_noteworthy) {
      continue;
    }

    if(state == "idle") {
      scriptable thread function_b5963c0acce46cc9(state);
      continue;
    }

    scriptable setscriptablepartstate("chevron_0", state);
  }
}

function function_b5963c0acce46cc9(state) {
  scriptable = self;
  scriptable endon(#"hash_2bd37761d37557e8");

  while(true) {
    scriptable setscriptablepartstate("chevron_0", state);
    wait 0.5;
    scriptable setscriptablepartstate("chevron_0", "off");
    wait 0.5;
  }
}

function setupobjective(trigger, skipobjid, var_ee9ac91f30ff8e1) {
  if(isDefined(trigger.originalpos)) {
    trigger.origin = trigger.originalpos;
  } else {
    trigger.originalpos = trigger.origin;
  }

  prefix = "secure_loc";
  objectivekey = getsubstr(trigger.script_noteworthy, prefix.size, trigger.script_noteworthy.size);

  if(isDefined(level.objectives[objectivekey])) {
    objectivekey += "_2";
  }

  bombzone = spawnStruct();
  bombzone.trigger = trigger;
  bombzone.objectivekey = objectivekey;
  bombzone.curorigin = bombzone.trigger.origin;
  bombzone.offset3d = (0, 0, 0);
  bombzone.trigger setuseprioritymax();
  bombzone.trigger setuseholdduration("duration_none");
  bombzone.triggertype = "use";
  bombzone gameobjects::allowuse("none");
  bombzone gameobjects::requestid(0, 0, undefined, 0);
  bombzone gameobjects::setobjectivestatusicons("icon_waypoint_ot_a");
  bombzone gameobjects::setownerteam("neutral");
  bombzone.claimteam = "none";
  bombzone.claimplayer = undefined;
  bombzone.lastclaimteam = "none";
  bombzone.lastclaimtime = 0;
  model = getEnt(bombzone.trigger.target, #targetname);
  trigger = getEnt(model.target, #targetname);
  bombzone.var_a9be36c9902f98e8 = utility::getStruct(trigger.target, "targetname");
  scriptable_name = model function_20aefb890ed68403();
  scriptable = spawnscriptable(scriptable_name, model.origin, model.angles);
  function_847aa2742a85894a(scriptable);
  scriptable setscriptablepartstate("uav_tower", "unusable");
  model delete();
  bombzone.scriptable = scriptable;
  bombzone.noweapondropallowedtrigger = spawn("trigger_radius", bombzone.curorigin, 0, 140, 100);
  bombzone.audioent = spawn("script_origin", bombzone.scriptable function_86e93fdef3a45d5b());

  if(scriptable_name == "mp_secure_electrical_panel_objective_01") {
    bombzone.trigger setHintString(&"jup_mp/secure_use");
  } else {
    bombzone.trigger setHintString(&"jup_mp/secure_interact");
  }

  return bombzone;
}

function function_20aefb890ed68403() {
  switch (self.model) {
    case #"hash_7594c201ef96b3d7":
      return "mp_secure_indoor_objective_01";
    case #"hash_9bb12794207226a":
      return "mp_secure_electrical_panel_objective_01";
    case #"hash_826f132aead12d08":
      return "mp_secure_helicopter_objective_01";
    case #"hash_ee20fbc82e64328f":
      return "mp_secure_outdoor_objective_01";
    default:
      break;
  }
}

function getreservedobjid(objectivekey) {
  if(objectivekey == "_a") {
    reservedid = 0;
  } else if(objectivekey == "_b") {
    reservedid = 1;
  } else {
    reservedid = 2;
  }

  return reservedid;
}

function waittoprocess() {
  level endon(#"game_end");

  for(;;) {
    if(level.ingraceperiod == 0) {
      break;
    }

    waitframe();
  }

  level.usestartspawns = 0;
}

function updategametypedvars() {
  common::updatecommongametypedvars();
  level.planttime = dvars::dvarfloatvalue("planttime", 3, 0, 20);
  level.defusetime = dvars::dvarfloatvalue("defusetime", 3, 0, 20);
  level.bombtimer = dvars::dvarintvalue("bombtimer", 10, 1, 300);
  level.ddtimetoadd = dvars::dvarfloatvalue("extraTime", 120, 0, 500);
  level.overtime = dvars::dvarfloatvalue("overtimeLimit", 1, 0, 180);
  level.resetprogress = dvars::dvarintvalue("resetProgress", 1, 0, 1);
  level.var_8780730bfec7403c = dvars::dvarintvalue("obscureTime", 0, 0, 10);
  level.bombtimermin = dvars::dvarintvalue("bombtimermin", 10, 0, 10);
  level.var_fcf683b5cadfe24d = dvars::dvarintvalue("bombintermission", 8, 0, 10);
  level.var_e12326cfdca3177b = dvars::dvarintvalue("bomblocktime", 15, 0, 15);
  game_utility_mp::setovertimelimitdvar(level.overtime);
  level.silentplant = dvars::dvarintvalue("silentPlant", 0, 0, 1);
}

function nextobjective() {
  level gamelogic_mp::resumetimer();
  level.robj_quest game_utility::questcircle_delete();
  function_19ff8f1626f96cb9();
}

function debugloc() {
  while(true) {
    if(isDefined(self.curorigin)) {
      box(self.curorigin, 0, (1, 1, 1), 0, 1);
    }

    waitframe();
  }
}

function onbeginuse(player) {
  self notify(#"hash_7f647a05af0d3ae7");
  play_objective_sound("interaction", player.pers["team"]);

  if(isDefined(self.var_2fbcfd323a550050) && self.var_2fbcfd323a550050) {
    self notify(#"captureBot_hackCanceled_playerHack");
  }

  updateobjectivelights(player.pers["team"], self.trigger.script_noteworthy);

  if(isDefined(self.var_a9be36c9902f98e8)) {
    player thread function_30b918065133c517(self);
  }

  if(function_d56ae2d8030838a1()) {
    self.var_eec5df027d307169 = 1;
    robj_ui::function_cee4f50a29798dab();
  }

  if(self.ownerteam != "neutral" && player.pers["team"] != self.ownerteam) {
    self.var_eec5df027d307169 = 1;
    robj_ui::function_cee4f50a29798dab();
  }
}

function function_317a76eb388d9ef3(player, struct, var_1ad3c106400593d9) {
  level endon(#"game_ended");
  fusebox = self;
  self.scenenode = struct utility::spawn_script_origin();
  self.scenenode.angles += (0, -90, 0);
  actorplayer = anim_scene::anim_scene_create_actor(player, "player_rig", 1);
  blendintime = 0.8;

  if(!utility::ent_flag("switch_on")) {
    if(!var_1ad3c106400593d9) {
      fusebox thread function_1a1d7ec64ae074ce(blendintime, "lever", "flip_switch_up");
    }

    result = self.scenenode anim_scene::anim_scene([actorplayer], "interact_on");

    if(result) {
      utility::ent_flag_set("switch_on");
    }

    return;
  }

  if(!var_1ad3c106400593d9) {
    fusebox thread function_1a1d7ec64ae074ce(blendintime, "lever", "flip_switch_down");
  }

  result = self.scenenode anim_scene::anim_scene([actorplayer], "interact");

  if(result) {
    utility::ent_flag_clear("switch_on");
  }
}

function function_1a1d7ec64ae074ce(time, part, state) {
  wait time;
  self setscriptablepartstate(part, state);
}

function onenduse(team, player, result, forcecall, var_b649ef048c30765b) {
  if(isDefined(var_b649ef048c30765b)) {
    var_732a274f9955b037 = var_b649ef048c30765b;
  } else {
    var_732a274f9955b037 = 0;
  }

  bombzone = self;

  if(function_392e74b6815add31(bombzone) && !forcecall) {
    return;
  }

  if(!var_732a274f9955b037) {
    player function_77f5ff097fadf589();
  }

  if(result) {
    bombzone.ownerteam = team;
    bombzone.trigger setteamfortrigger(team);
    bombzone gameobjects::updatetrigger();
    bombzone gameobjects::allowuse("enemy");
    level.bombtimer -= 5;

    if(level.bombtimer < level.bombtimermin) {
      level.bombtimer = level.bombtimermin;
    }

    if(function_d56ae2d8030838a1()) {
      bombzone gameobjects::allowuse("<dev string:xe5>");
    }

    var_50d039a79353b676 = int(level.bombtimer * 1000 + gettime() - 1000);
    robj_ui::startcapture(team, var_50d039a79353b676, self.var_eec5df027d307169);
    bombzone play_objective_sound("timer", team);
    bombzone thread run_progress_event(team);
  } else {
    updateobjectivelights("idle", bombzone.trigger.script_noteworthy);
    bombzone play_objective_sound("neutral_tick");
    robj_ui::function_ae96f9bb6ab7f2f8();
  }

  if(var_732a274f9955b037) {
    self.hackingbot = undefined;
    self.var_2fbcfd323a550050 = 0;
  }
}

function function_d56ae2d8030838a1() {
  return getdvarint(@ "hash_948c1d810a649388", 0);
}

function run_progress_event(team) {
  self notify(#"hash_d32c7c2eae2086b7");
  self endon(#"hash_d32c7c2eae2086b7");
  gameobjects::setusetime(level.defusetime);

  if(function_d56ae2d8030838a1()) {
    self.var_6ea2e2eb5c9eb476 = 1;
  }

  level gamelogic_mp::pausetimer();

  for(i = 0; i < level.bombtimer; i++) {
    if(self.var_eec5df027d307169) {
      function_8e77cd1543a8f80(team);
      continue;
    }

    updateobjectivelights("off", self.trigger.script_noteworthy);
    wait 0.5;

    if(self.var_eec5df027d307169) {
      continue;
    }

    updateobjectivelights(team, self.trigger.script_noteworthy);
    wait 0.5;

    if(self.var_eec5df027d307169) {}
  }

  if(self.var_eec5df027d307169) {
    function_8e77cd1543a8f80(team);
  }

  foreach(player in level.players) {
    player notify(#"interact_cancelled");
  }

  self notify(#"hack_progress_complete");
  touchlist = [];
  credit_player = undefined;

  foreach(player in level.teamdata[team]["players"]) {
    if(player isonobjective()) {
      touchlist[touchlist.size] = player;
    }

    if(player.initiatedhack) {
      credit_player = player;
    }
  }

  level thread give_capture_credit(touchlist, level.bombtimer, team, level.lastcaptureteam, credit_player, level.current_objectives[0]);
  gameobjects::allowuse("none");
  gameobjects::setusetime(level.planttime);
  self.ownerteam = "neutral";
  updateobjectivelights("off", self.trigger.script_noteworthy);
  robj_ui::function_ae96f9bb6ab7f2f8();
  robj_ui::function_8003ef44ab00fe5();

  foreach(entry in level.teamnamelist) {
    if(entry == team) {
      dialogline = function_f33117649dcb8caa(self.scriptable, "taken");
      dialog::leaderdialog(dialogline, entry);
      continue;
    }

    dialogline = function_f33117649dcb8caa(self.scriptable, "lost");
    dialog::leaderdialog(dialogline, entry);
  }

  level thread hud_message::notifyteam("jup_robj_secured", "jup_robj_secured_enemy", team);
  play_objective_sound("timer_complete", team);
  gamescore::giveteamscoreforobjective(team, 10, 1, undefined, 1);
  function_6761d5ea4832d62b();

  foreach(player in level.players) {
    player.initiatedhack = undefined;
  }

  level.lastcaptureteam = team;
  nextobjective();
}

function give_capture_credit(touchlist, capturetime, capture_team, lastcaptureteam, credit_player, gameobject) {
  level endon(#"game_ended");

  foreach(player in touchlist) {
    player thread rank::function_d2aa8986c506e985(#"capture");
    player thread points::doscoreevent(#"mode_hp_secure");
    player thread smoke_grenade::function_99543ad5d551cdb5();

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
      if(isDefined(player.leaderboarddata["captures"])) {
        player.leaderboarddata["captures"] = player.leaderboarddata["captures"] + 1;
      }

      if(isDefined(level.leaderboardfunc["captures"])) {
        [[level.leaderboardfunc["captures"]]](player, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x24>");

      if(isDefined(player.pers["captures"])) {
        player.pers["captures"] = player.pers["captures"] + 1;
      }
    }

    player persistence::statsetchild("round", "captures", player.pers["captures"]);
    player stats::setextrascore0(player.pers["captures"]);
  }
}

function function_8e77cd1543a8f80(team) {
  updateobjectivelights(team_utility::getotherteam(team), self.trigger.script_noteworthy);

  while(self.var_eec5df027d307169) {
    waitframe();
  }
}

function function_30b918065133c517(bombzone) {
  player = self;
  bombzone.scriptable.successfuluse = undefined;
  bombzone gameobjects::allowuse("none");

  if(bombzone.scriptable.model == "uk_electrical_box_medium_01_animated") {
    bombzone.scriptable function_317a76eb388d9ef3(player, bombzone.var_a9be36c9902f98e8);
    bombzone.scriptable.successfuluse = 1;
  } else if(bombzone.scriptable.model == "ammo_box_plastic_lg_01") {
    player.var_463ba322f1f34d4 = 1;
    player giveandfireoffhand("flare_mp");
    player function_e4a718b46ff6a398();
    scriptable = spawn("script_model", bombzone.var_a9be36c9902f98e8.origin + (0, 0, 1));
    scriptable.angles = (-90, 0, 90);
    scriptable setModel("dz_flare_scriptable_secure");
    scriptable setscriptablepartstate("smoke", "idle", 0);
    level thread robj_do_helicopter_sequence(bombzone, scriptable);
    bombzone.scriptable.successfuluse = 1;
  } else {
    bombzone.scriptable function_5772a0206af97e36(player);
  }

  claimteam = player.pers["team"];

  if(getdvarint(@ "hash_7279b9c2bb5f6487", 0)) {
    claimteam = team_utility::getotherteam(claimteam);
  }

  bombzone endon(#"hack_progress_complete");
  updateobjectivelights(claimteam, bombzone.trigger.script_noteworthy);
  var_33bfe81027259750 = function_4c39443d0273003b();

  if(var_33bfe81027259750) {
    player.initiatedhack = 1;
    bombzone onenduse(claimteam, player, 1, 1);
  } else if(isDefined(bombzone.ownerteam)) {
    bombzone gameobjects::allowuse("enemy");

    if(function_d56ae2d8030838a1()) {
      bombzone gameobjects::allowuse("<dev string:xe5>");
    }
  } else {
    bombzone gameobjects::allowuse("any");
  }

  if(bombzone.var_eec5df027d307169) {
    robj_ui::function_8c31e99f3cffd44a();
    bombzone.var_eec5df027d307169 = undefined;
  }

  if(!isDefined(bombzone.ownerteam) || bombzone.ownerteam == "neutral") {
    updateobjectivelights("idle", bombzone.trigger.script_noteworthy);

    if(!getobjectivestatus(bombzone)) {
      bombzone play_objective_sound("neutral_tick");
    }
  }
}

function function_e4a718b46ff6a398() {
  player = self;
  player endon(#"death_or_disconnect");

  while(player.var_463ba322f1f34d4) {
    waitframe();
  }
}

function getobjectivestatus(objective) {
  return istrue(objective.scriptable.successfuluse);
}

function function_4c39443d0273003b() {
  foreach(objective in level.current_objectives) {
    if(!getobjectivestatus(objective)) {
      return false;
    }
  }

  return true;
}

function function_5772a0206af97e36(player) {
  player endon(#"death_or_disconnect");
  player endon(#"hash_2dc4b343a3404ee3");
  thread uav_tower::watchplayerdeathordisconnect(player);

  if(!isDefined(level.var_c4c74b7be9b18685)) {
    level.var_c4c74b7be9b18685 = level.towerusetime - getanimlength(%jup_uav_tower_enter);
  }

  typinganimstart(player);
  robj_ui::starthacking(player);
  player thread function_cf80e936da9f7016(level.var_c4c74b7be9b18685);
  thread function_ce98cd34c0ed4269(player);
  player setclientomnvar("ui_uav_tower_screen", 1);
  uav_tower::function_9cf05c516bcb29fa(player);
  robj_ui::stophacking(player);

  if(getdvarint(@ "hash_4a05c776b04c1c9b", 1)) {
    uav_tower::function_c1019aaab7226574(player);
  } else {
    player stopviewmodelanim();
    player val::set("typing", "allow_movement", 0);
  }

  player notify(#"interact_finished");
  waitframe();
  player uav_tower::function_3cb1db2ab7f88b85(1);

  if(level.gameended) {
    return;
  }

  if(isDefined(player)) {
    player notify(#"remove_rig");
  }
}

function function_cf80e936da9f7016(durationseconds) {
  player = self;
  player endon(#"death_or_disconnect");
  player endon(#"hash_2dc4b343a3404ee3");
  player endon(#"interact_finished");
  durationprogress = 0;

  while(durationprogress < durationseconds) {
    durationprogress += level.framedurationseconds;
    robj_ui::function_f19a15bd598a6bea(player, clamp(durationprogress / durationseconds, 0.01, 1));
    waitframe();
  }
}

function function_ce98cd34c0ed4269(player, capturetime) {
  player endon(#"hash_2dc4b343a3404ee3");
  waitframe();

  if(!isbot(player)) {
    player notifyonplayercommand("interact_cancelled", "+weapnext");
  }

  self.cancel = 0;
  msg = player utility::waittill_any_timeout(level.var_c4c74b7be9b18685, "interact_cancelled");
  self.cancel = 1;

  if(!isbot(player)) {
    player notifyonplayercommandremove("interact_cancelled", "+weapnext");
  }

  if(msg == "interact_cancelled") {
    wait 0.25;
    player setclientomnvar("ui_uav_tower_screen", 0);
    return;
  }

  self.successfuluse = 1;
  level thread hud_message::notifyteam("jup_robj_securing", "jup_robj_securing_enemy", player.pers["team"], [player]);
  player thread hud_message::showsplash("jup_robj_securing", rank::getscoreinfovalue(#"plant"));
  player notify(#"hash_84e77c8027679f26");
}

function typinganimstart(player) {
  player endon(#"death_or_disconnect");
  player notify(#"hash_d503d30799f56055");
  player endon(#"hash_d503d30799f56055");

  if(isDefined(player.linktoent)) {
    player.linktoent delete();
  }

  player uav_tower::function_3cb1db2ab7f88b85(0);
  player.linktoent = player utility::spawn_tag_origin(player.origin, player getplayerangles(0));
  player playerlinktodelta(player.linktoent, "tag_origin", 1, 0, 0, 30, 30, 1, 1);

  if(self.model == "jup_military_secure_mode_station_01") {
    anglesrotated = self.angles;
  } else {
    anglesrotated = self.angles + (0, -90, 0);
  }

  goalpos = self.origin + rotatevector((55.632, -1.279, 0), anglesrotated);
  forward = (0, 0, 0) - anglesToForward(anglesrotated);
  up = (0, 0, 1);
  right = vectorcross(forward, up);
  goalangles = axistoangles(forward, right, up);
  movetotime = 0.5;
  player.linktoent moveTo(goalpos, movetotime, 0.1, 0.1);
  player.linktoent rotateTo(goalangles, movetotime, 0.1, 0.1);
  player setstance("crouch");
  var_a0892d74cbac4dc7 = gettime();
  player inventory_utility::givegunlessweapon();
  var_1cf22deb50656964 = gettime();
  var_ed2a546b70aa8095 = max(0, movetotime - (var_1cf22deb50656964 - var_a0892d74cbac4dc7) / 1000);
  wait var_ed2a546b70aa8095;
  player unlink();
  player.linktoent delete();
  player.linktoent = undefined;
  player setOrigin(goalpos);
  player setplayerangles(goalangles);
  animname = "use_uav_tower_enter";
  player thread uav_tower::create_player_rig("uav_tower", player.origin, player.angles);
  player.player_rig showonlytoplayer(player);

  if(!isDefined(self.animstruct)) {
    animstruct = spawnStruct();
    animstruct.origin = self.origin;
    animstruct.angles = anglesrotated;
    self.animstruct = animstruct;
  }

  self.animstruct anim_mp::anim_player_solo(player, player.player_rig, animname);
}

function function_392e74b6815add31(bombzone) {
  return isDefined(bombzone.scriptable);
}

function function_8368fb693f68cfed() {
  return 2000;
}

function function_cac2a71fcceb2353() {
  return 2500;
}

function function_77f5ff097fadf589() {
  player = self;
  player notify(#"hash_ff2732498072146a");
  player stopanimscriptsceneevent();

  if(isDefined(player.robj_linktoent)) {
    player.robj_linktoent delete();
  }
}

function onuseplantobject(player) {}

function oncantuse(player) {
  player iprintlnbold(&"mp/bombsite_in_use");
}

function onreset() {}

function setupobjectiveicons() {
  gamelogic_mp::setwaypointiconinfo("waypoint_target_neutral_a", 0, "neutral", "MP_INGAME_ONLY/OBJ_TARGET_CAPS", "icon_waypoint_dom_a", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_defuse_a", 0, "enemy", "MP_INGAME_ONLY/OBJ_DEFUSE_CAPS", "icon_waypoint_dom_a", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_defuse_b", 0, "enemy", "MP_INGAME_ONLY/OBJ_DEFUSE_CAPS", "icon_waypoint_dom_b", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_bomb_defend_a", 0, "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", "icon_waypoint_dom_a", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_bomb_defend_b", 0, "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", "icon_waypoint_dom_b", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_defuse_nt_a", 0, "enemy", "", "icon_waypoint_dom_a", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_defuse_nt_b", 0, "enemy", "", "icon_waypoint_dom_b", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_bomb_defend_nt_a", 0, "friendly", "", "icon_waypoint_dom_a", 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_bomb_defend_nt_b", 0, "friendly", "", "icon_waypoint_dom_b", 0);
}

function setupnewcapturebot(capturebot) {
  if(!isDefined(self.var_898559077ecd743c)) {
    self.var_898559077ecd743c = [];
    self.var_d6da2f10d65f162e = 1;
    self.var_898559077ecd743c[self.var_898559077ecd743c.size] = capturebot;
    thread function_9720b90605886e53();
    return;
  }

  self.var_898559077ecd743c[self.var_898559077ecd743c.size] = capturebot;
}

function function_9720b90605886e53() {
  level endon(#"game_end");
  level endon(#"hash_bfa9f71bd4fcaa4d");
  self.var_2fbcfd323a550050 = 0;
  self.var_25409c25b0e1b837 = [];

  while(isDefined(self.var_898559077ecd743c) && self.var_898559077ecd743c.size >= 1) {
    foreach(bot in self.var_898559077ecd743c) {
      if(self.var_25409c25b0e1b837.size == 0) {
        self.var_25409c25b0e1b837[self.var_25409c25b0e1b837.size] = bot.owner.team;
        continue;
      }

      foreach(team in self.var_25409c25b0e1b837) {
        if(bot.owner.team != team) {
          self.var_25409c25b0e1b837[self.var_25409c25b0e1b837.size] = bot.owner.team;
        }
      }
    }

    if(self.var_25409c25b0e1b837.size == 1) {
      if(!self.var_2fbcfd323a550050) {
        if(self.interactteam == "any" || self.interactteam == "enemy" && self.ownerteam != self.var_898559077ecd743c[0].owner.team) {
          thread function_da5269da36feac3c(self.var_898559077ecd743c[0]);
        }
      }
    }

    waitframe();
  }
}

function function_da5269da36feac3c(capturebot) {
  self notify(#"hash_7f647a05af0d3ae7");
  self.hackingbot = capturebot;
  self.var_2fbcfd323a550050 = 1;
  updateobjectivelights(capturebot.owner.team, self.trigger.script_noteworthy);
  play_objective_sound("interaction", capturebot.owner.team);

  if(self.ownerteam != "neutral" && capturebot.owner.team != self.ownerteam) {
    self.var_eec5df027d307169 = 1;
    robj_ui::function_cee4f50a29798dab();
  }

  capturebot.owner setclientomnvar("ui_uav_tower_screen", 1);
  self.cancel = 0;
  msg = utility::waittill_any_timeout(level.var_b034cb248bfb6a7f * level.towerusetime, "captureBot_hackCanceled", "captureBot_hackCanceled_playerHack");
  self.cancel = 1;

  if(msg == "captureBot_hackCanceled" || msg == "captureBot_hackCanceled_playerHack") {
    self.hackingbot = undefined;
    self.var_2fbcfd323a550050 = 0;
  } else {
    level thread hud_message::notifyteam("jup_robj_securing", "jup_robj_securing_enemy", capturebot.owner.pers["team"], [capturebot.owner]);
    capturebot.owner thread hud_message::showsplash("jup_robj_securing", rank::getscoreinfovalue(#"plant"));

    if(isDefined(self.var_2fbcfd323a550050) && self.var_2fbcfd323a550050) {
      onenduse(capturebot.owner.team, capturebot.owner, 1, 1, 1);
    }
  }

  if(self.var_eec5df027d307169 && msg != "captureBot_hackCanceled_playerHack") {
    robj_ui::function_8c31e99f3cffd44a();
    self.var_eec5df027d307169 = undefined;
  }

  if(!isDefined(self.ownerteam) || self.ownerteam == "neutral") {
    if(msg != "captureBot_hackCanceled_playerHack") {
      updateobjectivelights("idle", self.trigger.script_noteworthy);
      play_objective_sound("neutral_tick");
    }
  }
}

function removeexistingcapturebot(capturebot) {
  if(isDefined(self.var_898559077ecd743c) && self.var_898559077ecd743c.size > 0) {
    if(self.var_898559077ecd743c.size == 1) {
      if(isDefined(self.var_d6da2f10d65f162e)) {
        self.var_d6da2f10d65f162e = undefined;
      }

      self.var_898559077ecd743c = undefined;
      self.var_25409c25b0e1b837 = undefined;
    } else {
      self.var_898559077ecd743c = arrayremove(self.var_898559077ecd743c, capturebot);
    }
  }

  if(self.hackingbot == capturebot) {
    self notify(#"captureBot_hackCanceled");
  }
}

function function_6761d5ea4832d62b() {
  if(isDefined(self.var_898559077ecd743c) && self.var_898559077ecd743c.size > 0) {
    if(isDefined(self.var_d6da2f10d65f162e)) {
      self.var_d6da2f10d65f162e = undefined;
    }

    self.var_898559077ecd743c = undefined;
    self.var_25409c25b0e1b837 = undefined;
  }

  if(isDefined(self.hackingbot)) {
    self notify(#"captureBot_hackCanceled");
  }
}

function identifyobjtypforcapturebot(objective) {
  switch (objective.scriptable.model) {
    case #"hash_2829cec0816430af":
      return "tower";
    case #"hash_7594c201ef96b3d7":
      return "computer";
    case #"hash_9bb12794207226a":
      return "panel";
    case #"hash_826f132aead12d08":
      return "helicopter";
    default:
      return "no_obj";
  }
}

function function_b706798579319962(team) {
  return team == "allies" ? "axis" : "allies";
}

function function_86e93fdef3a45d5b() {
  return self.origin + rotatevector((0, 0, 80), self.angles);
}

function function_66965e747aafb7d() {
  return self.origin + rotatevector((0, 0, 250), self.angles);
}

function function_4497569756c325e1() {
  thread function_2970a1fb100e272c();

  while(self.var_2aee0ba4ee97244a) {
    playsoundatpos(self.scriptable function_66965e747aafb7d(), "mp_jup_secure_tower_active_spin");
    utility::waittill_any_timeout(1, "hack_progress_complete");
    waitframe();
  }
}

function play_objective_sound(type, team) {
  switch (self.scriptable.type) {
    case #"hash_a75e34b940af0387":
      thread function_62d3db6570c749c3(type, team);
      break;
    case #"hash_23316c7b6e9eee0a":
      thread function_cfb6c615217847dd(type, team);
      break;
    case #"hash_7461b582f15d5954":
      thread function_1657a358b91e78dc(type, team);
      break;
    case #"hash_7942b6b104bfd8d4":
      thread function_d9ec3060673feb3f(type, team);
      break;
    default:

      break;
  }
}

function function_62d3db6570c749c3(type, team) {
  switch (type) {
    case #"hash_4c03b3adf599e4e0":
      soundorigin = self.scriptable function_86e93fdef3a45d5b();
      playsoundatpos(soundorigin, "mp_jup_secure_laptop_new_location_opened");
      playsoundatpos(soundorigin, "mp_jup_secure_tower_opened");
      function_4497569756c325e1();
      break;
    case #"hash_7b8cca9508ef3b84":
      function_bf7e998b7d7c0200();
      break;
    case #"hash_d9876aa54e2a4d2b":
      function_64962c6aec667399(team);
      break;
    case #"hash_7d97db7c4e68ac02":
      function_1f14889145fdc83d(team);
      break;
    case #"hash_e57a60f1b31b1064":
      function_a85dcb0a4b23ea50(team);
      break;
    case #"hash_16e74e07094501b9":
      soundorigin = self.scriptable function_86e93fdef3a45d5b();
      playsoundatpos(soundorigin, "mp_jup_secure_laptop_new_location_set");
      break;
  }
}

function function_1657a358b91e78dc(type, team) {
  switch (type) {
    case #"hash_4c03b3adf599e4e0":
      soundorigin = self.scriptable function_86e93fdef3a45d5b();
      playsoundatpos(soundorigin, "mp_jup_secure_laptop_new_location_opened");
      playsoundatpos(soundorigin, "mp_jup_secure_terminal_opened");
      break;
    case #"hash_7b8cca9508ef3b84":
      function_bf7e998b7d7c0200();
      break;
    case #"hash_d9876aa54e2a4d2b":
      function_64962c6aec667399(team);
      break;
    case #"hash_7d97db7c4e68ac02":
      function_1f14889145fdc83d(team);
      break;
    case #"hash_e57a60f1b31b1064":
      function_a85dcb0a4b23ea50(team);
      break;
    case #"hash_16e74e07094501b9":
      soundorigin = self.scriptable function_86e93fdef3a45d5b();
      playsoundatpos(soundorigin, "mp_jup_secure_laptop_new_location_set");
      break;
  }
}

function function_cfb6c615217847dd(type, team) {
  switch (type) {
    case #"hash_4c03b3adf599e4e0":
      soundorigin = self.scriptable function_86e93fdef3a45d5b();
      playsoundatpos(soundorigin, "mp_jup_secure_laptop_new_location_opened");
      break;
    case #"hash_7b8cca9508ef3b84":
      break;
    case #"hash_d9876aa54e2a4d2b":
      function_64962c6aec667399(team);
      break;
    case #"hash_7d97db7c4e68ac02":
      break;
    case #"hash_e57a60f1b31b1064":
      function_a85dcb0a4b23ea50(team);
      break;
    case #"hash_16e74e07094501b9":
      soundorigin = self.scriptable function_86e93fdef3a45d5b();
      playsoundatpos(soundorigin, "mp_jup_secure_laptop_new_location_set");
      break;
  }
}

function function_d9ec3060673feb3f(type, team) {
  switch (type) {
    case #"hash_4c03b3adf599e4e0":
      soundorigin = self.scriptable function_86e93fdef3a45d5b();
      playsoundatpos(soundorigin, "mp_jup_secure_laptop_new_location_opened");
      break;
    case #"hash_7b8cca9508ef3b84":
      function_bf7e998b7d7c0200();
      break;
    case #"hash_d9876aa54e2a4d2b":
      function_64962c6aec667399(team);
      break;
    case #"hash_7d97db7c4e68ac02":
      function_1f14889145fdc83d(team);
      break;
    case #"hash_e57a60f1b31b1064":
      function_a85dcb0a4b23ea50(team);
      break;
    case #"hash_16e74e07094501b9":
      soundorigin = self.scriptable function_86e93fdef3a45d5b();
      playsoundatpos(soundorigin, "mp_jup_secure_laptop_new_location_set");
      break;
  }
}

function function_2970a1fb100e272c() {
  self.var_2aee0ba4ee97244a = 1;
  self waittill(#"hack_progress_complete");
  self.var_2aee0ba4ee97244a = 0;
}

function function_bf7e998b7d7c0200() {
  self notify(#"hash_c00627f8d8c2290d");
  self endon(#"hash_c00627f8d8c2290d");
  self endon(#"hash_7f647a05af0d3ae7");

  while(true) {
    playsoundatpos(self.scriptable function_86e93fdef3a45d5b(), "mp_jup_secure_neutral_ping");
    wait 1;
  }
}

function function_64962c6aec667399(team) {
  sound::playsoundonplayers("mp_jup_secure_ally_hack_screen", team);
  sound::playsoundonplayers("mp_jup_secure_enemy_hack_screen", function_b706798579319962(team));
}

function function_1f14889145fdc83d(team) {
  thread function_6b8317897e2efe42(team);
  sound::playsoundonplayers("mp_jup_secure_ally_hack_timer_start", team);
  sound::playsoundonplayers("mp_jup_secure_enemy_hack_timer_start", function_b706798579319962(team));
}

function function_6b8317897e2efe42(team) {
  self endon(#"hack_progress_complete");
  self endon(#"hash_7f647a05af0d3ae7");

  while(true) {
    wait 1;
    self.audioent playsoundtoteam("mp_jup_secure_ally_hack_timer_beep", team, undefined, self.audioent);
    self.audioent playsoundtoteam("mp_jup_secure_enemy_hack_timer_beep", function_b706798579319962(team), undefined, self.audioent);
  }
}

function function_a85dcb0a4b23ea50(team) {
  sound::playsoundonplayers("mp_jup_secure_ally_hack_timer_complete", team);
  sound::playsoundonplayers("mp_jup_secure_enemy_hack_timer_complete", function_b706798579319962(team));
}