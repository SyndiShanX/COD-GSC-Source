/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5799f7c876498a26.gsc
**********************************************/

#using script_1187904f70bad0ea;
#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_3455b106458253e7;
#using script_3ab6e780a7cbd499;
#using script_49e4a4c208f44b76;
#using script_527a95758c08af24;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using scripts\mp\ob\systems\ob_exfil.gsc;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_dc1af69199c83d6e;

function private autoexec __init__system__() {
  system::register(#"hash_9376938a1037e2a1", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_HAUNTING", &activity_type_init);
}

function private activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_HAUNTING", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_HAUNTING", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_HAUNTING", 2, &activity_end);
  activity_common::function_944074f3079c1d4e("REV_OB_HAUNTING", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerFocusedOnActivity", &function_feaae5fe969b09ca, "REV_OB_HAUNTING");
  activity_common::function_2dd4f07fa5c3e911("PlayerLoseFocusedOnActivity", &function_729b53f772f3cd08, "REV_OB_HAUNTING");
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_16b61f2e2dee08e9, "REV_OB_HAUNTING");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_11520660dfd8f169, "REV_OB_HAUNTING");
}

function private activity_setup() {
  self.master = utility::getStruct(self.varianttag);
  self.var_4445b1552c9f5286 = self.master namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("boss_spawn", "script_noteworthy").origin;
  self.region_difficulty = "difficulty5";
  self.var_14089fab7493aab7 = self.master utility::getStructArray("deathworm_arena", "script_noteworthy");
  self.boss_zone_info = self.master namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("boss_zone_info", "script_noteworthy");
  function_67e87fc7f948d35e();

  foreach(var_a0ea22c4dcbee483 in self.var_14089fab7493aab7) {
    zombie_deathworm::function_8d188c61de6a181(var_a0ea22c4dcbee483);
  }

  spawn_data = activity_instance_common::function_a45920af4495e9f(self);
  function_629ac6fa4445660d(spawn_data.var_50c1af2c54647af8);

  if(!spawn_data.var_50c1af2c54647af8) {
    activity_instance_common::function_46135a69bddfec2c(self);
  }

  thread function_8c6c759ab7933ae3();
}

