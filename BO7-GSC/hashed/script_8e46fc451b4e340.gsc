/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_8e46fc451b4e340.gsc
*********************************************/

#using scripts\mp\ob\points.gsc;
#using script_3ab6e780a7cbd499;

#namespace namespace_e3929a09068f219a;

function function_b2f0ab652049f84e(players, var_f8578b04255b31f8, difficulty_region, var_ea54c0ab42a167ca) {
  activity_instance = self;

  if(!isDefined(players)) {
    return;
  }

  player_list = [];

  if(!isarray(players) && isPlayer(players)) {
    player_list[0] = players;
  } else {
    player_list = players;
  }

  var_21eef0cd56edc65e = "difficulty_easy";

  if(isDefined(difficulty_region)) {
    var_21eef0cd56edc65e = difficulty_region;
  } else if(isDefined(var_ea54c0ab42a167ca) && isDefined(level.var_bd706167fc97713c)) {
    var_21eef0cd56edc65e = [[level.var_bd706167fc97713c]](var_ea54c0ab42a167ca);
  }

  var_74ae62fc950a834e = var_f8578b04255b31f8 ? #"hash_8ffaedda589ef6b7" : #"hash_a9b30a9f0ebefca3";
  var_bf3e93c4275b67e8 = namespace_4a69edc3725e741::function_ee700758cb24d61f(activity_instance.varianttag, activity_instance);
  var_3cbdeadae26734ff = namespace_4a69edc3725e741::function_b0e28b51d80eaa2c(activity_instance, var_bf3e93c4275b67e8);
  var_e2f650bcd8419ea7 = namespace_4a69edc3725e741::function_8cae82a5766f87d5(activity_instance, var_bf3e93c4275b67e8);

  foreach(player in player_list) {
    player points::function_8f8d3922cb0eaa5b(var_74ae62fc950a834e, undefined, 0, #"activity_reward", var_3cbdeadae26734ff, var_e2f650bcd8419ea7);
  }
}