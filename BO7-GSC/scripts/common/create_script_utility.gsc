/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\create_script_utility.gsc
****************************************************/

#using scripts\common\utility;

#namespace create_script_utility;

function autoexec initialize_create_script() {
  function_d71b6d4f2157bd41();
  init_create_script_for_level();
}

function function_d71b6d4f2157bd41() {
  level.var_cd313ba3e55f3618 = 0;

  if(getdvarint(@ "hash_6f8ffab924023377", 0) != 0) {
    level.var_cd313ba3e55f3618 = 1;
    return;
  }

  level.var_cd313ba3e55f3618 = 0;
}

function init_create_script_for_level(bshouldthread) {
  if(isDefined(level.scripted_spawner_func)) {
    return;
  }

  if(!function_cdd699ffd1993a2f()) {
    return;
  }

  utility::flag_set("create_script");
  level.create_script = 1;
  level.threadedscriptspawners = istrue(bshouldthread);
  level.create_script_file_ids = [];
  level.cs_scripts = [];
  level.cs_scripted_spawners = [];
  level.scripted_spawners = [];
  level.cs_scripted_spawners_triggers = [];
  level.scripted_spawners_triggers = [];
  level.cs_scripted_spawners_models = [];
  level.scripted_spawners_models = [];
  level.createscriptfilesinitialized = 0;
  level.scripted_spawner_func_strings = [];
  level.scripted_spawner_map_strings = [];
  level.scripted_spawner_func = [];
  level.var_851d5cbe5ebb59b4 = 0;
  function_fdf5e6fc1c4d66d9();
}

function private function_fdf5e6fc1c4d66d9() {
  if(!level.gametypebundle.var_64a927fcee6fe0f3) {
    return;
  }

  level.var_6db29ff4582b386c = [];
  level.var_6db29ff4582b386c["File"] = &function_7c810a97417142bf;
  level.var_6db29ff4582b386c["Substring"] = &function_5ad2ff6ff27894e4;
  level.gametypebundle.var_f4f859c46a772638 = getscriptbundle(level.gametypebundle.var_64a927fcee6fe0f3);
}

function initialize_registered_create_script_files() {
  if(isDefined(level.scripted_spawner_func)) {
    level.cs_creation_counter = 0;

    if(isarray(level.scripted_spawner_func)) {
      for(i = 0; i < level.scripted_spawner_func.size; i++) {
        [[level.scripted_spawner_func[i]]](1, "cs" + i);
      }

      return;
    }

    if(level.threadedscriptspawners) {
      [[level.scripted_spawner_func]](1);
      return;
    }

    [[level.scripted_spawner_func]]();
  }
}

function function_2c9effe904e55d58() {
  level.var_7a33533bd2502a7e = 1;
}

function register_create_script_arrays(script, map, index, func) {
  if(isDefined(func)) {
    level.scripted_spawner_func[level.scripted_spawner_func.size] = func;
  }

  if(isDefined(script)) {
    level.scripted_spawner_func_strings[level.scripted_spawner_func_strings.size] = script;

    if(isDefined(index)) {
      level.create_script_file_ids[script] = "cs" + index;
    }
  }

  if(isDefined(map)) {
    level.scripted_spawner_map_strings[level.scripted_spawner_func_strings.size] = map;
  }
}

