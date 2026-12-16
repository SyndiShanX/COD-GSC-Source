/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_280045197f0e405e.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\system;

#namespace namespace_9843df8802e465bd;

function private autoexec __init__system__() {
  system::register(#"hash_a38227944d70d472", undefined, undefined, &init);
}

function private init() {
  var_548b70c67b228f1c = level.gametypebundle.var_e46abc2387a838ba;

  if(!isDefined(var_548b70c67b228f1c) || var_548b70c67b228f1c == "") {
    return;
  }

  function_dd84d5b492c2c32d(var_548b70c67b228f1c);
}

function private function_dd84d5b492c2c32d(var_548b70c67b228f1c) {
  var_6cad65724359c57b = getscriptbundle(var_548b70c67b228f1c);

  if(!isDefined(var_6cad65724359c57b)) {
    assertmsg("<dev string:x24>" + var_548b70c67b228f1c);
    return;
  }

  level endon(#"game_ended");

  while(true) {
    level waittill(#"br_circle_set");
    function_971b4b137e5a6f4d(var_6cad65724359c57b);
  }
}

function private function_971b4b137e5a6f4d(var_6cad65724359c57b) {
  circle_index = br_circle::function_2b56c0c1d9436a89();
  assert(circle_index < var_6cad65724359c57b.var_c4dae2ba7dbff414.size);
  var_44adbd6643289cab = var_6cad65724359c57b.var_c4dae2ba7dbff414[circle_index];

  foreach(tag in var_44adbd6643289cab.var_22af3d2fa2b20c15) {
    function_a25acb62ddab20e2(tag.name, 1);
  }

  foreach(tag in var_44adbd6643289cab.var_f7f4aa934e88715a) {
    function_a25acb62ddab20e2(tag.name, 0);
  }
}