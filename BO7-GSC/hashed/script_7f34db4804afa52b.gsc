/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f34db4804afa52b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1d595888aac12e52;
#using script_3ab6e780a7cbd499;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_636bd827a012af12;
#using script_6e06c9de0f7c1b09;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_4668fbbf3c5f6051;

function private autoexec __init__system__() {
  system::register(#"hash_49ea56d951cfb70c", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_PROP_HUNT", &function_99db86809bcc69ff);
}

function function_99db86809bcc69ff() {
  activity_common::function_944074f3079c1d4e("REV_OB_PROP_HUNT", 0, &function_6d619809259991a9);
  activity_common::function_944074f3079c1d4e("REV_OB_PROP_HUNT", 1, &function_c618c8a3ae93e51);
  activity_common::function_944074f3079c1d4e("REV_OB_PROP_HUNT", 2, &function_fa2f344f6b58f3d8);
  activity_common::function_944074f3079c1d4e("REV_OB_PROP_HUNT", 3, &function_d022d1b48a7a84e);
  activity_common::function_944074f3079c1d4e("REV_OB_PROP_HUNT", 5, &function_3f8bff541fe4f43c);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_90ab6b048b1df98f, "REV_OB_PROP_HUNT");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_35aefd3ece26dfbf, "REV_OB_PROP_HUNT");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_c2eb887206f5775b, "REV_OB_PROP_HUNT");

  if(!level._effect["vfx_sat_ob_gameplay_chest_explosion"]) {
    level._effect["vfx_sat_ob_gameplay_chest_explosion"] = loadfxasset("vfx_sat_ob_gameplay_chest_explosion");
  }

  if(!level._effect["vfx_sat_ob_gameplay_chest_spawn"]) {
    level._effect["vfx_sat_ob_gameplay_chest_spawn"] = loadfxasset("vfx_sat_ob_gameplay_chest_spawn");
  }
}

function function_6d619809259991a9() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  var_db4667ee78b61d27 = utility::getStructArray(self.varianttag, "target");
  activity_instance.var_4555610f800bc20b = ["karm", "mars"];
  self.var_74ab47644604f5d6 = spawnStruct();
  self.var_74ab47644604f5d6.var_205f9e8fbfd9953e = [];
  self.var_74ab47644604f5d6.var_7bb9a3a80c0cdea4 = [];
  self.var_74ab47644604f5d6.var_1f0012f6c3a15fde = [];
  self.var_74ab47644604f5d6.var_46dc416026614eab = [];

  foreach(struct in var_db4667ee78b61d27) {
    if(isDefined(struct.targetname)) {
      switch (struct.targetname) {
        case #"hash_ecf5eae4ab481925":
          self.var_74ab47644604f5d6.var_10ceb6b70c29c3b9[0] = struct;
          self.var_74ab47644604f5d6.var_7bb9a3a80c0cdea4[0] = function_8ba266ae37fd13f3("_mysteryprop_1");
          break;
        case #"hash_775799a91f31c58c":
          self.var_74ab47644604f5d6.var_10ceb6b70c29c3b9[1] = struct;
          self.var_74ab47644604f5d6.var_7bb9a3a80c0cdea4[1] = function_8ba266ae37fd13f3("_mysteryprop_2");
          break;
        case #"hash_5242e771aab6a09f":
          self.var_74ab47644604f5d6.var_10ceb6b70c29c3b9[2] = struct;
          self.var_74ab47644604f5d6.var_7bb9a3a80c0cdea4[2] = function_8ba266ae37fd13f3("_mysteryprop_3");
          break;
        case #"hash_51aab0bdfd55e987":
          self.var_74ab47644604f5d6.var_1f0012f6c3a15fde[0] = struct;
          break;
        case #"hash_c94932946a158fd0":
          self.var_74ab47644604f5d6.var_1f0012f6c3a15fde[1] = struct;
          break;
        case #"hash_7b3cbdb1ca7d61e5":
          self.var_74ab47644604f5d6.var_1f0012f6c3a15fde[2] = struct;
          break;
        case #"hash_5003db154ce4ad8":
          self.var_74ab47644604f5d6.var_46dc416026614eab[0] = struct;
          break;
        case #"hash_fd798cab232d377":
          self.var_74ab47644604f5d6.var_46dc416026614eab[1] = struct;
          break;
        case #"hash_484252b8ccc29e32":
          self.var_74ab47644604f5d6.var_46dc416026614eab[2] = struct;
          break;
        case #"hash_dbd5b76bf287c738":
          self.var_74ab47644604f5d6.var_12fa6a6b35688929 = struct;
          break;
        default:
          break;
      }
    }
  }

  function_c51116665050a573();
  function_1bd577639d29516a();
  activity_instance_common::function_46135a69bddfec2c(self);

  thread function_c0207e7eeb353fe1();
}

