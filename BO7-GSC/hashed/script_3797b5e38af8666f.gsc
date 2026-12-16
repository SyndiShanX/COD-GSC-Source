/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3797b5e38af8666f.gsc
**********************************************/

#using scripts\asm\cap;

#namespace base_interaction;

function initcap(asmname, statename, params) {
  if(isai(self)) {
    self animmode("noclip");
    self orientmode("face current");
  } else {
    self.fnasm_handlenotetrack = level._defaultnotetrackhandler;
  }

  if(isDefined(self.var_9a42f5f373740892)) {
    self.var_9a42f5f373740892 = undefined;
  }
}

function cap_playturnanim() {}

function cap_chooseturnanim() {}

function function_ae24fbc88667e655(asmname, statename, params) {
  if(!isDefined(self._blackboard.cowerstate)) {
    self._blackboard.cowerstate = "a";
  }

  if(self._blackboard.cowerstate == "b") {
    return asm_cap::cap_chooseanim(asmname, statename, "a_to_b");
  }

  return asm_cap::cap_chooseanim(asmname, statename, "b_to_a");
}

function function_9e80a6e7189e6598(asmname, statename, params) {
  return false;
}

function function_6e2803391355f287(asmname, statename, params) {
  return false;
}

function function_9def69dc812bfa55(asmname, statename, params) {
  if(isDefined(self.interaction_angles)) {
    self forceteleport(self.origin, self.interaction_angles);
  }

  asm_cap::cap_playanim(asmname, statename, params);
}

function function_b9111f4fdd5f3af4(asmname, statename, params) {
  self.interaction_angles = undefined;
  asm_cap::cap_exit(asmname, statename, params);
}