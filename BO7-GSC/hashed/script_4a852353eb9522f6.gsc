/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a852353eb9522f6.gsc
**********************************************/

#using scripts\mp\armor;

#namespace ftue_armorplate;

function function_7d089489f61c1716(player, position, pickedcallback) {
  var_78e7416ea6080fad = function_6191995d63b2053c(player);
  item = function_278dc864ee00dcdf(position, (0, 0, 0), player);
  player thread function_b922ef0b941a4b5(var_78e7416ea6080fad, pickedcallback);
  return item;
}

function private function_6191995d63b2053c(player) {
  count = player armor::function_22290101992e4874();
  return count;
}

function private function_278dc864ee00dcdf(position, rotation, player) {
  item = spawnscriptable("brloot_armor_plate", position, rotation, undefined, 0);

  if(!isDefined(item)) {
    return;
  }

  function_ee57abb0b2a74452(item);
  item.count = 1;
  return item;
}

function private function_ee57abb0b2a74452(instance) {
  assert(isDefined(level.br_pickups), "<dev string:x24>");
  assert(isDefined(level.br_pickups.scriptables), "<dev string:x6c>");
  assert(!isDefined(instance.brpickupscriptableid), "<dev string:xaf>");
  id = level.br_pickups.scriptablescurid;
  instance.brpickupscriptableid = id;
  level.br_pickups.scriptables[id] = instance;
  level.br_pickups.scriptablescurid++;
}

function private function_b922ef0b941a4b5(var_299f220557bb499f, pickedcallback) {
  self endon(#"death_or_disconnect");
  currentvalue = function_6191995d63b2053c(self);

  while(var_299f220557bb499f == currentvalue) {
    currentvalue = function_6191995d63b2053c(self);

    if(currentvalue < var_299f220557bb499f) {
      var_299f220557bb499f = currentvalue;
    }

    waitframe();
  }

  self[[pickedcallback]]();
}

function function_91df8a090f98b63e(player, equipcallback) {
  var_26b7bc3757e3050c = player.armorhealth;
  player thread function_5dcb92ced3904f82(var_26b7bc3757e3050c, equipcallback);
}

function private function_5dcb92ced3904f82(var_cc547dc02353c9b2, equipcallback) {
  self endon(#"death_or_disconnect");

  while(var_cc547dc02353c9b2 == self.armorhealth) {
    waitframe();

    if(self.armorhealth < var_cc547dc02353c9b2) {
      var_cc547dc02353c9b2 = self.armorhealth;
    }
  }

  self[[equipcallback]]();
}