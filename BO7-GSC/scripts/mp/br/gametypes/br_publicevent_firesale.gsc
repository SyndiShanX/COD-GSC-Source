/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_publicevent_firesale.gsc
***************************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using script_354b7d73ef5d4ead;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\callbacks;
#using scripts\mp\hud_util;

#namespace br_publicevent_firesale;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"firesale", &init);
}

function init(eventinfo) {
  eventinfo.canactivatefunc = &canactivatefunc;
  eventinfo.activatefunc = &activatefunc;
  eventinfo.waitfunc = &waitfunc;
  eventinfo.postinitfunc = &postinitfunc;
}

function postinitfunc() {
  game["dialog"]["public_events_firesale_start"] = "pblc_wzan_frsc";
  game["dialog"]["public_events_firesale_end"] = "pblc_wzan_frsn";
}

function canactivatefunc() {
  if(!isDefined(level.var_797b14a7ea4df55)) {
    return false;
  }

  if(isDefined(level.br_circle) && level.br_circle.circleindex <= 1) {
    return true;
  }

  return level.var_4ace53e164079136.var_fc040a52119313ae >= 1;
}

function waitfunc() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  eventstarttime = calculateeventstarttime();
  wait eventstarttime;
}

function activatefunc() {
  level endon(#"game_ended");
  br_publicevents::showsplashtoall("br_pe_firesale_start");
  br_public::brleaderdialog("public_events_firesale_start", undefined, undefined, undefined, 1.5);
  setomnvar("ui_minimap_pulse", 1);
  setomnvar("ui_publicevent_timer_type", 1);
  callback::callback(#"hash_dd36ab548337dd9a", {
    #objectivestate: "firesale"});
  eventduration = getduration();
  eventendtime = gettime() + eventduration * 1000;
  setomnvar("ui_publicevent_timer", eventendtime);

  if(isDefined(level.var_65f58b7fd405d30b)) {
    [[level.var_65f58b7fd405d30b]]();
  }

  level notify(#"public_event_firesale_start");
  thread function_bb2df381fb948e27(1);
  wait eventduration;

  if(isDefined(level.var_3317f1328e7e9df3)) {
    [[level.var_3317f1328e7e9df3]]();
  }

  br_publicevents::function_a1af4e372c2ecc3(%"firesale");
  level notify(#"public_event_firesale_end");
  thread function_bb2df381fb948e27(0);
  hud_util::showsplashtoall("br_pe_firesale_end");
  br_public::brleaderdialog("public_events_firesale_end", undefined, undefined, undefined, 1.5);
  callback::callback(#"hash_dd36ab548337dd9a", {
    #objectivestate: "active"});
  setomnvar("ui_minimap_pulse", 0);
  setomnvar("ui_publicevent_timer_type", 0);
}

function getduration() {
  eventduration = getdvarfloat(@ "scr_br_pe_firesale_duration", 90);
  var_c4da41271aab0252 = isDefined(level.br_circle) && isDefined(level.br_circle.circleindex) && level.br_circle.circleindex != -1;
  var_f1e0b0886a766c4a = getdvarint(@ "hash_cc7fed1c42605966", 1) == 1;

  if(var_f1e0b0886a766c4a && var_c4da41271aab0252) {
    eventduration = min(eventduration, br_circle::function_f30ad5eda1a16d44());
  }

  var_a4461e5fad29a954 = getdvarint(@ "hash_18c9ea0970a9d3aa", 0) == 1;

  if(var_a4461e5fad29a954 && var_c4da41271aab0252) {
    eventduration = br_circle::function_f30ad5eda1a16d44();
  }

  minduration = getdvarfloat(@ "scr_br_pe_firesale_minduration", 15);
  eventduration = max(eventduration, minduration);
  return eventduration;
}

function calculateeventstarttime() {
  minstarttime = getdvarfloat(@ "scr_br_pe_firesale_starttime_min", 795);
  maxstarttime = getdvarfloat(@ "scr_br_pe_firesale_starttime_max", 1110);

  if(maxstarttime > minstarttime) {
    return randomfloatrange(minstarttime, maxstarttime);
  }

  return minstarttime;
}

function function_bb2df381fb948e27(var_857bf761b49369df) {
  level endon(#"game_ended");
  count = 0;

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(var_857bf761b49369df) {
      namespace_c1eb57f703cec4be::function_8c37d124818e1233(player, "publicevent");
    } else {
      namespace_c1eb57f703cec4be::function_a81ff2dd91265e8(player, "publicevent");
    }

    count++;

    if(count >= 20) {
      count = 0;
      waitframe();
    }
  }
}