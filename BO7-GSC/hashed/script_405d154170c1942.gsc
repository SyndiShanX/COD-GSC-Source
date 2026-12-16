/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_405d154170c1942.gsc
*********************************************/

#using scripts\common\callbacks;
#using scripts\common\powerups;

#namespace namespace_890c534f4fc0327c;

function autoexec main() {
  level callback::add(#"register_perk", &perk_register);
}

function perk_register(params) {
  bundle = level.perkbundles["specialty_double_points"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_double_points", &perk_set, &perk_unset, []);
  }
}

function perk_set() {
  thread function_ec6145842ee39cff();
}

function perk_unset() {
  self notify(#"hash_e4edb04689e2f2d4");

  if(self getscriptableparthasstate("double_points_fx", "off")) {
    self setscriptablepartstate("double_points_fx", "off");
  }

  function_4c559959d14b2ff3();
}

function function_ec6145842ee39cff() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_e4edb04689e2f2d4");

  if(self getscriptableparthasstate("double_points_fx", "on")) {
    self setscriptablepartstate("double_points_fx", "on");
  }

  function_6d67af66ef215a1c();
}

function function_6d67af66ef215a1c() {
  root = powerups::function_8ee77fc699f9d8c3();

  if(isDefined(root.var_a53a6962d153065f)) {
    self[[root.var_a53a6962d153065f]](2);
  }

  self.plunder_pickup_multiplier = 2;
}

function function_4c559959d14b2ff3() {
  root = powerups::function_8ee77fc699f9d8c3();

  if(isDefined(self)) {
    if(isDefined(root.var_a53a6962d153065f)) {
      self[[root.var_a53a6962d153065f]](1);
    }

    self.plunder_pickup_multiplier = undefined;
    self notify(#"hash_ac5614462d6f7a81");
  }
}