/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7bef99a2b184bfd5.gsc
**********************************************/

#using script_27623f7ac600060c;
#using script_49e4a4c208f44b76;
#using script_68b97d9e79132ec0;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace content_manager;

function function_9bba604dfdaf2dc0(instance, string) {
  if(isDefined(instance.var_1d6cddfc47031bff[string])) {
    return instance.var_1d6cddfc47031bff[string][0];
  }
}

function function_7ec7d5222792f72e(instance, string) {
  var_d32e1acb2f90af0d = [];

  if(isDefined(instance.var_1d6cddfc47031bff[string])) {
    var_d32e1acb2f90af0d = instance.var_1d6cddfc47031bff[string];
  }

  return var_d32e1acb2f90af0d;
}

function function_dc0695f879f6ac86() {
  utility::flag_init("content_manager_initialized");
  level.contentmanager = spawnStruct();
  level.contentmanager.var_5841e60f2d6d5c6e = [];
  level.contentmanager.var_91abe25e1e364d85 = [];
  function_432dba895790878d();
  function_cbd841ae87b7a198();
  level.contentmanager.spawnedinstances = [];
  utility::flag_set("content_manager_initialized");

  level thread init_devgui();
}

function function_ffdf6774776f3beb() {
  if(!isDefined(level.contentmanager)) {
    return;
  }

  function_432dba895790878d();
  function_cbd841ae87b7a198();

  level thread init_devgui();
}

function function_3209da123476142f(scriptname, spawncallback, var_a5ec6e62bd08ef66) {
  assert(isstring(scriptname));
  assert(isDefined(spawncallback));
  assert(!isDefined(level.contentmanager.var_5841e60f2d6d5c6e[scriptname]), scriptname + "<dev string:x24>");
  script = spawnStruct();
  script.scriptname = scriptname;
  script.spawncallback = spawncallback;
  level.contentmanager.var_5841e60f2d6d5c6e[scriptname] = script;

  if(var_a5ec6e62bd08ef66) {
    level.contentmanager.var_1a06be8d2918e38a[level.contentmanager.var_1a06be8d2918e38a.size] = scriptname;
  }

  return script;
}

function function_a81c3464c25252b8(scriptname) {
  assert(isstring(scriptname));
  return level.contentmanager.var_5841e60f2d6d5c6e[scriptname];
}

function function_1814a4dc926961b3(key, value) {
  assert(isstring(key));

  if(!isDefined(value)) {
    return [];
  }

  var_5c0fde56f721c8a = utility::getStructArray(value, key);
  var_e1421d3bdc65ea03 = [];

  foreach(script in var_5c0fde56f721c8a) {
    foreach(var_cf742a5dc6a4c882 in level.contentmanager.var_5841e60f2d6d5c6e) {
      var_e1421d3bdc65ea03[var_e1421d3bdc65ea03.size] = var_cf742a5dc6a4c882;
    }
  }

  return var_e1421d3bdc65ea03;
}

function function_432dba895790878d() {
  level.contentmanager.destinations = [];

  if(!isDefined(level.struct_class_names["variantname"])) {
    return;
  }

  var_959dbddcfff2592d = utility::getStructArray("content_destination", "variantname");

  foreach(destination in var_959dbddcfff2592d) {
    assert(isDefined(destination.targetname), "<dev string:x59>" + destination.origin + "<dev string:x71>");
    assert(!isDefined(level.contentmanager.destinations[destination.targetname]), "<dev string:x84>" + destination.targetname + "<dev string:xb7>" + destination.origin);
    level.contentmanager.destinations[destination.targetname] = destination;
    function_f59cf287160fcb8d(destination);
    destination.locations = [];
    children = function_fc95ac07a2a4f888(destination);

    foreach(child in children) {
      if(child.variantname != "content_location") {
        continue;
      }

      assert(isDefined(child.targetname));
      assert(!isDefined(destination.locations[child.targetname]));
      destination.locations[child.targetname] = child;
    }
  }
}

