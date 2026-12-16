/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ae1a952802852f7.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_d74ae0b4aa21186;
#using scripts\common\utility;
#using scripts\mp\bots\bots_gametype_super_shared;
#using scripts\mp\bots\bots_util;

#namespace namespace_73faf998e0ac6104;

function createdecision() {
  return mind::function_6e220221dd563155(&evaluatescore, &createaction);
}

function evaluatescore(bot) {
  return self.constants.basescore;
}

function createaction(bot) {
  return mind::createactionbase("wander", undefined, "main", "", &actionprocess, self);
}

function actionprocess(bot) {
  if(isDefined(level.bot_funcs["mp_wander_select_destination"])) {
    pointonnavmesh = bot[[level.bot_funcs["mp_wander_select_destination"]]]();
  } else {
    pointonnavmesh = bot selectdestination();
  }

  if(!isDefined(pointonnavmesh)) {
    return "No destination";
  }

  bot bots_gametype_super_shared::setscriptgoal(pointonnavmesh, 400);
  result = bot utility::waittill_any_in_array_or_timeout(["goal", "bad_path", "long_path"], 15);

  if(result != "goal" && result != "timeout") {
    return result;
  }
}

function private selectdestination(radius = 2500, center = self.origin) {
  var_33ff6787341013c = 60;
  point = function_4e32e8e2f4faf77e(center, radius, 0.85, 1, self.angles[1] - var_33ff6787341013c, self.angles[1] + var_33ff6787341013c);
  reachable_point = bots_gametype_super_shared::function_95089351b7addf9f(point);
  return reachable_point;
}

function private function_4e32e8e2f4faf77e(origin, radius, percentmin, percentmax, minangle, maxangle) {
  pos = br_circle::getrandompointincircle(origin, radius, percentmin, percentmax, 0, 0, minangle, maxangle);
  return namespace_c54aa8935cdfac9f::function_1882f18076610076((pos[0], pos[1], self.origin[2]));
}