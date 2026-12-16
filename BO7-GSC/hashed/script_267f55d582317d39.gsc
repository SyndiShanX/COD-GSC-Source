/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_267f55d582317d39.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;

#namespace namespace_824dcfdbdee5961d;

function autoexec function_8fffbce6f5ea1eb3() {
  level callback::add(#"player_weapon_change", &function_d0dbfb389fc9af1);
  level callback::add(#"hash_4c3da6bf35719bf6", &function_89191184375fa263);
}

function function_d0dbfb389fc9af1(params) {
  if(!isDefined(self.primaryweapons)) {
    return;
  }

  var_b84fe19ffda02063 = undefined;

  foreach(weapon in self.primaryweapons) {
    if(weapon hasattachmenthash(%"sat_mag_refill_sm_puma")) {
      var_b84fe19ffda02063 = 1;
      break;
    }
  }

  if(!self.var_bb46aa1552d096c5 && var_b84fe19ffda02063) {
    thread function_aefb11cc68e5ed2c();
    return;
  }

  if(self.var_bb46aa1552d096c5 && !var_b84fe19ffda02063) {
    self notify(#"hash_eba38d38831a5262");
    self.var_bb46aa1552d096c5 = undefined;
    self.var_ac66d5db0d0aa2d = undefined;
  }
}

function function_aefb11cc68e5ed2c() {
  self endon(#"disconnect");
  self endon(#"hash_eba38d38831a5262");
  self.var_bb46aa1552d096c5 = 1;

  for(;;) {
    foreach(weapon in self.primaryweapons) {
      if(!isDefined(weapon) || !weapon hasattachmenthash(%"sat_mag_refill_sm_puma")) {
        continue;
      }

      var_b11feea92c35d08e = weaponclipsize(weapon);
      var_83e55048826dcd05 = self getweaponammoclip(weapon);
      paplevel = namespace_9d8e359c3b1041e5::function_1d4087075103b248(weapon);
      var_462226cf2c41f1fb = paplevel > 0 ? 1 : 1;
      var_12b61746681ac8a8 = paplevel > 0 ? 0.05 : 0.1;

      if(var_83e55048826dcd05 >= var_b11feea92c35d08e || self attackButtonPressed() && weapon == self.currentweapon) {
        continue;
      }

      if(isDefined(self.var_ac66d5db0d0aa2d) && gettime() - self.var_ac66d5db0d0aa2d < 1000) {
        continue;
      }

      var_fb05690df263e41 = var_b11feea92c35d08e - var_83e55048826dcd05;
      var_9a89383250a6c669 = min(var_462226cf2c41f1fb, var_fb05690df263e41);
      var_7e845c01c128c41a = var_83e55048826dcd05 + var_9a89383250a6c669;
      self setweaponammoclip(weapon, var_7e845c01c128c41a);

      if(var_fb05690df263e41 > 1 && self.currentweapon == weapon) {
        self playsoundtoplayer("fly_plr_sm_puma_printer_print", self);
        self playSound("fly_npc_sm_puma_printer_print", self, self);
        continue;
      }

      if(self.currentweapon == weapon) {
        self playsoundtoplayer(#"hash_e5f8fcbd15bb18f0", self);
        self playSound("fly_npc_sm_puma_printer_print_last", self, self);
      }
    }

    wait var_12b61746681ac8a8;
  }
}

function function_89191184375fa263(params) {
  weapon = params.objweapon;

  if(isDefined(weapon) && weapon hasattachmenthash(%"sat_mag_refill_sm_puma")) {
    self.var_ac66d5db0d0aa2d = gettime();
  }
}