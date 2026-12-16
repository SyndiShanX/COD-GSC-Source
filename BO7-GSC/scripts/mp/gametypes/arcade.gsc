/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\arcade.gsc
*******************************************/

#using script_30a611dc97bb45c;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_596b87215f1ff115;
#using scripts\common\utility;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\class;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\bradley_spawner;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\spawnlogic;

#namespace arcade;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;
  level.modeonspawnplayer = &onspawnplayer;
  level.denyclasschoice = 1;
  level.bypassclasschoicefunc = &class::alwaysgamemodeclass;
  function_b09d5cc18cbe7e20();
  setDvar(@ "r_identifyoldmaterial", 0);
  setDvar(@ "scr_starsystem", 0);
  ai_mp_controller::init();
  level.supportsai = 1;
  game["dialog"]["gametype"] = "iw9_mtdm_mode_uktl_name";
  game["dialog"]["boost"] = "iw9_mtdm_mode_uktl_bost";
  game["dialog"]["offense_obj"] = "iw9_mtdm_mode_uktl_bost";
  game["dialog"]["defense_obj"] = "iw9_mtdm_mode_uktl_bost";

  if(game_utility_mp::matchmakinggame()) {
    level.shouldgamelobbyremainintact = &shouldgamelobbyremainintact;
  }
}

function private function_b09d5cc18cbe7e20() {
  assert(!isDefined(level.aonloadout), "<dev string:x24>");
  level.aonloadout = [];
  level.aonloadout["loadoutArchetype"] = "archetype_assault";
  level.aonloadout["loadoutPrimary"] = "iw9_me_knife_mp";
  level.aonloadout["loadoutPrimaryAttachment"] = "none";
  level.aonloadout["loadoutPrimaryAttachment2"] = "none";
  level.aonloadout["loadoutPrimaryCamo"] = "none";
  level.aonloadout["loadoutPrimaryReticle"] = "none";
  level.aonloadout["loadoutPrimaryVariantID"] = 0;
  level.aonloadout["loadoutSecondary"] = "iw9_pi_golf17_mp";
  level.aonloadout["loadoutSecondaryAttachment"] = "none";
  level.aonloadout["loadoutSecondaryAttachment2"] = "none";
  level.aonloadout["loadoutSecondaryCamo"] = "none";
  level.aonloadout["loadoutSecondaryReticle"] = "none";
  level.aonloadout["loadoutSecondaryVariantID"] = 0;
  level.aonloadout["loadoutEquipmentPrimary"] = "equip_throwing_knife";
  level.aonloadout["loadoutEquipmentSecondary"] = "none";
  level.aonloadout["loadoutSuper"] = "none";
  level.aonloadout["loadoutStreakType"] = "assault";
  level.aonloadout["loadoutKillstreak1"] = "none";
  level.aonloadout["loadoutKillstreak2"] = "none";
  level.aonloadout["loadoutKillstreak3"] = "none";
  level.aonloadout["loadoutUsingSpecialist"] = 1;
  level.aonloadout["loadoutPerks"] = ["specialty_null"];
  level.aonloadout["loadoutExtraPerks"] = ["specialty_null"];
  level.aonloadout["loadoutGesture"] = "playerData";
  level.aonloadout["loadoutFieldUpgrade1"] = "none";
  level.aonloadout["loadoutFieldUpgrade2"] = "none";
}

