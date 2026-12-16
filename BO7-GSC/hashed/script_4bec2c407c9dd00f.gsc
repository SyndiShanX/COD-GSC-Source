/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4bec2c407c9dd00f.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;

#namespace namespace_7cac3ffdb2ceac22;

function private autoexec __init__system__() {
  system::register("stock_option", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("stock_option", "time", 60, &enable, &disable, &validation);
}

function enable() {
  thread function_493610f2ecee756d();
}

function disable() {
  self notify(#"disable_stock_option");
  waitframe();
  self unsetperk("specialty_ammodrainsfromstockfirst", 1);
}

function validation() {
  w_current = self getcurrentweapon();

  if(function_c6a0673f6e5fd728(w_current)) {
    return false;
  }

  return true;
}

function function_493610f2ecee756d() {
  self endon(#"disconnect");
  self endon(#"disable_stock_option");
  w_current = self getcurrentweapon();

  if(!function_c6a0673f6e5fd728(w_current)) {
    self setperk("specialty_ammodrainsfromstockfirst", 1);
  }

  while(true) {
    self waittill(#"weapon_change", new_weapon);

    if(function_c6a0673f6e5fd728(new_weapon)) {
      self unsetperk("specialty_ammodrainsfromstockfirst", 1);
      continue;
    }

    self setperk("specialty_ammodrainsfromstockfirst", 1);
  }
}

function function_c6a0673f6e5fd728(weapon) {
  foreach(var_465cb5485525c707 in weapon.attachments) {
    switch (var_465cb5485525c707) {
      case #"hash_1c1b4fd6c398312d":
      case #"hash_44e1c9769dc16f6a":
      case #"hash_6472a8ac163ce178":
      case #"hash_9ab5357088940c25":
      case #"hash_b24414861abc07a7":
      case #"hash_b2f5d9c5a1c2932a":
        return true;
    }
  }

  switch (weapon.basename) {
    case #"hash_ac5b079adcf1af6d":
      return true;
  }

  return false;
}