/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_184e38c9b9ab9ebe.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_weapons.gsc;
#using scripts\common\utility;
#using scripts\mp\loot\common_item_ammo;

#namespace namespace_5ee4a959a21394b2;

function autoexec main() {
  if(getdvarint(@ "hash_5f4c8ff726eb8e87", 0) && !getdvarint(@ "hash_39efbbcf50eaa5", 0)) {
    init();
  }
}

function init() {
  utility::registersharedfunc(#"powerup_full_ammo", #"should_drop", &function_66646fcceb16b26f);
  utility::registersharedfunc(#"powerup_full_ammo", #"hash_e4345b51bb8f8242", &function_10ea51ee8ff1a4f5);
  utility::registersharedfunc(#"powerup_full_ammo", #"give_ammo", &function_cf46f312587658ee);
}

function function_66646fcceb16b26f() {
  return true;
}

function function_10ea51ee8ff1a4f5(chance, context) {
  player = context.player;
  weapons = player getweaponslistprimaries();

  if(weapons.size <= 0) {
    return 0;
  }

  sum = 0;
  count = 0;

  foreach(weap in weapons) {
    ammotype = br_weapons::br_ammo_type_for_weapon(weap);

    if(!isDefined(ammotype)) {
      continue;
    }

    maxstock = player item_ammo::function_9aecfd8b12f7ed0e(weap, ammotype);

    if(isDefined(maxstock)) {
      var_2e21092396969ed3 = utility::get_int_or_0(player.br_ammo[ammotype]) / maxstock;
      sum += var_2e21092396969ed3;
      count++;
    }
  }

  if(count == 0) {
    return 0;
  }

  var_fdbaea5443e355f7 = sum / count;

  if(var_fdbaea5443e355f7 >= 1) {
    return (chance * 0.25);
  }

  if(var_fdbaea5443e355f7 > 0.3) {
    return chance;
  }

  return chance * 2;
}

function function_cf46f312587658ee() {
  item_ammo::function_a530c73bf2e2b013(0, 0, 1);
}