/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_blueprint_extract_spawn.gsc
******************************************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3ceee332bf1eaf4b;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_extract_quest.gsc;
#using scripts\mp\br\gametypes\br_quest_util.gsc;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace br_blueprint_extract_spawn;

function init() {
  level.blueprint_maxpermatch = undefined;
  level.blueprint_chancebase = undefined;
  level.blueprint_chancepercontract = undefined;
  gametype = game_utility::getgametype();

  if(gametype == "plunder" || gametype == "risk") {
    level.blueprint_maxpermatch = getdvarfloat(@ "scr_blueprint_plunder_maxpermatch", 4);
    level.blueprint_chancebase = getdvarfloat(@ "scr_blueprint_plunder_chancebase", 0.02);
    level.blueprint_chancepercontract = getdvarfloat(@ "scr_blueprint_plunder_chancepercontract", 0);
  } else {
    level.blueprint_maxpermatch = getdvarfloat(@ "scr_blueprint_br_maxpermatch", 4);
    level.blueprint_chancebase = getdvarfloat(@ "scr_blueprint_br_chancebase", 0.02);
    level.blueprint_chancepercontract = getdvarfloat(@ "scr_blueprint_br_chancepercontract", 0);
  }

  level.blueprintextractspawns = 0;
  level.blueprintextractchance = level.blueprint_chancebase;
  level.blueprintcreatingteam = undefined;

  foreach(unlockabledata in level.questinfo.unlockables) {
    br_pickups::registerpickupcreatedcallback("brloot_blueprintextract_tablet", &blueprintextract_onpickupcreated);
  }
}

function blueprintextract_trygetreward(rewardorigin) {
  if(!blueprintextract_shouldgivereward(rewardorigin)) {
    return;
  }

  if(level.blueprintextractspawns >= level.blueprint_maxpermatch) {
    return;
  }

  randomvalue = randomfloat(1);

  if(randomvalue <= level.blueprintextractchance) {
    level.blueprintextractspawns += 1;
    return "brloot_blueprintextract_tablet";
  }

  level.blueprintextractchance += level.blueprint_chancepercontract;
  return;
}

function blueprintextract_shouldgivereward(rewardorigin) {
  if(br_public::isanytutorialorbotpracticematch()) {
    return false;
  }

  if(game_utility::function_d3f8957534dc62af()) {
    return false;
  }

  if(level.bmoovertime) {
    return false;
  }

  if(isDefined(level.br_circle) && isDefined(level.br_circle.circleindex) && isDefined(level.br_level) && isDefined(level.br_level.br_circleclosetimes)) {
    currentcircleindex = level.br_circle.circleindex;
    finalcircleindex = level.br_level.br_circleclosetimes.size - 1;

    if(finalcircleindex - currentcircleindex < 4) {
      return false;
    }
  }

  if(!br_extract_quest::extractlocale_islocaleavailable(rewardorigin)) {
    return false;
  }

  return true;
}

function blueprintextract_beforepickupspawned(team) {
  level.blueprintcreatingteam = team;
}

function blueprintextract_onpickupcreated() {
  randomlootid = br_quest_util::getrandomextractunlockablelootid();
  blueprintextract_setunlockablelootid(randomlootid);
  thread blueprintextract_createtempobjective();
  thread blueprintextract_cleanupwhennoavailablelocales();
}

function blueprintextract_setunlockablelootid(unlockablelootid) {
  common_item::items_setitemcount(self, unlockablelootid);
  self.extractunlockablelootid = unlockablelootid;
}

function blueprintextract_createtempobjective() {
  creatingteam = level.blueprintcreatingteam;
  level.blueprintcreatingteam = undefined;

  if(!isDefined(creatingteam)) {
    return;
  }

  objectiveiconid = objidpoolmanager::requestobjectiveid(1);

  if(objectiveiconid != -1) {
    objidpoolmanager::objective_add_objective(objectiveiconid, "invisible", (0, 0, 0), "ui_mp_br_mapmenu_icon_extraction_objective");
    objidpoolmanager::objective_set_play_intro(objectiveiconid, 1);
    objidpoolmanager::update_objective_setbackground(objectiveiconid, 1);

    foreach(player in teams::getteamdata(creatingteam, "players")) {
      if(!player br_public::isplayeringulag()) {
        objective_addclienttomask(objectiveiconid, player);
      }
    }
  }

  starttime = gettime();

  while(isDefined(self) && gettime() - starttime < 15000) {
    newpos = self.origin + (0, 0, 10);
    objidpoolmanager::update_objective_position(objectiveiconid, newpos);
    waitframe();
  }

  objidpoolmanager::objective_playermask_hidefromall(objectiveiconid);
  objidpoolmanager::returnobjectiveid(objectiveiconid);
}

function blueprintextract_cleanupwhennoavailablelocales() {
  while(isDefined(self)) {
    if(!br_extract_quest::extractlocale_islocaleavailable(self.origin)) {
      pickups::deletescriptableinstance();
      return;
    }

    waitframe();
  }
}