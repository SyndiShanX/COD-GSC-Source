/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3ceee332bf1eaf4b.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot\common_item;

#namespace pickups;

function initscriptablemanagement() {
  leveldata = level.br_pickups;
  assert(isDefined(leveldata), "<dev string:x24>");
  assert(!isDefined(leveldata.scriptables), "<dev string:x6a>");
  leveldata.scriptables = [];
  leveldata.scriptablesstartid = 0;
  leveldata.scriptablescurid = 0;
  leveldata.scriptablesmax = getdvarint(@ "scr_br_pickupscriptablesmax", 750);
  leveldata.scriptablescleanupbatchsize = getdvarint(@ "hash_1e71982a0a539739", 10);
  assert(leveldata.scriptablescleanupbatchsize < leveldata.scriptablesmax, "<dev string:x9a>");

  setdevdvarifuninitialized(@ "scr_br_pickupscriptablesmax", leveldata.scriptablesmax);
  setdevdvarifuninitialized(@ "hash_1e71982a0a539739", leveldata.scriptablescleanupbatchsize);

  utility::create_func_ref("deregisterScriptable", &function_11fce5fab2ff7791);
}

function registerscriptableinstance(instance) {
  if(utility::callsharedfunc(#"game", #"iscommonitemenabled")) {
    return;
  }

  assert(isDefined(level.br_pickups), "<dev string:xdd>");
  assert(isDefined(level.br_pickups.scriptables), "<dev string:x125>");
  assert(!isDefined(instance.brpickupscriptableid), "<dev string:x168>");
  id = level.br_pickups.scriptablescurid;
  instance.brpickupscriptableid = id;
  level.br_pickups.scriptables[id] = instance;
  level.br_pickups.scriptablescurid++;
}

function deregisterscriptableinstance(instance) {
  if(utility::callsharedfunc(#"game", #"iscommonitemenabled")) {
    return;
  }

  assert(isDefined(level.br_pickups), "<dev string:x1ab>");
  assert(isDefined(level.br_pickups.scriptables), "<dev string:x1f5>");
  assert(isDefined(instance.brpickupscriptableid), "<dev string:x23a>");
  level.br_pickups.scriptables[instance.brpickupscriptableid] = undefined;
  instance.brpickupscriptableid = undefined;
}

function function_11fce5fab2ff7791() {
  if(function_81845e04b07bec32(self)) {
    deregisterscriptableinstance(self);
  }
}

function clearspaceforscriptableinstance() {
  if(utility::callsharedfunc(#"game", #"iscommonitemenabled")) {
    return;
  }

  leveldata = level.br_pickups;
  assert(isDefined(leveldata), "<dev string:x27b>");
  assert(isDefined(leveldata.scriptables), "<dev string:x2c8>");
  assert(leveldata.scriptables.size <= leveldata.scriptablesmax, "<dev string:x310>");

  if(leveldata.scriptables.size < leveldata.scriptablesmax) {
    return;
  }

  function_791daada2c51180b();
  var_340d4c0f0ac2b2ab = 0;

  for(i = leveldata.scriptablesstartid; i < leveldata.scriptablescurid; i++) {
    if(var_340d4c0f0ac2b2ab == leveldata.scriptablescleanupbatchsize) {
      break;
    }

    instance = leveldata.scriptables[i];

    if(isDefined(instance)) {
      if(instance.criticalitem) {
        continue;
      }

      foreach(removecallback in level.br_pickups.var_fc7d03bac87458cf) {
        instance[[removecallback]]();
      }

      leveldata.scriptables[i] = undefined;

      if(isDefined(instance.removecallback)) {
        instance[[instance.removecallback]]();
      } else if(isent(instance)) {
        instance delete();
      } else {
        instance freescriptable();
      }

      var_340d4c0f0ac2b2ab++;
    } else {
      leveldata.scriptables[i] = undefined;
    }

    leveldata.scriptablesstartid++;
  }
}

function function_81845e04b07bec32(instance) {
  return isDefined(instance) && isDefined(instance.brpickupscriptableid);
}

function deletescriptableinstance(var_630ecad347ee8c03) {
  if(self.criticalitem && !var_630ecad347ee8c03) {
    return;
  }

  if(common_item::items_isenabled()) {
    common_item::function_869d7676e359a627(self);
    return;
  }

  if(isDefined(self.brpickupscriptableid)) {
    deregisterscriptableinstance(self);
  }

  if(isent(self)) {
    self delete();
    return;
  }

  loothide(self);
}

function deletescriptableinstanceaftertime(delaytime, var_630ecad347ee8c03) {
  thread deletescriptableinstanceaftertime_proc(delaytime, var_630ecad347ee8c03);
}

function deletescriptableinstanceaftertime_proc(delaytime, var_630ecad347ee8c03) {
  self endon(#"death");
  wait delaytime;

  if(isDefined(self)) {
    deletescriptableinstance(var_630ecad347ee8c03);
  }
}

function loothide(instance, part = instance.type) {
  callback::callback(#"hash_a79b57f79ff15caa", {
    #part: part, #instance: instance
  });
  instance calloutmarkerping::function_608710c894185549();

  if(instance getscriptableisreserved() && !instance.keepinmap) {
    if(isDefined(instance.brpickupscriptableid)) {
      deregisterscriptableinstance(instance);
    }

    instance freescriptable();
    return;
  }

  if(!instance.donthide) {
    instance setscriptablepartstate(part, "hidden");
  }
}