function private function_c51116665050a573() {
  var_b32416c817887667 = [0, 1, 2];
  var_b32416c817887667 = arrayrandomize(var_b32416c817887667);
  var_bf0e43d1b9d8c7c = var_b32416c817887667[0];
  self.var_efa144b8b7a1a94d["prop"] = function_fea507d58e2d341f(self.var_74ab47644604f5d6.var_10ceb6b70c29c3b9[var_bf0e43d1b9d8c7c], self.var_91c91f4a631c481d.var_51d1a08cf3b3b6b, self.var_74ab47644604f5d6.var_7bb9a3a80c0cdea4[var_bf0e43d1b9d8c7c]);
  var_7fa6e4959f5750a9 = var_b32416c817887667[1];
  self.var_efa144b8b7a1a94d["enemy"] = function_fea507d58e2d341f(self.var_74ab47644604f5d6.var_10ceb6b70c29c3b9[var_7fa6e4959f5750a9], 1, self.var_74ab47644604f5d6.var_7bb9a3a80c0cdea4[var_7fa6e4959f5750a9]);
  self.var_efa144b8b7a1a94d["enemy"].enemy_angles = isDefined(self.var_74ab47644604f5d6.var_46dc416026614eab[var_7fa6e4959f5750a9]) ? self.var_74ab47644604f5d6.var_46dc416026614eab[var_7fa6e4959f5750a9].angles : self.var_74ab47644604f5d6.var_10ceb6b70c29c3b9[var_7fa6e4959f5750a9].angles;
  var_9793a360230a2a1c = var_b32416c817887667[2];
  self.var_efa144b8b7a1a94d["chest"] = function_fea507d58e2d341f(self.var_74ab47644604f5d6.var_10ceb6b70c29c3b9[var_9793a360230a2a1c], 1, self.var_74ab47644604f5d6.var_7bb9a3a80c0cdea4[var_9793a360230a2a1c]);
  self.var_efa144b8b7a1a94d["chest"].var_5c55ce52f938ece0 = isDefined(self.var_74ab47644604f5d6.var_1f0012f6c3a15fde[var_9793a360230a2a1c]) ? self.var_74ab47644604f5d6.var_1f0012f6c3a15fde[var_9793a360230a2a1c].angles : self.var_74ab47644604f5d6.var_10ceb6b70c29c3b9[var_9793a360230a2a1c].angles;
  self.var_6ae777127f0a8f9a = 0;
  thread function_cd1bca94a9b93bc7();
  scriptable::scriptable_addnotifycallback("mystery_prop_shot", &function_d6fd0dbefe75e7b1);
}

