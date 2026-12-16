/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_dev.gsc
*******************************************/

#using script_16ea1b94f0f381b3;
#using script_188008b85f8b14d4;
#using script_239a365a92ee4476;
#using script_263974019a8ba3fa;
#using scripts\mp\killstreaks\airdrop.gsc;
#using script_3c9b67071a28b0ed;
#using script_3ceee332bf1eaf4b;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\killstreaks\airstrike.gsc;
#using script_6893a0a79807f057;
#using script_6981400abfcd765c;
#using script_b7a9ce0a2282b79;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\armor;
#using scripts\mp\carriable;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\dev;
#using scripts\mp\gamelogic;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\br;
#using scripts\mp\gametypes\br_analytics;
#using scripts\mp\gametypes\br_armory_kiosk;
#using scripts\mp\gametypes\br_c130;
#using scripts\mp\gametypes\br_callouts;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_circle_util;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_dev_tests;
#using scripts\mp\gametypes\br_elite_broken_arrow;
#using scripts\mp\gametypes\br_helicopters;
#using scripts\mp\gametypes\br_infils_util;
#using scripts\mp\gametypes\br_keypad_util;
#using scripts\mp\gametypes\br_multi_circle;
#using scripts\mp\gametypes\br_perkpacks;
#using scripts\mp\gametypes\br_pickups;
#using scripts\mp\gametypes\br_plunder;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_rewards;
#using scripts\mp\gametypes\br_spawnrespawn;
#using scripts\mp\gametypes\br_spectate;
#using scripts\mp\gametypes\br_strongholds;
#using scripts\mp\gametypes\br_vehicles;
#using scripts\mp\gametypes\br_weapons;
#using scripts\mp\hostmigration;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\menus;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\operator;
#using scripts\mp\parachute;
#using scripts\mp\perks\perks;
#using scripts\mp\playerhealth;
#using scripts\mp\supers;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\loot;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\teams;
#using scripts\mp\utility\weapon;
#using scripts\mp\weapons;

#namespace br_dev;

function init() {
  registerhandlecommand(&handledevcommand_br);
  level thread function_6d30b592e21540ac();
  level thread function_3986c11ac3d6ebd9();
  thread commandwatcher(@ "hash_97cda940cb7bd182", &handlecommand);

  namespace_d683a5cbc45d2640::init();
}

function commandwatcher(dvarname, commandhandlerfunc) {
  level notify("commandWatcher_" + getxhashhexname(dvarname));
  level endon("commandWatcher_" + getxhashhexname(dvarname));
  setDvar(dvarname, "");

  while(true) {
    waitframe();
    dvarvalue = getDvar(dvarname);

    if(dvarvalue == "") {
      continue;
    }

    setDvar(dvarname, "");
    tokens = strtok(dvarvalue, " ");

    if(!isDefined(tokens) || tokens.size < 1) {
      continue;
    }

    command = tokens[0];
    arglist = utility::array_slice(tokens, 1);
    [[commandhandlerfunc]](command, arglist);
  }
}

function handlecommand(command, args) {
  if(!isDefined(level.handlecommandfuncs)) {
    return;
  }

  foreach(func in level.handlecommandfuncs) {
    [[func]](command, args);
  }
}

function registerhandlecommand(func) {
  if(!isDefined(level.handlecommandfuncs)) {
    level.handlecommandfuncs = [];
  }

  level.handlecommandfuncs[level.handlecommandfuncs.size] = func;
}

function handledevcommand(command, args) {
  if(!isDefined(level.var_610f0bcc57e0cd6b)) {
    return;
  }

  foreach(func in level.var_610f0bcc57e0cd6b) {
    [[func]](command, args);
  }
}

function function_d21173c62eee72bb(firstplayer, command, args) {
  if(args.size < 1) {
    iprintlnbold("<dev string:x24>");
    return;
  }

  defname = args[0];

  if(!isscriptabledefined(defname)) {
    iprintlnbold("<dev string:x40>");
    return;
  }

  function_cbc83ab6068d4267(firstplayer, defname);
}

function function_3634182c82d661a1(firstplayer, command, args) {
  if(args.size < 1) {
    iprintlnbold("<dev string:x53>");
  }

  victimname = args[0];
  attackername = args[1];
  function_ff1dbb3c4afc1fb4(victimname, attackername);
}

function function_36381e2c82da64aa(firstplayer, command, args) {
  if(args.size < 2) {
    iprintlnbold("<dev string:x71>");
  }

  damageamt = args[0];
  victimname = args[1];
  attackername = args[2];
  function_1f19b81a419a44fd(victimname, attackername, damageamt);
}

function function_74de6c6813813dc2(firstplayer, command, args) {
  if(args.size > 0) {
    minradius = undefined;
    bdistance2d = undefined;
    maxradius = float(args[0]);

    if(args.size > 1) {
      minradius = float(args[1]);

      if(args.size > 2) {
        bdistance2d = int(args[2]) != 0;
        points = getunusedlootcachepoints(firstplayer.origin, maxradius, minradius, bdistance2d);
      } else {
        points = getunusedlootcachepoints(firstplayer.origin, maxradius, minradius);
      }
    } else {
      points = getunusedlootcachepoints(firstplayer.origin, maxradius);
    }
  } else {
    points = getunusedlootcachepoints();
  }

  foreach(point in points) {
    debugstar(point.origin, (1, 0, 1), 100);
  }
}

function function_aaea7b37a8cfb067(firstplayer, command, args) {
  if(args.size < 1) {
    iprintlnbold("<dev string:x98>");
    return;
  }

  pointtype = int(args[0]);
  origin = undefined;
  maxradius = undefined;
  minradius = undefined;
  bdistance2d = undefined;

  if(args.size > 1) {
    origin = firstplayer.origin;
    maxradius = float(args[1]);

    if(args.size > 2) {
      minradius = float(args[2]);

      if(args.size > 3) {
        bdistance2d = int(args[3]) != 0;
        points = getquestpoints(pointtype, origin, maxradius, minradius, bdistance2d);
      } else {
        points = getquestpoints(pointtype, origin, maxradius, minradius);
      }
    } else {
      points = getquestpoints(pointtype, origin, maxradius);
    }
  } else {
    points = getquestpoints(pointtype);
  }

  foreach(point in points) {
    debugstar(point.origin, (0, 1, 1), 100);
  }
}

function function_11533aec29cc79ab(firstplayer, command, args) {
  reviver = undefined;
  revivee = undefined;
  var_3ece178bfc3d1896 = 1;
  itemdata = ["<dev string:xe4>": ["<dev string:xd7>": [], "<dev string:xd2>": []], "<dev string:xdc>": ["<dev string:xd7>": [], "<dev string:xd2>": []]];

  if(args.size > 0) {
    foreach(arg in args) {
      lcarg = tolower(arg);
      multival = strtok(lcarg, "<dev string:xec>");

      switch (multival.size) {
        case 2:
          player = devgetplayerbyname(multival[1]);

          if(isDefined(player)) {
            switch (multival[0]) {
              case #"hash_94a335b456789386":
                reviver = player;
                break;
              case #"hash_94a348b45678b16f":
                revivee = player;
                break;
            }
          }

          break;
        case 1:
          var_9f877716d57f2e7d = issubstr(lcarg, "<dev string:xe4>");
          var_9f878016d57f4248 = issubstr(lcarg, "<dev string:xdc>");
          takeitem = getsubstr(lcarg, 0, 2) == "<dev string:xee>";
          var_c084d2bd7040b7f3 = issubstr(lcarg, "<dev string:xf1>");
          var_be1d14cde7ac449b = issubstr(lcarg, "<dev string:xfb>");
          playerkey = undefined;

          if(var_9f877716d57f2e7d) {
            playerkey = "<dev string:xe4>";
          } else if(var_9f878016d57f4248) {
            playerkey = "<dev string:xdc>";
          }

          if(isDefined(playerkey)) {
            arrkey = undefined;
            itemval = undefined;

            if(takeitem) {
              arrkey = "<dev string:xd7>";
            } else {
              arrkey = "<dev string:xd2>";
            }

            if(var_c084d2bd7040b7f3) {
              itemval = "<dev string:x108>";
            } else if(var_be1d14cde7ac449b) {
              itemval = "<dev string:x125>";
            }

            if(isDefined(itemval)) {
              var_6f733d28e33a8e7f = itemdata[playerkey][arrkey].size;
              var_a78581b12c97272c = 1;
              itemdata[playerkey][arrkey][var_6f733d28e33a8e7f] = itemval;
            }
          }

          if(!var_a78581b12c97272c) {
            switch (lcarg) {
              case #"hash_285e1562bf1a1d13":
                var_5b7841c9202d2b8e = 1;
                break;
              default:
                player = devgetplayerbyname(lcarg);

                if(isDefined(player)) {
                  if(!isDefined(reviver)) {
                    reviver = player;
                  }
                }

                break;
            }
          }

          break;
        default:
          break;
      }
    }
  }

  if(!isDefined(reviver)) {
    reviver = level.players[0];
  }

  attacker = undefined;

  foreach(player in level.players) {
    if(!isDefined(attacker) && player.team != reviver.team && player::isreallyalive(player) && !player::isinlaststand(player)) {
      attacker = player;
    }

    if(!isDefined(revivee) && player != reviver && (!var_3ece178bfc3d1896 || isbot(player)) && player.team == reviver.team && player::isreallyalive(player) && !player::isinlaststand(player)) {
      revivee = player;
    }

    if(isDefined(revivee) && isDefined(attacker)) {
      break;
    }
  }

  if(!isDefined(revivee)) {
    return;
  }

  itemdata["<dev string:xe4>"]["<dev string:x149>"] = revivee;
  itemdata["<dev string:xdc>"]["<dev string:x149>"] = reviver;

  if(var_5b7841c9202d2b8e && !revivee laststand::hasselfrevivetoken()) {
    revivee br_pickups::function_19f92529593d1af9(1, 8548);
  }

  foreach(playerarr in itemdata) {
    foreach(item in ["<dev string:x125>", "<dev string:x108>"]) {
      player = playerarr["<dev string:x149>"];
      isperk = issubstr(item, "<dev string:x150>");
      var_d115f1547e28f0c6 = issubstr(item, "<dev string:x15b>");

      if(arraycontains(playerarr["<dev string:xd2>"], item)) {
        if(isperk) {
          if(!isDefined(player.perks[item])) {
            player perk::giveperk(item);
          }
        } else if(var_d115f1547e28f0c6) {
          player function_7b2b41b2bfc4ac9f(item);
        }
      }

      if(arraycontains(playerarr["<dev string:xd7>"], item)) {
        if(isperk) {
          if(isDefined(player.perks[item])) {
            player perk::removeperk(item);
          }

          continue;
        }

        if(var_d115f1547e28f0c6) {
          if(player.var_6cd76dd9c2f16e6 == item) {
            player function_edce9ed18ff949fa();
          }
        }
      }
    }
  }

  lookpos = player_utility::getplayerlookatpos(reviver);
  revivee setOrigin(lookpos);

  if(player::isreallyalive(revivee)) {
    if(!player::isinlaststand(revivee)) {
      revivee dodamage(99999, attacker.origin, attacker, attacker, "<dev string:x169>");
    } else if(isDefined(revivee.var_8bec82459b31fc31)) {
      revivee.var_8bec82459b31fc31.curprogress = 0;
    }
  }

  if(isbot(revivee) && var_5b7841c9202d2b8e) {
    level.var_dce68d4837fb7c51 = 1;
    revivee.var_d58dcecf776f41ff = 1;
  }

  thread function_ae755e3fd5f2f41a(revivee);
}

function function_e031f9da097e5735(firstplayer, command, args) {
  if(args.size > 0) {
    equipref = args[0];
    lootbundle = function_a39e9634a0b177ee(equipref);
    assert(isDefined(lootbundle), "<dev string:x177>" + equipref + "<dev string:x195>");

    if(isDefined(level.equipment.table[lootbundle.ref])) {
      itembundle = level.equipment.table[lootbundle.ref];

      if(isDefined(itembundle.objweapon)) {
        weap = itembundle.objweapon;
      }
    } else if(isDefined(level.superglobals.staticsuperdata[lootbundle.ref])) {
      itembundle = level.superglobals.staticsuperdata[lootbundle.ref];
      weap = itembundle.objweapon;
    } else if(isDefined(level.streakglobals.streakbundles[lootbundle.ref])) {
      itembundle = level.streakglobals.streakbundles[lootbundle.ref];
    }

    assert(isDefined(itembundle), "<dev string:x197>" + equipref + "<dev string:x195>");
    victim = level.players[0];

    if(args.size > 1) {
      argplayer = devgetplayerbyname(args[1]);

      if(isDefined(argplayer)) {
        victim = argplayer;
      }
    }

    attacker = function_22ab0439ba963dc2(victim);
    spawnpos = player_utility::getplayerlookatpos(victim);
    assert(isDefined(attacker), "<dev string:x1ad>");
    typeref = getscriptbundle(lootbundle.lootitemtype).typeref;

    switch (typeref) {
      case #"hash_1cac65e1b8bf24a7":
        if(isvalidweaponname(itembundle.droneweapon)) {
          spawnpos += (0, 0, 250);
        }

        if(!attacker val::get("<dev string:x1dd>")) {
          foreach(player in level.players) {
            if(player != attacker && player.team != victim.team && player::isreallyalive(player) && !player::isinlaststand(player) && !player br_public::isplayerinorgoingtogulag() && player val::get("<dev string:x1dd>")) {
              attacker = player;
              break;
            }
          }
        }

        attacker thread function_270657ff535092c3(itembundle, spawnpos, victim.angles);
        break;
      case #"hash_e534fd8ec73eafb4":
        if(attacker supers_mp::issuperdisabled()) {
          foreach(player in level.players) {
            if(player != attacker && player.team != victim.team && player::isreallyalive(player) && !player::isinlaststand(player) && !player br_public::isplayerinorgoingtogulag() && !player supers_mp::issuperdisabled()) {
              attacker = player;
              break;
            }
          }
        }

        if(itembundle.ref == "<dev string:x1f0>") {
          attacker setOrigin(spawnpos);
          attacker setplayerangles(victim.angles + (0, 180, 0));
          attacker supers_mp::givesuper(itembundle.ref, 1, 1);
          attacker thread function_99b649d2e6a21e00(weap, 1);
          attacker supers_mp::beginsuperuse();
        } else if(isDefined(weap) && weapon::getweaponname(weap) != % "super_default_mp") {
          grenade = attacker weapon::_launchgrenade(weap, spawnpos + (0, 0, 5), (0, 0, 0), undefined, 0, undefined, 0);
          attacker weapons::grenadeused(grenade);
        } else {
          attacker setOrigin(spawnpos);
          attacker setplayerangles(victim.angles + (0, 180, 0));
          attacker supers_mp::givesuper(itembundle.ref, 1, 1);
          result = attacker function_99b649d2e6a21e00(weap);

          if(result) {
            attacker supers_mp::beginsuperuse();
          }
        }

        break;
      default:
        if(isDefined(weap)) {
          grenade = attacker weapon::_launchgrenade(weap, spawnpos + (0, 0, 5), (0, 0, 0), undefined, 0, undefined, 0);
          attacker weapons::grenadeused(grenade);
        }

        break;
    }
  }
}

function function_c53f0d261be077c9() {
  var_9ed27b230f9679eb = undefined;

  foreach(player in level.players) {
    if(!isbot(player)) {
      var_9ed27b230f9679eb = player;
      break;
    }
  }

  if(isDefined(var_9ed27b230f9679eb)) {
    foreach(player in level.players) {
      if(player != var_9ed27b230f9679eb) {
        botnum = player getentitynumber();
        kick(botnum);
      }
    }

    level thread gamelogic_mp::endgame(var_9ed27b230f9679eb.team, game["<dev string:x203>"]["<dev string:x20e>"]);
  }
}

function function_83eeb89253f18e98(args) {
  if(args.size < 3) {
    iprintlnbold("<dev string:x221>");
    return;
  }

  playeridx = int(args[0]);

  foreach(candidate in level.players) {
    if(playeridx == candidate getentitynumber()) {
      candidate br_public::updatebrscoreboardstat(args[1], int(args[2]));
      return;
    }
  }
}

function function_dffc8fe39e2f7f0b(args) {
  if(args.size < 1) {
    iprintlnbold("<dev string:x24c>");
    return;
  }

  pointindex = int(args[0]);
}

