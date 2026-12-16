/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\activities\ob_activity_safecrack.gsc
***********************************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_53c2c322b3861114;
#using scripts\mp\loot\common_cache.gsc;
#using script_60cd1c57e94be8d7;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\entity;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\ob_interactions_util;

#namespace ob_activity_safecrack;

function private autoexec __init__system__() {
  system::register(#"hash_9e965724c5ebae56", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_SAFECRACK", &function_84b9cd200577af81);
}

function function_84b9cd200577af81() {
  level.var_63a7c842afe0c9c3 = spawnStruct();
  level.var_63a7c842afe0c9c3.revealradius = getdvarint(@ "hash_de0487f3e5f484a3", 24000);
  level.var_63a7c842afe0c9c3.enabledefenders = getdvarint(@ "hash_d69ece7d8e88eaad", 1);
  level.var_63a7c842afe0c9c3.revealradiussq = squared(level.var_63a7c842afe0c9c3.revealradius);

  level thread function_15c3b0e05cedcd17();
  level thread function_76b1a0e0fd10330f();

  activity_common::function_944074f3079c1d4e("REV_OB_SAFECRACK", 0, &function_94ca18572217de8f);
  activity_common::function_944074f3079c1d4e("REV_OB_SAFECRACK", 1, &function_b6951414ed22ede7);
  activity_common::function_944074f3079c1d4e("REV_OB_SAFECRACK", 2, &function_d404c26f779651cf);
  activity_common::function_944074f3079c1d4e("REV_OB_SAFECRACK", 3, &function_9c6f46605e99b0ac);
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_e0f00b697069364a, "REV_OB_SAFECRACK");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_daa35cb39708004f, "REV_OB_SAFECRACK");
  utility::registersharedfunc("ob_safe", #"hack", &function_c04c6601349868d3);
  scriptable::scriptable_addusedcallbackbypart("safecrack_body", &function_379c55ca02f6afc7);
}

function function_daa35cb39708004f(var_8fb6571535ac1544) {
  if(isDefined(self) && self.state != "Ended") {
    namespace_20068dc888f24d36::function_894ac80e038636c5("wcasafefail", var_8fb6571535ac1544.playerlist);
  }
}

