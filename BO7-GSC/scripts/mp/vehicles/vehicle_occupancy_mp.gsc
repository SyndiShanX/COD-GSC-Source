/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\vehicles\vehicle_occupancy_mp.gsc
********************************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_2bf5529af94c9a0;
#using script_33e3590e7eb028f3;
#using scripts\mp\common\equipment\disguise.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using script_4ca4a30b15eb95bb;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_69ea0c12304c130;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\vehicles\vehicle_mp;

#namespace vehicle_occupancy_mp;

function vehicle_occupancy_mp_init(params) {
  utility::registersharedfunc(#"vehicle_occupancy", #"onentervehicle", &vehicle_occupancy_mp_onentervehicle);
  utility::registersharedfunc(#"vehicle_occupancy", #"onexitvehicle", &vehicle_occupancy_mp_onexitvehicle);
  utility::registersharedfunc(#"vehicle_occupancy", #"registerinstance", &vehicle_occupancy_mp_registerinstance);
  utility::registersharedfunc(#"vehicle_occupancy", #"deregisterinstance", &vehicle_occupancy_mp_deregisterinstance);
  utility::registersharedfunc(#"vehicle_occupancy", #"updateowner", &vehicle_occupancy_mp_updateowner);
  utility::registersharedfunc(#"vehicle_occupancy", #"registersentient", &vehicle_occupancy_mp_registersentient);
  utility::registersharedfunc(#"vehicle_occupancy", #"unregistersentient", &vehicle_occupancy_mp_unregistersentient);
  utility::registersharedfunc(#"vehicle_occupancy", #"issentient", &vehicle_occupancy_mp_issentient);
  utility::registersharedfunc(#"vehicle_occupancy", #"takeriotshield", &vehicle_occupancy_mp_takeriotshield);
  utility::registersharedfunc(#"vehicle_occupancy", #"giveriotshield", &vehicle_occupancy_mp_giveriotshield);
  utility::registersharedfunc(#"vehicle_occupancy", #"updateriotshield", &vehicle_occupancy_mp_updateriotshield);
  utility::registersharedfunc(#"vehicle_occupancy", #"hidecashbag", &vehicle_occupancy_mp_hidecashbag);
  utility::registersharedfunc(#"vehicle_occupancy", #"showcashbag", &vehicle_occupancy_mp_showcashbag);
  utility::registersharedfunc(#"vehicle_occupancy", #"changedseats", &vehicle_occupancy_mp_changedseats);
  val::group_register("vehicle", ["gesture", "killstreaks", "supers"]);
  val::group_register("vehicle_passenger", ["gesture", "supers"]);

  function_2485994264f66f77();
}

function vehicle_occupancy_mp_onentervehicle(vehicle, newseatid, player, data) {
  if(perks::function_ae69f867e887ac4a("specialty_ghost")) {
    player perk::giveperk("specialty_ghost");
  }

  if(perks::function_ae69f867e887ac4a("specialty_tracker_jammer")) {
    player perk::giveperk("specialty_tracker_jammer");
  }

  isbrgamemode = isbrgamemode();

  if(!isbrgamemode || vehicle_occupancy::function_d4f0603190ab379f(vehicle, newseatid)) {
    player val::group_set("vehicle", 0);
  } else if(isbrgamemode) {
    player val::group_set("vehicle_passenger", 0);
  }

  gametype = game_utility::getgametype();

  if(gametype == "plunder") {
    br_plunder::plunder_allowallrepositoryuseforplayer(player, 0, 1);
  }

  utility::callsharedfunc(#"gametype", #"hash_d0ae11f21e6c5ad7", vehicle, player);

  if(!isbrgamemode()) {
    vehicle_occupancy_mp_takeriotshield(player);
  }

  vehicle_occupancy_mp_updatemarkfilter(vehicle);

  if(isDefined(level.var_f2ee834629c13a05) && vehicle_mp::function_a37d52efb9e9115a(vehicle)) {
    player disguise::function_5f8ae5d89925e995(1);
  }
}

function vehicle_occupancy_mp_onexitvehicle(vehicle, oldseatid, player, data) {
  if(!data.playerdisconnect) {
    if(!data.playerdeath) {
      player perk::removeperk("specialty_ghost");
      player perk::removeperk("specialty_tracker_jammer");
      isbrgamemode = isbrgamemode();

      if(!isbrgamemode || vehicle_occupancy::function_d4f0603190ab379f(vehicle, oldseatid)) {
        player val::group_reset("vehicle");
      } else if(isbrgamemode) {
        player val::group_reset("vehicle_passenger");
      }

      gametype = game_utility::getgametype();

      if(gametype == "plunder") {
        br_plunder::plunder_allowallrepositoryuseforplayer(player, 1, 1);
      }
    }

    vehicle_occupancy_mp_giveriotshield(player, data.playerdeath, data.playerlaststand);

    if(isDefined(level.var_f2ee834629c13a05) && vehicle_mp::function_a37d52efb9e9115a(vehicle)) {
      player disguise::function_5f8ae5d89925e995(0);
    }

    player notify(#"vehicle_exit");
    utility::callsharedfunc(#"gametype", #"hash_d4bfc76fc769af", vehicle, player);
    level thread function_836182fc935ac5a0(player, vehicle);
  }

  vehicle_occupancy_mp_updatemarkfilter(vehicle);
}

function function_836182fc935ac5a0(player, vehicle) {
  if(!isDefined(player)) {
    return;
  }

  player.lastvehicle = vehicle;
  wait 1;

  if(isDefined(player) && player.lastvehicle == vehicle) {
    player.lastvehicle = undefined;
  }
}

function vehicle_occupancy_mp_changedseats(player, vehicle, oldseatid, seatid) {
  gametype = isbrgamemode();

  if(gametype && isDefined(oldseatid) && isDefined(seatid)) {
    if(vehicle_occupancy::function_d4f0603190ab379f(vehicle, oldseatid)) {
      player val::group_reset("vehicle");
      player val::group_set("vehicle_passenger", 0);
      return;
    }

    if(vehicle_occupancy::function_d4f0603190ab379f(vehicle, seatid)) {
      player val::group_reset("vehicle_passenger");
      player val::group_set("vehicle", 0);
    }
  }
}

function vehicle_occupancy_mp_updatemarkfilter(vehicle) {
  if(!isDefined(vehicle.occupants)) {
    return;
  }

  if(!isDefined(vehicle.marksenabled)) {
    vehicle.marksenabled = 1;
  }

  var_7452a356399d032c = vehicle.marksenabled;
  occupants = vehicle_occupancy::get_all_occupants(vehicle);
  vehicle.marksenabled = occupants.size > 0;

  if(var_7452a356399d032c && !vehicle.marksenabled) {
    vehicle disableplayermarks(#"killstreak");
  } else if(!var_7452a356399d032c && vehicle.marksenabled) {
    vehicle enableplayermarks(#"killstreak");
  }

  if(vehicle.marksenabled) {
    if(level.teambased) {
      protectedteams = [];

      foreach(occupant in occupants) {
        if(isDefined(occupant.team) && !arraycontains(protectedteams, occupant.team)) {
          protectedteams[protectedteams.size] = occupant.team;
        }
      }

      vehicle filteroutplayermarks(protectedteams);
      return;
    }

    vehicle filteroutplayermarks(occupants);
  }
}

function vehicle_occupancy_mp_registerinstance(vehicle) {
  function_ea72bf26abba56df(vehicle);
}

function vehicle_occupancy_mp_deregisterinstance(vehicle) {
  function_ce78b5f70b527b5c(vehicle);
}

function vehicle_occupancy_mp_hidecashbag(vehicle, newseatid, player, data) {
  if(isDefined(newseatid)) {
    leveldataforseat = vehicle_occupancy::function_568cd324ac705619(vehicle vehicle::get_ref(), newseatid);

    if(leveldataforseat.showcashbag) {
      return;
    }
  }

  player::function_988f8c8a0acafabf(player);
}

function vehicle_occupancy_mp_showcashbag(vehicle, oldseatid, player, data) {
  if(isDefined(oldseatid)) {
    leveldataforseat = vehicle_occupancy::function_568cd324ac705619(vehicle vehicle::get_ref(), oldseatid);

    if(leveldataforseat.showcashbag) {
      return;
    }
  }

  player::function_82e25e4a8962e68a(player);
}

function vehicle_occupancy_mp_updateowner(vehicle) {
  vehicle_occupancy_mp_updatemarkfilter(vehicle);

  if(isDefined(vehicle.owner)) {
    vehicle.lastowner = vehicle.owner;
  }
}

function vehicle_occupancy_mp_takeriotshield(player, vehicle, newseatid) {
  riotshieldweapon = undefined;
  riotshieldiscurrentprimary = undefined;
  var_cd7bb6f332ee144e = undefined;
  primaryweapons = player getweaponslistprimaries();

  foreach(weapon in primaryweapons) {
    if(isnullweapon(weapon)) {
      continue;
    }

    if(weapon_utility::isriotshield(weapon)) {
      assert(!isDefined(riotshieldweapon), "<dev string:x24>");
      riotshieldweapon = weapon;

      if(issameweapon(riotshieldweapon, player getcurrentprimaryweapon())) {
        riotshieldiscurrentprimary = 1;
      }

      continue;
    }

    if(!isDefined(var_cd7bb6f332ee144e) && !weapon::ismeleeoverrideweapon(weapon) && !weapon::isunderwaterweapon(weapon) && !weapon::isclimbweapon(weapon)) {
      noaltweapon = weapon getnoaltweapon();

      if(noaltweapon.inventorytype != "primary") {
        continue;
      }

      var_cd7bb6f332ee144e = weapon;
    }
  }

  if(!isDefined(riotshieldweapon) && isbrgamemode() && common_inventory::function_5c64d2b24a8c3e18() && player common_inventory::function_d33e11a8dda3cb20()) {
    var_4ca7d90975eacf7f = player common_inventory::function_7bf60ff8870e96b4();

    if(isDefined(var_4ca7d90975eacf7f) && weapon_utility::isriotshield(var_4ca7d90975eacf7f)) {
      riotshieldweapon = var_4ca7d90975eacf7f;
    }
  }

  weaponindex = 0;

  if(isDefined(riotshieldweapon)) {
    if(isbrgamemode() && common_inventory::function_5c64d2b24a8c3e18()) {
      for(i = 0; i < 3; i++) {
        weapontocheck = br_pickups::function_5ef22d170cdde55e(player, i);

        if(weapontocheck == riotshieldweapon) {
          weaponindex = i;

          if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
            weaponmetadata = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(player, i);
            player.var_35b1b399022505ec = weaponmetadata;
          }

          break;
        }
      }
    }

    if(isbrgamemode()) {
      if(weaponindex == 2) {
        player common_inventory::function_56f7e890f83685bd();
      } else {
        player br_pickups::function_7cb2e2086cfb9b78(riotshieldweapon);
      }
    } else {
      player inventory_utility::_takeweapon(riotshieldweapon);
    }

    player.riotshieldtaken = riotshieldweapon;
    player.riotshieldiscurrentprimary = riotshieldiscurrentprimary;

    if(riotshieldiscurrentprimary) {
      vehicle_occupancy_mp_updateriotshield(player, vehicle, newseatid);
    }

    assert(isDefined(var_cd7bb6f332ee144e), "<dev string:x76>");
    player class::riotshieldonweaponchange(var_cd7bb6f332ee144e);
    player notify(#"hash_bf31e449aff1066f");
    player endon(#"hash_bf31e449aff1066f");
    player childthread inventory_utility::forcevalidweapon(var_cd7bb6f332ee144e);
  }
}

function vehicle_occupancy_mp_giveriotshield(player, fromdeath, fromlaststand) {
  if(isDefined(player.riotshieldtaken)) {
    isbrgamemode = isbrgamemode();

    if(!fromdeath && (isbrgamemode || !fromlaststand)) {
      if(isbrgamemode) {
        player item_weapon::function_96add18b226ff731(player.riotshieldtaken, 1, undefined);
      } else {
        player inventory_utility::_giveweapon(player.riotshieldtaken);
      }

      player class::trackriotshield_tryreset();

      if(player.riotshieldiscurrentprimary) {
        player notify(#"hash_bf31e449aff1066f");
        player endon(#"hash_bf31e449aff1066f");

        if(!fromlaststand) {
          player childthread inventory_utility::_switchtoweaponimmediate(player.riotshieldtaken);
        }
      }
    }

    player.riotshieldtaken = undefined;
    player.riotshieldiscurrentprimary = undefined;
    player notify(#"hash_bf31e449aff1066f");
  }
}

function vehicle_occupancy_mp_updateriotshield(player, vehicle, newseatid) {
  if(isDefined(player.riotshieldtaken) && player.riotshieldiscurrentprimary) {
    if(!isDefined(newseatid)) {
      return;
    }

    if(vehicle_occupancy::function_d4f0603190ab379f(vehicle, newseatid)) {
      return;
    }

    if(vehicle_occupancy::function_b2d43c8350835934(vehicle, newseatid)) {
      return;
    }

    leveldataforseat = vehicle_occupancy::function_568cd324ac705619(vehicle vehicle::get_ref(), newseatid);

    if(isDefined(leveldataforseat.turretobjweapon)) {
      return;
    }

    player.riotshieldiscurrentprimary = undefined;
  }
}

function vehicle_occupancy_mp_registersentient(vehicle) {
  leveldataforvehicle = vehicle_occupancy::get_data(vehicle vehicle::get_ref());

  if(!isDefined(leveldataforvehicle.threatbiasgroup)) {
    return;
  }

  if(level.teambased) {
    team = vehicle.team;

    if(vehicle.team == "neutral") {
      team = undefined;
    }

    if(!isDefined(team) && isDefined(vehicle.owner)) {
      team = vehicle.owner.team;
    }

    if(isDefined(team)) {
      if(vehicle.sentientteam != team) {
        vehicle_occupancy_mp_unregistersentient(vehicle);
        vehicle sentientpoolmanager::registersentient(leveldataforvehicle.threatbiasgroup, team);
        vehicle.sentientteam = team;
      }

      return;
    }

    if(isDefined(vehicle.sentientteam)) {
      vehicle_occupancy_mp_unregistersentient(vehicle);
    }
  }
}

function vehicle_occupancy_mp_unregistersentient(vehicle) {
  vehicle notify(#"remove_sentient");
  vehicle.sentientteam = undefined;
}

function vehicle_occupancy_mp_issentient(vehicle) {
  return isDefined(vehicle.sentientteam);
}

function function_2485994264f66f77() {
  if(getdvarint(@ "nodebug", 0) >= 1) {
    return;
  }

  leveldata = vehicle_occupancy::get_level_data();
  leveldata.debuginstances = [];
  thread function_bf6fac01d16cb50c();
}

function function_ea72bf26abba56df(vehicle) {
  leveldata = vehicle_occupancy::get_level_data();
  leveldata.debuginstances = function_5713d46873b29625(leveldata.debuginstances);
  leveldata.debuginstances[leveldata.debuginstances.size] = vehicle;
}

function function_ce78b5f70b527b5c(vehicle) {
  leveldata = vehicle_occupancy::get_level_data();
  leveldata.debuginstances = arrayremove(leveldata.debuginstances, vehicle);
}

function function_bf6fac01d16cb50c() {
  while(true) {
    if(getdvarint(@ "hash_dd33e6bf6e533554", 0) != 0 || getdvarint(@ "hash_5a20dfa97c106e84", 0) != 0) {
      function_2f9d31704c31d8b5();
    }

    if(getdvarint(@ "hash_58b1b5f716ceb29b", 0) != 0) {
      function_3f5617fdc9605f83();
    }

    wait level.framedurationseconds;
  }
}

function function_3f5617fdc9605f83() {
  leveldata = vehicle_occupancy::get_level_data();

  foreach(vehicle in leveldata.debuginstances) {
    if(!isDefined(vehicle)) {
      continue;
    }

    vehicle thread utility::draw_ent_axis((0, 0, 1), 1, 10);
    leveldataforvehicle = vehicle_damage::get_data(vehicle vehicle::get_ref());

    if(!(isDefined(leveldataforvehicle) && isDefined(leveldataforvehicle.explosionextents))) {
      continue;
    }

    front = leveldataforvehicle.explosionextents.front;
    back = leveldataforvehicle.explosionextents.back;
    left = leveldataforvehicle.explosionextents.left;
    right = leveldataforvehicle.explosionextents.right;
    top = leveldataforvehicle.explosionextents.top;
    bottom = leveldataforvehicle.explosionextents.bottom;
    tfl = vehicle.origin;
    tfl += anglestoup(vehicle.angles) * top;
    tfl += anglesToForward(vehicle.angles) * front;
    tfl += anglestoright(vehicle.angles) * -1 * left;
    tfr = vehicle.origin;
    tfr += anglestoup(vehicle.angles) * top;
    tfr += anglesToForward(vehicle.angles) * front;
    tfr += anglestoright(vehicle.angles) * right;
    tbl = vehicle.origin;
    tbl += anglestoup(vehicle.angles) * top;
    tbl += anglesToForward(vehicle.angles) * -1 * back;
    tbl += anglestoright(vehicle.angles) * -1 * left;
    tbr = vehicle.origin;
    tbr += anglestoup(vehicle.angles) * top;
    tbr += anglesToForward(vehicle.angles) * -1 * back;
    tbr += anglestoright(vehicle.angles) * right;
    bfl = vehicle.origin;
    bfl += anglestoup(vehicle.angles) * -1 * bottom;
    bfl += anglesToForward(vehicle.angles) * front;
    bfl += anglestoright(vehicle.angles) * -1 * left;
    bfr = vehicle.origin;
    bfr += anglestoup(vehicle.angles) * -1 * bottom;
    bfr += anglesToForward(vehicle.angles) * front;
    bfr += anglestoright(vehicle.angles) * right;
    bbl = vehicle.origin;
    bbl += anglestoup(vehicle.angles) * -1 * bottom;
    bbl += anglesToForward(vehicle.angles) * -1 * back;
    bbl += anglestoright(vehicle.angles) * -1 * left;
    bbr = vehicle.origin;
    bbr += anglestoup(vehicle.angles) * -1 * bottom;
    bbr += anglesToForward(vehicle.angles) * -1 * back;
    bbr += anglestoright(vehicle.angles) * right;
    thread debug_utility::drawline(tfl, tfr, level.framedurationseconds, (1, 1, 1));
    thread debug_utility::drawline(tfl, tbl, level.framedurationseconds, (1, 1, 1));
    thread debug_utility::drawline(tfr, tbr, level.framedurationseconds, (1, 1, 1));
    thread debug_utility::drawline(tbr, tbl, level.framedurationseconds, (1, 1, 1));
    thread debug_utility::drawline(bfl, bfr, level.framedurationseconds, (1, 1, 1));
    thread debug_utility::drawline(bfl, bbl, level.framedurationseconds, (1, 1, 1));
    thread debug_utility::drawline(bfr, bbr, level.framedurationseconds, (1, 1, 1));
    thread debug_utility::drawline(bbr, bbl, level.framedurationseconds, (1, 1, 1));
    thread debug_utility::drawline(tfl, bfl, level.framedurationseconds, (1, 1, 1));
    thread debug_utility::drawline(tfr, bfr, level.framedurationseconds, (1, 1, 1));
    thread debug_utility::drawline(tbl, bbl, level.framedurationseconds, (1, 1, 1));
    thread debug_utility::drawline(tbr, bbr, level.framedurationseconds, (1, 1, 1));
  }
}

function function_2f9d31704c31d8b5() {
  leveldata = vehicle_occupancy::get_level_data();

  foreach(vehicle in leveldata.debuginstances) {
    if(isDefined(vehicle)) {
      leveldataforvehicle = undefined;
      vehicle thread utility::draw_ent_axis((0, 0, 1), 1, 10);

      if(getdvarint(@ "hash_5a20dfa97c106e84", 0) != 0) {
        front = getdvarfloat(@ "hash_ae48fc0251f15678", 0);
        back = getdvarfloat(@ "hash_27b66fa4ccb92042", 0);
        left = getdvarfloat(@ "hash_1b55e0d66a16ab70", 0);
        right = getdvarfloat(@ "hash_f9f204d56cd2b845", 0);
        top = getdvarfloat(@ "hash_1e89088dab07f7fc", 0);
        bottom = getdvarfloat(@ "hash_2346182109bbc14a", 0);
      } else {
        leveldataforvehicle = vehicle_occupancy::get_data(vehicle vehicle::get_ref());

        if(!(isDefined(leveldataforvehicle) && isDefined(leveldataforvehicle.exitextents))) {
          return;
        }

        front = leveldataforvehicle.exitextents["<dev string:xd3>"];
        back = leveldataforvehicle.exitextents["<dev string:xd9>"];
        left = leveldataforvehicle.exitextents["<dev string:xde>"];
        right = leveldataforvehicle.exitextents["<dev string:xe3>"];
        top = leveldataforvehicle.exitextents["<dev string:xe9>"];
        bottom = leveldataforvehicle.exitextents["<dev string:xed>"];
      }

      tfl = vehicle.origin;
      tfl += anglestoup(vehicle.angles) * top;
      tfl += anglesToForward(vehicle.angles) * front;
      tfl += anglestoright(vehicle.angles) * -1 * left;
      tfr = vehicle.origin;
      tfr += anglestoup(vehicle.angles) * top;
      tfr += anglesToForward(vehicle.angles) * front;
      tfr += anglestoright(vehicle.angles) * right;
      tbl = vehicle.origin;
      tbl += anglestoup(vehicle.angles) * top;
      tbl += anglesToForward(vehicle.angles) * -1 * back;
      tbl += anglestoright(vehicle.angles) * -1 * left;
      tbr = vehicle.origin;
      tbr += anglestoup(vehicle.angles) * top;
      tbr += anglesToForward(vehicle.angles) * -1 * back;
      tbr += anglestoright(vehicle.angles) * right;
      bfl = vehicle.origin;
      bfl += anglestoup(vehicle.angles) * -1 * bottom;
      bfl += anglesToForward(vehicle.angles) * front;
      bfl += anglestoright(vehicle.angles) * -1 * left;
      bfr = vehicle.origin;
      bfr += anglestoup(vehicle.angles) * -1 * bottom;
      bfr += anglesToForward(vehicle.angles) * front;
      bfr += anglestoright(vehicle.angles) * right;
      bbl = vehicle.origin;
      bbl += anglestoup(vehicle.angles) * -1 * bottom;
      bbl += anglesToForward(vehicle.angles) * -1 * back;
      bbl += anglestoright(vehicle.angles) * -1 * left;
      bbr = vehicle.origin;
      bbr += anglestoup(vehicle.angles) * -1 * bottom;
      bbr += anglesToForward(vehicle.angles) * -1 * back;
      bbr += anglestoright(vehicle.angles) * right;
      thread debug_utility::drawline(tfl, tfr, level.framedurationseconds, (1, 1, 1));
      thread debug_utility::drawline(tfl, tbl, level.framedurationseconds, (1, 1, 1));
      thread debug_utility::drawline(tfr, tbr, level.framedurationseconds, (1, 1, 1));
      thread debug_utility::drawline(tbr, tbl, level.framedurationseconds, (1, 1, 1));
      thread debug_utility::drawline(bfl, bfr, level.framedurationseconds, (1, 1, 1));
      thread debug_utility::drawline(bfl, bbl, level.framedurationseconds, (1, 1, 1));
      thread debug_utility::drawline(bfr, bbr, level.framedurationseconds, (1, 1, 1));
      thread debug_utility::drawline(bbr, bbl, level.framedurationseconds, (1, 1, 1));
      thread debug_utility::drawline(tfl, bfl, level.framedurationseconds, (1, 1, 1));
      thread debug_utility::drawline(tfr, bfr, level.framedurationseconds, (1, 1, 1));
      thread debug_utility::drawline(tbl, bbl, level.framedurationseconds, (1, 1, 1));
      thread debug_utility::drawline(tbr, bbr, level.framedurationseconds, (1, 1, 1));

      if(isDefined(leveldataforvehicle)) {
        foreach(exit in leveldataforvehicle.exitoffsets) {
          thread debug_utility::drawline(vehicle.origin, vehicle.origin + rotatevector(exit, vehicle.angles), level.framedurationseconds, (0, 1, 1));
        }
      }
    }
  }
}

# /