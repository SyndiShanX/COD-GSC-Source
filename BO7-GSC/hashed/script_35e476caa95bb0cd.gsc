/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_35e476caa95bb0cd.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_3ab6e780a7cbd499;
#using script_49e4a4c208f44b76;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_a9c0b8a83dddbff;

function private autoexec __init__system__() {
  system::register(#"hash_c7f2a0a4480b1276", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_ABOM_HUNT", &activity_type_init);
}

function private activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_ABOM_HUNT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_ABOM_HUNT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_ABOM_HUNT", 2, &activity_end);
  activity_common::function_944074f3079c1d4e("REV_OB_ABOM_HUNT", 3, &function_d4acef179eb9f9b2);
  activity_common::function_944074f3079c1d4e("REV_OB_ABOM_HUNT", 4, &function_5073eefc1d4b4099);
  activity_common::function_2dd4f07fa5c3e911("PlayerFocusedOnActivity", &function_feaae5fe969b09ca, "REV_OB_ABOM_HUNT");
  activity_common::function_2dd4f07fa5c3e911("PlayerLoseFocusedOnActivity", &function_729b53f772f3cd08, "REV_OB_ABOM_HUNT");
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_16b61f2e2dee08e9, "REV_OB_ABOM_HUNT");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_11520660dfd8f169, "REV_OB_ABOM_HUNT");
  scriptable::scriptable_addusedcallbackbypart("ob_abom_hunt_dead_body", &function_bee0cea5faea9a17);
  level callback::add("activity_nightmare_zone_finish", &function_cc47db24fe493401);
}

function private activity_setup() {
  var_380798684b2af534 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[self.varianttag];
  cooldown = var_380798684b2af534.var_622af9ed9146813f.instancecooldown ?? -1;
  var_380798684b2af534.var_622af9ed9146813f.instancecooldown = function_b1d0019c5f98840c("respawn_cooldown", cooldown);
  var_380798684b2af534.var_7045a7bcdef0ce48 = function_b1d0019c5f98840c("max_repeat", 5);
  self.var_124d37318b71248a = function_b1d0019c5f98840c("min_boss_damage_ratio", 1);
  self.master = utility::getStruct(self.varianttag, "targetname");
  self.var_b2c93b93da6e7453 = self.master utility::get_linked_structs();
  self.difficulty_region = "difficulty5";
  activity_participation::function_5e5913e13bf9cb28(self);

  if(function_a5cd5a36ccebe58("<dev string:x24>", 0)) {
    thread function_ed031e82ce4e13b3();
  }

  if(!level.var_7b0986b5a92cccd8 && function_a5cd5a36ccebe58("<dev string:x34>", 0)) {
    function_b617faa19472c428();
    activity_instance_common::function_46135a69bddfec2c(self);
    return;
  }

  if(level.var_7b0986b5a92cccd8) {
    foreach(zone in level.var_7b0986b5a92cccd8) {
      if(function_b617faa19472c428(zone.origin, zone.radius, 0)) {
        activity_instance_common::function_46135a69bddfec2c(self);
        return;
      }
    }
  }

  function_e67b44ff78329fbf();
}

function private activity_begin() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, 1);
  function_ab300cccf81b3c3e();
  function_86480c6e88f59dbc();
  function_5df497d5a8193f09();
  spawn_point = self.var_541edebd6bb2e512;
  spatial_zone_container::function_5252f95edcf9e32c(self, "Awareness_Zone", &function_6477207e06825e6b, [self]);
  self.var_3489737e43ed9b97 = spatial_zone_container::function_847140d2863dfbf8(self, "Awareness_Zone", undefined, 1000, 1);
  activity_participation::function_a45fd1c5cc774007(self);
  function_4ec9b2088ac73d69(spawn_point.origin, 1000);
  function_4048a7b3f9bd8a10();
  function_fac2a3bb6172c1ee();

  if(self.var_124d37318b71248a > 0) {
    var_77013cab2cfe49a5 = [];
    var_ce8e547981b990fb = [];
    var_bfd2870910858fe = self.var_124d37318b71248a * self.var_2c7df72824504573 / 100;

    foreach(player in self.playerparticipants) {
      var_3f000c9156465fcf = self.var_d37b5fa0bcc48a74[player getxuid()];

      if(!var_3f000c9156465fcf || var_3f000c9156465fcf < var_bfd2870910858fe) {
        var_77013cab2cfe49a5[player getxuid()] = player;
        continue;
      }

      var_ce8e547981b990fb[player getxuid()] = player;
    }

    foreach(player in var_77013cab2cfe49a5) {
      var_b0427e6db659a73d = 0;
      squad = teams::function_72b89edf6b47c40a(player);

      foreach(squadmate in squad.players) {
        if(squadmate == player) {
          continue;
        }

        if(isPlayer(var_ce8e547981b990fb[squadmate getxuid()])) {
          var_b0427e6db659a73d = 1;
          break;
        }
      }

      if(!var_b0427e6db659a73d) {
        var_3f000c9156465fcf = self.var_d37b5fa0bcc48a74[player getxuid()];
        logstring("[ABOM HUNT] player " + player.name + " removed from activity rewards due to insufficient boss damage: " + (var_3f000c9156465fcf ?? 0) + " / " + self.var_2c7df72824504573);
        activity_participation::function_61aa2b2879f2c0a2(self, player);
      }
    }
  }

  function_f6eea0934e038d5c();
  activity_instance_common::endactivity(self, 1);
}

