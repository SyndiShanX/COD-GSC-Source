/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e1f93db5d3664c6.gsc
**********************************************/

#using script_16555c1140262e45;
#using script_17ecb46df92fab1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1d595888aac12e52;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_3ab6e780a7cbd499;
#using script_6dcf9f54cbf3594f;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_ed0408e435a084f0;

function private autoexec __init__system__() {
  system::register(#"hash_2cd342ea8f2d02d5", #"activity_common", &function_ebe8bbe912ed2049, undefined);
}

function private function_ebe8bbe912ed2049() {
  activity_common::registeractivitytype("REV_OB_SURPRISE_SHIPMENT", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_SURPRISE_SHIPMENT", 0, &function_98bd352c1637888a);
  activity_common::function_944074f3079c1d4e("REV_OB_SURPRISE_SHIPMENT", 1, &function_d1412a998f9db9ba);
  activity_common::function_944074f3079c1d4e("REV_OB_SURPRISE_SHIPMENT", 2, &END_ACTIVITY);
  activity_common::function_944074f3079c1d4e("REV_OB_SURPRISE_SHIPMENT", 3, &function_c9c191172bd1f234);
  activity_common::function_944074f3079c1d4e("REV_OB_SURPRISE_SHIPMENT", 4, &function_56e47fa52f94c3b1);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_SURPRISE_SHIPMENT");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_SURPRISE_SHIPMENT");

  if(!level._effect["vfx_sat_ob_gameplay_chest_spawn"]) {
    level._effect["vfx_sat_ob_gameplay_chest_spawn"] = loadfxasset("vfx_sat_ob_gameplay_chest_spawn");
  }
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  if(!isDefined(self.var_b34af6b9123b981f)) {
    self.var_b34af6b9123b981f = 1;
  }

  if(self.enemies.size) {
    namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, self.var_b34af6b9123b981f - self.enemies.size, self.var_b34af6b9123b981f);
  }

  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "mystery_box_brief");
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(!activity_instance_common::function_6bb0be4a3940d6e3(self)) {
    namespace_e81a4357e5094976::function_639b0047db8aec67(self, "mystery_box_fail", player_list);
  }

  if(self.playerparticipants.size == 0 && self.opened && self.enemies.size > 0) {
    foreach(enemy in self.enemies) {
      enemy.nocorpse = 1;
      enemy.var_a13bed1ac47e1b2c = 1;
      enemy kill();
    }

    activity_instance_common::endactivity(self, 0);
  }
}

function private function_56e47fa52f94c3b1() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level endon(#"game_ended");
  center_point = undefined;

  if(activity_instance.var_6734c74dae0b8385) {
    center_point = activity_instance.var_6734c74dae0b8385;
  }

  return center_point;
}

function function_98bd352c1637888a() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_4555610f800bc20b = ["karm", "mars"];
  var_b7db4d1a5bb88655 = utility::getStruct(self.varianttag, "targetname");

  if(!isDefined(activity_instance.var_91c91f4a631c481d)) {
    activity_instance.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  }

  var_8594adb9ae8adb32 = getentitylessscriptablearray(self.varianttag + "_container", #targetname);

  if(var_8594adb9ae8adb32.size == 1) {
    activity_instance.var_76e6cfa4ef07fa75 = var_8594adb9ae8adb32[0];
    activity_instance.var_76e6cfa4ef07fa75.var_8d4018f79df20166 = 0;
    self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(activity_instance.var_76e6cfa4ef07fa75.origin);
  } else {
    activity_instance.var_76e6cfa4ef07fa75 = spawnscriptable("sat_ob_surprise_shipping_container", var_b7db4d1a5bb88655.origin, var_b7db4d1a5bb88655.angles);
    activity_instance.var_76e6cfa4ef07fa75.var_8d4018f79df20166 = 1;
    self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(var_b7db4d1a5bb88655.origin);
  }

  if(activity_instance.var_76e6cfa4ef07fa75) {
    activity_instance.var_6734c74dae0b8385 = activity_instance.var_76e6cfa4ef07fa75.origin;
  } else {
    activity_instance.var_6734c74dae0b8385 = var_b7db4d1a5bb88655.origin;
  }

  activity_instance.var_76e6cfa4ef07fa75 setscriptablepartstate("state", "visible");
  activity_instance thread function_64fa2014af44a6ca();
  activity_instance.var_e05641f64c5fd5b4 = 0;
}

