/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_22d59566aca8c9ac.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_9026c87d57ac0cb1;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"equipment_charger", &init);
}

function init() {
  utility::registersharedfunc(#"equipment_charger", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"equipment_charger", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_a922cc2f0785df91, "<dev string:x24>");
  self.var_f6d5679991f653c5 = {
    #bundle: var_337abaf6a67108d0
  };
  assert(!callback::exists(#"player_item_pickup", &function_de45879b7dd577b0));
  callback::add(#"player_item_pickup", &function_de45879b7dd577b0);

  if(var_337abaf6a67108d0.var_cc7e15c8c26e12cc) {
    assert(!callback::exists(#"hash_fcba9f2f6c8d442d", &function_6cd74fa98bc8a795));
    callback::add(#"hash_fcba9f2f6c8d442d", &function_6cd74fa98bc8a795);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  assert(callback::exists(#"player_item_pickup", &function_de45879b7dd577b0));
  callback::remove(#"player_item_pickup", &function_de45879b7dd577b0);

  if(callback::exists(#"hash_fcba9f2f6c8d442d", &function_6cd74fa98bc8a795)) {
    callback::remove(#"hash_fcba9f2f6c8d442d", &function_6cd74fa98bc8a795);
  }

  self.var_f6d5679991f653c5 = undefined;
}

function private function_de45879b7dd577b0(params) {
  if(params.itembundlename != % "itemspawnentry:ob_sat_item_ammo") {
    return;
  }

  bundle = self.var_f6d5679991f653c5.bundle;

  if(!bundle) {
    return;
  }

  percent = bundle.var_a922cc2f0785df91;

  foreach(equip in self.pers["rechargeEquipment"]) {
    if(equip.var_28a3bd5452c712f1 > 0) {
      var_f9932ff4c5a76be8 = min(equip.rechargetime * percent, equip.var_28a3bd5452c712f1);
      equip.var_28a3bd5452c712f1 -= var_f9932ff4c5a76be8;
    }
  }
}

function private function_6cd74fa98bc8a795(params) {
  foreach(equip in self.pers["rechargeEquipment"]) {
    if(equip.var_28a3bd5452c712f1 > 0) {
      return true;
    }
  }

  return false;
}