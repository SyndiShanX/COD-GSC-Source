/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_169d47bdecd29782.gsc
**********************************************/

#using script_7540b06028fffa17;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_56c17948148b183f;

function function_5ffc0a348e13e444() {}

function go_to_node(nodes, optional_arrived_at_node_func, start_moving_func, var_de12859d74b25526) {
  if(!isDefined(nodes)) {
    nodes = [];

    if(isDefined(self.target)) {
      nodes = get_target_goals(self.target);
    }

    if(nodes.size == 0) {
      self notify(#"reached_path_end");
      return;
    }
  } else if(!isarray(nodes)) {
    nodes = [nodes];
  }

  go_to_node_internal(nodes, optional_arrived_at_node_func, start_moving_func, var_de12859d74b25526);
}

function go_to_node_internal(node, optional_arrived_at_node_func, start_moving_func, var_de12859d74b25526) {
  self notify(#"stop_going_to_node");
  self endon(#"stop_going_to_node");
  self endon(#"death");
  self endon(#"hash_1432c75a80e7fb47");

  if(!isarray(node)) {
    node = [node];
  }

  if(isDefined(var_de12859d74b25526)) {
    startnode = var_de12859d74b25526;
  } else {
    startnode = node[0];
  }

  thread go_to_node_end();
  usingpatharray = 0;
  patharray = undefined;
  self.interactionplayed = undefined;

  for(;;) {
    if(!usingpatharray) {
      if(isDefined(level.var_3006591fbfed978c)) {
        node = [[level.var_3006591fbfed978c]](node);
      } else {
        node = get_least_used_from_array(node);
      }

      self.patharraystartnode = startnode;
      patharray = get_path_array(node, startnode);
      self.patharray = patharray;
      self.patharrayindex = -1;

      if(patharray.size > 1) {
        usingpatharray = 1;
      }
    }

    self.currentnode = node;

    if(isDefined(node.interaction) && (!isDefined(node.interactionid) || !function_e0737745ca681ec7(node.interactionid))) {
      angles = node.angles;

      if(!isDefined(angles)) {
        angles = (0, 0, 0);
      }

      interactiontoks = strtok(node.interaction, "+");
      interaction = utility::array_random(interactiontoks);
      node.interactionid = spawninteraction(interaction, node.origin, angles);
      self.customarrivalangles = angles;
    }

    if(usingpatharray) {
      node = patharray[patharray.size - 1];
      go_through_patharray(patharray, optional_arrived_at_node_func, start_moving_func);
      patharray = undefined;
      usingpatharray = 0;
    } else {
      node_fields_pre_goal(node);

      if(isDefined(self.stealth)) {
        callbacks::stealth_call("go_to_node_wait", &go_to_node_set_goal, node);
      } else {
        go_to_node_set_goal(node);
        self waittill(#"goal");
      }
    }

    node notify(#"trigger", self);
    node_fields_after_goal(node, optional_arrived_at_node_func);
    interactionid = self getinteractionid();

    if(isDefined(interactionid)) {
      self waittill(#"bseq_user_deleted");
    } else if(!isDefined(node.interactionid) && !isDefined(node.interaction)) {
      node utility::script_delay();
    }

    if(isDefined(node.script_flag_wait)) {
      utility::flag_wait(node.script_flag_wait);
    }

    if(isDefined(node.script_flag_waitopen)) {
      utility::flag_waitopen(node.script_flag_waitopen);
    }

    if(isDefined(node.script_ent_flag_wait)) {
      utility::ent_flag_wait(node.script_ent_flag_wait);
    }

    if(isDefined(node.var_8a58f20e06232412)) {
      utility::function_adae3a467e19ce3(node.var_8a58f20e06232412);
    }

    node utility::script_wait();
    node_fields_after_goal_and_wait(node, start_moving_func);

    if(!isDefined(node.target)) {
      break;
    }

    nextnode_array = get_target_goals(node.target);

    if(!nextnode_array.size) {
      break;
    }

    node = nextnode_array;
  }

  self notify(#"reached_path_end");

  if(isDefined(self.script_forcegoal)) {
    return;
  }

  volume = self getgoalvolume();

  if(isDefined(volume)) {
    self setgoalvolumeauto(volume, volume ai::get_cover_volume_forward());
    return;
  }

  self.goalradius = level.default_goalradius;
}

function go_through_patharray(patharray, optional_arrived_at_node_func, start_moving_func) {
  self setgoalpath(patharray);

  foreach(index, tempnode in patharray) {
    node_fields_pre_goal(tempnode);

    if(index == 0) {
      while(self.arriving) {
        waitframe();
      }
    }

    if(isDefined(tempnode.interaction) && (!isDefined(tempnode.interactionid) || !function_e0737745ca681ec7(tempnode.interactionid))) {
      angles = tempnode.angles;

      if(!isDefined(angles)) {
        angles = (0, 0, 0);
      }

      interactiontoks = strtok(tempnode.interaction, "+");
      interaction = utility::array_random(interactiontoks);
      tempnode.interactionid = spawninteraction(interaction, tempnode.origin, angles);
      self.customarrivalangles = angles;
    }

    patharrayindex = waittill_subgoal();
    self.patharrayindex = patharrayindex;

    if(isDefined(self.patharray) && !isDefined(self.patharrayindex)) {
      self.patharrayindex = self.patharray.size - 1;
    }

    if(index == patharray.size - 1) {
      self waittill(#"goal");
      break;
    }

    tempnode notify(#"trigger", self);
    function_9a951138b78ca0c5(tempnode, optional_arrived_at_node_func);
    node_fields_after_goal_and_wait(tempnode, start_moving_func);
  }
}

function function_9a951138b78ca0c5(node, optional_arrived_at_node_func) {
  node_fields_after_goal(node, optional_arrived_at_node_func, 1);
}

function node_fields_after_goal(node, optional_arrived_at_node_func, var_2ff5ed490a9bec5f) {
  if(isDefined(self.stealth)) {
    callbacks::stealth_call("go_to_node_arrive", &go_to_node_set_goal, node);
  }

  if(!var_2ff5ed490a9bec5f) {
    if(isDefined(node.interactionid) || isDefined(node.interaction)) {
      node utility::script_delay();
      ai::go_to_interaction(&go_to_node_set_goal, node);
    } else {
      go_to_node_set_goal();
      self waittill(#"goal");
    }
  }

  if(isDefined(optional_arrived_at_node_func)) {
    [[optional_arrived_at_node_func]](node);
  }

  if(isDefined(self.var_4daa980d2a82ebd4)) {
    [[self.var_4daa980d2a82ebd4]](node);
  }

  if(isDefined(node.script_flag_set)) {
    utility::flag_set(node.script_flag_set);
  }

  if(isDefined(node.script_ent_flag_set)) {
    utility::ent_flag_set(node.script_ent_flag_set);
  }

  if(isDefined(node.script_ent_flag_clear)) {
    utility::ent_flag_clear(node.script_ent_flag_clear);
  }

  if(isDefined(node.script_flag_clear)) {
    utility::flag_clear(node.script_flag_clear);
  }

  if(isDefined(node.var_cdcf18f42118e6ac)) {
    ai::function_4aca9a055eaa9c89(node.var_cdcf18f42118e6ac);
  }

  if(targets_and_uses_turret(node)) {
    return 1;
  }
}

function ai_delete_when_out_of_sight(ai_array, fdist) {
  if(!isDefined(ai_array)) {
    return;
  }

  var_3f2bb9b43f8c6900 = 0.75;

  while(ai_array.size > 0) {
    wait 1;

    for(i = 0; i < ai_array.size; i++) {
      if(!isalive(ai_array[i])) {
        ai_array = arrayremove(ai_array, ai_array[i]);
        continue;
      }

      if(players_within_distance(fdist, ai_array[i].origin)) {
        continue;
      }

      if(either_player_looking_at(ai_array[i].origin + (0, 0, 48), var_3f2bb9b43f8c6900, 1)) {
        continue;
      }

      ai_array[i] delete_ai();
      ai_array = arrayremove(ai_array, ai_array[i]);
    }
  }
}

function delete_ai() {
  if(isagent(self)) {
    ai::function_dd7b3233e5b07718(1);
    return;
  }

  if(isDefined(self.magic_bullet_shield)) {
    ai::stop_magic_bullet_shield();
  }

  self delete();
}

function go_to_node_set_goal(ent) {
  if(isnode(ent)) {
    go_to_node_set_goal_node(ent);
  } else if(isstruct(ent)) {
    go_to_node_set_goal_pos(ent);
  } else if(isent(ent)) {
    go_to_node_set_goal_ent(ent);
  } else if(ent.classname == "noent_volume_info") {
    function_2c41d114b22349ce(ent);
  }

  if(isstruct(ent) || isnode(ent)) {
    ent.patrol_stop = go_to_node_should_stop(ent);
  }
}

function function_2c41d114b22349ce(ent) {
  self setgoalvolumeauto(ent, ent ai::get_cover_volume_forward());
  self notify(#"go_to_node_new_goal");
}

function go_to_node_set_goal_ent(ent) {
  if(ent.code_classname == "info_volume") {
    self setgoalvolumeauto(ent, ent ai::get_cover_volume_forward());
    self notify(#"go_to_node_new_goal");
    return;
  }

  go_to_node_set_goal_pos(ent);
}

function go_to_node_set_goal_pos(ent) {
  set_goal_ent(ent);
  self notify(#"go_to_node_new_goal");
}

function go_to_node_set_goal_node(node) {
  set_goal_node(node);
  self notify(#"go_to_node_new_goal");
}

function set_goal_node(node) {
  self.last_set_goalnode = node;
  self.last_set_goalpos = undefined;
  self.last_set_goalent = undefined;
  self setgoalnode(node);
}

function set_goal_ent(target) {
  set_goal_pos(target.origin);
  self.last_set_goalent = target;

  if(isstruct(target) && !isDefined(target.type)) {
    target.type = "struct";
  }
}

function set_goal_pos(origin) {
  self.last_set_goalnode = undefined;
  self.last_set_goalpos = origin;
  self.last_set_goalent = undefined;
  self setgoalpos(origin);
}

function go_to_node_wait_for_player(node, get_target_func) {
  if(distancesquared(level.player.origin, node.origin) < distancesquared(self.origin, node.origin)) {
    return true;
  }

  if(!isDefined(node.script_dist_only)) {
    vec = anglesToForward(self.angles);

    if(isDefined(node.target)) {
      temp = [[get_target_func]](node.target);

      if(temp.size == 1) {
        vec = vectorNormalize(temp[0].origin - node.origin);
      } else if(isDefined(node.angles)) {
        vec = anglesToForward(node.angles);
      }
    } else if(isDefined(node.angles)) {
      vec = anglesToForward(node.angles);
    }

    vec2 = [];
    vec2[vec2.size] = vectorNormalize(level.player.origin - self.origin);

    foreach(value in vec2) {
      if(vectordot(vec, value) > 0) {
        return true;
      }
    }
  }

  dist = 32;

  if(node.script_requires_player > dist) {
    dist = node.script_requires_player;
  }

  if(distancesquared(level.player.origin, self.origin) < squared(dist)) {
    return true;
  }

  return false;
}

function node_fields_after_goal_and_wait(node, start_moving_func) {
  if(isDefined(node.script_soundalias)) {
    self playSound(node.script_soundalias);
  }

  if(isDefined(self.stealth)) {
    callbacks::stealth_call("go_to_node_post_wait", &go_to_node_set_goal, node);
  }

  if(isDefined(self.post_wait_func)) {
    [[self.post_wait_func]](node);
  }

  if(isDefined(node.script_delay_post)) {
    wait node.script_delay_post;
  }

  while(isDefined(node.script_requires_player)) {
    if(go_to_node_wait_for_player(node, &get_target_goals)) {
      node notify(#"script_requires_player");
      break;
    }

    wait 0.1;
  }

  if(isDefined(node.script_demeanor_post)) {
    if(node.script_demeanor_post == "cqb") {
      utility::enable_cqbwalk();
    } else {
      utility::demeanor_override(node.script_demeanor_post);
    }
  }

  if(isDefined(start_moving_func)) {
    [[start_moving_func]](node);
  }

  if(node.script_death) {
    die();
  }

  if(node.script_delete) {
    if(node.script_nosight) {
      level thread ai_delete_when_out_of_sight([self], 350);
      return;
    }

    delete_ai();
  }
}

function waittill_subgoal() {
  self endon(#"goal");
  self waittill(#"subgoal", index);
  return index;
}

function node_fields_pre_goal(node) {
  if(isDefined(node.radius)) {
    self.goalradius = node.radius;
  }

  if(isDefined(node.height)) {
    self.goalheight = node.height;
  }

  if(isDefined(node.script_demeanor)) {
    if(node.script_demeanor == "cqb") {
      utility::enable_cqbwalk();
    } else {
      utility::demeanor_override(node.script_demeanor);
    }
  }

  if(isDefined(node.script_civilian_state)) {
    asm_bb::bb_setcivilianstate(node.script_civilian_state);
  }

  if(isDefined(node.script_pacifist)) {
    self.pacifist = node.script_pacifist;
  }

  if(isDefined(node.script_ignoreall)) {
    ai::set_ignoreall(node.script_ignoreall);
  }

  if(isDefined(node.script_ignoreme)) {
    ai::set_ignoreme(node.script_ignoreme);
  }

  if(isDefined(node.script_moveplaybackrate)) {
    set_moveplaybackrate(node.script_moveplaybackrate, 0.25);
  }

  if(isDefined(node.script_speed)) {
    utility::set_movement_speed(node.script_speed);
  }

  if(isDefined(node.script_gunpose)) {
    ai::set_gunpose(node.script_gunpose);
  }

  if(isDefined(node.script_disable_arrivals)) {
    if(node.script_disable_arrivals) {
      ai::disable_arrivals();
    } else {
      self.disablearrivals = 0;
    }
  }

  if(isDefined(node.script_disable_exits)) {
    if(node.script_disable_exits) {
      ai::disable_exits();
    } else {
      ai::enable_exits();
    }
  }

  if(isDefined(node.script_combatmode)) {
    self.combatmode = node.script_combatmode;
  }

  if(isDefined(node.script_forcegoal)) {
    assert(isDefined(node.targetname));
    self.target = node.targetname;
  }

  if(isDefined(self.var_6ee2a8831f404b8a)) {
    thread[[self.var_6ee2a8831f404b8a]]();
  }

  if(isDefined(node.script_scenescriptbundle)) {
    if(isDefined(level.scene) && isDefined(level.scene.fnsceneplay)) {
      node[[level.scene.fnsceneplay]]([self]);
    }
  }
}

function get_path_array(node, startnode) {
  array = [];
  count = 0;

  while(true) {
    if(node.code_classname == "info_volume") {
      break;
    }

    array[array.size] = node;
    count++;

    if(count == 16) {
      break;
    }

    if(!node.var_433da69892ae9b9f) {
      if(isDefined(node.target)) {
        node.interactionid = getinteractionidfortargetname(node.target);
        node.interactionidarray = getinteractionidsfortargetname(node.target);
      }

      node.var_433da69892ae9b9f = 1;
    }

    if(isDefined(node.interactionid)) {
      break;
    }

    if(go_to_node_should_stop(node)) {
      break;
    }

    if(node == startnode) {
      if(array.size > 1) {
        break;
      }
    }

    if(!isDefined(node.target)) {
      break;
    }

    nextnode_array = get_target_goals(node.target);

    if(!nextnode_array.size) {
      break;
    }

    if(isDefined(level.var_3006591fbfed978c)) {
      node = [[level.var_3006591fbfed978c]](nextnode_array);
      continue;
    }

    node = get_least_used_from_array(nextnode_array);
  }

  return array;
}

function go_to_node_should_stop(arrivaltarget) {
  if(!isDefined(arrivaltarget)) {
    return true;
  }

  if(!isDefined(arrivaltarget.target)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_delay)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_delay_min)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_delay_max)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_wait)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_wait_add)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_wait_min)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_wait_max)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_flag_wait)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_flag_waitopen)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_ent_flag_wait)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_delay_post)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_requires_player)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_idle)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_stopnode)) {
    return true;
  }

  if(isDefined(arrivaltarget.interaction) || isDefined(arrivaltarget.interactionid)) {
    return true;
  }

  if(isDefined(arrivaltarget.script_scenescriptbundle)) {
    return true;
  }

  return false;
}

function get_least_used_from_array(array) {
  if(array.size == 1) {
    return array[0];
  }

  array = arrayrandomize(array);
  least_used = array[0];

  if(!isDefined(least_used.used_time)) {
    least_used.used_time = 0;
  }

  foreach(node in array) {
    if(!isDefined(node.used_time)) {
      node.used_time = 0;
    }

    if(node.used_time < least_used.used_time) {
      least_used = node;
    }
  }

  least_used.used_time = gettime();
  return least_used;
}

function get_target_goals(target) {
  goals = getnodearray(target, #targetname);
  new_goals = utility::getStructArray(target, "targetname");

  foreach(new in new_goals) {
    goals[goals.size] = new;
  }

  new_goals = getEntArray(target, #targetname);

  foreach(new in new_goals) {
    if(!is_target_goal_valid(new)) {
      continue;
    }

    goals[goals.size] = new;
  }

  new_goals = getnoentvolumearray(target, #targetname);

  foreach(new in new_goals) {
    goals[goals.size] = new;
  }

  return goals;
}

function is_target_goal_valid(object) {
  if(isspawner(object)) {
    return false;
  }

  switch (object.code_classname) {
    case #"hash_1b79c5d9e0f9886a":
    case #"hash_5e0756fcd4e0adcd":
    case #"hash_8040aa10d9cac1e8":
    case #"hash_81903cb95a447b8c":
      return false;
  }

  return true;
}

function go_to_node_end() {
  self endon(#"death");
  waittillframeend();
  self.using_goto_node = 1;
  utility::waittill_any("reached_path_end", "stop_going_to_node");
  self.using_goto_node = undefined;
  self.patharray = undefined;
  self.patharrayindex = undefined;
  thread function_f114f9f169e6aeb1();
}

function function_f114f9f169e6aeb1() {
  self endon(#"death");

  if(isDefined(self.currentnode) && isDefined(self.currentnode.interactionid) && isDefined(self.currentnode.interaction)) {
    if(isDefined(self getinteractionid())) {
      self waittill(#"bseq_user_deleted");
    }

    if(isDefined(self.currentnode.interactionid)) {
      despawninteraction(self.currentnode.interactionid);
      self.currentnode.interactionid = undefined;
    }
  }

  self.currentnode = undefined;
}

function player_looking_at(start, dot = 0.8, dot_only, ignore_ent) {
  player = get_player_from_self();
  end = player getEye();
  angles = vectortoangles(start - end);
  forward = anglesToForward(angles);
  player_angles = player getplayerangles();
  player_forward = anglesToForward(player_angles);
  new_dot = vectordot(forward, player_forward);

  if(new_dot < dot) {
    return 0;
  }

  if(isDefined(dot_only)) {
    assert(dot_only, "<dev string:x24>");
    return 1;
  }

  return trace::ray_trace_detail_passed(start, end, ignore_ent, trace::create_default_contents(1));
}

function either_player_looking_at(org, dot, dot_only, ignore_ent) {
  for(i = 0; i < level.players.size; i++) {
    if(level.players[i] player_looking_at(org, dot, dot_only, ignore_ent)) {
      return true;
    }
  }

  return false;
}

function players_within_distance(fdist, org) {
  fdistsquared = fdist * fdist;

  for(i = 0; i < level.players.size; i++) {
    if(distancesquared(org, level.players[i].origin) < fdistsquared) {
      return true;
    }
  }

  return false;
}

function private die() {
  self kill((0, 0, 0));
}

function private get_player_from_self() {
  if(isDefined(self)) {
    if(!arraycontains(level.players, self)) {
      return level.player;
    } else {
      return self;
    }

    return;
  }

  return level.players[0];
}

function set_moveplaybackrate(rate, time) {
  self notify(#"set_moveplaybackrate");
  self endon(#"set_moveplaybackrate");
  self endon(#"death");

  if(isDefined(time)) {
    current_rate = asm::asm_getmoveplaybackrate();
    range = rate - current_rate;
    interval = 0.05;
    numcycles = time / interval;
    fraction = range / numcycles;

    while(abs(rate - current_rate) > abs(fraction * 1.1)) {
      asm::asm_setmoveplaybackrate(current_rate + fraction);
      wait interval;
      current_rate = asm::asm_getmoveplaybackrate();
    }
  }

  asm::asm_setmoveplaybackrate(rate);
}

function targets_and_uses_turret(node) {
  if(!isDefined(node.target)) {
    return 0;
  }

  turrets = getEntArray(node.target, #targetname);

  if(!turrets.size) {
    return 0;
  }

  turret = turrets[0];

  if(!issubstr(turret.classname, "misc_turret")) {
    return 0;
  }

  if(isDefined(level.var_1512b94c6e1fcbb9.var_dd9717a2b036d6d7)) {
    [[level.var_1512b94c6e1fcbb9.var_dd9717a2b036d6d7]](turret);
    return 1;
  }

  assertmsg("<dev string:x47>");
  return 0;
}

function function_4f932967d48eb6c3() {}

function enable_dynamic_run_speed(followent, minspeed, midspeed, maxspeed, frontdist, middist, backdist) {
  setdvarifuninitialized(@ "hash_c459efa5216607ee", 0);
  disable_dynamic_run_speed(0);

  if(!isDefined(minspeed)) {
    minspeed = 0;
  }

  if(!isDefined(midspeed)) {
    midspeed = 205;
  }

  if(!isDefined(maxspeed)) {
    maxspeed = 250;
  }

  if(!isDefined(frontdist)) {
    frontdist = 100;
  }

  if(!isDefined(middist)) {
    middist = -100;
  }

  if(!isDefined(backdist)) {
    backdist = -200;
  }

  assert(frontdist > middist, "<dev string:x6a>");
  assert(frontdist > backdist, "<dev string:x6a>");
  assert(middist > backdist, "<dev string:x6a>");
  thread dynamic_run_speed_thread(followent, minspeed, midspeed, maxspeed, frontdist, middist, backdist);
}

function disable_dynamic_run_speed(speed) {
  if(getdvarint(@ "hash_c459efa5216607ee")) {
    iprintln("<dev string:x90>");
  }

  if(!isDefined(speed)) {
    speed = 165;
  }

  self notify(#"hash_9589bc8541210b45");

  if(speed) {
    utility::set_movement_speed(speed);
  }
}

function dynamic_run_speed_set(followent, forwarddist, backdist, dir, maxspeed, minspeed, isbehind) {
  debugangles = vectortoangles(dir);
  debugright = anglestoright(debugangles);
  forwardpos = self.origin + dir * forwarddist;
  backpos = self.origin + dir * backdist;
  playerpos = pointonsegmentnearesttopoint(forwardpos, backpos, followent.origin);
  dist = distance(forwardpos, playerpos);
  totaldist = forwarddist - backdist;
  scale = 1 - math::lerp_fraction(0, abs(totaldist), dist);
  speed = math::lerp(minspeed, maxspeed, scale);
  speed = clamp(speed, 23, 250);
  stopspeed = 30;
  minmovespeed = stopspeed + 1;

  if(isbehind && speed <= stopspeed) {
    if(!self.var_f18ea5190644189e) {
      utility::set_movement_speed(0);
      self.var_f18ea5190644189e = 1;
    }
  } else if(speed >= minmovespeed) {
    if(self.var_f18ea5190644189e) {
      self notify(#"hash_49ea0b69ede1a17e");
      self.var_f18ea5190644189e = undefined;
    }

    if(self.var_3fd87fc375bc09a) {
      if(speed <= stopspeed) {
        if(!self.var_4113ef8dccf5cb1d) {
          self.var_4113ef8dccf5cb1d = gettime() + 800;
        }

        speed = 0;
      }

      if(self.var_4113ef8dccf5cb1d) {
        if(gettime() <= self.var_4113ef8dccf5cb1d) {
          speed = 0;
        } else {
          self.var_4113ef8dccf5cb1d = undefined;
        }
      }
    }

    utility::set_movement_speed(speed);
  }

  if(getdvarint(@ "hash_c459efa5216607ee")) {
    line(forwardpos + debugright * 100, forwardpos + debugright * -100, (0.9, 0.9, 0));
    line(backpos + debugright * 100, backpos + debugright * -100, (0.9, 0.9, 0));
    line(followent.origin, playerpos);
    print3d(playerpos + (0, 0, -4), speed, (0.9, 0.9, 0.9), 0.9, 0.4);
  }
}

function dynamic_run_speed_thread(followent, minspeed, midspeed, maxspeed, frontdist, middist, backdist) {
  self endon(#"death");
  self endon(#"hash_9589bc8541210b45");
  followent endon(#"death");
  scale = 1;
  dir = anglesToForward(self.angles);
  self.var_f18ea5190644189e = 0;

  while(true) {
    goalpos = dynamic_run_speed_goalpos();

    if(distancesquared(goalpos, self.origin) > 0) {
      if(getdvarint(@ "hash_c459efa5216607ee")) {
        line(self.origin, goalpos, (0.9, 0.9, 0.9));
        print3d(goalpos, "<dev string:xa7>", (0.9, 0.9, 0.9), 0.9, 0.4);
      }

      goalpos2d = utility::flat_origin(goalpos);
      origin2d = utility::flat_origin(self.origin);

      if(distancesquared(goalpos2d, origin2d) > 100) {
        dir = vectorNormalize(goalpos2d - origin2d);
      }

      midpos = self.origin + dir * middist;
      relativedir = vectorNormalize(followent.origin - midpos);
      dot = vectordot(relativedir, dir);

      if(dot > 0) {
        dynamic_run_speed_set(followent, frontdist, middist, dir, maxspeed, midspeed, 0);
      } else {
        dynamic_run_speed_set(followent, middist, backdist, dir, midspeed, minspeed, 1);
      }
    }

    waitframe();
  }
}

function dynamic_run_speed_goalpos() {
  goalpos = undefined;

  if(isDefined(self.follow_ent)) {
    goalpos = self.follow_ent.origin;
  } else if(isDefined(self.goalnode)) {
    goalpos = self.goalnode.origin;
  } else {
    goalpos = self.scriptgoalpos;
  }

  return goalpos;
}

function function_e5dc9c442543be0d() {}

function player_seek_enable(var_d579aad656a3eb44 = 0) {
  self notify(#"hash_6b499989f0fd0bfd");
  self endon(#"hash_6b499989f0fd0bfd");

  if(utility::ent_flag("player_seek")) {
    return;
  }

  self endon(#"death");
  self endon(#"hash_d161000786b40050");
  self endon(#"entitydeleted");
  self.og_goalradius = self.goalradius;
  utility::ent_flag_set("player_seek");
  self setgoalpos(self.origin);

  if(!var_d579aad656a3eb44) {
    self.defaultcoverselector = "cover_flank";
  }

  if(!isDefined(self.enemy) || isPlayer(self.enemy)) {
    childthread function_c2ba6021852aff7c();
  } else {
    self.goalradius = self.og_goalradius;
    self setgoalentity(self.enemy);
  }

  while(true) {
    self waittill(#"enemy");

    if(!isDefined(self.enemy) || isPlayer(self.enemy)) {
      childthread function_c2ba6021852aff7c();
      continue;
    }

    self.goalradius = self.og_goalradius;
    self setgoalentity(self.enemy);
  }
}

function private function_c2ba6021852aff7c() {
  self endon(#"enemy");
  var_a687938b88448d2 = 600;

  if(isDefined(self.weapon)) {
    switch (weaponclass(self.weapon)) {
      case #"hash_690c0d6a821b42e":
      case #"hash_719417cb1de832b6":
        var_a687938b88448d2 = 250;
        break;
      case #"hash_6191aaef9f922f96":
      case #"hash_61e969dacaaf9881":
      case #"hash_f4b0076c03d93738":
        var_a687938b88448d2 = 1200;
        break;
      default:
        break;
    }
  }

  if(!isDefined(self.enemy)) {
    return;
  }

  if(!isPlayer(self.enemy)) {
    return;
  }

  if(self.enemy.sessionstate != "playing") {
    return;
  }

  n_goal_radius = distance(self.origin, self.enemy.origin);

  while(isDefined(self.enemy)) {
    wait 2;
    self.goalradius = n_goal_radius;
    self setgoalentity(self.enemy);
    n_goal_radius -= 175;

    if(n_goal_radius < var_a687938b88448d2) {
      n_goal_radius = var_a687938b88448d2;
      return;
    }
  }
}

function player_seek_disable() {
  if(!utility::ent_flag("player_seek")) {
    return;
  }

  utility::ent_flag_clear("player_seek");
  self notify(#"hash_d161000786b40050");

  if(isDefined(self.og_goalradius)) {
    self.goalradius = self.og_goalradius;
  }
}

function function_31a8308d24a2bcd1() {}

function function_93ea8042dfa88681() {
  if(utility::issharedfuncdefined(#"ai", #"hash_e1a345cbb430661c")) {
    return self[[utility::getsharedfunc(#"ai", #"hash_e1a345cbb430661c")]]();
  }
}

function function_feef09f91455fd5a() {
  var_93732d4d5fac914 = function_93ea8042dfa88681();

  if(var_93732d4d5fac914) {
    if(self.type == "human" && var_93732d4d5fac914 > 1) {
      return (var_93732d4d5fac914 - 1);
    }

    return var_93732d4d5fac914;
  }

  if(self.type == "zombie" && isDefined(self.aicategory)) {
    switch (self.aicategory) {
      case #"hash_84fcf5e68d7230b2":
        return 1;
      case #"hash_8c089e813083e510":
        return 2;
      case #"hash_7b0e2f2ed84f34":
      case #"hash_4e47eb6c32f5b165":
        return 3;
      case #"hash_7e8a002ed096276c":
        return 4;
    }
  } else if(self.type == "human" && isDefined(self.unittype)) {
    switch (self.unittype) {
      case #"hash_44aaeb0edd152195":
        return 1;
      case #"hash_4ad475e6e15635bd":
        return 2;
    }
  }

  return 0;
}