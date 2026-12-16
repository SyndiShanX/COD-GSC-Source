/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a5250aa569896ef.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\player_broadcasting;
#using scripts\common\system;
#using scripts\common\utility;

#namespace player_broadcasting_mp;

function private autoexec __init__system__() {
  system::register(#"player_broadcasting_mp", undefined, &function_872957822aa366f5, undefined);
}

function private function_872957822aa366f5() {
  utility::registersharedfunc(#"player_broadcasting", #"playermetbroadcastconditions", &function_eff64a64542bd3a1);
}

function function_4b7b1bbdc8974c45(var_41dcfdcc56c5b9c6, broadcastinstance) {
  var_13ea0140aca9171e = teams::function_bf897b798fb184b7(var_41dcfdcc56c5b9c6);

  if(var_13ea0140aca9171e) {
    squad = teams::getsquadmates(var_41dcfdcc56c5b9c6.team, var_41dcfdcc56c5b9c6.sessionsquadid, 0);
    player_broadcasting::broadcasttoplayers(squad, broadcastinstance);
    return;
  }

  if(!player_broadcasting::function_4ece54fb7c7912f(var_41dcfdcc56c5b9c6, broadcastinstance)) {
    player_broadcasting::broadcasttoplayer(var_41dcfdcc56c5b9c6, broadcastinstance);
  }
}

function private function_eff64a64542bd3a1(var_46c713cae9b1e8a0) {
  player = var_46c713cae9b1e8a0.player;
  broadcastinstance = var_46c713cae9b1e8a0.broadcastinstance;
  player_broadcasting::function_b4619f9972ef2377(player, broadcastinstance);

  if(broadcastinstance player_broadcasting::function_5deff0a365af6523()) {
    function_4b7b1bbdc8974c45(player, broadcastinstance);
  }

  player_broadcasting::handoffbroadcast(player, broadcastinstance, 0);
}