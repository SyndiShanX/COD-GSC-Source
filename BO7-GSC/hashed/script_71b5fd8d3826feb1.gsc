/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_71b5fd8d3826feb1.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_3528d80049ffbcc0;
#using script_3c73e783818a9a01;
#using script_40ba88e19d658263;
#using script_49e4a4c208f44b76;
#using script_50a639638e0e98f7;
#using script_53614ca43888b438;
#using script_53d999e26576a580;
#using scripts\mp\loot\common_cache.gsc;
#using script_60cd1c57e94be8d7;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using script_7d28d246d9a74d6;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\omnvar_utility;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\flags;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_22d2a598fec57beb;

function private autoexec __init__system__() {
  system::register(#"hash_28ceceb781c90f24", #"activity_common", &function_538033a540e63c70, &init);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BONGO_SAFECRACK", &function_84b9cd200577af81);
}

function private init() {
  level endon(#"game_ended");
  level callback::add(#"player_death", &function_2340b35c6216fbb3);
  level callback::add(#"player_disconnect", &function_2340b35c6216fbb3);

  level thread function_6ff293d64c33db84();
}

function private function_6ff293d64c33db84() {
  if(getdvarint(@ "hash_9e02f8a7e7fa1987", 0)) {
    flags::function_2f3408423ccc9b2e("<dev string:x24>");
    deflist = namespace_9085ae059032a84f::function_326a5e04c9b438f5("<dev string:x37>");

    if(deflist.size == 0) {
      return;
    }

    foreach(variant, def in deflist) {
      activity_instance_common::function_9b387cb1af0d5b4b(variant);
    }
  }
}

function function_84b9cd200577af81() {
  level.Safecrack = spawnStruct();
  level.Safecrack.revealradius = getdvarint(@ "hash_de0487f3e5f484a3", 24000);
  level.Safecrack.enabledefenders = getdvarint(@ "hash_d69ece7d8e88eaad", 0);
  level.Safecrack.var_f5e72b1c9ef8c4f2 = getdvarint(@ "hash_134e75ab81aab7de", 0);
  level.Safecrack.revealradiussq = squared(level.Safecrack.revealradius);

  level thread function_15c3b0e05cedcd17();
  level thread function_76b1a0e0fd10330f();

  activity_common::function_944074f3079c1d4e("BONGO_SAFECRACK", 0, &function_94ca18572217de8f);
  activity_common::function_944074f3079c1d4e("BONGO_SAFECRACK", 1, &function_b6951414ed22ede7);
  activity_common::function_944074f3079c1d4e("BONGO_SAFECRACK", 2, &function_d404c26f779651cf);
  activity_common::function_944074f3079c1d4e("BONGO_SAFECRACK", 3, &function_9c6f46605e99b0ac);
  activity_common::function_944074f3079c1d4e("BONGO_SAFECRACK", 4, &function_1de7da81f6ea9b8c);
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_e0f00b697069364a, "BONGO_SAFECRACK");
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_e8d4e090391908d, "BONGO_SAFECRACK");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_daa35cb39708004f, "BONGO_SAFECRACK");
  scriptable::scriptable_addusedcallbackbypart("safecrack_body", &function_379c55ca02f6afc7);
  level callback::add(#"player_item_pickup", &function_67c95e5133aba77);
  level callback::add("scripted_item_can_use", &scripted_item_can_use);
  level callback::add("scripted_item_can_autouse", &scripted_item_can_autouse);
  level callback::add(#"cache_opened", &function_59f98c7c985cae0a);
  function_917ecb108bc83c14();
}

function function_917ecb108bc83c14() {
  if(game_utility::getmapname() == "mp_saw_mechanics") {
    namespace_bfaf5100f5047ae4::main();
    return;
  }

  namespace_3b8350c0d9706934::main();
}

function private function_e8d4e090391908d(var_8fb6571535ac1544) {
  foreach(player in var_8fb6571535ac1544.playerlist) {
    function_48919b897287aff8(player);
    br_analytics::function_63a0465c6e14c930(self, player);
  }
}

function function_daa35cb39708004f(var_8fb6571535ac1544) {
  foreach(player in var_8fb6571535ac1544.playerlist) {
    br_analytics::function_d9845418c8b51cff(self, player);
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
  self.var_d7902a99156f281e = &function_d7902a99156f281e;
  function_bc041d7a3efbfe87(self.varianttag, self.var_8a5f3e13cb58e019);
  var_1be24234bf288e29 = function_bad1cc1b764d96be();
  assert(isDefined(var_1be24234bf288e29), "<dev string:x47>" + self.varianttag);
  self.origin = var_1be24234bf288e29.origin;
  self.angles = var_1be24234bf288e29.angles;
  self.script_poi = var_1be24234bf288e29.script_poi;
  self.region_difficulty = "difficulty_easy";
  var_2546d79151bbb47a = undefined;

  switch (self.region_difficulty) {
    default:
      self.region_difficulty = "difficulty_easy";
    case #"hash_7bb2cd766703d463":
      var_2546d79151bbb47a = self.var_8a5f3e13cb58e019.var_872ac21eea2eea99;
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_green";
      break;
    case #"hash_af83e47edfa8900a":
      var_2546d79151bbb47a = self.var_8a5f3e13cb58e019.var_af20af95bacaf226;
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_yellow";
      break;
    case #"hash_5343b465e56ec9a4":
      var_2546d79151bbb47a = self.var_8a5f3e13cb58e019.var_64cef80d60717670;
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_orange";
      break;
    case #"hash_651f76c0ad6741ec":
      var_2546d79151bbb47a = self.var_8a5f3e13cb58e019.var_5286f38ae823e769;
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_red";
      break;
  }

  self.var_fadb2dc0da30d15b = var_2546d79151bbb47a.capturetime ?? 75;
  self.var_6aeed8e33482dad8 = var_2546d79151bbb47a.alarmduration ?? 75;
  self.var_2ad5d67cf23b589d = var_2546d79151bbb47a.var_c7343eddac5edaaf ?? 75;
  self.var_b1e4c672984d2c2d = var_2546d79151bbb47a.lootlist ?? "wz_sat_br_bongo_spawn_list_loot_cache_lege";
  self.capture_radius = getdvarint(hashcat(@ "hash_f72308758abea239", self.varianttag), self.capture_radius);
  self.var_5d581633e8abfd5e = getdvarint(hashcat(@ "hash_6ebbafbfeb721c26", self.varianttag), self.var_5d581633e8abfd5e);
  self.var_c81a917552049716 = getdvarint(hashcat(@ "hash_c4827b6b41a3159e", self.varianttag), self.var_c81a917552049716);
  self.var_260c21764f5eeb65 = getdvarint(hashcat(@ "hash_406af6bb3dff6667", self.varianttag), self.var_260c21764f5eeb65);
  self.var_fadb2dc0da30d15b = getdvarint(hashcat(@ "hash_4795d743464e3550", self.varianttag), self.var_fadb2dc0da30d15b);
  self.var_b1e4c672984d2c2d = getDvar(hashcat(@ "hash_66f7a80db137f8e9", self.varianttag), self.var_b1e4c672984d2c2d);
  self.var_a4c086caa1cbfd68 = getDvar(hashcat(@ "hash_1c069aa79535cca4", self.varianttag), self.var_a4c086caa1cbfd68);
  self.var_fadb2dc0da30d15b = getdvarint(@ "hash_463cdb91a204da2c", self.var_fadb2dc0da30d15b);
  self.var_6aeed8e33482dad8 = getdvarint(@ "hash_f2d8c31071af4dbc", self.var_6aeed8e33482dad8);
  self.var_2ad5d67cf23b589d = getdvarint(@ "hash_9587815608a3facd", self.var_2ad5d67cf23b589d);
  self.var_fadb2dc0da30d15b = float(self.var_fadb2dc0da30d15b);
  self.capture_radius_sq = squared(self.capture_radius);
  self.var_6cb93241e3f1c6fb = squared(self.var_c81a917552049716);
  self.var_d92ef581fc6402d = getdvarint(@ "hash_538068dd04d11f04", 6);
  safe = function_dbf9fc6567a8e762("saw_bongo_safecrack_safe_hackable", self.origin, self.angles);
  safe setscriptablepartstate(#"safecrack_body", #"usable_not_open");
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

  namespace_9085ae059032a84f::updateprogress(0, self, 1, {
    #players: undefined
  });
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(2, self);
  activity_participation::function_a45fd1c5cc774007(self);
  self.safe waittill(#"hash_612ec413cbf6474b");
  activity_instance_common::function_46135a69bddfec2c(self);
}

function private function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:xc5>"]));

  if(!isDefined(game["dialog"]["safecrack_" + variantname + "_start"])) {
    game["dialog"]["safecrack_" + variantname + "_start"] = data.var_a996cbdc20244121;
    game["dialog"]["safecrack_" + variantname + "_success"] = data.var_722663430868f18e;
    game["dialog"]["safecrack_key_pickup"] = data.var_d33e6d1b5b56ba9b;
    level.var_3ad32dfbcf662854 = data.var_236cf35e0473e6af;
  }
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

    var_c04533e67204c2c0[var_c04533e67204c2c0.size] = ent;
  }
}

function function_b6951414ed22ede7() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.safe waittill(#"hash_43cdb51b1dc1d25c");
  activity_instance_common::endactivity(self, 1);
}

function function_d404c26f779651cf(activity_succeeded) {
  self endon(#"instance_destroyed");

  if(activity_succeeded) {
    namespace_5c4d20478f7c27fb::function_381d1d8f56715c32(self.capturing_team, "activitiesCompleted");
  }
}

function function_9c6f46605e99b0ac() {
  self.safe.objective delete();
  self.safe freescriptable();
  self endon(#"instance_destroyed");
}

function function_1de7da81f6ea9b8c() {
  return self.safe.origin;
}

function function_e0f00b697069364a(var_8fb6571535ac1544) {}

function private function_48919b897287aff8(player) {
  if(self.safe.var_ce7f80160f36bede) {
    namespace_9085ae059032a84f::function_a0a94881bc380bbf(2, self, {
      #players: [player]
    });
    return;
  }

  if(player function_c0c880cebc454110()) {
    namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self, {
      #players: [player]
    });
    return;
  }

  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self, {
    #players: [player]
  });
}

function private function_e6e7ab1dfe07b679(player) {
  if(self.safe.var_ce7f80160f36bede) {
    namespace_9085ae059032a84f::function_a0a94881bc380bbf(2, self, {
      #players: teams::getteamdata(player.team, "players")
    });
    return;
  }

  if(player function_c0c880cebc454110()) {
    namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self, {
      #players: teams::getteamdata(player.team, "players")
    });
    return;
  }

  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self, {
    #players: teams::getteamdata(player.team, "players")
  });
}

function private function_ffa4bd8bd61f7dec() {
  if(self.safe.var_ce7f80160f36bede) {
    namespace_9085ae059032a84f::function_a0a94881bc380bbf(2, self, {});
  }
}

function private function_d7902a99156f281e(player) {
  switch (function_a9df07d08c8c8813(self.safe, player)) {
    case #"hash_f9ab7810749a7f66":
      return 0;
    case #"hash_952e6b6661bce78b":
      return 2;
    default:
      return 1;
  }
}

function function_c17622fe3216c0a4(safe, part, state, player) {
  if(level.Safecrack.var_f5e72b1c9ef8c4f2) {
    safe.zombie_attractor = zombie_attractor_manager::add_attractor({
      #origin: safe.origin, #safe: safe
    }, 1, safe.activity.var_c81a917552049716, 0, undefined, &function_6223ed24fb2ea728, 0);
  }
}

function function_f6ddcade348cfca9() {
  var_1be24234bf288e29 = function_bad1cc1b764d96be();

  if(!isDefined(var_1be24234bf288e29.var_e05fe85000437d0c) || int(var_1be24234bf288e29.var_e05fe85000437d0c) == 0) {
    return;
  }

  var_557bc1830d7ef7dd = "guard_enc_" + self.varianttag;
  self.var_24346738f0fdf761 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_557bc1830d7ef7dd, 1, 0, 1, 2);

  if(isDefined(self.var_24346738f0fdf761)) {
    function_1a9d724a960fa19d(self.var_24346738f0fdf761, self.region_difficulty, 1);
  }
}

function function_c4364df61c0f1d60() {
  activity_instance = self.activity;
  self.agents = [];
  encounterid = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(activity_instance.varianttag, 1, 0, 1, 2);

  if(isDefined(encounterid)) {
    function_1a9d724a960fa19d(encounterid, self.activity.region_difficulty, 1);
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
  if(safe.var_6a16d65744e61715.size > 0) {
    var_feab46e23b9f8a7d = utility::array_random(safe.var_6a16d65744e61715);
    self getenemyinfo(var_feab46e23b9f8a7d);
    self.favoriteenemy = var_feab46e23b9f8a7d;
    self forcethreatupdate();
  }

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
        print3d(self.origin + (0, 0, 100), "<dev string:xcc>", (1, 1, 1), 1, 2, 300, 1);
      }
    }
  }
}

