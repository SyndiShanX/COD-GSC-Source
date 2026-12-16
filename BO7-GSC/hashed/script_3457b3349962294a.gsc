/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3457b3349962294a.gsc
**********************************************/

#using script_133b6867c5c8bcf0;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_39d11000e476a42a;
#using script_4fa7e9e11630166c;
#using script_60cd1c57e94be8d7;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using script_6a5bf3f75430c3e9;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\ob_interactions_util;

#namespace namespace_4ac6fa1b9bb09a78;

function private autoexec __init__system__() {
  system::register(#"hash_ad5c1a12ef31e9d8", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_EXPOSURE", &function_6b002f0e80ecca09);
}

function function_6b002f0e80ecca09() {
  activity_common::function_944074f3079c1d4e("REV_OB_EXPOSURE", 0, &function_4782674abfaa97a7);
  activity_common::function_944074f3079c1d4e("REV_OB_EXPOSURE", 1, &function_48aff3108239a03f);
  activity_common::function_944074f3079c1d4e("REV_OB_EXPOSURE", 2, &function_b6e1d5ab13772c76);
  activity_common::function_944074f3079c1d4e("REV_OB_EXPOSURE", 3, &function_7f21d6c3b3890ca4);
  activity_common::function_944074f3079c1d4e("REV_OB_EXPOSURE", 5, &function_604ee113c5bd624);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_6bc4b211e43c1c86, "REV_OB_EXPOSURE");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_644aedcce70fef11, "REV_OB_EXPOSURE");
}

function function_4782674abfaa97a7() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.settings = self.var_91c91f4a631c481d.settings;
  self.var_11169ae0af2b5d18 = utility::getStruct(self.varianttag, "script_noteworthy");
  self.var_8e177b8314df741f = [];
  self.var_33bf05a944dc14b1 = [];
  self.var_6f2c2b19e74a9ea4 = 0;
  self.var_55961aa35cc594fb = 0;
  self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.var_11169ae0af2b5d18.origin);
  self.var_42de6bf2dc22b35d = self.var_11169ae0af2b5d18.orign;

  foreach(struct in utility::getStructArray(self.var_11169ae0af2b5d18.target, "targetname")) {
    switch (struct.script_noteworthy) {
      case #"hash_3c41cfbf57ec62e3":
        self.var_8e177b8314df741f[self.var_8e177b8314df741f.size] = struct;
        break;
      default:
        assertmsg("<dev string:x24>" + struct.origin + "<dev string:x40>");
        break;
    }
  }

  waitframe();
  activityjoininteracts = level.activities.var_3a2ba6751c464ab7[activity_instance.id] ?? [];

  foreach(joininteract in activityjoininteracts) {
    joininteract.var_875dcaee89ecc840 = 1;
  }

  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_48aff3108239a03f() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  function_c0eb6f7c35c42322();
  self waittill(#"hash_6fc37b88a596c63a");

  if(activity_instance.var_da46b4f296148eae) {
    thread function_f3706e31226398ff();
  } else {
    activity_instance.container utility::function_32b24db3127bff40("container", "exploded");
  }

  activity_instance_common::endactivity(self, activity_instance.var_da46b4f296148eae);
}

function function_cf76c5654595b986(requestid, userdata, agent, data) {
  activity_instance = userdata[0];
  gas_radius = namespace_f30fb2b864275a6a::function_9772950cb1de8370(activity_instance.var_b1c4b79f55db98c2);
  agent._blackboard.var_b213ded5043dfa2b = activity_instance.var_b1c4b79f55db98c2.origin;
  agent._blackboard.var_6a8c50efac75caa1 = gas_radius;
}

