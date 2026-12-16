/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_ai_encounters.gsc
*****************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\asm\shared\mp\utility;
#using scripts\common\anim;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\br_ai_encounters_util;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_pickups;
#using scripts\mp\gametypes\br_respawn;
#using scripts\mp\gametypes\obj_dom;
#using scripts\mp\hud_util;
#using scripts\mp\mp_agent;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\game;
#using scripts\mp\utility\player;
#using scripts\mp\utility\weapon_utility;

#namespace br_ai_encounters;

function init() {
  setdvarifuninitialized(@ "scr_br_ai_encounters", 0);

  if(!getdvarint(@ "scr_br_ai_encounters", 0)) {
    return;
  }

  setdvarifuninitialized(@ "hash_ab50f58bb9979459", 30);
  ai_encounter_info = spawnStruct();

  ai_encounter_info.debugtype = "<dev string:x24>";

  ai_encounter_info init_encounters();
  ai_encounter_info init_locations();
  ai_encounter_info thread encounter_manager();
  level.disableinitplayergameobjects = 0;

  level.var_13ca448b232206b = ai_encounter_info;
  ai_encounter_info thread init_debug();
}

function add_encounter_start_condition(func, params) {
  add_condition("encounter", func, params);
}

function add_location_start_condition(func, params) {
  add_condition("location", func, params);
}

function add_condition(category, func, params) {
  if(!isDefined(self.startconditions[category])) {
    self.startconditions[category] = [];
  }

  condition = spawnStruct();
  condition.func = func;
  condition.params = params;
  count = self.startconditions[category].size;
  self.startconditions[category][count] = condition;
}

function add_encounter_start_function(func) {
  function_f146f8d73fc64fba();

  assert(!isDefined(self.func_encounterstart));
  self.func_encounterstart = func;
}

function init_encounters() {
  self.encounters = [];
  self.allencounters = [];
  root = init_encounter("root");

  root add_encounter_start_condition(&condition_debugpaused);

  root add_encounter_start_condition(&condition_prematchdone);
  root add_encounter_start_condition(&condition_mintimepassed, 60);
  root add_encounter_start_condition(&condition_maxaliveplayers, 70);
  root add_encounter_start_condition(&condition_maxactivelocations, 1);
  root add_encounter_start_condition(&condition_lastencounterstarttime, 30);
  root add_location_start_condition(&condition_stateis, 0);
  root add_location_start_condition(&condition_insafecircle);
  root add_encounter_start_condition(&condition_circlecount, 2);
  root add_encounter_start_condition(&condition_circlesremaining, 2);
  root add_location_start_condition(&condition_anyplayerinsideradius, 7500);
  root add_encounter_start_function(&root_ecounterstart);
  root_ai = init_encounter("root_ai", root);
  root_ai add_encounter_start_function(&rootai_ecounterstart);
  bank = init_encounter("bank", root_ai);
  bank add_location_start_condition(&condition_allplayersoutsideradius, 3000);
  bank add_encounter_start_function(&bank_ecounterstart);
  airport = init_encounter("airport", root_ai);
  airport add_location_start_condition(&condition_allplayersoutsideradius, 3000);
  airport add_encounter_start_function(&airport_ecounterstart);
  truck = init_encounter("truck", root_ai);
  truck add_location_start_condition(&condition_allplayersoutsideradius, 3000);
  truck add_encounter_start_function(&truck_encounterstart);
  crate_guard = init_encounter("crate_guard", root_ai);
  crate_guard add_location_start_condition(&condition_allplayersoutsideradius, 3000);
  crate_guard add_encounter_start_function(&crateguard_encounterstart);
  jugg = init_encounter("jugg", root_ai);
  jugg add_location_start_condition(&condition_allplayersoutsideradius, 1000);
  jugg add_encounter_start_condition(&condition_disabled);
  test = init_encounter("test", root_ai);
  test add_encounter_start_condition(&condition_disabled);
  test add_encounter_start_function(&test_ecounterstart);
  root_non_ai = init_encounter("root_non_ai", root);
  root_non_ai add_location_start_condition(&condition_allplayersoutsideradius, 2000);
  root_non_ai add_encounter_start_function(&rootnonai_ecounterstart);
  dom = init_encounter("dom", root_non_ai);
  dom add_encounter_start_function(&dom_encounterstart);
  bomb_plant = init_encounter("bomb_plant", root_non_ai);
  bomb_plant add_encounter_start_function(&bombplant_encounterstart);
  extraction = init_encounter("extraction", root_non_ai);
  extraction add_encounter_start_function(&extraction_encounterstart);
  extraction add_encounter_start_condition(&condition_disabled);
  destruction = init_encounter("destruction", root_non_ai);
  destruction add_encounter_start_function(&destruction_encounterstart);
}

function init_encounter(name, parent) {
  encounter = spawnStruct();
  encounter.name = name;
  encounter.info = self;
  encounter.parentencounter = parent;
  encounter.encounters = [];
  encounter.startconditions = [];
  encounter.locations = [];

  encounter.debugtype = "<dev string:x29>";

  assert(!isDefined(self.allencounters[name]), "<dev string:x33>" + name + "<dev string:x43>");
  self.allencounters[name] = encounter;

  if(isDefined(parent)) {
    parent.encounters[parent.encounters.size] = encounter;
  } else {
    self.encounters[self.encounters.size] = encounter;
  }

  return encounter;
}

function init_locations() {
  function_74aa0eb4c6c52725();

  self.alllocations = [];
  self.activelocations = [];
  locations = utility::getStructArray("ai_encounters", "targetname");

  foreach(location in locations) {
    init_location(location);
  }
}

function init_location(location) {
  function_74aa0eb4c6c52725();

  location.name = location.script_noteworthy;

  location.debugtype = "<dev string:x53>";

  assert(isDefined(location.name), "<dev string:x5c>");
  assert(isDefined(self.allencounters[location.name]), "<dev string:x8e>" + location.name + "<dev string:xb4>");
  encounter = self.allencounters[location.name];
  encounter.locations[encounter.locations.size] = location;
  location.encounter = encounter;
  location.state = 0;
  locationcount = self.alllocations.size;

  location.debugindex = locationcount;

  self.alllocations[locationcount] = location;
}

function encounter_manager() {
  function_74aa0eb4c6c52725();

  while(true) {
    self.validlocations = [];
    update_conditions(self.encounters);

    if(self.validlocations.size) {
      location = utility::array_random(self.validlocations);
      encounter_start(location);
    }

    wait 0.05;
  }
}

function update_conditions(encounters) {
  foreach(encounter in encounters) {
    if(!encounter check_encounter_start_conditions()) {
      continue;
    }

    update_conditions(encounter.encounters);

    foreach(location in encounter.locations) {
      if(!location check_location_start_conditions()) {
        continue;
      }

      self.validlocations[self.validlocations.size] = location;
    }
  }
}

function check_encounter_start_conditions() {
  function_f146f8d73fc64fba();

  return check_start_conditions(self, "encounter", 0);
}

function check_location_start_conditions() {
  function_a61e8bcf61450006();

  return check_start_conditions(self.encounter, "location", 1);
}

function check_start_conditions(encounter, conditiontype, var_84255060b719d178) {
  if(var_84255060b719d178 && isDefined(encounter.parentencounter)) {
    if(!check_start_conditions(encounter.parentencounter, conditiontype, var_84255060b719d178)) {
      return false;
    }
  }

  if(!isDefined(encounter.startconditions[conditiontype])) {
    return true;
  }

  for(i = 0; i < encounter.startconditions[conditiontype].size; i++) {
    condition = encounter.startconditions[conditiontype][i];

    if(isDefined(condition.params)) {
      result = self[[condition.func]](condition.params);
    } else {
      result = self[[condition.func]]();
    }

    if(result) {
      function_8e305de2cc844ac3(undefined);
    }

    if(!result) {
      return false;
    }
  }

  return true;
}

function encounter_start(location) {
  location.state = 1;
  self.activelocations[self.activelocations.size] = location;
  location.starttime = gettime();

  location.activedebuginfo = [];

  encounter_location_start_functions(location);
}

function encounter_location_start_functions(location) {
  location encounter_start_functions(location.encounter);
}

function encounter_start_functions(encounter) {
  function_a61e8bcf61450006();

  if(isDefined(encounter.parentencounter)) {
    encounter_start_functions(encounter.parentencounter);
  }

  if(isDefined(encounter.func_encounterstart)) {
    self[[encounter.func_encounterstart]]();
  }
}

