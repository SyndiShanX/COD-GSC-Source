/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_edd5dbb24387a65.gsc
*********************************************/

#namespace dismember;

function function_462c4d5204fd1ef2(part) {
  if(!isDefined(self._blackboard.scriptableparts)) {
    self._blackboard.scriptableparts = [];
  }

  if(!isDefined(self._blackboard.scriptableparts[part])) {
    self._blackboard.scriptableparts[part] = spawnStruct();
    self._blackboard.scriptableparts[part].state = "normal";
  }
}

function function_da16a0480d46b1b9(part, state) {
  if(self._blackboard.scriptableparts[part].state == "dismember") {
    return;
  }

  if(self._blackboard.scriptableparts[part].state != "normal" && state != "dismember") {
    self._blackboard.scriptableparts[part].state += "_both";
  } else {
    self._blackboard.scriptableparts[part].state = state;
  }

  self._blackboard.scriptableparts[part].time = gettime();
}

function function_fceaf842fad33472(part, state, waittime) {
  self endon(#"entitydeleted");
  function_da16a0480d46b1b9(part, state);

  if(isDefined(waittime)) {
    wait waittime;
  }

  if(isDefined(self.scriptablecleanup)) {
    return 1;
  }

  partstate = self._blackboard.scriptableparts[part].state;

  if(isDefined(anim.dismemberheavyfx[self.unittype])) {
    if(part != "head" && partstate != "dismember") {
      if(function_35862cb1dfa7f7b7(self.unittype)) {
        partstate += "_lite";
      }
    }
  }

  self setscriptablepartstate(part, partstate);
}

function function_5039abfc5bca6a1f(part) {
  var_32248a09204f2950 = part + "_dism_fx";
  state = function_ccccf112328e1705(part);

  if(state == "normal") {
    state = "undamaged";
  } else if(issubstr(state, "_both")) {
    state = "dmg_both";
  }

  if(!isDefined(level.var_5369650a0a0abede) && isDefined(anim.dismemberheavyfx[self.unittype])) {
    if(part != "head") {
      if(function_35862cb1dfa7f7b7(self.unittype)) {
        state += "_lite";
      }
    }
  }

  self setscriptablepartstate(var_32248a09204f2950, state);
}

function function_35862cb1dfa7f7b7(type) {
  newarray = [];

  for(i = 0; i < anim.dismemberheavyfx[type].size; i++) {
    if(gettime() - anim.dismemberheavyfx[type][i] > 1000) {
      continue;
    }

    newarray[newarray.size] = anim.dismemberheavyfx[type][i];
  }

  if(newarray.size < 0) {
    newarray[newarray.size] = gettime();
    anim.dismemberheavyfx[type] = newarray;
    return false;
  }

  anim.dismemberheavyfx[type] = newarray;
  return true;
}

function function_ccccf112328e1705(part) {
  if(!isDefined(self._blackboard.scriptableparts)) {
    return "normal";
  }

  if(!isDefined(self._blackboard.scriptableparts[part])) {
    return "normal";
  }

  return self._blackboard.scriptableparts[part].state;
}

function function_ed7fe93db46db41f() {
  if(function_ccccf112328e1705("left_leg") == "dismember" || function_ccccf112328e1705("right_leg") == "dismember") {
    return true;
  }

  return false;
}

function function_23b48337efeaa57() {
  if(function_ccccf112328e1705("left_leg") == "dismember" && function_ccccf112328e1705("right_leg") == "dismember") {
    return true;
  }

  return false;
}

function function_90f7015026931a5() {
  if(function_ccccf112328e1705("left_arm") == "dismember" || function_ccccf112328e1705("right_arm") == "dismember") {
    return true;
  }

  return false;
}

function function_2c73aed20d6fc721() {
  if(function_ccccf112328e1705("right_arm") == "dismember") {
    return true;
  }

  return false;
}

function function_b1405eb34476293a() {
  if(function_ccccf112328e1705("left_arm") == "dismember") {
    return true;
  }

  return false;
}

function function_e33c8b8646f05875() {
  if(function_ccccf112328e1705("left_arm") == "dismember" && function_ccccf112328e1705("right_arm") == "dismember") {
    return true;
  }

  return false;
}