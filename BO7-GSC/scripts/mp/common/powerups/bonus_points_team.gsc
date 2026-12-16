/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\bonus_points_team.gsc
************************************************************/

#using scripts\common\powerups;
#using scripts\mp\common\powerups\powerups;

#namespace bonus_points_team;

function autoexec main() {
  function_1a7c8014ec88f272();
}

function function_1a7c8014ec88f272() {
  powerups::register_powerup("bonus_points_team", &function_2573d588b375457e);
}

function function_2573d588b375457e(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in a_players) {
    player function_40d8b450be1aedf();
    player thread namespace_567218689409ed7a::function_52318afc13635e7c(str_powerup);
  }

  level notify(#"hash_80f62915bea5fe1");
}

function function_40d8b450be1aedf() {
  root = powerups::function_8ee77fc699f9d8c3();
  self[[root.var_f7fa4db43a2eba8e]](#"powerup_bonus_points_team");
  self notify(#"hash_c9551d9bde7b57ec");
}