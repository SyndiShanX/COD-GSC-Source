/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e054fe0b3ec132c.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;

#namespace specialty_stance_speed_mods;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_stance_speed_mods", &function_ce629c8794f006fa, &function_5179a41d4815073b, []);
  }
}

function function_ce629c8794f006fa() {
  callback::add(#"stance_changed", &function_26bae873823febe9);
  callback::add(#"sprint_begin", &function_26bae873823febe9);
  callback::add(#"sprint_end", &function_26bae873823febe9);
  bundle = self.var_9842326056fd7207;
  self.var_76f0be58c38da2a8 = {
    #var_dd2fce0cf16b6693: bundle.var_c3aa933d199382e3 ?? 0, #var_ae336d07635ceaa5: bundle.var_ae336d07635ceaa5 ?? 0.3, #var_ee46cf5755a9b60d: bundle.var_ee46cf5755a9b60d ?? 0.3
  };

  if(!common::function_8ff835bf23198a0("specialty_stance_speed_mods")) {
    common::function_983eeeeb432f3d8("specialty_stance_speed_mods", bundle.var_c3aa933d199382e3 ?? 0, bundle.var_ee46cf5755a9b60d ?? 0.3, bundle.var_ae336d07635ceaa5 ?? 0.3, 0);
  }

  function_26bae873823febe9();
}

function function_5179a41d4815073b() {
  callback::remove(#"stance_changed", &function_26bae873823febe9);
  callback::remove(#"sprint_begin", &function_26bae873823febe9);
  callback::remove(#"sprint_end", &function_26bae873823febe9);
  self.var_76f0be58c38da2a8 = undefined;
  self.var_dd2fce0cf16b6693 = undefined;
  utility::callsharedfunc(#"player", #"updatemovespeed");

  if(common::function_8ff835bf23198a0("specialty_stance_speed_mods")) {
    common::function_d85a92c557ea5a52("specialty_stance_speed_mods");
  }
}

function function_26bae873823febe9(params) {
  switch (self getstance()) {
    case #"hash_3fed0cbd303639eb":
      self.var_dd2fce0cf16b6693 = self.var_76f0be58c38da2a8.var_ee46cf5755a9b60d;
      break;
    case #"hash_d91940431ed7c605":
      self.var_dd2fce0cf16b6693 = self.var_76f0be58c38da2a8.var_ae336d07635ceaa5;
      break;
    case #"hash_c6775c88e38f7803":
      self.var_dd2fce0cf16b6693 = self.var_76f0be58c38da2a8.var_c3aa933d199382e3;
      break;
  }

  if(self.var_dd2fce0cf16b6693 == 0) {
    self.var_dd2fce0cf16b6693 = undefined;
  }

  utility::callsharedfunc(#"player", #"updatemovespeed");
}