function function_de0bcec5711004e2(player) {
  player endon(#"death");
  player endon(#"disconnect");

  while(true) {
    wait 2;
    team = player.pers["team"];

    if(!isDefined(team)) {
      continue;
    }

    ai_team = team_utility::getotherteam(team);

    if(!isDefined(ai_team)) {
      continue;
    }

    safeorigin = function_1205d294fa348341();

    if(abs(safeorigin[2] - level.player.origin[2]) > 90) {
      wait 1;
      continue;
    }

    angles = utility::flat_angle(vectortoangles(safeorigin - level.player.origin));
    ai = ai_mp_controller::ai_mp_requestspawnagent("jup_enemy_mp_arcade_alien_01", safeorigin, (0, randomint(360), 0), "high", "everybody", undefined, undefined, ai_team);

    if(isagent(ai)) {
      ai thread find_player();
    }
  }
}

function find_player() {
  ai = self;
  ai endon(#"death");

  while(true) {
    ai setgoalpos(getclosestpointonnavmesh(level.player.origin), 16);
    ai.var_bfaca72bb0e74c38 = 0;
    ai.goalradius = 16;
    ai.stealth_enabled = 0;
    ai.pathenemyfightdist = 0;
    ai.noragdoll = 1;
    ai.script_noragdoll = 1;
    ai.liveragdoll = 0;

    if(distance(ai.origin, level.player.origin) < 140) {
      ai kill();
    }

    wait 0.2;
  }
}

function function_1205d294fa348341() {
  dist = 1600;
  x = randomint(dist) * pow(-1, randomint(2));
  y = randomint(dist) * pow(-1, randomint(2));
  safeorigin = getclosestpointonnavmesh(level.player.origin + (x, y, 0));
  return safeorigin;
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  setdynamicdvar(@ "scr_war_promode", 0);
}

function onstartgametype() {
  setclientnamemode("auto_change");

  if(!isDefined(game["switchedsides"])) {
    game["switchedsides"] = 0;
  }

  if(game["switchedsides"]) {
    oldattackers = game["attackers"];
    olddefenders = game["defenders"];
    game["attackers"] = olddefenders;
    game["defenders"] = oldattackers;
  }

  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivetext(entry, &"objectives/war");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/war");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/war_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"objectives/war_hint");
  }

  if(isDefined(level.initspawnsoverridefunc)) {
    [[level.initspawnsoverridefunc]]();
  } else {
    initspawns();
  }

  bradley_spawner::inittankspawns();

  if(false) {
    function_3d2f6adc4704da26();
  }
}

function updategametypedvars() {
  common::updatecommongametypedvars();
}

function initspawns() {
  if(getdvarint(@ "hash_742caa13b3c2e685")) {
    return;
  }

  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::setactivespawnlogic(#"default");
  spawnlogic::addstartspawnpoints("mp_tdm_spawn_allies_start");
  spawnlogic::addstartspawnpoints("mp_tdm_spawn_axis_start");
  spawnlogic::addspawnpointslegacy(game["attackers"], "mp_tdm_spawn_allies_start");
  spawnlogic::addspawnpointslegacy(game["defenders"], "mp_tdm_spawn_axis_start");
  attackers = spawnlogic::getspawnpointarray("mp_tdm_spawn_allies_start");
  defenders = spawnlogic::getspawnpointarray("mp_tdm_spawn_axis_start");
  spawnlogic::registerspawnset(#"start_attackers", attackers);
  spawnlogic::registerspawnset(#"start_defenders", defenders);
  spawnlogic::addspawnpointslegacy("allies", "mp_tdm_spawn");
  spawnlogic::addspawnpointslegacy("axis", "mp_tdm_spawn");
  spawnlogic::addspawnpointslegacy("allies", "mp_tdm_spawn_secondary", 1, 1);
  spawnlogic::addspawnpointslegacy("axis", "mp_tdm_spawn_secondary", 1, 1);
  spawns = spawnlogic::getspawnpointarray("mp_tdm_spawn");
  spawnssecondary = spawnlogic::getspawnpointarray("mp_tdm_spawn_secondary");
  spawnlogic::registerspawnset(#"primary", spawns);
  spawnlogic::registerspawnset(#"fallback", spawnssecondary);
  spawnlogic::finalizemap();
}

function getspawnpoint() {
  spawnteam = self.pers["team"];
  spawnpoint = undefined;

  if(spawnlogic::shoulduseteamstartspawn()) {
    if(spawnteam == game["attackers"]) {
      spawnlogic::activatespawnset(#"start_attackers", 1);
      spawnpoint = spawnlogic::getspawnpointlegacy(self, spawnteam, undefined, #"start_attackers");
    } else {
      spawnlogic::activatespawnset(#"start_defenders", 1);
      spawnpoint = spawnlogic::getspawnpointlegacy(self, spawnteam, undefined, #"start_defenders");
    }
  } else {
    spawnlogic::activatespawnset(#"primary", 1);
    spawnpoint = spawnlogic::getspawnpointlegacy(self, spawnteam, undefined, #"fallback");
  }

  spawnpoint.angles = (0, 0, 0);
  return spawnpoint;
}

function onspawnplayer(revivespawn) {
  hud_message::function_ef4318a0090caa0f(#"kill");
  thread function_88391f7a651fff17();
  level thread function_de0bcec5711004e2(self);
}

function function_88391f7a651fff17() {
  upposition = self.origin + (0, 0, 500);
  cament = spawn("script_model", upposition);
  cament setModel("tag_origin");
  cament.angles = vectortoangles(self.origin - upposition);
  self cameralinkTo(cament, "tag_origin");
  cament linkTo(self);
  self freezelookcontrols(1);
  self.plotarmor = 1;
  self setmovespeedscale(3);
  thread run_barrels();
}

function run_barrels() {
  dist = 64;
  num = 3;
  baseangle = 360 / num;

  if(self.arcade_barrels) {
    return;
  }

  self.arcade_barrels = 1;
  ent = spawn("script_model", self.origin);
  ent setModel("tag_origin");
  ent thread alwaysrotate();
  ent thread followplayer(self);

  for(i = 0; i < num; i++) {
    angle = i * baseangle;
    offsetx = dist * cos(angle);
    offsety = dist * sin(angle);
    model = spawn("script_model", self.origin + (offsetx, offsety, 0));
    model setModel("me_decor_barrels_01_yellow_black_01");
    model linkTo(ent);
  }
}

function alwaysrotate() {
  while(true) {
    self rotateYaw(360, 3);
    wait 3;
    level.player setclientomnvar("ui_hide_hud", 1);
    level.player thread dropgrenade();
  }
}

function dropgrenade() {
  gren = magicgrenademanual("frag_grenade_mp", level.player.origin + (0, 0, 9), (randomint(30) - 30, randomint(30) - 30, 45));
  wait 0.75;
  gren detonate(level.player);
}

function followplayer(player) {
  while(true) {
    self.origin = player.origin;
    waitframe();
  }
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
}

function function_3d2f6adc4704da26() {
  wait 5;
  ents = getEntArray("<dev string:x4e>", #script_noteworthy);

  foreach(ent in ents) {
    thread debug::drawsphere(ent.origin, 64, 1000, (0, 1, 0));
  }

  ents = getEntArray("<dev string:x59>", #script_noteworthy);

  foreach(ent in ents) {
    thread debug::drawsphere(ent.origin, 64, 1000, (0, 1, 0));
  }

  structs = utility::getStructArray("<dev string:x4e>", "<dev string:x6c>");

  foreach(struct in structs) {
    thread debug::drawsphere(struct.origin, 64, 1000, (0, 1, 0));
  }

  structs = utility::getStructArray("<dev string:x59>", "<dev string:x6c>");

  foreach(struct in structs) {
    thread debug::drawsphere(struct.origin, 64, 1000, (0, 1, 0));
  }
}

function shouldgamelobbyremainintact() {
  axisscore = int(game["teamScores"]["axis"]);
  alliesscore = int(game["teamScores"]["allies"]);
  differential = axisscore - alliesscore;
  return differential < 10;
}