function private function_8ba266ae37fd13f3(var_5316834d4b8a775d) {
  var_7bb9a3a80c0cdea4 = getentitylessscriptablearray(self.varianttag + var_5316834d4b8a775d, #targetname);

  if(var_7bb9a3a80c0cdea4.size == 1) {
    return var_7bb9a3a80c0cdea4[0];
  }
}

function private function_fea507d58e2d341f(spawn_loc, visible, existing) {
  if(isDefined(spawn_loc)) {
    pos_offset = (self.var_91c91f4a631c481d.var_fc824d2b84e0b12d, self.var_91c91f4a631c481d.var_fc824c2b84e0aefa, self.var_91c91f4a631c481d.var_fc824b2b84e0acc7);
    spawn_offset = (0, 0, 0);

    if(lengthsquared(pos_offset) > 0) {
      axis = anglestoaxis(spawn_loc.angles);
      spawn_offset += pos_offset[0] * axis["forward"];
      spawn_offset += pos_offset[1] * axis["right"];
      spawn_offset += pos_offset[2] * axis["up"];
    }

    if(existing) {
      var_32cdaceabf9c5735 = existing;
    } else {
      var_32cdaceabf9c5735 = spawnscriptable(self.var_91c91f4a631c481d.propscriptable, spawn_loc.origin + spawn_offset, spawn_loc.angles);
      var_32cdaceabf9c5735.var_8d4018f79df20166 = 1;
    }

    var_32cdaceabf9c5735.activity_instance = self;
    var_32cdaceabf9c5735.was_destroyed = 0;

    if(visible) {
      var_32cdaceabf9c5735 setscriptablepartstate("base", "visible");
    } else {
      var_32cdaceabf9c5735 setscriptablepartstate("base", "invisible");
    }

    var_32cdaceabf9c5735.var_7182987893e7e3f9 = spawn_loc.origin;
    var_32cdaceabf9c5735.ignore_damage = 0;
    return var_32cdaceabf9c5735;
  }
}

function private function_cd1bca94a9b93bc7() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_848d4ead4f1c2967");

  while(!function_601679cd6f3679e6(self.var_efa144b8b7a1a94d["enemy"])) {
    closestplayer = undefined;
    closestplayerdist = 0;

    foreach(player in level.players) {
      if(isDefined(player)) {
        dist = distancesquared(player.origin, self.var_efa144b8b7a1a94d["enemy"].var_7182987893e7e3f9);

        if(dist < self.var_91c91f4a631c481d.var_edd72939b6595bae * self.var_91c91f4a631c481d.var_edd72939b6595bae) {
          function_c50d624984bfa452(self.var_efa144b8b7a1a94d["enemy"], 0);
          continue;
        }

        if(dist < self.var_91c91f4a631c481d.var_e517381a9053c909 * self.var_91c91f4a631c481d.var_e517381a9053c909) {
          var_3090f280179008e2 = gettime() - self.var_6ae777127f0a8f9a;

          if(var_3090f280179008e2 >= self.var_91c91f4a631c481d.var_a652160cf8bf0768 * 1000) {
            thread function_4bf732b987bcf98a();
          }

          if(!activity_participation::function_e7fc1202ac164928(self, player)) {
            activity_participation::function_bc67362dace4370c(self, player, "PlayerJoinedInteract");
          }
        }
      }
    }

    wait 0.25;
  }
}

function private function_d6fd0dbefe75e7b1(instance, note, param, var_64ffacba090c91be) {
  if(var_64ffacba090c91be && isPlayer(var_64ffacba090c91be) && instance && instance.activity_instance) {
    activity_instance = instance.activity_instance;

    if(function_601679cd6f3679e6(instance) || function_ba2e35e4f860f8c3(instance)) {
      return;
    }

    if(instance == activity_instance.var_efa144b8b7a1a94d["enemy"]) {
      function_67570254bc7a62d(instance);
      activity_instance function_c50d624984bfa452(instance, 1);
      return;
    }

    if(instance == activity_instance.var_efa144b8b7a1a94d["chest"]) {
      activity_instance function_b14033639a7d25fd(instance);
      activity_instance function_584e7c0e026a0858(instance, 1);

      if(!function_601679cd6f3679e6(activity_instance.var_efa144b8b7a1a94d["enemy"])) {
        activity_instance function_c50d624984bfa452(activity_instance.var_efa144b8b7a1a94d["enemy"], 0);
        activity_instance function_b55021e9366b3b48(1.75);
      }
    }
  }
}

function private function_4bf732b987bcf98a() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!self.var_efa144b8b7a1a94d["enemy"].var_c2f3c4bbf9052df8) {
    self.var_6ae777127f0a8f9a = gettime();
    function_e0739809d57a295e(self.var_efa144b8b7a1a94d["enemy"], self.var_91c91f4a631c481d.var_e37474ecb6d9ceb3, self.var_91c91f4a631c481d.var_db9d28a95f26307f, self.var_91c91f4a631c481d.var_6c691a27054cebce);
  }
}

function function_e0739809d57a295e(var_b1f3dccf5a1b9bb7, total_time, var_4ee6baf1063a4e93, angle) {
  if(var_b1f3dccf5a1b9bb7) {
    var_b1f3dccf5a1b9bb7.var_c2f3c4bbf9052df8 = 1;
    var_b1f3dccf5a1b9bb7 setscriptablepartstate("base", "shake");
    wait 1;
  }

  if(var_b1f3dccf5a1b9bb7) {
    var_b1f3dccf5a1b9bb7.var_c2f3c4bbf9052df8 = 0;
  }
}

