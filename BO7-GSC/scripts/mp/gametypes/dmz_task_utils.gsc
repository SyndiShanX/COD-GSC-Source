/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\dmz_task_utils.gsc
***************************************************/

#using script_b7a9ce0a2282b79;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\activity_manager;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_gametype_dmz;
#using scripts\mp\gametypes\br_plunder;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\teams;

#namespace dmz_task_utils;

function task_create(activity) {
  task = spawnStruct();
  task.teams = [];
  task.mission = activity;
  task.activity = activity;
  task.funcs = [];
  task.index = 0;
  return task;
}

function function_13fe84cb824c72a8(circleid, locations, size) {
  if(!isDefined(self.questcircles)) {
    self.questcircles = [];
  }

  foreach(location in locations) {
    index = self.questcircles.size;
    self.questcircles[index] = spawnStruct();
    self.questcircles[index] game_utility::questcircle_create(circleid, location, size);
  }
}

function function_ca73a4f7b8d7aacb(circleid, location, size) {
  if(!isDefined(self.questcircles)) {
    self.questcircles = [];
  }

  index = self.questcircles.size;
  self.questcircles[index] = spawnStruct();
  self.questcircles[index] game_utility::questcircle_create(circleid, location, size);
}

function function_6277bd2a0d5a28b9(player) {
  if(isDefined(self.questcircles)) {
    foreach(circle in self.questcircles) {
      if(isDefined(circle)) {
        circle game_utility::questcircle_showtoplayer(player);
      }
    }
  }
}

function function_1f01bb1108ba0241(player) {
  if(isDefined(self.questcircles)) {
    foreach(circle in self.questcircles) {
      if(isDefined(circle)) {
        circle game_utility::questcircle_hidefromplayer(player);
      }
    }
  }
}

function function_18b83232055b1325(team) {
  if(isDefined(self.questcircles)) {
    foreach(circle in self.questcircles) {
      if(isDefined(circle)) {
        circle function_5b1f02a1690aa24c(team);
      }
    }
  }
}

function function_a532b7f17f4920e8(team, circleindex) {
  if(!isDefined(self.questcircles)) {
    return;
  }

  if(!isDefined(self.questcircles[circleindex])) {
    return;
  }

  self.questcircles[circleindex] function_5b1f02a1690aa24c(team);
}

function function_e23cad864e9e2023() {
  if(isDefined(self.questcircles)) {
    foreach(circle in self.questcircles) {
      if(isDefined(circle)) {
        circle game_utility::questcircle_delete();
      }
    }
  }
}

function function_d0fab7ddae4ada22(index) {
  if(isDefined(self.questcircles)) {
    self.questcircles[index] game_utility::questcircle_delete();
    self.questcircles[index] = undefined;
  }
}

function function_c7ccd46fc59f189d(origin, radius) {
  return origin + utility::function_d8f5310928e6277f() * radius;
}

function function_b32612babb51a367(neworigin = self.questcircles[circleindex].mapcircle.origin, newradius = self.questcircles[circleindex].mapcircle.origin[2], circleindex = 0) {
  self.questcircles[circleindex].mapcircle.origin = (neworigin[0], neworigin[1], newradius);
}

function function_3afd1eb10711323(points, height) {
  minx = points[0][0];
  maxx = points[0][0];
  miny = points[0][1];
  maxy = points[0][1];

  foreach(point in points) {
    if(minx > point[0]) {
      minx = point[0];
    }

    if(maxx < point[0]) {
      maxx = point[0];
    }

    if(miny > point[1]) {
      miny = point[1];
    }

    if(maxy < point[1]) {
      maxy = point[1];
    }
  }

  center = ((maxx + minx) / 2, (maxy + miny) / 2, height);
  radiussq = 0;

  foreach(point in points) {
    distsq = distance2dsquared(center, point);

    if(radiussq <= distsq) {
      radiussq = distsq;
    }
  }

  return [center, sqrt(radiussq)];
}

