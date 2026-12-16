/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2190c693b7121ab3.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_252fa7d2b1b1b50b;
#using script_25c7a5935190c3f0;
#using script_2f2628d802eb2807;
#using script_3ceee332bf1eaf4b;
#using scripts\mp\killstreaks\chopper_support.gsc;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\killstreaks\toma_strike;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\dev;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\br_circle_util;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_quest_util;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\poi;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\entity;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\points;
#using scripts\mp\utility\teams;

#namespace namespace_cbd61b2aa35daa1b;

function getcontractdata(data) {
  quest_init();
  data.funcs["onInit"] = &task_oninit;
  data.funcs["onTeamAssigned"] = &task_onteamassigned;
  data.funcs["onCancel"] = &task_oncancel;
  data.funcs["onPlayerTearDown"] = &task_onplayerteardown;
  data.funcs["onPlayerAssimilated"] = &task_onplayerassimilated;
  data.funcs["onPlayerKilled"] = &task_onplayerkilled;
  data.funcs["onMarkPlayerAsEliminated"] = &function_2426f1dfb0b8ab38;
  data.funcs["onPlayerDisconnect"] = &task_onplayerdisconnect;
  data.funcs["onEnterGulag"] = &task_onentergulag;
  data.funcs["onPlayerRespawn"] = &task_onrespawn;
}

function quest_init() {
  quest_initvariables();
  function_caf1dc179e1a2354();
  quest_initdialog();

  function_f09813148fecc6f9();
}

function quest_initvariables() {
  level.var_8a860f402a68589a = spawnStruct();
  level.var_8a860f402a68589a.enabled = getdvarint(@ "hash_bf18f9e007484fa5", 1);
  level.var_8a860f402a68589a.time = getdvarint(@ "hash_64a7b52adce89ea5", 240);
  level.var_8a860f402a68589a.var_cfe44d60815ac19a = getdvarint(@ "hash_8f30c2023a4a5765", 2500);
  level.var_8a860f402a68589a.var_c29c08e07387b70c = getdvarint(@ "hash_41ef549b795f9fc3", 15000);
  level.var_8a860f402a68589a.var_c0f96ac85addf5b5 = getdvarint(@ "hash_ddbf53085a7a7d1c", 5000);
  level.var_8a860f402a68589a.var_9cf125382cf35ec7 = getdvarint(@ "hash_b00ae4edb676deb6", 15000);
  level.var_8a860f402a68589a.var_1da206fed773d5c9 = getdvarint(@ "hash_1a693b17e369558c", 6000);
  level.var_8a860f402a68589a.var_a2c7a6a1a8febc43 = getdvarint(@ "hash_d33e01d1a7ed8dc6", 12500);
  level.var_8a860f402a68589a.minaicount = getdvarint(@ "hash_3b590a4a694673af", 2);
  level.var_8a860f402a68589a.maxaicount = getdvarint(@ "hash_ac6ab3e7f4c59a81", 5);
  level.var_8a860f402a68589a.var_22148e4c624e0e3d = getdvarint(@ "hash_fc51239397667145", 0);
  level.var_8a860f402a68589a.var_44c555ec1fb9dc8 = getdvarint(@ "hash_ab5a3352cfce280e", 0);
  level.var_8a860f402a68589a.var_74f567fdabda923e = getdvarint(@ "hash_cf9c5344c4606910", 0);
  level.var_8a860f402a68589a.var_76b6c517942d8d1e = getdvarint(@ "hash_6127b0a8716b968a", 0);
  level.var_8a860f402a68589a.var_4f737f2d8bf010fe = getdvarint(@ "hash_e8ffe4ab1d755918", 6);
  level.var_8a860f402a68589a.var_bcc112f244b7ab9b = getdvarint(@ "hash_6822a5ab6d0ee5b5", 1);
  level.var_8a860f402a68589a.var_67ff82d200dbe6ae = getdvarint(@ "hash_cdf23d9f5e7a81ec", 1);
  level.var_8a860f402a68589a.var_8aa79b019d45222e = pow(level.var_8a860f402a68589a.var_cfe44d60815ac19a, 2);
  level.var_8a860f402a68589a.var_af0363a4d21c67f4 = pow(level.var_8a860f402a68589a.var_c29c08e07387b70c, 2);
  level.var_8a860f402a68589a.var_595b7683f016ec99 = pow(level.var_8a860f402a68589a.var_c0f96ac85addf5b5, 2);
  level.var_8a860f402a68589a.var_bf2828601ef43b77 = pow(level.var_8a860f402a68589a.var_9cf125382cf35ec7, 2);
  level.var_8a860f402a68589a.searchnodes = utility::getStructArray("searchseizure_poi", "script_noteworthy");

  level.var_8a860f402a68589a.var_c489b0e036133510 = getDvar(@ "hash_1bce9dfd1fff45ea", "<dev string:x24>");
  level.var_8a860f402a68589a.var_802aeb48b774ef4d = getdvarint(@ "hash_b9f7bbf6802613de", 0);
  level.var_8a860f402a68589a.var_8893265a3db5437d = getdvarint(@ "hash_b9e4ba0c2eddf72d", 0);
  level.var_8a860f402a68589a.var_8f62e44b49796fdc = getdvarint(@ "hash_30164dafcddf7b6", 0);
  level.var_8a860f402a68589a.var_cd5f5830843e4d = getdvarint(@ "hash_90b26cc85cd96563", 0);
  level.var_8a860f402a68589a.var_fc95f849df9871e4 = getdvarint(@ "hash_e6bfe27f77965dd6", 0);
  level.var_8a860f402a68589a.var_8cf5d4bf13f31d77 = getdvarint(@ "hash_f48225c4e42e1051", 0);

  if(!isDefined(level.averagealliesz)) {
    level.averagealliesz = 0;
  }
}

function function_caf1dc179e1a2354() {
  if(level.var_8a860f402a68589a.var_44c555ec1fb9dc8) {
    namespace_1999aeb00a58bdf6::init();
  }

  level.var_3e8c6b8fbc5ba85["brloot_vehiclekeys_contract"] = &function_9676034e082b090b;
  level thread function_395d9776379d898a();
}

function quest_initdialog() {
  game["dialog"]["mission_searchseizure_accept"] = "srcs_wzan_sscs";
  game["dialog"]["mission_searchseizure_success"] = "srcs_wzan_sscc";
  game["dialog"]["mission_searchseizure_fail_destroyed"] = "srcs_wzan_scfv";
  game["dialog"]["mission_searchseizure_fail_lost"] = "srcs_wzan_ssfl";
  game["dialog"]["mission_searchseizure_fail_time"] = "srcs_wzan_sscf";
  game["dialog"]["mission_searchseizure_fail_gas"] = "srcs_wzan_ssnx";
  game["dialog"]["mission_searchseizure_timer"] = "srcs_wzan_sstm";
  game["dialog"]["mission_searchseizure_dist_far1"] = "srcs_wzan_s150";
  game["dialog"]["mission_searchseizure_dist_far2"] = "srcs_wzan_s151";
  game["dialog"]["mission_searchseizure_dist_close1"] = "srcs_wzan_ss60";
  game["dialog"]["mission_searchseizure_dist_close2"] = "srcs_wzan_ss61";
  game["dialog"]["mission_searchseizure_dz_cleared"] = "srcs_wzan_sslg";
  game["dialog"]["mission_searchseizure_key"] = "srcs_wzan_slsg";
  game["dialog"]["mission_searchseizure_airstrike"] = "srcs_wzan_ssrs";
  game["dialog"]["mission_searchseizure_heli_arrive"] = "srcs_wzan_sshl";
  game["dialog"]["mission_searchseizure_heli_destroyed"] = "srcs_wzan_sshd";
  game["dialog"]["mission_searchseizure_heli_depart"] = "srcs_wzan_sshp";
  game["dialog"]["mission_searchseizure_dropoff_coord"] = "srcs_wzan_sspl";
}

