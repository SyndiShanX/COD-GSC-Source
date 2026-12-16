/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_96d3ed6f46e10f4.gsc
*********************************************/

#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_3528d80049ffbcc0;
#using script_3edd59d0d3fc3262;
#using script_400030cfadc03f31;
#using script_4e1f1a7ef824ddd5;
#using scripts\common\ai\aitypes\stealth.gsc;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_56e2519a4d33f9a2;
#using script_61b40095fd0502f0;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_6dcf9f54cbf3594f;
#using script_78c71390bb3043df;
#using script_86dd12fbdc320b2;
#using script_dfecf18a43ad5ed;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_sentry_turret;
#using scripts\mp\emp_debuff;
#using scripts\mp\gametypes\ob;
#using scripts\mp\loot\common_item;

#namespace namespace_20068dc888f24d36;

function autoexec main() {
  level callback::add("activities_registered", &function_14a82ff172667871);
  function_dc134e545eb7ba98();
  thread function_4c0c5c655fe0972e();
  level.var_35c0880def11b2c0 = throttle::throttle_initialize("setup_linked_activities", 1);
  var_bb86f77304f193c4 = ob::function_8e85a31e9afefe86();
  level.var_11d170def6f138c8 = var_bb86f77304f193c4.var_a70d76070fb9e40c;
  level.var_5ce446dbab1ef427 = [];
  level.var_548de8bedb4418f4 = [];
  level.var_548de8bedb4418f4["ob_ai_turret"] = &function_cdf739f72d3d5189;
  level.var_40ec5338fb7bc8ef = [];
  level.var_40ec5338fb7bc8ef["ob_ai_turret"] = &function_de2880eddd20e235;
  thread function_efd4bbd8925ab8b9();
}

function function_dc134e545eb7ba98() {
  if(!isDefined(level.sentrysettings["ai_sentry_turret"])) {
    ai_sentry_turret::init();
  }

  namespace_b5d6686c7416637::function_ee2d8b51c96bb64a();
}

function function_1467dab20b2d22() {
  var_687bebb4c84063f4 = [];

  foreach(var_f0690ab83c3d0b9a in level.var_5ce446dbab1ef427) {
    if(var_f0690ab83c3d0b9a.spawn_struct.activity_instance != self) {
      continue;
    }

    var_687bebb4c84063f4[var_687bebb4c84063f4.size] = var_f0690ab83c3d0b9a;

    if(!var_f0690ab83c3d0b9a.spawned) {
      continue;
    }

    if(var_f0690ab83c3d0b9a.entity) {
      var_f0690ab83c3d0b9a.spawn_struct.activity_instance[[level.var_40ec5338fb7bc8ef[var_f0690ab83c3d0b9a.var_bd47c1cd2f82c17f]]](var_f0690ab83c3d0b9a);
    }
  }

  foreach(var_f0690ab83c3d0b9a in var_687bebb4c84063f4) {
    level.var_5ce446dbab1ef427 = arrayremove(level.var_5ce446dbab1ef427, var_f0690ab83c3d0b9a);
  }
}

function function_dc1df167aa3886ac(struct, callback, owner, var_fde960703f3de0f, var_fde970703f3e042) {
  struct.var_bd47c1cd2f82c17f = "ob_ai_turret";
  struct.var_fde960703f3de0f = var_fde960703f3de0f;
  struct.var_fde970703f3e042 = var_fde970703f3e042;
  return function_c980b094258046b9(struct, callback, owner);
}

function private function_c980b094258046b9(struct, callback, owner) {
  struct.var_bcbe4f7f70951e0 = 1;
  struct.var_cf34d10873711169 = callback;
  struct.spawn_struct = {
    #owner: owner, #activity_instance: self
  };
  level.var_5ce446dbab1ef427[level.var_5ce446dbab1ef427.size] = struct;
}

function private function_efd4bbd8925ab8b9() {
  while(true) {
    foreach(var_5a21bb4fe9e30800 in level.var_5ce446dbab1ef427) {
      playersinradius = getplayersinradius(var_5a21bb4fe9e30800.origin, level.var_11d170def6f138c8);

      if(playersinradius.size != 0) {
        if(!var_5a21bb4fe9e30800.spawned) {
          var_5a21bb4fe9e30800.spawn_struct.activity_instance[[level.var_548de8bedb4418f4[var_5a21bb4fe9e30800.var_bd47c1cd2f82c17f]]](var_5a21bb4fe9e30800);
        }

        continue;
      }

      if(var_5a21bb4fe9e30800.spawned && var_5a21bb4fe9e30800.entity) {
        var_5a21bb4fe9e30800.spawn_struct.activity_instance[[level.var_40ec5338fb7bc8ef[var_5a21bb4fe9e30800.var_bd47c1cd2f82c17f]]](var_5a21bb4fe9e30800);
      }
    }

    wait 1;
  }
}

