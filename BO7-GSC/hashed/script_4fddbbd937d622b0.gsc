/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4fddbbd937d622b0.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;

#namespace specialty_reduce_death_door;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_3bbc8fef5e8a83f1);
  level callback::add(#"deaths_door_enter", &function_1f17dbf98fcfdbbe);
}

function private function_3bbc8fef5e8a83f1(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_reduce_death_door", undefined, undefined, []);
  }
}

function private function_1f17dbf98fcfdbbe(params) {
  player = params.player;

  if(!isDefined(player.perks["specialty_reduce_death_door"])) {
    return;
  }

  if(isDefined(player.var_759df123d2f6806d) && gettime() - player.var_759df123d2f6806d <= 10) {
    return;
  }

  player.var_759df123d2f6806d = gettime();
  player namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_bomb_squad");
}