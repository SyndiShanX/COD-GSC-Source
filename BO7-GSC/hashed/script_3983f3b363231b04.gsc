/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3983f3b363231b04.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2399696a9d953451;
#using script_2a9058c1321cd25d;
#using script_389453bced5e788e;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\common\equipment\molotov.gsc;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\hud_util;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_gemini\mp_sat_ob_gemini_audio;

#namespace namespace_2466a4c786927f0a;

function private autoexec __init__system__() {
  system::register(#"hash_4bf44c79256f4ee2", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_PRISON_MINECARTS";
  activity_common::registeractivitytype("OB_GEMINI_PRISON_MINECARTS", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_MINECARTS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_MINECARTS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_PRISON_MINECARTS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_PRISON_MINECARTS");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_bf50d4cbab71c7ef();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_a7ff0fb497acf138();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  if(!threatbiasgroupexists("threatbias_minecarts_prison_player")) {
    activity_instance function_e2faa5709401981e();
  }

  foreach(player in player_list) {
    activity_instance thread function_8d2c7cac7bed67be(player);
  }
}

function function_bf50d4cbab71c7ef() {
  activity_instance = self;
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
  level utility::flag_set_array(["flag_trig_prison_minecarts_player_entered", "flag_underground_barrier_01_opened"]);
  activity_instance thread namespace_3e6626bdf8d0fbba::function_139e7e4c5feaaa9d();
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("s_prison_underground_cache");
  level.var_38339011e62ddf3c = function_162e972ee20d92ba();
  activity_instance function_e2faa5709401981e();
  function_d67d028e3a76d9a();
}

function function_a7ff0fb497acf138() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  level.var_d53163b0ef2a4488 = 1;

  if(!isDefined(level.var_38339011e62ddf3c)) {
    level.var_38339011e62ddf3c = function_162e972ee20d92ba();
  }

  activity_instance thread function_15d28ee2e5fde9c9();
  activity_instance childthread function_4f8e20d66a665423();
  activity_instance childthread namespace_e4f4a2557fbf8285::function_881c3d0559c13e81();
  activity_instance thread function_e77682b6292e8afe();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_minecarts_weapon", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_prison_minecarts_equipment", undefined, 1);
  activity_instance thread function_ee5fbc7b9b6ce836();
  activity_instance thread function_683639709926f1f8();
  activity_instance thread function_9ec5504d443fba88();
  activity_instance thread function_f9e13d2e56c4b73c();
  utility::flag_wait_any("flag_minecarts_disable_murderholes", "flag_prison_minecarts_completed");
  activity_instance thread namespace_31b2bab150bfb17a::function_b317ecf8c6509b49();
  activity_instance thread namespace_31b2bab150bfb17a::function_4c86d412ebfdbccd();
  level utility::flag_wait("flag_prison_minecarts_completed");
  minecart = getEnt("gemini_prison_minecart_02", #targetname);

  if(isDefined(minecart)) {
    createnavobstaclebybounds(minecart.origin, (80, 40, 80), minecart.angles);
  }
}

function function_8d2c7cac7bed67be(player) {
  activity_instance = self;

  if(player utility::ent_flag("flag_prison_minecarts_player_setup")) {
    return;
  }

  player utility::ent_flag_set("flag_prison_minecarts_player_setup");

  if(!threatbiasgroupexists("threatbias_minecarts_prison_player")) {
    activity_instance function_e2faa5709401981e();
  }

  player setthreatbiasgroup("threatbias_minecarts_prison_player");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player thread namespace_3e6626bdf8d0fbba::function_96a0e2a80ed29132("flag_gemini_exfil_igc_begin");
  }

  player thread function_e302b1730723bf02();
  player thread namespace_3e6626bdf8d0fbba::function_a1f6804b27ef0d0e();
}

function function_e2faa5709401981e() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(threatbiasgroupexists("threatbias_minecarts_prison_soldier") && threatbiasgroupexists("threatbias_minecarts_prison_player")) {
    return;
  }

  createthreatbiasgroup("threatbias_minecarts_prison_soldier");
  createthreatbiasgroup("threatbias_minecarts_prison_player");
  setthreatbias("threatbias_minecarts_prison_player", "threatbias_minecarts_prison_soldier", 99999);

  if(threatbiasgroupexists("armory_entrance_zombies") && threatbiasgroupexists("armory_entrance_door_soldiers")) {
    return;
  }

  createthreatbiasgroup("armory_entrance_zombies");
  createthreatbiasgroup("armory_entrance_door_soldiers");
  setthreatbias("armory_entrance_zombies", "armory_entrance_door_soldiers", 1000);
  setthreatbias("armory_entrance_door_soldiers", "armory_entrance_zombies", 1000);
}

function function_ee5fbc7b9b6ce836() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(!utility::flag("flag_prison_minecarts_soldiers_spawned")) {
    activity_instance thread function_8173444db806cc26();
  }

  waitframe();
  activity_instance function_61952654ce586cb5();
  waitframe();
  activity_instance function_46e9fae59562f192();
}

