/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_gametype_juggernaut.gsc
***********************************************************/

#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\gametypes\br;
#using scripts\mp\gametypes\br_gametypes;
#using scripts\mp\gametypes\br_jugg_common;
#using scripts\mp\gametypes\br_pickups;
#using scripts\mp\gametypes\br_plunder;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\hud_message;
#using scripts\mp\utility\game_utility;

#namespace br_gametype_juggernaut;

function main() {
  level.var_dd10333ade220938 = &init;
  level.var_d26b0e3f803ec32f = &function_d26b0e3f803ec32f;
  br::main();
}

function init() {
  level thread brjugg_initfeatures();
  level thread brjugg_initpostmain();
  level thread brjugg_initdialog();
  level thread brjugg_initexternalfeatures();

  setdevdvarifuninitialized(@ "hash_3d449b3ce63e3ace", 1);
  setdevdvarifuninitialized(@ "hash_c090696117b74c62", 75);
  setdevdvarifuninitialized(@ "hash_305a549345046786", 10);
  setdevdvarifuninitialized(@ "hash_6033e70c81d4b924", 20);
  setdevdvarifuninitialized(@ "hash_53800bc3e7ab723d", 1);
  setDvar(@ "live_lobby_max_time", 0);
  setDvar(@ "scr_live_lobby", 1);
}

function brjugg_initfeatures() {
  if(getdvarint(@ "hash_a780a85e3b40baf0", 0) == 1) {
    br_gametypes::disablefeature(#"gulag");
    br_gametypes::disablefeature(#"dropbag");
    br_gametypes::disablefeature(#"onelife");
    br_gametypes::enablefeature(#"allowlatejoiners");
  }

  br_gametypes::disablefeature(#"plundersites");
  br_gametypes::enablefeature(#"tabletreplace");
}

function brjugg_initpostmain() {
  utility::registersharedfunc(#"gametype", #"playerwelcomesplashes", &brjugg_playerwelcomesplashes);
  waittillframeend();
  flags::gameflaginit("start_jugg_delivery", 0);
  level.ontimelimit = &brjugg_ontimelimit;
  utility::registersharedfunc(#"gametype", #"hash_e6d6845fcecb4257", &brjugg_oncrateactivate);
  utility::registersharedfunc(#"gametype", #"hash_db9e9fbfcdcfb4a1", &brjugg_oncrateuse);
  utility::registersharedfunc(#"gametype", #"hash_e1d2e49075bc408", &brjugg_oncratedestroy);
  utility::registersharedfunc(#"gametype", #"hash_17b5f6f5cf92da33", &brjugg_dropondeath);
  brjugg_cleanupents();
  level.validautoassignquests = [];
  level.validautoassignquests[0] = "assassination";
  level.validautoassignquests[1] = "domination";
  level.validautoassignquests[2] = "scavenger";
  level.startjuggdelivery = 0;
  level thread brjugg_managedeliveries();
}

function brjugg_initdialog() {
  wait 1;
  game["dialog"]["match_start"] = "gametype_juggernautroyale";
}

function function_d26b0e3f803ec32f(team) {
  return false;
}

function brjugg_cleanupents() {
  game_utility::removematchingents_bykey("delete_on_load", "targetname");
  game_utility::removematchingents_bymodel("door_prison_cell_metal_mp", 1);
  game_utility::removematchingents_bymodel("door_wooden_panel_mp_01", 1);
  game_utility::removematchingents_bymodel("me_electrical_box_street_01", 1);
}

function brjugg_initexternalfeatures() {}

function brjugg_playerwelcomesplashes(data) {
  self endon(#"disconnect");
  self waittill(#"spawned_player");
  wait 1;
  hud_message::showsplash("br_gametype_juggernaut_prematch_welcome");

  if(!self.infil_landing_done) {
    self waittill(#"hash_fe6807262d8f0a22");
  }

  wait 1;
  hud_message::showsplash("br_gametype_juggernaut_welcome");
  br_public::brleaderdialogplayer("primary_objective", self, 0);
}

function brjugg_ontimelimit() {
  if(isDefined(level.numendgame)) {
    level thread br::startendgame(1);
  }

  level.numendgame = undefined;
}

function brjugg_managedeliveries() {
  level endon(#"game_ended");

  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  utility::flag_wait("br_prematchEnded");

  if(level.mapname == "<dev string:x24>" && !isDefined(level.br_circle)) {
    level.br_circle = spawnStruct();
    level.br_circle.circleindex = 0;
  }

  level thread brjugg_watchstartnotify();
  level thread brjugg_watchtimerstart();
  initialdrop = 1;

  while(true) {
    juggenable = getdvarint(@ "hash_3d449b3ce63e3ace", 1);

    if(!juggenable) {
      waitframe();
      continue;
    }

    var_419250dda2338c55 = br_jugg_common::getnumdrops();

    if(level.numactivejuggdrops > 0) {
      var_419250dda2338c55 -= level.numactivejuggdrops;
    }

    level.juggdroplocations = utility::array_randomize(level.juggdroplocations);
    droplocations = br_jugg_common::showdroplocations(var_419250dda2338c55, initialdrop);

    while(!level.startjuggdelivery) {
      waitframe();
      continue;
    }

    initialdrop = 0;
    level thread br_jugg_common::startdeliveries(droplocations, "gametype_juggernaut");
    level waittill(#"hash_fe7061a104362637");

    if(isDefined(level.gulag) && level.gulag.shutdown) {
      break;
    }

    var_3db6cdad5f26a451 = getdvarint(@ "hash_6033e70c81d4b924", 20);
    wait var_3db6cdad5f26a451;
  }
}

function brjugg_watchstartnotify() {
  level endon(#"game_ended");
  flags::gameflagwait("start_jugg_delivery");
  level.startjuggdelivery = 1;
}

function brjugg_watchplayercounttostart(playercounttostart) {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"br_player_eliminated");
    var_edd79f5fcbe583af = br::getbrplayersnoteliminated();

    if(var_edd79f5fcbe583af.size <= playercounttostart) {
      flags::gameflagset("start_jugg_delivery");
      break;
    }
  }
}

function brjugg_watchtimerstart() {
  level endon(#"game_ended");
  var_3246309f19c9072a = getdvarint(@ "hash_305a549345046786", 10);
  wait var_3246309f19c9072a;
  flags::gameflagset("start_jugg_delivery");
}

function brjugg_oncrateactivate(initialactivation) {}

function brjugg_oncrateuse(player) {}

function brjugg_oncratedestroy(immediate) {
  level notify(#"hash_fe7061a104362637");
}

function brjugg_dropondeath(dropstruct) {
  level notify(#"hash_fe7061a104362637");
  br_plunder::dropplunderbyrarity(100, dropstruct);
  var_fb9514ea6bd7ddf4 = getdvarint(@ "hash_53800bc3e7ab723d", 1);

  if(var_fb9514ea6bd7ddf4) {
    br_pickups::dropbrweapon("brloot_weapon_lm_dblmg_lege", dropstruct);
  }
}