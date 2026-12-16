/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_76d5a2ef1004624b.gsc
**********************************************/

#using script_17ecb46df92fab1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1d595888aac12e52;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_3ab6e780a7cbd499;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_60cd1c57e94be8d7;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace namespace_616b395bfa02f283;

function private autoexec __init__system__() {
  system::register(#"hash_193e3e57767375f8", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_PRIME_TARGET", &function_8c6735ac47580edd);
}

function function_8c6735ac47580edd() {
  activity_common::function_944074f3079c1d4e("REV_OB_PRIME_TARGET", 0, &function_b56967113a1e30b);
  activity_common::function_944074f3079c1d4e("REV_OB_PRIME_TARGET", 1, &function_b610f19d45c70d53);
  activity_common::function_944074f3079c1d4e("REV_OB_PRIME_TARGET", 2, &function_cd9c720bf0ae35aa);
  activity_common::function_944074f3079c1d4e("REV_OB_PRIME_TARGET", 3, &function_b5dc83d21baf6c50);
  activity_common::function_944074f3079c1d4e("REV_OB_PRIME_TARGET", 5, &function_8062aa7db47639d4);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_a2a8f7585dcd7829, "REV_OB_PRIME_TARGET");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_297a9a4a4c8b609, "REV_OB_PRIME_TARGET");
}

function function_b56967113a1e30b() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_91c91f4a631c481d = activityvariantdefinition;
  self.var_4555610f800bc20b = ["karm", "mars"];
  var_b7db4d1a5bb88655 = utility::getStruct(self.varianttag, "script_noteworthy");

  if(var_b7db4d1a5bb88655) {
    activity_instance.var_5b654e9e48c8ce42 = var_b7db4d1a5bb88655;
    activity_instance.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(var_b7db4d1a5bb88655.origin);
  } else {
    activity_instance.difficulty_region = "difficulty_easy";
  }

  thread function_755770adf0741b2f();
  activity_participation::function_a45fd1c5cc774007(self);
  activity_instance.var_671b55344bb0546d = function_1521d30229f250f9();
  activity_instance_common::function_46135a69bddfec2c(self);

  if(!isDefined(activity_instance.objidnum)) {
    activity_instance.objidnum = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_primetarget", 0, 1);
  }
}

function function_b610f19d45c70d53() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
}

function function_1521d30229f250f9() {
  self endon(#"activity_ended");

  if(!isDefined(self.var_91c91f4a631c481d)) {
    self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  }

  var_cbf6b7925ea9bb8c = "PRIME_TARGET_WHITEBOX_enc_vol";

  if(self.var_91c91f4a631c481d) {
    var_8570213e503964fc = utility::array_random(self.var_91c91f4a631c481d.minionencounters);
    self.var_818d151ccf98a78a = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.varianttag + "_enc_vol", 1, 1, 1, 2);
    namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(self.var_818d151ccf98a78a, &function_ded9ce81ba97ddd3, self);
    var_d7d1d36dc878ea81 = utility::array_random(self.var_91c91f4a631c481d.bossencounters);
    self.var_774e000f50834e2b = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.varianttag + "_boss_enc_vol", 1, 1, 1, 2);
    namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(self.var_774e000f50834e2b, &function_d274d8076fcb4528, self);
    return self.var_774e000f50834e2b;
  }
}

function function_cd9c720bf0ae35aa(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.var_55862c5396c595a0.var_274d0f68b3011e4c) {
    activity_instance.var_55862c5396c595a0.var_274d0f68b3011e4c delete();
  }
}

function function_b5dc83d21baf6c50() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(activity_instance.objidnum);
}

function function_8062aa7db47639d4(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function function_a2a8f7585dcd7829(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, 1);

  if(!isDefined(self.objidnum)) {
    self.objidnum = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_primetarget", 0, 1);
  }

  if(self.var_da6c72c58616f244) {
    function_702722e54a73d745(self);

    foreach(player in player_list) {
      objective_addclienttomask(self.objidnum, player);
    }

    objective_showtoplayersinmask(self.objidnum);
  }

  if(!isDefined(self.var_7ed173ac8d70d380)) {
    self.var_7ed173ac8d70d380 = [];
  }

  foreach(player in player_list) {
    function_7ca11c236dfce30e(player);

    if(!arraycontains(self.var_7ed173ac8d70d380, player)) {
      thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "prime_target_brief");
      self.var_7ed173ac8d70d380[self.var_7ed173ac8d70d380.size] = player;
    }
  }
}

