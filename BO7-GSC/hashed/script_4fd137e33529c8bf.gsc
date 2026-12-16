/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4fd137e33529c8bf.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_53c2c322b3861114;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\cap;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_activity_vo_utility;
#using scripts\ob\ob_interactions_util;

#namespace namespace_9e6fab7d8856375d;

function private autoexec __init__system__() {
  system::register(#"hash_eef44bb6850a7d0c", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_PACKAGE_THIEF", &function_ef8ff597a46b825a);
}

function function_ef8ff597a46b825a() {
  activity_common::function_944074f3079c1d4e("REV_OB_PACKAGE_THIEF", 0, &function_2fa48ebf470b3d95);
  activity_common::function_944074f3079c1d4e("REV_OB_PACKAGE_THIEF", 1, &function_80eecf9fdc43d31d);
  activity_common::function_944074f3079c1d4e("REV_OB_PACKAGE_THIEF", 2, &function_2895668eac2c9374);
  activity_common::function_944074f3079c1d4e("REV_OB_PACKAGE_THIEF", 3, &function_afbb21b94ef803d2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_d5732533db8bb3e4, "REV_OB_PACKAGE_THIEF");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_8d1d6c04f3945b0b, "REV_OB_PACKAGE_THIEF");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_4b3d325d1d0926c7, "REV_OB_PACKAGE_THIEF");
  scriptable::scriptable_addusedcallbackbypart("ob_package_thief", &function_a2bfc3076879cb2b);
}

function function_2fa48ebf470b3d95() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_c4ba58fd936d79f1 = utility::getStruct(self.varianttag, "script_noteworthy");
  self.var_a68b3ac50253f950 = utility::getStructArray(self.var_c4ba58fd936d79f1.targetname, "target");
  self.var_369899dfb4307e2b = self.var_91c91f4a631c481d.packagetimer * 1000;
  self.var_3d622829ebc7d77f = 0;
  self.var_ef91e219ccc2f707 = 0;
  self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.var_c4ba58fd936d79f1.origin);

  if(self.difficulty_region == "difficulty_undefined") {
    self.difficulty_region = "difficulty_easy";
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function function_80eecf9fdc43d31d() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  activity_instance thread debug_draw();

  thread function_8eeb50e8ea4082ae("<dev string:x24>");

  function_5c9c1876dc8d1ed4();
  self.var_8e2790cc4afc8385 = spatial_zone_container::function_f7fc3e6c249a8256(self, "Awareness_Zone");
  self waittill(#"hash_cdf4f5fcc2412d48");
  wait 0.1;
  thread function_236fcf19848876bd();
}

function function_236fcf19848876bd() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(activity_instance.var_3d622829ebc7d77f < activity_instance.var_a68b3ac50253f950.size) {
    wait 0.1;
  }

  thread function_666f6243f2c6ca55(activity_instance);

  if(isDefined(activity_instance) && activity_instance_common::getactivitystate(activity_instance) == "Active") {
    if(self.var_ef91e219ccc2f707 > 0) {
      if(self.var_ef91e219ccc2f707 == self.var_a68b3ac50253f950.size) {
        namespace_e81a4357e5094976::function_3a48100939e009e9(self, "package_thief_success");
      } else {
        namespace_e81a4357e5094976::function_3a48100939e009e9(self, "package_thief_success_minor");
      }

      activity_instance_common::endactivity(activity_instance, 1);
      return;
    }

    namespace_e81a4357e5094976::function_3a48100939e009e9(self, "package_thief_fail");
    activity_instance_common::endactivity(activity_instance, 0);
  }
}

function private function_666f6243f2c6ca55(activity_instance) {
  if(!isDefined(activity_instance)) {
    assert(0);
    return;
  }

  crates = activity_instance.var_a68b3ac50253f950;
  wait 10;

  foreach(crate in crates) {
    if(crate.scriptable isscriptableinstance()) {
      if(crate.scriptable.var_8d4018f79df20166) {
        crate.scriptable freescriptable();
        continue;
      }

      crate.scriptable setscriptablepartstate("ob_package_thief", "hidden");
    }
  }
}

function function_2895668eac2c9374(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  function_7092dcd78054e094();

  thread function_8eeb50e8ea4082ae("<dev string:x35>" + (istrue(activity_succeeded) ? "<dev string:x3f>" : "<dev string:x49>"));
}

function function_afbb21b94ef803d2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  function_7092dcd78054e094();
}

function private function_7092dcd78054e094() {
  thread namespace_76de21d55cf80789::function_ef590f5a067bcaf5();

  if(isDefined(self.var_671b55344bb0546d)) {
    function_b43716082f77e5e5(self.var_671b55344bb0546d);
  }
}

