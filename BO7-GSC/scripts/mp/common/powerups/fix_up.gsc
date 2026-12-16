/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\fix_up.gsc
*************************************************/

#using scripts\common\powerups;

#namespace fix_up;

function autoexec main() {
  function_dcffeda209cc75f8();
}

function function_dcffeda209cc75f8() {
  powerups::register_powerup("fix_up", &function_5e388612634cae44);
}

function function_5e388612634cae44(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);
  root = powerups::function_8ee77fc699f9d8c3();
  fix_up = root.powerups[str_powerup];
  function_a303641d6f492b46(fix_up, a_players);
}

function function_a303641d6f492b46(fix_up, a_players) {
  if(!isDefined(level.sharedfuncs[#"powerups"][#"hash_e7549e3ca545d5cd"])) {
    return;
  }

  foreach(player in a_players) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"powerups"][#"hash_e7549e3ca545d5cd"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      player[[var_32dbca3143d9c4a5]]();
    }
  }
}