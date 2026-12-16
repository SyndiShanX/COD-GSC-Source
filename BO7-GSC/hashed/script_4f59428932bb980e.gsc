/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4f59428932bb980e.gsc
**********************************************/

#using script_3ceee332bf1eaf4b;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\killcam;
#using scripts\mp\utility\damage;
#using scripts\mp\utility\player;

#namespace area_swap;

function autoexec init() {
  utility::create_func_ref("area_swap_begin", &area_swap_begin);
  utility::create_func_ref("delete_entity_in_swap", &delete_entity_in_swap);
  utility::create_func_ref("delete_scriptable_in_swap", &delete_scriptable_in_swap);
  utility::create_func_ref("area_swap_complete", &area_swap_complete);
}

function area_swap_begin(swapname, swapstate, hintduration) {
  swaptime = gettime() + 1000 * hintduration;
  level thread killcam::function_98bc702d573f2159(swaptime);
  var_b7aa92c3b872e5e0 = spawnStruct();
  var_b7aa92c3b872e5e0.swapname = swapname;
  var_b7aa92c3b872e5e0.swapstate = swapstate;
  var_b7aa92c3b872e5e0.hintduration = hintduration;
  var_b7aa92c3b872e5e0.swaptime = swaptime;
  level callback::callback("area_swap_begin", var_b7aa92c3b872e5e0);
}

function area_swap_complete(swapname, swapstate) {
  var_37ba139d4ed3a8cc = spawnStruct();
  var_37ba139d4ed3a8cc.swapname = swapname;
  var_37ba139d4ed3a8cc.swapstate = swapstate;
  level callback::callback("area_swap_complete", var_37ba139d4ed3a8cc);
}

function delete_entity_in_swap() {
  if(!isDefined(self)) {
    return;
  }

  if(0 && isDefined(self.origin)) {
    sphere(self.origin, 100, (1, 0, 0), 0, 10000);
  }

  if(isDefined(self.var_145494368702fcf2)) {
    shoulddelete = self[[self.var_145494368702fcf2]]();

    if(!shoulddelete) {
      return;
    }
  }

  if(isDefined(self.streakinfo) || self.isequipment) {
    utility::callsharedfunc(#"killstreak", #"hash_a32facf8aac952e6", 10000, undefined, undefined, undefined, undefined, "MOD_EXPLOSIVE");
    return;
  }

  if(vehicle::is_vehicle()) {
    self.dontspawnhusk = 1;

    if(self.var_9dcda86f922283e3) {
      vehicle::death(self);
    } else {
      vehicle::explode();
    }

    return;
  }

  if(isPlayer(self)) {
    if(player::isreallyalive()) {
      self.var_a44f233822a610bf = 1;
      damage::_suicide(undefined, 1);
    }

    return;
  }

  if(isagent(self)) {
    self.skipdeathcount = 1;
    self kill();
  }
}

function delete_scriptable_in_swap() {
  if(!isDefined(self)) {
    return;
  }

  if(0 && isDefined(self.origin)) {
    sphere(self.origin, 100, (1, 0, 1), 0, 10000);
  }

  if(isDefined(self.var_145494368702fcf2)) {
    shoulddelete = self[[self.var_145494368702fcf2]]();

    if(!shoulddelete) {
      return;
    }
  }

  if(self getscriptableisreserved()) {
    pickups::function_11fce5fab2ff7791();
    self freescriptable();
    return;
  }

  self setscriptablepartstate(self function_84ad2f70189ee7c3(), "hidden", 1);
}