/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3906a90bec88bccf.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_publicevents.gsc;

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