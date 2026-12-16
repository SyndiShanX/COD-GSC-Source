/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_339359e34f4cecc5.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\laststand;

#namespace namespace_3824b369390b1788;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"off_the_floor", &init);
}

function init() {
  utility::registersharedfunc(#"off_the_floor", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"off_the_floor", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"off_the_floor", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  callback::add(#"on_ai_killed", &function_27e23881e5a37b5c);
  callback::add(#"player_death", &function_27e23881e5a37b5c);
  level callback::add("on_turned", &function_5c7fbb8348a0dae8);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_f88792822b66dfd1) {
    var_337abaf6a67108d0.var_e84c6fbc71700d65 = var_337abaf6a67108d0.var_f88792822b66dfd1 * 1000;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(!callback::exists(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455));
  assert(!callback::exists(#"player_laststand", &function_b1a70274e9508a18));
  callback::add(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455);
  callback::add(#"player_laststand", &function_b1a70274e9508a18);
  self.var_f7ba809236b4e633 = {
    #currentcooldown: undefined, #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_27e23881e5a37b5c(params) {
  owner = function_3bbf335229c110a7(params);

  if(!owner.var_f7ba809236b4e633) {
    return;
  }

  owner function_8650bbd7e3299518();
}

function private function_3bbf335229c110a7(params) {
  attacker = params.attacker ?? params.eattacker;
  inflictor = params.inflictor ?? params.einflictor;
  owner = function_247898eaf3e1709f(attacker);

  if(owner) {
    return owner;
  }

  return function_247898eaf3e1709f(inflictor);
}

function private function_247898eaf3e1709f(entity) {
  if(!entity) {
    return;
  }

  if(isPlayer(entity)) {
    return entity;
  }

  if(isPlayer(entity.var_bd22ba6c600a23a3)) {
    return entity.var_bd22ba6c600a23a3;
  }

  if(isPlayer(entity.var_fb2e0070ae6f04e4)) {
    return entity.var_fb2e0070ae6f04e4;
  }

  if(isPlayer(entity.owner)) {
    return entity.owner;
  }
}

function private function_5c7fbb8348a0dae8(params) {
  owner = function_247898eaf3e1709f(self);

  if(!owner.var_f7ba809236b4e633) {
    return;
  }

  owner function_8650bbd7e3299518();
}

function private function_8650bbd7e3299518() {
  var_da55798eb12048a0 = self.var_f7ba809236b4e633;
  bundle = var_da55798eb12048a0.bundle;
  curr_time = gettime();
  var_f24cb827ddded220 = var_da55798eb12048a0.currentcooldown && curr_time < var_da55798eb12048a0.currentcooldown;
  can_use = self.inlaststand && !var_f24cb827ddded220;

  if(can_use) {
    if(bundle.var_e84c6fbc71700d65) {
      var_da55798eb12048a0.currentcooldown = curr_time + bundle.var_e84c6fbc71700d65;
    }

    laststand::exit("last_stand_revived_skill_off_the_floor", self);
    utility::function_7c10ea82c1e305b8(#"off_the_floor_fx", "on_skill_activation");
  }
}

function private function_b1a70274e9508a18(params) {
  self endon(#"last_stand_exit", #"death_or_disconnect");
  var_da55798eb12048a0 = self.var_f7ba809236b4e633;

  while(true) {
    curr_time = gettime();
    var_f24cb827ddded220 = var_da55798eb12048a0.currentcooldown && curr_time < var_da55798eb12048a0.currentcooldown;

    if(!var_f24cb827ddded220) {
      utility::function_7c10ea82c1e305b8(#"off_the_floor_fx", "on_enter_laststand");
      break;
    }

    wait 0.1;
  }
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  assert(callback::exists(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455));
  assert(callback::exists(#"player_laststand", &function_b1a70274e9508a18));
  callback::remove(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455);
  callback::remove(#"player_laststand", &function_b1a70274e9508a18);
  utility::function_32b24db3127bff40(#"off_the_floor_fx", "off");
  self.var_f7ba809236b4e633 = undefined;
}

function private function_b0f8cce4da821455(params) {
  wait 0.5;
  utility::function_32b24db3127bff40(#"off_the_floor_fx", "off");
}