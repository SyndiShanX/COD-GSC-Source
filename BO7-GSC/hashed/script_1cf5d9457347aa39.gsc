/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1cf5d9457347aa39.gsc
**********************************************/

#using script_53651341190c5aab;
#using scripts\common\utility;

#namespace squad_movement;

function getfunction(funcid) {
  switch (funcid) {
    case #"hash_dab0d83df51da4d":
      return &onuserinit;
    case #"hash_722d767fd6d40f56":
      return &onuserterminate;
  }

  return interaction_common::function_d4be89b1cf3d4993(funcid);
}

function onuserinit(interactionid) {}

function onuserterminate(interactionid) {
  var_1c4b32ab1bec160c = utility::is_dead_or_dying(self);
  tag = self function_2e50bdd9495d2b8c();
  var_8ddb810836e488a1 = tag == "leader";

  if(var_8ddb810836e488a1 && var_1c4b32ab1bec160c) {
    function_dd518df9ee8d217c(interactionid, "leader_death", 1);
  }
}