function function_3935a3fd0adf5f02(var_93e4a0a8514ca47e, var_9cf074dd4b2c2a54) {
  assert(isDefined(level.contentmanager.destinations[var_93e4a0a8514ca47e]), "<dev string:xbc>" + var_93e4a0a8514ca47e);
  i = 0;

  foreach(var_f7d7051998dbe2fb in var_9cf074dd4b2c2a54) {
    var_a8ce772a5c02e1ac = utility::getStruct(var_f7d7051998dbe2fb);
    assert(isDefined(var_a8ce772a5c02e1ac), "<dev string:xe8>" + var_f7d7051998dbe2fb);
    level.contentmanager.destinations[var_93e4a0a8514ca47e].var_118001bf5551f778[i] = var_a8ce772a5c02e1ac;
    i++;
  }
}

function function_b886adf00bf95e03(location) {
  assert(isstruct(location));
  assert(location.variantname == "<dev string:x11e>");
  var_a237c72121d73007 = isarray(location.spawnedinstances) && location.spawnedinstances.size > 0;
  return var_a237c72121d73007;
}

function function_cbd841ae87b7a198() {
  level.contentmanager.locations = [];

  if(!isDefined(level.struct_class_names["variantname"])) {
    return;
  }

  var_23b1277313e18ab8 = utility::getStructArray("content_location", "variantname");

  foreach(location in var_23b1277313e18ab8) {
    assert(isDefined(location.targetname));
    assert(!isDefined(level.contentmanager.locations[location.targetname]));
    level.contentmanager.locations[location.targetname] = location;

    if(isDefined(location.target)) {
      parent = utility::getStruct(location.target, "targetname");

      if(isDefined(parent) && parent.variantname == "content_destination") {
        location.destination = parent;
      }
    }

    function_f59cf287160fcb8d(location);
    location.instances = [];
    children = function_fc95ac07a2a4f888(location);

    foreach(child in children) {
      if(child.variantname != "content_instance") {
        continue;
      }

      assert(isDefined(child.content_script_name));

      if(!isDefined(location.instances[child.content_script_name])) {
        location.instances[child.content_script_name] = spawnStruct();
        location.instances[child.content_script_name].versions = [];
      }

      if(!isDefined(location.instances[child.content_script_name].versions)) {
        location.instances[child.content_script_name].versions = [];
      }

      location.instances[child.content_script_name].versions = arraycombineunique(location.instances[child.content_script_name].versions, [child]);
      function_f59cf287160fcb8d(child);
      child.location = location;
    }
  }
}

function function_67e4b7678fb21e11(instance) {
  assert(isstruct(instance));
  assert(instance.variantname == "<dev string:x12f>");
  assert(isstring(instance.content_script_name));
  assert(isstruct(instance.location));
  function_f59cf287160fcb8d(instance);
  script = level.contentmanager.var_5841e60f2d6d5c6e[instance.content_script_name];

  if(isDefined(script.spawncallback)) {
    level thread[[script.spawncallback]](instance);
  }

  function_1219ea2618e9fa16(instance);
}

function function_aaf1e5c9ae01de06(instance) {
  assert(isstruct(instance));
  assert(instance.variantname == "<dev string:x12f>");
  assert(isstring(instance.content_script_name));
  assert(isstruct(instance.location));
  return !function_b886adf00bf95e03(instance.location);
}

function function_1219ea2618e9fa16(instance) {
  assert(isarray(level.contentmanager.spawnedinstances));

  if(!isDefined(instance.location.spawnedinstances)) {
    instance.location.spawnedinstances = [];
  }

  instance.location.spawnedinstances[instance.location.spawnedinstances.size] = instance;
  spawnedinstances = level.contentmanager.spawnedinstances;

  if(!isDefined(spawnedinstances[instance.content_script_name])) {
    spawnedinstances[instance.content_script_name] = [];
  }

  spawnedinstances[instance.content_script_name][spawnedinstances[instance.content_script_name].size] = instance;
}

