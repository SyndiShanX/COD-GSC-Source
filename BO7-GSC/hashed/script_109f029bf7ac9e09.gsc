/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_109f029bf7ac9e09.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\gametypes\br_jugg_common;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;

#namespace br_publicevent_juggernaut;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"juggernaut", &init);
}

function init(eventinfo) {
  eventinfo.activatefunc = &activatefunc;
  eventinfo.waitfunc = &waitfunc;
  eventinfo.postinitfunc = &postinitfunc;
}

function postinitfunc() {
  game["dialog"]["public_events_juggernaut_start"] = "public_events_juggernaut_start";
  dropondeath = getdvarint(@ "hash_584aebd3a63695f9", 0);
  br_jugg_common::init_br_jugg_setting("drop_on_death", dropondeath, "public_event");
}

function waitfunc() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  eventstarttime = calculateeventstarttime();
  wait eventstarttime;
}

function activatefunc() {
  var_419250dda2338c55 = br_jugg_common::getnumdrops();
  level.juggdroplocations = utility::array_randomize(level.juggdroplocations);
  droplocations = br_jugg_common::showdroplocations(var_419250dda2338c55, 0);
  br_public::brleaderdialog("public_events_juggernaut_start");
  level br_jugg_common::startdeliveries(droplocations, "public_event");
  waitforallcrates();
}

function waitforallcrates() {
  while(true) {
    wait 1;
    cratefound = 0;

    foreach(crate in level.c130successfulairdrops) {
      if(crate.cratetype == "battle_royale_juggernaut") {
        cratefound = 1;
        break;
      }
    }

    if(!cratefound) {
      break;
    }
  }
}

function calculateeventstarttime() {
  minstarttime = getdvarfloat(@ "hash_68fdb38445cbed05", 795);
  maxstarttime = getdvarfloat(@ "hash_6920bd8445f24abb", 1110);

  if(maxstarttime > minstarttime) {
    return randomfloatrange(minstarttime, maxstarttime);
  }

  return minstarttime;
}