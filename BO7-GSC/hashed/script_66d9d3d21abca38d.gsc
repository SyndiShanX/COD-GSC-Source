/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66d9d3d21abca38d.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\weaponmetadata.gsc;
#using scripts\mp\magicbox.gsc;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\mp\content_manager.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\conditional_container;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\flags;
#using scripts\mp\hud_message;

#namespace namespace_9e7f7c913b75db93;

function private autoexec __init__system__() {
  system::register(#"hash_c095dee6d7d34fd0", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  if(!function_9d901f378a4fb83f()) {
    return;
  }

  activity_common::registeractivitytype("BONGO_MYSTERY_BOX", &activity_type_init);
  function_67cbae2775d0e61();
}

function function_9d901f378a4fb83f() {
  return isDefined(level.gametypebundle.magicboxbundle);
}

function private function_67cbae2775d0e61() {
  utility::registersharedfunc(#"zombie", #"hash_bad01cbc996e3dba", &utility::always_true, 1);
  utility::registersharedfunc(#"game", #"roundnumberdifficulty", &function_60992da26c2418e);
  utility::registersharedfunc(#"zombie", #"hash_fc6574ba8b7263fc", &function_d0f4cf206be8ae7f);
  callback::add("magicbox_used", &function_a045b4a9b76da7fb);
  level.var_8a032a823f2ea506 = 1;
  content_manager::function_dc0695f879f6ac86();
  weaponmetadata::function_8c1696141e0ce32c();
  currency::init_currency();
  level.var_1144a33d375bb935 = 1;
  magicbox::function_bfabc0b272ff94ad();
  level.var_c7164a558fe3d921 = &function_d3c76f00454d51ec;
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BONGO_MYSTERY_BOX", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BONGO_MYSTERY_BOX", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BONGO_MYSTERY_BOX", 3, &function_5cd60a5fc9fe6e43);
  activity_common::function_944074f3079c1d4e("BONGO_MYSTERY_BOX", 4, &function_5073eefc1d4b4099);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_7ca3418d65e9c029, "BONGO_MYSTERY_BOX");
  activity_common::function_2dd4f07fa5c3e911("PlayerFocusedOnActivity", &function_a350bb709aa65f11, "BONGO_MYSTERY_BOX");
  activity_common::function_2dd4f07fa5c3e911("BRCircleTick", &function_5070b91897c7106, "BONGO_MYSTERY_BOX");
  thread function_fd04ad78f2e7f0fe();
  thread on_prematch_end();

  function_e843548d6ce02b75();
}

function private function_fd04ad78f2e7f0fe() {
  utility::flag_wait("ai_spawn_director_initialized");
  ai_spawn_director::function_c83497dcedebe189(&function_10046dedb4ec9f21);
}

function private on_prematch_end() {
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  var_891494a3843052fe = getentitylessscriptablearray("magicbox", "script_noteworthy");

  foreach(magicbox in var_891494a3843052fe) {
    magicbox setscriptablepartstate("model_and_collision", "show");
  }
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  activity_instance.var_8109060c6a492bf3 = function_2efff91d1e411560(activity_instance_common::function_776ee11e7acc64a5(activity_instance));
  function_bc041d7a3efbfe87(activity_instance.varianttag, activity_instance.var_332f929de1894b2b);
  var_5d1bcb5b033ae9b5 = activity_instance activity_instance_common::function_94763020f8207b8b();
  var_f85d60d5d41b4962 = activity_instance_common::function_a45920af4495e9f(activity_instance);

  if(!isDefined(var_f85d60d5d41b4962.gasbehavior)) {
    var_f85d60d5d41b4962.gasbehavior = activity_instance.var_332f929de1894b2b.gasbehavior;
  }

  if(!isDefined(var_f85d60d5d41b4962.origin)) {
    var_f85d60d5d41b4962.origin = var_5d1bcb5b033ae9b5;
  }

  if(!isDefined(var_f85d60d5d41b4962.radius)) {
    var_f85d60d5d41b4962.radius = 200000;
  }

  var_2d9a19e909b50b4e = activity_instance_common::function_a45920af4495e9f(activity_instance).var_2d9a19e909b50b4e;
  var_891494a3843052fe = getentitylessscriptablearray(var_2d9a19e909b50b4e, "targetname");

  if(!isDefined(level.var_555861d0d8973273)) {
    level.var_555861d0d8973273 = activity_instance.var_332f929de1894b2b.rolltime;
  }

  if(var_891494a3843052fe.size == 0) {
    namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "Failed to find magicbox with targetname: " + var_2d9a19e909b50b4e);
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  activity_instance.magicbox = var_891494a3843052fe[0];
  activity_instance.magicbox.activity_instance = activity_instance;
  activity_instance.magicbox setscriptablepartstate("model_and_collision", "hide");
  activity_instance.magicbox magicbox::function_ab59e6993557d5b6();
  activity_instance.var_e0ea775b7bbc5b25 = 0;
  activity_instance.magicbox magicbox::show_magicbox();
  activity_instance.magicbox.var_f14b2b4820b635e7 = 1;
  activity_instance.magicbox.script_cost = activity_instance.var_332f929de1894b2b.var_ff96def6d35c1e5c;
  activity_instance.magicbox.var_dc41a51effa51e7f = (0, 90, 0);
  activity_instance.var_d7902a99156f281e = &function_d7902a99156f281e;
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(2, activity_instance);
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, activity_instance);
  wait 5;
  waitframe();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance childthread function_4da014030bfc6e1f();
  activity_instance childthread function_7c508e032f5eb3f3();
  activity_instance childthread function_65b490c0c9b04cd2();

  foreach(player in activity_instance_common::function_4225efca86f0dea9(activity_instance)) {
    function_b9b877fa18fdd673(player);
  }

  function_759a484ecc8a70a();
}

function private function_759a484ecc8a70a() {
  origin = self.magicbox.origin - (0, 0, 50);
  self.var_b9376415d6b959c5 = [];

  foreach(modelname in level.var_c94175b5e96b794c) {
    model = spawn("script_model", origin);
    model setModel(modelname);
    self.var_b9376415d6b959c5[self.var_b9376415d6b959c5.size] = model;
  }
}

function function_5cd60a5fc9fe6e43() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.magicbox thread magicbox::hide_magicbox();
  namespace_5c4d20478f7c27fb::function_333e692c891758bb(activity_instance.var_d148302ea55cc6d6 ?? [], "activitiesCompleted");

  foreach(model in activity_instance.var_b9376415d6b959c5) {
    if(isDefined(model)) {
      model delete();
    }
  }
}

