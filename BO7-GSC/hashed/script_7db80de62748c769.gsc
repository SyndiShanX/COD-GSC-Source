/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7db80de62748c769.gsc
**********************************************/

#using scripts\common\ai_formation;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace ai_group_patrol;

function init() {
  if(!isDefined(level.var_efaf119164401d47)) {
    level.var_efaf119164401d47 = [];
  }
}

function function_7aa5ea0dd4ec9812(patrolname, formationtype, columncount = 2, var_c2f7f6023c3ad01f = 40) {
  if(!isDefined(level.var_efaf119164401d47)) {
    init();
  }

  if(isDefined(level.var_efaf119164401d47[patrolname])) {
    return level.var_efaf119164401d47[patrolname];
  }

  assert(formationtype >= 0 && formationtype < 7, "<dev string:x24>" + formationtype);
  level.var_efaf119164401d47[patrolname] = spawnStruct();
  level.var_efaf119164401d47[patrolname].array = [];
  ai_formation::function_c37011dc917139e7(patrolname, formationtype, columncount, var_c2f7f6023c3ad01f);
  return level.var_efaf119164401d47[patrolname];
}

function delete_patrol(patrolname, permanently = 0) {
  if(!isDefined(level.var_efaf119164401d47[patrolname])) {
    return;
  }

  foreach(ai in level.var_efaf119164401d47[patrolname].array) {
    if(permanently) {
      ai notify(#"leave_group_patrol_permanently");
      continue;
    }

    ai notify(#"leave_group_patrol");
  }

  notifyname = function_c5974ef8c12299dd(patrolname);
  level notify(notifyname);
  ai_formation::leave_formation(level.var_efaf119164401d47[patrolname].array);
  ai_formation::delete_formation(patrolname);
  level.var_efaf119164401d47[patrolname] = undefined;
}

function function_180fa7e21b662f2f(patrolname, aitoadd, formationtype = 3, columncount = 2, var_c2f7f6023c3ad01f = 40) {
  if(!isDefined(level.var_efaf119164401d47)) {
    init();
  }

  if(!isDefined(level.var_efaf119164401d47[patrolname])) {
    function_7aa5ea0dd4ec9812(patrolname, formationtype, columncount, var_c2f7f6023c3ad01f);
  }

  if(!isarray(aitoadd)) {
    aitoadd = [aitoadd];
  }

  foreach(ai in aitoadd) {
    if(ai.grouppatrolname == patrolname && arraycontains(level.var_efaf119164401d47[patrolname].array, ai)) {
      continue;
    }

    function_f2de4db23db0bd56(patrolname, ai, formationtype, columncount, var_c2f7f6023c3ad01f);
    ai thread function_beeeaf2a07ad3040(patrolname);
  }
}

function private function_7dad044b36a45b5b(formationtype, columncount = 2, var_c2f7f6023c3ad01f = 40) {
  level endon(#"game_ended");
  grouppatrolname = self.grouppatrolname;
  thread function_dd7489399e42b8d3();
  msg = utility::waittill_any_return("enemy", "leave_group_patrol", "death", "leave_group_patrol_permanently");

  if(isDefined(self)) {
    interactionid = self getinteractionid();

    if(isDefined(interactionid)) {
      despawninteraction(interactionid);
    }

    leave_patrol(grouppatrolname, self);

    if(isalive(self)) {
      self enableavoidance(1);
      self.patroltarget = undefined;

      if(msg === "leave_group_patrol_permanently") {
        self notify(#"leave_group_patrol");
        return;
      }

      thread function_da6bebd41c3e675c(formationtype, columncount, var_c2f7f6023c3ad01f);
    }
  }
}

function private function_dd7489399e42b8d3() {
  self endon(#"death");
  self endon(#"enemy");
  level endon(#"game_ended");

  while(true) {
    if(self choreographer_iscontrolled()) {
      break;
    }

    if(isDefined(self.stealth) && isDefined(self.fnisinstealthidle) && ![[self.fnisinstealthidle]]()) {
      break;
    }

    waitframe();
  }

  self notify(#"leave_group_patrol");
}

function private function_da6bebd41c3e675c(formationtype, columncount = 2, var_c2f7f6023c3ad01f = 40) {
  self endon(#"death");
  self endon(#"leave_group_patrol_permanently");

  while(true) {
    if(!self choreographer_iscontrolled() && isDefined(self.stealth) && isDefined(self.fnisinstealthidle) && [[self.fnisinstealthidle]]() && (!isDefined(self.var_359a74e8e8304e04) || [[self.var_359a74e8e8304e04]]())) {
      break;
    }

    waitframe();
  }

  function_180fa7e21b662f2f(self.grouppatrolname, self, formationtype, columncount, var_c2f7f6023c3ad01f);
}

function private function_c5974ef8c12299dd(patrolname) {
  return patrolname + "_kill_update";
}

function private function_beeeaf2a07ad3040(patrolname) {
  self endon(#"death");
  self endon(#"enemy");
  self endon(#"leave_group_patrol");
  self endon(#"hash_fe32536d9f80529a");
  level endon(#"game_ended");
  wait 0.5;
  var_7d694b61d68efa7b = 200;
  goal_timeout = 5;
  goal_radius = 42;
  self.dont_enter_combat = 1;
  self notify(#"stop_going_to_node");
  waitframe();
  self.dont_enter_combat = undefined;
  self clearbtgoal(1);
  self clearbtgoal(3);
  self.goalradius = goal_radius;
  formationid = level.formationlist[patrolname];

  if(ai_formation::function_ec5a9dc55a633e6c(formationid)) {
    self function_403190bdf322e3a8(1);
    setaiformationtargetradius(level.formationlist[patrolname], self aigetdesiredspeed());
  }

  if(level.var_efaf119164401d47[patrolname].array.size > 0 && level.var_efaf119164401d47[patrolname].array[0] == self) {
    if(isDefined(self.spawnpoint.target)) {
      patroltargets = get_target_goals(self.spawnpoint.target);
      assert(patroltargets.size > 0, "<dev string:x3f>");
      self.patroltarget = patroltargets[0];
      level.var_efaf119164401d47[patrolname].groupleadertarget = self.patroltarget;
      self.currentnode = self.patroltarget;
    } else {
      while(!isDefined(level.var_efaf119164401d47[patrolname].groupleadertarget)) {
        waitframe();
      }
    }
  } else {
    self setgoalpos(self.origin, goal_radius);

    if(isDefined(self.spawnpoint.target)) {
      leader = function_e9f448234f6abc53(patrolname);

      if(!isDefined(leader.patroltarget)) {
        leadertarget = level.var_efaf119164401d47[patrolname].groupleadertarget;
      } else {
        leadertarget = leader.patroltarget;
      }

      if(isDefined(leadertarget)) {
        patroltargets = get_target_goals(self.spawnpoint.target);
        assert(patroltargets.size > 0, "<dev string:x77>");
        self.patroltarget = patroltargets[0];
        bestdist = distance(self.patroltarget.origin, leadertarget.origin);
        visited = [patroltargets[0]];

        while(true) {
          nexttargets = get_target_goals(patroltargets[0].target);
          assert(nexttargets.size > 0, "<dev string:xb8>");
          nexttarget = nexttargets[0];

          if(!isDefined(nexttarget) || arraycontains(visited, nexttarget)) {
            break;
          }

          nextdist = distance(nexttarget.origin, leadertarget.origin);

          if(nextdist < bestdist) {
            self.patroltarget = nexttarget;
            bestdist = nextdist;
          }

          visited[visited.size] = nexttarget;
        }

        if(distancesquared(leader.origin, leadertarget.origin) < var_7d694b61d68efa7b) {
          self setgoalpos(self.patroltarget.origin, goal_radius);
          patroltargets = get_target_goals(self.patroltarget.target);
          self.patroltarget = patroltargets[0];
          leader waittill(#"group_patrol_node_wait_ended");
        }
      } else {
        if(!isDefined(self.patroltarget)) {
          patroltargets = get_target_goals(self.spawnpoint.target);
          self.patroltarget = patroltargets[0];
        }

        level.var_efaf119164401d47[patrolname].groupleadertarget = self.patroltarget;
        function_f2b88e6223f70627();
      }

      self.currentnode = self.patroltarget;
    } else {
      while(!isDefined(level.var_efaf119164401d47[patrolname].groupleadertarget)) {
        waitframe();
      }

      formationupdatememberpath(level.formationlist[patrolname], self);
    }
  }

  interactionid = self getinteractionid();

  if(isDefined(interactionid)) {
    despawninteraction(interactionid);
  }

  while(true) {
    leader = function_e9f448234f6abc53(patrolname);
    self function_403190bdf322e3a8(1);

    if(self != leader && isDefined(self.patroltarget) && self.patroltarget == level.var_efaf119164401d47[patrolname].groupleadertarget) {
      function_f2b88e6223f70627();
      leader = self;
    }

    if(self == leader) {
      targetpos = isDefined(self.patroltarget) ? self.patroltarget.origin : level.var_efaf119164401d47[patrolname].groupleadertarget.origin;
      ai_formation::set_goal(patrolname, targetpos);
      wait 0.1;
      var_7df184e702bb256c = level.var_efaf119164401d47[patrolname].var_7df184e702bb256c;

      if(isDefined(var_7df184e702bb256c) && var_7df184e702bb256c != 2) {
        var_bf52d366dfa30bb3 = level.var_efaf119164401d47[patrolname].var_bf52d366dfa30bb3;
        horizontalseparation = level.var_efaf119164401d47[patrolname].horizontalseparation;
        verticalseparation = level.var_efaf119164401d47[patrolname].verticalseparation;
        leaderinfront = level.var_efaf119164401d47[patrolname].leaderinfront;

        if(function_10d0d9d970d25dbb(level.formationlist[patrolname], self.origin, level.var_efaf119164401d47[patrolname].var_24fb42ff083faeb5, leaderinfront)) {
          if(var_bf52d366dfa30bb3 != var_7df184e702bb256c) {
            function_40b916c0c1ec904a(patrolname, var_7df184e702bb256c, horizontalseparation, verticalseparation, leaderinfront);
          }
        } else if(var_bf52d366dfa30bb3 == var_7df184e702bb256c) {
          if(verticalseparation == 0) {
            verticalseparation = 50;
          }

          function_40b916c0c1ec904a(patrolname, 2, horizontalseparation, verticalseparation, leaderinfront);
        }
      }
    }

    while(true) {
      if(!isDefined(leader)) {
        leader = function_e9f448234f6abc53(patrolname);
        patrolgoal = undefined;
      }

      if(!isDefined(patrolgoal)) {
        if(isDefined(leader.patroltarget)) {
          patrolgoal = leader.patroltarget.origin;
        } else if(isDefined(level.var_efaf119164401d47[patrolname].groupleadertarget)) {
          patrolgoal = level.var_efaf119164401d47[patrolname].groupleadertarget.origin;
        }

        leader clearbtgoal(3);
        leader setgoalpos(patrolgoal, goal_radius);
      }

      if(isDefined(patrolgoal) && distance(leader.origin, patrolgoal) < var_7d694b61d68efa7b) {
        patrolgoal = undefined;
        break;
      }

      waitframe();
    }

    if(isDefined(self.patroltarget)) {
      leader = function_e9f448234f6abc53(patrolname);

      if(self != leader) {
        self function_403190bdf322e3a8(0);
      }

      self clearbtgoal(1);
      self clearbtgoal(3);
      self setgoalpos(self.patroltarget.origin, goal_radius);
      self.goalradius = goal_radius;
    } else if(self == leader) {
      self clearbtgoal(1);
      self clearbtgoal(3);
      self setgoalpos(level.var_efaf119164401d47[patrolname].groupleadertarget.origin, goal_radius);
      self.goalradius = goal_radius;
    }

    leader = function_e9f448234f6abc53(patrolname);

    if(function_8ccf1ef6fdea1ebe(leader.patroltarget)) {
      self notify(#"stop_going_to_node");
      utility::array_wait(level.var_efaf119164401d47[patrolname].array, "goal", goal_timeout);
    } else {
      self waittill(#"goal");
    }

    interactionai = [];
    node = self.patroltarget;
    var_6e216f540cc77cbe = 0;

    if(isDefined(node)) {
      leader = function_e9f448234f6abc53(patrolname);

      if(self != leader) {
        self function_403190bdf322e3a8(0);
        wait randomfloatrange(0.5, 1);
      }

      if(isDefined(node.interaction)) {
        interactionid = self getinteractionid();
        ainode = self._blackboard.idlenode;

        if(isDefined(interactionid)) {
          if(node == ainode && isDefined(node.interactionid) && function_e0737745ca681ec7(node.interactionid) && node.interactionid == interactionid) {
            self enableavoidance(0);
            interactionai[interactionai.size] = self;
            var_6e216f540cc77cbe = 1;
          } else {
            despawninteraction(interactionid);

            if(isDefined(ainode)) {
              ainode.interactionid = undefined;
            }
          }
        }

        if(!var_6e216f540cc77cbe) {
          if(isDefined(node.interactionid)) {
            despawninteraction(node.interactionid);
            node.interactionid = undefined;
          }

          self._blackboard.idlenode = node;
          angles = node.angles;

          if(!isDefined(angles)) {
            angles = (0, 0, 0);
          }

          interactiontoks = strtok(node.interaction, "+");
          interaction = utility::array_random(interactiontoks);
          node.interactionid = spawninteraction(interaction, node.origin, angles);
          self function_895b16b8fcd857ba(node.interactionid);
          self enableavoidance(0);
          self.repeatinteraction = istrue(node.repeat_interaction);
          interactionai[interactionai.size] = self;
        }
      }
    }

    if(function_8ccf1ef6fdea1ebe(leader.patroltarget)) {
      childthread function_39464ff773957de6(node, leader);
      utility::array_wait(level.var_efaf119164401d47[patrolname].array, "group_patrol_node_wait_ended");

      if(self != leader) {
        wait randomfloatrange(0.5, 1);
      }
    } else {
      function_39464ff773957de6(node, leader);
    }

    self enableavoidance(1);
    self._blackboard.idlenode = node;
    self.repeatinteraction = istrue(node.repeat_interaction);
    node = self.patroltarget;

    if(isDefined(node) && isDefined(node.interactionid)) {
      despawninteraction(node.interactionid);
      node.interactionid = undefined;
    }

    if(isDefined(self.patroltarget) && isDefined(self.patroltarget.target)) {
      patroltargets = get_target_goals(self.patroltarget.target);
      self.patroltarget = patroltargets[0];
      self.currentnode = self.patroltarget;
      self clearbtgoal(1);
    }

    leader = function_e9f448234f6abc53(patrolname);

    if(self == leader && isDefined(level.var_efaf119164401d47[patrolname].groupleadertarget.target)) {
      [level.var_efaf119164401d47[patrolname].groupleadertarget] = get_target_goals(level.var_efaf119164401d47[patrolname].groupleadertarget.target);
    }
  }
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

function function_8ccf1ef6fdea1ebe(node) {
  if(!isDefined(node)) {
    return false;
  }

  if(isDefined(node.interactionid)) {
    return true;
  }

  if(isDefined(node.interaction)) {
    return true;
  }

  return false;
}

function function_e9f448234f6abc53(patrolname) {
  assert(isDefined(level.var_efaf119164401d47[patrolname]), "<dev string:xde>");
  leader = ai_formation::get_leader(patrolname);

  if(!isDefined(leader) && level.var_efaf119164401d47[patrolname].array.size > 0) {
    leader = level.var_efaf119164401d47[patrolname].array[0];
  }

  return leader;
}

function private function_39464ff773957de6(node, leader) {
  interactionid = self getinteractionid();

  if(isDefined(interactionid)) {
    msg = utility::waittill_any_return("bseq_user_deleted", "cap_exit_completed");

    if(msg == "bseq_user_deleted") {
      self waittill(#"cap_exit_completed");
    }
  } else if(!function_8ccf1ef6fdea1ebe(node)) {
    if(!isDefined(node)) {
      if(isDefined(leader.patroltarget)) {
        node = leader.patroltarget;
      } else {
        node = level.var_efaf119164401d47[self.grouppatrolname].groupleadertarget;
      }
    }

    if(!isDefined(node.script_delay) && function_8ccf1ef6fdea1ebe(leader.patroltarget)) {
      wait 0.5;
      self notify(#"group_patrol_node_wait_ended");
      return;
    }

    node utility::script_delay();
  }

  if(isDefined(node.script_flag_wait)) {
    utility::flag_wait(node.script_flag_wait);
  }

  if(isDefined(node.script_ent_flag_wait)) {
    utility::ent_flag_wait(node.script_ent_flag_wait);
  }

  node utility::script_wait();
  self notify(#"group_patrol_node_wait_ended");
}

function private function_f2de4db23db0bd56(patrolname, aitoadd, formationtype, columncount = 2, var_c2f7f6023c3ad01f = 40) {
  index = level.var_efaf119164401d47[patrolname].array.size;
  level.var_efaf119164401d47[patrolname].array[index] = aitoadd;
  aitoadd.grouppatrolname = patrolname;
  ai_formation::function_452107292f74bf20(patrolname, aitoadd, formationtype, columncount, var_c2f7f6023c3ad01f);
  aitoadd thread function_7dad044b36a45b5b(formationtype, columncount, var_c2f7f6023c3ad01f);
}

function function_4c4de030ada6ee42(patrolname, customoffsetlist) {
  if(!isDefined(level.var_efaf119164401d47[patrolname])) {
    return;
  }

  ai_formation::function_4c4de030ada6ee42(patrolname, customoffsetlist);
}

function function_48a197da910dcd4d(patrolname, formationslot, customoffset) {
  if(!isDefined(level.var_efaf119164401d47[patrolname])) {
    return;
  }

  ai_formation::function_48a197da910dcd4d(patrolname, formationslot, customoffset);
}

function set_goal(patrolname, goalposition) {
  if(!isDefined(level.var_efaf119164401d47[patrolname])) {
    return;
  }

  ai_formation::set_goal(patrolname, goalposition);
}

function leave_patrol(patrolname, aitoremove, permanently = 0) {
  if(!isDefined(level.var_efaf119164401d47[patrolname])) {
    return;
  }

  if(!isarray(aitoremove)) {
    aitoremove = [aitoremove];
  }

  foreach(ai in aitoremove) {
    ai_formation::leave_formation(ai);
    ai clearbtgoal(1);
    node = ai.patroltarget;

    if(isDefined(node) && isDefined(node.interactionid)) {
      despawninteraction(node.interactionid);
      node.interactionid = undefined;
    }

    if(permanently) {
      ai notify(#"leave_group_patrol_permanently");
      continue;
    }

    ai notify(#"leave_group_patrol");
  }

  level.var_efaf119164401d47[patrolname].array = arrayremove(level.var_efaf119164401d47[patrolname].array, aitoremove);
}

function function_f2b88e6223f70627() {
  assert(self.grouppatrolname, "<dev string:xf3>");
  ai_formation::function_1efba135da929649(self.grouppatrolname);

  if(isDefined(self.patroltarget)) {
    level.var_efaf119164401d47[self.grouppatrolname].groupleadertarget = self.patroltarget;
    return;
  }

  if(isDefined(self.spawnpoint.target)) {
    [level.var_efaf119164401d47[self.grouppatrolname].groupleadertarget] = get_target_goals(self.spawnpoint.target);
  }
}

function function_854f6191f6ec0966(patrolname, ent, followdistance, timestep, usegoalentity = 0) {
  assert(isDefined(patrolname) && isDefined(level.var_efaf119164401d47[patrolname]), "<dev string:x120>");
  assert(isDefined(ent), "<dev string:x138>");

  if(usegoalentity) {
    thread function_9aa3936a09b5606a(patrolname, ent, followdistance, timestep);
    return;
  }

  thread function_826e332e24335e2d(patrolname, ent, followdistance, timestep);
}

function private function_9aa3936a09b5606a(patrolname, ent, followdistance, timestep) {
  level endon(#"game_ended");
  self endon("stop_following_" + patrolname);

  if(ai_formation::follow_entity(patrolname, ent, followdistance, timestep)) {
    foreach(agent in level.var_efaf119164401d47[patrolname].array) {
      agent notify(#"hash_fe32536d9f80529a");
    }

    ent utility::waittill_any("death", "crashing", "entitydeleted");
    function_6cc0f5f91d199027(patrolname);
  }
}

function private function_826e332e24335e2d(patrolname, ent, followdistance = 100, timestep = 2.5) {
  level endon(#"game_ended");
  self endon("stop_following_" + patrolname);

  foreach(agent in level.var_efaf119164401d47[patrolname].array) {
    agent notify(#"hash_fe32536d9f80529a");
  }

  setaiformationleaderfollowdistance(level.formationlist[patrolname], followdistance);
  thread function_16d652632f7433e7(patrolname, ent, followdistance, timestep);
  ent utility::waittill_any("death", "crashing", "entitydeleted");
  function_6cc0f5f91d199027(patrolname);
}

function private function_16d652632f7433e7(patrolname, ent, followdistance, timestep) {
  ent endon(#"death");
  ent endon(#"crashing");
  ent endon(#"entitydeleted");
  level endon(#"game_ended");
  self endon("stop_following_" + patrolname);
  notifyname = function_c5974ef8c12299dd(patrolname);
  level endon(notifyname);
  self notify(#"hash_e16d933afdead14d");
  self endon(#"hash_e16d933afdead14d");

  while(isDefined(level.var_efaf119164401d47[patrolname])) {
    enthalfsize = ent getboundshalfsize();
    entforward = anglesToForward(ent.angles);
    offset = -1 * (followdistance + enthalfsize[0]) * entforward;
    newgoal = ent.origin + offset;
    newgoal = getclosestpointonnavmesh(newgoal);

    if(level.var_efaf119164401d47[patrolname].array.size > 0) {
      leader = function_e9f448234f6abc53(patrolname);
      leader setbtgoalpos(3, newgoal);

      if(isagent(ent)) {
        leader aisetdesiredspeed(length(ent getvelocity()));
      } else if(ent vehicle::is_vehicle()) {
        leader aisetdesiredspeed(length(ent vehicle_getvelocity()));
      } else if(isDefined(ent.speed)) {
        leader aisetdesiredspeed(ent.speed);
      }
    } else {
      break;
    }

    wait timestep;
  }
}

function function_6cc0f5f91d199027(patrolname) {
  if(ai_formation::unfollow_entity(patrolname)) {
    self notify("stop_following_" + patrolname);
    setaiformationleaderfollowdistance(level.formationlist[patrolname], 0);
    leader = function_e9f448234f6abc53(patrolname);
    leader aiclearscriptdesiredspeed();

    foreach(agent in level.var_efaf119164401d47[patrolname].array) {
      agent thread function_beeeaf2a07ad3040(patrolname);
    }
  }
}

function function_40b916c0c1ec904a(patrolname, formationshape, horizontalseparation, verticalseparation, leaderinfront = 0) {
  if(!isDefined(level.var_efaf119164401d47[patrolname])) {
    return;
  }

  numai = level.var_efaf119164401d47[patrolname].array.size;

  if(numai == 0) {
    return;
  }

  leaderinfront = leaderinfront || formationshape == 1;
  level.var_efaf119164401d47[patrolname].formationwidth = ai_formation::function_1fd64dcd55c92197(patrolname, formationshape, numai, horizontalseparation, verticalseparation, leaderinfront);
  level.var_efaf119164401d47[patrolname].horizontalseparation = horizontalseparation;
  level.var_efaf119164401d47[patrolname].verticalseparation = verticalseparation;
  level.var_efaf119164401d47[patrolname].var_bf52d366dfa30bb3 = formationshape;
  level.var_efaf119164401d47[patrolname].leaderinfront = leaderinfront;

  if(!isDefined(level.var_efaf119164401d47[patrolname].var_7df184e702bb256c)) {
    level.var_efaf119164401d47[patrolname].var_7df184e702bb256c = formationshape;
  }

  if(formationshape == level.var_efaf119164401d47[patrolname].var_7df184e702bb256c) {
    level.var_efaf119164401d47[patrolname].var_24fb42ff083faeb5 = level.var_efaf119164401d47[patrolname].formationwidth;
  }
}