function function_d88a4895de88fa18(struct, scriptable_name, usecallback, offset) {
  assert(isstruct(struct));
  assert(isDefined(usecallback));

  if(!isDefined(offset)) {
    offset = (0, 0, 0);
  }

  interact = spawnscriptable(scriptable_name, struct.origin + offset, struct.angles);
  interaction::function_2558ae94964fd952(interact, usecallback);
  interact function_5afb033891222160(1);
  return interact;
}

function function_5afb033891222160(b_show) {
  state_name = "visible";

  if(!b_show) {
    state_name = "hidden";
  }

  self setscriptablepartstate("content_interact", state_name);
}

function function_a4d10caa77ad3731() {
  self setscriptablepartstate("content_interact", "inactive");
}

function function_f9400f6877b2471c(interact, part, state, player, auto_use, var_fda8287cd15b107f) {
  if(!isDefined(interact.var_c6391d350d47ea8f)) {
    return;
  }

  interact thread[[interact.var_c6391d350d47ea8f]](player);
}

function function_91dcdf0f1c581bc8(var_1eb048ce41430987, modelname, var_ac08c0e24e59155a, pingable) {
  models = [];

  foreach(struct in var_1eb048ce41430987) {
    model = spawn_script_model(struct, modelname, var_ac08c0e24e59155a, pingable);
    models[models.size] = model;
  }

  return models;
}

function spawn_script_model(struct, modelname, var_ac08c0e24e59155a = 0, pingable = 1, var_a9a6bf31642152ae = struct.origin) {
  model = spawn("script_model", var_a9a6bf31642152ae);
  model.angles = struct.angles ?? (0, 0, 0);
  model setModel(modelname);

  if(isDefined(struct.targetname)) {
    model.targetname = struct.targetname;
  }

  if(isDefined(struct.script_noteworthy)) {
    model.script_noteworthy = struct.script_noteworthy;
  }

  if(isDefined(struct.script_string)) {
    model.script_string = struct.script_string;
  }

  if(var_ac08c0e24e59155a) {
    model disconnectPaths();
  }

  if(pingable) {}

  parent = struct;

  while(true) {
    if(parent.variantname == "content_instance" && isDefined(parent.a)) {
      if(!arraycontains(parent.a.models, model)) {
        parent.a.models[parent.a.models.size] = model;
      }

      break;
    }

    if(!isDefined(parent.target)) {
      break;
    }

    parent = utility::getStruct(parent.target, "targetname");

    if(!isDefined(parent)) {
      break;
    }

    waitframe();
  }

  return model;
}

function function_3a0e12fd88261897(struct, var_dba9b1b356ee3877, var_c1f1759494742238) {
  var_145aee08d72b1663 = spawn(var_dba9b1b356ee3877, struct.origin);
  var_145aee08d72b1663.angles = struct.angles;

  if(var_c1f1759494742238) {
    var_145aee08d72b1663 disconnectPaths();
  }

  parent = struct;

  while(true) {
    if(parent.variantname == "content_instance") {
      if(!arraycontains(parent.a.models, var_145aee08d72b1663)) {
        parent.a.models[parent.a.models.size] = var_145aee08d72b1663;
      }

      break;
    }

    parent = utility::getStruct(parent.target);

    if(!isDefined(parent)) {
      break;
    }
  }

  return var_145aee08d72b1663;
}

