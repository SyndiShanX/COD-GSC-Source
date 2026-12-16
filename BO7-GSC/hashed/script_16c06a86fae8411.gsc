/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_16c06a86fae8411.gsc
*********************************************/

#using scripts\mp\common\equipment\emp_grenade.gsc;
#using script_5560f3066718e34c;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\weapons;

#namespace namespace_1a908ae7dd53308b;

function private autoexec __init__system__() {
  system::register(#"hash_e741ddc8c9c6d498", undefined, undefined, &post_main);
}

function private post_main() {
  level callback::add(#"hash_4c3da6bf35719bf6", &function_eeb6a1bf01175569);
  level callback::add(#"player_weapon_change", &function_34f8ce13af820017);
  level callback::add(#"player_spawned", &function_c8c410eea330bcc6);
  var_b68ff6db2ccf6586 = utility::function_d0cb6b33aff40a94(#"hash_16fd8d0ff7db5ef8");

  if(!var_b68ff6db2ccf6586) {
    return;
  }

  if(utility::issharedfuncdefined(#"zombie_damage", #"hash_5c15fd29ca6d7906")) {
    rootname = weapon::getweaponrootname(var_b68ff6db2ccf6586);
    utility::callsharedfunc(#"zombie_damage", #"hash_5c15fd29ca6d7906", "sat_emp_grenade_timir", rootname);
  }
}

function private function_eeb6a1bf01175569(params) {
  objweapon = params.objweapon;

  if(!objweapon hasattachmenthash(%"sat_bar_emp_pi_timir")) {
    return;
  }

  if(objweapon hasattachmenthash(%"sat_zm_pi_timiremp_pack")) {
    grenadeweapon = weapon::buildweapon("sat_emp_grenade_timir_pap");
  } else if(objweapon hasattachmenthash(%"sat_zm_pi_timiremp_pack4")) {
    grenadeweapon = weapon::buildweapon("sat_emp_grenade_timir_pap4");
  } else {
    grenadeweapon = weapon::buildweapon("sat_emp_grenade_timir_mp");
  }

  viewpos = self getvieworigin();
  angles = self getplayerangles();
  viewdirection = anglesToForward(angles);
  velocity = viewdirection * 1000;
  var_97af8e11439f1936 = weapon::_launchgrenade(grenadeweapon, viewpos, velocity);
  weapons::grenadeinitialize(var_97af8e11439f1936, grenadeweapon);
  var_97af8e11439f1936.var_3b4d937c732cb3c9 = 1;
  var_97af8e11439f1936.glgrenadeparent = objweapon;
  [var_97af8e11439f1936.detonation_radius] = function_cc6d8e547793427a(objweapon);
  var_46b89ff6ee630785 = !isDefined(self.var_36baa4936a6d825d) || self.var_36baa4936a6d825d != objweapon;

  if(var_46b89ff6ee630785) {
    thread function_a0aba1ff78ca58f9(objweapon);
  }

  var_2c89143a7988ae8a = function_e3f4eda9c472ac5(var_97af8e11439f1936, objweapon);

  if(isDefined(self)) {
    if(!isDefined(var_2c89143a7988ae8a)) {
      var_2c89143a7988ae8a = viewpos;
    }

    emp_grenade::function_a87006e57305d085(var_97af8e11439f1936, var_2c89143a7988ae8a, 0, 1, 0);
  }
}

function private function_e3f4eda9c472ac5(var_97af8e11439f1936, objweapon) {
  var_97af8e11439f1936 endon(#"death");
  weapon_utility::function_502496613f00eb2a(var_97af8e11439f1936.weapon_object, objweapon);
  utility::waittill_any_timeout(0.1, "missile_impact");
  var_97af8e11439f1936 detonate();
  return var_97af8e11439f1936.origin;
}

function private function_a0aba1ff78ca58f9(weapon) {
  self notify(#"hash_e5d28d4e01a9faa1");
  self endon(#"death");
  self endon(#"hash_e5d28d4e01a9faa1");
  self.var_36baa4936a6d825d = weapon;
  pap_lvl = utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", weapon);

  if(pap_lvl >= 1) {
    rechargetime = 5;
  } else {
    rechargetime = 10;
  }

  clipsize = weaponclipsize(weapon);
  var_f8b74a9669f04986 = 0.1;
  var_66b0ff252a56d80e = rechargetime / var_f8b74a9669f04986;
  var_731f7626aeb46a8d = 100 / var_66b0ff252a56d80e;

  while(true) {
    wait var_f8b74a9669f04986;

    if(!self hasweapon(weapon)) {
      self.var_36baa4936a6d825d = undefined;
      return;
    }

    var_bebd61b0c3dcc0e1 = self getweaponammoclip(weapon);

    if(var_bebd61b0c3dcc0e1 >= clipsize) {
      self playsoundtoplayer("wpn_pi_timir_fire_emp_plr_charged", self);
      self.var_36baa4936a6d825d = undefined;
      return;
    }

    var_bebd61b0c3dcc0e1 = int(min(clipsize, var_bebd61b0c3dcc0e1 + var_731f7626aeb46a8d));
    self setweaponammoclip(weapon, var_bebd61b0c3dcc0e1);

    if(var_bebd61b0c3dcc0e1 >= clipsize) {
      self playsoundtoplayer("wpn_pi_timir_fire_emp_plr_charged", self);
      self.var_36baa4936a6d825d = undefined;
      return;
    }
  }
}

function private function_34f8ce13af820017(params) {
  objweapon = params.weapon;

  if(!isDefined(objweapon)) {
    return;
  }

  if(objweapon hasattachmenthash(%"sat_bar_emp_pi_timir")) {
    var_46b89ff6ee630785 = !isDefined(self.var_36baa4936a6d825d) || self.var_36baa4936a6d825d != objweapon;

    if(var_46b89ff6ee630785 && self getweaponammoclip(objweapon) < weaponclipsize(objweapon)) {
      thread function_a0aba1ff78ca58f9(objweapon);
    }

    return;
  }

  if(isDefined(self.var_36baa4936a6d825d)) {
    var_7c37841aa03ab4f7 = undefined;

    foreach(weapon in self.primaryweapons) {
      if(weapon hasattachmenthash(%"sat_bar_emp_pi_timir")) {
        var_7c37841aa03ab4f7 = 1;
        break;
      }
    }

    if(!var_7c37841aa03ab4f7) {
      self.var_36baa4936a6d825d = undefined;
      self notify(#"hash_e5d28d4e01a9faa1");
      return;
    }
  }
}

function private function_c8c410eea330bcc6(params) {
  params.player.var_36baa4936a6d825d = undefined;
}