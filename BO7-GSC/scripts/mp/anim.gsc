/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\anim.gsc
**************************************/

#using script_4b675da9f6a1fd20;
#using scripts\anim\notetracks;
#using scripts\anim\notetracks_mp;
#using scripts\asm\shared\mp\utility;
#using scripts\common\anim;
#using scripts\common\notetrack;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\flags;

#namespace anim_mp;

function init() {
  animation::initanim();

  if(!isDefined(level.scr_viewmodelanim)) {
    level.scr_viewmodelanim = [];
  }

  if(!isDefined(level.scr_eventanim)) {
    level.scr_eventanim = [];
  }

  anim.callbacks["PlaySoundAtViewHeight"] = &play_sound_at_viewheight;
  anim.callbacks["TeleportEnt"] = &teleport_entity;
  anim.callbacks["ShouldDoAnim"] = &should_do_anim;
  anim.callbacks["DoAnimation"] = &do_animation;
  anim.callbacks["DoFacialAnim"] = &do_facial_anim;
  anim.callbacks["reach_with_standard_adjustments_begin"] = &function_ba15a145ab8323f1;
  anim.callbacks["reach_with_standard_adjustments_end"] = &function_8448152cc1bb5061;
  anim.callbacks["AnimHandleNotetrack"] = &mp_anim_handle_notetrack;
  anim.callbacks["EntityHandleNotetrack"] = &mp_entity_handle_notetrack;
  anim.callbacks["EntityHandleNotetrackAnimEnd"] = &notetracks::function_98ec98c1d61cf08e;
  anim.callbacks["AIAnimFirstFrame"] = &utility::ai_anim_first_frame;
  anim.callbacks["playXcam"] = &play_xcam;
  level.fnplaysoundontag = &sound::function_bfa390149cdde1ac;
}

function play_sound_at_viewheight(aliasname, notification_string, var_868a4b7218755765) {
  self playSound(aliasname);
}

function should_do_anim() {
  return true;
}

function teleport_entity(origin, angles) {
  if(self.code_classname == "script_vehicle") {
    if(!function_4e6a7b9f6c760b05()) {
      self.origin = origin;
      self.angles = angles;
      self dontinterpolate();
    } else {
      self vehicle_teleport(origin, angles);
      self dontinterpolate();
    }

    return;
  }

  if(isPlayer(self)) {
    self setOrigin(origin);
    self setplayerangles(angles);
    return;
  }

  self.origin = origin;
  self.angles = angles;
  self dontinterpolate();
}

function function_4e6a7b9f6c760b05() {
  canteleport = 1;

  if(isDefined(vehicle::get_ref())) {
    switch (vehicle::get_ref()) {
      case #"hash_2289ec11d77bce8f":
      case % "hash_3ea77eeadab2855c":
      case #"hash_56979e0566996b2e":
        canteleport = 0;
        break;
    }
  }

  return canteleport;
}

function do_facial_anim(dofacialanim, dodialogue, doanimation, anime, animname, dialogue) {
  return false;
}

function do_animation(org, angles, animname, anime, anim_string, idleanim, scripted_node_ent) {
  var_17eaf0218e9cb200 = 0;
  animation = undefined;

  if(isDefined(idleanim) && !isagent(self)) {
    animation = level.scr_anim[animname][anime][idleanim];
  } else {
    animation = level.scr_anim[animname][anime];
  }

  goaltime = animation::anim_get_goal_time(animname, anime);
  animation::last_anim_time_check();

  if(!isDefined(idleanim)) {
    self._lastanime = anime;
  }

  if(self.code_classname == "misc_turret" && !isDefined(idleanim)) {
    self setflaggedanim(anim_string, animation, 1, goaltime);
  } else {
    if(self.code_classname == "script_vehicle") {
      self vehicleplayanim(animation);
    }

    root = undefined;

    if(isDefined(self.anim_getrootfunc)) {
      root = [[self.anim_getrootfunc]]();
    }

    if(isagent(self)) {
      var_17eaf0218e9cb200 = 1;
      level_archetype = "agent_scripted_" + getDvar(@ "g_mapname");

      if(archetypeassetloaded(level_archetype)) {
        scripted_node = spawnStruct();

        if(isDefined(org)) {
          scripted_node.origin = org;
          scripted_node.angles = angles;
        }

        var_a0b4ea9f3514fff5 = getanimname(animation);
        thread utility::animscriptmp(level_archetype, "animscripted", var_a0b4ea9f3514fff5, undefined, undefined, undefined, scripted_node);
      } else {
        thread utility::animscriptedagent(anime, anim_string, org, angles);
      }
    } else {
      animmode = undefined;

      if(self.backwards) {
        animmode = "backwards";
      }

      self animScripted(anim_string, org, angles, animation, animmode, root, goaltime);
    }
  }

  thread notetrack::start_notetrack_wait(self, anim_string, anime, animname, animation, var_17eaf0218e9cb200);
  return getanimlength(animation);
}