function function_295cfef080631940() {
  level notify(#"hash_ca140b223cb0019d");
  var_1e1701bb28b09d81 = 10;
  var_845accacf0907a2b = 0;

  foreach(group in level.contentmanager.spawnedinstances) {
    foreach(instance in group) {
      if(isDefined(instance.var_2a345ab3ef50328c)) {
        foreach(model in instance.var_2a345ab3ef50328c) {
          if(isDefined(model)) {
            if(isDefined(model.trigger)) {
              model.trigger delete();
            }

            if(isDefined(model.var_fd90d65c2aa7a71b)) {
              if(isDefined(level.var_140ebb69272df9d)) {
                [[level.var_140ebb69272df9d]](model.var_fd90d65c2aa7a71b);
              } else {
                objective_delete(model.var_fd90d65c2aa7a71b);
              }
            }

            if(isDefined(model.objectiveid)) {
              if(isDefined(level.var_140ebb69272df9d)) {
                [[level.var_140ebb69272df9d]](model.objectiveid);
              } else {
                objective_delete(model.objectiveid);
              }
            }

            model anim_scene::anim_scene_stop();
            model delete();
            var_845accacf0907a2b += 1;

            if(var_845accacf0907a2b % var_1e1701bb28b09d81 == 0) {
              wait 0.05;
            }
          }
        }

        instance.var_2a345ab3ef50328c = function_5713d46873b29625(instance.var_2a345ab3ef50328c);
      }

      group = arrayremove(group, instance);
      instance.location.spawnedinstances = arrayremove(instance.location.spawnedinstances, instance);
    }

    group = function_5713d46873b29625(group);
    level.contentmanager.spawnedinstances = arrayremove(level.contentmanager.spawnedinstances, group);
  }

  function_5713d46873b29625(level.contentmanager.spawnedinstances);
}

function function_f59cf287160fcb8d(parent) {
  children = function_fc95ac07a2a4f888(parent);
  var_1d6cddfc47031bff = function_d2f471191d182375(children);
  parent.var_1d6cddfc47031bff = var_1d6cddfc47031bff;

  foreach(child in children) {
    if(!isDefined(child.content_key) || child.variantname != "content_struct") {
      continue;
    }

    child.parent = parent;
    function_f59cf287160fcb8d(child);
  }
}

function function_d2f471191d182375(children) {
  groups = [];

  foreach(child in children) {
    if(!isDefined(child.content_key) || child.variantname != "content_struct") {
      continue;
    }

    if(!isDefined(groups[child.content_key])) {
      groups[child.content_key] = [];
    }

    groups[child.content_key][groups[child.content_key].size] = child;
  }

  return groups;
}

function function_fc95ac07a2a4f888(parent) {
  if(!isDefined(parent.targetname)) {
    return [];
  }

  return utility::getStructArray(parent.targetname, "target");
}

function function_e0f0562adcd2c071() {
  var_9349e424962b8eb0 = game_utility::getgametype();

  if(isDefined(self.script_label)) {
    var_9493257b18228d68 = strtok(self.script_label, ",");

    if(arraycontains(var_9493257b18228d68, var_9349e424962b8eb0)) {
      return false;
    }
  }

  if(isDefined(self.script_gameobjectname)) {
    var_e21b2c9f0b6ac7d2 = strtok(self.script_gameobjectname, ",");
    var_abdc8b523b17027c = strtok(self.script_gameobjectname, " ");

    if(arraycontains(var_e21b2c9f0b6ac7d2, var_9349e424962b8eb0) || arraycontains(var_abdc8b523b17027c, var_9349e424962b8eb0)) {
      return true;
    } else {
      return false;
    }
  }

  return true;
}

function function_39a34be7399d0a05(type) {
  if(level.var_1bc31921d079dc44[type]) {
    features = [];

    foreach(feature in level.var_f301c0b95ea728e2) {
      if(feature.targetname == type) {
        features[features.size] = feature;
      }
    }
  } else if(type == "exfil") {
    features = level.var_d59cf14644e9665e.var_c7cfc464905e7bcd;
  } else {
    assert(isDefined(level.contentmanager.spawnedinstances[type]), "<dev string:x140>" + type);
    instances = level.contentmanager.spawnedinstances[type];
    assert(instances.size == 1, "<dev string:x168>" + type + "<dev string:x196>" + instances.size);
    instance = instances[0];
    var_dcd011e2d015ea36 = getarraykeys(instance.var_1d6cddfc47031bff);
    assert(var_dcd011e2d015ea36.size == 1, "<dev string:x19d>" + var_dcd011e2d015ea36.size + "<dev string:x1c8>" + type);
    var_cfe770d2eea2d281 = var_dcd011e2d015ea36[0];
    features = function_7ec7d5222792f72e(instance, var_cfe770d2eea2d281);
  }

  return features;
}

function function_b22ad8ec92b40d3d(type, var_85202680b6e2e0da, var_3532f6b31ea620d4, var_33a4618ced330a87) {
  if(!isDefined(level.contentmanager.var_88c662fa91328513)) {
    level.contentmanager.var_88c662fa91328513 = [];
  }

  if(!isDefined(level.contentmanager.var_5b65b979ef47fc94)) {
    level.contentmanager.var_5b65b979ef47fc94 = [];
  }

  level.contentmanager.var_88c662fa91328513[type] = {
    #var_33a4618ced330a87: var_33a4618ced330a87, #var_3532f6b31ea620d4: var_3532f6b31ea620d4, #var_85202680b6e2e0da: var_85202680b6e2e0da
  };

  if(!isDefined(level.contentmanager.var_5b65b979ef47fc94[type])) {
    level.contentmanager.var_5b65b979ef47fc94[type] = [];
  }
}

function function_150b588eee953686(var_7b2ed0ff567880d9, filter_func, sparams) {
  var_6a8c8709962ba839 = function_e33b0442504b6116(var_7b2ed0ff567880d9, filter_func, sparams);

  foreach(feature in var_6a8c8709962ba839) {
    function_cd2c8989a7d5086f(feature, var_7b2ed0ff567880d9);
  }
}

function function_d87b461e00238279(var_7b2ed0ff567880d9, filter_func, sparams) {
  var_6a8c8709962ba839 = function_e33b0442504b6116(var_7b2ed0ff567880d9, filter_func, sparams);

  foreach(feature in var_6a8c8709962ba839) {
    function_13d44270fee9b51c(feature, var_7b2ed0ff567880d9);
  }
}

function function_5d04e50a29a2142c(type, filter_func, sparams) {
  profilestart();
  var_6ceb8ebd8df76f9b = function_39a34be7399d0a05(type);
  var_dcc0e197021a6c67 = [];

  foreach(var_dbc63e0dd801ae66 in var_6ceb8ebd8df76f9b) {
    if(isfunction(filter_func)) {
      var_46dce1ad79f4513c = var_dbc63e0dd801ae66[[filter_func]](sparams);

      if(var_46dce1ad79f4513c) {
        var_dcc0e197021a6c67[var_dcc0e197021a6c67.size] = var_dbc63e0dd801ae66;
      }
    }
  }

  profilestop();
  return var_dcc0e197021a6c67;
}

function private function_e33b0442504b6116(type, filter_func, sparams) {
  profilestart();
  var_6a53be92e9df32e1 = [[level.contentmanager.var_88c662fa91328513[type].var_85202680b6e2e0da]](type, filter_func, sparams);
  profilestop();
  return var_6a53be92e9df32e1;
}

function function_dfa95bc1980d594(features, type) {
  foreach(feature in features) {
    function_cd2c8989a7d5086f(feature, type);
  }
}

function function_cd2c8989a7d5086f(feature, type) {
  profilestart();
  [[level.contentmanager.var_88c662fa91328513[type].var_3532f6b31ea620d4]](feature);

  if(!isDefined(level.contentmanager.var_5b65b979ef47fc94[type])) {
    level.contentmanager.var_5b65b979ef47fc94[type] = [];
  }

  level.contentmanager.var_5b65b979ef47fc94[type][level.contentmanager.var_5b65b979ef47fc94[type].size] = feature;
  level callback::callback(#"hash_fb99f4a65a74090", {
    #feature: feature, #type: type
  });
  profilestop();
}

