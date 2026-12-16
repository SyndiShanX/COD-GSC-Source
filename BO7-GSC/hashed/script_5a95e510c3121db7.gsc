/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a95e510c3121db7.gsc
**********************************************/

#using scripts\common\ai_formation;
#using scripts\common\utility;

#namespace namespace_d66c28d4528ec9bd;

function init() {
  if(!isDefined(level.var_ad98796cc6f286e1)) {
    level.var_ad98796cc6f286e1 = [];
  }
}

function function_fa26af5d2d373688(var_d90a8c9e8c6c55a6, formationtype) {
  if(!isDefined(level.var_ad98796cc6f286e1)) {
    init();
  }

  if(isDefined(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6])) {
    return level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6];
  }

  assert(formationtype >= 0 && formationtype < 7, "<dev string:x24>" + formationtype);
  level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6] = spawnStruct();
  level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].array = [];
  ai_formation::function_c37011dc917139e7(var_d90a8c9e8c6c55a6, formationtype);
  return level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6];
}

function function_35710891cfb53aa6(var_d90a8c9e8c6c55a6) {
  if(!isDefined(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6])) {
    return;
  }

  foreach(ai in level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].array) {
    ai notify(#"leave_group_combat");
  }

  notifyname = function_c5974ef8c12299dd(var_d90a8c9e8c6c55a6);
  level notify(notifyname);
  ai_formation::leave_formation(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].array);
  ai_formation::delete_formation(var_d90a8c9e8c6c55a6);
  level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6] = undefined;
}

function function_fb879aec933fd9b9(var_d90a8c9e8c6c55a6, aitoadd, formationtype = 3) {
  if(!isDefined(level.var_ad98796cc6f286e1)) {
    init();
  }

  if(!isDefined(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6])) {
    function_fa26af5d2d373688(var_d90a8c9e8c6c55a6, formationtype);
  }

  if(!isarray(aitoadd)) {
    aitoadd = [aitoadd];
  }

  foreach(ai in aitoadd) {
    if(ai.var_d90a8c9e8c6c55a6 == var_d90a8c9e8c6c55a6) {
      continue;
    }

    function_a7eea1b58560fdd8(var_d90a8c9e8c6c55a6, ai, formationtype);
  }
}

function private function_eaf174c410fed62d(formationtype) {
  level endon(#"game_ended");
  var_d90a8c9e8c6c55a6 = self.var_d90a8c9e8c6c55a6;
  utility::waittill_any("leave_group_combat", "death");

  if(isDefined(self)) {
    function_6beb50128172a2a(var_d90a8c9e8c6c55a6, self);

    if(isalive(self)) {
      self enableavoidance(1);
      self.patroltarget = undefined;
    }
  }
}

function private function_c5974ef8c12299dd(var_d90a8c9e8c6c55a6) {
  return var_d90a8c9e8c6c55a6 + "_kill_update";
}

function get_target_goals(target) {
  goals = getnodearray(target, #targetname);
  new_goals = utility::getStructArray(target, "targetname");
  goals = arraycombine(goals, new_goals);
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

function function_95d69c1398a9734d(var_d90a8c9e8c6c55a6) {
  assert(isDefined(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6]), "<dev string:x3f>");
  leader = ai_formation::get_leader(var_d90a8c9e8c6c55a6);

  if(!isDefined(leader) && level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].array.size > 0) {
    leader = level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].array[0];
  }

  return leader;
}

function private function_a7eea1b58560fdd8(var_d90a8c9e8c6c55a6, aitoadd, formationtype) {
  index = level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].array.size;
  level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].array[index] = aitoadd;
  aitoadd.var_d90a8c9e8c6c55a6 = var_d90a8c9e8c6c55a6;
  ai_formation::function_452107292f74bf20(var_d90a8c9e8c6c55a6, aitoadd, formationtype);
  aitoadd thread function_eaf174c410fed62d(formationtype);
}

function function_4c4de030ada6ee42(var_d90a8c9e8c6c55a6, customoffsetlist) {
  if(!isDefined(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6])) {
    return;
  }

  ai_formation::function_4c4de030ada6ee42(var_d90a8c9e8c6c55a6, customoffsetlist);
}

function function_48a197da910dcd4d(var_d90a8c9e8c6c55a6, formationslot, customoffset) {
  if(!isDefined(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6])) {
    return;
  }

  ai_formation::function_48a197da910dcd4d(var_d90a8c9e8c6c55a6, formationslot, customoffset);
}

function set_goal(var_d90a8c9e8c6c55a6, goalposition) {
  if(!isDefined(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6])) {
    return;
  }

  ai_formation::set_goal(var_d90a8c9e8c6c55a6, goalposition);
}

function function_6beb50128172a2a(var_d90a8c9e8c6c55a6, aitoremove) {
  if(!isDefined(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6])) {
    return;
  }

  if(!isarray(aitoremove)) {
    aitoremove = [aitoremove];
  }

  foreach(ai in aitoremove) {
    ai_formation::leave_formation(ai);
    ai clearbtgoal(1);
    ai notify(#"leave_group_combat");
  }

  level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].array = arrayremove(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].array, aitoremove);
}

function function_18c99ba0f7def2d1() {
  assert(self.var_d90a8c9e8c6c55a6, "<dev string:x64>");
  ai_formation::function_1efba135da929649(self.var_d90a8c9e8c6c55a6);
}

function function_dc1721259a44cdb4(var_d90a8c9e8c6c55a6, formationshape, horizontalseparation, verticalseparation, leaderinfront = 0) {
  if(!isDefined(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6])) {
    return;
  }

  numai = level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].array.size;

  if(numai == 0) {
    return;
  }

  leaderinfront = leaderinfront || formationshape == 1;
  level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].formationwidth = ai_formation::function_1fd64dcd55c92197(var_d90a8c9e8c6c55a6, formationshape, numai, horizontalseparation, verticalseparation, leaderinfront);
  level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].horizontalseparation = horizontalseparation;
  level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].verticalseparation = verticalseparation;
  level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].var_bf52d366dfa30bb3 = formationshape;
  level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].leaderinfront = leaderinfront;

  if(!isDefined(level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].var_7df184e702bb256c)) {
    level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].var_7df184e702bb256c = formationshape;
  }

  if(formationshape == level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].var_7df184e702bb256c) {
    level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].var_24fb42ff083faeb5 = level.var_ad98796cc6f286e1[var_d90a8c9e8c6c55a6].formationwidth;
  }
}