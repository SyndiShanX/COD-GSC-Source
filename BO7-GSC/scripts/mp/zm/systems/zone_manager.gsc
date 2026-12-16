/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zone_manager.gsc
**************************************************/

#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace zone_manager;

function function_a30464771b9f315f() {
  assert(!isDefined(level.zone_manager));

  if(isDefined(level.zone_manager)) {
    return;
  }

  level.zone_manager = spawnStruct();
  level.zone_manager.defs = [];
  level.zone_manager.inited_defs = [];
  level.zone_manager.var_c2b25c4cfb493fa2 = [];
  level.zone_manager.var_8750a8c66c5a09f6 = [];
  level.zone_manager.var_4e4113f09dd2c10d = 0;
  level.zone_manager.var_cdb431a582f4294e = [];
  level.zone_manager.var_5ce564f2ea13b447 = [];
  level.zone_manager.var_c53b20109b95d87 = [];
  utility::flag_init("zone_manager_dirty");
  utility::flag_init("zone_setup_finished");
  utility::flag_init("zone_distance_dirty");
  utility::flag_set("zone_distance_dirty");
  utility::registersharedfunc(#"zombie", #"hash_bad01cbc996e3dba", &function_65305a611c6226d9);
  utility::registersharedfunc(#"zombie", #"hash_907ea089ee1bd681", &function_427ae6b3bc10b5ac);
  utility::registersharedfunc(#"ai", #"hash_97eb718c4db95479", &function_895c1f0819999b60);
  level thread function_8d330580ebdd0fc2();
  level thread function_75849c81b2418f9b();
  level thread function_55449e31c0dd4d10();
  level thread function_5ea4dd7b73af9224();

  if(getdvarint(@ "hash_bc1092147c4d9a8", 0)) {
    function_564052852d6c99cd(1);
  }

  level thread function_a3ec39664f473fc7();
  level thread function_59494c8b5d650b5d();
}

function function_10ed552162ebaaef(zone_name) {
  if(!isDefined(level.zone_manager)) {
    println("<dev string:x24>");
    return;
  }

  assert(!isDefined(level.zone_manager.zone_setup_finished));
  level endon(#"game_ended");
  utility::flag_wait("zone_manager_cache_ready");
  zone_struct = level.zone_manager.defs[zone_name];

  if(!isDefined(zone_struct)) {
    println("<dev string:x76>" + zone_name);
    return;
  }

  if(isDefined(function_14488b22d0abde53(zone_name))) {
    return;
  }

  debug_print("<dev string:xcd>" + zone_name);

  zone_struct.is_enabled = 0;
  zone_struct.is_active = 0;
  zone_struct.var_c96b1c3cfbbd6aac = [];
  zone_struct.var_25e3af9cc8ce28c7 = [];
  zone_struct.volumes = function_c58792cdb0f3d1ce(zone_struct);
  zone_struct.nodes = function_dcbeb6582c5d32d4(zone_struct);
  zone_struct.aabb = get_aabb(zone_struct);
  zone_struct.occupants = [];
  zone_struct.display_name = undefined;
  zone_struct.zone_name = zone_name;
  level.zone_manager.inited_defs[zone_name] = zone_struct;

  foreach(volume in zone_struct.volumes) {
    level.zone_manager.var_c2b25c4cfb493fa2[level.zone_manager.var_c2b25c4cfb493fa2.size] = volume;
    volume.zone_struct = zone_struct;
  }
}

function zone_setup_finished() {
  assert(isDefined(level.zone_manager));
  utility::flag_set("zone_setup_finished");
  level callback::callback("zone_setup_finished");
  level function_85329920af35b57b();
  level function_2eea6ffa2b383048(1);
  level.zone_manager.zone_setup_finished = 1;
}

function function_beb7a83eecf1f137(var_ee5abc38cd1527be, var_aa70686bac20149, var_46f1327fcd04fb1e, var_b3288c4e891960fd, var_fc469bc3c700cb92) {
  assert(isDefined(level.zone_manager));
  assert(isDefined(var_ee5abc38cd1527be));
  assert(isDefined(var_aa70686bac20149));
  function_10ed552162ebaaef(var_ee5abc38cd1527be);
  function_10ed552162ebaaef(var_aa70686bac20149);
  function_7fdd42f2dc036192(var_ee5abc38cd1527be, var_aa70686bac20149, var_46f1327fcd04fb1e, var_b3288c4e891960fd);

  if(!var_fc469bc3c700cb92) {
    function_7fdd42f2dc036192(var_aa70686bac20149, var_ee5abc38cd1527be, var_46f1327fcd04fb1e, var_b3288c4e891960fd);
  }
}

function function_7fdd42f2dc036192(var_e9d4775d5eb7bc3c, var_f1d3ca407df86e3b, var_46f1327fcd04fb1e, var_b3288c4e891960fd) {
  assert(isDefined(level.zone_manager));
  var_a782b66a0c343f1e = function_14488b22d0abde53(var_e9d4775d5eb7bc3c);
  var_81e11197aaa4a631 = function_14488b22d0abde53(var_f1d3ca407df86e3b);
  var_f5c731991ef57255 = undefined;

  if(!(isDefined(var_a782b66a0c343f1e) && isDefined(var_81e11197aaa4a631))) {
    return;
  }

  assert(!isDefined(var_a782b66a0c343f1e.var_c96b1c3cfbbd6aac[var_f1d3ca407df86e3b]), "<dev string:xda>" + var_e9d4775d5eb7bc3c + "<dev string:xfc>" + var_f1d3ca407df86e3b + "<dev string:x104>");
  var_f5c731991ef57255 = spawnStruct();
  var_f5c731991ef57255.var_3f0f2395ff496746 = 0;
  var_f5c731991ef57255.var_46f1327fcd04fb1e = var_46f1327fcd04fb1e;
  var_f5c731991ef57255.var_b3288c4e891960fd = var_b3288c4e891960fd;
  var_a782b66a0c343f1e.var_c96b1c3cfbbd6aac[var_f1d3ca407df86e3b] = var_f5c731991ef57255;

  if(var_46f1327fcd04fb1e) {
    utility::flag_init(var_46f1327fcd04fb1e);
  }

  level.zone_manager thread function_2f6b1cac17447b93(var_a782b66a0c343f1e, var_81e11197aaa4a631, var_f5c731991ef57255);
}

function function_b59ce32b3b1a7b17(zone_name, enabled) {
  assert(isDefined(level.zone_manager));
  zone_struct = function_14488b22d0abde53(zone_name);

  if(!isDefined(zone_struct)) {
    debug_print("<dev string:x121>" + zone_name);

    return;
  }

  if(zone_struct.is_enabled == enabled) {
    return;
  }

  zone_struct.is_enabled = enabled;

  if(enabled) {
    level utility::flag_set(zone_name + "_enabled");

    if(isDefined(zone_struct.var_20f188d5bc4e8e30)) {
      level utility::flag_set(zone_struct.var_20f188d5bc4e8e30);
    }
  } else {
    level utility::flag_set(zone_name + "_disabled");
  }

  function_fc479cad41a1ae1d();
  zone_struct notify(#"zone_enable_changed", enabled);
  params = spawnStruct();
  params.zone_name = zone_name;
  params.zone_struct = zone_struct;
  params.enabled = enabled;
  callback::callback("zone_enable_changed", params);

  if(enabled) {
    foreach(var_a303f68416beb396, adjacent in zone_struct.var_c96b1c3cfbbd6aac) {
      if(adjacent.var_b3288c4e891960fd && !adjacent.is_enabled) {
        function_b59ce32b3b1a7b17(var_a303f68416beb396, 1);
      }
    }
  }

  level thread function_2eea6ffa2b383048();
}

function function_215a1f8a5989e55f(zone_name) {
  assert(isDefined(level.zone_manager));
  zone_struct = function_14488b22d0abde53(zone_name);

  if(!isDefined(zone_struct)) {
    debug_print("<dev string:x152>" + zone_name);

    return;
  }

  return zone_struct.is_enabled;
}

function function_f9e008bb6267b256(substr) {
  assert(isDefined(level.zone_manager));
  var_aa6a7d050293c5f2 = [];

  foreach(zone_name, zone_struct in level.zone_manager.inited_defs) {
    if(issubstr(zone_name, substr) && zone_struct.is_enabled) {
      function_b59ce32b3b1a7b17(zone_name, 0);
      var_aa6a7d050293c5f2[var_aa6a7d050293c5f2.size] = zone_name;
    }
  }

  return var_aa6a7d050293c5f2;
}

function function_c914e154f3c52b6c(zone_name, active) {
  assert(isDefined(level.zone_manager));
  zone_struct = function_14488b22d0abde53(zone_name);

  if(!isDefined(zone_struct)) {
    debug_print("<dev string:x187>" + zone_name);

    return;
  }

  if(zone_struct.is_active == active) {
    return;
  }

  zone_struct.is_active = active;

  if(active) {
    level utility::flag_set(zone_name + "_active");

    if(isDefined(zone_struct.var_aee8766760082165)) {
      level utility::flag_set(zone_struct.var_aee8766760082165);
    }
  } else {
    level utility::flag_clear(zone_name + "_active");

    if(isDefined(zone_struct.var_aee8766760082165)) {
      level utility::flag_clear(zone_struct.var_aee8766760082165);
    }
  }

  zone_struct notify(#"zone_active_changed", active);
  params = spawnStruct();
  params.zone_name = zone_name;
  params.zone_struct = zone_struct;
  params.active = active;
  callback::callback("zone_active_changed", params);
}

function function_14488b22d0abde53(zone_name) {
  assert(isDefined(level.zone_manager));

  if(!isDefined(zone_name)) {
    return;
  }

  return level.zone_manager.inited_defs[zone_name];
}

function function_2bcd755aabfd3cad(zone_struct) {
  assert(isDefined(zone_struct));

  if(!isDefined(zone_struct.script_zone_name)) {
    return;
  }

  return zone_struct.script_zone_name;
}

function function_9fa10720d3e689e4() {
  assert(isDefined(level.zone_manager));
  return level.zone_manager.inited_defs;
}

function function_3a8bdac72d732eda() {
  assert(isDefined(level.zone_manager));
  utility::flag_wait("zone_manager_cache_ready");
  return level.zone_manager.defs;
}

function function_837775e52b9d5825() {
  assert(isDefined(level.zone_manager));
  utility::flag_waitopen("zone_manager_dirty");
  active_zones = [];

  foreach(zone_struct in level.zone_manager.inited_defs) {
    if(zone_struct.is_active) {
      active_zones[active_zones.size] = zone_struct;
    }
  }

  return active_zones;
}

function function_31e3d31ce876498() {
  assert(isDefined(level.zone_manager));
  utility::flag_waitopen("zone_manager_dirty");
  var_140448c0deb90e2f = [];

  foreach(zone_struct in level.zone_manager.inited_defs) {
    if(zone_struct.is_enabled) {
      var_140448c0deb90e2f[var_140448c0deb90e2f.size] = zone_struct;
    }
  }

  return var_140448c0deb90e2f;
}

function get_current_zone(force_update, var_28845163f85d3406) {
  assert(isDefined(level.zone_manager));
  var_42a7ddfc1db8c6e2 = 4;
  var_28845163f85d3406 = istrue(var_28845163f85d3406);

  if(isPlayer(self) && !isDefined(self.var_511369c75f53601c)) {
    thread function_511369c75f53601c();
  }

  if(force_update) {
    function_d56015837b54740c(1, var_28845163f85d3406);
  } else if(!isDefined(self.var_e596d52df0e4ad4)) {
    function_d56015837b54740c(0, var_28845163f85d3406);
  } else if(self.var_e596d52df0e4ad4.var_71926f64e81b08dd < level.zone_manager.var_4e4113f09dd2c10d) {
    function_d56015837b54740c(1, var_28845163f85d3406);
  } else if(distancesquared(self.var_e596d52df0e4ad4.valid_pos, self.origin) > var_42a7ddfc1db8c6e2) {
    function_d56015837b54740c(0, var_28845163f85d3406);
  } else if(self.var_e596d52df0e4ad4.var_28845163f85d3406 != var_28845163f85d3406) {
    function_d56015837b54740c(0, var_28845163f85d3406);
  }

  if(!isDefined(self.var_e596d52df0e4ad4)) {
    return;
  }

  return self.var_e596d52df0e4ad4.zone_struct;
}

function function_9be530aafa9bf229(var_8dd0773a9a4ef6a9, var_7cee52120d1f014d) {
  var_c96b1c3cfbbd6aac = [];

  foreach(zone_name, var_f5c731991ef57255 in self.var_c96b1c3cfbbd6aac) {
    zone_struct = function_14488b22d0abde53(zone_name);

    if(isDefined(zone_struct) && (!var_8dd0773a9a4ef6a9 || zone_struct.is_enabled) && (!var_7cee52120d1f014d || var_f5c731991ef57255.var_3f0f2395ff496746)) {
      var_c96b1c3cfbbd6aac[var_c96b1c3cfbbd6aac.size] = zone_struct;
    }
  }

  return var_c96b1c3cfbbd6aac;
}

function function_91bf10cdf9f58492(zone_name) {
  assert(isDefined(level.zone_manager));
  zone_struct = function_14488b22d0abde53(zone_name);
  return zone_struct.occupants ?? [];
}

function function_d4fdae6556d1e5be(var_81d8670dac808c64) {
  assert(isDefined(level.zone_manager));
  occupants = [];

  foreach(zone in level.zone_manager.defs) {
    if(zone.display_name == var_81d8670dac808c64) {
      occupants = arraycombine(occupants, zone.occupants);
    }
  }

  return occupants;
}

function function_f6f925c185a652c(ent) {
  assert(isDefined(level.zone_manager));
  zone_info = ent get_current_zone();
  occupants = function_91bf10cdf9f58492(zone_info.script_zone_name);
  var_4d5b23254c377e5f = zone_info function_9be530aafa9bf229();

  foreach(zone_struct in var_4d5b23254c377e5f) {
    occupants = arraycombineunique(occupants, function_91bf10cdf9f58492(zone_struct.script_zone_name));
  }

  occupants = arraycombineunique(occupants, function_d4fdae6556d1e5be(zone_info.display_name));
  return occupants;
}

function function_9dd25e9fb0ecd45b(zone_name) {
  assert(isDefined(level.zone_manager));
  var_494e0a8e02253114 = level.zone_manager.var_c53b20109b95d87[zone_name];
  current_zone = function_14488b22d0abde53(zone_name);

  if(!isDefined(var_494e0a8e02253114)) {
    min_dist = 99999;
    var_a2dbf16edca3f091 = [];

    foreach(index, var_de435e467b3e2b2e in level.zone_manager.var_c53b20109b95d87) {
      var_a8cf77dd949b0fc5 = function_e9748e0b8c2accd(current_zone.zone_name, index);

      if(var_a8cf77dd949b0fc5 < min_dist) {
        min_dist = var_a8cf77dd949b0fc5;
        var_a2dbf16edca3f091 = var_de435e467b3e2b2e;
      }
    }

    if(min_dist < 99999) {
      return var_a2dbf16edca3f091;
    }

    return [];
  }

  return var_494e0a8e02253114;
}

function private function_85329920af35b57b() {
  var_cfdcb332178e0755 = function_3a8bdac72d732eda();

  foreach(zone in var_cfdcb332178e0755) {
    level.zone_manager.var_5ce564f2ea13b447[zone.zone_name] = [];
    level.zone_manager.var_5ce564f2ea13b447[zone.zone_name][zone.zone_name] = 0;

    foreach(other_zone in var_cfdcb332178e0755) {
      level.zone_manager.var_5ce564f2ea13b447[zone.zone_name][other_zone.zone_name] = 99999;
    }

    var_c96b1c3cfbbd6aac = zone function_9be530aafa9bf229(1, 1);

    foreach(var_1211cf94fc6a6c76 in var_c96b1c3cfbbd6aac) {
      level.zone_manager.var_5ce564f2ea13b447[zone.zone_name][var_1211cf94fc6a6c76.zone_name] = 1;
    }
  }
}

function function_2eea6ffa2b383048(force_update) {
  self notify(#"hash_a4898a147427e961");
  self endon(#"hash_a4898a147427e961");
  level endon(#"game_ended");
  utility::flag_set("zone_distance_dirty");

  if(!force_update) {
    waittillframeend();
  }

  if(!isDefined(level.zone_manager.var_746ac0cd4ecbbb78)) {
    level.zone_manager.var_746ac0cd4ecbbb78 = 0;
  }

  var_cfdcb332178e0755 = function_3a8bdac72d732eda();
  queue = utility::queue_create(var_cfdcb332178e0755.size);

  foreach(var_af8d04b6a240bef7 in var_cfdcb332178e0755) {
    level.zone_manager.var_746ac0cd4ecbbb78++;
    var_746ac0cd4ecbbb78 = level.zone_manager.var_746ac0cd4ecbbb78;
    var_af8d04b6a240bef7.var_746ac0cd4ecbbb78 = var_746ac0cd4ecbbb78;
    level.zone_manager.var_5ce564f2ea13b447[var_af8d04b6a240bef7.zone_name][var_af8d04b6a240bef7.zone_name] = 0;
    utility::queue_enqueue(queue, var_af8d04b6a240bef7);

    while(utility::queue_size(queue) > 0) {
      var_99f358e34ec106fd = utility::queue_peek(queue);
      curr_dist = level.zone_manager.var_5ce564f2ea13b447[var_af8d04b6a240bef7.zone_name][var_99f358e34ec106fd.zone_name];
      queue = utility::function_6aa5e41ca11dd304(queue);
      var_c96b1c3cfbbd6aac = var_99f358e34ec106fd function_9be530aafa9bf229(1, 1);

      foreach(var_1211cf94fc6a6c76 in var_c96b1c3cfbbd6aac) {
        if(var_1211cf94fc6a6c76.var_746ac0cd4ecbbb78 != var_746ac0cd4ecbbb78) {
          var_1211cf94fc6a6c76.var_746ac0cd4ecbbb78 = var_746ac0cd4ecbbb78;
          var_de620d7f264675a0 = curr_dist + 1;
          level.zone_manager.var_5ce564f2ea13b447[var_af8d04b6a240bef7.zone_name][var_1211cf94fc6a6c76.zone_name] = var_de620d7f264675a0;
          utility::queue_enqueue(queue, var_1211cf94fc6a6c76);
        }
      }
    }

    if(!force_update) {
      waitframe();
    }
  }

  utility::flag_clear("zone_distance_dirty");
}

function function_3ff6878b2e7f0b5(var_3c85708e694a32b2) {
  assert(isDefined(level.zone_manager));
  zone_struct = var_3c85708e694a32b2;

  if(isstring(var_3c85708e694a32b2)) {
    zone_struct = function_14488b22d0abde53(var_3c85708e694a32b2);
  }

  return zone_struct.script_label == "water";
}

function function_9058d1a09243c6d1(var_3c85708e694a32b2, entity) {
  assert(isDefined(level.zone_manager));

  if(!isDefined(entity)) {
    entity = self;
  }

  zone_struct = var_3c85708e694a32b2;

  if(isstring(var_3c85708e694a32b2)) {
    zone_struct = function_14488b22d0abde53(var_3c85708e694a32b2);
  }

  if(isDefined(zone_struct.aabb) && function_c7ccf4e90d4acbfd(entity, zone_struct.aabb) && entity getistouchingentities(zone_struct.volumes).size) {
    return true;
  }

  foreach(noent_volume in zone_struct.var_55e1e88cc5196602 ?? []) {
    if(entity istouching(noent_volume)) {
      return true;
    }
  }

  if(!isDefined(entity)) {
    return false;
  }

  var_693363986810ef2c = entity.last_valid_position ?? entity.origin;
  var_ebf5adb85ab05c49 = function_ac62281be3d43322(var_693363986810ef2c, entity);

  if(var_ebf5adb85ab05c49 === zone_struct.zone_name) {
    return true;
  }

  return false;
}

function function_984e2bf699c3c42a(var_3c85708e694a32b2, noent_volume) {
  assert(isDefined(level.zone_manager));

  if(!isDefined(entity)) {
    entity = self;
  }

  zone_struct = var_3c85708e694a32b2;

  if(isstring(var_3c85708e694a32b2)) {
    zone_struct = function_14488b22d0abde53(var_3c85708e694a32b2);
  }

  noent_volume.zone_struct = zone_struct;

  if(!isDefined(zone_struct.var_55e1e88cc5196602)) {
    zone_struct.var_55e1e88cc5196602 = [];
  }

  zone_struct.var_55e1e88cc5196602[zone_struct.var_55e1e88cc5196602.size] = noent_volume;
  level.zone_manager.var_8750a8c66c5a09f6[level.zone_manager.var_8750a8c66c5a09f6.size] = noent_volume;
}

function function_894561947a9b3e44(origin, var_3c85708e694a32b2) {
  assert(isDefined(level.zone_manager));

  if(!isDefined(origin)) {
    return;
  }

  if(!isDefined(level.zone_manager.var_44c70a7b3edb09f8)) {
    level.zone_manager.var_44c70a7b3edb09f8 = utility::spawn_tag_origin(origin);
  }

  level.zone_manager.var_44c70a7b3edb09f8.origin = origin;

  if(function_9058d1a09243c6d1(var_3c85708e694a32b2, level.zone_manager.var_44c70a7b3edb09f8)) {
    return 1;
  }

  return 0;
}

function function_90e5c3e2272b0130(origin) {
  assert(isDefined(level.zone_manager));

  if(!isvector(origin)) {
    return;
  }

  if(!isDefined(level.zone_manager.var_44c70a7b3edb09f8)) {
    level.zone_manager.var_44c70a7b3edb09f8 = utility::spawn_script_origin(origin);
  }

  level.zone_manager.var_44c70a7b3edb09f8.origin = origin;
  return level.zone_manager.var_44c70a7b3edb09f8 get_current_zone(0, 1);
}

function function_ac62281be3d43322(origin, var_b58cf62a07005be8) {
  if(isDefined(var_b58cf62a07005be8)) {
    if(origin == var_b58cf62a07005be8.var_4a12c10c3e90591f) {
      return (var_b58cf62a07005be8.var_c713f483656fb3dd.var_6f9c4e415e80942f ?? undefined);
    }
  }

  var_1ef112dfa2abb2b1 = function_ca7cf96e29e5999f(origin, var_b58cf62a07005be8);
  var_c2b1375540643be1 = var_1ef112dfa2abb2b1.var_6f9c4e415e80942f ?? undefined;

  if(isDefined(var_b58cf62a07005be8)) {
    if(isDefined(var_c2b1375540643be1)) {
      var_b58cf62a07005be8.var_c713f483656fb3dd = var_1ef112dfa2abb2b1;
    }

    var_b58cf62a07005be8.var_c713f483656fb3dd = isDefined(var_c2b1375540643be1) ? var_1ef112dfa2abb2b1 : undefined;
    var_b58cf62a07005be8.var_27d115e77227d08 = var_c2b1375540643be1;
    var_b58cf62a07005be8.var_4a12c10c3e90591f = origin;
  }

  return var_c2b1375540643be1;
}

function private function_ca7cf96e29e5999f(origin, var_b58cf62a07005be8) {
  closest_tacpoint = function_a4a0660084b84def(origin, 1);

  if(!isDefined(closest_tacpoint)) {
    return;
  }

  zone_struct = function_14488b22d0abde53(closest_tacpoint.var_6f9c4e415e80942f);

  if(isDefined(var_b58cf62a07005be8) && !(var_b58cf62a07005be8 === level.zone_manager.var_44c70a7b3edb09f8)) {
    if(!isDefined(zone_struct) || !zone_struct.is_enabled) {
      var_696abb1a7cc0f5fb = squared(200);

      if(isDefined(var_b58cf62a07005be8.var_c713f483656fb3dd) && distance2dsquared(origin, var_b58cf62a07005be8.var_c713f483656fb3dd.origin) < var_696abb1a7cc0f5fb) {
        return var_b58cf62a07005be8.var_c713f483656fb3dd;
      }
    }
  }

  if(!zone_struct.is_enabled && isPlayer(var_b58cf62a07005be8)) {
    tacpoint_offset = closest_tacpoint.origin - origin;
    var_b1d15617ea370a9b = origin - tacpoint_offset;
    var_85e6c5eda772549 = function_a4a0660084b84def(var_b1d15617ea370a9b, 1);
    var_db98d23cb037b271 = function_14488b22d0abde53(var_85e6c5eda772549.var_6f9c4e415e80942f);

    if(var_db98d23cb037b271.is_enabled) {
      return var_85e6c5eda772549;
    }
  }

  if(isDefined(zone_struct)) {
    return closest_tacpoint;
  }
}

function private function_97e99f0b47c3ab55() {
  self notify(#"hash_411710a38be9d4cc");
  self endon(#"hash_411710a38be9d4cc");
  assert(isDefined(level.zone_manager));
  assert(level.zone_manager.zone_setup_finished, "<dev string:x1b8>");
  level endon(#"game_ended");

  while(!isDefined(level.players)) {
    waitframe();
  }

  while(true) {
    foreach(player in level.players) {
      if(!isalive(player)) {
        continue;
      }

      player get_current_zone();
      waitframe();
    }

    wait 0.2;
  }
}

function private function_f029e29824b3298e() {
  self notify(#"hash_afa00e2b0f95e26f");
  self endon(#"hash_afa00e2b0f95e26f");
  assert(isDefined(level.zone_manager));
  assert(level.zone_manager.zone_setup_finished, "<dev string:x222>");
  level endon(#"game_ended");

  while(!isDefined(level.players)) {
    waitframe();
  }

  while(true) {
    foreach(player in level.players) {
      if(isalive(player)) {
        player function_d56015837b54740c(1);
        waitframe();
      }
    }

    utility::flag_waitopen("zone_manager_dirty");
    players = [];
    var_374ce6fb82545607 = [];

    foreach(player in level.players) {
      if(isalive(player) && isDefined(player.var_e596d52df0e4ad4.zone_struct)) {
        entnum = player getentitynumber();
        players[entnum] = player;
        var_374ce6fb82545607[entnum] = player.var_e596d52df0e4ad4.zone_struct;
      }
    }

    foreach(zone_struct in level.zone_manager.inited_defs) {
      foreach(entnum, occupant in zone_struct.occupants) {
        if(!isDefined(var_374ce6fb82545607[entnum]) || var_374ce6fb82545607[entnum].zone_name != zone_struct.zone_name) {
          zone_struct.occupants[entnum] = undefined;
          function_a743e767d62bb311(zone_struct);
          level function_89cd44b33550b3d5(zone_struct);
          continue;
        }

        assert(zone_struct.occupants[entnum] == players[entnum]);
        var_374ce6fb82545607[entnum] = undefined;
      }
    }

    foreach(entnum, zone_struct in var_374ce6fb82545607) {
      zone_struct.occupants[entnum] = players[entnum];
      function_a743e767d62bb311(zone_struct);
      level function_89cd44b33550b3d5(zone_struct);
    }

    wait 10;
  }
}

function function_fc479cad41a1ae1d() {
  assert(isDefined(level.zone_manager));
  level.zone_manager.var_4e4113f09dd2c10d = gettime();
}

function function_e9748e0b8c2accd(var_19ca62a759aa2e8c, var_19ca65a759aa3525) {
  if(!(isDefined(var_19ca62a759aa2e8c) && isDefined(var_19ca65a759aa3525))) {
    return;
  }

  var_cf5f9bb046eb6dba = var_19ca62a759aa2e8c;

  if(isvector(var_19ca62a759aa2e8c)) {
    zone_struct = function_90e5c3e2272b0130(var_19ca62a759aa2e8c);

    if(!isDefined(zone_struct)) {
      return;
    }

    var_cf5f9bb046eb6dba = zone_struct.script_zone_name;
  }

  var_cf5f9ab046eb6b87 = var_19ca65a759aa3525;

  if(isvector(var_19ca65a759aa3525)) {
    zone_struct = function_90e5c3e2272b0130(var_19ca65a759aa3525);

    if(!isDefined(zone_struct)) {
      return;
    }

    var_cf5f9ab046eb6b87 = zone_struct.script_zone_name;
  }

  if(isDefined(level.zone_manager.var_5ce564f2ea13b447[var_cf5f9bb046eb6dba][var_cf5f9ab046eb6b87])) {
    return level.zone_manager.var_5ce564f2ea13b447[var_cf5f9bb046eb6dba][var_cf5f9ab046eb6b87];
  }
}

function private function_d56015837b54740c(var_ab14018434f84f39, var_28845163f85d3406) {
  var_28845163f85d3406 = istrue(var_28845163f85d3406);
  var_77178f281ad79743 = self getistouchingentities(level.zone_manager.var_c2b25c4cfb493fa2);
  var_283f679cf1f3a6c2 = var_77178f281ad79743.size > 0 ? var_77178f281ad79743[0] : undefined;

  if(!isDefined(var_283f679cf1f3a6c2)) {
    foreach(var_1e5f32aef5bbf441 in level.zone_manager.var_8750a8c66c5a09f6) {
      if(self istouching(var_1e5f32aef5bbf441)) {
        var_283f679cf1f3a6c2 = var_1e5f32aef5bbf441;
        break;
      }
    }
  }

  var_c043664bd7f5561e = !(var_283f679cf1f3a6c2.zone_struct === self.var_e596d52df0e4ad4.zone_struct);

  if(!var_ab14018434f84f39 && isDefined(self.var_e596d52df0e4ad4) && !var_c043664bd7f5561e && self.var_e596d52df0e4ad4.var_28845163f85d3406 == var_28845163f85d3406 && function_9058d1a09243c6d1(self.var_e596d52df0e4ad4.zone_struct)) {
    function_412a9be52824f706(self.var_e596d52df0e4ad4.zone_struct, var_28845163f85d3406);
    return;
  }

  var_8ae71adf8dda3776 = undefined;

  if(isDefined(self.var_e596d52df0e4ad4)) {
    var_8ae71adf8dda3776 = self.var_e596d52df0e4ad4.zone_struct;
  }

  var_4150b9a37a00e385 = undefined;
  self.var_e596d52df0e4ad4 = undefined;

  if(isPlayer(self) && isDefined(var_8ae71adf8dda3776) && isDefined(var_8ae71adf8dda3776.occupants[self getentitynumber()])) {
    function_ce45b62d4566c1e4(var_8ae71adf8dda3776, self, 0);
  }

  if(isDefined(var_283f679cf1f3a6c2.zone_struct)) {
    var_4150b9a37a00e385 = var_283f679cf1f3a6c2.zone_struct;
  } else {
    var_4150b9a37a00e385 = function_14488b22d0abde53(function_ac62281be3d43322(self.origin, self));
  }

  if(!var_28845163f85d3406 && !var_4150b9a37a00e385.is_enabled) {
    return;
  }

  if(!isDefined(var_4150b9a37a00e385)) {
    return;
  }

  function_412a9be52824f706(var_4150b9a37a00e385, var_28845163f85d3406);

  if(isPlayer(self)) {
    function_ce45b62d4566c1e4(var_4150b9a37a00e385, self, 1);
  }

  if(isPlayer(self) && (!isDefined(var_8ae71adf8dda3776) && isDefined(var_4150b9a37a00e385) || isDefined(var_8ae71adf8dda3776) && !isDefined(var_4150b9a37a00e385) || isDefined(var_8ae71adf8dda3776) && isDefined(var_4150b9a37a00e385) && var_8ae71adf8dda3776 != var_4150b9a37a00e385)) {
    params = spawnStruct();
    params.var_8ae71adf8dda3776 = var_8ae71adf8dda3776;
    params.zone_struct = var_4150b9a37a00e385;
    callback::callback("zone_changed", params);
  }
}

function function_ce45b62d4566c1e4(zone_struct, occupant, occupied) {
  entity_number = occupant.entity_number ?? occupant getentitynumber();

  if(occupied) {
    zone_struct.occupants[entity_number] = occupant;
  } else {
    zone_struct.occupants[entity_number] = undefined;
  }

  function_a743e767d62bb311(zone_struct);
  level function_89cd44b33550b3d5(zone_struct);
}

function private function_a743e767d62bb311(var_a782b66a0c343f1e) {
  foreach(zone_name, var_f5c731991ef57255 in var_a782b66a0c343f1e.var_c96b1c3cfbbd6aac) {
    var_81e11197aaa4a631 = function_14488b22d0abde53(zone_name);

    if(!var_81e11197aaa4a631.is_enabled || !var_f5c731991ef57255.var_3f0f2395ff496746) {
      continue;
    }

    var_81e11197aaa4a631.var_25e3af9cc8ce28c7[var_a782b66a0c343f1e.script_zone_name] = var_a782b66a0c343f1e.occupants.size > 0 ? 1 : undefined;
    level function_89cd44b33550b3d5(var_81e11197aaa4a631);
  }
}

function private function_89cd44b33550b3d5(zone_struct) {
  level.zone_manager.var_cdb431a582f4294e[zone_struct.script_zone_name] = zone_struct;
  utility::flag_set("zone_manager_dirty");
}

function private function_412a9be52824f706(zone_struct, var_28845163f85d3406) {
  self.var_e596d52df0e4ad4 = spawnStruct();
  self.var_e596d52df0e4ad4.zone_struct = zone_struct;
  self.var_e596d52df0e4ad4.valid_pos = self.origin;
  self.var_e596d52df0e4ad4.var_71926f64e81b08dd = gettime();
  self.var_e596d52df0e4ad4.var_28845163f85d3406 = var_28845163f85d3406;
}

function private function_511369c75f53601c() {
  self.var_511369c75f53601c = 1;
  self waittill(#"death_or_disconnect");

  if(isDefined(self.var_e596d52df0e4ad4)) {
    function_ce45b62d4566c1e4(self.var_e596d52df0e4ad4.zone_struct, self, 0);
  }

  self.var_511369c75f53601c = undefined;
}

function private function_2f6b1cac17447b93(var_a782b66a0c343f1e, var_81e11197aaa4a631, var_f5c731991ef57255) {
  var_f5c731991ef57255 notify(#"wait_for_active_flags");
  var_f5c731991ef57255 endon(#"wait_for_active_flags");
  level endon(#"game_ended");

  if(!var_f5c731991ef57255.var_b3288c4e891960fd && isDefined(var_f5c731991ef57255.var_46f1327fcd04fb1e) && var_f5c731991ef57255.var_46f1327fcd04fb1e != "") {
    utility::flag_wait(var_f5c731991ef57255.var_46f1327fcd04fb1e);
    function_b59ce32b3b1a7b17(var_a782b66a0c343f1e.script_zone_name, 1);
    function_a743e767d62bb311(var_a782b66a0c343f1e);
    function_89cd44b33550b3d5(var_a782b66a0c343f1e);
    function_b59ce32b3b1a7b17(var_81e11197aaa4a631.script_zone_name, 1);
    function_a743e767d62bb311(var_81e11197aaa4a631);
    function_89cd44b33550b3d5(var_81e11197aaa4a631);
  }

  var_f5c731991ef57255.var_3f0f2395ff496746 = 1;
}

function private function_5ca75cfd3878d096(var_46f1327fcd04fb1e, var_abd637fa42a603bf, subclass_to_aitype_map) {
  level endon(#"game_ended");
  assert(isstring(var_46f1327fcd04fb1e));
  assert(isarray(var_abd637fa42a603bf));
  utility::flag_wait(var_46f1327fcd04fb1e);

  foreach(var_4984d46ec90e436 in var_abd637fa42a603bf) {
    utility::flag_set(var_4984d46ec90e436.var_dee96503c16d20ba);
  }

  if(isDefined(level.gametypebundle.var_d72ac83fac014227)) {
    return;
  }

  subclass_to_aitype_map::add_map(subclass_to_aitype_map);
}

function private function_8d330580ebdd0fc2() {
  var_c00a356202aea285 = [];

  foreach(struct in utility::getStructArray("zone_def", "script_noteworthy")) {
    if(isDefined(struct.script_zone_name)) {
      if(isDefined(var_c00a356202aea285[struct.script_zone_name]) && !isDefined(struct.targetname)) {
        continue;
      }

      var_c00a356202aea285[struct.script_zone_name] = struct;
    }
  }

  level.zone_manager.defs = var_c00a356202aea285;
  utility::flag_set("zone_manager_cache_ready");
}

function private function_55449e31c0dd4d10() {
  level endon(#"game_ended");
  utility::flag_wait("zone_manager_cache_ready");
  var_c53b20109b95d87 = utility::getStructArray("player_respawn_point", "targetname");

  foreach(var_de435e467b3e2b2e in var_c53b20109b95d87) {
    zone_name = var_de435e467b3e2b2e.script_noteworthy;
    assert(isDefined(zone_name));
    assert(isDefined(level.zone_manager.defs[zone_name]), "<dev string:x296>" + var_de435e467b3e2b2e.origin);
    var_de435e467b3e2b2e.var_f448a26cf56f4a2a = utility::getStructArray(var_de435e467b3e2b2e.target, "targetname");

    if(zone_name == "zone_cliffside_close_to_telescope") {
      var_1e94006a2b2e545e = [(4171.81, -153.002, -46), (4145.39, -110.759, -45), (4548.83, 132.141, -46.3118), (4584.81, 67.095, -44)];
      var_9cf251ac3fd48e7 = [(0, 42.622, 0), (0, 42.9343, 0), (0, 218.534, 0), (0, 215.934, 0)];

      for(i = 0; i < var_de435e467b3e2b2e.var_f448a26cf56f4a2a.size; i++) {
        var_de435e467b3e2b2e.var_f448a26cf56f4a2a[i].origin = var_1e94006a2b2e545e[i];
        var_de435e467b3e2b2e.var_f448a26cf56f4a2a[i].angles = var_9cf251ac3fd48e7[i];
      }
    }

    if(!isDefined(level.zone_manager.var_c53b20109b95d87[zone_name])) {
      level.zone_manager.var_c53b20109b95d87[zone_name] = [];
    }

    level.zone_manager.var_c53b20109b95d87[zone_name][level.zone_manager.var_c53b20109b95d87[zone_name].size] = var_de435e467b3e2b2e;
  }
}

function private function_c58792cdb0f3d1ce(zone_struct) {
  volumes = [];

  if(isDefined(zone_struct) && isDefined(zone_struct.targetname)) {
    volumes = getEntArray(zone_struct.targetname, #target);
  }

  if(!isDefined(volumes)) {
    volumes = [];
  }

  var_27b5916f107161b0 = [];

  foreach(volume in volumes) {
    if(volume.classname != "trigger_multiple_set_minimap_floor") {
      var_27b5916f107161b0[var_27b5916f107161b0.size] = volume;
    }
  }

  debug_print("<dev string:x2bd>" + volumes.size + "<dev string:x2c4>" + zone_struct.script_zone_name);

  return var_27b5916f107161b0;
}

function private function_dcbeb6582c5d32d4(zone_struct) {
  nodes = [];

  if(isDefined(zone_struct.targetname)) {
    nodes = getnodearray(zone_struct.targetname, #target);
  }

  if(!isDefined(nodes) && isDefined(zone_struct.script_zone_name)) {
    nodes = getnodearray(zone_struct.script_zone_name, #target);
  }

  if(!isDefined(nodes)) {
    nodes = [];
  }

  foreach(node in nodes) {
    node.zone_name = zone_struct.script_zone_name;
  }

  debug_print("<dev string:x2bd>" + nodes.size + "<dev string:x2d7>" + zone_struct.script_zone_name);

  return nodes;
}

function private get_aabb(zone_struct) {
  aabb = [];
  aabb["min"] = [];
  aabb["max"] = [];
  val = [];

  foreach(volume in zone_struct.volumes) {
    bounds = [];
    bounds["max"] = volume getboundshalfsize();
    bounds["min"] = bounds["max"] * -1;

    for(i = 0; i < 3; i++) {
      aabb["min"][i] = min(bounds["min"][i] + volume.origin[i], aabb["min"][i] ?? bounds["min"][i] + volume.origin[i]);
      aabb["max"][i] = max(bounds["max"][i] + volume.origin[i], aabb["max"][i] ?? bounds["max"][i] + volume.origin[i]);
    }
  }

  if(zone_struct.volumes.size > 0) {
    aabb["min"] = (aabb["min"][0], aabb["min"][1], aabb["min"][2]);
    aabb["max"] = (aabb["max"][0], aabb["max"][1], aabb["max"][2]);
  } else {
    return;
  }

  return aabb;
}

function private function_c7ccf4e90d4acbfd(entity, aabb) {
  if(!isDefined(aabb)) {
    return false;
  }

  if(!isDefined(entity.var_7c446d6906a4b403)) {
    var_d974993131ac5d51 = [];
    var_d974993131ac5d51["max"] = entity getboundshalfsize();
    var_d974993131ac5d51["min"] = var_d974993131ac5d51["max"] * -1;
    var_d974993131ac5d51["midpoint"] = entity getboundsmidpoint();
    entity.var_7c446d6906a4b403 = var_d974993131ac5d51;
  }

  var_f6dfcbca6ebd1c6d = entity.var_7c446d6906a4b403["min"] + entity.var_7c446d6906a4b403["midpoint"] + entity.origin;
  var_83dc83ca1ad0c9d7 = entity.var_7c446d6906a4b403["max"] + entity.var_7c446d6906a4b403["midpoint"] + entity.origin;
  var_5d36dbb19d94ce30 = aabb["min"];
  var_d4b23bb1f66bbbea = aabb["max"];
  return var_f6dfcbca6ebd1c6d[0] <= var_d4b23bb1f66bbbea[0] && var_83dc83ca1ad0c9d7[0] >= var_5d36dbb19d94ce30[0] && var_f6dfcbca6ebd1c6d[1] <= var_d4b23bb1f66bbbea[1] && var_83dc83ca1ad0c9d7[1] >= var_5d36dbb19d94ce30[1] && var_f6dfcbca6ebd1c6d[2] <= var_d4b23bb1f66bbbea[2] && var_83dc83ca1ad0c9d7[2] >= var_5d36dbb19d94ce30[2];
}

function private function_5ea4dd7b73af9224() {
  level endon(#"game_ended");

  if(utility::flag("zone_manager_init_zones")) {
    return;
  }

  utility::flag_set("zone_manager_init_zones");
  var_8be144f82f11dc55 = "zmzonemap_" + getDvar(@ "g_mapname");
  var_de290d46c1aace15 = getscriptbundle("zmzonemap:" + var_8be144f82f11dc55);
  var_61ae499915801b2f = 1;

  if(!isDefined(var_de290d46c1aace15)) {
    error_msg = "<dev string:x2e8>" + var_8be144f82f11dc55;
    iprintlnbold(error_msg);
    println(error_msg);
  } else {
    var_61ae499915801b2f = var_de290d46c1aace15.var_6c1992fe5aa58616;
  }

  foreach(zone_struct in level.zone_manager.defs) {
    function_10ed552162ebaaef(zone_struct.script_zone_name);

    if(var_61ae499915801b2f) {
      function_b59ce32b3b1a7b17(zone_struct.script_zone_name, 1);
    }
  }

  if(isDefined(var_de290d46c1aace15)) {
    if(isDefined(var_de290d46c1aace15.var_56b73c74b70a97f7)) {
      foreach(var_7b275d49aa79edf2 in var_de290d46c1aace15.var_56b73c74b70a97f7) {
        foreach(target_zone in var_7b275d49aa79edf2.var_f4c83a6e1ffe1e67) {
          if(isDefined(var_7b275d49aa79edf2.var_8da6a00f836ce552) && isDefined(target_zone.targetzone)) {
            function_beb7a83eecf1f137(var_7b275d49aa79edf2.var_8da6a00f836ce552, target_zone.targetzone, target_zone.var_2c44ee86f425ed97, target_zone.autoenable, 1);
          }
        }
      }
    }

    if(isDefined(var_de290d46c1aace15.var_cf297ac0af07a28f)) {
      foreach(var_d59f0cd3e9ece538 in var_de290d46c1aace15.var_cf297ac0af07a28f) {
        level.zone_manager thread function_5ca75cfd3878d096(var_d59f0cd3e9ece538.var_2c44ee86f425ed97, var_d59f0cd3e9ece538.var_c8d7e31335fc2d84, var_d59f0cd3e9ece538.var_b0c9fe61c7059d61);
      }
    }

    if(isDefined(var_de290d46c1aace15.var_f6c27ca245722ec4)) {
      foreach(zone_def in var_de290d46c1aace15.var_f6c27ca245722ec4) {
        zone_struct = function_14488b22d0abde53(zone_def.var_8da6a00f836ce552);

        if(isDefined(zone_struct)) {
          zone_struct.display_name = zone_def.zonedisplayname;

          if(zone_def.var_af88b5fa375e40d1) {
            function_b59ce32b3b1a7b17(zone_def.var_8da6a00f836ce552, 1);
          }

          if(zone_def.var_aba4e9b3b1a298b8) {
            zone_struct.var_4165b555f7abea4d = 1;
          }

          if(zone_def.var_588ef04a50b55fb4) {
            zone_struct.var_8addc6774d68fa6b = 1;
          }

          if(zone_def.var_d253951b18f2e60b) {
            zone_struct.var_bf110b770f0797ff = 1;
          }

          if(isDefined(zone_def.var_20f188d5bc4e8e30)) {
            zone_struct.var_20f188d5bc4e8e30 = zone_def.var_20f188d5bc4e8e30;
          }

          if(isDefined(zone_def.subclass_to_aitype_map)) {
            zone_struct.subclass_to_aitype_map = zone_def.subclass_to_aitype_map;
          }

          if(zone_def.var_96b821aed30d95de) {
            zone_struct.var_96b821aed30d95de = zone_def.var_96b821aed30d95de;
            level thread function_1fc9e501ef1af893(zone_struct, zone_struct.var_96b821aed30d95de);
          }

          continue;
        }

        debug_print("<dev string:x327>" + zone_def.var_8da6a00f836ce552 + "<dev string:x334>");
      }
    }
  }

  zone_setup_finished();
  level thread function_97e99f0b47c3ab55();
  level thread function_f029e29824b3298e();
}

function function_1fc9e501ef1af893(zone_struct, var_ca908a6a83b8fb50) {
  level endon(#"game_ended");
  utility::flag_wait("zone_setup_finished");

  if(!utility::flag_exist(var_ca908a6a83b8fb50)) {
    utility::flag_init(var_ca908a6a83b8fb50);
  }

  utility::flag_wait(var_ca908a6a83b8fb50);
  function_b59ce32b3b1a7b17(zone_struct.script_zone_name, 1);
}

function private function_75849c81b2418f9b() {
  level endon(#"game_ended");

  while(true) {
    utility::flag_wait("zone_manager_dirty");
    waittillframeend();

    foreach(zone_struct in level.zone_manager.var_cdb431a582f4294e) {
      if(zone_struct.occupants.size || zone_struct.var_25e3af9cc8ce28c7.size) {
        debug_print("<dev string:x349>" + zone_struct.script_zone_name + "<dev string:x34f>");

        function_c914e154f3c52b6c(zone_struct.script_zone_name, 1);
        continue;
      }

      debug_print("<dev string:x349>" + zone_struct.script_zone_name + "<dev string:x35e>");

      function_c914e154f3c52b6c(zone_struct.script_zone_name, 0);
    }

    level.zone_manager.var_cdb431a582f4294e = [];
    utility::flag_clear("zone_manager_dirty");
    level notify(#"zone_update_complete");
  }
}

function function_65305a611c6226d9(v_origin) {
  var_8c4fe62d01999d1e = function_90e5c3e2272b0130(v_origin);

  if(isDefined(var_8c4fe62d01999d1e)) {
    return var_8c4fe62d01999d1e.is_enabled;
  }

  return 0;
}

function function_427ae6b3bc10b5ac(v_origin, zone_name) {
  var_8c4fe62d01999d1e = function_90e5c3e2272b0130(v_origin);

  if(!isDefined(var_8c4fe62d01999d1e)) {
    return false;
  }

  var_e752ee6e1fff1818 = function_2bcd755aabfd3cad(var_8c4fe62d01999d1e);

  if(var_e752ee6e1fff1818 == zone_name) {
    return true;
  }

  return false;
}

function function_895c1f0819999b60(var_c60105d2445aa45f, spawn_position) {
  zone_struct = function_90e5c3e2272b0130(spawn_position);

  if(isDefined(zone_struct.subclass_to_aitype_map)) {
    ai_type = subclass_to_aitype_map::function_427ae77ce1056e01(var_c60105d2445aa45f, [zone_struct.subclass_to_aitype_map]);
  }

  return ai_type;
}

function function_aeaa8dd788ed9b16(var_be866219ba036c6, var_77fc4ed806f5cac9 = 0, var_51c533560222849c = [], var_9e41dd30435985b7 = [], var_b8b9a70ecf5bd657, var_d7fea362425ebf7c) {
  var_d741aeceea421b0e = [];
  var_8f102f6dbc44d25b = [];
  var_860aab6127a35f98 = function_90e5c3e2272b0130(self.origin + (0, 0, 32));
  var_462c26d1d75a5e14 = utility::getStructArray("player_respawn_point", "targetname");

  foreach(var_1e4139ca72a33905 in var_462c26d1d75a5e14) {
    if(!isDefined(var_1e4139ca72a33905.zone_name)) {
      var_1e4139ca72a33905.zone_name = var_1e4139ca72a33905.script_noteworthy;
    }

    if(arraycontains(var_51c533560222849c, var_1e4139ca72a33905.zone_name)) {
      continue;
    } else if(var_9e41dd30435985b7.size > 0 && !arraycontains(var_9e41dd30435985b7, var_1e4139ca72a33905.zone_name)) {
      continue;
    }

    var_8c4fe62d01999d1e = function_14488b22d0abde53(var_1e4139ca72a33905.zone_name) ?? function_90e5c3e2272b0130(var_1e4139ca72a33905.origin);

    if(!var_8c4fe62d01999d1e.is_enabled) {
      continue;
    }

    if(var_8c4fe62d01999d1e == var_860aab6127a35f98) {
      var_8f102f6dbc44d25b[var_8f102f6dbc44d25b.size] = var_1e4139ca72a33905;
    }

    var_d741aeceea421b0e[var_d741aeceea421b0e.size] = var_1e4139ca72a33905;
  }

  if(isDefined(level.var_52e6eeb8c2bff4f3)) {
    var_7d2a636b261c6545 = [[level.var_52e6eeb8c2bff4f3]](var_d741aeceea421b0e, var_8f102f6dbc44d25b);
  } else if(isDefined(var_be866219ba036c6)) {
    var_7d2a636b261c6545 = [[var_be866219ba036c6]](var_d741aeceea421b0e, var_8f102f6dbc44d25b);
  } else if(var_d741aeceea421b0e.size < 1 && var_8f102f6dbc44d25b.size < 1) {
    return;
  }

  var_a87104a582b02a9e = undefined;

  if(!isDefined(var_7d2a636b261c6545)) {
    var_7d2a636b261c6545 = var_77fc4ed806f5cac9 && var_8f102f6dbc44d25b.size > 0 ? var_8f102f6dbc44d25b : var_d741aeceea421b0e;
  }

  if(isDefined(var_b8b9a70ecf5bd657)) {
    var_b8de083a42b11d01 = squared(var_b8b9a70ecf5bd657);

    foreach(var_25244e005cc4431e in var_7d2a636b261c6545) {
      dist = distance2dsquared(self.origin, var_25244e005cc4431e.origin);

      if(dist < var_b8de083a42b11d01) {
        var_7d2a636b261c6545 = arrayremove(var_7d2a636b261c6545, var_25244e005cc4431e);
      }
    }
  }

  var_ba4504ab9b6e7a9a = var_d7fea362425ebf7c ? function_47c86977a18df38b(var_7d2a636b261c6545, self.origin) : utility::array_random(var_7d2a636b261c6545);
  var_aa9244ac3dd1149 = utility::getStructArray(var_ba4504ab9b6e7a9a.target, "targetname");
  var_c4dbda4969a702ac = self getentitynumber();
  var_a87104a582b02a9e = var_aa9244ac3dd1149[var_c4dbda4969a702ac];
  return var_a87104a582b02a9e;
}

function private function_59494c8b5d650b5d() {
  devgui::function_9082edeb5db93280("<dev string:x371>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x37a>", "<dev string:x38b>", &function_42e351f25a351212, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a4>", "<dev string:x3d3>", &function_3f8393adab09cec0, 0, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f0>", "<dev string:x41f>", &function_84e80ee42a44e129, 0, 2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x43c>", "<dev string:x44e>", &function_cd83b3ac8991126, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x46f>", "<dev string:x488>", &function_bee823039db01f8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4ae>", "<dev string:x4c4>", &function_9df1eba8cf1fe789, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4e7>", "<dev string:x501>", &function_e8a0dbf6e63ad93d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x517>", "<dev string:x54b>", &function_3857178b032fdea2, 1);

  foreach(zone_struct in level.zone_manager.defs) {
    zone_name = zone_struct.script_zone_name;
    var_de435e467b3e2b2e = function_9dd25e9fb0ecd45b(zone_name);
    var_6364321927afb964 = var_de435e467b3e2b2e[0].var_f448a26cf56f4a2a ?? [];

    for(i = 0; i < var_6364321927afb964.size; i++) {
      devgui::function_cd4e263c1f3018ae("<dev string:x56e>" + zone_name + "<dev string:x598>" + i, "<dev string:x59a>" + zone_name + "<dev string:x5bb>" + i, &function_d86c33bd738dee8c, 1);
    }
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:x5bd>", "<dev string:x5ee>", &function_81cb4e008f57ba33, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_9df1eba8cf1fe789() {
  while(true) {
    waitframe();
    level debug::function_298a6c4895b8935d((400, 100, 0));
    debug::function_ce323c1a383e915("<dev string:x61e>", (1, 1, 1));
    debug::function_ce323c1a383e915("<dev string:x63a>");
    level debug::function_9de8db536c079b2d();
    flag = getDvar(@ "hash_1835d36afaf43562", "<dev string:x68f>");
    setDvar(@ "hash_1835d36afaf43562", "<dev string:x68f>");

    if(flag == "<dev string:x68f>") {
      continue;
    }

    if(utility::flag_exist(flag)) {
      utility::flag_set(flag);
    }
  }
}

function private function_564052852d6c99cd(var_9faf4137927eb6d1) {
  if(isDefined(var_9faf4137927eb6d1)) {
    level.zone_manager.debug = var_9faf4137927eb6d1;
    return;
  }

  level.zone_manager.debug = !level.zone_manager.debug;
}

function private debug_print(msg) {
  if(!level.zone_manager.debug) {
    return;
  }

  println("<dev string:x690>" + msg);
}

function private function_42e351f25a351212() {
  level thread function_d23f3189569f0676();
}

function private function_d23f3189569f0676() {
  setdvarifuninitialized(@ "hash_e90b3323aac7694", 1.25);
  level endon(#"hash_68b500460eaa601e");

  if(utility::flag("<dev string:x69f>")) {
    utility::flag_clear("<dev string:x69f>");
    level notify(#"hash_68b500460eaa601e");
    return;
  }

  utility::flag_set("<dev string:x69f>");
  level thread function_edffff097aa86c4f();
}

function private function_cd83b3ac8991126() {
  level thread function_8cef9a807b55b436();
}

function private function_8cef9a807b55b436() {
  level endon(#"hash_b3b22d14f90b16ae");
  level endon(#"game_ended");

  if(utility::flag("<dev string:x6b3>")) {
    utility::flag_clear("<dev string:x6b3>");
    setDvar(@ "hash_d1788aec46505244", 0);
    setDvar(@ "hash_3c48eaf332022cd9", 0);
    level notify(#"hash_b3b22d14f90b16ae");
    return;
  }

  utility::flag_set("<dev string:x6b3>");
  setDvar(@ "hash_d1788aec46505244", 7);
  setDvar(@ "hash_3c48eaf332022cd9", 1);

  while(true) {
    foreach(zone_struct in level.zone_manager.defs) {
      if(distance(zone_struct.origin, level.players[0].origin) < 3000) {
        function_ff7b4b52ab4f587(zone_struct);
        function_963ab40c015db702(zone_struct);
        function_980bb54c6cc055ae(zone_struct);
      }
    }

    wait level.framedurationseconds * 5;
  }
}

function private function_ff7b4b52ab4f587(zone_struct) {
  box(zone_struct.origin, 0, (1, 0.5, 0), 1, 5);
  print3d(zone_struct.origin, zone_struct.script_zone_name, (1, 1, 1), 1, 1, 5);

  foreach(volume in zone_struct.volumes) {
    line(zone_struct.origin, volume.origin, (1, 0, 0), 1, 1, 5);
    drawentitybounds(volume, (1, 1, 0), 1, 5);
  }

  foreach(volume in zone_struct.var_55e1e88cc5196602) {
    line(zone_struct.origin, volume.origin, (1, 0, 0), 1, 1, 5);
    box(volume.origin, 0, (1, 0.5, 0.2), 1, 5);
  }
}

function private function_edffff097aa86c4f() {
  level endon(#"hash_68b500460eaa601e");
  var_78d6606d597fb76e = 0;

  foreach(zone_struct in level.zone_manager.defs) {
    var_78d6606d597fb76e = int(max(var_78d6606d597fb76e, zone_struct.script_zone_name.size));
  }

  var_f0d23af2b64a3e8c = arraysort(getarraykeys(level.zone_manager.defs), undefined, undefined, 0, undefined, 1);

  for(;;) {
    level debug::function_298a6c4895b8935d((600, 100, 0));

    for(i = 0; i < var_f0d23af2b64a3e8c.size; i++) {
      zone_struct = level.zone_manager.defs[var_f0d23af2b64a3e8c[i]];
      function_238f98a075dcb245(zone_struct, var_78d6606d597fb76e);
    }

    level debug::function_9de8db536c079b2d();
    waitframe();
  }
}

function private function_238f98a075dcb245(zone_struct, var_78d6606d597fb76e) {
  text = zone_struct.script_zone_name;

  for(i = 0; i < var_78d6606d597fb76e - zone_struct.script_zone_name.size; i++) {
    text += "<dev string:x6c8>";
  }

  text += "<dev string:x6ca>";
  var_eb2ff0cd5bb40cf = function_91bf10cdf9f58492(zone_struct.script_zone_name);
  text += var_eb2ff0cd5bb40cf.size + "<dev string:x6ce>";
  text += "<dev string:x6ca>";
  text += zone_struct.is_enabled ? "<dev string:x6db>" : "<dev string:x6e3>";
  text += "<dev string:x6ca>";
  text += zone_struct.is_active ? "<dev string:x6eb>" : "<dev string:x6f2>";
  text += "<dev string:x6ca>";
  var_8150cc6d17eb40d7 = 0;
  var_d6d4228191104669 = 0;
  var_70acf68c789df9d3 = 0;

  foreach(spawn_loc in level.var_a16b5dd6fd77ddf3) {
    if(spawn_loc.zone_name == zone_struct.script_zone_name) {
      var_8150cc6d17eb40d7++;
      var_d6d4228191104669 += spawn_loc.var_f75026dba575871d;
      var_70acf68c789df9d3 += spawn_loc.var_2306e1230e900f37;
    }
  }

  text += var_8150cc6d17eb40d7;
  text += "<dev string:x6f9>";
  text += var_d6d4228191104669;
  text += "<dev string:x6f9>";
  text += var_70acf68c789df9d3;
  text_color = (1, 0, 0);

  foreach(player in level.players) {
    if(player ishost()) {
      if(zone_struct.is_active) {
        text_color = (0.2, 1, 0);
        continue;
      }

      if(zone_struct.is_enabled) {
        text_color = (1, 1, 0);
      }
    }
  }

  text_scale = getdvarfloat(@ "hash_e90b3323aac7694");
  level debug::function_ce323c1a383e915(text, text_color, text_scale);
}

function private function_3f8393adab09cec0() {
  setdvarifuninitialized(@ "hash_e90b3323aac7694", 1.25);
  scale = getdvarfloat(@ "hash_e90b3323aac7694");
  scale += 0.25;
  scale = clamp(scale, 0.25, 3.75);
  setDvar(@ "hash_e90b3323aac7694", scale);
}

function private function_84e80ee42a44e129() {
  setdvarifuninitialized(@ "hash_e90b3323aac7694", 1.25);
  scale = getdvarfloat(@ "hash_e90b3323aac7694");
  scale -= 0.25;
  scale = clamp(scale, 0.25, 3.75);
  setDvar(@ "hash_e90b3323aac7694", scale);
}

function private function_bee823039db01f8() {
  level.zone_manager.var_7c5769099d72383 = !level.zone_manager.var_7c5769099d72383;

  foreach(zone_name, zone_struct in level.zone_manager.inited_defs) {
    function_b59ce32b3b1a7b17(zone_name, level.zone_manager.var_7c5769099d72383);
  }
}

function private function_963ab40c015db702(zone_struct) {
  if(isDefined(zone_struct.aabb)) {
    mid_point = (zone_struct.aabb["<dev string:x6fb>"] + zone_struct.aabb["<dev string:x6ff>"]) / 2;
    dims = zone_struct.aabb["<dev string:x6fb>"] - zone_struct.aabb["<dev string:x6ff>"];
    angles = (0, 0, 0);
    color = (0, 1, 1);
    duration = 1;
    orientedbox(mid_point, dims, angles, color, 1, 5);
  }
}

function private function_2e168859641622fd(zone_struct, var_f1d3ca407df86e3b, var_1c5646f3c5cecb1) {
  var_81e11197aaa4a631 = function_14488b22d0abde53(var_f1d3ca407df86e3b);
  forward = vectorNormalize(var_81e11197aaa4a631.origin - zone_struct.origin);
  left = vectorcross((0, 0, 1), forward);
  color = (1, 0, 0);

  if(var_1c5646f3c5cecb1.var_3f0f2395ff496746) {
    color = (1, 1, 0);
  }

  debug::debug_draw_arrow(zone_struct.origin + left * 24, var_81e11197aaa4a631.origin + left * 24 - forward * 24, color, 1, 1, 5);
}

function private function_980bb54c6cc055ae(zone_struct) {
  foreach(zone_struct in level.zone_manager.inited_defs) {
    foreach(var_f1d3ca407df86e3b, var_1c5646f3c5cecb1 in zone_struct.var_c96b1c3cfbbd6aac) {
      function_2e168859641622fd(zone_struct, var_f1d3ca407df86e3b, var_1c5646f3c5cecb1);
    }
  }
}

function private function_3857178b032fdea2() {
  level endon(#"game_ended");
  var_d41e66982f75fa35 = [];

  foreach(zone_struct in level.zone_manager.defs) {
    if(!isDefined(level.zone_manager.var_c53b20109b95d87[zone_struct.script_zone_name])) {
      var_d41e66982f75fa35[var_d41e66982f75fa35.size] = zone_struct.script_zone_name;
    }
  }

  while(true) {
    foreach(zone_name, var_494e0a8e02253114 in level.zone_manager.var_c53b20109b95d87) {
      zone_struct = function_14488b22d0abde53(zone_name);
      var_ea7d11e7d99320b4 = zone_struct.is_active ? (0, 1, 0) : (1, 0, 0);

      foreach(var_de435e467b3e2b2e in var_494e0a8e02253114) {
        print3d(var_de435e467b3e2b2e.origin, zone_name, var_ea7d11e7d99320b4, 1, 1, 5);
        var_cef80146fbdbc4c6 = isDefined(var_de435e467b3e2b2e.var_894fd9af93189bf8);
        var_f522935b08b01822 = var_cef80146fbdbc4c6 ? (0, 1, 0) : (1, 1, 0);
        print3d(var_de435e467b3e2b2e.origin - (0, 0, 10), var_cef80146fbdbc4c6 ? "<dev string:x703>" : "<dev string:x70a>", var_f522935b08b01822, 1, 1, 5);

        foreach(spawn_location in var_de435e467b3e2b2e.var_f448a26cf56f4a2a) {
          line(var_de435e467b3e2b2e.origin, spawn_location.origin, var_f522935b08b01822, 1, 0, 5);
          sphere(spawn_location.origin, 8, var_f522935b08b01822, 0, 5);
        }

        if(var_cef80146fbdbc4c6) {
          foreach(spawn_point in var_de435e467b3e2b2e.var_894fd9af93189bf8) {
            print3d(spawn_point.origin, spawn_point.occupant ?? -1, var_f522935b08b01822, 1, 1, 5);
          }
        }
      }
    }

    wait level.framedurationseconds * 5;
  }
}

function private function_d86c33bd738dee8c(params) {
  zone_name = params[0];
  index = int(params[1]);
  var_de435e467b3e2b2e = function_9dd25e9fb0ecd45b(zone_name);
  var_6364321927afb964 = var_de435e467b3e2b2e[0].var_f448a26cf56f4a2a ?? [];
  var_2268cb4ebfb592ff = var_6364321927afb964[index];
  player = level.players[0];
  player setOrigin(var_2268cb4ebfb592ff.origin);
  player setplayerangles(var_2268cb4ebfb592ff.angles);
}

function private function_81cb4e008f57ba33(params) {
  player = level.players[0];
  current_zone = player get_current_zone();
  zone_name = current_zone.zone_name;
  var_de435e467b3e2b2e = function_9dd25e9fb0ecd45b(zone_name);
  [var_2268cb4ebfb592ff] = var_de435e467b3e2b2e[0].var_f448a26cf56f4a2a ?? [];
  player setOrigin(var_2268cb4ebfb592ff.origin);
  player setplayerangles(var_2268cb4ebfb592ff.angles);
}

function private function_e8a0dbf6e63ad93d() {
  rules = [];
  rules["<dev string:x715>"] = 7;
  rules["<dev string:x721>"] = 1;
  rules["<dev string:x730>"] = 1;
  rules["<dev string:x73d>"] = 3;
  rules["<dev string:x74d>"] = 4;

  foreach(zone_struct in level.zone_manager.defs) {
    var_e95be439311c8547 = zone_struct function_9be530aafa9bf229(1, 1);
    var_e95be439311c8547[var_e95be439311c8547.size] = zone_struct;
    zone_struct.var_46266836ee161f47 = [];

    foreach(ai_type in getarraykeys(level.var_6a0ca82b96021d66)) {
      zone_struct.var_46266836ee161f47[ai_type] = 0;
    }

    foreach(var_83c7cb588e43a066 in var_e95be439311c8547) {
      var_a8f32289faa2f30e = level.var_1d03be60f0a95b1c[var_83c7cb588e43a066.script_zone_name];

      if(var_a8f32289faa2f30e) {
        foreach(spawn_loc in var_a8f32289faa2f30e) {
          foreach(ai_type in getarraykeys(level.var_6a0ca82b96021d66)) {
            if(arraycontains(spawn_loc.var_d4e786d76c6edbd7, ai_type)) {
              zone_struct.var_46266836ee161f47[ai_type]++;
            }
          }
        }
      }
    }
  }

  var_fce75c8d4857c912 = [];
  var_f9f853e27a7e1c0c = [];

  foreach(zone_struct in level.zone_manager.defs) {
    var_f9f853e27a7e1c0c[zone_struct.script_zone_name] = zone_struct.var_46266836ee161f47;
  }

  foreach(var_570a26cf7e5061b8 in getarraykeys(var_f9f853e27a7e1c0c)) {
    zone = var_f9f853e27a7e1c0c[var_570a26cf7e5061b8];

    foreach(rule in getarraykeys(rules)) {
      if(zone[rule]) {
        if(zone[rule] < rules[rule]) {
          var_fce75c8d4857c912[var_570a26cf7e5061b8] = zone;
          break;
        }
      }
    }
  }
}

function private function_a3ec39664f473fc7() {
  str_zone_name = getDvar(@ "hash_7361027a578a51b7");

  if(!str_zone_name || str_zone_name == "<dev string:x68f>") {
    return;
  }

  level utility::flag_wait("<dev string:x75b>");
  zm_utility::open_sesame();
  var_c81f018776f17dae = function_9dd25e9fb0ecd45b(str_zone_name);
  assert(var_c81f018776f17dae.size, "<dev string:x772>" + str_zone_name + "<dev string:x794>");
  var_6364321927afb964 = var_c81f018776f17dae[0].var_f448a26cf56f4a2a;

  foreach(player in level.players) {
    index = player getentitynumber();
    var_99064b9592368173 = var_6364321927afb964[index];
    player setOrigin(var_99064b9592368173.origin);
    player setplayerangles(var_99064b9592368173.angles);
  }
}

# /