function function_395d9776379d898a() {
  level waittill(#"prematch_done");
  ai_mp_controller::function_66158f2c23037bef("searchseizure", 50);
  namespace_e58e4c360b3e8f16::function_b9a0e8dab46ee1bb("searchseizure");
}

function function_f09813148fecc6f9() {
  devgui::function_9082edeb5db93280("<dev string:x29>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x48>", "<dev string:x59>", &function_66e760604615c5e4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x69>", "<dev string:x81>", &function_550f615f25194ea7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x95>", "<dev string:xa6>", &function_2bfa3e93c7d0f3de);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xbc>", "<dev string:xcb>", &function_713eab3b8a1e6157);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xdc>", "<dev string:xeb>", &function_9f71ac7bf93fa7c4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xff>", "<dev string:x116>", &function_49c54354541f12cd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x127>", "<dev string:x13b>", &function_35b512f3e7a384de);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x149>", "<dev string:x15d>", &function_7136db42d1f65a2c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x16b>", "<dev string:x17c>", &function_db50b79e207712e2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x18d>", "<dev string:x19f>", &function_e14a0c52985d5359);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1b1>", "<dev string:x1c2>", &function_f40f558e3b254e39);
  devgui::function_77df7fe7dd273e10();
}

function private agent_spawngroup(var_7c075bd9283a510d) {
  var_3673e9439496a8 = getclosestpointonnavmesh(self.origin);

  if(!isDefined(var_3673e9439496a8)) {
    assertmsg("<dev string:x1d7>" + self.origin + "<dev string:x1f7>");
    return;
  }

  spawnpoints = getrandomnavpoints(var_3673e9439496a8, 1536, 64);
  validspawnpoints = [];

  if(!isDefined(spawnpoints)) {
    assertmsg("<dev string:x212>" + self.origin + "<dev string:x1f7>");
    return;
  }

  var_3204c5c95d5c8d50 = randomintrange(level.var_8a860f402a68589a.minaicount, level.var_8a860f402a68589a.maxaicount);
  spawnpoints = utility::array_randomize(spawnpoints);

  foreach(spawnpoint in spawnpoints) {
    if(distance2dsquared(self.origin, spawnpoint) <= pow(192, 2) || !ai_behavior::function_628be322cfae6d24(spawnpoint, 64, 512, 128)) {
      continue;
    }

    validspawnpoints[validspawnpoints.size] = spawnpoint;

    if(validspawnpoints.size % 2 == 0 && validspawnpoints.size != var_3204c5c95d5c8d50) {
      validspawnpoints[validspawnpoints.size] = spawnpoint;
    }

    if(validspawnpoints.size == var_3204c5c95d5c8d50) {
      break;
    }
  }

  assert(validspawnpoints.size == var_3204c5c95d5c8d50, "<dev string:x236>" + validspawnpoints.size + "<dev string:x270>" + var_3204c5c95d5c8d50);
  var_b0e4ce106e051380 = "guard";
  groupname = ai_mp_controller::function_391d43ea550a7a49();
  poiname = poi::poi_findpoioriginisin(validspawnpoints[0]);
  self.agents = [];
  self.groupname = groupname;

  for(i = 0; i < validspawnpoints.size; i++) {
    tier = 1 + (var_7c075bd9283a510d && i + 1 == validspawnpoints.size);
    agenttype = ai_mp_controller::function_b86341658788836c(undefined, undefined, poiname, var_b0e4ce106e051380, undefined, tier, undefined);
    agent = ai_mp_controller::ai_mp_requestspawnagent(agenttype, validspawnpoints[i], (0, randomint(360), 0), "high", "searchseizure", "searchTask", groupname, undefined, undefined, poiname, 0, 0, 0, undefined, 0);

    if(isDefined(agent)) {
      if(isagent(agent)) {
        agent.groupname = groupname;
        agent thread ai_behavior::behavior_GuardWander(agent, 256, 256, validspawnpoints[i]);
        self.agents[self.agents.size] = agent;
      } else {
        println("<dev string:x27e>");
      }

      continue;
    }

    println("<dev string:x2c8>");
  }
}

