/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73805a7d72edcbab.gsc
**********************************************/

#using script_400030cfadc03f31;
#using scripts\common\vehicle;

#namespace namespace_e14671bfc73f6500;

function function_95dd81f3161b763f() {
  level.elite_ironclad.var_fbeeb6fa8cfefd76 = getEntArray("cq_hatch", #script_noteworthy);

  foreach(hatch in level.elite_ironclad.var_fbeeb6fa8cfefd76) {
    forward = anglesToForward(hatch.angles);
    right = anglestoright(hatch.angles);
    up = anglestoup(hatch.angles);
    var_df84bc48f0dc6cd0 = hatch.origin + forward * 43.211 + right * -1.649 * -1 + up * 0;
    pivot = spawn("script_origin", var_df84bc48f0dc6cd0);
    pivot.angles = hatch.angles;
    hatch linkTo(pivot);
    hatch.pivot = pivot;
    hatch.state = #"open";

    if(getdvarint(@ "hash_853626e41efec2e5", 0) == 0) {
      function_fe8cf3990e2e4cb0(hatch);
    }
  }
}

function function_b7ac27ac5cb3126f(position) {
  level endon(#"game_ended");
  var_6465d4893550e6c1 = getdvarint(@ "hash_a353af43e8b24574", 1);
  var_484e5187236c71c2 = getdvarint(@ "hash_335ee4106d778c93", 1);
  var_49259c98876206e3 = 180;

  while(true) {
    scriptables = getscriptablearrayinradius(undefined, undefined, position, var_49259c98876206e3);

    sphere(position, var_49259c98876206e3, (1, 0, 0), 0, 20);

    foreach(scriptable in scriptables) {
      if(scriptable.streakref == "airdrop_crate" && var_6465d4893550e6c1) {
        scriptable airdrop::destroycrate(1);
      }

      if(scriptable vehicle::is_vehicle() && var_484e5187236c71c2) {
        scriptable explode_vehicle(undefined);
      }
    }

    wait 1;
  }
}

function private explode_vehicle(inflictor) {
  if(self.rcxdtype) {
    return;
  }

  if(self.helperdronetype) {
    return;
  }

  if(self.targetname && self.targetname == "veh_sat_mini_sentry") {
    return;
  }

  damage_data = spawnStruct();
  damage_data.inflictor = inflictor;
  damage_data.objweapon = undefined;
  damage_data.meansofdeath = "MOD_UNKNOWN";
  damage_data.attacker = inflictor;
  vehicle::explode(damage_data, 1);
  waitframe();
  self delete();
}

function function_160bda82ad64eb2d(position) {
  var_fbeeb6fa8cfefd76 = arraycopy(level.elite_ironclad.var_fbeeb6fa8cfefd76);
  var_fbeeb6fa8cfefd76 = arraysort(var_fbeeb6fa8cfefd76, position, &function_8823fbe4007b72bc);
  return var_fbeeb6fa8cfefd76[0];
}

function function_8823fbe4007b72bc(a, b, position) {
  var_ee571a0f68c75ae2 = distancesquared(a.origin, position);
  var_ee57190f68c758af = distancesquared(b.origin, position);
  return var_ee571a0f68c75ae2 < var_ee57190f68c758af;
}

function function_57187b3d0e82cd9c(var_44829bd64afe0b5e, var_49b4de075ef5da2 = 0.1) {
  if(var_44829bd64afe0b5e.state == #"closed") {
    var_44829bd64afe0b5e.pivot rotatepitch(-135, var_49b4de075ef5da2);
    var_44829bd64afe0b5e.state = #"open";
    var_44829bd64afe0b5e playSound("evt_bunker_hatch_open");
  }
}

function function_fe8cf3990e2e4cb0(var_44829bd64afe0b5e, var_49b4de075ef5da2 = 0.1) {
  if(var_44829bd64afe0b5e.state == #"open") {
    var_44829bd64afe0b5e.pivot rotatepitch(135, var_49b4de075ef5da2);
    var_44829bd64afe0b5e.state = #"closed";
  }
}

function function_8c25750387185998() {
  level.elite_ironclad.var_627c16bc927e1f83 = [];

  if(!getdvarint(@ "hash_4a252b44c3dd0db3", 0)) {
    var_4f0c543357a5f85d = getEntArray("cq_killbrush_bunker_stairs", #script_noteworthy);
    level.elite_ironclad.var_627c16bc927e1f83 = getEntArray("cq_killbrush_bunker", #script_noteworthy);

    foreach(trigger in level.elite_ironclad.var_627c16bc927e1f83) {
      trigger.var_18969e3521ed23e3 = function_b036b01891701294(trigger.origin, var_4f0c543357a5f85d);
      trigger thread function_466ab3bc9796737f();
      trigger.var_18969e3521ed23e3 thread function_466ab3bc9796737f();
    }
  }
}

function private function_466ab3bc9796737f() {
  while(!self.disable) {
    self waittill(#"trigger", player);

    if(!self.disable && isPlayer(player) && isalive(player)) {
      player suicide();
    }
  }
}

function private function_b036b01891701294(position, array) {
  var_627c16bc927e1f83 = arraycopy(array);
  var_627c16bc927e1f83 = arraysort(var_627c16bc927e1f83, position, &function_8823fbe4007b72bc);
  return var_627c16bc927e1f83[0];
}

function function_b823cb475a92c33c(origin) {
  if(level.elite_ironclad.var_627c16bc927e1f83.size) {
    var_4e4c5a363eb9b623 = function_b036b01891701294(origin, level.elite_ironclad.var_627c16bc927e1f83);
    assert(var_4e4c5a363eb9b623, "<dev string:x24>" + origin);
    var_4e4c5a363eb9b623.disable = 1;
    assert(var_4e4c5a363eb9b623.var_18969e3521ed23e3, "<dev string:x64>" + origin);
    var_4e4c5a363eb9b623.var_18969e3521ed23e3.disable = 1;
  }
}