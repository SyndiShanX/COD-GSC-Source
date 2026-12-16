/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_publicevent_doublexp_crate.gsc
******************************************************************/

#using script_26633cc19c31f1db;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\gametypes\br_circle_util;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;
#using scripts\mp\hud_message;
#using scripts\mp\rank;
#using scripts\mp\utility\lower_message;
#using scripts\mp\utility\points;
#using scripts\mp\utility\teams;
#using scripts\mp\weaponrank;

#namespace br_publicevent_doublexp_crate;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"doublexp_crate", &init);
}

function init(eventinfo) {
  if(getdvarint(@ "hash_da7fe1bcdf3005b7", 1) == 0) {
    return;
  }

  eventinfo.postinitfunc = &postinitfunc;
  eventinfo.canactivatefunc = &function_7a420b2caca4891b;
  eventinfo.activatefunc = &function_60ab9ef644b1e60d;
  initdialog();

  level thread debug_init();
}

function initdialog() {
  game["dialog"]["dbxp_inbound"] = "dblx_wzan_nbnd";
  game["dialog"]["dbxp_boost"] = "dblx_wzan_boos";
  game["dialog"]["dbxp_active"] = "dblx_wzan_dbxc";
}

function postinitfunc() {
  level.var_a96adc48a346553a = spawnStruct();
  level.var_a96adc48a346553a.var_ea179ae4df3a64f3 = getdvarint(@ "hash_9d51f9c0009f08f1", 5);
  level.var_a96adc48a346553a.xpmultiplier = getdvarfloat(@ "hash_bc16751befcea55d", 2);
  level.var_a96adc48a346553a.var_f358ba80826a9f86 = getdvarint(@ "hash_1ba89b1c84ffbfa1", 1);
  level.var_a96adc48a346553a.var_e3fc4a7818ad9104 = getdvarint(@ "hash_9ffcaa81d06c9318", 1);
  level.var_a96adc48a346553a.var_8514f1e6e7596d6a = getdvarint(@ "hash_9a2d81522af9d92e", 1);
  level.var_a96adc48a346553a.var_8c9bdd93eba13810 = getdvarint(@ "hash_65abe17beb8e62f6", 1);
  level.var_a96adc48a346553a.var_4a0271ed43846837 = [];
  xprewards = strtok(getDvar(@ "hash_7df719e8123c2c33", "500 750 1000 1250 1500"), " ");
  level.var_a96adc48a346553a.var_1ca2aee1bb5b6f3c = [];

  foreach(xpreward in xprewards) {
    level.var_a96adc48a346553a.var_1ca2aee1bb5b6f3c[level.var_a96adc48a346553a.var_1ca2aee1bb5b6f3c.size] = int(xpreward);
  }

  assert(level.var_a96adc48a346553a.xpmultiplier >= 1, "<dev string:x24>");
}

function function_7a420b2caca4891b() {
  if(level.br_multi_circle_enabled && !level.br_multi_circle_objectives_enabled && level.br_circle.circleindex > -1 && br_circle_util::function_7c3401c47d505872() > 1 && !br_circle_util::function_23705baf6673b0ed()) {
    return false;
  }

  return true;
}

