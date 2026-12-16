/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1ca2bd8b919b21a8.gsc
**********************************************/

#using scripts\common\utility;

#namespace super_launchers;

function autoexec main() {
  utility::registersharedfunc(#"hash_7d1c6583001c544d", #"init", &super_launchers_init);
}

function super_launchers_init() {
  utility::registersharedfunc(#"hash_7d1c6583001c544d", #"hash_d602ceec5eb571aa", &super_launcher_set);
  utility::registersharedfunc(#"hash_7d1c6583001c544d", #"hash_3c88e0ffc7c8e86f", &super_launcher_unset);
  utility::registersharedfunc(#"hash_7d1c6583001c544d", #"hash_d23dd1b8ad295be3", &function_f7041c9292e185ae);
  utility::registersharedfunc(#"hash_7d1c6583001c544d", #"hash_8a3d7d37704cafeb", &function_960391f7aab8f446);
  utility::registersharedfunc(#"hash_7d1c6583001c544d", #"hash_539da6fad37654a5", &function_642068e75b1eeb6e);
}

function function_642068e75b1eeb6e() {
  if(!utility::issharedfuncdefined(#"supers", #"setsuperisactive") || !utility::issharedfuncdefined(#"supers", #"getcurrentsuper") || !utility::issharedfuncdefined(#"supers", #"trygiveuseweapon")) {
    return;
  }

  self[[utility::getsharedfunc(#"supers", #"setsuperisactive")]](1);
  superinfo = self[[utility::getsharedfunc(#"supers", #"getcurrentsuper")]]();
  clipammo = superinfo.staticdata.useweaponclipammo;
  stockammo = superinfo.staticdata.useweaponstockammo;

  if(isDefined(superinfo.var_af5bd93c7223b946)) {
    clipammo = superinfo.var_af5bd93c7223b946;
  }

  if(isDefined(superinfo.var_c25aa4af3452dc6)) {
    stockammo = superinfo.var_c25aa4af3452dc6;
  }

  result = [[utility::getsharedfunc(#"supers", #"trygiveuseweapon")]](superinfo.staticdata.useweapon, clipammo, stockammo);

  if(result) {
    self[[utility::getsharedfunc(#"supers", #"setsuperisactive")]](1);
  } else {
    self[[utility::getsharedfunc(#"supers", #"setsuperisactive")]](0);
  }

  return result;
}

function function_f7041c9292e185ae() {
  function_fc4842358d04761c(0);
  thread function_c4eb67f282a14190();
  return true;
}

function function_960391f7aab8f446(fromdeath) {
  function_fc4842358d04761c(1);
}

function super_launcher_set() {
  self setclientomnvar("ui_block_fu_not_ready_error", 1);
}

function super_launcher_unset() {
  self setclientomnvar("ui_block_fu_not_ready_error", 0);
  self.var_5f87feddcabb8ed = undefined;
  self.var_db30b7b119be2144 = undefined;
}

function function_fc4842358d04761c(b_value = 0) {
  if(b_value) {
    self enableweaponpickup();
    return;
  }

  self disableweaponpickup();
}

function function_c4eb67f282a14190() {
  self endon(#"death_or_disconnect");
  self endon(#"super_use_finish");
  self endon(#"hash_3e7997058af9d837");

  if(!self.perkpackagedata.istwomode) {
    return;
  }

  self waittill(#"weapon_change");
  self[[utility::getsharedfunc(#"supers", #"setsuperisactive")]](0);
  self[[utility::getsharedfunc(#"supers", #"setsuperisinuse")]](0);
}