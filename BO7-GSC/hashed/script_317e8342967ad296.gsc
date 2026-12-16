/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_317e8342967ad296.gsc
**********************************************/

#using scripts\mp\supers\supers.gsc;
#using scripts\common\callbacks;
#using scripts\mp\supers;
#using scripts\mp\utility\points;

#namespace namespace_ff2f9ea851bf58fd;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  staticdata = level.superglobals.staticsuperdata["super_annihilator"];

  if(!isDefined(staticdata)) {
    return;
  }

  bundle = staticdata.bundle;

  if(!isDefined(bundle)) {
    return;
  }

  level callback::add(#"on_ai_killed", &function_dc09e88dc727432d);
  level callback::add(#"player_death", &function_dc09e88dc727432d);
  supers_mp::function_48aaa60b2ce7b8a1("super_annihilator", undefined, undefined, &begin_use, &function_42b8ffb39222aa83);
}

function begin_use() {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_annihilator");

  if(!isDefined(bundle)) {
    assertmsg("<dev string:x24>");
    return false;
  }

  if(bundle.var_8b9eade13fbfb044 && !callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  thread function_81dec571c9ccd00a(bundle);
  return true;
}

function function_42b8ffb39222aa83(fromdeath, attacker) {
  if(callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }

  if(fromdeath) {
    return;
  }

  self notify(#"hash_213272e0ad058422");
  function_f115db87963d3c01();
  function_a48df92f1510a6aa();
}

function private cancel(params) {
  supers_mp::reducesuperusepercent(1);
}

function private function_a48df92f1510a6aa() {
  if(self isonladder()) {
    currentweapon = self getcurrentweapon();
    self setweaponammostock(currentweapon, 0);
    self setweaponammoclip(currentweapon, 0);
  }
}

function private function_f115db87963d3c01() {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_annihilator");

  if(isDefined(bundle.var_5d7006fb6c782ce2)) {
    weapon = self getcurrentweapon();
    thread points::doscoreevent(bundle.var_5d7006fb6c782ce2, weapon);
  }
}

function private function_dc09e88dc727432d(params) {
  attacker = params.eattacker ?? params.attacker;

  if(!isDefined(attacker)) {
    return;
  }

  attacker notify(#"annihilator_kill");
}

function private function_81dec571c9ccd00a(bundle) {
  self endon(#"hash_213272e0ad058422");
  self endon(#"death_or_disconnect");

  if(!isDefined(bundle.eliminationscoreevent)) {
    return;
  }

  while(true) {
    self waittill(#"annihilator_kill");
    weapon = self getcurrentweapon();
    thread points::doscoreevent(bundle.eliminationscoreevent, weapon);
  }
}