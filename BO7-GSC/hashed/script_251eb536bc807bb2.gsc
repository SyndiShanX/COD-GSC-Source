/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_251eb536bc807bb2.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_6995a3eb7d571a9f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\equipment;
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

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_be63fce0f9d4213a, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_f61d2028c7d21fe8, "<dev string:x65>");
  assert(var_337abaf6a67108d0.var_d64c5015353218e, "<dev string:xa7>");
  assert(var_337abaf6a67108d0.var_9208a70846fd9def, "<dev string:xdf>");
  assert(var_337abaf6a67108d0.var_2678fea872169ebf, "<dev string:x12e>");
  self.var_e687acbcf45e7dc7 = {
    #var_71a643fcad6f7618: 0, #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_c4fcbbb43c405925) {
    assert(!callback::exists(#"player_item_pickup", &function_1795214a928c3bc7));
    callback::add(#"player_item_pickup", &function_1795214a928c3bc7);

    if(!isDefined(self.var_3904c5fa8d957527)) {
      self.var_3904c5fa8d957527 = 0;
    }
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_c4fcbbb43c405925) {
    assert(callback::exists(#"player_item_pickup", &function_1795214a928c3bc7));
    callback::remove(#"player_item_pickup", &function_1795214a928c3bc7);
  }

  self.var_e687acbcf45e7dc7 = undefined;
}

function private function_93e73bd1cec7b7d8(params) {
  bundle = self.var_e687acbcf45e7dc7.bundle;

  if(!bundle || !params.ref) {
    return;
  }

  if(!function_4077834e56045ca7(self.var_e687acbcf45e7dc7, bundle, bundle.var_be63fce0f9d4213a)) {
    return;
  }

  equipment_mp::incrementequipmentammo(params.ref, bundle.var_d64c5015353218e);
}

function private function_ff4866dd53769f06(params) {
  bundle = self.var_e687acbcf45e7dc7.bundle;

  if(!bundle || !params.streakslot) {
    return;
  }

  if(self.var_3904c5fa8d957527 >= bundle.var_c4fcbbb43c405925 || !function_4077834e56045ca7(self.var_e687acbcf45e7dc7, bundle, bundle.var_f61d2028c7d21fe8)) {
    return;
  }

  self.var_3904c5fa8d957527++;
  killstreaks::awardkillstreak(params.streakitem.streakname, #"take_back", undefined, undefined, undefined, params.streakslot);
}

function private function_4077834e56045ca7(var_da55798eb12048a0, bundle, base_chance) {
  chance = var_da55798eb12048a0.var_71a643fcad6f7618 ? bundle.var_2678fea872169ebf : base_chance;

  if(!utility::percent_chance(chance)) {
    return false;
  }

  if(!var_da55798eb12048a0.var_71a643fcad6f7618) {
    thread function_729024249facadde(var_da55798eb12048a0, bundle);
  }

  return true;
}

function private function_729024249facadde(var_da55798eb12048a0, bundle) {
  self notify(#"hash_348f3f2a22b08c5e");
  self endon(#"hash_348f3f2a22b08c5e");
  self endon(#"hash_a35808f532d8b26c");
  var_da55798eb12048a0.var_71a643fcad6f7618 = 1;
  wait bundle.var_9208a70846fd9def;
  var_da55798eb12048a0.var_71a643fcad6f7618 = 0;
}

function private function_1795214a928c3bc7(params) {
  item_type = common_item::function_16e8c106491eeaca(params.itembundle);

  if(item_type == "killstreak") {
    self.var_3904c5fa8d957527 = 0;
  }
}