function function_4e9d65219db97e31(group_id, activity_instance, spawned_ai, var_ab1f56ab3e36fe2c) {
  if(activity_instance && spawned_ai) {
    activity_instance.enemy_ai = spawned_ai;
  }
}

function private function_c50d624984bfa452(prop, var_9310326275f2d90b) {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_125301da917ada8a = namespace_9d8e359c3b1041e5::getfreeaicount_sharedfunc() > 0;
  ai_type = function_b3988325430ce242(self.var_91c91f4a631c481d.enemyaitype);

  if(var_125301da917ada8a && isDefined(ai_type)) {
    groupid = ai_spawn_director::function_e19f6a00c4bb7490(ai_type, 0, 1, 1, 0, 3);
    ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", groupid, &function_4e9d65219db97e31, self);
    ai_spawn_director::function_9893a28f1d682a28(groupid, ai_type, prop.var_7182987893e7e3f9, prop.enemy_angles, undefined, undefined, undefined, "team_hundred_ninety");

    while(!self.enemy_ai) {
      waitframe();
    }

    if(self.enemy_ai) {
      if(var_9310326275f2d90b) {
        var_295cea9484b9a76e = self.enemy_ai.health * self.var_91c91f4a631c481d.var_f4fe6152629c95be;

        var_8f6d340ee3e19bb4 = getdvarfloat(@ "hash_f05c6981830e06fc", 0);

        if(var_8f6d340ee3e19bb4 > 0) {
          var_295cea9484b9a76e = self.enemy_ai.health * var_8f6d340ee3e19bb4;
        }

        self.enemy_ai dodamage(var_295cea9484b9a76e, self.enemy_ai.origin);
      }

      self.enemy_ai.activity_instance = self;
      self.enemy_ai callback::add("on_zombie_ai_killed", &function_889b32aa01b00a54);
      self.enemy_ai hide();
      waitframe();
      function_b011cdb3bb6cd9e2(self.enemy_ai, prop);
      self.enemy_ai callback::callback("on_entity_revealed");
      thread function_2a34b0ff2bbbaa8d();
    }
  } else {
    println("<dev string:x24>");
  }

  if(!isDefined(prop)) {
    return;
  }

  playFX(utility::getfx("mimic_prop_rattle_fx"), prop.var_7182987893e7e3f9 + (0, 0, 16));
  prop.var_71c219f2ccf139c0 = undefined;
  function_584e7c0e026a0858(prop, 0);
}

function private function_b011cdb3bb6cd9e2(entity, prop) {
  if(entity.hidden_in_prop && entity.var_b1f3dccf5a1b9bb7 == prop) {
    return;
  }

  entity.hidden_in_prop = 1;
  entity.var_b1f3dccf5a1b9bb7 = prop;
  entity.var_abac37e07d347c0e = 1;
  entity.var_82209d06b3fad29d = prop.var_82209d06b3fad29d;
  entity setsolid(0);
  entity dontinterpolate();
  entity forceteleport(prop.var_7182987893e7e3f9, prop.enemy_angles);
  params = spawnStruct();
  params.prop = prop;
  entity callback::callback("on_entity_hidden_in_prop", params);

  if(!isDefined(prop.var_71c219f2ccf139c0)) {
    prop.var_71c219f2ccf139c0 = [];
  }

  prop.var_71c219f2ccf139c0[prop.var_71c219f2ccf139c0.size] = entity;
}

function private function_2a34b0ff2bbbaa8d() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  wait 1.5;

  if(randomfloat(1) > 0.5) {
    namespace_e81a4357e5094976::function_639b0047db8aec67(self, "prop_hunt_chase", self.playerparticipants);
    return;
  }

  foreach(player in self.playerparticipants) {
    namespace_3192fb6d0258167::function_cb4750c84882dd07("prop_hunt_chase_tacb", [player]);
  }
}

function private function_b55021e9366b3b48(delay = 0) {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(delay > 0) {
    wait delay;
  }

  if(self.enemy_ai) {
    playsoundatpos(self.enemy_ai.origin, "evt_mimic_prop_laugh");
  }
}

function private function_601679cd6f3679e6(prop) {
  return !isDefined(prop) || prop.was_destroyed;
}