function encounter_end(success, successteam) {
  if(success) {
    self.state = 2;
  } else {
    self.state = 3;
  }

  self.endtime = gettime();
  self.duration = self.endtime - self.starttime;

  self.activedebuginfo = undefined;

  info = self.encounter.info;
  info.activelocations = arrayremove(info.activelocations, self);
  info.lastencounter = self;

  if(self.usesai) {
    foreach(agent in self.agents) {
      if(isalive(agent)) {
        agent suicide();
      }
    }
  }

  self notify(#"encounter_end", success, successteam);
}

function condition_disabled(encounter) {
  function_f146f8d73fc64fba();

  function_8e305de2cc844ac3("<dev string:xb6>");

  return false;
}

function condition_stateis(state) {
  function_a61e8bcf61450006();

  if(self.state != state) {
    function_8e305de2cc844ac3("<dev string:xbf>" + function_525e0eabf3de5b47(self.state) + "<dev string:xc6>" + function_525e0eabf3de5b47(state));

    return false;
  }

  return true;
}

function condition_anyplayerinsideradius(radius) {
  function_a61e8bcf61450006();

  radiussqr = radius * radius;
  sortedplayers = sortbydistance(level.players, self.origin);

  for(i = 0; i < sortedplayers.size; i++) {
    player = sortedplayers[i];

    if(!isalive(player)) {
      continue;
    }

    dist2dsqr = distance2dsquared(player.origin, self.origin);

    if(dist2dsqr < radiussqr) {
      return true;
    }

    break;
  }

  function_8e305de2cc844ac3("<dev string:xd1>" + radius + "<dev string:xe7>");

  return false;
}

function condition_allplayersoutsideradius(radius) {
  function_a61e8bcf61450006();

  radiussqr = radius * radius;
  sortedplayers = sortbydistance(level.players, self.origin);

  for(i = 0; i < sortedplayers.size; i++) {
    player = sortedplayers[i];

    if(!isalive(player)) {
      continue;
    }

    dist2dsqr = distance2dsquared(player.origin, self.origin);

    if(dist2dsqr < radiussqr) {
      function_8e305de2cc844ac3("<dev string:xe9>" + player.name + "<dev string:xf1>" + radius + "<dev string:xe7>");

      return false;
    }

    break;
  }

  return true;
}

function condition_insafecircle() {
  function_a61e8bcf61450006();

  if(level.br_circle_disabled) {
    return true;
  }

  if(!(isDefined(level.br_circle) && isDefined(level.br_circle.safecircleent))) {
    function_8e305de2cc844ac3("<dev string:xfe>");

    return false;
  }

  circleorigin = br_circle::getsafecircleorigin();
  circleradius = br_circle::getsafecircleradius();
  locationdistsqr = distance2dsquared(self.origin, circleorigin);

  if(locationdistsqr > circleradius * circleradius) {
    function_8e305de2cc844ac3("<dev string:x112>");

    return false;
  }

  return true;
}

function condition_circlecount(mincircles) {
  function_f146f8d73fc64fba();

  if(level.br_circle_disabled) {
    return true;
  }

  if(!(isDefined(level.br_circle) && isDefined(level.br_circle.safecircleent))) {
    function_8e305de2cc844ac3("<dev string:xfe>");

    return false;
  }

  circlenum = getomnvar("ui_br_circle_num");

  if(circlenum < mincircles) {
    function_8e305de2cc844ac3("<dev string:x132>" + circlenum + "<dev string:x142>" + mincircles);

    return false;
  }

  return true;
}

function condition_circlesremaining(mincircles) {
  function_f146f8d73fc64fba();

  if(level.br_circle_disabled) {
    return true;
  }

  if(!(isDefined(level.br_circle) && isDefined(level.br_circle.circleindex))) {
    function_8e305de2cc844ac3("<dev string:x147>" + mincircles);

    return false;
  }

  totalcircles = level.br_level.br_circledelaytimes.size;
  circlesremaining = totalcircles - level.br_circle.circleindex;

  if(circlesremaining < mincircles) {
    function_8e305de2cc844ac3("<dev string:x168>" + circlesremaining + "<dev string:x142>" + mincircles);

    return false;
  }

  return true;
}

function condition_maxaliveplayers(maxaliveplayers) {
  function_f146f8d73fc64fba();

  if(!isDefined(level.teamdata)) {
    function_8e305de2cc844ac3("<dev string:x17c>");

    return false;
  }

  count = 0;

  foreach(teaminfo in level.teamdata) {
    count += teaminfo["aliveCount"];
  }

  if(count > maxaliveplayers) {
    function_8e305de2cc844ac3("<dev string:x19b>" + count + "<dev string:x1b2>" + maxaliveplayers + "<dev string:xe7>");

    return false;
  }

  return true;
}

function condition_maxactivelocations(maxactive) {
  function_f146f8d73fc64fba();

  if(self.info.activelocations.size >= maxactive) {
    function_8e305de2cc844ac3("<dev string:x1bb>" + maxactive + "<dev string:x1c0>");

    return false;
  }

  return true;
}

function condition_mintimepassed(timesec) {
  function_f146f8d73fc64fba();

  passedtime = game_utility_mp::getsecondspassed();

  if(passedtime < timesec) {
    function_8e305de2cc844ac3("<dev string:x1d4>" + floor(passedtime) + "<dev string:x1f2>" + timesec);

    return false;
  }

  return true;
}

function condition_lastencounterstarttime(timesec) {
  function_f146f8d73fc64fba();

  info = self.info;

  if(isDefined(info.lastencounter)) {
    timesincelastencounter = (gettime() - info.lastencounter.endtime) / 1000;

    if(timesincelastencounter < timesec) {
      function_8e305de2cc844ac3("<dev string:x1f4>" + floor(timesincelastencounter) + "<dev string:x1f2>" + timesec);

      return false;
    }
  }

  return true;
}

function condition_prematchdone() {
  function_f146f8d73fc64fba();

  if(!isDefined(game["flags"]["prematch_done"])) {
    function_8e305de2cc844ac3("<dev string:x213>");

    return false;
  }

  if(flags::gameflag("prematch_done")) {
    return true;
  }

  function_8e305de2cc844ac3("<dev string:x228>");

  return false;
}

function condition_debugpaused() {
  function_f146f8d73fc64fba();

  if(getdvarint(@ "hash_a163377bb1005bf5", 0)) {
    function_8e305de2cc844ac3(@ "hash_a163377bb1005bf5");

    return false;
  }

  return true;
}

function successcondition_enemykills(numkills) {
  self endon(#"encounter_end");

  while(true) {
    self waittill(#"agent_killed");

    if(self.agentskilled >= numkills) {
      encounter_end(1);
    }
  }
}

function failcondition_noplayersinengagedradius(timesec) {
  self endon(#"encounter_end");

  function_a61e8bcf61450006();

  timesec = int(timesec);
  timesecmax = timesec;

  while(true) {
    wait 1;

    if(self.playersinengagedradius.size > 0) {
      timesec = timesecmax;
    } else {
      timesec--;

      if(timesec <= 0) {
        encounter_end(0);
      }
    }

    self.activedebuginfo["<dev string:x23a>"] = "<dev string:x261>" + timesec + "<dev string:x271>";
  }
}

function failcondition_outsidedangercircle() {
  self endon(#"encounter_end");

  function_a61e8bcf61450006();

  while(true) {
    wait 1;

    if(!(isDefined(level.br_circle) && isDefined(level.br_circle.dangercircleent))) {
      continue;
    }

    circleorigin = br_circle::getdangercircleorigin();
    circleradius = br_circle::getdangercircleradius();
    locationdistsqr = distance2dsquared(self.origin, circleorigin);

    if(locationdistsqr > circleradius * circleradius) {
      if(self.playersinengagedradius.size > 0) {
        self.activedebuginfo["<dev string:x273>"] = "<dev string:x295>";
      } else {
        encounter_end(0);
      }

      continue;
    }

    self.activedebuginfo["<dev string:x273>"] = "<dev string:x2c5>" + circleradius - sqrt(locationdistsqr);
  }
}

function targetstart_spawner(target) {
  targetstart_spawner_init(target);
  agent = spawn_agent(target);

  if(isDefined(agent)) {
    if(isDefined(target.goalnodes)) {
      goalnode = utility::array_random(target.goalnodes);
      agent setgoalnode(goalnode);
    }

    if(isDefined(target.goalvolumes)) {
      goalvolume = utility::array_random(target.goalvolumes);

      if(goalvolume.auto) {
        agent setgoalvolumeauto(goalvolume);
      } else {
        agent setgoalvolume(goalvolume);
      }
    }
  }

  return agent;
}

function targetstart_spawner_init(spawner) {
  spawner.team = br_ai_encounters_util::get_ai_team();
  spawner.aitype = [[self.func_getspawneraitype]](spawner);
  targets = spawner br_ai_encounters_util::get_targets();

  foreach(target in targets) {
    if(!isDefined(target.script_noteworthy)) {
      continue;
    }

    switch (target.script_noteworthy) {
      case #"hash_8079f40c9ac24495":
        targetstart_spawner_volume(spawner, target, 0);
        break;
      case #"hash_ab087df0efd0561":
        targetstart_spawner_volume(spawner, target, 1);
        break;
      case #"hash_6450733d0f02003b":
      case #"hash_8d43150f19c69bd6":
        targetstart_spawner_node(spawner, target);
        break;
      default:
        break;
    }
  }
}

function targetstart_spawner_node(spawner, node) {
  if(!isDefined(spawner.goalnodes)) {
    spawner.goalnodes = [];
  }

  spawner.goalnodes[spawner.goalnodes.size] = node;
}

function targetstart_spawner_volume(spawner, volume, auto) {
  if(!isDefined(spawner.goalvolumes)) {
    spawner.goalvolumes = [];
  }

  volume.auto = auto;
  spawner.goalvolumes[spawner.goalvolumes.size] = volume;
}

function targetstart_icon(iconstruct) {
  id = objidpoolmanager::requestobjectiveid(0);
  objidpoolmanager::objective_add_objective(id, "current", iconstruct.origin, "icon_waypoint_objective_general", "icon_regular");
  objective_setshowoncompass(id, 1);
  objective_setplayintro(id, 1);
  objective_setlabel(id, self.iconlabel);
  thread icon_update_visibility(id);
  self waittill(#"encounter_end");
  objidpoolmanager::returnobjectiveid(id);
  objective_delete(id);
}

function targetstart_reward(rewardstruct) {
  if(!isbrgamemode()) {
    return;
  }

  self waittill(#"encounter_end", success, successteam);

  if(!success) {
    return;
  }

  rewardobject = rewardspawn(rewardstruct);

  if(!isDefined(rewardobject)) {
    return;
  }

  if(isDefined(successteam)) {
    successplayers = [];
    otherplayers = [];

    foreach(guid, lasttime in self.playersinnotifyradius) {
      player = self.guidtoplayer[guid];

      if(!isDefined(player)) {
        continue;
      }

      if(player.team == successteam) {
        successplayers[successplayers.size] = player;
        continue;
      }

      otherplayers[otherplayers.size] = player;
    }

    thread rewardicon(rewardobject, "icon_waypoint_unlocked", successplayers);
    thread rewardicon(rewardobject, "icon_waypoint_locked", otherplayers);
    rewardobjectlock(rewardobject, successplayers, otherplayers);
    return;
  }

  showtoplayers = [];

  foreach(guid, lasttime in self.playersinnotifyradius) {
    player = self.guidtoplayer[guid];

    if(!isDefined(player)) {
      continue;
    }

    showtoplayers[showtoplayers.size] = player;
  }

  thread rewardicon(rewardobject, "icon_waypoint_unlocked", showtoplayers);
}

function targetstart_reward_prespawn(rewardstruct) {
  if(!isbrgamemode()) {
    return;
  }

  rewardobject = rewardspawn(rewardstruct);
  br_ai_encounters_util::disablescriptableplayeruseall(rewardobject);
  navobstacleid = createnavobstaclebybounds(rewardobject.origin, (30, 15, 10), rewardobject.angles);
  self waittill(#"encounter_end", success);
  destroynavobstacle(navobstacleid);

  if(isDefined(rewardobject)) {
    if(success) {
      br_ai_encounters_util::enablescriptableplayeruseall(rewardobject);
      rewardicon(rewardobject, "icon_waypoint_unlocked");
      return;
    }

    rewardobject freescriptable();
  }
}

function rewardspawn(rewardstruct, modifier) {
  rewardtype = rewardstruct.script_parameters;

  if(!isDefined(rewardtype)) {
    rewardtype = "brloot_killstreak_clusterstrike";
  }

  rewardobject = undefined;

  switch (rewardtype) {
    case #"hash_6a0ecbbfe8b1c8a5":
      spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(rewardstruct.origin + (0, 0, 0.1), rewardstruct.angles);
      rewardobject = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc(rewardtype, undefined, spawnoptions);
      break;
    default:
      assertmsg("<dev string:x2d6>" + rewardtype + "<dev string:xb4>");
      break;
  }

  if(isDefined(rewardobject)) {
    thread rewardobjectusewatch(rewardobject);
    thread rewardobjectcleanup(rewardobject);
  }

  return rewardobject;
}

function rewardobjectlock(rewardobject, unlockedplayers, lockedplayers) {
  rewardobjectsetusable(rewardobject, unlockedplayers);
  lock = spawn("script_model", rewardobject.origin + (0, 0, 30));
  lock setModel("tag_origin");
  lock makeusable();
  lock setHintString("MP/DOOR_USE_LOCK");
  lock setuseholdduration("duration_long");
  lock setusefov(15);
  lock setCursorHint("HINT_BUTTON");

  foreach(player in unlockedplayers) {
    lock disableplayeruse(player);
  }

  thread rewardobjectcleanup(lock);
  thread rewardobjectlockthink(lock, rewardobject);
}

function rewardobjectlockthink(lock, rewardobject) {
  self endon(#"hash_9264ecc324593ac9");
  lock waittill(#"trigger", player);
  part = rewardobject.scriptablename;
  br_pickups::lootused(rewardobject, part, "visible", player);
}

function rewardobjectusewatch(rewardobject) {
  self endon(#"hash_9264ecc324593ac9");

  while(isDefined(rewardobject)) {
    waitframe();
  }

  self notify(#"hash_9264ecc324593ac9");
}

function rewardobjectcleanup(rewardobject) {
  self waittill(#"hash_9264ecc324593ac9");

  if(isDefined(rewardobject)) {
    if(rewardobject isscriptable()) {
      rewardobject freescriptable();
      return;
    }

    rewardobject delete();
  }
}

function rewardobjectsetusable(rewardobject, var_33ca2b7d5466b35c) {
  br_ai_encounters_util::disablescriptableplayeruseall(rewardobject);

  foreach(player in var_33ca2b7d5466b35c) {
    rewardobject enablescriptableplayeruse(player);
  }
}

function rewardicon(rewardobject, iconshader, showtoplayers) {
  id = createrewardicon(rewardobject, iconshader);

  if(id < 0) {
    return;
  }

  if(isDefined(showtoplayers)) {
    foreach(player in showtoplayers) {
      objective_addclienttomask(id, player);
    }
  }

  thread rewardiconcleanup(id);
}

function createrewardicon(rewardobject, iconshader) {
  id = objidpoolmanager::requestobjectiveid();

  if(id >= 0) {
    objidpoolmanager::objective_add_objective(id, "current", rewardobject.origin + (0, 0, 50), iconshader, "icon_regular");
    objective_setshowoncompass(id, 1);
    objective_setplayintro(id, !self.norewardiconintro);
    objective_setlabel(id, "BR_AI_ENCOUNTERS/OBJ_LABEL_REWARD");
    objective_showtoplayersinmask(id);
    objective_removeallfrommask(id);
  }

  return id;
}

function rewardiconcleanup(id) {
  self waittill(#"hash_9264ecc324593ac9");
  objidpoolmanager::returnobjectiveid(id);
}

function icon_update_visibility(objid) {
  self endon(#"encounter_end");
  objective_showtoplayersinmask(objid);

  while(true) {
    objective_removeallfrommask(objid);

    foreach(guid, lasttime in self.playersinnotifyradius) {
      player = self.guidtoplayer[guid];

      if(isDefined(player)) {
        objective_addclienttomask(objid, player);
      }
    }

    self waittill(#"notify_list_changed");
  }
}

function spawn_agent(infostruct) {
  assert(self.usesai, "<dev string:x2ec>");
  agent = mp_agent::spawnnewagent(infostruct.aitype, infostruct.team, infostruct.origin, infostruct.angles);

  if(isDefined(agent)) {
    agent.recentkillcount = 0;
    agent.recentdefendcount = 0;
    agent.kills = 0;
    agent.deaths = 0;
    agent.pers["cur_kill_streak"] = 0;
    agent.pers["cur_death_streak"] = 0;
    agent.pers["cur_kill_streak_for_nuke"] = 0;
    agent weapon_utility::function_b6883e5e149bdb1f();
    agent.killedplayers = [];
    agent.guid = agent player::getuniqueid();
    agent.script_noteworthy = infostruct.script_noteworthy;
    agent.scripted_long_deaths = 0;
    agent.agentdamagefeedback = 1;
    self.agents[self.agents.size] = agent;
    thread watch_agent_death(agent);
  } else {
    function_517461a66dc721a5();

    assertmsg("<dev string:x321>" + br_ai_encounters_util::vartostring(infostruct.aitype) + "<dev string:x340>" + br_ai_encounters_util::vartostring(infostruct.team) + "<dev string:x348>" + br_ai_encounters_util::vartostring(infostruct.origin));
  }

  return agent;
}

function watch_agent_death(agent) {
  agent waittill(#"death");
  self.agents = arrayremove(self.agents, agent);
  self.agentskilled++;
  self notify(#"agent_killed");
}

function targetstart_spawntrigger(trigger) {
  while(true) {
    trigger waittill(#"trigger", player);

    if(isagent(player)) {
      continue;
    }

    break;
  }

  targets = trigger br_ai_encounters_util::get_targets();

  foreach(target in targets) {
    targetstart_spawner(target);
  }
}

function root_ecounterstart() {
  function_a61e8bcf61450006();

  thread root_inittargets();
  thread root_monitorplayers();
  thread root_failconditions();

  thread function_e57d306e2fad7665();
}

function root_getspawneraitype(spawner) {
  return spawner.name;
}

function root_inittargets() {
  self.iconlabel = "BR_AI_ENCOUNTERS/OBJ_LABEL_GENERIC";
  waittillframeend();
  targets = br_ai_encounters_util::get_targets();

  foreach(target in targets) {
    type = target.script_noteworthy;

    if(!isDefined(type)) {
      continue;
    }

    switch (type) {
      case #"hash_da19fcc268ff194f":
        thread targetstart_spawner(target);
        break;
      case #"hash_34ff250b650cb23":
        thread targetstart_spawntrigger(target);
        break;
      case #"hash_502e6f4e764c2750":
        thread targetstart_icon(target);
        break;
      case #"hash_25cf64aa9fe8e63a":
        thread targetstart_reward(target);
        break;
      case #"hash_a5b2891a35ef9337":
        thread targetstart_reward_prespawn(target);
        break;
      default:
        break;
    }
  }
}

function root_monitorplayers() {
  self endon(#"encounter_end");
  self.notifyradius = 7500;
  self.engagedradius = 2000;
  self.playersinnotifyradius = [];
  self.playersinengagedradius = [];
  self.guidtoplayer = [];
  waittillframeend();
  assert(self.notifyradius > self.engagedradius);
  notifyradiussqr = self.notifyradius * self.notifyradius;
  engagedradiussqr = self.engagedradius * self.engagedradius;
  var_77aa5cf69e60494d = 20;

  while(true) {
    currenttime = gettime();
    updatecount = 0;
    notifylistchanged = 0;
    engagedlistchanged = 0;

    for(i = 0; i < level.players.size; i++) {
      player = level.players[i];

      if(!isDefined(player)) {
        continue;
      }

      self.guidtoplayer[player.guid] = player;

      if(!isalive(player)) {
        if(isDefined(self.playersinnotifyradius[player.guid])) {
          notifylistchanged = 1;
          self.playersinnotifyradius[player.guid] = undefined;
        }

        if(isDefined(self.playersinengagedradius[player.guid])) {
          engagedlistchanged = 1;
          self.playersinengagedradius[player.guid] = undefined;
        }

        continue;
      }

      dist2dsqr = distance2dsquared(player.origin, self.origin);

      if(dist2dsqr <= notifyradiussqr) {
        if(!isDefined(self.playersinnotifyradius[player.guid])) {
          notifylistchanged = 1;
        }

        self.playersinnotifyradius[player.guid] = currenttime;
      } else {
        lasttime = self.playersinnotifyradius[player.guid];

        if(currenttime - lasttime > 2000) {
          notifylistchanged = 1;
          self.playersinnotifyradius[player.guid] = undefined;
        }
      }

      if(dist2dsqr <= engagedradiussqr) {
        if(!isDefined(self.playersinengagedradius[player.guid])) {
          engagedlistchanged = 1;
        }

        self.playersinengagedradius[player.guid] = currenttime;
      } else {
        lasttime = self.playersinengagedradius[player.guid];

        if(currenttime - lasttime > 2000) {
          engagedlistchanged = 1;
          self.playersinengagedradius[player.guid] = undefined;
        }
      }

      updatecount++;

      if(updatecount >= var_77aa5cf69e60494d) {
        wait 0.05;
        updatecount = 0;
      }
    }

    if(notifylistchanged) {
      self notify(#"notify_list_changed");
    }

    if(engagedlistchanged) {
      self notify(#"hash_8de1fe667bff7c68");
    }

    wait 0.05;
  }
}

function root_failconditions() {
  self.failconditionengagedradiustime = 90;
  waittillframeend();
  thread failcondition_noplayersinengagedradius(self.failconditionengagedradiustime);
  thread failcondition_outsidedangercircle();
}

function rootai_ecounterstart() {
  self.usesai = 1;
  self.func_getspawneraitype = &root_getspawneraitype;
  self.agentskilled = 0;
  self.agents = [];
}

function bank_ecounterstart() {
  self endon(#"encounter_end");

  function_a61e8bcf61450006();

  self.func_getspawneraitype = &bank_getspawneraitype;
  self.iconlabel = "BR_AI_ENCOUNTERS/OBJ_LABEL_BANK";
  thread alarm_sound_on();
  thread alarm_sound_off_encounter_end();
  thread vault_door_think();
  vol_01 = getEnt("bank_vol_01", #targetname);
  vol_01_upper = getEnt("bank_vol_01_upper", #targetname);
  level.wave1_enemies = [];
  var_8a4c691eb8acbf26 = utility::getStructArray("enemy_wave_01", "targetname");

  foreach(struct in var_8a4c691eb8acbf26) {
    newguy = targetstart_spawner(struct);

    if(newguy.script_noteworthy == "wave01_upper") {
      newguy setgoalvolumeauto(vol_01_upper);
      newguy.goalheight = 256;
    } else if(newguy.script_noteworthy == "wave01_lower") {
      newguy setgoalvolumeauto(vol_01);
    }

    level.wave1_enemies[level.wave1_enemies.size] = newguy;
  }

  overrun = getEnt("wave_01_overrun_trig", #targetname);
  waittill_trigger_or_dead(overrun, level.wave1_enemies, level.wave1_enemies.size - 3);
  level notify(#"spawn_wave2");
  vol_02 = getEnt("bank_vol_02", #targetname);
  wave2_enemies = [];
  wave2_guys = utility::getStructArray("enemy_wave_02", "targetname");

  foreach(guy in wave2_guys) {
    newguy = targetstart_spawner(guy);
    newguy setgoalvolumeauto(vol_02);
    wave2_enemies[wave2_enemies.size] = newguy;
  }

  foreach(enemy in level.wave1_enemies) {
    if(isalive(enemy)) {
      enemy setgoalvolumeauto(vol_02);
      wave2_enemies[wave2_enemies.size] = enemy;
    }
  }

  br_ai_encounters_util::waittill_dead(wave2_enemies, wave2_enemies.size);
  wait 0.5;
  self notify(#"open_vault");
  var_a5f24ec0f05713ef = [];
  jug = utility::getStruct("enemy_wave_03_boss", "targetname");
  jug_boss = targetstart_spawner(jug);
  jug_boss thread jug_behavior();
  var_a5f24ec0f05713ef[var_a5f24ec0f05713ef.size] = jug_boss;
  br_ai_encounters_util::waittill_dead(var_a5f24ec0f05713ef, var_a5f24ec0f05713ef.size);
  encounter_end(1);
}

function vault_door_open_wait() {
  self endon(#"encounter_end");
  self waittill(#"open_vault");
}

function vault_door_init(door) {
  if(door.init) {
    door.angles = door.start_angles;
    return;
  }

  door_clip = getEnt("vault_door_clip", #targetname);
  door_clip linkTo(door);
  door.start_angles = door.angles;
  door.init = 1;
}

function vault_door_think() {
  door = getEnt("vault_door", #targetname);
  vault_door_init(door);
  vault_door_open_wait();
  door thread vault_door_sound();
  door rotateby((0, 180, 0), 5);
}

function jug_behavior() {
  players = sortbydistance(level.players, self.origin);

  for(i = 0; i < players.size; i++) {
    player = players[i];

    if(isalive(player)) {
      self getenemyinfo(player);
      self setgoalentity(player);
      break;
    }
  }
}

function alarm_sound_on() {
  alarm_pos = getEntArray("bank_alarm_pos", #targetname);

  foreach(pos in alarm_pos) {
    pos playLoopSound("emt_alarm_bank_bell_lp");
  }
}

function alarm_sound_off() {
  alarm_pos = getEntArray("bank_alarm_pos", #targetname);

  foreach(pos in alarm_pos) {
    pos stoploopsound("emt_alarm_bank_bell_lp");
  }
}

function vault_door_sound() {
  distsqr = 4000000;

  foreach(player in level.players) {
    if(isalive(player)) {
      if(distancesquared(player.origin, self.origin) <= distsqr) {
        player playSound("cp_bank_vault_open");
      }
    }
  }
}

function waittill_trigger_or_dead(trigger, guys, num, timeoutlength) {
  struct = spawnStruct();
  struct endon(#"done");
  struct childthread _waittill_trigger(trigger);
  struct childthread _waittill_dead_notify_done(guys, num, timeoutlength);
  struct waittill(#"done");
}

function _waittill_dead_notify_done(guys, num, timeoutlength) {
  br_ai_encounters_util::waittill_dead(guys, num, timeoutlength);
  self notify(#"done");
}

function _waittill_trigger(trigger) {
  while(true) {
    trigger waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    break;
  }

  self notify(#"done");
}

function alarm_sound_off_encounter_end() {
  self waittill(#"encounter_end");
  alarm_sound_off();
}

function bank_getspawneraitype(spawner) {
  if(isDefined(spawner.script_noteworthy)) {
    switch (spawner.script_noteworthy) {
      case #"hash_9196025f8ae8e51e":
        return "actor_enemy_br_juggernaut";
      default:
        break;
    }
  }

  return "actor_enemy_br_base";
}

function airport_ecounterstart() {
  cargo_spawn = getEnt("ai_encounter_crate", #targetname);
  cargo_spawn movez(256, 0.05);
  wait 0.5;
  createnavobstaclebyent(cargo_spawn);
  trigger = getEnt("kickoff_airport_encounter", #targetname);
  trigger waittill(#"trigger", player);
  grenadeweapon = "smoke_grenade_mp";
  grenade_1 = magicgrenademanual(grenadeweapon, utility::getStruct("airport_smoke_toss_pos", "targetname").origin, anglesToForward(utility::getStruct("airport_smoke_toss_pos", "targetname").angles) * 400, 1);
  wait 0.1;
  grenade_2 = magicgrenademanual(grenadeweapon, utility::getStruct("airport_smoke_toss_pos_02", "targetname").origin, anglesToForward(utility::getStruct("airport_smoke_toss_pos_02", "targetname").angles) * 400, 1.3);
  grenade_3 = magicgrenademanual(grenadeweapon, utility::getStruct("airport_smoke_toss_pos_03", "targetname").origin, anglesToForward(utility::getStruct("airport_smoke_toss_pos_03", "targetname").angles) * 450, 2);
  vol_01 = getEnt("airport_vol_01", #targetname);
  wait 2;
  var_630a6f0c6be3065d = [];
  var_8a4c691eb8acbf26 = utility::getStructArray("airport_enemy_wave_01", "targetname");

  foreach(struct in var_8a4c691eb8acbf26) {
    newguy = targetstart_spawner(struct);
    newguy setgoalvolumeauto(vol_01);
    newguy thread airport_enemy_setup();
    var_630a6f0c6be3065d[var_630a6f0c6be3065d.size] = newguy;
  }

  br_ai_encounters_util::waittill_dead(var_630a6f0c6be3065d, var_630a6f0c6be3065d.size);
  encounter_end(1);
}

function airport_enemy_setup() {
  self.ignore_all = 1;
  wait randomfloatrange(1, 2);
  self.ignore_all = 0;
  self.accuracy = 0.01;
}

function truck_encounterstart() {
  self endon(#"encounter_end");
  self.func_getspawneraitype = &truck_getspawneraitype;
  self.iconlabel = "BR_AI_ENCOUNTERS/OBJ_LABEL_TRUCK";
  thread failcondition_noplayersinengagedradius(90);
  start_trigger = undefined;
  roll_door = undefined;
  var_51e7ff8a700e5109 = [];
  var_a5e5102e979e7049 = [];
  targets = br_ai_encounters_util::get_targets();

  foreach(target in targets) {
    type = target.script_noteworthy;

    if(!isDefined(type)) {
      continue;
    }

    switch (type) {
      case #"hash_4bc6c12fcdff02dc":
        start_trigger = target;
        break;
      case #"hash_954e5090b3c7b185":
        var_51e7ff8a700e5109[var_51e7ff8a700e5109.size] = target;
        break;
      case #"hash_48f45fbed0b294f3":
        roll_door = target;
        thread truck_roll_door_init(roll_door);
        break;
      case #"hash_3a455fee27335f03":
        var_a5e5102e979e7049[var_a5e5102e979e7049.size] = target;
        break;
      default:
        break;
    }
  }

  thread function_14cb60bfd730af07(roll_door);

  self.activedebuginfo["<dev string:x352>"] = "<dev string:x373>";

  while(true) {
    start_trigger waittill(#"trigger", player);

    if(isalive(player) && isPlayer(player)) {
      break;
    }
  }

  self.activedebuginfo["<dev string:x352>"] = undefined;

  destroynavobstacle(roll_door getentitynumber());
  truck_roll_door_open(roll_door);
  var_2795b37062aa5454 = [];

  foreach(guy in var_51e7ff8a700e5109) {
    newguy = targetstart_spawner(guy);
    var_2795b37062aa5454[var_2795b37062aa5454.size] = newguy;
  }

  br_ai_encounters_util::waittill_dead(var_2795b37062aa5454, var_2795b37062aa5454.size);
  encounter_end(1);
}

function truck_roll_door_init(door) {
  self endon(#"encounter_end");

  if(!door.init) {
    door.angle_ref = utility::getStruct(door.target, "targetname");

    if(!isDefined(door.angle_ref.angles)) {
      door.angle_ref.angles = (0, 0, 0);
    }

    door.start_origin = door.origin;
    door.start_angles = door.angles;
    door.init = 1;
    return;
  }

  door.origin = door.start_origin;
  door.angles = door.start_angles;
}

function truck_roll_door_open(roll_door) {
  roll_door rotatepitch(-90, 1);
  truck_roll_door_sound(roll_door);
  self notify(#"truck_roll_door_open");
}

function function_14cb60bfd730af07(roll_door) {
  self endon(#"truck_roll_door_open");
  self waittill(#"encounter_end", success);

  if(success) {
    truck_roll_door_open(roll_door);
  }
}

function truck_roll_door_sound(door) {
  distsqr = 1000000;

  foreach(player in level.players) {
    if(isalive(player)) {
      if(distancesquared(player.origin, door.origin) <= distsqr) {
        player playSound("cp_bank_gate_fall");
      }
    }
  }
}

function truck_getspawneraitype(spawner) {
  return "actor_enemy_br_base";
}

function crateguard_encounterstart() {
  self endon(#"encounter_end");
  self.func_getspawneraitype = &crateguard_getspawneraitype;
  self.iconlabel = "BR_AI_ENCOUNTERS/OBJ_LABEL_CRATE_GUARD";
  thread failcondition_noplayersinengagedradius(90);
  start_trigger = undefined;
  guard_boss_spawner = undefined;
  guard_spawners = [];
  targets = br_ai_encounters_util::get_targets();

  foreach(target in targets) {
    type = target.script_noteworthy;

    if(!isDefined(type)) {
      continue;
    }

    switch (type) {
      case #"hash_7df245010bdec44e":
        guard_spawners[guard_spawners.size] = target;
        break;
      case #"hash_96595d749aadbe62":
        assert(!isDefined(guard_boss_spawner));
        guard_boss_spawner = target;
        break;
      case #"hash_4bc6c12fcdff02dc":
        start_trigger = target;
        break;
      default:
        break;
    }
  }

  self.activedebuginfo["<dev string:x38d>"] = "<dev string:x3b3>";

  while(true) {
    start_trigger waittill(#"trigger", player);

    if(isalive(player) && isPlayer(player)) {
      break;
    }
  }

  self.activedebuginfo["<dev string:x38d>"] = undefined;

  crate_guard_enemies = [];

  foreach(struct in guard_spawners) {
    newguy = targetstart_spawner(struct);
    crate_guard_enemies[crate_guard_enemies.size] = newguy;
  }

  boss = targetstart_spawner(guard_boss_spawner);
  crate_guard_enemies[crate_guard_enemies.size] = boss;
  childthread crateguard_bosssetup(boss, crate_guard_enemies);
  br_ai_encounters_util::waittill_dead(crate_guard_enemies, crate_guard_enemies.size);
  encounter_end(1);
}

function crateguard_bosssetup(boss, guards) {
  boss.ignoreall = 1;
  everyone = guards;
  everyone[everyone.size] = boss;
  utility::waittill_any_ents_array(everyone, "death", "damage", "enemy");

  if(isDefined(boss)) {
    boss.ignoreall = 0;
  }
}

function crateguard_getspawneraitype(spawner) {
  if(spawner.script_noteworthy == "guard_boss") {
    return "actor_enemy_br_boss";
  }

  return "actor_enemy_br_base";
}

function smoking() {
  setup_anim_guy();
  self.deathstate = "animscripted";
  self.deathalias = "smoking_death";
  thread smoking_idle("smoking_idle");
  thread smoking_react("smoking_react");
  thread smoking_death("smoking_death");
}

function smoking_idle(animalias) {
  self endon(#"death");
  self endon(#"damage");
  thread ai_notetrack_loop("smoking");

  while(true) {
    smoking_idle_start("smoking_idle_start");
    utility::animscripted_single(animalias);
    smoking_idle_end("smoking_idle_end");
  }
}

function smoking_idle_start(animalias) {
  self endon(#"death");
  self endon(#"damage");
  utility::animscripted_single(animalias);
}

function smoking_idle_end(animalias) {
  self endon(#"death");
  self endon(#"damage");
  utility::animscripted_single(animalias);
}

function smoking_react(react_alias) {
  self endon(#"death");
  self waittill(#"damage");
  ai_smoking_cleanup();
  self.deathstate = undefined;
  self.deathalias = undefined;

  if(isDefined(self.idle_prop)) {
    self.idle_prop unlink();
    self.idle_prop physicslaunchserver(self.idle_prop.origin, (0, 0, -10));
    self.idle_prop = undefined;
  }

  utility::animscripted_single(react_alias);
  reset_guy(self);
}

function smoking_death(sanim) {
  self endon(#"damage");
  self waittill(#"death");
  ai_smoking_cleanup();
}

function ai_notehandler_smoking(note) {
  switch (note) {
    case #"hash_2d1403e602f082a4":
      playFXOnTag(level.g_effect["cigarette_unlit"], self, "tag_accessory_right");
      break;
    case #"hash_d582c3286e5c390f":
      playFXOnTag(level.g_effect["cigarette_lit"], self, "tag_accessory_right");
      stopFXOnTag(level.g_effect["cigarette_unlit"], self, "tag_accessory_right");
      playFX(level.g_effect["lighter_glow"], self gettagorigin("tag_accessory_right"));
      thread ai_smoking_blowsmoke();
      break;
    case #"hash_682ec8b49fe7aa12":
      stopFXOnTag(level.g_effect["cigarette_lit"], self, "tag_accessory_right");
      stopFXOnTag(level.g_effect["cigarette_unlit"], self, "tag_accessory_right");
      playFX(level.g_effect["cigarette_lit_toss"], self gettagorigin("tag_accessory_right"), anglesToForward(self gettagangles("tag_accessory_right")));
      break;
  }
}

function ai_smoking_blowsmoke() {
  self endon(#"smoking_end");
  self endon(#"death");
  self notify(#"hash_fb34440e7db2425a");
  self endon(#"hash_fb34440e7db2425a");
  self endon(#"damage");

  while(true) {
    playFX(level.g_effect["cigarette_smoke"], self getEye() - (0, 0, 2), anglesToForward(self gettagangles("tag_eye")));
    waittime = randomintrange(5, 8);
    wait waittime;
  }
}

function ai_smoking_cleanup() {
  self notify(#"smoking_end");
  self endon(#"death");

  if(utility::hastag(self.model, "tag_accessory_right")) {
    killfxontag(level.g_effect["cigarette_lit"], self, "tag_accessory_right");
    killfxontag(level.g_effect["cigarette_unlit"], self, "tag_accessory_right");
  }
}

function standing_cellphone(var_9b5c33ff95ab0bd = 0) {
  setup_anim_guy();
  self.deathstate = "animscripted";
  self.deathalias = "stand_cellphone_death";
  thread ai_notetrack_loop("standing_cellphone");
  standing_cellphone_anim("stand_cellphone_intro");

  if(var_9b5c33ff95ab0bd > 0) {
    standing_cellphone_loop("stand_cellphone_loop", var_9b5c33ff95ab0bd);
  }

  standing_cellphone_anim("stand_cellphone_exit");
}

function standing_cellphone_anim(animalias) {
  self endon(#"death");
  self endon(#"damage");
  utility::animscripted_single(animalias);
}

function standing_cellphone_loop(animalias, loops) {
  self endon(#"death");
  self endon(#"damage");
  utility::animscripted_loop_n_times(animalias, loops);
}

function ai_notehandler_cellphone(note) {
  self endon(#"death");
  self endon(#"damage");

  switch (note) {
    case #"hash_2d1403e602f082a4":
      self.idle_prop = animation::anim_link_tag_model("equipment_personal_smartphone_01", "tag_accessory_right");
      wait 2;
      break;
    case #"hash_682ec8b49fe7aa12":
      if(isDefined(self.idle_prop)) {
        self.idle_prop delete();
        self.idle_prop = undefined;
      }

      break;
  }
}

function setup_anim_guy() {
  self.playing_skit = 1;
}

function reset_guy(guy) {
  guy allowedstances("prone", "stand", "crouch");
  guy utility::animscripted_clear();
  guy setlookatentity();
  guy.headlook_enabled = 1;
  guy.disableautolookat = 0;
  guy.deathstate = undefined;
  guy.deathalias = undefined;
  guy.ignoreall = 0;
  guy.playing_skit = undefined;

  if(isDefined(self.anchor)) {
    self.anchor delete();
  }
}

function ai_notetrack_loop(skit) {
  self endon(#"death");
  self notify(#"hash_fb34440e7db2425a");
  self endon(#"hash_fb34440e7db2425a");
  self endon(#"damage");

  while(true) {
    self waittill(#"animscripted", notes);

    if(!isDefined(notes)) {
      notes = ["undefined"];
    }

    if(!isarray(notes)) {
      notes = [notes];
    }

    assert(isDefined(self.fnasm_handlenotetrack));

    foreach(note in notes) {
      if(skit == "smoking") {
        ai_notehandler_smoking(note);
        continue;
      }

      if(skit == "standing_cellphone") {
        ai_notehandler_cellphone(note);
      }
    }
  }
}

function test_ecounterstart() {
  function_a61e8bcf61450006();
}

function rootnonai_ecounterstart() {
  self.usesai = 0;
}

function dom_encounterstart() {
  function_a61e8bcf61450006();

  self.norewardiconintro = 1;
  self.engagedradius = 1500;
  domencounter_icons();
  trigger = undefined;
  targets = br_ai_encounters_util::get_targets();

  foreach(target in targets) {
    type = target.script_noteworthy;

    if(!isDefined(type)) {
      continue;
    }

    switch (type) {
      case #"hash_1b79c5d9e0f9886a":
        assert(!isDefined(trigger));
        radius = 315;
        height = 120;
        trigger = spawn("trigger_radius", target.origin, 0, int(radius), int(height));
        trigger.script_label = "_a";
        break;
      default:
        break;
    }
  }

  if(!isDefined(trigger)) {
    return;
  }

  level.setdomscriptablepartstatefunc = &domencounter_setdomscriptablepartstate;
  domflag = obj_dom::setupobjective(trigger);
  domflag.noscriptable = undefined;
  domflag.vfxnamemod = "_300";
  domflag.onuse = &domencounter_onuse;
  domflag.onuseupdate = &domencounter_onuseupdate;
  domflag.onenduse = &domencounter_onenduse;
  domflag gameobjects::setvisibleteam("any");
  domflag obj_dom::domflag_setneutral();
  level.flagcapturetime = getdvarint(@ "hash_ab50f58bb9979459", 30);
  domflag gameobjects::setusetime(level.flagcapturetime);
  domflag.encounterlocation = self;

  self.debugdomflag = domflag;

  thread encounterdeletedomgameobjectonend(domflag);
  thread icon_update_visibility(domflag.objidnum);
}

function encounterdeletedomgameobjectonend(domflag) {
  domflag endon(#"deleted");
  self waittill(#"encounter_end");

  foreach(vis in domflag.visuals) {
    vis delete();
  }

  if(isDefined(domflag.flagmodel)) {
    domflag.flagmodel delete();
  }

  if(isDefined(domflag.scriptable)) {
    domflag.scriptable delete();
  }

  if(isDefined(domflag.trigger)) {
    domflag.trigger delete();
    domflag.trigger = undefined;
  }

  domflag thread gameobjectreleaseid_delayed();
  domflag notify(#"deleted");
}

function gameobjectreleaseid_delayed() {
  wait 0.1;
  gameobjects::releaseid();
}

function domencounter_icons() {
  level.iconneutral = "waypoint_captureneutral_br";
  level.iconcapture = "waypoint_capture_br";
  level.icondefend = "waypoint_defend_br";
  level.icondefending = "waypoint_defending_br";
  level.iconcontested = "waypoint_contested_br";
  level.icontaking = "waypoint_taking_br";
  level.iconlosing = "waypoint_losing_br";
  _setdomencountericoninfo("icon_waypoint_dom_br", "neutral", "MP_INGAME_ONLY/OBJ_CAPTURE_CAPS", 0);
  _setdomencountericoninfo("waypoint_taking_br", "friendly", "MP_INGAME_ONLY/OBJ_TAKING_CAPS", 1);
  _setdomencountericoninfo("waypoint_capture_br", "enemy", "MP_INGAME_ONLY/OBJ_CAPTURE_CAPS", 0);
  _setdomencountericoninfo("waypoint_defend_br", "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", 0);
  _setdomencountericoninfo("waypoint_defending_br", "friendly", "MP_INGAME_ONLY/OBJ_DEFENDING_CAPS", 0);
  _setdomencountericoninfo("waypoint_blocking_br", "friendly", "MP_INGAME_ONLY/OBJ_BLOCKING_CAPS", 0);
  _setdomencountericoninfo("waypoint_blocked_br", "friendly", "MP_INGAME_ONLY/OBJ_BLOCKED_CAPS", 0);
  _setdomencountericoninfo("waypoint_losing_br", "enemy", "MP_INGAME_ONLY/OBJ_LOSING_CAPS", 1);
  _setdomencountericoninfo("waypoint_captureneutral_br", "neutral", "MP_INGAME_ONLY/OBJ_CAPTURE_CAPS", 0);
  _setdomencountericoninfo("waypoint_contested_br", "contest", "MP_INGAME_ONLY/OBJ_CONTESTED_CAPS", 1);
  _setdomencountericoninfo("waypoint_dom_target_br", "neutral", "MP_INGAME_ONLY/OBJ_TARGET_CAPS", 0);
  _setdomencountericoninfo("icon_waypoint_target_br", "neutral", "MP_INGAME_ONLY/OBJ_TARGET_CAPS", 0);
}

function _setdomencountericoninfo(name, colors, string, pulses) {
  level.waypointcolors[name] = colors;
  level.waypointbgtype[name] = 0;
  level.waypointstring[name] = string;
  level.waypointshader[name] = "icon_waypoint_dom_a";
  level.waypointpulses[name] = pulses;
}

function domencounter_onuseupdate(team, progress, change, capplayer) {
  if(progress > 0.05 && change && !self.didstatusnotify) {
    self.didstatusnotify = 1;
  }
}

function domencounter_onuse(credit_player) {
  self.encounterlocation encounter_end(1, credit_player.team);
}

function domencounter_onenduse(team, player, success) {
  obj_dom::dompoint_onuseend(team, player, success);
}

function domencounter_setdomscriptablepartstate(part, state, statemod) {
  switch (state) {
    case #"hash_1c39674e5b0de0f3":
    case #"hash_3699ac6c262c25ea":
    case #"hash_86bf1a776a7c4cbe":
      return 0;
    default:
      state = "using";

      if(isDefined(statemod)) {
        state += statemod;
      }

      self.scriptable setscriptablepartstate(part, state);

      if(part == "pulse") {
        self.scriptable setscriptablepartstate("flag", state);
      }

      return 1;
  }
}

function bombplant_encounterstart() {
  function_a61e8bcf61450006();
}

function extraction_encounterstart() {
  function_a61e8bcf61450006();

  iprintlnbold("EXTRACTION START");
  print("<dev string:x3cd>");
  targets = br_ai_encounters_util::get_targets();

  foreach(target in targets) {
    type = target.script_noteworthy;

    if(!isDefined(type)) {
      continue;
    }

    switch (type) {
      case #"hash_98ea57354948cbee":
        extraction_createescort(target);
        break;
      case #"hash_8d43150f19c69bd6":
        targetstart_extractiongoal(target);
        break;
      default:
        break;
    }
  }
}

function targetstart_extractiongoal(goalstruct) {
  if(!isbrgamemode()) {
    return;
  }

  goal = spawn("script_model", goalstruct.origin + (0, 0, 20));
  goal setModel("ctf_game_flag_east");
  self.goal = goal;
  goal.encounter = self;
}

function extraction_createescort(target) {
  escort = spawn("script_model", target.origin + (0, 0, 20));
  escort setModel("fullbody_usmc_ar");
  escort scriptmodelplayanim("sdr_cp_hostage_dropoff_ground_idle_pilot");
  escort scriptmodelpauseanim(1);
  escort makeusable();
  escort setCursorHint("HINT_NOICON");
  escort setuseholdduration("duration_medium");
  escort sethintrequiresholding(1);
  escort sethintdisplayfov(120);
  escort setusefov(120);
  escort setuserange(80);
  escort setHintString(&"mp/br_use_plunder_cache");
  escort setasgametypeobjective();
  escort show();
  escort.readytoextract = 0;
  escort thread extraction_escortthink();
  self.escort = escort;
  escort.encounter = self;
}

function extraction_escortthink() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", player);

    if(!self.readytoextract) {
      player extraction_playerpickupbody(self, player.team);
      continue;
    }

    thread extraction_attachfultonballoontoescort(player);
  }
}

function extraction_playerpickupbody(useent, team) {
  self endon(#"hash_ba52b812664b1c35");
  useent makeunusable();
  holdingbodyhud = hud_util::createfontstring("default", 1.5);
  holdingbodyhud hud_util::setpoint("CENTER", "CENTER", 0, 120);
  holdingbodyhud.label = &"mp/br_respawn_body";
  self.holdingbodyhud = holdingbodyhud;
  useent scriptmodelplayanim("sdr_cp_hostage_walk_hostage");
  useent linkTo(self, "j_clavicle_le", (0, 0, 0), (0, 0, 0));
  self allowads(0);
  self allowcrouch(0);
  self allowprone(0);
  self allowjump(0);
  br_respawn::playersetcarryteammates(1);

  while(!self stancebuttonPressed() || !self isonground()) {
    waitframe();
  }

  extraction_dropbody(useent, self, holdingbodyhud, team);
}

function extraction_dropbody(useent, playerholding, holdingbodyhud, team) {
  if(isDefined(playerholding)) {
    playerholding allowads(1);
    playerholding allowcrouch(1);
    playerholding allowprone(1);
    playerholding allowjump(1);
    br_respawn::playersetcarryteammates(0);
  }

  if(isDefined(holdingbodyhud)) {
    holdingbodyhud destroy();
  }

  if(useent islinked()) {
    useent unlink();
  }

  origin = undefined;

  if(isDefined(playerholding)) {
    useent.angles = playerholding.angles;
    origin = playerholding.origin;
    useent.origin = origin + (0, 0, 40);
  } else {
    origin = useent.origin;
    useent.origin = origin + (0, 0, 40);
  }

  useent scriptmodelplayanim("sdr_cp_hostage_dropoff_ground_idle_pilot");
  useent scriptmodelpauseanim(1);
  useent.origin = origin + (0, 0, 1);
  useent makeusable();

  if(useent extraction_checkescortradius()) {
    useent extraction_changeescortusefunction();
  }

  useent notify(#"hash_ba52b812664b1c35");
}

function extraction_checkescortradius(player) {
  println("<dev string:x3de>");

  if(distance2d(self.origin, self.encounter.goal.origin) < 100) {
    return 1;
  }

  return 0;
}

function extraction_changeescortusefunction() {
  self makeusable();
  self setCursorHint("HINT_NOICON");
  self setuseholdduration("duration_long");
  self sethintrequiresholding(1);
  self setHintString(&"mp/br_use_plunder_cache");
  self.readytoextract = 1;
}

function extraction_attachfultonballoontoescort(player) {
  print("<dev string:x3ed>");
  self.encounter encounter_end(1);
  self.encounter.goal delete();
  self delete();
}

function destruction_encounterstart() {
  function_a61e8bcf61450006();

  scriptables = getscriptablearray(self.target, #targetname);
  destroyobjects = [];

  foreach(scriptable in scriptables) {
    type = scriptable.script_noteworthy;

    if(!isDefined(type)) {
      continue;
    }

    switch (type) {
      case #"hash_145971eb70575f25":
        destroyobjects[destroyobjects.size] = scriptable;
        break;
      default:
        break;
    }
  }
}

function function_74aa0eb4c6c52725() {
  function_841b3c7627f3d30d("<dev string:x24>");
}

function function_f146f8d73fc64fba() {
  function_841b3c7627f3d30d("<dev string:x29>");
}

function function_a61e8bcf61450006() {
  function_841b3c7627f3d30d("<dev string:x53>");
}

function function_841b3c7627f3d30d(type) {
  selftype = self.debugtype;

  if(!isDefined(selftype)) {
    selftype = "<dev string:x3fd>";
  }

  assert(type == selftype, "<dev string:x409>" + type + "<dev string:x419>" + selftype + "<dev string:x42a>");
}

function function_8e305de2cc844ac3(reason) {
  self.failreason = reason;
}

function init_debug() {
  setdvarifuninitialized(@ "hash_a163377bb1005bf5", 0);
  setdvarifuninitialized(@ "hash_f14edbb0f6781ef7", 0);
  thread function_8c6161f4c7775018();
  thread function_f5a9da02a80cf425();
  thread function_f4113a0e4434a642();
  thread encounter_hud();
  thread encounter_devgui();
}

function function_8c6161f4c7775018() {
  function_74aa0eb4c6c52725();
  assert(-1);

  while(true) {
    setDvar(@ "hash_9c7e1cd61023c008", -2);

    while(getdvarint(@ "hash_9c7e1cd61023c008", -2) == -2) {
      wait 0.2;
    }

    forceindex = getdvarint(@ "hash_9c7e1cd61023c008", -2);

    if(forceindex == -1) {
      if(!self.alllocations.size) {
        continue;
      }

      sortedlocations = sortbydistance(self.alllocations, level.player.origin);
      forceindex = sortedlocations[0].debugindex;
    }

    forcelocation = self.alllocations[forceindex];
    encounter_start(forcelocation);
  }
}

function function_9683ce6becde576(dvarname, dvardefault, success) {
  function_74aa0eb4c6c52725();
  assert(dvardefault != -1);

  while(true) {
    setDvar(dvarname, dvardefault);

    while(getdvarint(dvarname, dvardefault) == dvardefault) {
      wait 0.2;
    }

    forceindex = getdvarint(dvarname, dvardefault);

    if(forceindex == -1) {
      if(!self.activelocations.size) {
        continue;
      }

      sortedlocations = sortbydistance(self.activelocations, level.player.origin);
      forceindex = sortedlocations[0].debugindex;
    }

    forcelocation = self.alllocations[forceindex];
    forcelocation encounter_end(success);
  }
}

function function_f5a9da02a80cf425() {
  thread function_9683ce6becde576(@ "hash_e4a17f4ad4db68f9", -2, 1);
}

function function_f4113a0e4434a642() {
  thread function_9683ce6becde576(@ "hash_ce1c94bf929657cc", -2, 0);
}

function encounter_hud() {
  setdvarifuninitialized(@ "hash_6f44f0cbecc66ade", 0);
  setdvarifuninitialized(@ "hash_42e40d8c0b9056bb", 10);

  while(!isDefined(level.player)) {
    waitframe();
  }

  x_pos = 10;
  y_pos = 170;

  while(true) {
    hudelems = [];

    while(!getdvarint(@ "hash_6f44f0cbecc66ade", 0)) {
      waitframe();
    }

    hudheader = function_8c0030000a648cca();
    hudheader.x = x_pos;
    hudheader.y = y_pos;
    hudheader setdevtext("<dev string:x42d>");

    while(getdvarint(@ "hash_6f44f0cbecc66ade", 0)) {
      maxprints = getdvarint(@ "hash_42e40d8c0b9056bb", 10);
      sortedlocations = sortbydistance(self.alllocations, level.player.origin);
      hudstrings = [];

      for(i = 0; i < sortedlocations.size && i < maxprints; i++) {
        loc = sortedlocations[i];
        str = string(loc.debugindex) + "<dev string:x43d>" + loc.name + "<dev string:x440>" + function_525e0eabf3de5b47(loc.state);

        if(loc.state != 1) {
          str += "<dev string:x440>" + function_1fa16f7996a1c3e2(loc);
        }

        hudstrings[hudstrings.size] = str;

        if(loc.state == 1) {
          strprefix = "<dev string:x444>";
          str = strprefix + "<dev string:x44b>" + loc.engagedradius + "<dev string:x45b>" + loc.playersinengagedradius.size;
          hudstrings[hudstrings.size] = str;
          str = strprefix + "<dev string:x468>" + loc.notifyradius + "<dev string:x45b>" + loc.playersinnotifyradius.size;
          hudstrings[hudstrings.size] = str;

          if(loc.usesai) {
            str = strprefix + "<dev string:x477>" + loc.agents.size + "<dev string:x486>" + loc.agentskilled;
            hudstrings[hudstrings.size] = str;
          }

          foreach(debugstring in loc.activedebuginfo) {
            str = strprefix + debugstring;
            hudstrings[hudstrings.size] = str;
          }
        }

        worldcolor = (1, 0, 0);

        if(loc.state == 1) {
          worldcolor = (0, 1, 0);
        }

        str3d = string(loc.debugindex);

        if(!i) {
          str3d += "<dev string:x491>";
        }

        print3d(loc.origin, str3d, worldcolor);
      }

      count = 0;
      anychange = 0;

      for(i = 0; i < hudstrings.size; i++) {
        str = hudstrings[i];

        if(!isDefined(hudelems[i])) {
          hudelems[i] = function_8c0030000a648cca();
        }

        if(!isDefined(hudelems[i])) {
          break;
        }

        anychange = anychange || str != hudelems[i].currenttext;
        hudelems[i].x = x_pos;
        hudelems[i].y = y_pos + 10 * (i + 1);
        count++;
      }

      if(anychange) {
        hudheader clearalltextafterhudelem();

        for(i = 0; i < count; i++) {
          hudelems[i] setdevtext(hudstrings[i]);
          hudelems[i].currenttext = hudstrings[i];
        }
      }

      if(count < hudelems.size) {
        for(i = hudelems.size - 1; i >= count; i--) {
          hudelems[i] destroy();
          hudelems[i] = undefined;
        }
      }

      waitframe();
    }

    foreach(hud in hudelems) {
      hud destroy();
    }

    hudheader destroy();
  }
}

function function_1fa16f7996a1c3e2(location) {
  var_7237854e3be197ca = function_a7517650616186a6(location.encounter);

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_7237854e3be197ca = location.failreason;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return "<dev string:x493>";
}

function function_a7517650616186a6(encounter) {
  if(isDefined(encounter.parentencounter)) {
    var_7237854e3be197ca = function_a7517650616186a6(encounter.parentencounter);

    if(isDefined(var_7237854e3be197ca)) {
      return var_7237854e3be197ca;
    }
  }

  return encounter.failreason;
}

function function_8c0030000a648cca() {
  fontelem = newhudelem();

  if(isDefined(fontelem)) {
    fontelem.elemtype = "<dev string:x4a2>";
    fontelem.font = "<dev string:x4a7>";
    fontelem.fontscale = 1.2;
    fontelem.basefontscale = fontelem.fontscale;
    fontelem.x = 0;
    fontelem.y = 0;
    fontelem.width = 0;
    fontelem.height = int(level.fontheight * fontelem.fontscale);
    fontelem.xoffset = 0;
    fontelem.yoffset = 0;
    fontelem.children = [];
    fontelem hud_util::setparent(level.uiparent);
    fontelem.hidden = 0;
    fontelem.aligny = "<dev string:x4af>";
    fontelem.alignx = "<dev string:x4b3>";
    fontelem.currenttext = "<dev string:x4b8>";
    fontelem setdevtext("<dev string:x4b8>");
  }

  return fontelem;
}

function function_525e0eabf3de5b47(state) {
  switch (state) {
    case 0:
      return "<dev string:x4be>";
    case 1:
      return "<dev string:x4c9>";
    case 2:
      return "<dev string:x4d4>";
    case 3:
      return "<dev string:x4e9>";
    default:
      return "<dev string:x4fd>";
  }
}

function encounter_devgui() {
  root = "<dev string:x505>";
  debughud = root + "<dev string:x520>";
  thread adddebugcommanddelayed(debughud + "<dev string:x52d>" + getxhashhexname(@ "hash_6f44f0cbecc66ade") + "<dev string:x539>");
  thread adddebugcommanddelayed(debughud + "<dev string:x53e>" + getxhashhexname(@ "hash_6f44f0cbecc66ade") + "<dev string:x54b>");
  debugai = root + "<dev string:x550>";
  thread adddebugcommanddelayed(debugai + "<dev string:x52d>" + getxhashhexname(@ "hash_f14edbb0f6781ef7") + "<dev string:x539>");
  thread adddebugcommanddelayed(debugai + "<dev string:x55c>" + getxhashhexname(@ "hash_f14edbb0f6781ef7") + "<dev string:x56d>");
  thread adddebugcommanddelayed(debugai + "<dev string:x572>" + getxhashhexname(@ "hash_f14edbb0f6781ef7") + "<dev string:x54b>");
  encounters = root + "<dev string:x57f>";
  encountersname = encounters + "<dev string:x58d>";
  _addlocation(encountersname, -1);

  foreach(i, loc in self.alllocations) {
    encountersname = encounters + loc.name + "<dev string:x599>" + i + "<dev string:x59b>" + i + "<dev string:x59e>";
    _addlocation(encountersname, i);
  }
}

function _addlocation(encountersname, index) {
  thread adddebugcommanddelayed(encountersname + "<dev string:x5a0>" + getxhashhexname(@ "hash_9c7e1cd61023c008") + "<dev string:x5af>" + index + "<dev string:x5b1>");
  thread adddebugcommanddelayed(encountersname + "<dev string:x5b4>" + getxhashhexname(@ "hash_e4a17f4ad4db68f9") + "<dev string:x5af>" + index + "<dev string:x5b1>");
  thread adddebugcommanddelayed(encountersname + "<dev string:x5cb>" + getxhashhexname(@ "hash_ce1c94bf929657cc") + "<dev string:x5af>" + index + "<dev string:x5b1>");
}

function adddebugcommanddelayed(cmd) {
  while(!isDefined(level.player)) {
    waitframe();
  }

  while(true) {
    if(!isDefined(level.var_e49cfab3144b6e50) || level.var_e49cfab3144b6e50 < gettime()) {
      level.var_e49cfab3144b6e50 = gettime();
      level.var_bb5ead57ea9e3ac0 = 0;
    }

    if(level.var_bb5ead57ea9e3ac0 < 3) {
      break;
    }

    wait 0.05;
  }

  level.var_bb5ead57ea9e3ac0++;
  adddebugcommand(cmd);
}

function function_e57d306e2fad7665() {
  self endon(#"encounter_end");
  waittillframeend();

  if(!self.usesai) {
    return;
  }

  while(true) {
    debug = getdvarint(@ "hash_f14edbb0f6781ef7", 0);

    if(debug) {
      foreach(agent in self.agents) {
        function_8ecfd626040cfbd3(agent, debug);
      }

      waitframe();
      continue;
    }

    wait 0.2;
  }
}

function function_8ecfd626040cfbd3(agent, debug) {
  enemy = agent.enemy;
  printorigin = agent.origin + (0, 0, 70);
  printdelta = (0, 0, -10);
  printscale = 1;

  if(isDefined(level.player)) {
    playerdist = distance(level.player.origin, agent.origin);
    printscale = math::remap(playerdist, 0, 2000, 0.5, 2);
    playerdir = anglesToForward(level.player.angles);
    enemydir = vectorNormalize(agent.origin - level.player.origin);
    enemydot = vectordot(playerdir, enemydir);
    zoomdot = 0.99;

    if(enemydot > zoomdot) {
      dotscale = math::remap(enemydot, zoomdot, 1, 1, 2);
      printscale *= dotscale;
    }

    printdelta *= printscale;
  }

  if(!isDefined(enemy)) {
    print3d(printorigin, "<dev string:x5df>", (1, 0, 0), 1, printscale);
    printorigin += printdelta;
  } else {
    lastseen = agent lastknowntime(enemy);
    var_b7abcc953526b345 = gettime() - lastseen;

    if(var_b7abcc953526b345 <= 50) {
      var_283c5c8ae3ee4b44 = (0, 1, 0);
    } else {
      var_283c5c8ae3ee4b44 = (1, 1, 0);
    }

    enemyname = enemy.name;

    if(!isDefined(enemyname)) {
      enemyname = "<dev string:x5e4>" + enemy getentitynumber();
    }

    var_31156ddf229a04e = int(var_b7abcc953526b345 / 100) / 10;
    print3d(printorigin, enemyname + "<dev string:x5ea>" + var_31156ddf229a04e + "<dev string:x5ed>", var_283c5c8ae3ee4b44, 1, printscale);
    printorigin += printdelta;
    lastorigin = agent lastknownpos(enemy);
    sphere(lastorigin, 16, var_283c5c8ae3ee4b44);

    if(debug > 1) {
      line(agent.origin, lastorigin, var_283c5c8ae3ee4b44);
    }
  }

  print3d(printorigin, "<dev string:x5f0>" + agent.health + "<dev string:x59e>" + agent.maxhealth, (1, 1, 1), 1, printscale);
  printorigin += printdelta;
}

function function_517461a66dc721a5() {
  time = gettime();

  foreach(agent in level.agentarray) {
    entnum = agent getentitynumber();
    agent_available_to_spawn_time = isDefined(level.agent_available_to_spawn_time) && time < level.agent_available_to_spawn_time[entnum];
    println(br_ai_encounters_util::vartostring(agent) + "<dev string:x5f3>" + br_ai_encounters_util::vartostring(agent.isactive) + "<dev string:x5ff>" + br_ai_encounters_util::vartostring(agent.var_2bae40517a1557df) + "<dev string:x61b>" + agent_available_to_spawn_time);
  }
}

# /