function function_4cf94a841bd93dc9(args, firstplayer) {
  if(args.size < 4) {
    iprintlnbold("<dev string:x264>");
    return;
  }

  testloc = (float(args[0]), float(args[1]), float(args[2]));
  yaw = float(args[3]);
  firstplayer notify(#"confirm_location", testloc, yaw);
}

function function_f1be88d003589c44(args) {
  if(args.size < 1) {
    iprintlnbold("<dev string:x293>");
    return;
  }

  circle = int(args[0]);
  level thread br_multi_circle::function_d7b471bd6367fcdc(circle);
}

function function_e03a77e39e73ee05(args) {
  points = args[0];

  if(isDefined(points)) {
    points = float(points);
  }

  areacount = args[1];

  if(isDefined(areacount)) {
    areacount = int(areacount);
  }

  circleindex = args[2];

  if(isDefined(circleindex)) {
    circleindex = int(circleindex);
  }

  level thread br_circle::function_739ec06b6dd24e18(points, areacount, circleindex);
}

function function_e06671e39ea44739(args) {
  if(!level.player) {
    return;
  }

  if(isDefined(level.var_d7e15c22445a9799)) {
    foreach(index in level.var_d7e15c22445a9799) {
      objidpoolmanager::returnobjectiveid(index);
    }

    level.var_d7e15c22445a9799 = undefined;
    return;
  }

  foreground = args[0];

  if(!isDefined(foreground)) {
    foreground = "<dev string:x2b3>";
  }

  var_9122cd1ca78d725b = 6;
  level.var_d7e15c22445a9799 = [];

  for(i = 0; i < var_9122cd1ca78d725b; i++) {
    objectiveiconid = objidpoolmanager::requestobjectiveid(1);

    if(objectiveiconid != -1) {
      level.var_d7e15c22445a9799[level.var_d7e15c22445a9799.size] = objectiveiconid;
      origin = level.player.origin + (1, i - int(var_9122cd1ca78d725b / 2), 0) * 400;
      objidpoolmanager::objective_add_objective(objectiveiconid, "<dev string:x2d4>", origin, foreground);
      objidpoolmanager::update_objective_setbackground(objectiveiconid, i);
    }
  }
}

function function_2592b8dc75b55429(args) {
  player = level.players[0];
  player.var_7d8f815745a82164 = !player.var_7d8f815745a82164;
}

function function_ac2e141c150a2d46(args) {
  pickup = function_a39e9634a0b177ee(args[0]);
  targetplayer = function_9970128b45efc7ef(args[1]);
  assert(isDefined(pickup), "<dev string:x2db>" + args[0] + "<dev string:x195>");

  if(args.size > 1) {
    assert(isDefined(targetplayer), "<dev string:x2f8>" + args[1] + "<dev string:x313>");
  } else {
    assert(isDefined(targetplayer), "<dev string:x331>");
  }

  spawnoptions = common_item::function_65c7b093a7001815(targetplayer.origin, targetplayer.angles);
  targetplayer common_item::function_61c2c0251e742ffd(pickup, undefined, spawnoptions);
}

function function_6b9d563403537553(args) {
  for(index = 0; index < 20; index++) {
    br_pickups::spawndebugpickupfromdevgui(args[0]);
    wait 0.3;
  }
}

function function_4523b0688b76dda5(args) {
  foreach(player in level.players) {
    player thread br_pickups::function_6df986a37db5dc9d();
  }
}

function function_9821bce5f8b8b373(args) {
  itemslotindex = int(args[0]);

  foreach(player in level.players) {
    player thread br_pickups::quickdropitem(itemslotindex);
  }
}

function function_85baded16e88218e(args) {
  host = gamelogic_mp::gethostplayer();

  if(isDefined(host)) {
    spawnorigin = host.origin + anglesToForward(host.angles) * 100 + (0, 0, 10);

    if(utility::issharedfuncdefined(#"hash_b6012e9cfec6a673", #"hash_c4fd58415dba3d07")) {
      [[utility::getsharedfunc(#"hash_b6012e9cfec6a673", #"hash_c4fd58415dba3d07")]](spawnorigin, host.angles);
    }
  }
}

function function_34d195558c695df1(args) {
  host = gamelogic_mp::gethostplayer();

  if(isDefined(host)) {
    if(utility::issharedfuncdefined(#"hash_8538e247e32e58b9", #"hash_ec93c9158a4baba6")) {
      spawnorigin = host.origin + anglesToForward(host.angles) * 100 + (0, 0, 10);
      level thread[[utility::getsharedfunc(#"hash_8538e247e32e58b9", #"hash_ec93c9158a4baba6")]](spawnorigin, host.angles);
    }
  }
}

function function_ed5b46118e4d29fa(args) {
  host = gamelogic_mp::gethostplayer();

  if(isDefined(host)) {
    if(utility::issharedfuncdefined(#"br_bunkers", #"devsetupbunkerdoor")) {
      spawnorigin = host.origin + anglesToForward(host.angles) * 100 + (0, 0, 10);
      level thread[[utility::getsharedfunc(#"br_bunkers", #"devsetupbunkerdoor")]](spawnorigin, host.angles, "<dev string:x348>");
    }
  }
}

function function_96cedc53925f6e61(args) {
  host = gamelogic_mp::gethostplayer();

  if(isDefined(host)) {
    if(utility::issharedfuncdefined(#"hash_8de533d93da8b08", #"hash_9e29a52cef7e79e4")) {
      spawnorigin = host.origin + anglesToForward(host.angles) * 100 + (0, 0, 10);
      level thread[[utility::getsharedfunc(#"hash_8de533d93da8b08", #"hash_9e29a52cef7e79e4")]](spawnorigin, host.angles);
    }
  }
}

function function_cb06ec147744b2f2(args) {
  foreach(player in level.players) {
    player thread br_rewards::function_917052e8fdee7ef1();
    return;
  }
}

function function_6955d797339e28ea(args) {
  foreach(player in level.players) {
    player setOrigin((0, 0, 24000));
    player thread parachute::startfreefall(5, 0, undefined, (1, 0, 0) * br_c130::getc130speed());
    return;
  }
}

function function_4831fba5882c41ae(args) {
  amount = int(args[0]);

  foreach(player in level.players) {
    player br_plunder::playerplunderpickup(amount);
  }
}

function function_c35b51d5605efcc9(args) {
  foreach(player in level.players) {
    player br_plunder::playerthrowsmokesignal();
  }
}

function function_bd904cf76f448053(args) {
  testcase = int(args[0]);
  level thread br::debugtestcirclevfx(testcase);
}

function function_7db448e4111ce4d2(args, firstplayer) {
  if(args.size < 2) {
    iprintlnbold("<dev string:x34b>");
    return;
  }

  type = args[0];

  if(type == "<dev string:x366>") {
    var_b4031a17d01c2a38 = int(max(0, int(args[1]) / 100));
    firstplayer br_plunder::playersetplundercount(var_b4031a17d01c2a38);
  }
}

function function_514c1b786bc6405b(args) {
  if(args.size < 1) {
    iprintlnbold("<dev string:x36e>");
    return;
  }

  functable["<dev string:x397>"] = &devgivemaxammo;
  functable["<dev string:x39c>"] = &function_8a6e7fc3ea36ea1;
  functable["<dev string:x366>"] = &function_e1cb6f80675e6790;
  functable["<dev string:x3a2>"] = &function_f7a2660efda94d88;
  functable["<dev string:x3ad>"] = &function_b9bb639b73455d35;
  functable["<dev string:x3b3>"] = &function_4a6f979835660555;
  functable["<dev string:x3b8>"] = &function_b8af141105d10c6;

  if(args[0] == "<dev string:x3bc>") {
    args = getarraykeys(functable);
  }

  foreach(type in args) {
    foreach(player in level.players) {
      utility::trycall(functable[type], player);
    }
  }
}

function function_2bd961067ff07ae9(args) {
  if(args.size < 1) {
    iprintlnbold("<dev string:x3c0>");
    return;
  }

  functable["<dev string:x3a2>"] = &function_9eb8d5334c9e53b6;

  if(args[0] == "<dev string:x3bc>") {
    args = getarraykeys(functable);
  }

  foreach(type in args) {
    foreach(player in level.players) {
      utility::trycall(functable[type], player);
    }
  }
}

function function_3622202c82c235dd(args) {
  ammount = int(args[0]);

  if(args.size == 3) {
    team = args[1];
    index = int(args[2]);
    level.teamdata[team]["<dev string:x3e9>"][index] br_plunder::playerplunderpickup(ammount);
    return;
  }

  if(args.size == 2) {
    team = args[1];

    foreach(player in level.teamdata[team]["<dev string:x3e9>"]) {
      player br_plunder::playerplunderpickup(ammount);
    }

    return;
  }

  foreach(team, data in level.teamdata) {
    foreach(player in data["<dev string:x3e9>"]) {
      player br_plunder::playerplunderpickup(ammount);
    }
  }
}

function function_84c4ae6f6db8c5aa(args) {
  host = gamelogic_mp::gethostplayer();

  if(isDefined(host)) {
    host br_armory_kiosk::playerhandlecirclepickitem();
  }
}

function function_afb6e5a757d5f266(args) {
  if(args[0].size > 0) {
    value = int(args[0]);
    host = gamelogic_mp::gethostplayer();
    host br_public::function_bb22d91d6d217fe1(value);
  }
}

function function_f7b728aa8ec546e0(args) {
  foreach(player in level.players) {
    player thread namespace_947907a9df1b18c7::function_b73ad23f8ea8473f(player);
  }
}

function function_3526962017391376(args) {
  foreach(player in level.players) {
    player namespace_947907a9df1b18c7::function_e041481cd4c56f32(player);
  }
}

function function_c3e04bb348c51daf(args) {
  host = gamelogic_mp::gethostplayer();
  [highestteam, highestscore] = gamescore::gethighestscore();
  gamescore::setteamscore(host.team, highestscore + 1);
  gamelogic_mp::forceend();
}

function function_dc420be463831299(args) {
  if(args.size < 1) {
    iprintlnbold("<dev string:x3f1>");
    return;
  }

  winteam = args[0];

  if(!isDefined(level.teamswithplayers) || !arraycontains(level.teamswithplayers, winteam)) {
    function_9a9e8983a2e4ab8f();

    if(!isDefined(level.teamswithplayers) || !arraycontains(level.teamswithplayers, winteam)) {
      iprintlnbold("<dev string:x415>" + winteam);
      return;
    }
  }

  if(level.triggeredwincondition) {
    iprintlnbold("<dev string:x424>");
    return;
  }

  [highestteam, highestscore] = gamescore::gethighestscore();
  gamescore::setteamscore(winteam, highestscore + 1);
  level.triggeredwincondition = 1;
  level.shownonspectatingwinnersplash = 1;
  level thread gamelogic_mp::endgame(winteam, game["<dev string:x203>"]["<dev string:x444>"], game["<dev string:x203>"]["<dev string:x450>"], 0, 1);
}

function function_e9f5260c8e20a94d(args, firstplayer) {
  if(args[0] == "<dev string:x45d>") {
    var_534dd45248c58e32 = 1;
  } else if(args[0] == "<dev string:x460>") {
    var_534dd45248c58e32 = 0;
  } else {
    iprintlnbold("<dev string:x465>");
    return;
  }

  if(args.size == 2) {
    player = devgetplayerbyname(args[1]);

    if(!isDefined(player)) {
      iprintlnbold("<dev string:x497>");
      return;
    }

    if(utility::issharedfuncdefined(#"hash_d93593ad5fed1f13", #"requestnearbyteamchange")) {
      [[utility::getsharedfunc(#"hash_d93593ad5fed1f13", #"requestnearbyteamchange")]](player, var_534dd45248c58e32);
    }

    return;
  }

  if(args.size == 1) {
    if(utility::issharedfuncdefined(#"hash_d93593ad5fed1f13", #"requestnearbyteamchange")) {
      [[utility::getsharedfunc(#"hash_d93593ad5fed1f13", #"requestnearbyteamchange")]](firstplayer, var_534dd45248c58e32);
    }
  }
}

function function_e532b5b67db29854(args) {
  if(args.size != 2) {
    iprintlnbold("<dev string:x4c6>");
    return;
  }

  initialplayer = devgetplayerbyname(args[0]);
  var_59b5ae61b767c98e = devgetplayerbyname(args[1]);

  if(!(isDefined(initialplayer) && isDefined(var_59b5ae61b767c98e))) {
    iprintlnbold("<dev string:x4fa>");
    return;
  }

  if(utility::issharedfuncdefined(#"hash_d93593ad5fed1f13", #"hash_cd479465dee03062")) {
    [[utility::getsharedfunc(#"hash_d93593ad5fed1f13", #"hash_cd479465dee03062")]](initialplayer, var_59b5ae61b767c98e, 0);
  }
}

function function_ecf8ffb67697a1fb(args) {
  var_534dd45248c58e32 = 1;

  if(isDefined(args[0])) {
    if(args[0] == "<dev string:x45d>") {
      var_534dd45248c58e32 = 1;
    } else if(args[0] == "<dev string:x460>") {
      var_534dd45248c58e32 = 0;
    }
  }

  host = gamelogic_mp::gethostplayer();
  var_389182acb716f498 = host function_d660450ac1c6adde();

  if(!isDefined(var_389182acb716f498)) {
    return;
  }

  if(utility::issharedfuncdefined(#"hash_d93593ad5fed1f13", #"hash_f7ea13e92bfc108e")) {
    [[utility::getsharedfunc(#"hash_d93593ad5fed1f13", #"hash_f7ea13e92bfc108e")]](host, var_389182acb716f498, var_534dd45248c58e32, 0);
  }
}

function function_56a7f9b18ea1e332(args) {
  duration = int(args[0] ?? 60);
  suffix = args[1] ?? "<dev string:x52b>";
  replacevisionset(duration, suffix);
}

function function_37419f4d04404631(args, firstplayer) {
  if(args.size < 1) {
    iprintlnbold("<dev string:x52c>");
    return;
  }

  player = firstplayer;

  if(args.size == 2) {
    player = devgetplayerbyname(args[1]);

    if(!isDefined(player)) {
      iprintlnbold("<dev string:x569>");
      return;
    }
  }

  if(args[0] == "<dev string:x59a>") {
    return;
  }

  if(args[0] == "<dev string:x5a0>") {
    return;
  }

  if(args[0] == "<dev string:x5a7>") {}
}

function function_7a386b80b4b34075(args, firstplayer) {
  player = firstplayer;

  if(args.size == 1) {
    playername = args[1];
    player = devgetplayerbyname(playername);

    if(!isDefined(player)) {
      iprintlnbold("<dev string:x5ad>" + playername);
      return;
    }
  }

  player challenges::function_b4cc5a958ed78618(0, 0);
}

function function_2b09ea4c927e76(args, firstplayer) {
  if(args.size < 3) {
    iprintlnbold("<dev string:x5da>");
    return;
  }

  player = firstplayer;

  if(args.size == 4) {
    playername = args[3];
    player = devgetplayerbyname(playername);

    if(!isDefined(player)) {
      iprintlnbold("<dev string:x5ad>" + playername);
      return;
    }
  }

  command = args[0];

  if(command != "<dev string:x623>" && command != "<dev string:x627>") {
    iprintlnbold("<dev string:x62d>" + command);
    return;
  }

  var_3f3f2cbe130b4821 = args[1];
  gameflagname = args[2];

  if(!challenges::function_313d1143e1ab651f(getxhash(var_3f3f2cbe130b4821))) {
    iprintlnbold("<dev string:x64e>" + var_3f3f2cbe130b4821);
  }

  if(command == "<dev string:x623>") {
    player challenges::function_8186522f0474f406(getxhash(var_3f3f2cbe130b4821), getxhash(gameflagname));
    return;
  }

  if(command == "<dev string:x627>") {
    player challenges::function_79cc4302a65cff47(getxhash(var_3f3f2cbe130b4821), getxhash(gameflagname));
  }
}

function function_61ae5a39938ed425(args) {
  if(!args.size) {
    return;
  }

  player = level.players[0];
  var_38ad128b17bfd95 = args[0];
  var_88308f2b09c5d260 = getdvarint(@ "hash_218fd708a40f2f8f", 1) > 0;

  if(args.size > 1) {
    for(i = 1; i < args.size; i++) {
      arg = args[i];

      switch (arg) {
        case #"hash_31100fbc01bd387c":
        case #"hash_8328fb6e4f43ba45":
          var_88308f2b09c5d260 = 1;
          break;
        case #"hash_311010bc01bd3a0f":
        case #"hash_a9152f56f0c74738":
          var_88308f2b09c5d260 = undefined;
          break;
        default:
          argplayer = devgetplayerbyname(arg);

          if(isDefined(argplayer)) {
            player = argplayer;
            break;
          }

          break;
      }
    }
  }

  foreach(func in [ &common_item::function_cf68ad18114498b2, &common_item::function_90c3e0c1fd55d6b6, &common_item_database::function_ca9ca606e66b5911]) {
    returnval = [[func]](var_38ad128b17bfd95);

    if(isDefined(returnval)) {
      if(isxhashasset(returnval)) {
        weaponbundle = getscriptbundle(returnval);
      }

      if(isstruct(weaponbundle)) {
        break;
      }
    }
  }

  if(isDefined(weaponbundle)) {
    spawnoptions = common_item::function_65c7b093a7001815(player.origin);

    if(weaponbundle.var_d45ad5f713c5ee95 && isDefined(weaponbundle.scriptable)) {
      if(!var_88308f2b09c5d260 && isDefined(weaponbundle.numattachments) && weaponbundle.numattachments > 0) {
        newattachments = getrandomattachments(weaponbundle);
        weaponobj = weapon::buildweapon(weaponbundle.baseweapon, newattachments);
      } else {
        weaponobj = function_1fb839e25a7e4f84(weaponbundle.scriptable);
      }

      weaponinfostruct = spawnStruct();
      weaponinfostruct.ammoclipright = isDefined(spawnoptions.overridecount) ? common_item::function_44eacd480abb5b94(spawnoptions.overridecount) : weaponclipsize(weaponobj);
      weaponinfostruct.ammoclipleft = isDefined(spawnoptions.overridecount) ? common_item::function_5c3ce1ec7db94488(spawnoptions.overridecount) : weaponclipsize(weaponobj);

      if(!item_weapon::function_dc8d4a742844a795(weaponobj)) {
        weaponinfostruct.ammoclipalt = isDefined(spawnoptions.overridecount) ? common_item::function_3b2613fcafd07797(spawnoptions.overridecount) : weaponclipsize(weaponobj getaltweapon());
      } else {
        weaponinfostruct.ammoclipalt = 0;
      }

      weaponinfostruct.ammostock = weaponmaxammo(weaponobj);
      weaponinfostruct.rarity = weaponbundle.rarity;
      item = item_weapon::function_53da2af5697709f8(weaponobj, weaponinfostruct, spawnoptions);

      if(isDefined(item)) {
        item.var_6828becb300b1c44 = spawnStruct();
        item.var_6828becb300b1c44.itembundlename = item_weapon::function_3da93a43aae4473d(weaponbundle.baseweapon, weaponbundle.rarity, weaponobj.variantid);
        item.var_6828becb300b1c44.attachments = weaponobj.attachments;
        item.var_6828becb300b1c44.rarity = weaponbundle.rarity;
        item.var_6828becb300b1c44.baseweapon = weaponbundle.baseweapon;
        item.var_6828becb300b1c44.variantid = weaponobj.variantid;
      }

      return;
    }

    item_weapon::function_b960bc85ea91de14(weaponbundle, spawnoptions);
  }
}

function function_de397f616eb8fa11(args) {
  revivee = level.players[0];

  if(args.size > 0) {
    foreach(arg in args) {
      lcarg = tolower(arg);

      if(lcarg == "<dev string:x686>") {
        var_a0c8ba69dca95741 = 1;
        continue;
      }

      if(lcarg == "<dev string:x693>") {
        var_f209384779b3c431 = 1;
        continue;
      }

      player = devgetplayerbyname(lcarg);

      if(isDefined(player)) {
        revivee = player;
      }
    }
  }

  if(!isDefined(revivee)) {
    return;
  }

  attacker = undefined;

  foreach(player in level.players) {
    if(!isDefined(attacker) && player.team != revivee.team && player::isreallyalive(player) && !player::isinlaststand(player)) {
      attacker = player;
      break;
    }
  }

  if(!revivee laststand::hasselfrevivetoken()) {
    revivee br_pickups::function_19f92529593d1af9(1, 8548);
  }

  if(var_a0c8ba69dca95741 && !isDefined(revivee.perks["<dev string:x125>"])) {
    revivee perk::giveperk("<dev string:x125>");
  }

  if(var_f209384779b3c431) {
    revivee function_7b2b41b2bfc4ac9f("<dev string:x108>");
  }

  if(isDefined(attacker)) {
    damagepos = attacker.origin;
  } else {
    damagepos = revivee.origin;
  }

  if(player::isreallyalive(revivee) && !player::isinlaststand(revivee)) {
    revivee dodamage(99999, damagepos, attacker, attacker, "<dev string:x169>");
  } else if(isDefined(revivee.var_8bec82459b31fc31)) {
    revivee.var_8bec82459b31fc31.curprogress = 0;
  }

  thread function_ae755e3fd5f2f41a(revivee);
}

function function_b0b55b3bad476abb(args) {
  player = level.players[0];

  if(args.size > 0) {
    argplayer = devgetplayerbyname(args[0]);

    if(isDefined(argplayer)) {
      player = argplayer;
    }
  }

  player namespace_5ab67a14d18bea3f::function_9477f4690296f31();
  player br_pickups::function_402de4642e0ec93c(player);
  defaultperks = class::function_c8d9816a5c9f1f97(player);

  if(isDefined(player.perks)) {
    foreach(perk, count in player.perks) {
      if(isDefined(player.loadoutperks) && arraycontains(player.loadoutperks, perk)) {
        player.loadoutperks = arrayremove(player.loadoutperks, perk);
      }

      if(!arraycontains(defaultperks, perk)) {
        player perks::_unsetperk(perk);
      }
    }
  }
}

function function_c0d51795ce8768b8(args) {
  if(!args.size) {
    return;
  }

  victim = devgetplayerbyname(args[0]);
  attacker = undefined;

  if(args.size > 1) {
    attacker = devgetplayerbyname(args[0]);
  } else {
    foreach(player in level.players) {
      if(player.team != victim.team && player::isreallyalive(player)) {
        attacker = player;
        break;
      }
    }
  }

  if(isDefined(attacker) && isDefined(victim)) {
    var_6af4ffaf3748e2 = namespace_5ab67a14d18bea3f::function_1989761c60695d17(attacker);

    if(!isDefined(var_6af4ffaf3748e2) || namespace_5ab67a14d18bea3f::function_e96bd96c3a428bb8(var_6af4ffaf3748e2)) {
      var_93fafcc749c222a4 = getarraykey(level.var_1fb5cc0c2fa6e2d8, randomint(level.var_1fb5cc0c2fa6e2d8.size));
      lootref = level.br_pickups.var_5515c706eaccd3[var_93fafcc749c222a4];
      fakeent = spawnStruct();
      fakeent.scriptablename = lootref;
      attacker namespace_5ab67a14d18bea3f::function_d9e5280cbe50ff06(fakeent, 0, 0, undefined, 0);
    }

    if(isDefined(victim.perks["<dev string:x6a1>"])) {
      victim perk::removeperk("<dev string:x6a1>");
    }

    player.var_70c1f4b75530023f = 0;
    victim.var_989cbec7b65bfb44 = 1;
    victim dodamage(999999, attacker.origin, attacker, attacker, "<dev string:x169>");
    victim.var_989cbec7b65bfb44 = undefined;
  }
}

function function_942f5e41861f9a78(args) {
  if(!isDefined(level.brwinnerscircle)) {
    script::demoforcesre("<dev string:x6b7>");
    return;
  }

  if(args.size > 0) {
    scenename = args[0];
  }

  player = level.players[0];

  if(args.size > 1) {
    player = devgetplayerbyname(args[1]);
  }

  var_21a9fa3519bf626d = isDefined(scenename) && player.var_58edfd73ba4630d9 != scenename;

  if(!player.var_b8e3a58792aa396f || var_21a9fa3519bf626d) {
    player thread[[level.brwinnerscircle.var_f78dd935033102ca]](scenename);
    player.var_b8e3a58792aa396f = 1;
    return;
  }

  player thread[[level.brwinnerscircle.deactivate]]();
  player.var_b8e3a58792aa396f = undefined;
}

function function_f833c5b212f3c9bb(args) {
  if(!isDefined(level.brwinnerscircle)) {
    script::demoforcesre("<dev string:x6b7>");
    return;
  }

  if(args.size > 0) {
    scenename = args[0];
  }

  player = level.players[0];

  if(args.size > 1) {
    player = devgetplayerbyname(args[1]);
  }

  if(!isDefined(level.brwinnerscircle.var_98a0a1962baa11dc)) {
    winner = function_22ab0439ba963dc2(level.players[0]);
    [[level.brwinnerscircle.var_c99b468e213bf7ea]](winner.team, scenename);
  }

  player thread[[level.brwinnerscircle.var_8f6b2fdb2457dfd9]]();
  player.var_b8e3a58792aa396f = undefined;
}

function function_4a71d5e8621ea231(args) {
  if(!isDefined(level.brwinnerscircle)) {
    script::demoforcesre("<dev string:x6b7>");
    return;
  }

  if(args.size > 0) {
    scenename = args[0];
  }

  player = function_22ab0439ba963dc2(level.players[0]);

  if(args.size > 1) {
    player = devgetplayerbyname(args[1]);
  }

  [[level.brwinnerscircle.var_c99b468e213bf7ea]](player.team, scenename);
}

function function_125c5a84accaf84e(args) {
  if(!isDefined(level.brwinnerscircle)) {
    script::demoforcesre("<dev string:x6b7>");
    return;
  }

  player = level.players[0];

  if(args.size > 0) {
    scenename = args[0];
  }

  if(args.size > 1) {
    skinoverride = getxhashasset(args[1]);
  }

  player thread[[level.brwinnerscircle.var_39b5a2ab65a0aa6c]](skinoverride, scenename);
  player.var_b8e3a58792aa396f = 1;
}

function function_93beff550d9f743b(args, firstplayer) {
  isfriendly = 1;

  if(args.size > 0) {
    isfriendly = int(args[0]);
  }

  airstrikeowner = undefined;

  if(isfriendly) {
    teammates = teams::getteamdata(firstplayer.team, "<dev string:x3e9>");

    if(teammates.size > 1) {
      foreach(teammate in teammates) {
        if(teammate != firstplayer) {
          airstrikeowner = teammate;
          break;
        }
      }
    }
  } else {
    foreach(teamname, teamdata in level.teamdata) {
      if(teamname == firstplayer.team) {
        continue;
      }

      teammembers = teams::getteamdata(teamname, "<dev string:x3e9>");

      if(teammembers.size > 0) {
        airstrikeowner = teammembers[0];
        break;
      }
    }
  }

  if(!airstrikeowner) {
    return;
  }

  streakinfo = spawnStruct();
  streakinfo.streakname = "<dev string:x6d7>";
  streakinfo.debug_state = "<dev string:x6eb>";
  streakinfo.shots_fired = 0;
  location = firstplayer.origin;
  animname = level.scr_anim[streakinfo.streakname]["<dev string:x6f5>"];
  strikeanimlength = getanimlength(animname);
  var_75da1ce20ce2f629 = utility::get_notetrack_time(animname, "<dev string:x705>");
  var_f2b8f790428b478f = strikeanimlength - 5;
  airstrikeid = airstrike::airstrike_addactivestrike(location, airstrikeowner, var_f2b8f790428b478f);
  airstrikeowner thread airstrike::airstrike_watchkills(streakinfo, var_75da1ce20ce2f629 * 2, airstrikeid);
  airstrikeowner thread airstrike::watchairstrikeowner(airstrikeid);
  airstrikeowner thread airstrike::airstrike_watchgameend(streakinfo, airstrikeid);
  airstrikeowner airstrike::finishairstrikeusage(location, undefined, undefined, streakinfo, animname, airstrikeid);
  level thread airstrike::function_f767ade14cc614ec(airstrikeowner, airstrikeid, var_f2b8f790428b478f);
  hostmigration::function_e4966571d4968fe9(strikeanimlength);
  level callback::callback("<dev string:x70c>", {
    #streakinfo: streakinfo
  });
}

function function_a2d9e70bc702bee4(args, firstplayer) {
  var_d8bd5d87762bbf69 = 0;

  if(args.size > 0) {
    var_d8bd5d87762bbf69 = int(args[0]);
  }

  level thread function_996060e811b01e19(firstplayer, var_d8bd5d87762bbf69);
}

function function_c3ed930b9ef0b624(args, firstplayer) {
  if(!isDefined(level.var_7f7f94535dc7a7b4)) {
    level.var_7f7f94535dc7a7b4 = 0;
  }

  var_1f8b54b9e41d7a99 = getarraykeys(level.characters);

  for(var_e18e2f3ab91f60f4 = 0; var_e18e2f3ab91f60f4 < var_1f8b54b9e41d7a99.size; var_e18e2f3ab91f60f4++) {
    characterindex = level.var_7f7f94535dc7a7b4 % var_1f8b54b9e41d7a99.size;
    character = level.characters[var_1f8b54b9e41d7a99[characterindex]];
    level.var_7f7f94535dc7a7b4++;

    if(isbot(character) && isalive(character) && character.sessionstate == "<dev string:x722>" && character.team == firstplayer.team) {
      br_pickups::br_forcegivecustompickupitem(character, "<dev string:x72a>", 1);
      break;
    }
  }
}

function function_637b3d2a0f65875(args, firstplayer) {
  var_214f5925d553e2ad = 31;

  if(args.size > 0) {
    var_214f5925d553e2ad = int(args[0]);
  }

  firstplayer ftue_progress::function_d00c0941d634466b(var_214f5925d553e2ad);
}

function function_3d0bb1028915b179(args, firstplayer) {
  if(args.size > 0) {
    var_faa4c9a5c9854f0c = getxhash(args[0]);
    firstplayer.var_11133cb0607b498f.completed[var_faa4c9a5c9854f0c] = 0;
    firstplayer.var_11133cb0607b498f.var_5e65254ccf9da32c[var_faa4c9a5c9854f0c] = 0;
    firstplayer namespace_44e8cefed76aa88e::function_5d5fef02540a4a39(var_faa4c9a5c9854f0c);
  }
}

function function_37aeb6327e360437(args, firstplayer) {
  if(!(args.size == 2 || args.size == 3)) {
    var_2f861415e28dd1 = "<dev string:x73f>";
    iprintlnbold(var_2f861415e28dd1);
    println(var_2f861415e28dd1);
    return;
  }

  animname = args[0];
  var_68475c521329b955 = int(args[1]);
  var_9a7264e200db8593 = 1;

  if(isDefined(args[2])) {
    var_9a7264e200db8593 = int(args[2]);
  }

  if(!(isstring(animname) && isDefined(var_68475c521329b955) && isDefined(var_9a7264e200db8593) && var_9a7264e200db8593 >= 0)) {
    var_ca95a3bcd31085c8 = "<dev string:x77a>";
    iprintlnbold(var_ca95a3bcd31085c8);
    println(var_ca95a3bcd31085c8);
    return;
  }

  if(var_68475c521329b955 == 0) {
    firstplayer notify("<dev string:x7c3>" + animname);
    return;
  }

  firstplayer thread function_bfc2f4431f4918a2(animname, var_68475c521329b955, var_9a7264e200db8593);
}

function function_39dc7f068b03537d(args, firstplayer) {
  if(!isDefined(level.var_904f7a4736d5940e)) {
    var_63c4998c6b56fe36 = "<dev string:x7d8>";
    iprintlnbold(var_63c4998c6b56fe36);
    println(var_63c4998c6b56fe36);
    return;
  }

  if(args.size != 1) {
    var_2f861415e28dd1 = "<dev string:x7fd>";
    iprintlnbold(var_2f861415e28dd1);
    println(var_2f861415e28dd1);
    return;
  }

  var_dc3f8f70652bada3 = int(args[0]);

  if(!isDefined(var_dc3f8f70652bada3)) {
    var_ca95a3bcd31085c8 = "<dev string:x82b>";
    iprintlnbold(var_ca95a3bcd31085c8);
    println(var_ca95a3bcd31085c8);
    return;
  }

  if(var_dc3f8f70652bada3 == 0) {
    firstplayer notify(#"hash_fb35981a4d8a77d3");
    return;
  }

  firstplayer thread function_a94841d21e0ca480(var_dc3f8f70652bada3 - 1);
}

function function_79973ffebbec2336(args, firstplayer) {
  player = firstplayer;
  score = 1;

  if(args.size > 0) {
    score = int(args[0]);
  }

  if(args.size > 1) {
    player = devgetplayerbyname(args[1]);
  }

  level gamescore::giveteamscoreforobjective(player.team, score);
}

function function_b1664aefea5510b5(args, firstplayer) {
  dropstruct = spawnStruct();

  if(args.size > 0) {
    dropstruct.var_9e66697c1af9ab03 = args[0];
  }

  dropstruct.var_87718c86296af9a4 = firstplayer.origin + (0, 0, 600);
  [[level.var_9fcd99965f9d0687]](firstplayer.origin, dropstruct);
}

function handledevcommand_br(command, args) {
  firstplayer = level.players[0];

  if(!isDefined(firstplayer)) {
    return;
  }

  switch (getxhash(command)) {
    case #"hash_b5ff0a9b78b51e72":
      function_d21173c62eee72bb(firstplayer, command, args);
      break;
    case #"vr":
      br_vehicles::brvehiclesreset();
      break;
    case #"hash_8954407b53f79bc":
      resetglass();
      break;
    case #"hash_8be4e07b5628fce":
      function_3634182c82d661a1(firstplayer, command, args);
      break;
    case #"hash_8ba4807b55e9cc5":
      function_36381e2c82da64aa(firstplayer, command, args);
      break;
    case #"drop":
      if(args.size < 1) {
        iprintlnbold("<dev string:x86f>");
      }

      playername = args[0];
      function_a2c6661cdf88e2f1(playername);
      break;
    case #"hash_8a3a9150f3fc381a":
      if(args.size < 1) {
        iprintlnbold("<dev string:x884>");
      }

      playername = args[0];
      function_a2c6661cdf88e2f1(playername, 1);
      break;
    case #"hash_9ab6021440b6dbd1":
      level thread function_2f082157f2412a77();
      break;
    case #"hash_c5015e71f675b2b9":
      firstplayer thread hud_message::showsplash("<dev string:x8a3>");
      break;
    case #"hash_8aa5edbca674e1d0":
      level thread function_9a570f56b58dc040();
      break;
    case #"winner":
      if(args.size < 1) {
        iprintlnbold("<dev string:x8ab>");
      }

      winningteam = args[0];
      function_9a9e8983a2e4ab8f();

      if(isDefined(level.teamswithplayers) && arraycontains(level.teamswithplayers, winningteam)) {
        level thread function_e1a93748e6a76bf4(winningteam);
      }

      break;
    case #"hash_b82e11fa812ea11":
      function_c53f0d261be077c9();
      break;
    case #"hash_f444bcaa13323191":
      firstplayer br::droponplayerdeath();
      break;
    case #"hash_91ea61a9cb4c3759":
      setomnvar("<dev string:x8c4>", 1);
      wait 5;
      setomnvar("<dev string:x8c4>", -1);
      break;
    case #"hash_b8dbe3327b7c60f5":
      firstplayer br_pickups::function_6ac9fd6a59587d24();
      break;
    case #"stat":
      function_83eeb89253f18e98(args);
      break;
    case #"bunker":
      bunkeridx = int(args[0]);
      firstplayer thread function_99ac9f6026f837f8(bunkeridx);
      break;
    case #"hash_cee9341e3fa354fd":
      function_74de6c6813813dc2(firstplayer, command, args);
      break;
    case #"hash_f5506e9a421b63a6":
      function_aaea7b37a8cfb067(firstplayer, command, args);
      break;
    case #"hash_ca563018f4283d62":
      function_dffc8fe39e2f7f0b(args);
      break;
    case #"hash_ad7b36745835097e":
      function_4cf94a841bd93dc9(args, firstplayer);
      break;
    case #"doorclose":
      level thread br::brclosealldoors();
      break;
    case #"hash_cb3ddf32ef459759":
      level thread br_circle::function_caf9c07d71471a7c();
      break;
    case #"hash_f64c91e375ff2ed2":
      exclusion_zones::function_ba5f14de7783c3f0();
      break;
    case #"hash_463130f7d049b6de":
      exclusion_zones::function_3f2c0d88b393edc0();
      break;
    case #"inexcl":
      exclusion_zones::function_2a52f92f8b6d9e94(0);
      break;
    case #"hash_5e65d1e602f57ce":
      exclusion_zones::function_2a52f92f8b6d9e94(1);
      break;
    case #"hash_c980280ee505561a":
      exclusion_zones::function_48addf7fcf93d9dd();
      break;
    case #"hash_8623755ac99e5388":
      exclusion_zones::function_8970e7e306cc4233();
      break;
    case #"hash_359d2efdcc194d0b":
      function_f1be88d003589c44(args);
      break;
    case #"hash_42b2fd9946d29c1a":
      level thread br_multi_circle::function_23e719f866c35f1d();
      break;
    case #"hash_312ae69c2c0e2566":
      level thread br_circle::function_d77c846c9723ce93();
      break;
    case #"hash_60058ede9e643419":
      level thread br_circle::function_ec745e14474a5010();
      break;
    case #"hash_9073e93053d668aa":
      level thread br_circle::function_8d0e0ec09bdb1035();
      break;
    case #"hash_cd39f22a6a3be32e":
      level thread br_multi_circle::function_6a26e18509ebc65b();
      break;
    case #"hash_7b1068d8e703a0a9":
      level thread br_multi_circle::function_6b1da0467bcbe34c();
      break;
    case #"hash_a80d820da8de59e4":
      level thread br_multi_circle::function_5c10608b47a4f791();
      break;
    case #"hash_9d7d84c3367a244b":
      level thread br_multi_circle::function_ff4c2b4a2efd2cce();
      break;
    case #"hash_ca863818f4516ebc":
      function_e03a77e39e73ee05(args);
      break;
    case #"rc":
      br_circle::applycirclesettings();
      level thread br_multi_circle::function_b22f2da5fcf44995();
      level thread br_circle::_precalcsafecirclecenters();
      level thread br_multi_circle::function_b8bba7914486922b();
      break;
    case #"hash_9598a6eaa69fefa3":
      level thread br_circle::function_12748a0eaec05dd2(firstplayer.origin);
      break;
    case #"hash_f5f110190cf0efce":
      if(isDefined(level.player)) {
        br_circle::applycirclesettings();
        level thread br_multi_circle::function_b22f2da5fcf44995();
        level thread br_circle::_precalcsafecirclecenters(level.player.origin);
        level thread br_multi_circle::function_b8bba7914486922b();
      }

      break;
    case #"hash_ce5a331f9f88bacd":
      br_circle_util::savecircles();
      break;
    case #"totaltime":
      br_circle_util::logtotalmatchtime();
      break;
    case #"hash_225e763cdc93f88d":
      level thread br_circle::function_f8f0a0bdd3398227(10);
      break;
    case #"hash_caa82e18f46e4424":
      function_e06671e39ea44739(args);
      break;
    case #"hash_b721d45a8339b1d4":
      function_2592b8dc75b55429(args);
      break;
    case #"hash_d62128d06d7ab365":
      function_ac2e141c150a2d46(args);
      break;
    case #"hash_ddcf9aca56706877":
      br_pickups::spawndebugpickupfromdevgui(args[0], 0, args[1]);
      break;
    case #"hash_ed9aef9fbc11803b":
      br_pickups::spawndebugpickupfromdevgui(args[0], 1);
      break;
    case #"hash_965c22eae36a088e":
      br_pickups::function_79e841e11b415079();
      break;
    case #"hash_fd6895c392ca1a08":
      br_pickups::function_79e841e11b415079(1);
      break;
    case #"hash_fe6a614e5b792ac6":
      br_pickups::function_aa23d7c84f09683f();
      break;
    case #"hash_e4433be25681dd50":
      function_6b9d563403537553(args);
      break;
    case #"hash_f066ccfe96036b20":
      function_4523b0688b76dda5(args);
      break;
    case #"hash_67844912686892d0":
      function_9821bce5f8b8b373(args);
      break;
    case #"hash_eb1a77a71288ddff":
      function_85baded16e88218e(args);
      break;
    case #"hash_deaea64410ffafd6":
      function_34d195558c695df1(args);
      break;
    case #"hash_551273d38c2e439d":
      function_ed5b46118e4d29fa(args);
      break;
    case #"hash_3ff185cd63b9b7fa":
      function_96cedc53925f6e61(args);
      break;
    case #"hash_bb46e85d6554424a":
      if(utility::issharedfuncdefined(#"hash_6498bfde85f46d55", #"hash_8b942b2d78109e52")) {
        level thread[[utility::getsharedfunc(#"hash_6498bfde85f46d55", #"hash_8b942b2d78109e52")]](8, int(args[0]));
      }

      break;
    case #"hash_680b6ecb11dc9971":
      if(utility::issharedfuncdefined(#"hash_6498bfde85f46d55", #"hash_8b942b2d78109e52")) {
        level thread[[utility::getsharedfunc(#"hash_6498bfde85f46d55", #"hash_8b942b2d78109e52")]](int(args[0]));
      }

      break;
    case #"hash_592e7e839aa6a054":
      if(utility::issharedfuncdefined(#"hash_6498bfde85f46d55", #"hash_23e5e55f2d0f123")) {
        level thread[[utility::getsharedfunc(#"hash_6498bfde85f46d55", #"hash_23e5e55f2d0f123")]]();
      }

      break;
    case #"hash_76d0ecfeb6a78902":
      br_helicopters::forceejectall();
      break;
    case #"hash_9623f9cfb01eb2a9":
      function_cb06ec147744b2f2(args);
      break;
    case #"hash_cd4821f205944ed7":
      level thread br_rewards::precomputedropbagpositions(0);
      break;
    case #"hash_755f4b1d33c0239d":
      function_6955d797339e28ea(args);
      break;
    case #"hash_aea2453c87c1488d":
      function_4831fba5882c41ae(args);
      break;
    case #"hash_9d82e73e9fd303a8":
      function_c35b51d5605efcc9(args);
      break;
    case #"hash_d5f2cc5715eb64e4":
      function_bd904cf76f448053(args);
      break;
    case #"hash_89bfe74b8d6fbd4a":
      level thread br_analytics::branalytics_endgame();
      break;
    case #"hash_ca863518f45169a3":
      level thread br_callouts::function_ba35b32b217357da();
      break;
    case #"hash_6b59beee9b4058":
      thread br_c130::function_f30ca7005ed4e05b();
      break;
    case #"hash_a96f546f0a0776bf":
      thread br_c130::function_ef24f22c617da156();
      break;
    case #"hash_a65a02fb1c4a0363":
      thread br_c130::function_e5ae8db74e375db2(args[0]);
      break;
    case #"set":
      function_7db448e4111ce4d2(args, firstplayer);
      break;
    case #"give":
      function_514c1b786bc6405b(args);
      break;
    case #"take":
      function_2bd961067ff07ae9(args);
      break;
    case #"GP":
      function_3622202c82c235dd(args);
      break;
    case #"hash_b16aaab770e16573":
      thread br_c130::function_3817a624426a8b3();
      break;
    case #"hash_c9e801f50b1e5659":
      level thread function_cb6b57acaed7a093();
      break;
    case #"hash_90aa6378625575e6":
      level thread function_7fc0f81a33509018();
      break;
    case #"drawbounds":
      level thread draw_bounds();
      break;
    case #"hash_c9e199bcb3281fc2":
      thread function_5fdbc2bd1ee88c59();
      break;
    case #"hash_56d3c8194444ed63":
      level thread function_862b9e36fce52294();
      break;
    case #"bc":
      level thread br_circle::function_3aab6f3bb1f831f7(args, "<dev string:x8d0>");
      break;
    case #"bct":
      level thread function_f2d64b4f8362cdbb(args);
      break;
    case #"bsc":
      level thread br_circle::function_3aab6f3bb1f831f7(args, "<dev string:x8db>");
      break;
    case #"hash_4d48743d3488750a":
      level thread function_f442fb6736ecf92b();
      break;
    case #"hash_9278f060a5d700e8":
      carriable::function_fea736cef62e8226(args[0]);
      break;
    case #"hash_9a360ad544af4d04":
      carriable::function_8390d3c9f27b19bf();
      break;
    case #"hash_e82a8c82ec58309e":
      level thread function_19e33a09ddd3ba4e();
      break;
    case #"hash_32affab3ba773ab9":
      level thread function_4eaee485c9149e4e();
      break;
    case #"hash_6777703a64da9955":
      level thread carriable::function_a9b5e8237eaa4b1c(args[0]);
      break;
    case #"hash_2788e87581380689":
      function_84c4ae6f6db8c5aa(args);
      break;
    case #"holes":
      thread function_5bbf4b986080e3a0(args);
      break;
    case #"hash_be8dee148c38f081":
      if(isDefined(level.var_376ea269d7b40d05)) {
        level thread[[level.var_376ea269d7b40d05]](args[0]);
      }

      break;
    case #"hash_66fb6c67a00c7369":
      function_afb6e5a757d5f266(args);
      break;
    case #"hash_8d3a0ac8dbdc76dd":
      function_f7b728aa8ec546e0(args);
      break;
    case #"hash_16740dddd05c35e9":
      function_3526962017391376(args);
      break;
    case #"hash_2939fe3c8a5ea5f0":
      namespace_e18d4996cbcfc831::activate();
      break;
    case #"hash_20e7d8f0ac70b353":
      namespace_e18d4996cbcfc831::activate_enemy();
      break;
    case #"hash_42ff1a5c8b293957":
      level thread function_2b58eeefe053f5f7(args);
      break;
    case #"hash_77e25b214344d914":
      if(args.size == 1) {
        function_a8c37646d2124dae(firstplayer, args[0]);
      }

      break;
    case #"hash_e1e48707c102a817":
      if(args.size == 2) {
        player = devgetplayerbyname(args[1]);

        if(!isDefined(player)) {
          iprintlnbold("<dev string:x8ed>");
          break;
        }

        br_contract_manager::function_e1384ed619bd6d5c(player, args[0]);
      } else if(args.size == 1) {
        br_contract_manager::function_e1384ed619bd6d5c(firstplayer, args[0]);
      }

      break;
    case #"force_end":
      function_c3e04bb348c51daf(args);
      break;
    case #"hash_459591d9a165d528":
      function_dc420be463831299(args);
      break;
    case #"hash_6089c4abf2218c08":
      function_e9f5260c8e20a94d(args, firstplayer);
      break;
    case #"hash_3efb3e39bd3a87f9":
      function_e532b5b67db29854(args);
      break;
    case #"hash_5f09f9407e63177e":
      function_ecf8ffb67697a1fb(args);
      break;
    case #"hash_a77909e0ccfd4db3":
      var_7988dd5cc9984163 = level.player;

      if(args.size >= 1) {
        var_7988dd5cc9984163 = function_f3102eeb8dba9864(tolower(args[0]));
      }

      if(isDefined(var_7988dd5cc9984163)) {
        var_7988dd5cc9984163 dodamage(var_7988dd5cc9984163.health, var_7988dd5cc9984163.origin, var_7988dd5cc9984163);
      }

      break;
    case #"resurgence":
    case #"jsc":
    case #"hash_ce6ff219878c5912":
    case #"hash_7c5ead38a5de5582":
    case #"gulag":
    case #"loaded":
    case #"gunroyale":
    case #"spdr":
    case #"plea":
    case #"hash_8d54007b57556e5":
    case #"hash_8d92c07b5791dc0":
    case #"zxp":
    case #"hash_ce87f41987a0ee59":
      if(utility::issharedfuncdefined(command, #"hash_92c69cebc395b9e7")) {
        level thread[[utility::getsharedfunc(command, #"hash_92c69cebc395b9e7")]](args);
      }

      break;
    case #"visionset":
      function_56a7f9b18ea1e332(args);
      break;
    case #"showsplash":
      showsplash(args[0], args[1]);
      break;
    case #"hash_9463d9ab9d5db9c4":
      function_37419f4d04404631(args, firstplayer);
      break;
    case #"hash_bb6281b5620794":
      function_7a386b80b4b34075(args, firstplayer);
      break;
    case #"hash_c652b18a966b2a5":
      function_2b09ea4c927e76(args, firstplayer);
      break;
    case #"hash_18c7580c013f704d":
      if(!isDefined(level.arrow)) {
        return;
      }

      level.arrow.dvars.skiptoken = 1;
      host = gamelogic_mp::gethostplayer();
      tablet = br_elite_broken_arrow::function_5aa74efce0ddb257(host.origin, (0, 0, 0));
      level.arrow.props.tablets[level.arrow.props.tablets.size] = tablet;

      if(utility::issharedfuncdefined(#"elitechain", #"hash_9581852f94eedd8c")) {
        level thread[[utility::getsharedfunc(#"elitechain", #"hash_9581852f94eedd8c")]](tablet);
      }

      br_elite_broken_arrow::function_5ced56aa00d4886e();
      break;
    case #"spawnquestcircle":
      if(args.size < 1) {
        iprintlnbold("<dev string:x918>");
        break;
      }

      circleid = args[0];

      if(isDefined(args[1])) {
        size = int(args[1]);
      } else {
        size = 6000;
      }

      var_4200164f3b5b49e4 = spawnStruct();
      var_4200164f3b5b49e4 game_utility::questcircle_create(circleid, level.players[0].origin, size);
      var_4200164f3b5b49e4 game_utility::questcircle_showtoall();
      break;
    case #"hash_9280ffca3aecebb1":
      if(isDefined(level.var_cef046b41cf46986) && isDefined(level.var_cef046b41cf46986.debug_spawn)) {
        [[level.var_cef046b41cf46986.debug_spawn]]();
      } else {
        iprintlnbold("<dev string:x94c>");
      }

      break;
    case #"hash_e7be8fce990b403f":
      firstplayer br::givestandardtableloadout(0, 1);
      break;
    case #"backup_pistol":
      if(isDefined(firstplayer.classstruct) && isDefined(firstplayer.classstruct.var_183fb1979f9b8498) && !firstplayer hasweapon(firstplayer.classstruct.var_183fb1979f9b8498)) {
        firstplayer class::function_9e101b7b7b333117(firstplayer.classstruct);
      }

      break;
    case #"hash_ce9d9f904459bca3":
      if(args.size < 6) {
        iprintlnbold("<dev string:x989>");
        break;
      }

      pos = (float(args[0]), float(args[1]), float(args[2]));
      angles = (float(args[3]), float(args[4]), float(args[5]));
      airdrop::dropbrloadoutcrate(firstplayer.team, pos, firstplayer.origin, {
        #angles: angles
      });
      break;
    case #"hash_81b3ead4c82e5088":
      firstplayer setOrigin(br_public::droptogroundmultitrace(firstplayer.origin));
      firstplayer setvelocity((0, 0, 0));
      break;
    case #"hash_84fe25fa33e4ec85":
      utility::callsharedfunc(#"gametype", #"hash_84fe25fa33e4ec85", args[0], int(args[1]));
      break;
    case #"hash_e1ac152cb42b14ee":
      if(args.size < 2) {
        iprintlnbold("<dev string:x9be>");
        break;
      }

      player = firstplayer;

      if(args.size == 3) {
        player = devgetplayerbyname(args[2]);

        if(!isDefined(player)) {
          iprintlnbold("<dev string:x9fb>");
          break;
        }
      }

      if(args[0] == "<dev string:xd2>") {
        player utility::callsharedfunc(#"loot", #"hash_533a821691e2894a", args[1]);
      }

      if(args[0] == "<dev string:xd7>") {
        player utility::callsharedfunc(#"loot", #"hash_c185c6807d510ac7", args[1]);
      }

      break;
    case #"hash_e1e9fc3b80b662":
      lootid = undefined;
      platelevel = args.size > 1 && isDefined(args[1]) ? args[1] : "<dev string:xa29>";

      if(!(isDefined(args) && isDefined(args[0])) || args[0] == "<dev string:x52b>") {
        lootid = loot::function_d3e3bcaea591a6a2("<dev string:xa2b>" + platelevel);
      } else if(issubstr(args[0], "<dev string:xa41>")) {
        lootid = loot::function_d3e3bcaea591a6a2("<dev string:xa2b>" + platelevel + "<dev string:xa47>");
      } else if(issubstr(args[0], "<dev string:xa4e>")) {
        lootid = loot::function_d3e3bcaea591a6a2("<dev string:xa2b>" + platelevel + "<dev string:xa54>");
      } else if(issubstr(args[0], "<dev string:xa5b>")) {
        lootid = loot::function_d3e3bcaea591a6a2("<dev string:xa2b>" + platelevel + "<dev string:xa63>");
      } else if(issubstr(args[0], "<dev string:xa6c>")) {
        lootid = loot::function_d3e3bcaea591a6a2("<dev string:xa75>");
      } else if(issubstr(args[0], "<dev string:xa93>")) {
        lootid = loot::function_d3e3bcaea591a6a2("<dev string:xaa1>");
      }

      if(!isDefined(lootid)) {
        break;
      }

      foreach(player in level.players) {
        if(!isbot(player)) {
          continue;
        }

        player.avoidkillstreakonspawntimer = undefined;
        player br_pickups::lootitem(lootid, 1);
        player armor::setarmorhealth(player.maxarmorhealth);
      }

      break;
    case #"hash_bb5d23f4bd03cdd9":
      lootid = undefined;

      if(issubstr(args[0], "<dev string:xac4>")) {
        lootid = loot::function_d3e3bcaea591a6a2("<dev string:xac9>");
      } else if(issubstr(args[0], "<dev string:xade>")) {
        lootid = loot::function_d3e3bcaea591a6a2("<dev string:xae5>");
      } else if(issubstr(args[0], "<dev string:xafc>")) {
        lootid = loot::function_d3e3bcaea591a6a2("<dev string:xb02>");
      } else if(issubstr(args[0], "<dev string:xb18>")) {
        lootid = loot::function_d3e3bcaea591a6a2("<dev string:xb1f>");
      }

      if(!isDefined(lootid)) {
        break;
      }

      foreach(player in level.players) {
        if(!isbot(player)) {
          continue;
        }

        player br_pickups::lootitem(lootid, 1);
      }

      break;
    case #"hash_ba40a4a9fe8d7536":
      foreach(player in level.players) {
        if(isbot(player)) {
          continue;
        }

        player menus::handleteamchange("<dev string:xb36>", 3);
        break;
      }

      break;
    case #"hash_9a5e2d3639717068":
      function_9b0ca3a8cdb23fe4();
      break;
    case #"hash_35f790e5a389637f":
      part = args[0];
      state = args[1];
      ent = function_6fba8bd6a17e904e(level.player);

      if(isDefined(ent)) {
        result = ent utility::function_7c10ea82c1e305b8(part, state);

        if(result) {
          color = (0, 1, 0);
          text = "<dev string:xb3c>";
        } else {
          color = (1, 0, 0);
          text = "<dev string:xb44>";
        }

        iprintlnbold(text);
        drawentitybounds(ent, color, 1, 20);
      } else {
        iprintlnbold("<dev string:xb4b>");
      }

      break;
    case #"hash_15891fb33aad5a27":
      level.players[0] nightvisionviewon();
      break;
    case #"hash_45402e8cb479afeb":
      level.players[0] nightvisionviewoff();
      break;
    case #"hash_66d4ee51bd1d16b":
      if(!isDefined(level.var_9a4bff7f44a3e42a)) {
        break;
      }

      blacksite = undefined;

      if(isDefined(firstplayer.blacksites) && firstplayer.blacksites.size > 0) {
        blacksite = firstplayer.blacksite[0];
      } else if(isDefined(level.var_df22daa69acc2d5.blacksites)) {
        blacksiteindex = randomint(level.var_df22daa69acc2d5.blacksites.size);
        blacksite = level.var_df22daa69acc2d5.blacksites[blacksiteindex];
      }

      firstplayer[[level.var_9a4bff7f44a3e42a]](blacksite);
      break;
    case #"hash_fb1bcec8b5f9b47":
      if(!isDefined(level.var_c1b39306196e76aa)) {
        break;
      }

      blacksite = undefined;

      if(isDefined(firstplayer.blacksites) && firstplayer.blacksites.size > 0) {
        blacksite = firstplayer.blacksite[0];
      } else if(isDefined(level.var_df22daa69acc2d5.blacksites)) {
        blacksiteindex = randomint(level.var_df22daa69acc2d5.blacksites.size);
        blacksite = level.var_df22daa69acc2d5.blacksites[blacksiteindex];
      }

      firstplayer[[level.var_c1b39306196e76aa]](blacksite);
      break;
    case #"hash_99c0b630c868b1d3":
      realplayer = dev_mp::function_4838699531f3a587();

      if(level.players.size <= 1) {
        setDvar(@ "dev_spawnbots", 5);
        wait 5;
      }

      players = level.players;
      players = arrayremove(players, realplayer);
      var_b45cf2cd5c021f70 = 250;
      var_b8947bde7c1333a6 = 3;
      forwardoffset = anglesToForward(realplayer.angles) * var_b45cf2cd5c021f70;
      rightoffset = anglestoright(realplayer.angles) * var_b45cf2cd5c021f70;
      startspawnoffset = forwardoffset + (0, 0, 75);

      for(i = 0; i < players.size; i++) {
        player = players[i];

        if(!isalive(player)) {
          continue;
        }

        currspawnoffset = startspawnoffset;
        currspawnoffset += rightoffset * ceil(i % var_b8947bde7c1333a6 / 2) * (i % 2 ? 1 : -1);
        currspawnoffset += forwardoffset * floor(i / var_b8947bde7c1333a6);
        player setOrigin(realplayer.origin + currspawnoffset);
      }

      wait 5;

      if(utility::issharedfuncdefined(#"hash_f01e50862fbac503", #"hash_84b1db951b6dd324")) {
        [[utility::getsharedfunc(#"hash_f01e50862fbac503", #"hash_84b1db951b6dd324")]](players, args);
      }

      break;
    case #"hash_9d59c9a2ebc04036":
      var_3a2e6ef0dea2917f = args[0];
      omnvarvalue = undefined;

      if(args.size > 1) {
        omnvarvalue = int(args[1]);
      }

      if(!isDefined(omnvarvalue)) {
        omnvarvalue = 1;
      }

      firstplayer preloadcinematicforplayer(var_3a2e6ef0dea2917f);
      firstplayer playcinematicforplayer(var_3a2e6ef0dea2917f);
      firstplayer setclientomnvar("<dev string:xb61>", omnvarvalue);
      wait 5;
      firstplayer setclientomnvar("<dev string:xb61>", 0);
      firstplayer stopcinematicforplayer();
      break;
    case #"hash_735358fa16fa73d1":
      player = firstplayer;
      dropstruct = pickups::function_f71dd588dc4f6288();
      player br_strongholds::function_e0fc600c4a7ef0ec(dropstruct, player::getteamarray(player.team, 0), player.team);
      blacksite = level.var_df22daa69acc2d5.var_30cc7babcbb0ca1a[0];
      blacksite notify(#"hash_5a37e7d305f6448a");
      waitframe();
      boss = blacksite.var_7122779b17a63699[0];
      [firstguard] = function_3b71aa1bfab81002("<dev string:xb7a>");
      agent_utility::killagent(firstguard);
      wait 1;
      aitype = namespace_9d8e359c3b1041e5::get_aitype_by_subclass_sharedfunc("<dev string:xb89>")[0];
      namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, boss.origin, (0, 0, 0), boss.team);
      break;
    case #"hash_6773c874d7e79647":
      if(args.size > 1) {
        attacker = devgetplayerbyname(args[0]);
        victim = devgetplayerbyname(args[1]);

        if(isDefined(attacker) && isDefined(victim) && isDefined(level.var_342a06ce4c8ccba1)) {
          victim thread[[level.var_342a06ce4c8ccba1]](attacker);
          attacker utility::callsharedfunc(#"scavenger_bag", #"startwatchingforscavengercleanup");
        }
      }

      break;
    case #"hash_d60bebeaed508539":
      if(args.size > 0) {
        perk = args[0];
        player = level.players[0];

        if(args.size > 1) {
          player = devgetplayerbyname(args[1]);
        }

        if(isDefined(player) && isDefined(perk)) {
          player perk::giveperk(perk);
        }
      }

      break;
    case #"hash_94a91d24112d74ac":
      function_61ae5a39938ed425(args);
      break;
    case #"hash_3528f2de0730d35d":
      function_11533aec29cc79ab(firstplayer, command, args);
      break;
    case #"hash_e6d1d0a76ce4c5d2":
      function_de397f616eb8fa11(args);
      break;
    case #"hash_4bfb981b5532af4e":
      function_b0b55b3bad476abb(args);
      break;
    case #"hash_aeaf84afd5f4e9cc":
      thread function_7f78009d80898e97();
      break;
    case #"hash_1403d205653419bf":
      function_c0d51795ce8768b8(args);
      break;
    case #"hash_d7270184b37b966a":
      iprintlnbold("<dev string:xb99>");
      break;
    case #"hash_c4d6dd5ae1e775c":
      function_e031f9da097e5735(firstplayer, command, args);
      break;
    case #"hash_a23405ff63b1248d":
      function_942f5e41861f9a78(args);
      break;
    case #"winners_circle":
      function_f833c5b212f3c9bb(args);
      break;
    case #"hash_d96037e88055054e":
      function_4a71d5e8621ea231(args);
      break;
    case #"hash_1233316d51dcc091":
      function_125c5a84accaf84e(args);
      break;
    case #"hash_772efa8e3a81d632":
      function_93beff550d9f743b(args, firstplayer);
      break;
    case #"hash_933c1e7fd31941f5":
      function_a2d9e70bc702bee4(args, firstplayer);
      break;
    case #"hash_e4b1386790b547fa":
      firstplayer armor::setarmorhealth(0, 1);
      break;
    case #"hash_8bec82cd001f9819":
      function_c3ed930b9ef0b624(args, firstplayer);
      break;
    case #"hash_b5f98ff3a7f458b2":
      function_637b3d2a0f65875(args, firstplayer);
      break;
    case #"hash_32fbcf211c332790":
      function_3d0bb1028915b179(args, firstplayer);
      break;
    case #"hash_de55e377808a5f78":
      function_37aeb6327e360437(args, firstplayer);
      break;
    case #"hash_fb9a2ecd7ac14186":
      function_39dc7f068b03537d(args, firstplayer);
      break;
    case #"hash_4e4552457a00368b":
      level notify(#"hash_ed72cd70352b01f0");
      break;
    case #"hash_f73ad2235acf16e1":
      function_79973ffebbec2336(args, firstplayer);
      break;
    case #"hash_97e7bbb0b431b440":
      function_b1664aefea5510b5(args, firstplayer);
      break;
    case #"hash_82476dc3c266e3c2":
      if(args.size < 0 || args.size > 1) {
        iprintlnbold("<dev string:xbc5>");
        return;
      }

      player = firstplayer function_db9292667443ade4() ?? firstplayer;

      if(!isDefined(player)) {
        return;
      }

      var_dc25f38845adc28a = int(args[0] ?? 50);
      playerhealth::function_ed81022bf9702b0a(player, var_dc25f38845adc28a);
      break;
    case #"hash_512adda57b31af5f":
      level notify(#"hash_512adda57b31af5f");

      if(args.size != 1) {
        iprintlnbold("<dev string:xbea>");
        return;
      }

      var_6feb1f96f502a883 = args[0];
      loot = getlootscriptablearray();
      var_ec50d24da6b7cba8 = [];

      foreach(item in loot) {
        if(issubstr(item.type, var_6feb1f96f502a883)) {
          var_ec50d24da6b7cba8[var_ec50d24da6b7cba8.size] = item;
        }
      }

      thread function_da1f299823807b82(var_ec50d24da6b7cba8);
      break;
    case #"hash_a5a6a2874ff43e01":
      function_a6ba308986cc9b36(args, firstplayer);
      break;
    default:
      break;
  }
}

function function_da1f299823807b82(lootitems) {
  self notify("35a05c71d5fe341b");
  self endon("35a05c71d5fe341b");
  level endon(#"hash_512adda57b31af5f");

  if(lootitems.size == 0) {
    return;
  }

  while(true) {
    foreach(item in lootitems) {
      start = item.origin;
      end = start + (0, 0, 200);
      line(start, end, (0, 1, 0));
    }

    waitframe();
  }
}

function function_9970128b45efc7ef(playername) {
  if(isDefined(playername)) {
    var_7237854e3be197ca = devgetplayerbyname(playername);

    if(isDefined(var_7237854e3be197ca)) {
      return var_7237854e3be197ca;
    }
  }

  foreach(player in level.players) {
    if(isDefined(player) && !isbot(player) && !player isplayerheadless()) {
      return player;
    }
  }
}

function function_99b649d2e6a21e00(weaponobj, var_a0b14bd0de8298cb) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self notify(#"hash_1a0c8cc901734aef");
  self endon(#"hash_1a0c8cc901734aef");

  if(isDefined(weaponobj)) {
    if(weapon::getweaponname(weaponobj) == % "super_default_mp") {
      return 1;
    }

    if(!var_a0b14bd0de8298cb) {
      childthread function_5ea54bab870843e9(weaponobj);
      childthread function_e8d5b18488c4a1e3(weaponobj);
    } else {
      childthread function_9b08c75cfa2a0392(weaponobj);
      childthread function_b212ced7186840b4();
    }

    childthread function_e38e3b0ed0755bfc(3);
    self waittill(#"hash_b67bded55886af8", result);
    return result;
  }

  return 0;
}

function private function_b212ced7186840b4() {
  self endon(#"hash_b67bded55886af8");
  utility::waittill_multiple("<dev string:xc10>", "<dev string:xc26>");
  self notify(#"hash_b67bded55886af8", 1);
}

function private function_9b08c75cfa2a0392(weaponobj) {
  self endon(#"hash_b67bded55886af8");

  if(self.offhandweapon != weaponobj) {
    if(self hasweapon(weaponobj)) {
      self takeweapon(weaponobj);
    }

    self giveweapon(weaponobj);
  }

  while(true) {
    if(self.offhandweapon == weaponobj) {
      self[[level.var_c6a23d27f33a948c]](weaponobj);
    } else {
      if(self hasweapon(weaponobj)) {
        self takeweapon(weaponobj);
      }

      self giveweapon(weaponobj);
    }

    wait 0.5;
  }
}

function private function_5ea54bab870843e9(weaponobj) {
  self endon(#"hash_b67bded55886af8");

  while(true) {
    self notify(#"offhand_fired", weaponobj);
    wait 0.001;
  }
}

function private function_e38e3b0ed0755bfc(seconds) {
  self endon(#"hash_b67bded55886af8");
  wait seconds;
  self notify(#"hash_b67bded55886af8", "<dev string:xc39>");
}

function private function_e8d5b18488c4a1e3(weaponobj) {
  self endon(#"hash_b67bded55886af8");
  result = supers_mp::function_d629c90761cd2a1c(weaponobj, 1);
  self notify(#"hash_b67bded55886af8", result);
}

function function_612fc9491fb031c(ref, location, angles) {
  if(isDefined(level.streakglobals.streakbundles[ref])) {
    itembundle = level.streakglobals.streakbundles[ref];

    if(isDefined(itembundle)) {
      return function_270657ff535092c3(itembundle, location, angles);
    }
  }
}

function function_270657ff535092c3(bundle, location, angles) {
  self notify(#"hash_db943684403c1921");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  currentweapon = weapon::getweaponname(self.currentweapon);

  if(iskillstreakweapon(currentweapon)) {
    clearweapon(currentweapon);
  }

  streakinfo = killstreak_utility::createstreakinfo(bundle.killstreakref, self);
  killstreaks::awardkillstreak(bundle.killstreakref, "<dev string:xc41>", undefined, undefined, undefined, 1);
  killstreaks::setselectedkillstreak(1);
  result = deploykillstreak(bundle, location, angles, streakinfo);

  if(br_pickups::haskillstreak(bundle.killstreakref)) {
    killstreaks::removekillstreak(1);
  }

  return result;
}

function deploykillstreak(bundle, location, angles, streakinfo) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_db943684403c1921");
  self notify(#"cancel_all_killstreak_deployments");
  streakinfo.skipequippedstreakcheck = 1;
  streakinfo.targetoverride = location;
  streakinfo.targetanglesoverride = angles;
  streakinfo.bundle = bundle;

  if(bundle.var_aa88a7c836c913d4) {
    streakinfo.var_16f8d415b9d7937 = 0;
  }

  success = 0;
  ref = bundle.killstreakref;
  setupdata = level.killstreaksetups[ref];
  streakitem = killstreaks::createstreakitemstruct(bundle.killstreakref);
  streakitem.uniqueid = streakinfo.id;
  self.triggeringstreak = streakitem;
  self.kstargetlocation = location;
  result = function_dfb77d70b286eec9(streakinfo, bundle, setupdata.triggeredfunc);

  switch (result) {
    case 0:
    case #"hash_9f42f01172413811":
    default:
      break;
    case 1:
    case #"hash_d0b13fcbe5e1d71a":
      success = 1;
      break;
  }

  if(success && isDefined(setupdata.cleanupfunc)) {
    [[setupdata.cleanupfunc]]();
  }

  self.triggeringstreak = undefined;
  return success;
}

function function_dfb77d70b286eec9(streakinfo, bundle, triggerfunc) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  playernotifies = ["<dev string:xc81>", "<dev string:xc69>", "<dev string:xc47>"];
  childthread function_998428a6df55402f(streakinfo);
  childthread function_655d8a0f9c7b435a(triggerfunc, streakinfo);
  childthread function_650b32267e033120(playernotifies);
  self waittill(#"hash_59b3faf9fff573d5", result);
  return result;
}

function private function_650b32267e033120(notifyarr) {
  self endon(#"hash_59b3faf9fff573d5");
  notifyresult = utility::waittill_any_in_array_return(notifyarr);
  self notify(#"hash_59b3faf9fff573d5", notifyresult);
}

function private function_998428a6df55402f(streakinfo) {
  self endon(#"hash_59b3faf9fff573d5");
  weaponname = function_2d8dadf2d42f7404(streakinfo.bundle);

  if(!isDefined(weaponname)) {
    return;
  }

  weaponobj = makeweapon(weaponname);
  notifydata = function_98e535396c8f9bfd(streakinfo);

  if(isDefined(notifydata)) {
    while(true) {
      callnotify(notifydata);
      wait notifydata.loopinterval;
    }
  }
}

function private callnotify(notifydata) {
  paramcount = 0;

  if(isDefined(notifydata.params)) {
    foreach(index, item in notifydata.params) {
      count = index + 1;

      if(count > paramcount) {
        paramcount = count;
      }
    }
  }

  switch (paramcount) {
    case 0:
      self notify(notifydata.msg);
      break;
    case 1:
      self notify(notifydata.msg, notifydata.params[0]);
      break;
    case 2:
      self notify(notifydata.msg, notifydata.params[0], notifydata.params[1]);
      break;
    case 3:
      self notify(notifydata.msg, notifydata.params[0], notifydata.params[1], notifydata.params[2]);
      break;
    case 4:
      self notify(notifydata.msg, notifydata.params[0], notifydata.params[1], notifydata.params[2], notifydata.params[3]);
      break;
    case 5:
      self notify(notifydata.msg, notifydata.params[0], notifydata.params[1], notifydata.params[2], notifydata.params[3], notifydata.params[4]);
      break;
    case 6:
      self notify(notifydata.msg, notifydata.params[0], notifydata.params[1], notifydata.params[2], notifydata.params[3], notifydata.params[4], notifydata.params[5]);
      break;
  }
}

function private function_655d8a0f9c7b435a(triggerfunc, streakinfo) {
  self endon(#"hash_59b3faf9fff573d5");
  result = [[triggerfunc]](streakinfo);
  self notify(#"hash_59b3faf9fff573d5", result);
}

function private function_2d8dadf2d42f7404(bundle) {
  if(isvalidweaponname(bundle.var_74199c73017aa0db)) {
    return bundle.var_74199c73017aa0db;
  }

  if(isvalidweaponname(bundle.deployweapon)) {
    return bundle.deployweapon;
  }

  if(isvalidweaponname(bundle.deployweaponname)) {
    return bundle.deployweaponname;
  }

  if(isDefined(level.helperdronesettings[bundle.killstreakref])) {
    return level.helperdronesettings[bundle.killstreakref].deployweaponname;
  }

  if(isDefined(level.airstrikesettings[bundle.killstreakref])) {
    return level.airstrikesettings[bundle.killstreakref].deployweaponobj.basename;
  }

  if(bundle.streaktype == "<dev string:xc92>") {
    return "<dev string:xc9a>";
  }

  if(bundle.killstreakref == "<dev string:xcb0>") {
    return "<dev string:xcbb>";
  }
}

function private isvalidweaponname(value) {
  return value && value != "<dev string:xcd0>";
}

function private function_98e535396c8f9bfd(streakinfo) {
  bundle = streakinfo.bundle;
  deployweapon = function_2d8dadf2d42f7404(bundle);
  deployweaponobj = makeweapon(deployweapon);

  if(bundle.var_aa88a7c836c913d4) {
    return {
      #params: [deployweaponobj], #loopinterval: 0.001, #msg: "<dev string:xcd5>"};
  }

  switch (deployweaponobj.type) {
    case #"hash_f43c177a8f2e82d9":
      return {
        #params: [deployweaponobj], #loopinterval: 0.5, #msg: "<dev string:xcea>"};
    case #"hash_9310b70fcf246a18":
      location = streakinfo.targetoverride;
      angles = streakinfo.targetanglesoverride;

      if(!isDefined(location)) {
        location = anglesToForward(self.angles) * 10;
      }

      if(!isDefined(angles)) {
        angles = self.angles;
      }

      return {
        #params: [undefined, deployweapon, location, angles], #loopinterval: 0.5, #msg: "<dev string:xd03>"};
    case #"hash_e224d0b635d0dadd":
      grenade = weapon::_launchgrenade(deployweaponobj, streakinfo.targetoverride + (0, 0, 5), streakinfo.targetanglesoverride, undefined, 0);
      return {
        #params: [grenade, deployweaponobj], #loopinterval: 0.5, #msg: "<dev string:xd22>"};
  }
}

function clearweapon(weapon) {
  switchweapon = undefined;

  if(isDefined(self.primaryweapons)) {
    weaponname = weapon;

    if(isweapon(weapon)) {
      weaponname = weapon::getweaponname(weapon);
    }

    var_a9af2764c020f52e = 0;

    foreach(pweapon in self.primaryweapons) {
      if(pweapon.basename != "<dev string:xcd0>" && pweapon.basename != weaponname) {
        var_a9af2764c020f52e = 1;
        switchweapon = pweapon;
        break;
      }
    }

    if(!var_a9af2764c020f52e) {
      if(isDefined(level.defaultfist)) {
        self giveweapon(level.defaultfist, undefined, undefined, undefined, 1);
        switchweapon = level.defaultfist;
      }
    }
  }

  self switchtoweaponimmediate(switchweapon);

  if(inventory_utility::isswitchingtoweaponwithmonitoring(weapon)) {
    inventory_utility::abortmonitoredweaponswitch(weapon);
    return;
  }

  inventory_utility::_takeweapon(weapon);
}

function iskillstreakweapon(weapon) {
  weaponname = weapon;

  if(isweapon(weapon)) {
    weaponname = weapon::getweaponname(weapon);
  }

  if(isDefined(level.streakglobals) && isDefined(level.streakglobals.streakbundles)) {
    foreach(bundle in level.streakglobals.streakbundles) {
      if(bundle.deployweaponname == weaponname || bundle.deployweapon == weaponname) {
        return 1;
      }
    }
  }

  return 0;
}

function getrandomattachments(weaponbundle) {
  attachmentcount = weaponbundle.numattachments;
  var_b6f99e0fae8841b6 = getscriptbundle(weaponbundle.var_b6f99e0fae8841b6);
  attachmentlist = undefined;

  if(var_b6f99e0fae8841b6.attachmentlists.size > 0) {
    if(var_b6f99e0fae8841b6.attachmentlists.size == 1) {
      attachmentlist = getscriptbundle(var_b6f99e0fae8841b6.attachmentlists[0].var_356e87fdb0d7e812);
    } else {
      index = randomint(var_b6f99e0fae8841b6.attachmentlists.size);
      attachmentlist = getscriptbundle(var_b6f99e0fae8841b6.attachmentlists[index].var_356e87fdb0d7e812);
    }

    slotpriorities = [];

    foreach(slotlist in attachmentlist.var_cd028b7e9fbb9b8a) {
      priority = string(slotlist.slotpriority ?? 0);

      if(!isDefined(slotpriorities[priority])) {
        slotpriorities[priority] = [];
      }

      slotpriorities[priority][slotpriorities[priority].size] = slotlist;
    }

    attachments = [];
    var_a33195a78416e03d = [];

    for(i = 0; i < 18; i++) {
      key = string(i);

      if(isDefined(slotpriorities[key])) {
        var_e70872a00812026 = slotpriorities[key];

        if(var_e70872a00812026.size > 0) {
          if(var_e70872a00812026.size == 1) {
            var_a33195a78416e03d[var_a33195a78416e03d.size] = var_e70872a00812026[0].var_79181a7bc8a65e82;
            continue;
          }

          remaininglists = var_e70872a00812026;

          for(x = 0; x < var_e70872a00812026.size; x++) {
            randomarr = function_5abfe08ecdb2495e(remaininglists);
            var_a33195a78416e03d[var_a33195a78416e03d.size] = randomarr.var_79181a7bc8a65e82;
            remaininglists = arrayremove(remaininglists, randomarr);
          }
        }
      }
    }

    for(i = 0; i < attachmentcount && i < var_a33195a78416e03d.size; i++) {
      list = var_a33195a78416e03d[i];

      if(list.size == 1) {
        attachment = getxhashsourcename(list[0].attachment);

        if(isDefined(attachment)) {
          attachments[attachments.size] = attachment;
        }

        continue;
      }

      randomitem = function_5abfe08ecdb2495e(list);

      if(isDefined(randomitem)) {
        attachment = getxhashsourcename(randomitem.attachment);

        if(isDefined(attachment)) {
          attachments[attachments.size] = attachment;
        }
      }
    }

    return attachments;
  }
}

function function_5abfe08ecdb2495e(array) {
  if(array.size > 0) {
    keys = [];

    foreach(key, item in array) {
      keys[keys.size] = key;
    }

    if(array.size == 1) {
      return array[keys[0]];
    }

    key = utility::array_random(keys);
    return array[key];
  }
}

function givesuper(superref) {
  if(!isDefined(superref) || !isDefined(level.br_pickups.var_5515c706eaccd3[superref])) {
    return;
  }

  var_2a1146b60455d8b4 = level.br_pickups.var_5515c706eaccd3[superref];
  fakeent = spawnStruct();
  fakeent.scriptablename = var_2a1146b60455d8b4;
  fakeent.count = 1;
  br_pickups::takesuperpickup(fakeent);
}

function function_a39e9634a0b177ee(refname) {
  namechecks = [refname, "<dev string:xd2f>" + refname, "<dev string:xd36>" + refname];

  foreach(func in [ &common_item_database::function_a4f0a21951180013, &common_item_database::function_ca9ca606e66b5911]) {
    foreach(namecheck in namechecks) {
      bundlename = [[func]](namecheck);

      if(isDefined(bundlename)) {
        return getscriptbundle(bundlename);
      }
    }
  }
}

function function_22ab0439ba963dc2(targetplayer, botsonly) {
  if(!isDefined(botsonly)) {
    botsonly = 0;
  }

  if(!isDefined(targetplayer)) {
    return;
  }

  if(isstring(targetplayer)) {
    targetplayer = devgetplayerbyname(targetplayer);
  }

  if(!isPlayer(targetplayer)) {
    return;
  }

  foreach(player in level.players) {
    if(player.team != targetplayer.team && player::isreallyalive(player) && !player::isinlaststand(player) && !player br_public::isplayeringulag() && (isbot(player) || !botsonly)) {
      return player;
    }
  }
}

function function_7b2b41b2bfc4ac9f(var_86695971b38f1b37, maxwaittimems) {
  br_pickups::function_402de4642e0ec93c(self, var_86695971b38f1b37);
  waittime = 0;
  maxwaittime = 1000;

  if(isDefined(maxwaittimems)) {
    maxwaittime = maxwaittimems;
  }

  while(self.var_6cd76dd9c2f16e6 != var_86695971b38f1b37) {
    if(waittime >= maxwaittime) {
      return;
    }

    waitframe();
    waittime += level.frameduration;
  }

  return 1;
}

function function_edce9ed18ff949fa() {
  var_476da819766fbb9b = level.platecarrierstartlevel;
  var_fceed365db8ae245 = br_public::function_3a7d2e84c32519a9(var_476da819766fbb9b);
  function_7b2b41b2bfc4ac9f(var_fceed365db8ae245);
}

function function_ae755e3fd5f2f41a(revivee) {
  level endon(#"game_ended");
  revivee endon(#"disconnect");
  revivee notify(#"hash_c25154260119cdd0");
  revivee.revivetimems = 0;
  revivee.var_c0a405b060f930c9 = 1;
  notifycalled = revivee utility::waittill_any_return("<dev string:xd3d>", "<dev string:xd50>", "<dev string:xd64>", "<dev string:xd6a>");

  if((notifycalled == "<dev string:xd3d>" || notifycalled == "<dev string:xd50>") && isalive(revivee) && isDefined(revivee.revivetimems) && revivee.revivetimems > 0) {
    targetms = 3000;
    framecount = int(targetms / level.frameduration + 0.5);
    revivetimestr = "<dev string:xd82>" + revivee.revivetimems + "<dev string:xd93>";
    printtoscreen2d(800, 300, revivetimestr, (1, 1, 1), 2, framecount);
  }

  if(notifycalled != "<dev string:xd6a>") {
    revivee.var_c0a405b060f930c9 = undefined;
    revivee.revivetimems = undefined;
    revivee.var_d58dcecf776f41ff = undefined;
  }
}

function function_cbc83ab6068d4267(player, defname) {
  playerorigin = player.origin;
  playerangles = player getplayerangles();
  playerforward = anglesToForward(playerangles);
  tracestart = (playerorigin[0], playerorigin[1], playerorigin[2] + player getplayerviewheight());
  traceend = tracestart + playerforward * 5000;
  tracecontents = trace::create_default_contents(1);
  trace = trace::ray_trace(tracestart, traceend, player, tracecontents);
  spawnorigin = tracestart + playerforward * 100;

  if(trace["<dev string:xd97>"] < 1) {
    spawnorigin = trace["<dev string:xda0>"];
  }

  spawnorigin += (0, 0, 5);
  scriptable = spawnscriptable(defname, spawnorigin, (0, 0, 0));
  pickups::registerscriptableinstance(scriptable);
  return scriptable;
}

function function_bb6b1b28c82cf8ac(playername) {
  return strtok(playername, "<dev string:xda9>")[0];
}

function function_f3102eeb8dba9864(name) {
  foreach(player in level.players) {
    shortname = function_bb6b1b28c82cf8ac(player.name);

    if(tolower(shortname) == name) {
      return player;
    }
  }

  return;
}

function function_ff1dbb3c4afc1fb4(victimname, attackername) {
  attacker = undefined;
  victimname = tolower(victimname);
  victim = function_f3102eeb8dba9864(victimname);

  if(isDefined(attackername)) {
    attackername = tolower(attackername);

    foreach(player in level.players) {
      shortname = function_bb6b1b28c82cf8ac(player.name);

      if(tolower(shortname) == attackername) {
        attacker = player;
        break;
      }
    }
  } else {
    foreach(player in level.players) {
      if(victim.team != player.team) {
        attacker = player;
        break;
      }
    }
  }

  if(isDefined(victim)) {
    victim.var_989cbec7b65bfb44 = 1;
    victim dodamage(999999, victim.origin, attacker, attacker, "<dev string:x169>");
    victim.var_989cbec7b65bfb44 = undefined;
  }
}

function function_1f19b81a419a44fd(victimname, attackername, damage) {
  victim = undefined;
  attacker = undefined;
  victimname = tolower(victimname);
  attackerweapon = undefined;

  foreach(player in level.players) {
    shortname = function_bb6b1b28c82cf8ac(player.name);

    if(tolower(shortname) == victimname) {
      victim = player;
      break;
    }
  }

  if(isDefined(attackername)) {
    attackername = tolower(attackername);

    foreach(player in level.players) {
      shortname = function_bb6b1b28c82cf8ac(player.name);

      if(tolower(shortname) == attackername) {
        attacker = player;
        attackerweapon = attacker.primaryweapon;
        break;
      }
    }
  } else {
    foreach(player in level.players) {
      if(victim.team != player.team) {
        attacker = player;
        break;
      }
    }
  }

  if(isDefined(victim)) {
    victim dodamage(float(damage), victim.origin, attacker, attacker);
  }
}

function function_a2c6661cdf88e2f1(playername, var_c24c0791c77046e) {
  playername = tolower(playername);

  foreach(player in level.players) {
    shortname = function_bb6b1b28c82cf8ac(player.name);

    if(tolower(shortname) == playername) {
      clientnum = player getentitynumber();

      if(var_c24c0791c77046e) {
        kick(clientnum, &"exe/playerkicked_inactive", 1);
      } else {
        kick(clientnum);
      }

      break;
    }
  }
}

function function_db9292667443ade4() {
  start = self getEye();
  dir = anglesToForward(self getplayerangles());
  end = start + 8000 * dir;
  trace = trace::_bullet_trace(start, end, 1, self);
  player = undefined;

  if(isPlayer(trace["<dev string:xdab>"]) && player::isreallyalive(trace["<dev string:xdab>"])) {
    player = trace["<dev string:xdab>"];
  }

  return player;
}

function function_cc1152acaa01f332(player) {
  angles = player getplayerangles();
  fwd = anglesToForward(angles);
  eye = player getEye();
  end = eye + fwd * 10000;
  traces = trace::ray_trace_get_all_results(eye, end);

  foreach(trace in traces) {
    if(!isDefined(trace["<dev string:xdab>"])) {
      return trace["<dev string:xda0>"];
    }
  }

  return;
}

function function_6fba8bd6a17e904e(player) {
  angles = player getplayerangles();
  fwd = anglesToForward(angles);
  eye = player getEye();
  end = eye + fwd * 10000;
  traces = trace::ray_trace_get_all_results(eye, end);

  foreach(trace in traces) {
    if(isDefined(trace["<dev string:xdab>"])) {
      return trace["<dev string:xdab>"];
    }
  }

  return;
}

function function_e1a93748e6a76bf4(winningteam) {
  setDvar(@ "hash_31bfb430e958888c", 2);
  wait 2;

  foreach(team in level.teamswithplayers) {
    if(team != winningteam) {
      teamplayers = teams::getteamdata(team, "<dev string:x3e9>");

      foreach(player in teamplayers) {
        if(isalive(player)) {
          player.var_989cbec7b65bfb44 = 1;
          player dodamage(999999, player.origin, player, player, "<dev string:x169>");
          player.var_989cbec7b65bfb44 = undefined;
          wait 1;
        }
      }
    }
  }
}

function function_9a9e8983a2e4ab8f() {
  foreach(team in level.teamnamelist) {
    teamcount = teams::getteamdata(team, "<dev string:xdb2>");

    if(teamcount && !arraycontains(level.teamswithplayers, team)) {
      level.teamswithplayers[level.teamswithplayers.size] = team;
    }
  }
}

function function_9a570f56b58dc040() {
  level endon(#"game_ended");

  if(level.var_d41e9d29c3e748dd) {
    return;
  }

  level.var_d41e9d29c3e748dd = 1;
  hudtext = function_817c24c6721f2313("<dev string:xdbc>", 0.8);
  hudtext hud_util::setpoint("<dev string:xdc4>", "<dev string:xdc4>", 200, 160);
  hudtext setdevtext("<dev string:xdcc>");

  for(lastmessage = "<dev string:x52b>"; true; lastmessage = nameinfo) {
    wait 0.1;

    if(!isDefined(level.players) || !level.players.size) {
      continue;
    }

    nameinfo = "<dev string:x52b>";
    function_9a9e8983a2e4ab8f();

    foreach(teamname in level.teamswithplayers) {
      spectateassignment = "<dev string:xddf>";

      if(isDefined(level.var_fe8ded9ed06c5b0a) && isDefined(level.var_fe8ded9ed06c5b0a[teamname])) {
        spectateassignment = level.var_fe8ded9ed06c5b0a[teamname];
      }

      nameinfo += "<dev string:xde6>" + teamname + "<dev string:xde9>" + spectateassignment + "<dev string:xdee>";
    }

    if(nameinfo != lastmessage) {
      hudtext setdevtext(nameinfo);
    }
  }
}

function function_2f082157f2412a77() {
  level endon(#"game_ended");

  if(level.var_616e414a059d0e38) {
    return;
  }

  level.var_616e414a059d0e38 = 1;
  hudtext = function_817c24c6721f2313("<dev string:xdbc>", 0.8);
  hudtext hud_util::setpoint("<dev string:xdc4>", "<dev string:xdc4>", 20, 160);
  hudtext setdevtext("<dev string:xdf2>");

  for(lastmessage = "<dev string:x52b>"; true; lastmessage = nameinfo) {
    waitframe();

    if(!isDefined(level.players) || !level.players.size) {
      continue;
    }

    nameinfo = "<dev string:x52b>";
    function_9a9e8983a2e4ab8f();
    var_4684bb6938a2a4dc = br_spectate::function_f60269abe1b22d3c();

    foreach(teamname in level.teamswithplayers) {
      nameinfo += "<dev string:xde6>" + teamname + "<dev string:xe07>";

      foreach(player in player::getteamarray(teamname)) {
        entnum = player getentitynumber();
        print3d(player.origin + (0, 0, 70), "<dev string:xe0c>" + entnum + "<dev string:xe0e>" + player.name, (1, 1, 1), 1, 0.4, 1);
        print3d(player.origin + (0, 0, 65), teamname + "<dev string:xe11>" + player.health + player.armorhealth, (1, 1, 1), 1, 0.3, 1);
        isplayeralive = isalive(player) && !player.gulag;
        var_bfb527d1cdd2ab96 = utility::get_int_or_0(player.gulaguses);
        playername = (player.name ?? "<dev string:xe14>") + "<dev string:xe1b>" + var_bfb527d1cdd2ab96 + "<dev string:xe1e>";

        if(isplayeralive) {
          nameinfo += "<dev string:xe20>" + playername + "<dev string:xe25>";
        } else if(!level.br_prematchstarted) {
          nameinfo += "<dev string:xe2d>" + playername + "<dev string:xe32>";
        } else if(br_spectate::isvalidspectatetarget(player, var_4684bb6938a2a4dc)) {
          nameinfo += "<dev string:xe39>" + playername + "<dev string:xe3e>";
        } else if(player.br_iseliminated) {
          nameinfo += "<dev string:xe2d>" + playername + "<dev string:xe46>";
          namecolor = player.killcam ? "<dev string:xe53>" : "<dev string:xde6>";
          spectatingplayer = player getspectatingplayer();

          if(isDefined(spectatingplayer)) {
            nameinfo += "<dev string:xe56>" + namecolor + spectatingplayer.name + "<dev string:xe5b>";
          }

          if(isDefined(level.var_fe8ded9ed06c5b0a) && isDefined(level.var_fe8ded9ed06c5b0a[player.team])) {
            nameinfo += "<dev string:xe5f>" + level.var_fe8ded9ed06c5b0a[player.team] + "<dev string:xe5b>";
          }
        } else {
          nameinfo += "<dev string:xe20>" + playername + "<dev string:xe66>";
        }

        nameinfo += "<dev string:xdee>";
      }
    }

    if(nameinfo.size > 1000) {
      nameinfo = getsubstr(nameinfo, 0, 1000);
    }

    if(nameinfo != lastmessage) {
      hudtext setdevtext(nameinfo);
    }
  }
}

function function_817c24c6721f2313(font, fontscale) {
  hudelem = newhudelem();
  hudelem.elemtype = "<dev string:xe70>";
  hudelem.font = font;
  hudelem.fontscale = fontscale;
  hudelem.basefontscale = fontscale;
  hudelem.x = 0;
  hudelem.y = 0;
  hudelem.width = 0;
  hudelem.height = int(level.fontheight * fontscale);
  hudelem.xoffset = 0;
  hudelem.yoffset = 0;
  hudelem.children = [];
  hudelem hud_util::setparent(level.uiparent);
  hudelem.hidden = 0;
  return hudelem;
}

function function_2ee13eddfbd7f93c() {
  foreach(player in level.players) {
    if(!isbot(player) && !istestclient(player)) {
      return player;
    }
  }
}

function function_862b9e36fce52294() {
  notbot = function_2ee13eddfbd7f93c();

  if(!isDefined(notbot)) {
    iprintlnbold("<dev string:xe75>");
    return;
  }

  if(!level.br_prematchstarted) {
    level notify(#"forcematchstart");
    wait 3;
  }

  var_3dbc89afc7cce1be = teams::getfriendlyplayers(notbot.team, 1);

  if(var_3dbc89afc7cce1be.size < 2) {
    if(level.maxteamsize < 2) {
      level.maxteamsize = 2;
    }

    setDvar(@ "hash_9e5da81386e98d36", notbot.team);
    setDvar(@ "scr_spawnbots", 1);

    while(var_3dbc89afc7cce1be.size < 2) {
      waitframe();
      var_3dbc89afc7cce1be = teams::getfriendlyplayers(notbot.team, 1);
    }

    frameswaited = 0;

    while(true) {
      if(frameswaited > 100) {
        iprintlnbold("<dev string:xe93>");
        return;
      }

      friendlyready = 0;

      foreach(player in var_3dbc89afc7cce1be) {
        if(player == notbot) {
          continue;
        }

        if(player.sessionstate != "<dev string:xebd>") {
          friendlyready = 1;
          break;
        }
      }

      if(friendlyready) {
        break;
      }

      frameswaited++;
      waitframe();
    }
  }

  waittillframeend();
  setDvar(@ "hash_12d23346fbacee91", 2);
  setDvar(@ "bot_disableattack", 1);
  notbot.gulagloser = 1;
  notbot br::sendafksquadmembertogulag();
}

function function_99ac9f6026f837f8(bunkerindex) {
  player = self;
  player br_keypad_util::playersetkeypadstateindex(1);
  player br_keypad_util::playersetkeypadcodelengthindex(8);

  while(true) {
    player waittill(#"luinotifyserver", message, value);

    if(isDefined(message)) {
      if(message == "<dev string:xec7>") {
        if(verifybunkercode(bunkerindex, value)) {
          player br_keypad_util::playersetkeypadstateindex(2);
          wait 2;
          iprintlnbold("<dev string:xed8>");
          break;
        } else {
          player br_keypad_util::playersetkeypadstateindex(3);
          waitframe();
          iprintlnbold("<dev string:xefd>");
          player br_keypad_util::playersetkeypadstateindex(1);
        }

        continue;
      }

      if(message == "<dev string:xf22>") {
        break;
      }
    }
  }

  player br_keypad_util::playersetkeypadstateindex(0);
}

function devgetplayerbyname(playername) {
  playername = tolower(playername);

  foreach(player in level.players) {
    shortname = function_bb6b1b28c82cf8ac(player.name);

    if(tolower(shortname) == playername) {
      return player;
    }
  }

  return;
}

function function_8a6e7fc3ea36ea1(player) {
  br_pickups::br_forcegivecustompickupitem(player, "<dev string:xf31>", 1, level.br_pickups.maxcounts["<dev string:xf31>"]);
}

function devgivemaxammo(player) {
  foreach(ammotype, maxcount in level.br_ammo_max) {
    br_weapons::br_ammo_give_type(player, ammotype, maxcount, 0);
  }
}

function function_e1cb6f80675e6790(player) {
  player br_plunder::playerplunderpickup(level.br_plunder.plunderlimit);
}

function function_b9bb639b73455d35(player) {
  player br_pickups::addrespawntoken();
}

function function_f7a2660efda94d88(player) {
  player br_pickups::addselfrevivetoken();
}

function function_9eb8d5334c9e53b6(player) {
  if(!isDefined(player.inlaststand)) {
    player br_pickups::removeselfrevivetoken();
  }
}

function function_4a6f979835660555(player) {
  br_pickups::br_forcegivecustompickupitem(player, "<dev string:x72a>", 1);
}

function function_b8af141105d10c6(player) {
  var_e6aa0d060114d08a = utility::random_key(level.commonitem.var_685573a854ce8718);
  weaponobj = weapon::buildweapon(var_e6aa0d060114d08a);
  player item_weapon::function_96add18b226ff731(weaponobj, 1, undefined);
}

function function_3986c11ac3d6ebd9() {
  killtriggers = getEntArray("<dev string:xf44>", #classname);

  foreach(trigger in killtriggers) {
    trigger.targetname = "<dev string:xf51>";
  }
}

function function_5fdbc2bd1ee88c59() {
  host = gamelogic_mp::gethostplayer();

  foreach(player in level.players) {
    if(isDefined(player) && !isalive(player) && !player.br_iseliminated && !player.gulag) {
      if(isDefined(host)) {
        host iprintlnbold("<dev string:xf5d>" + player.name + "<dev string:xf65>");
      }
    }
  }
}

function function_6d30b592e21540ac() {
  level endon(#"game_ended");
  setdvarifuninitialized(@ "hash_5ec38dd7bdfbfe50", 0);

  while(true) {
    if(getdvarint(@ "hash_5ec38dd7bdfbfe50", 0)) {
      squadleaderlist = [];

      foreach(player in level.players) {
        if(player br_public::isplayerbrsquadleader()) {
          squadleaderlist[squadleaderlist.size] = player;
        }
      }

      foreach(player in squadleaderlist) {
        player br::abandonbrsquadleader();
      }

      setDvar(@ "hash_5ec38dd7bdfbfe50", 0);
    }

    wait 1;
  }
}

function function_f442fb6736ecf92b() {
  counter = getdvarint(@ "hash_9d1ee47341b74924", 15);
  var_28c01b7916a46ec4 = 0;
  var_5ee400a7d0cfee2a = 0;
  var_7fe59dca15372ed3 = 0;

  while(counter > 0) {
    spawnpoint = level.players[0] br_spawnrespawn::playergetrespawnpoint();
    level thread debug::drawsphere(spawnpoint.origin, 64, 60, (0, 1, 0));
    var_5ee400a7d0cfee2a = spawnpoint.type == "<dev string:xf71>" ? var_5ee400a7d0cfee2a + 1 : var_5ee400a7d0cfee2a;
    var_28c01b7916a46ec4 = spawnpoint.type == "<dev string:xf7d>" ? var_28c01b7916a46ec4 + 1 : var_28c01b7916a46ec4;
    var_7fe59dca15372ed3 = spawnpoint.type != "<dev string:xf71>" && spawnpoint.type != "<dev string:xf7d>" ? var_7fe59dca15372ed3 + 1 : var_7fe59dca15372ed3;
    counter -= 1;
  }

  iprintlnbold("<dev string:xf8f>" + var_28c01b7916a46ec4 + "<dev string:xf9e>" + var_5ee400a7d0cfee2a + "<dev string:xfa8>" + var_7fe59dca15372ed3);
}

function function_19e33a09ddd3ba4e() {
  player = function_2ee13eddfbd7f93c();

  if(!isDefined(player)) {
    iprintlnbold("<dev string:xe75>");
    return;
  }

  spawndata = spawnStruct();
  spawndata.origin = player.origin + (100, 0, 0);
  spawndata.angles = player.angles;
  spawndata.modelname = "<dev string:xfb0>";
  spawndata.vehicletype = "<dev string:xfbe>";
  spawndata.targetname = "<dev string:xfca>";
  faildata = spawnStruct();
  vehicle = vehicle_tracking::spawn_vehicle(spawndata, faildata);
  player player::setusingremote("<dev string:xfd3>");
  vehicle setotherent(player);
  vehicle setentityowner(player);
  player controlslinkTo(vehicle);
}

function function_4eaee485c9149e4e() {
  player = function_2ee13eddfbd7f93c();
  player function_bea9907eddd014e();
}

function function_5bbf4b986080e3a0(args) {
  var_8e9c19e285485a00 = 5000;
  var_63ac35a33b1ae8bf = 100;
  var_acb0643f12185de6 = 1000;
  var_e19d3f45bafc368f = br_public::function_5d8b60a1b01b8249();
  var_b5b42f7b65eecf19 = br_public::function_b4d14b7b48e551af();
  var_2462f5b6f3451c63 = 5000;
  var_d3e2e64845578711 = -18000 + var_e19d3f45bafc368f;
  var_24f9142e658ca00e = 15;
  resolution = 1000;
  precision = 5;
  var_696a09b2f6596fea = 8000;

  if(args.size == 1 && int(args[0]) == 0) {
    if(level.var_4c0de7af7e02a93f) {
      level notify(#"hash_5f8c6a0bebac92f");
      level notify(#"hash_807e714e2c488227");
      level.var_4c0de7af7e02a93f = undefined;
      level.holesa = [];
      level.holesb = [];
      level.var_55f7223069c0f490 = [];
      level.var_55f7253069c0fb29 = [];
      level.var_55f7243069c0f8f6 = [];
      level.var_17878cbb425313ba = [];
      level.var_17878bbb42531187 = [];
      level.var_38af93633a2a2518 = [];
      level.var_38af96633a2a2bb1 = [];
      return;
    }
  } else if(args.size > 0 && int(args[0]) > 1) {
    resolution = int(args[0]);

    if(args.size > 1) {
      precision = int(max(1, int(args[1])));
    }

    if(args.size > 2) {
      var_696a09b2f6596fea = int(max(1, int(args[2])));
    }
  }

  level endon(#"hash_5f8c6a0bebac92f");
  level.var_4c0de7af7e02a93f = 1;
  host = gamelogic_mp::gethostplayer();
  origin = host.origin;
  level.holesa = [];
  level.holesb = [];
  level.var_55f7223069c0f490 = [];
  level.var_55f7253069c0fb29 = [];
  level.var_55f7243069c0f8f6 = [];
  level.var_17878cbb425313ba = [];
  level.var_17878bbb42531187 = [];
  level.var_38af93633a2a2518 = [];
  level.var_38af96633a2a2bb1 = [];
  thread function_6a31e81bdc302952();
  contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1);
  org = trace::sphere_trace(origin + (0, 0, var_2462f5b6f3451c63), origin + (0, 0, var_d3e2e64845578711), var_24f9142e658ca00e, undefined, contents)["<dev string:xda0>"];
  checkheight = org[2] - var_acb0643f12185de6;
  count = 0;
  countglobal = 0;
  total = pow(2 * resolution / precision, 2) * 1;
  x = -1 * resolution;

  while(x <= resolution) {
    host iprintlnbold("<dev string:xfd8>" + int(countglobal / total * 100));
    y = -1 * resolution;

    while(y <= resolution) {
      countglobal++;
      nextorg = (x + origin[0], y + origin[1], origin[2]);
      nextorg2 = br_public::droptogroundmultitrace(nextorg);
      count++;

      if(count >= var_696a09b2f6596fea) {
        waitframe();
        count = 0;
      }

      if(nextorg2[2] < var_e19d3f45bafc368f) {
        if(level.holesa.size > var_8e9c19e285485a00) {
          break;
        }

        level.holesa[level.holesa.size] = nextorg + (0, 0, var_2462f5b6f3451c63);
        level.holesb[level.holesb.size] = nextorg2;
      } else {
        count++;

        if(count >= var_696a09b2f6596fea) {
          waitframe();
          count = 0;
        }

        var_3f85af203585e400 = trace::ray_trace(nextorg + (0, 0, var_2462f5b6f3451c63), nextorg + (0, 0, var_d3e2e64845578711), undefined, contents)["<dev string:xda0>"];

        if(var_3f85af203585e400[2] < var_e19d3f45bafc368f) {
          if(level.var_55f7223069c0f490.size > var_8e9c19e285485a00) {
            break;
          }

          level.var_55f7223069c0f490[level.var_55f7223069c0f490.size] = nextorg + (0, 0, var_2462f5b6f3451c63);
          level.var_55f7253069c0fb29[level.var_55f7253069c0fb29.size] = nextorg2;
          level.var_55f7243069c0f8f6[level.var_55f7243069c0f8f6.size] = var_3f85af203585e400;
        } else if(var_3f85af203585e400[2] < checkheight && level.var_17878cbb425313ba.size < var_63ac35a33b1ae8bf) {
          level.var_17878cbb425313ba[level.var_17878cbb425313ba.size] = nextorg + (0, 0, var_2462f5b6f3451c63);
          level.var_17878bbb42531187[level.var_17878bbb42531187.size] = var_3f85af203585e400;
        } else if((abs(x) == abs(resolution) || x + precision > resolution) && (abs(y) == abs(resolution) || y + precision > resolution)) {
          level.var_38af93633a2a2518[level.var_38af93633a2a2518.size] = nextorg + (0, 0, var_2462f5b6f3451c63);
          level.var_38af96633a2a2bb1[level.var_38af96633a2a2bb1.size] = nextorg2;
        }
      }

      y += precision;
    }

    if(level.holesa.size > var_8e9c19e285485a00 || level.var_55f7223069c0f490.size > var_8e9c19e285485a00) {
      break;
    }

    x += precision;
  }

  host iprintlnbold("<dev string:xfe2>" + level.holesa.size + "<dev string:xfea>" + level.var_55f7223069c0f490.size + "<dev string:xffa>" + level.var_17878cbb425313ba.size);
}

function function_6a31e81bdc302952() {
  level notify(#"hash_807e714e2c488227");
  level endon(#"hash_807e714e2c488227");

  while(true) {
    for(i = 0; i < level.holesa.size; i++) {
      orga = level.holesa[i];
      orgb = level.holesb[i];
      line(orga, orgb, (1, 0, 0), 1, 1, 1);
    }

    for(i = 0; i < level.var_55f7223069c0f490.size; i++) {
      orga = level.var_55f7223069c0f490[i];
      orgb = level.var_55f7253069c0fb29[i];
      orgc = level.var_55f7243069c0f8f6[i];
      line(orga, orgb, (1, 1, 0), 1, 1, 1);
      line(orgb, orgc, (1, 0, 0), 1, 1, 1);
    }

    for(i = 0; i < level.var_17878cbb425313ba.size; i++) {
      orga = level.var_17878cbb425313ba[i];
      orgb = level.var_17878bbb42531187[i];
      line(orga, orgb, (1, 0, 1), 1, 1, 1);
    }

    for(i = 0; i < level.var_38af93633a2a2518.size; i++) {
      orga = level.var_38af93633a2a2518[i];
      orgb = level.var_38af96633a2a2bb1[i];
      line(orga, orgb, (0, 1, 0), 1, 1, 1);
    }

    waitframe();
  }
}

function function_a8c37646d2124dae(player, contractref) {
  if(!isDefined(player)) {
    return;
  }

  playerorigin = player.origin;
  playerangles = player getplayerangles();
  playerforward = anglesToForward(playerangles);
  tracestart = (playerorigin[0], playerorigin[1], playerorigin[2] + player getplayerviewheight());
  traceend = tracestart + playerforward * 5000;
  tracecontents = trace::create_default_contents(0);
  trace = trace::ray_trace(tracestart, traceend, player, tracecontents);

  if(isDefined(trace["<dev string:xdab>"])) {
    br_contract_manager::function_e1384ed619bd6d5c(trace["<dev string:xdab>"], contractref);
    return;
  }

  closestplayer = undefined;
  closestdist = 0;

  foreach(otherplayer in level.players) {
    if(otherplayer == player) {
      continue;
    }

    dist = distance2dsquared(otherplayer.origin, trace["<dev string:xda0>"]);

    if(closestdist == 0 || dist < closestdist) {
      closestdist = dist;
      closestplayer = otherplayer;
    }
  }

  if(isDefined(closestplayer)) {
    br_contract_manager::function_e1384ed619bd6d5c(closestplayer, contractref);
    return;
  }
}

function function_2b58eeefe053f5f7(args) {
  skin = undefined;

  if(args.size > 0) {
    skin = args[0];
  } else {
    skin = br_infils_util::function_b331ca02076487e0();
  }

  body = operator::function_4e6b11f7340acc24(skin);
  head = operator::function_115f78fb5f506daa(skin);

  if(body == % "" || head == % "") {
    return;
  }

  host = gamelogic_mp::gethostplayer();
  start = host getEye();
  dir = anglesToForward(host getplayerangles());
  end = start + 8000 * dir;
  trace = trace::_bullet_trace(start, end, 1, host);

  if(trace["<dev string:xd97>"] >= 1) {
    return;
  }

  neworigin = trace["<dev string:xda0>"];
  newent = spawn("<dev string:x1004>", neworigin);
  newent function_ce21f4102d5d17f6(body, head, "<dev string:x1011>");
}

function showsplash(splash, splashlistoverride) {
  hud_util::showsplashtoall(splash, undefined, undefined, undefined, undefined, splashlistoverride);
}

function function_9b0ca3a8cdb23fe4() {
  level endon(#"game_ended");
  namespace_5168e34bf6216ecc::function_55220e3796325cea(level.players, "<dev string:x102a>");
  waitframe();
  namespace_5168e34bf6216ecc::function_55220e3796325cea(level.players, "<dev string:x103e>");
}

function function_d660450ac1c6adde() {
  start = self getEye();
  dir = anglesToForward(self getplayerangles());
  end = start + 8000 * dir;
  trace = trace::_bullet_trace(start, end, 1, self);
  player = undefined;

  if(isPlayer(trace["<dev string:xdab>"]) && player::isreallyalive(trace["<dev string:xdab>"])) {
    player = trace["<dev string:xdab>"];
  }

  return player;
}

function function_7f78009d80898e97() {
  host = gamelogic_mp::gethostplayer();

  if(isDefined(host.savedloadout)) {
    host br::playerloadoutrestore();
    return;
  }

  host br::function_d8d054ee4230fa94();
}

function function_996060e811b01e19(victim, var_d8bd5d87762bbf69) {
  level endon(#"game_ended");
  victim armor::function_6228482afe1de9bf("<dev string:x1051>", var_d8bd5d87762bbf69);
  waitframe();
  waitframe();
  waitframe();
  waitframe();
  waitframe();
  waitframe();
  waitframe();
  function_1f19b81a419a44fd(victim.name, undefined, 300);
}

function function_bfc2f4431f4918a2(var_87d8086a7852d046, var_68475c521329b955, var_205ea8f0746a3f22) {
  player = self;
  player notify("<dev string:x7c3>" + var_87d8086a7852d046);
  player endon("<dev string:x7c3>" + var_87d8086a7852d046);

  if(var_68475c521329b955 == 0) {
    return;
  }

  while(true) {
    player waittill(#"hash_9d8d4f12300d38a9", _anime, _duration);

    if(_anime != var_87d8086a7852d046) {
      continue;
    }

    var_2d63253c314a3505 = var_205ea8f0746a3f22 * getframeduration() / 1000;

    if(var_2d63253c314a3505) {
      wait var_2d63253c314a3505;
    }

    switch (var_68475c521329b955) {
      case 1:
        player armor::setarmorhealth(0, 1);
        var_7c8d215218d28246 = player dodamage(player.health / 2, player.origin, player, player);
        break;
      case 2:
        player armor::setarmorhealth(0, 1);
        var_7c8d215218d28246 = player dodamage(player.health, player.origin, player, player);
        break;
      case 3:
        player kill();
        break;
      case 4:
        player armor::setarmorhealth(0, 1);
        var_7c8d215218d28246 = player dodamage(player.health, player.origin, player, player);
        wait var_2d63253c314a3505;
        player kill();
        break;
      case 5:
        player armor::setarmorhealth(0, 1);
        var_7c8d215218d28246 = player dodamage(player.health / 2, player.origin, player, player);
        wait var_2d63253c314a3505;
        var_7c8d215218d28246 = player dodamage(player.health, player.origin, player, player);
        wait var_2d63253c314a3505;
        player kill();
        break;
    }

    iprintln("<dev string:x1063>" + var_87d8086a7852d046 + "<dev string:x1070>" + var_2d63253c314a3505 + "<dev string:x1078>");
  }
}

function function_a94841d21e0ca480(var_dc3f8f70652bada3) {
  if(!utility::issharedfuncdefined(#"biometricscan", #"scanner_used")) {
    return;
  }

  player = self;
  player notify(#"hash_fb35981a4d8a77d3");
  player endon(#"hash_fb35981a4d8a77d3");

  if(isDefined(level.var_904f7a4736d5940e[var_dc3f8f70652bada3])) {
    scanner = level.var_904f7a4736d5940e[var_dc3f8f70652bada3].var_d6e95238fc3968ab;
  } else {
    return;
  }

  iprintln("<dev string:x107a>" + var_dc3f8f70652bada3);
  wait 2;
  playerorigin = scanner.origin + 30 * anglesToForward(scanner.angles);
  playerangles = invertangles(scanner.angles);
  player setOrigin(playerorigin);
  player setplayerangles(playerangles);
  player.health = player.maxhealth;
  iprintln("<dev string:x109b>");
  wait 3;

  while(true) {
    if(!player::isreallyalive(player)) {
      player waittill(#"parachute_landed");
      player setOrigin(playerorigin);
      player setplayerangles(playerangles);
      wait 1;
    }

    if(!player hasweapon("<dev string:x10cf>")) {
      player giveweapon("<dev string:x10cf>");
    }

    wait 0.05;
    [[utility::getsharedfunc(#"biometricscan", #"scanner_used")]](scanner, "<dev string:x113b>", "<dev string:x114d>", player, 1);

    while(scanner getscriptablepartstate("<dev string:x113b>") != "<dev string:x114d>") {
      wait 0.1;
    }

    wait 1;

    if(player::isinlaststand(player)) {
      setdevdvar(@ "hash_a28e203d53e8292d", 1);
    }

    wait 1;

    if(player::isreallyalive(player)) {
      player.health = player.maxhealth;
    }
  }
}

function function_cb6b57acaed7a093() {
  if(utility::flag("<dev string:x1154>")) {
    utility::flag_clear("<dev string:x1154>");
    return;
  } else {
    utility::flag_set("<dev string:x1154>");
  }

  level endon(#"hash_33036ad1b926e5c8");

  while(true) {
    foreach(trigger in level.outofboundstriggers) {
      drawtrigger(trigger, (1, 0, 0), 0, 1, 1, (1, 0, 0));
    }

    waitframe();
  }
}

function draw_bounds() {
  if(utility::flag("<dev string:x115d>")) {
    utility::flag_clear("<dev string:x115d>");
    return;
  } else {
    utility::flag_set("<dev string:x115d>");
  }

  level endon(#"draw_bounds");
  zheight = parachute::getc130height();
  p1 = (level.br_level.br_mapbounds[0][0], level.br_level.br_mapbounds[0][1], zheight);
  p2 = (level.br_level.br_mapbounds[1][0], level.br_level.br_mapbounds[0][1], zheight);
  p3 = (level.br_level.br_mapbounds[1][0], level.br_level.br_mapbounds[1][1], zheight);
  p4 = (level.br_level.br_mapbounds[0][0], level.br_level.br_mapbounds[1][1], zheight);
  p5 = (level.br_level.br_mapboundsfull[0][0], level.br_level.br_mapboundsfull[0][1], zheight);
  p6 = (level.br_level.br_mapboundsfull[1][0], level.br_level.br_mapboundsfull[0][1], zheight);
  p7 = (level.br_level.br_mapboundsfull[1][0], level.br_level.br_mapboundsfull[1][1], zheight);
  p8 = (level.br_level.br_mapboundsfull[0][0], level.br_level.br_mapboundsfull[1][1], zheight);

  while(true) {
    line(p1, p2, (0, 1, 0));
    line(p2, p3, (0, 1, 0));
    line(p3, p4, (0, 1, 0));
    line(p4, p1, (0, 1, 0));
    line(p5, p6, (1, 1, 0));
    line(p6, p7, (1, 1, 0));
    line(p7, p8, (1, 1, 0));
    line(p8, p5, (1, 1, 0));
    waitframe();
  }
}

function function_f2d64b4f8362cdbb(args) {
  if(isDefined(args) && args.size == 3) {
    position = (float(args[0]), float(args[1]), float(args[2]));
  }

  if(!isDefined(position)) {
    position = level.player.origin;
  }

  result = br_circle::_ispointinbadarea(position);
  iprintlnbold("<dev string:x1169>" + position + "<dev string:x1173>" + (result ? "<dev string:xda9>" : "<dev string:x1177>") + "<dev string:x117d>");
}

function function_7fc0f81a33509018() {
  if(utility::flag("<dev string:x118c>")) {
    utility::flag_clear("<dev string:x118c>");
    return;
  } else {
    utility::flag_set("<dev string:x118c>");
  }

  level endon(#"hash_18d28ec2a789e629");

  while(true) {
    foreach(trigger in level.var_38e0cfd2f954b68f) {
      drawtrigger(trigger, (1, 0, 0), 0, 1, 1, (1, 0, 0));
    }

    waitframe();
  }
}

function function_a6ba308986cc9b36(args, firstplayer) {
  if(level.var_7b1e19bfcc13b90c) {
    level.var_7b1e19bfcc13b90c freescriptable();
  }

  if(!level.var_34aef15c6a79901d) {
    dir = anglesToForward(firstplayer.angles);
    tracepoint = firstplayer.origin + dir * 200;
    level.var_34aef15c6a79901d = br_public::droptogroundmultitrace(tracepoint);
    level.var_637255c49121fe73 = firstplayer.angles;
  }

  if(!level.var_c9764533bda9b073) {
    level.var_c9764533bda9b073 = spawn("<dev string:x1004>", level.var_34aef15c6a79901d);
    level.var_c9764533bda9b073.angles = level.var_637255c49121fe73;
    level.var_c9764533bda9b073 setModel("<dev string:x1196>");
  }

  level.var_7b1e19bfcc13b90c = spawnscriptable(%"saw_scriptable_bongo_cradle_gas_bomb", level.var_34aef15c6a79901d, level.var_637255c49121fe73);
  level.var_c9764533bda9b073 scriptmodelplayanim("<dev string:x11be>", "<dev string:x11de>");
  wait getdvarfloat(@ "scr_test_wait", 2.98);
  level.var_7b1e19bfcc13b90c setscriptablepartstate("<dev string:x11de>", "<dev string:x11e6>");
  level.var_c9764533bda9b073 waittillmatch(#"missile", #"end");
  level.var_7b1e19bfcc13b90c setscriptablepartstate("<dev string:x11de>", "<dev string:x11f0>");
  level.var_c9764533bda9b073 delete();
  wait getdvarfloat(@ "hash_fd2901a9407ee3da", 15);
  level.var_7b1e19bfcc13b90c setscriptablepartstate("<dev string:x11de>", "<dev string:x11f5>");
}

# /