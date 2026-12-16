/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_20c3965bcda8cb95.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\supers;

#namespace death_machine;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  staticdata = level.superglobals.staticsuperdata["super_death_machine"];

  if(!isDefined(staticdata)) {
    return;
  }

  bundle = staticdata.bundle;

  if(!isDefined(bundle)) {
    assertmsg("<dev string:x24>");
    return;
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_death_machine", undefined, undefined, &begin_use);
}

function private begin_use() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_death_machine");

  if(!isDefined(bundle)) {
    assertmsg("<dev string:x4d>");
    return false;
  }

  if(callback::exists_any(#"hash_34359c7af19bbedd")) {
    callback::callback(#"hash_34359c7af19bbedd");
  }

  return true;
}