function private function_755770adf0741b2f() {
  var_c731fed4add8a04d = [72, 72, -72, -72, 96, 96, -96, -96];
  var_723cbc5853a62022 = [12, -12, 12, -12, 12, -12, 12, -12];
  z_offset = 48;
  namespace_afd630c962d60666::function_a04a87ce2edcdd82();
  var_a321aefa8952cb14 = function_aa6ab63470841817();
  target = spawnStruct();
  forward = anglestoright(self.var_76e6cfa4ef07fa75.angles);
  right = anglesToForward(self.var_76e6cfa4ef07fa75.angles);
  up = anglestoup(self.var_76e6cfa4ef07fa75.angles);

  for(i = 0; i < var_a321aefa8952cb14; i++) {
    var_e542a301f07fc4af = [];
    index = var_c731fed4add8a04d.size - 1 - i;
    target = {};
    targetloc = self.var_76e6cfa4ef07fa75.origin + forward * var_c731fed4add8a04d[index] + right * var_723cbc5853a62022[index] + up * z_offset;
    var_e542a301f07fc4af[var_e542a301f07fc4af.size] = targetloc;
    sign = var_c731fed4add8a04d[i] > 0 ? 1 : -1;
    var_f1202df822675b7c = targetloc + forward * 300 * sign;
    var_e542a301f07fc4af[var_e542a301f07fc4af.size] = var_f1202df822675b7c;
    spawnoptions = {};
    spawnoptions.activationdelay = 0.1;
    spawnoptions.var_bd2b4756836f0b9a = randomfloatrange(0.8, 1.3);
    spawnoptions.hovertime = randomfloatrange(1.8, 2.5);
    target.origin = spawnoptions.var_f1202df822675b7c;
    drone = namespace_afd630c962d60666::function_b6314e90da277a0b("explosive", target, var_e542a301f07fc4af, undefined, spawnoptions);
    drone namespace_afd630c962d60666::function_c2373db857efa03(self.playerparticipants);
    self.enemies[self.enemies.size] = drone;
  }
}

function private function_aa6ab63470841817() {
  switch (self.difficulty_region) {
    case #"hash_7bb2cd766703d463":
      return 2;
    case #"hash_af83e47edfa8900a":
      return 2;
    case #"hash_5343b465e56ec9a4":
      return 3;
    case #"hash_651f76c0ad6741ec":
      return 4;
    default:
      return 0;
  }
}

function private function_438f8326034ceac1(benable) {
  if(self.enemies) {
    foreach(enemy in self.enemies) {
      if(enemy.directorrequestid == self.request_id) {
        enemy.var_1b42fde5e2f63855 = !benable;
      }
    }
  }
}

