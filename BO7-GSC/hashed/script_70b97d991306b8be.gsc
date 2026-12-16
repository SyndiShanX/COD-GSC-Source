/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_70b97d991306b8be.gsc
**********************************************/

#using script_16703a7a81b5d957;
#using scripts\common\callbacks;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace outlander_wz;

function autoexec preinit() {
  if(isbrgamemode()) {
    level callback::add(#"register_perk", &function_3e03f05582ff0dc6);
  }
}

function function_3e03f05582ff0dc6(params) {
  bundle = level.perkbundles["specialty_outlander"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_outlander", &function_f0ec5251e113d4bd, &function_a7ef377dab519c26, undefined, undefined);
  }
}

function function_f0ec5251e113d4bd() {
  if(!isDefined(self.var_8ee8efc2c797c4a)) {
    self.var_8ee8efc2c797c4a = 0;
  }

  self.var_d97303c92e1e679 = 1;
  self.var_8ee8efc2c797c4a += getdvarfloat(@ "hash_50dc5065112199d7", -0.1);
  thread outlander_updatemovespeed();
}

function function_a7ef377dab519c26() {
  self.var_d97303c92e1e679 = 0;
  self.var_8ee8efc2c797c4a -= getdvarfloat(@ "hash_50dc5065112199d7", -0.1);
  thread outlander_updatemovespeed();
}

function outlander_updatemovespeed() {
  if(self.var_d97303c92e1e679 && function_a5c8689c923a2749()) {
    if(self.outlanderspeedmod != getdvarfloat(@ "hash_f12f9c3e925d6a69", 0.1)) {
      self.outlanderspeedmod = getdvarfloat(@ "hash_f12f9c3e925d6a69", 0.1);

      if(!common::function_8ff835bf23198a0("outlanderSpeedMod")) {
        common::function_ac4bf3256b2545e3("outlanderSpeedMod", self.outlanderspeedmod);
        common::function_11a0a06c67c80f4d("outlanderSpeedMod", 2);
      }

      weapons::updatemovespeedscale();
      perkfunctions::function_fd784ee883797b4b("outlander");
    }

    return;
  }

  if(isDefined(self.outlanderspeedmod) && self.outlanderspeedmod != 0) {
    self.outlanderspeedmod = 0;

    if(common::function_8ff835bf23198a0("outlanderSpeedMod")) {
      common::function_d85a92c557ea5a52("outlanderSpeedMod");
    }

    weapons::updatemovespeedscale();
    perkfunctions::function_11ff2063f097a68f("outlander");
  }
}

function private function_a5c8689c923a2749() {
  return self.isincircle || self.var_a7d90dea0d5e6ba2;
}