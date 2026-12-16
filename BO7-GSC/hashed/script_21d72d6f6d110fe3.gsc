/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_21d72d6f6d110fe3.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_interaction.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\utility;

#namespace namespace_9154afce9aa785d8;

function private autoexec main() {
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_854918a7b5761a6a", &function_334843779098a7d7);
}

function private function_334843779098a7d7(player, var_3f77d5fa92c1edbb, var_cd4667836c1fcc24, interact_ent, hold_time) {
  level endon(#"game_ended");
  vehicle = interact_ent getlinkedparent();

  if(player isthrowinggrenade() || player.inlaststand) {
    return;
  }

  player thread zm_interaction::function_307c21197e0798d4(var_3f77d5fa92c1edbb, var_cd4667836c1fcc24);
  player zm_quest::function_eb3a5a6c3f4f3ba6({
    #var_d7c6a535c5ff30e1: "repairing_pluto"});
  vehicle setscriptablepartstate("repair_audio", "on");
  result = player zm_interaction::function_df340931f1a0fe6e(hold_time, interact_ent, interact_ent.var_cfb168905b4e59ca, 1, player, 1, "exit_pluto_repair_hud");

  if(player) {
    if(player.var_a0de55e36be21b7a) {
      player zm_interaction::function_7c7ed762cd4d0333();
      vehicle setscriptablepartstate("repair_audio", "off");
    }

    if(!result) {
      player thread function_9a375cda9158f6b6();
      vehicle setscriptablepartstate("repair_audio", "off");
    } else {
      player zm_interaction::function_54d885543db575f3(player, player);
      vehicle setscriptablepartstate("repair_audio", "complete");
    }

    player zm_quest::function_b94186b3fb991490({
      #var_d7c6a535c5ff30e1: "repairing_pluto"});
  }

  return result;
}

function private function_9a375cda9158f6b6() {
  player = self;
  player endon(#"death_or_disconnect");

  if(player utility::ent_flag("repair_hold_watcher_on")) {
    return;
  }

  player utility::ent_flag_set("repair_hold_watcher_on");
  wait 5;
  player zm_interaction::function_54d885543db575f3(player, level.wonder_veh);
  player utility::ent_flag_clear("repair_hold_watcher_on");
}