function initialize_create_script_file(file_name) {
  if(utility::flag_exist(file_name)) {
    utility::flag_set(file_name);

    if(utility::flag_exist(file_name + "_completed")) {
      level endon(#"game_ended");
      utility::flag_wait(file_name + "_completed");
    }
  }
}

function register_valid_gametypes_for_create_script(allowed_gametype) {
  if(!isDefined(level.allowed_gametypes)) {
    level.allowed_gametypes = [];
  }

  level.allowed_gametypes[level.allowed_gametypes.size] = allowed_gametype;
}

function register_valid_objectives_for_create_script(allowed_objective) {
  if(!isDefined(level.allowed_objectives)) {
    level.allowed_objectives = [];
  }

  level.allowed_objectives[level.allowed_objectives.size] = allowed_objective;
}

function strike_setup_arrays(index, cs_file) {
  if(!isDefined(level.scripted_spawners)) {
    level.scripted_spawners = [];
  }

  if(!isDefined(level.scripted_spawners_triggers)) {
    level.scripted_spawners_triggers = [];
  }

  if(!isDefined(level.scripted_spawners_models)) {
    level.scripted_spawners_models = [];
  }

  if(!isDefined(level.cs_origin_offset)) {
    level.cs_origin_offset = [];
  }

  if(!isDefined(level.cs_angle_offset)) {
    level.cs_angle_offset = [];
  }

  if(!isDefined(level.cs_scripted_spawners)) {
    level.cs_scripted_spawners = [];
  }

  if(!isDefined(level.cs_scripted_spawners_triggers)) {
    level.cs_scripted_spawners_triggers = [];
  }

  if(!isDefined(level.cs_scripted_spawners_models)) {
    level.cs_scripted_spawners_models = [];
  }

  if(isDefined(index) && !isDefined(level.scripted_spawners[index])) {
    level.scripted_spawners[index] = [];
  }

  if(isDefined(index) && !isDefined(level.scripted_spawners_triggers[index])) {
    level.scripted_spawners_triggers[index] = [];
  }

  if(isDefined(index) && !isDefined(level.scripted_spawners_models[index])) {
    level.scripted_spawners_models[index] = [];
  }

  if(isDefined(index) && !isDefined(level.cs_scripted_spawners[index])) {
    level.cs_scripted_spawners[index] = [];
  }

  if(isDefined(index) && !isDefined(level.cs_scripted_spawners_triggers[index])) {
    level.cs_scripted_spawners_triggers[index] = [];
  }

  if(isDefined(index) && !isDefined(level.cs_scripted_spawners_models[index])) {
    level.cs_scripted_spawners_models[index] = [];
  }

  if(utility::issharedfuncdefined(#"create_script", #"cleanupfuncinit")) {
    funcname = utility::getsharedfunc(#"create_script", #"cleanupfuncinit");
    [[funcname]](cs_file, self);
  }
}

function cs_setup_arrays(index, cs_file) {
  if(!isDefined(level.scripted_spawners)) {
    level.scripted_spawners = [];
  }

  if(!isDefined(level.scripted_spawners_triggers)) {
    level.scripted_spawners_triggers = [];
  }

  if(!isDefined(level.scripted_spawners_models)) {
    level.scripted_spawners_models = [];
  }

  if(!isDefined(level.cs_origin_offset)) {
    level.cs_origin_offset = [];
  }

  if(!isDefined(level.cs_angle_offset)) {
    level.cs_angle_offset = [];
  }

  if(!isDefined(level.cs_scripted_spawners)) {
    level.cs_scripted_spawners = [];
  }

  if(!isDefined(level.cs_scripted_spawners_triggers)) {
    level.cs_scripted_spawners_triggers = [];
  }

  if(!isDefined(level.cs_scripted_spawners_models)) {
    level.cs_scripted_spawners_models = [];
  }

  if(isDefined(index) && !isDefined(level.scripted_spawners[index])) {
    level.scripted_spawners[index] = [];
  }

  if(isDefined(index) && !isDefined(level.scripted_spawners_triggers[index])) {
    level.scripted_spawners_triggers[index] = [];
  }

  if(isDefined(index) && !isDefined(level.scripted_spawners_models[index])) {
    level.scripted_spawners_models[index] = [];
  }

  if(isDefined(index) && !isDefined(level.cs_scripted_spawners[index])) {
    level.cs_scripted_spawners[index] = [];
  }

  if(isDefined(index) && !isDefined(level.cs_scripted_spawners_triggers[index])) {
    level.cs_scripted_spawners_triggers[index] = [];
  }

  if(isDefined(index) && !isDefined(level.cs_scripted_spawners_models[index])) {
    level.cs_scripted_spawners_models[index] = [];
  }

  if(utility::issharedfuncdefined(#"create_script", #"cleanupfuncinit")) {
    funcname = utility::getsharedfunc(#"create_script", #"cleanupfuncinit");
    [[funcname]](cs_file, self);
  }
}

function strike_additem(struct, index, cs_file, origin, angles, targetname, target, script_noteworthy, script_linkto, script_linkname, var_18042807adbe7d28, var_c9572ed3d30116cb, radius, speed, spawnflags, script_unload) {
  level endon(#"game_ended");

  if(level.var_cd313ba3e55f3618) {
    logstring("[ CS | Debug ] " + "create_script_utility::strike_additem" + ": " + "Adding item with targetname \"" + targetname + "\"");
  }

  if(utility::issharedfuncdefined(#"hash_4ea6dfc8e7bb2936", #"hash_fdd6563b42678580")) {
    should_skip = 0;

    if(isDefined(struct.var_6359908b9b673df1)) {
      if(utility::issharedfuncdefined(#"hash_88a88cfd56e96fbb", "get_arena_instance")) {
        var_f1c268ff7b10b9c7 = [[utility::getsharedfunc(#"hash_88a88cfd56e96fbb", "get_arena_instance")]]();

        if(isDefined(var_f1c268ff7b10b9c7) && struct.var_6359908b9b673df1 != var_f1c268ff7b10b9c7) {
          should_skip = 1;

          if(level.var_cd313ba3e55f3618) {
            logstring("[ CS | Debug ] " + "create_script_utility::strike_additem" + ": " + "Early arena filter - skipping " + struct + " (arena_instance " + struct.var_6359908b9b673df1 + " != " + var_f1c268ff7b10b9c7 + ")");
          }
        }
      }
    }

    if(!should_skip && isDefined(struct.instance_id) && utility::issharedfuncdefined(#"hash_4ea6dfc8e7bb2936", #"hash_fdd6563b42678580")) {
      var_8bd4e6130da271c5 = hashcat(#"multi_arena_map_", struct.instance_id);
      var_aa5ff8b29b1a8b36 = utility::callsharedfunc(#"hash_4ea6dfc8e7bb2936", #"hash_fdd6563b42678580");

      if(var_8bd4e6130da271c5 != var_aa5ff8b29b1a8b36) {
        should_skip = 1;

        if(level.var_cd313ba3e55f3618) {
          logstring("[ CS | Debug ] " + "create_script_utility::strike_additem" + ": " + "Early arena filter - skipping " + struct + " (instance_id " + struct.instance_id + " != " + var_aa5ff8b29b1a8b36 + ")");
        }
      }
    }

    if(should_skip) {
      return;
    }
  }

  if(!struct object_is_valid()) {
    if(level.var_cd313ba3e55f3618) {
      logstring("[ CS | Debug ] " + "create_script_utility::strike_additem" + ": " + "Object invalid, earlying out");
    }

    return;
  }

  if(isDefined(level.cs_creation_counter) && (!cs_is_starttime() || level.var_e6abfcb8a3f54d9f)) {
    level.cs_creation_counter++;

    if(level.cs_creation_counter % 25 == 0) {
      waitframe();
    }
  }

  if(level.var_7a33533bd2502a7e) {
    if(angles && angles != (0, 0, 0)) {
      struct.angles = angles;
    }
  } else {
    struct.angles = angles ?? (0, 0, 0);
  }

  if(!isDefined(struct.origin)) {
    struct.origin = origin;
  }

  if(!isDefined(struct.targetname)) {
    struct.targetname = targetname;
  }

  if(!isDefined(struct.target)) {
    struct.target = target;
  }

  if(!isDefined(struct.script_noteworthy)) {
    struct.script_noteworthy = script_noteworthy;
  }

  if(!isDefined(struct.script_linkto)) {
    struct.script_linkto = script_linkto;
  }

  if(!isDefined(struct.script_linkname)) {
    struct.script_linkname = script_linkname;
  }

  if(!isDefined(struct.speed)) {
    struct.speed = speed;
  }

  if(!isDefined(struct.radius)) {
    struct.radius = radius;
  }

  struct.spawnflags = spawnflags ? int(spawnflags) : undefined;

  if(!isDefined(struct.script_unload)) {
    struct.script_unload = script_unload;
  }

  if(isDefined(struct.script_scenescriptbundle)) {
    level.var_18c87c2c4c3b0a2d = arraycombineunique(level.var_18c87c2c4c3b0a2d, [struct.script_scenescriptbundle]);
    level.var_8b929db1c0421d07 = arraycombineunique(level.var_8b929db1c0421d07, [struct]);
  }

  translate_position_with_offset_data(cs_file, struct, var_18042807adbe7d28, var_c9572ed3d30116cb);

  if(!isDefined(index)) {
    index = "_";
  }

  strike_fixautokvps(struct, index);
  typecast_kvps(struct);
  correct_kvps(struct);
  utility::callsharedfunc(#"create_script", #"hash_e009736c8cead19b", struct);

  if(isDefined(self.objects)) {
    self.objects[self.objects.size] = struct;
  }

  if(isDefined(struct.model)) {
    if(struct.is_cs_model) {
      struct.is_cs_model = undefined;
    }

    strike_modelcreate(struct, index);
    utility::addstruct(struct);
    utility::callsharedfunc(#"create_script", #"ai_interactions", struct);
    utility::callsharedfunc(#"create_script", #"delete_bsp_dupes", struct);

    if(level.var_cd313ba3e55f3618) {
      logstring("[ CS | Debug ] " + "create_script_utility::strike_additem" + ": " + "Item with \"" + targetname + "\" added successfully");
    }

    return;
  }

  if(isDefined(struct.is_cs_script_origin)) {
    struct.is_cs_script_origin = struct.is_cs_script_origin == "1" ? 1 : 0;
  }

  if(struct.is_cs_trigger) {
    trigger = strike_triggercreate(struct, index, 1, struct.var_898e0b7df0c0f535);
    utility::addstruct(trigger);
    struct.is_cs_trigger = undefined;
    struct.var_898e0b7df0c0f535 = undefined;
  } else if(struct.is_cs_model) {
    strike_modelcreate(struct, index);
    utility::addstruct(struct);
    struct.is_cs_model = undefined;
  } else if(struct.is_cs_script_origin) {
    struct.is_cs_script_origin = undefined;
    strike_scriptorigincreate(struct, index);
  } else if(isDefined(struct.targetname)) {
    switch (struct.targetname) {
      case #"hash_c54a2fb47decfc4b":
        strike_triggercreate(struct, index);
        break;
      case #"hash_39242cd548aa8ad2":
        strike_triggercreate(struct, index);
        break;
      case #"hash_9c00e8ccfe6f652f":
        strike_triggercreate(struct, index, 1);
        break;
      case #"hash_e0468027719a9048":
        strike_triggercreate(struct, index, 1);
        break;
      case #"hash_d9876aa54e2a4d2b":
        strike_interactioncreate(struct, index);
        break;
      case #"hash_1ca1f994ed1249f5":
        strike_triggercreate(struct, index, 1);
        break;
      default:
        utility::addstruct(struct);
        break;
    }
  } else {
    utility::addstruct(struct);
  }

  if(level.var_cd313ba3e55f3618) {
    logstring("[ CS | Debug ] " + "create_script_utility::strike_additem" + ": " + "Item with targetname \"" + targetname + "\" added successfully");
  }

  utility::callsharedfunc(#"create_script", #"ai_interactions", struct);
  utility::callsharedfunc(#"create_script", #"delete_bsp_dupes", struct);
}

function object_is_valid() {
  if(isDefined(self.gametype) && self.gametype != level.gametypebundle.namekey) {
    if(level.var_cd313ba3e55f3618) {
      logstring("[ CS | Debug ] " + "create_script_utility::object_is_valid" + ": " + "Object invalid, intended for gametype \"" + self.gametype + "\"");
    }

    return false;
  }

  gametype_allowed = 0;
  objective_allowed = 0;
  var_a32e0fb70ae451e2 = 1;

  if(isDefined(level.allowed_gametypes)) {
    if(isDefined(self.script_gameobjectname)) {
      for(i = 0; i < level.allowed_gametypes.size; i++) {
        if(getsubstr(level.allowed_gametypes[i], 0, 1) == "!") {
          invertlogic = 1;
        } else {
          invertlogic = 0;
        }

        if(is_object_allowed_in_gametype(self.script_gameobjectname, level.allowed_gametypes[i]) != invertlogic) {
          gametype_allowed = 1;
          break;
        }
      }
    } else {
      gametype_allowed = 1;
    }
  } else {
    gametype_allowed = 1;
  }

  if(isDefined(level.allowed_objectives)) {
    if(isDefined(self.script_gameobjectname)) {
      for(i = 0; i < level.allowed_objectives.size; i++) {
        if(getsubstr(level.allowed_objectives[i], 0, 1) == "!") {
          invertlogic = 1;
        } else {
          invertlogic = 0;
        }

        if(is_object_allowed_in_gametype(self.script_gameobjectname, level.allowed_objectives[i]) != invertlogic) {
          objective_allowed = 1;
          break;
        }
      }
    } else {
      objective_allowed = 1;
    }
  } else {
    objective_allowed = 1;
  }

  if(isDefined(self.instance_id) && utility::issharedfuncdefined(#"hash_4ea6dfc8e7bb2936", #"hash_fdd6563b42678580")) {
    var_8bd4e6130da271c5 = hashcat(#"multi_arena_map_", self.instance_id);
    var_a32e0fb70ae451e2 = var_8bd4e6130da271c5 == utility::callsharedfunc(#"hash_4ea6dfc8e7bb2936", #"hash_fdd6563b42678580");
  }

  if(level.var_cd313ba3e55f3618) {
    logstring("[ CS | Debug ] " + "create_script_utility::object_is_valid" + ": " + "\"gametype_allowed\": " + int(gametype_allowed) + ", \"objective_allowed\": " + int(objective_allowed) + ", \"instance_allowed\": " + int(var_a32e0fb70ae451e2));
  }

  return gametype_allowed && objective_allowed && var_a32e0fb70ae451e2;
}

function is_object_allowed_in_gametype(stringlist, gametype) {
  if(!isDefined(stringlist) || stringlist == "" || !isDefined(gametype) || gametype == "") {
    return 0;
  }

  return issubstr(stringlist, gametype);
}

function translate_position_with_offset_data(cs_file, struct, var_b138a368f83d2c47, var_5c7c916f01a023d9) {
  translate_and_rotate_from_level_overrides(cs_file, struct);

  if(isDefined(var_b138a368f83d2c47)) {
    if(!isDefined(var_5c7c916f01a023d9)) {
      var_5c7c916f01a023d9 = (0, 0, 0);
    }

    obj_angles = (0, 0, 0);

    if(isDefined(struct.angles)) {
      obj_angles = struct.angles;
    }

    obj_origin = struct.origin;
    struct.origin = var_b138a368f83d2c47 + rotatevector(obj_origin, var_5c7c916f01a023d9);

    if(isDefined(struct.script_origin_other)) {
      struct.script_origin_other = var_b138a368f83d2c47 + rotatevector(struct.script_origin_other, var_5c7c916f01a023d9);
    }

    new_obj_angles = combineangles(var_5c7c916f01a023d9, obj_angles);
    struct.angles = new_obj_angles;
  }
}

function translate_and_rotate_from_level_overrides(cs_file, struct) {
  if(isDefined(cs_file) && isDefined(level.cs_origin_offset) && isDefined(level.cs_angle_offset[cs_file])) {
    var_5c7c916f01a023d9 = level.cs_angle_offset[cs_file];
    var_b138a368f83d2c47 = level.cs_origin_offset[cs_file];
    obj_angles = (0, 0, 0);

    if(isDefined(struct.angles)) {
      obj_angles = struct.angles;
    }

    obj_origin = struct.origin;
    struct.origin = var_b138a368f83d2c47 + rotatevector(obj_origin, var_5c7c916f01a023d9);

    if(isDefined(struct.script_origin_other)) {
      struct.script_origin_other = var_b138a368f83d2c47 + rotatevector(struct.script_origin_other, var_5c7c916f01a023d9);
    }

    new_obj_angles = combineangles(var_5c7c916f01a023d9, obj_angles);
    struct.angles = new_obj_angles;
  }
}

function strike_add_to_cs_arrays(cs_type, struct, index) {
  if(!getdvarint(@ "hash_ad6e2fed4a549f49", 0)) {
    return;
  }

  if(cs_type == "struct") {
    level.scripted_spawners[index][level.scripted_spawners[index].size] = struct;
  } else if(cs_type == "trigger") {
    level.scripted_spawners_triggers[index][level.scripted_spawners_triggers[index].size] = struct;
  } else if(cs_type == "model") {
    level.scripted_spawners_models[index][level.scripted_spawners_models[index].size] = struct;
  }

  if(cs_type == "<dev string:x24>") {
    level.cs_scripted_spawners[index][level.cs_scripted_spawners[index].size] = struct;
    return;
  }

  if(cs_type == "<dev string:x2b>") {
    level.cs_scripted_spawners_triggers[index][level.cs_scripted_spawners_triggers[index].size] = struct;
    return;
  }

  if(cs_type == "<dev string:x33>") {
    level.cs_scripted_spawners_models[index][level.cs_scripted_spawners_models[index].size] = struct;
  }
}

function strike_interactioncreate(struct, index) {
  utility::addstruct(struct);
}

function strike_scriptorigincreate(struct, index) {
  model = spawn("script_origin", struct.origin);
  model.targetname = "strike_scriptOriginCreate";

  if(!isDefined(struct.angles)) {
    model.angles = (0, 0, 0);
  } else {
    model.angles = struct.angles;
  }

  if(isDefined(struct.model)) {
    model setModel(struct.model);
  }

  if(isDefined(struct.targetname)) {
    model.targetname = struct.targetname;
  }

  if(isDefined(struct.script_noteworthy)) {
    model.script_noteworthy = struct.script_noteworthy;
  }

  if(isDefined(struct.script_linkto)) {
    model.script_linkto = struct.script_linkto;
  }

  if(isDefined(struct.script_linkname)) {
    model.script_linkname = struct.script_linkname;
  }

  if(isDefined(struct.target)) {
    model.target = struct.target;
  }

  model.struct = struct;

  if(isDefined(self.objects)) {
    self.objects[self.objects.size] = model;
  }
}

function strike_modelcreate(struct, index) {
  strike_add_to_cs_arrays("model", struct, index);

  if(!isDefined(struct.angles)) {
    struct.angles = (0, 0, 0);
  }

  var_685e8d187d49f9b9 = isDefined(struct.var_a56fc80ec1e8e888) ? struct.var_a56fc80ec1e8e888 + "::" + struct.model : struct.model;
  model = spawn("script_model", struct.origin);
  model.angles = struct.angles;
  model setModel(var_685e8d187d49f9b9);

  if(isDefined(struct.targetname)) {
    model.targetname = struct.targetname;
  }

  if(isDefined(struct.script_noteworthy)) {
    model.script_noteworthy = struct.script_noteworthy;
  }

  if(isDefined(struct.script_linkto)) {
    model.script_linkto = struct.script_linkto;
  }

  if(isDefined(struct.script_linkname)) {
    model.script_linkname = struct.script_linkname;
  }

  if(isDefined(struct.target)) {
    model.target = struct.target;
  }

  if(isDefined(struct.name)) {
    model.name = struct.name;
  }

  model.struct = struct;
  struct.model = model;
  struct.is_cs_model = undefined;
  struct.is_cs_scriptable = undefined;

  if(isDefined(self.objects)) {
    self.objects[self.objects.size] = model;
  }

  return model;
}

function strike_triggercreate(struct, index, var_bc4a15dc9dfe5f09, noent_volume) {
  if(utility::issharedfuncdefined(#"hash_4ea6dfc8e7bb2936", #"hash_fdd6563b42678580")) {
    if(!isDefined(level.var_b3ff9fd5b79563f)) {
      level.var_b3ff9fd5b79563f = 0;
    }

    if(level.var_b3ff9fd5b79563f >= 1500) {
      if(level.var_cd313ba3e55f3618) {
        logstring("[ CS | Debug ] " + "create_script_utility::strike_triggercreate" + ": " + "level.create_script_debug: Trigger budget limit reached (" + level.var_b3ff9fd5b79563f + "), skipping trigger creation for " + struct);
      }

      return;
    }

    level.var_b3ff9fd5b79563f++;
    var_4c33ff3c9fddc919 = utility::callsharedfunc(#"hash_4ea6dfc8e7bb2936", #"hash_fdd6563b42678580");

    if(isDefined(struct.var_6359908b9b673df1)) {
      var_4c33ff3c9fddc919 = struct.var_6359908b9b673df1;
    }

    if(level.var_cd313ba3e55f3618) {
      logstring("[ CS | Debug ] " + "create_script_utility::strike_triggercreate" + ": " + "level.create_script_debug: Creating trigger " + level.var_b3ff9fd5b79563f + " for " + struct + " (arena: " + var_4c33ff3c9fddc919 + ")");
    }
  }

  strike_add_to_cs_arrays("trigger", struct, index);

  if(isDefined(struct.spawnflags)) {
    spawnflags = struct.spawnflags;
  } else {
    spawnflags = 0;
  }

  if(isDefined(struct.var_2763db7f49f37e81) && isDefined(struct.var_2786cd7f4a19a76f) || isDefined(struct.size_min) && isDefined(struct.size_max)) {
    if(noent_volume) {
      trigger = spawn("noent_volume_trigger_box", struct.origin, spawnflags, struct.var_2763db7f49f37e81 ?? struct.size_min, struct.var_2786cd7f4a19a76f ?? struct.size_max);
    } else {
      trigger = spawn("trigger_box", struct.origin, spawnflags, struct.var_2763db7f49f37e81 ?? struct.size_min, struct.var_2786cd7f4a19a76f ?? struct.size_max);
    }
  } else if(noent_volume) {
    trigger = spawn("noent_volume_trigger_rotatable_radius", struct.origin, spawnflags, int(struct.radius), int(struct.height));
  } else {
    trigger = spawn("trigger_rotatable_radius", struct.origin, spawnflags, int(struct.radius), int(struct.height));
  }

  if(isDefined(struct.angles) && struct.angles != (0, 0, 0)) {
    if(var_bc4a15dc9dfe5f09) {
      trigger.angles = struct.angles;
    } else {
      trigger.angles = (-90, 0, 0) + struct.angles;
    }
  }

  trigger.struct = struct;

  if(isDefined(self.objects)) {
    self.objects[self.objects.size] = trigger;
  }

  trigger strike_triggerassignvalues(struct);
  struct.trigger = trigger;
  return trigger;
}

function strike_triggerassignvalues(struct) {
  if(!isDefined(struct.angles)) {
    struct.angles = (0, 0, 0);
  }

  if(isDefined(struct.script_label)) {
    self.script_label = struct.script_label;
  }

  if(isDefined(struct.script_function)) {
    self.script_function = struct.script_function;
  }

  if(isDefined(struct.script_noteworthy)) {
    self.script_noteworthy = struct.script_noteworthy;
  }

  if(isDefined(struct.script_gesture)) {
    self.script_gesture = struct.script_gesture;
  }

  if(isDefined(struct.target)) {
    self.target = struct.target;
  }

  if(isDefined(struct.script_wtf)) {
    self.script_wtf = struct.script_wtf;
  }

  if(isDefined(struct.script_flag)) {
    self.script_flag = struct.script_flag;
  }

  if(isDefined(struct.script_linkto)) {
    self.script_linkto = struct.script_linkto;
  }

  if(isDefined(struct.script_linkname)) {
    self.script_linkname = struct.script_linkname;
  }

  if(isDefined(struct.groupname)) {
    self.groupname = struct.groupname;
  }

  if(isDefined(struct.script_count)) {
    self.script_count = struct.script_count;
  }

  if(isDefined(struct.script_count_min)) {
    self.script_count_min = struct.script_count_min;
  }

  if(isDefined(struct.script_count_max)) {
    self.script_count_max = struct.script_count_max;
  }

  if(isDefined(struct.script_maxdist)) {
    self.script_maxdist = struct.script_maxdist;
  }

  if(isDefined(struct.script_parameters)) {
    self.script_parameters = struct.script_parameters;
  }

  if(isDefined(struct.var_2763db7f49f37e81) || isDefined(struct.size_min)) {
    self.size_min = struct.var_2763db7f49f37e81 ?? struct.size_min;
  }

  if(isDefined(struct.var_2786cd7f4a19a76f) || isDefined(struct.size_max)) {
    self.size_max = struct.var_2786cd7f4a19a76f ?? struct.size_max;
  }

  if(isDefined(struct.height)) {
    self.height = float(struct.height);
  }

  if(isDefined(struct.radius)) {
    self.radius = float(struct.radius);
  }

  self.targetname = struct.targetname;
}

function strike_fixautokvps(struct, index) {
  if(isDefined(struct.target) && issubstr(struct.target, "auto")) {
    struct.target = "CS|" + index + struct.target;
  }

  if(isDefined(struct.targetname) && issubstr(struct.targetname, "auto")) {
    struct.targetname = "CS|" + index + struct.targetname;
  }

  if(isDefined(struct.script_linkto)) {
    new_linkto = "";
    str_toks = strtok(struct.script_linkto, " ");

    foreach(new_index, tok in str_toks) {
      if(new_index != 0) {
        new_linkto = new_linkto + " " + "CS|" + index + tok;
        continue;
      }

      new_linkto = new_linkto + "CS|" + index + tok;
    }

    struct.script_linkto = new_linkto;
  }

  if(isDefined(struct.script_linkname)) {
    struct.script_linkname = "CS|" + index + struct.script_linkname;
  }

  if(isDefined(struct.var_4501e0172e168ddf) && issubstr(struct.var_4501e0172e168ddf, "auto")) {
    struct.var_4501e0172e168ddf = "CS|" + index + struct.var_4501e0172e168ddf;
  }
}

function private correct_kvps(struct) {
  if(!isDefined(struct.script_agent_noteworthy)) {
    struct.script_agent_noteworthy = struct.agent_noteworthy;
  }

  struct.agent_noteworthy = undefined;

  if(!isDefined(struct.script_aitype1)) {
    struct.script_aitype1 = struct.aitype1;
  }

  struct.aitype1 = undefined;

  if(!isDefined(struct.var_ac0bdf392493e77c)) {
    struct.var_ac0bdf392493e77c = struct.aitype1_tier;
  }

  struct.aitype1_tier = undefined;

  if(!isDefined(struct.script_aitype2)) {
    struct.script_aitype2 = struct.aitype2;
  }

  struct.aitype2 = undefined;

  if(!isDefined(struct.var_87611d2ca2b7713f)) {
    struct.var_87611d2ca2b7713f = struct.aitype2_tier;
  }

  struct.aitype2_tier = undefined;

  if(!isDefined(struct.script_aitype3)) {
    struct.script_aitype3 = struct.aitype3;
  }

  struct.aitype3 = undefined;

  if(!isDefined(struct.var_4f90afd899f9fee)) {
    struct.var_4f90afd899f9fee = struct.aitype3_tier;
  }

  struct.aitype3_tier = undefined;

  if(!isDefined(struct.script_aitype4)) {
    struct.script_aitype4 = struct.aitype4;
  }

  struct.aitype4 = undefined;

  if(!isDefined(struct.var_3c3f250270ff9e19)) {
    struct.var_3c3f250270ff9e19 = struct.aitype4_tier;
  }

  struct.aitype4_tier = undefined;

  if(!isDefined(struct.script_aitype5)) {
    struct.script_aitype5 = struct.aitype5;
  }

  struct.aitype5 = undefined;

  if(!isDefined(struct.var_a546e3b887216930)) {
    struct.var_a546e3b887216930 = struct.aitype5_tier;
  }

  struct.aitype5_tier = undefined;

  if(!isDefined(struct.script_codelength)) {
    struct.script_codelength = struct.codelength;
  }

  struct.codelength = undefined;

  if(!isDefined(struct.var_af6e5d930fa87809)) {
    struct.var_af6e5d930fa87809 = struct.var_a90df791fe73fa81;
  }

  struct.var_a90df791fe73fa81 = undefined;

  if(!isDefined(struct.var_e694cf2ef13fd4e)) {
    struct.var_e694cf2ef13fd4e = struct.var_11d9d23f13150706;
  }

  struct.var_11d9d23f13150706 = undefined;

  if(!isDefined(struct.var_c58c73b693c2719b)) {
    struct.var_c58c73b693c2719b = struct.cs_flag;
  }

  struct.cs_flag = undefined;

  if(!isDefined(struct.script_formation_type)) {
    struct.script_formation_type = struct.formation_type;
  }

  struct.formation_type = undefined;

  if(!isDefined(struct.script_maxagents)) {
    struct.script_maxagents = struct.maxagents;
  }

  struct.maxagents = undefined;

  if(!isDefined(struct.var_f33efdd5ce648efc)) {
    struct.var_f33efdd5ce648efc = struct.minagents;
  }

  struct.minagents = undefined;

  if(!isDefined(struct.script_nationality_override)) {
    struct.script_nationality_override = struct.nationality_override;
  }

  struct.nationality_override = undefined;

  if(!isDefined(struct.var_f01621ea92a41a10)) {
    struct.var_f01621ea92a41a10 = struct.path_behavior;
  }

  struct.path_behavior = undefined;

  if(!isDefined(struct.script_patrolspawnset)) {
    struct.script_patrolspawnset = struct.patrolspawnset;
  }

  struct.patrolspawnset = undefined;

  if(!isDefined(struct.script_poi)) {
    struct.script_poi = struct.poi;
  }

  struct.poi = undefined;

  if(!isDefined(struct.script_required)) {
    struct.script_required = struct.required;
  }

  struct.required = undefined;

  if(!isDefined(struct.var_baaa293cb04ffbf5)) {
    struct.var_baaa293cb04ffbf5 = struct.respawn_behavior;
  }

  struct.respawn_behavior = undefined;

  if(!isDefined(struct.script_spawnset)) {
    struct.script_spawnset = struct.spawnset;
  }

  struct.spawnset = undefined;

  if(!isDefined(struct.script_tier)) {
    struct.script_tier = struct.tier;
  }

  struct.tier = undefined;

  if(!isDefined(struct.script_waittime)) {
    struct.script_waittime = struct.waittime;
  }

  struct.waittime = undefined;

  if(!isDefined(struct.script_wander_range)) {
    struct.script_wander_range = struct.wander_range;
  }

  struct.wander_range = undefined;

  if(!isDefined(struct.script_keynameoverride)) {
    struct.script_keynameoverride = struct.keynameoverride;
  }

  struct.keynameoverride = undefined;

  if(!isDefined(struct.var_58a9237ef2346f68)) {
    struct.var_58a9237ef2346f68 = struct.patroltier;
  }

  if(!isDefined(struct.var_a1d97aef7430ab74)) {
    struct.var_a1d97aef7430ab74 = struct.var_d053f608d6b2dfb8;
  }

  utility::callsharedfunc(#"create_script", #"correct_kvps", struct);
}

function function_cdd699ffd1993a2f() {
  return getdvarint(@ "hash_ad6e2fed4a549f49", 1);
}

function private function_a2835b2acafd9449(value, key) {
  if(isDefined(value)) {
    print(key + "<dev string:x39>" + self.origin + "<dev string:x60>" + key + "<dev string:x8e>");
  }

  return value;
}

function typecast_kvps(struct) {
  if(utility::issharedfuncdefined(#"createscript", #"typecast")) {
    if(struct utility::callsharedfunc(#"createscript", #"typecast")) {
      return;
    }
  }

  if(isDefined(struct.script_wait_min)) {
    struct.script_wait_min = float(struct.script_wait_min);
  }

  if(isDefined(struct.script_wait_max)) {
    struct.script_wait_max = float(struct.script_wait_max);
  }

  if(isDefined(struct.script_wait_add)) {
    struct.script_wait_add = float(struct.script_wait_add);
  }

  if(isDefined(struct.script_brake)) {
    struct.script_brake = float(struct.script_brake);
  }

  if(isDefined(struct.var_ad44e0b56fe43ced)) {
    struct.var_ad44e0b56fe43ced = int(struct.var_ad44e0b56fe43ced);
  }

  if(isDefined(struct.lookahead)) {
    struct.lookahead = int(struct.lookahead);
  }

  if(isDefined(struct.speed)) {
    struct.speed = int(struct.speed);
  }

  if(isDefined(struct.var_48c370d91f3d4ea6)) {
    if(struct.var_48c370d91f3d4ea6 == "true" || struct.var_48c370d91f3d4ea6 == "1") {
      struct.var_48c370d91f3d4ea6 = 1;
    } else {
      struct.var_48c370d91f3d4ea6 = 0;
    }
  }

  if(isDefined(struct.dont_enter_combat)) {
    struct.dont_enter_combat = int(struct.dont_enter_combat);
  }

  if(isDefined(struct.script_goalradius)) {
    struct.script_goalradius = int(struct.script_goalradius);
  }

  if(isDefined(struct.script_accel)) {
    struct.script_accel = int(struct.script_accel);
  }

  if(isDefined(struct.script_decel)) {
    struct.script_decel = int(struct.script_decel);
  }

  if(isDefined(struct.script_speed)) {
    struct.script_speed = int(struct.script_speed);
  }

  if(isDefined(struct.repeat_interaction)) {
    struct.repeat_interaction = int(struct.repeat_interaction);
  }

  if(isDefined(struct.script_goal_threshold)) {
    struct.script_goal_threshold = float(struct.script_goal_threshold);
  }

  if(isDefined(struct.var_780beece5119cec3)) {
    if(struct.var_780beece5119cec3 == "true" || struct.var_780beece5119cec3 == "1") {
      struct.var_780beece5119cec3 = 1;
    } else {
      struct.var_780beece5119cec3 = undefined;
    }
  }

  if(isDefined(struct.script_goalyaw)) {
    if(struct.script_goalyaw == "true" || struct.script_goalyaw == "1") {
      struct.script_goalyaw = 1;
    } else {
      struct.script_goalyaw = undefined;
    }
  }

  if(isDefined(struct.script_anglevehicle)) {
    if(struct.script_anglevehicle == "true" || struct.script_anglevehicle == "1") {
      struct.script_goalyaw = 1;
    } else {
      struct.script_goalyaw = undefined;
    }
  }

  if(isDefined(struct.script_delay)) {
    struct.script_delay = float(struct.script_delay);
  }

  if(isDefined(struct.script_onlyidle)) {
    struct.script_onlyidle = int(struct.script_onlyidle);
  }

  if(isDefined(struct.script_ignoreme)) {
    struct.script_ignoreme = int(struct.script_ignoreme);
  }

  if(isDefined(struct.script_ignoreall)) {
    struct.script_ignoreall = int(struct.script_ignoreall);
  }

  if(isDefined(struct.script_death)) {
    struct.script_death = int(struct.script_death);
  }

  if(isDefined(struct.script_wait)) {
    struct.script_wait = float(struct.script_wait);
  }

  if(isDefined(struct.script_forcespawn)) {
    struct.script_forcespawn = int(struct.script_forcespawn);
  }

  if(isDefined(struct.script_timer)) {
    struct.script_timer = int(struct.script_timer);
  }

  if(isDefined(struct.script_dist_only)) {
    struct.script_dist_only = int(struct.script_dist_only) * int(struct.script_dist_only);
  }

  if(isDefined(struct.script_speed)) {
    struct.script_speed = int(struct.script_speed);
  }

  if(isDefined(struct.script_count)) {
    struct.script_count = int(struct.script_count);
  }

  if(isDefined(struct.script_radius)) {
    struct.script_radius = int(struct.script_radius);
  }

  if(isDefined(struct.script_delay_min)) {
    struct.script_delay_min = float(struct.script_delay_min);
  }

  if(isDefined(struct.script_delay_max)) {
    struct.script_delay_max = float(struct.script_delay_max);
  }

  if(isDefined(struct.script_escalation_level)) {
    struct.script_escalation_level = int(struct.script_escalation_level);
  }

  if(isDefined(struct.script_goalheight)) {
    struct.script_goalheight = int(struct.script_goalheight);
  }

  if(isDefined(struct.script_timeout)) {
    struct.script_timeout = float(struct.script_timeout);
  }

  if(isDefined(struct.script_pacifist)) {
    struct.script_pacifist = int(struct.script_pacifist);
  }

  if(isDefined(struct.script_forcespawn)) {
    struct.script_forcespawn = int(struct.script_forcespawn);
  }

  if(isDefined(struct.dontkilloff)) {
    struct.dontkilloff = int(struct.dontkilloff);
  }

  if(isDefined(struct.script_origin_other)) {
    struct.script_origin_other = struct.script_origin_other;
  }

  if(isDefined(struct.script_dot)) {
    struct.script_dot = int(struct.script_dot);
  }

  if(isDefined(struct.script_stopnode)) {
    struct.script_stopnode = int(struct.script_stopnode);
  }

  if(isDefined(struct.script_maxdist)) {
    struct.script_maxdist = int(struct.script_maxdist);
  }

  if(isDefined(struct.script_accuracy)) {
    struct.script_accuracy = float(struct.script_accuracy);
  }

  if(isDefined(struct.script_bcdialog)) {
    struct.script_bcdialog = int(struct.script_bcdialog);
  }

  if(isDefined(struct.script_fixednode)) {
    struct.script_fixednode = int(struct.script_fixednode);
  }

  if(isDefined(struct.script_pacifist)) {
    struct.script_pacifist = int(struct.script_pacifist);
  }

  if(isDefined(struct.script_moveoverride)) {
    struct.script_moveoverride = int(struct.script_moveoverride);
  }

  if(isDefined(struct.script_longdeath)) {
    struct.script_longdeath = int(struct.script_longdeath);
  }

  if(isDefined(struct.script_goalyaw)) {
    struct.script_goalyaw = int(struct.script_goalyaw);
  }

  if(isDefined(struct.script_forcegoal)) {
    struct.script_forcegoal = int(struct.script_forcegoal);
  }

  if(isDefined(struct.script_forcespawn)) {
    struct.script_forcespawn = int(struct.script_forcespawn);
  }

  if(isDefined(struct.script_useangles)) {
    struct.script_useangles = int(struct.script_useangles);
  }

  if(isDefined(struct.script_suspend)) {
    struct.script_suspend = int(struct.script_suspend);
  }

  if(isDefined(struct.count)) {
    struct.count = int(struct.count);
  }

  if(isDefined(struct.script_index)) {
    struct.script_index = int(struct.script_index);
  }

  if(isDefined(struct.script_faceangles)) {
    if(isstring(struct.script_faceangles) && (struct.script_faceangles == "true" || struct.script_faceangles == "1")) {
      struct.script_faceangles = 1;
    }

    if(int(struct.script_faceangles) != 0) {
      struct.script_faceangles = 1;
    } else {
      struct.script_faceangles = undefined;
    }
  }

  if(isDefined(struct.script_cleanexit)) {
    if(struct.script_cleanexit == "true" || struct.script_cleanexit == "1") {
      struct.script_cleanexit = 1;
      return;
    }

    struct.script_cleanexit = undefined;
  }
}

function cs_is_starttime() {
  if(utility::issp()) {
    if(!isDefined(level.starttime)) {
      level.starttime = gettime();
    }

    return (gettime() <= level.starttime + 250);
  }

  if(!isDefined(level.starttimeutcseconds)) {
    return 1;
  }

  return gettime() <= level.starttimeutcseconds + 250;
}

function cs_init_flags(newitem) {
  if(!utility::flag_exist("strike_init_done")) {
    utility::flag_init("strike_init_done");
  }

  if(!utility::flag_exist("create_script_initialized")) {
    utility::flag_init("create_script_initialized");
  }

  newitem.objects = [];
  newitem utility::ent_flag_init("cs_structs_complete");
  newitem utility::ent_flag_init("cs_models_complete");
  newitem utility::ent_flag_init("cs_triggers_complete");
}

function cs_flags_init(newitem) {
  if(!utility::flag_exist("strike_init_done")) {
    utility::flag_init("strike_init_done");
  }

  if(!utility::flag_exist("create_script_initialized")) {
    utility::flag_init("create_script_initialized");
  }

  newitem.objects = [];
  newitem utility::ent_flag_init("cs_objects_created");
}

function wait_for_flags(newitem, complete_flag) {
  if(newitem utility::ent_flag_exist("cs_structs_complete")) {
    newitem utility::ent_flag_wait("cs_structs_complete");
  }

  if(newitem utility::ent_flag_exist("cs_triggers_complete")) {
    newitem utility::ent_flag_wait("cs_triggers_complete");
  }

  if(newitem utility::ent_flag_exist("cs_objects_created")) {
    newitem utility::ent_flag_wait("cs_objects_created");
  }

  utility::flag_set(complete_flag + "_completed");

  if(cs_is_starttime()) {
    endcreatescript(newitem);
  }
}

function endcreatescript(newitem) {
  if(isDefined(level.createscriptfilesinitialized) && (!isDefined(level.cs_scripts) || level.cs_scripts.size == 0)) {
    level.createscriptfilesinitialized++;

    if(level.createscriptfilesinitialized >= level.scripted_spawner_func.size) {
      utility::flag_set("strike_init_done");
      utility::flag_set("create_script_initialized");
    }

    return;
  }

  if(!isDefined(level.cs_scripts) || level.cs_scripts.size == 0) {
    utility::flag_set("strike_init_done");
    utility::flag_set("create_script_initialized");
  }
}

function wait_for_cs_flag(waittill_flag) {
  level endon(#"game_ended");
  utility::flag_init(waittill_flag + "_completed");

  if(!should_wait_for_cs_flag(waittill_flag)) {
    endcreatescript();
    utility::flag_wait(waittill_flag);
  }
}

function should_wait_for_cs_flag(waittill_flag) {
  toks = strtok(getDvar(@ "hash_db88b998734440cc", ""), " ");
  toks = arraycombine(toks, level.active_cs_files);

  if(toks.size < 1) {
    return true;
  }

  for(i = 0; i < toks.size; i++) {
    tok = toks[i];

    if(tok == "all") {
      return true;
    }

    if(waittill_flag == tok) {
      return true;
    }
  }

  return false;
}

function register_cs_offsets(cs_file, origin_offset, angle_offset) {
  if(isDefined(origin_offset)) {
    level.cs_origin_offset[cs_file] = origin_offset;
  }

  if(isDefined(angle_offset)) {
    level.cs_angle_offset[cs_file] = angle_offset;
  }
}

function set_cs_file_dvar(file_name) {
  level.active_cs_files[level.active_cs_files.size] = file_name;
}

function cleanup_cs_file_objects(cs_file) {
  utility::flag_clear(cs_file + "_completed");
  utility::flag_clear(cs_file);

  if(isDefined(level.cs_object_container[cs_file]) && isDefined(level.cs_object_container[cs_file].objects)) {
    temp_array = level.cs_object_container[cs_file].objects;

    for(i = 0; i < temp_array.size; i++) {
      object = temp_array[i];
      level.cs_object_container[cs_file].objects[i] = undefined;

      if(isstruct(object)) {
        utility::deletestruct_ref(object);
      }

      if(isent(object)) {
        object delete();
      }
    }
  }
}

function private clean_cs_file_structs_array(type, cs_file) {
  if(!utility::flag_exist("clean_cs_file_structs_array")) {
    level.var_433b039f6c4e780b = 0;
    utility::flag_init("clean_cs_file_structs_array");
  } else {
    while(level.var_433b039f6c4e780b) {
      utility::flag_wait("clean_cs_file_structs_array");
    }

    utility::flag_clear("clean_cs_file_structs_array");
  }

  level.var_433b039f6c4e780b = 1;
  typekeys = getarraykeys(level.struct_class_names[type]);
  waitframe();
  var_99e931d9154a388c = 50;
  var_65c712be6f0c68aa = 0;

  for(targetnameindex = 0; targetnameindex < typekeys.size; targetnameindex++) {
    newarray = [];

    if(targetnameindex % var_99e931d9154a388c == 0) {
      waitframe();
    }

    typekey = typekeys[targetnameindex];
    typekeysize = level.struct_class_names[type][typekey].size;

    for(index = 0; index < typekeysize; index++) {
      struct = level.struct_class_names[type][typekey][index];

      if(isDefined(struct) && struct.var_c58c73b693c2719b != cs_file) {
        newarray[newarray.size] = struct;
        continue;
      }

      var_65c712be6f0c68aa++;
    }

    level.struct_class_names[type][typekey] = newarray;
  }

  utility::flag_set("clean_cs_file_structs_array");
  level.var_433b039f6c4e780b = 0;
  return var_65c712be6f0c68aa;
}

function function_c23e4871d58664b5(cs_file) {
  types = ["targetname", "target", "script_noteworthy", "script_linkname", "variantname", "script_agent_noteworthy"];
  var_65c712be6f0c68aa = 0;

  foreach(type in types) {
    var_65c712be6f0c68aa += clean_cs_file_structs_array(type, cs_file);
    waitframe();
  }

  return var_65c712be6f0c68aa;
}

function s() {
  return spawnStruct();
}

function spawn_cover_nodes(struct_targetname) {
  node_structs = utility::getStructArray(struct_targetname, "targetname");

  foreach(struct in node_structs) {
    if(!isDefined(struct.angles)) {
      struct.angles = (0, 0, 0);
    }

    type = "Cover Stand";

    switch (struct.nodetype) {
      case #"hash_4ddb655e251e06c8":
        type = "Cover Left";
        break;
      case #"hash_175771022bc5e75d":
        type = "Cover Right";
        break;
      case #"hash_9d76c99eddd14433":
        type = "Cover Crouch";
        break;
      case #"hash_f1676baca0ae608b":
        type = "Cover Stand";
        break;
      case #"hash_8c335d77517de4f8":
        type = "Cover Crouch Window";
        break;
      case #"hash_42d1769dd06f8045":
        type = "Conceal Crouch";
        break;
      case #"hash_a315be2e1164ff6b":
        type = "Exposed";
      case #"hash_d4850e4dfbc48417":
        type = "Turret";
        break;
    }

    targetname = undefined;

    if(isDefined(struct.node_targetname)) {
      targetname = struct.node_targetname;
    }

    spawnflags = 0;

    if(isDefined(struct.nostand) && int(struct.nostand) != 0 && struct.nostand != "false") {
      spawnflags = 4;
    }

    if(isDefined(struct.nocrouch) && int(struct.nocrouch) != 0 && struct.nocrouch != "false") {
      spawnflags += 8;
    }

    if(isDefined(struct.noprone) && int(struct.noprone) != 0 && struct.noprone != "false") {
      spawnflags += 16;
    }

    struct.covernode = spawncovernode(struct.origin, struct.angles, type, spawnflags, targetname);

    if(isDefined(struct.radius)) {
      struct.covernode.radius = struct.radius;
    }
  }

  return node_structs;
}

function delete_covernodes(struct_targetname) {
  node_structs = utility::getStructArray(struct_targetname, "targetname");

  foreach(struct in node_structs) {
    if(isDefined(struct.covernode)) {
      despawncovernode(struct.covernode);
      struct.covernode = undefined;
    }
  }
}

function function_4579dd5df27ceeca() {
  level endon(#"game_ended");
  utility::flag_wait("create_script");
  return_value = level.var_851d5cbe5ebb59b4;
  level.var_851d5cbe5ebb59b4++;
  return "cs" + return_value;
}

function function_de57b368a4faf187(create_script_file) {
  level.cs_scripts[level.cs_scripts.size] = create_script_file;
  level.scripted_spawner_func[level.scripted_spawner_func.size] = create_script_file;
}

function function_4ebe49ad5d041229() {
  foreach(cs_file_func in level.cs_scripts) {
    profilestart();
    [[cs_file_func]]();
    profilestop();
  }

  utility::flag_set("create_script_initialized");
}

function filter(cs_file) {
  if(level.gametypebundle.var_f4f859c46a772638) {
    foreach(filter in level.gametypebundle.var_f4f859c46a772638.filters) {
      filter = filter.variant_object;
      var_dc317552cfadb7c0 = level.var_6db29ff4582b386c[filter.type];

      if(var_dc317552cfadb7c0) {
        result = [[var_dc317552cfadb7c0]](filter, cs_file);

        if(filter.operation == "OnlyInclude" && !result) {
          return false;
        }

        if(filter.operation == "Exclude" && result) {
          return false;
        }
      }
    }
  }

  return true;
}

function private function_7c810a97417142bf(filter, cs_file) {
  var_6e2dce538d4caae7 = cs_file + ".gsc";

  foreach(var_285545cba2f8f795 in filter.Files) {
    if(isendstr(var_285545cba2f8f795.file, var_6e2dce538d4caae7)) {
      return true;
    }
  }

  return false;
}

function private function_5ad2ff6ff27894e4(filter, cs_file) {
  return issubstr(cs_file, filter.var_e05d81a6508068ad);
}

function function_e7d3f8268c67e8ec() {}