/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6d02fd9c15bb48b6.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\mp\bots\bots_strategy;

#namespace namespace_73f1d8d5e40b6839;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_grenade_mayhem.gsc", #"test", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests_utility::function_8ea000c274f2063e();
  autotests::function_5c8c87763724c132();
  return true;
}

function function_749fab9fb8e11de7() {
  var_b95c5e9ab5477ebd = getdvarint(@ "hash_eca3c8b3c6b554ec", getmaxclients());
  var_de41b0ea7b684104 = var_b95c5e9ab5477ebd - level.players.size;
  setDvar(@ "dev_spawnbots", var_de41b0ea7b684104);
  autotests::function_9b1a7c6c9511053d("Spawning Max Bots (set dev_spawnBots " + var_de41b0ea7b684104 + ")");
  var_565caf5149264872 = utility::callsharedfunc(#"game_utility", #"hash_c7bd2494f8cf6f3c");

  if(!var_565caf5149264872) {
    player = autotests_utility_player::get_player();
    player function_ffb0711adb6d8d0d();
  }

  if(self.parameters.size > 0) {
    position = autotests_utility::stringtovec3(self.parameters[0], player.origin);
    player setOrigin(position);
  }

  function_beefe89eeea58a0a(player.origin);
  autotests_utility::function_4cd42a15157be748();
  return false;
}

function function_beefe89eeea58a0a(location) {
  wait 5;
  autotests::function_236bde2f214dc486(@ "hash_32322b10d68941aa", 1);
  autotests::function_236bde2f214dc486(@ "player_sustainammo", 1);

  foreach(player in level.players) {
    player utility::callsharedfunc(#"equipment", #"giveequipment", "equip_frag", "primary");
    player thread function_655e1bfbf8176632(location, 500);
  }
}

function private function_655e1bfbf8176632(goal_pos, radius) {
  self botclearscriptgoal();
  waitframe();
  var_42019a3e38f28320 = self getclosestreachablepointonnavmesh(goal_pos);
  optional_params["override_goal_type"] = "objective";
  optional_params["dont_leave_goal_during_combat"] = 1;
  bots_strategy::bot_patrol_area(var_42019a3e38f28320, radius, optional_params);
}