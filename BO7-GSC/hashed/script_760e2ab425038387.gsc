/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_760e2ab425038387.gsc
**********************************************/

#using script_133b6867c5c8bcf0;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2399696a9d953451;
#using script_2a9058c1321cd25d;
#using scripts\mp\killstreaks\dawg_mp.gsc;
#using script_3865eabfc59f0765;
#using script_3e54bde0664cdff4;
#using script_4fa7e9e11630166c;
#using script_60cd1c57e94be8d7;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using script_6c127c3e52a25f42;
#using script_7671571f1806ec9f;
#using script_9880b9dc28bc25e;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\emp_debuff;
#using scripts\mp\loot\common_item;
#using scripts\mp\mp_agent;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\damage_utility;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_activity_vo_utility;
#using scripts\ob\ob_interactions_util;
#using scripts\ob\systems\ob_music;

#namespace namespace_380a66df1c2a3ae5;

function private autoexec __init__system__() {
  system::register(#"hash_2c27182ba6454b66", #"activity_common", &function_5d8464f944eb034, undefined);
}

function private function_5d8464f944eb034() {
  activity_common::registeractivitytype("REV_OB_ESCORT_DAWG", &function_c911bd25348d0444);
}

function function_c911bd25348d0444() {
  activity_common::function_944074f3079c1d4e("REV_OB_ESCORT_DAWG", 0, &function_2354daa808320255);
  activity_common::function_944074f3079c1d4e("REV_OB_ESCORT_DAWG", 1, &function_922e41a79dc455b1);
  activity_common::function_944074f3079c1d4e("REV_OB_ESCORT_DAWG", 2, &function_9facb3971f89c3a0);
  activity_common::function_944074f3079c1d4e("REV_OB_ESCORT_DAWG", 3, &function_7cecb16abd287a25);
  activity_common::function_944074f3079c1d4e("REV_OB_ESCORT_DAWG", 4, &function_b621ed14c1517f42);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_ESCORT_DAWG");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_ab1d969a0a428213, "REV_OB_ESCORT_DAWG");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_ESCORT_DAWG");
  activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &function_c7871b7129e9c0c8, "REV_OB_ESCORT_DAWG");
  utility::add_fx("vfx_sat_dawg_emp", "vfx_t10_gameplay_zm_ai_mimic_emp_pulse");
  scriptable::scriptable_addusedcallbackbypart("sat_ob_dawg_escort_crate", &function_6a37f5777ab5881e);
}

