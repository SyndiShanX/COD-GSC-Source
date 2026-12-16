/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\airdrop_mp.gsc
*************************************************/

#using script_1dc15e34ad0ea324;
#using scripts\mp\killstreaks\airdrop.gsc;
#using script_4d66352382e22218;
#using scripts\mp\killstreaks\juggernaut.gsc;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\analyticslog;
#using scripts\mp\entityheadicons;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\hud_message;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\killstreaks\target_marker;
#using scripts\mp\matchdata;
#using scripts\mp\movers;
#using scripts\mp\rank;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\outline;

#namespace airdrop_mp;

function init() {
  killstreaks::registerkillstreak("airdrop", &airdrop::tryuseairdropmarkerfromstruct);
  utility::registersharedfunc(#"airdrop", #"airdropmultipleinit", &airdrop_airdropmultipleinit);
  utility::registersharedfunc(#"airdrop", #"airdropescortinit", &function_3929b24d05e343ab);
  utility::registersharedfunc(#"airdrop", #"registerscoreinfo", &airdrop_registerscoreinfo);
  utility::registersharedfunc(#"airdrop", #"registeractionset", &airdrop_registeractionset);
  utility::registersharedfunc(#"airdrop", #"updateuiprogress", &airdrop_updateuiprogress);
  utility::registersharedfunc(#"airdrop", #"allowactionset", &airdrop_allowactionset);
  utility::registersharedfunc(#"airdrop", #"unresolvedcollisionnearestnode", &airdrop_unresolvedcollisionnearestnode);
  utility::registersharedfunc(#"airdrop", #"awardkillstreak", &airdrop_awardkillstreak);
  utility::registersharedfunc(#"airdrop", #"showkillstreaksplash", &airdrop_showkillstreaksplash);
  utility::registersharedfunc(#"airdrop", #"gettargetmarker", &airdrop_gettargetmarker);
  utility::registersharedfunc(#"airdrop", #"airdropmultipledropcrates", &airdrop_airdropmultipledropcrates);
  utility::registersharedfunc(#"airdrop", #"hash_77dba996a613078b", &function_ca8299b90ca53efc);
  utility::registersharedfunc(#"airdrop", #"outlinedisable", &airdrop_outlinedisable);
  utility::registersharedfunc(#"airdrop", #"capturelootcachecallback", &airdrop_capturelootcachecallback);
  utility::registersharedfunc(#"airdrop", #"applyimmediatejuggernaut", &airdrop_applyimmediatejuggernaut);
  utility::registersharedfunc(#"airdrop", #"airdropselectloadout", &function_d2e2d636c6b34c14);
  utility::registersharedfunc(#"airdrop", #"attachxrays", &airdrop_attachxrays);
  airdrop_bundle = level.streakglobals.streakbundles["airdrop"];
  crate_bundle = level.streakglobals.streakbundles["airdrop_crate"];
  explosion_bundle = level.streakglobals.streakbundles["airdrop_explosion"];

  if(isDefined(airdrop_bundle.deployweaponname)) {
    killstreaks::registerkillstreakdamagedealingweapon("airdrop", airdrop_bundle.deployweaponname, #"oneshot");
  }

  if(isDefined(crate_bundle.var_f35887e9870ee93d)) {
    killstreaks::registerkillstreakdamagedealingweapon("airdrop_crate", crate_bundle.var_f35887e9870ee93d, #"oneshot");
  }

  if(isDefined(explosion_bundle.var_31bfffbff5c08ae1)) {
    killstreaks::registerkillstreakdamagedealingweapon("airdrop_explosion", explosion_bundle.var_31bfffbff5c08ae1, #"large");
  }

  foreach(model_override in airdrop_bundle.var_b6e36b250a73be73) {
    if(getdvarint(model_override.dvarstring, 0) && model_override.var_4d6b96b09a993801) {
      level._effect[model_override.var_4d6b96b09a993801] = loadfxasset(model_override.var_4d6b96b09a993801);
      break;
    }
  }
}

function airdrop_airdropmultipleinit() {
  airdrop_multiple::airdrop_multiple_init();
}

function function_3929b24d05e343ab() {
  airdrop_escort::airdrop_escort_init();
}

function airdrop_registerscoreinfo() {
  rank::registerscoreinfo(#"little_bird", #"value", 200);
}

function airdrop_registeractionset() {
  var_55b610f22013b3ac = getdvarint(@ "hash_d15c22f57683add1", 1);

  if(var_55b610f22013b3ac) {
    val::group_register("crateUse", ["offhand_weapons", "fire", "melee", "weapon_switch", "killstreaks", "supers", "sprint", "allow_jump", "mantle", "slide"]);
    val::group_register("juggCrateUse", ["offhand_weapons", "weapon", "killstreaks", "supers", "sprint", "allow_jump", "mantle", "slide"]);
    return;
  }

  val::group_register("crateUse", ["offhand_weapons", "weapon", "killstreaks", "supers", "sprint", "allow_jump", "mantle", "slide"]);
}

function airdrop_updateuiprogress(object, bool) {
  object.usetime = object airdrop::getusetime(self);
  gameobjects::updateuiprogress(object, bool);
}

function airdrop_allowactionset(name, allow) {
  if(allow) {
    val::group_reset(name);
    return;
  }

  val::group_set(name, allow);
}

function airdrop_unresolvedcollisionnearestnode(player, var_cd23ffceb48dc4b, mover) {
  childthread movers::unresolved_collision_nearest_node(player, var_cd23ffceb48dc4b, mover);
}

function airdrop_awardkillstreak(streakname, owner, crate) {
  if(level.gametype == "grnd" || game_utility::isinfectedgametype() || level.gametype == "ob" || level.gametype == "training_course" || level.gametype == "wm" || common::function_70adce42ed4205fe()) {
    overrideowner = owner;
    overridelifeid = 0;
    var_469a3c9c3145a68 = 0;
  } else if(owner != crate.streakinfo.owner) {
    overrideowner = owner;
    overridelifeid = owner.lifeid;
    var_469a3c9c3145a68 = owner.matchdatalifeindex;
  } else {
    overrideowner = crate.streakinfo.owner;
    overridelifeid = crate.streakinfo.mpstreaksysteminfo.streaklifeid;
    var_469a3c9c3145a68 = crate.streakinfo.mpstreaksysteminfo.streakmatchlifeid;
  }

  thread killstreaks::awardkillstreak(streakname, "carepackage", overridelifeid, var_469a3c9c3145a68, overrideowner);

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["carepackagesCaptured"])) {
      self.leaderboarddata["carepackagesCaptured"] = self.leaderboarddata["carepackagesCaptured"] + 1;
    }

    if(isDefined(level.leaderboardfunc["carepackagesCaptured"])) {
      [[level.leaderboardfunc["carepackagesCaptured"]]](self, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x24>");

    if(isDefined(self.pers["carepackagesCaptured"])) {
      self.pers["carepackagesCaptured"] = self.pers["carepackagesCaptured"] + 1;
    }
  }
}

function airdrop_showkillstreaksplash(splashref, streakval, fromcarepackage) {
  hud_message::showkillstreaksplash(splashref, streakval, fromcarepackage);
}

function airdrop_gettargetmarker(streakinfo) {
  return target_marker::gettargetmarker(streakinfo);
}

function airdrop_airdropmultipledropcrates(owner, team, position, angles, destination, reservevehicle, streakinfo) {
  return airdrop_multiple::airdrop_multiple_dropcrates(owner, team, position, angles, destination, reservevehicle, streakinfo);
}

function function_ca8299b90ca53efc(owner, team, position, angles, destination, streakinfo) {
  return airdrop_escort::function_fe4fcae6b5300dcc(owner, position, "crate", streakinfo);
}

function airdrop_outlinedisable(id, var_a180bd51b09ab4ad) {
  outline::outlinedisable(id, var_a180bd51b09ab4ad);
}

function airdrop_capturelootcachecallback(player) {
  player notify(#"hash_cc99b72c529c176d", self);
  player playlocalsound("ammo_crate_use");
}

function airdrop_applyimmediatejuggernaut(useimmediate, isrecon) {
  streakname = "juggernaut";

  if(isrecon) {
    streakname = "juggernaut_recon";
  }

  streakitem = killstreaks::createstreakitemstruct(streakname);
  streakitem.madeavailabletime = matchdata::gettimefrommatchstart(gettime());
  streakitem.streaklifeid = self.lifeid;
  streakitem.streakmatchlifeid = self.matchdatalifeindex;
  streakitem.owner = self;
  streakitem.ownerxuid = self getxuid();
  streakitem.activatedtime = matchdata::gettimefrommatchstart(gettime());
  analyticslog::logevent_killstreakactivated(self, streakitem.streaklifeid, streakitem.streakname, streakitem.isgimme, streakitem.activatedtime, self.origin);
  killstreaks::combatrecordkillstreakuse(streakname);
  killstreak_utility::playkillstreakusedialog(streakname);
  streakinfo = killstreak_utility::createstreakinfo(streakname, self);
  streakinfo.mpstreaksysteminfo = streakitem;

  if(isrecon) {
    var_9765e1eeacd819d8 = level.sharedfuncs[#"killstreak_juggernaut_recon"][#"hash_6a6ddfa2a5228ad1"];

    if(isDefined(var_9765e1eeacd819d8)) {
      self[[var_9765e1eeacd819d8]](streakinfo, useimmediate);
    }

    return;
  }

  juggernaut::tryusejuggernautfromstruct(streakinfo, useimmediate);
}

function function_d2e2d636c6b34c14(crate) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(level.gameended) {
    return;
  }

  self freezecontrols(1);
  self.instantclassswapallowed = 1;
  println("<dev string:x4a>");
  println("<dev string:x71>");
  self setclientomnvar("ui_open_menu_from_script", -1);
  println("<dev string:x9f>");
  wait 0.1;
  println("<dev string:xcb>");
  self setclientomnvar("ui_loadout_drop_use", 1);
  self setclientomnvar("ui_open_menu_from_script", 2);
  println("<dev string:x109>");
  thread function_da9c1cb6060ba6a3("death");
  thread function_da9c1cb6060ba6a3("last_stand_enter");
  thread function_da9c1cb6060ba6a3("luinotifyserver");
  thread function_da9c1cb6060ba6a3("meatshield_victim_start");
  crate thread function_2cf72f25d33f489(self);
  self waittill(#"hash_859023acbb263210", result);
  self.instantclassswapallowed = 0;
  self freezecontrols(0);
  self setclientomnvar("ui_loadout_drop_use", 0);
  println("<dev string:x13e>");

  if(result && isDefined(crate)) {
    crate airdrop::loadoutcratepostcapture();
    entityheadicons::setheadicon_removeclientfrommask(crate.headiconid, self);
    return;
  }

  if(isDefined(crate) && isDefined(crate.playerscaptured[self getentitynumber()])) {
    if(crate.playerscaptured[self getentitynumber()] == self) {
      crate.playerscaptured = arrayremove(crate.playerscaptured, self);
    }
  }

  return;
}

function function_2cf72f25d33f489(var_f618598aaa0a055f) {
  var_f618598aaa0a055f endon(#"death_or_disconnect");
  self endon(#"hash_859023acbb263210");
  self waittill(#"death");
  var_f618598aaa0a055f notify(#"hash_859023acbb263210", 0);
}

function function_da9c1cb6060ba6a3(actionnotify) {
  self endon(#"hash_859023acbb263210");
  selectedloadout = 0;

  while(true) {
    self waittill(actionnotify, param1, param2);

    if(actionnotify == "luinotifyserver") {
      if(param1 != "class_select") {
        if(param1 == "class_menu_closed") {
          self notify(#"hash_859023acbb263210", selectedloadout);
          break;
        }

        continue;
      }

      selectedloadout = 1;
    }

    self notify(#"hash_859023acbb263210", selectedloadout);
    break;
  }
}

function airdrop_attachxrays(crate) {
  if(isDefined(crate.team)) {
    crate setentityhudoutlinedata(3, crate.team);
  }

  return crate;
}