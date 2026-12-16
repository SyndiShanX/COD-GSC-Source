/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_publicevent_auavscan.gsc
************************************************************/

#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\script;
#using scripts\common\swim_common;
#using scripts\common\utility;
#using scripts\mp\class;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;
#using scripts\mp\hud_message;
#using scripts\mp\utility\player;
#using scripts\mp\utility\points;

#namespace br_publicevent_auavscan;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"auavscan", &init);
}

function init(eventinfo) {
  eventinfo.activatefunc = &activatefunc;
  eventinfo.waitfunc = &waitfunc;
  eventinfo.postinitfunc = &postinitfunc;
  callback::add(#"player_spawned", &onplayerspawned);

  level thread debug_init();
}

function postinitfunc() {
  game["dialog"]["pe_auavscan_name"] = "ccpt_wzan_name";
  game["dialog"]["pe_auavscan_boost"] = "ccpt_wzan_boos";
  game["dialog"]["pe_auavscan_anticipation"] = "ccpt_wzan_ntcp";
  game["dialog"]["pe_auavscan_anticipation_water"] = "ccpt_wzan_ntcw";
  game["dialog"]["pe_auavscan_clear"] = "ccpt_wzan_cler";
  game["dialog"]["pe_auavscan_spotted"] = "ccpt_wzan_sptt";
  game["dialog"]["pe_auavscan_unseen"] = "ccpt_wzan_nsen";
  game["dialog"]["pe_auavscan_enemies_spotted"] = "ccpt_wzan_nmsp";
  game["music"]["pe_auavscan_music_spotted"] = ["auavscan_player_spotted"];
  game["music"]["pe_auavscan_music_not_spotted"] = ["auavscan_player_not_spotted"];
  level.pe_auavscan = spawnStruct();
  level.pe_auavscan.var_540e4f741fbdf347 = getdvarfloat(@ "hash_c99bfc3e5afba5c1", 12.5);
  level.pe_auavscan.var_9ab6feee0359a10a = getdvarfloat(@ "hash_2c9cd3eeac399508", 20);
  level.pe_auavscan.var_955821a6a0c71344 = getdvarfloat(@ "hash_412b4e845571f956", 5);
  level.pe_auavscan.var_a7e9986a639755ef = getdvarfloat(@ "hash_714066e581602c95", 3);
  level.pe_auavscan.var_db18ecf26aef6e7c = getdvarfloat(@ "hash_bfbe620dc5c15a26", 5);
  level.pe_auavscan.var_80f12610ae2c9b29 = getdvarfloat(@ "hash_2d42a2458e48b139", 5);
  level.pe_auavscan.minstarttime = getdvarfloat(@ "hash_a03525c8d67db059", 90);
  level.pe_auavscan.maxstarttime = getdvarfloat(@ "hash_a01237c8d6579037", 565);
  level.var_f4732b8d53fc36ce = 1;
}

function waitfunc() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  eventstarttime = calculateeventstarttime();
  wait eventstarttime;
}

function calculateeventstarttime() {
  if(level.pe_auavscan.maxstarttime > level.pe_auavscan.minstarttime) {
    return randomfloatrange(level.pe_auavscan.minstarttime, level.pe_auavscan.maxstarttime);
  }

  return level.pe_auavscan.minstarttime;
}

