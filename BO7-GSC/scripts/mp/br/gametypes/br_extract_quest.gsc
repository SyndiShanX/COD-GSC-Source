/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_extract_quest.gsc
********************************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_2bf5529af94c9a0;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_quest_util.gsc;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\scriptable;
#using scripts\mp\challenges;
#using scripts\mp\hud_message;

#namespace br_extract_quest;

function init() {
  enabled = br_quest_util::registerquestcategory("blueprintextract", 1);

  if(!enabled) {
    return;
  }

  br_quest_util::registertabletinit("blueprintextract", &extracttablet_init);
  br_quest_util::registerremovequestinstance("blueprintextract", &extractquest_removequestinstance);
  br_quest_util::registerquestlocale("blueprintextract_locale");
  br_quest_util::registercreatequestlocale("blueprintextract_locale", &extractlocale_createquestlocale);
  br_quest_util::registercheckiflocaleisavailable("blueprintextract_locale", &extractlocale_checkiflocaleisavailable);
  br_quest_util::registerremovequestinstance("blueprintextract_locale", &extractlocale_removelocaleinstance);
  br_quest_util::registerquestcircletick("blueprintextract_locale", &extractlocale_circletick);
  br_quest_util::registeronentergulag("blueprintextract_locale", &extractlocale_onentergulag);
  br_quest_util::registeronrespawn("blueprintextract_locale", &extractlocale_onrespawn);
  br_quest_util::getquestdata("blueprintextract_locale").nextid = 0;
  br_quest_util::questtimerinit("blueprintextract", 1);
  br_quest_util::registerontimerexpired("blueprintextract", &extract_ontimerexpired);

  if(!level.br_plunder_enabled) {
    br_plunder::initheliextractanims();
    br_plunder::inithelipropanims();
    level._effect["vfx_extract_smoke"] = loadfxasset("vfx_iw8_br_gameplay_adv_supply_drop_marker");
    br_plunder::plunder_initrepositories();
    br_plunder::inithelirepository();
  }

  if(!br_plunder::isplunderextractionenabled()) {
    scriptable::scriptable_addusedcallback(&br_plunder::plundersiteused);
  }

  gametype = game_utility::getgametype();
  inplunder = gametype == "plunder" || gametype == "risk";
  level.extractmissionhelipadscriptable = inplunder ? "brloot_quest_extract_site_plunder" : "brloot_quest_extract_site_br";
  level.extractmissionhelipadmodel = inplunder ? "brloot_quest_extract_site_model_plunder" : "brloot_quest_extract_site_model_br";
  level.plunderrepositories.data["extractHelipadPlunder"].prevcallback = level.plunderrepositories.data["extractHelipadPlunder"].usecallback;
  level.plunderrepositories.data["extractHelipadPlunder"].usecallback = &extracthelipadusecallback;
  level.plunderrepositories.data["extractHelipadBR"].prevcallback = level.plunderrepositories.data["extractHelipadBR"].usecallback;
  level.plunderrepositories.data["extractHelipadBR"].usecallback = &extracthelipadusecallback;
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["mission_extract_accept"] = "bm_exfil_arrived";
  game["dialog"]["mission_extract_success"] = "contract_misc_success";
}

