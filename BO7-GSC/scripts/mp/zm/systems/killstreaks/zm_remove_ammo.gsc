/****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\killstreaks\zm_remove_ammo.gsc
****************************************************************/

#using script_16ea1b94f0f381b3;
#using script_35ea2ad71d73089b;
#using script_56e2519a4d33f9a2;
#using script_9b5f893c39bde3a;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\weapon;
#using scripts\mp\supers;

#namespace namespace_4cfdd43ee1801537;

function autoexec main() {
  system::function_eca4bddb3f37e51b();

  if(!powerups::function_66b5c6704004966d("remove_ammo")) {
    return;
  }

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x2e>", "<dev string:x55>", &function_18dc6b9f704793c8);
  devgui::function_cd4e263c1f3018ae("<dev string:x6e>", "<dev string:x93>", &function_18dc6b9f704793c8);
  devgui::function_77df7fe7dd273e10();
}

function function_18dc6b9f704793c8(params) {
  foreach(player in level.players) {
    if(player.team == params[0]) {
      player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc("<dev string:xaa>", powerups::function_f379817a62e3850c("<dev string:xaa>", 1));
      player thread function_f2ee626e872fb6b3(powerups::function_f379817a62e3850c("<dev string:xaa>", 1));
    }
  }
}

function function_250ddcd667f0f04b(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  bundle = level.streakglobals.streakbundles["remove_ammo"];
  streakinfo.weaponname = bundle.deployweaponname;
  deployweaponobj = makeweapon(bundle.deployweaponname);
  deployresult = 1;

  if(!isDefined(streakinfo.var_3343592587469cb5)) {
    deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, deployweaponobj, 0);
  }

  function_baec4ab33b232829(streakinfo);
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });
  return true;
}

function function_8e36ab348c76f469() {
  assert(isPlayer(self), "<dev string:xb6>");
  streakinfo = killstreak_utility::createstreakinfo("remove_ammo", self);
  thread function_baec4ab33b232829(streakinfo);
}

function private function_baec4ab33b232829(streakinfo) {
  assert(isPlayer(self), "<dev string:xf2>");

  foreach(player in level.players) {
    if(player.team != self.team) {
      player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc("remove_ammo", powerups::function_f379817a62e3850c("remove_ammo", 1));
      player thread function_f2ee626e872fb6b3(powerups::function_f379817a62e3850c("remove_ammo", 1));
    }
  }
}