function private function_5073eefc1d4b4099() {
  activity_instance = self;
  return self.magicbox.origin;
}

function function_a045b4a9b76da7fb(params) {
  if(isDefined(self) && isDefined(params.var_349a0723ed9ac19c.activity_instance)) {
    magicbox = params.var_349a0723ed9ac19c;
    activity_instance = magicbox.activity_instance;
    callbackparams = spawnStruct();
    callbackparams.player = self;
    callbackparams.exp = activity_instance.var_332f929de1894b2b.var_eee681d9591bb1a1;
    callbackparams.var_6ed30aec353fd4dc = #"hash_4ea253efaf7752fa";
    utility::callsharedfunc(#"gametype", #"hash_4d30403ee025b771", callbackparams);
    challenges::function_37e945722d6497f3(self, "mystery_box_open", 1);
  }
}

function private function_7ca3418d65e9c029(info) {
  if(!isDefined(self.var_7b2ac829756f4854)) {
    self.var_7b2ac829756f4854 = [];
  }

  foreach(player in info.playerlist) {
    function_b9b877fa18fdd673(player);

    if(!arraycontains(self.var_7b2ac829756f4854, player)) {
      self.var_7b2ac829756f4854[self.var_7b2ac829756f4854.size] = player;
      level thread br_public::brleaderdialogplayer("mystery_box_" + self.varianttag + "_join", player, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_90d2488226a1079f);
    }
  }
}

function private function_a350bb709aa65f11(info) {
  if(getdvarint(@ "hash_e4aee4631834928a", 1)) {
    foreach(player in info.playerlist) {
      function_b9b877fa18fdd673(player);
    }
  }
}

function private function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["mystery_box_" + variantname + "_join"])) {
    game["dialog"]["mystery_box_" + variantname + "_join"] = data.var_4310ead0bb84e72b;
  }
}

function private function_b9b877fa18fdd673(player, var_cdc5eace72bb164f) {
  if(self.var_8109060c6a492bf3) {
    kills = minint(self.var_8109060c6a492bf3 function_35b7818990764e03(player), self.magicbox.script_cost);
    namespace_9085ae059032a84f::updateprogress(kills, self, self.magicbox.script_cost, {
      #players: [player]
    });
    var_68153141e21e46e1 = kills >= self.magicbox.script_cost;
    activitystate = !var_68153141e21e46e1 ? 2 : 1;
    namespace_9085ae059032a84f::function_16b3cfd89a1669f7(activitystate, self, {
      #players: [player]
    });

    if(var_68153141e21e46e1) {
      namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self, {
        #players: [player]
      });
    } else {
      namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self, {
        #players: [player]
      });
    }

    player currency::set_currency_amount(currency::function_5449c12bd2faa7f3(), kills, var_cdc5eace72bb164f);
  }
}

