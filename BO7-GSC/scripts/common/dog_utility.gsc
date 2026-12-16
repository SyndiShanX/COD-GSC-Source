/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\dog_utility.gsc
******************************************/

#using scripts\common\ai_formation;
#using scripts\common\utility;

#namespace dog_utility;

function function_90139c4a963d6ada(entity) {
  if(isPlayer(entity) && utility::ismp()) {
    return (isalive(entity) && !isDefined(entity.fauxdead) && !entity.delayedspawnedplayernotify && !entity.liveragdoll);
  }

  return isalive(entity);
}

function get_cover_volume_forward() {
  if(isDefined(self.goalvolumecoveryaw)) {
    return anglesToForward((0, self.goalvolumecoveryaw, 0));
  }

  return;
}

function function_9f1774c3cdd58bb9(var_2fe4d61295ccaebf, formationtype) {
  if(!isDefined(level.var_6a976b09a4c59423)) {
    level.var_6a976b09a4c59423 = [];
  }

  level.var_6a976b09a4c59423[var_2fe4d61295ccaebf] = spawnStruct();
  level.var_6a976b09a4c59423[var_2fe4d61295ccaebf].array = [];
  ai_formation::function_c37011dc917139e7(var_2fe4d61295ccaebf, formationtype);
}

function function_7b17a9fa8dd10c73() {
  self endon(#"death");
  self endon(#"enemy");
  level endon(#"game_ended");

  while(true) {
    if(self choreographer_iscontrolled()) {
      break;
    }

    if(isDefined(self.stealth) && isDefined(self.fnisinstealthinvestigate) && isDefined(self.fnisinstealthhunt) && (![[self.fnisinstealthinvestigate]]() || ![[self.fnisinstealthhunt]]())) {
      break;
    }

    waitframe();
  }

  self notify(#"leave_dog_stealth_formation");
}

function function_7af3fa2487d02303() {
  level endon(#"game_ended");
  thread function_7b17a9fa8dd10c73();
  utility::waittill_any("leave_dog_stealth_formation", "enemy", "death");
  ai_formation::leave_formation(self);
  level.var_6a976b09a4c59423[self.var_2fe4d61295ccaebf].array = arrayremove(level.var_6a976b09a4c59423[self.var_2fe4d61295ccaebf].array, self);
}

function function_d220f3cb85eaabc9() {
  self endon(#"death");
  level endon(#"game_ended");
  group = level.wolfgroup[self.groupname];

  while(true) {
    if(self choreographer_iscontrolled()) {
      break;
    }

    if(self._blackboard.var_560df2fc1c45fb15 || group.var_22c9287dacfda193) {
      break;
    }

    waitframe();
  }

  self notify(#"leave_wolf_formation");
}

function function_2b4d30606dd5c6e5() {
  level endon(#"game_ended");
  var_2fe4d61295ccaebf = self.var_2fe4d61295ccaebf;
  thread function_d220f3cb85eaabc9();
  utility::waittill_any("leave_wolf_formation", "death");
  ai_formation::leave_formation(self);
  level.var_6a976b09a4c59423[var_2fe4d61295ccaebf].array = arrayremove(level.var_6a976b09a4c59423[var_2fe4d61295ccaebf].array, self);
}

function function_53bd47c4c5cfd33(var_2fe4d61295ccaebf, formationshape, horizontalseparation, verticalseparation) {
  if(!isDefined(level.var_6a976b09a4c59423[var_2fe4d61295ccaebf])) {
    return;
  }

  numai = level.var_6a976b09a4c59423[var_2fe4d61295ccaebf].array.size;
  ai_formation::function_1fd64dcd55c92197(var_2fe4d61295ccaebf, formationshape, numai, horizontalseparation, verticalseparation, 1);
}

function function_4b9e4000b8faa7c9() {
  level endon(#"game_ended");
  var_3b781b5b8bff840d = undefined;

  while(true) {
    if(var_3b781b5b8bff840d != self.goalpos) {
      var_3b781b5b8bff840d = self.goalpos;
      ai_formation::set_goal(self.var_2fe4d61295ccaebf, var_3b781b5b8bff840d);
    }

    waitframe();
  }
}

function function_885086bb6bb53cdb(var_2fe4d61295ccaebf, newmember, formationtype, isleader, var_a3de2f7d26dc6d9f) {
  if(!isDefined(level.var_6a976b09a4c59423[var_2fe4d61295ccaebf])) {
    function_9f1774c3cdd58bb9(var_2fe4d61295ccaebf, formationtype);
  }

  stealthformation = level.var_6a976b09a4c59423[var_2fe4d61295ccaebf];
  index = stealthformation.array.size;
  stealthformation.array[index] = newmember;
  newmember.var_2fe4d61295ccaebf = var_2fe4d61295ccaebf;
  ai_formation::function_452107292f74bf20(var_2fe4d61295ccaebf, newmember, formationtype);

  if(isleader) {
    newmember ai_formation::function_1efba135da929649(var_2fe4d61295ccaebf);
  }

  newmember function_403190bdf322e3a8(1);

  if(isDefined(var_a3de2f7d26dc6d9f)) {
    newmember thread[[var_a3de2f7d26dc6d9f]]();
  }
}