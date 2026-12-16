/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6719e0490eb0e9f6.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\values;
#using scripts\common\weapon;

#namespace namespace_6c8beff2516d323;

function private autoexec __init__system__() {
  system::register("free_fire", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("free_fire", "time", 60, &enable, &disable, &validation);
}

function enable() {
  thread function_493610f2ecee756d();
  w_current = self getcurrentweapon();
  function_9b6bb01a25c57684(w_current);
}

function disable() {
  self endon(#"disconnect");
  self notify(#"disable_free_fire");
  wait 0.1;
  val::reset("bgb_free_fire", "allow_free_fire");
}

function validation() {
  w_current = self getcurrentweapon();

  if(weapon::iswonderweapon(w_current) || function_c6a0673f6e5fd728(w_current)) {
    return false;
  }

  return true;
}

function function_9b6bb01a25c57684(weapon) {
  var_2ec23e3d8ec9d1a = self getweaponammostock(weapon);
  var_f76bc55c7ed94d42 = self getweaponammoclip(weapon);
  var_4f742e1db64186a6 = var_2ec23e3d8ec9d1a + var_f76bc55c7ed94d42;

  if(var_4f742e1db64186a6 == 0) {
    self setweaponammoclip(weapon, 1);
  }

  if(weapon::isakimbo(weapon)) {
    var_c0a43209a9ef296d = self getweaponammoclip(weapon, "left");

    if(var_c0a43209a9ef296d == 0) {
      self setweaponammoclip(weapon, 1, "left");
    }
  }
}

function function_493610f2ecee756d() {
  self endon(#"disconnect");
  self endon(#"disable_free_fire");
  w_current = self getcurrentweapon();

  if(!weapon::iswonderweapon(w_current) && !weapon::iskillstreakweapon(w_current) && !function_c6a0673f6e5fd728(w_current)) {
    val::set("bgb_free_fire", "allow_free_fire", 1);
  }

  while(true) {
    self waittill(#"weapon_change", new_weapon);

    if(weapon::iswonderweapon(new_weapon) || weapon::iskillstreakweapon(new_weapon) || function_c6a0673f6e5fd728(new_weapon)) {
      val::set("bgb_free_fire", "allow_free_fire", 0);
      continue;
    }

    val::set("bgb_free_fire", "allow_free_fire", 1);
  }
}

function function_c6a0673f6e5fd728(weapon) {
  if(weapon.isalternate) {
    if(weapon.underbarrel) {
      switch (weapon.underbarrel) {
        case #"hash_6cd108dcf4f84781":
        case #"hash_fd5160cf9d58fcf2":
          return true;
      }
    }

    var_6d03eea324f864e4 = getattachmentbasetype(weapon, weapon.underbarrel);

    if(var_6d03eea324f864e4 === "ub_gl") {
      return true;
    }
  }

  switch (weapon.basename) {
    case #"hash_ac5b079adcf1af6d":
      return true;
  }

  return false;
}