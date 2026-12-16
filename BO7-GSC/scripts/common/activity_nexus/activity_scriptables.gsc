/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\activity_nexus\activity_scriptables.gsc
******************************************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;

#namespace activity_scriptables;

function function_e54570745bff582e(activityinstance, scriptablename, origin = activity_instance_common::function_776ee11e7acc64a5(activityinstance), destructionmoment = "InstanceEnd") {
  scriptable = spawnscriptable(scriptablename, origin);

  if(isDefined(scriptable)) {
    function_114d59757e8d7bd9(activityinstance, scriptable, destructionmoment);
    return scriptable;
  }
}

function function_114d59757e8d7bd9(activityinstance, scriptable, destructionmoment = "None") {
  if(isDefined(scriptable)) {
    function_b7a788ba5a3202b1(activityinstance, scriptable, destructionmoment);
    function_25bcf6b5031ad254(activityinstance, scriptable);
  }
}

function function_f71912f49638e206(activityinstance, scriptables, destructionmoment) {
  foreach(scriptable in scriptables) {
    function_114d59757e8d7bd9(activityinstance, scriptable, destructionmoment);
  }
}

function function_12e3c036c773688f(activityinstance, interactscriptables, var_e9b114d9c38b5cb9) {
  if(!isarray(interactscriptables)) {
    interactscriptables = [interactscriptables];
  }

  activity_common::function_cb0bd0d51905badf(interactscriptables, activityinstance);

  if(var_e9b114d9c38b5cb9) {
    function_f71912f49638e206(activityinstance, interactscriptables, "ActivityEnd");
  }

  activity_participation::function_6c92bb685deb5c9b(activityinstance);
}

function function_529e41b4ec8c6ed1(activityinstance, activitymoment, scriptable, partname, statename) {
  var_fc5ddfcbfbf81ca9 = function_b7a788ba5a3202b1(activityinstance, scriptable);

  if(!scriptable getscriptablehaspart(partname)) {
    assertmsg("<dev string:x24>" + partname + "<dev string:x3a>" + scriptable.index);
    return;
  }

  if(!isDefined(var_fc5ddfcbfbf81ca9.partnames[partname])) {
    var_fc5ddfcbfbf81ca9.partnames[partname] = [];
  }

  if(isDefined(statename)) {
    if(!scriptable getscriptableparthasstate(partname, statename)) {
      assertmsg("<dev string:x7b>" + statename + "<dev string:x92>" + partname + "<dev string:xcd>" + scriptable.index);
      return;
    }

    var_fc5ddfcbfbf81ca9.partnames[partname][activitymoment] = statename;
    return;
  }

  if(!scriptable getscriptableparthasstate(partname, activitymoment)) {
    assertmsg("<dev string:x7b>" + activitymoment + "<dev string:x92>" + partname + "<dev string:xcd>" + scriptable.index);
    return;
  }

  var_fc5ddfcbfbf81ca9.partnames[partname][activitymoment] = activitymoment;
}

function function_a7d7e6902efa9fe5(activityinstance, activitymoment) {
  var_acf4ce05826be231 = 0;

  if(!isarray(activityinstance.var_d916a0349fb35326)) {
    return;
  }

  foreach(scriptableid, var_fc5ddfcbfbf81ca9 in activityinstance.var_d916a0349fb35326) {
    if(!isDefined(var_fc5ddfcbfbf81ca9.scriptable)) {
      activityinstance.var_d916a0349fb35326[scriptableid] = undefined;
      var_acf4ce05826be231 = 1;
      continue;
    }

    if(var_fc5ddfcbfbf81ca9.destructionmoment == activitymoment) {
      if(isDefined(var_fc5ddfcbfbf81ca9.scriptable.origin)) {
        level notify("lootcache_opened_kill_callout" + var_fc5ddfcbfbf81ca9.scriptable.origin);
      }

      var_fc5ddfcbfbf81ca9.scriptable freescriptable();
      activityinstance.var_d916a0349fb35326[scriptableid] = undefined;
      var_acf4ce05826be231 = 1;
      continue;
    }

    foreach(partname, partinfo in var_fc5ddfcbfbf81ca9.partnames) {
      if(isDefined(partinfo[activitymoment])) {
        var_fc5ddfcbfbf81ca9.scriptable setscriptablepartstate(partname, activitymoment);
      }
    }
  }

  if(var_acf4ce05826be231) {
    activityinstance.var_d916a0349fb35326 = function_f943bef551ff028c(activityinstance.var_d916a0349fb35326);
    activity_common::function_5293d009a2fe9978(activityinstance);
  }
}

function function_d3f8b8b79398979c(activityinstance) {
  varianttag = activityinstance.varianttag;
  var_765a52a6c55d1911 = getentitylessscriptablearray(varianttag, #script_noteworthy);
  var_765a52a6c55d1911 = arraycombine(var_765a52a6c55d1911, getscriptablearray(varianttag, #script_noteworthy));
  return var_765a52a6c55d1911;
}

function activityscriptablecleanup(activityinstance) {
  if(!isarray(activityinstance.var_d916a0349fb35326)) {
    return;
  }

  foreach(var_fc5ddfcbfbf81ca9 in activityinstance.var_d916a0349fb35326) {
    if(isDefined(var_fc5ddfcbfbf81ca9.scriptable)) {
      var_acd5b4a64c0a3762 = var_fc5ddfcbfbf81ca9.destructionmoment == "None";
      var_6a2cbb37b4528e5a = !var_acd5b4a64c0a3762;

      if(var_6a2cbb37b4528e5a) {
        if(isDefined(var_fc5ddfcbfbf81ca9.scriptable.origin)) {
          level notify("lootcache_opened_kill_callout" + var_fc5ddfcbfbf81ca9.scriptable.origin);
        }

        var_fc5ddfcbfbf81ca9.scriptable freescriptable();
      }
    }
  }
}

function private function_f30870e01c9dd498(scriptable, destructionmoment = "None") {
  var_fc5ddfcbfbf81ca9 = spawnStruct();
  var_fc5ddfcbfbf81ca9.scriptable = scriptable;
  var_fc5ddfcbfbf81ca9.partnames = [];
  var_fc5ddfcbfbf81ca9.destructionmoment = destructionmoment;
  return var_fc5ddfcbfbf81ca9;
}

function private function_b7a788ba5a3202b1(activityinstance, scriptable, destructionmoment = "None") {
  if(!isDefined(activityinstance.var_d916a0349fb35326)) {
    activityinstance.var_d916a0349fb35326 = [];
  }

  if(isDefined(activityinstance.var_d916a0349fb35326[scriptable.index])) {
    return activityinstance.var_d916a0349fb35326[scriptable.index];
  }

  var_fc5ddfcbfbf81ca9 = function_f30870e01c9dd498(scriptable, destructionmoment);
  activityinstance.var_d916a0349fb35326[scriptable.index] = var_fc5ddfcbfbf81ca9;
  return var_fc5ddfcbfbf81ca9;
}

function private function_25bcf6b5031ad254(activityinstance, scriptable) {
  scriptablepartnames = scriptable function_7c320131bd49bb18();

  foreach(partname in scriptablepartnames) {
    if(isstartstr(toupper(partname), "NEXUSMANAGEDSCRIPTABLEPART")) {
      var_38c5026e3d88a5d = level.activities.activitymoments;

      foreach(activitymoment in var_38c5026e3d88a5d) {
        if(scriptable getscriptableparthasstate(partname, activitymoment)) {
          function_529e41b4ec8c6ed1(activityinstance, activitymoment, scriptable, partname);
        }
      }
    }
  }
}