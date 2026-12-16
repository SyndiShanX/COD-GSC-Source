/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1396905b844df2eb.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1d595888aac12e52;
#using scripts\mp\interaction.gsc;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_30a611dc97bb45c;
#using script_3ab6e780a7cbd499;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_7f34db4804afa52b;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_5c34884ba1fac301;

function private autoexec __init__system__() {
  system::register(#"hash_a033f84181783030", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_FLIGHT_SCHOOL", &function_a4e1a3d65197f910);
}

function function_a4e1a3d65197f910() {
  activity_common::function_944074f3079c1d4e("REV_OB_FLIGHT_SCHOOL", 0, &function_5138cd5ab78092d7);
  activity_common::function_944074f3079c1d4e("REV_OB_FLIGHT_SCHOOL", 1, &function_9b652d2f65a6d46f);
  activity_common::function_944074f3079c1d4e("REV_OB_FLIGHT_SCHOOL", 2, &function_87dcfc9f5af6326);
  activity_common::function_944074f3079c1d4e("REV_OB_FLIGHT_SCHOOL", 3, &function_e5c3f9974dd07894);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_cad72c963168f5e4, "REV_OB_FLIGHT_SCHOOL");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_155ba947c92c810b, "REV_OB_FLIGHT_SCHOOL");
  scriptable::scriptable_addusedcallbackbypart("sat_ob_flight_school_portal", &function_154c71bd0a2ec74b);
}

function function_5138cd5ab78092d7() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_c3eb528b7a35b871 = activity_instance_common::function_776ee11e7acc64a5(self);
  activity_instance.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  activity_instance.var_4555610f800bc20b = ["karm", "mars"];
  activity_instance thread function_8dbbb91a9d25fbb3();
  level._effect["vfx_sat_ob_gameplay_wc_teleport_screen"] = loadfxasset("vfx_sat_ob_gameplay_wc_teleport_screen");
  level._effect["vfx_sat_ob_gameplay_wc_butterflies_caught_screen"] = loadfxasset("vfx_sat_ob_gameplay_wc_butterflies_caught_screen");
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function function_9b652d2f65a6d46f() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  activity_instance thread debug_draw();

  thread function_8eeb50e8ea4082ae("<dev string:x24>");

  self.portal = spawnscriptable("sat_ob_flight_school_portal", self.var_599a45c993e5624e.origin, self.var_599a45c993e5624e.angles);
  self.portal setscriptablepartstate(#"sat_ob_flight_school_portal", #"usable");
  self.portal interaction::function_316e9b54139e4683(&function_aa270ed420d9073a);
  self.portal.activity_instance = self;
}

function function_87dcfc9f5af6326(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  function_7092dcd78054e094();

  thread function_8eeb50e8ea4082ae("<dev string:x35>" + (istrue(activity_succeeded) ? "<dev string:x3f>" : "<dev string:x49>"));
}

function function_e5c3f9974dd07894() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  function_7092dcd78054e094();
}

function private function_7092dcd78054e094() {
  if(self.portal) {
    self.portal freescriptable();
  }

  if(self.Butterfly) {
    self.Butterfly freescriptable();
  }
}

function function_cad72c963168f5e4(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  rewardamount = namespace_4a69edc3725e741::function_e55fda458ce2c4cc(self);
  namespace_9085ae059032a84f::function_37c078e2f8ea7dc(rewardamount, self, {
    #players: player_list
  });
  thread function_9635c966e96c7c19(player_list);
}

function function_155ba947c92c810b(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}

function function_8dbbb91a9d25fbb3() {
  self.var_599a45c993e5624e = utility::getStruct(self.varianttag + "_PORTAL", "target");
  self.var_73b7f451bba38256 = utility::getStructArray(self.var_599a45c993e5624e.target, "targetname");

  foreach(struct in self.var_73b7f451bba38256) {
    switch (struct.script_noteworthy) {
      case #"hash_82a752059c345694":
        self.teleport = struct;
        break;
      case #"hash_6797aa62e617d8e7":
        self.path_start = struct;
        break;
    }
  }

  self.var_9b6da1c3a3dea320 = [];
  self.var_7d4e3d37c2eb923a = [];
  self.var_9b6da1c3a3dea320[self.var_9b6da1c3a3dea320.size] = self.path_start;
  self.var_7d4e3d37c2eb923a[self.var_7d4e3d37c2eb923a.size] = self.path_start.origin;
  currnode = self.path_start;

  while(currnode.target) {
    nextnode = utility::getStruct(currnode.target, "targetname");

    if(isDefined(nextnode)) {
      self.var_9b6da1c3a3dea320[self.var_9b6da1c3a3dea320.size] = nextnode;
      self.var_7d4e3d37c2eb923a[self.var_7d4e3d37c2eb923a.size] = nextnode.origin;
      currnode = nextnode;
      nextnode = undefined;
      continue;
    }

    self.path_end = currnode;
    break;
  }

  self.var_6390b503f809b2f7 = 0;

  for(i = 0; i < self.var_7d4e3d37c2eb923a.size - 1; i++) {
    self.var_6390b503f809b2f7 += distancesquared(self.var_7d4e3d37c2eb923a[i], self.var_7d4e3d37c2eb923a[i + 1]);
  }
}