function private function_edca3998c212e72d(baseaccuracy, time) {
  self endon(#"death");
  prevaccuracy = self.baseaccuracy;
  self.baseaccuracy = baseaccuracy;
  utility::waittill_notify_or_timeout("damage", time);
  self.baseaccuracy = prevaccuracy;
}

function helicopter_leave() {
  self endon(#"death");
  self endon(#"explode");
  self endon(#"crashing");
  self clearlookatent();
  self setmaxpitchroll(0, 0);
  self notify(#"leaving");
  var_afb8f3b781e97c77 = 3;
  flightheightoffset = (0, 0, 1000);
  var_7de37a63fdf1b0f = self.origin + flightheightoffset;
  leavestart = undefined;
  leavegoal = undefined;
  leaveangles = undefined;

  while(var_afb8f3b781e97c77 > 0) {
    flightpath = killstreak_utility::function_9c51f918f2c46115(var_7de37a63fdf1b0f, self.angles, 350, 25000);

    if(isDefined(flightpath.end)) {
      leavestart = flightpath.start;
      leavegoal = flightpath.end;
      leaveangles = flightpath.angles;
      break;
    }

    var_7de37a63fdf1b0f += (0, 0, 1000);
    var_afb8f3b781e97c77--;
    wait 0.05;
  }

  if(!isDefined(leavegoal)) {
    chopper_support::choppersupport_crash(100);
    chopper_support::choppersupport_explode();
    return;
  }

  turnspeed = 150;
  ascendspeed = 50;
  self setyawspeed(turnspeed, 50, 50, 0.5);
  self settargetyaw(leaveangles[1]);
  self vehicle_setspeed(ascendspeed, 25);
  pathgoal = leavestart;
  self setvehgoalpos(pathgoal, 1);
  self waittill(#"goal");
  failsafetime = 0;

  while(failsafetime < 2) {
    currentyaw = (0, self.angles[1], 0);
    yawdiff = leaveangles - currentyaw;

    if(abs(yawdiff[1]) < 5) {
      break;
    }

    failsafetime += level.framedurationseconds;
    waitframe();
  }

  self setmaxpitchroll(15, 15);
  self vehicle_setspeed(150, self.accel);
  self setvehgoalpos(leavegoal, 1);
  self setneargoalnotifydist(1000);
  utility::waittill_any_timeout(10, "near_goal");
  chopper_support::choppersupport_cleanup(0);
}

function helicopter_start(position, var_530a642361ea8773, var_586466c3e0d25d0) {
  var_be8ad6f67090e389 = spawnStruct();
  var_be8ad6f67090e389.health = 5000;
  var_be8ad6f67090e389.speed = 100;
  var_be8ad6f67090e389.accel = 40;
  var_be8ad6f67090e389.turret_ammo = 16;
  var_be8ad6f67090e389.turret_cooldown = 3;
  var_be8ad6f67090e389.var_e3b4cbb02d09d139 = 0.1;
  var_be8ad6f67090e389.accuracy = 35;
  var_be8ad6f67090e389.range_squared = 4000000;
  var_be8ad6f67090e389.team = "team_hundred_ninety_four";
  position += (0, 0, 1000);
  escortheli = namespace_1999aeb00a58bdf6::function_85608fb9f5b8fa01(var_530a642361ea8773, var_586466c3e0d25d0, position, var_be8ad6f67090e389);

  if(!isDefined(escortheli)) {
    return;
  }

  return escortheli;
}

function function_418c503e85a71447(teamname) {
  br_contract_manager::createquestobjicon("ui_map_icon_obj_searchseizure", "current");
  objective_removeallfrommask(self.objectiveiconid);
  thread br_contract_manager::function_b6def068f44f04c9(self.objectiveiconid, teamname);
  objective_setshowdistance(self.objectiveiconid, 1);
  objective_setdescription(self.objectiveiconid, &"mp_dmz_missions/contract_icon_label");
}

function function_6307581ef43efcda(target, pulsate) {
  self endon(#"hash_b34b1493e2094a8f");
  self endon(#"hash_bdd660f609ca829f");

  if(!isDefined(self.objectiveiconid)) {
    assertmsg("<dev string:x2f9>" + istrue(self.taskcompleted));
    return;
  }

  if(isDefined(target)) {
    if(isvector(target)) {
      objidpoolmanager::update_objective_position(self.objectiveiconid, target + (0, 0, 64));
      objidpoolmanager::update_objective_setzoffset(self.objectiveiconid, 0);
    } else if(isent(target) || target isscriptable()) {
      objidpoolmanager::update_objective_onentity(self.objectiveiconid, target);
      objidpoolmanager::update_objective_setzoffset(self.objectiveiconid, 64);
    }

    objidpoolmanager::objective_set_pulsate(self.objectiveiconid, istrue(pulsate));
    return;
  }

  assertmsg("<dev string:x33c>");
}

function private function_9676034e082b090b(pickup, player) {
  if(isDefined(pickup.instance) && isDefined(pickup.instance.task)) {
    instance = pickup.instance;
    task = instance.task;
    task function_6307581ef43efcda(task.vehicle);

    if(isDefined(task.vehicle.useobject)) {
      task.vehicle.useobject delete();
    }

    task.vehicle thread function_1c7ba859b3060a03(task, 0);
    return true;
  }

  return false;
}

function vehicle_deathwatcher() {
  self waittill(#"death");
  params = spawnStruct();
  params.intvar = 0;
  task = self.task;
  task br_contract_manager::function_5c7e547ccc13711b("br_searchseizure_quest_failure", params, "splash_list_br_contract_searchseizure");
  level thread br_public::brleaderdialogteam("mission_searchseizure_fail_destroyed", task.teams[0], 1, 2);
  task thread function_416f76860d8e1df2(0, undefined, "VehKilled");
}

function function_efdff22c46be56d4() {
  self endon(#"death");
  self endon(#"hash_949121bf89ae532");
  var_94cddf8599e3b27d = 0;
  var_273b04a31c00be6a = 0;
  var_eb04ca5ec73fdd6e = level.var_8a860f402a68589a.var_595b7683f016ec99 * pow(1.5, 2);
  var_c1056f750601071 = level.var_8a860f402a68589a.var_595b7683f016ec99 * pow(1.5, 2);

  if(vehicle::get_ref() == % "hash_7ad965933c54dd53") {
    utility::wait_time_in_ms(5000);
  }

  while(true) {
    occupants = vehicle_occupancy::get_all_occupants(self);

    if(occupants.size == 0) {
      waitframe();
      continue;
    }

    if(vehicle_damage::function_b06b0d26ac291477()) {
      self notify(#"hash_949121bf89ae532");
      return;
    }

    if(!var_94cddf8599e3b27d && distance2dsquared(self.origin, self.task.endnode.origin) <= var_eb04ca5ec73fdd6e) {
      var_94cddf8599e3b27d = 1;
      self.task notify(#"hash_7760a0c3ba1dd3e4");

      if(utility::cointoss()) {
        level thread br_public::brleaderdialogteam("mission_searchseizure_dist_far1", self.task.teams[0], 1, 2);
      } else {
        level thread br_public::brleaderdialogteam("mission_searchseizure_dist_far2", self.task.teams[0], 1, 2);
      }

      waitframe();
      continue;
    }

    if(!var_273b04a31c00be6a && level.var_8a860f402a68589a.var_22148e4c624e0e3d > 1 && distance2dsquared(self.origin, self.task.endnode.origin) <= var_c1056f750601071) {
      var_273b04a31c00be6a = 1;
      self.task notify(#"hash_d97d9ac9ec449687");

      if(utility::cointoss()) {
        level thread br_public::brleaderdialogteam("mission_searchseizure_dist_close1", self.task.teams[0], 1, 2);
      } else {
        level thread br_public::brleaderdialogteam("mission_searchseizure_dist_close2", self.task.teams[0], 1, 2);
      }

      iprintlnbold("<dev string:x375>");

      return;
    }

    wait 1;
  }
}

function vehicle_spawntype(type, origin, angles) {
  spawnposition = origin;
  spawnangles = angles * (0, 1, 0);
  spawndata = spawnStruct();
  spawndata.origin = spawnposition;
  spawndata.angles = spawnangles;
  spawndata.spawntype = "LEVEL";
  vehicle = vehicle::spawn(type == "land" ? % "hash_7ad965933c54dd53" : % "hash_4c7e54cca5ad7fd8", spawndata);
  vehicle.fuel = vehicle_interact::get_data(vehicle vehicle::get_ref()).maxfuel / 2;
  vehicle.var_1f4f9d64c04f05db = 1;
  vehicle.damagecallback = &vehicle_damagecallback;
  return vehicle;
}

function function_ba6d8cbd857b1557(task, vehicle) {
  self endon(#"entitydeleted");
  task endon(#"hash_b34b1493e2094a8f");
  vehicle endon(#"death");

  while(true) {
    self waittill(#"trigger", player);

    if(player::isinlaststand(player)) {
      continue;
    }

    if(vehicle vehicle_damage::function_b06b0d26ac291477()) {
      return;
    }

    if(isDefined(task.keysforvehicle)) {
      task function_6307581ef43efcda(vehicle);
      pickups::loothide(task.keysforvehicle);
    }

    vehicle thread function_1c7ba859b3060a03(task, 0);
    self delete();
  }
}

function vehicle_damagecallback(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid) {
  if(attacker.var_5d350bc7166e50ce && objweapon.basename == "toma_proj_mp") {
    var_d12afbf0a81814b5 = vehicle::get_ref() == % "hash_7ad965933c54dd53" ? 3 : 5;
    damage = int(ceil(self.maxhealth / var_d12afbf0a81814b5));
    self.debugdamage = 1;
  }

  self[[level.vehicles.damagecallback]](inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid);
  self.debugdamage = undefined;
}

function function_979ccf2ba8ab5645() {
  level endon(#"game_ended");
  self.task endon(#"hash_b34b1493e2094a8f");
  childthread vehicle_deathwatcher();
  childthread function_1bbdaf42dca9c096();
}

function function_1bbdaf42dca9c096() {
  self endon(#"death");

  while(true) {
    self waittill(#"vehicle_owner_update");

    if(!isDefined(self.owner) || vehicle_damage::function_b06b0d26ac291477()) {
      continue;
    }

    driver = self.owner;

    if(driver.team != self.task.team) {
      params = spawnStruct();
      params.intvar = 0;
      self.task br_contract_manager::function_5c7e547ccc13711b("br_searchseizure_quest_target_lost", params, "splash_list_br_contract_searchseizure");
      level thread br_public::brleaderdialogteam("mission_searchseizure_fail_lost", self.task.teams[0], 1, 2);
      self.task thread function_416f76860d8e1df2(0, undefined, "VehStolen");
      return;
    }

    driver childthread function_c98f2ebae3eab8f7(self);
    self.task br_contract_manager::function_5c7e547ccc13711b("br_searchseizure_quest_deliver_asset", undefined, "splash_list_br_contract_searchseizure", driver.team, driver.sessionsquadid);
    level thread br_public::brleaderdialogteam("mission_searchseizure_dropoff_coord", self.task.teams[0], 1, 2);

    if(self.task.objectiveactive) {
      self.task function_6307581ef43efcda(self.task.endnode.groundpos);
      continue;
    }

    self.task thread function_1b7e7f5f4ee14f8b(driver, self);
  }
}

function function_c98f2ebae3eab8f7(vehicle) {
  utility::waittill_any("vehicle_seat_exit", "death_or_disconnect", "killed_player");

  if(isDefined(self.vehicle)) {
    return;
  }

  if(vehicle.occupants.size > 0) {
    return;
  }

  vehicle.task br_contract_manager::function_5c7e547ccc13711b("br_searchseizure_quest_deliver_asset", undefined, "splash_list_br_contract_searchseizure", self.team, self.sessionsquadid);
  vehicle.task function_6307581ef43efcda(vehicle);
}

function function_d1e649c34971f030(origin, angles, radius, height) {
  trigger = spawn("trigger_radius", origin, 0, radius, height);
  trigger.effect = spawnfx(level._effect["vfx_smktrail_mortar"], origin + (0, 0, 16));
  trigger.angles = angles;
  trigger thread function_c8695a5aafaba683(self);
  triggerfx(trigger.effect);
  return trigger;
}

function function_c8695a5aafaba683(task) {
  level endon(#"game_ended");
  task endon(#"hash_b34b1493e2094a8f");
  driver = undefined;

  while(true) {
    self waittill(#"trigger", entity);

    if(isDefined(entity) && entity vehicle::is_vehicle() && !entity vehicle_damage::function_b06b0d26ac291477()) {
      if(task != entity.task) {
        continue;
      }

      if(level.var_8a860f402a68589a.var_76b6c517942d8d1e && isDefined(entity.task.endnode.agents) && entity.task.endnode.agents.size > 0) {
        continue;
      }

      occupant = vehicle_occupancy::get_driver(entity);

      if(!isDefined(occupant)) {
        occupants = vehicle_occupancy::get_all_occupants(entity);

        if(occupants.size > 0) {
          keys = getarraykeys(occupants);
          occupant = occupants[keys[0]];
        }
      }

      break;
    }
  }

  assert(isPlayer(occupant));
  teamname = task.team;
  players = teams::getteamdata(teamname, "players");
  task br_contract_manager::function_ba80ad6a1d946b85(8, br_contract_manager::getquestindex("searchseizure"), occupant);
  rewards = task br_contract_manager::function_7d7e225a8f9c9222("searchseizure", task.vehicle);

  if(!br_public::istutorial()) {
    if(isDefined(rewards["plunder"])) {
      task br_contract_manager::function_1f816e3c3465df7e("br_searchseizure_quest_complete", br_contract_manager::function_e01c7810f3c75f0b("searchseizure"), rewards["plunder"], undefined, "splash_list_br_contract_searchseizure");
    }

    level thread br_public::brleaderdialogteam("mission_searchseizure_success", teamname, 1, 2);
  }

  task thread function_416f76860d8e1df2(1, rewards, "Win");
}

function function_1c7ba859b3060a03(task, skipsuccess) {
  self.islocked = 0;
  task.keysforvehicle = undefined;
  utility::function_7c10ea82c1e305b8("single", "vehicle_use");

  if(skipsuccess) {
    return;
  }

  foreach(player in teams::getteamdata(task.team, "players")) {
    player thread points::doscoreevent(#"hash_6b31daeaad06caa5");
  }

  utility::function_7c10ea82c1e305b8("single", "vehicle_use");

  if(self getscriptablehaspart("lights")) {
    utility::function_7c10ea82c1e305b8("car_alarm", "off");

    for(i = 0; i < 4; i++) {
      if(i % 2 == 0) {
        utility::function_7c10ea82c1e305b8("lights", "on");
      } else {
        utility::function_7c10ea82c1e305b8("lights", "off");
      }

      wait 0.5;
    }
  }
}

function function_ef518886b0c27851(origin, angles, ignoreent) {
  self endon(#"hash_b34b1493e2094a8f");
  self endon(#"hash_bdd660f609ca829f");
  spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(origin, angles);
  spawnoptions.critical = 1;
  item = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_vehiclekeys_contract", 1, spawnoptions);
  item.criticalitem = 1;
  item.task = self;
  self.keysforvehicle = item;

  while(item getscriptablepartstate("brloot_vehiclekeys_contract") != "visible") {
    waitframe();
  }

  function_6307581ef43efcda(item.origin, 1);
  level thread br_public::brleaderdialogteam("mission_searchseizure_key", self.teams[0], 1, 2);
}

function function_e9b7855924dc5ad5() {
  endnode = self.endnode;
  castresult = undefined;
  groundpos = undefined;
  starttrace = endnode.origin + (0, 0, 128);
  endtrace = endnode.origin - (0, 0, 64);
  contents = self.tasktype == "land" ? trace::create_contents(0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0) : trace::create_contents(0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1);
  castresult = trace::ray_trace(starttrace, endtrace, undefined, contents, 0, 0, 0);

  if(isDefined(castresult["hittype"] != "hittype_none") && isDefined(castresult["position"])) {
    groundpos = castresult["position"];
  } else {
    groundpos = self.origin;
    assertmsg("<dev string:x3ba>" + self.origin);
  }

  endnode.groundpos = groundpos;

  level.var_8a860f402a68589a.var_22148e4c624e0e3d = getdvarint(@ "hash_fc51239397667145", 0);

  if(level.var_8a860f402a68589a.var_22148e4c624e0e3d > 1 && self.tasktype != "water") {
    endnode agent_spawngroup();
  }

  endnode.trigger = function_d1e649c34971f030(groundpos, endnode.angles, 96, 128);
  function_6307581ef43efcda(groundpos);
}

function function_8cca5cf8ab873c98(type, tabletpos) {
  startnodesinrange = function_6ccc77ab11eaab53(type, tabletpos, level.var_8a860f402a68589a.var_8aa79b019d45222e, level.var_8a860f402a68589a.var_af0363a4d21c67f4);

  if(startnodesinrange.size == 0) {
    return;
  }

  var_b5eefdf655fda772 = undefined;
  var_c8f52e077a73a45d = undefined;
  var_e34b2a712c85d8c6 = undefined;

  if(!level.br_circle_disabled) {
    var_baa7342c2419df11 = br_circle_util::function_472c93858e491e0a(tabletpos);
    var_b5eefdf655fda772 = br_circle_util::function_b880c0f9998fdd69(var_baa7342c2419df11);
  }

  bestnode = undefined;
  bestdist = level.var_8a860f402a68589a.var_c29c08e07387b70c;

  foreach(node in startnodesinrange) {
    if(node.script_type == "end") {
      continue;
    }

    dist = distance2d(node.origin, tabletpos);

    if(dist > bestdist) {
      continue;
    }

    if(!level.br_circle_disabled) {
      var_c8f52e077a73a45d = br_circle_util::function_472c93858e491e0a(node.origin);
      var_e34b2a712c85d8c6 = br_circle_util::function_b880c0f9998fdd69(var_c8f52e077a73a45d);

      if(var_e34b2a712c85d8c6 < var_b5eefdf655fda772) {
        continue;
      }
    }

    var_ac99ac222f6bbc72 = 0;

    if(dist < level.var_8a860f402a68589a.var_a2c7a6a1a8febc43) {
      if(dist < level.var_8a860f402a68589a.var_1da206fed773d5c9) {
        var_ac99ac222f6bbc72 = level.var_8a860f402a68589a.var_1da206fed773d5c9 - dist;
      }
    } else {
      var_ac99ac222f6bbc72 = dist - level.var_8a860f402a68589a.var_a2c7a6a1a8febc43;
    }

    if(var_ac99ac222f6bbc72 < bestdist) {
      bestdist = var_ac99ac222f6bbc72;
      bestnode = node;
      bestnode.circletimeline = var_c8f52e077a73a45d;
      bestnode.var_b77210c587c94ed6 = var_e34b2a712c85d8c6;

      if(var_ac99ac222f6bbc72 <= 0) {
        break;
      }
    }
  }

  return bestnode;
}

function task_getendnode(type, startnode) {
  var_f325ee4909e20270 = function_6ccc77ab11eaab53(type, startnode.origin, level.var_8a860f402a68589a.var_595b7683f016ec99, level.var_8a860f402a68589a.var_bf2828601ef43b77);

  if(var_f325ee4909e20270.size == 0) {
    println("<dev string:x3ec>" + startnode.origin + "<dev string:x433>" + type);
    return;
  }

  bestnode = undefined;
  bestdist = level.var_8a860f402a68589a.var_9cf125382cf35ec7;

  foreach(node in var_f325ee4909e20270) {
    if(node.script_type == "start") {
      continue;
    }

    dist = distance2d(node.origin, startnode.origin);

    if(dist > bestdist) {
      continue;
    }

    if(!level.br_circle_disabled) {
      var_c8f52e077a73a45d = br_circle_util::function_472c93858e491e0a(node.origin);
      var_e34b2a712c85d8c6 = br_circle_util::function_b880c0f9998fdd69(var_c8f52e077a73a45d);

      if(var_e34b2a712c85d8c6 < startnode.var_b77210c587c94ed6) {
        continue;
      }
    }

    var_ac99ac222f6bbc72 = 0;

    if(dist < level.var_8a860f402a68589a.var_a2c7a6a1a8febc43) {
      if(dist < level.var_8a860f402a68589a.var_1da206fed773d5c9) {
        var_ac99ac222f6bbc72 = level.var_8a860f402a68589a.var_1da206fed773d5c9 - dist;
      }
    } else {
      var_ac99ac222f6bbc72 = dist - level.var_8a860f402a68589a.var_a2c7a6a1a8febc43;
    }

    if(var_ac99ac222f6bbc72 < bestdist) {
      bestdist = var_ac99ac222f6bbc72;
      bestnode = node;

      if(var_ac99ac222f6bbc72 <= 0) {
        break;
      }
    }
  }

  return bestnode;
}

function function_6ccc77ab11eaab53(type, searchpos, mindistsq, maxdistsq, ignoreinuse) {
  searchnodes = utility::array_randomize(level.var_8a860f402a68589a.searchnodes);

  level.var_8a860f402a68589a.var_8893265a3db5437d = getdvarint(@ "hash_b9e4ba0c2eddf72d", 0);

  if(level.var_8a860f402a68589a.var_8893265a3db5437d) {
    searchnodes = function_ae2a75500fd5615b();
  }

  if(type == "water") {
    mindistsq = undefined;
    maxdistsq = undefined;
  }

  nodesinrange = [];

  foreach(node in searchnodes) {
    if(isDefined(mindistsq) && isDefined(maxdistsq)) {
      distsq = distance2dsquared(node.origin, searchpos);

      if(distsq < mindistsq || distsq > maxdistsq) {
        continue;
      }
    }

    if(isDefined(type) && node.script_string != type) {
      continue;
    }

    if(!ignoreinuse && node.inuse) {
      continue;
    }

    nodesinrange[nodesinrange.size] = node;
  }

  return nodesinrange;
}

function private function_d75fc9678df501fc(params, task) {
  agent = self;
  attacker = params.eattacker;
  subcategory = agent.subcategory;

  if("searchTask" != subcategory) {
    return;
  }

  groupname = agent.groupname;

  if(task.startnode.groupname == groupname) {
    if(level.var_8a860f402a68589a.var_bcc112f244b7ab9b) {
      vehicle = agent.keysforvehicle;

      if(isDefined(vehicle) && vehicle vehicle::is_vehicle() && !vehicle vehicle_damage::function_b06b0d26ac291477() && vehicle.islocked) {
        if(attacker.team == task.team) {
          attacker iprintlnbold("<dev string:x43d>");
        } else {
          iprintlnbold("<dev string:x469>");
        }

        task thread function_ef518886b0c27851(agent.origin, agent.angles, agent);
      }
    }

    task.startnode.agents = arrayremove(task.startnode.agents, agent);

    if(task.startnode.agents.size == 0) {
      iprintln("<dev string:x48c>");
    }

    return;
  }

  if(task.endnode.groupname == groupname) {
    task.endnode.agents = arrayremove(task.endnode.agents, agent);

    if(task.endnode.agents.size == 0) {
      level thread br_public::brleaderdialogteam("mission_searchseizure_dz_cleared", task.teams[0], 1, 2);

      iprintln("<dev string:x4ac>");
    }
  }
}

function function_416f76860d8e1df2(success, rewards, endstate) {
  if(self.ended) {
    return;
  }

  self.ended = 1;
  self notify(#"hash_b34b1493e2094a8f");
  thread function_c88b9ad5e77167a6();
  wait level.contractmanager.var_dc52ccd301b92f4f ?? 0.3;
  br_contract_manager::endcontract(success, rewards, undefined, undefined, endstate);
}

function task_oninit() {
  if(!level.var_8a860f402a68589a.enabled) {
    return 0;
  }

  return function_fb781e11a0a616fc();
}

function task_onteamassigned() {
  self.category = "searchseizure";
  teamname = self.team;

  if(!self.tablet.init) {
    if(isDefined(self.startnode)) {
      self.startnode.inuse = 0;
    }

    if(isDefined(self.endnode)) {
      self.endnode.inuse = 0;
    }

    br_contract_manager::endcontract(undefined, undefined, undefined, undefined, "<dev string:x4ca>");
    return;
  }

  ai_mp_controller::function_2b1cc53b284373(&function_d75fc9678df501fc, self);
  function_9b7b13ffd01382fb(teamname);
  function_89737c9f5002144b();
}

function task_onplayerkilled(attacker, victim) {
  task_playerremoved(victim);
}

function function_2426f1dfb0b8ab38(victim) {
  task_playerremoved(victim);
}

function task_onplayerdisconnect(player) {
  task_playerremoved(player);
}

function task_playerremoved(player) {
  if(player.team == self.team) {
    filter = br_contract_manager::function_42827c79f1968770(player, level.contractmanager.defaultfilter);

    if(!br_quest_util::isteamvalid(self.team, filter)) {
      function_416f76860d8e1df2(0, undefined, "Killed");
    }
  }
}

function task_onentergulag(player) {
  if(br_contract_manager::function_c0bc7ce931921c06(player)) {
    br_contract_manager::hidequestobjiconfromplayer(player);
  }
}

function task_onrespawn(player) {
  if(br_contract_manager::function_c0bc7ce931921c06(player)) {
    br_contract_manager::showquestobjicontoplayer(player);
  }
}

function task_onplayerteardown(player, oldteam, newteam) {
  if(oldteam == self.team) {
    if(!br_quest_util::isteamvalid(oldteam, level.contractmanager.defaultfilter)) {
      thread task_oncancel(oldteam);
      return;
    }

    player br_contract_manager::uiobjectivehide();
    objective_removeclientfrommask(self.objectiveiconid, player);
  }
}

function task_onplayerassimilated(player, oldteam, newteam) {
  if(!isDefined(self.vehicle)) {
    return;
  }

  if(newteam == self.team) {
    objective_addclienttomask(self.objectiveiconid, player);
    player br_contract_manager::uiobjectiveshow("searchseizure");
    player setclientomnvar("ui_br_objective_countdown_timer", self.missiontime);
  }
}

function task_oncancel(team) {
  if(self.team == team) {
    thread function_416f76860d8e1df2(0, undefined, "Cancel");
  }
}

function function_9b7b13ffd01382fb(team) {
  br_contract_manager::function_87e10a6e85d45d58("searchseizure");
  time = br_contract_manager::function_2f14979bf83bc3db(level.var_8a860f402a68589a.time);
  br_contract_manager::function_3fbbc67df36be7bb(time, 0);
  thread function_57d17d293554e9f2();
  br_contract_manager::function_5c7e547ccc13711b("br_searchseizure_quest_start_team", undefined, "splash_list_br_contract_searchseizure");
  br_contract_manager::function_ba80ad6a1d946b85(6, br_contract_manager::getquestindex("searchseizure"));
  level thread br_public::brleaderdialogteam("mission_searchseizure_accept", self.teams[0], 1, 2);
}

function function_89737c9f5002144b() {
  vehicle = undefined;
  vehicles = vehicle_getarrayinradius(self.startnode.origin, 512);

  if(isDefined(vehicles) && vehicles.size > 0) {
    validvehicles = [];
    vehiclename = self.tasktype == "land" ? % "hash_7ad965933c54dd53" : % "hash_4c7e54cca5ad7fd8";
    var_7d6c612ff93bbbca = vehicle_interact::get_data(vehiclename).maxfuel / 4;

    foreach(vehicle in vehicles) {
      if(isDefined(vehicle.task)) {
        continue;
      }

      if(!(isDefined(vehicle.fuel) && isDefined(var_7d6c612ff93bbbca))) {
        continue;
      }

      if(vehicle vehicle::get_ref() != vehiclename) {
        continue;
      }

      if(vehicle.fuel < var_7d6c612ff93bbbca) {
        continue;
      }

      occupants = vehicle_occupancy::get_all_occupants(vehicle);

      if(occupants.size > 0) {
        continue;
      }

      if(vehicle.health / vehicle.maxhealth < 0.33) {
        continue;
      }

      if(vehicle vehicle_damage::function_b06b0d26ac291477()) {
        continue;
      }

      validvehicles[validvehicles.size] = vehicle;
    }

    vehicle = utility::array_random(validvehicles);
  }

  if(!isDefined(vehicle)) {
    vehicle = vehicle_spawntype(self.tasktype, self.startnode.origin, self.startnode.angles);
  }

  vehicle.task = self;
  vehicle thread function_979ccf2ba8ab5645();
  vehicle utility::function_7c10ea82c1e305b8("car_alarm", "on");
  function_418c503e85a71447(self.team);
  function_6307581ef43efcda(vehicle);

  level.var_8a860f402a68589a.var_22148e4c624e0e3d = getdvarint(@ "hash_fc51239397667145", 0);

  if(level.var_8a860f402a68589a.var_22148e4c624e0e3d % 2 == 1) {
    self.startnode agent_spawngroup(level.var_8a860f402a68589a.var_bcc112f244b7ab9b);
  }

  if(level.var_8a860f402a68589a.var_bcc112f244b7ab9b) {
    vehicle.islocked = 1;
    vehicle utility::function_7c10ea82c1e305b8("single", "vehicle_unusable");

    if(level.var_8a860f402a68589a.var_67ff82d200dbe6ae) {
      tag = self.tasktype == "land" ? "tag_door_front_left" : "tag_steering_axis";
      tagorigin = vehicle gettagorigin(tag);
      radius = 96;
      fov = 120;
      hintstring = &"mp_br_ingame/unlock_vehicle";
      useobject = gameobjects::createhintobject(tagorigin, "HINT_BUTTON", undefined, hintstring, undefined, "duration_long", "show", radius, fov, radius, fov);
      useobject linkTo(vehicle, tag);
      useobject thread function_ba6d8cbd857b1557(self, vehicle);
      vehicle.useobject = useobject;
    }

    if(isDefined(self.startnode.agents) && self.startnode.agents.size > 0) {
      agent = self.startnode.agents[self.startnode.agents.size - 1];
      agent.keysforvehicle = vehicle;
      utility::array_thread(self.startnode.agents, &function_edca3998c212e72d, 0.01, 5);
    }
  }

  self.vehicle = vehicle;
}

function function_c88b9ad5e77167a6() {
  self notify(#"hash_bdd660f609ca829f");

  self.taskcompleted = 1;

  ai_mp_controller::function_52ec288d11c14408(&function_d75fc9678df501fc, self);

  if(isDefined(self.vehicle.useobject)) {
    self.vehicle.useobject delete();
  }

  if(level.var_8a860f402a68589a.var_bcc112f244b7ab9b) {
    if(isDefined(self.keysforvehicle)) {
      pickups::loothide(self.keysforvehicle);
    }

    if(self.vehicle.islocked) {
      self.vehicle thread function_1c7ba859b3060a03(self, 1);
    }
  }

  self.vehicle.task = undefined;
  self.vehicle.damagecallback = undefined;
  self.vehicle = undefined;
  self.startnode.inuse = 0;

  if(isDefined(self.endnode)) {
    self.endnode.inuse = 0;

    if(isDefined(self.endnode.trigger)) {
      self.endnode.trigger.effect delete();
      self.endnode.trigger delete();
    }
  }

  if(isDefined(self.var_7d746434c266e827)) {
    foreach(fxent in self.var_7d746434c266e827) {
      fxent delete();
    }

    self.var_7d746434c266e827 = undefined;
  }

  if(br_contract_manager::checkforactiveobjicon()) {
    br_contract_manager::deletequestobjicon();
    self.objectiveiconid = undefined;
  }

  if(isDefined(self.helicopter)) {
    self.helicopter notify(#"hash_7a1da62474bd7350", &helicopter_leave);
    level thread br_public::brleaderdialogteam("mission_searchseizure_heli_depart", self.teams[0], 1, 2);
    return;
  }

  if(isDefined(self.var_b5e82167fea8e32)) {
    wait 9;
    self.var_b5e82167fea8e32 delete();
  }
}

function function_fb781e11a0a616fc(secondarymode) {
  tasktype = undefined;

  if(level.var_8a860f402a68589a.var_802aeb48b774ef4d) {
    level.var_8a860f402a68589a.var_c489b0e036133510 = getDvar(@ "hash_1bce9dfd1fff45ea", "<dev string:x24>");
    tasktype = level.var_8a860f402a68589a.var_c489b0e036133510;
  }

  startnode = function_8cca5cf8ab873c98(tasktype, self.tablet.origin);

  if(!isDefined(startnode)) {
    return false;
  }

  if(!isDefined(startnode.script_string)) {
    assertmsg("<dev string:x4d5>" + startnode.origin + "<dev string:x4f8>");
    startnode.script_string = "land";
  }

  tasktype = startnode.script_string;
  endnode = task_getendnode(tasktype, startnode);

  if(!isDefined(endnode)) {
    return false;
  }

  startnode.inuse = 1;
  endnode.inuse = 1;
  self.startnode = startnode;
  self.endnode = endnode;
  self.tasktype = tasktype;
  return true;
}

function function_57d17d293554e9f2() {
  level endon(#"game_ended");
  self endon(#"hash_b34b1493e2094a8f");
  time = br_contract_manager::function_2f14979bf83bc3db(level.var_8a860f402a68589a.time);
  notifytime = time * 0.7;
  var_c7533d0469fd9f6a = time - notifytime;
  utility::wait_time_in_ms(notifytime * 1000);

  if(self.objectiveactive) {
    level thread br_public::brleaderdialogteam("mission_searchseizure_timer", self.teams[0], 1, 2);
  }

  utility::wait_time_in_ms(var_c7533d0469fd9f6a * 1000);
  params = spawnStruct();
  params.intvar = 0;
  br_contract_manager::function_5c7e547ccc13711b("br_searchseizure_quest_timer_expired", params, "splash_list_br_contract_searchseizure");
  level thread br_public::brleaderdialogteam("mission_searchseizure_fail_time", self.teams[0], 1, 2);
  thread function_416f76860d8e1df2(0, undefined, "Time");
}

function function_1b7e7f5f4ee14f8b(player, vehicle) {
  self endon(#"hash_b34b1493e2094a8f");
  vehicle childthread function_efdff22c46be56d4();
  function_e9b7855924dc5ad5();
  self.objectiveactive = 1;

  if(self.tasktype == "water" && level.var_8a860f402a68589a.var_44c555ec1fb9dc8) {
    helicopter = helicopter_start(vehicle.origin, vehicle, player);
    self.helicopter = helicopter;
    level thread br_public::brleaderdialogteam("mission_searchseizure_heli_arrive", self.teams[0], 1, 5);

    iprintlnbold("<dev string:x513>");

    return;
  }

  if(self.tasktype == "land") {
    self waittill(#"hash_7760a0c3ba1dd3e4");
  }

  streakowner = function_289b86f6cf671725();
  self.var_b5e82167fea8e32 = streakowner;
  thread tomastrike_start(vehicle, streakowner);
  level thread br_public::brleaderdialogteam("mission_searchseizure_airstrike", self.teams[0], 1, 5);

  iprintlnbold("<dev string:x52e>");
}

function function_cd1076974fe4466(target) {
  startpos = target.origin + (0, 0, 32);
  endpos = target.origin + (0, 0, 2048);
  tracepassed = trace::ray_trace_passed(startpos, endpos, target);
  return !tracepassed;
}

function tomastrike_start(target, owner) {
  level endon(#"game_ended");
  self endon(#"hash_b34b1493e2094a8f");
  self.var_7d746434c266e827 = [];
  streakinfo = killstreak_utility::createstreakinfo("toma_strike", owner);
  var_b65149b3708c8c59 = level.var_8a860f402a68589a.var_4f737f2d8bf010fe;

  if(self.tasktype == "water") {
    var_b65149b3708c8c59 *= 2;
  }

  while(true) {
    if(var_b65149b3708c8c59 == 0) {
      foreach(var_7d746434c266e827 in self.var_7d746434c266e827) {
        var_7d746434c266e827 delete();
      }

      self.var_7d746434c266e827 = undefined;
      break;
    }

    level.var_8a860f402a68589a.var_fc95f849df9871e4 = getdvarint(@ "hash_e6bfe27f77965dd6", 0);

    if(level.var_8a860f402a68589a.var_fc95f849df9871e4) {
      waitframe();
      continue;
    }

    if(function_cd1076974fe4466(target)) {
      wait randomfloatrange(3.5, 5) / 2;
      continue;
    }

    targetforward = anglesToForward(target.angles);
    targetright = anglestoright(target.angles);
    randomscalar = randomfloatrange(4, 4.5);
    targetvelocity = function_c80080f08382b88b(target);
    dotproduct = vectordot(targetforward, util_getvelocity(target));
    sign = dotproduct >= 0 ? 1 : -1;
    firepos = target.origin + targetforward * sign * targetvelocity * randomscalar;

    level.var_8a860f402a68589a.var_8cf5d4bf13f31d77 = getdvarint(@ "hash_f48225c4e42e1051", 0);

    if(level.var_8a860f402a68589a.var_8cf5d4bf13f31d77) {
      radius = 128;
      drawtimeseconds = 4;
      thread debug::drawsphere(target.origin + targetforward, radius, drawtimeseconds, (0, 1, 0));
      thread debug::drawsphere(firepos, radius, drawtimeseconds, (1, 0, 0));
    }

    var_d0b84b2215b34610 = 256;
    var_4d99e8552caf305a = owner toma_strike::findunobstructedfiringinfo(firepos, var_d0b84b2215b34610, targetforward, targetforward, targetright);
    excludeents = teams::getteamdata(self.team, "players");
    enemiesnearby = entity::function_cd55d7a649cb9c44(var_4d99e8552caf305a.goalpos, var_d0b84b2215b34610 * 3, undefined, excludeents);

    if(isDefined(enemiesnearby) && enemiesnearby.size > 0) {
      iprintln("<dev string:x548>");

      wait randomfloatrange(3.5, 5);
      continue;
    }

    fxent = undefined;

    if(level.var_8a860f402a68589a.var_74f567fdabda923e) {
      fxent = spawnfx(level._effect["vfx_dom_flare"], var_4d99e8552caf305a.goalpos);
    } else {
      foreach(player in teams::getteamdata(self.team, "players")) {
        if(isalive(player)) {
          fxent = spawnfxforclient(level._effect["vfx_dom_flare"], var_4d99e8552caf305a.goalpos, player);
        }
      }
    }

    triggerfx(fxent);
    self.var_7d746434c266e827[self.var_7d746434c266e827.size] = fxent;
    owner toma_strike::tomastrike_firestrike(1, var_4d99e8552caf305a, streakinfo);
    var_b65149b3708c8c59--;

    if(self.var_7d746434c266e827.size == 2) {
      self.var_7d746434c266e827[0] delete();
      self.var_7d746434c266e827[0] = undefined;
      function_cdc669dbc8ea2101(self.var_7d746434c266e827);
    }

    wait randomfloatrange(3.5, 5);
  }
}

function function_289b86f6cf671725() {
  fakeent = utility::spawn_tag_origin();
  fakeent.pers = [];
  fakeent.pers["deaths"] = 0;
  fakeent.pers["nextKillstreakID"] = 0;
  fakeent.team = "team_hundred_ninety_four";
  fakeent.var_5d350bc7166e50ce = 1;
  return fakeent;
}

function private util_drawline(origin, offset, color, timeseconds) {
  drawframes = function_b2e02b0096f32bea(timeseconds);
  line(origin, origin + offset, color, 1, 0, drawframes);
}

function private function_b2e02b0096f32bea(seconds) {
  return int(seconds / level.framedurationseconds);
}

function private function_1bc0761d73fe113(type, origin, angles) {
  s = spawnStruct();

  if(!isDefined(angles)) {
    angles = (0, 0, 0);
  }

  s.origin = origin;
  s.angles = angles;
  s.script_string = type;
  return s;
}

function function_c80080f08382b88b(target) {
  velocity = util_getvelocity(target);
  return length(velocity);
}

function util_getvelocity(target) {
  velocity = 0;

  if(target vehicle::is_vehicle()) {
    velocity = target vehicle_getvelocity();
  } else if(isPlayer(target)) {
    if(target vehicle::is_in_vehicle()) {
      target = vehicle::get_vehicle();
      velocity = target vehicle_getvelocity();
    } else {
      velocity = target getvelocity();
    }
  } else {
    assertmsg("<dev string:x57d>");
  }

  return velocity;
}

function function_ae2a75500fd5615b() {
  debugnodes = [];
  land = "<dev string:x24>";
  water = "<dev string:x59d>";

  switch (level.mapname) {
    case #"hash_57eba45b7ddbdcd6":
    case #"hash_63326ac3e12f8da0":
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-51349, 6236.79, 1238.39));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-51123.5, 8909.07, 1174.97));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-52709.4, 11245.9, 1248.17));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-53294.3, 14443.9, 1343.24));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-52033.7, 18110.6, 1145.72));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-48612.7, 19078.9, 1261.22));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-46117.7, 19062.5, 960.875));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-45767.2, 21738.1, 1443));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-43392.6, 17767.1, 210.041));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-46040.5, 13964.2, 1011.29));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-46357.2, 12518.7, 1159.66));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-46396.2, 10931.9, 946.973));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-43364.2, 8331.73, 383.033));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-42013.4, 7071.1, 593.468));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-40765.5, 5938.72, 748.72));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-40587.6, 2448.83, 349.103));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-41677.6, 853.808, 341.881));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-42782, -1174.98, 411.748));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-46258.9, -1449.15, 741.922));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-50514.3, -1018.65, 765.698));
      break;
    case #"hash_4aa5d6e97851bdbd":
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-3018, -2847, 58));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-3728, -7366, 58));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-6051, 2047, 58));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-3653, 8514, 58));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (-588, 12965, 58));
      debugnodes[debugnodes.size] = function_1bc0761d73fe113(land, (4338, 3048, 58));
      break;
  }

  return debugnodes;
}

