/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_bosses.gsc
*************************************************/

#using scripts\mp\br\gametypes\br_strongholds.gsc;
#using scripts\mp\br\gametypes\br_bosses_mi8jugg.gsc;
#using scripts\mp\ai_mp_controller;

#namespace br_bosses;

function initbosses() {
  level endon(#"game_ended");

  if(br_strongholds::function_15f893a51b7d6d7c()) {
    level waittill(#"hash_b9d03524089b1656");
  } else {
    while(!isDefined(level.var_df22daa69acc2d5) || !level.var_df22daa69acc2d5.var_6dc29464d93d3edd) {
      waitframe();
    }
  }

  level.bosses = [];
  br_bosses_mi8jugg::mi8jugg_register();

  if(isDefined(level.var_c09424dccafb5131)) {
    foreach(var_c6dee3e34e6d40a9 in level.var_c09424dccafb5131) {
      [[var_c6dee3e34e6d40a9]]();
    }
  }

  foreach(boss in level.bosses) {
    if(getdvarint(hashcat(@ "scr_", boss.name, "_disabled"), 0) > 0) {
      boss.disabled = 1;
      continue;
    }

    if(isDefined(boss.initfunc)) {
      [[boss.initfunc]](boss);
    }
  }

  ai_mp_controller::function_7f833bacb64445a6();

  level thread function_e9812a02bc402039();

  foreach(boss in level.bosses) {
    if(!boss.disabled && isDefined(boss.var_3e06982b5b53e7a)) {
      level thread[[boss.var_3e06982b5b53e7a]]();
    }
  }
}

function function_9421c9785598d4b2(funcpointer) {
  if(!isDefined(funcpointer)) {
    return;
  }

  if(!isDefined(level.var_c09424dccafb5131)) {
    level.var_c09424dccafb5131 = [];
  }

  level.var_c09424dccafb5131[level.var_c09424dccafb5131.size] = funcpointer;
}

function registerboss(detailsstruct) {
  level.bosses[detailsstruct.name] = detailsstruct;
}

function spawnboss(name, node) {
  return [[level.bosses[name].spawnfunc]](node);
}

function function_8c64e1696564998f(name) {
  if(!level.var_59ee0e50e002334f) {
    return;
  }

  foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
    if(!isDefined(fortress.boss)) {
      continue;
    }

    if(isDefined(fortress.boss) && fortress.boss.size == 0) {
      continue;
    }

    if(randomfloat(1) <= level.var_1787461f8b1c2f0f) {
      node = fortress.boss[randomint(fortress.boss.size)];
      boss = spawnboss(name, node);

      if(isDefined(boss)) {
        fortress.var_7122779b17a63699[fortress.var_7122779b17a63699.size] = boss;
        boss.fortress = fortress;
      }
    }
  }
}

function function_2fc885345d040baf(name, var_4d3a4e313aecf79c) {
  self.var_4f8a92ebabf37ee = 0;
  self.var_2517193969180a2e = var_4d3a4e313aecf79c;

  if(getdvarint(@ "hash_b3a452dbb8a7c28", 0) > 0) {
    self function_e2952bb17f46a796(1, 4, level.bosses[name].uiname);
  }

  self function_1b0b5d1c994e3a69();
  thread function_28402a8ce3e5a94c(name);
}

function function_28402a8ce3e5a94c(name) {
  level endon(#"game_ended");
  self waittill(#"death", killer);
}

function function_e9812a02bc402039() {
  level endon(#"game_ended");

  while(true) {
    node = spawnStruct();
    node.origin = getclosestpointonnavmesh(level.players[0].origin + anglesToForward(level.players[0].angles) * 128);
    node.angles = level.players[0].angles;

    foreach(boss in level.bosses) {
      if(getdvarint(hashcat(@ "hash_99aa34f6e7fd419b", boss.name), 0)) {
        level thread debug_spawnboss(boss.name, node);
        setDvar(hashcat(@ "hash_99aa34f6e7fd419b", boss.name), 0);
      }
    }

    wait 1;
  }
}

function debug_spawnboss(name, node) {
  level endon(#"hash_4d80cfc5e73f09b3");
  boss = [[level.bosses[name].spawnfunc_debug]](node);
  boss.var_de04c2fb38eec74a = 1;
  boss.var_1db1f2ef9c7f9036 = 350;
  boss.var_aaf12cbad4692c1b = 150;
  boss.goalheight = 80;
  boss.allowlongdeath = 1;
  boss.maxhealth = int(level.var_82b487c6eeaa99b9 * level.var_b2613d846d7edd32);
  boss.health = int(level.var_82b487c6eeaa99b9 * level.var_b2613d846d7edd32);
  boss.maxarmorhealth = int(level.var_9eae17470d33fc2d * level.var_38f3d6c9dca9ace);
  boss.armorhealth = int(level.var_9eae17470d33fc2d * level.var_38f3d6c9dca9ace);
  boss.var_b4f0389b47375993 = int(level.var_63383f67bf1f6c49 * level.var_1148e08e2afb2c82);
  boss.helmethealth = int(level.var_63383f67bf1f6c49 * level.var_1148e08e2afb2c82);
  level thread function_f69affa8cf63ac05(boss);
  level notify(#"hash_4d80cfc5e73f09b3");
}

function function_f69affa8cf63ac05(boss) {
  boss endon(#"death");

  while(true) {
    waitframe();

    if(isDefined(boss)) {
      debugstar(boss.origin + (0, 0, 60), (0, 1, 0), 1, "<dev string:x24>" + boss.helmethealth + "<dev string:x32>" + boss.var_b4f0389b47375993, 0.3);
      debugstar(boss.origin + (0, 0, 40), (0, 1, 0), 1, "<dev string:x34>" + boss.armorhealth + "<dev string:x32>" + boss.maxarmorhealth, 0.3);
      debugstar(boss.origin + (0, 0, 20), (0, 1, 0), 1, "<dev string:x41>" + boss.health + "<dev string:x32>" + boss.maxhealth, 0.3);
    }
  }
}

# /