function private activity_end() {
  self endon(#"instance_destroyed");
  function_331069d6186bf9a0();
}

function private function_d4acef179eb9f9b2() {
  function_331069d6186bf9a0();
}

function private function_5073eefc1d4b4099() {
  return self.var_ea168c54f4f670b9.origin;
}

function private function_feaae5fe969b09ca(relevantinfostruct) {
  if(game_utility::function_985c90b550503e0d()) {
    foreach(player in relevantinfostruct.playerlist) {
      game_utility::questcircle_showtoplayer(player);
    }
  }
}

function private function_729b53f772f3cd08(relevantinfostruct) {
  if(game_utility::function_985c90b550503e0d()) {
    foreach(player in relevantinfostruct.playerlist) {
      game_utility::questcircle_hidefromplayer(player);
    }
  }
}

function private function_16b61f2e2dee08e9(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  function_57ef2f4341a81279(player_list);
}

function private function_11520660dfd8f169(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(game_utility::function_985c90b550503e0d()) {
    foreach(player in player_list) {
      game_utility::questcircle_hidefromplayer(player);
    }
  }

  function_8e302dfe57cb4d2e(player_list);
}

function private function_331069d6186bf9a0() {
  function_ab300cccf81b3c3e();
  function_2e2dc4861bc5d3aa();

  if(self.var_ea168c54f4f670b9) {
    self.var_ea168c54f4f670b9.activity_instance = undefined;
    self.var_ea168c54f4f670b9 utility::function_32b24db3127bff40("ob_abom_hunt_dead_body", #"unusable");
  }

  function_8e302dfe57cb4d2e(self.playerparticipants);
}

function private function_6477207e06825e6b(activityinstance) {
  if(activityinstance.boss) {
    activityinstance.var_38c8b46ed2c3cd67 = activityinstance.boss.origin;
  }

  if(activityinstance.var_38c8b46ed2c3cd67) {
    return activityinstance.var_38c8b46ed2c3cd67;
  }

  return activityinstance.var_541edebd6bb2e512.origin;
}

function private function_cc47db24fe493401(params) {
  if(!isDefined(level.var_7b0986b5a92cccd8)) {
    level.var_7b0986b5a92cccd8 = [];
  }

  origin = params.origin;
  radius = params.radius;
  zone = {
    #radius: radius, #origin: origin
  };
  level.var_7b0986b5a92cccd8[level.var_7b0986b5a92cccd8.size] = zone;
}

function private function_4ec9b2088ac73d69(origin, radius) {
  game_utility::questcircle_create("Toxin_Bomb_Warn_Ob", origin, radius);
  game_utility::questcircle_hidefromall();
  var_d4cda8b8daf85cba = namespace_9085ae059032a84f::function_9a67de09579cf0a2();

  foreach(player in var_d4cda8b8daf85cba) {
    game_utility::questcircle_showtoplayer(player);
  }
}

function private function_2e2dc4861bc5d3aa() {
  if(game_utility::function_985c90b550503e0d()) {
    game_utility::questcircle_delete();
  }
}

function private function_f6eea0934e038d5c() {
  spawn_pos = self.var_fa2e5a0ae52718f4;
  spawn_options = common_item::function_65c7b093a7001815(spawn_pos);
  var_33eb9653c605b125 = common_item::function_61c2c0251e742ffd(%"hash_6746660b468e32bb", undefined, spawn_options);
  var_33eb9653c605b125.var_a9f68714997a078a = var_33eb9653c605b125 getscriptableindex();
  namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(var_33eb9653c605b125);
  namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_33eb9653c605b125, self.playerparticipants);

  foreach(player in self.playerparticipants) {
    var_4ad71f4b8d1454b6 = player calloutmarkerping::function_920a63c06abdefe8(var_33eb9653c605b125.var_a9f68714997a078a);
    player calloutmarkerping_hide(var_4ad71f4b8d1454b6);
    player calloutmarkerping_show(var_4ad71f4b8d1454b6, player);
  }
}

function private function_e4a11037166b0e4c(player) {
  if(function_a5cd5a36ccebe58("<dev string:x3e>", 0)) {
    return 1;
  }

  return player function_67447652d443d53d();
}

function private function_18f75aa896ef56f8(usable, player) {
  activity_instance = usable.activity_instance;

  if(!activity_instance function_e4a11037166b0e4c(player)) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(usable.var_1674515c4a4c0655.size) {
    if(arraycontains(usable.var_1674515c4a4c0655, player)) {
      return {
        #string: &"", #type: "HINT_NOICON"};
    } else {
      return {
        #string: &"sat_ob_activities/activity_abom_hunt_analyze_in_progress", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  return {
    #string: &"sat_ob_activities/activity_abom_hunt_analyze", #type: "HINT_NOICON"};
}

function private function_9004deb37dd31bf1(player) {
  if(self.activity_instance.type != "REV_OB_ABOM_HUNT") {
    return;
  }

  if(!self.activity_instance function_e4a11037166b0e4c(player)) {
    return;
  }

  if(self.var_1674515c4a4c0655.size) {
    return;
  }

  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, self, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    self.activity_instance notify(#"hash_13c00eea1bdcbf14");
  }
}

function private function_bee0cea5faea9a17(instance, part, state, player, bautouse, usestring) {
  instance thread function_9004deb37dd31bf1(player);
}

function private function_317d719db43bf226() {
  self notify(#"hash_6dc44eed775e7c02");
  self endon(#"hash_6dc44eed775e7c02");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_38b84cb3d4357dd7(self.objidnum);
  visible_players = [];

  while(true) {
    var_633ba141d9ead065 = function_435771c0b52e36aa();

    if(self.var_7d304847f0e46705) {
      var_633ba141d9ead065 = arrayremove(var_633ba141d9ead065, self.playerparticipants);
    } else {
      var_633ba141d9ead065 = arraycombineunique(var_633ba141d9ead065, self.playerparticipants);
    }

    var_df8fb06007ee245c = arrayremove(var_633ba141d9ead065, visible_players);
    var_19f24f6baa654a85 = arrayremove(visible_players, var_633ba141d9ead065);

    if(var_df8fb06007ee245c.size) {
      namespace_d7fa4530141146a5::function_7c5730b9151d91(var_df8fb06007ee245c, self.objidnum);
    }

    if(var_19f24f6baa654a85.size) {
      namespace_d7fa4530141146a5::function_831cf83f2b250537(var_19f24f6baa654a85, self.objidnum);
    }

    if(var_df8fb06007ee245c.size || var_19f24f6baa654a85.size) {
      visible_players = var_633ba141d9ead065;
    }

    wait 0.1;
  }
}

function private function_86480c6e88f59dbc() {
  self.objidnum = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_abom_hunt", 0, 0);
  objidpoolmanager::update_objective_position(self.objidnum, self.var_ea168c54f4f670b9.origin + (0, 0, 30));
  function_34727259ee427d0c(self.objidnum);
  objective_showtoplayersinmask(self.objidnum);
  thread function_317d719db43bf226();
  function_77d146ee727a2b5c(self.objidnum);
}

function private function_5df497d5a8193f09() {
  self.var_ea168c54f4f670b9 setscriptablepartstate("ob_abom_hunt_dead_body", #"usable");
  self.var_ea168c54f4f670b9 interaction::function_316e9b54139e4683(&function_18f75aa896ef56f8);
  self waittill(#"hash_13c00eea1bdcbf14");
  self.var_ea168c54f4f670b9 setscriptablepartstate("ob_abom_hunt_dead_body", #"unusable");
}

function private function_402009bcdf3c11de(startpos, endpos) {
  var_dfe4d93886d943ee = function_fdee9f19da89757d(startpos, endpos);
  function_2bcff8b80bc30d8(startpos, endpos, var_dfe4d93886d943ee.var_fa89de9e91018c8e, var_dfe4d93886d943ee.var_76159ce1b836c436, var_dfe4d93886d943ee.var_a7ad03a41b5c6eec, var_dfe4d93886d943ee.var_f93a6e65a08021db);
}

function private function_fdee9f19da89757d(startpos, endpos) {
  var_a7ad03a41b5c6eec = randomintrange(50, 151);
  var_be45aa444243dd60 = randomintrange(-50, 51);
  var_724163bd4b3d2439 = randomintrange(30, 91);
  var_473a4a2e7060cbdd = vectortoangles(endpos - startpos);
  var_c7f1904230e9da61 = int(var_473a4a2e7060cbdd[1] - var_724163bd4b3d2439);
  var_fa89de9e91018c8e = endpos + (var_a7ad03a41b5c6eec * cos(var_c7f1904230e9da61), var_a7ad03a41b5c6eec * sin(var_c7f1904230e9da61), 0) + (0, 0, var_be45aa444243dd60);
  var_16b36c997f81e1e = var_c7f1904230e9da61 + 90;
  var_76159ce1b836c436 = var_fa89de9e91018c8e + anglesToForward((0, var_16b36c997f81e1e, 0)) * -0.5 * distance(startpos, endpos) + (0, 0, var_be45aa444243dd60);
  var_f93a6e65a08021db = var_fa89de9e91018c8e[2] - endpos[2];
  return {
    #var_f93a6e65a08021db: var_f93a6e65a08021db, #var_a7ad03a41b5c6eec: var_a7ad03a41b5c6eec, #var_76159ce1b836c436: var_76159ce1b836c436, #var_fa89de9e91018c8e: var_fa89de9e91018c8e
  };
}

function private function_2bcff8b80bc30d8(startpos, endpos, var_afe5725c4f71c353, var_c0928efeefd64222, radius, var_f93a6e65a08021db) {
  var_b304159877816eb9 = distancesquared(startpos, var_afe5725c4f71c353);
  var_58c89811f3b06a50 = mapfloat(0, 360000, 0.35, 0.65, var_b304159877816eb9);
  var_324fd5ce37eb5bfa = max(1, 3.14159 * radius / 500);

  if(!isDefined(self.var_8b45b0401d2cc8a3)) {
    self.var_8b45b0401d2cc8a3 = 0;
  }

  if(self.var_8b45b0401d2cc8a3 >= 15 || distance2d(startpos, endpos) >= 2000) {
    wait var_58c89811f3b06a50 + 2 + 0.2;
    return;
  }

  self.var_8b45b0401d2cc8a3++;
  mover = utility::spawn_model("tag_origin", startpos, (0, 0, 0));
  scriptable = spawnscriptable(%"sat_ob_red_flood_cradle_collect_fx", startpos);
  scriptable utility::scriptable_setparententity(mover);
  mover utility::function_8001268940441423(startpos, var_afe5725c4f71c353, var_c0928efeefd64222, var_58c89811f3b06a50, 0, 1);
  mover utility::follow_spiral(radius, 0, (0, 0, 1), var_f93a6e65a08021db * -1, var_324fd5ce37eb5bfa, endpos, 1, 0);
  scriptable setscriptablepartstate(#"body", #"impact");
  wait 0.2;
  scriptable freescriptable();
  mover delete();
  self.var_8b45b0401d2cc8a3--;
}

function private function_eb72b9ebf4b92bf2(pos, progress) {
  if(self.var_ac3f65cae6d3b9fe >= 100) {
    return;
  }

  var_dc02c8db65dce85 = self.var_ea168c54f4f670b9.origin + (0, 0, 60);
  function_402009bcdf3c11de(pos, var_dc02c8db65dce85);

  if(self.var_ac3f65cae6d3b9fe < 100) {
    self.var_ac3f65cae6d3b9fe = clamp(self.var_ac3f65cae6d3b9fe + progress, 0, 100);
    namespace_9085ae059032a84f::updateprogress(self.var_ac3f65cae6d3b9fe, self);

    if(self.var_ac3f65cae6d3b9fe >= 100) {
      self.var_c63209be75d96ba = 1;
      self notify(#"hash_745f9dfb87f9cbea");
    }
  }
}

function private function_3f996c8bc9980cf8(requestid, activityinstance) {
  return activityinstance.var_ac3f65cae6d3b9fe >= 100;
}

function private function_f739bad011c913bd(params, activityinstance) {
  if(self.var_b6fba264632f0984 != "despawn") {
    pos = self gettagorigin("j_head");
    progress = function_b1d0019c5f98840c("cradle_per_kill", 2);
    activityinstance thread function_eb72b9ebf4b92bf2(pos, progress);
  }
}

function private function_2d319a1918e6fe32(requestid, activityinstance, agent, data) {
  var_4ad4cb6bcd99d6dc = activityinstance.var_ea168c54f4f670b9;
  agent setgoalpos(var_4ad4cb6bcd99d6dc.origin, 1000);
  agent function_fa32376aaa88a7a2(var_4ad4cb6bcd99d6dc.origin, activityinstance.var_541edebd6bb2e512.radius);
  agent._blackboard.var_b213ded5043dfa2b = agent.origin;
  agent._blackboard.var_8d11b98561e1eb81 = 100;
  agent._blackboard.var_8d34ab856208146f = 400;
  agent setscriptablepartstate(#"burned_cradle", #"burned_on", 0);
  agent callback::add(#"on_ai_killed", &function_f739bad011c913bd, activityinstance);
}

function private function_3477e318746ff86() {
  self.var_ac3f65cae6d3b9fe = 0;
  var_e7c153bb29bb6444 = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_enc_abom_hunt_cradle_flood_fill", self.var_ea168c54f4f670b9.origin, 1000, 1, 0, 1, 2);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_e7c153bb29bb6444, &function_3f996c8bc9980cf8, self);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_e7c153bb29bb6444, &function_2d319a1918e6fe32, self);
}

function private function_4048a7b3f9bd8a10() {
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self);
  namespace_9085ae059032a84f::updateprogress(0, self, 100);
  function_3477e318746ff86();
  self waittill(#"hash_745f9dfb87f9cbea");
  waitframe();
}

function private function_b617faa19472c428(origin, radius, var_3450fea5b90b2ca8) {
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");
  var_8c9f3a4cdde23952 = [];

  if(origin) {
    foreach(spawn_point in self.var_b2c93b93da6e7453) {
      if(distance2d(spawn_point.origin, origin) <= radius) {
        var_8c9f3a4cdde23952[var_8c9f3a4cdde23952.size] = spawn_point;
      }
    }
  } else {
    var_8c9f3a4cdde23952 = self.var_b2c93b93da6e7453;
  }

  self.var_541edebd6bb2e512 = utility::array_random(var_8c9f3a4cdde23952);

  if(!origin) {
    origin = self.var_541edebd6bb2e512.origin;
    radius = self.var_541edebd6bb2e512.radius;
  }

  if(!self.var_541edebd6bb2e512) {
    logstring("[ABOM HUNT] " + self.varianttag + " No valid spawn points found for Abomination Boss origin: " + origin + " radius: " + radius);
    return false;
  }

  logstring("[ABOM HUNT] " + self.varianttag + " spawn at " + self.var_541edebd6bb2e512.origin);
  self.var_e45112c70c3b2a70 = {
    #radius: radius, #origin: origin
  };
  var_3db09f3bfb312c30 = self.var_541edebd6bb2e512 utility::get_linked_structs();
  self.var_2e18d2ace34ed3c = [];

  foreach(struct in var_3db09f3bfb312c30) {
    self.var_2e18d2ace34ed3c[self.var_2e18d2ace34ed3c.size] = struct.origin;
  }

  var_6099330e7a45e4b5 = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(self.var_541edebd6bb2e512.origin);
  var_dadeaa43edcf908b = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(self.var_541edebd6bb2e512.angles);
  self.var_ea168c54f4f670b9 = getentitylessscriptablearray(undefined, undefined, var_6099330e7a45e4b5, 100, "ob_abom_hunt_dead_body")[0];

  if(!self.var_ea168c54f4f670b9) {
    if(var_3450fea5b90b2ca8) {
      while(true) {
        nearby_players = getplayersinradius(var_6099330e7a45e4b5, 1000);

        if(!nearby_players.size) {
          break;
        }
      }
    }

    self.var_ea168c54f4f670b9 = spawnscriptable(%"ob_abom_hunt_dead_body", var_6099330e7a45e4b5, var_dadeaa43edcf908b);
  }

  self.var_ea168c54f4f670b9.activity_instance = self;
  return true;
}

function private function_137ecc3aa80a8dc7(player, damage) {
  if(!isPlayer(player)) {
    return;
  }

  if(!isDefined(self.var_d37b5fa0bcc48a74)) {
    self.var_d37b5fa0bcc48a74 = [];
  }

  var_d37b5fa0bcc48a74 = self.var_d37b5fa0bcc48a74;

  if(!isDefined(var_d37b5fa0bcc48a74[player getxuid()])) {
    var_d37b5fa0bcc48a74[player getxuid()] = 0;
  }

  var_d37b5fa0bcc48a74[player getxuid()] += damage;
}

function private function_12661dcd9f79d33e(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", damage, attacker);
    attackerplayer = isPlayer(attacker) ? attacker : attacker.owner;
    activityinstance function_137ecc3aa80a8dc7(attackerplayer, damage);
  }
}

function private function_13263ee1611d9147(params, activityinstance) {
  eattacker = params.eattacker;
  attackerplayer = isPlayer(eattacker) ? eattacker : eattacker.owner;
  activityinstance function_137ecc3aa80a8dc7(attackerplayer, params.idamage);
  activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(activityinstance.var_f5c7f59b645e1f2c);
  activityinstance.var_fa2e5a0ae52718f4 = activityinstance.boss.origin;
  activityinstance.var_f5c7f59b645e1f2c = undefined;
  activityinstance.boss = undefined;
  activityinstance notify(#"boss_killed");
}

function private function_2fbb33a91d0e7760(agent) {
  self.var_f5c7f59b645e1f2c = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_abom_hunt_boss", 0, 1);
  function_34727259ee427d0c(self.var_f5c7f59b645e1f2c);
  objidpoolmanager::update_objective_onentity(self.var_f5c7f59b645e1f2c, agent);
}

function private function_60f1bf665f6d65ed() {
  boss = self.boss;
  var_8ebe2309324d74d = boss.spawn_point;

  if(self.var_2e18d2ace34ed3c.size && distance2d(boss.origin, boss.spawn_point) > 7000) {
    var_8ebe2309324d74d = utility::function_4325398d215ecda5(boss.origin, self.var_2e18d2ace34ed3c, 7000);
  }

  return var_8ebe2309324d74d;
}

function private function_86e8446c583cf643(position) {
  agent = self;
  agent endon(#"death");
  agent clearbtgoal(0);
  agent clearbtgoal(1);
  agent clearbtgoal(3);
  wait randomfloatrange(1, 2);
  agent setbtgoalpos(0, position);
  agent setbtgoalpos(1, position);
  agent setbtgoalRadius(0, 256);
  agent setbtgoalRadius(1, 256);
  agent zombie_utils::function_a8ce00e0448cb6f0("sprint", "oob", 1000);

  while(true) {
    msg = agent utility::waittill_any_timeout(1, "goal", "bad_path", "goal_reached", "bt_goal");

    if(msg != "timeout") {
      if(msg == "bad_path") {
        debugstar(agent.origin, (1, 0, 0), 10000, "<dev string:x4d>", 1);
        debugstar(position, (1, 0, 0), 10000, "<dev string:x5b>", 1);

        bad_path = 1;
      } else {
        goalreached = 1;
      }
    }

    if(bad_path || goalreached || distance(agent.origin, position) <= 256) {
      break;
    }
  }

  agent clearbtgoal(0);
  agent clearbtgoal(1);
  agent clearbtgoal(3);
  agent clearenemy();
  agent zombie_utils::function_a8ce00e0448cb6f0(undefined, "oob", 1000);
  return goalreached;
}

function private function_12fa995bfbb5301f() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.boss endon(#"death");
  boss = self.boss;
  var_661a20e7b7caad8a = self.var_e45112c70c3b2a70;

  while(true) {
    var_7aee24f83316d659 = distance2d(boss.origin, var_661a20e7b7caad8a.origin) > var_661a20e7b7caad8a.radius;

    if(function_a5cd5a36ccebe58("<dev string:x6e>", 0)) {
      var_956b18bbcf4fdd86 = level.players[0].origin;

      foreach(var_c8707f312f3379a7 in self.var_2e18d2ace34ed3c) {
        color = (1, 0, 0);
        var_f1f184a578eeda8a = "<dev string:x77>";

        if(var_956b18bbcf4fdd86) {
          var_f1f184a578eeda8a = distance2d(var_956b18bbcf4fdd86, var_c8707f312f3379a7);

          if(var_f1f184a578eeda8a <= 7000) {
            color = (0, 0, 1);
          }
        }

        sphere(var_c8707f312f3379a7, 50, color, 0, 1);
        cylinder(var_c8707f312f3379a7, var_c8707f312f3379a7 + (0, 0, 10), 7000, color, 0, 1);
        print3d(var_c8707f312f3379a7, "<dev string:x78>" + var_f1f184a578eeda8a, color, 1, 1, 1);
      }

      cylinder(var_661a20e7b7caad8a.origin, var_661a20e7b7caad8a.origin + (0, 0, 10), var_661a20e7b7caad8a.radius, (1, 1, 0), 0, 1);
      print3d(var_661a20e7b7caad8a.origin, "<dev string:x8b>" + var_661a20e7b7caad8a.radius, (1, 1, 0), 1, 1, 1);
    }

    if(var_7aee24f83316d659) {
      var_8ebe2309324d74d = function_60f1bf665f6d65ed();

      if(var_8ebe2309324d74d) {
        var_8ebe2309324d74d = getclosestpointonnavmesh(var_8ebe2309324d74d, boss);

        if(function_a5cd5a36ccebe58("<dev string:x6e>", 0)) {
          var_a0a51261374b507b = 600;

          if(var_8ebe2309324d74d) {
            sphere(var_8ebe2309324d74d, 50, (1, 0, 0), 0, var_a0a51261374b507b);
            print3d(var_8ebe2309324d74d, "<dev string:xa4>", (0, 1, 0), 1, 1, var_a0a51261374b507b);
          }
        }

        if(!boss function_86e8446c583cf643(var_8ebe2309324d74d)) {
          wait 10;
        }
      }
    }

    waitframe();
  }
}

function private function_cae05f2e19790a98(requestid, userdata, agent, data) {
  activity_instance = userdata;
  agent._blackboard.var_b213ded5043dfa2b = agent.origin;
  agent._blackboard.var_8d11b98561e1eb81 = 100;
  agent._blackboard.var_8d34ab856208146f = 400;
  agent.var_aed908ffd655a777 = 1;
  agent.spawn_point = agent.origin;
  agent.var_a13bed1ac47e1b2c = 1;
  agent.var_e2fce82443c7cf79 = 1;
  agent callback::add(#"on_ai_killed", &function_13263ee1611d9147, activity_instance);
  agent thread function_12661dcd9f79d33e(activity_instance);
  activity_instance.boss = agent;
  activity_instance notify(#"boss_spawned");
  activity_instance function_2fbb33a91d0e7760(agent);
  activity_instance function_44b0693643a47152(agent);

  var_f791e93cc48c0c97 = function_a5cd5a36ccebe58("<dev string:xba>", 0);

  if(var_f791e93cc48c0c97) {
    agent.maxhealth = var_f791e93cc48c0c97;
    agent.health = var_f791e93cc48c0c97;
  }

  activity_instance.var_2c7df72824504573 = agent.health;
  activity_instance thread function_12fa995bfbb5301f();
}

function private function_27ad0cd7dca4cdcf(requestid, activityinstance) {
  return false;
}

function private spawn_ai() {
  spawn_point = self.var_541edebd6bb2e512;
  request_id = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_enc_ob_abom_hunt_boss", spawn_point.origin, 1000, 1, 1, 1, 0);
  namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);
  function_64ac8c4e752f4dca(request_id, 0);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_cae05f2e19790a98, self);
  var_e7c153bb29bb6444 = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_enc_abom_hunt_flood_fill", spawn_point.origin, 1000, 1, 0, 1, 0);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_e7c153bb29bb6444, &function_27ad0cd7dca4cdcf, self);
}

function private function_bdd726d8cd503150() {
  self.boss endon(#"death");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"boss_killed");

  while(true) {
    game_utility::questcircle_move(self.boss.origin);
    objidpoolmanager::update_objective_position(self.objidnum, self.boss.origin + (0, 0, 200));
    waitframe();
  }
}

function private function_fac2a3bb6172c1ee() {
  activity_participation::function_5e5913e13bf9cb28(self);
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self);
  namespace_9085ae059032a84f::updateprogress(0, self, 1);
  spawn_ai();
  self waittill(#"boss_spawned");
  spatial_zone_container::function_ddcd5f35f0032b25(self, "Awareness_Zone", self.var_3489737e43ed9b97);
  self.var_3489737e43ed9b97 = spatial_zone_container::function_847140d2863dfbf8(self, "Awareness_Zone", undefined, 2000, 1);
  game_utility::function_d46d8731ed9d281(2000);
  thread function_bdd726d8cd503150();
  self.var_7d304847f0e46705 = 1;
  thread function_317d719db43bf226();
  self waittill(#"boss_killed");
}

function private function_e67b44ff78329fbf() {
  level callback::add("activity_nightmare_zone_spawn", &function_a220ca7c8716be2e, self);
  level callback::add("activity_nightmare_zone_finish", &function_7d9927fc68491a54, self);
  self.var_3b86bad85fc60692 = 1;
}

function private function_ab300cccf81b3c3e() {
  if(self.var_3b86bad85fc60692) {
    level callback::remove("activity_nightmare_zone_spawn", &function_a220ca7c8716be2e, self);
    level callback::remove("activity_nightmare_zone_finish", &function_7d9927fc68491a54, self);
    self.var_3b86bad85fc60692 = undefined;
  }
}

function private function_a220ca7c8716be2e(params, activityinstance) {
  origin = params.origin;
  radius = params.radius;

  if(!activityinstance.var_541edebd6bb2e512) {
    activityinstance function_b617faa19472c428(origin, radius);
  }
}

function private function_7d9927fc68491a54(params, activityinstance) {
  level endon(#"game_ended");
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");

  if(activityinstance.var_541edebd6bb2e512) {
    origin = params.origin;
    radius = params.radius;

    if(distance2d(activityinstance.var_541edebd6bb2e512.origin, origin) > radius) {
      return;
    }

    wait 5;
    activity_instance_common::function_46135a69bddfec2c(activityinstance);
  }
}

function private function_77d146ee727a2b5c(objidnum) {
  if(!function_b1d0019c5f98840c("step10_only", 1)) {
    players = level.players;
  } else {
    players = function_61ca2c9a370bf157();
  }

  foreach(player in players) {
    var_4ad71f4b8d1454b6 = player calloutmarkerping::function_5d7b7302e94b97c2(objidnum);
    player calloutmarkerping_hide(var_4ad71f4b8d1454b6);
    player calloutmarkerping_show(var_4ad71f4b8d1454b6, player);
    player thread hud_message::showsplash(#"hash_a5163c6da00dcc8b");
  }
}

function private function_e3822c24efb138e8() {
  if(function_a5cd5a36ccebe58("<dev string:xc6>", 0) == 1) {
    return true;
  }

  if(utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", self) == #"hash_ce158a6f1971f5ae") {
    return !utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_e98cb49910a093f9", self, #"hash_196f267f7647645b");
  }

  return false;
}

function private function_16f6a3ecf9e30fa3() {
  if(function_a5cd5a36ccebe58("<dev string:xc6>", 0) == 2) {
    return 1;
  }

  if(utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_2c6cc8022e3d4192", self, #"hash_ce158a6f1971f5ae")) {
    return 1;
  }

  if(utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", self) == #"hash_ce158a6f1971f5ae") {
    return utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_e98cb49910a093f9", self, #"hash_196f267f7647645b");
  }

  return 0;
}

function private function_67447652d443d53d() {
  if(!function_b1d0019c5f98840c("step10_only", 1)) {
    return true;
  }

  if(function_16f6a3ecf9e30fa3()) {
    return true;
  }

  if(function_e3822c24efb138e8()) {
    return true;
  }

  return false;
}

function private function_435771c0b52e36aa() {
  players = [];

  foreach(player in level.players) {
    if(player function_67447652d443d53d()) {
      players[players.size] = player;
    }
  }

  return players;
}

function private function_61ca2c9a370bf157() {
  players = [];

  foreach(player in level.players) {
    if(player function_e3822c24efb138e8()) {
      players[players.size] = player;
    }
  }

  return players;
}

function private function_b1d0019c5f98840c(name, defaultvalue) {
  return getdvarint(hashcat(@ "hash_358ff93cb50c2469", name), defaultvalue);
}

function private function_f40a7208773bd741() {
  switch (self.subclass) {
    case #"hash_a18ec1c48b974dc7":
      return "ob_boss_abom_hunt";
    default:
      assertmsg("<dev string:xd2>");
      return;
  }
}

function private function_44b0693643a47152(boss) {
  self.var_ea31c9eabad4314c = boss function_f40a7208773bd741();
  self.var_54955d39ffc63279 = boss;
  boss.var_de78bb36bf41406e = 1;
  boss.activityinstance = self;
  boss thread function_b9d89bb349dd89c9();
  function_57ef2f4341a81279(self.playerparticipants);
}

function private function_b9d89bb349dd89c9() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage");
    visible_players = self.activityinstance.playerparticipants;
    self.activityinstance function_57ef2f4341a81279(visible_players);
  }
}

function private function_57ef2f4341a81279(players) {
  foreach(player in players) {
    thread function_8878a4153f4ddcbd(player);
  }
}

function private function_8878a4153f4ddcbd(player) {
  if(!self.var_54955d39ffc63279) {
    return;
  }

  player endon(#"disconnect");

  if(!player namespace_83b3fe93c7a4b9b4::function_44d523f97fcaa324()) {
    if(!player.var_71c37977095602df) {
      player ob_story_mission_utils::function_16e0adef86e5d052(self.var_ea31c9eabad4314c, self.var_54955d39ffc63279);
    } else if(player.var_71c37977095602df == self.var_ea31c9eabad4314c) {
      player ob_story_mission_utils::function_8461cd72518a3a5b();
    } else if(player ob_story_mission_utils::function_6ec505041dcea08e(self.var_54955d39ffc63279)) {
      player ob_story_mission_utils::function_5a707116af438c92();
      player ob_story_mission_utils::function_16e0adef86e5d052(self.var_ea31c9eabad4314c, self.var_54955d39ffc63279);
    }
  } else if(player ob_story_mission_utils::function_6ec505041dcea08e(self.var_54955d39ffc63279)) {
    player ob_story_mission_utils::function_5a707116af438c92();
    player ob_story_mission_utils::function_16e0adef86e5d052(self.var_ea31c9eabad4314c, self.var_54955d39ffc63279);
  }

  if(player.var_71c37977095602df == self.var_ea31c9eabad4314c) {
    if(self.var_54955d39ffc63279.immune || self.var_54955d39ffc63279 getaiblackboarddynamic("immune")) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
    }

    player ob_story_mission_utils::function_e231206f1628d4c6(1);
  }
}

function private function_8e302dfe57cb4d2e(players) {
  foreach(player in players) {
    if(player.var_71c37977095602df == self.var_ea31c9eabad4314c) {
      player ob_story_mission_utils::function_5a707116af438c92();
    }
  }
}

function private function_34727259ee427d0c(objidnum) {
  var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", %"hovercard:hovercard_sat_ob_activity_abom_hunt");
  function_3f1a6a0ae5901866(objidnum, var_69d5f874185e2a53);
}

function private function_a5cd5a36ccebe58(name, defaultvalue) {
  return function_b1d0019c5f98840c(name, defaultvalue);
}

function private function_ed031e82ce4e13b3() {
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");
  var_f948e10375322ae4 = 10;
  duration_seconds = level.framedurationseconds * var_f948e10375322ae4;

  while(true) {
    foreach(spawn_point in self.var_b2c93b93da6e7453) {
      origin = spawn_point.origin;
      radius = spawn_point.radius;
      color = (1, 0, 0);

      if(spawn_point == self.var_541edebd6bb2e512) {
        color = (0, 1, 0);
      }

      cylinder(origin, origin + (0, 0, 10), radius, color, 0, var_f948e10375322ae4);
      print3d(origin, self.varianttag + "<dev string:xe8>" + radius, color, 1, 1, var_f948e10375322ae4);
    }

    wait duration_seconds;
  }
}

# /