/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66a15b717418650a.gsc
**********************************************/

#using script_6276e85e5a96fa38;

#namespace namespace_e66958b802aa4fc3;

function function_ca3149966da05d3d() {
  self notify(#"hash_9fce7ad6395722c2");
  self endon(#"hash_9fce7ad6395722c2");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self.tactical_goals = [];
  self.tactical_goal_in_action_thread = 0;

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    if(self.tactical_goals.size > 0 && !bots_util::bot_is_remote_or_linked()) {
      new_goal = self.tactical_goals[0];

      if(!isDefined(new_goal.abort)) {
        self notify(#"start_tactical_goal");

        if(isDefined(new_goal.start_thread)) {
          self[[new_goal.start_thread]](new_goal);
        }

        childthread watch_goal_aborted(new_goal);
        goal_type = "tactical";

        if(isDefined(new_goal.goal_type)) {
          goal_type = new_goal.goal_type;
        }

        if(new_goal.clear_prev_goal) {
          self botclearscriptgoal();
        }

        self botsetscriptgoal(new_goal.goal_position, new_goal.goal_radius, goal_type, new_goal.goal_yaw);

        if(isDefined(new_goal.objective_radius)) {
          self botsetobjectiveradius(new_goal.objective_radius);
        }

        if(isDefined(new_goal.short_term_goal)) {
          self botsetshorttermgoal(new_goal.short_term_goal);
        }

        result = bots_util::bot_waittill_goal_or_fail(undefined, "stop_tactical_goal");
        self notify(#"hash_b8ad01b33c92c445");

        if(result == "goal") {
          if(isDefined(new_goal.action_thread)) {
            self.tactical_goal_in_action_thread = 1;
            self[[new_goal.action_thread]](new_goal);
            self.tactical_goal_in_action_thread = 0;
          }
        }

        if(result != "script_goal_changed") {
          self botclearscriptgoal();
        }

        if(isDefined(new_goal.end_thread)) {
          self[[new_goal.end_thread]](new_goal);
        }
      }

      self.tactical_goals = arrayremove(self.tactical_goals, new_goal);
    }

    wait 0.05;
  }
}

function watch_goal_aborted(goal) {
  self endon(#"stop_tactical_goal");
  self endon(#"hash_b8ad01b33c92c445");
  wait 0.05;

  while(true) {
    if(isDefined(goal.abort) || isDefined(goal.should_abort) && self[[goal.should_abort]](goal)) {
      self notify(#"stop_tactical_goal");
    }

    wait 0.05;
  }
}

function function_c26e2e035338c78e(type, goal_position, priority, extra_params) {
  new_goal = spawnStruct();
  new_goal.type = type;
  new_goal.goal_position = goal_position;

  if(isDefined(self.only_allowable_tactical_goals)) {
    if(!arraycontains(self.only_allowable_tactical_goals, type)) {
      return;
    }
  }

  assert(priority >= 0 && priority <= 100);
  new_goal.priority = priority;
  new_goal.object = extra_params.object;
  new_goal.goal_type = extra_params.script_goal_type;
  new_goal.goal_yaw = extra_params.script_goal_yaw;
  new_goal.goal_radius = 0;

  if(isDefined(extra_params.script_goal_radius)) {
    new_goal.goal_radius = extra_params.script_goal_radius;
  }

  new_goal.start_thread = extra_params.start_thread;
  new_goal.end_thread = extra_params.end_thread;
  new_goal.should_abort = extra_params.should_abort;
  new_goal.action_thread = extra_params.action_thread;
  new_goal.objective_radius = extra_params.objective_radius;
  new_goal.short_term_goal = extra_params.short_term_goal;
  new_goal.optional_params = extra_params.optional_params;
  new_goal.clear_prev_goal = extra_params.clear_prev_goal;

  for(position_to_add = 0; position_to_add < self.tactical_goals.size; position_to_add++) {
    if(new_goal.priority > self.tactical_goals[position_to_add].priority) {
      break;
    }
  }

  for(i = self.tactical_goals.size - 1; i >= position_to_add; i--) {
    self.tactical_goals[i + 1] = self.tactical_goals[i];
  }

  self.tactical_goals[position_to_add] = new_goal;
}

function function_e2d58af2fcf2c5c8(goal_type, object) {
  if(!isDefined(self.tactical_goals)) {
    return 0;
  }

  if(isDefined(goal_type)) {
    foreach(goal in self.tactical_goals) {
      if(goal.type == goal_type) {
        if(isDefined(object) && isDefined(goal.object)) {
          return (goal.object == object);
        }

        return 1;
      }
    }

    return 0;
  }

  return self.tactical_goals.size > 0;
}

function function_a133b1b29a15f51d(goal_type) {
  goals = [];

  if(isDefined(self.tactical_goals)) {
    foreach(goal in self.tactical_goals) {
      if(!goal.abort && goal.type == goal_type) {
        goals[goals.size] = goal;
      }
    }
  }

  return goals;
}

function function_aa5538686842c98e(goal_type, object) {
  assert(isDefined(goal_type));

  if(!isDefined(self.tactical_goals)) {
    return;
  }

  foreach(goal in self.tactical_goals) {
    if(goal.type == goal_type) {
      if(isDefined(object)) {
        if(goal.object == object) {
          goal.abort = 1;
        }

        continue;
      }

      goal.abort = 1;
    }
  }
}

function function_6ab459801c25cc59() {
  self.only_allowable_tactical_goals[0] = "map_interactive_object";

  foreach(goal in self.tactical_goals) {
    if(goal.type != "map_interactive_object") {
      goal.abort = 1;
    }
  }
}

function function_cc25551f45595708() {
  self.only_allowable_tactical_goals = undefined;
}