function private function_6ce33da9a50aae35() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self waittill(#"hash_8244b1d62c841fa3");
  self.var_76e6cfa4ef07fa75 setscriptablepartstate(#"state", #"activate");
  self notify(#"activated");
  wait 1.8;
  self.var_ae7202a4ea4aa386 = 1;
  function_438f8326034ceac1(1);
}

function function_d1412a998f9db9ba() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance thread function_6ce33da9a50aae35();
  var_9573911a6f37ae5d = utility::array_random(activity_instance.var_91c91f4a631c481d.containerencounters);
  encounter_name = "ai_encounter:" + var_9573911a6f37ae5d.encounter;
  self.request_id = activity_instance namespace_76de21d55cf80789::function_eb8506829193f5eb(encounter_name, self.var_76e6cfa4ef07fa75.origin, 0, 1, 1, 1, 2);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(self.request_id, &finished_spawning, activity_instance);
  self.enemies = [];
  thread function_79a19f33d48080cb(self.request_id);

  if(utility::percent_chance(0)) {
    function_755770adf0741b2f();
  }

  if(self.var_76e6cfa4ef07fa75.var_8a52f1ad442f7d5c) {
    self.var_76e6cfa4ef07fa75.var_8a52f1ad442f7d5c freescriptable();
    self.var_76e6cfa4ef07fa75.var_8a52f1ad442f7d5c = undefined;
  }

  thread function_fa69d63fce243858();
  var_d79491f9f4c72f44 = getentitylessscriptablearray(self.varianttag + "_lootcache", #targetname);

  if(var_d79491f9f4c72f44.size == 1) {
    self.chest = var_d79491f9f4c72f44[0];
    self.chest setscriptablepartstate("body", "hidden");
  }
}

function END_ACTIVITY(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(activity_succeeded || activity_instance_common::function_6bb0be4a3940d6e3(activity_instance)) {
    namespace_e81a4357e5094976::function_639b0047db8aec67(activity_instance, "mystery_box_success");
    return;
  }

  namespace_e81a4357e5094976::function_639b0047db8aec67(activity_instance, "mystery_box_fail");
}

function function_c9c191172bd1f234() {
  if(self.var_76e6cfa4ef07fa75 && self.var_76e6cfa4ef07fa75 getscriptablepartstate("state") == "visible") {
    self.var_76e6cfa4ef07fa75 setscriptablepartstate("state", "activate");
  }
}

function function_fa69d63fce243858() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self waittill(#"hash_8244b1d62c841fa3");

  while(true) {
    var_98899ce11441b85b = self.enemies.size;
    self.enemies = utility::array_removedead_or_dying(self.enemies);

    if(var_98899ce11441b85b > self.enemies.size) {
      namespace_9085ae059032a84f::updateprogress(self.var_b34af6b9123b981f - self.enemies.size, self, self.var_b34af6b9123b981f);
    }

    if(self.enemies.size == 0 && self.playerparticipants.size > 0) {
      if(self.var_e05641f64c5fd5b4) {
        wait 3.5;
      } else {
        waitframe();
      }

      spawn_pos = self.var_76e6cfa4ef07fa75.origin + (0, 0, 15);
      spawn_options = common_item::function_bc5ff2958b71a708(spawn_pos, self.var_76e6cfa4ef07fa75.angles);
      spawn_options.var_f35b5b18b029c493 = 0;

      if(!isDefined(self.difficulty_region)) {
        self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.var_76e6cfa4ef07fa75.origin);
      }

      var_a376fd5283f69590 = function_d678f92a4d838f99();
      lootlist = "itemspawnlist:ob_activity_itemspawnlist_surprise_shipment_r" + var_a376fd5283f69590;
      item_name = function_c11af7a197679429(lootlist, 1);
      playFX(utility::getfx("vfx_sat_ob_gameplay_chest_spawn"), spawn_pos + (0, 0, 24));
      common_item::function_61c2c0251e742ffd(item_name[0], undefined, spawn_options);
      var_91507d2a1dc52ea7 = utility::getStruct("ability_case_" + self.varianttag, "targetname");

      if(var_91507d2a1dc52ea7.origin) {
        self.var_76e6cfa4ef07fa75.var_8a52f1ad442f7d5c = utility::callsharedfunc(#"hash_64a9edd36b275b6", #"spawn", var_91507d2a1dc52ea7.origin, undefined, undefined, #"tactical", var_91507d2a1dc52ea7.angles);

        if(self.var_76e6cfa4ef07fa75.var_8a52f1ad442f7d5c) {
          self.var_76e6cfa4ef07fa75.var_8a52f1ad442f7d5c.var_732e6bc7b3fbb50f = 1;
        }
      }

      activity_instance_common::endactivity(self, 1);
      return;
    }

    utility::array_any_wait(self.enemies, "entitydeleted");
  }
}

function function_79a19f33d48080cb(request_id) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level waittill("ai_encounter_despawning_" + request_id);
  activity_instance_common::endactivity(self, 0);
}

function private function_48d5465aa4af1d6b() {
  self notify(#"hash_2eb29d3d25b7413b");
  self endon(#"hash_2eb29d3d25b7413b");
  self endon(#"death");
  level endon(#"game_ended");
  var_ce3878a674e5dbf = 5;
  endtime = gettime() + var_ce3878a674e5dbf * 1000;
  var_22402606c961b292 = int(var_ce3878a674e5dbf / level.framedurationseconds);

  while(true) {
    waitframe();

    if(gettime() > endtime) {
      break;
    }

    sphere(self.origin, 8, (0, 1, 1), 1, var_22402606c961b292);
  }

  while(true) {
    waitframe();
    sphere(self.origin, 8, (0, 0, 0));
  }
}

function private function_ef27370bdfa84416(enemy, var_ba2f006234ab4d57 = 10, var_4e20cefbe439603e = 0, container, var_23471ca7e89c4aa9, var_74a08c15d60a450c, var_70cf47c663764f7b, forward_offset, right_offset, up_offset, angles_offset) {
  targetloc = container.origin + var_23471ca7e89c4aa9 * forward_offset + var_74a08c15d60a450c * right_offset + var_70cf47c663764f7b * up_offset;
  targetangles = container.angles + angles_offset;

  if(getdvarint(@ "hash_9b34aded3a0abf21", 0) == 1) {
    duration = 7200;
    sphere(container.origin, 13, (0, 1, 0), 1, duration);
    print3d(container.origin, "<dev string:x24>" + container.origin, (0, 1, 0), 1, 0.3, duration);
    sphere(targetloc, 10, (1, 0, 0), 1, duration);
    print3d(targetloc, "<dev string:x2f>" + targetloc, (1, 0, 0), 1, 0.3, duration);
    line(container.origin, targetloc, (1, 1, 0), 1, 1, duration);
    enemy thread function_48d5465aa4af1d6b();
  }

  enemy forceteleport(targetloc, targetangles, var_ba2f006234ab4d57, var_4e20cefbe439603e);
  enemy function_fa32376aaa88a7a2(container.origin, 3937.01);
}

function finished_spawning(requestid, activity_instance) {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_41f9287c4987add7 = function_9b649316adcccbaa(requestid);
  activity_instance.enemies = var_41f9287c4987add7.ai;
  forward = anglestoright(activity_instance.var_76e6cfa4ef07fa75.angles);
  right = anglesToForward(activity_instance.var_76e6cfa4ef07fa75.angles);
  up = anglestoup(activity_instance.var_76e6cfa4ef07fa75.angles);

  if(activity_instance.enemies.size == 1) {
    enemy = activity_instance.enemies[0];
    var_c15bc04e8424223e = enemy.turret && enemy.turret.dawg == enemy ? 8 : 0;
    var_5eaf1fccec6bee73 = 13 + var_c15bc04e8424223e;
    function_ef27370bdfa84416(enemy, 10, 1, activity_instance.var_76e6cfa4ef07fa75, forward, right, up, 0, 0, var_5eaf1fccec6bee73, (0, -90, 0));
  } else {
    var_c731fed4add8a04d = [72, 72, -72, -72, 96, 96, -96, -96];
    var_723cbc5853a62022 = [12, -12, 12, -12, 12, -12, 12, -12];
    rotations = [-90, -90, 90, 90, -90, -90, 90, 90];

    for(i = 0; i < activity_instance.enemies.size; i++) {
      enemy = activity_instance.enemies[i];
      var_c15bc04e8424223e = enemy.turret && enemy.turret.dawg == enemy ? 8 : 0;
      var_5eaf1fccec6bee73 = 13 + var_c15bc04e8424223e;
      function_ef27370bdfa84416(enemy, 10, 0, activity_instance.var_76e6cfa4ef07fa75, forward, right, up, var_c731fed4add8a04d[i], var_723cbc5853a62022[i], var_5eaf1fccec6bee73, (0, rotations[i], 0));
    }
  }

  if(!activity_instance.var_ae7202a4ea4aa386) {
    activity_instance function_438f8326034ceac1(0);
  }

  activity_instance.var_b34af6b9123b981f = activity_instance.enemies.size;
  activity_instance namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, activity_instance.enemies.size);
  activity_instance notify(#"hash_8244b1d62c841fa3");

  if(enemy) {
    if(enemy.turret && enemy.turret.dawg == enemy) {
      activity_instance.var_e05641f64c5fd5b4 = 1;
      enemy.turret dawg_turret::function_609516267ed6c6b3();
      enemy dawg_mp::function_5fb9cbb29986580b();
      waitframe();
      activity_instance.var_dbf5fc92cc0cb705 = activity_instance.var_76e6cfa4ef07fa75;
      enemy.owner = activity_instance.var_76e6cfa4ef07fa75;
      enemy.var_24954f14e27b448d = 1;
      namespace_e81a4357e5094976::function_639b0047db8aec67(activity_instance, "mystery_box_dawgs");
      return;
    }

    if(enemy.subclass == "juggerbot") {
      wait 2;
      namespace_e81a4357e5094976::function_639b0047db8aec67(activity_instance, "mystery_box_juggerbot");
      return;
    }

    wait 2;
    namespace_e81a4357e5094976::function_639b0047db8aec67(activity_instance, "mystery_box_robots");
  }
}

function function_64fa2014af44a6ca() {
  level endon(#"game_ended");
  self endon(#"instance_destroyed");
  var_6e07acb54f362252 = getplayersinradius(self.var_76e6cfa4ef07fa75.origin, 1968.5);

  while(true) {
    wait 0.2;
    var_6e07acb54f362252 = getplayersinradius(self.var_76e6cfa4ef07fa75.origin, 1968.5);

    if(var_6e07acb54f362252.size > 0) {
      participants = arrayintersection(var_6e07acb54f362252, self.playerparticipants);

      foreach(player in var_6e07acb54f362252) {
        if(!arraycontains(participants, player)) {
          activity_participation::function_bc67362dace4370c(self, player, "PlayerJoinedProximity");
        }
      }
    }

    if(self.playerparticipants.size > 0) {
      var_6e07acb54f362252 = getplayersinradius(self.var_76e6cfa4ef07fa75.origin, 1181.1);

      if(!self.opened && var_6e07acb54f362252.size > 0) {
        thread function_5f99ff007dd61514();
        self.opened = 1;
      }

      for(remainingplayers = self.playerparticipants; remainingplayers.size > 0; remainingplayers = arrayremove(remainingplayers, playersquad)) {
        var_9d47517118841a4c = 1;
        player = utility::array_get_first_item(remainingplayers);
        playersquad = namespace_e55955ff7520be97::function_44ef43ff1f6d21d4(player);

        foreach(squadmember in playersquad) {
          if(distance2dsquared(squadmember.origin, self.var_76e6cfa4ef07fa75.origin) < 1.55e+07) {
            var_9d47517118841a4c = 0;
            break;
          }

          foreach(enemy in self.enemies) {
            if(isalive(enemy) && distance2dsquared(squadmember.origin, enemy.origin) < 1.55e+07) {
              var_9d47517118841a4c = 0;
              break;
            }
          }
        }

        if(var_9d47517118841a4c) {
          activity_participation::function_1b2fcd30f5842df5(self, player, 2);
        }
      }
    }
  }
}

function private function_5f99ff007dd61514() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_76e6cfa4ef07fa75 setscriptablepartstate("audio", "playsound");
  wait 1.5;
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_470b4f0cecef4cf4(rewardstruct) {
  rewardstruct.origin = self.var_76e6cfa4ef07fa75.origin + (0, 0, 13);
  rewardstruct.angles = self.var_76e6cfa4ef07fa75.angles;
  return rewardstruct;
}

function private function_d678f92a4d838f99() {
  switch (self.difficulty_region) {
    case #"hash_7bb2cd766703d463":
      return 0;
    case #"hash_af83e47edfa8900a":
      return 1;
    case #"hash_5343b465e56ec9a4":
      return 2;
    case #"hash_651f76c0ad6741ec":
      return 3;
    default:
      return 0;
  }
}