function private function_de2880eddd20e235(var_5a21bb4fe9e30800) {
  var_5a21bb4fe9e30800.entity notify(#"kill_turret", var_5a21bb4fe9e30800.var_fde960703f3de0f, var_5a21bb4fe9e30800.var_fde970703f3e042);
  namespace_10644456bd81b45c::function_360d7e0860217cf4(var_5a21bb4fe9e30800.entity);
  var_5a21bb4fe9e30800.entity = undefined;
  var_5a21bb4fe9e30800.spawned = 0;
}

function private function_cdf739f72d3d5189(var_5a21bb4fe9e30800) {
  sentry = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(var_5a21bb4fe9e30800);
  sentry.owner = var_5a21bb4fe9e30800.owner;
  sentry.var_927f7764d9634974 = 1;
  var_5a21bb4fe9e30800.spawned = 1;
  var_5a21bb4fe9e30800.entity = sentry;
  namespace_10644456bd81b45c::function_4d956586279ad989(sentry);

  if(isDefined(sentry.colmodel)) {
    sentry.colmodel show();
  }

  if(var_5a21bb4fe9e30800.var_cf34d10873711169) {
    sentry[[var_5a21bb4fe9e30800.var_cf34d10873711169]](var_5a21bb4fe9e30800.spawn_struct);
  }
}

function function_d12ca4c58fe5faf0() {
  if(!isDefined(level.var_43790746d71749a1)) {
    level.var_43790746d71749a1 = function_8c530571ebdae35a();
    level.var_43790746d71749a1.targetname = "fake_trap_owner";
  }

  return level.var_43790746d71749a1;
}

function function_8c530571ebdae35a(origin) {
  fakeent = utility::spawn_tag_origin(origin);
  fakeent.team = "team_hundred_ninety";
  return fakeent;
}

function function_311417deee5b4c1c(enabled = 1, goalradius = 600, var_fdb8cea7b59d24a7 = 1000, var_9527799d8958e9d8 = 1000, var_7dc98687161b176a = 1200, var_dbf2777cf444eb01 = 120) {
  self.var_a2591b7b6a16fd5d = enabled;
  self.var_98cf63ab16b959b0 = goalradius;
  self.var_a121ed2739a790f2 = var_fdb8cea7b59d24a7;
  self.var_4edc38d4c8a9c8a1 = var_9527799d8958e9d8;
  self.var_474b847739dc06a5 = var_7dc98687161b176a;
  self.var_67b408e641f22e42 = var_dbf2777cf444eb01;
}

function function_894ac80e038636c5(var_516c054ba706c01d, var_7e1db6942cd826d6, var_4555610f800bc20b, delay, var_bd72145694cf4d00, var_af3d85cfc12c8d60) {
  if(!activity_instance_common::isactivityinstance(self)) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_bdff29cb8b08ca81 = namespace_9085ae059032a84f::function_f9aac5b745dab95a(self);

  if(var_bdff29cb8b08ca81) {
    return;
  }

  if(!isDefined(var_7e1db6942cd826d6)) {
    var_7e1db6942cd826d6 = self.playerparticipants;
  }

  if(isDefined(delay)) {
    wait delay;
  }

  foreach(player in var_7e1db6942cd826d6) {
    if(isfunction(var_bd72145694cf4d00)) {
      var_516c054ba706c01d = [[var_bd72145694cf4d00]](player, var_516c054ba706c01d);
    }

    if(!isDefined(var_4555610f800bc20b)) {
      var_4555610f800bc20b = function_9394208f4c48dda0(var_516c054ba706c01d, player);
    }

    if(!isarray(var_4555610f800bc20b) || var_4555610f800bc20b.size == 0) {
      logstring("<dev string:x5c>" + var_516c054ba706c01d + "<dev string:x6d>");

      return;
    }

    handler = function_85000f9bc6872d03(var_4555610f800bc20b, player);

    if(!isstring(handler)) {
      assertmsg("<dev string:xaf>");
      return;
    }

    var_39b127242f3e06f0 = getDvar(@ "hash_e4a0f2e1f5ccb2f9", "<dev string:xcc>");

    if(var_39b127242f3e06f0 != "<dev string:xcc>") {
      handler = "<dev string:xcd>" + var_39b127242f3e06f0;
    }

    iprintlnbold("<dev string:xcf>" + handler + "<dev string:xd3>" + var_516c054ba706c01d + "<dev string:xf2>" + player.name + "<dev string:x102>");

    namespace_3192fb6d0258167::function_cb4750c84882dd07(var_516c054ba706c01d + handler, [player]);
    thread function_3d23ffc29175b666(var_516c054ba706c01d, handler, var_af3d85cfc12c8d60, player);
  }

  if(!isarray(var_7e1db6942cd826d6) || var_7e1db6942cd826d6.size == 0) {
    logstring("<dev string:x106>" + handler + "<dev string:x117>" + var_516c054ba706c01d + "<dev string:x120>");
    return;
  }

  broadcastinstancestructs = namespace_2aca03e533f9f843::function_a9c87ab2939586d3(var_516c054ba706c01d + handler, self);

  if(!isDefined(broadcastinstancestructs) || broadcastinstancestructs.size == 0) {
    logstring("<dev string:x106>" + handler + "<dev string:x117>" + var_516c054ba706c01d + "<dev string:x14c>");
    return;
  }

  foreach(struct in broadcastinstancestructs) {
    if(istrue(struct.broadcastdefinition.var_f5f468009a5b98c3) && isDefined(self.playerparticipants) && arraycontains(self.playerparticipants, var_7e1db6942cd826d6[0])) {
      logstring("<dev string:x106>" + handler + "<dev string:x117>" + var_516c054ba706c01d + "<dev string:x1c4>");
    }

    if(!namespace_e55955ff7520be97::function_a5abbbd5e6dac189(var_7e1db6942cd826d6[0], [self]) && !istrue(struct.broadcastdefinition.var_e3b59605ee21ecf9)) {
      var_4edddcd718cbf205 = namespace_e55955ff7520be97::function_e811448130016c90(var_7e1db6942cd826d6[0]);
      logstring("<dev string:x106>" + handler + "<dev string:x117>" + var_516c054ba706c01d + "<dev string:x205>" + var_4edddcd718cbf205.varianttag + "<dev string:x254>");
    }
  }

}

function private function_3d23ffc29175b666(var_d4fb4211fa314e58, handler, var_1883f7282ab188d7, player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  var_76af0e0f0c0290d1 = undefined;

  if(isfunction(var_1883f7282ab188d7)) {
    var_76af0e0f0c0290d1 = [[var_1883f7282ab188d7]](var_d4fb4211fa314e58 + handler);
  }

  if(isarray(var_76af0e0f0c0290d1)) {
    wait function_665586d27729aa6c(var_d4fb4211fa314e58 + handler);
    var_19a9b5fe9e231623 = function_f4eab4031266ea3b(var_76af0e0f0c0290d1[0], player);

    if(isDefined(var_76af0e0f0c0290d1[1])) {
      wait function_665586d27729aa6c(var_19a9b5fe9e231623);
      namespace_3192fb6d0258167::function_cb4750c84882dd07(var_76af0e0f0c0290d1[1] + handler, [player]);
    }
  }
}

function private function_9394208f4c48dda0(var_516c054ba706c01d, player) {
  var_4555610f800bc20b = [];
  var_b1ba7093e66d7dfb = namespace_9085ae059032a84f::function_4dbc827bb8b7e595(self).var_3184d3dd50546cc3;

  foreach(name, array in var_b1ba7093e66d7dfb) {
    var_8d680be882fb5389 = strtok(name, "_");

    if(var_8d680be882fb5389[0] == var_516c054ba706c01d) {
      var_4555610f800bc20b[var_4555610f800bc20b.size] = "_" + var_8d680be882fb5389[1];
    }
  }

  if(!namespace_299913de46d0a77::function_33ba444e74651c68(player, #"libra_complete")) {
    if(arraycontains(var_4555610f800bc20b, "_razor")) {
      var_4555610f800bc20b = arrayremove(var_4555610f800bc20b, "_razor");
    }
  }

  return var_4555610f800bc20b;
}

function private function_85000f9bc6872d03(var_4555610f800bc20b, player) {
  if(!isDefined(self.var_b91228339d5bfc5c)) {
    self.var_b91228339d5bfc5c = [];
  }

  if(!self.var_b91228339d5bfc5c[player.guid]) {
    self.var_b91228339d5bfc5c[player.guid] = function_fdd66c79e8313a16(player);
  }

  var_5042b16c0bc1b7f9 = arrayremove(["_karma", "_marshall"], self.var_b91228339d5bfc5c[player.guid]);
  var_58b81a3c3e0db0ed = arrayremove(var_4555610f800bc20b, var_5042b16c0bc1b7f9);
  handler = utility::array_random(var_58b81a3c3e0db0ed);
  assert(isDefined(handler));
  return handler;
}

function private function_fdd66c79e8313a16(player) {
  if(player.activities.var_3d924463fc53fc41) {
    var_d7101f8bdb5dbaf0 = utility::array_random(arrayremove(["_karma", "_marshall"], player.activities.var_3d924463fc53fc41));
  } else {
    var_d7101f8bdb5dbaf0 = utility::array_random(["_karma", "_marshall"]);
  }

  player.activities.var_3d924463fc53fc41 = var_d7101f8bdb5dbaf0;
  return var_d7101f8bdb5dbaf0;
}

function private function_f4eab4031266ea3b(var_516c054ba706c01d, player) {
  var_c95d888d0704ae2a = function_9394208f4c48dda0(var_516c054ba706c01d, player);
  handler = utility::array_random(var_c95d888d0704ae2a);
  namespace_3192fb6d0258167::function_cb4750c84882dd07(var_516c054ba706c01d + handler, [player]);
  return var_516c054ba706c01d + handler;
}

function function_665586d27729aa6c(var_8b4bf7272fe9636c) {
  var_bdff29cb8b08ca81 = namespace_9085ae059032a84f::function_f9aac5b745dab95a(self);

  if(var_bdff29cb8b08ca81 || !isDefined(var_8b4bf7272fe9636c)) {
    return 1;
  }

  waittime = 0;
  broadcastinstancestructs = namespace_2aca03e533f9f843::function_a9c87ab2939586d3(var_8b4bf7272fe9636c, self);

  foreach(struct in broadcastinstancestructs) {
    foreach(obj in struct.broadcastdataobjects) {
      if(isDefined(obj.var_3543d9eb46f58f8e)) {
        var_138292a1c3d19368 = getxhash(obj.var_3543d9eb46f58f8e);

        if(obj.isoverlordconversation) {
          waittime += overlord::function_e4b6b75b01ea6bc9(var_138292a1c3d19368);
          continue;
        }

        if(isnumber(level.overlord.events[var_138292a1c3d19368].timeout)) {
          waittime += level.overlord.events[var_138292a1c3d19368].timeout;
        }
      }
    }
  }

  return waittime + 0.5;
}

function function_4c0c5c655fe0972e() {
  utility::flag_wait("airdrop_init_crate_data");
  leveldata = airdrop::getleveldata("ob_activity_share_crate");
  leveldata.capturestring = &"mp/dmz_plunder_crate_capture";

  if(getdvarint(@ "ob_codmas", 0) || getdvarint(@ "hash_cccd37bc48ebd5b1", 0)) {
    leveldata.basemodel = "sat_ava_storage_lootbox_01_fxanim_ob_supply_codmas";
  } else {
    leveldata.basemodel = "sat_ava_storage_lootbox_01_fxanim_ob_supply";
  }

  leveldata.var_f49b9544396e05ea = undefined;
  leveldata.supportsownercapture = 0;
  leveldata.headicon = undefined;
  leveldata.usepriority = -1;
  leveldata.usefov = 180;
  leveldata.friendlyuseonly = 0;
  leveldata.ownerusetime = 2.5;
  leveldata.otherusetime = 2.5;
  leveldata.var_58f58ae1d854e3e4 = 1;
  leveldata.activatecallback = &function_7f76e63bb8238ac6;
  leveldata.capturecallback = &function_db9266f23db42e55;
  leveldata.destroycallback = &function_74534d028b3f4d69;
  leveldata.destroyoncapture = 0;
  leveldata.isdropcrate = 1;
  leveldata.nevertimeout = 1;
  leveldata.objectid = "override_locks";
}

function function_7f76e63bb8238ac6(isfirstactivation) {
  thread function_334c494526e2a75f();
}

function function_db9266f23db42e55(player) {
  function_23187fe8f3b5865e(player);
}

function function_74534d028b3f4d69(immediate) {}

function function_e7b18ae1138556ae(activityinstance, scriptkey) {
  crate = airdrop::dropcrate(undefined, undefined, "ob_activity_share_crate", self.origin, (0, randomfloat(360), 0), self.origin, undefined, 0);
  crate.disallowheadiconid = 1;
  crate.skipminimapicon = 1;

  if(isDefined(activityinstance)) {
    crate.varianttag = activityinstance.varianttag;
  }

  if(isDefined(scriptkey)) {
    crate.scriptkey = scriptkey;
  }
}

function function_334c494526e2a75f() {
  self endon(#"death");
  self endon(#"hash_b17503eeedff58a8");
  self physics_registerforcollisioncallback();

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);
    surface = physics_getsurfacetypefromflags(flag1);
    surfacetype = surface["name"];

    if(surfacetype == "surftype_water") {
      self.moverdoesnotkill = 1;
      return;
    }
  }
}

function function_35188a2507b69255(owner, origin, angles) {
  var_ca88cceb7a44579d = getdvarfloat(@ "hash_d52ed360881ff7ea", 0);
  var_87f1ca786683bb52 = getdvarint(@ "hash_e1f0699f852f9193", 2);
  region = region_difficulty_manager::function_f9fbb630598afdc7(origin);
  var_8372ee68470ae741 = randomfloat(1) < var_ca88cceb7a44579d || region.difficultyint < var_87f1ca786683bb52;

  if(var_8372ee68470ae741) {
    ground_drone_unit_mp::function_212cf2d1cbe3a717(origin);
    return;
  }

  function_ded5fcf7673a2ae6(owner, origin, angles);
}

function function_ded5fcf7673a2ae6(owner, origin, angles) {
  streakinfo = killstreak_utility::createstreakinfo("dawg");
  streakinfo.team = owner.team;
  streakinfo.var_8caa143e85b803d9 = 1;
  dawg_mp::function_d85e6a2236d6e603(owner, origin, angles, streakinfo);
}

function function_b231c81d76200f10(origin) {
  bundle = killstreak::function_85b2d8e857ab4898("ground_drone_unit");
  streakinfo = spawnStruct();
  streakinfo.owner = self;
  streakinfo.streakname = "ground_drone_unit";
  streakinfo.team = self.team;
  streakinfo.var_fc297c214692ba76 = 1;
  streakinfo.var_2cf65238266c20bc = 30;
  streakinfo.var_b60175dee49da226 = 30;
  streakinfo.bundle = bundle;

  if(!isDefined(self.var_c6ee3e42cdb9da0f)) {
    self.var_c6ee3e42cdb9da0f = 0;
  }

  self.var_c6ee3e42cdb9da0f++;
  thread ground_drone_unit_mp::function_bf849300daf6e7da(self, origin, streakinfo);
}

function function_23187fe8f3b5865e(player) {
  self notify(#"hash_b17503eeedff58a8");
  airdrop::makecrateunusable();
  var_6d008e54234e07b0 = function_11635f111a5a5ae3(self.origin);
  var_f67995529827f79 = common_cache::function_525b81b5b46043f7(self.scriptkey, var_6d008e54234e07b0);
  items = common_item::function_e36125b8d87d8baf(var_f67995529827f79.spawnlistname, var_f67995529827f79.spawncount);

  foreach(item in items) {
    common_cache::cache_additem(self, item, undefined, 0, player);
  }

  if(level.var_9afcf1fa7009bc81) {
    if(self getscriptableparthasstate(#"ob_supply_drop", #"fully_opening_unusable")) {
      self setscriptablepartstate(#"ob_supply_drop", #"fully_opening_unusable");
    }
  }

  wait 0.5;
  var_538c0694c880e740 = player squad_utility::getsquadmembers(undefined, 0);
  var_fe8bc670bd9cc44a = self getlinkedscriptableinstance();
  self.type = var_fe8bc670bd9cc44a.type;
  common_cache::function_871f547a119801cc(self, player, var_538c0694c880e740);
  var_9522501df385679d = self.var_9522501df385679d ? self.var_9522501df385679d : 30;
  thread function_ef1b5c1ce4991a7c(var_9522501df385679d);
}

function private function_ef1b5c1ce4991a7c(var_9522501df385679d) {
  self endon(#"entitydeleted");
  wait var_9522501df385679d;
  deletiondelay = level.framedurationseconds;
  self physicslaunchserver((0, 0, 0), (0, 0, 0));
  airdrop::deletecrate(deletiondelay);
}

function function_11635f111a5a5ae3(origin) {
  region = region_difficulty_manager::function_f9fbb630598afdc7(origin);
  zone_name = region.difficultyint >= 2 ? "difficulty" + region.difficultyint : "global";
  var_59f15d84cdc923a6 = getscriptbundlefieldvalues(level.gametypebundle.var_3842463aacfdc5ca, [#"zonedefs"]);

  foreach(entry in var_59f15d84cdc923a6.zonedefs) {
    if(entry.zonename == zone_name) {
      var_6d008e54234e07b0 = entry.zonedef;
      break;
    }
  }

  assert(isDefined(var_6d008e54234e07b0), "<dev string:x257>" + zone_name);
  return var_6d008e54234e07b0;
}

function function_fe0fd74238abb635(var_dfcc90112d3a793b, varianttag, var_78510a75a2d54955 = "Activity", additionalspawndata) {
  regions = region_difficulty_manager::function_4f8f6054ecabf2dc();

  foreach(region in regions) {
    instanceinfo = level.var_e607236b193eb0c1.activityinstances[var_78510a75a2d54955][region.index][var_dfcc90112d3a793b][varianttag];
    var_c233e7a3293d7096 = level.var_e607236b193eb0c1.var_559750d3b21f479f[var_78510a75a2d54955][region.index][var_dfcc90112d3a793b][varianttag];

    if(var_c233e7a3293d7096) {
      return;
    }

    if(instanceinfo) {
      return namespace_f072bc6489450c19::function_d65108bd52726c7c(instanceinfo, additionalspawndata);
    }
  }

  assertmsg(varianttag + "<dev string:x276>");
}

function function_79fdb88a3c375980(targetname, team) {
  var_aee5186e591de3b2 = getnoentvolumearray(targetname, #targetname);

  if(isDefined(var_aee5186e591de3b2)) {
    self.var_cda3c8ba56eda64a = [];

    foreach(var_43aedf856cd54ff5 in var_aee5186e591de3b2) {
      if(var_43aedf856cd54ff5.target == self.varianttag) {
        half_size = var_43aedf856cd54ff5 getboundshalfsize();
        var_12aadf5d8bbfdafd = createnavbadplacebybounds(var_43aedf856cd54ff5.origin, half_size, var_43aedf856cd54ff5.angles, team);
        self.var_cda3c8ba56eda64a[self.var_cda3c8ba56eda64a.size] = var_12aadf5d8bbfdafd;
      }
    }

    if(self.var_cda3c8ba56eda64a.size == 0) {
      self.var_cda3c8ba56eda64a = undefined;
      return;
    }

    thread function_c8d177422310b57e();
  }
}

function private function_c8d177422310b57e() {
  utility::waittill_any("activity_ended", "instance_destroyed");

  if(isDefined(self.var_cda3c8ba56eda64a)) {
    foreach(var_12aadf5d8bbfdafd in self.var_cda3c8ba56eda64a) {
      destroynavobstacle(var_12aadf5d8bbfdafd);
    }

    self.var_cda3c8ba56eda64a = undefined;
  }
}

function function_aaf7ae640bd564ff(scriptkey, origin, angles, var_dc52ed27bb340e19, payload) {
  var_16d763e03ef0bbc = undefined;

  if(isstruct(var_dc52ed27bb340e19)) {
    var_16d763e03ef0bbc = var_dc52ed27bb340e19;
  } else if(isstring(var_dc52ed27bb340e19)) {
    var_16d763e03ef0bbc = getscriptbundlefieldvalues("itemspawnzonedef:" + var_dc52ed27bb340e19, [#"hash_32a95aa45b53f917"]);
  } else {
    var_16d763e03ef0bbc = common_item::function_f852430ffb889f14(origin, [#"hash_32a95aa45b53f917"]);
  }

  if(!isDefined(var_16d763e03ef0bbc)) {
    if(isDefined(var_dc52ed27bb340e19)) {
      assertmsg("<dev string:x281>" + getxhashsourcename(scriptkey) + "<dev string:x2cb>" + origin + "<dev string:x2d9>" + var_dc52ed27bb340e19 + "<dev string:x30a>");
      return;
    }

    assertmsg("<dev string:x281>" + getxhashsourcename(scriptkey) + "<dev string:x2cb>" + origin + "<dev string:x30d>");

    return;
  }

  foreach(var_ed138fd6cba553a4 in var_16d763e03ef0bbc.var_a72bc938c97bce90) {
    if(var_ed138fd6cba553a4.scriptkey == scriptkey) {
      spawn_options = common_item::function_65c7b093a7001815(origin);
      var_c7c306b169cf129b = common_item::function_38cde6a6acb68ea6(var_ed138fd6cba553a4.itemspawnlist, var_ed138fd6cba553a4.var_71cdf4b87112e3c1, spawn_options);
      return var_c7c306b169cf129b;
    }
  }
}

function function_e71ebb740229bec2(agent) {
  if(agent.subclass != "dawg") {
    return;
  }

  agent stealth::initstealthfunctions();
  var_96a3b9e5df3a174b = function_d12ca4c58fe5faf0();
  agent dawg::function_870a7c5b157cdffb(var_96a3b9e5df3a174b);
  agent emp_debuff::set_apply_emp_callback(&dawg::function_6370ac38d5ee2ad8);
  emp_debuff::add_emp_ent(agent);
  agent emp_debuff::set_clear_emp_callback(&dawg::function_2fa2fb155fd9df11);
  agent.owner = undefined;
  agent function_54d3d4ceb3d0bc90();
}

function private function_e10336e3f6e6a7b1(instance) {
  var_adaa36a32f5a1ca2 = {
    #activitycategory: instance.class, #region: instance.region, #activitytype: instance.type
  };

  if(!namespace_f072bc6489450c19::function_1d95b7e579d89404(var_adaa36a32f5a1ca2, [])) {
    return false;
  }

  if(!namespace_f072bc6489450c19::function_f1d8de22c8cc2109(instance, [])) {
    return false;
  }

  if(!namespace_f072bc6489450c19::function_b5bdbf846da577f(instance, [])) {
    return false;
  }

  if(!namespace_f072bc6489450c19::function_f450550b51bd8fb5(instance, [])) {
    return false;
  }

  return true;
}

function private function_e1d5d0c34db38204(instance) {
  namespace_f072bc6489450c19::function_d65108bd52726c7c(instance);
  logstring("MSQ1 activity: spawn " + instance.name);
  return true;
}

function private function_be422943b242605c() {
  level endon(#"game_ended");
  namespace_f072bc6489450c19::function_103595523f2a56a(0);
  var_6cbbd76bc9c42399 = [];
  var_436c3e7dc285647c = [];

  foreach(instance in level.var_e607236b193eb0c1.var_5992a4946aeeca5a) {
    if(!function_e10336e3f6e6a7b1(instance)) {
      continue;
    }

    if(instance.type == "REV_OB_HEIST") {
      var_6cbbd76bc9c42399[var_6cbbd76bc9c42399.size] = instance;
      continue;
    }

    if(instance.type == "REV_OB_MERC_STRONGHOLD") {
      var_436c3e7dc285647c[var_436c3e7dc285647c.size] = instance;
      continue;
    }

    if(function_e1d5d0c34db38204(instance)) {
      waitframe();
    }
  }

  var_965cb4870b783a5b = 0;

  if(var_6cbbd76bc9c42399.size > 0 && var_436c3e7dc285647c.size > 2) {
    var_436c3e7dc285647c = arrayrandomize(var_436c3e7dc285647c);
    var_965cb4870b783a5b = 2;
    logstring("MSQ1 activity: Luck strongholds that chosen by His myjesty Heist contract is [" + var_436c3e7dc285647c[0].name + " ] and [ " + var_436c3e7dc285647c[1].name + " ]");
  }

  for(i = var_965cb4870b783a5b; i < var_436c3e7dc285647c.size; i++) {
    if(function_e1d5d0c34db38204(var_436c3e7dc285647c[i])) {
      waitframe();
    }
  }

  foreach(instance in var_6cbbd76bc9c42399) {
    if(function_e1d5d0c34db38204(instance)) {
      waitframe();
    }
  }

  namespace_f072bc6489450c19::function_103595523f2a56a(1);
}

function private function_14a82ff172667871(params) {
  if(getDvar(@ "hash_7e309d3e43728293", "")) {
    thread function_dd66ed5f8dd7eb36();
    return;
  }

  if(getdvarint(@ "hash_ea7bd6b0dd54ecb7", 0)) {
    thread function_be422943b242605c();
    return;
  }
}

function private function_dd66ed5f8dd7eb36() {
  value = getDvar(@ "hash_7e309d3e43728293", "");

  if(value) {
    namespace_f072bc6489450c19::function_103595523f2a56a(0);
    activities = strtoksubstr(value, ",");

    foreach(varianttag in activities) {
      instance = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[varianttag];

      if(instance) {
        namespace_f072bc6489450c19::function_d65108bd52726c7c(instance);
        waitframe();
      }
    }
  }
}

function function_32cfd42b1e17145d(var_edd0cb6e9ee724e9) {
  if(!var_edd0cb6e9ee724e9) {
    if(isDefined(self.varianttag) && isDefined(self.var_c331eec35ae09a48.var_beec06aae23869c2.script_noteworthy)) {
      var_edd0cb6e9ee724e9 = "covernode_" + self.varianttag + "_" + self.var_c331eec35ae09a48.var_beec06aae23869c2.script_noteworthy;
    } else if(isDefined(self.varianttag)) {
      var_edd0cb6e9ee724e9 = "covernode_" + self.varianttag;
    }
  }

  cover_nodes = getnodearray(var_edd0cb6e9ee724e9, "targetname");

  if(cover_nodes.size > 0) {
    self.cover_nodes = cover_nodes;

    foreach(cover_node in cover_nodes) {
      cover_node connectnode();
    }
  }
}

function function_efed3b94b1f93a() {
  if(isDefined(self.cover_nodes) && self.cover_nodes.size > 0) {
    foreach(cover_node in self.cover_nodes) {
      cover_node disconnectnode();
    }

    self.cover_nodes = undefined;
  }
}

function function_874e81c0026b5e0(goal_origin, var_4932351c347ad33e = 128, var_deddc4f619cd984d = 256, update_interval = 2, var_88424c994ba0612b = 1, var_f51d636418f75989 = 30) {
  self endon(#"death");

  if(!isDefined(level.agent_keep_rushing_to_goal_throttle)) {
    level.agent_keep_rushing_to_goal_throttle = throttle::throttle_initialize("agent_keep_rushing_to_goal_throttle", 3);
  }

  wait_time = 0;

  while(wait_time < var_f51d636418f75989) {
    if(!self.var_9bc2950232e77f84) {
      throttle::throttle_wait_in_queue(level.agent_keep_rushing_to_goal_throttle, self);
      thread ai_behavior::function_ec43a817c7bf1915(self, goal_origin, var_4932351c347ad33e, var_deddc4f619cd984d);
    }

    interval = update_interval + randomfloat(var_88424c994ba0612b);
    wait interval;
    wait_time += interval;
  }
}

function function_b701238b439c04f4(var_dcea444b7e482c1, var_3c03fedd144ecd48, var_8bdd5b4fce6489c1) {
  self.var_55bcb1f81e429cb1 = 1;
  var_5ec3ba15b2917d51 = 360 / var_dcea444b7e482c1;

  for(i = 0; i < var_dcea444b7e482c1; i++) {
    var_738b5e1306edaa79 = anglesToForward((0, var_5ec3ba15b2917d51 * i, 0)) * var_3c03fedd144ecd48;
    var_1b838ea3aaad9d30 = coordtransform(var_738b5e1306edaa79, self.origin, self.angles);
    var_755274a3ed85f55e = vectortoangles(var_1b838ea3aaad9d30 - self.origin);
    self.chevrons[i] = spawnscriptable(var_8bdd5b4fce6489c1, var_1b838ea3aaad9d30, var_755274a3ed85f55e);
  }
}

function function_52548dcec01f46ba(state) {
  foreach(chevron in self.chevrons) {
    chevron utility::function_32b24db3127bff40(#"chevron", state);
  }
}

function function_26da86cb8a2a941f() {
  foreach(chevron in self.chevrons) {
    chevron freescriptable();
  }

  self.var_55bcb1f81e429cb1 = 0;
}

function function_4ad66bfa02812252(var_1826c277a3628f5e, var_e66d57e7081ef219, var_ef6edb3c0c32d200, var_108248b18fdc4985 = 512) {
  self.var_cff0b3fd3f8aae9e = [];

  foreach(struct in var_e66d57e7081ef219) {
    if(isDefined(struct.script_noteworthy)) {
      vehicle_ref = struct.script_noteworthy;
    } else {
      vehicle_ref = var_1826c277a3628f5e;
    }

    spawn_data = spawnStruct();
    spawn_data.origin = struct.origin + (0, 0, 128);
    spawn_data.angles = struct.angles;
    var_e23b23a888765dc6 = entity::getentitiesinradius(spawn_data.origin, var_108248b18fdc4985, undefined, undefined, trace::create_vehicle_contents());

    if(!var_e23b23a888765dc6.size) {
      vehicle = namespace_10644456bd81b45c::function_5833e4ba6b50b615(vehicle_ref, spawn_data);
    }

    if(isDefined(vehicle)) {
      self.var_cff0b3fd3f8aae9e[self.var_cff0b3fd3f8aae9e.size] = vehicle;
    }

    waitframe();
  }

  if(self.var_cff0b3fd3f8aae9e.size > 0) {
    thread function_676342913dd13593(self.var_cff0b3fd3f8aae9e, ["activity_ended", "instance_destroyed"], var_ef6edb3c0c32d200);
  }
}

function private function_676342913dd13593(var_2ce6b8a691499a8, var_87f96a04e1e3dc5c, var_ef6edb3c0c32d200) {
  utility::waittill_any_in_array(var_87f96a04e1e3dc5c);

  foreach(vehicle in var_2ce6b8a691499a8) {
    if(isDefined(vehicle)) {
      vehicle thread function_16f13e7feb0abb24(var_ef6edb3c0c32d200);
    }
  }
}

function function_16f13e7feb0abb24(radius, var_5a186a64e60d7dfc = 1) {
  self notify(#"hash_6cd7f5cf4c74649d");
  self endon(#"hash_6cd7f5cf4c74649d");
  self endon(#"death");
  self endon(#"entitydeleted");
  assert(isDefined(self.origin));

  while(isDefined(self)) {
    players = getplayersinradius(self.origin, radius);

    if(players.size == 0) {
      if(vehicle::is_vehicle()) {
        self.dontspawnhusk = 1;
        level thread vehicle::death(self);
      } else if(isent(self)) {
        self delete();
      } else if(self isscriptableinstance()) {
        self freescriptable();
      } else {
        assert(0, "<dev string:x33a>");
      }

      break;
    }

    wait var_5a186a64e60d7dfc;
  }
}

function function_468428fa3b477b54(radius = 5000, var_fce7b7508499cf28 = 0, aliveonly = 0) {
  var_7c46081318abb35c = squad_utility::getsquadmembers(undefined, aliveonly);
  var_984fd6b37ee7aa52 = [];

  foreach(player in var_7c46081318abb35c) {
    if(player == self && var_fce7b7508499cf28) {
      continue;
    }

    if(distancesquared(self.origin, player.origin) <= squared(radius)) {
      var_984fd6b37ee7aa52[var_984fd6b37ee7aa52.size] = player;
    }
  }

  return var_984fd6b37ee7aa52;
}

function function_fd8fc0e0d2300792(vector) {
  if(!isvector(vector)) {
    assertmsg("<dev string:x385>");
    return vector;
  }

  return (int(vector[0]), int(vector[1]), int(vector[2]));
}

function function_e710f3efecb65567(player_array, target_position, radius) {
  foreach(player in player_array) {
    if(distance(player.origin, target_position) <= radius) {
      return true;
    }
  }

  return false;
}

function function_2ffc785b6076484e(player_array, target_position) {
  if(!isDefined(level.var_5b5a91e46581b112)) {
    level.var_5b5a91e46581b112 = trace::create_contents(0, 1, 0, 1, 0, 0, 1);
  }

  foreach(player in player_array) {
    eye_origin = player getEye();
    var_ccfa2af346f600c4 = utility::within_fov(eye_origin, player getplayerangles(), target_position, 0.5);

    if(var_ccfa2af346f600c4) {
      var_6be9a52c17146a88 = [];

      if(trace::ray_trace_passed(eye_origin, target_position + (0, 0, 80), var_6be9a52c17146a88, level.var_5b5a91e46581b112)) {
        return true;
      }
    }
  }

  return false;
}

function function_798aace978e876b() {
  self endon(#"death");
  var_138c9a64fe99e71f = 60;

  while(self && var_138c9a64fe99e71f > 0) {
    if(utility::ispointinwater(self gettagorigin("j_head"))) {
      self kill();
      break;
    }

    wait 1;
    var_138c9a64fe99e71f -= 1;
  }
}

function function_548f297989e14598(cyst) {
  if(!isDefined(level.ob.cysts)) {
    level.ob.cysts = [];
  }

  if(!arraycontains(level.ob.cysts, cyst)) {
    level.ob.cysts[level.ob.cysts.size] = cyst;
  }
}

function function_f257a06b8f9e4c53(cyst) {
  if(level.ob.cysts && arraycontains(level.ob.cysts, cyst)) {
    level.ob.cysts = arrayremove(level.ob.cysts, cyst);
  }
}