function function_d5732533db8bb3e4(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  var_29047ddb8e61612d = self.var_3d622829ebc7d77f ?? 0;
  maxprogress = self.var_a68b3ac50253f950.size ?? 1;
  ob_activity_definition_utils::function_f23bdcfc447427ae(var_8fb6571535ac1544.playerlist, var_29047ddb8e61612d, maxprogress);
}

function function_8d1d6c04f3945b0b(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}

function function_4b3d325d1d0926c7(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  namespace_e81a4357e5094976::function_3a48100939e009e9(self, "package_thief_brief", player_list);
}

function function_5c9c1876dc8d1ed4() {
  var_d80782906943f6df = 0;

  foreach(crate in self.var_a68b3ac50253f950) {
    var_6320bcfa5b566dd5 = utility::function_b7f3d374aa10aa51("info_act", "script_noteworthy", crate.origin, 200);
    crate.var_f194826f8ca6ae47 = utility::array_random(var_6320bcfa5b566dd5);
    crate.scriptable = function_7d06529e92c3cedd(self.varianttag + "_crate" + var_d80782906943f6df + 1);

    if(!crate.scriptable) {
      crate.scriptable = spawnscriptable("sat_ob_package_thief_crate", crate.origin, crate.angles);
      crate.scriptable.var_8d4018f79df20166 = 1;
    }

    var_d80782906943f6df += 1;
    crate.scriptable setscriptablepartstate("ob_package_thief", "usable");
    crate.scriptable.owner = crate;
    crate.activity_instance = self;
    crate.ai = [];
    crate.timer = spawnStruct();
    crate.scriptable function_7653c765b6c7b815();
    crate.var_927575711a3abcf7 = 0;
    crate function_8bbba7d090c00042();
    crate thread function_4e866ad0928b3da3(crate.var_f194826f8ca6ae47);
    crate thread function_30cdafb18be22e3c();
  }
}