function private function_e302b1730723bf02() {
  self notify(#"hash_d48c3e67eab31b65");
  self endon(#"hash_d48c3e67eab31b65");
  level endon(#"game_ended", #"flag_prison_minecarts_completed");
  self endon(#"death");
  var_954434fe592db004 = getnoentvolumearray("vol_minecarts_murderhole_grenade_monitor", #targetname);

  if(var_954434fe592db004.size == 0) {
    return;
  }

  while(!level utility::flag("flag_minecarts_disable_murderholes")) {
    self waittill(#"grenade_fire", grenade, weapon);

    if(isDefined(grenade)) {
      foreach(var_f1b985f5ae194a7c in var_954434fe592db004) {
        childthread function_59d9254eb2ac3e85(grenade, weapon, var_f1b985f5ae194a7c);
      }
    }

    waitframe();
  }
}

function private function_59d9254eb2ac3e85(grenade, weapon, var_f1b985f5ae194a7c) {
  level endon(#"game_ended", #"flag_minecarts_disable_murderholes");
  self endon(#"death");
  var_b2075cfb38436756 = ["sat_frag_grenade_ob", "sat_concussion_grenade_ob", "sat_molotov_ob", "sat_semtex_ob", "sat_cluster_grenade_ob", "sat_flash_grenade_ob", "sat_gas_grenade_ob", "sat_c4_ob", "sat_smoke_grenade_ob", "sat_impact_grenade_ob"];

  if(isDefined(weapon) && isDefined(weapon.basename)) {
    if(!arraycontains(var_b2075cfb38436756, weapon.basename)) {
      return;
    }
  }

  var_ad44ca48877804b0 = 0;

  while(true) {
    if(!isDefined(grenade)) {
      return;
    }

    if(grenade istouching(var_f1b985f5ae194a7c)) {
      var_ad44ca48877804b0 = 1;
      break;
    }

    waitframe();
  }

  if(var_ad44ca48877804b0 && isDefined(grenade)) {
    grenade waittill(#"explode", position);
    thread function_9bbd3b3facc3ee35(var_f1b985f5ae194a7c);
  }
}

function private function_9bbd3b3facc3ee35(var_f1b985f5ae194a7c) {
  level endon(#"game_ended");
  var_178cad3184b9b221 = var_f1b985f5ae194a7c utility::get_linked_structs()[0];

  if(isDefined(var_178cad3184b9b221) && !var_178cad3184b9b221 utility::ent_flag("flag_minecarts_murderhole_pause")) {
    if(var_178cad3184b9b221.var_b6d07bd629f855) {
      return;
    }

    if(isDefined(self)) {
      self notify(#"hash_6209370487c5c80e");
    }

    var_178cad3184b9b221 utility::ent_flag_set("flag_minecarts_murderhole_pause");

    if(isDefined(var_178cad3184b9b221.turret && !var_178cad3184b9b221.var_b6d07bd629f855)) {
      var_178cad3184b9b221.turret laseroff();
      var_178cad3184b9b221.turret laserforceoff();

      iprintlnbold("<dev string:x24>");
    }

    wait randomfloatrange(8, 12);

    if(!level utility::flag("flag_minecarts_disable_murderholes")) {
      var_178cad3184b9b221 utility::ent_flag_clear("flag_minecarts_murderhole_pause");

      if(isDefined(var_178cad3184b9b221.turret && !var_178cad3184b9b221.var_b6d07bd629f855)) {
        var_178cad3184b9b221.turret laseron();
        var_178cad3184b9b221.turret laserforceon();

        iprintlnbold("<dev string:x4f>");
      }
    }
  }
}

function function_bd35a25defaa37c7() {}

function private function_61952654ce586cb5() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  utility::flag_wait_or_timeout("flag_prison_minecarts_bridge_soldiers_spawned", 3);
  request_id = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("sat_sm04_gemini_ai_encounter_minecarts_allyzombies_armored", 0, 1, 1, 2);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(request_id, &function_58201ebc43033164);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_17e04585040441ee);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(request_id, &function_b0a0282a86971e4a);
  namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_5ced9ca0ff5f448b);
  namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);
}

function private function_58201ebc43033164(requestid, userdata) {
  utility::flag_set("flag_prison_minecarts_armored_zombies_spawned");
}

function private function_46e9fae59562f192() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  utility::flag_wait_all("flag_prison_minecarts_armored_zombies_spawned", "flag_prison_minecarts_pushing_zombies_spawned");
  activity_instance thread function_6d8378f9f2f0f1c2("sat_sm04_gemini_ai_encounter_minecarts_allyzombies_lower_prio", undefined, 25, 1);
  wait 1;
  activity_instance thread function_6d8378f9f2f0f1c2("sat_sm04_gemini_ai_encounter_minecarts_allyzombies_lower_prio2", undefined, 25, 0);
  wait 1;
  activity_instance thread function_6d8378f9f2f0f1c2("sat_sm04_gemini_ai_encounter_minecarts_allyzombies_lower_prio3", undefined, 20, 1);
  wait 1;
  activity_instance thread function_6d8378f9f2f0f1c2("sat_sm04_gemini_ai_encounter_minecarts_allyzombies_lower_prio4", undefined, 20, 0);
}

function function_1e1b533d7d40ba19(requestid) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  s_minecarts_breakable_barrier = utility::getStruct("s_minecarts_breakable_barrier", "targetname");
  var_70f83d0893b6973a = s_minecarts_breakable_barrier.origin;
  var_21c07b93c64cefc8 = 512;
  var_950ecf2e62eeedf = undefined;

  while(!level utility::flag("flag_minecarts_disable_murderholes")) {
    var_22b65f6dbdf06919 = utility::function_4325398d215ecda5(var_70f83d0893b6973a, activity_instance.playerparticipants);

    if(!isent(var_22b65f6dbdf06919) || !isPlayer(var_22b65f6dbdf06919)) {
      wait 2;
      continue;
    }

    if(!isDefined(level.var_38339011e62ddf3c.var_a9b20485583a126f)) {
      waitframe();
      continue;
    }

    minecart = function_47c86977a18df38b(level.var_38339011e62ddf3c.var_a9b20485583a126f, var_22b65f6dbdf06919.origin, 800);
    function_28fe15d9e2bfab0d(requestid);

    if(isDefined(minecart)) {
      var_950ecf2e62eeedf = minecart;
    } else {
      var_950ecf2e62eeedf = var_22b65f6dbdf06919;
    }

    function_c505198907e0d306(requestid, var_950ecf2e62eeedf, 1);
    activity_instance function_beb8f595d5995c2c(var_70f83d0893b6973a, var_22b65f6dbdf06919, var_21c07b93c64cefc8, requestid);

    if(getdvarint(@ "hash_374af06e51ddb737", 0)) {
      activity_instance childthread function_6347d74e674350ce(var_950ecf2e62eeedf);
    }

    wait 2;
  }

  waitframe();
  s_minecarts_zombie_floodfill_front = utility::getStruct("s_minecarts_zombie_floodfill_front", "targetname");

  if(isDefined(s_minecarts_zombie_floodfill_front)) {
    spawn_pos = s_minecarts_zombie_floodfill_front.origin;
    radius = 512;
  } else {
    spawn_pos = var_70f83d0893b6973a;
    radius = 768;
  }

  function_1ac3703e7bc56a8(requestid, spawn_pos, radius, 1);
}

function private function_beb8f595d5995c2c(var_70f83d0893b6973a, var_22b65f6dbdf06919, var_21c07b93c64cefc8, requestid) {
  var_1f30ece26f79f525 = distance2d(var_70f83d0893b6973a, var_22b65f6dbdf06919.origin) + var_21c07b93c64cefc8;
  data = function_9b649316adcccbaa(requestid);
  var_749152df177d1cee = 0;

  if(data.ai.size > 3) {
    var_749152df177d1cee = 1;
  }

  foreach(ai in data.ai) {
    if(isDefined(ai)) {
      players = getplayersinradius(ai.origin, 256);

      if(players.size > 0) {
        waitframe();
        continue;
      }

      var_778463950afa2a8e = distance2d(var_70f83d0893b6973a, ai.origin);

      if(var_778463950afa2a8e > var_1f30ece26f79f525) {
        ai namespace_3e6626bdf8d0fbba::function_f1ca11d6adaef60e();

        if(var_749152df177d1cee) {
          wait randomfloatrange(0.1, 0.9);
        } else {
          wait randomfloatrange(0.5, 1.5);
        }
      }
    }

    waitframe();
  }
}

function private function_6347d74e674350ce(var_950ecf2e62eeedf) {
  if(isDefined(var_950ecf2e62eeedf)) {
    namespace_3e6626bdf8d0fbba::function_e13be6567f123b13(var_950ecf2e62eeedf.origin, 1, 500, 2, (0, 1, 0));
  }
}

function private function_6d8378f9f2f0f1c2(var_7041d95e5cefc289, var_49b30b1eee2bf508, var_939a6122b3f49ea1 = 20, var_20848bca0889b709 = 0) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  request_id = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_7041d95e5cefc289, 0, 1, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_17e04585040441ee);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(request_id, &function_b03f119df58de22b);
  namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_5ced9ca0ff5f448b);

  while(!utility::flag("flag_prison_minecarts_completed")) {
    level utility::flag_wait_or_timeout("flag_minecarts_free_the_prisoners", 5);
    var_6328a8d099c428c = getaicount();

    if(var_6328a8d099c428c <= var_939a6122b3f49ea1) {
      namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);

      if(isDefined(var_49b30b1eee2bf508)) {
        utility::flag_set(var_49b30b1eee2bf508);
      }

      break;
    }

    wait 1;
  }

  if(!utility::flag("flag_prison_minecarts_completed") && var_20848bca0889b709 == 1) {
    activity_instance thread function_1e1b533d7d40ba19(request_id);
    return;
  }

  activity_instance thread function_2d312879dee7fd2c(request_id);
}

function private function_2d312879dee7fd2c(request_id) {
  s_minecarts_zombie_floodfill_front = utility::getStruct("s_minecarts_zombie_floodfill_front", "targetname");
  s_minecarts_zombie_floodfill_back = utility::getStruct("s_minecarts_zombie_floodfill_back", "targetname");

  if(isDefined(s_minecarts_zombie_floodfill_back)) {
    function_1ac3703e7bc56a8(request_id, s_minecarts_zombie_floodfill_back.origin, 768, 1);
  }

  level utility::flag_wait("flag_minecarts_disable_murderholes");

  if(isDefined(s_minecarts_zombie_floodfill_front)) {
    function_1ac3703e7bc56a8(request_id, s_minecarts_zombie_floodfill_front.origin, 512, 1);
  }
}

function private function_17e04585040441ee(requestid, instance, agent, data) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent namespace_3e6626bdf8d0fbba::function_376f4cf6d212ef9b(5);
  agent childthread function_7ee00cab3090dfaa();
  agent childthread namespace_3e6626bdf8d0fbba::function_11266ff8ae084f14("flag_trig_prison_minecarts_player_entered");
  agent childthread function_7f9b153e5d0e8aa0();

  if(isDefined(agent.directorspawndata.script_noteworthy)) {
    if(agent.directorspawndata.script_noteworthy == "armored_building01") {
      var_95390fbe07385588 = utility::getStruct("s_barrier_building_01", "targetname");
      var_bf7fe66580dabc2c = utility::getStructArray("s_building_01_attack_point", "targetname");
      agent function_6c3af37e8484faa6(var_95390fbe07385588, var_bf7fe66580dabc2c, "flag_minecarts_building01_gate_opened");
    } else if(agent.directorspawndata.script_noteworthy == "armored_building02") {
      var_e54dfc1a84327771 = utility::getStruct("s_barrier_building_02", "targetname");
      var_2de5570c5575aaa5 = utility::getStructArray("s_building_02_attack_point", "targetname");
      agent function_6c3af37e8484faa6(var_e54dfc1a84327771, var_2de5570c5575aaa5, "flag_minecarts_building02_gate_opened");
    }
  }

  if(utility::flag("flag_minecarts_armory_entrance") && isDefined(agent.var_73d79b5219b914a7)) {
    agent.maxhealth = agent.var_73d79b5219b914a7;
  }

  while(!utility::flag("flag_prison_minecarts_barrier_destroyed") && !utility::flag("flag_prison_minecarts_soldiers_defeated")) {
    var_a97d79fac8e7a1c7 = utility::get_noteworthy_array("prison_minecarts_soldier");
    var_a97d79fac8e7a1c7 = utility::array_removedead_or_dying(var_a97d79fac8e7a1c7, 1);

    if(var_a97d79fac8e7a1c7.size > 0) {
      ai_target = function_47c86977a18df38b(var_a97d79fac8e7a1c7, agent.origin, 6400);

      if(isalive(ai_target) && !ai_target.ignoreme && ai_target.type != "zombie") {
        agent function_f2fdf8ef124744e8(0, ai_target);
        ai_target utility::waittill_notify_or_timeout("death", 10);
        agent clearbtgoal(0);
      }
    }

    wait 1;
  }

  agent namespace_3e6626bdf8d0fbba::ai_nerf(3, "run");

  if(threatbiasgroupexists("armory_entrance_zombies")) {
    agent setthreatbiasgroup("armory_entrance_zombies");
  }

  utility::flag_wait("flag_prison_minecarts_barrier_destroyed");
  var_69fa372320ed0115 = utility::getStruct("s_prison_armory_entrance_zombie_attractor", "targetname");
  agent function_fa32376aaa88a7a2(var_69fa372320ed0115.origin, 6400);

  if(isDefined(level.var_6f1e76adcacad587)) {
    while(level.var_6f1e76adcacad587.ai_array.size > 0) {
      var_d580eedbdb7a2967 = utility::array_random(level.var_6f1e76adcacad587.ai_array);

      if(isalive(var_d580eedbdb7a2967) && var_d580eedbdb7a2967.type != "zombie") {
        agent function_f2fdf8ef124744e8(0, var_d580eedbdb7a2967);
        var_d580eedbdb7a2967 utility::waittill_notify_or_timeout("death", 10);
        agent clearbtgoal(0);
      }

      wait 1;
    }
  }

  utility::flag_wait("flag_prison_armory_entrance_soldiers_defeated");
  agent clearbtgoal(0);
  var_fd02c127fb956feb = utility::getStruct("s_prison_armory_ambush_zombie_attractor", "targetname");
  agent function_fa32376aaa88a7a2(var_fd02c127fb956feb.origin, 4000);
  agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function private function_7f9b153e5d0e8aa0() {
  level endon(#"game_ended", #"flag_prison_minecarts_soldiers_defeated");

  if(utility::flag("flag_prison_minecarts_soldiers_defeated")) {
    return;
  }

  while(isalive(self)) {
    if(level.players.size > 2) {
      namespace_3e6626bdf8d0fbba::function_f53463c3213de6a1("s_minecarts_breakable_barrier", "flag_prison_minecarts_completed", 20, 10);
      wait randomfloatrange(1, 9);
      continue;
    }

    namespace_3e6626bdf8d0fbba::function_f53463c3213de6a1("s_minecarts_breakable_barrier", "flag_prison_minecarts_completed", 25, 15);
    wait randomfloatrange(5, 15);
  }
}

function function_683639709926f1f8() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  trig = getnoentvolumearray("trig_prison_minecarts_zombie_kill", #targetname)[0];

  if(!isDefined(trig)) {
    return;
  }

  var_2c90fc1fdbf63d0d = 0;

  while(!utility::flag("flag_trig_prison_minecarts_zombie_kill")) {
    a_zombies = getaiarray(level.players[0].team);

    foreach(zombie in a_zombies) {
      if(!isalive(zombie)) {
        waitframe();
        continue;
      }

      if(zombie utility::ent_flag("scene_active") || zombie utility::ent_flag("spawn_animating")) {
        waitframe();
        continue;
      }

      if(isDefined(zombie.magic_bullet_shield)) {
        waitframe();
        continue;
      }

      if(!zombie istouching(trig)) {
        waitframe();
        continue;
      }

      a_players = getplayersinradius(zombie.origin, 256);

      if(!var_2c90fc1fdbf63d0d && a_players.size == 0 && isDefined(level.var_e0dd2d1dd76b9c3f) && level.var_e0dd2d1dd76b9c3f.ai_array.size > 0) {
        var_d542438151972d9b = level.var_e0dd2d1dd76b9c3f.ai_array[0];

        if(isDefined(var_d542438151972d9b) && isDefined(zombie)) {
          var_d542438151972d9b launchgrenade("sat_frag_grenade_mp", zombie.origin + (0, 0, 10), (0, 0, 0), 0.05);
          var_2c90fc1fdbf63d0d = 1;
        }
      } else {
        switch (randomint(9)) {
          case 0:
            zombie namespace_b76ff2659823e89d::function_61b75f09c6601780();
            zombie kill();
            break;
          case 1:
            zombie namespace_b76ff2659823e89d::dismember_head();
            var_2c90fc1fdbf63d0d = 0;
            break;
          case 2:
          case 3:
            zombie namespace_b76ff2659823e89d::function_a3c15cd570e1bb61();
            break;
          case 4:
          case 5:
            zombie namespace_b76ff2659823e89d::function_6b9f02ef952ce7bc();
            break;
          default:
            zombie namespace_b76ff2659823e89d::function_14463e39cc414bab(1);
            break;
        }
      }

      wait randomfloatrange(0.1, 0.3);
    }

    wait 0.1;
  }
}

function function_7ee00cab3090dfaa(var_960d5ac1e16a4c2d = 384, var_996d5a0bed173c5 = 0) {
  level endon(#"game_ended", #"flag_minecarts_cart_reached_end", #"flag_minecarts_armory_entrance");
  self endon(#"death");
  var_9c28faff01b44161 = squared(var_960d5ac1e16a4c2d);
  n_hits = 0;

  while(true) {
    self waittill(#"damage", amount, attacker, direction, point, damagetype, modelname, tagname, partname, idflags, objweapon);

    if(isDefined(objweapon) && getweaponbasename(objweapon) == "sat_ob_turret_gemini") {
      n_hits++;
      var_9f74b7296c79d3d9 = 50;

      if(var_996d5a0bed173c5) {
        var_9f74b7296c79d3d9 += randomintrange(25, 100);
      } else if(isDefined(attacker.origin)) {
        distsq = distancesquared(self.origin, attacker.origin);
        distfrac = (distsq - var_9c28faff01b44161) / distsq;
        distfrac = clamp(distfrac, 0, 1);
        var_9f74b7296c79d3d9 = math::lerp(150, 0, distfrac) + n_hits * 30;
      }

      if(self.subclass == "zombie_base_armored_heavy" || utility::ent_flag("flag_zombie_barrier_attacker")) {
        var_9f74b7296c79d3d9 -= 50;
      }

      if(var_9f74b7296c79d3d9 > 75) {
        if(utility::percent_chance(var_9f74b7296c79d3d9)) {
          namespace_b76ff2659823e89d::function_61b75f09c6601780();
          self kill();
        }
      } else if(var_9f74b7296c79d3d9 > 50) {
        if(utility::percent_chance(var_9f74b7296c79d3d9)) {
          var_51ef870503967f06 = point[2] - self.origin[2];

          if(var_51ef870503967f06 > 48) {
            namespace_b76ff2659823e89d::dismember_head();
          } else {
            switch (randomint(5)) {
              case 0:
                namespace_b76ff2659823e89d::function_a3c15cd570e1bb61();
                break;
              case 1:
                namespace_b76ff2659823e89d::function_6b9f02ef952ce7bc();
                break;
              default:
                namespace_b76ff2659823e89d::function_14463e39cc414bab(1);
                break;
            }
          }
        }
      } else if(utility::cointoss()) {
        zombie_knockdown::function_a113e6ee43535d37(point, amount * 2);
      }
    }

    wait 0.1;
  }
}

function private function_6c3af37e8484faa6(var_dff548c3090b7c3b, var_91b2413e9dd30742, var_9d88e82a2f9e49db) {
  self endon(#"death");
  self.attractor = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_dff548c3090b7c3b, 1, 256, 1, undefined, undefined, 0, "team_hundred_ninety", 1);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(self.attractor, 120);

  if(isarray(var_91b2413e9dd30742)) {
    zombie_attractor_manager::function_a46b4b348405aec3(self.attractor, var_91b2413e9dd30742);
  }

  if(isDefined(var_9d88e82a2f9e49db)) {
    utility::flag_wait_any(var_9d88e82a2f9e49db, "flag_prison_minecarts_barrier_destroyed");
  } else {
    utility::flag_wait("flag_prison_minecarts_barrier_destroyed");
  }

  zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.attractor);

  if(utility::flag("flag_prison_minecarts_barrier_destroyed")) {
    namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
  }
}

function private function_b03f119df58de22b(requestid, userdata) {
  var_6328a8d099c428c = getaicount();

  if(!utility::flag("flag_trig_prison_minecarts_player_entered")) {
    if(var_6328a8d099c428c > 20) {
      return false;
    }
  } else if(var_6328a8d099c428c > 25) {
    return false;
  }

  if(utility::flag("flag_prison_minecarts_completed")) {
    return false;
  }

  return true;
}

function private function_b0a0282a86971e4a(requestid, userdata) {
  var_6328a8d099c428c = getaicount();

  if(var_6328a8d099c428c > 35) {
    return false;
  }

  if(utility::flag("flag_prison_minecarts_completed")) {
    return false;
  }

  return true;
}

function private function_5ced9ca0ff5f448b(requestid, userdata) {
  if(utility::flag("flag_prison_minecarts_completed")) {
    return true;
  }

  return false;
}

function function_75a45b38e9980e4c() {}

function function_8173444db806cc26() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");

  if(!isDefined(level.var_e0dd2d1dd76b9c3f)) {
    level.var_e0dd2d1dd76b9c3f = spawnStruct();

    if(!isDefined(level.var_e0dd2d1dd76b9c3f.ai_array)) {
      level.var_e0dd2d1dd76b9c3f.ai_array = [];
    }
  }

  if(!threatbiasgroupexists("threatbias_minecarts_prison_soldier")) {
    activity_instance function_e2faa5709401981e();
  }

  if(!utility::flag("flag_prison_minecarts_bridge_soldiers_spawned")) {
    activity_instance function_f6837de7b194f4a4();
    waitframe();
  }

  activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("sat_sm04_gemini_ai_encounter_minecarts_soldiers", &function_7fe0d09470b3b9aa, undefined, "flag_minecarts_disable_murderholes", 2, 0, &function_83966e712aed6fdd, &function_3526b9de0730f68e);
  waitframe();
  activity_instance childthread function_e76f4c3c5d5d991e();
}

function private function_83966e712aed6fdd(requestid, userdata, wavenumber) {
  if(level utility::flag("flag_trig_prison_minecarts_armory_approach")) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0);
    return false;
  }

  if(level utility::flag("flag_prison_minecarts_soldiers_reinforce")) {
    return true;
  }

  return false;
}

function private function_3526b9de0730f68e(requestid, userdata) {
  utility::flag_set("flag_prison_minecarts_soldiers_spawned");
}

function function_f6837de7b194f4a4() {
  activity_instance = self;
  level endon(#"game_ended");

  if(!threatbiasgroupexists("threatbias_minecarts_prison_soldier")) {
    activity_instance function_e2faa5709401981e();
  }

  level utility::flag_set("flag_prison_minecarts_bridge_soldiers_spawned");
  activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("sat_sm04_gemini_ai_encounter_minecarts_soldiers_bridge", &function_7fe0d09470b3b9aa, undefined, "flag_minecarts_disable_murderholes");
}

function private function_7fe0d09470b3b9aa(requestid, instance, agent, userdata) {
  level endon(#"game_ended");
  agent endon(#"death");

  if(!isDefined(level.var_e0dd2d1dd76b9c3f)) {
    level.var_e0dd2d1dd76b9c3f = spawnStruct();

    if(!isDefined(level.var_e0dd2d1dd76b9c3f.ai_array)) {
      level.var_e0dd2d1dd76b9c3f.ai_array = [];
    }
  }

  agent.grenadeammo = 0;
  agent agent_utils::function_1874e18b42e6d814(&namespace_3e6626bdf8d0fbba::function_cb3d5af3567a0360);

  if(agent.directorspawndata.script_noteworthy == "prison_minecarts_soldier_unreachable") {
    agent.var_5f67f06be6e240ab = 1;
    agent ai::set_ignoreme(1);

    if(threatbiasgroupexists("threatbias_minecarts_prison_soldier")) {
      agent setthreatbiasgroup("threatbias_minecarts_prison_soldier");
    } else {
      iprintln("<dev string:x66>");
    }

    if(!utility::flag("flag_underground_barrier_01_opened")) {
      agent ai::set_ignoreall(1);
      utility::flag_wait("flag_underground_barrier_01_opened");
      agent ai::set_ignoreall(0);
    }
  } else {
    agent thread namespace_3e6626bdf8d0fbba::function_7653e4bbe774fb50(level.var_e0dd2d1dd76b9c3f);

    if(!utility::flag("flag_underground_barrier_01_opened")) {
      agent ai::set_ignoreme(1);
      agent ai::set_ignoreall(1);
      utility::flag_wait("flag_underground_barrier_01_opened");
      agent ai::set_ignoreme(0);
      agent ai::set_ignoreall(0);
    }
  }

  var_95b86e61b2c6a7 = utility::array_random(level.players);

  if(var_95b86e61b2c6a7) {
    agent getenemyinfo(var_95b86e61b2c6a7);
  }

  agent demeanoroverride("combat");

  if(agent.var_5f67f06be6e240ab) {
    level utility::flag_wait_any("flag_minecarts_disable_murderholes", "flag_trig_prison_minecarts_flanker_nerf");
    agent namespace_3e6626bdf8d0fbba::ai_nerf();
    utility::flag_wait_or_timeout("flag_minecarts_armory_entrance", 5);
    agent namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
    return;
  }

  level utility::flag_wait("flag_minecarts_disable_murderholes");
  agent namespace_3e6626bdf8d0fbba::ai_nerf();
  v_minecarts_soldiers_back = getEnt("v_minecarts_soldiers_back", #targetname);

  if(isDefined(v_minecarts_soldiers_back)) {
    agent setgoalvolumeauto(v_minecarts_soldiers_back);
    return;
  }

  iprintlnbold("<dev string:xcc>");
}

function private function_e76f4c3c5d5d991e() {
  activity_instance = self;
  utility::flag_wait("flag_prison_minecarts_soldiers_spawned");
  assert(isDefined(level.var_e0dd2d1dd76b9c3f), "<dev string:x115>");

  while(true) {
    waitframe();
    level.var_e0dd2d1dd76b9c3f namespace_3e6626bdf8d0fbba::function_662bc797edfdfa9d("soldier");

    if(!utility::flag("flag_prison_minecarts_soldiers_reinforce") && level.var_e0dd2d1dd76b9c3f.ai_array.size < 2) {
      utility::flag_set("flag_prison_minecarts_soldiers_reinforce");
      wait 1;
    }

    if(level.var_e0dd2d1dd76b9c3f.ai_array.size <= 0) {
      break;
    }
  }

  utility::flag_set("flag_prison_minecarts_soldiers_defeated");

  iprintlnbold("<dev string:x148>");
}

function function_a153d28e50824b51() {}

function private function_f9e13d2e56c4b73c() {
  activity_instance = self;
  activity_instance thread namespace_3e6626bdf8d0fbba::function_bad374b9f21345b("e_prison_minecarts_building1_gate", "flag_minecarts_building01_gate_opened", undefined, "flag_prison_armory_oob_enabled");
  activity_instance thread namespace_3e6626bdf8d0fbba::function_bad374b9f21345b("e_prison_minecarts_building2_gate", "flag_minecarts_building02_gate_opened", undefined, "flag_prison_armory_oob_enabled");
}

function private function_e77682b6292e8afe() {
  activity_instance = self;
  level endon(#"flag_prison_minecarts_completed");
  utility::flag_wait("flag_minecarts_armory_entrance");
  utility::flag_set("flag_minecarts_disable_murderholes");
  level.onplayerdamaged = undefined;
}

function function_671e5ee77b95466b() {}

function private function_9ec5504d443fba88() {
  activity_instance = self;
  s_minecarts_breakable_barrier = utility::getStruct("s_minecarts_breakable_barrier", "targetname");
  s_minecarts_breakable_barrier.var_99f07e23b3035df2 = getEnt("sm_minecarts_breakable_barrier", #targetname);
  s_minecarts_breakable_barrier.var_e3469ba42a2060a = getEnt("sbm_minecarts_breakable_barrier", #targetname);
  var_8bb1baf9d923888e = utility::getStructArray("s_minecarts_breakable_barrier_att_point", "targetname");
  activity_instance thread function_7a864488159d8c23(s_minecarts_breakable_barrier, var_8bb1baf9d923888e);
  activity_instance thread function_ac2588d6ae906399();
  activity_instance thread function_47c4200d5f02618(s_minecarts_breakable_barrier, "flag_minecarts_armory_entrance", "flag_prison_minecarts_barrier_destroyed", 25);
}

function private function_7a864488159d8c23(var_dff548c3090b7c3b, var_a2d856f418c07d6a) {
  level endon(#"game_ended", #"flag_prison_minecarts_barrier_destroyed");
  var_99f07e23b3035df2 = var_dff548c3090b7c3b.var_99f07e23b3035df2;
  var_e3469ba42a2060a = var_dff548c3090b7c3b.var_e3469ba42a2060a;
  utility::flag_wait("flag_prison_minecarts_soldiers_defeated");
  level thread function_cb73f272150c67b5();
  var_99f07e23b3035df2 setCanDamage(0);
  var_99f07e23b3035df2.health = 750;
  var_e773fcebdd38c78c = zombie_attractor_manager::add_attractor(var_dff548c3090b7c3b, 3, 3072, 1, undefined, &function_817890260bda8272, 0, "team_hundred_ninety");
  zombie_attractor_manager::function_4c34b0f066a9d9fe(var_e773fcebdd38c78c, 90);
  zombie_attractor_manager::function_a46b4b348405aec3(var_e773fcebdd38c78c, var_a2d856f418c07d6a);
  s_minecarts_armory_gate_allplayers = utility::getStruct("s_minecarts_armory_gate_allplayers", "targetname");
  childthread namespace_3e6626bdf8d0fbba::function_c346435ed6d8395e("flag_minecarts_armory_entrance", s_minecarts_armory_gate_allplayers, 384, 5);
  var_99f07e23b3035df2 childthread function_74ad72d5c3faa0e0(s_minecarts_armory_gate_allplayers);
  var_7e35be63c1c6cced = 0;
  var_1595b8230295385b = 0;

  while(var_99f07e23b3035df2.health > 0) {
    var_99f07e23b3035df2 waittill(#"damage");
    var_99f07e23b3035df2 playSound("evt_sat_gem_zombies_gate_impacts");

    if(var_99f07e23b3035df2.health <= 450 && !var_7e35be63c1c6cced) {
      var_7e35be63c1c6cced = 1;
      var_99f07e23b3035df2 setscriptablepartstate("main", "damaged");
    } else if(var_99f07e23b3035df2.health <= 225 && !var_1595b8230295385b) {
      var_1595b8230295385b = 1;
      var_99f07e23b3035df2 setscriptablepartstate("main", "breaking");
    }

    iprintln("<dev string:x170>" + string(var_99f07e23b3035df2.health));

    waitframe();
  }

  var_e3469ba42a2060a hide();
  var_e3469ba42a2060a connectpaths();
  var_99f07e23b3035df2 setscriptablepartstate("main", "dead");
  zombie_attractor_manager::remove_attractor(var_e773fcebdd38c78c);
  utility::flag_set("flag_prison_minecarts_barrier_destroyed");
}

function function_cb73f272150c67b5() {
  s_minecarts_breakable_barrier = utility::getStruct("s_minecarts_breakable_barrier", "targetname");
  var_d5dfc49b010c3ea6 = getaiarrayinradius(s_minecarts_breakable_barrier.origin, 1024, level.players[0].team);

  if(var_d5dfc49b010c3ea6.size > 8) {
    level utility::flag_set_delayed("flag_prison_minecarts_zombies_attractor_expand", 5);
    return;
  }

  if(var_d5dfc49b010c3ea6.size > 4) {
    level utility::flag_set_delayed("flag_prison_minecarts_zombies_attractor_expand", 2);
    return;
  }

  level utility::flag_set("flag_prison_minecarts_zombies_attractor_expand");
}

function private function_ac2588d6ae906399() {
  level endon(#"game_ended");
  utility::flag_wait("flag_prison_minecarts_soldiers_defeated");
  var_7a16dcf417e37dc5 = utility::getStruct("s_minecarts_breakable_barrier_spectator", "targetname");
  var_18abf64ea4bec417 = utility::getStructArray("s_minecarts_breakable_barrier_spectator_point", "targetname");
  var_aa6b103f43bd1388 = zombie_attractor_manager::add_attractor(var_7a16dcf417e37dc5, 0, 3072, 0, undefined, &function_817890260bda8272, 0, "team_hundred_ninety");
  zombie_attractor_manager::function_a46b4b348405aec3(var_aa6b103f43bd1388, var_18abf64ea4bec417);
  level utility::flag_wait("flag_prison_minecarts_barrier_destroyed");
  zombie_attractor_manager::remove_attractor(var_aa6b103f43bd1388);
}

function private function_74ad72d5c3faa0e0(var_4ed46be95235b8ff) {
  level endon(#"game_ended");

  while(self.health > 0) {
    var_9bf247f77790f44b = function_509cdc288ce95f14(var_4ed46be95235b8ff);

    if(var_9bf247f77790f44b) {
      self setCanDamage(1);
    } else {
      self setCanDamage(0);
    }

    wait 1;
  }
}

function private function_509cdc288ce95f14(var_4ed46be95235b8ff) {
  var_d5dfc49b010c3ea6 = getaiarrayinradius(var_4ed46be95235b8ff.origin, 256, level.players[0].team);

  if(utility::flag("flag_minecarts_armory_entrance") && !isDefined(var_4ed46be95235b8ff.var_6532cf3aab48288a)) {
    var_4ed46be95235b8ff.var_6532cf3aab48288a = gettime();
    var_4ed46be95235b8ff.var_14d5e0c113f99a3f = var_4ed46be95235b8ff.var_6532cf3aab48288a + utility::function_4b74c15943231980(3);
  }

  var_6761390ea63cd7c0 = 3;

  if(gettime() > var_4ed46be95235b8ff.var_14d5e0c113f99a3f) {
    var_6761390ea63cd7c0 = 1;
  }

  if(utility::flag("flag_minecarts_armory_entrance") && var_d5dfc49b010c3ea6.size >= var_6761390ea63cd7c0) {
    utility::flag_set("flag_prison_minecarts_zombies_near_gate");
    return true;
  }

  utility::flag_clear("flag_prison_minecarts_zombies_near_gate");
  return false;
}

function private function_817890260bda8272(attractor, zombie) {
  if(!isalive(zombie) || !isDefined(attractor)) {
    return false;
  }

  if(zombie namespace_b76ff2659823e89d::is_crawling()) {
    return false;
  }

  if(zombie utility::ent_flag("scene_active")) {
    return false;
  }

  if(isDefined(zombie.directorspawndata.script_noteworthy)) {
    if(zombie.directorspawndata.script_noteworthy == "armored_building01") {
      if(utility::flag("flag_minecarts_building01_gate_opened")) {
        return true;
      }
    } else if(zombie.directorspawndata.script_noteworthy == "armored_building02") {
      if(utility::flag("flag_minecarts_building02_gate_opened")) {
        return true;
      }
    }

    return false;
  }

  if(!utility::flag("flag_prison_minecarts_zombies_attractor_expand")) {
    s_minecarts_breakable_barrier = utility::getStruct("s_minecarts_breakable_barrier", "targetname");

    if(distance2dsquared(zombie.origin, s_minecarts_breakable_barrier.origin) > 1048576) {
      return false;
    }
  }

  zombie utility::ent_flag_set("flag_zombie_barrier_attacker");
  return true;
}

function private function_47c4200d5f02618(Barrier, var_2ac6c24c806432f4, var_7d71e31e58069f2d, var_c68402cc845e5bec) {
  level endon(var_7d71e31e58069f2d);
  utility::flag_wait(var_2ac6c24c806432f4);

  iprintlnbold("<dev string:x181>" + var_c68402cc845e5bec);

  wait var_c68402cc845e5bec;

  if(isDefined(Barrier.var_8a16042fb808fc82.health)) {
    Barrier.var_8a16042fb808fc82.health = 0;
  }

  zombie_attractor_manager::remove_attractor(Barrier);
}

function function_9d119d41805b1d40() {}

function function_162e972ee20d92ba() {
  var_38339011e62ddf3c = spawnStruct();
  var_2b75a939d5b42137 = function_5ecf0f07bdb2ad79("gemini_prison_minecart_01");
  var_2b75aa39d5b4236a = function_5ecf0f07bdb2ad79("gemini_prison_minecart_02");
  var_2b75ab39d5b4259d = function_5ecf0f07bdb2ad79("gemini_prison_minecart_03");
  var_38339011e62ddf3c.var_a9b20485583a126f = [var_2b75a939d5b42137.var_5da92e829fd7169f, var_2b75aa39d5b4236a.var_5da92e829fd7169f, var_2b75ab39d5b4259d.var_5da92e829fd7169f];
  var_38339011e62ddf3c.var_f9031a711ed56370 = [var_2b75a939d5b42137, var_2b75aa39d5b4236a, var_2b75ab39d5b4259d];
  level thread function_5875b3494c610f43(var_38339011e62ddf3c.var_f9031a711ed56370);
  level thread function_55e24d4d0c92bfa5();
  utility::array_thread(var_38339011e62ddf3c.var_f9031a711ed56370, &namespace_9ab9a6b7a34223f8::function_7f2312ed7cf0d226);
  utility::array_thread(var_38339011e62ddf3c.var_f9031a711ed56370, &function_b650df9a5320dbd4);
  return var_38339011e62ddf3c;
}

function function_5ecf0f07bdb2ad79(str_type) {
  var_b16ce159e77eb540 = {
    #var_bb9cbca5b5bb314c: getEntArray(str_type + "_clip", #targetname), #var_5da92e829fd7169f: getEnt(str_type, #targetname), #id: str_type
  };

  if(!isDefined(var_b16ce159e77eb540.var_5da92e829fd7169f)) {
    return;
  }

  var_b16ce159e77eb540.var_5da92e829fd7169f markkeyframedmover();
  var_b16ce159e77eb540.var_5da92e829fd7169f forcenetfieldhighlod(1);
  var_b16ce159e77eb540.var_5da92e829fd7169f setmoveroptimized(1);
  var_b16ce159e77eb540.var_5da92e829fd7169f setmoverantilagged(1);
  var_40cef15eccc4ed59 = utility::spawn_tag_origin(var_b16ce159e77eb540.var_5da92e829fd7169f.origin, var_b16ce159e77eb540.var_5da92e829fd7169f.angles);
  var_40cef15eccc4ed59.health = 99999;
  var_40cef15eccc4ed59 linkTo(var_b16ce159e77eb540.var_5da92e829fd7169f);
  createnavrepulsor(var_b16ce159e77eb540.id + "_navRepulsor", 1000000, var_40cef15eccc4ed59, 100, 1);

  foreach(clip in var_b16ce159e77eb540.var_bb9cbca5b5bb314c) {
    clip linkTo(var_b16ce159e77eb540.var_5da92e829fd7169f);
    clip markkeyframedmover();
    clip forcenetfieldhighlod(1);
    clip setmoveroptimized(1);
    clip setmoverantilagged(1);

    if(clip.script_noteworthy == str_type + "_platform") {
      clip.moverdoesnotkill = 1;
      clip.carriabletype = 1;
    }
  }

  if(!isDefined(var_b16ce159e77eb540)) {
    iprintlnbold("<dev string:x1a7>" + str_type);

    return;
  }

  var_b16ce159e77eb540 thread function_22b00505657f2c2d();
  return var_b16ce159e77eb540;
}

function function_22b00505657f2c2d() {
  level endon(#"game_ended");
  utility::flag_wait("flag_prison_minecarts_barrier_destroyed");
  destroynavrepulsor(self.id + "_navRepulsor");
}

function function_5875b3494c610f43(var_f9031a711ed56370) {
  level endon(#"flag_prison_minecarts_barrier_destroyed", #"flag_minecarts_armory_entrance");
  animnode = {
    #angles: (0, 0, 0), #origin: (-47661, 4825, -176)
  };
  animnode scene::set_scriptbundle("sat_cin_gem_zmb_minecart_push_path");
  var_c1a0674ffc75625 = {
    #angles: (0, 0, 0), #origin: (-47661, 4825, -176)
  };
  var_c1a0674ffc75625 scene::set_scriptbundle("sat_cin_gem_zmb_minecart_push_left");
  var_491b3a60f997363e = {
    #angles: (0, 0, 0), #origin: (-47661, 4825, -176)
  };
  var_491b3a60f997363e scene::set_scriptbundle("sat_cin_gem_zmb_minecart_push_right");
  utility::flag_wait_any("flag_trig_prison_minecarts_player_entered", "flag_underground_barrier_01_opened");
  var_f9031a711ed56370[0] thread function_36b79e8e36442499();
  animnode childthread function_b99e38bed04b611b(var_f9031a711ed56370[0], "path_middle");
  var_c1a0674ffc75625 childthread function_b99e38bed04b611b(var_f9031a711ed56370[2], "path_left_idle");
  var_491b3a60f997363e childthread function_b99e38bed04b611b(var_f9031a711ed56370[1], "path_right_idle");
  utility::flag_wait_or_timeout("flag_trig_prison_minecarts_begin_left_minecart", 8);
  var_c1a0674ffc75625 childthread function_b99e38bed04b611b(var_f9031a711ed56370[2], "path_left");

  if(!utility::flag("flag_prison_minecarts_middle_cart_end")) {
    utility::flag_wait_or_timeout("flag_prison_minecarts_middle_cart_end", 3);
  }

  var_491b3a60f997363e childthread function_b99e38bed04b611b(var_f9031a711ed56370[1], "path_right");
}

function function_55e24d4d0c92bfa5() {
  level endon(#"game_ended");
  level utility::waittill_all_in_array(["minecart_anim_zombie_01_spawned", "minecart_anim_zombie_02_spawned", "minecart_anim_zombie_03_spawned"]);
  level utility::flag_set("flag_prison_minecarts_pushing_zombies_spawned");
}

function function_36b79e8e36442499() {
  level endon(#"flag_prison_minecarts_barrier_destroyed", #"flag_minecarts_armory_entrance");
  utility::flag_wait("flag_prison_minecarts_middle_cart_end");

  if(isDefined(level.players[0])) {
    var_b3f3b8c14f799fc4 = level.players[0];

    if(isDefined(var_b3f3b8c14f799fc4)) {
      var_a2ed83ab36ec43c8 = spawn("script_model", self.var_5da92e829fd7169f.origin);
      var_a2ed83ab36ec43c8.owner = var_b3f3b8c14f799fc4;
      thread molotov::molotov_simulate_impact(var_a2ed83ab36ec43c8, self.var_5da92e829fd7169f.origin, self.var_5da92e829fd7169f.angles, self, (0, 0, 0), gettime(), undefined);
    }
  }
}

function function_b99e38bed04b611b(minecart, shotname) {
  animnode = self;
  var_d8561c0c0f1d76c0 = strtok(minecart.id, "_");
  id = var_d8561c0c0f1d76c0[3];

  if(!isDefined(minecart.zombie)) {
    if(shotname == "path_middle") {
      thread function_ba93403230dcd3f2(minecart, 1);
    } else {
      thread function_ba93403230dcd3f2(minecart);
    }

    while(!isDefined(minecart.zombie) || !isDefined(minecart.var_5da92e829fd7169f)) {
      wait 0.1;
    }

    level notify("minecart_anim_zombie_" + id + "_spawned");
    var_ad0f6b073dbc55de = minecart.zombie gettagorigin("J_MainRoot");
    minecart.var_30ff43a982735c76 = spawn("script_model", var_ad0f6b073dbc55de);
    minecart.var_30ff43a982735c76 setModel("sat_spawner_zombie_base_sm_friend_hvk");
    minecart.var_30ff43a982735c76 linktomoveoffset(minecart.zombie, "J_MainRoot", (0, 0, 0), (0, 0, 0));
    minecart.zombie endon(#"hash_f5c5c65525bf3b");
  }

  minecart.var_5da92e829fd7169f.animname = "cart" + id;
  minecart.zombie.animname = "zombie" + id;

  if(shotname == "path_left_idle" || shotname == "path_right_idle") {
    animnode thread scene::play([minecart.zombie, minecart.var_5da92e829fd7169f], shotname);
    return;
  }

  animnode scene::play([minecart.zombie, minecart.var_5da92e829fd7169f], shotname);
  minecart.zombie notify(#"NOTIFY_PRISON_MINECARTS_ANIMATION_COMPLETE");
  minecart.var_5da92e829fd7169f thread function_6609fd9c01c988e7();

  if(!isDefined(minecart.var_12aadf5d8bbfdafd)) {
    minecart.var_12aadf5d8bbfdafd = createnavobstaclebybounds(minecart.var_5da92e829fd7169f.origin, (80, 40, 80), minecart.var_5da92e829fd7169f.angles);
  }

  if(shotname == "path_middle") {
    utility::flag_set("flag_prison_minecarts_middle_cart_end");
    return;
  }

  utility::flag_set("flag_minecarts_cart_reached_end");
}

function function_b650df9a5320dbd4() {
  while(!isDefined(self.var_5da92e829fd7169f) || !isDefined(self.zombie)) {
    wait 0.5;
  }

  self.zombie endon(#"NOTIFY_PRISON_MINECARTS_ANIMATION_COMPLETE");
  self.zombie endon(#"hash_f5c5c65525bf3b");
  radius = 55;
  distance = radius * radius;
  origin_offset = anglesToForward(self.var_5da92e829fd7169f.angles) * -10 + (0, 0, 25);

  while(true) {
    foreach(player in level.players) {
      if(distancesquared(player.origin, self.var_5da92e829fd7169f.origin + origin_offset) <= distance) {
        player playrumbleonpositionforclient("train_rumble_light_short", self.var_5da92e829fd7169f.origin + origin_offset);
      }
    }

    wait 1.25;
  }
}

function function_9e7aac4c72a58d43(var_b16ce159e77eb540, travel_time) {
  activity_instance = self;
  level endon(#"game_ended", #"hash_1f5983e20fed56ce");
  activity_instance endon(#"flag_prison_minecarts_completed");
  splineid = var_b16ce159e77eb540.splineid;

  if(isDefined(var_b16ce159e77eb540.animnode)) {
    var_5da92e829fd7169f = var_b16ce159e77eb540.animnode;
  } else {
    var_5da92e829fd7169f = var_b16ce159e77eb540.var_5da92e829fd7169f;
  }

  if(!isDefined(splineid)) {
    iprintlnbold("<dev string:x1d5>");

    return 0;
  }

  var_c775aae795524cd6 = function_f98522888759e9fb(splineid);
  splinelength = function_85aab3016ede4b26(splineid);
  angles = vectortoangles(function_60ab44df77792b6e(splineid, 0, 0));
  forward = anglesToForward(angles);
  waittime = 0.05;
  var_b1f2364bc7091d3 = travel_time / waittime;
  tick = (var_c775aae795524cd6 - 1) / var_b1f2364bc7091d3;
  var_5da92e829fd7169f.angles = angles;
  var_3c86888976ab6d9d = 0;
  delta = 0;

  if(var_c775aae795524cd6 < 2) {
    iprintlnbold("<dev string:x204>");

    return 0;
  }

  for(i = 0; i < var_c775aae795524cd6 - 1; i++) {
    var_3c86888976ab6d9d = abs(0 + delta);

    while(var_3c86888976ab6d9d >= 0 && var_3c86888976ab6d9d <= 1) {
      forward = function_60ab44df77792b6e(splineid, i, var_3c86888976ab6d9d);
      position = function_73867b4f369b65ee(splineid, i, var_3c86888976ab6d9d);
      assert(isDefined(forward) && isDefined(position));
      var_5da92e829fd7169f.origin = position;
      var_5da92e829fd7169f.angles = vectortoangles(forward);

      if(var_3c86888976ab6d9d < 1) {
        var_3c86888976ab6d9d += tick * 2.5;
      }

      wait waittime;
    }

    delta = var_3c86888976ab6d9d - 1;
  }

  var_b16ce159e77eb540.var_f7303a4df1fa3616 = 1;

  if(var_5da92e829fd7169f.targetname == "gemini_prison_minecart_02_scene" || var_5da92e829fd7169f.targetname == "gemini_prison_minecart_03_scene") {
    utility::flag_set("flag_minecarts_cart_reached_end");
  }
}

function function_ba93403230dcd3f2(minecart, var_779916dc724c1a33 = 0) {
  data = spawnStruct();
  data.minecart = minecart;
  data.activity_instance = self;
  data.var_779916dc724c1a33 = var_779916dc724c1a33;
  groupid = ai_spawn_director::function_e19f6a00c4bb7490(minecart.id + "_zombie", 0, 1, 1, 0, 4);
  ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", groupid, &function_9ee0870fdf53d5e3, data);
  var_ed92d3edd3eded9 = utility::getStruct(minecart.id + "_zombie");

  if(!isDefined(var_ed92d3edd3eded9)) {
    return;
  }

  ai_spawn_director::function_9893a28f1d682a28(groupid, "sat_spawner_zombie_base_sm_friend", var_ed92d3edd3eded9.origin, var_ed92d3edd3eded9.angles, undefined, undefined, undefined, level.players[0].team);
}

function function_9ee0870fdf53d5e3(groupid, userdata, agent, var_6d63bc1fea0a37c2) {
  agent endon(#"death");
  minecart = userdata.minecart;
  minecart.zombie = agent;
  minecart.zombie.var_5e3edb8fcd6fac3 = 1;
  minecart.zombie ai::magic_bullet_shield(1);
  minecart.zombie namespace_3e6626bdf8d0fbba::function_376f4cf6d212ef9b(5);
  msg = utility::waittill_any_ents_return(minecart.zombie, "NOTIFY_PRISON_MINECARTS_ANIMATION_COMPLETE", level, "flag_prison_minecarts_barrier_destroyed");

  if(userdata.var_779916dc724c1a33 || msg == "flag_prison_minecarts_barrier_destroyed") {
    minecart.zombie notify(#"hash_f5c5c65525bf3b");

    if(isDefined(minecart.var_30ff43a982735c76)) {
      minecart.var_30ff43a982735c76 thread function_4d150d21ed267dd0();
    }

    minecart.zombie stopanimScripted();
    utility::flag_set("flag_prison_minecarts_middle_cart_end");

    if(isDefined(minecart.zombie.magic_bullet_shield)) {
      minecart.zombie ai::stop_magic_bullet_shield();
    }

    waitframe();
    minecart.zombie.var_5e3edb8fcd6fac3 = 0;
    minecart.zombie ai::function_38dbe69f03da5207(1);

    if(isDefined(level.var_e0dd2d1dd76b9c3f.ai_array[0])) {
      var_d542438151972d9b = level.var_e0dd2d1dd76b9c3f.ai_array[0];
      var_d542438151972d9b launchgrenade("sat_frag_grenade_mp", minecart.zombie.origin + (0, 0, 10), (0, 0, 0), 0.05);
    } else {
      minecart.zombie namespace_b76ff2659823e89d::function_61b75f09c6601780();
      minecart.zombie kill();
    }

    return;
  }

  if(msg == "NOTIFY_PRISON_MINECARTS_ANIMATION_COMPLETE") {
    utility::flag_set("flag_prison_minecarts_side_cart_end");

    if(isDefined(minecart.var_30ff43a982735c76)) {
      minecart.var_30ff43a982735c76 thread function_4d150d21ed267dd0();
    }

    if(isDefined(minecart.zombie.magic_bullet_shield)) {
      minecart.zombie ai::stop_magic_bullet_shield();
    }

    waitframe();
    minecart.zombie.var_5e3edb8fcd6fac3 = 0;
  }
}

function private function_4d150d21ed267dd0() {
  if(!isDefined(self)) {
    return;
  }

  self endon(#"death");
  self unlink();
  waitframe();
  self delete();
}

function private function_6609fd9c01c988e7() {
  minecart = self;

  foreach(player in level.players) {
    player thread function_e5159405bc687003(minecart);
  }
}

function private function_e5159405bc687003(minecart, var_21cfe31a5e93b9b9) {
  player = self;
  player endon(#"disconnect");
  level endon(#"game_ended", #"flag_prison_armory_complete");

  if(!isDefined(var_21cfe31a5e93b9b9)) {
    var_21cfe31a5e93b9b9 = 10;
  }

  var_a31dd176652af061 = 0;

  while(isDefined(player)) {
    if(var_a31dd176652af061 >= var_21cfe31a5e93b9b9) {
      a_s_start = ob_gametype_story_mission::function_cd6312d47189177e("OB_GEMINI_PRISON_MINECARTS");

      if(isDefined(a_s_start) && isDefined(player)) {
        player freezecontrols(1);
        waitframe();
        player notify(#"player_teleport_start");
        player.var_26bcb229e9c1fb8c = 1;
        player playsoundtoplayer("evt_plr_out_of_bounds_respawn_fall", player);
        player thread ob_story_mission_utils::function_909630e8d19e7cf();
        fade_time = 0.15;
        player hud_util::fade_out(fade_time, "white");
        wait fade_time;
        coop::teleport_players([player], a_s_start);
        player playsoundtoplayer("evt_plr_out_of_bounds_respawn", player);
        wait fade_time;
        player hud_util::fade_in(fade_time, "white");
        player freezecontrols(0);
        player.var_26bcb229e9c1fb8c = 0;
        player notify(#"hash_f748f19c333879e8");
        namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", 1.5, undefined, player);
      }

      break;
    }

    if(!isDefined(minecart)) {
      break;
    }

    dist = distance2dsquared(player.origin, (-48752, 4368, -176));

    if(dist < 1936 && player.origin[2] < -160) {
      var_a31dd176652af061++;
    } else {
      var_a31dd176652af061 = 0;
    }

    wait 1;
  }
}

function function_11e5b798bdc59959() {}

function private function_4f8e20d66a665423() {
  activity_instance = self;
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_PRISON_UNDERGROUND");
  activity_instance.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_prison_underground_02", undefined, undefined, undefined, undefined, "active");
  level utility::flag_wait_all("flag_underground_barrier_01_opened", "flag_trig_prison_minecarts_player_entered");
  ob_story_mission_utils::function_356faab252b1720a(activity_instance.obj_id);
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_PRISON_MINECARTS_PUSH");
  namespace_261e6593c1f614bf::function_759924b87215156b(0, 1, level.players);
  var_f5594f9951890a3d = utility::getStruct("s_obj_prison_minecarts_armory_door", "targetname");

  foreach(player in level.players) {
    activity_instance thread namespace_3e6626bdf8d0fbba::function_8ff6409d7606f259(player, var_f5594f9951890a3d.origin, 128, undefined, level, "flag_prison_minecarts_barrier_destroyed", undefined, 1500);
  }

  var_997a8b92dc9c35ba = level utility::flag_wait_any_return("flag_trig_prison_minecarts_player_reached_end", "flag_prison_minecarts_barrier_destroyed");
  waitframe();

  if(var_997a8b92dc9c35ba != "flag_prison_minecarts_barrier_destroyed") {
    ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_PRISON_MINECARTS_BREACH");
    level utility::flag_wait("flag_prison_minecarts_barrier_destroyed");
    namespace_261e6593c1f614bf::function_759924b87215156b(1, 1, level.players);
  }

  activity_instance.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_prison_minecarts_end", undefined, undefined, undefined, undefined, "active");
  level utility::flag_wait("flag_prison_minecarts_completed");
  ob_story_mission_utils::function_356faab252b1720a(activity_instance.obj_id);
}

function private function_d67d028e3a76d9a() {
  e_underground_cart_door_l = getEnt("e_underground_cart_door_l", #targetname);
  e_underground_cart_door_r = getEnt("e_underground_cart_door_r", #targetname);
  e_underground_cart_door_clip = getEnt("e_underground_cart_door_clip", #targetname);
  var_bfda908ba7f13c6e = getEntArray("e_underground_cart_door_clip_outer", #targetname);

  if(isDefined(e_underground_cart_door_l)) {
    e_underground_cart_door_l delete();
  }

  if(isDefined(e_underground_cart_door_r)) {
    e_underground_cart_door_r delete();
  }

  if(isDefined(e_underground_cart_door_clip)) {
    e_underground_cart_door_clip connectpaths();
    e_underground_cart_door_clip delete();
  }

  if(var_bfda908ba7f13c6e.size > 0) {
    foreach(clip in var_bfda908ba7f13c6e) {
      clip connectpaths();
      clip delete();
    }
  }
}

function function_aea1612bc69ce296() {}

function function_15d28ee2e5fde9c9() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  var_607df37114abdea0 = namespace_3e6626bdf8d0fbba::function_69be0e21eb4a204("flag_prison_minecarts_barrier_destroyed", "gemini_prison_minecart", "murderhole_idle_struct", "trig_prison_minecarts_murderhole_close", "trig_prison_minecarts_murderhole_safe");
  var_607df37114abdea0.activity_instance = activity_instance;
  var_607df37114abdea0.var_563c84cd7c4fb595 = activity_instance namespace_3e6626bdf8d0fbba::function_535532761123a6a9("murderhole_source_struct", var_607df37114abdea0);
  var_607df37114abdea0.var_89471d72b7447daf = activity_instance namespace_3e6626bdf8d0fbba::function_c8fde0e84ad9d3("murderhole_fake_struct", var_607df37114abdea0, "flag_trig_prison_minecarts_player_entered");
}