function function_297a9a4a4c8b609(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(self.objidnum) {
    foreach(player in player_list) {
      objective_removeclientfrommask(self.objidnum, player);
    }
  }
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
    case #"hash_c0250ffc2e87f2ff":
      return 3;
    default:
      return 0;
  }
}

function private function_755770adf0741b2f() {
  var_bff91b98b460eea9 = utility::getStructArray(self.varianttag + "_drone_spawnpoint", "targetname");
  self.var_8bb46631748ec7e7 = [];
  activity_instance = self;

  if(var_bff91b98b460eea9.size) {
    self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(var_bff91b98b460eea9[0].origin);
  }

  namespace_afd630c962d60666::function_a04a87ce2edcdd82();
  var_6a8d4a050bec2b5a = ["shock", "turret", "explosive"];
  var_cdffe119ed60d14d = utility::array_random(var_6a8d4a050bec2b5a);

  foreach(var_d9f255374a7007c0 in var_bff91b98b460eea9) {
    var_7f0f284a1230caaf = [var_d9f255374a7007c0.origin];
    thread namespace_afd630c962d60666::function_b6314e90da277a0b(var_cdffe119ed60d14d, var_d9f255374a7007c0, var_7f0f284a1230caaf);
  }
}

function function_ded9ce81ba97ddd3(requestid, activity_instance) {
  var_41f9287c4987add7 = function_9b649316adcccbaa(requestid);
  thread function_9e2145490f677c56(var_41f9287c4987add7.ai, activity_instance);
  thread function_1d3ef156f9c6be50(var_41f9287c4987add7.ai, activity_instance);
}

