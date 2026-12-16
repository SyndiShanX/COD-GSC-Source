/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\door.gsc
**************************************/

#using script_208a12cbcccbfa63;
#using script_2bf5529af94c9a0;
#using script_30a611dc97bb45c;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_629fd7d4479d556d;
#using script_6995a3eb7d571a9f;
#using script_734dce84c468439b;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\anim;
#using scripts\mp\emp_debuff;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gameobjects;
#using scripts\mp\movers;
#using scripts\mp\rank;

#namespace door;

function door_dynamic_setup(starthidden) {
  if(isDefined(level.doors)) {
    return;
  }

  setdevdvarifuninitialized(@ "scr_doors_open", 0);
  setdevdvarifuninitialized(@ "hash_b75e6afff090e790", 0);

  setDvar(@ "cg_buttonhintnaturaldistance", 150);
  level.doors = [];
  level.doorsetupstarted = 0;
  thread door_dynamic_setup_adapter("dynamic_door", 0);
  thread door_dynamic_setup_adapter("lean_dynamic_door", 1, starthidden);
  script_model_anims();
  callback::add(#"player_spawned", &onplayerspawned);
}

function door_dynamic_setup_adapter(enttargetname, lean, starthidden) {
  doors = getEntArray(enttargetname, #targetname);
  level.doorsetupstarted++;
  level.doorsetupfinished = 0;
  content = ["physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_vehicle", "physicscontents_characterproxy", "physicscontents_glass", "physicscontents_itemclip", "physicscontents_item"];
  contentoverride = physics_createcontents(content);
  level.doorcontentoverride = contentoverride;

  foreach(door in doors) {
    if(isDefined(door.script_parameters)) {
      door door_dynamic_parse_parameters(door.script_parameters);
    }

    door.doors = [];
    door.doors[0] = door;
    door.islean = lean;
    door.baseangles = door.angles;

    if(door.baseangles[1] == 360) {
      door.baseangles = (door.baseangles[0], 0, door.baseangles[2]);
    }

    door.state = 0;
    doortarget = door.target;
    startopened = door.script_noteworthy == "OPEN" || getdvarint(@ "scr_doors_open", 0) != 0;
    startlocked = door.script_noteworthy == "LOCKED";
    door.length = 52;
    door.height = 96;
    door.leftplantorg = door.origin + anglesToForward(door.angles) * door.length * 0.5 + anglestoright(door.angles) * -24.5;
    door.leftplantang = (0, door.baseangles[1] - 90, 0);
    door.rightplantorg = door.origin + anglesToForward(door.angles) * door.length * 0.5 + anglestoright(door.angles) * 24.5;
    door.rightplantang = (0, door.baseangles[1] + 90, 0);
    door.doorcenter = door.origin + anglesToForward(door.angles) * door.length * 0.5 + anglestoup(door.angles) * door.height * 0.5;
    door.max_yaw_left = 90;
    door.max_yaw_right = 90;
    handletag = door gettagorigin("tag_door_handle", 1);

    if(isDefined(handletag)) {
      door gameobjects::sethintobject("tag_door_handle", "HINT_BUTTON", undefined, &"mp/door_use_open_double", undefined, "duration_none", undefined, 200, 90, 72, 90);
      door.useprompt = door;
      door.useprompt setusewhenhandsoccupied(1);

      if(!lean && !isbrgamemode()) {
        door.lockprompt = gameobjects::createhintobject(handletag, "HINT_BUTTON", undefined, &"mp/door_use_lock", undefined, undefined, "show", 200, 90, 72, 90);
        door.lockprompt linkTo(door, "tag_door_handle", (3, 0, 15), (0, 0, 0));
        door.lockprompt setusewhenhandsoccupied(1);
        door.alarmprompts = [];
        var_4f405c3a819d30f3 = [(4, 0, 4), (4, 0, 90)];

        foreach(offset in var_4f405c3a819d30f3) {
          alarmprompt = gameobjects::createhintobject(handletag, "HINT_BUTTON", undefined, &"mp/door_use_alarm", undefined, undefined, "show", 100, 90, 80, 20);
          alarmprompt linkTo(door, "tag_origin", offset, (0, 0, 0));
          alarmprompt setusewhenhandsoccupied(0);
          alarmnum = alarmprompt getentitynumber();
          door.alarmprompts[alarmnum] = alarmprompt;
        }

        clip = undefined;

        if(isDefined(doortarget)) {
          clip = getEnt(doortarget, #targetname);
        }

        if(isDefined(clip)) {
          door.clipent = clip;
          door.clipent linkTo(door);
          door.clipent.unresolved_collision_func = &movers::unresolved_collision_void;
          door.clipent connectpaths();

          if(isDefined(clip.target)) {
            audioportal = getEnt(clip.target, #targetname);
            door.audioportalent = audioportal;
          }
        }
      }

      if(startopened) {
        door thread changestate(2);
        door.angles = (door.angles[0], door.angles[1] + 90, door.angles[2]);
      } else if(startlocked) {
        door thread changestate(7);
      } else {
        door thread changestate(0);
      }
    }

    level.doors[level.doors.size] = door;
    waitframe();
  }

  if(!lean) {
    level thread amortizeyawtraces();

    foreach(door in level.doors) {
      door thread get_max_yaws();
    }

    level thread linkdoubledoors();
  }

  level.doorsetupstarted--;
  level.doorsetupfinished = level.doorsetupstarted == 0;
}

function door_dynamic_setup_post_init() {
  waitframe();

  if(getdvarint(@ "scr_doors_open", 0) != 0) {
    foreach(door in level.doors) {
      door.statecurr = 2;
      door.angles = door.doortarget.angles;
    }
  }
}

function triggerlisten(door) {
  self notify(#"hash_b4de995158d5b5ed");
  self endon(#"hash_b4de995158d5b5ed");
  level endon(#"game_ended");

  if(!door.islean && door.statecurr == 0) {
    door thread bashmonitor();
  }

  while(true) {
    self waittill(#"trigger", player);
    self makeunusable();
    targetrotation = door.doortarget;

    if(isDefined(door.doortargetccw)) {
      doorangle = anglesToForward(door.angles);
      doorfwd = vectorcross((0, 0, 1), doorangle);
      playerfwd = anglesToForward((0, player.angles[1], 0));

      if(vectordot(playerfwd, doorfwd) < 0) {
        targetrotation = door.doortargetccw;
      }
    }

    transitiontime = 0.666;

    if(door.statecurr == 0) {
      self notify(#"hash_6155bf0f6a0247f5");
      door.statecurr = 3;
      door rotateTo(targetrotation.angles, transitiontime, 0, 0.333);
      hintstring = &"mp/door_use_close";
    } else {
      door.statecurr = 1;
      door rotateTo(door.baseangles, transitiontime, 0, 0.333);
      hintstring = &"mp/door_use_open";
    }

    door events::doorused(player, door.statecurr == 3);
    wait 0.1;
    door childthread door_state_update_sound();
    wait transitiontime;

    if(door.statecurr == 1) {
      door.statecurr = 0;

      if(!door.islean) {
        door thread bashmonitor();
      }
    } else {
      door.statecurr = 2;
    }

    self makeusable();
    self setHintString(hintstring);
  }
}

function door_dynamic_parse_parameters(parameters) {
  door = self;
  door.button_sound = undefined;

  if(!isDefined(parameters)) {
    parameters = "";
  }

  params = strtok(parameters, ";");

  foreach(param in params) {
    toks = strtok(param, "=");

    if(toks.size != 2) {
      continue;
    }

    if(toks[1] == "undefined" || toks[1] == "default") {
      door.params[toks[0]] = undefined;
      continue;
    }

    switch (toks[0]) {
      case #"hash_5c3e74aaa13bc78d":
        door.stop_sound = toks[1];
        break;
      case #"hash_9e73d538861d053c":
        door.interrupt_sound = toks[1];
        break;
      case #"hash_78225775c0698cc3":
        door.loop_sound = toks[1];
        break;
      case #"hash_1e106e4c46349825":
        door.open_interrupt = utility::string_to_bool(toks[1]);
        break;
      case #"hash_4d982a4c5ddaeacf":
        door.start_sound = toks[1];
        break;
      case #"hash_edda8e2907d42dc0":
        door.material = toks[1];
        break;
    }
  }
}

function door_system_init(triggername) {
  buttons = getEntArray(triggername, #targetname);

  foreach(button in buttons) {
    if(isDefined(button.script_parameters)) {
      button button_parse_parameters(button.script_parameters);
    }

    button door_setup();
  }

  foreach(button in buttons) {
    button thread door_think();
  }
}

function door_setup() {
  button = self;
  assert(isDefined(button.target), "<dev string:x24>");
  button.doors = [];
  button.hasbeenused = 0;

  if(isDefined(button.script_index)) {
    button.doormovetime = max(0.1, float(button.script_index) / 1000);
  }

  targetents = getEntArray(button.target, #targetname);

  foreach(ent in targetents) {
    if(issubstr(ent.classname, "trigger")) {
      if(!isDefined(button.trigblock)) {
        button.trigblock = [];
      }

      if(isDefined(ent.script_parameters)) {
        ent trigger_parse_parameters(ent.script_parameters);
      }

      if(isDefined(ent.script_linkto)) {
        linked_door = getEnt(ent.script_linkto, #script_linkname);
        ent enablelinkTo();
        ent linkTo(linked_door);
      }

      button.trigblock[button.trigblock.size] = ent;
      continue;
    }

    if(ent.classname == "script_brushmodel" || ent.classname == "script_model") {
      if(isDefined(ent.script_noteworthy) && issubstr(ent.script_noteworthy, "light")) {
        if(issubstr(ent.script_noteworthy, "light_on")) {
          if(!isDefined(button.lights_on)) {
            button.lights_on = [];
          }

          ent hide();
          button.lights_on[button.lights_on.size] = ent;
        } else if(issubstr(ent.script_noteworthy, "light_off")) {
          if(!isDefined(button.lights_off)) {
            button.lights_off = [];
          }

          ent hide();
          button.lights_off[button.lights_off.size] = ent;
        } else {
          assertmsg("<dev string:x60>" + ent.script_noteworthy);
        }
      } else if(ent.spawnflags & 2) {
        if(!isDefined(button.ai_sight_brushes)) {
          button.ai_sight_brushes = [];
        }

        ent notsolid();
        ent hide();
        button.ai_sight_brushes[button.ai_sight_brushes.size] = ent;
      } else {
        button.doors[button.doors.size] = ent;
      }

      continue;
    }

    if(ent.classname == "script_origin") {
      button.entsound = ent;
    }
  }

  if(!isDefined(button.entsound) && button.doors.size) {
    button.entsound = sortbydistance(button.doors, button.origin)[0];
  }

  foreach(door in button.doors) {
    assert(isDefined(door.target), "<dev string:x8e>");
    door.posclosed = door.origin;
    door.posopen = utility::getStruct(door.target, "targetname").origin;
    door.distmove = distance(door.posopen, door.posclosed);
    door.no_moving_unresolved_collisions = 0;

    if(!button.start_closed) {
      door.origin = door.posopen;
    }

    if(isDefined(door.script_parameters)) {
      door door_parse_parameters(door.script_parameters);
    }
  }
}

function door_think() {
  button = self;
  startstate = button.start_closed ? 0 : 2;
  button door_state_change(startstate, 1);

  while(true) {
    button.statedone = undefined;
    button.stateinterrupted = undefined;
    button utility::waittill_any("door_state_done", "door_state_interrupted");

    if(isDefined(button.statedone) && button.statedone) {
      statenext = button door_state_next(button.statecurr);
      button door_state_change(statenext, 0);
      continue;
    }

    if(isDefined(button.stateinterrupted) && button.stateinterrupted) {
      button door_state_change(4, 0);
      continue;
    }

    assertmsg("<dev string:xce>");
  }
}

function door_state_next(state) {
  button = self;
  statenext = undefined;

  if(state == 0) {
    statenext = 3;
  } else if(state == 2) {
    statenext = 1;
  } else if(state == 1) {
    statenext = 0;
  } else if(state == 3) {
    statenext = 2;
  } else if(state == 4) {
    assert(isDefined(button.stateprev), "<dev string:x10b>");
    statenext = button.stateprev;
  } else {
    assertmsg("<dev string:x15d>" + state);
  }

  return statenext;
}

function door_state_update(nosound) {
  button = self;
  button endon(#"door_state_interrupted");
  button.statedone = undefined;

  if(button.statecurr == 0 || button.statecurr == 2) {
    if(!nosound) {
      foreach(door in button.doors) {
        if(isDefined(door.stop_sound)) {
          door stoploopsound();
          door playsoundonmovingent(door.stop_sound);
        }
      }
    }

    if(isDefined(button.lights_on)) {
      foreach(light in button.lights_on) {
        light show();
      }
    }

    foreach(door in button.doors) {
      if(button.statecurr == 0) {
        if(isDefined(button.ai_sight_brushes)) {
          foreach(var_3e81356516df0ef1 in button.ai_sight_brushes) {
            var_3e81356516df0ef1 show();
          }
        }
      } else if(isDefined(button.ai_sight_brushes)) {
        foreach(var_3e81356516df0ef1 in button.ai_sight_brushes) {
          var_3e81356516df0ef1 hide();
        }
      }

      if(isDefined(door.script_noteworthy)) {
        if(door.script_noteworthy == "clockwise_wheel" || door.script_noteworthy == "counterclockwise_wheel") {
          door rotatevelocity((0, 0, 0), 0.1);
        }
      }

      if(door.no_moving_unresolved_collisions) {
        door.unresolved_collision_func = undefined;
      }
    }

    isusable = !button.one_time_use || !button.hasbeenused;

    if(isusable) {
      hintstring = button.statecurr == 0 ? &"mp/door_use_open" : &"mp/door_use_close";
      button makeusable();

      if(!game_utility::function_d3f8957534dc62af()) {
        button setHintString(hintstring);
      }

      button waittill(#"trigger");

      if(isDefined(button.button_sound)) {
        button playSound(button.button_sound);
      }

      button.hasbeenused = 1;
    } else {
      button waittill(#"forever");
    }
  } else if(button.statecurr == 1 || button.statecurr == 3) {
    if(isDefined(button.lights_off)) {
      foreach(light in button.lights_off) {
        light show();
      }
    }

    button makeunusable();

    if(button.statecurr == 1) {
      button thread door_state_on_interrupt();

      foreach(door in button.doors) {
        if(isDefined(door.script_noteworthy)) {
          timemove = button.doormovetime ?? 3;
          posgoal = button.statecurr == 1 ? door.posclosed : door.posopen;
          distremaining = distance(door.origin, posgoal);
          time = max(0.1, distremaining / door.distmove * timemove);
          timeease = max(time * 0.25, 0.05);
          angulardistance = 360 * distremaining / 94.2;

          if(door.script_noteworthy == "clockwise_wheel") {
            door rotatevelocity((0, 0, -1 * angulardistance / time), time, timeease, timeease);
            continue;
          }

          if(door.script_noteworthy == "counterclockwise_wheel") {
            door rotatevelocity((0, 0, angulardistance / time), time, timeease, timeease);
          }
        }
      }
    } else if(button.statecurr == 3) {
      if(isDefined(button.open_interrupt) && button.open_interrupt) {
        button thread door_state_on_interrupt();
      }

      foreach(door in button.doors) {
        if(isDefined(door.script_noteworthy)) {
          timemove = button.doormovetime ?? 3;
          posgoal = button.statecurr == 1 ? door.posclosed : door.posopen;
          distremaining = distance(door.origin, posgoal);
          time = max(0.1, distremaining / door.distmove * timemove);
          timeease = max(time * 0.25, 0.05);
          angulardistance = 360 * distremaining / 94.2;

          if(door.script_noteworthy == "clockwise_wheel") {
            door rotatevelocity((0, 0, angulardistance / time), time, timeease, timeease);
            continue;
          }

          if(door.script_noteworthy == "counterclockwise_wheel") {
            door rotatevelocity((0, 0, -1 * angulardistance / time), time, timeease, timeease);
          }
        }
      }
    }

    wait 0.1;
    button childthread door_state_update_sound();
    timemove = button.doormovetime ?? 3;
    timemax = undefined;

    foreach(door in button.doors) {
      posgoal = button.statecurr == 1 ? door.posclosed : door.posopen;

      if(door.origin != posgoal) {
        time = max(0.1, distance(door.origin, posgoal) / door.distmove * timemove);
        timeease = max(time * 0.25, 0.05);
        door moveTo(posgoal, time, timeease, timeease);
        door movers::notify_moving_platform_invalid();

        if(door.no_moving_unresolved_collisions) {
          door.unresolved_collision_func = &movers::unresolved_collision_void;
        }

        if(!isDefined(timemax) || time > timemax) {
          timemax = time;
        }
      }
    }

    if(isDefined(timemax)) {
      wait timemax;
    }
  } else if(button.statecurr == 4) {
    foreach(door in button.doors) {
      door moveTo(door.origin, 0.05, 0, 0);
      door movers::notify_moving_platform_invalid();

      if(door.no_moving_unresolved_collisions) {
        door.unresolved_collision_func = undefined;
      }

      if(isDefined(door.script_noteworthy)) {
        if(door.script_noteworthy == "clockwise_wheel" || door.script_noteworthy == "counterclockwise_wheel") {
          door rotatevelocity((0, 0, 0), 0.05);
        }
      }
    }

    assert(isDefined(button.stateprev) && (button.stateprev == 1 || button.stateprev == 3), "<dev string:x178>");

    if(isDefined(button.lights_off)) {
      foreach(light in button.lights_off) {
        light show();
      }
    }

    button.entsound stoploopsound();

    foreach(door in button.doors) {
      if(isDefined(door.interrupt_sound)) {
        door playSound(door.interrupt_sound);
      }
    }

    wait 1;
  } else {
    assertmsg("<dev string:x15d>" + button.statecurr);
  }

  button.statedone = 1;

  foreach(door in button.doors) {
    door.statedone = 1;
  }

  button notify(#"door_state_done");
}

function door_state_update_sound() {
  button = self;
  var_d864d94e48f44bc4 = 1;
  var_9a7f6c43360cdae6 = 1;
  sound_length = 0;

  if(button.statecurr == 3 || button.statecurr == 1) {
    foreach(door in button.doors) {
      if(isDefined(door.start_sound)) {
        door playsoundonmovingent(door.start_sound);
        sound_length = lookupsoundlength(door.start_sound) / 1000;
        var_d864d94e48f44bc4 = 0;
      }
    }

    if(var_d864d94e48f44bc4) {
      if(!isDefined(button.entsound)) {
        button.entsound = button;
      }

      if(button.statecurr == 3) {
        if(soundexists("scrpt_door_wood_double_open")) {
          sound_length = lookupsoundlength("scrpt_door_wood_double_open") / 1000;
          playsoundatpos(button.entsound.origin, "scrpt_door_wood_double_open");
        }
      } else if(button.statecurr == 1) {
        if(soundexists("scrpt_door_wood_double_close")) {
          sound_length = lookupsoundlength("scrpt_door_wood_double_close") / 1000;
          playsoundatpos(button.entsound.origin, "scrpt_door_wood_double_close");
        }
      }
    }
  }

  wait sound_length * 0.3;

  if(button.statecurr == 3 || button.statecurr == 1) {
    foreach(door in button.doors) {
      if(isDefined(door.loop_sound)) {
        if(door.loop_sound != "none") {
          door playLoopSound(door.loop_sound);
        }

        var_9a7f6c43360cdae6 = 0;
      }
    }

    if(var_9a7f6c43360cdae6) {
      if(soundexists("")) {
        button.entsound playLoopSound("");
      }
    }
  }
}

function door_state_change(state, nosound) {
  button = self;

  if(isDefined(button.statecurr)) {
    door_state_exit(button.statecurr);
    button.stateprev = button.statecurr;
  }

  button.statecurr = state;
  button thread door_state_update(nosound);
}

function door_state_exit(state) {
  button = self;

  if(state == 0 || state == 2) {
    if(isDefined(button.lights_on)) {
      foreach(light in button.lights_on) {
        light hide();
      }
    }

    return;
  }

  if(state == 1 || state == 3) {
    if(isDefined(button.lights_off)) {
      foreach(light in button.lights_off) {
        light hide();
      }
    }

    button.entsound stoploopsound();

    foreach(door in button.doors) {
      if(isDefined(door.loop_sound)) {
        door stoploopsound();
      }
    }

    return;
  }

  if(state != 4) {
    assertmsg("<dev string:x15d>" + state);
  }
}

function door_state_on_interrupt() {
  button = self;
  button endon(#"door_state_done");

  if(!isDefined(button.trigblock)) {
    return;
  }

  filtered_triggers = [];

  foreach(trigger in button.trigblock) {
    if(button.statecurr == 1) {
      if(isDefined(trigger.not_closing) && trigger.not_closing == 1) {
        continue;
      }
    } else if(button.statecurr == 3) {
      if(isDefined(trigger.not_opening) && trigger.not_opening == 1) {
        continue;
      }
    }

    filtered_triggers[filtered_triggers.size] = trigger;
  }

  if(filtered_triggers.size > 0) {
    interrupter = button waittill_any_triggered_return_triggerer(filtered_triggers);

    if(!isDefined(interrupter.fauxdead) || interrupter.fauxdead == 0) {
      button.stateinterrupted = 1;
      button notify(#"door_state_interrupted");
    }
  }
}

function waittill_any_triggered_return_triggerer(triggers) {
  button = self;

  foreach(trigger in triggers) {
    button thread return_triggerer(trigger);
  }

  button waittill(#"interrupted");
  return button.interrupter;
}

function return_triggerer(trigger) {
  button = self;
  button endon(#"door_state_done");
  button endon(#"interrupted");

  while(true) {
    trigger waittill(#"trigger", ent);

    if(isDefined(trigger.prone_only) && trigger.prone_only == 1) {
      if(isPlayer(ent)) {
        stance = ent getstance();

        if(stance != "prone") {
          continue;
        } else {
          var_756d94946ed55e36 = vectorNormalize(anglesToForward(ent.angles));
          var_e95203f9d926fe2a = vectorNormalize(trigger.origin - ent.origin);
          dot = vectordot(var_756d94946ed55e36, var_e95203f9d926fe2a);

          if(dot > 0) {
            continue;
          }
        }
      }
    }

    break;
  }

  button.interrupter = ent;
  button notify(#"interrupted");
}

function button_parse_parameters(parameters) {
  button = self;
  button.button_sound = undefined;

  if(!isDefined(parameters)) {
    parameters = "";
  }

  params = strtok(parameters, ";");

  foreach(param in params) {
    toks = strtok(param, "=");

    if(toks.size != 2) {
      continue;
    }

    if(toks[1] == "undefined" || toks[1] == "default") {
      button.params[toks[0]] = undefined;
      continue;
    }

    switch (toks[0]) {
      case #"hash_1e106e4c46349825":
        button.open_interrupt = utility::string_to_bool(toks[1]);
        break;
      case #"hash_6b61f3acb03c8ba1":
        button.button_sound = toks[1];
        break;
      case #"hash_4f3615defbb56240":
        button.start_closed = utility::string_to_bool(toks[1]);
        break;
      case #"hash_cf9b0fd30cea035":
        button.one_time_use = utility::string_to_bool(toks[1]);
        break;
      default:
        break;
    }
  }
}

function door_parse_parameters(parameters) {
  door = self;
  door.start_sound = undefined;
  door.stop_sound = undefined;
  door.loop_sound = undefined;
  door.interrupt_sound = undefined;

  if(!isDefined(parameters)) {
    parameters = "";
  }

  params = strtok(parameters, ";");

  foreach(param in params) {
    toks = strtok(param, "=");

    if(toks.size != 2) {
      continue;
    }

    if(toks[1] == "undefined" || toks[1] == "default") {
      door.params[toks[0]] = undefined;
      continue;
    }

    switch (toks[0]) {
      case #"hash_5c3e74aaa13bc78d":
        door.stop_sound = toks[1];
        break;
      case #"hash_9e73d538861d053c":
        door.interrupt_sound = toks[1];
        break;
      case #"hash_78225775c0698cc3":
        door.loop_sound = toks[1];
        break;
      case #"hash_1e106e4c46349825":
        door.open_interrupt = utility::string_to_bool(toks[1]);
        break;
      case #"hash_4d982a4c5ddaeacf":
        door.start_sound = toks[1];
        break;
      case #"hash_82406ab59ce5c4df":
        door.unresolved_collision_nodes = getnodearray(toks[1], #targetname);
        break;
      case #"hash_16b31759aeac5f43":
        door.no_moving_unresolved_collisions = utility::string_to_bool(toks[1]);
        break;
      case #"hash_edda8e2907d42dc0":
        door.material = toks[1];
        break;
      default:
        break;
    }
  }
}

function trigger_parse_parameters(parameters) {
  trigger = self;

  if(!isDefined(parameters)) {
    parameters = "";
  }

  params = strtok(parameters, ";");

  foreach(param in params) {
    toks = strtok(param, "=");

    if(toks.size != 2) {
      continue;
    }

    if(toks[1] == "undefined" || toks[1] == "default") {
      trigger.params[toks[0]] = undefined;
      continue;
    }

    switch (toks[0]) {
      case #"hash_9d83eef6d488a45":
        trigger.not_opening = utility::string_to_bool(toks[1]);
        break;
      case #"hash_5f7e7fdb9440ae8e":
        trigger.not_closing = utility::string_to_bool(toks[1]);
        break;
      case #"hash_74a33663cf817e18":
        trigger.prone_only = utility::string_to_bool(toks[1]);
        break;
      default:
        break;
    }
  }
}

function bashmonitor() {
  if(self.islean || game_utility_mp::runleanthreadmode()) {
    return;
  }

  self endon(#"hash_91cd175c420907b2");
  self notify(#"hash_77808edc4adedb4f");
  self endon(#"hash_77808edc4adedb4f");
  thread monitordamage();

  while(true) {
    self.doorcenter = self.origin + anglesToForward(self.angles) * self.length * 0.5 + anglestoup(self.angles) * self.height * 0.5;
    players = getplayersinradius(self.origin, 250);

    if(players.size > 0) {
      foreach(player in players) {
        if(bashproxcheck(player) && shouldbashopen(player)) {
          thread bashopen(player, player.origin);
        }
      }

      waitframe();
      continue;
    }

    wait 0.1;
  }
}

function bashproxcheck(player) {
  d = distancesquared(player.origin, self.doorcenter);
  range = 4900;
  return d < range;
}

function shouldbashopen(player) {
  if(!player::isreallyalive(player)) {
    return false;
  }

  playerfwd = anglesToForward(player.angles);

  if(utility::within_fov(player.origin + playerfwd * -45, player.angles, self.doorcenter, cos(43))) {
    doorright = anglestoright(self.angles);
    var_5963558a46c145b6 = vectorNormalize(self.doorcenter - player getEye());
    var_a1bac411bbdfb44f = vectordot(playerfwd, var_5963558a46c145b6);
    var_433a75af1de5a48 = vectordot(playerfwd, doorright);
    playervelocity = player getvelocity();
    var_e01e5067d0b2903d = vectordot(vectorNormalize(playervelocity), (0, 0, 1));

    if((length(playervelocity) >= 200 || player killstreak::isjuggernaut() && length(playervelocity) >= 140) && abs(var_e01e5067d0b2903d) < 0.75 && abs(var_433a75af1de5a48) > 0.75 && var_a1bac411bbdfb44f > 0.75) {
      handletag = self gettagorigin("tag_door_handle", 1);

      if(isDefined(handletag)) {
        trace = trace::ray_trace(player getEye(), handletag, player, level.doorcontentoverride, 0);

        if(trace["entity"] == self) {
          return true;
        }
      } else {
        return true;
      }
    }
  }

  return false;
}

function bashopen(player, pos) {
  thread checktriggeralarm(player);
  thread changestate(5);

  if(self.bashed) {
    return;
  }

  if(!isDefined(self.useprompt)) {
    self.bashed = 1;
  }

  origin = self.origin;
  angles = self.angles;
  right = anglestoright(angles);
  normal = vectorNormalize(pos - self.origin);
  dot = vectordot(right, normal);
  openleft = dot > 0;
  bash_yaw = undefined;

  if(isPlayer(player)) {
    if(!isai(player)) {
      thread bashpresentation(player);
    } else {
      self notify(#"ai_opened");
    }
  }

  if(isDefined(self.material)) {
    if(self.material == "metal") {
      playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_heavy_metal_single_bash");
    } else if(self.material == "wood") {
      playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_wood_barn_bash");
    }
  } else {
    playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_wood_double_bash");
  }

  if(openleft) {
    bash_yaw = self.baseangles[1] + self.max_yaw_left;
  } else {
    bash_yaw = self.baseangles[1] - self.max_yaw_right;
  }

  if(bash_yaw > 360) {
    bash_yaw -= 360;
  } else if(bash_yaw < 0) {
    bash_yaw += 360;
  }

  maxbashtime = 0.35;
  minbashtime = 0.15;
  timefactor = math::normalize_value(0, 170, bash_yaw);
  bashtime = math::factor_value(maxbashtime, minbashtime, timefactor);
  current_angles = self.angles;
  current_yaw = current_angles[1];

  if(current_yaw > 360) {
    current_yaw -= 360;
  } else if(current_yaw < 0) {
    current_yaw += 360;
  }

  currentdiff = angle_diff(current_yaw, self.baseangles[1]);
  bashdiff = angle_diff(bash_yaw, self.baseangles[1]);
  currentfwd = anglesToForward(current_angles);
  baseright = anglestoright(self.baseangles);
  var_be7588dbd21c836e = vectordot(currentfwd, baseright) < 0;

  if(openleft) {
    if(!var_be7588dbd21c836e) {
      bashdiff += currentdiff;
    } else {
      bashdiff -= currentdiff;
    }
  } else {
    if(var_be7588dbd21c836e) {
      bashdiff += currentdiff;
    } else {
      bashdiff -= currentdiff;
    }

    bashdiff *= -1;
  }

  var_3c9d7fe0d5ce8228 = (0, bashdiff, 0);
  self rotateby(var_3c9d7fe0d5ce8228, bashtime);
  wait bashtime;
  self.lastpushtime = gettime();
  thread changestate(6);

  if(!isDefined(self.useprompt)) {
    self.statecurr = 2;

    if(!game_utility::function_d3f8957534dc62af()) {
      self.trigger setHintString(&"mp/door_use_close");
    }
  }

  self.bashed = 0;
  bounceback_time = randomfloatrange(3, 5);
  bounceback_yaw = randomfloatrange(0.25, 2.5);

  if(openleft) {
    bounceback_yaw *= -1;
  }

  self rotateYaw(bounceback_yaw, bounceback_time, 0.5, bounceback_time - 0.5);
}

function bashpresentation(player) {
  player playRumbleOnEntity("grenade_rumble");
  player earthquakeforplayer(0.35, 0.5, player.origin, 200);
}

function monitordamage() {
  self endon(#"hash_91cd175c420907b2");
  self notify(#"monitordamage");
  self endon(#"monitordamage");
  self setCanDamage(1);
  damage = undefined;
  attacker = undefined;
  direction_vec = undefined;
  meansofdeath = undefined;
  modelname = undefined;
  tagname = undefined;
  partname = undefined;
  idflags = undefined;
  objweapon = undefined;
  origin = undefined;
  angles = undefined;
  normal = undefined;
  inflictor = undefined;

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isDefined(meansofdeath)) {
      if(meansofdeath == "MOD_MELEE") {
        if(self.issaloonstyle) {
          self.otherdoor thread bashopen(attacker, attacker.origin);
        }

        thread bashopen(attacker, attacker.origin);
        continue;
      }

      if(meansofdeath == "MOD_EXPLOSIVE" || meansofdeath == "MOD_GRENADE" || meansofdeath == "MOD_GRENADE_SPLASH" || meansofdeath == "MOD_PROJECTILE") {
        ismolotov = isDefined(objweapon) && isDefined(objweapon.basename) && (objweapon.basename == "molotov_mp" || objweapon.basename == "thermite_mp" || objweapon.basename == "thermite_ap_mp" || objweapon.basename == "thermite_av_mp");

        if(damage > 10 && !ismolotov) {
          thread bashopen(inflictor, point);
        }

        continue;
      }

      if(isDefined(objweapon) && objweapon.basename == "pac_sentry_turret_mp" && (meansofdeath == "MOD_PROJECTILE" || meansofdeath == "MOD_PROJECTILE_SPLASH")) {
        thread bashopen(inflictor, point);
      }
    }
  }
}

function openmonitor() {
  self endon(#"hash_91cd175c420907b2");

  if(self.state == 7 || game_utility_mp::runleanthreadmode()) {
    return;
  }

  if(self.islean || 0 || -1) {
    if(!game_utility::function_d3f8957534dc62af()) {
      self.useprompt setHintString(&"mp/door_use_open");
    }
  } else if(!game_utility::function_d3f8957534dc62af()) {
    self.useprompt setHintString(&"mp/door_use_open_double");
  }

  self.useprompt sethintdisplayrange(200);

  while(true) {
    self.useprompt waittill(#"trigger_progress", player);

    if(player meleeButtonPressed()) {
      continue;
    }

    if(player utility::isusingremote()) {
      continue;
    }

    buttontime = 0;

    while(buttontime < 0.1) {
      if(!player useButtonPressed()) {
        break;
      }

      buttontime += level.framedurationseconds;
      waitframe();
    }

    if(self.state == 7) {
      handletag = self gettagorigin("tag_door_handle", 1);

      if(isDefined(handletag)) {
        playsoundatpos(handletag, "door_locked");
      } else {
        playsoundatpos(self.origin + (0, 0, 42), "door_locked");
      }

      continue;
    }

    if(self.islean) {
      thread cheapopen(player);
      return;
    }

    if(-1 && player playerads() > 0.9) {
      thread ajar(player);
      return;
    }

    thread cheapopen(player);
  }
}

function cheapopen(player) {
  thread checktriggeralarm(player);
  origin = self.useprompt.origin;
  angles = self.angles;
  right = anglestoright(angles);
  normal = vectorNormalize(player.origin - origin);
  dot = vectordot(right, normal);
  openleft = dot > 0;

  if(isDefined(self.material)) {
    if(self.material == "metal") {
      playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_heavy_metal_single_open");
    } else if(self.material == "wood") {
      playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_wood_barn_open");
    }
  } else {
    playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_wood_double_open");
  }

  thread changestate(3);
  targetyaw = openleft ? self.max_yaw_left : self.max_yaw_right * -1;
  openangles = (self.baseangles[0], self.baseangles[1] + targetyaw, self.baseangles[2]);
  self rotateTo(openangles, 0.666, 0, 0.333);

  if(isDefined(self.otherdoor) && self.issaloonstyle) {
    targetyaw = !openleft ? self.otherdoor.max_yaw_left : self.otherdoor.max_yaw_right * -1;
    openangles = (self.otherdoor.baseangles[0], self.otherdoor.baseangles[1] + targetyaw, self.otherdoor.baseangles[2]);
    self.otherdoor rotateTo(openangles, 0.666, 0, 0.333);
  }

  wait 0.666;
  self.lastpushtime = gettime();
  thread changestate(2);

  if(isDefined(self.otherdoor) && self.issaloonstyle) {
    self.otherdoor thread changestate(2);
  }
}

function ajar(player) {
  thread checktriggeralarm(player);
  thread changestate(6);
  origin = self.useprompt.origin;
  angles = self.angles;
  right = anglestoright(angles);
  normal = vectorNormalize(player.origin - origin);
  dot = vectordot(right, normal);
  openleft = dot > 0;
  time = 0.5;
  yaw_angle = openleft ? 15 : -15;
  player playRumbleOnEntity("damage_heavy");

  if(isDefined(self.material)) {
    if(self.material == "metal") {
      playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_heavy_metal_single_start_peek");
    } else if(self.material == "wood") {
      playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_wood_barn_start_peek");
    }
  } else {
    playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_wood_double_start_peek");
  }

  self rotateYaw(yaw_angle, time, time * 0.25, time * 0.75);

  if(isDefined(self.otherdoor) && self.issaloonstyle) {
    self.otherdoor thread changestate(6);
    yaw_angle = !openleft ? 15 : -15;
    self.otherdoor rotateYaw(yaw_angle, time, time * 0.25, time * 0.75);
  }

  self.lastpushtime = gettime();
}

function pushmonitor() {
  if(self.islean) {
    return;
  }

  self endon(#"hash_91cd175c420907b2");
  self notify(#"hash_b0d6408cdb5dac31");
  self endon(#"hash_b0d6408cdb5dac31");
  wait 0.5;

  while(true) {
    players = getplayersinradius(self.origin, 250);

    if(players.size > 0) {
      foreach(player in players) {
        if(pushproxcheck(player)) {
          push(player);
          self.lastpushtime = gettime();
          door_destroynavobstacle();
        }
      }
    }

    if(isDefined(self.lastpushtime) && gettime() > self.lastpushtime + 2000) {
      door_createnavobstacle();
    }

    waitframe();
  }
}

function pushproxcheck(player) {
  self.doorcenter = self.origin + anglesToForward(self.angles) * self.length * 0.5 + anglestoup(self.angles) * self.height * 0.5;

  if(player.origin[2] > self.origin[2] + self.height || player.origin[2] + 70 < self.origin[2]) {
    return false;
  }

  d = distance2dsquared(player.origin, self.doorcenter);
  range = 900;
  return d < range;
}

function push(player) {
  max_dist = 26;
  min_dist = 0;
  max_push = 25;
  endpoint = self.origin + anglesToForward(self.angles) * 28;
  dist = distance2d(player.origin, endpoint);
  percent = math::normalize_value(min_dist, max_dist, dist);
  amount = max_push * (1 - percent);

  if(amount == 0) {
    return;
  }

  origin = self.useprompt.origin;
  angles = self.angles;
  right = anglestoright(angles);
  normal = vectorNormalize(player.origin - origin);
  dot = vectordot(right, normal);
  openleft = dot > 0;
  currentyaw = self.angles[1];
  isright = openleft == 1 ? 1 : -1;
  target_yaw = currentyaw + amount * isright;
  angle_diff = angle_diff(target_yaw, self.baseangles[1]);

  if(openleft) {
    if(angle_diff > self.max_yaw_left) {
      self.debug_activity = "Pushed to max left yaw of " + self.max_yaw_left;
      self.angles = (self.angles[0], self.baseangles[1] + self.max_yaw_left, self.angles[2]);
      return;
    }
  } else if(angle_diff > self.max_yaw_right) {
    self.debug_activity = "Pushed to max right yaw of " + self.max_yaw_right;
    self.angles = (self.angles[0], self.baseangles[1] - self.max_yaw_right, self.angles[2]);
    return;
  }

  self.debug_activity = "<dev string:x1c2>" + target_yaw;

  self.angles = (self.angles[0], target_yaw, self.angles[2]);
}

function autoclosemonitor() {
  if(self.islean) {
    return;
  }

  self endon(#"hash_91cd175c420907b2");
  self notify(#"hash_a039f1d029ab68b4");
  self endon(#"hash_a039f1d029ab68b4");
  wait 0.5;

  while(true) {
    if(angle_diff(self.angles[1], self.baseangles[1]) < 40) {
      if(isDefined(self.lastpushtime) && gettime() > self.lastpushtime + 3000) {
        players = getplayersinradius(self.origin, 250);

        if(players.size == 0) {
          thread closedoor(1);
        }
      }
    }

    waitframe();
  }
}

function changestate(newstate) {
  if(!isDefined(self.useprompt)) {
    return;
  }

  switch (self.state) {
    case 0:
      break;
    case 1:
      break;
    case 2:
      break;
    case 3:
      break;
    case 4:
      break;
    case 5:
      break;
    case 6:
      break;
    case 7:
      if(isDefined(self.useprompt)) {
        self.useprompt sethinticon("icon_door_unlocked");
      }

      break;
    case 8:
      break;
  }

  self.state = newstate;
  self notify(#"hash_91cd175c420907b2");

  switch (newstate) {
    case 0:
      door_destroynavobstacle();
      door_disableaudioportal();
      thread openmonitor();
      thread bashmonitor();
      thread lockmonitor();
      thread alarmmonitor();
      thread ajarmonitor();
      break;
    case 1:
      door_destroynavobstacle();
      break;
    case 2:
      door_createnavobstacle();
      door_enableaudioportal();
      thread closemonitor();
      thread bashmonitor();
      break;
    case 3:
      door_destroynavobstacle();
      door_enableaudioportal();
      break;
    case 4:
      break;
    case 5:
      break;
    case 6:
      door_enableaudioportal();
      thread closemonitor();
      thread pushmonitor();
      thread bashmonitor();
      thread autoclosemonitor();
      break;
    case 7:
      if(isDefined(self.useprompt)) {
        self.useprompt sethintdisplayrange(300);
        self.useprompt sethinticon("icon_door_locked");
        self.useprompt setHintString(&"mp/door_use_locked");
      }

      thread openmonitor();
      thread breachmonitor();
      break;
    case 8:
      thread openmonitor();
      thread bashmonitor();
      thread removealarmmonitor();
      thread disownalarmmonitor();
      break;
  }

  thread updatelockpromptvisibility();
  thread updatealarmpromptvisibility();

  if(isDefined(self.otherdoor)) {
    self.otherdoor thread updatealarmpromptvisibility();
  }
}

function updatestate() {
  switch (self.state) {
    case 0:
      break;
    case 1:
      break;
    case 2:
      break;
    case 3:
      break;
    case 4:
      break;
    case 5:
      break;
    case 6:
      break;
    case 7:
      break;
    case 8:
      break;
  }
}

function closemonitor() {
  self endon(#"hash_91cd175c420907b2");

  if(game_utility_mp::runleanthreadmode()) {
    return;
  }

  self.useprompt makeusable();

  if(!game_utility::function_d3f8957534dc62af()) {
    self.useprompt setHintString(&"mp/door_use_close");
  }

  self.useprompt sethintdisplayrange(200);
  self.useprompt sethintdisplayfov(120);
  self.useprompt setuserange(125);
  self.useprompt setusefov(120);

  while(true) {
    self.useprompt waittill(#"trigger_progress", player);

    if(player meleeButtonPressed()) {
      continue;
    }

    if(player utility::isusingremote()) {
      continue;
    }

    buttontime = 0;

    while(buttontime < 0.1) {
      if(!player useButtonPressed()) {
        break;
      }

      buttontime += level.framedurationseconds;
      waitframe();
    }

    thread closedoor();
  }
}

function closedoor(wasauto) {
  if(isDefined(self.material)) {
    if(self.material == "metal") {
      playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_heavy_metal_single_close");
    } else if(self.material == "wood") {
      playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_wood_barn_close");
    }
  } else {
    playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_wood_double_close");
  }

  thread changestate(1);
  closeduration = 0.666;

  if(wasauto) {
    closeduration *= 3;
  }

  self rotateTo(self.baseangles, closeduration, 0, 0.333);

  if(isDefined(self.otherdoor) && self.issaloonstyle) {
    self.otherdoor rotateTo(self.otherdoor.baseangles, closeduration, 0, 0.333);
  }

  wait closeduration;
  waitframe();

  if(angle_diff(self.angles[1], self.baseangles[1]) < 1) {
    thread changestate(0);
  } else {
    thread changestate(6);
  }

  if(isDefined(self.otherdoor) && self.issaloonstyle) {
    if(angle_diff(self.otherdoor.angles[1], self.otherdoor.baseangles[1]) < 1) {
      self.otherdoor thread changestate(0);
      return;
    }

    self.otherdoor thread changestate(6);
  }
}

function angle_diff(value1, value2) {
  return 180 - abs(abs(value1 - value2) - 180);
}

function amortizeyawtraces() {
  level.doorphase = 0;
  level.doortracequeue = 0;
  var_d344f2593accf664 = [];
  var_610d5d8ba7b79cc0 = [];
  level.doortracemetrics = spawnStruct();
  level.doortracemetrics.doorcount = level.doors.size;
  level.doortracemetrics.totaltracecount = 0;
  level.doortracemetrics.tracecountbyphase = [];
  level.doortracemetrics.tracetimebyphase = [];
  level.doortracemetrics.totaltime = 0;
  level.doortracemetrics.totalwaitframes = 0;
  level.waitcycles = 0;
  level.doortraces = 0;
  waitframe();
  level.doortracemetrics.totaltime = gettime();
  var_610d5d8ba7b79cc0[0] = level.doortracemetrics.totaltime;

  while(true) {
    if(level.doortracequeue == 0) {
      currenttime = gettime();
      var_610d5d8ba7b79cc0[level.doorphase] = currenttime - var_610d5d8ba7b79cc0[level.doorphase];
      var_d344f2593accf664[level.doorphase] = level.doortraces;
      level.doortracemetrics.totaltracecount += level.doortraces;
      level.doortraces = 0;
      level.doortracemetrics.totalwaitframes += level.waitcycles;
      level.waitcycles = 0;
      level.doorphase++;
      level notify(#"hash_66c428278f6e663c");

      if(level.doorphase < 3) {
        var_610d5d8ba7b79cc0[level.doorphase] = currenttime;
      } else {
        break;
      }
    }

    waitframe();
  }

  level.doortracemetrics.totaltime = gettime() - level.doortracemetrics.totaltime;
  level.doortracemetrics.tracecountbyphase = var_d344f2593accf664;
  level.doortracemetrics.tracetimebyphase = var_610d5d8ba7b79cc0;
}

function get_max_yaws() {
  thread get_max_yaw(1);
  thread get_max_yaw(0);
}

function get_max_yaw(left) {
  if(left) {
    if(isDefined(self.script_max_left_angle)) {
      self.max_yaw_left = self.script_max_left_angle;
      return;
    }
  } else if(isDefined(self.script_max_right_angle)) {
    self.max_yaw_right = self.script_max_right_angle;
    return;
  }

  testyaw = 90;
  testincrement = 10;
  safeyaw = 0;

  while(level.doorphase < 3) {
    safeyaw = get_max_yaw_internal(testyaw, testincrement, left);

    if(left) {
      self.max_yaw_left = safeyaw;
    } else {
      self.max_yaw_right = safeyaw;
    }

    if(safeyaw == 100) {
      break;
    }

    testincrement *= 0.5;
    testyaw = safeyaw + testincrement;
    level waittill(#"hash_66c428278f6e663c");
  }

  safeyaw = max(safeyaw, 90);

  if(left) {
    self.max_yaw_left = safeyaw;
    return;
  }

  self.max_yaw_right = safeyaw;
}

function get_max_yaw_internal(test_yaw, increment, left) {
  if(!isDefined(self.traces)) {
    self.traces = 0;
  }

  if(!isDefined(level.doortraces)) {
    level.doortraces = 0;
  }

  failed_once = 0;
  finished = 0;
  level.doortracequeue++;
  waitframe();

  while(!finished) {
    if(test_yaw > 100) {
      level.currentdoor = undefined;
      level.doortracequeue--;
      return 100;
    }

    while(isDefined(level.currentdoor) && self != level.currentdoor) {
      waitframe();
    }

    if(!isDefined(level.currentdoor)) {
      level.currentdoor = self;
    }

    safe_yaw = yaw_collision_check(test_yaw, increment, left);

    if(safe_yaw) {
      if(failed_once) {
        finish = 1;
      }

      test_yaw += increment;
    } else {
      if(!failed_once) {
        failed_once = 1;
      }

      test_yaw -= increment;
      finished = 1;
    }

    self.traces++;
    level.doortraces++;
    currenttime = gettime();

    if(level.doortraceframetime != currenttime) {
      level.doortraceframetime = currenttime;
      level.doortracesthisframe = 0;
    }

    level.doortracesthisframe++;

    if(level.doortracesthisframe == 3) {
      level.doortracesthisframe = 0;
      level.waitcycles++;
      waitframe();
    }
  }

  level.currentdoor = undefined;
  level.doortracequeue--;
  return test_yaw;
}

function yaw_collision_check(yaw, increment, left) {
  if(!left) {
    yaw *= -1;
  }

  trace_angles = self.baseangles + (0, yaw, 0);
  basestart = self.origin + (0, 0, 8);
  testheight = self.height - 16;
  doorfwd = anglesToForward(trace_angles);
  start = basestart + doorfwd * self.length * 0.2;
  end = basestart + doorfwd * (self.length - 2);
  trace = trace::capsule_trace(start, end, 2, testheight, trace_angles, isDefined(self.clip) ? [self, self.clip] : [self], level.doorcontentoverride, 0);

  if(getdvarint(@ "hash_6985e82f27803483")) {
    color = (1, 1, 1);

    if(trace["fraction"] == 1) {
      color = (0, 1, 0);
    } else {
      color = (1, 0, 0);
    }

    thread debug::drawline(start, end, 600, color);
    thread debug::drawline(start + (0, 0, testheight), end + (0, 0, testheight), 600, color);
    thread debug::drawline(start, start + (0, 0, testheight), 600, color);
    thread debug::drawline(end, end + (0, 0, testheight), 600, color);
  }

  return trace["fraction"] == 1;
}

function perk_doorsensethink() {
  level endon(#"game_ended");

  while(true) {
    foreach(door in level.doors) {
      if(door.state != 0) {
        continue;
      }

      if(level.playerswithdoorsense <= 0) {
        continue;
      }

      var_c4421dee09331ce2 = getplayersinradius(door.origin, 128);

      if(var_c4421dee09331ce2.size == 0) {
        continue;
      }

      foreach(player in var_c4421dee09331ce2) {
        if(isDefined(player.perks["specialty_door_sense"])) {
          perk_doorsense_outlinedoor(player, var_c4421dee09331ce2, door);
        }
      }
    }

    wait 0.1;
  }
}

function perk_doorsense_outlinedoor(var_8d49626e6622d332, var_c4421dee09331ce2, door) {
  enemies = [];

  foreach(player in var_c4421dee09331ce2) {
    if(player.team != var_8d49626e6622d332.team) {
      enemies[enemies.size] = player;
    }
  }

  if(enemies.size == 0) {
    return;
  }

  foreach(enemy in enemies) {
    if(perk_doorsense_othersideofdoorcheck(var_8d49626e6622d332, enemy, door)) {
      outlineid = outline::outlineenableforplayer(door, var_8d49626e6622d332, "outline_nodepth_orange", "equipment");
      thread perk_doorsense_trackoutlinedisable(outlineid, door);
    }
  }
}

function perk_doorsense_outlineenemies(var_8d49626e6622d332, var_c4421dee09331ce2, door) {
  enemies = [];

  foreach(player in var_c4421dee09331ce2) {
    if(player.team != var_8d49626e6622d332.team) {
      enemies[enemies.size] = player;
    }
  }

  if(enemies.size == 0) {
    return;
  }

  foreach(enemy in enemies) {
    if(perk_doorsense_othersideofdoorcheck(var_8d49626e6622d332, enemy, door)) {
      outlineid = outline::outlineenableforplayer(enemy, var_8d49626e6622d332, "outline_nodepth_orange", "equipment");
      thread perk_doorsense_trackoutlinedisable(outlineid, enemy);
    }
  }
}

function perk_doorsense_othersideofdoorcheck(player1, player2, door) {
  var_f464ab9469130bd4 = vectorNormalize(anglestoright(door.angles));
  var_978e828ba4697fa4 = vectorNormalize(player1.origin - door.origin);
  var_1129730bc18e906d = vectorNormalize(player2.origin - door.origin);
  dotplayer1 = vectordot(var_f464ab9469130bd4, var_978e828ba4697fa4);
  dotplayer2 = vectordot(var_f464ab9469130bd4, var_1129730bc18e906d);

  if(dotplayer1 > 0 && dotplayer2 < 0 || dotplayer1 < 0 && dotplayer2 > 0) {
    return true;
  }

  return false;
}

function perk_doorsense_trackoutlinedisable(outlineid, player) {
  wait 0.2;
  outline::outlinedisable(outlineid, player);
}

function onplayerspawned(params) {
  var_82ddc727f162a5ca = isDefined(self.perks["specialty_door_breach"]) || getdvarint(@ "hash_b75e6afff090e790", 0) == 1;
  updatealldoorslockvisibilityforplayer(self, var_82ddc727f162a5ca);
  var_ceebea6285ed4e46 = isDefined(self.perks["specialty_door_alarm"]);
  updatealldoorsalarmvisibilityforplayer(self, var_ceebea6285ed4e46);
}

function updatelockpromptvisibility() {
  if(game_utility_mp::runleanthreadmode()) {
    return;
  }

  while(!isDefined(level.players)) {
    waitframe();
  }

  foreach(player in level.players) {
    var_82ddc727f162a5ca = isDefined(player.perks["specialty_door_breach"]) || getdvarint(@ "hash_b75e6afff090e790", 0) == 1;
    updatelockpromptvisibilityforplayer(player, var_82ddc727f162a5ca);
  }
}

function updatealldoorslockvisibilityforplayer(player, var_82ddc727f162a5ca) {
  foreach(door in level.doors) {
    door updatelockpromptvisibilityforplayer(player, var_82ddc727f162a5ca);
  }
}

function updatelockpromptvisibilityforplayer(player, visibility) {
  if(!isDefined(self.lockprompt)) {
    return;
  }

  statecheck = self.state == 0 || self.state == 7;

  if(statecheck && isDefined(self.otherdoor)) {
    statecheck = self.otherdoor.state == 0 || self.otherdoor.state == 7;
  }

  if(!self.breaching && statecheck) {
    if(visibility) {
      self.lockprompt showtoplayer(player);
      self.lockprompt enableplayeruse(player);
    } else {
      self.lockprompt hidefromplayer(player);
      self.lockprompt disableplayeruse(player);
    }

    return;
  }

  self.lockprompt hidefromplayer(player);
  self.lockprompt disableplayeruse(player);
}

function lockmonitor() {
  if(!isDefined(self.lockprompt) || self.islean || game_utility_mp::runleanthreadmode()) {
    return;
  }

  self endon(#"hash_91cd175c420907b2");

  if(isDefined(self.otherdoor)) {
    while(self.otherdoor.state != 0) {
      waitframe();
    }
  }

  self.lockprompt setHintString(&"mp/door_use_lock");
  self.lockprompt setuseholdduration("duration_medium");
  updatelockpromptvisibility();

  while(true) {
    self.lockprompt waittill(#"trigger", player);

    if(!player::isreallyalive(player)) {
      continue;
    }

    if(player meleeButtonPressed()) {
      continue;
    }

    if(player utility::isusingremote()) {
      continue;
    }

    thread lockdoor();
  }
}

function lockdoor() {
  thread changestate(7);

  if(isDefined(self.otherdoor)) {
    self.otherdoor thread changestate(7);
  }
}

function updatealarmpromptvisibility() {
  if(game_utility_mp::runleanthreadmode()) {
    return;
  }

  while(!isDefined(level.players)) {
    waitframe();
  }

  foreach(player in level.players) {
    var_ceebea6285ed4e46 = isDefined(player.perks["specialty_door_alarm"]);
    updatealarmpromptsvisibilityforplayer(player, var_ceebea6285ed4e46);
  }
}

function updatealldoorsalarmvisibilityforplayer(player, var_ceebea6285ed4e46) {
  foreach(door in level.doors) {
    door updatealarmpromptsvisibilityforplayer(player, var_ceebea6285ed4e46);
  }
}

function updatealarmpromptsvisibilityforplayer(player, canseeprompt) {
  if(!isDefined(self.alarmprompts)) {
    return;
  }

  foreach(alarmprompt in self.alarmprompts) {
    visiblestate = canseeprompt && self.state == 0 || self.state == 8 && isDefined(self.dooralarmprompt) && alarmprompt == self.dooralarmprompt;

    if(visiblestate && isDefined(self.otherdoor)) {
      visiblestate = canseeprompt && self.otherdoor.state == 0 || self.state == 8 && alarmprompt == self.dooralarmprompt;
    }

    if(visiblestate) {
      alarmprompt showtoplayer(player);
      alarmprompt enableplayeruse(player);
      continue;
    }

    alarmprompt hidefromplayer(player);
    alarmprompt disableplayeruse(player);
  }
}

function alarmmonitor() {
  if(self.islean || game_utility_mp::runleanthreadmode()) {
    return;
  }

  self endon(#"hash_91cd175c420907b2");

  if(isDefined(self.otherdoor)) {
    while(self.otherdoor.state != 0) {
      waitframe();
    }
  }

  foreach(alarmprompt in self.alarmprompts) {
    alarmprompt setHintString(&"mp/door_use_alarm");
    alarmprompt setuseholdduration("duration_medium");
  }

  updatealarmpromptvisibility();

  foreach(alarmprompt in self.alarmprompts) {
    thread _alarmmonitorinternal(alarmprompt);
  }
}

function _alarmmonitorinternal(alarmprompt) {
  self endon(#"hash_91cd175c420907b2");

  while(true) {
    alarmprompt waittill(#"trigger", player);

    if(self.state != 0) {
      continue;
    }

    if(!player::isreallyalive(player)) {
      continue;
    }

    if(player meleeButtonPressed()) {
      continue;
    }

    if(player utility::isusingremote()) {
      continue;
    }

    thread alarmdoor(player, alarmprompt);
  }
}

function alarmdoor(alarmowner, alarmprompt) {
  playsoundatpos(alarmprompt.origin, "mp_door_alarm_on");
  self.dooralarment = spawn("script_model", alarmprompt.origin);
  self.dooralarment setModel("shardball_wm");
  self.dooralarment.angles = self.angles;
  self.dooralarment linkTo(self);
  self.dooralarment setentityowner(alarmowner);
  self.dooralarment setotherent(alarmowner);
  self.dooralarment setscriptablepartstate("effects", "planted", 0);
  self.dooralarmowner = alarmowner;
  self.dooralarmprompt = alarmprompt;
  self.dooralarmowner.alarmeddoors[self.dooralarmowner.alarmeddoors.size] = self;

  while(self.dooralarmowner.alarmeddoors.size > 3) {
    var_5632f60031090393 = self.dooralarmowner.alarmeddoors[0];
    var_5632f60031090393 removealarmdoor(0);
  }

  thread changestate(8);

  if(isDefined(self.otherdoor)) {
    self.otherdoor thread changestate(8);
  }
}

function removealarmmonitor() {
  if(!isDefined(self.dooralarmprompt) || self.islean || game_utility_mp::runleanthreadmode()) {
    return;
  }

  self endon(#"hash_91cd175c420907b2");

  if(isDefined(self.otherdoor)) {
    while(self.otherdoor.state != 8) {
      waitframe();
    }
  }

  self.dooralarmprompt setHintString(&"mp/door_use_remove_alarm");
  self.dooralarmprompt setuseholdduration("duration_medium");
  self.dooralarmprompt.owner = self.dooralarmowner;
  self.dooralarmprompt.team = self.dooralarmowner.team;
  updatealarmpromptvisibility();

  while(true) {
    self.dooralarmprompt waittill(#"trigger", player);

    if(self.state != 8) {
      continue;
    }

    if(!player::isreallyalive(player)) {
      continue;
    }

    if(player meleeButtonPressed()) {
      continue;
    }

    if(player utility::isusingremote()) {
      continue;
    }

    thread removealarmdoor(1);
  }
}

function disownalarmmonitor() {
  if(!isDefined(self.dooralarmprompt) || self.islean || game_utility_mp::runleanthreadmode()) {
    return;
  }

  self endon(#"hash_91cd175c420907b2");

  if(isDefined(self.otherdoor)) {
    while(self.otherdoor.state != 8) {
      waitframe();
    }
  }

  while(true) {
    self.dooralarmowner utility::waittill_any("joined_team", "joined_spectators", "disconnect");

    if(self.state != 8) {
      return;
    }

    thread removealarmdoor(0);
  }
}

function removealarmdoor(playsound) {
  if(playsound) {
    playsoundatpos(self.dooralarment.origin, "mp_door_alarm_off");
  }

  if(isDefined(self.dooralarmowner)) {
    self.dooralarmowner.alarmeddoors = arrayremove(self.dooralarmowner.alarmeddoors, self);
  }

  self.dooralarment delete();
  self.dooralarmowner = undefined;
  self.dooralarmprompt = undefined;
  thread changestate(0);

  if(isDefined(self.otherdoor)) {
    self.otherdoor thread changestate(0);
  }
}

function checktriggeralarm(victim) {
  if(self.state != 8) {
    return;
  }

  alarmeddoor = self;

  if(!isDefined(self.dooralarment) && isDefined(self.otherdoor)) {
    alarmeddoor = self.otherdoor;
  }

  if(!isDefined(alarmeddoor.dooralarmowner)) {
    return;
  }

  alarment = alarmeddoor.dooralarment;
  alarmowner = alarmeddoor.dooralarmowner;
  alarmeddoor.dooralarmowner.alarmeddoors = arrayremove(alarmeddoor.dooralarmowner.alarmeddoors, alarmeddoor);
  alarmeddoor.dooralarment = undefined;
  alarmeddoor.dooralarmowner = undefined;
  alarmeddoor.dooralarmprompt = undefined;
  alarmowner killstreaks::givescorefortriggeredalarmeddoor();

  if(isDefined(self.otherdoor)) {
    self.otherdoor thread changestate(0);
  }

  if(player_utility::playersareenemies(victim, alarmowner)) {
    alarment playLoopSound("mp_door_alarm_lp");
    pinglocationenemyteams(self.origin, victim.team);
    alarment setscriptablepartstate("effects", "triggered", 0);
    wait 4;
    alarment stoploopsound();
    alarment delete();
    return;
  }

  playsoundatpos(alarment.origin, "mp_door_alarm_off");
  alarment setscriptablepartstate("effects", "neutral", 0);
  alarment delete();
}

function ajarmonitor() {
  if(self.islean || game_utility_mp::runleanthreadmode()) {
    return;
  }

  if(!self.issaloonstyle) {
    return;
  }

  self endon(#"hash_91cd175c420907b2");
  self notify(#"hash_419b73b700701b95");
  self endon(#"hash_419b73b700701b95");

  while(true) {
    waitframe();
    waittillframeend();

    if(self.otherdoor.state != 0) {
      thread changestate(6);
    }
  }
}

function breachmonitor() {
  self endon(#"hash_91cd175c420907b2");
  thread monitorbreachmelee();
  self.lockprompt setHintString(&"mp/door_use_breach");
  self.lockprompt setuseholdduration("duration_short");
  updatelockpromptvisibility();

  if(!isDefined(self.otherdoor)) {
    self.doorcenter = self.origin + anglesToForward(self.angles) * self.length * 0.5 + anglestoup(self.angles) * self.height * 0.5;
  }

  thread updatelocklight("lockedDoor");

  while(true) {
    self.lockprompt waittill(#"trigger", player);

    if(player meleeButtonPressed()) {
      continue;
    }

    if(player utility::isusingremote()) {
      continue;
    }

    if(player issprinting() || player issprintsliding()) {
      continue;
    }

    if(player ismantling()) {
      continue;
    }

    if(self.breaching) {
      continue;
    }

    thread breachdoor(player);
  }
}

function breachdoor(player) {
  thread plantbreach(player);
}

function monitorbreachmelee() {
  self endon(#"hash_91cd175c420907b2");
  self notify(#"hash_d6a1c06b79a698a0");
  self endon(#"hash_d6a1c06b79a698a0");
  self.lockedmeleehealth = 150;
  self setCanDamage(1);
  damage = undefined;
  attacker = undefined;
  direction_vec = undefined;
  meansofdeath = undefined;
  modelname = undefined;
  tagname = undefined;
  partname = undefined;
  idflags = undefined;
  objweapon = undefined;
  origin = undefined;
  angles = undefined;
  normal = undefined;
  inflictor = undefined;

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isDefined(meansofdeath) && !self.breaching) {
      if(meansofdeath == "MOD_MELEE" || meansofdeath == "MOD_EXPLOSIVE" || meansofdeath == "MOD_GRENADE" || meansofdeath == "MOD_GRENADE_SPLASH" || meansofdeath == "MOD_PROJECTILE") {
        ismolotov = isDefined(objweapon) && isDefined(objweapon.basename) && (objweapon.basename == "molotov_mp" || objweapon.basename == "thermite_mp" || objweapon.basename == "thermite_ap_mp" || objweapon.basename == "thermite_av_mp");

        if(ismolotov) {
          continue;
        }

        self.lockedmeleehealth -= damage;

        if(isDefined(self.otherdoor)) {
          self.otherdoor.lockedmeleehealth -= damage;
        }

        if(self.lockedmeleehealth < 1) {
          if(isDefined(self.otherdoor) || self.issaloonstyle) {
            self.otherdoor thread updatelocklight("off");
            self.otherdoor thread bashopen(attacker, attacker.origin);
          }

          thread updatelocklight("off");
          thread bashopen(attacker, attacker.origin);
          continue;
        }

        playsoundatpos(self.origin + (0, 0, 42), "scrpt_door_wood_double_bash");
      }
    }
  }
}

#using_animtree("script_model");

function plantbreach(player) {
  if(isDefined(self.otherdoor) && self.otherdoor.breaching) {
    return;
  }

  self.breaching = 1;
  thread updatelockpromptvisibility();
  thread watchplayerdeath(player);
  origin = self.origin;
  angles = self.angles;
  right = anglestoright(angles);
  normal = vectorNormalize(player.origin - self.origin);
  dot = vectordot(right, normal);
  openleft = dot > 0;

  if(openleft) {
    var_e20f0cf1c58669c0 = self.rightplantorg;
    var_3b5132f207c3fcce = self.rightplantang;
  } else {
    var_e20f0cf1c58669c0 = self.leftplantorg;
    var_3b5132f207c3fcce = self.leftplantang;
  }

  player.linktoent = player utility::spawn_tag_origin();
  player playerlinktodelta(player.linktoent, "tag_origin", 1, 0, 0, 0, 0, 0);
  scenenode = utility::spawn_tag_origin(var_e20f0cf1c58669c0, var_3b5132f207c3fcce);
  player.linktoent moveTo(var_e20f0cf1c58669c0, 0.25, 0.1, 0.1);
  player.linktoent rotateTo(var_3b5132f207c3fcce, 0.25, 0.1, 0.1);
  player setstance("stand");

  if(!player givegunless()) {
    player unlink();
    player.linktoent delete();
    player.linktoent = undefined;
    self.breaching = 0;
    thread updatelockpromptvisibility();
    return 0;
  }

  if(self.cancelplant) {
    self.breaching = 0;
    thread updatelockpromptvisibility();
    return 0;
  }

  player unlink();
  player.linktoent delete();
  player.linktoent = undefined;
  player setOrigin(var_e20f0cf1c58669c0);
  player setplayerangles(var_3b5132f207c3fcce);
  faction = player.team == "allies" ? "usp1" : "afp1";
  player queuedialogforplayer(#"queue1", "dx_mpp_" + faction + "_breach_plant", "cop_breach_plant", 2);
  thread create_player_rig(player, "planter");
  scenenode thread anim_mp::anim_player_solo(player, player.player_rig, "plant");
  wm_c4 = spawn("script_model", var_e20f0cf1c58669c0);
  wm_c4 setModel("offhand_wm_c4");
  wm_c4.animname = "c4";
  wm_c4 useanimtree(#animtree);
  self.plantedbomb = wm_c4;
  scenenode thread animation::anim_single_solo(wm_c4, "plant");
  animlength = getanimlength(level.scr_anim["planter"]["plant"]);
  armedtimeoffset = 0.5;
  wait animlength - armedtimeoffset;

  if(self.cancelplant) {
    self.breaching = 0;
    thread updatelockpromptvisibility();
    return 0;
  }

  thread bomb_planted_think(player, openleft);
  givebreachscore(player);
  wait armedtimeoffset;

  if(player isviewmodelanimplaying()) {
    player stopviewmodelanim();
  }

  player thread takegunless();
  remove_player_rig(player);
  return 1;
}

function bomb_planted_think(player, openleft) {
  plantedteam = player.team;
  self.defused = 0;

  if(!isDefined(self.breachindex)) {
    if(!isDefined(level.breachindex)) {
      level.breachindex = 0;
    } else {
      level.breachindex++;
    }

    self.breachindex = level.breachindex;
  }

  bomb_fuse_think(plantedteam);

  if(!self.defused) {
    self.doorcenter = self.origin + anglesToForward(self.angles) * self.length * 0.5 + anglestoup(self.angles) * self.height * 0.5;
    explosionorigin = self.doorcenter;

    if(openleft) {
      explosionang = self.rightplantang;
    } else {
      explosionang = self.leftplantang;
    }

    explosioneffect = spawnfx(level._effect["breach_explode"], explosionorigin, anglesToForward(explosionang) * -1, (0, 0, 1));
    triggerfx(explosioneffect);
    physicsexplosionsphere(explosionorigin, 200, 100, 3);
    playrumbleonposition("grenade_rumble", explosionorigin);
    earthquake(0.5, 1, explosionorigin, 1500);
    player weapon::_launchgrenade("flash_grenade_mp", self.plantedbomb.origin + anglesToForward(explosionang) * 100, (0, 0, 0), 0.05, 1);
    player weapon::_launchgrenade("concussion_grenade_mp", self.plantedbomb.origin + anglesToForward(explosionang) * 100, (0, 0, 0), 0.05, 1);
    wait 0.1;

    if(isDefined(player)) {
      self.plantedbomb radiusdamage(self.plantedbomb.origin, 50, 10, 5, player, "MOD_EXPLOSIVE", "bomb_site_mp");
    } else {
      self.plantedbomb radiusdamage(self.plantedbomb.origin, 100, 50, 5, undefined, "MOD_EXPLOSIVE", "bomb_site_mp");
    }

    thread bashopen(player, self.plantedbomb.origin);

    if(isDefined(self.otherdoor)) {
      self.otherdoor thread bashopen(player, self.plantedbomb.origin);
    }
  }

  self.plantedbomb delete();
  self.plantedbomb = undefined;
  setomnvar("ui_ingame_timer_" + self.breachindex, 0);
  setomnvar("ui_ingame_timer_ent_" + self.breachindex, undefined);
  self.breaching = 0;
  thread updatelockpromptvisibility();
  thread updatelocklight("off");

  if(isDefined(self.otherdoor)) {
    self.otherdoor thread updatelocklight("off");
  }
}

function bomb_fuse_think(team) {
  self notify(#"hash_16b35d727bf92c43");
  self.timerobject = spawn("script_model", self.plantedbomb.origin);
  currenttime = gettime();
  bombendtime = int(currenttime + 1000);
  setomnvar("ui_ingame_timer_" + self.breachindex, bombendtime);
  setomnvar("ui_ingame_timer_ent_" + self.breachindex, self.timerobject);
  var_f4f3f0356fef8102 = bombendtime - currenttime;

  while(!self.defused && var_f4f3f0356fef8102 > 0) {
    currenttime = gettime();
    var_f4f3f0356fef8102 = bombendtime - currenttime;

    if(var_f4f3f0356fef8102 < 1500) {
      if(var_f4f3f0356fef8102 <= 250) {
        self.plantedbomb playSound("breach_warning_beep_05");
      } else if(var_f4f3f0356fef8102 < 500) {
        self.plantedbomb playSound("breach_warning_beep_04");
      } else if(var_f4f3f0356fef8102 < 1500) {
        self.plantedbomb playSound("breach_warning_beep_03");
      } else {
        self.plantedbomb playSound("breach_warning_beep_02");
      }

      wait 0.25;
    } else if(var_f4f3f0356fef8102 < 3500) {
      self.plantedbomb playSound("breach_warning_beep_02");
      wait 0.5;
    } else {
      self.plantedbomb playSound("breach_warning_beep_01");
      wait 1;
    }

    if(var_f4f3f0356fef8102 < 0) {
      break;
    }
  }
}

function watchplayerdeath(player) {
  self endon(#"hash_16b35d727bf92c43");
  self.cancelplant = 0;

  while(true) {
    if(!isDefined(player) || !player::isreallyalive(player)) {
      if(isDefined(self.plantedbomb)) {
        self.plantedbomb delete();
        self.plantedbomb = undefined;
        self.plantedkey = undefined;
      }

      self.cancelplant = 1;
      break;
    }

    waitframe();
  }
}

function script_model_anims() {}

function create_player_rig(player, animname, rig_model) {
  if(!isDefined(player) || isDefined(player.player_rig)) {
    return;
  }

  player.animname = animname;

  if(!isDefined(rig_model)) {
    rig_model = "viewhands_base_iw8";
  }

  player.player_rig = spawn("script_model", player.origin);
  player.player_rig setModel(rig_model);
  player.player_rig hide();
  player.player_rig.animname = animname;
  player.player_rig useanimtree(#animtree);
  player playerlinktodelta(player.player_rig, "tag_player", 1, 0, 0, 0, 0, 0, 0);
  player watch_remove_rig();
  remove_player_rig(player);
}

function remove_player_rig(player) {
  if(!(isDefined(player) && isDefined(player.player_rig))) {
    return;
  }

  player unlink();
  droppos = player getdroptofloorposition(player.origin);

  if(isDefined(droppos)) {
    player setOrigin(droppos);
  } else {
    player setOrigin(player.origin + (0, 0, 100));
  }

  player.player_rig delete();
  player.player_rig = undefined;
}

function watch_remove_rig(struct) {
  utility::waittill_any("remove_rig", "death_or_disconnect");
}

function givebreachscore(player) {
  event = #"breach";
  points = rank::getscoreinfovalue(event);
  player thread rank::giverankxp(event, points);
  player thread rank::scoreeventpopup(event);
}

function givegunless() {
  self endon(#"death_or_disconnect");
  gunless = makeweapon("iw8_gunless");
  inventory_utility::_giveweapon(gunless, undefined, undefined, 1);
  success = inventory_utility::domonitoredweaponswitch(gunless, 0);

  if(success) {
    self.gunnlessweapon = gunless;
    val::set("gunless", "weapon_switch", 0);
    val::set("gunless", "offhand_weapons", 0);
    val::set("gunless", "melee", 0);
  } else {
    inventory_utility::_takeweapon(gunless);
    inventory_utility::forcevalidweapon();
  }

  return success;
}

function takegunless() {
  self endon(#"death_or_disconnect");

  if(!isDefined(self.gunnlessweapon) || !self hasweapon(self.gunnlessweapon)) {
    return;
  }

  self.takinggunless = 1;

  while(self hasweapon(self.gunnlessweapon)) {
    if(!inventory_utility::iscurrentweapon(self.gunnlessweapon)) {
      inventory_utility::abortmonitoredweaponswitch(self.gunnlessweapon);
    } else {
      inventory_utility::_takeweapon(self.gunnlessweapon);
      inventory_utility::forcevalidweapon();
    }

    waitframe();
  }

  self.takinggunless = 0;
  self.gunnlessweapon = undefined;
  val::reset_all("gunless");
}

function updatelocklight(state) {
  if(!isDefined(self.locklight)) {
    return;
  }

  self notify(#"hash_21b03eb42a2e5045");
  self endon(#"hash_21b03eb42a2e5045");

  if(!flags::levelflag("scriptables_ready")) {
    flags::levelflagwait("scriptables_ready");
  }

  self.locklight setscriptablepartstate("marker", state);
}

function linkdoubledoors() {
  foreach(door in level.doors) {
    if(isDefined(door.otherdoor)) {
      continue;
    }

    foreach(otherdoor in level.doors) {
      if(otherdoor == door) {
        continue;
      }

      doorpos1 = door gettagorigin("tag_door_handle", 1);
      doorpos2 = otherdoor gettagorigin("tag_door_handle", 1);

      if(!(isDefined(doorpos1) && isDefined(doorpos2))) {
        continue;
      }

      distsq = distancesquared(doorpos1, doorpos2);

      if(distsq < 225) {
        if(distsq < 100) {
          door.issaloonstyle = 1;
          otherdoor.issaloonstyle = 1;
        }

        otherdoor.otherdoor = door;
        door.otherdoor = otherdoor;

        if(isDefined(door.lockprompt) && isDefined(otherdoor.lockprompt)) {
          otherdoor.lockprompt delete();
          otherdoor.lockprompt = door.lockprompt;
          avgpos = (doorpos1 + doorpos2) * 0.5 + (0, 0, 15);
          door.lockprompt unlink();
          door.lockprompt.origin = avgpos;
          door thread changestate(door.state);
          otherdoor thread changestate(otherdoor.state);
          door.leftplantorg = (avgpos[0], avgpos[1], door.origin[2]) + anglestoright(door.baseangles) * -24.5;
          door.leftplantang = (0, door.baseangles[1] - 90, 0);
          door.rightplantorg = (avgpos[0], avgpos[1], door.origin[2]) + anglestoright(door.baseangles) * 24.5;
          door.rightplantang = (0, door.baseangles[1] + 90, 0);
          otherdoor.leftplantorg = (avgpos[0], avgpos[1], otherdoor.origin[2]) + anglestoright(otherdoor.baseangles) * -24.5;
          otherdoor.leftplantang = (0, otherdoor.baseangles[1] - 90, 0);
          otherdoor.rightplantorg = (avgpos[0], avgpos[1], otherdoor.origin[2]) + anglestoright(otherdoor.baseangles) * 24.5;
          otherdoor.rightplantang = (0, otherdoor.baseangles[1] + 90, 0);
        }
      }
    }
  }
}

function door_createnavobstacle() {
  if(!isDefined(self.clipent)) {
    return;
  }

  if(isDefined(self.doornavobstacle)) {
    return;
  }

  self.doornavobstacle = createnavobstaclebyent(self.clipent);
}

function door_destroynavobstacle() {
  if(!isDefined(self.doornavobstacle)) {
    return;
  }

  destroynavobstacle(self.doornavobstacle);
  self.doornavobstacle = undefined;
}

function door_enableaudioportal() {
  if(isDefined(self.audioportalent)) {
    self.audioportalent enableaudioportal(1);
  }
}

function door_disableaudioportal() {
  if(isDefined(self.otherdoor) && self.otherdoor.state != 0 && self.otherdoor.state != 7 && self.otherdoor.state != 8) {
    return;
  }

  if(isDefined(self.audioportalent)) {
    self.audioportalent enableaudioportal(0);
  }
}

function door_can_open_check() {
  return self.state == 6 || self.state == 0;
}

function function_d660cbfed4269137() {
  scriptable::scriptable_addusedcallbackbypart("double_door", &function_391015b9a305774e);
  scriptable::scriptable_addusedcallbackbypart("sliding_double_door_button", &function_91005e4ed98ea8cd);
  level.var_6b418d39b261a2dd = [];
  level.var_f3618d8d14b87c3d = getdvarint(@ "hash_16d0155a4a9a119c", 1);

  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  foreach(door_trigger in getnoentvolumearray("door_trigger", #targetname)) {
    door_trigger.doors = getentitylessscriptablearray(door_trigger.target, #targetname);

    if(door_trigger.doors.size == 0) {
      continue;
    }

    trigger::makeenterexittrigger(door_trigger, &function_f25e202a42c7e3a4);
    door_trigger.var_23a4986139aeac2c = 1;
    door_trigger emp_debuff::set_apply_emp_callback(&function_358d5dd6be0e5299);
    door_trigger emp_debuff::set_clear_emp_callback(&function_6c548fe63d8428d0);
    level.var_6b418d39b261a2dd[level.var_6b418d39b261a2dd.size] = door_trigger;
  }
}

function private function_91005e4ed98ea8cd(instance, part, state, player, bautouse, usestring) {
  if(!isDefined(instance.doors)) {
    instance.doors = getentitylessscriptablearray(instance.target, #targetname);
  }

  assert(instance.doors.size, "<dev string:x1cd>");
  nextstate = state == "closed" ? "opening" : "closing";

  foreach(door in instance.doors) {
    door setscriptablepartstate(door function_84ad2f70189ee7c3(), nextstate);
  }

  instance setscriptablepartstate(part, nextstate);

  if(state == "closed") {
    instance endon(#"closing");
    wait float(instance.script_noteworthy ?? "60");

    foreach(door in instance.doors) {
      door setscriptablepartstate(door function_84ad2f70189ee7c3(), "closing");
    }

    instance setscriptablepartstate(part, "closing");
    return;
  }

  instance notify(#"closing");
}

function private function_391015b9a305774e(instance, part, state, player, bautouse, usestring) {
  if(state == "closed") {
    instance setscriptablepartstate(part, "opening");
  } else if(state == "open") {
    instance setscriptablepartstate(part, "closing");
  }

  if(!isDefined(instance.linked)) {
    if(isDefined(instance.target)) {
      instance.linked = getentitylessscriptablearray(instance.target, #targetname);
    } else if(isDefined(instance.targetname)) {
      instance.linked = getentitylessscriptablearray(instance.targetname, #target);
    } else {
      instance.linked = [];
    }
  }

  foreach(linked_door in instance.linked) {
    current_state = linked_door getscriptablepartstate("double_door");

    if(current_state != "unusable") {
      linked_door.prevstate = current_state;
    }

    linked_door setscriptablepartstate("double_door", "unusable");
  }

  wait 0.4;

  foreach(linked_door in instance.linked) {
    linked_door setscriptablepartstate("double_door", linked_door.prevstate);
  }
}

function private function_f25e202a42c7e3a4(ent, trigger) {
  if(isPlayer(ent) && ent getstance() != "stand") {
    foreach(door in trigger.doors) {
      door enablescriptableplayeruse(ent);
    }

    if(trigger.open) {
      return;
    }

    trigger.open = 1;

    while(true) {
      waitframe();

      if(trigger.triggerenterents.size == 0) {
        trigger.open = 0;
        return;
      }

      var_59544853c0e29549 = 0;

      foreach(door in trigger.doors) {
        if(door getscriptablepartstate("automatic_door") == "opening") {
          var_59544853c0e29549 = 1;
          break;
        }
      }

      foreach(ent in trigger.triggerenterents) {
        if(isPlayer(ent) && ent getstance() == "stand") {
          var_59544853c0e29549 = 1;
          break;
        }
      }

      if(var_59544853c0e29549) {
        break;
      }
    }
  } else {
    if(isPlayer(ent)) {
      foreach(door in trigger.doors) {
        door disablescriptableplayeruse(ent);
      }
    }

    if(trigger.open) {
      return;
    }

    trigger.open = 1;
  }

  foreach(door in trigger.doors) {
    door setscriptablepartstate("automatic_door", "opening");
  }

  if(getdvarint(@ "hash_888a2d50ffcbd694", 1) == 0) {
    return;
  }

  wait getdvarfloat(@ "hash_9e425e26ee667e70", level.var_f7d0ffb4cc8e1506 ?? 30);

  while(trigger.triggerenterents.size > 0 || trigger.isempd) {
    waitframe();
  }

  foreach(door in trigger.doors) {
    door setscriptablepartstate("automatic_door", "closing");
  }

  wait 0.4;
  trigger.open = 0;

  if(trigger.triggerenterents.size > 0) {
    function_f25e202a42c7e3a4(ent, trigger);
  }
}

function function_358d5dd6be0e5299(data) {
  if(data.var_4540f9188cfebe7e) {
    trigger = self;
    trigger.isempd = 1;

    foreach(door in trigger.doors) {
      door setscriptablepartstate("automatic_door", "opening", 0);
      door setscriptablepartstate("empd", "active", 0);
    }
  }
}

function function_6c548fe63d8428d0(data) {
  trigger = self;

  if(trigger.isempd) {
    trigger.isempd = 0;

    if(trigger.triggerenterents.size <= 0) {
      foreach(door in trigger.doors) {
        door setscriptablepartstate("automatic_door", "closing", 0);
        door setscriptablepartstate("empd", "neutral", 0);
      }
    }
  }
}

function function_6b752bed3774d613() {
  scriptable::scriptable_addnotifycallback("garage_door_crush", &function_44fbf9478385aead);

  foreach(part in ["right_button", "left_button", "right_button_2", "left_button_2"]) {
    scriptable::scriptable_addusedcallbackbypart(part, &function_a4c132676fd60f3e);
  }

  level.var_9e705b380f86329 = getentitylessscriptablearray(undefined, undefined, undefined, undefined, "garage_door_collision");
  level.var_19f47b06ad6b40a4 = getdvarint(@ "hash_c38ae783f00d166f", 1);

  foreach(door in level.var_9e705b380f86329) {
    door.var_78ff42993c4d2fdf = 1;
    door emp_debuff::set_apply_emp_callback(&function_bab536ed4d9b758a);
    door.volume = getnoentvolumearray(door.target, #targetname)[0];

    if(door.volume) {
      door.volume function_ce168ef171df1112(1);
      door.volume callback::add(#"hash_39ce4d2d8350f40c", &function_b7c94b58aa02c801);
      door.volume callback::add(#"hash_51da99ff47fa4892", &function_4f0321e52ab64ac1);
    }
  }

  level.var_b9de0b1e0cf56c51 = [];
  main_nodes = utility::getStructArray("main_node", "script_noteworthy");

  level thread function_6bc072e89474b1f2();

  if(main_nodes.size == 0) {
    return;
  }

  foreach(node in main_nodes) {
    pan01 = getEnt(node.target, #targetname);
    pan02 = getEnt(pan01.target, #targetname);
    pan03 = getEnt(pan02.target, #targetname);
    pan04 = getEnt(pan03.target, #targetname);
    var_ecdb6c4c88a37209 = undefined;

    if(isDefined(pan04.target)) {
      var_ecdb6c4c88a37209 = getEnt(pan04.target, #targetname);
      var_ecdb6c4c88a37209 linkTo(pan01);
      var_ecdb6c4c88a37209.unresolved_collision_func = &movers::unresolved_collision_void;
    }

    pan01.unresolved_collision_func = &movers::unresolved_collision_void;

    if(node.targetname == "final_rotation") {
      pan01.start_angles = pan01.angles;
      pan01.var_3713fe4fbd12ef53 = node.angles;
      pan02.start_angles = pan02.angles;
      pan02.var_3713fe4fbd12ef53 = node.angles;
      pan03.start_angles = pan03.angles;
      pan03.var_3713fe4fbd12ef53 = node.angles;
      pan04.start_angles = pan04.angles;
      pan04.var_3713fe4fbd12ef53 = node.angles;
    }

    node.pan01 = pan01;
    node.pan02 = pan02;
    node.pan03 = pan03;
    node.pan04 = pan04;
    node.buttons = node utility::get_linked_ents();
    node.var_ecdb6c4c88a37209 = var_ecdb6c4c88a37209;
    pan01.navobstacleid = pan01 function_47d49bbcb01a83e5();
    pan02.navobstacleid = pan02 function_47d49bbcb01a83e5();
    pan03.navobstacleid = pan03 function_47d49bbcb01a83e5();
    pan04.navobstacleid = pan04 function_47d49bbcb01a83e5();
    node thread function_67ecfd1474733f9b();
    level.var_b9de0b1e0cf56c51[level.var_b9de0b1e0cf56c51.size] = node;
  }
}

function private function_a4c132676fd60f3e(instance, part, state, useplayer, bautouse, usestring) {
  if(!instance.var_78ff42993c4d2fdf) {
    return;
  }

  instance.lastuser = useplayer;

  if(state == "open") {
    instance setscriptablepartstate(part, "closing");
    return;
  }

  if(state == "closed") {
    instance setscriptablepartstate(part, "opening");
  }
}

function private function_b7c94b58aa02c801(params) {
  if(isPlayer(params.entity)) {
    if(!isDefined(self.inside)) {
      self.inside = [];
    }

    self.inside[self.inside.size] = params.entity;
  }
}

function private function_4f0321e52ab64ac1(params) {
  if(isPlayer(params.entity)) {
    self.inside = arrayremove(self.inside, params.entity);
  }
}

function private function_44fbf9478385aead(instance, note, param, var_64ffacba090c91be) {
  if(!instance.volume) {
    return;
  }

  if(!instance.segmentstart) {
    middle = instance.origin;
    yaw = instance.angles[1];

    if(yaw < 1 || yaw > 179 && yaw < 181 || yaw > 359) {
      var_65ba725974564f16 = instance.volume getboundshalfsize()[0];
    } else {
      var_65ba725974564f16 = instance.volume getboundshalfsize()[1] / abs(sin(yaw));
    }

    instance.segmentstart = middle + rotatevector((var_65ba725974564f16, 0, 0), instance.angles);
    instance.segmentend = middle - rotatevector((var_65ba725974564f16, 0, 0), instance.angles);

    if(getdvarint(@ "hash_cdf4eb59e59033a", 0) == 1) {
      line(instance.segmentstart, instance.segmentend, (1, 0, 0), 1, 0, 2000);
      print3d(instance.origin + (0, 0, 0.5 * instance.volume getboundshalfsize()[2]), "<dev string:x208>" + var_65ba725974564f16, (1, 0, 0), 1, 0.3, 2000, 1);
    }
  }

  var_b402d230c5a059ff = arraycopy(instance.volume.inside ?? []);

  foreach(vehicle in vehicle_getarrayinradius(instance.origin, 600)) {
    if(!vehicle istouching(instance.volume)) {
      continue;
    }

    if(vehicle vehicle_occupancy::function_63c6c86801e0685c()) {
      leveldataforvehicle = vehicle_occupancy::get_data(vehicle vehicle::get_ref());
      var_222683c6c7441756 = 0;

      foreach(corner in [vehicle.origin + rotatevector((leveldataforvehicle.exitextents["front"], leveldataforvehicle.exitextents["right"], 0), vehicle.angles), vehicle.origin + rotatevector((leveldataforvehicle.exitextents["back"] * -1, leveldataforvehicle.exitextents["right"], 0), vehicle.angles), vehicle.origin + rotatevector((leveldataforvehicle.exitextents["front"], leveldataforvehicle.exitextents["left"] * -1, 0), vehicle.angles), vehicle.origin + rotatevector((leveldataforvehicle.exitextents["back"] * -1, leveldataforvehicle.exitextents["left"] * -1, 0), vehicle.angles)]) {
        var_e81588ff446d4998 = math::function_2e0e9b10b9c74d9e(corner, instance.segmentstart, instance.segmentend);
        var_e81588ff446d4998 = (var_e81588ff446d4998[0], var_e81588ff446d4998[1], vehicle.origin[2] + leveldataforvehicle.exitextents["top"] / 2);

        if(getdvarint(@ "hash_cdf4eb59e59033a", 0) == 1) {
          sphere(var_e81588ff446d4998, 3, (1, 0, 0), 0, 2000);
        }

        if(vehicle vehicle_occupancy::function_6b3a6137e14e34e2(var_e81588ff446d4998)) {
          var_222683c6c7441756 = 1;
          break;
        }
      }

      if(!var_222683c6c7441756) {
        continue;
      }
    }

    var_b402d230c5a059ff = arraycombineunique(var_b402d230c5a059ff, [vehicle]);
  }

  if(!var_b402d230c5a059ff.size) {
    return;
  }

  foreach(entity in var_b402d230c5a059ff) {
    var_70298e32319c85c0 = entity getboundshalfsize();
    var_f91d1d9fffbfcfc9 = entity getboundsmidpoint()[2] + entity.origin[2] + var_70298e32319c85c0[2] - instance.origin[2];

    if(var_f91d1d9fffbfcfc9 < param) {
      continue;
    }

    attacker = !instance.lastuser || player_utility::isfriendly(entity.team, instance.lastuser) ? entity : instance.lastuser;

    if(entity vehicle::is_vehicle()) {
      data = {
        #objweapon: entity.objweapon, #attacker: instance.lastuser, #meansofdeath: "MOD_CRUSH", #inflictor: instance
      };
      entity.dontspawnhusk = 1;
      entity vehicle::explode(data);
      continue;
    }

    if(isPlayer(entity)) {
      var_e81588ff446d4998 = math::function_2e0e9b10b9c74d9e(entity.origin, instance.segmentstart, instance.segmentend);
      var_44105f8e85f88833 = var_e81588ff446d4998 - entity.origin;
      var_3ca81fbcfdbe2214 = vectorNormalize((var_44105f8e85f88833[0], var_44105f8e85f88833[1], 0));
      var_d9b079ccd1f1f732 = var_70298e32319c85c0[0] + 5;
      var_d4817f14a3a155a0 = var_e81588ff446d4998 + var_3ca81fbcfdbe2214 * var_d9b079ccd1f1f732 * -1;
      var_488daf5a1e682157 = var_e81588ff446d4998 + var_3ca81fbcfdbe2214 * var_d9b079ccd1f1f732;
      var_d4817f14a3a155a0 = (var_d4817f14a3a155a0[0], var_d4817f14a3a155a0[1], entity.origin[2]);
      var_488daf5a1e682157 = (var_488daf5a1e682157[0], var_488daf5a1e682157[1], entity.origin[2]);

      if(getdvarint(@ "hash_cdf4eb59e59033a", 0) == 1) {
        sphere(var_d4817f14a3a155a0, var_70298e32319c85c0[0], (0, 0, 1), 0, 2000);
        sphere(var_488daf5a1e682157, var_70298e32319c85c0[0], (1, 0, 0), 0, 2000);
      }

      contents = physics_createcontents(["physicscontents_item", "physicscontents_glass", "physicscontents_vehicle", "physicscontents_vehicleclip", "physicscontents_playerclip", "physicscontents_characterproxy"]);

      if(!physics_charactercast(var_d4817f14a3a155a0, var_d4817f14a3a155a0, entity, 0, entity.angles, contents, [entity], "physicsquery_any")) {
        entity setOrigin(var_d4817f14a3a155a0, 0);
        continue;
      }

      if(!physics_charactercast(var_488daf5a1e682157, var_488daf5a1e682157, entity, 0, entity.angles, contents, [entity], "physicsquery_any")) {
        entity setOrigin(var_488daf5a1e682157, 0);
        continue;
      }

      entity dodamage(entity.health + 1000, entity.origin, attacker, instance, "MOD_CRUSH");
    }
  }
}

function function_2ecb96e7205c7578() {
  door = self;
  doorstate = door getscriptablepartstate("door");
  return doorstate;
}

function function_10e930269e452b6() {
  door = self;
  doorstate = door getscriptablepartstate("door");

  if(doorstate == "closed") {
    door setscriptablepartstate("door", "opening", 0);
    return;
  }

  if(doorstate == "open") {
    door setscriptablepartstate("door", "closing", 0);
  }
}

function function_bab536ed4d9b758a(data) {
  if(data.var_4540f9188cfebe7e) {
    door = self;
    doorstate = door getscriptablepartstate("door");

    if(doorstate == "closed") {
      door setscriptablepartstate("door", "opening", 0);
      return;
    }

    if(doorstate == "open") {
      door setscriptablepartstate("door", "closing", 0);
    }
  }
}

function private function_67ecfd1474733f9b() {
  node = self;
  pan01 = node.pan01;
  pan02 = node.pan02;
  pan03 = node.pan03;
  pan04 = node.pan04;
  buttons = node.buttons;
  var_ecdb6c4c88a37209 = node.var_ecdb6c4c88a37209;

  if(node.script_parameters == "open" || node.script_parameters == "respawn_open" && !game_utility_mp::islifelimited()) {
    node function_1d546d77527ba20b(pan01, pan02, pan03, pan04, 0.05);
    enable_buttons(buttons);
    function_8c7d9853e46ed08f(buttons);
    disable_buttons(buttons);
    pan01 function_d5b5bab2586745cb(buttons);
    node function_8d0c99f3b2a41069(pan01, pan02, pan03, pan04);
    pan01 function_fd04f95e6037090d();
    function_e5d74f5d7cf29d04(var_ecdb6c4c88a37209);
  }

  while(true) {
    enable_buttons(buttons);
    function_8c7d9853e46ed08f(buttons);
    disable_buttons(buttons);
    pan01 function_d5b5bab2586745cb(buttons);
    node function_1d546d77527ba20b(pan01, pan02, pan03, pan04);
    pan01 function_fd04f95e6037090d();
    function_e5d74f5d7cf29d04(var_ecdb6c4c88a37209);
    enable_buttons(buttons);
    function_8c7d9853e46ed08f(buttons);
    disable_buttons(buttons);
    pan01 function_d5b5bab2586745cb(buttons);
    node function_8d0c99f3b2a41069(pan01, pan02, pan03, pan04);
    pan01 function_fd04f95e6037090d();
    function_3d7bb51457e1fdb7(var_ecdb6c4c88a37209);
  }
}

function private function_15ac13bd8602c8e9(pan01, pan02, pan03, pan04, timer) {
  pan01 function_74b14a317feb6e70(timer);
  pan02 function_74b14a317feb6e70(timer);
  pan03 function_74b14a317feb6e70(timer);
  pan04 function_852e262039308c26(timer);
  function_82785cd536b1e84c(pan01, pan02, pan03, pan04);
  pan04 hide();
  pan04 notsolid();
  pan01 function_74b14a317feb6e70(timer);
  pan02 function_74b14a317feb6e70(timer);
  pan03 function_852e262039308c26(timer);
  pan04 function_74b14a317feb6e70(timer);
  function_82785cd536b1e84c(pan01, pan02, pan03, pan04);
  pan03 hide();
  pan04 notsolid();
  pan01 function_74b14a317feb6e70(timer);
  pan02 function_852e262039308c26(timer);
  pan03 function_74b14a317feb6e70(timer);
  pan04 function_74b14a317feb6e70(timer);
  function_82785cd536b1e84c(pan01, pan02, pan03, pan04);
  pan02 hide();
  pan04 notsolid();
  pan01 function_2de470b96c0195fd();
  pan02 function_2de470b96c0195fd();
  pan03 function_2de470b96c0195fd();
  pan04 function_2de470b96c0195fd();
}

function private function_cddc75c4d52b2df4(pan01, pan02, pan03, pan04, timer) {
  pan04 hide();
  pan04 notsolid();
  pan01 function_74b14a317feb6e70(timer);
  pan02 function_74b14a317feb6e70(timer);
  pan03 function_852e262039308c26(timer);
  pan04 function_74b14a317feb6e70(timer);
  function_82785cd536b1e84c(pan01, pan02, pan03, pan04);
  pan03 hide();
  pan03 notsolid();
  pan01 function_74b14a317feb6e70(timer);
  pan02 function_852e262039308c26(timer);
  pan03 function_74b14a317feb6e70(timer);
  pan04 function_74b14a317feb6e70(timer);
  function_82785cd536b1e84c(pan01, pan02, pan03, pan04);
  pan02 hide();
  pan02 notsolid();
  pan01 function_2de470b96c0195fd();
  pan02 function_2de470b96c0195fd();
  pan03 function_2de470b96c0195fd();
  pan04 function_2de470b96c0195fd();
}

function private function_c31770da887bb0c3(pan01, pan02, pan03, pan04, timer) {
  pan02 show();
  pan02 solid();
  pan01 function_1ce18b1a10a23565(timer);
  pan02 function_2524d44b21b7c70f(timer);
  pan03 function_1ce18b1a10a23565(timer);
  pan04 function_1ce18b1a10a23565(timer);
  function_82785cd536b1e84c(pan01, pan02, pan03, pan04);
  pan03 show();
  pan03 solid();
  pan01 function_1ce18b1a10a23565(timer);
  pan02 function_1ce18b1a10a23565(timer);
  pan03 function_2524d44b21b7c70f(timer);
  pan04 function_1ce18b1a10a23565(timer);
  function_82785cd536b1e84c(pan01, pan02, pan03, pan04);
  pan04 show();
  pan04 solid();
  pan01 function_1ce18b1a10a23565(timer);
  pan02 function_1ce18b1a10a23565(timer);
  pan03 function_1ce18b1a10a23565(timer);
  pan04 function_2524d44b21b7c70f(timer);
  function_82785cd536b1e84c(pan01, pan02, pan03, pan04);
  pan01.navobstacleid = pan01 function_47d49bbcb01a83e5();
  pan02.navobstacleid = pan02 function_47d49bbcb01a83e5();
  pan03.navobstacleid = pan03 function_47d49bbcb01a83e5();
  pan04.navobstacleid = pan04 function_47d49bbcb01a83e5();
}

function private function_5f1a9e245beadc88(pan01, pan02, pan03, pan04, timer) {
  pan02 show();
  pan02 solid();
  pan01 function_1ce18b1a10a23565(timer);
  pan02 function_2524d44b21b7c70f(timer);
  pan03 function_1ce18b1a10a23565(timer);
  pan04 function_1ce18b1a10a23565(timer);
  function_82785cd536b1e84c(pan01, pan02, pan03, pan04);
  pan03 show();
  pan03 solid();
  pan01 function_1ce18b1a10a23565(timer);
  pan02 function_1ce18b1a10a23565(timer);
  pan03 function_2524d44b21b7c70f(timer);
  pan04 function_1ce18b1a10a23565(timer);
  function_82785cd536b1e84c(pan01, pan02, pan03, pan04);
  pan04 show();
  pan04 solid();
  pan01.navobstacleid = pan01 function_47d49bbcb01a83e5();
  pan02.navobstacleid = pan02 function_47d49bbcb01a83e5();
  pan03.navobstacleid = pan03 function_47d49bbcb01a83e5();
  pan04.navobstacleid = pan04 function_47d49bbcb01a83e5();
}

function private function_1d546d77527ba20b(pan01, pan02, pan03, pan04, timer) {
  self.var_ef1266e4608697d0 = "open";

  if(self.script_label == "semi") {
    function_cddc75c4d52b2df4(pan01, pan02, pan03, pan04, timer);
    return;
  }

  function_15ac13bd8602c8e9(pan01, pan02, pan03, pan04, timer);
}

function private function_8d0c99f3b2a41069(pan01, pan02, pan03, pan04, timer) {
  self.var_ef1266e4608697d0 = "closed";

  if(self.script_label == "semi") {
    function_5f1a9e245beadc88(pan01, pan02, pan03, pan04, timer);
    return;
  }

  function_c31770da887bb0c3(pan01, pan02, pan03, pan04, timer);
}

function private function_833c1d5298bd096a() {
  panel = self;
  delta = undefined;

  if(panel.model == "gate_garage_door_48_scripted_01") {
    delta = 48;
  } else if(panel.model == "gate_garage_door_32_scripted_01") {
    delta = 32;
  } else if(panel.script_noteworthy == "brush_48") {
    delta = 48;
  } else if(panel.script_noteworthy == "brush_32") {
    delta = 32;
  }

  return delta;
}

function private function_74b14a317feb6e70(timer = 0.5) {
  dist = function_833c1d5298bd096a();

  if(self.classname == "script_brushmodel") {
    self movez(dist, timer);
    return;
  }

  if(self.classname == "script_model") {
    self moveTo(self.origin + dist * anglestoup(self.angles), timer);
  }
}

function private function_1ce18b1a10a23565(timer = 0.5) {
  dist = function_833c1d5298bd096a();

  if(self.classname == "script_brushmodel") {
    self movez(dist * -1, timer);
    return;
  }

  if(self.classname == "script_model") {
    self moveTo(self.origin + dist * anglestoup(self.angles) * -1, timer);
  }
}

function private function_852e262039308c26(timer = 0.5) {
  if(isDefined(self.start_angles) && isDefined(self.var_3713fe4fbd12ef53)) {
    self rotateTo(self.var_3713fe4fbd12ef53, timer);
  } else {
    self rotatepitch(90, timer);
  }

  dist = function_833c1d5298bd096a();
  self movez(dist, timer);
}

function private function_2524d44b21b7c70f(timer = 0.5) {
  if(isDefined(self.start_angles) && isDefined(self.var_3713fe4fbd12ef53)) {
    self rotateTo(self.start_angles, timer);
  } else {
    self rotatepitch(-90, timer);
  }

  dist = function_833c1d5298bd096a();
  self movez(-1 * dist, timer);
}

function private function_82785cd536b1e84c(ent1, ent2, ent3, ent4) {
  utility::waittill_any_ents(ent1, "movedone", ent2, "movedone", ent3, "movedone", ent4, "movedone");
}

function private function_47d49bbcb01a83e5() {
  dist = function_833c1d5298bd096a();
  size = (0, 0, 0);

  if(dist == 48) {
    size = (8, 128, 24);
  } else if(dist == 32) {
    size = (8, 80, 16);
  }

  navobstacleid = createnavobstaclebybounds(self.origin, size, self.angles);
  return navobstacleid;
}

function private function_2de470b96c0195fd() {
  if(isDefined(self.navobstacleid)) {
    destroynavobstacle(self.navobstacleid);
  }

  self.navobstacleid = undefined;
}

function private function_8c7d9853e46ed08f(buttons) {
  utility::waittill_any_ents_array(buttons, "trigger");
}

function private disable_buttons(buttons) {
  utility::array_call(buttons, &makeunusable);

  if(isDefined(level._effect["vfx_rex_level_shared_gate_warehouse_single_green"]) && isDefined(level._effect["vfx_rex_level_shared_gate_warehouse_single_red"])) {
    foreach(button in buttons) {
      playFXOnTag(level._effect["vfx_rex_level_shared_gate_warehouse_single_red"], button, "tag_fx_light_red");
      stopFXOnTag(level._effect["vfx_rex_level_shared_gate_warehouse_single_green"], button, "tag_fx_light_green");
    }
  }
}

function private enable_buttons(buttons) {
  utility::array_call(buttons, &makeusable);
  utility::array_call(buttons, &setuserange, 80);
  utility::array_call(buttons, &sethintdisplayrange, 200);
  utility::array_call(buttons, &setusefov, 120);
  utility::array_call(buttons, &sethintdisplayfov, 120);
  utility::array_call(buttons, &setcursorhint, "HINT_BUTTON");
  utility::array_call(buttons, &sethintstring, &"mp/light_switch");

  if(isDefined(level._effect["vfx_rex_level_shared_gate_warehouse_single_green"]) && isDefined(level._effect["vfx_rex_level_shared_gate_warehouse_single_red"])) {
    foreach(button in buttons) {
      playFXOnTag(level._effect["vfx_rex_level_shared_gate_warehouse_single_green"], button, "tag_fx_light_green");
      stopFXOnTag(level._effect["vfx_rex_level_shared_gate_warehouse_single_red"], button, "tag_fx_light_red");
    }
  }
}

function reset_buttons(buttons) {}

function private function_d5b5bab2586745cb(buttons) {
  if(soundexists("temp_mech_door_button_press")) {
    utility::play_sound_in_space("temp_mech_door_button_press", buttons[0].origin);
    utility::play_sound_in_space("temp_mech_door_button_press", buttons[1].origin);
  }

  if(soundexists("temp_mech_door_open_start")) {
    utility::play_sound_in_space("temp_mech_door_open_start", self.origin);
  }

  if(soundexists("temp_mech_door_open_lp")) {
    thread utility::play_loop_sound_on_entity("temp_mech_door_open_lp");
  }
}

function private function_fd04f95e6037090d() {
  if(soundexists("temp_mech_door_open_stop")) {
    utility::play_sound_in_space("temp_mech_door_open_stop", self.origin);
  }

  if(soundexists("temp_mech_door_open_lp")) {
    utility::stop_loop_sound_on_entity("temp_mech_door_open_lp");
  }
}

function private function_e5d74f5d7cf29d04(object) {
  if(isDefined(object)) {
    object connectpaths();
  }
}

function private function_3d7bb51457e1fdb7(object) {
  if(isDefined(object)) {
    object disconnectPaths();
  }
}

function private function_6bc072e89474b1f2() {
  level endon(#"game_ended");

  while(true) {
    while(getdvarint(@ "hash_a5efa3d8a23a614d", 0) == 0) {
      wait 1;
    }

    foreach(door in level.var_9e705b380f86329) {
      level thread utility::draw_line_for_time(door.origin, door.origin + (0, 0, 4096), 0, 1, 1, 200000, "<dev string:x216>");
    }

    foreach(door in level.var_b9de0b1e0cf56c51) {
      level thread utility::draw_line_for_time(door.origin, door.origin + (0, 0, 4096), 1, 0, 0, 200000, "<dev string:x216>");
    }

    while(getdvarint(@ "hash_a5efa3d8a23a614d", 0) != 0) {
      wait 1;
    }

    level notify(#"hash_facc335c7b18d492");
  }
}

# /