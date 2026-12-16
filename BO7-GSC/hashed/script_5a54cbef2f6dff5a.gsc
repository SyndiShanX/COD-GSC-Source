/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a54cbef2f6dff5a.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\zm\systems\zm_powerups;

#namespace namespace_5a59092f034c1c3d;

function private autoexec __init__system__() {
  system::register(#"hash_f996671d8b962580", "power_vacuum", &pre_main, undefined);
}

function private pre_main() {
  utility::registersharedfunc("power_vacuum", #"enable", &enable);
  utility::registersharedfunc("power_vacuum", #"disable", &disable);
  namespace_c0d2b08434f47155::function_fb99058524336897(&function_9af9414723a09886);
}

function enable() {}

function disable() {
  self notify(#"hash_c3681fe62b7c11c7");
  self.var_c33b95f2af8ebec5 = undefined;
}

function function_9af9414723a09886(params) {
  player = params.eattacker;

  if(!isPlayer(player) || !player bgb::is_enabled("power_vacuum") || player.var_c33b95f2af8ebec5) {
    return false;
  }

  if(utility::percent_chance(10)) {
    player thread function_124a03ec8074605f();
    return true;
  }

  return false;
}

function function_124a03ec8074605f() {
  self endon(#"disconnect");
  self endon(#"hash_c3681fe62b7c11c7");
  self.var_c33b95f2af8ebec5 = 1;
  wait 20;
  self.var_c33b95f2af8ebec5 = undefined;
}