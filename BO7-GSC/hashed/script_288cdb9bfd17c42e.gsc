/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_288cdb9bfd17c42e.gsc
**********************************************/

#using script_2105f331571342b9;
#using script_6dabfc832d68f8f6;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_util;

#namespace namespace_e087ba58b0fd5293;

function main() {
  setup_callbacks();
  function_5e475946b42034fd();
}

function function_5e475946b42034fd() {}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_dmz_think;
  autopilot::initialize(undefined, undefined, ["bot_dmz_think", "clear_script_goal_on"]);
}

function bot_dmz_think() {
  self notify(#"bot_dmz_think");
  self endon(#"bot_dmz_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  thread ammo_manager();
  thread function_ffe528427db91c7c();
  self switchtoweapon("none");
  self botsetflag("ignore_script_weapon", 1);
  namespace_c54aa8935cdfac9f::bot_set_personality("run_and_gun");

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    var_9fa56814dde86103 = function_42417e2034012f97();

    if(!var_9fa56814dde86103) {
      self[[self.personality_update_function]]();
    }

    wait 0.05;
  }
}

function function_ffe528427db91c7c() {
  self endon(#"death_or_disconnect");
  var_f80130e05418b367 = 300;
  last_enemy = undefined;

  for(var_c9ff83d29193a974 = undefined; true; var_c9ff83d29193a974 = var_8a20006695b9536f) {
    wait 1;

    if(!isalive(self.enemy)) {
      last_enemy = undefined;
      continue;
    }

    var_8a20006695b9536f = gettime() / 1000;

    if(last_enemy == self.enemy) {
      var_50c9cccb5f704436 = var_8a20006695b9536f - var_c9ff83d29193a974;
      var_b3768b2d74d4fe9f = var_50c9cccb5f704436 > var_f80130e05418b367;
      assert(!var_b3768b2d74d4fe9f, "<dev string:x24>" + self.enemy.classname);
      continue;
    }

    last_enemy = self.enemy;
  }
}

function function_42417e2034012f97() {
  var_b9253130eab8994c = 5;
  current_time = gettime();

  if(self.var_a1edfce3daf9ab7c && (current_time - self.var_a1edfce3daf9ab7c) / 1000 > var_b9253130eab8994c) {
    return isDefined(self.missionref);
  }

  self.var_661d7731400a8470 = current_time;

  if(!self.missionref) {
    newmission = function_4d8feaed0d95fb8f();

    if(!newmission) {
      self botclearscriptgoal();
      return false;
    }

    self.missionref = newmission mission_manager::get_unique_id();
    self.var_d2d271756f568edb = undefined;
  }

  var_d2d271756f568edb = mission_manager::function_e2ce609663d2664e(mission_manager::function_4d8feaed0d95fb8f());

  if(var_d2d271756f568edb != self.var_d2d271756f568edb) {
    self.var_d2d271756f568edb = var_d2d271756f568edb;
    self.var_475029babecc55a8 = current_time;
    self.mission_objective = undefined;
  }

  current_objective = get_objective(self.var_d2d271756f568edb);

  if(!current_objective) {
    self.missionref = undefined;
    return true;
  } else if(current_objective != self.mission_objective) {
    self.mission_objective = current_objective;
    function_655e1bfbf8176632(self.mission_objective.origin, self.mission_objective.radius);
  }

  timeout = 240;
  var_95c7920e440592ec = (current_time - self.var_475029babecc55a8) / 1000;

  if(var_95c7920e440592ec > timeout) {
    self.missionref = undefined;
  }

  return true;
}

function private function_655e1bfbf8176632(goal_pos, radius) {
  self botclearscriptgoal();
  waitframe();
  var_42019a3e38f28320 = self getclosestreachablepointonnavmesh(goal_pos);
  optional_params["override_goal_type"] = "objective";
  optional_params["dont_leave_goal_during_combat"] = 1;
  namespace_14346d439f44a158::function_e344d6483dcddd0(var_42019a3e38f28320, radius, optional_params);
}

function private function_c82ab0a7eec014db(a, b) {
  return a.distance < b.distance;
}

function private is_objective_active(objective) {
  return objective.teams[self.team].active || objective.teams[0].active;
}

function private get_objective(step) {
  foreach(objective in step mission_manager::function_4d8feaed0d95fb8f().objectives) {
    if(is_objective_active(objective)) {
      return objective;
    }
  }
}

function private function_4d8feaed0d95fb8f() {
  var_6ad6e45750821f50 = [];

  foreach(mission in level.missionmanager.missions) {
    step = mission_manager::function_e2ce609663d2664e(mission);

    if(step.origin) {
      missionstruct = spawnStruct();
      missionstruct.data = mission;
      missionstruct.distance = distance(self.origin, step.origin);
      var_6ad6e45750821f50[var_6ad6e45750821f50.size] = missionstruct;
    }
  }

  if(var_6ad6e45750821f50.size == 0) {
    return;
  }

  var_6ad6e45750821f50 = arraysort(var_6ad6e45750821f50, undefined, &function_c82ab0a7eec014db);
  var_375b101d4c037254 = int(min(var_6ad6e45750821f50.size, 5));
  mission = var_6ad6e45750821f50[getarraykey(var_6ad6e45750821f50, randomint(var_375b101d4c037254))];
  return mission.data;
}

function ammo_manager() {
  self endon(#"death_or_disconnect");

  while(true) {
    weapon_list = self getweaponslistprimaries();

    foreach(weapon in weapon_list) {
      if(self getweaponammostock(weapon) < weaponclipsize(weapon)) {
        self setweaponammostock(weapon, weaponclipsize(weapon));
      }
    }

    wait 0.1;
  }
}