/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d6f835fcca13b45.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_380ce71bf263d28b;
#using script_4ce55cfc81c444ad;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using scripts\common\system;

#namespace namespace_37ff8b0024d0bbd0;

function private autoexec __init__system__() {
  system::register(#"hash_12b47d6f145219b2", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"gem_umbrella", #"use", &Use);
  namespace_c6844df2197438db::function_4ac735395b173fe("gem_thunder_OS", "evt_ztron_pickup_umbrella_gem_storm");
}

function Use(params) {
  player = params.player;
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  level thread function_3993e518dcc00ffb(player, itemdata.duration);
}

function function_3993e518dcc00ffb(player, duration) {
  level endon(#"ztron_game_is_over");
  var_b5b2dfdd8f621198 = [];
  baseorigin = spawnStruct();
  baseorigin.origin = player.origin;
  player namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("ztron_item_gem_umbrella_group"));
  timetowait = player namespace_5dacfe5e65973b06::function_10777122eee28fa8(duration);
  var_b5b2dfdd8f621198[var_b5b2dfdd8f621198.size] = baseorigin;

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    var_b5b2dfdd8f621198[var_b5b2dfdd8f621198.size] = level.ztron.var_9b6f9b0f3846ad94.center;
    var_b5b2dfdd8f621198 = arraycombine(var_b5b2dfdd8f621198, level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09);
    var_b5b2dfdd8f621198 = arraycombine(var_b5b2dfdd8f621198, level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0);
  }

  var_d53b02e1a7214a70 = var_b5b2dfdd8f621198[randomint(var_b5b2dfdd8f621198.size)].origin + (0, 0, 1200);

  foreach(player in level.players) {
    player playLoopSound("evt_ztron_pickup_umbrella_gem_storm");
  }

  wait 1;
  var_d53b02e1a7214a70 = var_b5b2dfdd8f621198[randomint(var_b5b2dfdd8f621198.size)].origin + (0, 0, 1200);
  namespace_bf36a39c10a995db::function_d0a061baefd87906(var_d53b02e1a7214a70, randomintrange(5, 10), 100);
  timeleft = gettime() + timetowait * 1000;

  while(timeleft > gettime()) {
    var_d53b02e1a7214a70 = var_b5b2dfdd8f621198[randomint(var_b5b2dfdd8f621198.size)].origin + (0, 0, 1200);
    namespace_bf36a39c10a995db::function_d0a061baefd87906(var_d53b02e1a7214a70, 1, 100);
    wait 1;
  }

  foreach(player in level.players) {
    player stoploopsound("evt_ztron_pickup_umbrella_gem_storm");
  }
}