function private activity_begin() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, 1);

  if(self.var_6f8bd3788c3ba868) {
    foreach(var_ebcdf5502d363061 in self.var_cc2291536e2bb796) {
      activity_instance_common::function_46135a69bddfec2c(var_ebcdf5502d363061);
    }
  }

  self waittill(#"hash_5d4cefb597360499");
  thread function_c60a3239300ed30c();
  wait 5;
  game_utility::questcircle_create("scorpio_landing_danger_zone", self.var_4445b1552c9f5286, self.boss_zone_info.radius);
  game_utility::questcircle_showtoall();
  namespace_fba73d9f6b95e388::function_33d7c1273681ab9f(self.boss_zone_info.origin, self.boss_zone_info.radius);
  function_86480c6e88f59dbc();
  namespace_3192fb6d0258167::function_cb4750c84882dd07("activity_boss_coming");
  setomnvar(o "hash_409a00ddf70fe3a3", gettime() + 20000);
  wait 20;
  namespace_fba73d9f6b95e388::function_e67794b46217642e("haunting_boss_difficulty_zone", self.boss_zone_info.origin, self.boss_zone_info.radius, self.boss_zone_info.height);
  namespace_fba73d9f6b95e388::function_794686ee5a2eb3b6(self.boss_zone_info.origin, self.boss_zone_info.radius, self.boss_zone_info.origin);
  namespace_fba73d9f6b95e388::function_faeba2b042cc0dd6(self);
  waitframe();
  spawn_boss(self.var_4445b1552c9f5286);
  utility::delaythread(3, &namespace_3192fb6d0258167::function_cb4750c84882dd07, "activity_boss_unlock");
  game_utility::questcircle_delete();
  activity_participation::function_a45fd1c5cc774007(self);
  self waittill(#"boss_killed");
  wait 5;
  spawn_reward(self.var_4445b1552c9f5286);
  activity_instance_common::endactivity(self, 1);
}

function private activity_end() {
  activity_cleanup();
}

function private function_d4acef179eb9f9b2() {
  activity_cleanup();
}

function private activity_cleanup() {
  function_8e302dfe57cb4d2e(self.playerparticipants);
  namespace_fba73d9f6b95e388::function_61aa7b6027b4191e(self);
}

function private function_feaae5fe969b09ca(relevantinfostruct) {
  if(self.boss) {
    function_57ef2f4341a81279(relevantinfostruct.playerlist);
  }
}

function private function_729b53f772f3cd08(relevantinfostruct) {
  function_8e302dfe57cb4d2e(relevantinfostruct.playerlist);
}

function private function_16b61f2e2dee08e9(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(isDefined(self.objidnum)) {
    foreach(player in player_list) {
      objective_addclienttomask(self.objidnum, player);
    }
  }
}

function private function_11520660dfd8f169(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  function_8e302dfe57cb4d2e(player_list);

  if(isDefined(self.objidnum)) {
    foreach(player in player_list) {
      objective_removeclientfrommask(self.objidnum, player);
    }
  }
}

function private function_42833e3397404319(params) {
  function_a2d923c9e553b4f2(params);
}

function private function_629ac6fa4445660d(var_a0c0993ea15c059d) {
  if(!isDefined(self.var_cc2291536e2bb796)) {
    self.var_cc2291536e2bb796 = [];
  }

  var_c01407213c5e7251 = self.master utility::get_linked_structs("seal_summon", "script_noteworthy");

  for(i = 0; i < var_c01407213c5e7251.size; i++) {
    var_11169ae0af2b5d18 = var_c01407213c5e7251[i];
    spawn_data = {};
    spawn_data.var_11169ae0af2b5d18 = var_11169ae0af2b5d18;
    spawn_data.var_6680cb1a768b362a = self;
    spawn_data.var_b6028660fd5543e7 = &function_42833e3397404319;
    spawn_data.var_a3fdbff11b03bb6e = var_a0c0993ea15c059d;
    activity_instance = activity_instance_common::createactivityinstance("REV_OB_SEAL_SUMMON", "haunting_seal_summon", var_11169ae0af2b5d18.origin, spawn_data);

    if(activity_instance) {
      self.var_cc2291536e2bb796[self.var_cc2291536e2bb796.size] = activity_instance;
    }
  }

  self.var_b3192653245c65af = self.var_cc2291536e2bb796.size;
  self.var_6f8bd3788c3ba868 = var_a0c0993ea15c059d;
}

function private function_1714a66fc559e56c() {
  if(!isDefined(self.var_8dfe93a9d2fef7af)) {
    self.var_8dfe93a9d2fef7af = 0;
  }

  self.var_8dfe93a9d2fef7af++;

  if(self.var_8dfe93a9d2fef7af >= self.var_b3192653245c65af) {
    self notify(#"hash_5d4cefb597360499");
  }
}

function private function_a2d923c9e553b4f2(params) {
  if(!isDefined(self.var_d319f0dc625bcdab)) {
    self.var_d319f0dc625bcdab = 0;
  }

  self.var_d319f0dc625bcdab++;
  spawn_data = {};
  spawn_data.var_6680cb1a768b362a = self;
  spawn_data.var_693fb9e86ddb27ea = params;
  spawn_data.var_c6989d0273b373bd = self.var_d319f0dc625bcdab;
  spawn_data.var_b6028660fd5543e7 = &function_1714a66fc559e56c;
  activity_instance_common::createactivityinstance("REV_OB_SEAL_DESTRUCTION", "haunting_seal_destruction", params.base.origin, spawn_data);
}

function private spawn_boss(var_4445b1552c9f5286) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  request_id = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_enc_ob_haunting_boss", var_4445b1552c9f5286, 1, 1, 0, 1, 0);
  namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_cae05f2e19790a98, self);
  function_64ac8c4e752f4dca(request_id, 0);
  var_e7c153bb29bb6444 = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_enc_haunting_boss_flood_fill", var_4445b1552c9f5286, 1500, 1, 0, 1, 0);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_e7c153bb29bb6444, &function_27ad0cd7dca4cdcf, self);
}

function private function_27ad0cd7dca4cdcf(requestid, userdata) {
  activity_instance = userdata;

  if(activity_instance.boss_killed) {
    return true;
  }

  return false;
}