function private function_67570254bc7a62d(prop) {
  prop.ignore_damage = 1;
}

function private function_ba2e35e4f860f8c3(prop) {
  return prop.ignore_damage;
}

function private function_584e7c0e026a0858(prop, var_44fcb185a56b5356) {
  if(!isDefined(prop)) {
    return;
  }

  level endon(#"game_ended");
  prop endon(#"death");
  function_67570254bc7a62d(prop);

  if(isDefined(prop.var_71c219f2ccf139c0)) {
    foreach(var_2ffcdb46889d1294 in prop.var_71c219f2ccf139c0) {
      if(isDefined(var_2ffcdb46889d1294)) {
        var_2ffcdb46889d1294 kill();
      }
    }
  }

  if(isDefined(prop.var_7182987893e7e3f9) && (var_44fcb185a56b5356 ?? 1)) {
    playFX(utility::getfx("mimic_prop_spawn_out_fx"), prop.var_7182987893e7e3f9);
    playsoundatpos(prop.var_7182987893e7e3f9 + (0, 0, 16), "evt_mimic_prop_hide");
    wait 0.5;
  }

  if(isDefined(prop)) {
    if(prop.var_8d4018f79df20166) {
      prop freescriptable();
      return;
    }

    prop setscriptablepartstate("base", "invisible");
    prop.was_destroyed = 1;
  }
}

function private function_889b32aa01b00a54(params) {
  activity_instance = self.activity_instance;

  if(!function_601679cd6f3679e6(self.activity_instance.var_efa144b8b7a1a94d["chest"])) {
    activity_instance function_10cb58a3cc92871f(activity_instance.var_efa144b8b7a1a94d["chest"]);
    activity_instance function_584e7c0e026a0858(activity_instance.var_efa144b8b7a1a94d["chest"]);
  }

  activity_instance function_8492e82467098012();
  activity_instance function_fd127d454f61bf67(params.eattacker);
}

function private function_10cb58a3cc92871f(prop) {
  if(prop) {
    playFX(utility::getfx("vfx_sat_ob_gameplay_chest_spawn"), prop.var_7182987893e7e3f9);
    spawn_options = common_item::function_bc5ff2958b71a708(prop.var_7182987893e7e3f9, prop.var_5c55ce52f938ece0);
    item_name = function_c11af7a197679429("itemspawnlist:ob_activity_itemspawnlist_prop_hunt", 1);
    item = common_item::function_61c2c0251e742ffd(item_name[0], undefined, spawn_options);
  }
}

function private function_402a098e7a3616d6() {
  if(self.chest) {
    self.chest freescriptable();
    self.chest = undefined;
  }
}

function private function_b14033639a7d25fd(prop) {
  if(prop) {
    playsoundatpos(prop.var_7182987893e7e3f9, "evt_mimic_prop_explo");
    playFX(utility::getfx("vfx_sat_ob_gameplay_chest_explosion"), prop.var_7182987893e7e3f9);
    self.var_5e814a9ac8bcab39 = undefined;

    if(self.var_91c91f4a631c481d.var_90d1306d7e12305d != "") {
      self.var_5e814a9ac8bcab39 = utility::spawn_model(self.var_91c91f4a631c481d.var_90d1306d7e12305d, prop.var_7182987893e7e3f9, prop.var_5c55ce52f938ece0);
      self.var_5e814a9ac8bcab39.navobstacle = createnavobstaclebyent(self.var_5e814a9ac8bcab39);
    }
  }
}

function private function_668f67fadaac885e() {
  if(self.var_5e814a9ac8bcab39) {
    if(self.var_5e814a9ac8bcab39.navobstacle) {
      destroynavobstacle(self.var_5e814a9ac8bcab39.navobstacle);
      self.var_5e814a9ac8bcab39.navobstacle = undefined;
    }

    self.var_5e814a9ac8bcab39 delete();
    self.var_5e814a9ac8bcab39 = undefined;
  }
}

function private function_1bd577639d29516a() {
  if(!self.var_91c91f4a631c481d.var_1992e9f2d8d63b4f) {
    return;
  }

  if(self.cradle_gas) {
    return;
  }

  if(self.var_efa144b8b7a1a94d.size <= 0) {
    return;
  }

  var_5b94d3c69127cff8 = 0;
  var_6934a70995445258 = (0, 0, 0);

  foreach(prop in self.var_efa144b8b7a1a94d) {
    if(prop) {
      var_6934a70995445258 += prop.origin;
      var_5b94d3c69127cff8++;
    }
  }

  if(var_5b94d3c69127cff8 <= 0) {
    return;
  }

  var_e5b65c8ccffc1c89 = var_6934a70995445258 / var_5b94d3c69127cff8;
  self.cradle_gas = spawnStruct();
  self.cradle_gas.origin = var_e5b65c8ccffc1c89;
  self.cradle_gas.angles = (0, 0, 0);
  self.cradle_gas.var_f93db2577c45daca = 0;

  switch (self.var_91c91f4a631c481d.var_c3b38142d86559e3) {
    case #"hash_6b6cac811631304c":
      self.cradle_gas.var_f93db2577c45daca = 0;
      break;
    case #"hash_3c9ad0c2a3118e56":
      self.cradle_gas.var_f93db2577c45daca = 1;
      break;
    case #"hash_3b50d37c95260bf4":
      self.cradle_gas.var_f93db2577c45daca = 2;
      break;
    case #"hash_55055ae08bb56e76":
      var_a1883aab929d7ad4 = -1;

      foreach(prop in self.var_efa144b8b7a1a94d) {
        dist = distance(prop.origin, var_e5b65c8ccffc1c89);

        if(dist > var_a1883aab929d7ad4) {
          var_a1883aab929d7ad4 = dist;
        }
      }

      if(var_a1883aab929d7ad4 < 350) {
        self.cradle_gas.var_f93db2577c45daca = 4;
      } else if(var_a1883aab929d7ad4 < 750) {
        self.cradle_gas.var_f93db2577c45daca = 5;
      } else {
        self.cradle_gas.var_f93db2577c45daca = 6;
      }

      break;
  }

  namespace_f30fb2b864275a6a::function_715467b4b7feb05a(self.cradle_gas, self.cradle_gas.var_f93db2577c45daca);
}

function private function_8492e82467098012() {
  if(self.cradle_gas) {
    namespace_f30fb2b864275a6a::function_ad1c37731b23fb82(self.cradle_gas);
    self.cradle_gas = undefined;
  }
}

function private function_8f1f2f52c53952d6() {
  function_584e7c0e026a0858(self.var_efa144b8b7a1a94d["prop"], 0);
  self.var_efa144b8b7a1a94d["prop"] = undefined;
  function_584e7c0e026a0858(self.var_efa144b8b7a1a94d["chest"], 0);
  self.var_efa144b8b7a1a94d["chest"] = undefined;
  function_584e7c0e026a0858(self.var_efa144b8b7a1a94d["enemy"], 0);
  self.var_efa144b8b7a1a94d["enemy"] = undefined;
  function_402a098e7a3616d6();
  function_668f67fadaac885e();
  function_8492e82467098012();

  if(isDefined(self.enemy_ai)) {
    self.enemy_ai kill();
    self.enemy_ai = undefined;
  }

  self notify(#"hash_848d4ead4f1c2967");
}

function private function_c0207e7eeb353fe1() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_d5067fa6581f1c54", 0)) {
      if(self.var_efa144b8b7a1a94d["<dev string:x4d>"]) {
        sphere(self.var_efa144b8b7a1a94d["<dev string:x4d>"].var_7182987893e7e3f9, 10, (0, 1, 0));
      }

      if(self.var_efa144b8b7a1a94d["<dev string:x52>"]) {
        sphere(self.var_efa144b8b7a1a94d["<dev string:x52>"].var_7182987893e7e3f9, 10, (1, 0, 0));
      }

      if(self.var_efa144b8b7a1a94d["<dev string:x58>"]) {
        sphere(self.var_efa144b8b7a1a94d["<dev string:x58>"].var_7182987893e7e3f9, 10, (0, 0, 1));
      }

      if(self.cradle_gas) {
        sphereradius = 0;
        var_b49d160ffff123ec = "<dev string:x5e>";

        switch (self.cradle_gas.var_f93db2577c45daca) {
          case 4:
            sphereradius = 350;
            var_b49d160ffff123ec = "<dev string:x5f>";
            break;
          case 5:
            sphereradius = 750;
            var_b49d160ffff123ec = "<dev string:x63>";
            break;
          case 6:
            sphereradius = 1500;
            var_b49d160ffff123ec = "<dev string:x67>";
            break;
          default:
            sphereradius = 10;
            break;
        }

        sphere(self.cradle_gas.origin, sphereradius, (1, 0, 1));
        print3d(self.cradle_gas.origin, "<dev string:x6b>" + var_b49d160ffff123ec, (1, 0, 1));
      }
    }

    if(getdvarint(@ "hash_10a54480fb7cac22", 0) == 1) {
      function_8f1f2f52c53952d6();
      setDvar(@ "hash_10a54480fb7cac22", 0);
      wait 3;
      function_c51116665050a573();
      function_1bd577639d29516a();
    }

    waitframe();
  }
}

