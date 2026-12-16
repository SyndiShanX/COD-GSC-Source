/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_36dd386393690479.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using scripts\common\utility;

#namespace namespace_d1fe2cfd7c2279e7;

function autoexec preinit() {
  var_e8b854e30384d9cc = getxhash(game_utility::getgametype());

  if(var_e8b854e30384d9cc == #"sd" || var_e8b854e30384d9cc == #"hc_sd" || var_e8b854e30384d9cc == #"skirmish") {
    if(!utility::issharedfuncdefined(#"gametype", #"hash_e14c1978f1b4a97d", 0)) {
      utility::registersharedfunc(#"gametype", #"hash_e14c1978f1b4a97d", &function_d91937e8eed13806);
    }
  }
}

function function_d91937e8eed13806(isplanting) {
  thread function_9e7f06255372863e(isplanting);
}

function function_9e7f06255372863e(isplanting) {
  self endon(#"death_or_disconnect", #"hash_2bd3c16fbd14b0bd");
  self setscriptablepartstate(#"sd_bomb_screen_lock", #"unlock");
  self setscriptablepartstate(#"sd_bomb_small_screen", #"standby");
  wait 0.3;
  self setscriptablepartstate(#"sd_bomb_screen_lock", #"lock");
  wait 0.3;
  self setscriptablepartstate(#"sd_bomb_screen_arm", #"off");
  self setscriptablepartstate(#"sd_bomb_screen_planting", #"default");
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"default");

  if(isplanting) {
    self setscriptablepartstate(#"sd_bomb_small_screen", #"standby");
  } else {
    self setscriptablepartstate(#"sd_bomb_small_screen", #"on");
  }

  wait 0.6;

  if(isplanting) {
    self setscriptablepartstate(#"sd_bomb_small_screen", #"on");
  } else {
    self setscriptablepartstate(#"sd_bomb_small_screen", #"standby");
  }

  wait 0.6;
  self setscriptablepartstate(#"sd_bomb_screen_lock", #"unlock");
  wait 0.6;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"press_1");
  self setscriptablepartstate(#"sd_bomb_screen_planting", #"press_1");
  wait 0.15;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"default");
  wait 0.2;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"press_9");
  self setscriptablepartstate(#"sd_bomb_screen_planting", #"press_2");
  wait 0.15;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"default");
  wait 0.3;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"press_0");
  self setscriptablepartstate(#"sd_bomb_screen_planting", #"press_3");
  wait 0.15;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"default");
  wait 0.22;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"press_4");
  self setscriptablepartstate(#"sd_bomb_screen_planting", #"press_4");
  wait 0.15;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"default");
  wait 0.2;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"press_9");
  self setscriptablepartstate(#"sd_bomb_screen_planting", #"press_5");
  wait 0.15;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"default");
  wait 0.2;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"press_6");
  self setscriptablepartstate(#"sd_bomb_screen_planting", #"press_6");
  wait 0.15;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"default");
  wait 0.12;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"press_6");
  self setscriptablepartstate(#"sd_bomb_screen_planting", #"press_7");
  wait 0.15;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"default");
  wait 0.2;
  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"press_7");
  self setscriptablepartstate(#"sd_bomb_screen_planting", #"press_8");
  wait 0.05;
  self setscriptablepartstate(#"sd_bomb_screen_planting", #"hide");

  if(isplanting) {
    self setscriptablepartstate(#"sd_bomb_screen_arm", #"planted");
  } else {
    self setscriptablepartstate(#"sd_bomb_screen_arm", #"disarmed");
  }

  self setscriptablepartstate(#"sd_bomb_buttons_planting", #"default");
  self setscriptablepartstate(#"sd_bomb_screen_lock", #"hide");
}