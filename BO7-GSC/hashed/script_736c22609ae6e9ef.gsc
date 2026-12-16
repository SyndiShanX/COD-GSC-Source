/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_736c22609ae6e9ef.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;

#namespace namespace_e2a61bc314665483;

function private autoexec __init__system__() {
  system::register(#"hash_24bb2b010b046d1c", undefined, &init, undefined);
}

function init() {
  if(utility::flag("arachnophobia_mode_initialized")) {
    return;
  }

  ui::lui_registercallback("is_arachnophobia_mode_on", &function_beed7ff0ecbffb66);
  callback::add(#"player_connect", &function_32159864e7fbf7a3);
  utility::flag_set("arachnophobia_mode_initialized");
}

function function_beed7ff0ecbffb66(enabled) {
  if(isPlayer(self) && isint(enabled)) {
    self setclientomnvar("is_arachnophobia_mode_on", enabled);
  }
}

function function_32159864e7fbf7a3(params) {
  var_fee9bf0552b52a59 = utility::requestgamerprofile("arachnophobiaMode");
  function_beed7ff0ecbffb66(var_fee9bf0552b52a59);
}