function function_d274d8076fcb4528(requestid, activity_instance) {
  activity_instance endon(#"instance_destroyed");
  self endon(#"activity_ended");
  level endon(#"game_ended");
  var_41f9287c4987add7 = function_9b649316adcccbaa(requestid);
  activity_instance.boss = var_41f9287c4987add7.ai;

  if(var_41f9287c4987add7 && var_41f9287c4987add7.ai.size > 0) {
    var_55862c5396c595a0 = utility::array_random(activity_instance.boss);
    activity_instance.var_55862c5396c595a0 = var_55862c5396c595a0;
    var_55862c5396c595a0.activity_instance = activity_instance;
    var_55862c5396c595a0.var_a0925a855e8fa2de = 1;
    var_55862c5396c595a0 thread function_95cc7a3181b74225(requestid);
    var_55862c5396c595a0 callback::add(#"on_ai_killed", &function_13263ee1611d9147);
    activity_instance thread function_75ac49c1ad97db29();
    function_9e2145490f677c56(var_41f9287c4987add7.ai, activity_instance);
    thread function_1d3ef156f9c6be50(var_41f9287c4987add7.ai, activity_instance);
    function_702722e54a73d745(activity_instance);
    return;
  }

  activity_instance_common::endactivity(activity_instance, 0);
}

function function_9e2145490f677c56(agents, activity_instance) {
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  level endon(#"game_ended");

  foreach(agent in agents) {
    if(!agent.patroldata) {
      thread ai_spawn_director::_wander(agent, agent.goalradius, 0, agent.goalpos);
    }
  }
}

function function_1d3ef156f9c6be50(agents, activity_instance) {
  foreach(agent in agents) {
    thread function_51ca075513bba7(agent, activity_instance);
    thread function_78c6c237cca7847c(agent, activity_instance);
  }
}

function function_51ca075513bba7(agent, activity_instance) {
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  agent waittill(#"death", attacker);

  if(arraycontains(activity_instance.playerparticipants, attacker)) {
    activity_instance function_7ca11c236dfce30e(attacker);
  }
}

function function_78c6c237cca7847c(agent, activity_instance) {
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  self endon(#"death");

  while(isalive(agent)) {
    agent waittill(#"damage", amount, attacker);

    if(arraycontains(activity_instance.playerparticipants, attacker)) {
      activity_instance function_7ca11c236dfce30e(attacker);
    }
  }
}

function function_7ca11c236dfce30e(player) {
  if(!isDefined(self.var_fe1f3bc99d60c415)) {
    self.var_fe1f3bc99d60c415 = [];
  }

  self.var_fe1f3bc99d60c415[player.guid] = gettime();
}

function function_702722e54a73d745(activity_instance) {
  if(activity_instance.var_55862c5396c595a0 && isalive(activity_instance.var_55862c5396c595a0)) {
    objidpoolmanager::update_objective_onentity(activity_instance.objidnum, activity_instance.var_55862c5396c595a0);
    objidpoolmanager::objective_set_play_intro(activity_instance.objidnum, 0);
    objidpoolmanager::update_objective_setzoffset(activity_instance.objidnum, 100);
    return;
  }

  if(activity_instance.playerparticipants.size == 0) {
    activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(activity_instance.objidnum);
  }
}

function function_75ac49c1ad97db29() {
  level endon(#"game_ended");
  self endon(#"death");
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(true) {
    if(isalive(activity_instance.var_55862c5396c595a0)) {
      for(remainingplayers = activity_instance.playerparticipants; remainingplayers.size > 0; remainingplayers = arrayremove(remainingplayers, playersquad)) {
        var_9d47517118841a4c = 1;
        player = utility::array_get_first_item(remainingplayers);
        playersquad = namespace_e55955ff7520be97::function_44ef43ff1f6d21d4(player);

        foreach(squadmember in playersquad) {
          if(distance2dsquared(squadmember.origin, activity_instance.var_5b654e9e48c8ce42.origin) < 36000000 || activity_instance.var_fe1f3bc99d60c415[squadmember.guid] && gettime() - activity_instance.var_fe1f3bc99d60c415[squadmember.guid] < 20000) {
            var_9d47517118841a4c = 0;
            break;
          }
        }

        if(var_9d47517118841a4c) {
          activity_participation::function_1b2fcd30f5842df5(activity_instance, player, 2);
          activity_instance.var_fe1f3bc99d60c415[player.guid] = undefined;
        }
      }

      playersnearby = getplayersinradius(activity_instance.var_5b654e9e48c8ce42.origin, 3000);
      var_5025545ee3b09b34 = arrayremove(playersnearby, activity_instance.playerparticipants);

      if(level.var_fc42d3458476acb.var_29efdb6c1417ca1 && level.var_fc42d3458476acb.var_29efdb6c1417ca1.size > 0) {
        var_5025545ee3b09b34 = arrayremove(var_5025545ee3b09b34, level.var_fc42d3458476acb.var_29efdb6c1417ca1);
      }

      activity_participation::function_fb0ec90aaf6d4c61(activity_instance, var_5025545ee3b09b34, "PlayerJoinedProximity");

      if(!activity_instance.var_da6c72c58616f244) {
        foreach(player in playersnearby) {
          if(player hastacvis(activity_instance.var_55862c5396c595a0)) {
            activity_instance.var_da6c72c58616f244 = 1;
            activity_instance thread function_f8a7c8fb84532b9();
          }

          break;
        }
      }
    }

    wait 1;
  }
}

function private function_f8a7c8fb84532b9() {
  self notify(#"hash_f4da96ea3d4a30a0");
  self endon(#"hash_f4da96ea3d4a30a0");
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  wait 1;
  namespace_3192fb6d0258167::function_cb4750c84882dd07("prime_target_located", self.playerparticipants);
}

function private function_95cc7a3181b74225(requestid) {
  self notify(#"hash_d65d845655bf96d0");
  self endon(#"hash_d65d845655bf96d0");
  self.activity_instance endon(#"instance_destroyed");
  self.activity_instance endon(#"activity_ended");
  activity_instance = self.activity_instance;
  level endon(#"game_ended");
  self endon(#"hash_74394e618f4c95a0");
  self waittill(#"death");
  activity_instance thread function_a042d1f16aac996e(self.lastattacker);
}

function private function_13263ee1611d9147(params) {
  if(self.var_b6fba264632f0984 == "despawn") {
    self notify(#"hash_74394e618f4c95a0");
  }
}

function private function_a042d1f16aac996e(attacker) {
  self notify(#"hash_b57f90d1099d3d8b");
  self endon(#"hash_b57f90d1099d3d8b");
  self endon(#"instance_destroyed");
  level endon(#"game_ended");

  if(attacker && (isPlayer(attacker) || attacker.owner && isPlayer(attacker.owner))) {
    lastplayerattacker = attacker;

    if(attacker.owner) {
      lastplayerattacker = attacker.owner;
    }

    if(!arraycontains(self.playerparticipants, lastplayerattacker)) {
      playersquad = namespace_e55955ff7520be97::function_44ef43ff1f6d21d4(attacker);

      foreach(player in playersquad) {
        activity_participation::function_bc67362dace4370c(self, player, "PlayerJoinedInteract");
      }

      var_5dea8c6374f5a67c = 1;
    }

    if(var_5dea8c6374f5a67c) {
      waitframe();
    }
  }

  if(self.playerparticipants.size > 0) {
    thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "prime_target_success");
    activity_instance_common::endactivity(self, 1);
    return;
  }

  activity_instance_common::function_9aeeabe50fc9cc3e(self);
}