function private function_7d06529e92c3cedd(name) {
  var_7f4cc2e243f30392 = getentitylessscriptablearray(name, #targetname);

  if(var_7f4cc2e243f30392.size == 1) {
    return var_7f4cc2e243f30392[0];
  }
}

function function_4e866ad0928b3da3(info_act) {
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  self endon(#"destroyed");
  self endon(#"hash_355ca991f3e29d6b");
  self waittill(#"agent_spawned");
  self.ai[0] thread function_5598863e8b94707d(self, 1);
  self waittill(#"hash_96392a920775706");
  self.timer.count = 0;
  self.timer.var_2611f58d4c6de5e6 = gettime();

  while(self.timer.count <= self.activity_instance.var_369899dfb4307e2b) {
    currtime = gettime();

    if(self.var_927575711a3abcf7) {
      self.timer.count += currtime - self.timer.var_2611f58d4c6de5e6;
    }

    self.timer.var_2611f58d4c6de5e6 = currtime;
    wait 0.1;
  }

  if(isalive(self.var_771efff34c178381)) {
    self.var_771efff34c178381 thread function_42fedb70c9894357();
  }

  wait 0.1;

  if(self.timer.count >= self.activity_instance.var_369899dfb4307e2b) {
    thread function_2f7bbbc5012b340f();
    self.activity_instance.var_3d622829ebc7d77f++;
    namespace_9085ae059032a84f::updateprogress(self.activity_instance.var_3d622829ebc7d77f, self.activity_instance);
    wait 0.5;

    if(self.activity_instance.var_3d622829ebc7d77f < self.activity_instance.var_a68b3ac50253f950.size - 1) {
      namespace_e81a4357e5094976::function_3a48100939e009e9(self.activity_instance, "package_thief_crates");
    }

    if(self.activity_instance.var_3d622829ebc7d77f == self.activity_instance.var_a68b3ac50253f950.size - 1) {
      namespace_e81a4357e5094976::function_3a48100939e009e9(self.activity_instance, "package_thief_crates1");
    }

    self notify(#"hash_355ca991f3e29d6b");
  }
}

function function_30cdafb18be22e3c() {
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  self endon(#"destroyed");
  self endon(#"hash_355ca991f3e29d6b");

  while(!isDefined(self.timer.count)) {
    wait 0.1;
  }

  duration = self.activity_instance.var_369899dfb4307e2b;
  scriptable = self.scriptable;
  scriptable setscriptablepartstate("icon", "idle");

  while(self.timer.count < duration * 0.66) {
    wait 0.1;
  }

  namespace_e81a4357e5094976::function_3a48100939e009e9(self.activity_instance, "package_thief_soldiers");
  scriptable setscriptablepartstate("icon", "caution");
}

function private function_a2bfc3076879cb2b(instance, part, state, player, bautouse, usestring) {
  activity_instance = instance.owner.activity_instance;
  var_a8839a94f36d1f2e = isPlayer(player) && isalive(player) && !player.inlaststand && !player isreloading() && !player isgestureplaying();

  if(!activity_instance || !var_a8839a94f36d1f2e) {
    return;
  }

  instance thread function_769875f2a183f4d(player);
}

function function_769875f2a183f4d(player) {
  player endon(#"disconnect");
  self disablescriptableplayeruse(player);
  var_fab006cdb4f6e516 = ob_interactions_util::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, undefined, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  self enablescriptableplayeruse(player);

  if(var_fab006cdb4f6e516) {
    self setscriptablepartstate(#"ob_package_thief", #"hidden");
    self.owner.activity_instance.var_3d622829ebc7d77f++;
    self.owner.activity_instance.var_ef91e219ccc2f707++;
    namespace_9085ae059032a84f::updateprogress(self.owner.activity_instance.var_3d622829ebc7d77f, self.owner.activity_instance);
    thread function_96c8d984a8135ed7(self.owner.activity_instance.var_3d622829ebc7d77f);
  }
}

function private function_96c8d984a8135ed7(var_3d622829ebc7d77f) {
  switch (var_3d622829ebc7d77f) {
    case 1:
      namespace_20068dc888f24d36::function_aaf7ae640bd564ff(#"hash_f844c1b950d586c4", self.origin, self.angles);
      break;
    case 2:
      namespace_20068dc888f24d36::function_aaf7ae640bd564ff(#"hash_f84ec3b950dddeaf", self.origin, self.angles);
      break;
    case 3:
      namespace_20068dc888f24d36::function_aaf7ae640bd564ff(#"hash_f84bbdb950db9ea6", self.origin, self.angles);
      break;
    default:
      namespace_20068dc888f24d36::function_aaf7ae640bd564ff(#"hash_f844c1b950d586c4", self.origin, self.angles);
      break;
  }
}

function function_8bbba7d090c00042() {
  var_9573911a6f37ae5d = utility::array_random(self.activity_instance.var_91c91f4a631c481d.packageencounters);
  encounter_name = "ai_encounter:" + var_9573911a6f37ae5d.encounter;
  var_5662da626ac6bfe7 = 300;
  v_ground = self.origin;
  self.request_id = self.activity_instance namespace_76de21d55cf80789::function_eb8506829193f5eb(encounter_name, v_ground, var_5662da626ac6bfe7, 1, 1, 1, 2);
  self.activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(self.request_id, &function_8b88ea127d8976f5, self);

  function_1a9d724a960fa19d(self.request_id, self.activity_instance.difficulty_region, 1);
}

function function_8b88ea127d8976f5(requestid, userdata, agent, data) {
  userdata.activity_instance endon(#"activity_ended");
  userdata.activity_instance endon(#"instance_destroyed");
  agent endon(#"death");
  userdata.ai = arraycombineunique(userdata.ai, [agent]);
  agent.crate = userdata;
  agent.crate notify(#"agent_spawned");
  agent.alreadydroppedweapon = 1;
  agent thread function_9746bf8960b16e3f(userdata.activity_instance, userdata);
  agent thread function_c3dd92524980b6d1(userdata.activity_instance, userdata);
  agent thread function_e1385f5ccbb79c2(userdata.activity_instance);
}

function private function_9746bf8960b16e3f(activity_instance, crate) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"hash_cdf4f5fcc2412d48");
  crate endon(#"hash_355ca991f3e29d6b");
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"stealth_combat", attacker);

    if(isPlayer(attacker)) {
      activity_participation::function_bc67362dace4370c(activity_instance, attacker);

      foreach(crate in activity_instance.var_a68b3ac50253f950) {
        crate notify(#"hash_96392a920775706");

        foreach(agent in crate.ai) {
          agent function_fa32376aaa88a7a2(crate.activity_instance.var_8e2790cc4afc8385[0].origin, crate.activity_instance.var_8e2790cc4afc8385[0].radius);
        }
      }

      activity_instance notify(#"hash_cdf4f5fcc2412d48");
      continue;
    }

    wait 0.1;
  }
}

function private function_e1385f5ccbb79c2(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", amount, attacker);

    if(isPlayer(attacker) && !activity_participation::function_e7fc1202ac164928(activity_instance, attacker)) {
      activity_participation::function_bc67362dace4370c(activity_instance, attacker);
    }

    activity_instance notify(#"hash_cdf4f5fcc2412d48");
    wait 0.1;
  }
}

function private function_c3dd92524980b6d1(activity_instance, crate) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  crate endon(#"hash_355ca991f3e29d6b");
  self waittill(#"death");
  crate.ai = arrayremove(crate.ai, self);

  if(crate.ai.size == 0) {
    crate.scriptable function_e203bba36cfb19d0();
  }

  if(crate.var_771efff34c178381 == self && crate.timer.count <= activity_instance.var_369899dfb4307e2b) {
    crate.var_927575711a3abcf7 = 0;
    wait 1.5;
    crate thread function_40d91d8a0c2be75d();
  }
}

function private function_40d91d8a0c2be75d() {
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  self endon(#"hash_355ca991f3e29d6b");

  while(true) {
    playersnear = 0;

    foreach(player in self.activity_instance.playerparticipants) {
      if(distance2dsquared(self.origin, player.origin) < squared(256)) {
        playersnear++;
      }
    }

    if(playersnear <= 0) {
      break;
    }

    wait 0.1;
  }

  if(self.ai.size > 0) {
    var_f222ec4d8f5aeeb5 = function_628bac9faa9d1e86(self.ai, self.origin);
    var_f222ec4d8f5aeeb5[0] function_5598863e8b94707d(self);
    return;
  }

  self.scriptable setscriptablepartstate(#"ob_package_thief", #"usable");
}

function private function_5598863e8b94707d(crate, forceteleport) {
  self.scripted_mode = 1;
  self.playing_skit = 1;
  self.var_6c6e9be73032cafd = self.script_stealthgroup;
  self.script_stealthgroup = undefined;
  crate.var_771efff34c178381 = self;
  utility::demeanor_override("sprint");
  goal = crate.var_f194826f8ca6ae47;
  self.goalradius = 8;
  self.script_radius = 8;
  self setgoalpos(self getclosestreachablepointonnavmesh(goal.origin), 8);

  if(forceteleport) {
    self forceteleport(goal.origin, goal.angles);
  }

  msg = utility::waittill_any_timeout(10, "goal");

  if(msg == "timeout") {
    self forceteleport(goal.origin, goal.angles);
  }

  self.allowpain = 0;
  self.ignoreall = 1;

  if(!isDefined(goal.angles)) {
    goal.angles = (0, 0, 0);
  }

  self setplayerangles(goal.angles);
  thread function_91aff75816e2e923(crate);
}

function private function_91aff75816e2e923(crate) {
  self endon(#"death");
  crate.activity_instance endon(#"activity_ended");
  crate.activity_instance endon(#"instance_destroyed");
  function_dc26f2539c561d30();
  crate.var_927575711a3abcf7 = 1;
  crate.scriptable.var_2611f58d4c6de5e6 = gettime();
  self.var_15745f1e8fb699e9 = 1;
}

function private function_dc26f2539c561d30() {
  if(isalive(self)) {
    cap::cap_start("cap_solo_interaction", "caps/interactions/cap_idle_wreck_crouch_investigate");
  }
}

function function_42fedb70c9894357() {
  if(!isalive(self)) {
    return;
  }

  self allowedstances("stand", "prone", "crouch");

  if(isDefined(self._blackboard)) {
    cap::cap_exit();
  }

  self.allowpain = 1;
  self.ignoreall = 0;
  self.playing_skit = undefined;
  self cleargoalentity();
  self.script_stealthgroup = self.var_aa1d4a6effc76b13;
  utility::clear_demeanor_override();
}

function function_2f7bbbc5012b340f() {
  var_9573911a6f37ae5d = utility::array_random(self.activity_instance.var_91c91f4a631c481d.botencounter);
  encounter_name = "ai_encounter:" + var_9573911a6f37ae5d.encounter;
  var_5662da626ac6bfe7 = 64;
  v_ground = self.origin;
  self.request_id = self.activity_instance namespace_76de21d55cf80789::function_eb8506829193f5eb(encounter_name, v_ground, var_5662da626ac6bfe7, 1, 1, 1, 2);
  self.activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(self.request_id, &function_bbc7e7825840aa7d, self);
  self.scriptable setscriptablepartstate("ob_package_thief", "hidden");
}

function function_bbc7e7825840aa7d(requestid, userdata, agent, data) {
  userdata.activity_instance endon(#"activity_ended");
  userdata.activity_instance endon(#"instance_destroyed");
  agent endon(#"death");
  agent function_fa32376aaa88a7a2(userdata.activity_instance.var_8e2790cc4afc8385[0].origin, userdata.activity_instance.var_8e2790cc4afc8385[0].radius);
}

function private debug_draw() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_1b6aa004d188c6ee", 0)) {}

    waitframe();
  }
}

function private function_8eeb50e8ea4082ae(text) {
  if(!getdvarint(@ "hash_1b6aa004d188c6ee", 0)) {
    return;
  }

  print3d(activity_instance_common::function_776ee11e7acc64a5(self) + (0, 0, 150), text, (1, 0, 0), 1, 1, 100, 1);
}

# /