function function_2354daa808320255() {
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_91c91f4a631c481d = activityvariantdefinition;
  self.var_a88d035bffef9832 = utility::getStruct(self.varianttag, "targetname");
  self.var_f9a39cf846e53ddb = utility::getStruct(self.varianttag + "_ENDPOINT", "script_noteworthy");
  self.emptime = activityvariantdefinition.emptime;
  self.var_767c75e61c5f7e3a = activityvariantdefinition.var_767c75e61c5f7e3a;
  self.var_63aa9a9d78e50bad = activityvariantdefinition.escorthealth;
  self.script_noteworthy = self.var_a88d035bffef9832.script_noteworthy;
  self.var_24bfbee1af3220e3 = function_812eaa6df98fb88e();
  self.var_586ce1dd6fd5db3c = 0;
  self.var_4555610f800bc20b = ["karm", "mars"];
  self.var_7434362e69f8b46a = ["voss"];
  self.var_f9fba816b8964a2b = [];
  self.var_8ac4adf7bae6f45a = function_abfe0e7b6a340fb(self.var_24bfbee1af3220e3.origin);
  self.difficulty_region = self.var_8ac4adf7bae6f45a;
  namespace_b451b5202140ccde::function_3b7d5e996ba0c975(ob_activity_definition_utils::function_e55fda458ce2c4cc(self), self.playerparticipants);
  [self.interact_struct] = utility::getStructArray(self.varianttag, "script_noteworthy");
  thread function_681c8d0d5a495525();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_922e41a79dc455b1() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.crate = spawnscriptable("sat_ob_dawg_escort_crate", self.var_24bfbee1af3220e3.origin, self.var_24bfbee1af3220e3.angles);
  self.crate setscriptablepartstate(#"sat_ob_dawg_escort_crate", #"usable");
  self.crate.activity_instance = self;
  self.ambushradius = self.var_91c91f4a631c481d.ambushradius;
  self.floodradius = self.var_91c91f4a631c481d.floodradius;
  self.escorticon = self.var_91c91f4a631c481d.escorticon;
  function_9ada410d170fa5cd();
  function_171ff3a3a3ec4027();
  level namespace_bb51c84aaaa8188f::function_96d2da3192b28f8f(self, self.var_5f072080acaec094, [self]);
  namespace_261e6593c1f614bf::function_1ee77ed07dcad9b7(0, self.playerparticipants);
  namespace_261e6593c1f614bf::function_a706272b19d49be5(0, self.playerparticipants);
  ob_activity_vo_utility::function_639b0047db8aec67(self, "dawg_escort_brief");

  thread function_201b08c6cc41c43c();

  self.crate waittill(#"hash_6af72e8a662b680f");
  namespace_261e6593c1f614bf::function_a706272b19d49be5(1, self.playerparticipants);
  function_e3defe28050bed90();
  self.crate setscriptablepartstate(#"sat_ob_dawg_escort_crate", #"hide", 0);
  wait 1.29;
  function_18f7e78713b34d1c();
  thread function_44721e237619ae40();
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function function_ab1d969a0a428213(var_8fb6571535ac1544) {
  if(self.playerparticipants.size > 0) {
    foreach(player in var_8fb6571535ac1544.playerlist) {
      if(arraycontains(self.playerparticipants, player) && !self.var_586ce1dd6fd5db3c) {
        ob_activity_vo_utility::function_639b0047db8aec67(self, "dawg_escort_near");
        self.var_586ce1dd6fd5db3c = 1;
        break;
      }
    }
  }
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}

function function_c7871b7129e9c0c8(var_8fb6571535ac1544) {}

function function_245f28dd559fdaf8() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
}

function function_27e324e81537eb44(player) {
  player endon(#"disconnect");
  self disablescriptableplayeruse(player);
  var_fab006cdb4f6e516 = ob_interactions_util::function_c7b5806740384a61("earpiece_press_sat_ob", player, self.activity_instance.var_5f072080acaec094.var_2e202280347d2700, undefined, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  if(!arraycontains(self.activity_instance.playerparticipants, player)) {
    return;
  }

  self enablescriptableplayeruse(player);

  if(var_fab006cdb4f6e516) {
    self notify(#"hash_6af72e8a662b680f");
    ob_activity_vo_utility::function_639b0047db8aec67(self.activity_instance, "dawg_escort_hack");
  }
}

function private function_6a37f5777ab5881e(instance, part, state, player, bautouse, usestring) {
  activity_instance = instance.activity_instance;
  var_a8839a94f36d1f2e = isPlayer(player) && isalive(player) && !player.inlaststand && !player isreloading() && !player isgestureplaying();

  if(!activity_instance || !var_a8839a94f36d1f2e) {
    return;
  }

  instance thread function_27e324e81537eb44(player);
}

function function_171ff3a3a3ec4027() {
  v_ground = self.var_24bfbee1af3220e3.origin;
  var_9573911a6f37ae5d = utility::array_random(self.var_91c91f4a631c481d.initialencounter);
  encounter_name = "ai_encounter:" + var_9573911a6f37ae5d.encounter;
  request_id = namespace_76de21d55cf80789::function_eb8506829193f5eb(encounter_name, v_ground, 350, 1, 0, 1, 2);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(request_id, &function_c7d6076ee5428ed9, self);

  function_1a9d724a960fa19d(request_id, self.var_8ac4adf7bae6f45a, 1);
}

function function_c7d6076ee5428ed9(request_id, activity_instance) {
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  level endon(#"game_ended");
  var_41f9287c4987add7 = function_9b649316adcccbaa(request_id);

  foreach(agent in var_41f9287c4987add7.ai) {
    thread ai_spawn_director::_wander(agent, agent.goalradius, 0, agent.goalpos);
  }
}

function function_4298a9dce382898c() {
  spawndata = spawnStruct();
  spawndata.angles = self.var_24bfbee1af3220e3.angles;
  spawndata.team = self.playerparticipants[0].team;
  spawndata.origin = self.var_24bfbee1af3220e3.origin;

  if(self.var_a88d035bffef9832.script_noteworthy == self.script_noteworthy) {
    var_5f072080acaec094 = mp_agent::spawnnewagentaitype("sat_dawg_sm", spawndata.origin, spawndata.angles, spawndata.team);
    owner = utility::spawn_tag_origin(var_5f072080acaec094.origin, var_5f072080acaec094.angles);
    owner.team = var_5f072080acaec094.team;
    var_5f072080acaec094.var_c940c352da6770aa = owner;
    var_5f072080acaec094.owner = owner;
    var_5f072080acaec094.activity_instance = self;
    var_5f072080acaec094.dontattackme = 0;
    var_5f072080acaec094.var_24954f14e27b448d = 0;

    if(!isDefined(var_5f072080acaec094.var_3a7095e5757e95a4)) {
      var_5f072080acaec094.var_3a7095e5757e95a4 = 0;
    }

    var_5f072080acaec094.var_51facf23c1a1e4a8 = 1;
    var_5f072080acaec094.var_c3c4d711e69d5ab9 = 1;
    var_5f072080acaec094 ai::magic_bullet_shield();
    var_5f072080acaec094 ai::set_ignoreme(1);
  }

  return var_5f072080acaec094;
}

function function_812eaa6df98fb88e() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_b21d4e5d264a0db0 = utility::getStruct(self.varianttag + "_PATH_START", "targetname");
  assert(isDefined(var_b21d4e5d264a0db0), "<dev string:x24>");
  return var_b21d4e5d264a0db0;
}

function function_9ada410d170fa5cd() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_5f072080acaec094 = function_4298a9dce382898c();
  self.var_5f072080acaec094.var_2e202280347d2700 = self.var_91c91f4a631c481d.hackduration;
  wait 0.1;
  self.var_5f072080acaec094 dawg_mp::function_4f88815c617846a2(self.var_5f072080acaec094.origin);
  self.var_5f072080acaec094 waittill(#"hash_5a6f382453f6263c");
  self.var_5f072080acaec094 namespace_98d7cf583afd0f05::function_c9779b57c42e7d09();
  self.var_5f072080acaec094.script_pushable_by_ai = 0;
  self.var_5f072080acaec094.script_pushable = 0;
  self.var_5f072080acaec094.turret namespace_c6337df6cf91886::function_d9ca94ef39061c53();
  self notify(#"crate_spawned");
}

function function_18f7e78713b34d1c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!self.var_5f072080acaec094) {
    activity_instance_common::endactivity(self, 0);
  }

  self.var_5f072080acaec094 ai::stop_magic_bullet_shield();
  self.var_5f072080acaec094 ai::set_ignoreme(0);
  self.var_5f072080acaec094.owner.team = self.var_5f072080acaec094.team;
  self.var_5f072080acaec094 thread namespace_c6337df6cf91886::function_a75141665eb9c25d(self.var_5f072080acaec094.owner);
  self.var_5f072080acaec094 thread function_263c4d59ecf50132();
  self.var_5f072080acaec094 dawg::function_8f769ad7e90f97e2(self.var_5f072080acaec094.origin);
  self.var_5f072080acaec094 emp_debuff::set_apply_emp_callback(&function_6370ac38d5ee2ad8);
  emp_debuff::add_emp_ent(self.var_5f072080acaec094);
  self.var_5f072080acaec094 emp_debuff::set_clear_emp_callback(&function_2fa2fb155fd9df11);
  self.var_5f072080acaec094 function_13c4c8bd7c188278(self);
  thread function_245f28dd559fdaf8();
  objidpoolmanager::update_objective_onentity(self.var_8029d4363972e15, self.var_5f072080acaec094);
  objidpoolmanager::update_objective_setzoffset(self.var_8029d4363972e15, 48);
  self.var_5f072080acaec094 thread function_de8901646f7830e8(self);
  self.var_5f072080acaec094 thread function_29bdeded5290455e(self);
  self.var_5f072080acaec094 thread function_7484a3cb39e90254(self);
  thread function_8d549e3dc586dc26();
  thread function_15f5fed54a0bf86e();
  thread function_f595878bf987bb03();
  thread function_adeb34efec915f62();
}

function private function_e3defe28050bed90() {
  namespace_261e6593c1f614bf::function_d84701041f6f95c2(1, 100, 100, self.playerparticipants);
}

function function_6370ac38d5ee2ad8(data) {
  utility::function_32b24db3127bff40("emp", "on");
  dawg_mp::function_4f88815c617846a2(self.origin);
  self.script_pushable_by_ai = 0;
  self.script_pushable = 0;
  self.isemp = 1;
  self.var_3a7095e5757e95a4++;
  self notify(#"hash_af3e51a0ee7648b9");
  self.activity_instance thread function_1840a5743edf0233(self.activity_instance, self);
}

function function_2fa2fb155fd9df11(data) {
  utility::function_32b24db3127bff40("emp", "off");
  self.isemp = 0;
  function_263c4d59ecf50132();
  self notify(#"hash_41a78a825475c413");
  self notify(#"hash_c9a2812bc9126f11");
  self.activity_instance thread function_4268b23dcfe77122(self.activity_instance, self);
}

function function_f595878bf987bb03() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_5f072080acaec094 endon(#"death");
  var_f9665e48d9bd2cd2 = self.var_5f072080acaec094.health;
  var_ec28a57642acf449 = 0;

  for(var_d1614750c98627d4 = 0; isDefined(self.var_5f072080acaec094); var_d1614750c98627d4 = 1) {
    self.var_5f072080acaec094 waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon, origin, angles, normal, einflictor, eventid);

    if(isPlayer(eattacker) && isDefined(idamage)) {
      self.var_5f072080acaec094.health += idamage;
    } else {
      function_10d25060ab2c82ee(self.var_5f072080acaec094.health, var_f9665e48d9bd2cd2);
    }

    if(self.var_5f072080acaec094.health / var_f9665e48d9bd2cd2 <= 0.75 && !var_ec28a57642acf449) {
      ob_activity_vo_utility::function_639b0047db8aec67(self, "dawg_escort_initial");
      var_ec28a57642acf449 = 1;
    }

    if(self.var_5f072080acaec094.health / var_f9665e48d9bd2cd2 <= 0.25 && !var_d1614750c98627d4) {
      ob_activity_vo_utility::function_639b0047db8aec67(self, "dawg_escort_damage");
    }
  }
}

function private function_10d25060ab2c82ee(currentvalue, totalvalue) {
  percentagecomplete = currentvalue / totalvalue * 100;
  var_4168e1b0a662402e = clamp(percentagecomplete, 0, 100);
  var_4168e1b0a662402e = int(var_4168e1b0a662402e);
  namespace_261e6593c1f614bf::function_d84701041f6f95c2(1, var_4168e1b0a662402e, 100, self.playerparticipants);
}

function function_adeb34efec915f62() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_5f072080acaec094 endon(#"hash_7c49c04f698d7df3");
  self.var_5f072080acaec094 waittill(#"death");
  self.var_5f072080acaec094.was_killed = 1;

  if(isDefined(self.extractheli)) {
    self.extractheli.readytoleave = 1;
    self.extractheli notify(#"hash_8182ff35fd9e24b8");
  }

  thread function_d95fccdb9bdc92e3();
  self.var_5f072080acaec094.var_762b5d61c5ae33f = 0;
  function_4b124d6341ed2410(0);
}

function function_8d549e3dc586dc26() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_5f072080acaec094 endon(#"death");
  self endon(#"hash_7c49c04f698d7df3");
  self.var_5f072080acaec094.progress = 0;

  while(isDefined(self.var_5f072080acaec094)) {
    self.var_5f072080acaec094 waittill(#"hash_af3e51a0ee7648b9");
    thread function_64bcfad0d8736bbd(self.var_91c91f4a631c481d.floodencounters);
    self.var_5f072080acaec094 thread function_bc315954282643b0(self);
  }
}

function private function_bc315954282643b0(activity_instance) {
  switch (self.progress) {
    case 0:
      function_f076876ffd28e1bc(1, activity_instance, activity_instance.emptime);
      break;
    case 1:
      function_f076876ffd28e1bc(2, activity_instance, activity_instance.emptime);
      break;
    default:
      function_f076876ffd28e1bc(3, activity_instance, activity_instance.emptime);
      break;
  }
}

function function_13c4c8bd7c188278(activity_instance) {
  self.team = level.players[0].team;
  self.health = activity_instance.var_91c91f4a631c481d.escorthealth;
  self.proximity = activity_instance.var_91c91f4a631c481d.escortproximity;
  self.var_3bb0374538ea05f1 = activity_instance.var_91c91f4a631c481d.escortattractor;
  self.ambushradius = activity_instance.var_91c91f4a631c481d.ambushradius;
  self.var_6d824e372c2d0f82 = activity_instance.var_91c91f4a631c481d.ambushdistance;
  self.var_9c90b44623c67010 = activity_instance.var_91c91f4a631c481d.var_9c90b44623c67010;
  self.var_12fc8733391936a = activity_instance.var_91c91f4a631c481d.var_5d25d56e2e917a8e;
  self.var_3f08e84eb3f2a2fc = activity_instance.var_91c91f4a631c481d.defendencounter;
  self.floodencounters = activity_instance.var_91c91f4a631c481d.floodencounters;
  self.defendduration = activity_instance.var_91c91f4a631c481d.defendduration;
  self setCanDamage(1);
  self.attractor = zombie_attractor_manager::add_attractor(self, 1, self.var_3bb0374538ea05f1, 1, undefined, &function_39a00a445d5be416);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(self.attractor, 90);
}

function function_de8901646f7830e8(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"reached_end_node");
  self.currentnode = activity_instance.var_24bfbee1af3220e3;
  self.nextnode = utility::getStruct(self.currentnode.target, "targetname");
  dawg::function_8f769ad7e90f97e2(self.nextnode.origin);
  function_263c4d59ecf50132();

  while(true) {
    if(self.var_6dab35a4bddd36f) {
      utility::waittill_notify_or_timeout("petting_finished", 10);
      function_263c4d59ecf50132();
      dawg::function_8f769ad7e90f97e2(self.currentnode.origin);
    }

    if(function_dd494d90ee4fbd8(self.nextnode)) {
      self.currentnode = self.nextnode;
      self.nextnode = undefined;

      if(self.currentnode.script_noteworthy == "ambush") {
        self notify(#"ambush");
        self waittill(#"hash_41a78a825475c413");
      }

      if(isDefined(self.currentnode.target)) {
        self.nextnode = utility::getStruct(self.currentnode.target, "targetname");
      } else {
        self notify(#"reached_end_node");
        break;
      }
    }

    if(!function_16beed18c044684b(self, activity_instance)) {
      activity_instance function_4b124d6341ed2410(0);
    }

    dawg::function_8f769ad7e90f97e2(self.nextnode.origin);
    wait 0.1;
  }
}

function function_dd494d90ee4fbd8(node) {
  var_aa2a31b62fda4aee = squared(48);
  dist = distancesquared(node.origin, self.origin);

  if(isDefined(node.origin) && distancesquared(node.origin, self.origin) <= var_aa2a31b62fda4aee) {
    return 1;
  }

  return 0;
}

function function_16beed18c044684b(dawg, activity_instance) {
  if(isDefined(activity_instance.playerparticipants)) {
    player = function_47c86977a18df38b(activity_instance.playerparticipants, dawg.origin, 4000);
  }

  if(player) {
    return 1;
  }

  return 0;
}

function function_263c4d59ecf50132() {
  if(self.var_b566b2d61a12539d) {
    self.var_b566b2d61a12539d delete();
  }

  asmstate = self asmgetcurrentstate(self.asmname);

  if(asmstate == "sentry_mode_in" || asmstate == "sentry_mode") {
    asm::function_7256f5ba459c840b("sentry_mode_out");
  }

  self.script_pushable_by_ai = 1;
  self.script_pushable = 1;
  self.turret namespace_c6337df6cf91886::function_609516267ed6c6b3();
  dawg_mp::function_5fb9cbb29986580b();
}

function private function_b6a0345f45205c47(radius) {
  position = self.origin;
  var_33707f5992b255f = emp_debuff::empdebuff_get_emp_ents(position, radius);
  players = getplayersinradius(position, radius);
  var_72a25bddcd8c5091 = makeweapon("emp_pulse_mp");
  var_33707f5992b255f = arraycombineunique(var_33707f5992b255f, players);

  foreach(ent in var_33707f5992b255f) {
    data = damage_utility::packdamagedata(self, ent, 1, var_72a25bddcd8c5091);
    isvehicle = ent vehicle::is_vehicle();

    if(isPlayer(ent)) {
      ent thread function_cc03a993b2c8005f(self.activity_instance.var_767c75e61c5f7e3a);
      continue;
    }

    if(isvehicle) {
      ent thread emp_debuff::function_1fdeda386a85c7c7(data, self.activity_instance.emptime);
      continue;
    }

    ent thread emp_debuff::function_1fdeda386a85c7c7(data, self.activity_instance.emptime);
  }

  playFX(utility::getfx("vfx_sat_dawg_emp"), position);
  self playSound("evt_dawg_emp_blast");
}

function private function_cc03a993b2c8005f(duration_seconds) {
  self endon(#"disconnect");
  emp_debuff::play_emp_scramble(1);
  utility::waittill_any_timeout(duration_seconds, "emp_removed");
  emp_debuff::stop_emp_scramble(1);
}

function function_29bdeded5290455e(activity_instance) {
  self endon(#"death");
  self endon(#"reached_end_node");
  var_a24b06ee08924b7e = squared(self.proximity);
  self.var_360c826d1d29e4c2 = 0;

  while(true) {
    self.var_b8435a51b409632 = 0;
    self.n_players = 0;
    a_players = activity_instance.playerparticipants;

    foreach(player in a_players) {
      if(isDefined(player) && isDefined(self) && distancesquared(self.origin, player.origin) <= var_a24b06ee08924b7e) {
        self.var_b8435a51b409632 = 1;
        self.n_players++;
      }
    }

    n_players = self.n_players - 1;
    n_players = clamp(n_players, 0, 3);
    wait 0.5;

    if(!self.var_b8435a51b409632) {
      self notify(#"hash_de8b864ac79b2aa4");
    } else {
      self notify(#"escorts");
    }

    if(self.var_b8435a51b409632) {
      function_916b594a53954bd0();
      continue;
    }

    function_1e482882625797fb();
  }
}

function function_44721e237619ae40() {
  level endon(#"game_ended");
  self.var_5f072080acaec094 endon(#"death");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_5f072080acaec094 waittill(#"reached_end_node");
  self.var_5f072080acaec094 dawg_mp::function_4f88815c617846a2(self.var_5f072080acaec094.origin);
  self.var_5f072080acaec094.var_27837368653bd98f = 1;
  self.var_5f072080acaec094.isemp = undefined;
  thread function_64bcfad0d8736bbd(self.var_5f072080acaec094.var_3f08e84eb3f2a2fc);
  ob_activity_vo_utility::function_639b0047db8aec67(self, "dawg_escort_extraction");
  wait self.var_5f072080acaec094.defendduration;
  self.var_5f072080acaec094.var_27837368653bd98f = 1;
  self.extractheli = self.var_5f072080acaec094 namespace_2fa0d8ac31fa2ddc::function_96b46bf7cb30b361(self.var_f9a39cf846e53ddb.origin, (360, 0, 40));
  var_edd52247474c7dab = 1;
  ob_activity_vo_utility::function_639b0047db8aec67(self, "dawg_escort_acknowledge");
  self.extractheli waittill(#"hash_445aecff08b3dadd");
  waitframe();
  self.var_5f072080acaec094 ai::magic_bullet_shield();
  self.extractheli.var_74fe0a6af34b1b08 = spawn("script_model", self.extractheli.crate.origin);
  self.extractheli.var_74fe0a6af34b1b08 linkTo(self.extractheli.crate, "tag_origin", (0, 0, -34.5366), (0, 0, 0));
  self.var_5f072080acaec094 linkTo(self.extractheli.var_74fe0a6af34b1b08);
  self.var_5f072080acaec094 playSound("evt_vtol_dawg_magnet");
  self.extractheli.readytoleave = 1;
  self.extractheli notify(#"hash_8182ff35fd9e24b8");
  self notify(#"hash_7c49c04f698d7df3");
}

function function_15f5fed54a0bf86e() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_5f072080acaec094 endon(#"death");
  self waittill(#"hash_7c49c04f698d7df3");
  zombie_attractor_manager::remove_attractor(self.var_5f072080acaec094.attractor);

  foreach(agent in self.var_f9fba816b8964a2b) {
    if(isalive(agent)) {
      agent function_fa32376aaa88a7a2(self.var_f9a39cf846e53ddb.origin, 500);
      agent setgoalpos(self.var_f9a39cf846e53ddb.origin);
      agent.favoriteenemy = undefined;
    }
  }

  function_4b124d6341ed2410(1);
}

function function_916b594a53954bd0() {
  self endon(#"death");

  if(self.var_360c826d1d29e4c2 == 0) {
    return;
  }

  var_e39ff8783acd10ed = anglesToForward(self.angles);
  var_a3f49416f6729b62 = anglestoright(self.angles);
  var_58e6c143f3e3a9f5 = [];
  var_d5dd98c9e922388 = function_ba3240fc1225d3d7(36, -90, var_e39ff8783acd10ed, var_a3f49416f6729b62);
  var_58e6c143f3e3a9f5 = arraycombineunique(var_58e6c143f3e3a9f5, [var_d5dd98c9e922388]);
  var_d5dd98c9e922388 = function_ba3240fc1225d3d7(36, 90, var_e39ff8783acd10ed, var_a3f49416f6729b62);
  var_58e6c143f3e3a9f5 = arraycombineunique(var_58e6c143f3e3a9f5, [var_d5dd98c9e922388]);
  var_d5dd98c9e922388 = function_ba3240fc1225d3d7(-24, -90, var_e39ff8783acd10ed, var_a3f49416f6729b62);
  var_58e6c143f3e3a9f5 = arraycombineunique(var_58e6c143f3e3a9f5, [var_d5dd98c9e922388]);
  var_d5dd98c9e922388 = function_ba3240fc1225d3d7(-24, 90, var_e39ff8783acd10ed, var_a3f49416f6729b62);
  var_58e6c143f3e3a9f5 = arraycombineunique(var_58e6c143f3e3a9f5, [var_d5dd98c9e922388]);
  var_d5dd98c9e922388 = function_ba3240fc1225d3d7(-72, -90, var_e39ff8783acd10ed, var_a3f49416f6729b62);
  var_58e6c143f3e3a9f5 = arraycombineunique(var_58e6c143f3e3a9f5, [var_d5dd98c9e922388]);
  var_d5dd98c9e922388 = function_ba3240fc1225d3d7(-72, 90, var_e39ff8783acd10ed, var_a3f49416f6729b62);
  var_58e6c143f3e3a9f5 = arraycombineunique(var_58e6c143f3e3a9f5, [var_d5dd98c9e922388]);
  zombie_attractor_manager::function_a46b4b348405aec3(self.attractor, var_58e6c143f3e3a9f5);
  self.var_360c826d1d29e4c2 = 0;
}

function function_1e482882625797fb() {
  self endon(#"death");

  if(self.var_360c826d1d29e4c2 == 1) {
    return;
  }

  var_67455a9af25f27ef = [];
  zombie_attractor_manager::function_a46b4b348405aec3(self.attractor, var_67455a9af25f27ef);
  self.var_360c826d1d29e4c2 = 1;
}

function function_ba3240fc1225d3d7(xoffset, yoffset, anglesforward, var_1491040de9cd6754) {
  var_bdcff01de571564d = spawnStruct();
  var_bdcff01de571564d.origin = self.origin + anglesforward * xoffset + var_1491040de9cd6754 * yoffset;
  return var_bdcff01de571564d;
}

function function_39a00a445d5be416(attractor, zombie) {
  if(isDefined(zombie.var_bd22ba6c600a23a3)) {
    return 0;
  }

  if(isDefined(level.players)) {
    player = function_47c86977a18df38b(level.players, zombie.origin, 3500);

    if(isDefined(player) && distance2dsquared(zombie.origin, player.origin) < distance2dsquared(zombie.origin, attractor.source.origin)) {
      return 0;
    }
  }

  if(isalive(zombie) && isDefined(attractor)) {
    return 1;
  }
}

function private function_f076876ffd28e1bc(spawncount, activity_instance, f_time) {
  self endon(#"death");
  spawns = 0;
  var_9573911a6f37ae5d = utility::array_random(self.var_12fc8733391936a);
  var_15f5536ed05dd399 = function_8edce56318b85be7();
  assert(isDefined(var_15f5536ed05dd399), "<dev string:x93>");
  encounter_name = "ai_encounter:" + var_9573911a6f37ae5d.encounter;
  var_5662da626ac6bfe7 = self.ambushradius;
  timer = f_time / spawncount;
  var_3be1ca7bcec4e79a = clamp(timer, 5, 15);

  while(true) {
    if(isDefined(var_15f5536ed05dd399)) {
      var_15f5536ed05dd399 = utility::array_randomize(var_15f5536ed05dd399);
      v_ground = var_15f5536ed05dd399[0].origin;
      request_id = activity_instance namespace_76de21d55cf80789::function_eb8506829193f5eb(encounter_name, v_ground, var_5662da626ac6bfe7, 1, 0, 1, 2);

      function_1a9d724a960fa19d(request_id, activity_instance.var_8ac4adf7bae6f45a, 1);

      spawns++;

      if(spawns >= spawncount) {
        break;
      }
    }

    wait var_3be1ca7bcec4e79a;
  }
}

function function_64bcfad0d8736bbd(var_a501349ca2498cf8) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_5f072080acaec094 endon(#"death");
  var_5662da626ac6bfe7 = self.floodradius;
  var_9573911a6f37ae5d = utility::array_random(var_a501349ca2498cf8);
  encounter_name = "ai_encounter:" + var_9573911a6f37ae5d.floodencounter;
  request_id = namespace_76de21d55cf80789::function_eb8506829193f5eb(encounter_name, self.var_5f072080acaec094.origin, var_5662da626ac6bfe7, 1, 0, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_8b88ea127d8976f5, self);

  function_1a9d724a960fa19d(request_id, self.var_8ac4adf7bae6f45a, 1);

  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(request_id, &function_9a187520dbab3065, undefined);
  namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_c7f93fe30f897dde, self.var_5f072080acaec094);
}

function function_8b88ea127d8976f5(requestid, userdata, agent, data) {
  agent endon(#"death");

  if(agent.type != "zombie") {
    activity_instance = userdata;
    agent setgoalentity(activity_instance.var_5f072080acaec094);
    agent.goalradius = 500;
    agent setstealthstate("combat");
    agent.favoriteenemy = activity_instance.var_5f072080acaec094;
    agent function_fa32376aaa88a7a2(activity_instance.var_5f072080acaec094.origin, 1500);
    activity_instance.var_f9fba816b8964a2b[activity_instance.var_f9fba816b8964a2b.size] = agent;
  }
}

function function_9a187520dbab3065(requestid, userdata) {
  return true;
}

function function_c7f93fe30f897dde(requestid, userdata) {
  if(isDefined(userdata.isemp)) {
    return !userdata.isemp;
  }

  if(isDefined(userdata.var_27837368653bd98f)) {
    return !userdata.var_27837368653bd98f;
  }

  return true;
}

function function_7484a3cb39e90254(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"reached_end_node");
  self endon(#"death");

  while(true) {
    self waittill(#"ambush");
    thread function_b6a0345f45205c47(self.ambushradius);
  }
}

function function_12329ab85e848612() {
  self endon(#"death");
  var_167a2e75159f99e2 = self.currentnode;
  v_ground = undefined;

  if(isDefined(var_167a2e75159f99e2)) {
    v_forward = vectorNormalize(anglesToForward(var_167a2e75159f99e2.angles)) * self.var_6d824e372c2d0f82 + var_167a2e75159f99e2.origin;
  } else {
    v_forward = vectorNormalize(anglesToForward(self.angles)) * self.var_6d824e372c2d0f82 + self.origin;
  }

  if(isDefined(v_forward)) {
    v_ground = utility::groundpos(v_forward);
  }

  if(!isDefined(v_ground)) {
    if(isDefined(self.nextnode)) {
      v_ground = self.nextnode.origin;
    } else {
      v_ground = self.origin;
    }
  }

  return v_ground;
}

function function_8edce56318b85be7() {
  self endon(#"death");
  var_167a2e75159f99e2 = self.currentnode;
  var_bf44921702499eb4 = undefined;

  if(isDefined(var_167a2e75159f99e2.target2)) {
    var_15f5536ed05dd399 = utility::getStructArray(var_167a2e75159f99e2.target2, "targetname");
  } else {
    return;
  }

  if(isDefined(var_15f5536ed05dd399)) {
    return var_15f5536ed05dd399;
  }
}

function function_b621ed14c1517f42() {
  centerpoint = undefined;

  if(isDefined(self.var_5f072080acaec094)) {
    centerpoint = self.var_5f072080acaec094.origin + (0, 0, 48);
  }

  return centerpoint;
}

function function_4b124d6341ed2410(success) {
  if(!success) {
    ob_activity_vo_utility::function_639b0047db8aec67(self, "dawg_escort_fail");
  } else {
    spawn_options = common_item::function_65c7b093a7001815(self.var_5f072080acaec094.origin);
    var_c7c306b169cf129b = common_item::function_38cde6a6acb68ea6(%"hash_4949f0b4e60d6342", 1, spawn_options);
    ob_activity_vo_utility::function_639b0047db8aec67(self, "dawg_escort_success");

    foreach(player in self.playerparticipants) {
      if(namespace_299913de46d0a77::function_33ba444e74651c68(player, #"libra_complete")) {
        thread ob_activity_vo_utility::function_5e9786e501cd7383(self, "dawg_escort_success", [player]);
      }
    }
  }

  self.var_5f072080acaec094.extracting = success;
  activity_instance_common::endactivity(self, success);
}

function function_7cecb16abd287a25() {
  level namespace_bb51c84aaaa8188f::function_be4c0727a998b18b(self);
  self.var_1cafc1131d0246cb = 1;
  function_d95fccdb9bdc92e3();

  if(isDefined(self.var_5f072080acaec094)) {
    if(self.var_5f072080acaec094.magic_bullet_shield) {
      self.var_5f072080acaec094 ai::stop_magic_bullet_shield();
    }

    if(!self.var_5f072080acaec094.extracting) {
      self.var_5f072080acaec094 kill();
    }
  }
}

function private function_d95fccdb9bdc92e3() {
  if(isDefined(self.crate)) {
    self.crate setscriptablepartstate(#"sat_ob_dawg_escort_crate", #"hide");
    self.crate freescriptable();
  }

  if(isDefined(self.var_5f072080acaec094)) {
    if(isDefined(self.var_5f072080acaec094.attractor)) {
      zombie_attractor_manager::remove_attractor(self.var_5f072080acaec094.attractor);
    }
  }

  if(!isDefined(self.var_5f072080acaec094)) {
    if(isDefined(self.extractheli)) {
      self.extractheli.readytoleave = 1;
      self.extractheli notify(#"hash_8182ff35fd9e24b8");
    }
  }
}

function function_9facb3971f89c3a0() {
  level namespace_bb51c84aaaa8188f::function_be4c0727a998b18b(self);
}

function function_681c8d0d5a495525() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self waittill(#"crate_spawned");
  waitframe();
  self.var_8029d4363972e15 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_dawg_walk_marker", 0, 1);
  objidpoolmanager::update_objective_position(self.var_8029d4363972e15, self.crate.origin + (0, 0, 48));
}

function private function_abfe0e7b6a340fb(location) {
  var_3b4655667fa64086 = region_difficulty_manager::function_e95a73996d4d3229(location);

  if(var_3b4655667fa64086 == "difficulty_undefined") {
    var_3b4655667fa64086 = getDvar(@ "hash_b1c2f60cf246f369", "difficulty_easy");
  }

  return var_3b4655667fa64086;
}

function private function_1840a5743edf0233(activity_instance, dawg) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level endon(#"game_ended");
  dawg endon(#"death");
  wait 1;

  if(dawg.var_3a7095e5757e95a4 == 1) {
    ob_activity_vo_utility::function_639b0047db8aec67(activity_instance, "dawg_escort_emp_1");
    return;
  }

  ob_activity_vo_utility::function_639b0047db8aec67(activity_instance, "dawg_escort_emp_2");
}

function private function_4268b23dcfe77122(activity_instance, dawg) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level endon(#"game_ended");
  dawg endon(#"death");
  wait 1.5;

  if(self.var_3a7095e5757e95a4 == 1) {
    ob_activity_vo_utility::function_639b0047db8aec67(activity_instance, "dawg_escort_reactivate_1");
    return;
  }

  ob_activity_vo_utility::function_639b0047db8aec67(activity_instance, "dawg_escort_reactivate_2");
}

function function_201b08c6cc41c43c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_5f072080acaec094 endon(#"death");
  setdvarifuninitialized(@ "hash_aee5cbde50a879d3", 0);

  while(true) {
    var_5f031ee51e5a5657 = getdvarint(@ "hash_aee5cbde50a879d3", 0);

    if(var_5f031ee51e5a5657) {
      self.var_5f072080acaec094 dawg_mp::function_4f88815c617846a2(self.var_5f072080acaec094.origin);
      self.extractheli = self.var_5f072080acaec094 namespace_2fa0d8ac31fa2ddc::function_96b46bf7cb30b361(self.var_5f072080acaec094.origin, (360, 0, 40));
      var_edd52247474c7dab = 1;
      self.extractheli waittill(#"hash_445aecff08b3dadd");
      waitframe();
      self.var_5f072080acaec094 ai::magic_bullet_shield();
      self.extractheli.var_74fe0a6af34b1b08 = spawn("script_model", self.extractheli.crate.origin);
      self.extractheli.var_74fe0a6af34b1b08 linkTo(self.extractheli.crate, "tag_origin", (0, 0, -34.5366), (0, 0, 0));
      self.var_5f072080acaec094 linkTo(self.extractheli.var_74fe0a6af34b1b08);
      self.extractheli.readytoleave = 1;
      self.extractheli notify(#"hash_8182ff35fd9e24b8");
      self.extractheli.crate playsoundonmovingent("mp_dmz_cargo_delivery_hook");
      self notify(#"hash_7c49c04f698d7df3");
      setDvar(@ "hash_aee5cbde50a879d3", 0);
    }

    wait 0.1;
  }
}