function function_c0eb6f7c35c42322() {
  activity_instance = self;
  container = spawnscriptable("sat_ob_exposure_container", self.var_11169ae0af2b5d18.origin, self.var_11169ae0af2b5d18.angles);
  container.activity_instance = activity_instance;
  container.var_746463c7daa47ec = activity_instance.settings.var_42ee8a9f35be4195;
  activity_instance.container = container;
  interaction::function_2558ae94964fd952(activity_instance.container, &function_6fe0009db84663f8);
  waitframe();
  container.var_dc21504e32f2eda6 = activity_instance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_exposure", 0, 1);
  objidpoolmanager::update_objective_position(container.var_dc21504e32f2eda6, container.origin + (0, 0, 60));
  namespace_b451b5202140ccde::function_724ff866fa7fb742("REV_OB_EXPOSURE_SIGNAL");
  namespace_b451b5202140ccde::function_3b7d5e996ba0c975(namespace_4a69edc3725e741::function_e55fda458ce2c4cc(self), self.playerparticipants);
}

function function_6fe0009db84663f8(player) {
  activity_instance = self.activity_instance;
  self setscriptablepartstate("container", "unusable");

  if(isDefined(self.var_dc21504e32f2eda6)) {
    activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_dc21504e32f2eda6);
    self.var_dc21504e32f2eda6 = undefined;
  }

  foreach(var_1177dbd4fc14d90d in activity_instance.var_8e177b8314df741f) {
    var_2130e99e04f9210b = activity_instance function_2ee35ad75125a053(var_1177dbd4fc14d90d);
    activity_instance.var_33bf05a944dc14b1[activity_instance.var_33bf05a944dc14b1.size] = var_2130e99e04f9210b;
    var_2130e99e04f9210b.var_5293252be7152657 = utility::getStruct(var_1177dbd4fc14d90d.target, "targetname");
    ob_interactions_util::function_b2920b846a11242b("sat_hacking_device_ob", var_2130e99e04f9210b, &function_ae6f6ca8aa7bcb36, undefined, &function_9452223c33fadd7c, 5);
    activity_instance thread function_3ff4a5a78932acce(var_2130e99e04f9210b);
  }

  activity_instance.var_5b4a1941b48092b7 = activity_instance.var_33bf05a944dc14b1;
  activity_instance namespace_b451b5202140ccde::function_724ff866fa7fb742("REV_OB_EXPOSURE");
  activity_instance namespace_b451b5202140ccde::function_855fd697c30b090c(activity_instance.var_55961aa35cc594fb);
  activity_instance namespace_b451b5202140ccde::function_9025afff14ea9bee(activity_instance.var_33bf05a944dc14b1.size);
}

function function_2ee35ad75125a053(spawn_struct) {
  activity_instance = self;
  var_2130e99e04f9210b = spawnscriptable("sat_ob_exposure_relay", spawn_struct.origin, spawn_struct.angles);
  var_2130e99e04f9210b.activity_instance = activity_instance;
  var_2130e99e04f9210b.var_c5b432fe4df10d6d = 0;
  var_2130e99e04f9210b.detonated = 0;
  return var_2130e99e04f9210b;
}

function function_3ff4a5a78932acce(var_2130e99e04f9210b) {
  activity_instance = self;
  var_2130e99e04f9210b setscriptablepartstate("body", "off");
  activity_instance thread function_d75b51975c8b5879(var_2130e99e04f9210b);
  waitframe();
  var_2130e99e04f9210b.var_dc21504e32f2eda6 = activity_instance namespace_d7fa4530141146a5::function_de87bf7072515cd3("jup_ob_objectivemarker_bigbounty", 0, 1);
  objidpoolmanager::update_objective_position(var_2130e99e04f9210b.var_dc21504e32f2eda6, var_2130e99e04f9210b.origin + (0, 0, 60));
}

function function_9452223c33fadd7c(player) {
  var_2130e99e04f9210b = self;

  if(!var_2130e99e04f9210b.var_c5b432fe4df10d6d) {
    var_2130e99e04f9210b.var_c5b432fe4df10d6d = 1;
    var_2130e99e04f9210b.activity_instance.var_55961aa35cc594fb++;
  }
}