function private function_cae05f2e19790a98(requestid, userdata, agent, data) {
  activity_instance = userdata;
  data.animscripted_alias = "no_anim";
  agent.var_6fb8224240879ded = 1;
  agent.var_6005157a6615b97f = 13;
  agent.var_60d920f687db580a = 1;
  agent callback::add(#"on_ai_killed", &function_13263ee1611d9147, activity_instance);
  agent thread function_12661dcd9f79d33e(activity_instance);
  agent.var_8cb233e9d21a1bdc = 1;
  agent enableavoidance(0, 1);
  activity_instance.boss = agent;
  activity_instance.var_2c7df72824504573 = agent.health;
  activity_instance function_44b0693643a47152(agent);

  if(activity_instance.var_d189174983652e55) {
    agent callback::add("validate_death_worm_emerge_position", &validate_death_worm_emerge_position);
  }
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
  activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(activityinstance.objidnum);
  activityinstance.objidnum = undefined;
  activityinstance.boss_killed = 1;
  activityinstance notify(#"boss_killed");
}

function private function_86480c6e88f59dbc() {
  self.objidnum = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_activity_haunting_tac_map_marker", 0, 0);
  function_34727259ee427d0c(self.objidnum);
  function_38b84cb3d4357dd7(self.objidnum);
  objective_hidefromplayersinmask(self.objidnum);
  objidpoolmanager::update_objective_position(self.objidnum, self.var_4445b1552c9f5286 + (0, 0, 200));

  foreach(player in self.playerparticipants) {
    objective_addclienttomask(self.objidnum, player);
  }

  foreach(player in level.players) {
    player calloutmarkerping::function_5d7b7302e94b97c2(self.objidnum);
  }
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

function private function_34727259ee427d0c(objidnum) {
  var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", %"hovercard:hovercard_sat_ob_we_haunting");
  function_3f1a6a0ae5901866(objidnum, var_69d5f874185e2a53);
}

function private function_44b0693643a47152(boss) {
  self.var_ea31c9eabad4314c = "ob_boss_deathworm";
  self.var_54955d39ffc63279 = boss;
  boss.var_de78bb36bf41406e = 1;
  boss.activityinstance = self;
  boss callback::add("on_zombie_ai_damaged", &function_7f4f2763d6ce8403);
  function_57ef2f4341a81279(self.playerparticipants);
}

function private function_7f4f2763d6ce8403(params) {
  visible_players = self.activityinstance.playerparticipants;
  self.activityinstance function_57ef2f4341a81279(visible_players);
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
    }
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

function private function_b1d0019c5f98840c(name, defaultvalue) {
  return getdvarint(hashcat(@ "hash_bf6fb104e5d79818", name), defaultvalue);
}

function private function_a5cd5a36ccebe58(name, defaultvalue) {
  return function_b1d0019c5f98840c(name, defaultvalue);
}

function private function_8c6c759ab7933ae3() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_6af9a00a62f0e066", 0) == 1) {
      setDvar(@ "hash_6af9a00a62f0e066", 0);
      self notify(#"hash_5d4cefb597360499");
      break;
    }

    wait 1;
  }
}

function private spawn_reward(var_db10e70b09bd3ce1) {
  var_73f8bbc149a25495 = common_item::function_f852430ffb889f14(var_db10e70b09bd3ce1, [#"hash_32a95aa45b53f917"]);
  var_b8940482a4a47246 = namespace_20068dc888f24d36::function_aaf7ae640bd564ff(#"hash_7a35f031c5aa41db", var_db10e70b09bd3ce1, (0, 0, 0), var_73f8bbc149a25495);

  foreach(loot_item in var_b8940482a4a47246) {
    namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(loot_item);
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(loot_item, self.playerparticipants);

    foreach(player in self.playerparticipants) {
      if(player) {
        var_4ad71f4b8d1454b6 = player calloutmarkerping::function_920a63c06abdefe8(loot_item getscriptableindex());
        player calloutmarkerping_hide(var_4ad71f4b8d1454b6);
        player calloutmarkerping_show(var_4ad71f4b8d1454b6, player);
      }
    }
  }
}

function private function_b8a3138894f54b7d(player) {
  interact = self;

  if(player.var_d0b3e5dc51d729a1) {
    return;
  }

  interact disablescriptableplayeruse(player);
  player.var_d0b3e5dc51d729a1 = 1;
  thread function_560ceefb20f319b8(player);
}

function private function_c60a3239300ed30c() {
  level endon(#"game_ended");
  var_b0127e93b9370f84 = spawnscriptable("sat_ob_exfil_site_haunting", self.var_4445b1552c9f5286 + (600, 600, 0), (0, 0, 0));
  self waittill(#"boss_killed");
  wait 10;
  interaction::function_2558ae94964fd952(var_b0127e93b9370f84, &function_b8a3138894f54b7d);
  var_b0127e93b9370f84 setscriptablepartstate(#"ob_exfil_icon", #"escape");
  var_b0127e93b9370f84 setscriptablepartstate(#"ob_exfil_smoke", #"ready");
  var_b0127e93b9370f84 setscriptablepartstate(#"interact", #"usable");
  var_b0127e93b9370f84 setscriptablepartstate(#"beam", #"usable");
}

function private function_560ceefb20f319b8(player) {
  player endon(#"death_or_disconnect");
  player.var_38711c96f60b694b = 1;
  player.var_5cd415442d3a3551 = 1;
  player.var_22bd8935826c4bc5 = 1;
  player.var_bdeeca1e699ddbdb = 1;
  player namespace_8847b452ba111ea8::function_b1b5b47fe399f1e7(1);

  if(!player.inventoryfinalized) {
    player namespace_8847b452ba111ea8::function_8fd84f733b81e456();
  }

  if(!isDefined(player.s_exfil)) {
    player.s_exfil = {};
  }

  player.s_exfil.origin = player.origin;
  player val::set("exfil", "ignoreme", 1);
  player val::set("exfil", "freezecontrols", 1);
  player val::set("exfil", "damage", 0);
  player val::set("exfil", "weapon", 0);
  player val::set("exfil", "breath_system", 0);
  player val::set("exfil", "cg_drawcrosshair", 0);
  player val::set("exfil", "show_weapon_hud", 0);
  player cleardamageindicators();
  wait 0.35;
  player playerhide();
  player setsoundsubmix("wc_sat_ob_exfil_vtol_interior");
  thread namespace_3a2a361a08f89b78::function_7945ba0143ab037d(player, #"hash_cf75a8f6a8d263e9");
}

function private function_67e87fc7f948d35e() {
  self.var_1879b4e454b7076 = self.master namespace_be3150865da9d2f1::function_cf08deb3645464d3("boss_emerge_fence_corner", "script_noteworthy");

  if(self.var_1879b4e454b7076.size == 0) {
    return;
  }

  assert(self.var_1879b4e454b7076.size == 2);
  self.var_d189174983652e55 = spawnStruct();
  self.var_d189174983652e55.corner_a = self.var_1879b4e454b7076[0].origin;
  self.var_d189174983652e55.corner_c = self.var_1879b4e454b7076[1].origin;
  self.var_d189174983652e55.corner_b = (self.var_d189174983652e55.corner_c[0], self.var_d189174983652e55.corner_a[1], self.var_d189174983652e55.corner_a[2]);
  self.var_d189174983652e55.corner_d = (self.var_d189174983652e55.corner_a[0], self.var_d189174983652e55.corner_c[1], self.var_d189174983652e55.corner_c[2]);

  thread function_5cb9558a5f14b455();
}

function private validate_death_worm_emerge_position(params) {
  if(!isDefined(params.pos)) {
    return 0;
  }

  activity_instance = self.activityinstance;
  return utility::function_3fa3de7c5aef7907(params.pos, activity_instance.var_d189174983652e55.corner_a, activity_instance.var_d189174983652e55.corner_b, activity_instance.var_d189174983652e55.corner_c, activity_instance.var_d189174983652e55.corner_d);
}

function private function_5cb9558a5f14b455() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_72b49340b5855b8f", 0)) {
      utility::draw_rectangle(self.var_d189174983652e55.corner_a, self.var_d189174983652e55.corner_b, self.var_d189174983652e55.corner_c, self.var_d189174983652e55.corner_d, (0, 0, 1), 1);

      if(utility::function_3fa3de7c5aef7907(level.players[0].origin, self.var_d189174983652e55.corner_a, self.var_d189174983652e55.corner_b, self.var_d189174983652e55.corner_c, self.var_d189174983652e55.corner_d)) {
        printtoscreen2d(400, 600, "<dev string:x24>", (0, 1, 0));
      }
    }

    waitframe();
  }
}

# /