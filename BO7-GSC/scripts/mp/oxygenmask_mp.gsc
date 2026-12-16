/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\oxygenmask_mp.gsc
****************************************/

#using script_f7aa5fb7fefa25a;
#using scripts\common\swim_common;
#using scripts\common\utility;
#using scripts\mp\supers;

#namespace oxygenmask_mp;

function init() {
  utility::registersharedfunc(#"oxygenmask", #"hash_4ee45bbe0fe3bcff", &function_f0c831ecd23c2da5);
  utility::registersharedfunc(#"oxygenmask", #"hash_121a2714f51209a4", &function_67a1a104c29e5d0a);
  utility::registersharedfunc(#"oxygenmask", #"ONUSE", &oxygenmask_onuse);
  utility::registersharedfunc(#"oxygenmask", #"onusecomplete", &function_f11977779155e1ba);
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_oxygen_mask");
  level.var_12f1f03be8f8b4fa.holdweapon = bundle.useweapon;

  if(isDefined(level.var_12f1f03be8f8b4fa.holdweapon)) {
    level.var_12f1f03be8f8b4fa.holdweaponname = getweaponbasename(level.var_12f1f03be8f8b4fa.holdweapon);
    return;
  }

  level.var_12f1f03be8f8b4fa.holdweaponname = "iw9_oxygenmask_mp";
}

function function_f0c831ecd23c2da5() {
  self endon(#"death_or_disconnect");
  msg = undefined;

  if(self isswimsprinting()) {
    msg = "MP/DISABLED_WHILE_SWIM_SPRINT";
  } else if(!self isswimunderwater()) {
    msg = "MP/DISABLED_WHILE_NOT_SWIMMING";
  }

  if(isDefined(msg) && function_40f7824e29d09d18(msg)) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](msg);
      function_43d05dd9710dac7c(msg);
    }
  }
}

function function_43d05dd9710dac7c(errorref) {
  superinfo = self.super;

  if(!isDefined(superinfo)) {
    return;
  }

  superinfo.omstarttime = gettime();
  superinfo.var_a93e534a6dcd080f = errorref;
}

function function_40f7824e29d09d18(var_b300a443d1d15ab3) {
  superinfo = self.super;

  if(!isDefined(superinfo)) {
    return 0;
  }

  if(superinfo.var_a93e534a6dcd080f == var_b300a443d1d15ab3) {
    if(!isDefined(superinfo.omstarttime)) {
      return 1;
    } else if(gettime() > superinfo.omstarttime + 1500) {
      return 1;
    } else {
      return 0;
    }

    return;
  }

  return 1;
}

function function_67a1a104c29e5d0a() {
  childthread function_9a23cdea9da58f88();
}

function function_9a23cdea9da58f88() {
  while(true) {
    self waittill(#"weapon_fired");
    currentweapon = self getcurrentweapon();

    if(isDefined(currentweapon.basename) && currentweapon.basename != level.var_12f1f03be8f8b4fa.holdweaponname) {
      return;
    }

    stockammo = self getweaponammostock(currentweapon);

    if(stockammo > 0) {
      self setweaponammoclip(currentweapon, 1);
      self setweaponammostock(currentweapon, stockammo - 1);
    }
  }
}

function oxygenmask_onuse() {
  swim_common::function_858b92a50d1c824b(1);
  thread function_e79753ff42b51d76();
  thread function_f9b018a861ae8f67("death");
  thread function_f9b018a861ae8f67("weapon_change");
  thread function_f9b018a861ae8f67("offhand_pullback");
  thread function_6ec379bb0217e434();
}

function function_6ec379bb0217e434() {
  self endon(#"disconnect");
  self endon(#"oxygenmask_fired");
  self endon(#"oxygenmask_fail");
  level endon(#"game_ended");

  while(true) {
    if(self ismeleeing()) {
      self notify(#"oxygenmask_fail");
    }

    waitframe();
  }
}

function function_e79753ff42b51d76() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"weapon_fired");
  self waittill(#"oxygenmask_fail");
  oxygenmask::cleanup_oxygenmask();
  swim_common::function_858b92a50d1c824b(0);
}

function function_f9b018a861ae8f67(failnotify) {
  self endon(#"disconnect");
  self endon(#"oxygenmask_fired");
  self endon(#"oxygenmask_fail");
  level endon(#"game_ended");
  self waittill(failnotify);
  self notify(#"oxygenmask_fail");
}

function function_f11977779155e1ba() {
  swim_common::function_858b92a50d1c824b(0);
}