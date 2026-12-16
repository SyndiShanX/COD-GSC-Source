/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_49a803423e9b3350.gsc
**********************************************/

#using scripts\mp\gametypes\br_publicevents;

#namespace br_publicevent_bombardment;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"bombardment", &init);
}

function init(eventinfo) {
  eventinfo.waitfunc = &waitfunc;
  eventinfo.activatefunc = &activatefunc;
}

function validatefunc() {
  return false;
}

function waitfunc() {
  level endon(#"hash_fe9bf143a3491002");
}

function activatefunc() {}