function function_154c71bd0a2ec74b(instance, part, state, player, bautouse, usestring) {
  if(!function_7e5ba29e60957a72(player)) {
    return;
  }

  activity_instance = instance.activity_instance;

  if(getdvarint(@ "hash_fd00fd074f57d58a", 0) != 0) {
    activity_instance.var_656b6232b953329 = getdvarint(@ "hash_fd00fd074f57d58a", 0);
  }

  if(!isDefined(activity_instance.var_656b6232b953329)) {
    activity_instance.var_656b6232b953329 = activity_instance.var_9b6da1c3a3dea320[0].speed ?? 435;
  }

  activity_instance.pathtime = sqrt(activity_instance.var_6390b503f809b2f7) / activity_instance.var_656b6232b953329;
  activity_participation::function_bc67362dace4370c(activity_instance, player);
  activity_instance.portal setscriptablepartstate(#"sat_ob_flight_school_portal", #"inactive");
  player setOrigin(activity_instance.teleport.origin);
  fx = playfxontagforclients(level._effect["vfx_sat_ob_gameplay_wc_teleport_screen"], player, "tag_origin", player);
  player setplayerangles(activity_instance.teleport.angles, 0);
  player skydive_beginfreefall();
  player setvelocity((40, 0, 0));
  player skydive_deployparachute();
  player thread function_c4e9314f7cfcfee0(activity_instance);
  activity_instance thread function_29507665d0e8ee9d();
}

function function_c4e9314f7cfcfee0(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"hash_d129577e7b132766");
  self endon(#"death");
  activity_instance waittill(#"hash_24273168078833cd");
  activity_instance.success = -1;
  activity_instance.var_c458b8bcad1fd7b4 = 0;
  var_37ea5e2c06111da8 = squared(768);
  var_bfc130dcbef6b4c7 = squared(3072);

  if(getdvarint(@ "hash_ba020d9d8eb3980a", 0)) {
    activity_instance thread function_17c95881a3b44b90(activity_instance.Butterfly);
  }

  wait 0.5;

  while(true) {
    var_cd5ee22c37f639d7 = distancesquared(self.origin, activity_instance.Butterfly.origin);

    if(self isonground() || self isswimming() || self isswimunderwater() || self function_fbf06f80548d841d() || var_cd5ee22c37f639d7 > squared(6500)) {
      activity_instance.success = 0;
      activity_instance.Butterfly setscriptablepartstate(#"base", #"Caught");
      break;
    } else if(var_cd5ee22c37f639d7 <= var_37ea5e2c06111da8 && activity_instance.success != 1) {
      activity_instance.success = 1;
      activity_instance.Butterfly setscriptablepartstate(#"base", #"Caught");
      fx = playfxontagforclients(level._effect["vfx_sat_ob_gameplay_wc_butterflies_caught_screen"], self, "tag_origin", self);
      break;
    } else if(var_cd5ee22c37f639d7 > var_37ea5e2c06111da8 && var_cd5ee22c37f639d7 < var_bfc130dcbef6b4c7 && activity_instance.success == -1 && !activity_instance.var_c458b8bcad1fd7b4) {
      activity_instance.var_c458b8bcad1fd7b4 = 1;
      namespace_e81a4357e5094976::function_639b0047db8aec67(activity_instance, "flight_school_close");
    }

    waitframe();
  }

  if(activity_instance.success) {
    activity_instance function_307596c9cbf00814(self);
  }

  activity_instance function_c53f05df3ccc2c74(activity_instance.success);
}

function private function_307596c9cbf00814(player) {
  activity_difficulty = region_difficulty_manager::function_e95a73996d4d3229(self.teleport.origin);
  var_4c4f5c340ebd1dab = [];
  var_16418eb0f6cb2d6a = [];

  foreach(instance in level.activities.instances) {
    if(activity_instance_common::getactivitytype(instance) == "REV_OB_PROP_HUNT" && activity_instance_common::getactivitystate(instance) == "Active") {
      var_4c4f5c340ebd1dab[var_4c4f5c340ebd1dab.size] = instance;
      var_73f0c35ee98b2c32 = activity_instance_common::function_776ee11e7acc64a5(instance);

      if(activity_difficulty == region_difficulty_manager::function_e95a73996d4d3229(var_73f0c35ee98b2c32)) {
        var_16418eb0f6cb2d6a[var_16418eb0f6cb2d6a.size] = instance;
      }
    }
  }

  if(var_4c4f5c340ebd1dab.size > 0) {
    if(isDefined(player.var_7ede550baeb15767)) {
      player.var_7ede550baeb15767 delete();
    }

    if(var_16418eb0f6cb2d6a.size > 0) {
      var_aa6d6d840ed1741c = var_16418eb0f6cb2d6a[randomint(var_16418eb0f6cb2d6a.size)];
    } else {
      var_aa6d6d840ed1741c = var_4c4f5c340ebd1dab[randomint(var_4c4f5c340ebd1dab.size)];
    }

    var_aa6d6d840ed1741c namespace_4668fbbf3c5f6051::function_292e55702b780de7(player);
  }
}

function function_29507665d0e8ee9d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_d129577e7b132766");
  self.Butterfly = spawnscriptable("sat_ob_flight_school_butterfly", self.var_7d4e3d37c2eb923a[0]);
  self.Butterfly setscriptablepartstate(#"base", #"active");

  if(!isDefined(self.var_ca9e0d1b3c75e401)) {
    self.var_ca9e0d1b3c75e401 = self.path_end.wait_time ?? 1;
  }

  self notify(#"hash_24273168078833cd");
  self.Butterfly utility::function_2159dd4196ff4b81(self.var_7d4e3d37c2eb923a, self.pathtime, 1, 0, 1, 0.5, 0.75, getdvarint(@ "hash_ba020d9d8eb3980a", 0));
  wait self.var_ca9e0d1b3c75e401;
  self.Butterfly setscriptablepartstate(#"base", #"Caught");
  function_c53f05df3ccc2c74(0);
}

function function_c53f05df3ccc2c74(success) {
  thread function_c25d9bbb7023761c(success);

  if(success) {
    activity_instance_common::endactivity(self, success);
    return;
  }

  self.portal setscriptablepartstate(#"sat_ob_flight_school_portal", #"usable");
  self.Butterfly setscriptablepartstate(#"base", #"Caught");

  foreach(player in self.playerparticipants) {
    activity_participation::function_61aa2b2879f2c0a2(self, player);
  }

  self notify(#"hash_d129577e7b132766");
}

function private function_9635c966e96c7c19(player_list) {
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "flight_school_brief", player_list);
  wait 0.5;
  overlord::function_29d8b7aaf2aa133a(player_list);

  foreach(player in player_list) {
    namespace_3192fb6d0258167::function_cb4750c84882dd07("flight_school_brief" + "_hero", [player]);
  }
}

function private function_c25d9bbb7023761c(success) {
  player_list = self.playerparticipants;

  if(overlord::function_dce0a14273dfa0a8(player_list)) {
    overlord::function_29d8b7aaf2aa133a(player_list);
    wait 0.25;
  }

  if(success) {
    namespace_e81a4357e5094976::function_639b0047db8aec67(self, "flight_school_success", player_list);
    return;
  }

  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "flight_school_fail", player_list);
}

function private function_7e5ba29e60957a72(player) {
  if(player isskydiving() || player function_41360f0bcfc012aa()) {
    return false;
  }

  return true;
}

function private function_aa270ed420d9073a(usable, player) {
  if(function_7e5ba29e60957a72(player)) {
    return {
      #string: &"SAT_OB_ACTIVITIES/ACTIVITY_FLIGHT_SCHOOL_USE_PORTAL", #type: "HINT_NOICON"};
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private debug_draw() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_ba020d9d8eb3980a", 0)) {}

    waitframe();
  }
}

function private function_8eeb50e8ea4082ae(text) {
  if(!getdvarint(@ "hash_ba020d9d8eb3980a", 0)) {
    return;
  }

  print3d(activity_instance_common::function_776ee11e7acc64a5(self) + (0, 0, 150), text, (1, 0, 0), 1, 1, 100, 1);
}

function function_17c95881a3b44b90(Butterfly) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_d129577e7b132766");
  Butterfly endon(#"death");
  radius = 768;
  vo = 1536;

  while(self.success == -1) {
    debug::drawsphere(Butterfly.origin, radius, 0.05, (1, 0, 0));
    debug::drawsphere(Butterfly.origin, vo, 0.05, (1, 1, 0));
    wait 0.05;
  }
}

# /