function extracthelipadusecallback(entity, player, amount) {
  player.lastplunderbankindex = entity.index;
  player notify(#"hash_d6e1e7f40ba91355");
  gametype = game_utility::getgametype();

  if(amount > 0 && level.br_plunder_enabled && (gametype == "plunder" || gametype == "risk")) {
    [[level.plunderrepositories.data["extractHelipadPlunder"].prevcallback]](entity, player, amount);
  }
}

function extractquest_removequestinstance() {
  br_quest_util::function_a65f25c1da281772();

  br_quest_util::releaseteamonquest(self.team);
  br_quest_util::uiobjectivehidefromteam(self.team);
  extractupdatehud(0, undefined);

  if(isDefined(self.carryingplayer)) {
    self.carryingplayer unsetweaponcarry();
  }

  self.subscribedlocale thread extractupdateiconsframeend();
}

function extractlocale_removelocaleinstance() {
  br_quest_util::function_984e3602904184b7();

  foreach(instance in self.subscribedinstances) {
    instance thread br_quest_util::removequestinstance();
  }

  br_quest_util::deletequestobjicon();
  self.helipadscriptable thread removeextracthelipad();
}

function extracttablet_init() {
  br_quest_util::function_9054d3c68a31b891();

  search_params = getsearchparams(self);
  placement = br_quest_util::findquestplacement("blueprintextract", search_params);

  if(!isDefined(placement)) {
    return false;
  }

  self.reservedplacement = placement;
  return true;
}

function extractlocale_createquestlocale(placement) {
  br_quest_util::function_a65f25c1da281772();

  br_quest_util::getquestdata("blueprintextract_locale").nextid++;
  locale = br_quest_util::createlocaleinstance("blueprintextract_locale", "blueprintextract", "ExtractPoint:" + br_quest_util::getquestdata("blueprintextract_locale").nextid);

  if(!isDefined(placement)) {
    locale.curorigin = (0, 0, 0);
    locale.enabled = 0;
    return locale;
  }

  locale.playerlist = teams::getteamdata(self.team, "players");
  locale.helipad = spawn("script_model", placement.origin);
  locale.helipad setModel(level.extractmissionhelipadmodel);
  assert(isDefined(locale.playerlist) || locale.playerlist.size > 0, "<dev string:x2b>");
  var_88b519152b97f56a = locale.playerlist[0];
  locale.helipad setotherent(var_88b519152b97f56a);
  locale.helipad setscriptablepartstate(level.extractmissionhelipadscriptable, "activeCurrent");
  locale.helipad.forceextractscriptable = 1;
  locale.helipadscriptable = locale.helipad getlinkedscriptableinstance();
  locale.helipadscriptable.activestate = "active";
  locale.helipadscriptable.activecurrstate = "activeCurrent";
  locale.helipadscriptable.disabledstate = "hidden";
  locale.helipadscriptable.disabledcurrstate = "hidden";
  locale.helipadscriptable.questcomplete = 0;
  locale.locationpad = placement;
  locale br_quest_util::createquestobjicon("ui_mp_br_mapmenu_icon_extraction_objective", "current", placement.origin);
  locale.lastcircletick = -1;
  locale.curorigin = placement.origin;
  br_quest_util::addquestinstance("blueprintextract_locale", locale);
  return locale;
}

function extractlocale_islocaleavailable(position) {
  faketablet = spawnStruct();
  faketablet.origin = position;
  search_params = getsearchparams(faketablet);
  placement = br_quest_util::findquestplacement("blueprintextract", search_params);
  return isDefined(placement);
}

function removeextracthelipad() {
  gametype = game_utility::getgametype();

  if(gametype != "plunder" && gametype != "risk") {
    self setscriptablepartstate(level.extractmissionhelipadscriptable, "hidden");
  }

  if(isDefined(self.heli)) {
    self waittill(#"hash_9c0cd27aba1401bb");
  }

  self.entity delete();
}

function extractlocale_checkiflocaleisavailable(search_params) {
  br_quest_util::function_984e3602904184b7();
}

function extractlocale_circletick(dangercircleorigin, dangercircleradius) {
  br_quest_util::function_984e3602904184b7();

  if(!isDefined(self.helipad)) {
    return;
  }

  currenttime = gettime();

  if(self.lastcircletick == currenttime) {
    return;
  }

  self.lastcircletick = currenttime;
  dist = distance2d(self.curorigin, dangercircleorigin);

  if(dist > dangercircleradius) {
    foreach(instance in self.subscribedinstances) {
      br_quest_util::displayteamsplash(instance.team, "br_blueprint_extract_quest_circle_failure");
      level thread br_public::brleaderdialogteam("mission_obj_circle_fail", instance.team, 1);
      instance.result = "circle";
    }

    br_quest_util::removequestinstance();
  }
}

function extractlocale_onentergulag(player) {
  br_quest_util::function_984e3602904184b7();

  extracthideiconfromplayer(player);
}

function extractlocale_onrespawn(player) {
  br_quest_util::function_984e3602904184b7();

  if(player.team == self.subscribedinstances[0].team) {
    extractshowicontoplayer(player);
  }
}

function extractupdateicons() {
  br_quest_util::function_984e3602904184b7();

  objective_showtoplayersinmask(self.objectiveiconid);
  objective_removeallfrommask(self.objectiveiconid);

  foreach(instance in self.subscribedinstances) {
    foreach(player in teams::getteamdata(instance.team, "players")) {
      if(!player br_public::isplayeringulag()) {
        objective_addclienttomask(self.objectiveiconid, player);
      }
    }
  }
}

function extracthideiconfromplayer(player) {
  br_quest_util::function_984e3602904184b7();

  objective_removeclientfrommask(self.objectiveiconid, player);
}

function extractshowicontoplayer(player) {
  br_quest_util::function_984e3602904184b7();

  objective_addclienttomask(self.objectiveiconid, player);
}

function extractupdateiconsframeend() {
  br_quest_util::function_984e3602904184b7();

  self endon(#"removed");
  waittillframeend();
  extractupdateicons();
}

function extractupdatehud(var_ac616d89972a4732, carryingplayer) {
  carryingplayernum = 0;
  lootid = -1;

  if(var_ac616d89972a4732) {
    carryingplayernum = carryingplayer getentitynumber();
    lootid = self.extractunlockablelootid;
  }

  foreach(player in teams::getteamdata(self.team, "players")) {
    player br_quest_util::uiobjectivesetparameter(carryingplayernum);
    player br_quest_util::uiobjectivesetlootid(lootid);
    iscarryingplayer = player == carryingplayer;
    showhudicon = var_ac616d89972a4732 && iscarryingplayer;
    player setclientomnvar("ui_br_has_extract_bag", showhudicon);
  }
}

function takequestitem(pickupent) {
  br_quest_util::function_e4ac44a582699ee0();

  quests = br_quest_util::getallactivequestsforteam(self.team);

  if(quests.size > 0) {
    foreach(quest in quests) {
      quest.instance br_quest_util::removequestinstance();
    }
  }

  instance = br_quest_util::createquestinstance("blueprintextract", self.team, pickupent.index, pickupent);
  instance br_quest_util::registerteamonquest(self.team, self);
  instance.team = self.team;
  instance.tablet = pickupent;
  instance.extractunlockablelootid = pickupent.extractunlockablelootid;
  questtime = getdvarint(@ "hash_244206ce2e68a9d8", 240);
  instance br_quest_util::questtimerset(questtime, 4);
  search_params = getsearchparams(pickupent);
  locale = instance br_quest_util::requestquestlocale("blueprintextract_locale", search_params, 1);

  if(!locale.enabled) {
    instance.result = "no_locale";
    instance br_quest_util::releaseteamonquest(self.team);
    return;
  }

  locale extractupdateicons();
  br_quest_util::uiobjectiveshowtoteam("blueprintextract", self.team);
  br_quest_util::addquestinstance("blueprintextract", instance);
  br_quest_util::startteamcontractchallenge("blueprintextract", self, self.team);

  if(!level.br_plunder_enabled) {
    foreach(player in teams::getteamdata(self.team, "players")) {
      player.plundercount = 0;
    }
  }

  params = spawnStruct();
  params.excludedplayers = [];
  params.excludedplayers[0] = self;
  params.plundervar = br_quest_util::getquestplunderreward("blueprintextract", br_quest_util::getquestrewardtier(self.team));
  br_quest_util::displayteamsplash(self.team, "br_blueprint_extract_quest_start_team", params);
  br_quest_util::displayplayersplash(self, "br_blueprint_extract_quest_start_tablet_finder", params);
  br_quest_util::displaysquadmessagetoteam(instance.team, self, 6, br_quest_util::getquestindex("blueprintextract"));
  level thread br_public::brleaderdialogteam("mission_extract_accept", instance.team, 1);
  setweaponcarry(locale, pickupent.extractunlockablelootid);
  instance.carryingplayer = self;

  foreach(player in level.players) {
    if(player != self) {
      locale.helipadscriptable disablescriptablepartplayeruse(level.extractmissionhelipadscriptable, player);
    }
  }

  instance extractupdatehud(1, self);
  instance thread watchweapondeathordisconnect(self);
  instance thread watchfordeposit(self);
}

function setweaponcarry(locale, unlockablelootid) {
  self.extractquest_alwaysallowdeposit = 1;
  self.extractquest_helipadid = locale.helipadscriptable.index;
  self.extractquest_missionitem = "brloot_blueprintextract_tablet";
  self.extractquest_unlockablelootid = unlockablelootid;
}

function unsetweaponcarry() {
  self.extractquest_alwaysallowdeposit = undefined;
  self.extractquest_helipadid = undefined;
  self.extractquest_missionitem = undefined;
  self.extractquest_unlockablelootid = undefined;
}

function extract_removemissionweapon(quest) {
  if(self hasweapon(quest.weapon)) {
    fists = level.defaultfist;
    switchto = inventory_utility::iscurrentweapon(quest.weapon);
    inventory_utility::_takeweapon(quest.weapon);
    inventory_utility::_giveweapon(fists, undefined, undefined, 1);

    if(switchto) {
      inventory_utility::_switchtoweaponimmediate(fists);
    }
  }
}

function extract_ismissionweapon(weapon) {
  if(!isDefined(self.extractquest_missionweapon)) {
    return false;
  }

  return self.extractquest_missionweapon == weapon;
}

function watchweapondeathordisconnect(player) {
  self endon(#"removed");
  team = player.team;

  while(true) {
    player waittill(#"death_or_disconnect");
    level thread br_public::brleaderdialogteam("br_blueprint_extract_quest_failure", team, 1, 1);
    br_quest_util::displayteamsplash(team, "br_blueprint_extract_quest_failure");

    if(isDefined(player)) {
      player unsetweaponcarry();
    }

    self.result = "fail";
    thread br_quest_util::removequestinstance();
    return;
  }
}

function watchfordeposit(player) {
  self endon(#"removed");

  while(true) {
    player waittill(#"hash_d6e1e7f40ba91355");

    if(player.lastplunderbankindex == self.subscribedlocale.helipadscriptable.index) {
      unlockref = "blueprint_unlock_" + self.extractunlockablelootid;
      optionalnumber = br_quest_util::getquestunlockableindexfromlootid(self.extractunlockablelootid);

      foreach(teammate in teams::getteamdata(self.team, "players")) {
        challenges::function_37e945722d6497f3(teammate, unlockref);

        if(optionalnumber > 0) {
          teammate thread hud_message::showsplash("br_unlockable_weapon_splash", optionalnumber);
        }
      }

      self.subscribedlocale.helipadscriptable.questcomplete = 1;
      br_quest_util::displaysquadmessagetoteam(self.team, player, 8, br_quest_util::getquestindex("blueprintextract"));
      displaydelayedmissioncompletesplash(player);
      missionid = br_quest_util::getquestindex("blueprintextract");
      br_quest_util::displaysquadmessagetoteam(self.team, player, 8, missionid);
      level thread br_public::brleaderdialogteam("mission_extract_success", self.team, 1, 1);
      self.rewardorigin = self.subscribedlocale.helipad.origin;
      self.rewardangles = self.subscribedlocale.helipad.angles;
      self.result = "success";
      thread br_quest_util::removequestinstance();
      return;
    }
  }
}

function displaydelayedmissioncompletesplash(player) {
  level endon(#"game_ended");
  team = self.team;
  params = spawnStruct();
  rewardtier = br_quest_util::getquestrewardtier(player.team);
  missionid = br_quest_util::getquestindex("blueprintextract");
  rewardindex = br_quest_util::getquestrewardgroupindex(br_quest_util::getquestrewardbuildgroupref("blueprintextract"));
  unlockableindex = br_quest_util::getquestunlockableindexfromlootid(self.extractunlockablelootid);
  params.packedbits = br_quest_util::packsplashparambits(missionid, rewardtier, rewardindex, unlockableindex);
  waitframe();
  br_quest_util::displayteamsplash(team, "br_blueprint_extract_quest_complete", params);
}

function getsearchparams(tablet) {
  search_params = spawnStruct();
  search_params.searchfunc = "getInactiveHelipads";
  search_params.searchcircleorigin = (tablet.origin[0], tablet.origin[1], 0);
  search_params.searchradiusmax = 30000;
  search_params.searchradiusmin = 0;
  search_params.searchradiusidealmax = getdvarint(@ "hash_3f4a769b64c24a7d", 20000);
  search_params.searchradiusidealmin = getdvarint(@ "hash_51284059de901d6f", 15000);
  search_params.searchforcecirclecenter = 1;
  search_params.reservedplacement = tablet.reservedplacement;
  return search_params;
}

function extract_ontimerexpired() {
  br_quest_util::displayteamsplash(self.team, "br_blueprint_extract_quest_timer_expired");
  level thread br_public::brleaderdialogteam("mission_gen_fail", self.team, 1);
}