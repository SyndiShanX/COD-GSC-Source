/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_632a4a0e85065673.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_ad415de7a4f1a769;

function private autoexec __init__system__() {
  system::register(#"hash_f279f281e0b42dd8", undefined, undefined, &function_d93d903146b77df0);
}

function private function_d93d903146b77df0() {
  mapinfo = getactivemapinfobundle();

  if(isDefined(mapinfo.var_7541116ec628cc98) && mapinfo.var_7541116ec628cc98 != % "") {
    level.var_65153800cb31d1b0 = getscriptbundle(mapinfo.var_7541116ec628cc98);
    level.var_af377340b04ddc72 = [];
    thread function_f9625cc265a33f0a();
    function_9773f598d53d6b4();
    val::group_register("roulette_ai_spawn", ["damage", "show_healthbar"]);
    scriptable::scriptable_adddamagedcallback(&function_3e8015831332f8cd);

    function_eb862349e4ef2b17();

    utility::flag_set("loot_roulette_initialized");
    return;
  }

  utility::flag_set("loot_roulette_disabled");
}

function function_4f3a09596afa4f87(func) {
  if(isfunction(func) && isDefined(level.var_65153800cb31d1b0)) {
    level.var_65153800cb31d1b0.var_61826bd231df0d2e = func;
  }
}

function function_47afcf44bce6fa8a(func) {
  if(isfunction(func) && isDefined(level.var_65153800cb31d1b0)) {
    level.var_65153800cb31d1b0.var_140fc00cb15d587c = func;
  }
}

function function_c3a86702e1e2b176(func, var_cf7d69dcd8e4c57 = 0) {
  if(isfunction(func) && isDefined(level.var_65153800cb31d1b0)) {
    level.var_65153800cb31d1b0.var_88fb959eef3c065c = func;
    level.var_65153800cb31d1b0.var_cd185b758ac9e5 = var_cf7d69dcd8e4c57;
  }
}

function private function_f9625cc265a33f0a() {
  level endon(#"game_ended");
  waitframe();
  var_e49b4f339a30d352 = utility::getStructArray("loot_roulette_spawnpoint", "targetname");
  level.var_65153800cb31d1b0.var_e49b4f339a30d352 = var_e49b4f339a30d352;

  foreach(var_35ad5768244120ee in level.var_65153800cb31d1b0.var_e49b4f339a30d352) {
    if(var_35ad5768244120ee.target) {
      clip = getEnt(var_35ad5768244120ee.target, #targetname);

      if(clip) {
        var_35ad5768244120ee.clip = clip;
        var_35ad5768244120ee.clip connectpaths();
        var_35ad5768244120ee.clip notsolid();
      }
    }
  }

  function_5ef9cdf7352c2f10(var_e49b4f339a30d352);

  for(index = 0; index < level.var_65153800cb31d1b0.var_fd497d083c96f814.size; index++) {
    filter = level.var_65153800cb31d1b0.var_fd497d083c96f814[index].var_64e8328c7944334b;
    var_8412f95215fbbd9b = level.var_65153800cb31d1b0.var_fd497d083c96f814[index].var_ab72a674d7da990c;
    var_27c9c499a89fa41c = var_e49b4f339a30d352;

    if(isDefined(filter)) {
      var_27c9c499a89fa41c = level.var_65153800cb31d1b0.var_2425b5dc0dc5550[filter];

      if(!isDefined(var_27c9c499a89fa41c) || !var_27c9c499a89fa41c.size > 0) {
        print("<dev string:x24>" + filter + "<dev string:x7b>" + level.var_65153800cb31d1b0.var_fd497d083c96f814[index].var_ebd2dd7b596f3157 + "<dev string:x8d>");
        continue;
      }
    }

    if(var_8412f95215fbbd9b < var_e49b4f339a30d352.size) {
      var_27c9c499a89fa41c = utility::array_random_slice(var_e49b4f339a30d352, var_8412f95215fbbd9b);
    }

    foreach(spawn_struct in var_27c9c499a89fa41c) {
      function_8e62c29e7ebfc461(level.var_65153800cb31d1b0.var_fd497d083c96f814[index], spawn_struct);
    }

    if(level.var_65153800cb31d1b0.var_fd497d083c96f814[index].respawnsettings.var_3b4e2a0e167c95a0) {
      if(level.var_65153800cb31d1b0.var_fd497d083c96f814[index].respawnsettings.var_131777b5bec04f3c) {
        level thread function_5989b66ea884f9ca(level.var_65153800cb31d1b0.var_fd497d083c96f814[index]);
        continue;
      }

      assertmsg("<dev string:xbd>");
    }
  }

  utility::flag_set("loot_roulette_spawns_initialized");
}

function private function_5ef9cdf7352c2f10(var_46846bf449d114c9) {
  level.var_65153800cb31d1b0.var_2425b5dc0dc5550 = [];

  foreach(spawn_struct in var_46846bf449d114c9) {
    if(!isDefined(spawn_struct.script_noteworthy)) {
      continue;
    }

    if(!isDefined(level.var_65153800cb31d1b0.var_2425b5dc0dc5550[spawn_struct.script_noteworthy])) {
      level.var_65153800cb31d1b0.var_2425b5dc0dc5550[spawn_struct.script_noteworthy] = [];
    }

    level.var_65153800cb31d1b0.var_2425b5dc0dc5550[spawn_struct.script_noteworthy][level.var_65153800cb31d1b0.var_2425b5dc0dc5550[spawn_struct.script_noteworthy].size] = spawn_struct;
  }
}

function private function_9773f598d53d6b4() {
  level.var_65153800cb31d1b0.var_8a24cc82efa077d0 = [];

  for(index = 0; index < level.var_65153800cb31d1b0.var_fd497d083c96f814.size; index++) {
    object = level.var_65153800cb31d1b0.var_fd497d083c96f814[index];
    level.var_65153800cb31d1b0.var_8a24cc82efa077d0[object.var_ebd2dd7b596f3157] = index;
  }
}

function private function_8e62c29e7ebfc461(var_c84004a6513142fa, spawn_struct) {
  if(spawn_struct.clip) {
    spawn_struct.clip disconnectPaths();
    spawn_struct.clip solid();
  }

  object = spawnscriptable(var_c84004a6513142fa.var_ebd2dd7b596f3157, spawn_struct.origin, spawn_struct.angles ?? (0, 0, 0));

  if(!isDefined(var_c84004a6513142fa.var_b76f4d33f5fc1281)) {
    var_c84004a6513142fa.var_b76f4d33f5fc1281 = 1;
  }

  object.health = var_c84004a6513142fa.var_b76f4d33f5fc1281;
  object.properties = var_c84004a6513142fa;
  object.var_c3686191f47fb946 = 1;
  object.spawn_struct = spawn_struct;
  object.spawn_struct.in_use = 1;
  object.spawn_type = object function_3361de35a2d7e88c(var_c84004a6513142fa);

  if(var_c84004a6513142fa.var_b7c734a541462cbd && object.spawn_type == "ai") {
    assert(var_c84004a6513142fa.var_acf595d236d66202 > 0, "<dev string:x125>");
    trigger_radius = var_c84004a6513142fa.var_acf595d236d66202;
    object.var_3b6722972c36b0b4 = spawn("noent_volume_trigger_radius", object.origin, 0, trigger_radius, trigger_radius);
    object thread function_fb168c4bf59209f6(var_c84004a6513142fa);
  }

  if(!isDefined(level.var_af377340b04ddc72[object.properties.var_ebd2dd7b596f3157])) {
    level.var_af377340b04ddc72[object.properties.var_ebd2dd7b596f3157] = [];
  }

  level.var_af377340b04ddc72[object.properties.var_ebd2dd7b596f3157][level.var_af377340b04ddc72[object.properties.var_ebd2dd7b596f3157].size] = object;
}

function private function_3361de35a2d7e88c(var_c2497854768656de) {
  var_47e9fdbb1d7adf7e = self.properties.var_bec89967fb0d6b6b;
  var_a68915b0e2f0b9a8 = self.properties.var_29d79935ebaaaa49;

  if(!isDefined(var_a68915b0e2f0b9a8) && isDefined(var_47e9fdbb1d7adf7e)) {
    type = "item";
  } else if(!isDefined(var_47e9fdbb1d7adf7e) && isDefined(var_a68915b0e2f0b9a8)) {
    type = "ai";
  } else if(isDefined(var_47e9fdbb1d7adf7e) && isDefined(var_a68915b0e2f0b9a8)) {
    max_weight = var_47e9fdbb1d7adf7e + var_a68915b0e2f0b9a8;
    var_ad430148a3718ad6 = randomint(max_weight);

    if(var_ad430148a3718ad6 < var_47e9fdbb1d7adf7e) {
      type = "item";
    } else {
      type = "ai";
    }
  } else {
    assertmsg("<dev string:x175>");
  }

  return type;
}

function private function_5989b66ea884f9ca(var_a5bdced62e7cdbef) {
  level endon(#"game_ended");
  max_objects = var_a5bdced62e7cdbef.respawnsettings.var_2b25de799b2cd474;
  var_30336335a16594eb = var_a5bdced62e7cdbef.respawnsettings.var_e03a99ad4a55ef65;
  object_type = var_a5bdced62e7cdbef.var_ebd2dd7b596f3157;
  assert(var_30336335a16594eb > 0, "<dev string:x1b5>");

  while(true) {
    level waittill(var_a5bdced62e7cdbef.respawnsettings.var_e5e5b5d137dd7a8);
    var_1fab3b90f3d25c76 = level.var_af377340b04ddc72[object_type].size;
    var_26b1ad3b9aa21c1d = max_objects - var_1fab3b90f3d25c76;

    if(var_26b1ad3b9aa21c1d > var_30336335a16594eb) {
      var_26b1ad3b9aa21c1d = var_30336335a16594eb;
    }

    if(var_26b1ad3b9aa21c1d > 0) {
      var_e49b4f339a30d352 = level.var_65153800cb31d1b0.var_e49b4f339a30d352;
      function_5ef9cdf7352c2f10(var_e49b4f339a30d352);
      filter = var_a5bdced62e7cdbef.var_64e8328c7944334b;
      var_27c9c499a89fa41c = var_e49b4f339a30d352;

      if(isDefined(filter)) {
        var_27c9c499a89fa41c = level.var_65153800cb31d1b0.var_2425b5dc0dc5550[filter];

        if(!var_27c9c499a89fa41c.size > 0) {
          assertmsg("<dev string:x1fa>" + filter + "<dev string:x7b>" + var_a5bdced62e7cdbef.var_ebd2dd7b596f3157 + "<dev string:x8d>");
          continue;
        }
      }

      var_cbd32ef0ba6683d = function_8d6c3043c5b842ec(var_27c9c499a89fa41c);

      if(var_26b1ad3b9aa21c1d < var_cbd32ef0ba6683d.size) {
        var_cbd32ef0ba6683d = utility::array_random_slice(var_cbd32ef0ba6683d, var_26b1ad3b9aa21c1d);
      }

      foreach(spawn_struct in var_cbd32ef0ba6683d) {
        function_8e62c29e7ebfc461(var_a5bdced62e7cdbef, spawn_struct);
      }

      continue;
    }

    waitframe();
  }
}

function private function_8d6c3043c5b842ec(var_6db4c3b4d6e6fe36) {
  var_295a6388571357f5 = [];

  foreach(spawn_point in var_6db4c3b4d6e6fe36) {
    if(!spawn_point.in_use) {
      var_295a6388571357f5[var_295a6388571357f5.size] = spawn_point;
    }
  }

  return var_295a6388571357f5;
}

function private function_fb168c4bf59209f6(var_c84004a6513142fa) {
  self endon(#"destroyed");
  assert(isDefined(var_c84004a6513142fa.var_fa17bdf157100ed6), "<dev string:x242>");
  var_d60fa92d9bbbab6c = isDefined(var_c84004a6513142fa.var_78a20d06ed957757);

  while(true) {
    self.var_3b6722972c36b0b4 waittill(#"trigger", ent);

    if(!isPlayer(ent)) {
      continue;
    }

    if(utility::percent_chance(var_c84004a6513142fa.var_fa17bdf157100ed6) && !self.destroyed) {
      self.destroyed = 1;
      thread function_29df77a45ea3d30d();
      return;
    }

    if(var_d60fa92d9bbbab6c) {
      wait var_c84004a6513142fa.var_78a20d06ed957757;
      continue;
    }

    waitframe();
  }
}

function private function_3e8015831332f8cd(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  index = level.var_65153800cb31d1b0.var_8a24cc82efa077d0[instance.type];

  if(!isDefined(index) || instance.destroyed || !instance.var_c3686191f47fb946) {
    return;
  }

  instance.health -= idamage;

  if(instance.health < 0) {
    instance.destroyed = 1;
    instance thread function_29df77a45ea3d30d(eattacker);
  }
}

function private function_29df77a45ea3d30d(eattacker) {
  level endon(#"game_ended");

  if(isPlayer(eattacker)) {
    level thread utility::callsharedfunc(#"zombie", #"hash_26befc250486510c", self.origin, self.angles, eattacker);
  }

  if(self.spawn_struct && self.spawn_struct.clip) {
    self.spawn_struct.clip connectpaths();
    self.spawn_struct.clip notsolid();
  }

  part = self.properties.var_b441f377102938a;
  state = self.properties.var_aa4e990f2aca7c0b;
  object_type = self.properties.var_ebd2dd7b596f3157;
  var_eb939a62acf79e39 = self.properties.var_3611c49e1020e5e6;
  var_14111870893652ae = self.properties.var_c5530c0aa8936e5e;
  self setscriptablepartstate(part, state);

  if(var_eb939a62acf79e39) {
    earthquake(0.15, 1, self.origin, 100);
  }

  if(isDefined(level.var_65153800cb31d1b0.var_88fb959eef3c065c)) {
    if(level.var_65153800cb31d1b0.var_cd185b758ac9e5) {
      waitframe();
    }

    if(!self[[level.var_65153800cb31d1b0.var_88fb959eef3c065c]]()) {
      self.spawn_type = "invalid";
    }
  }

  switch (self.spawn_type) {
    case #"hash_fa18b9f6bd576aff":
      function_ec3ba401ef5626f0();
      break;
    case #"hash_924e034e98c9dc46":
      function_c2af06724f4338b9();
      break;
    case #"hash_f43afb7b1b11f010":
      print("<dev string:x295>");
      break;
    default:
      assertmsg("<dev string:x2c7>");
      break;
  }

  self notify(#"destroyed");
  self.spawn_struct.in_use = 0;
  level.var_af377340b04ddc72[object_type] = arrayremove(level.var_af377340b04ddc72[object_type], self);

  if(var_14111870893652ae) {
    var_1483b9a2b1084e0a = self.properties.var_831fd0ad5450e75;

    if(isDefined(self.var_3b6722972c36b0b4)) {
      self.var_3b6722972c36b0b4 delete();
    }

    if(isDefined(var_1483b9a2b1084e0a)) {
      wait var_1483b9a2b1084e0a;
      self freescriptable();
    }
  }
}

function private function_c2af06724f4338b9(index) {
  level endon(#"game_ended");
  var_581062492f6c4957 = self.properties.var_c970d8f257f4a0af;
  var_6523d88ec2ff2c0d = self.properties.var_b8291fcdf6956de1;
  var_12b5fc88de8d408d = self.properties.var_180832c0d70eb34c;
  waitframe();

  if(self.properties.var_84355a22a9b1c87e == 1) {
    var_581062492f6c4957 = function_e821a82c23055033();
  }

  if(isDefined(var_581062492f6c4957)) {
    spawnoptions = common_item::function_65c7b093a7001815(self.origin, self.angles);
    common_item::function_38cde6a6acb68ea6(var_581062492f6c4957, var_12b5fc88de8d408d, spawnoptions);
    return;
  }

  if(isDefined(var_6523d88ec2ff2c0d)) {
    itembundle = getscriptbundle(var_6523d88ec2ff2c0d);
    spawnoptions = common_item::function_65c7b093a7001815(self.origin, self.angles);
    spawnoptions.var_90cdc5dbcd319e5d = 1;

    for(i = 0; i < var_12b5fc88de8d408d; i++) {
      common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);
    }
  }
}

function private function_e821a82c23055033() {
  assert(isDefined(level.var_65153800cb31d1b0.var_140fc00cb15d587c), "<dev string:x2ea>");
  var_5a29e36445c377f2 = [[level.var_65153800cb31d1b0.var_140fc00cb15d587c]]();
  return var_5a29e36445c377f2;
}

function private function_ec3ba401ef5626f0(index) {
  subclass = self.properties.var_540880e62664b815;
  var_e22515fa4eb37b17 = self.properties.var_2491579333e2c35e;
  var_5d4ca5032c7f3b76 = self.properties.var_dbe35a1cd8d7dc4a;
  position = self.origin;
  angles = self.angles;

  if(isfunction(level.var_65153800cb31d1b0.var_61826bd231df0d2e)) {
    [[level.var_65153800cb31d1b0.var_61826bd231df0d2e]](subclass, position, angles, var_e22515fa4eb37b17, var_5d4ca5032c7f3b76, index);
  } else {
    for(i = 0; i < var_e22515fa4eb37b17; i++) {
      namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(subclass, position, angles);
    }
  }

  level callback::callback("loot_roulette_ai_spawned", {
    #var_e22515fa4eb37b17: var_e22515fa4eb37b17, #subclass: subclass, #scriptable: self
  });
}

function private function_3e8d0fc2ca740ae6() {
  if(isDefined(level.var_65153800cb31d1b0.var_e49b4f339a30d352) && isDefined(level.var_65153800cb31d1b0.var_fd497d083c96f814[0])) {
    foreach(spawn_struct in level.var_65153800cb31d1b0.var_e49b4f339a30d352) {
      function_8e62c29e7ebfc461(level.var_65153800cb31d1b0.var_fd497d083c96f814[0], spawn_struct);
    }

    return;
  }

  assertmsg("<dev string:x345>");
}

function private function_eb862349e4ef2b17() {
  devgui::function_9082edeb5db93280("<dev string:x395>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3aa>", "<dev string:x3cc>", &function_3e8d0fc2ca740ae6, 0);
  devgui::function_77df7fe7dd273e10();
}

# /