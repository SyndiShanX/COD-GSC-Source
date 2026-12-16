/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_glocke_drop.gsc
**************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\killstreaks\zm_robot_controller.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_5560f3066718e34c;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\ammomods\shadowvortex.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_7b1e082b2533e255;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\asm\asm;
#using scripts\asm\shared\mp\utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\status_effects\status_effects;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_1496f0baddd45fb7;

function autoexec function_3848a33b62f47f9d() {
  level.var_35ab2e2f7a66d5ee = spawnStruct();
  level.var_35ab2e2f7a66d5ee.is_active = 0;
  level.var_35ab2e2f7a66d5ee.var_2e3da9d8f4a7838 = {
    #halfsize: function_decb653c5689e4ca(%"sat_locust_zm_obadiah")
  };
  level.var_35ab2e2f7a66d5ee.objweapon = weapon_utility::function_d2c8356dc369d9ce("sat_ks_bernard_primary_zm");
  level.var_35ab2e2f7a66d5ee.var_36db936b5320c625 = getdvarfloat(@ "hash_16783672ae12dce6", 60);
  var_a333510afc0e8596 = {
    #var_87fe6a189f87a76b: 60, #var_7e30da030f80ed6f: 0.2, #start_delay: 1
  };
  var_58ac1588544e5320 = {
    #var_a4a892fd7a622e19: 0.4, #var_9fbabc9764ecf42c: 0.5, #var_a643816c4d35f6cf: 1, #var_90feaa9184659cec: 50, #height: 125
  };
  var_3952bbe8d6da30ec = {
    #var_9b1f5124846304ab: [%"itemspawnentry:zm_sat_item_weapon_pi_raygun", %"hash_613157257e008eff"], #var_6a4c97ae29c58c3d: getdvarfloat(@ "hash_7d7ee0c087119fd5", 50), #var_f5917090389e357d: [[getdvarint(@ "hash_7b6737843df4ef28", 5), getdvarint(@ "hash_7b673a843df4f5c1", 8), getdvarint(@ "hash_7b6739843df4f38e", 10)], [getdvarint(@ "hash_b7e5c8a97ec429f2", 8), getdvarint(@ "hash_b7e5c7a97ec427bf", 10), getdvarint(@ "hash_b7e5c6a97ec4258c", 12)], [getdvarint(@ "hash_e5bf856fae5a1820", 9), getdvarint(@ "hash_e5bf886fae5a1eb9", 12), getdvarint(@ "hash_e5bf876fae5a1c86", 15)], [getdvarint(@ "hash_725e4334cf427c41", 10), getdvarint(@ "hash_725e4034cf4275a8", 14), getdvarint(@ "hash_725e4134cf4277db", 18)]], #duration: [getdvarfloat(@ "hash_f020b056259827f7", 15), getdvarfloat(@ "hash_f020b15625982a2a", 18), getdvarfloat(@ "hash_f020b25625982c5d", 20)], #radius: [getdvarint(@ "hash_b94740f101ed30e5", 512), getdvarint(@ "hash_b9473df101ed2a4c", 512), getdvarint(@ "hash_b9473ef101ed2c7f", 512)], #num_to_spawn: [getdvarint(@ "hash_2c6081d638e30bcc", 4), getdvarint(@ "hash_2c6084d638e31265", 6), getdvarint(@ "hash_2c6083d638e31032", 8)], #var_c04e417f8531bdb5: 3
  };
  var_1234b50cd689ee = structcopy(var_58ac1588544e5320);
  var_1234b50cd689ee.radius = 1024;
  var_1234b50cd689ee.duration = 20;
  var_1234b50cd689ee.var_a4a892fd7a622e19 = 0.8;
  function_d1504897d2095e1c("delivery_loot", var_a333510afc0e8596, var_58ac1588544e5320, {
    #var_df56e688222dbef5: level.var_35ab2e2f7a66d5ee.var_2e3da9d8f4a7838.halfsize[1]
  }, var_3952bbe8d6da30ec);
  function_d1504897d2095e1c("delivery_loot_no_minigame", var_a333510afc0e8596, var_1234b50cd689ee, {
    #var_df56e688222dbef5: 128
  }, var_3952bbe8d6da30ec);
  function_d1504897d2095e1c("delivery_quest", var_a333510afc0e8596, var_1234b50cd689ee, {
    #var_df56e688222dbef5: 128
  }, var_3952bbe8d6da30ec);
  function_d1504897d2095e1c("delivery_quest_no_float", undefined, undefined, {
    #var_df56e688222dbef5: 128
  });
  function_d1504897d2095e1c("attack", undefined, undefined, {
    #var_df56e688222dbef5: 128
  });
  level thread function_3f54c9361ceca67c();
  utility::add_fx("glocke_drop_landing_indicator", "vfx_sat_levels_zm_locust_glocke_land_indicator_loop");

  function_c4d14a0f3518d92a();
}

function function_d1504897d2095e1c(type, var_57fdcc855c1a3725, var_6df711f3a35f958d, misc_data, var_ffa0456cb8b18cd3) {
  assert(isDefined(type));
  assert(!isDefined(level.var_35ab2e2f7a66d5ee.types[type]));

  if(isDefined(var_ffa0456cb8b18cd3)) {
    assert(var_ffa0456cb8b18cd3.var_c04e417f8531bdb5 == var_ffa0456cb8b18cd3.num_to_spawn.size);
    assert(var_ffa0456cb8b18cd3.var_c04e417f8531bdb5 == var_ffa0456cb8b18cd3.radius.size);
    assert(var_ffa0456cb8b18cd3.var_c04e417f8531bdb5 == var_ffa0456cb8b18cd3.duration.size);
    assert(var_ffa0456cb8b18cd3.var_c04e417f8531bdb5 == var_ffa0456cb8b18cd3.var_f5917090389e357d[0].size && var_ffa0456cb8b18cd3.var_c04e417f8531bdb5 == var_ffa0456cb8b18cd3.var_f5917090389e357d[1].size);
  }

  if(!isDefined(level.var_35ab2e2f7a66d5ee.types)) {
    level.var_35ab2e2f7a66d5ee.types = [];
  }

  level.var_35ab2e2f7a66d5ee.types[type] = {
    #tier: var_ffa0456cb8b18cd3, #Misc: misc_data, #float: var_6df711f3a35f958d, #loot: var_57fdcc855c1a3725
  };
}

function function_e77f3a459c886b1c(params) {
  var_eafce739aeb3f4cb = params.var_eafce739aeb3f4cb;
  var_d2f9a1ebb64bacf8 = params.var_d2f9a1ebb64bacf8;
  type = params.type;
  function_986dcb146487204b(var_eafce739aeb3f4cb, var_d2f9a1ebb64bacf8, type);
}