function function_96037ebc29937337(team) {
  level endon(#"game_ended");
  self endon(#"task_ended");
  wait 3;

  while(true) {
    if(!isDefined(self.questcircles) || self.questcircles.size == 0 || !isDefined(self.icon)) {
      return;
    }

    players = teams::getteamdata(team, "players");

    foreach(player in players) {
      showicon = 1;

      foreach(circle in self.questcircles) {
        if(!isDefined(circle.mapcircle)) {
          continue;
        }

        dist = distance2dsquared(player.origin, circle.mapcircle.origin);

        if(dist <= circle.mapcircle.origin[2] * circle.mapcircle.origin[2]) {
          showicon = 0;
          break;
        }
      }

      if(showicon) {
        function_dc6a173a36eef985(player);
        continue;
      }

      function_d8d9112f1e68fa2b(player);
    }

    wait 1;
  }
}

function function_6435c5abd423fd62(team, circleindex) {
  level endon(#"game_ended");
  self endon(#"task_ended");
  wait 3;

  while(true) {
    if(!isDefined(self.questcircles) || self.questcircles.size == 0 || !isDefined(self.icon)) {
      return;
    }

    players = teams::getteamdata(team, "players");

    foreach(player in players) {
      showicon = 1;
      circle = self.questcircles[circleindex];

      if(isDefined(circle.mapcircle)) {
        dist = distance2dsquared(player.origin, circle.mapcircle.origin);

        if(dist <= circle.mapcircle.origin[2] * circle.mapcircle.origin[2]) {
          showicon = 0;
          break;
        }
      }

      if(showicon) {
        function_dc6a173a36eef985(player);
        continue;
      }

      function_d8d9112f1e68fa2b(player);
    }

    wait 1;
  }
}

function function_b08f19f413c2d79c(icon, teamname, location, zoffset, waittime, objectivestate) {
  level endon(#"game_ended");
  self endon(#"removeicon");

  if(isDefined(waittime)) {
    wait waittime;
  } else {
    waitframe();
  }

  function_733f28314a73e615(icon, teamname, location, zoffset, objectivestate);
}

function function_a541134e628a5f5b(icon, teamname, entity, zoffset, objectivestate) {
  function_733f28314a73e615(icon, teamname, entity.origin, zoffset, objectivestate);
  objidpoolmanager::update_objective_onentity(self.objidnum, entity);

  if(isDefined(zoffset)) {
    objidpoolmanager::update_objective_setzoffset(self.objidnum, zoffset);
  }
}

function function_733f28314a73e615(icon, teamname, location, zoffset = 0, objectivestate) {
  self.curorigin = location;
  self.offset3d = (0, 0, zoffset);
  gameobjects::requestid(1, 1, undefined, 1);
  objidpoolmanager::update_objective_icon(self.objidnum, icon);

  if(isDefined(teamname)) {
    objidpoolmanager::objective_teammask_single(self.objidnum, teamname);
  } else {
    objective_removeallfrommask(self.objidnum);
  }

  objidpoolmanager::update_objective_state(self.objidnum, objectivestate ?? "invisible");
  objidpoolmanager::update_objective_setbackground(self.objidnum, 4);
}

function function_450c0c1a45b229d9(newentity) {
  self.trackingentity = newentity;
  objidpoolmanager::update_objective_onentity(self.objidnum, newentity);
}

function function_e8e696b0cfb1838e(teamname) {
  if(isDefined(teamname) && isDefined(self.objidnum)) {
    objidpoolmanager::objective_teammask_single(self.objidnum, teamname);
  }
}

function function_205740d04dd0c548(teamname) {
  if(isDefined(teamname) && isDefined(self.objidnum)) {
    objective_removeteamfrommask(self.objidnum, teamname);
    objective_showtoplayersinmask(self.objidnum);
  }
}

function function_fc392c6e7813fcf1() {
  self notify(#"removeicon");

  if(isDefined(self) && isDefined(self.objidnum)) {
    gameobjects::releaseid();
  }
}

function function_b4e5a36fc431be04(entity, zoffset = 50) {
  function_b3476f99a8e21fa2(entity.origin);

  if(isDefined(self.icon)) {
    objective_onentity(self.icon, entity);
    objective_setzoffset(self.icon, zoffset);
  }
}

function function_b3476f99a8e21fa2(origin, type = self.activity.type) {
  self.icon = objidpoolmanager::requestobjectiveid(99);

  if(!isDefined(self.icon) || self.icon == -1) {
    self.icon = undefined;
    return;
  }

  self.iconorigin = origin;
  objective_delete(self.icon);
  objective_icon(self.icon, function_a36dcd571b03ef81(type));
  objective_setbackground(self.icon, 4);
  objective_position(self.icon, origin);
  objective_setplayintro(self.icon, 1);
  objective_setdescription(self.icon, &"mp_dmz_missions/contract_icon_label");
  objective_state(self.icon, "current");
  objidpoolmanager::objective_showdistance(self.icon, 0);
  objective_sethideelevation(self.icon, 1);
  function_59c2c5d8363fbea0(self.icon, 1);
  function_3759e26b1b750f5(self.icon, function_d75a31263aa9c206());
  objective_addalltomask(self.icon);
  objective_hidefromplayersinmask(self.icon);
}

function private function_a36dcd571b03ef81(type) {
  icon = undefined;

  switch (type) {
    case #"hash_9e02cd4a0f3ca981":
      icon = "ui_map_icon_obj_assassin";
      break;
    case #"hash_9617cc9a55eccdd4":
      icon = "ui_map_icon_obj_scavenger";
      break;
    case #"hash_7e9cf92ed0a526f1":
      icon = "ui_map_icon_obj_sh_bomb_defuse";
      break;
    case #"hash_5f39d019572500bb":
      icon = "ui_map_icon_obj_recover";
      break;
    case #"hash_ec086b911c1011ec":
      icon = "ui_map_icon_obj_rescue";
      break;
    case #"hash_58f6d6cc1dc3e295":
      icon = "ui_map_icon_obj_bomb_collect";
      break;
    case #"hash_37bb23543c319104":
      icon = "ui_map_icon_obj_hunt";
      break;
    case #"hash_9db32d30f2603c35":
      icon = "ui_map_icon_obj_cargo_delivery";
      break;
    case #"hash_1e754eb11fa62651":
      icon = "ui_map_icon_obj_cargo_ship";
      break;
    case #"hash_2e6b7be09d7fd568":
      icon = "ui_map_icon_obj_geiger_search";
      break;
    case #"hash_bf5597954aaed3d7":
      icon = "ui_map_icon_obj_intel_dmz";
      break;
    case #"hash_82ea0e6e4f123b62":
      icon = "ui_map_icon_obj_trap";
      break;
    case #"hash_4f62da1c4ed6f790":
      icon = "ui_map_icon_obj_most_wanted";
      break;
    case #"hash_be386dc37be6968e":
      icon = "ui_map_icon_obj_dmz_supply";
      break;
    case #"hash_218ddcea32fa5fbc":
      icon = "ui_map_icon_obj_hacker";
      break;
    case #"hash_4aae0f3e58abb932":
      icon = "ui_map_icon_elite_geiger_search";
      break;
    default:
      icon = "ui_map_icon_obj_scavenger";
      break;
  }

  return icon;
}

function function_dc6a173a36eef985(player) {
  if(isDefined(self.icon)) {
    objidpoolmanager::objective_playermask_addshowplayer(self.icon, player);
  }
}

function function_678cd11cba7c85a9(team) {
  if(!isDefined(self.icon)) {
    return;
  }

  foreach(player in teams::getteamdata(team, "players")) {
    function_dc6a173a36eef985(player);
  }
}

function function_d8d9112f1e68fa2b(player) {
  if(isDefined(self.icon)) {
    objidpoolmanager::objective_playermask_hidefrom(self.icon, player);
  }
}

function function_1f1750516b1142e3(team) {
  foreach(player in teams::getteamdata(team, "players")) {
    function_d8d9112f1e68fa2b(player);
  }
}

function function_3ff46488beb193c7() {
  if(isDefined(self.icon)) {
    objidpoolmanager::returnobjectiveid(self.icon);
    self.icon = -1;
  }
}

function function_c74c010e593f5ea5(location) {
  if(isDefined(self.icon)) {
    self.iconorigin = location;
    objective_position(self.icon, location);
  }
}

function function_512f23b3619333d1(entity, zoffset = 50) {
  if(isDefined(self.icon)) {
    objective_onentity(self.icon, entity);

    if(isDefined(zoffset)) {
      objective_setzoffset(self.icon, zoffset);
    }
  }
}

function function_ce0c366b96d23996(weaponnameoverride, omnvaroverride) {
  self endon(#"death");
  weaponname = "intel_pickup_phone";

  if(isDefined(weaponnameoverride)) {
    weaponname = weaponnameoverride;
  }

  if(self.insertingarmorplate) {
    self notify(#"try_armor_cancel");

    while(isDefined(self.currentweapon) && self.currentweapon.basename == "iw9_armor_plate_deploy_mp") {
      waitframe();
    }

    waitframe();
  }

  self notify(#"cancel_all_killstreak_deployments");

  while(killstreak_utility::iskillstreakdeployweapon(self getcurrentweapon())) {
    waitframe();
  }

  omnvar = function_acb680faac11b569(weaponname);

  if(isDefined(omnvaroverride)) {
    omnvar = omnvaroverride;
  }

  val::set("show_intel", "weapon_switch", 0);
  val::set("show_intel", "mantle", 0);
  val::set("show_intel", "prone", 0);
  val::set("show_intel", "melee", 0);
  val::set("show_intel", "offhand_weapons", 0);
  val::set("show_intel", "weapon_pickup", 0);
  val::set("show_intel", "usability", 0);
  val::set("show_intel", "vehicle_use", 0);
  currentweapon = self getcurrentweapon();
  animatedweapon = makeweapon(weaponname);
  inventory_utility::_giveweapon(animatedweapon);
  self switchtoweapon(animatedweapon);
  self setclientomnvar("ui_tablet_usb", omnvar);
  thread function_e18bcc78e79584af();
  wait function_567a671715455a8a(weaponname);
  self takeweapon(animatedweapon);

  if(self.inlaststand) {
    if(isDefined(level.var_449c32a0f392eed7)) {
      currentweapon = self[[level.var_449c32a0f392eed7]]();
    } else {
      currentweapon = level.defaultfist;
    }
  }

  self switchtoweapon(currentweapon);
  val::reset_all("show_intel");
  self setclientomnvar("ui_tablet_usb", 0);
  self notify(#"hash_3d52ef2ae4c818b4");
}

function private function_acb680faac11b569(weap_name) {
  switch (weap_name) {
    case #"hash_6971a5b6d5b4c43f":
    case #"hash_83bf32566065a90b":
      return 1;
    case #"hash_1f46dae464ca1c4f":
      return 2;
    case #"hash_c77f7e706b6640ab":
      return 3;
    case #"hash_52ebc6fd88a136a5":
      return 8;
    default:
      return 0;
  }
}

function private function_567a671715455a8a(weap_name) {
  switch (weap_name) {
    case #"hash_6971a5b6d5b4c43f":
    case #"hash_83bf32566065a90b":
      return 4;
    case #"hash_1f46dae464ca1c4f":
      return 3;
    case #"hash_c77f7e706b6640ab":
      return 4.5;
    case #"hash_52ebc6fd88a136a5":
      return 4;
    case #"hash_280f1b82c041035a":
      return 8;
  }

  return 5;
}

function function_e18bcc78e79584af() {
  self endon(#"hash_3d52ef2ae4c818b4");
  level endon(#"game_ended");
  self waittill(#"death_or_disconnect");
  self setclientomnvar("ui_tablet_usb", 0);
  val::reset_all("show_intel");
}

function function_5fad6b062ca5ce96(teammates, cash) {
  teamsize = float(getdvarint(@ "hash_398b5abef8d572fa", teammates.size));
  return teamsize ? cash / teamsize : 0;
}

function function_801915892ff1d63e(player, cash) {
  var_279f2c56d1dc87be = namespace_947907a9df1b18c7::getupgradecount(player, 19) ?? 0;
  cashmultiplier = 1 + 0.05 * var_279f2c56d1dc87be;
  return cash * cashmultiplier;
}

function function_e533421ccebd7d79(teamname, cash) {
  teammates = teams::getteamdata(teamname, "players");

  if(!isarray(teammates) || teammates.size == 0) {
    return;
  }

  if(!isDefined(cash)) {
    cash = self.activity.cashreward;
  }

  var_a3ed41d0a074b594 = function_5fad6b062ca5ce96(teammates, cash);

  foreach(player in teammates) {
    multipliedcash = function_801915892ff1d63e(player, var_a3ed41d0a074b594);
    var_2992556ccf80d780 = int(ceil(multipliedcash));
    player br_plunder::playerplunderpickup(var_2992556ccf80d780);
  }
}

function function_f15515a374b8ebf2(teamname, cash) {
  totalcash = 0;
  teammates = teams::getteamdata(teamname, "players");

  if(!isarray(teammates) || teammates.size == 0) {
    return;
  }

  if(!isDefined(cash)) {
    cash = self.activity.cashreward;
  }

  var_a3ed41d0a074b594 = function_5fad6b062ca5ce96(teammates, cash);

  foreach(player in teammates) {
    multipliedcash = function_801915892ff1d63e(player, var_a3ed41d0a074b594);
    totalcash += multipliedcash;
  }

  return int(ceil(totalcash));
}

function task_ended(var_c45e6a02a3557827, var_4bdc367855270ff8) {
  if(isDefined(var_c45e6a02a3557827)) {
    players = teams::getteamdata(var_c45e6a02a3557827, "players");

    if(isDefined(players)) {
      foreach(player in players) {
        level thread br_gametype_dmz::function_fe978706e2633a0(player);
      }
    }
  }

  self.activity activity_manager::activity_taskended(self, var_c45e6a02a3557827, var_4bdc367855270ff8);
}

function function_59e5c04599d5a456(instance, player) {
  if(!(isDefined(instance) && isDefined(instance.task))) {
    return;
  }

  task = instance.task;

  if(arraycontains(task.teams, player.team)) {
    task task_ended(player.team);
  }
}

function function_be01e8d1cf19ccbc(task, player) {
  if(isbrgamemode()) {
    return (isDefined(task) && isDefined(player) && task.team == player.team);
  }

  return isDefined(task) && isDefined(task.teams) && isDefined(player) && isDefined(player.team) && arraycontains(task.teams, player.team);
}

function function_b98b5c402af55e81(teamname) {
  assert(isDefined(self.activity.type), "<dev string:x24>");
  task_showsplashtoteam("dmz_generic_" + self.activity.type + "_mission_assigned", teamname);
}

function function_c64a66646904bc1(splash, contractref, cashreward, teamname) {
  contractindex = level.var_f9ba6d6273c5cc67.spawndatamap[contractref].index;
  params = br_contract_manager::packsplashparambits(contractindex, cashreward);
  br_gametype_dmz::showdmzsplash(splash, teams::getteamdata(teamname, "players"), undefined, params);
}

function task_showsplashtoteam(splash, teamname) {
  br_gametype_dmz::showdmzsplash(splash, teams::getteamdata(teamname, "players"), self.node.script_poi);
}

function function_1526dd6e4ed4bbee(splash) {
  br_gametype_dmz::showdmzsplash(splash, level.players);
}

function function_864f8eee2e38c55a(splash, teamname) {
  br_gametype_dmz::showdmzsplash(splash, arrayremove(level.players, teams::getteamdata(teamname, "players")), self.node.script_poi);
}

function function_c249649ab8c62a3e(teamname) {
  if(!isDefined(level.radiation) || !level.radiation.spreading) {
    wait 5;

    if(!level.var_4bdc367855270ff8) {
      br_gametype_dmz::showdmzsplash("dmz_contract_reminder", teams::getteamdata(teamname, "players"));
    }
  }
}

function task_questpointgetradius(point) {
  radius = 0;

  if(point.spawnflags & 4) {
    radius = 256;
  } else if(point.spawnflags & 2) {
    radius = 128;
  } else if(point.spawnflags & 1) {
    radius = 168;
  }

  return radius;
}

function function_d60b2e95d34418ac() {
  if(isDefined(level.var_e7d6fcb6a0103940) && level.var_e7d6fcb6a0103940.size > 1) {
    return level.var_e7d6fcb6a0103940;
  }

  return [];
}

function function_5b1f02a1690aa24c(teamname) {
  foreach(player in teams::getteamdata(teamname, "players")) {
    game_utility::questcircle_showtoplayer(player);
  }
}

function function_1f7fc1f084e4ee44(teamname) {
  foreach(player in teams::getteamdata(teamname, "players")) {
    game_utility::questcircle_hidefromplayer(player);
  }
}

function function_2a90a77ea074c9c2(objidnum, teams) {
  foreach(team in teams) {
    function_e5bff878b8e56145(objidnum, team);
  }
}

function function_e5bff878b8e56145(objidnum, team) {
  foreach(player in teams::getteamdata(team, "players")) {
    objidpoolmanager::objective_unpin_player(objidnum, player);
    objidpoolmanager::function_b3b969f2930890eb(0, player);
  }
}

function function_b0031e082bef723d(inorigin, inangles, task) {
  cache = spawnscriptable("br_loot_cache", inorigin, inangles);
  cache setscriptablepartstate("body", "open_usable");
  function_e059e95407f1f191(cache, []);
  cache.task = task;
  task.cache = cache;
  return cache;
}

function function_e059e95407f1f191(cache, teams) {
  validplayers = [];

  foreach(team in teams) {
    validplayers = arraycombine(validplayers, teams::getteamdata(team, "players"));
  }

  foreach(player in level.players) {
    if(arraycontains(validplayers, player)) {
      cache enablescriptableplayeruse(player);
      continue;
    }

    cache disablescriptableplayeruse(player);
  }
}

function function_d4ea0f16e1d32f37(cash) {
  if(!isDefined(cash) || cash == 0) {
    return 1;
  }

  return int(cash / 25 - 1);
}

function function_d1003180abd8ac5f(player, index) {
  player br_contract_manager::setquestindexomnvar(index);
}

function function_4a4efabf70334bfb(index, tier, teamname) {
  foreach(player in teams::getteamdata(teamname, "players")) {
    function_d1003180abd8ac5f(player, index);
  }

  if(!isDefined(tier)) {
    tier = 1;
  }

  br_contract_manager::setquestrewardtier(tier, teamname);
}

function function_9b0ef5309a210b35(player) {
  player br_contract_manager::setquestindexomnvar(0);
}

function function_a34948873e789a50(teamname) {
  foreach(player in teams::getteamdata(teamname, "players")) {
    function_9b0ef5309a210b35(player);
  }
}

function function_844c661c74b52ce3(ref) {
  self.ref = ref;
  self.refindex = br_contract_manager::getquesttableindex(self.ref);
  tier = 1;

  if(isDefined(self.activity)) {
    cashreward = self.activity.cashreward;
    tier = function_d4ea0f16e1d32f37(cashreward);
  }

  foreach(team in self.teams) {
    function_4a4efabf70334bfb(self.refindex, tier, team);
  }
}

function function_44b2bf42bbc07d05(teamname) {
  key = self.activitykey;
  players = teams::getteamdata(teamname, "players");

  foreach(player in players) {
    player.activitykey = key;
  }
}

function function_2f96219ec7ea4fe9(teamname) {
  if(isDefined(teamname)) {
    players = teams::getteamdata(teamname, "players");

    foreach(player in players) {
      player.activitykey = undefined;
    }
  }
}

function task_watchcancel(instance, task, player) {
  task endon(#"bomb_planted");
  task endon(#"bomb_defused");
  player endon(#"death_or_disconnect");
  player endon(#"last_stand_enter");
  player endon(#"enter_live_ragdoll");
  player notifyonplayercommand("cancel", "+weapnext");
  instance.cancel = 0;
  player waittill(#"cancel");
  instance.cancel = 1;
}