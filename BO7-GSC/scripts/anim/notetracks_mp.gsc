/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\anim\notetracks_mp.gsc
******************************************/

#using scripts\anim\notetracks;
#using scripts\anim\utility_common;
#using scripts\asm\asm_bb;
#using scripts\common\debug;

#namespace notetracks_mp;

function registernotetracksifnot() {
  if(isDefined(anim.notetracks)) {
    return;
  }

  anim.notetracks = [];
  registernotetracks();
}

function registernotetracks() {
  level._defaultnotetrackhandler = &handlenotetrack;
  level.fnnotetrackprefixhandler = &function_b8c6b92dce0c53f7;
  notetracks::registernotetracks();
  anim.notetracks["anim_pose = stand"] = &notetrackposestand;
  anim.notetracks["anim_pose = crouch"] = &notetrackposecrouch;
  anim.notetracks["anim_pose = prone"] = &notetrackposeprone;
  anim.notetracks["anim_pose = crawl"] = &notetrackposecrawl;
  anim.notetracks["gun drop"] = &notetrackgundrop;
  anim.notetracks["dropgun"] = &notetrackgundrop;
}

function handlenotetrack(note, flagname, customfunction, customparams) {
  if(notetracks::hascustomnotetrackhandler(note)) {
    return notetracks::handlecustomnotetrackhandler(note, flagname, customfunction, customparams);
  }

  retval = notetracks::handlecommonnotetrack(note, flagname, customfunction, customparams);

  if(retval == "__unhandled") {
    retval = undefined;

    switch (note) {
      case #"hash_88cce8d6571fe7e1":
        if(weaponclass(self.weapon) == "rocketlauncher") {
          notetrackrocketlauncherammoattach();
        }

        break;
      default:
        if(isDefined(customfunction)) {
          if(isDefined(customparams)) {
            return [[customfunction]](note, customparams);
          } else {
            return [[customfunction]](note);
          }
        }

        break;
    }
  }

  return retval;
}

function function_b8c6b92dce0c53f7(notetrack) {
  prefix = getsubstr(notetrack, 0, 3);

  if(prefix == "as_") {
    alias = getsubstr(notetrack, 3);

    if(isDefined(self.anim_playsound_func)) {
      self thread[[self.anim_playsound_func]](alias);
    }

    return 1;
  }

  if(prefix == "vm_") {
    animation = getsubstr(notetrack, 3);

    if(isDefined(self.anim_playvm_func)) {
      self thread[[self.anim_playvm_func]](animation);
    }

    return 1;
  }

  if(prefix == "ws_") {
    state = getsubstr(notetrack, 3);

    if(isDefined(self.weapon_state_func)) {
      self thread[[self.weapon_state_func]](state);
    }

    return 1;
  }

  if(prefix == "cm_") {
    var_425f27c3d699954e = getsubstr(notetrack, 3);

    if(isDefined(self.cinematic_motion_override)) {
      self thread[[self.cinematic_motion_override]](var_425f27c3d699954e);
    }

    return 1;
  }

  if(prefix == "df_") {
    doftype = getsubstr(notetrack, 3);

    if(isDefined(self.dof_func)) {
      self thread[[self.dof_func]](doftype);
    }

    return 1;
  }

  return notetracks::notetrack_prefix_handler_common(notetrack);
}

function notetrackrocketlauncherammoattach() {
  assert(isDefined(self));

  if(!isalive(self)) {
    return;
  }

  if(!utility_common::usingrocketlauncher()) {
    return;
  }

  if(self tagexists("tag_rocket")) {
    self showpart("tag_rocket");
  }
}

function notetrackgundrop(note, flagname) {
  if(!isai(self)) {
    println("<dev string:x24>" + debug::function_4496bef4cfc0d07(self) + "<dev string:x36>" + note + "<dev string:x49>");
    return;
  }

  if(isDefined(self.fndropweapon)) {
    self[[self.fndropweapon]]();
  }
}

function setpose(pose) {
  self.currentpose = pose;
  asm_bb::bb_requeststance(pose);
  self notify("entered_pose" + pose);
}

function notetrackposestand(note, flagname) {
  if(isDefined(self.notetrackposestandfunc)) {
    self[[self.notetrackposestandfunc]]();
    return;
  }

  setpose("stand");
}

function notetrackposecrouch(note, flagname) {
  setpose("crouch");
}

function notetrackposeprone(note, flagname) {
  setpose("prone");
}

function notetrackposecrawl(note, flagname) {
  if(isDefined(self.notetrackposecrawlfunc)) {
    self[[self.notetrackposecrawlfunc]]();
    return;
  }

  setpose("prone");
}