function function_c4aeb6aca62ed73(requestid, userdata, wavenumber) {
  safe = userdata[0];

  if(safe.progress_percentage >= 0.25) {
    ai_spawn_director::function_baa5d26d8804d5da(requestid, &function_385e0606ab5605e4, [safe]);
    return true;
  }

  return false;
}

function function_b20b278b5e936d97() {
  if(level.Safecrack.enabledefenders) {
    thread function_c4364df61c0f1d60();
  }

  if(level.Safecrack.var_f5e72b1c9ef8c4f2) {
    self.zombie_attractor = zombie_attractor_manager::add_attractor({
      #origin: self.origin, #safe: self
    }, 1, self.activity.var_c81a917552049716, 0, undefined, &function_6223ed24fb2ea728, 0);
  }
}

function function_b81d9aee00d8f643() {
  if(level.Safecrack.var_f5e72b1c9ef8c4f2) {
    zombie_attractor_manager::remove_attractor(self.zombie_attractor);
  }
}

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

function function_beb844fa8f8659ba(player) {
  wait 4;
  player thread hud_message::showsplash("safecrack_revealed", undefined, undefined, undefined, 1, "splash_list_jup_ob");

  foreach(safe in level.safes) {
    if(distance2dsquared(safe.origin, player.origin) <= level.Safecrack.revealradiussq) {
      function_4df03c4205ddd701(safe);
    }
  }
}