function function_c618c8a3ae93e51() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
}

function function_fd127d454f61bf67(var_f6103868e784b475) {
  level endon(#"game_ended");
  self endon(#"instance_destroyed");

  if(var_f6103868e784b475) {
    player = undefined;

    if(isPlayer(var_f6103868e784b475)) {
      player = var_f6103868e784b475;
    } else if(var_f6103868e784b475.owner && isPlayer(var_f6103868e784b475.owner)) {
      player = var_f6103868e784b475.owner;
    }

    if(player) {
      if(!activity_participation::function_e7fc1202ac164928(self, var_f6103868e784b475)) {
        activity_participation::function_bc67362dace4370c(self, var_f6103868e784b475, "PlayerJoinedInteract");
      }
    }
  }

  wait 2;
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "prop_hunt_success", self.playerparticipants);
  activity_instance_common::endactivity(self, 1);
}

function function_97950394edb7ec46(player) {
  level endon(#"game_ended");
  activity_instance_common::endactivity(self, 0);
}

function function_fa2f344f6b58f3d8(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_d022d1b48a7a84e() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_3f8bff541fe4f43c(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function function_90ab6b048b1df98f(var_8fb6571535ac1544) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, 1);

  foreach(player in player_list) {
    namespace_3192fb6d0258167::function_cb4750c84882dd07("prop_hunt_brief" + "_hero", [player]);
  }
}

function function_c2eb887206f5775b(var_8fb6571535ac1544) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!isDefined(self.var_e497c4a1bad75046)) {
    self.var_e497c4a1bad75046 = [];
  }

  player_list = [];

  if(!self.enemy_ai) {
    foreach(player in var_8fb6571535ac1544.playerlist) {
      if(!arraycontains(self.var_e497c4a1bad75046, player)) {
        player_list[player_list.size] = player;
        self.var_e497c4a1bad75046[self.var_e497c4a1bad75046.size] = player;
      }
    }

    if(player_list.size > 0) {
      namespace_e81a4357e5094976::function_639b0047db8aec67(self, "prop_hunt_brief", player_list);
    }
  }

  function_76be2b682fbdb3a6(var_8fb6571535ac1544.playerlist);
}

