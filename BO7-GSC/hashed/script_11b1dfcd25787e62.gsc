/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_11b1dfcd25787e62.gsc
**********************************************/

#using script_14d76aa023628152;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_73b5bd3338b6bce4;
#using script_7b1e082b2533e255;
#using script_7fb36ba07573578a;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\objidpoolmanager;

#namespace ob_ally_guild_bot;

function private autoexec __init__system__() {
  system::register(#"sat_ob_ally_guild_bot", undefined, undefined, &post_main);
}

function private post_main() {
  devgui_init();
}

function function_5231a2c77cc8b4eb(ai_type, var_fbf1df48ead5af97) {
  if(!ai_type) {
    assertmsg("<dev string:x24>");
    return;
  }

  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  function_dae30526b3926999(var_fbf1df48ead5af97.var_8e48fe283e46f627);
  userdata = {
    #var_fbf1df48ead5af97: var_fbf1df48ead5af97, #owner: self
  };
  ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", var_fbf1df48ead5af97.var_b9fa94c5f61e9e39, &function_4abc67f473410cc4, userdata);
  ai_spawn_director::function_9893a28f1d682a28(var_fbf1df48ead5af97.var_b9fa94c5f61e9e39, ai_type, var_fbf1df48ead5af97.location, self.angles, 1, 0, 1, self.team);
  assert(!level callback::exists(#"on_ai_killed", &function_8c5e06ee1e60aeb7));
  level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
}

function private function_dae30526b3926999(var_fbf1df48ead5af97) {
  if(!level._effect[var_fbf1df48ead5af97.vfx]) {
    level._effect[var_fbf1df48ead5af97.vfx] = loadfxasset(var_fbf1df48ead5af97.vfx);
  }

  assert(level._effect[var_fbf1df48ead5af97.vfx], "<dev string:x69>");
}

function private function_8c5e06ee1e60aeb7(params) {
  if(params.einflictor.agent_type != #"sat_ob_ally_guild_bot") {
    return;
  }

  guild_bot = params.einflictor;

  if(guild_bot.currenttarget == params.victim && guild_bot.var_37fde8ee38ad094a == "update_combat_position") {
    guild_bot clearenemy();
    guild_bot asm_bb::bb_clearmeleetarget();
    guild_bot clearbtgoal(3);
    guild_bot setgoalpos(guild_bot.origin);
    guild_bot.var_37fde8ee38ad094a = undefined;
  }
}

function function_943d8dd3946c8611(var_fbf1df48ead5af97, guild_bot) {
  if(var_fbf1df48ead5af97.smeansofdeath == "MOD_MELEE" && guild_bot && guild_bot.var_521ed6bcb7ebcbb0) {
    function_f1a6418a70c1740b(guild_bot);
  }
}

function private function_f1a6418a70c1740b(guild_bot) {
  var_61d9131ec4a85277 = guild_bot.var_521ed6bcb7ebcbb0;

  if(getdvarint(@ "hash_212654c94e942179", 0)) {
    sphere(guild_bot.origin, var_61d9131ec4a85277.var_8798ee0eb1388ac1, (1, 0, 0), 1, 30);
  }

  var_1236ba7549a336ec = guild_bot gettagorigin("j_wrist_ri");
  playFX(var_61d9131ec4a85277.var_22056020fa2f5751, var_1236ba7549a336ec);
  var_892fe0140557dda1 = guild_bot function_48718e476f3c6a7(guild_bot.origin, var_61d9131ec4a85277.var_8798ee0eb1388ac1);

  if(var_892fe0140557dda1.size < var_61d9131ec4a85277.var_258b7dc6c1bbbd92) {
    return;
  }

  attack_origin = var_61d9131ec4a85277.var_a0e3497b50010602 ? var_1236ba7549a336ec : guild_bot.origin;

  if(getdvarint(@ "hash_212654c94e942179", 0)) {
    sphere(attack_origin, var_61d9131ec4a85277.var_cf032c972bb45fc9, (0, 0, 1), 1, 30);
  }

  var_f2fb9e2e65d1d6d6 = guild_bot function_48718e476f3c6a7(attack_origin, var_61d9131ec4a85277.var_cf032c972bb45fc9);

  foreach(agent in var_f2fb9e2e65d1d6d6) {
    if(!agent zombie_knockdown::function_19d6107cb6bdff5c()) {
      agent zombie_knockdown::function_6fc167d4a3590991(attack_origin, var_61d9131ec4a85277.var_d4a6f3298c9a4e6a, var_61d9131ec4a85277.var_c23d4e1ed4973bda);
    }

    if(agent != self) {
      agent dodamage(var_61d9131ec4a85277.var_5e481a9aec869f8a, attack_origin, guild_bot.owner, guild_bot, "MOD_PROJECTILE_SPLASH");
    }
  }
}

function private function_48718e476f3c6a7(origin, radius) {
  var_867e6d3c28e16267 = [];
  var_ce6d2397a480b9a0 = getaiarrayinradius(origin, radius);

  foreach(agent in var_ce6d2397a480b9a0) {
    if(!isalive(agent) || agent.team == self.team) {
      continue;
    }

    var_867e6d3c28e16267[var_867e6d3c28e16267.size] = agent;
  }

  return var_867e6d3c28e16267;
}

function private function_4abc67f473410cc4(groupid, userdata, guild_bot, var_6d63bc1fea0a37c2) {
  owner = userdata.owner;
  var_fbf1df48ead5af97 = userdata.var_fbf1df48ead5af97;
  guild_bot.owner = owner;
  guild_bot.team = owner.team;
  owner.var_5d43f71a2b52b91e = guild_bot;
  guild_bot zombie_utils::function_c2cee1190760989c(owner);
  guild_bot.distances = var_fbf1df48ead5af97.distances;
  guild_bot.var_1809c320c93a7a39 = var_fbf1df48ead5af97.cooldowns;
  guild_bot.var_8dbe0f7ca9374e84 = var_fbf1df48ead5af97.var_8dbe0f7ca9374e84;
  guild_bot.var_611078ba810d865a = var_fbf1df48ead5af97.var_611078ba810d865a;
  guild_bot.var_f6f934adb2ca08fd = [];
  guild_bot.var_1a5070ee6c87d726 = var_fbf1df48ead5af97.var_1a5070ee6c87d726;
  guild_bot.var_62eb9a798fdb4b6c = var_fbf1df48ead5af97.var_62eb9a798fdb4b6c;
  guild_bot.var_789cb6b6be71394b = var_fbf1df48ead5af97.var_789cb6b6be71394b;
  guild_bot.dontmeleeme = 0;
  guild_bot.lookfordoorsalongpath = 1;
  guild_bot.dontattackme = 0;
  guild_bot.newenemyreaction = 0;
  guild_bot.forcenewenemyreaction = 0;
  guild_bot.dontsyncmelee = 1;
  guild_bot.var_f804f723ca248cee = 1;
  guild_bot val::set(#"sat_ob_ally_guild_bot", "disallow_stun", 1);
  guild_bot val::set(#"sat_ob_ally_guild_bot", "disallow_slow", 1);
  guild_bot val::set(#"sat_ob_ally_guild_bot", "disallow_knockdown", 1);
  guild_bot pushplayer(1);
  guild_bot setcanusecover(0);
  guild_bot disableexecutionvictim();
  guild_bot ai::disable_long_death();
  guild_bot function_a56384645868237a(var_fbf1df48ead5af97.var_3d14a40ab1fee5ff, var_fbf1df48ead5af97.var_c2e52c96e4b7b6c1);
  guild_bot function_2b5ee02bcceec4cf(var_fbf1df48ead5af97.var_3d14a40ab1fee5ff, var_fbf1df48ead5af97.var_c2e52c96e4b7b6c1);
  guild_bot namespace_488984dcc21b0ec::setup();
  guild_bot thread function_5af8dfb87e340bf3(var_fbf1df48ead5af97);
  weapon = guild_bot.weapon;
  userdata.weaponname = isxhashasset(weapon) ? weapon : isstring(weapon) ? getxhashasset(weapon) : weapon.basenamehash;
  guild_bot callback::add("killed_body_cloned", &function_7054cbfc2446423c, userdata);
  guild_bot[[var_fbf1df48ead5af97.var_cc9837556404bb83]](owner);
  guild_bot callback::add(#"on_ai_killed", &function_2c5153c38516e2bf);

  guild_bot thread function_f8d34429b70a241c();

  owner callback::callback("spawn_ally_guild_bot", {
    #guild_bot: guild_bot
  });
}

function private function_2c5153c38516e2bf(params) {
  if(self.var_e862e750bff7c7bd) {
    objective_delete(self.var_e862e750bff7c7bd);
  }

  if(self.var_90d7a1100df2c968) {
    objective_delete(self.var_90d7a1100df2c968);
  }
}

function private function_5af8dfb87e340bf3(var_fbf1df48ead5af97) {
  var_277919b855165467 = var_fbf1df48ead5af97.var_277919b855165467;

  if(var_277919b855165467) {
    msg = utility::waittill_notify_or_timeout_return("death", var_277919b855165467);

    if(msg != "timeout") {
      return;
    }
  }

  var_433472bbefd17963 = var_fbf1df48ead5af97.distances["perfect_awareness_zone"];
  var_b14dd6caf530c293 = var_fbf1df48ead5af97.distances["update_combat_max_vertical_distance"];
  var_26167559fe0ea1c4 = spawn("noent_volume_trigger_radius", self.origin, 0, var_433472bbefd17963, var_b14dd6caf530c293);
  self function_23741795e43fc95c(var_26167559fe0ea1c4);

  while(true) {
    var_26167559fe0ea1c4.origin = self.origin;
    msg = utility::waittill_notify_or_timeout_return("death", 3);

    if(msg != "timeout") {
      break;
    }
  }

  var_26167559fe0ea1c4 delete();
}

function private function_a56384645868237a(var_3d14a40ab1fee5ff, var_c2e52c96e4b7b6c1) {
  self.var_e862e750bff7c7bd = function_6ae004ca2f6fdaca(var_3d14a40ab1fee5ff, var_c2e52c96e4b7b6c1, 255, 255, 0);
  objidpoolmanager::objective_playermask_addshowplayer(self.var_e862e750bff7c7bd, self.owner);
}

function private function_2b5ee02bcceec4cf(var_3d14a40ab1fee5ff, var_c2e52c96e4b7b6c1) {
  self.var_90d7a1100df2c968 = function_6ae004ca2f6fdaca(var_3d14a40ab1fee5ff, var_c2e52c96e4b7b6c1, 0, 128, 255);
  var_538c0694c880e740 = self.owner squad_utility::getsquadmembers();

  foreach(member in var_538c0694c880e740) {
    if(member != self.owner) {
      objidpoolmanager::objective_playermask_addshowplayer(self.var_90d7a1100df2c968, member);
    }
  }
}

function private function_6ae004ca2f6fdaca(var_3d14a40ab1fee5ff, var_c2e52c96e4b7b6c1, var_2d76031cce57d636, var_2d75f81cce57be05, var_2d75f31cce57b306) {
  objective_id = objidpoolmanager::requestobjectiveid(0);
  objidpoolmanager::objective_add_objective(objective_id, "current", self.origin, var_3d14a40ab1fee5ff, "icon_regular");
  objidpoolmanager::update_objective_onentity(objective_id, self);
  objidpoolmanager::objective_playermask_hidefromall(objective_id);
  objidpoolmanager::function_373aaf492aabde6f(objective_id, var_2d76031cce57d636, var_2d75f81cce57be05, var_2d75f31cce57b306, 1);
  objidpoolmanager::objective_showdistance(objective_id, 0);
  function_771fb62e0d43ad8(objective_id, var_c2e52c96e4b7b6c1);
  objective_setbackground(objective_id, 1);
  objective_setzoffset(objective_id, 90);
  return objective_id;
}

function private function_f8d34429b70a241c() {
  self endon(#"death");

  while(true) {
    if(self.desireddistance && getdvarint(@ "hash_173b29302edadd92", 0)) {
      color = function_2e1a4374bf60df12(self.var_37fde8ee38ad094a);
      sphere(self.owner.origin, self.desireddistance, color, 1, 1);
    }

    waitframe();
  }
}

function private function_2e1a4374bf60df12(action) {
  if(action == "<dev string:x96>") {
    return (0, 1, 0);
  } else if(action == "<dev string:xa3>") {
    return (1, 0, 0);
  } else if(action == "<dev string:xb7>") {
    return (0, 0, 1);
  }

  return (1, 1, 0);
}

function private function_7054cbfc2446423c(var_fbf1df48ead5af97, userdata) {
  var_fbf1df48ead5af97.body endon(#"death");
  thread function_6444c206404141a2(var_fbf1df48ead5af97, userdata);
}

function private function_6444c206404141a2(var_fbf1df48ead5af97, userdata) {
  var_8e48fe283e46f627 = userdata.var_fbf1df48ead5af97.var_8e48fe283e46f627;

  if(var_8e48fe283e46f627.delay) {
    wait var_8e48fe283e46f627.delay;
  }

  explode(userdata);

  if(var_fbf1df48ead5af97.body) {
    var_fbf1df48ead5af97.body delete();
  }

  if(userdata.owner) {
    userdata.owner notify(#"hash_baf3d7fbb356c375");
  }
}

function private explode(userdata) {
  var_8e48fe283e46f627 = userdata.var_fbf1df48ead5af97.var_8e48fe283e46f627;

  if(getdvarint(@ "hash_6867572c73313f8b", 0)) {
    sphere(self.origin, var_8e48fe283e46f627.radius, (1, 0, 0), 1, 30);
  }

  earthquake(var_8e48fe283e46f627.var_1488d5b0b0d8e0ea, var_8e48fe283e46f627.var_b7b08bd246ebbb38, self.origin, var_8e48fe283e46f627.radius);
  weaponname = userdata.weaponname;
  enemy_ai = function_48718e476f3c6a7(self.origin, var_8e48fe283e46f627.radius);

  foreach(enemy in enemy_ai) {
    enemy dodamage(var_8e48fe283e46f627.damage, self.origin, userdata.owner, undefined, "MOD_EXPLOSIVE", weaponname, "torso_upper");
  }

  self.var_c0b2e8ebae7fced0 = &function_d49326ad58d3e5d;
  self.owner = userdata.owner;
  self radiusdamage(self.origin, var_8e48fe283e46f627.radius, var_8e48fe283e46f627.damage, 1, self, "MOD_MELEE", "<explicitweaponnone>", 1);
  self.var_c0b2e8ebae7fced0 = undefined;
  self.owner = undefined;
  playFX(level._effect[var_8e48fe283e46f627.vfx], self.origin);
  playsoundatpos(self.origin + (0, 0, 5), #"exp_guild_bot_death");
}

function private function_d49326ad58d3e5d(vehicle) {
  if(self.owner player_utility::function_cb195d25060312a(vehicle)) {
    return true;
  }

  if(self.owner player_utility::function_36e9830807a5007(vehicle)) {
    return true;
  }

  if(self.owner player_utility::function_452d7021e128ff08(vehicle)) {
    return true;
  }

  return false;
}

function private function_62f38dc947f4d41c(move_speed) {
  self notify(#"hash_dbbd67aabff665f2");
  self endon(#"hash_dbbd67aabff665f2");
  self endon(#"death");
  self.var_a664be1845232ab1 = 0;
  self aisetdesiredspeed(move_speed);

  if(getdvarint(@ "hash_c1ee37c6ff2f74ee", 0)) {
    sphere(self.targetpos, 10, (0, 1, 1), 0, 150);
  }

  self setbtgoalpos(3, self.targetpos);
  msg = utility::waittill_any_return("bt_goal", "bad_path");
  function_e0b5b175b652b472(msg);
  self.var_a664be1845232ab1 = 1;
}

function private function_e0b5b175b652b472(msg) {
  if(msg == "bad_path") {
    if(self.var_9f6875fc5c737914) {
      thread function_83da3205e9b1478(90);
    }

    if(self.var_4339493427dae5a6) {
      self.var_4a1ef5432da98876 = 1;
      function_aecc0da25e92826f(self.var_37fde8ee38ad094a);
    }
  }
}

function private function_aecc0da25e92826f(var_40829265aee4392d) {
  self.var_f6f934adb2ca08fd[var_40829265aee4392d] = 0;
}

function function_e2243c429d437918(target, distancefromplayer) {
  var_15be0a02a972604d = vectorNormalize(target.origin - self.origin);
  targetorigin = target.origin + (var_15be0a02a972604d[0] * -1, var_15be0a02a972604d[1] * -1, 0) * distancefromplayer;
  safeorigin = self getclosestreachablepointonnavmesh(targetorigin, 0);
  maxdist = squared(1200);

  if(!isDefined(safeorigin) || distance2dsquared(safeorigin, target.origin) > maxdist) {
    safeorigin = getclosestpointonnavmesh(targetorigin, self, undefined, undefined, 0);

    if(!isDefined(safeorigin) || distance2dsquared(safeorigin, target.origin) > maxdist) {
      safeorigin = undefined;
    }
  }

  if(isDefined(safeorigin)) {
    safeorigin = getgroundposition(safeorigin, 15);
  }

  return safeorigin;
}

function private function_c778e9f85a0eaa96(var_40829265aee4392d) {
  if(var_40829265aee4392d == "wander") {
    self enabletraversals(0);
    return;
  }

  self enabletraversals(1);
}

function private function_1148d3732c44422c(var_40829265aee4392d) {
  if(var_40829265aee4392d == "revive_teammate") {
    self.ignoreall = 1;
  }
}

function function_2302933c94ec30b2(taskid, var_40829265aee4392d) {
  assert(self.owner, "<dev string:xc7>");
  self.currenttarget = get_target_ent(var_40829265aee4392d);

  if(!self.currenttarget) {
    return anim.failure;
  }

  self.desireddistance = self.distances[var_40829265aee4392d];

  if(self.desireddistance) {
    self.desireddistance -= 10;
  }

  self.targetpos = get_target_pos(var_40829265aee4392d);

  if(!self.targetpos) {
    return anim.failure;
  }

  self.var_9f6875fc5c737914 = function_323b5a2cd0532883(var_40829265aee4392d);
  self.var_4339493427dae5a6 = function_ca010c958e2007f5(var_40829265aee4392d);
  self.var_37fde8ee38ad094a = var_40829265aee4392d;
  self.desireddistance = self.distances[var_40829265aee4392d];

  if(self.desireddistance) {
    self.desireddistance -= 10;
  }

  self.var_f6f934adb2ca08fd[var_40829265aee4392d] = gettime();
  function_c778e9f85a0eaa96(var_40829265aee4392d);
  function_1148d3732c44422c(var_40829265aee4392d);
  return anim.success;
}

function private get_target_ent(var_40829265aee4392d) {
  if(var_40829265aee4392d == "update_combat_position") {
    return self.enemy;
  }

  if(var_40829265aee4392d == "revive_teammate") {
    return self.revivetarget;
  }

  return self.owner;
}

function private function_323b5a2cd0532883(var_40829265aee4392d) {
  return var_40829265aee4392d == "follow_owner" || var_40829265aee4392d == "revive_teammate";
}

function private function_ca010c958e2007f5(var_40829265aee4392d) {
  return var_40829265aee4392d == "wander";
}

function private get_target_pos(var_40829265aee4392d) {
  if(var_40829265aee4392d == "wander") {
    return function_4ac209e5f1f28a8f();
  }

  if(var_40829265aee4392d == "update_combat_position") {
    return function_8e12c79774fb8b44(self.enemy);
  }

  return function_e2243c429d437918(self.currenttarget, self.desireddistance);
}

function AllyGuildBot_MoveToTarget(taskid, move_speed) {
  assert(self.currenttarget, "<dev string:xfb>");
  assert(self.targetpos, "<dev string:x135>");
  assert(move_speed, "<dev string:x16b>");
  thread function_62f38dc947f4d41c(move_speed);
  return anim.success;
}

function AllyGuildBot_IsTargetInRange(taskid, target_type) {
  assert(self.currenttarget, "<dev string:x1a2>");

  if(function_873deba0df916e7f(self.currenttarget, target_type)) {
    return anim.success;
  }

  return anim.failure;
}

function private function_873deba0df916e7f(target, target_type) {
  distances = self.distances[target_type];
  return distancesquared(self.origin, target.origin) < squared(distances);
}

function function_c0a851f02d9a1b39(taskid) {
  assert(self.owner, "<dev string:x1df>");

  if(!self.var_3adbf1c2d9e6bf57 && function_13e505dd35914cc(self.owner, "follow_owner")) {
    return 2;
  }

  return 0;
}

function private function_99cf5fc7edf323a2() {
  foreach(door in level.exfildoors.var_ae6c2f1d694981e5) {
    vtol = door.var_ac36fadb480eab6f;

    if(vtol && vtol namespace_ed94c354d65a3f09::function_a8ed7f4bb436e7a0(self)) {
      return true;
    }
  }

  return false;
}

function private function_13e505dd35914cc(target, key) {
  if(!getdvarint(@ "hash_d5ec93f6f0503ac", 1)) {
    return false;
  }

  if(target function_99cf5fc7edf323a2()) {
    return false;
  }

  if(function_b70cfe4ef7ebd5a8(key)) {
    return false;
  }

  if(self.var_37fde8ee38ad094a == "revive_teammate" || self.var_37fde8ee38ad094a == "update_combat_position") {
    return false;
  }

  if(target.laststandreviveent) {
    return false;
  }

  if(function_873deba0df916e7f(self.owner, key)) {
    return false;
  }

  var_48a32ace6d80a93e = self.distances[key] - 10;
  position = function_e2243c429d437918(target, var_48a32ace6d80a93e);

  if(!isDefined(position)) {
    return false;
  }

  if(distancesquared(self.origin, position) < squared(200)) {
    return false;
  }

  return true;
}

function AllyGuildBot_CanCombat(taskid) {
  if(!getdvarint(@ "hash_f86b7c82dd78c7b5", 1)) {
    return anim.failure;
  }

  if(self.var_37fde8ee38ad094a == "revive_teammate") {
    return anim.failure;
  }

  if(!self.enemy) {
    return anim.failure;
  }

  if(self.enemy.immune) {
    self clearenemy();
    return anim.failure;
  }

  if(!self canshootenemy()) {
    return anim.failure;
  }

  return anim.success;
}

function function_94f490e3bd94a0f4(taskid) {
  if(!getdvarint(@ "hash_e50e118eb90a83bd", 1)) {
    return 0;
  }

  if(function_b70cfe4ef7ebd5a8("update_combat_position")) {
    return 0;
  }

  if(self.var_37fde8ee38ad094a == "update_combat_position") {
    return 0;
  }

  if(!self.enemy) {
    return 0;
  }

  if(self canshootenemy()) {
    return 0;
  }

  if(self.enemy != self.var_1c3497d519561530) {
    self.var_1c3497d519561530 = self.enemy;
    self.var_bb547cf0e9818979 = gettime();
  }

  if(gettime() - self.var_bb547cf0e9818979 > self.var_611078ba810d865a) {
    self.var_1c3497d519561530 = undefined;
    self.var_bb547cf0e9818979 = 0;
    return 3;
  }

  return 0;
}

function private function_8e12c79774fb8b44(enemy) {
  var_789c7307bf230467 = self.distances["update_combat_max_horizontal_distance"];
  var_e94c499876caa455 = self.distances["update_combat_max_vertical_distance"];
  distance_to_target = self.distances["update_combat_target_offset"];
  newlocation = function_c8bb944124742167(enemy.origin, distance_to_target, distance_to_target + 10);

  if(!newlocation) {
    return;
  }

  var_62e932568fd2d303 = distance2dsquared(self.owner.origin, newlocation);

  if(var_62e932568fd2d303 > squared(var_789c7307bf230467)) {
    return;
  }

  var_ef44e9f025e66a19 = squared(newlocation[2] - self.owner.origin[2]);

  if(var_ef44e9f025e66a19 > squared(var_e94c499876caa455)) {
    return;
  }

  return newlocation;
}

function function_68fe63a4f602aee9(taskid) {
  assert(self.owner, "<dev string:x215>");

  if(self.var_3adbf1c2d9e6bf57 && function_13e505dd35914cc(self.owner, "follow_owner_combat")) {
    return 2;
  }

  return 0;
}

function function_cec1c729f8eb9a1f(taskid) {
  assert(self.owner, "<dev string:x251>");

  if(function_f2e7c97cd003cf8a(self.owner)) {
    return 4;
  }

  return 0;
}

function private function_50a004eb44ace11f(position, mindistance, maxdistance) {
  horizontaldist = distance2d(position, self.owner.origin);
  return horizontaldist >= mindistance && horizontaldist <= maxdistance;
}

function private function_fa53938a8d6aa41(position, maxdistance) {
  verticaldist = abs(position[2] - self.owner.origin[2]);
  return verticaldist <= maxdistance;
}

function private function_f2e7c97cd003cf8a(target) {
  if(!getdvarint(@ "hash_f2aef4ed6ae6865a", 1)) {
    return false;
  }

  owner = self.owner;

  if(self.var_cbd9cd09720bb3f4) {
    return false;
  }

  if(!function_2fdb646423d9a593(owner)) {
    return false;
  }

  if(function_50a004eb44ace11f(self.origin, 0, self.distances["horizontal_teleport"]) && function_fa53938a8d6aa41(self.origin, self.distances["vertical_teleport"])) {
    return false;
  }

  return true;
}

function private function_2fdb646423d9a593(owner) {
  if(owner vehicle::is_in_vehicle()) {
    return false;
  }

  if(owner iswingsuitdeployed() || owner isparachutedeployed() || !owner isonground()) {
    return false;
  }

  if(self isonladder() || self ismantling()) {
    return false;
  }

  return true;
}

function AllyGuildBot_TeleportToOwner(taskid) {
  thread function_83da3205e9b1478(self.distances["post_teleport_distance"]);
  return anim.success;
}

function private function_83da3205e9b1478(var_12c07c6a7293a4ee) {
  self notify(#"hash_6bf82e66696ff069");
  self endon(#"hash_6bf82e66696ff069");
  assert(var_12c07c6a7293a4ee, "<dev string:x290>");
  self endon(#"death");

  if(!function_2fdb646423d9a593(self.owner)) {
    return;
  }

  position = function_e2243c429d437918(self.owner, var_12c07c6a7293a4ee);

  if(!isDefined(position)) {
    return;
  }

  self.var_cbd9cd09720bb3f4 = 1;
  self setscriptablepartstate("teleport", "fade_out");
  wait 1;

  if(function_2fdb646423d9a593(self.owner)) {
    self forceteleport(position, self.owner.angles);
    self setbtgoalpos(3, self.origin);
    self setgoalpos(self.origin);
  }

  self setscriptablepartstate("teleport", "fade_in");
  wait 1;
  self.var_cbd9cd09720bb3f4 = 0;
}

function function_6247656309b531d5(taskid) {
  assert(self.owner, "<dev string:x2ce>");

  if(function_98a748aeee33cce0(self.owner)) {
    return true;
  }

  return false;
}

function private function_98a748aeee33cce0(target) {
  if(!getdvarint(@ "hash_1de6c185e20d67c0", 1)) {
    return false;
  }

  if(self.var_a664be1845232ab1 == 0 || self.var_cbd9cd09720bb3f4) {
    return false;
  }

  if(function_b70cfe4ef7ebd5a8("wander")) {
    return false;
  }

  if(self.enemy && self canshootenemy()) {
    return false;
  }

  return true;
}

function private function_b70cfe4ef7ebd5a8(var_40829265aee4392d) {
  var_f06558546078aa5d = isDefined(self.var_f6f934adb2ca08fd[var_40829265aee4392d]) && self.var_1809c320c93a7a39[var_40829265aee4392d];

  if(var_f06558546078aa5d && gettime() < self.var_f6f934adb2ca08fd[var_40829265aee4392d] + self.var_1809c320c93a7a39[var_40829265aee4392d]) {
    return true;
  }

  return false;
}

function private function_4ac209e5f1f28a8f() {
  var_12c6f4d13d2e515e = self.var_4a1ef5432da98876 ? function_20792934c8db414(self.origin) : function_20792934c8db414(self.owner.origin);
  self.var_4a1ef5432da98876 = 0;
  return var_12c6f4d13d2e515e;
}

function private function_20792934c8db414(searchorigin) {
  traceoffset = (0, 0, 30);
  overridecontents = trace::create_contents(0, 1, 1, 1);

  for(i = 0; i < 10; i++) {
    var_639794d3fec083a5 = function_c8bb944124742167(searchorigin, self.var_8dbe0f7ca9374e84.radius_min, self.var_8dbe0f7ca9374e84.radius_max);

    if(!var_639794d3fec083a5) {
      continue;
    }

    if(getdvarint(@ "hash_36b061ec5dc316f", 0)) {
      sphere(searchorigin, self.var_8dbe0f7ca9374e84.radius_min, (1, 1, 0), 1, 150);
      sphere(searchorigin, self.var_8dbe0f7ca9374e84.radius_max, (0, 0, 1), 1, 150);
    }

    if(distancesquared(self.origin, var_639794d3fec083a5) < squared(self.var_8dbe0f7ca9374e84.var_4f8595de83e2cfef)) {
      continue;
    }

    result = trace::ray_trace(searchorigin + traceoffset, var_639794d3fec083a5 + traceoffset, [self], overridecontents);

    if(result["fraction"] < 0.95) {
      continue;
    }

    return var_639794d3fec083a5;
  }
}

function private function_c8bb944124742167(center, minradius, maxradius) {
  angle = randomfloat(360);
  distance = randomfloatrange(minradius, maxradius);
  xoffset = distance * cos(angle);
  yoffset = distance * sin(angle);
  var_639794d3fec083a5 = (center[0] + xoffset, center[1] + yoffset, center[2]);
  navpos = getclosestpointonnavmesh(var_639794d3fec083a5, self, undefined, undefined, 0);

  if(!navpos) {
    return;
  }

  return getgroundposition(navpos, 15);
}

function function_fbdbf3ce26198bdf(params) {
  if(!isPlayer(self)) {
    return;
  }

  player = params.player;
  guild_bot = player.var_5f2e8944b4640169;

  if(!guild_bot) {
    return;
  }

  var_b14bd20e8a7f1358 = player calloutmarkerping_getEnt(params.pingindex);

  if(var_b14bd20e8a7f1358) {
    if(var_b14bd20e8a7f1358.origin && !guild_bot function_14052c16a2a5aeb(var_b14bd20e8a7f1358.origin)) {
      return;
    }

    if(function_8d71bf0179d9d9c7(var_b14bd20e8a7f1358, guild_bot.team)) {
      guild_bot function_3953751a50269d5a(var_b14bd20e8a7f1358);
      guild_bot thread function_7b90ab28d46a585(var_b14bd20e8a7f1358);
    }
  }
}

function private function_8d71bf0179d9d9c7(var_b14bd20e8a7f1358, var_9e6128776178f7c5) {
  if(isai(var_b14bd20e8a7f1358)) {
    return (var_b14bd20e8a7f1358.team != var_9e6128776178f7c5 && isalive(var_b14bd20e8a7f1358));
  }

  if(var_b14bd20e8a7f1358 vehicle::is_vehicle()) {
    return (isDefined(var_b14bd20e8a7f1358.team) && var_b14bd20e8a7f1358.team != var_9e6128776178f7c5 && !var_b14bd20e8a7f1358 vehicle::is_destroyed());
  }

  return false;
}

function private function_7b90ab28d46a585(victim) {
  self endon(#"death");
  victim waittill(#"death");
  function_275c1fdf83748df1(victim);
}

function function_81d22b5715e4cb21(params) {
  player = params.player;
  guild_bot = player.var_5f2e8944b4640169;

  if(!guild_bot) {
    return;
  }

  var_b14bd20e8a7f1358 = player calloutmarkerping_getEnt(params.pingindex);

  if(var_b14bd20e8a7f1358 && (isai(var_b14bd20e8a7f1358) || var_b14bd20e8a7f1358 vehicle::is_vehicle())) {
    guild_bot function_275c1fdf83748df1(var_b14bd20e8a7f1358);
  }
}

function private function_14052c16a2a5aeb(pos) {
  if(!pos) {
    return false;
  }

  if(!getclosestpointonnavmesh(pos, self)) {
    return false;
  }

  var_bec44795d0c748bc = self.distances["ping_range"];

  if(var_bec44795d0c748bc > 0 && distancesquared(self.origin, pos) > squared(var_bec44795d0c748bc)) {
    return false;
  }

  return true;
}

function private function_3953751a50269d5a(target) {
  if(!isDefined(self.var_69cc3badcd37e4b7)) {
    self.var_69cc3badcd37e4b7 = [];
  }

  self.var_69cc3badcd37e4b7[self.var_69cc3badcd37e4b7.size] = target;
  zombie_utils::function_943c4490a2b966c8(target, "guildbot_ping", 999);
}

function private function_275c1fdf83748df1(target) {
  zombie_utils::function_943c4490a2b966c8(target, "guildbot_ping", 0);
  self.var_69cc3badcd37e4b7 = arrayremove(self.var_69cc3badcd37e4b7, target);

  if(self.var_69cc3badcd37e4b7.size > 0) {
    next_target = self.var_69cc3badcd37e4b7[self.var_69cc3badcd37e4b7.size - 1];
    zombie_utils::function_943c4490a2b966c8(next_target);
  }
}

function destroy() {
  assert(level callback::exists(#"on_ai_killed", &function_8c5e06ee1e60aeb7));
  level callback::remove(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
  guild_bot = self.var_5d43f71a2b52b91e;

  if(guild_bot.var_a79a3caca4ed8bd2) {
    guild_bot waittill(#"hash_cdbab395271e83a6");
  }

  guild_bot kill();
}

function devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x304>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x334>", "<dev string:x343>", &function_22533f08b0dc0c39, 1, 100);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x357>", "<dev string:x366>", &function_caf095894afcfc6d, 1, 101);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x37a>", "<dev string:x399>", &function_881e77a426d3fac, 1, 102);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3bd>", "<dev string:x3cc>", &function_5fc8f54b9bb8aee4, 1, 103);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e0>", "<dev string:x3f1>", &function_b68e23654e478237, 1, 104);
  devgui::function_77df7fe7dd273e10();
}

function private function_22533f08b0dc0c39() {
  devgui::function_3f8a26ec96988e80("<dev string:x407>", @ "hash_d5ec93f6f0503ac");
}

function private function_caf095894afcfc6d() {
  devgui::function_3f8a26ec96988e80("<dev string:x423>", @ "hash_1de6c185e20d67c0");
}

function private function_881e77a426d3fac() {
  devgui::function_3f8a26ec96988e80("<dev string:x43f>", @ "hash_e50e118eb90a83bd");
}

function private function_5fc8f54b9bb8aee4() {
  devgui::function_3f8a26ec96988e80("<dev string:x46b>", @ "hash_f86b7c82dd78c7b5");
}

function private function_b68e23654e478237() {
  devgui::function_3f8a26ec96988e80("<dev string:x487>", @ "hash_f2aef4ed6ae6865a");
}

# /