function function_94ca18572217de8f() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_837a0c8626c9b419();
  self.var_8a5f3e13cb58e019 = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.capture_radius = self.var_8a5f3e13cb58e019.captureradius ?? 800;
  self.var_c81a917552049716 = self.var_8a5f3e13cb58e019.attractradius ?? 2048;
  self.var_260c21764f5eeb65 = self.var_8a5f3e13cb58e019.var_28ac127dce8c6d85 ?? 1;
  self.var_a4c086caa1cbfd68 = self.var_8a5f3e13cb58e019.encounter ?? "jup_ob_safecrack_encounter";
  self.var_5d581633e8abfd5e = self.var_8a5f3e13cb58e019.captureheight ?? 256;
  var_1be24234bf288e29 = utility::getStruct(self.varianttag, "target");
  assert(isDefined(var_1be24234bf288e29), "<dev string:x24>" + self.varianttag);
  self.origin = var_1be24234bf288e29.origin;
  self.angles = var_1be24234bf288e29.angles;
  self.script_poi = var_1be24234bf288e29.script_poi;
  self.var_546e4eb5269dbafa = region_difficulty_manager::function_e95a73996d4d3229(self.origin);

  switch (self.var_546e4eb5269dbafa) {
    default:
      self.var_546e4eb5269dbafa = "difficulty_easy";
    case #"hash_7bb2cd766703d463":
      self.var_fadb2dc0da30d15b = self.var_8a5f3e13cb58e019.var_872ac21eea2eea99.capturetime ?? 90;
      self.var_b1e4c672984d2c2d = self.var_8a5f3e13cb58e019.var_872ac21eea2eea99.lootlist ?? "wc_sat_items_activity_safecrack";
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_green";
      break;
    case #"hash_af83e47edfa8900a":
      self.var_fadb2dc0da30d15b = self.var_8a5f3e13cb58e019.var_af20af95bacaf226.capturetime ?? 90;
      self.var_b1e4c672984d2c2d = self.var_8a5f3e13cb58e019.var_af20af95bacaf226.lootlist ?? "wc_sat_items_activity_safecrack";
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_yellow";
      break;
    case #"hash_5343b465e56ec9a4":
      self.var_fadb2dc0da30d15b = self.var_8a5f3e13cb58e019.var_64cef80d60717670.capturetime ?? 90;
      self.var_b1e4c672984d2c2d = self.var_8a5f3e13cb58e019.var_64cef80d60717670.lootlist ?? "wc_sat_items_activity_safecrack";
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_orange";
      break;
    case #"hash_651f76c0ad6741ec":
    case #"hash_c0250ffc2e87f2ff":
      self.var_fadb2dc0da30d15b = self.var_8a5f3e13cb58e019.var_5286f38ae823e769.capturetime ?? 90;
      self.var_b1e4c672984d2c2d = self.var_8a5f3e13cb58e019.var_5286f38ae823e769.lootlist ?? "wc_sat_items_activity_safecrack";
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_red";
      break;
  }

  self.capture_radius = getdvarint(hashcat(@ "hash_f72308758abea239", self.varianttag), self.capture_radius);
  self.var_5d581633e8abfd5e = getdvarint(hashcat(@ "hash_6ebbafbfeb721c26", self.varianttag), self.var_5d581633e8abfd5e);
  self.var_c81a917552049716 = getdvarint(hashcat(@ "hash_c4827b6b41a3159e", self.varianttag), self.var_c81a917552049716);
  self.var_260c21764f5eeb65 = getdvarint(hashcat(@ "hash_406af6bb3dff6667", self.varianttag), self.var_260c21764f5eeb65);
  self.var_fadb2dc0da30d15b = getdvarint(hashcat(@ "hash_4795d743464e3550", self.varianttag), self.var_fadb2dc0da30d15b);
  self.var_b1e4c672984d2c2d = getDvar(hashcat(@ "hash_66f7a80db137f8e9", self.varianttag), self.var_b1e4c672984d2c2d);
  self.var_a4c086caa1cbfd68 = getDvar(hashcat(@ "hash_1c069aa79535cca4", self.varianttag), self.var_a4c086caa1cbfd68);
  self.var_fadb2dc0da30d15b = float(self.var_fadb2dc0da30d15b);
  self.capture_radius_sq = squared(self.capture_radius);
  self.var_6cb93241e3f1c6fb = squared(self.var_c81a917552049716);
  self.var_d92ef581fc6402d = getdvarint(@ "hash_538068dd04d11f04", 12);
  safe = function_dbf9fc6567a8e762("ob_safecrack_safe_hackable", self.origin, self.angles);
  safe setscriptablepartstate(#"safecrack_body", #"usable_not_open");
  var_454afe93733707c8 = anglesToForward(safe.angles) * 20 + (0, 0, 30);
  safe utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "ob_safe");
  self.safe = safe;
  self notify(#"hash_7e089d3fe27477f9");
  function_f6ddcade348cfca9();

  if(!isDefined(level.safes)) {
    level.safes = [];
  }

  level.safes[level.safes.size] = self.safe;
  var_e3149b5f4f3301c7 = getnoentvolumearray(self.varianttag, "targetname")[0];

  if(isDefined(var_e3149b5f4f3301c7)) {
    thread function_2fa369b54be73334(var_e3149b5f4f3301c7);
  }

  ob_activity_definition_utils::function_f23bdcfc447427ae(undefined, 0, 1);
  self.safe waittill(#"hash_612ec413cbf6474b");
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_2fa369b54be73334(var_ba4b3f69a0815a89) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.safe endon(#"hash_612ec413cbf6474b");
  var_c04533e67204c2c0 = [];

  while(true) {
    var_ba4b3f69a0815a89 waittill(#"trigger", ent);

    if(!isPlayer(ent)) {
      continue;
    }

    if(arraycontains(var_c04533e67204c2c0, ent)) {
      continue;
    }

    namespace_20068dc888f24d36::function_894ac80e038636c5("wcasafebrief", [ent]);
    var_c04533e67204c2c0[var_c04533e67204c2c0.size] = ent;
  }
}

function function_b6951414ed22ede7() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.safe waittill(#"hash_43cdb51b1dc1d25c");
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcasafesuccess");
  activity_instance_common::endactivity(self, 1);
}

function function_d404c26f779651cf(activity_succeeded) {
  self endon(#"instance_destroyed");

  if(!self.safe.unlocked) {
    self.safe setscriptablepartstate(#"safecrack_body", "waiting");
  }
}

function function_9c6f46605e99b0ac() {
  self.safe freescriptable();
  self endon(#"instance_destroyed");
}

function function_e0f00b697069364a(var_8fb6571535ac1544) {}

function function_c17622fe3216c0a4(safe, part, state, player) {}

function function_f6ddcade348cfca9() {
  var_1be24234bf288e29 = utility::getStruct(self.varianttag, "target");

  if(!isDefined(var_1be24234bf288e29.var_e05fe85000437d0c) || int(var_1be24234bf288e29.var_e05fe85000437d0c) == 0) {
    return;
  }

  var_557bc1830d7ef7dd = "guard_enc_" + self.varianttag;
  self.var_24346738f0fdf761 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_557bc1830d7ef7dd, 1, 0, 1, 2);

  if(isDefined(self.var_24346738f0fdf761)) {
    function_1a9d724a960fa19d(self.var_24346738f0fdf761, self.var_546e4eb5269dbafa, 1);
  }
}

function function_c4364df61c0f1d60() {
  activity_instance = self.activity;
  self.agents = [];
  encounterid = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(activity_instance.varianttag, 1, 0, 1, 2);

  if(isDefined(encounterid)) {
    function_1a9d724a960fa19d(encounterid, self.activity.var_546e4eb5269dbafa, 1);
    ai_spawn_director::function_ee0b7976619e1cb8(encounterid, &function_385e0606ab5605e4, [self]);
    ai_spawn_director::function_5c8b22954b3bfa37(encounterid, &function_c4aeb6aca62ed73, [self]);
  }
}

function function_385e0606ab5605e4(requestid, userdata, agent, data) {
  agent endon(#"death");
  safe = userdata[0];

  if(isalive(agent)) {
    safe.agents[safe.agents.size] = agent;
    agent function_fee664c56442c995(safe);
  }
}

function function_fee664c56442c995(safe) {
  self endon(#"death");
  availableplayers = [];

  foreach(_player in safe.var_6a16d65744e61715) {
    if(isPlayer(_player) && isalive(_player)) {
      availableplayers[availableplayers.size] = _player;
    }
  }

  if(availableplayers.size > 0) {
    var_feab46e23b9f8a7d = utility::array_random(availableplayers);
    self getenemyinfo(var_feab46e23b9f8a7d);
    self.favoriteenemy = var_feab46e23b9f8a7d;
    self forcethreatupdate();
  }

  waitframe();
  thread ai_behavior::function_ec43a817c7bf1915(self, safe.origin, 128, 256);
  thread function_3c2fe0e228e18e5(8192);
}

function function_3c2fe0e228e18e5(validtargetdist) {
  self endon(#"death");
  self notify(#"hash_f6a8ce3d44c98a7c");
  self endon(#"hash_f6a8ce3d44c98a7c");

  if(!isDefined(validtargetdist)) {
    validtargetdist = 1024;
  }

  while(true) {
    self waittill(#"damage");

    if(self.var_9bc2950232e77f84) {
      thread ai_behavior::function_b72d8af48880734d(validtargetdist, self.scriptgoalpos);
      self.var_9bc2950232e77f84 = 0;
      self notify(#"hash_7078c4bdb4d4c709");

      if(getdvarint(@ "hash_ed4743622c486038", 0)) {
        print3d(self.origin + (0, 0, 100), "<dev string:x9d>", (1, 1, 1), 1, 2, 300, 1);
      }
    }
  }
}

function function_c4aeb6aca62ed73(requestid, userdata, wavenumber) {
  safe = userdata[0];

  if(safe.progress_percentage >= 0.25) {
    ai_spawn_director::function_baa5d26d8804d5da(requestid, &function_385e0606ab5605e4, [safe]);
    safe.activity thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcasafereinforce", undefined, undefined, 10);
    return true;
  }

  return false;
}

function function_b20b278b5e936d97() {
  if(level.var_63a7c842afe0c9c3.enabledefenders) {
    thread function_c4364df61c0f1d60();
  }
}

function function_b81d9aee00d8f643() {}

function function_33a340601c8fcbf4() {
  agents = entity::function_cd55d7a649cb9c44(self.origin, self.activity.var_c81a917552049716, "team_hundred_ninety");
  var_386ca8f5974e4ce = [];

  foreach(agent in agents) {
    if(!isPlayer(agent)) {
      var_386ca8f5974e4ce[var_386ca8f5974e4ce.size] = agent;
    }
  }

  agents = var_386ca8f5974e4ce;

  foreach(agent in agents) {
    agent thread ai_behavior::function_ec43a817c7bf1915(agent, self.origin, 128, 64, undefined, 1, agents, 0);
    agent utility::ent_flag_init("activity_safe_attracted");
  }

  if(!isDefined(self.agents)) {
    self.agents = [];
  }

  self.agents = arraycombineunique(self.agents, agents);
}

function function_6223ed24fb2ea728(attractor, zombie) {
  safe = attractor.source.safe;

  if(zombie.aicategory == "normal" && distance(zombie.origin, safe.origin) > safe.activity.capture_radius / 2) {
    if(zombie.team == "team_two_hundred") {
      safe.agents[safe.agents.size] = zombie;
      return true;
    }
  }

  return false;
}

function function_22a6f0af3ffd8010(params) {}

function function_c04c6601349868d3(var_e47a9edb8bd5d971, attacker) {
  if(isDefined(attacker)) {
    utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
    self.activity thread function_c999ec35984b9893(self, attacker);
  }
}

function function_beb844fa8f8659ba(player) {
  wait 4;
  player thread hud_message::showsplash("safecrack_revealed", undefined, undefined, undefined, 1, "splash_list_jup_ob");

  foreach(safe in level.safes) {
    if(distance2dsquared(safe.origin, player.origin) <= level.var_63a7c842afe0c9c3.revealradiussq) {
      function_4df03c4205ddd701(safe);
    }
  }
}

function function_4df03c4205ddd701(safe) {
  safe setscriptablepartstate(#"icon", #"shown");
}

function private function_dbf9fc6567a8e762(var_166e2583ea267253, origin, angles) {
  origin = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(origin);
  angles = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(angles);
  safe = spawnscriptable(var_166e2583ea267253, origin, angles);
  safe setscriptablepartstate(#"safecrack_body", "usable_not_open");
  safe setscriptablepartstate(#"icon", #"shown");
  safe.activity = self;
  return safe;
}

function private function_7b219286ad06cedf(safe) {
  safe.obj_id = namespace_d7fa4530141146a5::function_de87bf7072515cd3("ob_safecrack_marker", 0, 0);
  objidpoolmanager::update_objective_state(self.safe.obj_id, "active");
  objidpoolmanager::update_objective_position(safe.obj_id, safe.origin + (0, 0, 60));
  objidpoolmanager::function_eb808b97701a4793(safe.obj_id);
  objidpoolmanager::function_daf59ee8ea2cb071(safe.obj_id);
  objective_sethideelevation(safe.obj_id, 0);
  function_461834c350793158(safe.obj_id, 1);
}

function function_c999ec35984b9893(safe, player) {
  if(safe.var_ce7f80160f36bede) {
    return;
  }

  safe.var_ce7f80160f36bede = 1;
  safe.trigger = spawn("noent_volume_trigger_radius", safe.origin, 0, self.capture_radius, self.var_5d581633e8abfd5e);
  safe thread function_9c4ad71e4713d397();
  var_e3149b5f4f3301c7 = getnoentvolumearray(self.varianttag, "targetname")[0];

  foreach(p in level.players) {
    if(ispointinvolume(p.origin, var_e3149b5f4f3301c7)) {
      activity_participation::function_bc67362dace4370c(self, p, p == player ? "PlayerJoinedInteract" : "PlayerJoinedProximity");
    }
  }

  namespace_20068dc888f24d36::function_894ac80e038636c5("wcasafealarm");
  safe function_b20b278b5e936d97();
  safe setscriptablepartstate(#"safecrack_body", "unusable_intro_drilling");
  safe notify(#"hash_612ec413cbf6474b");
  safe thread function_91fb77db771b0afd(self.var_fadb2dc0da30d15b);
  thread function_73718b456637a3c1();
}

function function_73718b456637a3c1() {
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");
  var_5624da5e9a14afa4 = "sat_ob_activity_stronghold_alarm";
  var_c33ffa1351d6e13d = self.safe.origin;
  var_dbd8bcbee8d0feea = (var_c33ffa1351d6e13d[0], var_c33ffa1351d6e13d[1], var_c33ffa1351d6e13d[2] + 200);
  var_4a7e50a07112c158 = max(level.framedurationseconds, lookupsoundlength(var_5624da5e9a14afa4) / 1000);

  while(true) {
    playsoundatpos(var_dbd8bcbee8d0feea, var_5624da5e9a14afa4);
    wait var_4a7e50a07112c158;
  }
}

function private function_91fb77db771b0afd(var_4fb00ccb3d299051) {
  level endon(#"game_ended");
  self endon(#"hash_43cdb51b1dc1d25c");
  self.activity endon(#"activity_ended");
  self.activity endon(#"instance_destroyed");
  self.progress_percentage = 0;
  var_d3de89249989197c = 0;
  var_d256703a2ee0cbce = [];
  namespace_9085ae059032a84f::updateprogress(0, self.activity, 100);

  while(true) {
    if(isDefined(self.trigger) && !self.trigger.trigger_off) {
      if(self.var_6a16d65744e61715.size > 0) {
        var_d3de89249989197c = min(var_4fb00ccb3d299051, var_d3de89249989197c + level.framedurationseconds);
      } else if(self.activity.var_260c21764f5eeb65 && var_d3de89249989197c > 0) {
        var_d3de89249989197c = max(0, var_d3de89249989197c - level.framedurationseconds * 0.5);
      }

      self.progress_percentage = var_d3de89249989197c / var_4fb00ccb3d299051;
      namespace_9085ae059032a84f::updateprogress(int(self.progress_percentage * 100), self.activity);

      if(self.progress_percentage >= 1) {
        thread function_856b8bf84f813fe();
        break;
      }
    }

    waitframe();
  }
}

function private function_856b8bf84f813fe() {
  if(!self.unlocked) {
    self.unlocked = 1;
  }

  self setscriptablepartstate(#"safecrack_body", "opening");
  self setscriptablepartstate(#"icon", #"hidden");
  calloutmarkerping::function_608710c894185549();
  function_b81d9aee00d8f643();
  self.trigger delete();
  self notify(#"hash_43cdb51b1dc1d25c");
  sparams = spawnStruct();
  sparams.safe = self;

  foreach(player in self.var_6a16d65744e61715) {
    player callback::callback("safe_opened_nearby", sparams);
  }

  function_7bb9d6a4e74170ac();
}

function private function_9c4ad71e4713d397() {
  level endon(#"game_ended");
  self endon(#"hash_43cdb51b1dc1d25c");
  self.activity endon(#"instance_destroyed");
  self.var_6a16d65744e61715 = [];

  while(true) {
    self.trigger waittill(#"trigger", player);

    if(!isPlayer(player) || arraycontains(self.var_6a16d65744e61715, player)) {
      continue;
    }

    activity_participation::function_bc67362dace4370c(self.activity, player, "PlayerJoinedProximity");
    self.var_6a16d65744e61715[self.var_6a16d65744e61715.size] = player;
    childthread function_9392a51a8014544e(player);
  }
}

function private function_9392a51a8014544e(player) {
  while(isDefined(self.trigger) && isalive(player) && player istouching(self.trigger)) {
    wait 0.2;
  }

  self.var_6a16d65744e61715 = arrayremove(self.var_6a16d65744e61715, player);
}

function private function_7bb9d6a4e74170ac() {
  spawnoptions = common_item::function_65c7b093a7001815(self.origin + (0, 0, 60));
  spawnoptions.spawnpositionindex = 5;
  items = common_item::function_38cde6a6acb68ea6(self.activity.var_b1e4c672984d2c2d, self.activity.var_d92ef581fc6402d, spawnoptions);
}

function private function_379c55ca02f6afc7(instance, part, state, player, bautouse, usestring) {
  if(!instance.activity) {
    return;
  }

  if(!isPlayer(player)) {
    return;
  }

  if(player.inlaststand || !isalive(player)) {
    return;
  }

  if(player isgestureplaying()) {
    return;
  }

  instance thread function_8ded8703c4d4048c(player);
}

function private function_8ded8703c4d4048c(player) {
  player endon(#"disconnect");

  if(self.var_1674515c4a4c0655.size) {
    return;
  }

  if(!isDefined(self.var_3dc44afefc053b16)) {
    self.var_3dc44afefc053b16 = [];
  }

  if(!arraycontains(self.var_3dc44afefc053b16, player)) {
    self.activity namespace_20068dc888f24d36::function_894ac80e038636c5("wcasafetry", [player]);
    self.var_3dc44afefc053b16[self.var_3dc44afefc053b16.size] = player;
  }

  var_fab006cdb4f6e516 = ob_interactions_util::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, self, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    function_c04c6601349868d3(undefined, player);
  }
}

function private function_15c3b0e05cedcd17() {
  devgui::function_9082edeb5db93280("<dev string:xb1>");
  devgui::function_eaac4ba4b3caf621("<dev string:xce>", @ "hash_e0bb32a9a7b2f71d");
  devgui::function_eaac4ba4b3caf621("<dev string:xdc>", @ "hash_4f2cd88d61f31a05");
  devgui::function_eaac4ba4b3caf621("<dev string:xe7>", @ "hash_7bba049efb029baa");
  devgui::function_eaac4ba4b3caf621("<dev string:xf5>", @ "hash_3ec6799528b8c3a3");
  devgui::function_eaac4ba4b3caf621("<dev string:x10b>", @ "hash_e80ff5758ab695aa");
  devgui::function_eaac4ba4b3caf621("<dev string:x11d>", @ "hash_ecc9f2ec79830d8");
  devgui::function_eaac4ba4b3caf621("<dev string:x128>", @ "hash_3cf803c8fb8e7b16");
  devgui::function_eaac4ba4b3caf621("<dev string:x13f>", @ "hash_95bcb70ae8cbe4cf");
  devgui::function_eaac4ba4b3caf621("<dev string:x157>", @ "hash_1902f346336c9d19");
  devgui::function_77df7fe7dd273e10();
}

function private function_76b1a0e0fd10330f() {
  timer = 0;
  drawframeduration = 10;

  while(true) {
    if(!(isDefined(level.safes) && isDefined(level.players))) {
      wait 5;
      continue;
    }

    if(getdvarint(@ "hash_e0bb32a9a7b2f71d", 0)) {
      setDvar(@ "hash_e0bb32a9a7b2f71d", 0);

      foreach(player in level.players) {
        thread function_beb844fa8f8659ba(player);
      }
    }

    if(getdvarint(@ "hash_4f2cd88d61f31a05", 0)) {
      setDvar(@ "hash_4f2cd88d61f31a05", 0);

      foreach(safe in level.safes) {
        function_4df03c4205ddd701(safe);
      }
    }

    if(getdvarint(@ "hash_7bba049efb029baa", 0)) {
      foreach(safe in level.safes) {
        function_7913f71c4b798102(safe, drawframeduration);
        function_3847f8d4f20c04f(safe, drawframeduration);
        function_b9daea4484ced277(safe, drawframeduration);
      }
    }

    if(getdvarint(@ "hash_3ec6799528b8c3a3", 0) && timer == 0) {
      foreach(safe in level.safes) {
        function_7913f71c4b798102(safe, drawframeduration);
      }
    }

    if(getdvarint(@ "hash_e80ff5758ab695aa", 0) && timer == 0) {
      foreach(safe in level.safes) {
        function_3847f8d4f20c04f(safe, drawframeduration);
      }
    }

    if(getdvarint(@ "hash_ecc9f2ec79830d8", 0) && timer == 0) {
      foreach(safe in level.safes) {
        function_b9daea4484ced277(safe, drawframeduration);
      }
    }

    if(getdvarint(@ "hash_3cf803c8fb8e7b16", 0)) {
      setDvar(@ "hash_3cf803c8fb8e7b16", 0);
      var_d95cd5cf93852980 = 0;

      foreach(player in level.players) {
        var_f387f39cdc09099a = sortbydistance(level.safes, player.origin);

        foreach(safe in var_f387f39cdc09099a) {
          if(!isDefined(safe.progress_percentage)) {
            safe function_bce8bd380a53046(player);
            var_d95cd5cf93852980 = 1;
            break;
          }
        }
      }

      if(!var_d95cd5cf93852980) {
        iprintln("<dev string:x16f>");
      }
    }

    if(getdvarint(@ "hash_95bcb70ae8cbe4cf", 0)) {
      setDvar(@ "hash_95bcb70ae8cbe4cf", 0);
      var_d95cd5cf93852980 = 0;

      foreach(player in level.players) {
        var_f387f39cdc09099a = sortbydistance(level.safes, player.origin);

        foreach(safe in var_f387f39cdc09099a) {
          if(isDefined(safe.progress_percentage) && !safe.unlocked) {
            safe function_e8bf1dc5561b43cd();
            var_d95cd5cf93852980 = 1;
            break;
          }
        }
      }

      if(!var_d95cd5cf93852980) {
        iprintln("<dev string:x1b6>");
      }
    }

    if(getdvarint(@ "hash_1902f346336c9d19", 0)) {
      setDvar(@ "hash_1902f346336c9d19", 0);
      var_d95cd5cf93852980 = 0;

      foreach(player in level.players) {
        var_f387f39cdc09099a = sortbydistance(level.safes, player.origin);

        foreach(safe in var_f387f39cdc09099a) {
          if(safe.unlocked) {
            safe function_569ec4ae1c552be9();
            var_d95cd5cf93852980 = 1;
            break;
          }
        }
      }

      if(!var_d95cd5cf93852980) {
        iprintln("<dev string:x1fb>");
      }
    }

    waitframe();
    timer++;

    if(timer >= drawframeduration) {
      timer = 0;
    }
  }
}

function function_7913f71c4b798102(safe, drawframeduration) {
  line(safe.origin, safe.origin + (0, 0, 3000), (1, 0, 1), 1, 0, drawframeduration);
}

function function_3847f8d4f20c04f(safe, drawframeduration) {
  orientedbox(safe scriptablegetmidpoint(), 2 * function_decb653c5689e4ca("<dev string:x24a>"), safe.angles, (1, 1, 1), 0, drawframeduration);
}

function function_b9daea4484ced277(safe, drawframeduration) {
  sphere(safe.origin, safe.activity.capture_radius, (0, 1, 0), 0, drawframeduration);
  sphere(safe.origin, safe.activity.var_c81a917552049716, (1, 1, 0), 0, drawframeduration);
}

function function_bce8bd380a53046(player) {
  level thread function_c17622fe3216c0a4(self, "<dev string:x27d>", "<dev string:x282>", player);
}

function function_e8bf1dc5561b43cd() {
  self.progress_percentage = 1;
}

function function_569ec4ae1c552be9() {
  self.contents = [];
  self.weaponslotcontents = undefined;
  common_cache::fillcontentsfromlist(self, self.activity.var_b1e4c672984d2c2d, 5);
}

# /