/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_vip_quest_legacy.gsc
********************************************************/

#using scripts\mp\gametypes\br_gulag;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_quest_util;
#using scripts\mp\laststand;
#using scripts\mp\utility\teams;

#namespace br_vip_quest_legacy;

function init() {
  enabled = br_quest_util::registerquestcategory("vip", 1);

  if(!enabled) {
    return;
  }

  br_quest_util::registerremovequestinstance("vip", &vip_removequestinstance);
  br_quest_util::registeronplayerkilled("vip", &vip_playerdied);
  br_quest_util::registeronplayerdisconnect("vip", &vip_playerdisconnect);
  br_quest_util::registeronentergulag("vip", &vip_onentergulag);
  br_quest_util::registeronrespawn("vip", &vip_onrespawn);
  br_quest_util::registerquestthink("vip", &vip_questthink_iconposition, 2);

  br_quest_util::function_2190fafae6ba4d43("<dev string:x24>", "<dev string:x28>", [5, 30, 60, 120, 180, 240, 300], 180);

  game["dialog"]["hvt_accept"] = "contract_hvt_accept";
  game["dialog"]["mission_hvt_accept_first_person"] = "mission_mission_hvt_accept_first_person";
  game["dialog"]["mission_hvt_success_third_person"] = "mission_mission_hvt_success_third_person";
  game["dialog"]["mission_hvt_success_first_person"] = "mission_mission_hvt_success_first_person";
  game["dialog"]["mission_hvt_failure"] = "mission_mission_hvt_failure";
  game["dialog"]["mission_hvt_eliminated"] = "mission_mission_hvt_eliminated";
  br_quest_util::questtimerinit("vip", 1);
  br_quest_util::registerontimerexpired("vip", &vip_ontimerexpired);
}