function function_35aefd3ece26dfbf(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}

function function_292e55702b780de7(player) {
  if(!isarray(self.var_95f74407adf823c0)) {
    self.var_95f74407adf823c0 = [];
  }

  self.var_95f74407adf823c0[self.var_95f74407adf823c0.size] = player;

  if(self.var_7ede550baeb15767) {
    ob_story_mission_utils::function_ea26b2af32d9cfda(self.var_7ede550baeb15767, [player]);
    return;
  }

  var_29a7eebc5b503c0b = activity_instance_common::function_776ee11e7acc64a5(self);
  self.var_7ede550baeb15767 = ob_story_mission_utils::function_ab06e28322870f4(var_29a7eebc5b503c0b, 1500, [player]);
}

function private function_76be2b682fbdb3a6(player_list) {
  if(self.var_7ede550baeb15767 && isarray(self.var_95f74407adf823c0)) {
    ob_story_mission_utils::function_2006c93a321c0277(self.var_7ede550baeb15767, player_list);
    self.var_95f74407adf823c0 = arrayremove(self.var_95f74407adf823c0, player_list);
    self.var_95f74407adf823c0 = function_5713d46873b29625(self.var_95f74407adf823c0);

    if(self.var_934341f08db90d33.size == 0) {
      self.var_7ede550baeb15767 delete();
      self.var_7ede550baeb15767 = undefined;
    }
  }
}