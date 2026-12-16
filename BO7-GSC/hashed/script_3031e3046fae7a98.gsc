/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3031e3046fae7a98.gsc
**********************************************/

#using scripts\mp\common\equipment\support_box.gsc;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;

#namespace armor_box_mp;

function autoexec main() {
  utility::registersharedfunc("armor_drop", #"init", &init);
}

function init() {
  level.onarmorboxusedbyplayer = &onarmorboxusedbyplayer;
}

function onarmorboxusedbyplayer(player) {
  armoramount = getdvarint(@ "hash_796878180a8e250", 4);

  if(isDefined(player.equipment) && !isDefined(player.equipment["health"])) {
    player.equipment["health"] = level.armorref ?? "equip_armorplate";
  }

  player equipment_mp::incrementequipmentslotammo("health", armoramount);
  player damagefeedback::hudicontype("br_armor");
  support_box::supportbox_playusesound(player);
  thread support_box::supportbox_onplayeruseanim();
  return true;
}