function takequestitem(pickupent) {
  br_quest_util::function_e4ac44a582699ee0();

  instance = br_quest_util::createquestinstance("vip", self.team, pickupent.index, pickupent);
  instance br_quest_util::registerteamonquest(self.team, self);
  br_quest_util::giveteampoints(self.team, #"br_mission_pickup_tablet");
  instance.team = self.team;
  instance.vip = self;
  instance.vip br_public::setplayermostwantedextrainfo(1);
  instance br_quest_util::createquestobjicon("ui_mp_br_mapmenu_icon_assassin_objective_enemy", "active", self.origin + (0, 0, 100));
  instance viphud_setupvisibility();
  instance br_quest_util::questtimerset(getdvarint(@ "hash_7f10f216178d1d16", 180), 4);
  br_quest_util::addquestinstance("vip", instance);
  br_quest_util::startteamcontractchallenge("vip", self, self.team);
  params = spawnStruct();
  params.excludedplayers = [];
  params.excludedplayers[0] = instance.vip;
  params.excludedteams = [];
  params.excludedteams[0] = instance.team;
  params.plundervar = br_quest_util::getquestplunderreward("vip", br_quest_util::getquestrewardtier(self.team));
  br_quest_util::displayteamsplash(instance.team, "br_vip_quest_start_vip_team", params);
  br_quest_util::displayplayersplash(instance.vip, "br_vip_quest_start_tablet_finder", params);
  br_quest_util::displaysplashtoplayersinradius("br_vip_quest_vip_spawn_alert", self.origin, 5000, level.questinfo.defaultfilter, params);
  level thread br_public::brleaderdialogteamexcludeplayer("hvt_accept", instance.team, instance.vip, 1, undefined, 0.5);
  level thread br_public::brleaderdialogplayer("mission_hvt_accept_first_person", instance.vip, 1, undefined, 0.5);
}

function viphud_setupvisibility() {
  objective_addalltomask(self.objectiveiconid);
  allplayers = br_quest_util::sortvalidplayersinarray(level.players);

  foreach(player in allplayers["valid"]) {
    br_quest_util::showquestobjicontoplayer(player);
  }

  foreach(player in allplayers["invalid"]) {
    br_quest_util::hidequestobjiconfromplayer(player);
  }

  foreach(player in teams::getteamdata(self.team, "players")) {
    if(!player br_public::isplayeringulag()) {
      viphud_showtoplayer(player);
    }

    br_quest_util::hidequestobjiconfromplayer(player);
  }
}

function vip_playerdied(attacker, victim) {
  br_quest_util::function_a65f25c1da281772();

  if(victim br_public::isplayeringulag() || attacker br_public::isplayeringulag()) {
    return;
  }

  vip_playerremoved(victim, attacker);
}

function vip_playerdisconnect(player) {
  br_quest_util::function_a65f25c1da281772();

  vip_playerremoved(player);
}

function vip_onentergulag(player) {
  br_quest_util::function_a65f25c1da281772();

  viphud_hidefromplayer(player);
}

function vip_onrespawn(player) {
  br_quest_util::function_a65f25c1da281772();

  if(player.team == self.team) {
    viphud_showtoplayer(player);
  }

  br_quest_util::showquestobjicontoplayer(player);
}

function vip_playerremoved(removedplayer, attacker) {
  br_quest_util::function_a65f25c1da281772();

  if(removedplayer.team == self.team) {
    if(removedplayer == self.vip) {
      vip_failquest(attacker);
    } else {
      viphud_hidefromplayer(removedplayer);
    }

    return;
  }

  br_quest_util::hidequestobjiconfromplayer(removedplayer);
}

function vip_ontimerexpired() {
  br_quest_util::function_a65f25c1da281772();

  vip_completequest();
}

function vip_removequestinstance() {
  br_quest_util::function_a65f25c1da281772();

  level notify("calloutmarkerping_warzoneKillQuestIconGlobal_" + self.objectiveiconid);
  br_quest_util::releaseteamonquest(self.team);
  viphud_deletehud();
}

function viphud_showtoplayer(player) {
  br_quest_util::function_a65f25c1da281772();

  player br_quest_util::uiobjectiveshow("vip");
  player br_quest_util::uiobjectivesetparameter(self.vip getentitynumber());
  br_quest_util::showquestobjicontoplayer(player);
}

function viphud_hidefromplayer(player) {
  br_quest_util::function_a65f25c1da281772();

  player br_quest_util::uiobjectivehide();
  br_quest_util::hidequestobjiconfromplayer(player);
}

function viphud_deletehud() {
  br_quest_util::function_a65f25c1da281772();

  foreach(player in teams::getteamdata(self.team, "players")) {
    viphud_hidefromplayer(player);
  }

  br_quest_util::deletequestobjicon();
}

function vip_respawnplayer(player, sponsor, var_8c8d4504a1d37f0e) {
  if(player.inlaststand) {
    player laststand::exit("last_stand_self_revive");
  }

  if(!isalive(player) && !player br_public::isplayerinorgoingtogulag()) {
    player thread br_gulag::playergulagautowin("vipRespawn", sponsor);
    return;
  }

  if(player br_public::isplayerinorgoingtogulag()) {
    player thread br_gulag::playerpulloutofgulagwin(sponsor, var_8c8d4504a1d37f0e);
  }
}

function vip_completequest() {
  br_quest_util::function_a65f25c1da281772();

  params = spawnStruct();
  rewardtier = br_quest_util::getquestrewardtier(self.team);
  missionid = br_quest_util::getquestindex("vip");
  rewardindex = br_quest_util::getquestrewardgroupindex(br_quest_util::getquestrewardbuildgroupref("vip"));
  params.packedbits = br_quest_util::packsplashparambits(missionid, rewardtier, rewardindex);
  br_quest_util::displayteamsplash(self.team, "br_vip_quest_complete", params);
  level thread br_public::brleaderdialogteamexcludeplayer("mission_hvt_success_third_person", self.team, self.vip, 1, undefined, 0.5);
  level thread br_public::brleaderdialogplayer("mission_hvt_success_first_person", self.vip, 1, undefined, 0.5);
  self.vip br_public::setplayermostwantedextrainfo(0);

  foreach(player in teams::getteamdata(self.team, "players")) {
    vip_respawnplayer(player, self.vip, "vip");
  }

  self.rewardmodifier = undefined;
  self.rewardorigin = self.vip.origin;
  self.rewardangles = self.vip.angles;
  self.result = "success";
  thread br_quest_util::removequestinstance();
}

function vip_failquest(attacker) {
  br_quest_util::function_a65f25c1da281772();

  if(isPlayer(attacker) && attacker.team != self.team) {
    params = spawnStruct();
    rewardtier = br_quest_util::getquestrewardtier(attacker.team);
    missionid = br_quest_util::getquestindex("vip");
    self.rewardmodifier = "_killer";
    rewardindex = br_quest_util::getquestrewardgroupindex(br_quest_util::getquestrewardbuildgroupref("vip", self.rewardmodifier, self.modifier));
    params.packedbits = br_quest_util::packsplashparambits(missionid, rewardtier, rewardindex);
    br_quest_util::displayteamsplash(attacker.team, "br_vip_quest_you_killed_the_vip", params);
    level thread br_public::brleaderdialogteam("mission_hvt_eliminated", attacker.team, 1, 1);
    br_quest_util::givequestrewardsinstance(attacker.team, self.vip.origin, self.vip.angles, self.rewardscriptable);
    self.rewardmodifier = undefined;
    self.result = "fail";
  }

  self.vip br_public::setplayermostwantedextrainfo(0);
  level thread br_public::brleaderdialogteam("mission_hvt_failure", self.team, 1, 1);
  br_quest_util::displayteamsplash(self.team, "br_vip_quest_failure");
  self.rewardmodifier = undefined;
  self.result = "fail";
  br_quest_util::removequestinstance();
}

function vip_questthink_iconposition() {
  br_quest_util::function_a65f25c1da281772();

  br_quest_util::movequestobjicon(self.vip.origin + (0, 0, 100));
}

function function_8225394f018d1121() {
  quests = br_quest_util::getquestdata("vip");

  if(!isDefined(quests)) {
    return false;
  }

  foreach(instance in quests.instances) {
    if(instance.vip == self) {
      return true;
    }
  }

  return false;
}