function private function_4da014030bfc6e1f() {
  var_f85d60d5d41b4962 = activity_instance_common::function_a45920af4495e9f(self);

  if(var_f85d60d5d41b4962.gasbehavior == "Unrestricted") {
    return;
  }

  origin = activity_instance_common::function_776ee11e7acc64a5(self);
  var_4f3096b4d16e7562 = var_f85d60d5d41b4962.gasbehavior == "AlwaysInGas";

  while(true) {
    var_171501653d192328 = br_circle::function_6bf5d4e680297398(origin) || br_circle_util::function_4c6afbf2b757376a(origin, 1);

    if(var_4f3096b4d16e7562 != var_171501653d192328) {
      namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "Ending because of Gas");
      wait self.var_332f929de1894b2b.gracetime;
      activity_instance_common::endactivity(self, 0);
    }

    wait 1;
  }
}

function private function_7c508e032f5eb3f3() {
  self.magicbox waittill(#"hash_b55b252aaf178ddb");
  namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "Ending because of Teddy Bear roll");

  foreach(player in activity_instance_common::function_4225efca86f0dea9(self)) {
    player thread hud_message::showsplash("br_bongo_cradle_breach_mystery_box_vanished");
  }

  activity_instance_common::endactivity(self, 0);
}

function private function_65b490c0c9b04cd2() {
  while(true) {
    self.magicbox.mdl_magicbox.interact waittill(#"magicbox_closed");
    namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "Magic Box Rolled");
    self.var_e0ea775b7bbc5b25++;

    if(self.magicbox.var_37f3a4cd8252c9f0) {
      self.var_8109060c6a492bf3 function_cffce8283745e518(self.magicbox.var_37f3a4cd8252c9f0);
      namespace_5c4d20478f7c27fb::function_333e692c891758bb([self.magicbox.var_37f3a4cd8252c9f0], "mysteryBoxesOpened");

      if(!isDefined(self.var_d148302ea55cc6d6)) {
        self.var_d148302ea55cc6d6 = [];
      }

      self.var_d148302ea55cc6d6 = arraycombineunique(self.var_d148302ea55cc6d6, [self.magicbox.var_37f3a4cd8252c9f0]);
    }
  }
}

function private function_d7902a99156f281e(player) {
  var_bacc0c211bfcfcac = player currency::get_currency_amount(currency::function_5449c12bd2faa7f3());

  if(var_bacc0c211bfcfcac >= self.magicbox.script_cost) {
    return true;
  }

  return false;
}

