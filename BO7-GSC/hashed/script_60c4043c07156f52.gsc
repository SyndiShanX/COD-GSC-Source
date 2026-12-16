/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_60c4043c07156f52.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\loot\common_item;

#namespace namespace_700b79b330c99c87;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"take_back", &init);
}

function init() {
  utility::registersharedfunc(#"take_back", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"take_back", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"hash_bc34a094578a56b7", &function_93e73bd1cec7b7d8);
  level callback::add(#"killstreak_activated", &function_ff4866dd53769f06);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"take_back"][rarity];
  self.var_1af4574aa970c10 = {
    #var_1625848edd1ff873: var_337abaf6a67108d0.var_c4fcbbb43c405925, #var_c8f68583795e4920: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_2678fea872169ebf, "takeBackLowerChance is not defined in skill_take_back bundle"), #var_da40474b40678d1a: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_9208a70846fd9def, "takeBackLowerProbabilityTimerDuration is not defined in skill_take_back bundle"), #amount: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_d64c5015353218e, "takeBackAmount is not defined in skill_take_back bundle"), #var_9282e039c62e71f1: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_f61d2028c7d21fe8, "takeBackKillstreakChance is not defined in skill_take_back bundle"), #var_e79a7597f50e6237: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_be63fce0f9d4213a, "takeBackEquipmentChance is not defined in skill_take_back bundle")
  };

  if(self.var_1af4574aa970c10.var_1625848edd1ff873) {
    assert(!callback::exists(#"player_item_pickup", &function_1795214a928c3bc7));
    callback::add(#"player_item_pickup", &function_1795214a928c3bc7);

    if(!isDefined(self.var_3904c5fa8d957527)) {
      self.var_3904c5fa8d957527 = 0;
    }
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  if(self.var_1af4574aa970c10.var_1625848edd1ff873) {
    assert(callback::exists(#"player_item_pickup", &function_1795214a928c3bc7));
    callback::remove(#"player_item_pickup", &function_1795214a928c3bc7);
  }

  self.var_1af4574aa970c10 = undefined;
}

function private function_93e73bd1cec7b7d8(params) {
  var_ad68e0de2b9abab6 = self.var_1af4574aa970c10;

  if(!var_ad68e0de2b9abab6 || !params.ref) {
    return;
  }

  if(!function_4077834e56045ca7(var_ad68e0de2b9abab6, var_ad68e0de2b9abab6.var_e79a7597f50e6237)) {
    return;
  }

  equipment_mp::incrementequipmentammo(params.ref, var_ad68e0de2b9abab6.amount);
}

function private function_ff4866dd53769f06(params) {
  var_ad68e0de2b9abab6 = self.var_1af4574aa970c10;

  if(!var_ad68e0de2b9abab6 || !params.streakslot) {
    return;
  }

  if(self.var_3904c5fa8d957527 >= var_ad68e0de2b9abab6.var_1625848edd1ff873 || !function_4077834e56045ca7(var_ad68e0de2b9abab6, var_ad68e0de2b9abab6.var_9282e039c62e71f1)) {
    return;
  }

  self.var_3904c5fa8d957527++;
  killstreaks::awardkillstreak(params.streakitem.streakname, #"take_back", undefined, undefined, undefined, params.streakslot);
}

function private function_4077834e56045ca7(var_ad68e0de2b9abab6, base_chance) {
  chance = var_ad68e0de2b9abab6.var_c53b842df3d8151e ? var_ad68e0de2b9abab6.var_c8f68583795e4920 : base_chance;

  if(!utility::percent_chance(chance)) {
    return false;
  }

  if(!var_ad68e0de2b9abab6.var_c53b842df3d8151e) {
    thread function_729024249facadde(var_ad68e0de2b9abab6);
  }

  return true;
}

function private function_729024249facadde(var_ad68e0de2b9abab6) {
  self notify("348f3f2a22b08c5e");
  self endon("348f3f2a22b08c5e");
  self endon(#"hash_a35808f532d8b26c");
  var_ad68e0de2b9abab6.var_c53b842df3d8151e = 1;
  wait var_ad68e0de2b9abab6.var_da40474b40678d1a;
  self.var_1af4574aa970c10.var_c53b842df3d8151e = 0;
}

function private function_1795214a928c3bc7(params) {
  item_type = common_item::function_16e8c106491eeaca(params.itembundle);

  if(item_type == "killstreak") {
    self.var_3904c5fa8d957527 = 0;
  }
}