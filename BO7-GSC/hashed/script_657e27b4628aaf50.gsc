/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_657e27b4628aaf50.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_1ade2fa7cae9593d;
#using scripts\mp\zm\points.gsc;
#using scripts\mp\currency.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item_weapon;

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
  utility::registersharedfunc(#"relics", #"hash_d2312c9999217d41", &function_f6ef95770f20fc2c);
  utility::registersharedfunc(#"relics", #"hash_a7c8a84866311024", &function_90442c590e60cb05);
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
  level.var_ce5e5942087ede11 = [];
  level.var_acf4b75304823180 = 0;
  level.var_7b4a8d359bf67f40 = 0;

  foreach(tier in var_69d09d96b8f22349.tiers) {
    var_7a10abc314a9966 = getscriptbundle(tier.relictier);

    foreach(Relic in var_7a10abc314a9966.relics) {
      if(isDefined(Relic.relicdata)) {
        var_4446fb7b6b8c9fc2 = getscriptbundle(Relic.relicdata);
        var_4446fb7b6b8c9fc2.tier = var_7a10abc314a9966.tierlevel;
        var_4446fb7b6b8c9fc2.var_81af4ba73c23b8c7 = var_7a10abc314a9966.pointvalue;
        level.var_c4ffb30e278ebec8[Relic.relicdata] = var_4446fb7b6b8c9fc2;
      }
    }
  }

  for(i = 0; i < var_d77677713182251d.relics.size; i++) {
    Relic = var_d77677713182251d.relics[i];

    if(isDefined(Relic.relicdata)) {
      level.var_88970ec02bececd1[Relic.relicdata] = i;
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

  if(level.var_d73c5ded92f4f4bd && var_acf4b75304823180 < 9) {
    var_acf4b75304823180 = max(var_acf4b75304823180, 9);
  }

  if(hasomnvar(o "ui_zm_active_relics_list")) {
    setomnvar(o "ui_zm_active_relics_list", var_c81319ca84fb4a02);
  }

  level.var_acf4b75304823180 = var_acf4b75304823180;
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
      if(function_9ee232e9e55c3939(level.var_c4ffb30e278ebec8[var_8f2c893a39607791].modifiertype) && !level.var_c4ffb30e278ebec8[var_8f2c893a39607791].var_a618fca68a25392d) {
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

  level.var_7b4a8d359bf67f40 = 0;

  if(!isDefined(var_7bd746a6e6cb6f16)) {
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
  } else {
    level.var_48e2b36291b57f44 = 4;
    var_6f7271c66f5b7c10 = 0;
    utility::clearsharedfunc(#"relics", #"hash_459bf078b969217d");
  }

  if(var_7bd746a6e6cb6f16 >= 9) {
    level.var_7b4a8d359bf67f40 = 3;
    level.var_eda995bb839c4aa = 4;
  } else {
    level.var_eda995bb839c4aa = 3;
  }

  logstring("[R_MOD] Relic Tier " + level.var_7b4a8d359bf67f40 + " set");
  setomnvar("ui_show_weapon_upgrade_tier_5", var_6f7271c66f5b7c10);

  if(hasomnvar("ui_zm_relic_tier")) {
    setomnvarforallclients("ui_zm_relic_tier", level.var_7b4a8d359bf67f40 ?? 0);
  }

  level notify(#"hash_90aece406cb67b1a");
}

function function_3c4c699ae2f0f4c0(var_fc41eca063b9cd54) {
  if(!isPlayer(self)) {
    return;
  }

  var_acf4b75304823180 = 0;

  for(i = 0; i < 30; i++) {
    var_63dea6fc4545be8a = self getplayerdata(level.loadoutdata, "relicRefs", i);

    if(var_63dea6fc4545be8a != % "") {
      var_81af4ba73c23b8c7 = level.var_c4ffb30e278ebec8[var_63dea6fc4545be8a].var_81af4ba73c23b8c7;

      if(var_81af4ba73c23b8c7) {
        var_acf4b75304823180 += var_81af4ba73c23b8c7;

        if(var_fc41eca063b9cd54) {
          logstring("[R_MOD] Player: " + self.name + " has relic equipped in loadouts to calculate tier power: " + var_63dea6fc4545be8a + " , " + level.var_c4ffb30e278ebec8[var_63dea6fc4545be8a].lootid);
        }
      }
    }
  }

  return function_d9c278a74fb2ce12(var_acf4b75304823180) ?? 0;
}

function function_d9c278a74fb2ce12(var_7bd746a6e6cb6f16) {
  if(var_7bd746a6e6cb6f16 >= 9) {
    return 3;
  }

  if(var_7bd746a6e6cb6f16 >= 6) {
    return 2;
  }

  if(var_7bd746a6e6cb6f16 >= 3) {
    return 1;
  }

  return 0;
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

function function_f6ef95770f20fc2c(var_4446fb7b6b8c9fc2) {
  if(!isDefined(var_4446fb7b6b8c9fc2)) {
    return;
  }

  if(function_9ee232e9e55c3939(var_4446fb7b6b8c9fc2.modifiertype)) {
    return;
  }

  function_a679fb14a3fcb594(var_4446fb7b6b8c9fc2);
  level thread utility::callsharedfunc(var_4446fb7b6b8c9fc2.modifiertype, #"hash_3802c55cdf341a6b");
  var_8f2c893a39607791 = loot::function_f54ecb89dfab8e8c(var_4446fb7b6b8c9fc2.lootid);
  var_596590136b015a9e = getxhashasset("relic:" + var_8f2c893a39607791);
  level.var_c81319ca84fb4a02 = level.var_c81319ca84fb4a02 ?? 0;
  logstring("[R_MOD] Relic Activated " + var_596590136b015a9e + " , " + level.var_c4ffb30e278ebec8[var_596590136b015a9e].lootid);
  var_b802dd8528f0ab63 = level.var_88970ec02bececd1[var_596590136b015a9e];

  if(var_b802dd8528f0ab63 >= 0 && var_b802dd8528f0ab63 < 30) {
    level.var_c81319ca84fb4a02 |= 1 << var_b802dd8528f0ab63;
  }

  if(hasomnvar(o "ui_zm_active_relics_list")) {
    setomnvar(o "ui_zm_active_relics_list", level.var_c81319ca84fb4a02);
  }

  level.var_acf4b75304823180 += level.var_c4ffb30e278ebec8[var_596590136b015a9e].var_81af4ba73c23b8c7;
  level function_600d3110fc691635(level.var_acf4b75304823180);
  level.var_ce5e5942087ede11 = arraycombineunique(level.var_ce5e5942087ede11, [var_596590136b015a9e]);
}

function function_90442c590e60cb05(var_4446fb7b6b8c9fc2) {
  if(!isDefined(var_4446fb7b6b8c9fc2)) {
    return;
  }

  if(!function_9ee232e9e55c3939(var_4446fb7b6b8c9fc2.modifiertype)) {
    return;
  }

  var_8f2c893a39607791 = loot::function_f54ecb89dfab8e8c(var_4446fb7b6b8c9fc2.lootid);
  var_596590136b015a9e = getxhashasset("relic:" + var_8f2c893a39607791);
  level.var_acf4b75304823180 -= level.var_c4ffb30e278ebec8[var_596590136b015a9e].var_81af4ba73c23b8c7;
  level function_600d3110fc691635(level.var_acf4b75304823180);
  function_7231125c7dc64d83(var_4446fb7b6b8c9fc2);
  level thread utility::callsharedfunc(var_4446fb7b6b8c9fc2.modifiertype, #"hash_eb4ac69bf458f466");
}

function private on_player_connect(params) {
  if(level.onlinegame) {
    if(!self isfireteamleader()) {
      return;
    }
  }

  if(level.gametypebundle.var_30aa49931c90db80) {
    logstring("[R_MOD] This gametype has disabled relic loadouts, skipping relic host acceptance for players");
    return;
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
  if(!isPlayer(self)) {
    return;
  }

  if(!level.var_1e5fece4732c78aa) {
    logstring("[R_MOD] Activating relics from chosen Host Player: " + self.name);
    level.var_ce5e5942087ede11 = [];
    level.var_1e5fece4732c78aa = 1;

    for(i = 0; i < 30; i++) {
      if(isPlayer(self)) {
        var_63dea6fc4545be8a = self getplayerdata(level.loadoutdata, "relicRefs", i);

        if(var_63dea6fc4545be8a != % "") {
          level.var_ce5e5942087ede11[i] = var_63dea6fc4545be8a;
          logstring("[R_MOD] Host Player: " + self.name + " has relic equipped in loadouts to activate: " + var_63dea6fc4545be8a + " , " + level.var_c4ffb30e278ebec8[var_63dea6fc4545be8a].lootid);
        }
      }
    }

    if(zm_save::function_fcccc3d2a616b1c7() && isPlayer(self)) {
      level.var_ce5e5942087ede11 = zm_save::function_7d570d0ea93c8336();
      logstring("[R_MOD] " + self.name + " has relics from a save file, overriding relics equipped...!");

      foreach(Relic in level.var_ce5e5942087ede11) {
        if(isPlayer(self)) {
          logstring("[R_MOD] " + self.name + " has relic loaded from save: " + Relic + " , " + level.var_c4ffb30e278ebec8[Relic].lootid);
        }
      }
    }

    level notify(#"hash_9ba9308ab275e18b");
    function_c77b86d2155c15cc();

    if(isPlayer(self)) {
      function_a4cda1b0408df7aa();
    }
  }
}

function private function_b75d41b9fd1f6418(var_9ad0e0906274fad3) {
  self notify(#"hash_ac3e5e0728146f9");
  self endon(#"hash_ac3e5e0728146f9");
  level endon(#"game_ended");

  if(!level.onlinegame) {
    logstring("[R_MOD] Activating relics for local game");
    var_9ad0e0906274fad3 thread function_f71b1f42ab93ba49();
    return;
  }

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
  var_cb2799a547492902 = function_67dedd4dfe00a4ef(level.var_3b75e07ce6ab919f);

  if(!isDefined(var_cb2799a547492902)) {
    logstring("[R MOD] FAILED to find a host to activate zm_rb_r_mod relics system! Using random player!");
    var_e68194f99c96a2c5 = arraycopy(level.players);
    var_e68194f99c96a2c5 = function_5713d46873b29625(var_e68194f99c96a2c5);
    var_cb2799a547492902 = utility::array_random(var_e68194f99c96a2c5);
  }

  if(var_cb2799a547492902) {
    var_cb2799a547492902 thread function_f71b1f42ab93ba49();
  }

  function_60456126ca4fb69f(level.var_3b75e07ce6ab919f);
}

function private function_67dedd4dfe00a4ef(var_12029aec2725403f) {
  if(!isarray(var_12029aec2725403f)) {
    return;
  }

  var_12029aec2725403f = function_5713d46873b29625(var_12029aec2725403f);

  if(!var_12029aec2725403f.size > 0) {
    return;
  }

  var_cb2799a547492902 = utility::array_random(var_12029aec2725403f);
  logstring("[R_MOD] {P0} " + var_cb2799a547492902.name + " has been randomly chosen as base host to compare!");
  var_17459a446bd28169 = var_cb2799a547492902 getfireteammembers() ?? [];
  var_17459a446bd28169[var_17459a446bd28169.size] = var_cb2799a547492902;
  var_40fc44ea1d7f9aa0 = [];
  var_6d993ca541dd6d8d = [];
  var_258684e3d67a36fe = var_cb2799a547492902 function_3c4c699ae2f0f4c0();
  var_cb1552c1c08601ff = var_17459a446bd28169.size;

  foreach(var_6a699958aeb46700 in var_12029aec2725403f) {
    if(!isPlayer(var_6a699958aeb46700)) {
      continue;
    }

    if(var_6a699958aeb46700 != var_cb2799a547492902) {
      var_31462e37e47a7562 = var_6a699958aeb46700 getfireteammembers() ?? [];
      var_31462e37e47a7562 = arraycombineunique(var_31462e37e47a7562, [var_6a699958aeb46700]);
      var_17459a446bd28169 = var_cb2799a547492902 getfireteammembers() ?? [];
      var_17459a446bd28169 = arraycombineunique(var_17459a446bd28169, [var_cb2799a547492902]);

      if(var_31462e37e47a7562.size > var_17459a446bd28169.size) {
        logstring("[R_MOD] {P1} " + var_6a699958aeb46700.name + " has party size of " + var_31462e37e47a7562.size + " which is greater than prev host, " + var_cb2799a547492902.name + " with party size of " + var_17459a446bd28169.size);
        var_cb2799a547492902 = var_6a699958aeb46700;
        var_cb1552c1c08601ff = var_31462e37e47a7562.size;
      }
    }
  }

  logstring("[R_MOD] {P1} " + "Largest party size found! - " + var_cb1552c1c08601ff);

  foreach(var_6a699958aeb46700 in var_12029aec2725403f) {
    if(!isPlayer(var_6a699958aeb46700)) {
      continue;
    }

    var_31462e37e47a7562 = var_6a699958aeb46700 getfireteammembers() ?? [];
    var_31462e37e47a7562 = arraycombineunique(var_31462e37e47a7562, [var_6a699958aeb46700]);

    if(var_31462e37e47a7562.size == var_cb1552c1c08601ff) {
      if(!arraycontains(var_40fc44ea1d7f9aa0, var_6a699958aeb46700)) {
        var_40fc44ea1d7f9aa0[var_40fc44ea1d7f9aa0.size] = var_6a699958aeb46700;
        logstring("[R_MOD] {P1} " + var_6a699958aeb46700.name + " has largest party size of " + var_31462e37e47a7562.size + " which is the largest found: " + var_cb1552c1c08601ff);
      }
    }
  }

  logstring("[R_MOD] {P1} " + "There are " + var_40fc44ea1d7f9aa0.size + " parties with the same largest size! ");

  if(var_40fc44ea1d7f9aa0.size == 1) {
    logstring("[R_MOD] {P1} " + var_cb2799a547492902.name + " has largest party size of all possible hosts! ==> Priority 1 relic selection success! <==");
    return var_cb2799a547492902;
  }

  logstring("[R_MOD] {P1} " + "No host found based on largest party size! " + var_40fc44ea1d7f9aa0.size + " parties found with same size of: " + var_cb1552c1c08601ff + " ! Starting Priority 2!");

  foreach(var_6a699958aeb46700 in var_40fc44ea1d7f9aa0) {
    if(!isPlayer(var_6a699958aeb46700)) {
      continue;
    }

    var_bc83466056acd50a = var_cb2799a547492902 function_3c4c699ae2f0f4c0();
    var_64ccea756f58f514 = var_6a699958aeb46700 function_3c4c699ae2f0f4c0();

    if(var_6a699958aeb46700 != var_cb2799a547492902) {
      if(var_64ccea756f58f514 > var_bc83466056acd50a) {
        logstring("[R_MOD] {P2} " + var_6a699958aeb46700.name + " has a higher tier power of: " + var_64ccea756f58f514 + " than " + var_cb2799a547492902.name + " who has a tier of: " + var_bc83466056acd50a);
        var_cb2799a547492902 = var_6a699958aeb46700;
        var_258684e3d67a36fe = var_64ccea756f58f514;
      }
    }
  }

  logstring("[R_MOD] {P2} " + "Highest tier power found! - " + var_258684e3d67a36fe);

  foreach(var_6a699958aeb46700 in var_40fc44ea1d7f9aa0) {
    if(!isPlayer(var_6a699958aeb46700)) {
      continue;
    }

    var_64ccea756f58f514 = var_6a699958aeb46700 function_3c4c699ae2f0f4c0();

    if(var_64ccea756f58f514 == var_258684e3d67a36fe) {
      if(!arraycontains(var_6d993ca541dd6d8d, var_6a699958aeb46700)) {
        var_6d993ca541dd6d8d[var_6d993ca541dd6d8d.size] = var_6a699958aeb46700;
        logstring("[R_MOD] {P2} " + var_6a699958aeb46700.name + " has tier power of " + var_64ccea756f58f514 + " which is the same as the highest of: " + var_258684e3d67a36fe);
      }
    }
  }

  logstring("[R_MOD] {P2} " + "There are " + var_6d993ca541dd6d8d.size + " parties with the same highest tier! ");

  if(var_6d993ca541dd6d8d.size == 1) {
    logstring("[R_MOD] {P2} " + var_cb2799a547492902.name + " has highest tier power of all possible hosts! ==> Priority 2 relic selection success! <==");
    return var_cb2799a547492902;
  }

  logstring("[R_MOD] {P2} " + "No host found based on higher tier power! " + var_6d993ca541dd6d8d.size + " parties found with tier power of: " + var_258684e3d67a36fe + " ! Selecting random host!");
  var_6d993ca541dd6d8d = function_5713d46873b29625(var_6d993ca541dd6d8d);
  var_12029aec2725403f = function_5713d46873b29625(var_12029aec2725403f);
  var_cb2799a547492902 = utility::array_random(var_6d993ca541dd6d8d) ?? utility::array_random(var_12029aec2725403f);
  logstring("[R_MOD] {P3} " + var_cb2799a547492902.name + " has been randomly chosen!");
  return var_cb2799a547492902;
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

function function_60456126ca4fb69f(var_33305eede20aa83f) {
  if(!level.onlinegame) {
    return;
  }

  if(var_33305eede20aa83f.size > 0) {
    foreach(leader in var_33305eede20aa83f) {
      if(!isPlayer(leader)) {
        continue;
      }

      Party = leader getfireteammembers();
      relic_tier = leader function_3c4c699ae2f0f4c0(1);
      Party[Party.size] = leader;

      if(Party.size > 0) {
        foreach(member in Party) {
          if(!isPlayer(member)) {
            continue;
          }

          params = {
            #var_29c7001cc55ded5a: leader, #relic_tier: relic_tier, #player: member
          };
          member callback::callback(#"hash_15f7f10acc723bdf", params);
        }
      }
    }
  }
}

function function_a4cda1b0408df7aa() {
  if(!isPlayer(self)) {
    return;
  }

  relic_tier = function_3c4c699ae2f0f4c0();
  params = {
    #relic_tier: relic_tier, #player: self
  };
  callback::callback(#"hash_e0046e014f9385eb", params);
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