function function_4df03c4205ddd701(safe) {
  safe.objective setscriptablepartstate(#"icon", #"shown");
}

function private function_dbf9fc6567a8e762(var_166e2583ea267253, origin, angles) {
  origin = function_fd8fc0e0d2300792(origin);
  angles = function_fd8fc0e0d2300792(angles);
  safe = spawnscriptable(var_166e2583ea267253, origin, angles);
  safe setscriptablepartstate(#"safecrack_body", "usable_not_open");
  safe.activity = self;
  interaction::function_2558ae94964fd952(safe, undefined, undefined, undefined, &function_598cc7a48af53f56, 1);
  safe.objective = spawn("script_model", safe.origin + anglesToForward(safe.angles) * 30);
  safe.objective.angles = safe.angles;
  safe.objective setModel("saw_bongo_safecrack_safe_hackable_objective");
  safe.objective setscriptablepartstate(#"icon", #"shown");
  utility::callsharedfunc(#"bongo", #"hash_ccf830b44797af61", safe.objective);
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
  safe thread function_d3073f9fbfbd38a(getdvarfloat(@ "hash_b1e5cf7cef064f84", 590.551), self.var_2ad5d67cf23b589d);
  var_e3149b5f4f3301c7 = getnoentvolumearray(self.varianttag, "targetname")[0];

  if(var_e3149b5f4f3301c7) {
    foreach(p in level.players) {
      if(ispointinvolume(p.origin, var_e3149b5f4f3301c7)) {
        activity_participation::function_bc67362dace4370c(self, p, p == player ? "PlayerJoinedInteract" : "PlayerJoinedProximity");
      }
    }
  }

  safe function_b20b278b5e936d97();
  level thread br_contract_manager::utilflare_shootflare(safe.origin, "dom");
  safe setscriptablepartstate(#"safecrack_body", "unusable_intro_drilling");
  safe.objective setscriptablepartstate(#"icon", #"shown_cracking");
  safe.capturingteam = player.team;
  namespace_e55955ff7520be97::function_674cca638cafcae3(teams::getteamdata(player.team, "players"), self, "ui_activity_scriptable_index", safe.index, -1);
  function_4c6cd4783450e543(safe.capturingteam);
  function_e6e7ab1dfe07b679(player);
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(1, self);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"Safecrack"][#"hash_7c60971242b15aa4"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    safe[[var_32dbca3143d9c4a5]](player, self);
  }

  safe notify(#"hash_612ec413cbf6474b");
  safe thread function_91fb77db771b0afd(self.var_fadb2dc0da30d15b);
  thread function_73718b456637a3c1(safe);
}

function function_4c6cd4783450e543(team) {
  foreach(player in teams::getteamdata(team, "players")) {
    level thread br_public::brleaderdialogplayer("safecrack_" + self.varianttag + "_start", player, 1, undefined, 2, undefined, self.var_8a5f3e13cb58e019.var_b38da3de526dca55);
  }
}

function function_72a1e44f90026ea0(player) {
  level thread br_public::brleaderdialogplayer("safecrack_" + self.varianttag + "_success", player, 1, undefined, 2, undefined, self.var_8a5f3e13cb58e019.var_11f87a6ededa3182);
}

function function_c4f138f91b506363(player) {
  level thread br_public::brleaderdialogplayer("safecrack_key_pickup", player, 1, undefined, 2, undefined, level.var_3ad32dfbcf662854);
}

function function_73718b456637a3c1(safe) {
  level endon(#"game_ended");
  self endon(#"instance_destroyed");
  start_time = gettime();
  end_time = start_time + self.var_6aeed8e33482dad8 * 1000;
  var_5624da5e9a14afa4 = "sat_ob_activity_safecrack_alarm_01";
  var_c33ffa1351d6e13d = self.safe.origin;
  var_dbd8bcbee8d0feea = (var_c33ffa1351d6e13d[0], var_c33ffa1351d6e13d[1], var_c33ffa1351d6e13d[2] + 100);
  duration = max(level.framedurationseconds, lookupsoundlength(var_5624da5e9a14afa4) / 1000);
  wait 1.5;

  while(gettime() < end_time) {
    playsoundatpos(var_dbd8bcbee8d0feea, var_5624da5e9a14afa4);
    wait duration;
  }
}

function private function_91fb77db771b0afd(var_4fb00ccb3d299051) {
  level endon(#"game_ended");
  self endon(#"hash_43cdb51b1dc1d25c");
  self.activity endon(#"instance_destroyed");
  self.progress_percentage = 0;
  var_d3de89249989197c = 0;
  var_e35d4f37e797fddd = getdvarint(@ "hash_c981058c67eb054c", 1);
  namespace_9085ae059032a84f::updateprogress(0, self.activity, 100);

  while(true) {
    if(isDefined(self.trigger) && !self.trigger.trigger_off) {
      if(var_e35d4f37e797fddd || self.var_6a16d65744e61715.size > 0) {
        var_d3de89249989197c = min(var_4fb00ccb3d299051, var_d3de89249989197c + level.framedurationseconds);
      } else if(self.activity.var_260c21764f5eeb65 && var_d3de89249989197c > 0) {
        var_d3de89249989197c = max(0, var_d3de89249989197c - level.framedurationseconds * 0.5);
      }

      self.progress_percentage = var_d3de89249989197c / var_4fb00ccb3d299051;
      namespace_9085ae059032a84f::updateprogress(int(self.progress_percentage * 100), self.activity);
      self function_70576dbab4f88e19("progress_percentage", self.progress_percentage);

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
  self.objective setscriptablepartstate(#"icon", #"hidden");
  self.objective calloutmarkerping::function_608710c894185549();
  function_b81d9aee00d8f643();
  self.trigger delete();
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"Safecrack"][#"hash_cc0191b67a6cf165"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](self.capturingteam, self.activity);
  }

  self notify(#"hash_43cdb51b1dc1d25c");
  sparams = spawnStruct();
  sparams.safe = self;

  foreach(player in teams::getteamdata(self.capturingteam, "players")) {
    self.activity function_72a1e44f90026ea0(player);
    player hud_message::showsplash("br_bongo_safecrack_complete");
  }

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
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"Safecrack"][#"hash_eda224ea644b260d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](player, self.activity);
    }

    level notify(#"hash_706fc05ab25bfa11");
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
  lootspawnpoint = self.origin + anglesToForward(self.angles) * 25;
  spawnoptions = common_item::function_65c7b093a7001815(lootspawnpoint + (0, 0, 20), self.angles);
  spawnoptions.var_8e48a889d5a11dee = 0;
  spawnoptions.var_cb3b9e54c815a592 = 1;
  spawnoptions.var_8934e0ace9b7d996 = 15;
  spawnoptions.var_8958d2ace9e03584 = 20;

  if(self.capturingteam) {
    spawnoptions.payload = [#"teamselect", self.capturingteam];
    spawnoptions.var_86e1dfe484f8411a = self.capturingteam;
  }

  var_b1e4c672984d2c2d = level.var_e59843fd7ff816d1 ? level.var_e59843fd7ff816d1 : self.activity.var_b1e4c672984d2c2d;
  var_d92ef581fc6402d = level.var_3849192d8ea84f19 ? level.var_3849192d8ea84f19 : self.activity.var_d92ef581fc6402d;
  common_item::function_38cde6a6acb68ea6(var_b1e4c672984d2c2d, var_d92ef581fc6402d, spawnoptions);

  foreach(player in self.var_6a16d65744e61715) {
    player callback::callback(#"lootcacheaddadditionalloot", {
      #cache: self
    });
  }
}

function private function_598cc7a48af53f56(usable, player) {
  switch (function_a9df07d08c8c8813(usable, player)) {
    case #"hash_7746a10b0d76f87c":
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    case #"hash_952e6b6661bce78b":
      return {
        #string: &"hash_bcc8ed9efa7d4f5", #type: "HINT_NOBUTTON"};
    case #"hash_f9ab7810749a7f66":
      return {
        #string: &"br_gametype_bongo/activity_safecracker_cannot_use_no_key", #type: "HINT_NOBUTTON"};
    case #"hash_6cf0fecd49dc6429":
      return {
        #string: &"sat_ob_activities/hack_the_safe", #type: "HINT_BUTTON"};
  }
}

function private function_a9df07d08c8c8813(usable, player) {
  if(usable.unlocked) {
    return "unlocked";
  }

  if(usable.var_ce7f80160f36bede) {
    return "unlocking";
  }

  if(!player function_a961747cd59716a3()) {
    return "no_key";
  }

  return "usable";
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

  if(player isreloading() || player isgestureplaying()) {
    return;
  }

  if(function_a9df07d08c8c8813(instance, player) != "usable") {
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
    self.var_3dc44afefc053b16[self.var_3dc44afefc053b16.size] = player;
  }

  var_fab006cdb4f6e516 = 1;

  if(!player || !self) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    player function_19ad86f3e0dcc98a();
    player thread pickups::playerplaygestureweaponanim("saw_ges_plyr_bongo_usb", 1.5);
    self.activity thread function_c999ec35984b9893(self, player);
  }
}

function function_bad1cc1b764d96be() {
  linked_structs = activity_instance_common::function_c78d8509d1f980d4(self);
  return function_389a4f515c2668d4(linked_structs, #targetname, self.varianttag);
}

function function_fd8fc0e0d2300792(vector) {
  if(!isvector(vector)) {
    assertmsg("<dev string:xe0>");
    return vector;
  }

  return (int(vector[0]), int(vector[1]), int(vector[2]));
}

function private function_d3073f9fbfbd38a(radius, duration) {
  function_c49c256040076efd(radius);
  self.activity utility::waittill_any_timeout(duration, "instance_destroyed");
  function_bb24de75db5e318a();
}

function private function_c49c256040076efd(radius) {
  height = radius;
  self.var_fe2943d566cb78a9 = spawn("noent_volume_trigger_radius", self.origin, 0, radius, height);
  self.var_fe2943d566cb78a9.radius = radius;
  self.var_fe2943d566cb78a9 thread function_e88430a9a404779();
  self.var_fe2943d566cb78a9 thread function_40fbab04d55d4f0();
  self.var_fe2943d566cb78a9 game_utility::questcircle_create("radarCircleEnemy", self.origin, radius);
  self.var_fe2943d566cb78a9 game_utility::questcircle_showtoall();
}

function private function_bb24de75db5e318a() {
  if(self.var_fe2943d566cb78a9) {
    self.var_fe2943d566cb78a9 game_utility::questcircle_delete();
    self.var_fe2943d566cb78a9 delete();
  }
}

function private function_40fbab04d55d4f0() {
  level endon(#"game_ended");
  self endon(#"death");
  period = getdvarfloat(@ "hash_d3a6985dc9c52134", 3);

  while(true) {
    wait period;
    self.var_6a16d65744e61715 = function_5713d46873b29625(self.var_6a16d65744e61715);
    uav_bigmap::function_ba754e08de8b60cf(self.var_6a16d65744e61715, period + 1);

    foreach(player in self.var_6a16d65744e61715) {
      player namespace_c43ccd41fe1b590b::ping();
    }

    foreach(var_2f097f5dd4ac8953 in utility::function_d6c8833c6628c415(self.origin, 1200, 500, 0)) {
      triggerportableradarpingteam(self.origin, var_2f097f5dd4ac8953, int(self.radius), 2000, 0, 0, -1, 0);
    }
  }
}

function private function_e88430a9a404779() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_6a16d65744e61715 = [];

  while(true) {
    self waittill(#"trigger", player);

    if(!isPlayer(player) || arraycontains(self.var_6a16d65744e61715, player)) {
      continue;
    }

    self.var_6a16d65744e61715[self.var_6a16d65744e61715.size] = player;
    childthread function_8f8f7346d42d61b8(player);
  }
}

function private function_8f8f7346d42d61b8(player) {
  while(isDefined(self) && isalive(player) && player istouching(self)) {
    wait 0.2;
  }

  self.var_6a16d65744e61715 = arrayremove(self.var_6a16d65744e61715, player);
}

function private scripted_item_can_use(params) {
  if(params.bundle.ref != "brloot_usb") {
    return true;
  }

  return !params.player function_a961747cd59716a3();
}

function private scripted_item_can_autouse(params) {
  if(params.bundle.ref != "brloot_usb") {
    return true;
  }

  return false;
}

function private function_59f98c7c985cae0a(params) {
  if(randomfloatrange(0, 1) < getdvarfloat(@ "hash_11bce16762073c02", 0)) {
    common_cache::function_a09e7cf5bad99b64(params.cache, [%"hash_6fa6f9389e567d3b"], 1);
  }
}

function function_67c95e5133aba77(params) {
  if(!isDefined(params.itembundle) || params.itembundle.ref != "brloot_usb") {
    return;
  }

  function_c4f138f91b506363(self);
  function_9a347c28670d888d();
}

function private function_2340b35c6216fbb3(params) {
  if(function_a961747cd59716a3()) {
    function_19ad86f3e0dcc98a();

    if(!level.var_6d454742ba233c0b) {
      spawnoptions = common_item::function_b5f9898fe07a29f9(self);
      common_item::function_325e28c0fb65c36a("brloot_usb", undefined, spawnoptions);
    }
  }
}

function function_a961747cd59716a3() {
  return self.var_e8ab75a13918b70e > 0;
}

function function_c0c880cebc454110() {
  return teams::function_b00ab7e503f33379(self.team, "activity_bongo_safecrack_has_key") && teams::getteamdata(self.team, "activity_bongo_safecrack_has_key");
}

function function_a3a9b542254518dc(var_a1ab1adcede50ac3) {
  teams::setteamdata(self.team, "activity_bongo_safecrack_has_key", var_a1ab1adcede50ac3);
}

function function_32b1665a06561d9f(showsplash) {
  self.var_e8ab75a13918b70e = 1;
  function_464b22db183175af();

  if(showsplash) {
    hud_message::showsplash("br_bongo_activity_safecrack_key_obtained");
  }
}

function private function_9a347c28670d888d() {
  self.var_e8ab75a13918b70e = 1;
  function_464b22db183175af();
  hud_message::showsplash("br_bongo_activity_safecrack_key_obtained");
}

function private function_19ad86f3e0dcc98a() {
  self.var_e8ab75a13918b70e = undefined;
  function_464b22db183175af();
}

function private function_7c93c77dcad98ca6(haskey) {
  oldvalue = self getclientomnvar("ui_bongo_safecrack_squad_has_key_status");
  squadindex = self.sessionuimemberindex;

  if(squadindex == -1) {
    squadindex = self.var_64f4581741c21af7;
  }

  newvalue = omnvar_utility::repackomnvar(squadindex, 1, oldvalue, haskey);
  teammates = teams::getteamdata(self.team, "players");

  foreach(teammate in teammates) {
    teammate setclientomnvar("ui_bongo_safecrack_squad_has_key_status", newvalue);
  }
}

function private function_464b22db183175af() {
  var_a1ab1adcede50ac3 = 0;

  foreach(teammate in teams::getteamdata(self.team, "players")) {
    if(teammate function_a961747cd59716a3()) {
      var_a1ab1adcede50ac3 = 1;
      break;
    }
  }

  function_a3a9b542254518dc(var_a1ab1adcede50ac3);

  foreach(var_2f2431330ba63cd4 in activity_participation::function_e8eabd79cc49540e(self, ["BONGO_SAFECRACK"])) {
    activity_instance = level.activities.instances[var_2f2431330ba63cd4.instanceid];
    activity_instance function_e6e7ab1dfe07b679(self);
  }

  self setclientomnvar("ui_bongo_safecrack_self_has_key", function_a961747cd59716a3());
  function_7c93c77dcad98ca6(function_a961747cd59716a3());

  foreach(teammate in teams::getteamdata(self.team, "players")) {
    teammate setclientomnvar("ui_bongo_safecrack_squad_has_key", var_a1ab1adcede50ac3);
  }
}

function private function_15c3b0e05cedcd17() {
  devgui::function_9082edeb5db93280("<dev string:x110>");
  devgui::function_eaac4ba4b3caf621("<dev string:x122>", @ "hash_e0bb32a9a7b2f71d");
  devgui::function_eaac4ba4b3caf621("<dev string:x136>", @ "hash_4f2cd88d61f31a05");
  devgui::function_eaac4ba4b3caf621("<dev string:x147>", @ "hash_7bba049efb029baa");
  devgui::function_eaac4ba4b3caf621("<dev string:x155>", @ "hash_3ec6799528b8c3a3");
  devgui::function_eaac4ba4b3caf621("<dev string:x16b>", @ "hash_e80ff5758ab695aa");
  devgui::function_eaac4ba4b3caf621("<dev string:x17d>", @ "hash_ecc9f2ec79830d8");
  devgui::function_eaac4ba4b3caf621("<dev string:x188>", @ "hash_3cf803c8fb8e7b16");
  devgui::function_eaac4ba4b3caf621("<dev string:x19f>", @ "hash_95bcb70ae8cbe4cf");
  devgui::function_eaac4ba4b3caf621("<dev string:x1b7>", @ "hash_1902f346336c9d19");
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
        iprintln("<dev string:x1cf>");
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
        iprintln("<dev string:x216>");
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
        iprintln("<dev string:x25b>");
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
  orientedbox(safe scriptablegetmidpoint(), 2 * function_decb653c5689e4ca("<dev string:x2aa>"), safe.angles, (1, 1, 1), 0, drawframeduration);
}

function function_b9daea4484ced277(safe, drawframeduration) {
  sphere(safe.origin, safe.activity.capture_radius, (0, 1, 0), 0, drawframeduration);
  sphere(safe.origin, safe.activity.var_c81a917552049716, (1, 1, 0), 0, drawframeduration);
}

function function_bce8bd380a53046(player) {
  level thread function_c17622fe3216c0a4(self, "<dev string:x2dd>", "<dev string:x2e2>", player);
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