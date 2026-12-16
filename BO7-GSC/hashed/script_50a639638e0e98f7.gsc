/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_50a639638e0e98f7.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_c43ccd41fe1b590b;

function ping(var_679495229502156d = 1200, var_cc65da0a3a4133b0 = 500, duration_ms = 1000) {
  player = self;
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");
  teams_nearby = utility::function_d6c8833c6628c415(player.origin, var_679495229502156d, var_cc65da0a3a4133b0, 0, player);

  if(teams_nearby.size <= 0) {
    return;
  }

  player function_7b4f73a93178f87d(6, teams_nearby, player, 1);
  waitframe();
  player function_71c7c5be98d11198(teams_nearby, duration_ms, 1);
  player function_7b4f73a93178f87d(6, teams_nearby, player, 0);
}