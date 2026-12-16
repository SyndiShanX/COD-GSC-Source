/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_killstreaks.gsc
******************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using script_56e2519a4d33f9a2;
#using script_6995a3eb7d571a9f;
#using scripts\mp\hud_util;

#namespace br_killstreaks;

function init() {
  level.var_abfa95c246ced9c3 = getdvarint(@ "hash_b59ab75a606e3255", 1);
}

function playercanpickupkillstreak() {
  return !isDefined(self.brkillstreak);
}

function takekillstreakpickup(pickupent) {
  gamestring = level.br_pickups.br_equipname[pickupent.scriptablename];
  self.brkillstreak = gamestring;
  playerkillstreakhud(gamestring);
  playergivetriggerweapon();
  thread playerhandlekillstreak(gamestring);
}

function playerkillstreakhud(streakname) {
  self.brkillstreakhudlabel = hud_util::createfontstring("default", 0.75);
  self.brkillstreakhudlabel hud_util::setpoint("CENTER", "BOTTOM LEFT", 270, -70);
  self.brkillstreakhudlabel.label = &"mp/br_activate_killstreak";
  bundle = level.streakglobals.streakbundles[streakname];
  icon = isDefined(bundle) && isDefined(bundle.hudicon) ? bundle.var_beb3ca5439b2fee : "";
  self.brkillstreakhudicon = hud_util::createicon(icon, 30, 30);
  self.brkillstreakhudicon hud_util::setpoint("CENTER", "BOTTOM LEFT", 270, -45);
}

function playergivetriggerweapon() {
  self giveweapon("super_default_mp");
  self setweaponammoclip("super_default_mp", 1);
  self assignweaponoffhandspecial("super_default_mp");
}

function playerhandlekillstreak(gamestring) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"special_weapon_fired", objweapon);
    result = playertriggerkillstreak();

    if(result) {
      playerremovekillstreak();
      return;
    }

    self setweaponammoclip("super_default_mp", 1);
  }
}

function playertriggerkillstreak() {
  if(!isalive(self)) {
    return false;
  }

  struct = killstreaks::createstreakitemstruct(self.brkillstreak);
  result = killstreaks::triggerkillstreak(struct);
  return istrue(result);
}

function playerremovekillstreak() {
  self takeweapon("super_default_mp");
  self.brkillstreak = undefined;

  if(isDefined(self.brkillstreakhudlabel)) {
    self.brkillstreakhudlabel destroy();
  }

  if(isDefined(self.brkillstreakhudicon)) {
    self.brkillstreakhudicon destroy();
  }
}

function function_ba7d7d41b60cc61e(players, notifytype, timeoutoverride) {
  if(!isarray(players)) {
    players = [players];
  }

  foreach(player in players) {
    dangernotifyplayer(player, notifytype, timeoutoverride);
  }
}

function dangernotifyplayer(player, notifytype, timeoutoverride, isfriendlyplayer, owner) {
  notifynumber = 0;

  switch (notifytype) {
    case #"hash_b4ac3581c343a029":
      notifynumber = 1;
      break;
    case #"hash_8c766d6477287bb6":
      notifynumber = 2;
      break;
    case #"hash_256bff2a9cc092c8":
      notifynumber = 3;
      break;
    case #"hash_6f819beef2080ba9":
      notifynumber = 4;
      break;
    case #"hash_13b68af513c903e8":
      notifynumber = 5;
      break;
    case #"hash_80c5f88142053bf4":
      notifynumber = 6;
      break;
    case #"hash_72237571b4515421":
    case #"hash_b3b9048fbdb1c48f":
      notifynumber = 7;
      break;
    case #"hash_6cf2279b8aabef9f":
      notifynumber = 8;
      break;
    case #"hash_e71cf650b470aa20":
      notifynumber = 9;
      break;
    case #"hash_422614db7b615a5b":
      notifynumber = 10;
      break;
    case #"hash_eaa69e667c221114":
      notifynumber = 11;
      break;
    case #"hash_e5ede0f09328ea53":
      notifynumber = 12;
      break;
    case #"hash_ca1da21e366e13f":
    case #"hash_634b246c3da5c56f":
    case #"hash_e171e5b86ef0a4cc":
      notifynumber = 13;
      break;
    case #"hash_42fd64e842a4c3d7":
      notifynumber = 14;
      break;
    case #"hash_577495088db80465":
      notifynumber = 16;
      break;
    case #"hash_9956fc544449f64":
      notifynumber = 17;
      break;
    case #"hash_2cb2b7f44f2f6237":
      notifynumber = 18;
      break;
    case #"hash_568092dc521d2e1d":
      notifynumber = 19;
      break;
    default:
      break;
  }

  if(notifynumber == 12) {
    dialogalias = "uav_use_enemy_br";

    if(isfriendlyplayer) {
      dialogalias = "uav_use_friendly_br";
    }

    level thread br_public::brleaderdialogplayer(dialogalias, player, 1, 0, 2);
  } else {
    killstreak_utility::function_19118c649ca7f73e(player, notifytype, owner);
  }

  if(notifynumber > 0) {
    player setclientomnvar("ui_br_danger_warning", notifynumber);
    dangernotifyresetforplayer(player, timeoutoverride);
  }
}

function dangernotifyresetforplayer(player, timeoutoverride) {
  playerid = player getxuid();

  if(!isDefined(timeoutoverride)) {
    timeoutoverride = 4;
  }

  level notify("danger_notify_start_" + playerid);
  level thread watchdangerresetaction(player, playerid, "death_or_disconnect");
  level thread watchdangerresetaction(player, playerid, undefined, timeoutoverride);
}

function watchdangerresetaction(player, playerid, action, timeout) {
  level endon("danger_notify_start_" + playerid);
  level endon("danger_notify_finished_" + playerid);
  level endon(#"game_ended");

  if(isDefined(action)) {
    player waittill(action);
  } else if(isDefined(timeout)) {
    wait timeout;
  }

  if(isDefined(player)) {
    player setclientomnvar("ui_br_danger_warning", 0);
  }

  level notify("danger_notify_finished_" + playerid);
}