function function_60ab9ef644b1e60d() {
  assetname = utility::callsharedfunc(#"gametype", #"hash_5cb07a01f1d566fe") ?? "airdrop_doublexp_crate";
  assert(namespace_9f3964457e09acb7::function_fa19528c206bd43(assetname), "<dev string:x56>");
  br_publicevents::showsplashtoall("br_pe_doublexp_crate_start", "splash_list_br_pe_doublexp_crate");
  level thread br_public::brleaderdialog("dbxp_inbound", 1, undefined, 0, 1, undefined);
  function_af1b0f0759f33540();

  if(namespace_9f3964457e09acb7::function_fa19528c206bd43(assetname)) {
    var_2e90b3768bb1b63f = namespace_9f3964457e09acb7::function_879c6e5ae52233df(assetname);
    level.var_a96adc48a346553a.dlogdata["nbOfCratesDropped"] = var_2e90b3768bb1b63f;
  }
}

function function_abcea032e1fe2aa0(crate) {
  player = self;
  player thread function_c89e81ddd3e36b3b();
  xpmultiplier = level.var_a96adc48a346553a.xpmultiplier;

  if(level.var_a96adc48a346553a.var_f358ba80826a9f86) {
    teamplayers = function_5713d46873b29625(teams::getteamdata(player.team, "players"));
    affectedplayers = teamplayers;

    if(level.var_a96adc48a346553a.var_e3fc4a7818ad9104) {
      rank::addteamrankxpmultiplier(xpmultiplier, player.team, "battle_royale_doublexp_crate");
    }

    if(level.var_a96adc48a346553a.var_8514f1e6e7596d6a) {
      foreach(teamplayer in teamplayers) {
        teamplayer weaponrank::addweaponrankxpmultiplier(xpmultiplier, "battle_royale_doublexp_crate");
      }
    }
  } else {
    affectedplayers = [player];

    if(level.var_a96adc48a346553a.var_e3fc4a7818ad9104) {
      player rank::addrankxpmultiplier(xpmultiplier, "battle_royale_doublexp_crate");
    }

    if(level.var_a96adc48a346553a.var_8514f1e6e7596d6a) {
      player weaponrank::addweaponrankxpmultiplier(xpmultiplier, "battle_royale_doublexp_crate");
    }
  }

  player function_c3d0b1a7e5cdbd06();
  level.var_a96adc48a346553a.dlogdata["nbOfCratesUsed"] = level.var_a96adc48a346553a.dlogdata["nbOfCratesUsed"] + 1;

  if(player function_6f7f85fc3dddde8()) {
    level thread br_public::brleaderdialog("dbxp_active", undefined, affectedplayers, 1, 1, undefined);

    if(!level.var_a96adc48a346553a.var_8c9bdd93eba13810) {
      return;
    }

    foreach(affectedplayer in affectedplayers) {
      if(level.var_a96adc48a346553a.var_e3fc4a7818ad9104) {
        affectedplayer hud_message::showsplash("event_double_xp", undefined, self);
      }

      if(level.var_a96adc48a346553a.var_8514f1e6e7596d6a) {
        affectedplayer hud_message::showsplash("event_double_weapon_xp", undefined, self);
      }
    }

    return;
  }

  lower_message::setlowermessageomnvar("doublexp_crate_already_used", undefined, 5);
}

function function_6f7f85fc3dddde8() {
  player = self;
  var_39f0cd66322f9c6b = level.var_a96adc48a346553a.var_f358ba80826a9f86 ? player.team : player;

  if(arraycontains(level.var_a96adc48a346553a.var_4a0271ed43846837, var_39f0cd66322f9c6b)) {
    return false;
  }

  level.var_a96adc48a346553a.var_4a0271ed43846837[level.var_a96adc48a346553a.var_4a0271ed43846837.size] = var_39f0cd66322f9c6b;
  return true;
}

function function_c89e81ddd3e36b3b() {
  xpreward = level.var_a96adc48a346553a.var_1ca2aee1bb5b6f3c[0];

  if(level.br_circle.circleindex >= 0) {
    index = int(min(level.br_circle.circleindex, level.var_a96adc48a346553a.var_1ca2aee1bb5b6f3c.size - 1));
    xpreward = level.var_a96adc48a346553a.var_1ca2aee1bb5b6f3c[index];
  }

  points::doscoreevent(#"br_pe_doublexp_crate_captured", undefined, xpreward);
}

function function_af1b0f0759f33540() {
  if(isDefined(level.var_a96adc48a346553a.dlogdata)) {
    return;
  }

  level.var_a96adc48a346553a.dlogdata = [];
  level.var_a96adc48a346553a.dlogdata["nbOfCratesDropped"] = 0;
  level.var_a96adc48a346553a.dlogdata["nbOfCratesUsed"] = 0;
  thread function_e209358b028ad7b8();
}

function function_e209358b028ad7b8() {
  level waittill(#"game_ended");
  dlog_recordevent("dlog_event_doublexp_crate_match_event", ["nb_of_crates_dropped", level.var_a96adc48a346553a.dlogdata["nbOfCratesDropped"], "nb_of_crates_used", level.var_a96adc48a346553a.dlogdata["nbOfCratesUsed"], "crate_benefits_entire_team", level.var_a96adc48a346553a.var_f358ba80826a9f86]);
}

function function_c3d0b1a7e5cdbd06() {
  circleindex = 0;

  if(level.br_circle.circleindex >= 0) {
    circleindex = level.br_circle.circleindex;
  }

  self dlog_recordplayerevent("dlog_event_doublexp_crate_participation", ["player_x", self.origin[0], "player_y", self.origin[1], "player_z", self.origin[2], "team", self.team, "circle_index", circleindex]);
}

function __debug() {}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x7d>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8f>", "<dev string:x99>", &function_8bbf4588d01d582d);
  devgui::function_77df7fe7dd273e10();
}

function function_8bbf4588d01d582d() {
  level thread br_publicevents::function_3cacd19bcd0bc75b(%"doublexp_crate");
}

# /