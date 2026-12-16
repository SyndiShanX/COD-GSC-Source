/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_publicevent_stronghold.gsc
*****************************************************************/

#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\common\utility;

#namespace br_publicevent_stronghold;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"stronghold", &init);
}

function init(eventinfo) {
  eventinfo.activatefunc = &activatefunc;
  eventinfo.waitfunc = &waitfunc;
  eventinfo.postinitfunc = &postinitfunc;
}

function postinitfunc() {
  level thread function_682fa801c14552e1();
}

function function_682fa801c14552e1() {
  level endon(#"hash_beb440716948e1b5");
  level utility::waittill_any("br_pe_start", "br_pe_no_event");
  level.var_dc1822b9f253703a = 0;
  level notify(#"hash_beb440716948e1b5");
}

function waitfunc() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  waittime = getdvarfloat(@ "hash_ea37831ad1304a1c", 0);
  wait waittime;
}

function activatefunc() {
  level endon(#"game_ended");
  level notify(#"hash_beb440716948e1b5");
}