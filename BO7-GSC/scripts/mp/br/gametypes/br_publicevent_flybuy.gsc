/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_publicevent_flybuy.gsc
*************************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_deployable_kiosk.gsc;

#namespace br_publicevent_flybuy;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"flybuy", &init);
}

function init(eventinfo) {
  eventinfo.activatefunc = &activatefunc;
  eventinfo.waitfunc = &waitfunc;
  eventinfo.postinitfunc = &postinitfunc;
}

function postinitfunc() {
  game["dialog"]["flybuy_intro"] = "flyb_wzan_pest";
  game["dialog"]["flybuy_desc"] = "pblc_wzan_bsnv";
}

function waitfunc() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
}

function activatefunc() {
  level endon(#"game_ended");
  br_publicevents::showsplashtoall("br_pe_flybuy_start", "splash_list_br_pe_flybuy");
  br_public::brleaderdialog("flybuy_intro", 1, undefined, undefined, 1);
  function_b617bf4ccefcc34f();
  br_public::brleaderdialog("flybuy_desc", 1, undefined, undefined, 2.5);
}

function function_b617bf4ccefcc34f() {
  level endon(#"game_ended");

  if(level.circleclosing) {
    circleindex = level.br_circle.circleindex + 1;
  } else {
    circleindex = level.br_circle.circleindex;
  }

  circlecenter = level.br_level.br_circlecenters[circleindex];
  radius = level.br_level.br_circleradii[circleindex];
  count = getdvarint(@ "scr_spawn_flybuy_buystations_count", 6);
  step = 360 / count;
  yaw = 0;

  for(i = 0; i < count; i++) {
    randompoint = br_circle::getrandompointinboundscircle(circlecenter, radius, 0.25, 0.75, 1, 1, 1, undefined, yaw, yaw + step);
    yaw += step;
    br_deployable_kiosk::function_9e519e111860d00f(undefined, randompoint, 1);
  }
}