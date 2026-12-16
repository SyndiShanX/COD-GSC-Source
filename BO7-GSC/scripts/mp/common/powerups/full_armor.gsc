/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\full_armor.gsc
*****************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace full_armor;

function autoexec main() {
  if(getdvarint(@ "hash_470805a9cd7bcb56", 0)) {
    return;
  }

  function_6e0d0d9f75502c8();
}

function function_6e0d0d9f75502c8() {
  powerups::register_powerup("full_armor", &function_84382f6df555f214, &function_5aecc7330586edee, &function_73b0c01f8e3a1d0e);
}

function function_5aecc7330586edee() {
  if(utility::issharedfuncdefined(#"powerup_full_armor", #"should_drop")) {
    return utility::callsharedfunc(#"powerup_full_armor", #"should_drop");
  }

  return 1;
}

function function_73b0c01f8e3a1d0e(chance, context) {
  if(utility::issharedfuncdefined(#"powerup_full_armor", #"hash_e4345b51bb8f8242")) {
    return utility::callsharedfunc(#"powerup_full_armor", #"hash_e4345b51bb8f8242", chance, context);
  }

  return chance;
}

function function_84382f6df555f214(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in a_players) {
    var_f7439ea00d6f2057 = isDefined(player.armorhealth) && player.maxarmorhealth > 0;

    if(var_f7439ea00d6f2057 && !player armor::function_58727dc0f7f004f2()) {
      player armor::repair_armor(player.maxarmorhealth);
    }

    if(var_f7439ea00d6f2057) {
      player armor::function_164c824617d7e8d7(player armor::function_db9ebf086f67fe92());
    }

    player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(str_powerup);
  }
}