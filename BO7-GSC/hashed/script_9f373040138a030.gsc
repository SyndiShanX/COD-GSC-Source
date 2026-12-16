/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_9f373040138a030.gsc
*********************************************/

#using script_3a9d7a7cfee99885;
#using script_616f413c6c20f99;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item_weapon;
#using scripts\zm\systems\zm_save;

#namespace namespace_c4ffb30e278ebec8;

function private autoexec __init__system__() {
  system::register(#"hash_a5baf3b25f416535", undefined, undefined, &function_7b876e272c56997d);
}

function function_7b876e272c56997d() {
  if(!getdvarint(@ "hash_70ef86ad43e08120", 0) && !level.var_8a98c33a6b47db4a) {
    return;
  }

  logstring("[R_MOD] ZM Relics System Enabled!");
  utility::registersharedfunc(#"relics", #"hash_9264c89cf44e24ee", &function_9ee232e9e55c3939);
  utility::registersharedfunc(#"relics", #"hash_66ee99fca8e95362", &function_aaec245d0ee7dcf1);
  callback::add(#"player_connect", &on_player_connect);
  callback::add(#"player_spawned", &on_player_spawned);
  var_69d09d96b8f22349 = getscriptbundle(level.gamemodebundle.var_b7994ac1763d1e11);
  var_6c0307fcd5dfac8b = getscriptbundle(var_69d09d96b8f22349.var_bba668e07957b2cf);
  var_1f75d76fc6408a26 = getscriptbundle(var_69d09d96b8f22349.var_57b3b809f2f1702c);
  var_101696f8e2a7ac3c = getscriptbundle(var_69d09d96b8f22349.var_b1f3974b871b7c6);
  var_d77677713182251d = getscriptbundle(level.gamemodebundle.reliclist);
  level.var_7cbe31c66e6e65da["easy"] = var_6c0307fcd5dfac8b;
  level.var_7cbe31c66e6e65da["medium"] = var_1f75d76fc6408a26;
  level.var_7cbe31c66e6e65da["hard"] = var_101696f8e2a7ac3c;
  level.var_c4ffb30e278ebec8 = [];
  level.var_6b7d0ff3117537fa = [];
  level.var_88970ec02bececd1 = [];
  level.var_7b4a8d359bf67f40 = 0;

  foreach(tier in var_69d09d96b8f22349.tiers) {
    var_7a10abc314a9966 = getscriptbundle(tier.relictier);

    foreach(var_2153e39e051f5b91 in var_7a10abc314a9966.relics) {
      if(isDefined(var_2153e39e051f5b91.relicdata)) {
        var_4446fb7b6b8c9fc2 = getscriptbundle(var_2153e39e051f5b91.relicdata);
        var_4446fb7b6b8c9fc2.tier = var_7a10abc314a9966.tierlevel;
        var_4446fb7b6b8c9fc2.var_81af4ba73c23b8c7 = var_7a10abc314a9966.pointvalue;
        level.var_c4ffb30e278ebec8[var_2153e39e051f5b91.relicdata] = var_4446fb7b6b8c9fc2;
      }
    }
  }

  for(i = 0; i < var_d77677713182251d.relics.size; i++) {
    var_2153e39e051f5b91 = var_d77677713182251d.relics[i];

    if(isDefined(var_2153e39e051f5b91.relicdata)) {
      level.var_88970ec02bececd1[var_2153e39e051f5b91.relicdata] = i;
    }
  }

  level notify(#"hash_38487d69ab8cc844");

  level thread function_43a82c3a97d4acab();
}

function function_c77b86d2155c15cc() {
  var_acf4b75304823180 = 0;
  var_c81319ca84fb4a02 = 0;

  for(i = 0; i < 30; i++) {
    var_8f2c893a39607791 = level.var_ce5e5942087ede11[i];
    dvar_name = hashcat(@ "hash_9cf051c5ca1a59b", i);
    var_761653001e1ccfa2 = getDvar(dvar_name);

    if(var_761653001e1ccfa2) {
      var_8f2c893a39607791 = getxhashasset(var_761653001e1ccfa2);
      level.var_ce5e5942087ede11[i] = var_8f2c893a39607791;
    }

    if(var_8f2c893a39607791 && level.var_c4ffb30e278ebec8[var_8f2c893a39607791]) {
      if(!function_9ee232e9e55c3939(level.var_c4ffb30e278ebec8[var_8f2c893a39607791].modifiertype)) {
        var_81af4ba73c23b8c7 = level.var_c4ffb30e278ebec8[var_8f2c893a39607791].var_81af4ba73c23b8c7;

        if(var_81af4ba73c23b8c7) {
          var_acf4b75304823180 += var_81af4ba73c23b8c7;
        }

        function_a679fb14a3fcb594(level.var_c4ffb30e278ebec8[var_8f2c893a39607791]);
        level thread utility::callsharedfunc(level.var_c4ffb30e278ebec8[var_8f2c893a39607791].modifiertype, #"hash_3802c55cdf341a6b");
        logstring("[R_MOD] Relic Activated " + var_8f2c893a39607791 + " , " + level.var_c4ffb30e278ebec8[var_8f2c893a39607791].lootid);
        var_b802dd8528f0ab63 = level.var_88970ec02bececd1[var_8f2c893a39607791];

        if(var_b802dd8528f0ab63 >= 0 && var_b802dd8528f0ab63 < 30) {
          var_c81319ca84fb4a02 |= 1 << var_b802dd8528f0ab63;
        }
      }
    }
  }

  if(hasomnvar(o "hash_d98f3779e5ca8cce")) {
    setomnvar(o "hash_d98f3779e5ca8cce", var_c81319ca84fb4a02);
  }

  level function_600d3110fc691635(var_acf4b75304823180);
  level callback::callback(#"hash_c732ce615c8866c9");
}

function function_8603fa8bc8d11175() {
  for(i = 0; i < 30; i++) {
    var_8f2c893a39607791 = level.var_ce5e5942087ede11[i];
    dvar_name = hashcat(@ "hash_9cf051c5ca1a59b", i);
    var_761653001e1ccfa2 = getDvar(dvar_name);

    if(var_761653001e1ccfa2) {
      var_8f2c893a39607791 = getxhashasset(var_761653001e1ccfa2);
    }

    if(var_8f2c893a39607791 && level.var_c4ffb30e278ebec8[var_8f2c893a39607791]) {
      if(function_9ee232e9e55c3939(level.var_c4ffb30e278ebec8[var_8f2c893a39607791].modifiertype)) {
        function_7231125c7dc64d83(level.var_c4ffb30e278ebec8[var_8f2c893a39607791]);
        level thread utility::callsharedfunc(level.var_c4ffb30e278ebec8[var_8f2c893a39607791].modifiertype, #"hash_eb4ac69bf458f466");
      }
    }
  }

  level notify(#"relics_deactivated");
  level callback::callback(#"relics_deactivated");
}

function private function_600d3110fc691635(var_7bd746a6e6cb6f16) {
  var_ed7a80d4f2139b5b = getdvarint(@ "hash_7e0cddb1a89e7964", 0);
  var_6f7271c66f5b7c10 = 0;

  if(var_ed7a80d4f2139b5b > 0) {
    switch (var_ed7a80d4f2139b5b) {
      case 1:
        var_7bd746a6e6cb6f16 = 3;
        break;
      case 2:
        var_7bd746a6e6cb6f16 = 6;
        break;
      case 3:
        var_7bd746a6e6cb6f16 = 9;
        break;
    }
  }

  if(!isDefined(var_7bd746a6e6cb6f16)) {
    level.var_7b4a8d359bf67f40 = 0;
    return;
  }

  if(var_7bd746a6e6cb6f16 >= 3) {
    level.var_7b4a8d359bf67f40 = 1;
  }

  if(var_7bd746a6e6cb6f16 >= 6) {
    level.var_7b4a8d359bf67f40 = 2;
    level.var_48e2b36291b57f44 = 5;
    var_6f7271c66f5b7c10 = 1;
    utility::registersharedfunc(#"relics", #"hash_459bf078b969217d", &function_f09353885602ac5e);
  }

  if(var_7bd746a6e6cb6f16 >= 9) {
    level.var_7b4a8d359bf67f40 = 3;
    level.var_eda995bb839c4aa = 4;
  }

  logstring("[R_MOD] Relic Tier " + level.var_7b4a8d359bf67f40 + " set");
  setomnvar("ui_show_weapon_upgrade_tier_5", var_6f7271c66f5b7c10);

  if(hasomnvar("ui_zm_relic_tier")) {
    setomnvarforallclients("ui_zm_relic_tier", level.var_7b4a8d359bf67f40 ?? 0);
  }

  level notify(#"hash_90aece406cb67b1a");
}

function function_9ee232e9e55c3939(var_ce0eb494afc89c78) {
  return isDefined(level.var_6b7d0ff3117537fa[var_ce0eb494afc89c78]);
}

function function_a679fb14a3fcb594(var_4446fb7b6b8c9fc2) {
  if(var_4446fb7b6b8c9fc2.modifiertype) {
    level.var_6b7d0ff3117537fa[var_4446fb7b6b8c9fc2.modifiertype] = var_4446fb7b6b8c9fc2;
  }
}

function function_7231125c7dc64d83(var_4446fb7b6b8c9fc2) {
  level.var_6b7d0ff3117537fa[var_4446fb7b6b8c9fc2.modifiertype] = undefined;
}

function function_d0c08a0a6af33ba3(tier) {
  difficulty = "";

  switch (tier) {
    case 1:
      difficulty = "easy";
      break;
    case 2:
      difficulty = "medium";
      break;
    case 3:
      difficulty = "hard";
      break;
    default:
      break;
  }

  return difficulty;
}

function function_aaec245d0ee7dcf1(var_149792b82e27cb20, var_101741bd5f07d40a, var_336e572560f614f7) {
  utility::registersharedfunc(var_149792b82e27cb20, #"hash_3802c55cdf341a6b", var_101741bd5f07d40a);
  utility::registersharedfunc(var_149792b82e27cb20, #"hash_eb4ac69bf458f466", var_336e572560f614f7);
}

function private on_player_connect(params) {
  if(level.onlinegame) {
    if(!self isfireteamleader()) {
      return;
    }
  }

  var_4c0546fc111ae20a = getdvarint(@ "hash_d6ebec1494a1d3e", 10000);

  if(!level.var_19895bd1ee8d1355) {
    logstring("[R_MOD] Relics host acceptance started at: " + gettime() + "ms , with cutoff after: " + var_4c0546fc111ae20a + "ms");
    level thread function_b75d41b9fd1f6418(self);
    level.var_19895bd1ee8d1355 = gettime();
  }

  var_850a8c8ee4021744 = abs(gettime() - level.var_19895bd1ee8d1355) <= var_4c0546fc111ae20a;

  if(var_850a8c8ee4021744) {
    if(!isDefined(level.var_3b75e07ce6ab919f)) {
      level.var_3b75e07ce6ab919f = [];
    }

    level.var_3b75e07ce6ab919f[level.var_3b75e07ce6ab919f.size] = self;
    logstring("[R_MOD] Player: " + self.name + " has been accepted as a possible host");
  }
}

function private function_f71b1f42ab93ba49() {
  if(!level.var_1e5fece4732c78aa) {
    logstring("[R_MOD] Activating relics from chosen Host Player: " + self.name);
    level.var_ce5e5942087ede11 = [];
    level.var_1e5fece4732c78aa = 1;

    for(i = 0; i < 30; i++) {
      var_63dea6fc4545be8a = self getplayerdata(level.loadoutdata, "relicRefs", i);

      if(var_63dea6fc4545be8a != % "") {
        level.var_ce5e5942087ede11[i] = var_63dea6fc4545be8a;
        logstring("[R_MOD] " + self.name + " has relic equipped in loadouts: " + var_63dea6fc4545be8a + " , " + level.var_c4ffb30e278ebec8[var_63dea6fc4545be8a].lootid);
      }
    }

    if(zm_save::function_fcccc3d2a616b1c7()) {
      level.var_ce5e5942087ede11 = zm_save::function_7d570d0ea93c8336();
      logstring("[R_MOD] " + self.name + " has relics from a save file, overriding relics equipped...!");

      foreach(var_2153e39e051f5b91 in level.var_ce5e5942087ede11) {
        logstring("[R_MOD] " + self.name + " has relic loaded from save: " + var_2153e39e051f5b91 + " , " + level.var_c4ffb30e278ebec8[var_2153e39e051f5b91].lootid);
      }
    }

    level notify(#"hash_9ba9308ab275e18b");
    function_c77b86d2155c15cc();
  }
}

function private function_b75d41b9fd1f6418(var_9ad0e0906274fad3) {
  self notify("ced239e4ebe43cb3");
  self endon("ced239e4ebe43cb3");
  level endon(#"game_ended");
  maxplayers = getdvarint(@ "party_maxplayers", 0);

  if(maxplayers == 1) {
    logstring("[R_MOD] Activating relics for solo game");

    if(isPlayer(var_9ad0e0906274fad3)) {
      var_9ad0e0906274fad3 thread function_f71b1f42ab93ba49();
    }

    return;
  } else if(function_7a3d4348b3110c54()) {
    logstring("[R_MOD] Activating relics for private/single party game");

    if(isPlayer(var_9ad0e0906274fad3)) {
      var_9ad0e0906274fad3 thread function_f71b1f42ab93ba49();
    }

    return;
  }

  var_38fa0507e009ceaf = getdvarint(@ "hash_d6ebec1494a1d3e", 10000);
  var_fc840c72213e7bb5 = utility::function_6f5d2e1f1ff70482(var_38fa0507e009ceaf);
  logstring("[R_MOD] Waiting for hosts to connect for public match...");
  wait var_fc840c72213e7bb5;
  var_cb2799a547492902 = utility::array_random(level.var_3b75e07ce6ab919f);
  var_cb2799a547492902 thread function_f71b1f42ab93ba49();
}

function private on_player_spawned(params) {
  if(!level.var_2d25ada27bbb5f35) {
    if(!self.var_56f927e6d4e82547) {
      wait 1;

      if(!isPlayer(self) || !isalive(self)) {
        return;
      }

      self.var_56f927e6d4e82547 = 1;
      var_d8884946ffaac5ee = 0;

      if(level.var_7b4a8d359bf67f40 >= 1) {
        points::function_40dc4b206b63ac2e(5000);
      }

      if(level.var_7b4a8d359bf67f40 >= 2) {
        var_d8884946ffaac5ee = 2;
      }

      if(level.var_7b4a8d359bf67f40 >= 3) {
        var_d8884946ffaac5ee = 3;
        currency::set_currency_amount(#"salvage", 500, "relic_tier");
      }

      if(var_d8884946ffaac5ee > 0) {
        weapons = self getweaponslist("primary");

        foreach(weapon in weapons) {
          if(weapon && item_weapon::function_fb81bd2fe070faa6(weapon) < var_d8884946ffaac5ee) {
            item_weapon::function_40e1cbd0e1f47d1a(weapon, var_d8884946ffaac5ee, 1);
          }
        }
      }
    }
  }

  if(hasomnvar("ui_zm_relic_tier")) {
    setomnvarforallclients("ui_zm_relic_tier", level.var_7b4a8d359bf67f40 ?? 0);
  }
}

function function_f09353885602ac5e(var_9e0a775c29d435f9, var_ab234575f400af66, var_60af2fe72497e9fe, var_828a5eadf1f1c0d4, var_2e66340bf05170e9, var_a46601faa1014d3f) {
  var_2a3f66dd2dec28e = 0.5;
  var_f47990d83c7467ca = var_ab234575f400af66 * (100 - var_2a3f66dd2dec28e) / 100;
  var_ee4976e1489e8105 = var_f47990d83c7467ca - var_ab234575f400af66 * var_60af2fe72497e9fe / 100;
  var_32b80ebe4592661b = var_ee4976e1489e8105 - var_ab234575f400af66 * var_828a5eadf1f1c0d4 / 100;
  var_8b2d3a1b8db5adea = var_32b80ebe4592661b - var_ab234575f400af66 * var_2e66340bf05170e9 / 100;

  if(var_9e0a775c29d435f9 >= var_f47990d83c7467ca) {
    return "gold";
  }

  if(var_9e0a775c29d435f9 >= var_ee4976e1489e8105) {
    return "orange";
  }

  if(var_9e0a775c29d435f9 >= var_32b80ebe4592661b) {
    return "purple";
  }

  if(var_9e0a775c29d435f9 >= var_8b2d3a1b8db5adea) {
    return "blue";
  }

  return "green";
}

function function_43a82c3a97d4acab() {
  devgui::function_9082edeb5db93280("<dev string:x24>");

  foreach(var_67ee68870815dc41, var_42fe1e632599ce53 in level.var_c4ffb30e278ebec8) {
    var_ead6cad3657a6923 = getxhashsourcename(var_67ee68870815dc41);
    var_ead6cad3657a6923 = removesubstr(var_ead6cad3657a6923, "<dev string:x2e>");
    devgui::function_cd4e263c1f3018ae("<dev string:x35>" + var_ead6cad3657a6923, "<dev string:x43>" + var_ead6cad3657a6923, &function_53e25d941a2a2971, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:x51>" + var_ead6cad3657a6923, "<dev string:x60>" + var_ead6cad3657a6923, &function_50851ccb1838e482, 0);
  }

  devgui::function_77df7fe7dd273e10();
}

function function_53e25d941a2a2971(params) {
  iprintlnbold("<dev string:x6f>" + params[0] + "<dev string:x7f>");
  var_596590136b015a9e = getxhashasset("<dev string:x2e>" + params[0]);
  function_a679fb14a3fcb594(level.var_c4ffb30e278ebec8[var_596590136b015a9e]);
  level thread utility::callsharedfunc(level.var_c4ffb30e278ebec8[var_596590136b015a9e].modifiertype, #"hash_3802c55cdf341a6b");
  level.var_ce5e5942087ede11[level.var_ce5e5942087ede11.size] = var_596590136b015a9e;
  level.var_ce5e5942087ede11 = arrayremoveduplicates(level.var_ce5e5942087ede11);
}

function function_50851ccb1838e482(params) {
  iprintlnbold("<dev string:x81>" + params[0] + "<dev string:x7f>");
  var_596590136b015a9e = getxhashasset("<dev string:x2e>" + params[0]);
  function_a679fb14a3fcb594(level.var_c4ffb30e278ebec8[var_596590136b015a9e]);
  level thread utility::callsharedfunc(level.var_c4ffb30e278ebec8[var_596590136b015a9e].modifiertype, #"hash_eb4ac69bf458f466");
  level.var_ce5e5942087ede11 = arrayremove(level.var_ce5e5942087ede11, var_596590136b015a9e);
}

# /