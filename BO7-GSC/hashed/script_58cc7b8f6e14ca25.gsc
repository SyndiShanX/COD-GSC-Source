/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58cc7b8f6e14ca25.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\laststand;

#namespace namespace_3824b369390b1788;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"off_the_floor", &init);
}

function init() {
  utility::registersharedfunc(#"off_the_floor", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"off_the_floor", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  callback::add(#"on_ai_killed", &function_27e23881e5a37b5c);
  callback::add(#"player_death", &function_27e23881e5a37b5c);
  level callback::add("on_turned", &function_5c7fbb8348a0dae8);
}

function private function_9fa013dd9c4681cb(rarity) {
  assert(!callback::exists(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455));
  assert(!callback::exists(#"player_laststand", &function_b1a70274e9508a18));
  callback::add(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455);
  callback::add(#"player_laststand", &function_b1a70274e9508a18);
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"off_the_floor"][rarity];
  self.var_3824b369390b1788 = 1;
  self.var_645b946d1747ac18 = var_337abaf6a67108d0.var_f88792822b66dfd1;
  return true;
}

function private function_27e23881e5a37b5c(params) {
  attacker = params.attacker ?? params.eattacker;
  inflictor = params.inflictor ?? params.einflictor;

  if(!attacker.var_3824b369390b1788) {
    return;
  }

  if(inflictor != attacker) {
    return;
  }

  attacker function_8650bbd7e3299518();
}

function private function_5c7fbb8348a0dae8(params) {
  owner = self.var_bd22ba6c600a23a3;

  if(owner && !isPlayer(owner)) {
    return;
  }

  if(!owner.var_3824b369390b1788) {
    return;
  }

  owner function_8650bbd7e3299518();
}

function private function_8650bbd7e3299518() {
  curr_time = gettime();
  var_f24cb827ddded220 = self.var_55e67ab67595d3fa && curr_time < self.var_55e67ab67595d3fa;
  can_use = self.inlaststand && !var_f24cb827ddded220;

  if(can_use) {
    if(self.var_645b946d1747ac18) {
      self.var_55e67ab67595d3fa = curr_time + self.var_645b946d1747ac18 * 1000;
    }

    laststand::exit("last_stand_revived_skill_off_the_floor", self);
    utility::function_7c10ea82c1e305b8(#"hash_e880f59c93ccf1ca", "on_skill_activation");
  }
}

function private function_b1a70274e9508a18(params) {
  self endon(#"last_stand_exit", #"death_or_disconnect");

  while(true) {
    curr_time = gettime();
    var_f24cb827ddded220 = self.var_55e67ab67595d3fa && curr_time < self.var_55e67ab67595d3fa;

    if(!var_f24cb827ddded220) {
      utility::function_7c10ea82c1e305b8(#"hash_e880f59c93ccf1ca", "on_enter_laststand");
      break;
    }

    wait 0.1;
  }
}

function private function_c51f1692ecb73bfe() {
  assert(callback::exists(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455));
  assert(callback::exists(#"player_laststand", &function_b1a70274e9508a18));
  callback::remove(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455);
  callback::remove(#"player_laststand", &function_b1a70274e9508a18);
  utility::function_32b24db3127bff40(#"hash_e880f59c93ccf1ca", "off");
  self.var_3824b369390b1788 = undefined;
  self.var_645b946d1747ac18 = undefined;
  self.var_55e67ab67595d3fa = undefined;
}

function private function_b0f8cce4da821455(params) {
  wait 0.5;
  utility::function_32b24db3127bff40(#"hash_e880f59c93ccf1ca", "off");
}