function function_912675d268c5c463() {
  self endon(#"death_or_disconnect");
  debugposoutputs = [];

  while(true) {
    wait 1;

    if(function_cd1076974fe4466(self)) {
      iprintln("<dev string:x5c4>");
    } else {
      iprintln("<dev string:x5cf>");
    }

    waitframe();
  }
}

function function_135c0badb62fbe72() {
  nodes = function_6ccc77ab11eaab53(undefined, self.origin, 0, pow(8192, 2), 1);
  vehicles = [];

  foreach(node in nodes) {
    vehicle = vehicle_spawntype(node.script_string, node.origin, node.angles);
    vehicle.dontspawnhusk = 1;
    vehicle_occupancy::set_team(vehicle, "<dev string:x5de>");
    vehicles[vehicles.size] = vehicle;
  }

  wait 15;

  foreach(vehicle in vehicles) {
    vehicle::death(vehicle);
  }
}

function function_65b7cb238af75296() {
  self endon(#"death_or_disconnect");
  level.var_8a860f402a68589a.var_cd5f5830843e4d = getdvarint(@ "hash_90b26cc85cd96563", 0);
  var_cd5f5830843e4d = level.var_8a860f402a68589a.var_cd5f5830843e4d;
  debugtype = [];
  debugtype[0] = undefined;
  debugtype[1] = "<dev string:x24>";
  debugtype[2] = "<dev string:x59d>";
  debugtype[3] = "<dev string:x5e3>";
  showtype = debugtype[var_cd5f5830843e4d];

  if(isDefined(showtype)) {
    searchnodes = level.var_8a860f402a68589a.searchnodes;
    level.var_8a860f402a68589a.var_8893265a3db5437d = getdvarint(@ "hash_b9e4ba0c2eddf72d", 0);

    if(level.var_8a860f402a68589a.var_8893265a3db5437d) {
      searchnodes = function_ae2a75500fd5615b();
    }

    foreach(node in searchnodes) {
      color = node.script_string == "<dev string:x24>" ? (1, 0, 0) : (0, 0, 1);

      if(var_cd5f5830843e4d == 3) {
        util_drawline(node.origin, (0, 0, 9999), color, 30);
        continue;
      }

      if(var_cd5f5830843e4d < 3 && node.script_string == showtype) {
        util_drawline(node.origin, (0, 0, 9999), color, 30);
      }
    }
  }
}

function function_9e1b01e941c30737() {
  foreach(contract in level.contractmanager.activetablets) {
    if(contract.type != "<dev string:x5e8>") {
      continue;
    }

    if(contract.task.tasktype != "<dev string:x59d>") {
      continue;
    }

    util_drawline(contract.origin, (0, 0, 9999), (1, 0, 0), 30);
  }
}

function function_66e760604615c5e4() {
  host = dev_mp::devfindhost();
  host thread function_912675d268c5c463();
}

function function_550f615f25194ea7() {
  host = dev_mp::devfindhost();
  println("<dev string:x603>");
  println("<dev string:x624>");
  println("<dev string:x63e>" + level.var_8a860f402a68589a.enabled);
  println("<dev string:x65e>" + level.var_8a860f402a68589a.time);
  println("<dev string:x67e>" + level.var_8a860f402a68589a.var_cfe44d60815ac19a);
  println("<dev string:x69e>" + level.var_8a860f402a68589a.var_c29c08e07387b70c);
  println("<dev string:x6be>" + level.var_8a860f402a68589a.var_c0f96ac85addf5b5);
  println("<dev string:x6de>" + level.var_8a860f402a68589a.var_9cf125382cf35ec7);
  println("<dev string:x6fe>" + level.var_8a860f402a68589a.var_1da206fed773d5c9);
  println("<dev string:x71e>" + level.var_8a860f402a68589a.var_a2c7a6a1a8febc43);
  println("<dev string:x73e>" + level.var_8a860f402a68589a.minaicount);
  println("<dev string:x75e>" + level.var_8a860f402a68589a.maxaicount);
  println("<dev string:x77e>" + level.var_8a860f402a68589a.var_22148e4c624e0e3d);
  println("<dev string:x79e>" + level.var_8a860f402a68589a.var_44c555ec1fb9dc8);
  println("<dev string:x7be>" + level.var_8a860f402a68589a.var_74f567fdabda923e);
  println("<dev string:x7de>" + level.var_8a860f402a68589a.var_76b6c517942d8d1e);
  println("<dev string:x7fe>" + level.var_8a860f402a68589a.var_4f737f2d8bf010fe);
  println("<dev string:x81e>" + level.var_8a860f402a68589a.var_bcc112f244b7ab9b);
  println("<dev string:x603>");
}

function function_2bfa3e93c7d0f3de() {
  host = dev_mp::devfindhost();
  host thread function_65b7cb238af75296();
}

function function_713eab3b8a1e6157() {
  host = dev_mp::devfindhost();
  host agent_spawngroup();
}

function function_9f71ac7bf93fa7c4() {
  setDvar(@ "hash_b0c2611966c23b36", 1);
}

function function_49c54354541f12cd() {
  host = dev_mp::devfindhost();
  level endon(#"game_ended");
  host endon(#"death_or_disconnect");
  targetforward = anglesToForward(host.angles);
  targetright = anglestoright(host.angles);
  aitype = ai_mp_controller::function_b86341658788836c();
  agent = ai_mp_controller::ai_mp_requestspawnagent(aitype, (0, 0, 0), (0, 0, 0), "<dev string:x83e>", "<dev string:x845>", "<dev string:x84f>");
  assert(isagent(agent));
  streakinfo = killstreak_utility::createstreakinfo("<dev string:x859>", agent);
  targetforward = anglesToForward(agent.angles);
  targetright = anglestoright(agent.angles);
  var_4d99e8552caf305a = agent toma_strike::findunobstructedfiringinfo(host.origin, 256, targetforward, targetforward, targetright);
  agent toma_strike::tomastrike_firestrike(1, var_4d99e8552caf305a, streakinfo);
}

function function_35b512f3e7a384de() {
  host = dev_mp::devfindhost();
  vehicle = vehicle_spawntype("<dev string:x24>", host.origin, host.angles);
  end = spawnStruct();
  end.origin = host.origin;
  end.angles = host.angles;
  task = spawnStruct();
  task.end = end;
  task.vehicle = vehicle;
  task.helidata = namespace_abdf64fc596be565::function_7d86b1d8eb835027();
  task thread[[task.helidata.var_b1b3897987cfbae3]]();
  task.c4heli = task[[task.helidata.spawnheli]](task.vehicle);
}

function function_7136db42d1f65a2c() {
  host = dev_mp::devfindhost();
  vehicle = vehicle_spawntype("<dev string:x59d>", host.origin, host.angles);
  helicopter = level helicopter_start(host.origin, vehicle, host);

  if(!isDefined(helicopter)) {
    assertmsg("<dev string:x865>");
  }
}

function function_db50b79e207712e2() {
  host = dev_mp::devfindhost();
  fakeent = function_289b86f6cf671725();
  level thread tomastrike_start(host, fakeent);
}

function function_e14a0c52985d5359() {
  host = dev_mp::devfindhost();
  host thread function_135c0badb62fbe72();
}

function function_f40f558e3b254e39() {
  host = dev_mp::devfindhost();
  host thread function_9e1b01e941c30737();
}

# /