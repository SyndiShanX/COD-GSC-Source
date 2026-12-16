/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26dc27d3bb7d1a6d.gsc
**********************************************/

#using scripts\mp\supers\supers.gsc;
#using scripts\common\callbacks;
#using scripts\mp\supers;
#using scripts\mp\utility\points;

#namespace namespace_857a1c256b2f9a0a;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  staticdata = level.superglobals.staticsuperdata["super_war_machine"];

  if(!isDefined(staticdata)) {
    return;
  }

  bundle = staticdata.bundle;

  if(!isDefined(bundle)) {
    return;
  }

  level callback::add(#"on_ai_killed", &function_dc09e88dc727432d);
  level callback::add(#"player_death", &function_dc09e88dc727432d);
  level callback::add(#"on_ai_damaged", &function_83a90447c587e683);
  level callback::add(#"player_damaged", &function_83a90447c587e683);
  supers_mp::function_48aaa60b2ce7b8a1("super_war_machine", undefined, undefined, &begin_use, &function_42b8ffb39222aa83);
}

function private begin_use() {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_war_machine");

  if(!isDefined(bundle)) {
    assertmsg("<dev string:x24>");
    return false;
  }

  if(bundle.var_8b9eade13fbfb044 && !callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  return true;
}

function private function_42b8ffb39222aa83(fromdeath, attacker) {
  if(callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }
}

function private cancel(params) {
  supers_mp::reducesuperusepercent(1);
}

function private function_69806271229f12d() {
  return supers_mp::issuperinuse() && self.super.staticdata.ref == "super_war_machine";
}

function private function_dc09e88dc727432d(params) {
  if(self.var_b6fba264632f0984 == "despawn") {
    return;
  }

  attacker = params.eattacker ?? params.attacker;

  if(!isDefined(attacker)) {
    return;
  }

  if(attacker function_69806271229f12d()) {
    function_da928222cad039de(attacker);
  }

  if(isDefined(self.var_da0c97317a0a57b)) {
    function_b9fc3d148ce3a531(attacker);
  }
}

function private function_da928222cad039de(attacker) {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_war_machine");

  if(isDefined(bundle.var_1f2a0131ac62b4e7)) {
    weapon = attacker getcurrentweapon();
    attacker thread points::doscoreevent(bundle.var_1f2a0131ac62b4e7, weapon);
  }
}

function private function_b9fc3d148ce3a531(attacker) {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_war_machine");

  if(isDefined(bundle.var_41741d567ff47fc8)) {
    foreach(damage_data in self.var_da0c97317a0a57b) {
      if(!isPlayer(damage_data.attacker)) {
        continue;
      }

      if(damage_data.attacker == attacker) {
        continue;
      }

      if(damage_data.time <= gettime()) {
        weapon = damage_data.attacker getcurrentweapon();
        damage_data.attacker thread points::doscoreevent(bundle.var_41741d567ff47fc8, weapon);
      }
    }
  }

  self.var_da0c97317a0a57b = undefined;
}

function private function_83a90447c587e683(params) {
  attacker = params.eattacker;

  if(!isalive(self) || !isDefined(attacker) || !attacker function_69806271229f12d()) {
    return;
  }

  bundle = supers::function_5ffd3dfa9cc1e8de("super_war_machine");
  function_d529c4a284e0d5b5(attacker, bundle);
}

function private function_d529c4a284e0d5b5(attacker, bundle) {
  var_9498b314b2b9a332 = function_b6f7be762ca19037(attacker) ?? {};
  var_9498b314b2b9a332.time = gettime() + (bundle.var_d62669dda39c4f01 ?? 5);

  if(!isDefined(var_9498b314b2b9a332.attacker)) {
    var_9498b314b2b9a332.attacker = attacker;

    if(!isDefined(self.var_da0c97317a0a57b)) {
      self.var_da0c97317a0a57b = [];
    }

    self.var_da0c97317a0a57b[self.var_da0c97317a0a57b.size] = var_9498b314b2b9a332;
  }
}

function private function_b6f7be762ca19037(attacker) {
  foreach(damage_data in self.var_da0c97317a0a57b) {
    if(damage_data.attacker == attacker) {
      return damage_data;
    }
  }
}