/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29c1aabd53698319.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace specialty_frangible_resist;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
  utility::registersharedfunc(#"specialty_frangible_resist", #"hash_e03a171fd81a1b93", &function_70148a3b75d48754);
  utility::registersharedfunc(#"specialty_frangible_resist", #"hash_5a93f6e77e6f2e69", &function_c7b4a2056c63e4a0);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_frangible_resist", undefined, undefined, []);
  }
}

function function_70148a3b75d48754(time) {
  if(isDefined(self.perks["specialty_frangible_resist"])) {
    if(isDefined(self.perks["specialty_veteran"])) {
      namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_veteran");
    }

    return (1 + getdvarfloat(@ "hash_cfc1f984f402559f", -0.5));
  }

  return 1;
}

function function_c7b4a2056c63e4a0(time) {
  if(isDefined(self.perks["specialty_frangible_resist"])) {
    if(isDefined(self.perks["specialty_veteran"])) {
      namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_veteran");
    }

    time *= 1 + getdvarfloat(@ "hash_47984606bec7ddf7", -0.5);
  }

  return time;
}