function activatefunc() {
  level endon(#"game_ended");

  if(!level.var_f4732b8d53fc36ce) {
    script::demoforcesre("Occupation Scan activated but not initialized.");
    return;
  }

  function_c30618a9c3aef8db();
  level.pe_auavscan.spotted_players = [];
  br_publicevents::showsplashtoall("br_pe_auavscan_incoming", "splash_list_br_pe_auavscan");
  level thread br_public::brleaderdialog("pe_auavscan_name", 1, undefined, 0, 0, undefined);
  wait 3.5;
  thread function_6035d6a9f231c28e();
}

function function_c30618a9c3aef8db() {
  if(isDefined(level.starttimefrommatchstart)) {
    var_fc60fe850575a3df = level.pe_auavscan.minstarttime * 1000 + level.starttimefrommatchstart;

    if(var_fc60fe850575a3df > gettime()) {
      waittime = (var_fc60fe850575a3df - gettime()) / 1000;
      wait waittime;
    }
  }
}

function function_6035d6a9f231c28e() {
  level endon(#"game_ended");
  var_ccac589024249048 = gettime() + level.pe_auavscan.var_540e4f741fbdf347 * 1000;
  thread function_7ea4b2e9b5d13b7e();
  level thread br_public::brleaderdialog("pe_auavscan_boost", 1, undefined, 0, 0, undefined);
  setomnvar("ui_publicevent_timer_type", 7);
  setomnvar("ui_publicevent_timer", var_ccac589024249048);
  setomnvar("ui_minimap_pulse", 1);
  level.pe_auavscan_active = 1;
  thread function_2d5e448879f698dc();
  thread function_543548342a2d6fc();
  wait level.pe_auavscan.var_540e4f741fbdf347;
  var_1f161920375dd42d = gettime() + level.pe_auavscan.var_955821a6a0c71344 * 1000;
  setomnvar("ui_publicevent_timer_type", 8);
  setomnvar("ui_publicevent_timer", var_1f161920375dd42d);
  level.activeadvanceduavcount += level.teamnamelist.size;

  foreach(player in level.players) {
    if(!player function_4c740987764c0ee7()) {
      continue;
    }

    player.var_e8358ebbd9814fc2 = 1;
    player thread radaractive();

    if(player isplayerhidden()) {
      player thread scanactive(var_1f161920375dd42d);
      continue;
    }

    player thread function_1789eb184d4295b2();
  }

  level notify(#"uav_update");
  function_c9522f542d3d0cea();
}

function scanactive(var_1f161920375dd42d) {
  level endon(#"game_ended");
  thread function_3d69a0a9ba2d4863(var_1f161920375dd42d);
  thread watchweaponfired(var_1f161920375dd42d);
  self setclientomnvar("ui_publicevent_auavscan_spotted", 0);
  self setclientomnvar("ui_publicevent_fullscreen_atlas_type", 1);
}

function radaractive() {
  level endon(#"game_ended");
  self playsoundtoplayer(#"hash_dc04d68208e64993", self);
  function_e0728f969906d8c1();
}

function function_c9522f542d3d0cea() {
  wait level.pe_auavscan.var_955821a6a0c71344;
  scanend();

  if(level.pe_auavscan.spotted_players.size == 0) {
    level thread br_public::brleaderdialog("pe_auavscan_unseen", 1, undefined, 0, 0, undefined);
  } else {
    wait level.pe_auavscan.var_9ab6feee0359a10a;
    level thread br_public::brleaderdialog("pe_auavscan_clear", 1, level.pe_auavscan.spotted_players, 0, 0, undefined);
  }

  level.activeadvanceduavcount -= level.teamnamelist.size;
  radarend();
}

function scanend() {
  level notify(#"hash_82a0f7e3f3aaa87a");
  setomnvar("ui_minimap_pulse", 0);
  setomnvar("ui_publicevent_timer_type", 0);
  var_e8bf831bc8a7fb17 = level.players.size;

  foreach(player in level.players) {
    if(!isDefined(player)) {
      var_e8bf831bc8a7fb17--;
      continue;
    }

    if(player.var_67f9271bfc789fd4) {
      var_e8bf831bc8a7fb17--;
    }

    player function_23263efc10eadaeb();
  }

  function_f008bd013e2d1f6d(var_e8bf831bc8a7fb17, level.pe_auavscan.spotted_players.size);
}

function function_23263efc10eadaeb() {
  if(!self.var_1789eb184d4295b2) {
    self notify(#"hash_25eed09e76cb9102");

    if(isalive(self) && !br_public::isplayerinorgoingtogulag() && self.var_e8358ebbd9814fc2) {
      thread points::giveunifiedpoints(#"br_pe_auavscan_unspotted");
      var_e4c68ae2811b7cbe = game["music"]["pe_auavscan_music_not_spotted"].size;
      tracknum = randomint(var_e4c68ae2811b7cbe);
      self setplayermusicstate(game["music"]["pe_auavscan_music_not_spotted"][tracknum]);
      self setclientomnvar("ui_publicevent_fullscreen_atlas_type", 0);
    }
  }

  if(!self.var_67f9271bfc789fd4 && level.pe_auavscan.spotted_players.size > 0) {
    hasspottedenemy = undefined;

    foreach(potentialenemy in level.pe_auavscan.spotted_players) {
      if(potentialenemy.team != self.team) {
        hasspottedenemy = 1;
        break;
      }
    }

    if(hasspottedenemy) {
      level thread br_public::brleaderdialogplayer("pe_auavscan_enemies_spotted", self, 1, 0, 0, undefined);
    }
  }
}

function radarend() {
  level.pe_auavscan_active = undefined;

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player function_e9d2ba0ee6e5216e();
  }

  level notify(#"uav_update");
}

function function_e9d2ba0ee6e5216e() {
  self notify(#"hash_5a322ff1c025b7b5");
  player::function_e4f77222086e66b(0);
  self setplayeradvanceduavdot(0);
  self function_b61d02621fd0a2d8(0);

  if(self.var_1789eb184d4295b2) {
    self.var_63af23aefc9695 = gettime();
  }

  self.var_1789eb184d4295b2 = undefined;
  self.var_e8358ebbd9814fc2 = undefined;
  self.var_67f9271bfc789fd4 = undefined;
  self setclientomnvar("ui_publicevent_auavscan_spotted", 0);
  self setclientomnvar("ui_publicevent_fullscreen_atlas_type", 0);
  resetradar();
}

function function_3d69a0a9ba2d4863(var_1f161920375dd42d) {
  level endon(#"game_ended");
  level endon(#"hash_82a0f7e3f3aaa87a");
  self endon(#"death_or_disconnect");
  player::function_e4f77222086e66b(1);
  self function_b61d02621fd0a2d8(0);

  while(var_1f161920375dd42d > gettime()) {
    if(!isplayerhidden()) {
      thread function_1789eb184d4295b2();
      break;
    }

    waitframe();
  }
}

function watchweaponfired(var_1f161920375dd42d) {
  level endon(#"game_ended");
  level endon(#"hash_82a0f7e3f3aaa87a");
  self endon(#"hash_45a7ca0123a5042f");
  self endon(#"death_or_disconnect");

  while(var_1f161920375dd42d > gettime()) {
    self waittill(#"weapon_fired", objweapon);

    if(self.var_1789eb184d4295b2) {
      break;
    }

    if(class::isweaponsilenced(objweapon)) {
      continue;
    }

    player::function_e4f77222086e66b(0);
    self function_b61d02621fd0a2d8(0);
    self setplayeradvanceduavdot(1);
    wait level.pe_auavscan.var_80f12610ae2c9b29;
    self setplayeradvanceduavdot(0);
    self function_b61d02621fd0a2d8(istrue(self.var_1789eb184d4295b2));
    player::function_e4f77222086e66b(!self.var_1789eb184d4295b2);
  }
}

function onplayerspawned(params) {
  if(level.pe_auavscan_active) {
    excludeplayer();
    resetradar();
    player::function_e4f77222086e66b(1);
    self function_b61d02621fd0a2d8(0);
    self setplayeradvanceduavdot(0);
    self.var_1789eb184d4295b2 = undefined;
    self.var_e8358ebbd9814fc2 = undefined;
    level notify(#"uav_update");
  }
}

function function_2d5e448879f698dc() {
  level endon(#"game_ended");

  if(level.pe_auavscan.var_540e4f741fbdf347 >= level.pe_auavscan.var_a7e9986a639755ef) {
    warningtime = level.pe_auavscan.var_540e4f741fbdf347 - level.pe_auavscan.var_a7e9986a639755ef;
    wait warningtime;

    foreach(player in level.players) {
      if(!player function_4c740987764c0ee7() || player isplayerhidden()) {
        continue;
      }

      var_a5ce3d46545b6e5a = player isswimming() ? "pe_auavscan_anticipation_water" : "pe_auavscan_anticipation";
      level thread br_public::brleaderdialogplayer(var_a5ce3d46545b6e5a, player, 1, 0, 0, undefined);
    }
  }
}

function function_543548342a2d6fc() {
  level endon(#"game_ended");

  if(level.pe_auavscan.var_540e4f741fbdf347 >= level.pe_auavscan.var_db18ecf26aef6e7c) {
    excludetime = level.pe_auavscan.var_540e4f741fbdf347 - level.pe_auavscan.var_db18ecf26aef6e7c;
    wait excludetime;
  }

  foreach(player in level.players) {
    if(player::isreallyalive(player) && !player br_public::isplayerinorgoingtogulag()) {
      continue;
    }

    player excludeplayer();
  }
}

function excludeplayer() {
  self.var_67f9271bfc789fd4 = 1;
  self setclientomnvar("ui_publicevent_auavscan_spotted", -1);
  self setclientomnvar("ui_publicevent_fullscreen_atlas_type", 0);
}

function function_4c740987764c0ee7() {
  return isalive(self) && !br_public::isplayerinorgoingtogulag() && !self.var_67f9271bfc789fd4;
}

function function_1789eb184d4295b2() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self notify(#"hash_45a7ca0123a5042f");
  level.pe_auavscan.spotted_players[level.pe_auavscan.spotted_players.size] = self;
  self.var_1789eb184d4295b2 = 1;
  self setclientomnvar("ui_publicevent_auavscan_spotted", 1);
  self setclientomnvar("ui_publicevent_fullscreen_atlas_type", 2);
  hud_message::showsplash("br_pe_auavscan_spotted", undefined, undefined, undefined, undefined, "splash_list_br_pe_auavscan");
  level thread br_public::brleaderdialogplayer("pe_auavscan_spotted", self, 1, 0, 0, undefined);
  self setplayeradvanceduavdot(0);
  player::function_e4f77222086e66b(0);
  self function_b61d02621fd0a2d8(1);
  thread function_b651242fee555740();
  wait 0.25;
  var_e4c68ae2811b7cbe = game["music"]["pe_auavscan_music_spotted"].size;
  tracknum = randomint(var_e4c68ae2811b7cbe);
  self setplayermusicstate(game["music"]["pe_auavscan_music_spotted"][tracknum]);
  self playsoundtoplayer(#"sfx_occupation_scan_spotted_flash", self);
}

function function_b651242fee555740() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!self.iszombie) {
    self visionsetnakedforplayer("pe_auavscan_flash", 0.075);
    wait 0.1;
    player::restorebasevisionset(2.5);
  }
}

function function_e0728f969906d8c1() {
  forceradarstrength = level.uavbestid;
  radartype = "constant_radar";
  activeadvanceduavs = 1;
  skipuavupdate = 1;
  activateforceradar(radartype, forceradarstrength, activeadvanceduavs, skipuavupdate);
  self.hasradar = 1;
}

function resetradar() {
  forceradarstrength = level.uavnoneid;
  radartype = "normal_radar";
  activeadvanceduavs = 0;
  skipuavupdate = undefined;
  activateforceradar(radartype, forceradarstrength, activeadvanceduavs, skipuavupdate);
  self.hasradar = 0;
}

function activateforceradar(radartype, forceradarstrength, activeadvanceduavs, skipuavupdate) {
  level.radarmode[self.guid] = radartype;
  self.radarstrength = forceradarstrength;
  level.activeuavs[self.guid + "_radarStrength"] = forceradarstrength;
  level.activeadvanceduavs[self.guid] = activeadvanceduavs;
  self.skipuavupdate = skipuavupdate;
  var_ec86cf09b79859c3 = level.sharedfuncs[#"jamming_system"][#"hash_6ce58048ce76814e"];

  if(isDefined(var_ec86cf09b79859c3)) {
    level[[var_ec86cf09b79859c3]]([self]);
  }
}

function function_7ea4b2e9b5d13b7e() {
  level endon(#"game_ended");

  if(level.pe_auavscan.var_540e4f741fbdf347 >= 13) {
    wait level.pe_auavscan.var_540e4f741fbdf347 - 13;
  }

  foreach(player in level.players) {
    if(isDefined(player) && !player br_public::isplayerinorgoingtogulag() && player::isreallyalive(player)) {
      player thread function_98da8fcee9c02674();
    }
  }

  wait 13;
}

function function_98da8fcee9c02674() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self playlocalsound("uin_wz2_occupation_pre_scan_timer");
  utility::waittill_any_timeout(13, "death");
  self stoplocalsound("uin_wz2_occupation_pre_scan_timer");
}

function function_f008bd013e2d1f6d(availableplayerscount, spottedplayerscount) {}

function isplayerhidden() {
  return self getstance() == "prone" || swim_common::isplayerunderwater();
}

function __debug() {}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x36>", "<dev string:x46>", &function_8bbf4588d01d582d);
  devgui::function_77df7fe7dd273e10();
}

function function_8bbf4588d01d582d() {
  level thread br_publicevents::function_3cacd19bcd0bc75b(%"auavscan");
}

# /