function function_ae6f6ca8aa7bcb36(player) {
  var_2130e99e04f9210b = self;
  var_2130e99e04f9210b setscriptablepartstate("body", "complete");
  var_2130e99e04f9210b setscriptablepartstate("sound", "complete");
  activity_instance = var_2130e99e04f9210b.activity_instance;

  if(!var_2130e99e04f9210b.detonated) {
    var_2130e99e04f9210b.detonated = 1;
    activity_instance.var_6f2c2b19e74a9ea4++;
    activity_instance.var_5b4a1941b48092b7 = arrayremove(activity_instance.var_5b4a1941b48092b7, var_2130e99e04f9210b);
    activity_instance namespace_b451b5202140ccde::function_855fd697c30b090c(activity_instance.var_55961aa35cc594fb);

    if(isDefined(var_2130e99e04f9210b.var_dc21504e32f2eda6)) {
      activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(var_2130e99e04f9210b.var_dc21504e32f2eda6);
      var_2130e99e04f9210b.var_dc21504e32f2eda6 = undefined;
    }

    if(activity_instance.var_6f2c2b19e74a9ea4 == activity_instance.settings.var_ef503834529c5a1) {
      activity_instance thread function_4a1ac974e77351b();
    }

    if(activity_instance.var_6f2c2b19e74a9ea4 == activity_instance.var_33bf05a944dc14b1.size) {
      activity_instance.var_42de6bf2dc22b35d = player.origin;
      activity_instance.var_da46b4f296148eae = 1;
      activity_instance notify(#"hash_6fc37b88a596c63a");
    }
  }
}

function private function_4a1ac974e77351b() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  namespace_b451b5202140ccde::function_724ff866fa7fb742("REV_OB_EXPOSURE_DEFEND");
  namespace_b451b5202140ccde::function_855fd697c30b090c(self.var_55961aa35cc594fb);
  namespace_b451b5202140ccde::function_9025afff14ea9bee(self.var_33bf05a944dc14b1.size);
  function_6c5b094da231fb60();
}

function function_d75b51975c8b5879(var_2130e99e04f9210b) {
  activity_instance = self;
  self.encounterid = namespace_76de21d55cf80789::function_eb8506829193f5eb(%"hash_713ec925ba2ba57f", var_2130e99e04f9210b.origin, 400, 1, 0, 1, 0);
}

function private function_6c5b094da231fb60() {
  self.var_5e6217ef7ffd4108 = [];
  self.var_2727dfa13c55f9f = 1;
  self.var_239038cef4e118da = namespace_76de21d55cf80789::function_eb8506829193f5eb(%"hash_5fff1938df15c57d", self.container.origin, 3000, 1, 0, 1, 0);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(self.var_239038cef4e118da, &function_52a665b1347c356b, self);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(self.var_239038cef4e118da, &function_a3471c9d39f79ab4, self);
  namespace_76de21d55cf80789::function_d33de057e760c97b(self.var_239038cef4e118da, &function_ba74c41a0cc13011, self);
}

function function_52a665b1347c356b(requestid, userdata) {
  activity_instance = userdata;

  if(!isDefined(activity_instance) || activity_instance.state != "Active") {
    logstring("[Exposure] dawgs spawned but activity is not in active state!");
  }

  data = function_9b649316adcccbaa(requestid);

  foreach(agent in data.ai) {
    if(isalive(agent)) {
      function_797c04f9e4703e7c(requestid, activity_instance, agent);
    }
  }
}