function function_85838d809bfa031d(features, type) {
  foreach(feature in features) {
    function_13d44270fee9b51c(feature, type);
  }
}

function function_13d44270fee9b51c(feature, type) {
  profilestart();
  [[level.contentmanager.var_88c662fa91328513[type].var_33a4618ced330a87]](feature);
  assert(arraycontains(level.contentmanager.var_5b65b979ef47fc94[type], feature), "<dev string:x1d4>" + type + "<dev string:x205>" + (feature.origin ?? "<dev string:x214>") + "<dev string:x21e>");
  level.contentmanager.var_5b65b979ef47fc94[type] = arrayremove(level.contentmanager.var_5b65b979ef47fc94[type], feature);
  level callback::callback(#"hash_2bff5419e96111b9", {
    #feature: feature, #type: type
  });
  feature notify(#"hash_2bff5419e96111b9");
  profilestop();
}

function init_devgui() {
  level notify(#"hash_fa0f3347400aa8b7");
  level endon(#"hash_fa0f3347400aa8b7");
  wait 0.05;
  adddebugcommand("<dev string:x2be>" + "<dev string:x2c8>" + "<dev string:x2e3>");
  path = function_c97c1fa76d5f85fe("<dev string:x2ea>", 0);
  function_6d6d111f5149df24(function_c97c1fa76d5f85fe("<dev string:x2ea>", 0), "<dev string:x2fc>" + "<dev string:x2c8>" + "<dev string:x304>");

  foreach(destination in level.contentmanager.destinations) {
    foreach(location in destination.locations) {
      foreach(var_60b0c6fa501215be in location.instances) {
        foreach(instance in var_60b0c6fa501215be.versions) {
          instancekey = location.targetname + "<dev string:x309>" + instance.content_script_name;
          path = function_c97c1fa76d5f85fe("<dev string:x30b>", 1, destination.targetname + "<dev string:x318>" + location.targetname + "<dev string:x318>" + instance.content_script_name);
          function_6d6d111f5149df24(path, "<dev string:x31a>" + "<dev string:x31f>" + instancekey);
        }
      }
    }
  }

  foreach(location in level.contentmanager.locations) {
    foreach(var_60b0c6fa501215be in location.instances) {
      foreach(instance in var_60b0c6fa501215be.versions) {
        instancekey = location.targetname + "<dev string:x309>" + instance.content_script_name;
        path = function_c97c1fa76d5f85fe("<dev string:x33d>", 2, location.targetname + "<dev string:x318>" + instance.content_script_name);
        function_6d6d111f5149df24(path, "<dev string:x31a>" + "<dev string:x31f>" + instancekey);
      }
    }
  }

  level thread debug_draw();
  level thread function_5aa1f418333cdc3a();
}

function function_c97c1fa76d5f85fe(name, pos, str) {
  path = "<dev string:x347>";
  path += "<dev string:x318>" + name + "<dev string:x309>" + pos;

  if(isDefined(str)) {
    path += "<dev string:x318>" + str;
  }

  return path;
}

function function_6d6d111f5149df24(var_93094652f48d675, commands) {
  cmd = "<dev string:x35e>" + var_93094652f48d675 + "<dev string:x36b>" + commands + "<dev string:x36f>";
  addentrytodevgui(cmd);
}

function addentrytodevgui(command) {
  level thread addentrytodevgui_internal(command);
}

function addentrytodevgui_internal(command) {
  if(!isDefined(command)) {
    return;
  }

  wait 5;

  if(game["<dev string:x372>"] == "<dev string:x378>") {
    return;
  }

  final_command = "<dev string:x381>";
  toks = strtok(command, "<dev string:x318>");
  space = "<dev string:x382>";
  num_toks = 0;

  foreach(tok in toks) {
    new_toks = strtok(tok, "<dev string:x382>");
    count = 1;
    size = new_toks.size;

    foreach(new_tok in new_toks) {
      if(count < size) {
        final_command = final_command + new_tok + space;
      } else {
        final_command += new_tok;
      }

      count++;
    }

    num_toks++;

    if(num_toks < toks.size) {
      final_command += "<dev string:x318>";
    }
  }

  adddebugcommand(final_command);
}

function function_5aa1f418333cdc3a() {
  self notify(#"hash_3beb6895e4833446");
  self endon(#"hash_3beb6895e4833446");

  while(true) {
    setDvar(@ "hash_861046be2917f04e", "<dev string:x381>");
    wait 0.05;
    instancekey = getDvar(@ "hash_861046be2917f04e", "<dev string:x381>");

    if(instancekey == "<dev string:x381>") {
      continue;
    }

    keys = strtok(instancekey, "<dev string:x309>");

    if(keys.size != 2) {
      continue;
    }

    location = level.contentmanager.locations[keys[0]];

    if(!isDefined(location)) {
      continue;
    }

    if(isDefined(location.var_79fa2b508da4958f)) {
      continue;
    }

    instance = location.instances.versions[keys[1]];

    if(!isDefined(instance)) {
      continue;
    }

    teleport = function_9bba604dfdaf2dc0(instance, "<dev string:x384>");
    level.players[0] setOrigin(teleport.origin);
    function_67e4b7678fb21e11(instance);
  }
}

function debug_draw() {
  self notify(#"hash_c26e2b52529249c0");
  self endon(#"hash_c26e2b52529249c0");

  while(true) {
    if(getdvarint(@ "content_manager_debug_draw", 0)) {
      foreach(destination in level.contentmanager.destinations) {
        function_e53fc2ddbc44595f(destination);
      }

      foreach(location in level.contentmanager.locations) {
        function_330bfb73b0c30406(location, location.destination);
      }
    }

    wait 0.05;
  }
}

function function_e53fc2ddbc44595f(destination) {
  function_8bdfb298e3dc9f40(destination, (0, 1, 0), undefined, destination.targetname);
}

function function_330bfb73b0c30406(location, destination) {
  function_8bdfb298e3dc9f40(location, (0, 1, 1), destination, location.targetname);

  foreach(var_60b0c6fa501215be in location.instances) {
    foreach(instance in var_60b0c6fa501215be.versions) {
      function_334c956629a61b72(instance, location);
    }
  }
}

function function_334c956629a61b72(instance, location) {
  function_8bdfb298e3dc9f40(instance, (0, 0, 1), location);
  function_5e68b9bda64c1527(instance);
}

function function_5e68b9bda64c1527(node) {
  if(isarray(node.var_1d6cddfc47031bff)) {
    foreach(group in node.var_1d6cddfc47031bff) {
      foreach(child in group) {
        function_8bdfb298e3dc9f40(child, (1, 0, 1), node);
        function_5e68b9bda64c1527(child);
      }
    }
  }
}

function function_8bdfb298e3dc9f40(struct, color, parent, var_817c238af82ac93f) {
  debugstr = undefined;
  debugstr = function_48943debe26b4815(debugstr, struct.variantname);
  debugstr = function_48943debe26b4815(debugstr, struct.content_script_name);
  debugstr = function_48943debe26b4815(debugstr, struct.content_key);
  debugstr = function_48943debe26b4815(debugstr, var_817c238af82ac93f);

  if(isDefined(parent)) {
    line(struct.origin, parent.origin, color);
  }

  sphere(struct.origin, 8, color);
  print3d(struct.origin, debugstr);
}

function function_48943debe26b4815(str, append) {
  if(!isDefined(str)) {
    return append;
  } else if(isDefined(append)) {
    return (str + "<dev string:x38a>" + append);
  }

  return str;
}

# /