function function_f2ee626e872fb6b3(n_lifetime) {
  self notify(#"hash_f07625a3ec3532f9");
  self endon(#"hash_f07625a3ec3532f9");
  self endon(#"death", #"hash_3d68648f8d460626");
  n_start_time = gettime();

  if(!isDefined(n_lifetime)) {
    n_lifetime = powerups::function_f379817a62e3850c("remove_ammo", 1);
  }

  while(isalive(self) && n_start_time + n_lifetime * 1000 > gettime()) {
    primaryweapons = self.primaryweapons;
    currentprimaryweapon = self.currentprimaryweapon;

    if(currentprimaryweapon.ismelee) {
      function_ce51e5b5af4619b0(0);
    }

    var_97ed0f9a10cee08d = 0;

    foreach(weapon in primaryweapons) {
      var_efe292aab202dd44 = self getweaponammostock(weapon);

      if(var_efe292aab202dd44 > 0 && !issubstr(weapon.magazine, "beltfed")) {
        var_97ed0f9a10cee08d = 1;
        self setweaponammostock(weapon, var_efe292aab202dd44 - 1);

        if(weapon == currentprimaryweapon) {
          function_ce51e5b5af4619b0(2);
        }

        continue;
      }

      var_3bb181f15a404e4e = self getweaponammoclip(weapon);

      if(var_3bb181f15a404e4e > 0) {
        var_97ed0f9a10cee08d = 1;
        self setweaponammoclip(weapon, var_3bb181f15a404e4e - 1);

        if(weapon == currentprimaryweapon) {
          function_ce51e5b5af4619b0(1);
        }

        continue;
      }

      if(weapon::isakimbo(weapon)) {
        var_e1ae531f84d0aeaf = self getweaponammoclip(weapon, "left");

        if(var_e1ae531f84d0aeaf > 0) {
          var_97ed0f9a10cee08d = 1;
          self setweaponammoclip(weapon, var_e1ae531f84d0aeaf - 1, "left");

          if(weapon == currentprimaryweapon) {
            function_ce51e5b5af4619b0(1);
          }

          continue;
        }
      }

      if(weapon.hasalternate) {
        weaponaltobj = weapon getaltweapon();
        var_4ebc463cb7d25cd0 = self getweaponammostock(weaponaltobj);

        if(var_4ebc463cb7d25cd0 > 0) {
          var_97ed0f9a10cee08d = 1;
          self setweaponammostock(weaponaltobj, var_4ebc463cb7d25cd0 - 1);

          if(weaponaltobj == currentprimaryweapon) {
            function_ce51e5b5af4619b0(2);
          }

          continue;
        }

        var_66a392508ce2677e = self getweaponammoclip(weaponaltobj);

        if(var_66a392508ce2677e > 0) {
          var_97ed0f9a10cee08d = 1;
          self setweaponammoclip(weaponaltobj, var_66a392508ce2677e - 1);

          if(weaponaltobj == currentprimaryweapon) {
            function_ce51e5b5af4619b0(1);
          }

          continue;
        }
      }

      if(weapon == currentprimaryweapon) {
        function_ce51e5b5af4619b0(0);
      }
    }

    var_c0c4324d255baab3 = supers_mp::getcurrentsuper();

    if(isDefined(var_c0c4324d255baab3) && !var_c0c4324d255baab3.isinuse && !var_97ed0f9a10cee08d && var_c0c4324d255baab3.basepoints > 0) {
      var_b602dcf2c14220a2 = var_c0c4324d255baab3.basepoints;
      var_d3a02e794369ceb7 = self.overclockcharge;

      if(isDefined(var_d3a02e794369ceb7) && isDefined(self.perks["specialty_overcharge_field_upgrade"]) && var_d3a02e794369ceb7 > 0) {
        supers_mp::function_1f9b6b3c1d1f1404(0);
      }

      if(var_b602dcf2c14220a2 > 0) {
        if(var_b602dcf2c14220a2 >= supers_mp::getsuperpointsneeded(var_c0c4324d255baab3)) {
          perkpackage::perkpackage_reset();
        }

        supers_mp::setsuperbasepoints(var_b602dcf2c14220a2 - 1);
      }
    }

    wait 0.1;
  }

  function_ce51e5b5af4619b0(0);
}

function function_f7994094f16988c2() {
  self notify(#"hash_3d68648f8d460626");
  function_ce51e5b5af4619b0(0);
}

function private function_ce51e5b5af4619b0(var_dd00f422d6a515c5 = 0) {
  if(!isDefined(self.var_b4c0b881c088a66e)) {
    self.var_b4c0b881c088a66e = 0;
  }

  if(var_dd00f422d6a515c5 == self.var_b4c0b881c088a66e) {
    return;
  }

  switch (var_dd00f422d6a515c5) {
    case 0:
      self setclientomnvar("ui_zm_clip_ammo_loss_enabled", 0);
      self setclientomnvar("ui_zm_stock_ammo_loss_enabled", 0);
      break;
    case 1:
      self setclientomnvar("ui_zm_clip_ammo_loss_enabled", 1);
      self setclientomnvar("ui_zm_stock_ammo_loss_enabled", 0);
      break;
    case 2:
      self setclientomnvar("ui_zm_clip_ammo_loss_enabled", 0);
      self setclientomnvar("ui_zm_stock_ammo_loss_enabled", 1);
      break;
    default:
      break;
  }

  self.var_b4c0b881c088a66e = var_dd00f422d6a515c5;
}

function function_d1754b54f23f42ce() {
  thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc("remove_ammo", powerups::function_f379817a62e3850c("remove_ammo", 1));
  thread function_f2ee626e872fb6b3(powerups::function_f379817a62e3850c("remove_ammo", 1));
}