function mp_anim_handle_notetrack(scr_notetrack, guy, dialogue_array, tag_owner) {
  notetrack::anim_handle_notetrack(scr_notetrack, guy, dialogue_array, tag_owner);

  if(isDefined(scr_notetrack["flag"])) {
    flags::gameflagset(scr_notetrack["flag"]);
  }

  if(isDefined(scr_notetrack["flag_clear"])) {
    if(utility::issharedfuncdefined(#"game", #"hash_fd5418c08e9b35ce")) {
      [[utility::getsharedfunc(#"game", #"hash_fd5418c08e9b35ce")]](scr_notetrack["flag_clear"]);
    }
  }

  if(isDefined(scr_notetrack["sound"])) {
    if(utility::issharedfuncdefined(#"sound", #"hash_880419d2290c0329")) {
      tag = scr_notetrack["sound_on_tag"];
      guy thread[[utility::getsharedfunc(#"sound", #"hash_880419d2290c0329")]](scr_notetrack["sound"], tag);
    }
  }
}

function mp_entity_handle_notetrack(guy, notetrack) {
  if(notetracks::hascustomnotetrackhandler(notetrack)) {
    return notetracks::handlecustomnotetrackhandler(notetrack);
  }

  if(guy notetracks_mp::function_b8c6b92dce0c53f7(notetrack)) {
    return;
  }
}

function anim_player_solo(player, player_rig, anime, tag, anim_end_time, animname_override) {
  self endon(#"death");
  players[0] = player;
  player_rigs[0] = player_rig;

  if(!isDefined(anim_end_time)) {
    anim_end_time = 0;
  }

  anim_player(players, player_rigs, anime, tag, anim_end_time, animname_override);
}

function anim_player(players, player_rigs, anime, tag, anim_end_time = 0, animname_override) {
  anim_player_internal(players, player_rigs, anime, tag, anim_end_time, animname_override);
}

function anim_player_internal(players, player_rigs, anime, tag, anim_end_time, animname_override) {
  duration = 0;

  foreach(player in players) {
    animname = undefined;

    if(isDefined(animname_override)) {
      animname = animname_override;
    } else {
      animname = player.animname;
    }

    if(isDefined(level.scr_eventanim[animname]) && isDefined(level.scr_eventanim[animname][anime])) {
      eventname = "scripted_scene";

      if(isDefined(level.var_ec0686bc05b312fe[animname]) && isDefined(level.var_ec0686bc05b312fe[animname][anime])) {
        eventname = level.var_ec0686bc05b312fe[animname][anime];
      }

      duration = player playanimscriptsceneevent(eventname, level.scr_eventanim[animname][anime]);
    }

    if(isDefined(level.scr_viewmodelanim[animname][anime]) && !player.blockviewmodelanim) {
      duration = player playviewmodelanim(level.scr_viewmodelanim[animname][anime]);

      player notify(#"hash_9d8d4f12300d38a9", anime, duration);
    }
  }

  if(isDefined(player_rigs)) {
    animation::anim_single(player_rigs, anime, tag, anim_end_time, animname_override);
  }
}

function play_xcam(xcamasset, origin, angles) {
  camnum = undefined;

  if(!isDefined(camnum)) {
    camnum = 0;
  }

  foreach(player in level.players) {
    player playxcam(xcamasset, camnum, origin, angles);
  }

  wait getxcamlength(xcamasset);
}

function function_1dbeeb436fcf81c0(framecount) {
  frametime = 0.0333333 * framecount;

  if(frametime <= 0) {
    println("<dev string:x24>" + frametime + "<dev string:x3b>");
    return;
  }

  wait frametime;
}

function function_ba15a145ab8323f1(startorg, startangles) {
  self.oldgoalradius = self.goalradius;
  self.oldpathenemyfightdist = self.pathenemyfightdist;
  self.oldpathenemylookahead = self.pathenemylookahead;
  self.pathenemyfightdist = 0;
  self.pathenemylookahead = 128;
  self pushplayer(1);
  self.nododgemove = 1;
  self.doavoidanceblocking = 0;
  self.fixednodewason = self.fixednode;
  self.fixednode = 0;
  self.var_27b63d6a442591df = self.cornercheckenabled;
  self.cornercheckenabled = 0;
  self.ignoreall = 1;

  if(!isDefined(self.scriptedarrivalent)) {
    self.old_disablearrivals = self.disablearrivals;
    self.disablearrivals = 1;
  } else {
    self.scriptedarrivalent.angles = startangles;
    self.scriptedarrivalent.origin = startorg;
  }

  self.reach_goal_pos = undefined;
  return startorg;
}

function function_8448152cc1bb5061() {
  self pushplayer(0);
  self.nododgemove = 0;
  self.doavoidanceblocking = 1;
  self.fixednode = self.fixednodewason;
  self.fixednodewason = undefined;
  self.cornercheckenabled = self.var_27b63d6a442591df;
  self.var_27b63d6a442591df = undefined;
  self.pathenemyfightdist = self.oldpathenemyfightdist;
  self.pathenemylookahead = self.oldpathenemylookahead;
  self.ignoreall = 0;

  if(isDefined(self.old_disablearrivals)) {
    self.disablearrivals = self.old_disablearrivals;
  }
}