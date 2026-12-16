/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_e410f93342c3a97.gsc
*********************************************/

#using script_496824bf1de5dd83;
#using script_4a7080e904a6380e;
#using script_6276e85e5a96fa38;
#using scripts\common\callbacks;
#using scripts\common\system;

#namespace namespace_6fe3a397c3b7d913;

function private autoexec __init__system__() {
  system::register(#"hash_7ede477a0cd1cb5a", undefined, undefined, &postmain);
}

function private autoexec main() {
  var_8cd1c14d997fbe7f = bots_util::function_37a3a6193a454294();

  if(var_8cd1c14d997fbe7f == "bot_br_zonecontrol") {
    thread namespace_b341c2278b486727::function_2353ac3de7b0f1cb();
    function_fa83ea398d1275d0();
  }
}

function postmain() {
  if(!level.var_eed87bbca312c1a0) {
    return;
  }

  if(level.var_935a32375dac97bf) {
    return;
  }

  super_bot::function_71585fa0eb269a5f();
}

function function_fa83ea398d1275d0() {
  level.var_d87075686581c9fb = &function_aee0631d08a43e21;
  function_485408eb16f36216();
}

function private function_485408eb16f36216() {
  level.var_5c73e5b5f5a75461 = 1;
  level callback::add(#"hash_2eb0a1e942877ead", &function_58b37a1c49189ee4);
  level callback::add(#"hash_d280a4114456eaae", &function_4fedfe9a80a08f3b);
  level callback::add(#"hash_c7a132c7acf7744d", &function_e9f5296329518a45);
}

function private function_c34fa37ba69ffe13() {
  id = level.var_5c73e5b5f5a75461;
  level.var_5c73e5b5f5a75461++;
  return id;
}

function private function_58b37a1c49189ee4(params) {
  zone = params.zone;

  if(!zone.origin) {
    assertmsg("<dev string:x24>" + "<dev string:x57>");
    return;
  }

  zone.var_d19819ea631b9b6e = function_c34fa37ba69ffe13();
  zone.var_b19c804d817b1475 = 0;
  function_9cbc5c93a9133106(zone.var_d19819ea631b9b6e, zone.origin, zone.letter, zone.var_b19c804d817b1475);
}

function private function_4fedfe9a80a08f3b(params) {
  zone = params.zone;

  if(!isDefined(zone.var_d19819ea631b9b6e)) {
    assertmsg("<dev string:x75>" + "<dev string:xae>");
    return;
  }

  function_991d5f5af449f6ff(zone.var_d19819ea631b9b6e);
  zone.var_d19819ea631b9b6e = undefined;
  zone.var_b19c804d817b1475 = undefined;
}

function private function_e9f5296329518a45(params) {
  zone = params.zone;

  if(!isDefined(zone.var_d19819ea631b9b6e)) {
    assertmsg("<dev string:xd7>" + "<dev string:xae>");
    return;
  }

  hasplayers = zone.players.size > 0;

  if(hasplayers == zone.var_b19c804d817b1475) {
    return;
  }

  zone.var_b19c804d817b1475 = hasplayers;
  function_9cbc5c93a9133106(zone.var_d19819ea631b9b6e, zone.origin, zone.letter, zone.var_b19c804d817b1475);
}