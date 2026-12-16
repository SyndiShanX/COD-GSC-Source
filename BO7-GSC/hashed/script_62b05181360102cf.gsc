/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_62b05181360102cf.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\utility\weapon;

#namespace skill_damage_upgrade;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"damage_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"damage_upgrade", #"hash_8b7b39470f2518c2", &function_a9f11ead789f9fea);
  utility::registersharedfunc(#"damage_upgrade", #"hash_4aa03f4559ac50a5", &function_e8c8ee8ca60f201d);
  utility::registersharedfunc(#"damage_upgrade", #"hash_b39175d78cf5b360", &function_4e3fca69a0a31ad8);
  utility::registersharedfunc(#"zombie_damage", #"hash_8a5422fcea1951e4", &function_d58c577b1023f91);
  agent_utils::function_168d65b5587f8d40(&function_e164d2298e7c1492);
  level callback::add(#"player_weapon_change", &function_dfa1b067caaef69c);
  level.var_37f0dad872bed468 = 1;
}

function function_a9f11ead789f9fea(rarity) {
  skillbundle = level.var_5ff959d4abc65644[#"damage_upgrade"][rarity];

  if(skillbundle) {
    self setclientomnvar("ui_ob_damage_skill_level", rarity + 1);
    weapon = self getcurrentweapon();
    function_8131dfe794fe4065(weapon);

    if(skillbundle.var_480290b6ae0cd3b9) {
      if(!self.var_f83910a571829e83) {
        self.var_f83910a571829e83 = {};
      }

      self.var_f83910a571829e83.var_a85d95acb5711929 = skillbundle.var_480290b6ae0cd3b9;
    }

    self.var_1d298ef1ef181cc8 = {
      #var_a85d95acb5711929: skillbundle.var_f50b3b23de04975a, #var_8f6d340ee3e19bb4: skillbundle.var_97937c6b3cd7aea0
    };
    self.var_33f7df91e32cb6be = {
      #var_a85d95acb5711929: skillbundle.var_1127434ea7296f8
    };
    self.var_ee459bc5342dd665 = skillbundle.var_31b3947af6712f08;
    self.var_6c3d1c043b0942b1 = {
      #var_3e6ff6bf15608cf7: skillbundle.var_88b5ad64969f625d, #var_1af4c1354f55ed4c: skillbundle.var_2c3f6969e027207e
    };
    self.var_550325e9bd461f91 = {
      #var_51c7c3f7bbcf12fc: skillbundle.var_c85f8a289117843d
    };
    self.var_4e1122995a3e50c8 = skillbundle.var_c7aca2b75351002a;
    self.var_cd03153b05e9f3da = skillbundle.var_cd03153b05e9f3da;
    self.var_9c11bc04d8c7b2e5 = skillbundle.brainrotdamagemultiplier;
    callback::add(#"hash_2346898712859996", &function_88c286ecff22b8f0);
    return true;
  }

  return false;
}

function function_e8c8ee8ca60f201d(rarity) {
  if(isDefined(self.var_4e1122995a3e50c8)) {
    if(callback::exists(#"hash_2346898712859996", &function_88c286ecff22b8f0)) {
      callback::remove(#"hash_2346898712859996", &function_88c286ecff22b8f0);
    }

    if(self.var_f83910a571829e83.var_a85d95acb5711929) {
      self.var_f83910a571829e83.var_a85d95acb5711929 = undefined;
    }

    self.var_1d298ef1ef181cc8 = undefined;
    self.var_33f7df91e32cb6be = undefined;
    self.var_ee459bc5342dd665 = undefined;
    self.var_6c3d1c043b0942b1 = undefined;
    self.var_4e1122995a3e50c8 = undefined;
    self.var_cd03153b05e9f3da = undefined;
    return true;
  }

  return false;
}

function function_74f9d24eca55d091(eattacker) {
  if(!isPlayer(eattacker)) {
    if(eattacker.owner && isPlayer(eattacker.owner)) {
      return eattacker.owner;
    }
  }

  return eattacker;
}

function function_e0ae1c99e3cff099(weapon) {
  if(!self.var_cd03153b05e9f3da) {
    return false;
  }

  weaponname = weapon::getweaponrootname(weapon);

  foreach(var_3a0fc6fdc44c64cc in self.var_cd03153b05e9f3da) {
    if(weaponname == var_3a0fc6fdc44c64cc.var_3a0fc6fdc44c64cc) {
      return true;
    }
  }

  return false;
}

function function_e164d2298e7c1492(dmgstruct) {
  if(dmgstruct.idflags && dmgstruct.idflags & 65536) {
    return dmgstruct.idamage;
  }

  objweapon = dmgstruct.objweapon;

  if(utility::issharedfuncdefined(#"zombie_damage", #"hash_854b475a5070719a")) {
    objweapon = utility::callsharedfunc(#"zombie_damage", #"hash_854b475a5070719a", objweapon, dmgstruct.eattacker);
  }

  return function_d58c577b1023f91(dmgstruct.idamage, objweapon, dmgstruct.eattacker);
}

function function_d58c577b1023f91(idamage, objweapon, eattacker) {
  var_59350e3d12459e91 = eattacker;
  eattacker = function_74f9d24eca55d091(eattacker);

  if(function_4b95dfff7e92a5da(eattacker, objweapon, var_59350e3d12459e91)) {
    skilllevel = eattacker.var_dca458d5323eaa16[#"damage_upgrade"] ?? -1;
    var_56af95c2bb8c7c4e = level.var_bb86f77304f193c4;

    if(var_56af95c2bb8c7c4e && isDefined(skilllevel)) {
      switch (skilllevel) {
        case -1:
          return (idamage * (var_56af95c2bb8c7c4e.var_e5b77a357b6033fd ?? 1));
        case 0:
          return (idamage * (var_56af95c2bb8c7c4e.var_92b58f9e5491e9a4 ?? 4));
        case 1:
          return (idamage * (var_56af95c2bb8c7c4e.var_92b5929e5491f03d ?? 8));
        case 2:
          return (idamage * (var_56af95c2bb8c7c4e.var_92b5919e5491ee0a ?? 12));
        case 3:
          return (idamage * (var_56af95c2bb8c7c4e.var_92b58c9e5491e30b ?? 16));
      }
    }
  }

  return idamage;
}

function function_88c286ecff22b8f0(params) {
  damagingweapon = params.objweapon;
  attacker = params.eattacker;

  if(isPlayer(attacker) && attacker.var_dca458d5323eaa16 && attacker != params.victim && !attacker function_e0ae1c99e3cff099(damagingweapon)) {
    skilllevel = self.var_dca458d5323eaa16[#"damage_upgrade"];
    var_56af95c2bb8c7c4e = level.var_bb86f77304f193c4;

    if(var_56af95c2bb8c7c4e && isDefined(skilllevel)) {
      switch (skilllevel) {
        case -1:
          params.idamage *= var_56af95c2bb8c7c4e.var_8733f3a9540b9e0e ?? 1;
          break;
        case 0:
          params.idamage *= var_56af95c2bb8c7c4e.var_62df1c63d58d048d ?? 1.2;
          break;
        case 1:
          params.idamage *= var_56af95c2bb8c7c4e.var_62df1963d58cfdf4 ?? 1.4;
          break;
        case 2:
          params.idamage *= var_56af95c2bb8c7c4e.var_62df1a63d58d0027 ?? 1.6;
          break;
        case 3:
          params.idamage *= var_56af95c2bb8c7c4e.var_62df1763d58cf98e ?? 1.8;
          break;
      }
    }
  }
}

function private function_8131dfe794fe4065(weapon) {
  if(weapon && self.var_dca458d5323eaa16) {
    if(weapon::isbackuppistol(weapon)) {
      return;
    }

    var_e5c7b99409eb1f8b = function_4e3fca69a0a31ad8(weapon);

    if(var_e5c7b99409eb1f8b && !weapon hasattachment(var_e5c7b99409eb1f8b)) {
      new_weapon = weapon withattachment(var_e5c7b99409eb1f8b);
    }

    if(new_weapon) {
      clipammo = self getweaponammoclip(weapon);
      stockammo = self getweaponammostock(weapon);
      var_cc3db5a677ea949a = weaponclipsize(weapon);
      var_d841bda67fcec715 = weaponclipsize(new_weapon);

      if(clipammo == var_cc3db5a677ea949a) {
        clipammo = var_d841bda67fcec715;
      }

      var_546a2a6e5ffaf81a = utility::get_max_stock_ammo(weapon, 0);
      var_606e326e67df2a95 = utility::get_max_stock_ammo(new_weapon, 0);

      if(stockammo == var_546a2a6e5ffaf81a) {
        stockammo = var_606e326e67df2a95;
      } else if(stockammo == var_cc3db5a677ea949a * 2) {
        stockammo = var_d841bda67fcec715 * 2;
      }

      ammomod = utility::callsharedfunc(#"ammo_mod", #"hash_cf1012c4d313de70", weapon);
      self takeweapon(weapon);
      self giveweapon(new_weapon, 0, 0, -1, 1);

      if(weapon::function_6b74ecd475e99b4(new_weapon)) {
        weapon::function_b4c9549dee5d0fc5(new_weapon);
      } else if(weapon::ismeleeonly(new_weapon)) {
        self assignweaponmeleeslot(new_weapon);
      }

      self switchtoweapon(new_weapon);
      self setweaponammoclip(new_weapon, clipammo);
      self setweaponammostock(new_weapon, stockammo);

      if(ammomod) {
        utility::callsharedfunc(#"ammo_mod", #"add_ammo_mod_to_weapon", new_weapon, ammomod);
      }
    }
  }
}

function function_4e3fca69a0a31ad8(weapon) {
  skilllevel = self.var_dca458d5323eaa16[#"damage_upgrade"];

  if(!isDefined(skilllevel) || skilllevel < 0 || skilllevel > 3) {
    return;
  }

  skilllevel++;
  gametypekey = "ob";

  if(skilllevel) {
    gametypekey += "_tier" + skilllevel;
  }

  var_e5c7b99409eb1f8b = getgametypeattachment(weapon, gametypekey);
  return var_e5c7b99409eb1f8b;
}

function private function_dfa1b067caaef69c(params) {
  weapon = params.weapon;
  function_8131dfe794fe4065(weapon);
}

function private function_4b95dfff7e92a5da(eattacker, damagingweapon, var_59350e3d12459e91) {
  if(!isPlayer(eattacker) || !eattacker.var_dca458d5323eaa16) {
    return false;
  }

  if(eattacker function_e0ae1c99e3cff099(damagingweapon) || self.var_51facf23c1a1e4a8) {
    return false;
  }

  if(function_8c8486d1527ff7c3(eattacker, damagingweapon)) {
    return true;
  }

  if(eattacker.isequipment || var_59350e3d12459e91.isequipment || damagingweapon.isequipment || weapon::isweaponequipment(damagingweapon) || weapon::iskillstreakweapon(damagingweapon)) {
    return false;
  }

  return true;
}

function private function_8c8486d1527ff7c3(eattacker, objweapon) {
  var_897afd39d0a1399c = eattacker.super.weaponobj;
  var_28ad4d962dc90b43 = eattacker.tacticalsuper.weaponobj;
  issuperweapon = var_897afd39d0a1399c == objweapon || var_28ad4d962dc90b43 == objweapon;
  return issuperweapon;
}