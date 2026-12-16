/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\armor_box_mp.gsc
*************************************************/

#using scripts\common\utility;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\equipment\support_box;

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