function function_986dcb146487204b(var_eafce739aeb3f4cb, var_d2f9a1ebb64bacf8, type) {
  level.var_35ab2e2f7a66d5ee.is_active = 1;
  drop = function_732644686f90e858(var_eafce739aeb3f4cb, var_d2f9a1ebb64bacf8, type);
  drop thread function_7389842d731b20a3();
  drop thread function_f1d27027c81bf008();
  return drop;
}

function private function_732644686f90e858(var_eafce739aeb3f4cb, var_d2f9a1ebb64bacf8 = (3945, 9906, 1484), type) {
  params = {
    #var_f5ff424098b1d5f9: 0, #var_d2f9a1ebb64bacf8: var_d2f9a1ebb64bacf8, #var_eafce739aeb3f4cb: var_eafce739aeb3f4cb, #type: type
  };
  drop = function_c0b498703f410aa(params);
  return drop;
}

function private function_c0b498703f410aa(params) {
  var_efdd99aacda2c52a = utility::spawn_model("tag_origin", params.var_eafce739aeb3f4cb, (0, 0, 0));
  playFXOnTag(utility::getfx("glocke_drop_landing_indicator"), var_efdd99aacda2c52a, "tag_origin");
  var_e575d6f3c5157b63 = spawnscriptable(%"sat_zm_prop_obadiah", params.var_d2f9a1ebb64bacf8, (0, 0, 0), undefined);
  var_e575d6f3c5157b63 setscriptablepartstate(#"pod", #"flying");
  var_e575d6f3c5157b63 setscriptablepartstate(#"effects", #"hash_f79010f855ea26f1");
  var_e575d6f3c5157b63.parent_ent = utility::spawn_model("tag_origin", var_e575d6f3c5157b63.origin, var_e575d6f3c5157b63.angles);
  var_e575d6f3c5157b63 utility::scriptable_setparententity(var_e575d6f3c5157b63.parent_ent);
  data = function_5b1c629899619517(params.type);
  control_point = averagepoint([params.var_d2f9a1ebb64bacf8, params.var_eafce739aeb3f4cb]);
  control_point = (params.var_eafce739aeb3f4cb[0], params.var_eafce739aeb3f4cb[1], 5000);
  params.control_point = control_point;
  level callback::callback(#"hash_90eb4b9e3efce203", params);
  return {
    #owner: self, #params: params, #data: data, #var_e575d6f3c5157b63: var_e575d6f3c5157b63, #var_efdd99aacda2c52a: var_efdd99aacda2c52a
  };
}

function private function_7389842d731b20a3() {
  level endon(#"game_ended");
  self endon(#"hash_4be313179e456698");
  var_e575d6f3c5157b63 = self.var_e575d6f3c5157b63;
  params = self.params;
  var_387e97c891ed71d4 = params.var_387e97c891ed71d4 ?? 0;
  direction = vectornormalize2(params.var_eafce739aeb3f4cb - params.var_d2f9a1ebb64bacf8);
  var_6c351f76714091f6 = direction * var_387e97c891ed71d4;
  control_point = params.control_point;
  control_point += var_6c351f76714091f6;

  if(params.var_8c1ff0ba71ec909e) {
    control_point = (params.var_eafce739aeb3f4cb[0], params.var_eafce739aeb3f4cb[1], params.var_8c1ff0ba71ec909e);
  }

  var_cc633b2319430276 = 3;
  var_4792661724eaaadc = 4.5;
  move_time = mapfloat(2000, 10000, var_cc633b2319430276, var_4792661724eaaadc, distance2d(params.var_d2f9a1ebb64bacf8, params.var_eafce739aeb3f4cb));
  z_offset = -2;
  ground_pos = getgroundposition(params.var_eafce739aeb3f4cb, 16);
  ground_pos = (round(ground_pos[0]), round(ground_pos[1]), round(ground_pos[2] + z_offset));

  if(getdvarint(@ "hash_ad2a60830d3a8d32", 0) == 1) {
    debug::sphere(params.var_eafce739aeb3f4cb, 64, (1, 0, 0), 10);
    debug::sphere(params.var_d2f9a1ebb64bacf8, 64, (0, 1, 0), 10);
    debug::sphere(control_point, 64, (0, 0, 1), 10);
    debug::sphere(ground_pos, 64, (1, 1, 0), 10);
    iprintln("<dev string:x24>" + move_time);
  }

  var_e575d6f3c5157b63.parent_ent rotateYaw(1080, move_time);
  var_e575d6f3c5157b63.parent_ent thread utility::function_8001268940441423(params.var_d2f9a1ebb64bacf8, ground_pos, control_point, move_time, 0, 1);
  var_e575d6f3c5157b63.parent_ent waittill(#"off_bezier_curve");
  var_e575d6f3c5157b63.parent_ent moveTo(ground_pos, level.framedurationseconds);
  var_e575d6f3c5157b63.parent_ent waittill(#"movedone");
  var_e575d6f3c5157b63 notify(#"hash_90b279c3ea5c0549");
}

function private function_f1d27027c81bf008() {
  self endon(#"hash_4be313179e456698");
  var_e575d6f3c5157b63 = self.var_e575d6f3c5157b63;
  params = self.params;
  var_e575d6f3c5157b63 waittill(#"hash_90b279c3ea5c0549");
  killfxontag(utility::getfx("glocke_drop_landing_indicator"), self.var_efdd99aacda2c52a, "tag_origin");
  self.var_efdd99aacda2c52a delete();

  if(isDefined(self.var_e575d6f3c5157b63.var_64ca754681d50290)) {
    self[[self.var_e575d6f3c5157b63.var_64ca754681d50290]]();
  }

  switch (params.type) {
    case #"hash_410a54b4ca2df8b2":
    case #"hash_4c4f2db3500e68b8":
      function_7ff04750aa806eb0();
      break;
    case #"hash_594dfa0e55838f8":
      function_e7d21c88b19e5785();
      break;
    case #"hash_e87de59c6b424c8b":
      function_d204bcacae23570c();
      break;
    case #"hash_2d1406e602f0875d":
      function_a83043f6ef4d896();
      break;
  }

  function_f549c553fdb556c8();
}

function private function_a83043f6ef4d896() {
  self.var_e575d6f3c5157b63 setscriptablepartstate(#"pod", #"hash_642159275efd2702");
  function_37e7bf93f1a2d5c9();
}

function private function_7ff04750aa806eb0() {
  self endon(#"hash_4be313179e456698");
  self endon(#"hash_195b898b4bdb4218");
  self.var_e575d6f3c5157b63 setscriptablepartstate(#"pod", #"landed");

  if(self.data.tier || self.data.float) {
    radius = self.data.float.radius ?? self.data.tier.radius[0];
    var_df56e688222dbef5 = round(self.data.Misc.var_df56e688222dbef5);
    physicsexplosionsphere(self.var_e575d6f3c5157b63.origin, radius, var_df56e688222dbef5 * 2, 250);
  }

  thread function_2c27607340145408();
  function_459454825e28385e();
  function_37e7bf93f1a2d5c9();

  if(self.params.type == "delivery_loot") {
    function_a8988d16c947d546();
    return;
  }

  if(self.params.type == "delivery_loot_no_minigame") {
    var_6df711f3a35f958d = self.data.float;
    function_3e12601a05680412(var_6df711f3a35f958d.duration, 0, var_6df711f3a35f958d.radius);
  }
}

function private function_2c27607340145408() {
  var_cac696e922f4581f = round(level.var_35ab2e2f7a66d5ee.var_2e3da9d8f4a7838.halfsize[1]);
  var_8468f30cfc06a000 = round(var_cac696e922f4581f * 0.8);
  search_radius = round(var_cac696e922f4581f * 2);
  trigger = spawn("noent_volume_trigger_radius", self.var_e575d6f3c5157b63.origin + (0, 0, level.var_35ab2e2f7a66d5ee.var_2e3da9d8f4a7838.halfsize[2] + var_8468f30cfc06a000), 0, var_8468f30cfc06a000, var_8468f30cfc06a000);
  trigger.n_push_strength = 350;
  trigger.var_2d1f7443e14a71bc = (0, 0, 8);
  trigger.var_cac696e922f4581f = var_cac696e922f4581f;
  trigger.search_radius = search_radius;
  thread function_95619e6920866a31(trigger);
  self waittill(#"hash_4be313179e456698");
  trigger delete();
}

function private function_95619e6920866a31(trigger) {
  trigger endon(#"death");
  self endon(#"hash_4be313179e456698");

  for(;;) {
    trigger waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(player.var_34f8bc74674592db) {
      continue;
    }

    thread function_56063d7b7c26678(player, trigger);
  }
}

function private function_56063d7b7c26678(player, trigger) {
  self notify(#"hash_8f3ecf930133b986");
  self endon(#"hash_8f3ecf930133b986");
  self endon(#"disconnect");
  closest_tacpoint = ai::function_20e2b5e7fcba9f36(self.var_e575d6f3c5157b63.origin, trigger.search_radius, 0, 64);
  tacpoints = ai::function_c6bf02d2d6899f3(self.var_e575d6f3c5157b63.origin, trigger.search_radius, trigger.var_cac696e922f4581f, 64, closest_tacpoint.var_6f9c4e415e80942f);
  var_390f4af7d351de7b = vectorNormalize(player getvelocity());
  tacpoint = undefined;

  foreach(var_7a42f78b63211a57 in tacpoints) {
    var_5af073dc8968b838 = vectorNormalize(var_7a42f78b63211a57.origin - player.origin);
    dot = vectordot(var_5af073dc8968b838, var_390f4af7d351de7b);

    if(dot > 0) {
      continue;
    }

    tacpoint = var_7a42f78b63211a57;
    break;
  }

  if(!tacpoint) {
    tacpoint = function_47c86977a18df38b(tacpoints, self.var_e575d6f3c5157b63.origin);
  }

  if(player isjumping()) {
    origin = player.origin;
  } else {
    origin = player.origin + trigger.var_2d1f7443e14a71bc;
    player setOrigin(origin);
  }

  var_2501b9aef17e35f9 = vectorNormalize(tacpoint.origin - origin);
  player val::set(#"hash_52a52458590af6d0", "allow_jump", 0);
  player val::set(#"hash_52a52458590af6d0", "prone", 0);
  player val::set(#"hash_52a52458590af6d0", "allow_wall_jump", 0);
  player.var_34f8bc74674592db = 1;
  player knockback(var_2501b9aef17e35f9, trigger.n_push_strength, 1);

  while(isalive(player) && !isDefined(player getgroundentity())) {
    waitframe();
  }

  player val::reset_all(#"hash_52a52458590af6d0");
  player.var_34f8bc74674592db = undefined;
}

function private function_d204bcacae23570c() {
  self endon(#"hash_4be313179e456698");
  self.var_e575d6f3c5157b63 setscriptablepartstate(#"pod", #"landed");
  thread function_2c27607340145408();
  function_459454825e28385e();
  wait 0.5;
  state = [#"rare", #"epic", #"legendary"];
  var_773e6d6539ed8cf7 = 1;
  var_e64adf114c9f50a9 = 0.25;

  for(i = 0; i < 3; i++) {
    wait clamp(var_773e6d6539ed8cf7 - var_e64adf114c9f50a9, 0.25, 1);
    self.var_e575d6f3c5157b63 setscriptablepartstate(#"hash_59cf6d5cb8013ac9", state[i]);
  }
}

function private function_e7d21c88b19e5785() {
  self endon(#"hash_4be313179e456698");
  self endon(#"hash_195b898b4bdb4218");
  self.var_e575d6f3c5157b63 setscriptablepartstate(#"pod", #"landed");
  thread function_2c27607340145408();
  function_459454825e28385e();
  var_6df711f3a35f958d = self.data.float;
  function_3e12601a05680412(var_6df711f3a35f958d.duration, 0, var_6df711f3a35f958d.radius);
  wait 0.5;
  state = [#"rare", #"epic", #"legendary"];
  var_773e6d6539ed8cf7 = 1;
  var_e64adf114c9f50a9 = 0.25;

  for(i = 0; i < 3; i++) {
    wait clamp(var_773e6d6539ed8cf7 - var_e64adf114c9f50a9, 0.25, 1);
    self.var_e575d6f3c5157b63 setscriptablepartstate(#"hash_59cf6d5cb8013ac9", state[i]);
  }
}

function private function_a8988d16c947d546() {
  self endon(#"hash_4be313179e456698");
  self endon(#"hash_195b898b4bdb4218");
  level callback::add("on_zombie_ai_killed", &function_5c0ea11dd8f0b55b, self);
  self.var_85bcee10513e25ef = {};
  self.var_85bcee10513e25ef.kills = 0;
  function_7adee96e7aba5ca0(0);
  var_ffa0456cb8b18cd3 = self.data.tier;
  var_c04e417f8531bdb5 = var_ffa0456cb8b18cd3.var_c04e417f8531bdb5;
  pulses = getdvarint(@ "hash_9f3f1fca72dba4a8", 2);
  start_time = gettime();

  thread function_cde8c5bd8c39fdd2();

  while(true) {
    duration = var_ffa0456cb8b18cd3.duration[self.var_85bcee10513e25ef.tier];
    pulse_duration = duration / pulses;
    var_a149599b219c6796 = gettime();

    self.var_85bcee10513e25ef.var_1461a132e7ccc81 = gettime();

    for(i = 0; i < pulses; i++) {
      timer = i == 0 ? duration : pulse_duration;
      stun = i == 0;
      function_619c72614bf54fda(timer, stun, i == 0);
      msg = utility::waittill_notify_or_timeout_return("continue_loot_float", pulse_duration);
      var_31dd60456cbd8b7b = gettime();

      if(msg == "continue_loot_float") {
        function_7adee96e7aba5ca0(self.var_85bcee10513e25ef.tier + 1);
        logstring("[GLOCKE DROP] Minigame - Tier " + self.var_85bcee10513e25ef.tier + " COMPLETED in " + (var_31dd60456cbd8b7b - var_a149599b219c6796) * 0.001 + " / " + duration + " seconds with " + self.var_85bcee10513e25ef.kills + " kills.");
        self.var_85bcee10513e25ef.kills = 0;
        self.var_85bcee10513e25ef.zombies = [];

        if(self.var_85bcee10513e25ef.tier < var_c04e417f8531bdb5) {
          self notify(#"level_up_loot_float");
          wait 3;
          break;
        } else {
          self notify(#"level_complete_loot_float");
          var_ed10762dfde54f3e = 1;
        }
      } else {
        failed = msg == "timeout" && i == pulses - 1;
      }

      if(failed || var_ed10762dfde54f3e) {
        end_time = gettime();
        delta_time = end_time - start_time;

        if(failed) {
          logstring("[GLOCKE DROP] Minigame - Tier " + self.var_85bcee10513e25ef.tier + 1 + " FAILED after " + (var_31dd60456cbd8b7b - var_a149599b219c6796) * 0.001 + " seconds with " + self.var_85bcee10513e25ef.kills + " kills.");
        } else {
          logstring("[GLOCKE DROP] Minigame - Completed in " + delta_time * 0.001 + " seconds");
        }

        self notify(#"hash_195b898b4bdb4218");
        return;
      }
    }
  }
}

function private function_7adee96e7aba5ca0(tier) {
  self.var_85bcee10513e25ef.tier = tier;

  switch (tier) {
    case 1:
      self.var_e575d6f3c5157b63 setscriptablepartstate(#"hash_59cf6d5cb8013ac9", #"rare");
      break;
    case 2:
      self.var_e575d6f3c5157b63 setscriptablepartstate(#"hash_59cf6d5cb8013ac9", #"epic");
      break;
    case 3:
      self.var_e575d6f3c5157b63 setscriptablepartstate(#"hash_59cf6d5cb8013ac9", #"legendary");
      break;
  }
}

function private function_459454825e28385e() {
  radius = level.var_35ab2e2f7a66d5ee.var_2e3da9d8f4a7838.halfsize[1] * 1.1;
  height = level.var_35ab2e2f7a66d5ee.var_2e3da9d8f4a7838.halfsize[2] * 1.1;
  players = getplayersinradius(self.var_e575d6f3c5157b63.origin, radius, height);

  if(players.size == 0) {
    return false;
  }

  if(isPlayer(self.owner)) {
    data = self.owner getcollision("stand");
  } else {
    data = players[0] getcollision("stand");
  }

  results = function_a8a85a37d1f84c7f(self.var_e575d6f3c5157b63.origin, self.var_e575d6f3c5157b63.angles, 96, data, undefined);

  foreach(player in players) {
    if(results.size > 0) {
      var_513b19e501e5018b = function_b21056d585c710d(results, player.origin);
      player setOrigin(var_513b19e501e5018b.origin);
      continue;
    }

    tacpoint = ai::function_20e2b5e7fcba9f36(self.var_e575d6f3c5157b63.origin, radius * 2, radius);
    pos = getgroundposition(tacpoint.origin, data.capsule_radius);
    player setOrigin(pos);
  }

  return true;
}

function private function_a8a85a37d1f84c7f(origin, angles = (0, 0, 0), offset, data, count) {
  results = [];
  contents = trace::create_contents(0, 1, 1, 0, 1, 0, 1, 1, 1);
  origin += (0, 0, 8);
  radius = data.capsule_radius;
  height = data.capsule_midpoint_height * 2;
  fwd = anglesToForward(angles);
  var_fb9a07086d2cccc2 = origin + fwd * offset;
  right = anglestoright(angles);
  var_18db2fd9084c53f = origin + right * offset;
  back = fwd * -1;
  var_93e031f86a276f04 = origin + back * offset;
  left = right * -1;
  var_845611b5dbaa4ac6 = origin + left * offset;
  var_f93b3821fcedb98b = vectorNormalize(fwd + right);
  var_d344bb92b2765146 = origin + var_f93b3821fcedb98b * offset;
  var_8a5a3558de892b6 = vectorNormalize(fwd + left);
  var_2b0f18a4bccad2d5 = origin + var_8a5a3558de892b6 * offset;
  backleft = var_f93b3821fcedb98b * -1;
  var_f323fc5769612393 = origin + backleft * offset;
  backright = var_8a5a3558de892b6 * -1;
  var_716115ba827536ec = origin + backright * offset;
  directions = [var_fb9a07086d2cccc2, var_18db2fd9084c53f, var_93e031f86a276f04, var_845611b5dbaa4ac6, var_d344bb92b2765146, var_2b0f18a4bccad2d5, var_f323fc5769612393, var_716115ba827536ec];

  foreach(dir in directions) {
    trace = trace::capsule_trace_passed(origin, dir, radius, height, undefined, undefined, contents);

    if(trace) {
      results[results.size] = {
        #origin: dir
      };

      zone = zone_manager::function_90e5c3e2272b0130(dir);
      assert(zone, "<dev string:x30>" + dir + "<dev string:x38>");
      assert(zone_manager::function_215a1f8a5989e55f(zone.zone_name), "<dev string:x30>" + dir + "<dev string:x45>");

      if(getdvarint(@ "hash_ad2a60830d3a8d32") == 1) {
        debug::sphere(dir, 16, trace ? (0, 1, 0) : (1, 0, 0), 10);
        trace = trace::capsule_trace(origin, dir, radius, height, undefined, undefined, contents);
        trace::draw_trace(trace, (1, 1, 1), 1, int(10 / level.framedurationseconds));
      }

      if(count && count == results.size) {
        return results;
      }
    }
  }

  return results;
}

function private function_37e7bf93f1a2d5c9() {
  assert(isDefined(self.data.Misc.var_df56e688222dbef5));
  var_4d59ef47d86422ea = [];
  var_99b686c2b0143303 = [];
  zombies = getaiarrayinradius(self.params.var_eafce739aeb3f4cb, self.data.Misc.var_df56e688222dbef5, "team_two_hundred");

  foreach(zombie in zombies) {
    if(zombie.aicategory == "special" || zombie.aicategory == "elite" || zombie.aicategory == "hvt") {
      var_4d59ef47d86422ea[var_4d59ef47d86422ea.size] = zombie;
      continue;
    }

    if(zombie val::get("damageshield_allow_quest_kill")) {
      zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    }

    if(!zombie val::get("damage") || zombie val::get("damageshield")) {
      continue;
    }

    if(zombie zombie_utils::function_bf1464d09f4e4b40()) {
      continue;
    }

    var_99b686c2b0143303[var_99b686c2b0143303.size] = zombie;
  }

  utility::array_thread(var_99b686c2b0143303, &function_2f4f47a7ad8e5b82, self);
  utility::array_thread(var_4d59ef47d86422ea, &function_8e57118fd8418a83, self);

  if(var_99b686c2b0143303.size >= 5 && self.owner) {
    namespace_80492c4ac06f8c69::function_a06cc02c493cb1(#"hash_e8feb321629197a2", self.owner);
  }
}

function private function_2f4f47a7ad8e5b82(var_e575d6f3c5157b63) {
  self.var_e797f68de73ece4e = "_glocke_drop";
  self.var_a13bed1ac47e1b2c = 1;
  self.allowdeath = 1;
  namespace_b76ff2659823e89d::annihilate();
  self kill(var_e575d6f3c5157b63.origin, var_e575d6f3c5157b63.owner, undefined, "MOD_CRUSH", level.var_35ab2e2f7a66d5ee.objweapon);
}

function private function_8e57118fd8418a83(var_e575d6f3c5157b63) {
  shadowvortex::function_7ebadea72ea922fb(0, var_e575d6f3c5157b63.owner, undefined, undefined, self.origin, "none", undefined, 0, 0, 1, 0);
  zombie_stun::stun_ai(2.5);
}

function private function_619c72614bf54fda(duration, var_f4ed68513aeabf0e, var_922d8a7f5c36edee) {
  assert(isDefined(self.data.float));
  assert(isDefined(self.data.tier));
  index = self.var_85bcee10513e25ef.tier;
  var_ffa0456cb8b18cd3 = self.data.tier;
  radius = var_ffa0456cb8b18cd3.radius[index];

  if(!isDefined(self.var_85bcee10513e25ef.zombies)) {
    self.var_85bcee10513e25ef.zombies = [];
  }

  if(level.players.size == 0) {
    return;
  }

  var_f5917090389e357d = var_ffa0456cb8b18cd3.var_f5917090389e357d[level.players.size - 1];

  if(var_922d8a7f5c36edee) {
    var_ab82a8928398908d = var_f5917090389e357d[index];
  } else {
    var_ab82a8928398908d = maxint(3, var_f5917090389e357d[index] - self.var_85bcee10513e25ef.kills - self.var_85bcee10513e25ef.zombies.size);
  }

  var_bf6d1b83eb9c9a7c = function_3e12601a05680412(duration, var_f4ed68513aeabf0e, radius, var_ab82a8928398908d);
  self.var_85bcee10513e25ef.zombies = arraycombineunique(self.var_85bcee10513e25ef.zombies, var_bf6d1b83eb9c9a7c);
}

function private function_3e12601a05680412(duration, var_f4ed68513aeabf0e, radius, var_ab82a8928398908d = undefined) {
  var_bf6d1b83eb9c9a7c = [];
  var_2124ac63a2dc0ac6 = [];
  zombies = getaiarrayinradius(self.params.var_eafce739aeb3f4cb, radius, "team_two_hundred");
  zombies = function_628bac9faa9d1e86(zombies, self.var_e575d6f3c5157b63.origin);

  foreach(zombie in zombies) {
    if(zombie.aicategory != "normal") {
      var_2124ac63a2dc0ac6[var_2124ac63a2dc0ac6.size] = zombie;
      continue;
    }

    if((!zombie val::get("damage") || zombie val::get("damageshield")) && !zombie val::get("damageshield_allow_quest_kill")) {
      continue;
    }

    if(zombie zombie_utils::function_bf1464d09f4e4b40()) {
      continue;
    }

    if(zombie.var_75df36ef28a0d2cc && !zombie.var_9686e1897a9ce028) {
      continue;
    }

    if(zombie.var_66f3cbed3259b86f) {
      continue;
    }

    if(utility::ent_flag("floating")) {
      continue;
    }

    if(var_ab82a8928398908d && var_bf6d1b83eb9c9a7c.size == var_ab82a8928398908d) {
      continue;
    }

    var_bf6d1b83eb9c9a7c[var_bf6d1b83eb9c9a7c.size] = zombie;
  }

  self.var_e575d6f3c5157b63.parent_ent rotateYaw(360, 1, 0.25, 0.75);
  self.var_e575d6f3c5157b63 setscriptablepartstate(#"hash_ebb029f8bbf533a3", #"activate");
  self.var_e575d6f3c5157b63 utility::function_32b24db3127bff40(#"hash_9e21539740e79f6a", #"activate");
  utility::array_thread(var_bf6d1b83eb9c9a7c, &function_dabbd50b25b457e7, self, duration, radius);

  if(!var_f4ed68513aeabf0e) {
    utility::array_thread(var_2124ac63a2dc0ac6, &zombie_stun::stun_ai, 2.5);
  }

  return var_bf6d1b83eb9c9a7c;
}

function private function_dabbd50b25b457e7(var_e575d6f3c5157b63, duration, radius) {
  self notify(#"hash_e70f9c03cdf8efaf");
  self endon(#"hash_e70f9c03cdf8efaf");
  level endon(#"game_ended");
  self endon(#"death", #"teleporting", #"entitydeleted");
  float = var_e575d6f3c5157b63.data.float;

  if(!isDefined(self.var_a619aa15cf61de8a)) {
    self.var_a619aa15cf61de8a = self.no_powerups;
  }

  self.no_powerups = 1;

  if(!isDefined(self.var_a2dfc645220488d)) {
    delay = mapfloat(0, squared(radius), level.framedurationseconds, getdvarfloat(@ "hash_e9fc182ab915a746", 0.25), distance2dsquared(self.origin, var_e575d6f3c5157b63.var_e575d6f3c5157b63.origin));
    wait delay;
    var_a2dfc645220488d = spawn("script_origin", self.origin);
    self.var_a2dfc645220488d = var_a2dfc645220488d;
    thread utility::delete_on_death(var_a2dfc645220488d);
  }

  if(!self islinked() && !utility::ent_flag("floating")) {
    self motionwarpcancel();
    self.var_a2dfc645220488d.start_origin = self.origin;
    self.var_a2dfc645220488d.start_angles = self.angles;
    self.var_a2dfc645220488d.origin = self.origin;
    self.var_a2dfc645220488d.angles = self.angles;
    self linkTo(self.var_a2dfc645220488d);
  }

  thread function_fd7f65a387ff3707(var_e575d6f3c5157b63);
  result = utility::waittill_any_ents_or_timeout_return(duration, var_e575d6f3c5157b63, "level_up_loot_float", var_e575d6f3c5157b63, "level_complete_loot_float", var_e575d6f3c5157b63, "drop_completed", var_e575d6f3c5157b63, "continue_loot_float");
  function_b2b249742cb2e180();
  self waittill(#"hash_143cc238a8e3c1b5");
  self.no_powerups = self.var_a619aa15cf61de8a;
  self dodamage(self.maxhealth * float.var_a4a892fd7a622e19, self.origin, var_e575d6f3c5157b63.owner, var_e575d6f3c5157b63.var_e575d6f3c5157b63, "MOD_PROJECTILE_SPLASH", undefined, "torso_upper", undefined, 65536);
}

function private function_7eb2649126bc9729(var_f6748ef315ffed01 = 0) {
  self endon(#"hash_4be313179e456698");
  assert(isDefined(self.data.loot));
  loot = self.data.loot;
  tier = self.data.tier;
  var_74944b9ec5efb733 = getdvarint(@ "hash_3d16489799d72337", -1);
  var_eded334edc951403 = getdvarint(@ "hash_a6cde30bd6524f7", -1);
  var_631214994b5385b = getdvarint(@ "hash_483b033f75e61f4f", 0);
  var_80fc7ce33637cded = (var_74944b9ec5efb733 > 0 ? var_74944b9ec5efb733 : self.var_85bcee10513e25ef.tier) ?? 0;
  reward_tier = var_eded334edc951403 > 0 ? var_eded334edc951403 : namespace_e495dd30b8e3f508::function_4c1f582e9f0b6f0a();
  self.var_e575d6f3c5157b63.var_80fc7ce33637cded = var_80fc7ce33637cded;
  spawn_count = tier.num_to_spawn[var_80fc7ce33637cded - 1];
  var_d2dea1eb5c269d79 = getdvarfloat(@ "hash_9a9d53af1910bdf1", 0.25);

  if(var_80fc7ce33637cded == 3 && tier.var_9b1f5124846304ab.size > 0 && utility::percent_chance(tier.var_6a4c97ae29c58c3d) || var_631214994b5385b) {
    var_1a35d8f85142bd54 = [utility::array_random(tier.var_9b1f5124846304ab)];
    tier.var_9b1f5124846304ab = arrayremove(tier.var_9b1f5124846304ab, var_1a35d8f85142bd54);
  }

  spawn_list = getxhashasset("itemspawnlist:" + level.mapname + "_glocke_drop_lvl" + var_80fc7ce33637cded + "_tier" + reward_tier);
  data = {
    #var_d2dea1eb5c269d79: var_d2dea1eb5c269d79, #spawn_count: spawn_count, #var_dba287b36eb86edc: self, #spawn_list: spawn_list, #reward_tier: reward_tier, #var_80fc7ce33637cded: var_80fc7ce33637cded
  };
  level callback::callback(#"hash_debef5bed7f19ebf", data);
  bundle = getscriptbundle(data.spawn_list);

  if(!bundle) {
    if(data.spawn_list != spawn_list) {
      assertmsg("<dev string:x67>" + data.spawn_list + "<dev string:x86>" + data.var_80fc7ce33637cded + "<dev string:x9f>" + reward_tier);
    }

    return;
  }

  if(!var_f6748ef315ffed01) {
    wait loot.start_delay;
  }

  spawn_options = common_item::function_c5093ef57497e721(data.var_dba287b36eb86edc.var_e575d6f3c5157b63);
  spawn_options.var_8d4f327170228364 = 0;
  spawn_options.dropradiusscale = 2;
  spawn_options.var_8934e0ace9b7d996 = 0;
  spawn_options.var_8958d2ace9e03584 = 0;
  spawn_options.var_fda2f324ea7e833b = 72;
  common_item::function_577fe3f000fcb275(data.var_d2dea1eb5c269d79, data.spawn_count, data.spawn_list, spawn_options, undefined, undefined, 1);

  foreach(item in var_1a35d8f85142bd54) {
    itembundle = getscriptbundle(item);
    spawneditems = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawn_options);
    wait data.var_d2dea1eb5c269d79;
  }

  level callback::callback(#"hash_93b99da57e180df4", self);
  wait data.var_d2dea1eb5c269d79;
}

function function_f549c553fdb556c8() {
  self.var_e575d6f3c5157b63.parent_ent rotateYaw(3080, 5, 0.75);
  self.var_e575d6f3c5157b63.parent_ent moveTo(self.var_e575d6f3c5157b63.parent_ent.origin + (0, 0, 256), 10, 0.25);
  self.var_e575d6f3c5157b63 setscriptablepartstate(#"hash_ebb029f8bbf533a3", #"default");
  self.var_e575d6f3c5157b63 setscriptablepartstate(#"hash_9e21539740e79f6a", #"default");
  self.var_e575d6f3c5157b63 setscriptablepartstate(#"hash_2e33d2de8de0663d", #"activate");
  wait 1.25;

  if(function_81854b2fde1a3b06()) {
    function_7eb2649126bc9729();
  }

  self notify(#"drop_completed");
  level callback::callback(#"hash_472bfd77b4d9614a", {
    #var_e575d6f3c5157b63: self.var_e575d6f3c5157b63, #type: self.params.type, #params: self.params
  });

  if(isDefined(self.var_e575d6f3c5157b63.parent_ent)) {
    self.var_e575d6f3c5157b63 utility::scriptable_clearparententity();
    self.var_e575d6f3c5157b63.parent_ent delete();
  }

  if(function_81854b2fde1a3b06()) {
    self.var_e575d6f3c5157b63 setscriptablepartstate(#"pod", #"exiting");
    wait 1;
  } else if(self.params.type == "delivery_quest" || self.params.type == "delivery_quest_no_float") {
    self.var_e575d6f3c5157b63 setscriptablepartstate(#"pod", #"exiting");
    wait 1;
  } else {
    wait 0.25;
  }

  level callback::remove("on_zombie_ai_killed", &function_5c0ea11dd8f0b55b, self);
  self.var_e575d6f3c5157b63 freescriptable();
  level.var_35ab2e2f7a66d5ee.is_active = 0;
  self notify(#"hash_4be313179e456698");
}

function private function_5b1c629899619517(type) {
  assert(isDefined(type));
  assert(isDefined(level.var_35ab2e2f7a66d5ee.types[type]));
  return structcopy(level.var_35ab2e2f7a66d5ee.types[type]);
}

function private function_fd7f65a387ff3707(var_e575d6f3c5157b63) {
  self notify(#"hash_d555edb3d8547bba");
  self endon(#"hash_d555edb3d8547bba");
  level endon(#"game_ended");
  self endon(#"death", #"teleporting", #"entitydeleted");
  float = var_e575d6f3c5157b63.data.float;
  startposition = self.var_a2dfc645220488d.start_origin;

  if(!utility::ent_flag("floating")) {
    status_effects::function_4306f85454d862ba();
    self motionwarpcancel();
    self animmode("nogravity");
    self.nogravityragdoll = 1;
    self.forceragdollimmediate = 1;
    utility::ent_flag_set("floating");
    val::set(#"hash_cac8a0be385eb659", "allow_brot", 0);
    val::set(#"hash_cac8a0be385eb659", "postpone_stun", 1);
    val::set(#"hash_cac8a0be385eb659", "postpone_vortex_pull", 1);
    val::set(#"hash_cac8a0be385eb659", "pain", 0);
    val::set(#"hash_cac8a0be385eb659", "special_pain", 0);
    val::set(#"hash_cac8a0be385eb659", "ignoreall", 1);
    waitframe();
    callback::add("pre_killed_body_cloned", &function_673c823d37ed9b22);

    if(self.subclass == "zombie_shade") {
      var_9c566aa801c6d5c6 = utility::cointoss() ? "disciple_injection_grabbed_loop" : "disciple_injection_grabbed_loop_alt";

      if(utility::callsharedfunc(#"ai", #"hash_eeabeb442ca0054", var_9c566aa801c6d5c6)) {
        thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc(var_9c566aa801c6d5c6, var_9c566aa801c6d5c6, self.origin, self.angles, undefined, 1);
      }
    } else {
      var_4dd9c210b998e030 = "floatinplace_base_1";
      var_f32b2e445d0d23b6 = randomint(2);

      switch (var_f32b2e445d0d23b6) {
        case 0:
          var_4dd9c210b998e030 = "floatinplace_base_1";
          break;
        case 1:
          var_4dd9c210b998e030 = "floatinplace_base_2";
          break;
      }

      utility::function_32b24db3127bff40("robot_glocke_drop_floating", "floating_on");
      self function_695b8e1b655c2796("floatinplacetype", var_4dd9c210b998e030);

      if(self asmhasstate(self.asmname, "float_in_place_in")) {
        asm::function_7256f5ba459c840b("float_in_place_in");
      }
    }

    if(!isDefined(startposition)) {
      startposition = self.origin;
    }

    floatheight = float.height + randomintrange(-1 * float.var_90feaa9184659cec, float.var_90feaa9184659cec);
    endposition = startposition + (0, 0, floatheight);

    if(ispointindoors(self.origin)) {
      animoffset = (0, 0, level.var_35ab2e2f7a66d5ee.var_36db936b5320c625);
      trace = trace::ray_trace(self.origin, endposition + animoffset, self);

      if(trace["hittype"] != "hittype_none") {
        endposition = trace["position"] - animoffset;
      }
    }

    self.var_a2dfc645220488d moveTo(endposition, float.var_a643816c4d35f6cf, float.var_a643816c4d35f6cf * 0.3, float.var_a643816c4d35f6cf * 0.1);
    wait float.var_a643816c4d35f6cf;
  }

  self waittill(#"floating");

  if(self.subclass != "zombie_shade") {
    asm::asm_fireevent(self.asmname, "float_in_place_end");
  }

  if(self.subclass != "zombie_parasite") {
    self.var_a2dfc645220488d moveTo(startposition, float.var_9fbabc9764ecf42c, float.var_9fbabc9764ecf42c * 0.2);
  }

  self.var_a2dfc645220488d waittill(#"movedone");

  if(self.subclass == "zombie_shade") {
    utility::animscripted_clear();
  }

  self unlink();
  self.var_a2dfc645220488d delete();
  utility::function_32b24db3127bff40("robot_glocke_drop_floating", "floating_off");
  self notify(#"hash_143cc238a8e3c1b5");
}

function private function_b2b249742cb2e180() {
  self animmode("normal");
  self motionwarpcancel();
  self orientmode("face enemy or motion");
  utility::ent_flag_clear("floating");
  callback::remove("pre_killed_body_cloned", &function_673c823d37ed9b22);
  val::reset_all(#"hash_cac8a0be385eb659");
  self.nogravityragdoll = 0;
  self.forceragdollimmediate = 0;
}

function private function_5c0ea11dd8f0b55b(params, var_1c1006ec31ac0552) {
  if(!isPlayer(params.eattacker)) {
    return;
  }

  if(!utility::ent_flag("floating") || !arraycontains(var_1c1006ec31ac0552.var_85bcee10513e25ef.zombies, self)) {
    return;
  }

  var_1c1006ec31ac0552.var_85bcee10513e25ef.zombies = arrayremove(var_1c1006ec31ac0552.var_85bcee10513e25ef.zombies, self);
  var_1c1006ec31ac0552.var_85bcee10513e25ef.kills++;

  if(level.players.size == 0) {
    return;
  }

  var_f5917090389e357d = var_1c1006ec31ac0552.data.tier.var_f5917090389e357d[level.players.size - 1][var_1c1006ec31ac0552.var_85bcee10513e25ef.tier];

  if(var_1c1006ec31ac0552.var_85bcee10513e25ef.kills == var_f5917090389e357d) {
    var_1c1006ec31ac0552 notify(#"continue_loot_float");
  }
}

function private function_673c823d37ed9b22(params) {
  utility::ent_flag_set("dissolve_purple");
  utility::ent_flag_set("dark_aether_bubble");
}

function function_f1556efc42a99b53() {
  return level.var_35ab2e2f7a66d5ee.is_active == 0;
}

function private function_3f54c9361ceca67c() {
  level endon(#"game_ended");
  utility::flag_wait("ww_step_08");
  level.var_35ab2e2f7a66d5ee.types["delivery_loot"].tier.var_9b1f5124846304ab[level.var_35ab2e2f7a66d5ee.types["delivery_loot"].tier.var_9b1f5124846304ab.size] = % "hash_4e5e12b8328b46fd";
}

function private function_81854b2fde1a3b06() {
  return self.params.type == "delivery_loot" || self.params.type == "delivery_loot_no_minigame";
}

function private function_cde8c5bd8c39fdd2() {
  self endon(#"hash_4be313179e456698");
  self endon(#"hash_195b898b4bdb4218");

  if(!isDefined(self.var_85bcee10513e25ef.var_1461a132e7ccc81)) {
    self.var_85bcee10513e25ef.var_1461a132e7ccc81 = gettime();
  }

  for(;;) {
    if(getdvarint(@ "hash_aa075f133dbe1afe") == 1) {
      var_946c0541b31b4c6b = self.data.tier.duration[self.var_85bcee10513e25ef.tier] * 1000;
      print3d(self.var_e575d6f3c5157b63.origin + (0, 0, 16), "<dev string:xa9>" + self.var_85bcee10513e25ef.tier + "<dev string:xb1>" + self.var_85bcee10513e25ef.kills + "<dev string:xba>" + self.data.tier.var_f5917090389e357d[level.players.size - 1][self.var_85bcee10513e25ef.tier], (1, 1, 1), 1, 0.5, 1, 1);
      print3d(self.var_e575d6f3c5157b63.origin + (0, 0, 8), "<dev string:xbc>" + self.var_85bcee10513e25ef.zombies.size, (1, 1, 1), 1, 0.5, 1, 1);
      print3d(self.var_e575d6f3c5157b63.origin + (0, 0, 0), "<dev string:xc7>" + (var_946c0541b31b4c6b - gettime() - self.var_85bcee10513e25ef.var_1461a132e7ccc81) * 0.001, (1, 1, 1), 1, 0.5, 1, 1);
    }

    waitframe();
  }
}

function private function_c4d14a0f3518d92a() {
  devgui::function_9082edeb5db93280("<dev string:xd8>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10a>", "<dev string:x120>", &function_b69268bccbac954c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x13d>", "<dev string:x14c>", &function_315b49924dfd49f8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x167>", "<dev string:x174>", &function_be5f09634daef3b0);

  for(i = 1; i <= 3; i++) {
    for(j = 1; j <= 4; j++) {
      devgui::function_cd4e263c1f3018ae("<dev string:x188>" + i + "<dev string:x199>" + j, "<dev string:x1a0>" + i + "<dev string:x1ae>" + j, &function_df229da1540e925f);
    }
  }

  devgui::function_eaac4ba4b3caf621("<dev string:x1b0>", @ "hash_aa075f133dbe1afe");
  devgui::function_77df7fe7dd273e10();
  level thread function_3b993fa5b030d81c();
}

function private function_3b993fa5b030d81c() {
  level endon(#"game_ended");

  while(true) {
    level.var_35ab2e2f7a66d5ee.types["<dev string:x1c7>"].tier.num_to_spawn = [getdvarint(@ "hash_2c6081d638e30bcc", 4), getdvarint(@ "hash_2c6084d638e31265", 6), getdvarint(@ "hash_2c6083d638e31032", 8)];
    level.var_35ab2e2f7a66d5ee.types["<dev string:x1c7>"].tier.radius = [getdvarint(@ "hash_b94740f101ed30e5", 512), getdvarint(@ "hash_b9473df101ed2a4c", 512), getdvarint(@ "hash_b9473ef101ed2c7f", 512)];
    level.var_35ab2e2f7a66d5ee.types["<dev string:x1c7>"].tier.duration = [getdvarfloat(@ "hash_f020b056259827f7", 15), getdvarfloat(@ "hash_f020b15625982a2a", 18), getdvarfloat(@ "hash_f020b25625982c5d", 20)];
    level.var_35ab2e2f7a66d5ee.types["<dev string:x1c7>"].tier.var_f5917090389e357d = [[getdvarint(@ "hash_7b6737843df4ef28", 5), getdvarint(@ "hash_7b673a843df4f5c1", 8), getdvarint(@ "hash_7b6739843df4f38e", 10)], [getdvarint(@ "hash_b7e5c8a97ec429f2", 8), getdvarint(@ "hash_b7e5c7a97ec427bf", 10), getdvarint(@ "hash_b7e5c6a97ec4258c", 12)], [getdvarint(@ "hash_e5bf856fae5a1820", 9), getdvarint(@ "hash_e5bf886fae5a1eb9", 12), getdvarint(@ "hash_e5bf876fae5a1c86", 15)], [getdvarint(@ "hash_725e4334cf427c41", 10), getdvarint(@ "hash_725e4034cf4275a8", 14), getdvarint(@ "hash_725e4134cf4277db", 18)]];
    wait 0.5;
  }
}

function private function_b69268bccbac954c() {
  player = level.player;
  player function_986dcb146487204b(player.origin, undefined, "<dev string:x1c7>");
}

function private function_315b49924dfd49f8() {
  player = level.player;
  player function_986dcb146487204b(player.origin, undefined, "<dev string:x1d5>");
}

function private function_df229da1540e925f(params) {
  var_80fc7ce33637cded = int(params[0]);
  reward_tier = int(params[1]);
  spawn_list = getxhashasset("<dev string:x1dc>" + level.mapname + "<dev string:x1eb>" + var_80fc7ce33637cded + "<dev string:x1fc>" + reward_tier);

  if(!getscriptbundle(spawn_list)) {
    assertmsg("<dev string:x202>" + spawn_list);
    return;
  }

  pos = player_utility::getplayerlookatpos(level.player, level.player);
  var_e575d6f3c5157b63 = spawnscriptable(%"sat_zm_prop_obadiah", pos, (0, 0, 0));
  var_e575d6f3c5157b63 setscriptablepartstate(#"pod", #"landed");
  var_e575d6f3c5157b63.parent_ent = utility::spawn_model("<dev string:x236>", var_e575d6f3c5157b63.origin, var_e575d6f3c5157b63.angles);
  var_e575d6f3c5157b63 utility::scriptable_setparententity(var_e575d6f3c5157b63.parent_ent);
  state = [#"rare", #"epic", #"legendary"];
  var_e575d6f3c5157b63 setscriptablepartstate(#"hash_59cf6d5cb8013ac9", state[var_80fc7ce33637cded - 1]);
  var_e575d6f3c5157b63 setscriptablepartstate(#"effects", #"hash_f79010f855ea26f1");
  var_e575d6f3c5157b63.parent_ent rotateYaw(3080, 5, 0.75);
  var_e575d6f3c5157b63.parent_ent moveTo(var_e575d6f3c5157b63.parent_ent.origin + (0, 0, 256), 10, 0.25);
  var_e575d6f3c5157b63 setscriptablepartstate(#"hash_2e33d2de8de0663d", #"activate");
  wait 1.25;
  var_ffa0456cb8b18cd3 = level.var_35ab2e2f7a66d5ee.types["<dev string:x1c7>"].tier;
  spawn_count = var_ffa0456cb8b18cd3.num_to_spawn[var_80fc7ce33637cded - 1];
  var_d2dea1eb5c269d79 = getdvarfloat(@ "hash_9a9d53af1910bdf1", 0.25);
  spawn_options = common_item::function_c5093ef57497e721(var_e575d6f3c5157b63);
  spawn_options.var_8d4f327170228364 = 0;
  spawn_options.dropradiusscale = 2;
  spawn_options.var_8934e0ace9b7d996 = 0;
  spawn_options.var_8958d2ace9e03584 = 0;
  spawn_options.var_fda2f324ea7e833b = 72;
  common_item::function_577fe3f000fcb275(var_d2dea1eb5c269d79, spawn_count, spawn_list, spawn_options, undefined, undefined, 1);
  var_e575d6f3c5157b63 setscriptablepartstate(#"pod", #"exiting");
  wait 1;
  var_e575d6f3c5157b63 freescriptable();
}

function private function_be5f09634daef3b0(params) {
  level thread function_324dc9b5c9930e4d();
}

function private function_324dc9b5c9930e4d() {
  zombie = level.player function_514745ba27dcac82();

  if(!zombie || !isscriptedai(zombie)) {
    return;
  }

  if(zombie.aicategory != "<dev string:x241>") {
    return;
  }

  drop = level.player function_732644686f90e858((0, 0, 0), (0, 0, 0), "<dev string:x1c7>");
  zombie thread function_dabbd50b25b457e7(drop, 10, 64);
  wait 10;
  drop.var_e575d6f3c5157b63 freescriptable();
}

# /