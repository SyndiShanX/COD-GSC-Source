/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\scriptable_group.gsc
***********************************************/

#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;

#namespace scriptable_group;

function function_54e1543b9d498b1f(group_id, group_size_max, var_9cdf4c1d415741eb) {
  if(!isDefined(level.scriptable_groups)) {
    level.scriptable_groups = [];
  }

  assert(!isDefined(level.scriptable_groups[group_id]), "<dev string:x24>" + group_id + "<dev string:x3f>");
  group = spawnStruct();
  group.scriptables = [];
  group.start_id = 0;
  group.current_id = 0;
  group.group_id = group_id;
  group.max_count = group_size_max;
  group.var_7079192d8e6c815f = var_9cdf4c1d415741eb;
  assert(group.var_7079192d8e6c815f < group.max_count, "<dev string:x24>" + group_id + "<dev string:x5e>");
  level.var_39e900d2d6f99b7c = spawnStruct();
  level.var_39e900d2d6f99b7c.var_86f31f99e5fd0a4c = 0;
  level.var_39e900d2d6f99b7c.var_ed447719b208673f = 0;
  level.var_39e900d2d6f99b7c.var_badf6169944edf43 = getdvarint(@ "hash_a1ec8d784676a3d8", 4);
  level thread function_c9a139c16ff9d4e7(group);
  level.scriptable_groups[group_id] = group;
}

function function_dbae202082772159(group_id) {
  if(isDefined(level.scriptable_groups[group_id])) {
    group = level.scriptable_groups[group_id];
    return group.scriptables;
  }
}