function private function_797c04f9e4703e7c(requestid, activity_instance, dawg) {
  activity_instance.var_5e6217ef7ffd4108 = arraycombineunique(activity_instance.var_5e6217ef7ffd4108, [dawg]);
  dawg callback::add(#"on_ai_killed", &function_c3c80cac61e220d7, activity_instance);
  dawg thread function_ac037a3edabd85f9(activity_instance);
  dawg.activity_instance = activity_instance;
  dawg.ignoreall = 1;
  dawg setgoalpos(activity_instance.container.origin, 350);
}

function function_a3471c9d39f79ab4(requestid, activity_instance) {
  if(activity_instance.var_2727dfa13c55f9f) {
    activity_instance.var_2727dfa13c55f9f = 0;
    return true;
  }

  return false;
}

function function_ba74c41a0cc13011(requestid, activity_instance) {
  return false;
}

function private function_c3c80cac61e220d7(params, activity_instance) {
  activity_instance.var_5e6217ef7ffd4108 = arrayremove(activity_instance.var_5e6217ef7ffd4108, params.victim);

  if(activity_instance.var_5e6217ef7ffd4108.size == 0) {
    thread function_a6f28a8ded979190(activity_instance);
  }
}

function private function_a6f28a8ded979190(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  wait activity_instance.settings.var_6ce8edb034b6adf2;
  activity_instance.var_2727dfa13c55f9f = 1;
}

function private function_ac037a3edabd85f9(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"death");
  utility::waittill_any("goal", "goal_reached", "near_goal");
  wait 1;
  thread function_102a468e904b60f6();
}

function private function_102a468e904b60f6() {
  activity_instance = self.activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.script_parameters = spawnStruct();
  self.script_parameters.var_8209a25f1982ed17 = 1;
  self dodamage(self.maxhealth, (0, 0, 0));
  wait 2;
  activity_instance.container.var_746463c7daa47ec--;

  if(activity_instance.container.var_746463c7daa47ec == 0) {
    activity_instance.var_da46b4f296148eae = 0;
    activity_instance notify(#"hash_6fc37b88a596c63a");
  }
}

function function_b6e1d5ab13772c76(activity_succeeded) {
  foreach(var_2130e99e04f9210b in self.var_33bf05a944dc14b1) {
    var_2130e99e04f9210b utility::function_32b24db3127bff40("body", "destroyed");
    var_2130e99e04f9210b utility::function_32b24db3127bff40("sound", "complete");
  }

  foreach(dawg in self.var_5e6217ef7ffd4108) {
    dawg function_102a468e904b60f6();
  }
}

function function_7f21d6c3b3890ca4() {
  activity_instance = self;

  if(self.container) {
    self.container freescriptable();
  }

  foreach(dawg in self.var_5e6217ef7ffd4108) {
    dawg function_102a468e904b60f6();
  }

  foreach(var_2130e99e04f9210b in self.var_33bf05a944dc14b1) {
    if(isDefined(var_2130e99e04f9210b.var_dc21504e32f2eda6)) {
      activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(var_2130e99e04f9210b.var_dc21504e32f2eda6);
      var_2130e99e04f9210b.var_dc21504e32f2eda6 = undefined;
    }

    var_2130e99e04f9210b freescriptable();
  }
}

function function_604ee113c5bd624(relevantinfostruct) {
  var_c786523ebe9c85c0 = 1;
  var_983974fc347bb3cb = namespace_e3929a09068f219a::function_f23d5e30cd73e104(self.var_42de6bf2dc22b35d, var_c786523ebe9c85c0, self.var_75e77b50edf2374e);
  return var_983974fc347bb3cb;
}

function function_f3706e31226398ff() {
  extractheli = self.container namespace_2fa0d8ac31fa2ddc::function_96b46bf7cb30b361(self.container.origin, (424.201, 0, 200));
  extractheli waittill(#"hash_445aecff08b3dadd");
  waitframe();
  angles = self.container.angles - extractheli.angles;
  self.container utility::scriptable_setparententity(extractheli.crate, (0, 0, -205), angles);
  extractheli.readytoleave = 1;
  extractheli notify(#"hash_8182ff35fd9e24b8");
  extractheli.crate playsoundonmovingent("mp_dmz_cargo_delivery_hook");
  extractheli waittill(#"entitydeleted");
  self.container freescriptable();
}

function function_6bc4b211e43c1c86(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function function_644aedcce70fef11(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}