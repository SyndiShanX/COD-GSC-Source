/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_br.gsc
************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3d2770dc09c1243;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace bots_gametype_br;

function main() {
  if(mit::function_d154accecda01f06()) {
    mit::initialize();
    return;
  }

  if(game_utility::getgametype() == "plunder" && br_public::isdmzbotpracticematch()) {
    [[level.dmz_bot_callback_func]]();
  }
}

function function_e9a05f82a8577370() {
  self botsetflag("ignore_script_weapon", 1);
  self botsetflag("disable_search_look", 1);
  self function_fd0539a38d8fa649(3000);
}

function function_36d2209bdf00ce8f() {
  var_b04f0481f7df4c2a = level.br_ac130.origin;
  var_8420562b06b24326 = vectorNormalize(level.infilstruct.c130pathstruct.endpt - var_b04f0481f7df4c2a);
  var_b143c3687c779ed0 = (level.br_level.br_mapbounds[0][0] - var_b04f0481f7df4c2a[0]) / var_8420562b06b24326[0];
  var_b11fd9687c4f547a = (level.br_level.br_mapbounds[1][0] - var_b04f0481f7df4c2a[0]) / var_8420562b06b24326[0];
  var_3a1c2d7b783e89c5 = (level.br_level.br_mapbounds[0][1] - var_b04f0481f7df4c2a[1]) / var_8420562b06b24326[1];
  var_3a3f377b7864e77b = (level.br_level.br_mapbounds[1][1] - var_b04f0481f7df4c2a[1]) / var_8420562b06b24326[1];
  boundsdistances = [var_b11fd9687c4f547a, var_b143c3687c779ed0, var_3a3f377b7864e77b, var_3a1c2d7b783e89c5];
  var_c102f45ebbe308cf = -1;

  foreach(var_27bc7a8967cdaf98 in boundsdistances) {
    if(var_27bc7a8967cdaf98 > 0) {
      if(var_c102f45ebbe308cf < 0 || var_27bc7a8967cdaf98 < var_c102f45ebbe308cf) {
        var_c102f45ebbe308cf = var_27bc7a8967cdaf98;
      }
    }
  }

  c130speed = br_c130::getc130speed();
  var_bc152547c76d56df = var_c102f45ebbe308cf / c130speed;
  return randomfloatrange(0.1, 0.9) * var_bc152547c76d56df;
}

function bot_get_angles_to_goal(bot, goal_origin) {
  var_b48b097e128e57c9 = vectorNormalize(goal_origin - bot.origin);
  return vectortoangles(var_b48b097e128e57c9);
}

function bot_is_in_gas() {
  if(!flags::gameflag("graceperiod_done")) {
    return false;
  }

  circleorigin = br_circle::getdangercircleorigin();
  circleradius = br_circle::getdangercircleradius();

  if(level.circleclosing) {
    circleorigin = br_circle::getsafecircleorigin();
    circleradius = br_circle::getsafecircleradius();
  }

  if(br_public::isplayerinorgoingtogulag()) {
    return false;
  }

  if(!isalive(self) || self.sessionstate != "playing") {
    return false;
  }

  return !utility::ispointinsidecircle(self.origin, circleorigin, circleradius);
}

function ispointincurrentcircle(point) {
  circleorigin = br_circle::getdangercircleorigin();
  circleradius = br_circle::getdangercircleradius();
  return utility::ispointinsidecircle(point, circleorigin, circleradius);
}