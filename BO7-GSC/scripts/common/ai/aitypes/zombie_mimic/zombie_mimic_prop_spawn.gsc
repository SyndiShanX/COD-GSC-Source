/******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_mimic\zombie_mimic_prop_spawn.gsc
******************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\zombie_mimic\zombie_mimic_medal.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_a3764ff99ce0cd56;

function function_2ff4d4f70bcc117c(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    if(settings.var_4fe07df5d3e9d4f1) {
      utility::add_fx("mimic_hide_fx", settings.var_4fe07df5d3e9d4f1);
    }

    if(settings.var_bb1ba7ecc1aa4550) {
      utility::add_fx("mimic_prop_emerge_fx", settings.var_bb1ba7ecc1aa4550);
    }

    if(settings.var_39e253c559c70493) {
      utility::add_fx("mimic_prop_spawn_in_fx", settings.var_39e253c559c70493);
    }

    if(settings.var_bde6cfef5c9cc340) {
      utility::add_fx("mimic_prop_spawn_out_fx", settings.var_bde6cfef5c9cc340);
    }

    if(settings.var_df1d1e08fe18cbbb) {
      utility::add_fx("mimic_prop_rattle_fx", settings.var_df1d1e08fe18cbbb);
    }
  }

  level.var_8cae4ac35bfedc51 = (0, 0, 64);
  level.var_5f10511273162163 = 100;
  level.var_83264e2a7e28fd81 = 3;
  utility::registersharedfunc(#"hash_8529be4fdf7d702e", #"hash_652981ac6cb6e8c9", &function_93a8605debe833a4);
  utility::registersharedfunc(#"hash_8529be4fdf7d702e", #"hash_fcfe4302fe1691b6", &function_c727c09ec08aed83);
  utility::registersharedfunc(#"hash_8529be4fdf7d702e", #"hash_992dc6999e4dab86", &function_284333c6441018ff);
  scriptable::scriptable_addusedcallback(&function_4562257262b19ce9);

  setdevdvarifuninitialized(@ "hash_821690ed248715f7", 0);
}

function function_de819190b982b94e() {
  level.var_bdaf1d69422ab15b = [];
  level.var_892aaeb168859e42 = [];
  level.var_c79ae97e80404ba5 = [];
  level.var_d9352319e43c7c73 = [];
  level.var_8939c433088c0f10 = &function_8939c433088c0f10;
  waitframe();
  level.var_67625bb718718d94 = 1;
  level.var_8ab41ebe366796e5 = utility::getStructArray("mimic_spawn_point", "variantname");
  level.var_c7c8ff1d46d97ab8 = level.var_8ab41ebe366796e5.size > 0;
  level thread function_d8187e8640ab51d8();

  function_92a855af75563ed();

  level.var_fbc96d6bb4163faf = 3;
  level.var_f58d04c3618ccf7d = 5;
  level.var_94767e4d2b626bdc = 400;
  level.var_f9c0de15cbc254d4 = 0.35;
  wait 5;
  var_c656b0b61713133a = utility::getStructArray("ambient_mimic_spawn", "script_noteworthy");

  foreach(point in var_c656b0b61713133a) {
    level.var_8ab41ebe366796e5 = arraycombineunique(level.var_8ab41ebe366796e5, [point]);
  }
}

function function_d8187e8640ab51d8() {
  wait 5;

  if(isDefined(level.interacts)) {
    foreach(interact in level.interacts) {
      if(!isent(interact) || isDefined(interact.s_doorbuy) || isDefined(interact.s_exfil)) {
        continue;
      }

      if(!isDefined(interact.model) || interact.model == "" || interact.model == "tag_origin") {
        continue;
      }

      prop = spawnStruct();
      prop.interact = interact;
      prop.var_c47c1baf88389769 = 1;
      prop.origin = interact.origin;
      prop.angles = interact.angles;
      level.var_8ab41ebe366796e5[level.var_8ab41ebe366796e5.size] = prop;
    }
  }
}

function function_93a8605debe833a4(var_3ffaa946e11cefef, entity, var_d59ced6dc21f358e, var_63af90461049806d, var_4d4a286877750f8) {
  var_82209d06b3fad29d = [];

  if(var_3ffaa946e11cefef.size > 0) {
    var_ac7feb217012872f = randomintrange(level.var_fbc96d6bb4163faf, level.var_f58d04c3618ccf7d);
    var_82209d06b3fad29d = function_e70ea3c496e4c1ac(var_3ffaa946e11cefef, var_ac7feb217012872f, entity, var_63af90461049806d);
  }

  if(!isDefined(var_d59ced6dc21f358e)) {
    if(self.var_d1c1b9dfa9a899a1) {
      foreach(prop in var_82209d06b3fad29d) {
        players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(prop.origin, level.var_94767e4d2b626bdc);

        if(players.size == 0) {
          var_d59ced6dc21f358e = prop;
          break;
        }
      }
    }

    if(!isDefined(var_d59ced6dc21f358e) && var_82209d06b3fad29d.size > 0) {
      var_d59ced6dc21f358e = var_82209d06b3fad29d[0];
    }
  }

  return function_c9f4c7f5803b1ce5(var_82209d06b3fad29d, entity, var_d59ced6dc21f358e, undefined, var_63af90461049806d, var_4d4a286877750f8);
}

function function_c6b4aadecefb2d63(origin, entity, var_d59ced6dc21f358e, var_636415fd6306e863 = randomintrange(level.var_fbc96d6bb4163faf, level.var_f58d04c3618ccf7d), search_radius = 1000, var_4d4a286877750f8) {
  if(isDefined(level.var_1e8f8c176c29b14e)) {
    search_radius = level.var_1e8f8c176c29b14e;
  }

  spawn_points = function_e1614198bafc8acf(origin, search_radius, var_636415fd6306e863);

  if(spawn_points.size || isDefined(var_d59ced6dc21f358e)) {
    if(!spawn_points.size) {
      spawn_points[spawn_points.size] = var_d59ced6dc21f358e;
    }

    return function_93a8605debe833a4(spawn_points, entity, var_d59ced6dc21f358e, undefined, var_4d4a286877750f8);
  }
}

function function_c9f4c7f5803b1ce5(var_82209d06b3fad29d, Mimic, var_b1f3dccf5a1b9bb7, var_c0915e2e6ebeece6, var_63af90461049806d, var_4d4a286877750f8) {
  if(isstruct(var_b1f3dccf5a1b9bb7)) {
    if(isDefined(level.var_b45db6e1ed3b4f06[var_b1f3dccf5a1b9bb7.var_c47c1baf88389769])) {
      [prop, var_eeaed1eb223197cd] = [[level.var_b45db6e1ed3b4f06[var_b1f3dccf5a1b9bb7.var_c47c1baf88389769].handler]](var_b1f3dccf5a1b9bb7);
      var_b1f3dccf5a1b9bb7 = prop;
      var_4d4a286877750f8 = var_eeaed1eb223197cd;
    } else {
      var_b1f3dccf5a1b9bb7 = function_364d9cde07043d7(var_b1f3dccf5a1b9bb7, var_63af90461049806d);
    }

    if(isDefined(var_b1f3dccf5a1b9bb7)) {
      var_82209d06b3fad29d[var_82209d06b3fad29d.size] = var_b1f3dccf5a1b9bb7;
    }
  }

  if(!var_82209d06b3fad29d.size) {
    return;
  }

  if(!isDefined(var_b1f3dccf5a1b9bb7)) {
    var_63673235b6fcc2ed = arrayrandomize(var_82209d06b3fad29d);

    foreach(prop in var_63673235b6fcc2ed) {
      if(prop.var_d6a2fad27c79931c) {
        var_b1f3dccf5a1b9bb7 = prop;
        break;
      }
    }

    if(!isDefined(var_b1f3dccf5a1b9bb7)) {
      var_b1f3dccf5a1b9bb7 = var_63673235b6fcc2ed[0];
    }
  }

  if(!isDefined(var_b1f3dccf5a1b9bb7)) {
    return;
  }

  level.var_892aaeb168859e42 = arraycombineunique(level.var_892aaeb168859e42, [var_b1f3dccf5a1b9bb7]);

  if(isDefined(var_c0915e2e6ebeece6)) {
    var_b1f3dccf5a1b9bb7.origin = var_c0915e2e6ebeece6;
  }

  function_2e6c79373f411ab(Mimic, var_b1f3dccf5a1b9bb7, var_82209d06b3fad29d, var_4d4a286877750f8);
  return var_b1f3dccf5a1b9bb7;
}

function function_35dd5c93e4c73e1c(position) {
  if(function_c773aa6557802d5(1)) {
    return true;
  } else if(isDefined(position)) {
    var_81c28b45cff6d485 = utility::get_array_of_closest(position, level.var_8ab41ebe366796e5, undefined, undefined, 1000);

    foreach(spawn_point in var_81c28b45cff6d485) {
      if(isDefined(spawn_point.var_c47c1baf88389769) && isDefined(level.var_b45db6e1ed3b4f06[spawn_point.var_c47c1baf88389769]) && [[level.var_b45db6e1ed3b4f06[spawn_point.var_c47c1baf88389769].var_b1b868a4e6037838]](spawn_point)) {
        return true;
      }
    }
  }

  return false;
}

function function_c067fd85f52c1971() {
  level.var_892aaeb168859e42 = function_5713d46873b29625(level.var_892aaeb168859e42);
  return level.var_892aaeb168859e42;
}

function function_374a64a5b03ab73f() {
  level.var_892aaeb168859e42 = function_5713d46873b29625(level.var_892aaeb168859e42);
  var_a9e35d87d6985bc7 = [];

  foreach(prop in level.var_892aaeb168859e42) {
    if(!prop val::get("hide")) {
      var_a9e35d87d6985bc7[var_a9e35d87d6985bc7.size] = prop;
    }
  }

  return var_a9e35d87d6985bc7;
}

function function_fa5388c8c0ccfc3c() {
  if(!isDefined(level.var_b45db6e1ed3b4f06)) {
    return [];
  }

  return [];
}

function function_e1614198bafc8acf(origin, radius, var_636415fd6306e863, var_af81a3653f961e4a = 1) {
  var_81c28b45cff6d485 = utility::get_array_of_closest(origin, level.var_8ab41ebe366796e5, undefined, undefined, radius);
  var_d44bdba9d831bd4f = [];
  weights = [];

  foreach(spawn_point in var_81c28b45cff6d485) {
    if(isDefined(spawn_point.var_c47c1baf88389769) && isDefined(level.var_b45db6e1ed3b4f06[spawn_point.var_c47c1baf88389769]) && ![[level.var_b45db6e1ed3b4f06[spawn_point.var_c47c1baf88389769].var_b1b868a4e6037838]](spawn_point)) {
      continue;
    }

    if(var_af81a3653f961e4a && spawn_point.claimed) {
      continue;
    }

    var_d44bdba9d831bd4f[var_d44bdba9d831bd4f.size] = spawn_point;
    weights[weights.size] = spawn_point.script_int ?? 1;
  }

  if(var_d44bdba9d831bd4f.size > 1) {
    var_d65e68a9c851461e = utility::random_weighted(var_d44bdba9d831bd4f, weights);
    var_d44bdba9d831bd4f = arrayrandomize(var_d44bdba9d831bd4f);
    array_size = 1;
    var_696775d26c4da3fd = [var_d65e68a9c851461e];

    if(array_size < var_636415fd6306e863) {
      foreach(var_11cdcfd134cee516 in var_d44bdba9d831bd4f) {
        if(var_11cdcfd134cee516 != var_d65e68a9c851461e) {
          var_696775d26c4da3fd[array_size] = var_11cdcfd134cee516;
          array_size++;
        }

        if(array_size >= var_636415fd6306e863) {
          break;
        }
      }
    }

    var_d44bdba9d831bd4f = var_696775d26c4da3fd;
  }

  if(var_d44bdba9d831bd4f.size < 1 && isDefined(level.var_8939c433088c0f10) && !level.var_c7c8ff1d46d97ab8) {
    var_d44bdba9d831bd4f = arraycombine(var_d44bdba9d831bd4f, [[level.var_8939c433088c0f10]](origin, var_636415fd6306e863 - var_d44bdba9d831bd4f.size));
  }

  return var_d44bdba9d831bd4f;
}

function function_c773aa6557802d5(var_636415fd6306e863, entity) {
  var_38f0a324ae3f6447 = isDefined(entity) && arraycontains(level.var_c79ae97e80404ba5, entity);
  return 30 - level.var_bdaf1d69422ab15b.size + level.var_c79ae97e80404ba5.size - var_38f0a324ae3f6447 >= var_636415fd6306e863;
}

function function_e70ea3c496e4c1ac(spawn_points, var_636415fd6306e863, entity, var_63af90461049806d) {
  var_636415fd6306e863 = min(var_636415fd6306e863, spawn_points.size);
  level.var_bdaf1d69422ab15b = function_5713d46873b29625(level.var_bdaf1d69422ab15b);
  var_82209d06b3fad29d = [];

  if(!function_c773aa6557802d5(var_636415fd6306e863, entity)) {
    var_38f0a324ae3f6447 = isDefined(entity) && arraycontains(level.var_c79ae97e80404ba5, entity);

    if(level.var_bdaf1d69422ab15b.size + level.var_c79ae97e80404ba5.size >= 30) {
      return var_82209d06b3fad29d;
    }

    var_636415fd6306e863 = 30 - level.var_bdaf1d69422ab15b.size + level.var_c79ae97e80404ba5.size - var_38f0a324ae3f6447;
  }

  if(!spawn_points.size) {
    return var_82209d06b3fad29d;
  }

  spawn_points = arrayrandomize(spawn_points);

  foreach(loc in spawn_points) {
    if(namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(loc.origin, 300).size && !loc.var_eb330a785f084c9e) {
      continue;
    }

    if(isDefined(loc.var_c47c1baf88389769)) {
      var_82209d06b3fad29d[var_82209d06b3fad29d.size] = loc;
      continue;
    }

    prop = function_364d9cde07043d7(loc, var_63af90461049806d);
    var_82209d06b3fad29d[var_82209d06b3fad29d.size] = prop;

    if(var_82209d06b3fad29d.size >= var_636415fd6306e863) {
      break;
    }
  }

  return var_82209d06b3fad29d;
}

function function_38d9e1a558831203(spawn_loc, var_63af90461049806d) {
  bundle = undefined;
  var_d1d46a3f6821978e = undefined;

  if(isDefined(var_63af90461049806d)) {
    bundle = getscriptbundle(var_63af90461049806d);
  } else if(isDefined(spawn_loc.script_modelname)) {
    bundle = undefined;
    var_d1d46a3f6821978e = spawn_loc.script_modelname;
  } else if(isDefined(spawn_loc.scriptbundlename)) {
    bundle = getscriptbundle(spawn_loc.scriptbundlename);
  } else if(isDefined(level.var_29b254229e44041c)) {
    bundle = getscriptbundle(level.var_29b254229e44041c);
  } else {
    bundle = getscriptbundle("mimicproplist:mimic_prop_list_default");
  }

  result = spawnStruct();

  if(!isDefined(bundle)) {
    result.prop_name = var_d1d46a3f6821978e;

    if(!isDefined(result.prop_name)) {
      result.prop_name = "decor_barrel_metal_rusty_01";
    }

    result.pos_offset = (0, 0, 0);
    result.angle_offset = (0, 0, 0);
    result.var_626ff4de8bf51f24 = 1;
    return result;
  }

  var_9ef0e043aff2a4e4 = bundle.itementries[randomint(bundle.itementries.size)];

  if(!isDefined(var_9ef0e043aff2a4e4)) {
    return;
  }

  result.pos_offset = (var_9ef0e043aff2a4e4.offset_x ?? 0, var_9ef0e043aff2a4e4.offset_y ?? 0, var_9ef0e043aff2a4e4.offset_z ?? 0);
  result.angle_offset = (var_9ef0e043aff2a4e4.pitch ?? 0, var_9ef0e043aff2a4e4.yaw ?? 0, var_9ef0e043aff2a4e4.roll ?? 0);
  result.prop_name = var_9ef0e043aff2a4e4.model;

  if(!isDefined(var_9ef0e043aff2a4e4.model) && isDefined(var_9ef0e043aff2a4e4.itemspawnentry)) {
    result.var_70982855c9113555 = 1;
    result.prop_name = "itemspawnentry:" + var_9ef0e043aff2a4e4.itemspawnentry;
  }

  result.rattle_sound = var_9ef0e043aff2a4e4.rattle_sound;
  result.var_73ef38c940c391ef = var_9ef0e043aff2a4e4.var_69f694b540ae649a;
  result.var_626ff4de8bf51f24 = istrue(var_9ef0e043aff2a4e4.var_5601f36fe65cd245);

  if(isDefined(spawn_loc.script_linkto)) {
    var_c8692c885ac9b10d = getEnt(spawn_loc.script_linkto, "script_linkname");

    if(!isDefined(var_c8692c885ac9b10d)) {
      var_f508cf156b8c7cd1 = utility::getStruct(spawn_loc.script_linkto, "script_linkname");

      if(isDefined(var_f508cf156b8c7cd1)) {
        var_c8692c885ac9b10d = var_f508cf156b8c7cd1.var_7fac639c5e7fd54 ?? var_f508cf156b8c7cd1.var_c49e04563a0b7245 ?? var_f508cf156b8c7cd1.var_ed56d91af64d44bc ?? var_f508cf156b8c7cd1.var_b69810c6c14b1634;
      }
    }

    result.var_7b03f3a4823036c7 = var_c8692c885ac9b10d;
  }

  return result;
}

function function_364d9cde07043d7(spawn_loc, var_63af90461049806d, var_b6f7b8abd8a2b66c, var_a1b4aefb83f1a9ee) {
  var_90c4f85b2504816c = function_38d9e1a558831203(spawn_loc, var_63af90461049806d);
  model_name = "tag_origin";
  var_34cdd5cda21b2ad1 = undefined;
  var_9b31eff84cca9dd1 = undefined;

  if(!isDefined(spawn_loc.angles)) {
    spawn_loc.angles = (0, 0, 0);
  }

  if(var_90c4f85b2504816c.var_70982855c9113555) {
    itemspawnentry = getscriptbundle(var_90c4f85b2504816c.prop_name);
    var_90c4f85b2504816c.pos_offset = (itemspawnentry.var_17c626587c17976a ?? 0, itemspawnentry.var_17c627587c17999d ?? 0, itemspawnentry.positionoffsetz ?? 0);
    var_90c4f85b2504816c.angle_offset = (itemspawnentry.var_87702108b863fe1a ?? 0, itemspawnentry.var_87702208b864004d ?? 0, itemspawnentry.var_87701f08b863f9b4 ?? 0);

    if(isDefined(itemspawnentry.scriptable)) {
      var_9b31eff84cca9dd1 = itemspawnentry.scriptable;
      var_34cdd5cda21b2ad1 = spawnscriptable(itemspawnentry.scriptable, spawn_loc.origin + var_90c4f85b2504816c.pos_offset, spawn_loc.angles + var_90c4f85b2504816c.angle_offset);
      var_34cdd5cda21b2ad1.disable = 1;
    } else if(isDefined(itemspawnentry.worldmodel)) {
      model_name = itemspawnentry.worldmodel;
    }
  } else {
    model_name = var_90c4f85b2504816c.prop_name;
  }

  if(isDefined(var_b6f7b8abd8a2b66c)) {
    model_name = var_b6f7b8abd8a2b66c;
  }

  if(!var_a1b4aefb83f1a9ee && !spawn_loc.var_a66ba5f1b508a0d4) {
    playFX(utility::getfx("mimic_prop_spawn_in_fx"), spawn_loc.origin + var_90c4f85b2504816c.pos_offset);
  }

  model = utility::spawn_model(model_name, spawn_loc.origin + var_90c4f85b2504816c.pos_offset, spawn_loc.angles + var_90c4f85b2504816c.angle_offset);
  spawn_loc.claimed = 1;
  model.spawn_loc = spawn_loc;
  model.rattle_sound = var_90c4f85b2504816c.rattle_sound;
  model.var_626ff4de8bf51f24 = var_90c4f85b2504816c.var_626ff4de8bf51f24;
  model.var_73ef38c940c391ef = var_90c4f85b2504816c.var_73ef38c940c391ef;
  model.var_7b03f3a4823036c7 = var_90c4f85b2504816c.var_7b03f3a4823036c7;
  model.var_34cdd5cda21b2ad1 = var_34cdd5cda21b2ad1;
  model.var_9b31eff84cca9dd1 = var_9b31eff84cca9dd1;

  if(model.var_626ff4de8bf51f24) {
    model.navobstacle = createnavobstaclebyent(model);
  } else {
    model notsolid();
    model.var_52aee7937d5ee2d6 = utility::spawn_model("t10_zm_gameplay_collision_01", model.origin, model.angles);
  }

  if(isent(model.var_7b03f3a4823036c7)) {
    model.var_7b03f3a4823036c7 hide();
  }

  model thread utility::thread_on_notify_no_endon_death("death", &function_e74b4f332a5d67ab);
  level.var_bdaf1d69422ab15b[level.var_bdaf1d69422ab15b.size] = model;
  return model;
}

function function_e74b4f332a5d67ab() {
  if(isDefined(self.spawn_loc)) {
    self.spawn_loc.claimed = undefined;
  }

  if(isDefined(self.var_52aee7937d5ee2d6)) {
    self.var_52aee7937d5ee2d6 delete();
  }

  if(isent(self.var_7b03f3a4823036c7)) {
    self.var_7b03f3a4823036c7 show();
  }
}

function function_3d3b310d86c29df7(entity) {
  var_c773aa6557802d5 = function_c773aa6557802d5(1, entity);

  if(var_c773aa6557802d5 && !arraycontains(level.var_c79ae97e80404ba5, entity)) {
    level.var_c79ae97e80404ba5[level.var_c79ae97e80404ba5.size] = entity;
  }

  return var_c773aa6557802d5;
}

function function_e51a7d37ed94f968(entity) {
  level.var_c79ae97e80404ba5 = arrayremove(level.var_c79ae97e80404ba5, entity);
}

function function_6f66bcf3f7a07c39(prop, var_82209d06b3fad29d, var_dee0b274f8baa38a = &function_284333c6441018ff) {
  prop.var_d6a2fad27c79931c = 1;
  prop.var_8416c4f108867070 = getclosestpointonnavmesh(prop.origin);

  if(isDefined(prop.var_8416c4f108867070)) {
    if(abs(prop.origin[2] - prop.var_8416c4f108867070[2]) > 64) {
      prop.var_8416c4f108867070 = undefined;
    }

    if(isDefined(prop.var_8416c4f108867070) && prop.var_626ff4de8bf51f24) {
      prop thread function_af868309a8575918();
    }
  }

  prop thread function_e08eac7d6eb48fd2(var_dee0b274f8baa38a);

  if(!isDefined(prop.var_c47c1baf88389769)) {
    prop thread function_b6e1ed9002aaa051();
    prop val::reset("mimic_spawn", "hide");
  }

  if(isDefined(prop.var_52aee7937d5ee2d6)) {
    prop thread function_b6e1ed9002aaa051(prop.var_52aee7937d5ee2d6);
  }

  if(prop.var_626ff4de8bf51f24) {
    prop solid();
  }

  if(isDefined(prop.var_73ef38c940c391ef)) {
    level thread function_8b7a4bab10dafc76(prop);
  }

  if(isDefined(prop.var_9b31eff84cca9dd1) && !isDefined(prop.var_34cdd5cda21b2ad1)) {
    prop.var_34cdd5cda21b2ad1 = spawnscriptable(prop.var_9b31eff84cca9dd1, prop.origin, prop.angles);
    prop.var_34cdd5cda21b2ad1.disable = 1;
  }
}

function function_af868309a8575918() {
  self endon(#"death_or_disconnect");
  wait 1;

  if(isDefined(self)) {
    v_forward = anglesToForward(self.angles) * 8;
    self.var_8416c4f108867070 = getclosestpointonnavmesh(self.var_8416c4f108867070 + v_forward);
  }
}

function function_8b7a4bab10dafc76(prop) {
  a_points = getrandomnavpoints(prop.origin, 48, 12);

  if(a_points.size == 0) {
    return;
  }

  if(isDefined(level.var_9ae4002dd7cfdc5d)) {
    loc = [[level.var_9ae4002dd7cfdc5d]](prop.origin, a_points);
  } else {
    loc = utility::array_random(a_points);
  }

  if(!isDefined(loc)) {
    return;
  }

  var_ac41638265b85061 = utility::groundpos(loc, 32);
  var_75fbfc91c172c98e = utility::spawn_model(prop.var_73ef38c940c391ef, var_ac41638265b85061, (0, 0, 0));

  if(isDefined(var_75fbfc91c172c98e)) {
    prop.var_75fbfc91c172c98e = var_75fbfc91c172c98e;
  }
}

function function_2e6c79373f411ab(Mimic, var_b1f3dccf5a1b9bb7, var_82209d06b3fad29d, var_4d4a286877750f8) {
  assert(arraycontains(var_82209d06b3fad29d, var_b1f3dccf5a1b9bb7), "<dev string:x24>");
  var_b1f3dccf5a1b9bb7.var_82209d06b3fad29d = var_82209d06b3fad29d;

  if(isDefined(Mimic)) {
    function_a4dc66049af27342(Mimic, var_b1f3dccf5a1b9bb7);

    if(isDefined(Mimic.var_4d4a286877750f8)) {
      var_4d4a286877750f8 = Mimic.var_4d4a286877750f8;
    }
  }

  function_6f66bcf3f7a07c39(var_b1f3dccf5a1b9bb7, var_82209d06b3fad29d, var_4d4a286877750f8);
}

function function_8939c433088c0f10(origin, num_points) {
  if(!isDefined(origin)) {
    return [];
  }

  spawn_points = utility::function_4cf0c9c46de1da7d(origin, num_points * 2, 50, 1000, 0);
  spawn_points = function_3de5f95ec64e2ca(spawn_points, num_points);
  return spawn_points;
}

function function_3de5f95ec64e2ca(points, num) {
  var_32ddd74997c5712 = [];
  var_559051b4bd85e4ec = function_5713d46873b29625(level.var_bdaf1d69422ab15b);

  foreach(point in points) {
    if(utility::get_array_of_closest(point.origin, var_559051b4bd85e4ec, undefined, undefined, 32).size > 0) {
      continue;
    }

    var_32ddd74997c5712[var_32ddd74997c5712.size] = point;
    var_559051b4bd85e4ec[var_559051b4bd85e4ec.size] = point;

    if(var_32ddd74997c5712.size >= num) {
      break;
    }
  }

  return var_32ddd74997c5712;
}

function function_284333c6441018ff(var_4bb18a854633e0cc) {
  if(!isDefined(self.var_a3ef75fffe785f40)) {
    self.var_a3ef75fffe785f40 = -1;
  }

  var_39bb09f75156b5bf = -1;
  var_5cd76d50b8075eb8 = 1;

  if(isDefined(self.var_71c219f2ccf139c0)) {
    foreach(entity in self.var_71c219f2ccf139c0) {
      if(entity.var_95d7a6c4a8f4d254) {
        var_39bb09f75156b5bf = 0;
      } else if(isDefined(entity.var_be7d65cc226b7bb5)) {
        var_39bb09f75156b5bf = entity.var_be7d65cc226b7bb5;
      }

      if(isDefined(entity.var_4fde6a8624b2abf0)) {
        var_5cd76d50b8075eb8 = entity.var_4fde6a8624b2abf0;
      }
    }
  }

  if(getdvarint(@ "hash_821690ed248715f7", 0)) {
    box(self.origin, 0, (1, 0, 0), 1, 1);
    sphere(self.origin + level.var_8cae4ac35bfedc51, 10, (1, 0, 0), 1, 1);
    line(self.origin, self.origin + level.var_8cae4ac35bfedc51, (1, 0, 0), 1, 1, 1);
  }

  players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(self.origin, var_4bb18a854633e0cc ?? level.var_94767e4d2b626bdc);

  if(players.size) {
    foreach(player in players) {
      if(!isalive(player)) {
        continue;
      }

      if(player.ignoreme || player.inlaststand || player.notarget || player.var_1136ead1ffb2b240) {
        continue;
      }

      if(getdvarint(@ "hash_821690ed248715f7", 0)) {
        sphere(player.origin, 20, (0, 1, 0), 0, 1);
      }

      if(isDefined(player.last_valid_position) && isDefined(self.var_8416c4f108867070)) {
        if(!trace::ray_trace_passed(player.last_valid_position, self.var_8416c4f108867070 + (0, 0, 16), [self, self.var_52aee7937d5ee2d6], trace::create_default_contents(1))) {
          if(getdvarint(@ "hash_821690ed248715f7", 0)) {
            line(player.last_valid_position, self.var_8416c4f108867070 + (0, 0, 16), (0, 1, 1), 1, 0, 1);
            sphere(self.var_8416c4f108867070, 20, (1, 0, 0), 0, 1);
          }

          continue;
        }
      } else {
        var_82f0fb6dc1c89261 = player gettagorigin("j_spine4");

        if(!isDefined(var_82f0fb6dc1c89261)) {
          var_82f0fb6dc1c89261 = player getcentroid();
        }

        if(isDefined(var_82f0fb6dc1c89261) && !sighttracepassed(self.origin + level.var_8cae4ac35bfedc51, var_82f0fb6dc1c89261, 0, self)) {
          if(getdvarint(@ "hash_821690ed248715f7", 0)) {
            line(self.origin + level.var_8cae4ac35bfedc51, player gettagorigin("<dev string:x4a>"), (1, 1, 0), 1, 0, 1);
          }

          continue;
        }
      }

      if(var_5cd76d50b8075eb8) {
        traceresult = playerphysicstrace(self.origin + (0, 0, 20), player.origin + (0, 0, 36), player, undefined, self, 1);

        if(traceresult["fraction"] < 1) {
          if(getdvarint(@ "hash_821690ed248715f7", 0)) {
            line(self.origin + (0, 0, 8), player.origin + (0, 0, 8), (1, 0, 0), 1, 0, 1);
            sphere(traceresult["<dev string:x53>"], 4, (1, 0, 0), 0, 1);
          }

          continue;
        }
      }

      if(var_39bb09f75156b5bf >= 0) {
        if(utility::within_fov(player getEye(), player getplayerangles(), self.origin, cos(45))) {
          if(self.var_a3ef75fffe785f40 < 0) {
            self.var_a3ef75fffe785f40 = 0;
          }

          self.var_a3ef75fffe785f40 += level.framedurationseconds;
        } else {
          self.var_a3ef75fffe785f40 = -1;
        }

        if(self.var_a3ef75fffe785f40 < var_39bb09f75156b5bf) {
          continue;
        }
      }

      self notify(#"stop_shake_tell");
      return player;
    }
  }
}

function function_828ba10e528c6aec() {
  if(self.var_39ce2fee55797172) {
    return true;
  }

  if(isDefined(self.var_71c219f2ccf139c0)) {
    foreach(entity in self.var_71c219f2ccf139c0) {
      if(entity.var_39ce2fee55797172) {
        return true;
      }
    }
  }

  return false;
}

function function_e08eac7d6eb48fd2(var_dee0b274f8baa38a) {
  self endon(#"death");
  self endon(#"damage_transform");
  self endon(#"hash_e8f698c545592859");
  level endon(#"game_ended");

  if(!isDefined(level.var_c17a2f1e340f1c22)) {
    level.var_c17a2f1e340f1c22 = throttle::throttle_initialize("mimic_trap_prop", 1);
  }

  while(true) {
    throttle::throttle_wait_in_queue(level.var_c17a2f1e340f1c22, self);

    if(function_828ba10e528c6aec()) {
      continue;
    }

    activator = self[[var_dee0b274f8baa38a]]();

    if(isDefined(activator)) {
      var_ea8a8c50c7c7f096 = [activator];

      if(self.health > 0) {
        function_cf8c7294325e9516(self, level.var_f9c0de15cbc254d4, 0.05, 8);
      }

      level thread function_b8a2fee812bf9ede(self, var_ea8a8c50c7c7f096);
      self notify(#"hash_e8f698c545592859");
      return;
    }
  }
}

function function_2b026b1a229d8a04() {
  self.var_b4af7a3c497b8c72 = 1;
  self.original_angles = self.angles;

  while(true) {
    result = utility::waittill_any_timeout(2, "death", "stop_shake_tell");

    if(result != "timeout") {
      break;
    }

    function_cf8c7294325e9516(self, 0.75, 0.05, 2);
  }

  if(isDefined(self)) {
    self.angles = self.original_angles;
    self.var_b4af7a3c497b8c72 = undefined;
  }
}

function function_cf8c7294325e9516(var_b1f3dccf5a1b9bb7, total_time, var_4ee6baf1063a4e93, angle) {
  original_angles = var_b1f3dccf5a1b9bb7.angles;
  iterations = total_time / var_4ee6baf1063a4e93;
  var_b46b4b0e9ef4742c = var_b1f3dccf5a1b9bb7.angles[2];
  var_5ab0a355db2f214e = angle;
  playsoundatpos(var_b1f3dccf5a1b9bb7.origin + (0, 0, 50), "evt_mimic_prop_rattle");

  for(i = 0; i < iterations; i++) {
    var_b1f3dccf5a1b9bb7 rotateroll(var_b46b4b0e9ef4742c + var_5ab0a355db2f214e, var_4ee6baf1063a4e93);
    var_5ab0a355db2f214e *= -1;
    wait var_4ee6baf1063a4e93;
  }

  var_b1f3dccf5a1b9bb7.angles = original_angles;
}

function function_b6e1ed9002aaa051(damaged_ent) {
  self endon(#"death");
  self endon(#"hash_e8f698c545592859");
  level endon(#"game_ended");

  if(!isDefined(damaged_ent)) {
    damaged_ent = self;
  }

  damaged_ent.health = self.var_47408019f3d23ca3 ?? 50000;
  damaged_ent setCanDamage(1);
  self.var_a32d8a873fd3ee6c = 0;
  self.var_b823fd976bae9722 = 0;

  while(true) {
    damaged_ent waittill(#"damage", idamage, eattacker);

    if(function_828ba10e528c6aec() || !isPlayer(eattacker)) {
      continue;
    }

    if(gettime() - self.var_b823fd976bae9722 > level.var_83264e2a7e28fd81 * 1000) {
      self.var_a32d8a873fd3ee6c = 0;
    }

    self.var_a32d8a873fd3ee6c += idamage;
    self.var_b823fd976bae9722 = gettime();

    if(self.var_a32d8a873fd3ee6c >= level.var_5f10511273162163) {
      self notify(#"damage_transform");
      function_b8a2fee812bf9ede(self, [eattacker], "damaged");
      break;
    }
  }

  damaged_ent setCanDamage(0);
}

function function_5327a1cc6ff13535(var_3f9dae2e14cef497) {
  self endon(#"death");
  var_3f9dae2e14cef497 endon(#"death");
  level endon(#"game_ended");
  self.health = var_3f9dae2e14cef497.health;
  self setCanDamage(1);

  while(isDefined(self)) {
    self waittill(#"damage", idamage, eattacker);
    var_3f9dae2e14cef497 dodamage(idamage, var_3f9dae2e14cef497.origin, eattacker);
  }
}

function setup_revealed_ai(var_b1f3dccf5a1b9bb7, Mimic) {
  Mimic.var_ccff365714afac79 = gettime();
  params = spawnStruct();
  params.zombie = Mimic;
  Mimic callback::callback("setup_revealed_ai", params);
}

function function_b8a2fee812bf9ede(prop, var_ea8a8c50c7c7f096, var_e67b929c9afaae3b) {
  if(isDefined(prop.var_223dcfafa16bf8d3)) {
    [[prop.var_223dcfafa16bf8d3]](prop);
    prop.var_223dcfafa16bf8d3 = undefined;
  }

  var_a877d7c4fa845011 = spawnStruct();
  var_a877d7c4fa845011.var_ea8a8c50c7c7f096 = var_ea8a8c50c7c7f096;
  var_a877d7c4fa845011.var_e67b929c9afaae3b = var_e67b929c9afaae3b;

  if(isDefined(prop.var_71c219f2ccf139c0)) {
    prop.var_71c219f2ccf139c0 = function_5713d46873b29625(prop.var_71c219f2ccf139c0);

    foreach(entity in prop.var_71c219f2ccf139c0) {
      setup_revealed_ai(prop, entity);
      entity callback::callback("on_entity_revealed", var_a877d7c4fa845011);
      entity namespace_99e0ce5d6ab94216::function_eebb37610fa6d82f();
    }
  } else {
    var_125301da917ada8a = namespace_9d8e359c3b1041e5::getfreeaicount_sharedfunc() > 0;

    if(!var_125301da917ada8a && isDefined(level.var_e040334d54228edf) && [[level.var_e040334d54228edf]]()) {
      var_125301da917ada8a = 1;
    }

    if(var_125301da917ada8a) {
      assert(isDefined(level.var_35b49e9ab3037480));
      var_215a10e5098417ea = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(level.var_35b49e9ab3037480, prop.origin, prop.angles, prop.team);

      if(isDefined(var_215a10e5098417ea)) {
        var_215a10e5098417ea.var_a13bed1ac47e1b2c = prop.var_a13bed1ac47e1b2c;
        var_215a10e5098417ea.no_powerups = prop.no_powerups;
        var_215a10e5098417ea.var_46b1f5d89aec84a9 = prop.var_46b1f5d89aec84a9;
        var_215a10e5098417ea.ignore_enemy_count = prop.ignore_enemy_count;
        var_215a10e5098417ea.var_f895c28d17024434 = prop.var_f895c28d17024434;
        var_215a10e5098417ea.var_50c96a5c56dab386 = prop.var_50c96a5c56dab386;
        var_215a10e5098417ea.var_15598d8e493afe88 = prop.var_15598d8e493afe88;
        var_215a10e5098417ea.var_2dfd8b4c56744f49 = prop.var_2dfd8b4c56744f49;
        function_a4dc66049af27342(var_215a10e5098417ea, prop);
        setup_revealed_ai(prop, var_215a10e5098417ea);
        waitframe();

        if(isDefined(var_215a10e5098417ea)) {
          var_215a10e5098417ea callback::callback("on_entity_revealed", var_a877d7c4fa845011);
          var_215a10e5098417ea namespace_99e0ce5d6ab94216::function_eebb37610fa6d82f();
        }
      }
    } else {
      println("<dev string:x5c>");
    }
  }

  if(!isDefined(prop)) {
    return;
  }

  playFX(utility::getfx("mimic_prop_rattle_fx"), prop.origin + (0, 0, 16));
  prop.var_71c219f2ccf139c0 = undefined;

  if(!isDefined(prop.var_c47c1baf88389769)) {
    prop val::set("mimic_spawn", "hide", 1);
    prop notsolid();
  }

  if(isDefined(prop.navobstacle)) {
    destroynavobstacle(prop.navobstacle);
    prop.navobstacle = undefined;
  }

  if(isDefined(prop.var_75fbfc91c172c98e)) {
    prop.var_75fbfc91c172c98e delete();
    prop.var_75fbfc91c172c98e = undefined;
  }

  if(isDefined(prop.var_34cdd5cda21b2ad1)) {
    prop.var_34cdd5cda21b2ad1 freescriptable();
    prop.var_34cdd5cda21b2ad1 = undefined;
  }
}

function function_a4dc66049af27342(entity, prop) {
  assert(!entity.hidden_in_prop, "<dev string:x84>");

  if(!isDefined(entity.var_82209d06b3fad29d)) {
    entity callback::add(#"on_ai_killed", &function_d9c968f581c5ea5c);
  }

  entity.hidden_in_prop = 1;
  entity.var_b1f3dccf5a1b9bb7 = prop;
  entity.var_abac37e07d347c0e = 1;
  entity.var_82209d06b3fad29d = prop.var_82209d06b3fad29d;

  if(isDefined(prop.var_34cdd5cda21b2ad1)) {
    entity namespace_99e0ce5d6ab94216::function_cb6aaffca1a53fd8();
  }

  entity hide();
  entity setsolid(0);
  entity dontinterpolate();
  entity forceteleport(prop.origin, prop.angles);
  params = spawnStruct();
  params.prop = prop;
  entity callback::callback("on_entity_hidden_in_prop", params);

  if(!isDefined(prop.var_71c219f2ccf139c0)) {
    prop.var_71c219f2ccf139c0 = [];
  }

  prop.var_71c219f2ccf139c0[prop.var_71c219f2ccf139c0.size] = entity;
}

function function_d9c968f581c5ea5c(params) {
  self.var_82209d06b3fad29d = function_5713d46873b29625(self.var_82209d06b3fad29d);

  foreach(prop in self.var_82209d06b3fad29d) {
    if(isDefined(prop.var_8aa77779eb1a5e0b)) {
      [[prop.var_8aa77779eb1a5e0b]]();
    }

    level thread function_c727c09ec08aed83(prop);
  }
}

function function_c727c09ec08aed83(prop, var_44fcb185a56b5356) {
  if(!isDefined(prop)) {
    return;
  }

  level endon(#"game_ended");
  prop endon(#"death");

  if(isDefined(prop.var_71c219f2ccf139c0)) {
    foreach(var_2ffcdb46889d1294 in prop.var_71c219f2ccf139c0) {
      if(isDefined(var_2ffcdb46889d1294)) {
        var_2ffcdb46889d1294 kill();
      }
    }
  }

  level.var_bdaf1d69422ab15b = arrayremove(level.var_bdaf1d69422ab15b, prop);
  level.var_892aaeb168859e42 = arrayremove(level.var_892aaeb168859e42, prop);

  if(isDefined(prop.var_223dcfafa16bf8d3)) {
    [[prop.var_223dcfafa16bf8d3]](prop);
    prop.var_223dcfafa16bf8d3 = undefined;
  }

  prop notify(#"hash_fcfe4302fe1691b6");

  if(isDefined(prop.origin) && (var_44fcb185a56b5356 ?? 1)) {
    playFX(utility::getfx("mimic_prop_spawn_out_fx"), prop.origin);
    playsoundatpos(prop.origin + (0, 0, 16), "evt_mimic_prop_hide");
  }

  if(isDefined(prop.var_c47c1baf88389769)) {
    return;
  }

  wait 0.5;

  if(isDefined(prop.var_75fbfc91c172c98e)) {
    prop.var_75fbfc91c172c98e delete();
    prop.var_75fbfc91c172c98e = undefined;
  }

  if(isDefined(prop.var_34cdd5cda21b2ad1)) {
    prop.var_34cdd5cda21b2ad1 freescriptable();
    prop.var_34cdd5cda21b2ad1 = undefined;
  }

  if(isDefined(prop.navobstacle)) {
    destroynavobstacle(prop.navobstacle);
    prop.navobstacle = undefined;
  }

  if(isDefined(prop)) {
    prop delete();
  }
}

function function_fc9d2a064d586b7() {
  foreach(prop in level.var_bdaf1d69422ab15b) {
    if(isDefined(prop)) {
      level thread function_c727c09ec08aed83(prop);
    }
  }
}

function function_e38030e0f56f312b(type, handler, var_b1b868a4e6037838) {
  if(!isDefined(level.var_b45db6e1ed3b4f06)) {
    level.var_b45db6e1ed3b4f06 = [];
  }

  if(isDefined(level.var_b45db6e1ed3b4f06[type])) {
    return;
  }

  struct = spawnStruct();
  struct.handler = handler;
  struct.var_b1b868a4e6037838 = var_b1b868a4e6037838;
  level.var_b45db6e1ed3b4f06[type] = struct;
}

function function_931cd02a834f49f7(var_10ceb6b70c29c3b9) {
  interact = var_10ceb6b70c29c3b9.interact;
  interact.prop = var_10ceb6b70c29c3b9;
  var_10ceb6b70c29c3b9.var_9333a5670fd3babd = interact.var_d8e3b07237845727;
  var_10ceb6b70c29c3b9.var_223dcfafa16bf8d3 = &function_2947dfeb91923ede;
  interact.var_d8e3b07237845727 = [ &function_fec68422ee004bce];
  var_10ceb6b70c29c3b9 thread function_e013da446f4ffdbf();
  return [var_10ceb6b70c29c3b9, &function_64b8af163c5e9433];
}

function function_fd46d381d3c3c5bf(var_e90b611bc05b4adf) {
  if(!isDefined(var_e90b611bc05b4adf)) {
    return;
  }

  var_b1f3dccf5a1b9bb7 = var_e90b611bc05b4adf.prop;
  var_b1f3dccf5a1b9bb7.spawn_loc = var_e90b611bc05b4adf;
  var_b1f3dccf5a1b9bb7.var_47408019f3d23ca3 = 5;
  var_b1f3dccf5a1b9bb7.var_223dcfafa16bf8d3 = &function_2947dfeb91923ede;
  return [var_b1f3dccf5a1b9bb7, &function_64b8af163c5e9433];
}

function function_6fd93ef4b4edf515(var_b35e2b2169def6fa) {
  if(!isDefined(var_b35e2b2169def6fa)) {
    return;
  }

  var_b1f3dccf5a1b9bb7 = var_b35e2b2169def6fa.prop;
  var_b1f3dccf5a1b9bb7.var_dcf8cc4067ac1c74 = 1;
  var_b1f3dccf5a1b9bb7.spawn_loc = var_b35e2b2169def6fa;
  var_b1f3dccf5a1b9bb7.var_fd99bc493499553c = 1;
  var_b1f3dccf5a1b9bb7.var_ac1d8531c74a2d17 = 1;
  var_b1f3dccf5a1b9bb7.var_223dcfafa16bf8d3 = &function_335a153963e215ec;
  return [var_b1f3dccf5a1b9bb7, &function_64b8af163c5e9433];
}

function function_69fb7131b3e13b83(params) {
  self notify(#"mimic_prop_activated", params.attacker);
}

function function_fec68422ee004bce(player) {
  self.prop notify(#"mimic_prop_activated", player);
}

function function_f363e1407f99a1e0(var_5a5626a7d4b2feb) {
  self.var_dcf8cc4067ac1c74 = 0;
  self notify(#"mimic_prop_activated", var_5a5626a7d4b2feb);
}

function function_64b8af163c5e9433(params) {
  self waittill(#"mimic_prop_activated", activator);
  return activator;
}

function function_2947dfeb91923ede(var_b1f3dccf5a1b9bb7) {
  if(!isDefined(var_b1f3dccf5a1b9bb7.interact)) {
    return;
  }

  level thread function_c47923c394858937(var_b1f3dccf5a1b9bb7.interact, var_b1f3dccf5a1b9bb7);
}

function function_c47923c394858937(interact, prop) {
  level endon(#"game_ended");
  interact endon(#"death");
  interact val::set("mimic_lure_transform", "hide", 1);
  interact notsolid();
  interact connectpaths();
  prop waittill(#"hash_fcfe4302fe1691b6");
  interact val::reset("mimic_lure_transform", "hide");
  interact solid();
  interact disconnectPaths();
  interact.var_d8e3b07237845727 = prop.var_9333a5670fd3babd;
  interact.prop = undefined;
}

function function_4562257262b19ce9(item, part, state, player, autouse, usestring) {
  if(item.var_cdeb92ae9532be09 && !item.var_cdeb92ae9532be09.mimic_spawned) {
    item.var_cdeb92ae9532be09 notify(#"damage_transform");
    item.var_cdeb92ae9532be09.mimic_spawned = 1;
    function_b8a2fee812bf9ede(item.var_cdeb92ae9532be09, [player], "used");
  }
}

function function_335a153963e215ec(var_cf844282bb11d5ba) {
  level thread function_b8d53a2ac79cbad7(var_cf844282bb11d5ba, 5);
}

function function_b8d53a2ac79cbad7(vehicle, var_6f3336e642e405d8) {
  level endon(#"game_ended");
  vehicle val::set("mimic_lure_transform", "hide", 1);
  vehicle notsolid();
  wait var_6f3336e642e405d8;

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle val::reset("mimic_lure_transform", "hide");
  vehicle solid();
}

function function_e663d7f5627a4977() {
  foreach(prop in level.var_892aaeb168859e42) {
    if(!isDefined(prop) || prop val::get("hide")) {
      continue;
    }

    level thread function_b8a2fee812bf9ede(prop, level.players);
    prop notify(#"hash_e8f698c545592859");
  }
}

function function_e013da446f4ffdbf() {
  level endon(#"game_ended");
  self endon(#"mimic_prop_activated");
  self endon(#"hash_fcfe4302fe1691b6");
  wait 60;

  while(true) {
    activator = self.interact function_284333c6441018ff();

    if(isDefined(activator)) {
      self notify(#"mimic_prop_activated", activator);
      return;
    }

    wait 1;
  }
}

function function_92a855af75563ed() {
  devgui::function_9082edeb5db93280("<dev string:xa2>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xbe>", "<dev string:xce>", &function_f46f75103b60c186, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xde>", "<dev string:xf1>", &function_64d132d13bc9b2f1, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x104>", "<dev string:x11c>", &function_d1be7edce7824210, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x134>", "<dev string:x150>", &function_6d34b0171cda05c0, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x16f>", "<dev string:x18d>", &function_d8f2aeae9264be9b, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ae>", "<dev string:x1bf>", &function_2e2535176290bf58);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d0>", "<dev string:x1f1>", &function_dd9195d8809d716);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x20c>", "<dev string:x227>", &function_1b7b43e451007ce7, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x23b>", "<dev string:x255>", &function_32b4a8ec9578da84, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x268>", "<dev string:x28f>", &function_37d468e13efe1896);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2b1>", "<dev string:x2c3>", &function_6144175fbc502e58);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2d6>", "<dev string:x2e9>", &function_fc9d2a064d586b7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2fc>", "<dev string:x311>", &function_e663d7f5627a4977);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x326>", "<dev string:x343>", &function_570ad6681426cbb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x355>", "<dev string:x367>", &function_24af61585a59ba85);
  devgui::function_cd4e263c1f3018ae("<dev string:x379>", "<dev string:x397>", &function_ea19cc8c0094753a);
  devgui::function_cd4e263c1f3018ae("<dev string:x3bc>", "<dev string:x3d7>", &function_ea19cc8c0094753a);
  devgui::function_77df7fe7dd273e10();
  level thread function_e3699bbf777cfbc5();
}

function function_e3699bbf777cfbc5() {
  level endon(#"game_ended");
  var_b0dd18e3624806d7 = [];

  foreach(point in level.var_8ab41ebe366796e5) {
    if(isDefined(point.scriptbundlename) && !arraycontains(var_b0dd18e3624806d7, point.scriptbundlename)) {
      var_b0dd18e3624806d7[var_b0dd18e3624806d7.size] = point.scriptbundlename;
    }
  }

  if(!var_b0dd18e3624806d7.size) {
    return;
  }

  devgui::function_9082edeb5db93280("<dev string:x403>");

  foreach(name in var_b0dd18e3624806d7) {
    devgui::function_cd4e263c1f3018ae(name, "<dev string:x429>" + name, &function_a95903e9a1affcc);
  }

  devgui::function_77df7fe7dd273e10();
}

function function_a95903e9a1affcc(params) {
  level.var_e7915e436bf5443d = params[0];
}

function function_ea19cc8c0094753a(params) {
  dvar_name = hashcat(@ "scr_", params[0]);
  dvar_value = getdvarint(dvar_name, 0);
  setDvar(dvar_name, !dvar_value);
}

function function_f46f75103b60c186() {
  while(true) {
    foreach(var_b1f3dccf5a1b9bb7 in level.var_892aaeb168859e42) {
      if(!isDefined(var_b1f3dccf5a1b9bb7)) {
        continue;
      }

      color = var_b1f3dccf5a1b9bb7.var_39ce2fee55797172 ? (1, 0, 0) : (1, 1, 0);
      debugstar(var_b1f3dccf5a1b9bb7.origin, color, 1);
      line(var_b1f3dccf5a1b9bb7.origin, var_b1f3dccf5a1b9bb7.origin + (0, 0, 900), color);

      if(var_b1f3dccf5a1b9bb7.var_39ce2fee55797172) {
        print3d(var_b1f3dccf5a1b9bb7.origin + (0, 0, 48), "<dev string:x43e>", color);
      }
    }

    waitframe();
  }
}

function function_64d132d13bc9b2f1() {
  while(true) {
    foreach(prop in level.var_bdaf1d69422ab15b) {
      if(!isDefined(prop) || prop.var_d6a2fad27c79931c) {
        continue;
      }

      debugstar(prop.origin, (0, 1, 0), 1);
    }

    waitframe();
  }
}

function function_365ed20c8ad262b8() {
  waitframe();
  player = level.players[0];
  direction = player getplayerangles();
  direction_vec = anglesToForward(direction);
  eye = player getEye();
  scale = 2000;
  direction_vec = (direction_vec[0] * scale, direction_vec[1] * scale, direction_vec[2] * scale);
  endposition = physicstrace(eye, eye + direction_vec);
  return endposition;
}

function function_2e2535176290bf58() {
  position = function_365ed20c8ad262b8();
  spawn_points = function_8939c433088c0f10(position, 5);

  if(!spawn_points.size) {
    return;
  }

  function_93a8605debe833a4(spawn_points, undefined, undefined, level.var_e7915e436bf5443d);
}

function function_1b7b43e451007ce7() {
  spawn_points = utility::getStructArray("<dev string:x445>", "<dev string:x459>");
  var_b96faf236c011b52 = [];

  foreach(point in spawn_points) {
    if(distancesquared(point.origin, level.players[0].origin) <= squared(7000)) {
      var_b96faf236c011b52[var_b96faf236c011b52.size] = point;
      function_93a8605debe833a4([point], undefined, undefined, point.proplist);
    }
  }

  while(true) {
    foreach(point in var_b96faf236c011b52) {
      if(!isDefined(point)) {
        continue;
      }

      color = point.var_39ce2fee55797172 ? (1, 0, 0) : (1, 1, 0);
      debugstar(point.origin, color, 1);
      line(point.origin, point.origin + (0, 0, 900), color);
    }

    waitframe();
  }
}

function function_32b4a8ec9578da84() {
  spawn_points = utility::getStructArray("<dev string:x445>", "<dev string:x459>");
  var_b96faf236c011b52 = [];

  foreach(point in spawn_points) {
    if(distancesquared(point.origin, level.players[0].origin) <= squared(7000)) {
      var_b96faf236c011b52[var_b96faf236c011b52.size] = point;
    }
  }

  while(true) {
    foreach(point in var_b96faf236c011b52) {
      if(!isDefined(point)) {
        continue;
      }

      color = point.var_39ce2fee55797172 ? (1, 0, 0) : (1, 1, 0);
      debugstar(point.origin, color, 1);
      line(point.origin, point.origin + (0, 0, 900), color);
    }

    waitframe();
  }
}

function function_dd9195d8809d716() {
  position = function_365ed20c8ad262b8();
  function_c6b4aadecefb2d63(position, undefined, undefined, 3);
}

function function_37d468e13efe1896() {
  position = function_365ed20c8ad262b8();
  function_c6b4aadecefb2d63(position, undefined, undefined, 1);
}

function function_6144175fbc502e58() {
  Mimic = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x46b>");

  if(!isDefined(Mimic)) {
    Mimic = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x478>");
  }

  if(isDefined(Mimic)) {
    Mimic function_786bb6aa1b76c7ee("<dev string:x489>", 1);
  }
}

function function_24af61585a59ba85() {
  Mimic = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x46b>");

  if(!isDefined(Mimic)) {
    Mimic = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x478>");
  }

  if(isDefined(Mimic)) {
    Mimic function_786bb6aa1b76c7ee("<dev string:x495>", 1);
  }
}

function function_d1be7edce7824210() {
  while(true) {
    foreach(point in level.var_8ab41ebe366796e5) {
      debugstar(point.origin, (1, 0, 0), 20);
    }

    wait 1;
  }
}

function function_6d34b0171cda05c0() {
  while(true) {
    foreach(point in level.var_8ab41ebe366796e5) {
      if(isDefined(point.var_c47c1baf88389769)) {
        debugstar(point.origin, (0, 1, 0), 100);
        line(point.origin, point.origin + (0, 0, 64), (0, 1, 0), 1, 0, 100);
      }
    }

    wait 4;
  }
}

function function_d8f2aeae9264be9b() {
  while(true) {
    foreach(point in level.var_8ab41ebe366796e5) {
      if(!isDefined(point.var_c47c1baf88389769)) {
        debugstar(point.origin, (0, 0, 1), 100);
        line(point.origin, point.origin + (0, 0, 64), (0, 0, 1), 1, 0, 100);
      }
    }

    wait 4;
  }
}

function function_570ad6681426cbb() {
  position = function_365ed20c8ad262b8();
  var_b019719ed237b270 = function_fa5388c8c0ccfc3c();

  if(!var_b019719ed237b270.size) {
    return;
  }

  var_a2621f468b05d4c3 = function_47c86977a18df38b(var_b019719ed237b270, position);
  function_93a8605debe833a4([var_a2621f468b05d4c3]);
}

function function_1f719c8b9873536c() {
  var_864032e43e9729ed = function_fa5388c8c0ccfc3c();
  var_864032e43e9729ed = arraycombine(level.var_8ab41ebe366796e5, var_864032e43e9729ed);
  waitframe();

  while(true) {
    position = function_365ed20c8ad262b8();
    debugstar(position, (0, 1, 1), 100);
    spawn_points = sortbydistance(var_864032e43e9729ed, position);

    foreach(point in spawn_points) {
      info = function_1c6f12f884972a97(point);
      function_6c70ed35debb3997(info);
    }

    wait 5;
  }
}

function private function_1c6f12f884972a97(point) {
  if(isDefined(point.var_c47c1baf88389769)) {
    switch (point.var_c47c1baf88389769) {
      case 0:
        var_98e2761316de945 = point.trigger.scriptmodel ?? point.scriptmodel;
        point = var_98e2761316de945 ?? point;
        break;
      case 1:
        if(isDefined(point.targetname) && point.targetname == "<dev string:x4a4>") {
          point = point.machine;
        }

        break;
      default:
        break;
    }

    new_origin = point.origin;
  } else {
    new_origin = utility::groundpos(point.origin, 15);
  }

  var_a5267b17515d2852 = spawnStruct();
  var_a5267b17515d2852.origin = new_origin;
  var_a5267b17515d2852.angles = point.angles;
  var_a5267b17515d2852.var_e6abb0cddd3d31d2 = [];
  var_96df850e9408366d = "<dev string:x4b3>";
  return var_a5267b17515d2852;
}

function private function_6c70ed35debb3997(var_a5267b17515d2852) {
  foreach(var_e6abb0cddd3d31d2 in var_a5267b17515d2852.var_e6abb0cddd3d31d2) {
    color = var_e6abb0cddd3d31d2.passed ? (0, 1, 0) : (1, 0, 0);
    debugstar(var_e6abb0cddd3d31d2.var_698cbdd6bed807e, color, 100);
    line(var_e6abb0cddd3d31d2.var_698cbdd6bed807e, var_e6abb0cddd3d31d2.var_c00da0f80c2231b, color, 1, 0, 100);
    line(var_e6abb0cddd3d31d2.var_75f155d51d27a992, var_e6abb0cddd3d31d2.var_698cbdd6bed807e, (1, 0, 1), 1, 0, 100);
  }
}

# /