function private function_10046dedb4ec9f21(agent, requestid, spawndata) {
  requesttags = function_f92267986b091ba3(requestid);

  if(arrayintersection(requesttags, level.var_d2cef615a532796e.tags).size > 0) {
    agent waittill(#"death");
    activity = function_2efff91d1e411560(agent.origin);

    if(!activity) {
      return;
    }

    distance_sq = distance2dsquared(agent.origin, activity_instance_common::function_776ee11e7acc64a5(activity));

    if(distance_sq > 56250000) {
      return;
    }

    var_d7be089922e42461 = namespace_5c4d20478f7c27fb::function_501ceea91ee698e7(agent.lastattacker);

    if(var_d7be089922e42461) {
      activity function_8630d5aa2de9696e(var_d7be089922e42461);
    }
  }
}

function private function_8630d5aa2de9696e(player) {
  var_35bc7c90d4f48440 = self;
  assert(var_35bc7c90d4f48440.type == "<dev string:x2b>", "<dev string:x41>");
  entnum = player getentitynumber();

  if(!isDefined(var_35bc7c90d4f48440.var_1a2dedce0dafa814[entnum])) {
    var_35bc7c90d4f48440.var_1a2dedce0dafa814[entnum] = 0;
  }

  var_35bc7c90d4f48440.var_1a2dedce0dafa814[entnum]++;
  kills = var_35bc7c90d4f48440.var_1a2dedce0dafa814[entnum];
  activity_instance = var_35bc7c90d4f48440.subactivity;

  if(activity_instance) {
    activity_instance function_b9b877fa18fdd673(player, #"zombie_killed");
  }
}

function private function_cffce8283745e518(player) {
  var_35bc7c90d4f48440 = self;
  assert(var_35bc7c90d4f48440.type == "<dev string:x2b>", "<dev string:x41>");
  entnum = player getentitynumber();
  var_35bc7c90d4f48440.var_1a2dedce0dafa814[entnum] = 0;
  activity_instance = var_35bc7c90d4f48440.subactivity;

  if(activity_instance) {
    activity_instance function_b9b877fa18fdd673(player);
  }
}

function private function_35b7818990764e03(player) {
  var_35bc7c90d4f48440 = self;
  assert(var_35bc7c90d4f48440.type == "<dev string:x2b>", "<dev string:x41>");
  entnum = player getentitynumber();
  return var_35bc7c90d4f48440.var_1a2dedce0dafa814[entnum] ?? 0;
}

function private function_5070b91897c7106(params) {
  if(self.var_b6c5eeeebd9383f5) {
    return;
  }

  origin = activity_instance_common::function_776ee11e7acc64a5(self);

  if(br_circle::function_6bf5d4e680297398(origin) || br_circle_util::function_4c6afbf2b757376a(origin, 0)) {
    self.var_b6c5eeeebd9383f5 = 1;
    self notify(#"hash_543927439893f500");
  }
}

function private function_60992da26c2418e(point) {
  var_c4a291b5b841c424 = function_54c7f591a510d2a4(point);
  return var_c4a291b5b841c424.roundnumber ?? 1;
}

function private function_d3c76f00454d51ec() {
  magicbox = self;
  activity_instance = function_54c7f591a510d2a4(magicbox.origin);

  if(activity_instance.var_e0ea775b7bbc5b25 < activity_instance.var_332f929de1894b2b.var_d5befe61bed40132) {
    return false;
  }

  if(activity_instance.var_e0ea775b7bbc5b25 >= activity_instance.var_332f929de1894b2b.var_b6c9d6b750a54198) {
    return true;
  }

  var_f61f244e8dd16e52 = activity_instance.var_332f929de1894b2b.var_6e2fbfd46158b0c6 + activity_instance.var_332f929de1894b2b.var_d6f5a5025c89f60e * activity_instance.var_e0ea775b7bbc5b25;
  return randomfloat(1) < var_f61f244e8dd16e52;
}

function private function_ac894c97787eea27(activity_instance, params) {
  return activity_instance.type == "BONGO_MYSTERY_BOX";
}

function private function_86c4ec8696beeb4d(activity_instance, params) {
  return activity_instance_common::getactivitystate(activity_instance) == "Active";
}

function private function_54c7f591a510d2a4(origin) {
  conditions = spawnStruct();
  conditions conditional_container::function_3c3be461141746c0();
  conditional_container::addcondition(conditions, &function_ac894c97787eea27, []);
  conditional_container::addcondition(conditions, &function_86c4ec8696beeb4d, []);
  return activity_common::function_3eba33db536a1da6(origin, undefined, conditions);
}

function private function_2efff91d1e411560(origin) {
  var_c4a291b5b841c424 = undefined;
  closestdistancesq = undefined;

  foreach(activity in level.var_d2cef615a532796e.BREACHES) {
    activityorigin = activity_instance_common::function_776ee11e7acc64a5(activity);

    if(!activityorigin) {
      continue;
    }

    distancesq = distancesquared(origin, activityorigin);

    if(!closestdistancesq || distancesq < closestdistancesq) {
      closestdistancesq = distancesq;
      var_c4a291b5b841c424 = activity;
    }
  }

  return var_c4a291b5b841c424;
}

function private function_d0f4cf206be8ae7f() {
  if(isDefined(level.var_555861d0d8973273)) {
    return level.var_555861d0d8973273;
  }

  return 5;
}

function private function_e843548d6ce02b75() {
  devgui::function_9082edeb5db93280("<dev string:x7b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8e>", "<dev string:x9e>", &function_35b3e9b4b305526e);
  devgui::function_77df7fe7dd273e10();
}

function private function_35b3e9b4b305526e() {
  foreach(activity in level.activities.instances) {
    if(activity_instance_common::getactivitytype(activity) != "<dev string:xa9>") {
      continue;
    }

    if(activity_instance_common::getactivitystate(activity) != "<dev string:xbb>") {
      continue;
    }

    activity.magicbox.script_cost = 0;
  }
}

# /