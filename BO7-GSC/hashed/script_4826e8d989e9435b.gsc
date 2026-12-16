/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4826e8d989e9435b.gsc
**********************************************/

#using scripts\mp\supers\supers.gsc;
#using script_f3a280c3232484d;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\equipment\claymore;
#using scripts\mp\supers;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\weapons;

#namespace namespace_4b1502c8e2b1856c;

function autoexec main() {
  utility::registersharedfunc("equip_landmine", #"empapplied", &function_d5d1dd9e9993b1ab);
  utility::registersharedfunc("equip_landmine", #"empclear", &function_f31f3d8e2fea3ceb);
  utility::registersharedfunc("equip_landmine", #"hash_b383a9b6a9ae6db1", &function_5605c31fd78cc188);
  utility::registersharedfunc("equip_landmine", #"getweaponname", &function_5b6708bc272c94c6);
  weapons::registerusedcallback("equip_landmine", &landmine::function_72e650c98b5fc3b8);
}

function function_d5d1dd9e9993b1ab(data) {
  if(function_6b6d8aea60b704cb()) {
    if(data.attacker) {
      data.attacker thread points::doscoreevent(#"hash_ae06df7368bd2eda");
    }

    function_9f51effe7e910d1e(data);
    return;
  }

  if(data.attacker) {
    data.attacker thread points::doscoreevent(#"disabled_at_mine");
  }

  function_2f55b81992e10d20(data);
}

function private function_6b6d8aea60b704cb() {
  if(self.issuper) {
    bundle = supers::function_5ffd3dfa9cc1e8de("super_landmine");
  } else {
    bundle = weapon::getequipmenttableinfo("equip_landmine");
  }

  return bundle.var_9f51effe7e910d1e ?? 1;
}

function private function_9f51effe7e910d1e(data) {
  attacker = data.attacker;
  self notify(#"hash_59d20f63d8740ef8", attacker);

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker equipment_mp::function_ada7da3083a6c593(self);
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback("");
  }

  thread landmine::function_c989c791608191d9(attacker);
}

function private function_2f55b81992e10d20(data) {
  self.isdisabled = 1;
  self setscriptablepartstate(#"empd", #"active", 0);
  self setscriptablepartstate(#"health_listener", #"off", 0);
}

function private function_f31f3d8e2fea3ceb(data) {
  self.isdisabled = 0;
  self setscriptablepartstate(#"empd", #"neutral", 0);
}

function private function_5605c31fd78cc188() {
  if(isent(self)) {
    linkedchildren = self getlinkedchildren();
  }

  if(isDefined(linkedchildren)) {
    foreach(child in linkedchildren) {
      if(isDefined(child) && child.equipmentref == "equip_claymore" && !child.exploding) {
        child thread claymore::claymore_destroy();
      }
    }
  }
}

function private function_5b6708bc272c94c6() {
  return supers_mp::getsuperweapon("super_landmine");
}