function function_c40c50e09efedb23(group_id, instance) {
  if(!isDefined(level.scriptable_groups[group_id])) {
    assertmsg("<dev string:xaf>" + group_id + "<dev string:xd4>");
    return;
  }

  group = level.scriptable_groups[group_id];
  function_d8e397e9de5a7c0(group);
  instance.var_ab2694e44d39e483 = group.current_id;
  group.scriptables[instance.var_ab2694e44d39e483] = instance;
  group.current_id++;
  instance callback::callback(#"scriptable_group_addition", group);
}

function function_cf6114f2daaf2924(instancetypes) {
  foreach(group in level.scriptable_groups) {
    foreach(instance in group.scriptables) {
      if(isDefined(instance) && isDefined(instance.type) && arraycontains(instancetypes, instance.type)) {
        if(instance.isingas) {
          function_3359d6f82b103a4e(group, instance);
        }
      }
    }
  }
}

function function_3359d6f82b103a4e(group_id, instance) {
  if(!isDefined(level.scriptable_groups[group_id])) {
    assertmsg("<dev string:xaf>" + group_id + "<dev string:xd4>");
    return;
  }

  group = level.scriptable_groups[group_id];
  instance callback::callback(#"scriptable_group_removal", group);
  group.scriptables[instance.var_ab2694e44d39e483] = undefined;
  instance.var_ab2694e44d39e483 = undefined;
  instance.isingas = undefined;

  if(level.commonitem.var_8be065896d711ba0) {
    instance.var_67c7b50cd56ec741 = undefined;
  }
}

function function_c9a139c16ff9d4e7(group) {
  level endon(#"game_ended");

  if(!isDefined(group)) {
    return;
  }

  var_badf6169944edf43 = level.var_a5a628bfce794894.var_badf6169944edf43 ?? level.var_39e900d2d6f99b7c.var_badf6169944edf43 ?? 4;

  while(true) {
    wait var_badf6169944edf43;

    if(level.var_a5a628bfce794894.var_ed447719b208673f === 0 || level.var_39e900d2d6f99b7c.var_ed447719b208673f === 0) {
      continue;
    }

    eventparams = [];
    eventparams[eventparams.size] = "group_id";
    eventparams[eventparams.size] = group.group_id ?? "";
    eventparams[eventparams.size] = "max_items";
    maxitems = group.max_count ?? level.var_85115ba1660b27ec.maxcount ?? -1;
    eventparams[eventparams.size] = maxitems;
    eventparams[eventparams.size] = "clean_batch_size";
    var_9ab124a0dfe879a0 = group.var_7079192d8e6c815f ?? level.var_85115ba1660b27ec.batchsize ?? -1;
    eventparams[eventparams.size] = var_9ab124a0dfe879a0;
    eventparams[eventparams.size] = "gas_clear_items";
    var_f8e8dd24758b3513 = level.var_a5a628bfce794894.var_f8e8dd24758b3513 ?? -1;

    if(isDefined(level.var_a5a628bfce794894.var_f8e8dd24758b3513)) {
      level.var_a5a628bfce794894.var_f8e8dd24758b3513 = 0;
    }

    eventparams[eventparams.size] = var_f8e8dd24758b3513;
    eventparams[eventparams.size] = "total_number_cleanups";
    var_86f31f99e5fd0a4c = level.var_a5a628bfce794894.var_86f31f99e5fd0a4c ?? level.var_39e900d2d6f99b7c.var_86f31f99e5fd0a4c ?? -1;

    if(isDefined(level.var_a5a628bfce794894.var_86f31f99e5fd0a4c)) {
      level.var_a5a628bfce794894.var_86f31f99e5fd0a4c = 0;
    }

    if(isDefined(level.var_39e900d2d6f99b7c.var_86f31f99e5fd0a4c)) {
      level.var_39e900d2d6f99b7c.var_86f31f99e5fd0a4c = 0;
    }

    eventparams[eventparams.size] = var_86f31f99e5fd0a4c;
    eventparams[eventparams.size] = "recently_cleaned_up_amount";
    var_ed447719b208673f = level.var_a5a628bfce794894.var_ed447719b208673f ?? level.var_39e900d2d6f99b7c.var_ed447719b208673f ?? -1;

    if(isDefined(level.var_a5a628bfce794894.var_ed447719b208673f)) {
      level.var_a5a628bfce794894.var_ed447719b208673f = 0;
    }

    if(isDefined(level.var_39e900d2d6f99b7c.var_ed447719b208673f)) {
      level.var_39e900d2d6f99b7c.var_ed447719b208673f = 0;
    }

    eventparams[eventparams.size] = var_ed447719b208673f;
    eventparams[eventparams.size] = "map_name";
    mapname = game_utility::getmapname() ?? "";
    eventparams[eventparams.size] = mapname;
    eventparams[eventparams.size] = "playlist_id";
    playlistid = getplaylistid() ?? 0;
    eventparams[eventparams.size] = playlistid;
    eventparams[eventparams.size] = "match_time";
    matchtime = gettime() ?? 0;
    eventparams[eventparams.size] = matchtime;
    eventparams[eventparams.size] = "circle_index";
    circleindex = -1;

    if(isDefined(level.br_circle.circleindex)) {
      circleindex = level.br_circle.circleindex;
    }

    eventparams[eventparams.size] = circleindex;
    dlog_recordevent("dlog_event_scriptable_group", eventparams);
  }
}

function private function_d8e397e9de5a7c0(group) {
  if(group.scriptables.size < group.max_count) {
    return;
  }

  var_b72c106f5daccecf = 0;

  for(id = group.start_id; id < group.current_id; id++) {
    if(var_b72c106f5daccecf == group.var_7079192d8e6c815f) {
      break;
    }

    instance = group.scriptables[id];

    if(isDefined(instance) && !instance.critical) {
      instance callback::callback(#"hash_c6a6fbc56f71a3b1", group);

      if(isent(instance)) {
        instance delete();
      } else {
        instance notify(#"death");
        instance freescriptable();
      }

      var_b72c106f5daccecf++;
    }

    group.scriptables[id] = undefined;
    group.start_id++;
  }

  if(var_b72c106f5daccecf > 0) {
    level.var_39e900d2d6f99b7c.var_86f31f99e5fd0a4c += 1;
  }

  level.var_39e900d2d6f99b7c.var_ed447719b208673f += var_b72c106f5daccecf;
}