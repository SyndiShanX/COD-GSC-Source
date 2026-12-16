/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\full_clock.gsc
*****************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\powerups;
#using scripts\common\utility;

#namespace full_clock;

function autoexec main() {
  if(getdvarint(@ "hash_a8a1c3f248fabf7b", 0)) {
    return;
  }

  function_78b8f54948c9feb1();
}

function function_78b8f54948c9feb1() {
  powerups::register_powerup("full_clock", &function_aec93d31fdc088bd, &function_bd1193ffe96734c3, &function_10ea51ee8ff1a4f5);
}

function function_aec93d31fdc088bd(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in a_players) {
    player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(str_powerup);
  }

  if(utility::issharedfuncdefined(#"hash_4276417a08cc3924", #"hash_1e1dba9bdc6f8b09")) {
    utility::callsharedfunc(#"hash_4276417a08cc3924", #"hash_1e1dba9bdc6f8b09");
    return;
  }
}

function function_bd1193ffe96734c3() {
  if(utility::issharedfuncdefined(#"hash_4276417a08cc3924", #"should_drop")) {
    return utility::callsharedfunc(#"hash_4276417a08cc3924", #"should_drop");
  }

  return 1;
}

function function_10ea51ee8ff1a4f5(chance, context) {
  if(utility::issharedfuncdefined(#"hash_4276417a08cc3924", #"hash_e4345b51bb8f8242")) {
    return utility::callsharedfunc(#"hash_4276417a08cc3924", #"hash_e4345b51bb8f8242", chance, context);
  }

  return chance;
}