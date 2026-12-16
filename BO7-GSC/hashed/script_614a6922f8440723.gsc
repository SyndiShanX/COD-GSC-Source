/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_614a6922f8440723.gsc
**********************************************/

#using script_260830c4068c44eb;
#using script_7980b6b79a1821a0;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace event;

function private autoexec __init__system__() {
  system::register(#"stealth_events", #"val", &pre_main, undefined);
}

function private pre_main() {
  if(isDefined(level.gamemodebundle) && isDefined(level.gamemodebundle.aieventlist)) {
    val::set("gamemodebundle", "ai_eventlist", level.gamemodebundle.aieventlist);
  }
}

function event_init_entity() {
  thread event_listener_thread();
  self function_1e7b05aee4b81c2c(1);
}

function event_init_level() {
  if(!isDefined(level.stealth.event_priority)) {
    level.stealth.event_priority = [];
  }

  level.stealth.event_priority["investigate"] = 0;
  level.stealth.event_priority["cover_blown"] = 1;
  level.stealth.event_priority["combat"] = 2;
  level utility::set_stealth_func("broadcast", &event_broadcast_generic);
}

function event_severity_compare(severitya, severityb) {
  assert(isDefined(level.stealth));
  assert(isDefined(level.stealth.event_priority));
  assert(isDefined(level.stealth.event_priority[severitya]));
  assert(isDefined(level.stealth.event_priority[severityb]));
  result = level.stealth.event_priority[severitya] - level.stealth.event_priority[severityb];
  return result;
}

function event_escalation_clear() {
  self.stealth.event_escalation_count = undefined;
  self.event_escalation_scalar = 0;
}

function function_4573594c8919d724(event, eventhandled) {
  if(isDefined(level.var_472bbfc72aecc961)) {
    thread[[level.var_472bbfc72aecc961]](event);
  }

  if(function_3117e1de11489e68() == -1 || function_3117e1de11489e68() == self getentitynumber()) {
    if(eventhandled) {
      if(debug::debug_enabled()) {
        typeorig = "<dev string:x24>";

        if(isDefined(event.typeorig)) {
          typeorig = "<dev string:x25>" + event.typeorig + "<dev string:x28>";
        }

        event_str = "<dev string:x2a>" + event.type + typeorig;
        thread debug::function_38a89e455afa7450(event_str, (1, 1, 1), 1, 0.5, (0, 0, 40), 4);
      }

      self.stealth.ai_event = event.type;
    }
  }

}

function event_listener_thread() {
  self notify(#"event_listener_thread");
  self endon(#"event_listener_thread");
  self endon(#"death");
  filterexclusions = ["footstep", "footstep_sprint", "footstep_walk", "swim", "swim_sprint", "silenced_shot_impact", "gunshot_impact"];

  while(true) {
    utility::ent_flag_wait("stealth_enabled");
    self waittill(#"ai_events", events);

    if(!utility::ent_flag("stealth_enabled")) {
      continue;
    }

    if(self.ignoreall || self isragdoll()) {
      continue;
    }

    foreach(event in events) {
      if(!isDefined(event.entity)) {
        continue;
      }

      if(event.var_4b40c269fda22791) {
        function_4573594c8919d724(event, 1);
      }
    }
  }
}

function entity_is_approved(entity) {
  switch (entity.classname) {
    case #"hash_adbcc9c8e4f8d955":
      return 1;
    default:
      return 0;
  }
}

function event_broadcast_axis(eventtype, eventtypeperipheral, enemy, rangeauto, rangesight) {
  ais = getaiunittypearray("bad_guys", "all");
  rangeautosq = squared(rangeauto);
  rangesightsq = squared(rangesight);
  myteam = self.team;

  if(!isDefined(myteam)) {
    myteam = self.agentteam;
  }

  assert(isDefined(myteam));
  var_b43a5d3c6f5d1f36 = issentient(enemy);

  foreach(ai in ais) {
    if(!isalive(ai)) {
      continue;
    }

    if(ai == self) {
      continue;
    }

    if(ai.team != myteam) {
      continue;
    }

    if(!isDefined(ai.stealth)) {
      continue;
    }

    broadcast = 0;
    distsq = distancesquared(ai.origin, self.origin);

    if(distsq <= rangeautosq) {
      broadcast = self hastacvis(ai);
    }

    if(!broadcast && distsq <= rangesightsq) {
      if(ai utility::is_visible(self) || ai utility::is_visible(enemy)) {
        broadcast = 1;
      }
    }

    if(ai[[ai.fnisinstealthcombat]]()) {
      if(broadcast) {
        ai getenemyinfo(enemy);
      }

      continue;
    }

    if(broadcast) {
      if(var_b43a5d3c6f5d1f36 && ai lastknowntime(enemy) == 0) {
        ai aieventlistenerevent(eventtype, enemy, self.origin);
        continue;
      }

      ai aieventlistenerevent(eventtype, enemy, enemy.origin);
    }
  }
}

function event_broadcast_generic(eventtype, eventposition, eventradius, evententity, teamsoverride) {
  ais = [];

  if(isarray(teamsoverride)) {
    ais = getaiarrayinradius(eventposition, eventradius, teamsoverride);
  } else {
    ais = getaiunittypearray("bad_guys");
  }

  if(!isDefined(evententity)) {
    evententity = level.player;
  }

  rangeautosq = squared(eventradius);

  foreach(ai in ais) {
    if(!isalive(ai)) {
      continue;
    }

    if(!isDefined(ai.stealth)) {
      continue;
    }

    if(distancesquared(ai.origin, eventposition) <= rangeautosq) {
      ai aieventlistenerevent(eventtype, evententity, eventposition);
    }
  }
}

function event_broadcast_axis_by_tacsight(eventtype, enemy, eventposition, eventradius, bcheckfov, tacposition, var_12aa66f81c123c17) {
  ais = getaiunittypearray("bad_guys", "all");
  cradiussq = eventradius * eventradius;

  if(!isDefined(bcheckfov)) {
    bcheckfov = 1;
  }

  var_40ddde7caef69647 = undefined;

  if(isDefined(var_12aa66f81c123c17)) {
    var_40ddde7caef69647 = var_12aa66f81c123c17 * var_12aa66f81c123c17;
  }

  if(!isDefined(tacposition)) {
    tacposition = eventposition;
  }

  foreach(ai in ais) {
    if(!isalive(ai)) {
      continue;
    }

    if(!isDefined(ai.stealth)) {
      continue;
    }

    var_c79079c772b7e5a9 = distancesquared(ai.origin, eventposition);

    if(var_c79079c772b7e5a9 > cradiussq) {
      continue;
    }

    var_32a7f634b9992e5c = bcheckfov;

    if(bcheckfov && var_c79079c772b7e5a9 <= var_40ddde7caef69647) {
      var_32a7f634b9992e5c = 0;
    }

    if(!ai hastacvis(tacposition, var_32a7f634b9992e5c)) {
      continue;
    }

    ai aieventlistenerevent(eventtype, enemy, eventposition);
  }
}

function event_broadcast_axis_by_sight(eventtype, enemy, eventposition, eventradius, bcheckfov, tacposition, autorange) {
  thread event_broadcast_axis_by_sight_thread(eventtype, enemy, eventposition, eventradius, bcheckfov, tacposition, autorange);
}

function event_broadcast_axis_by_sight_thread(eventtype, enemy, eventposition, eventradius, bcheckfov, tacposition, autorange) {
  ais = getaiunittypearray("bad_guys", "all");
  cradiussq = eventradius * eventradius;

  if(!isDefined(bcheckfov)) {
    bcheckfov = 1;
  }

  if(!isDefined(tacposition)) {
    tacposition = eventposition;
  }

  var_6f2704227e3e6f69 = 3;
  var_6433eebddcb5040a = 0;

  foreach(ai in ais) {
    if(!isalive(ai)) {
      continue;
    }

    if(!isDefined(ai.stealth)) {
      continue;
    }

    distsq = distancesquared(ai.origin, eventposition);

    if(distsq > cradiussq) {
      continue;
    }

    if(distsq <= autorange * autorange) {
      ai aieventlistenerevent(eventtype, enemy, eventposition);
      continue;
    }

    if(!ai hastacvis(tacposition, bcheckfov)) {
      if(bcheckfov && !ai aipointinfov(eventposition)) {
        continue;
      }

      var_6433eebddcb5040a++;

      if(var_6433eebddcb5040a > var_6f2704227e3e6f69) {
        waitframe();
        var_6433eebddcb5040a = 0;

        if(!isalive(ai)) {
          continue;
        }
      }

      if(!sighttracepassed(ai getEye(), eventposition, 0, enemy)) {
        continue;
      }
    }

    ai aieventlistenerevent(eventtype, enemy, eventposition);
  }
}

function function_3117e1de11489e68() {
  return getdvarint(@ "ai_debugentindex");
}