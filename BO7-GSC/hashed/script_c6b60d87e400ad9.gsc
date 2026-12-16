/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c6b60d87e400ad9.gsc
*********************************************/

#using script_353e34c229ca1589;
#using script_74e6f1aa7cbd0a56;
#using script_ae3d6d8e8ba78b9;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;

#namespace namespace_485ebc3dc5c06f31;

function private autoexec __init__system__() {
  system::register(#"hash_8d676e5c90024fac", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_BONGO_DEMPSEY_ONE", &activity_type_init);
}

function private function_6bb8672488e6f3fe(params) {
  namespace_d140b0f877922129::function_68a6c21034d12407(params.cache, "REV_BONGO_DEMPSEY_ONE");
}

function private function_599cbcea46396590(params) {
  if(params.bundle.ref != "saw_consumable_operator_mission_7_boxing_gloves") {
    return;
  }

  namespace_d140b0f877922129::function_6c41fb1074085195(self, "REV_BONGO_DEMPSEY_ONE", "BONGO_OPERATOR_MISSION_7_VARIANT1");
}

function private function_fb6f9845d4b69ce(player, activityinstance) {
  return activityinstance.var_abf599d4d8f8b392 == 1;
}

function activity_type_init() {
  if(getdvarint(@ "hash_ce80d8e80552fb29", 0) || game_utility_mp::privatematch()) {
    return;
  }

  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_ONE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_ONE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_ONE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_ONE", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_329b47359dd33b10", "BONGO_OPERATOR_MISSION_7_VARIANT1");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &function_550394e5f1d931eb, "REV_BONGO_DEMPSEY_ONE");

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9)) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9 = [];
  }

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_ONE"])) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_ONE"] = {};
  }

  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_ONE"].var_166f98c8f8ce7dfd = % "hash_4f742ac0cea06a9a";
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_ONE"].var_7c09add8925e28a9 = getdvarfloat(@ "hash_42c85396e11c81cc", 1);
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_ONE"].var_3e59c5268003950a = [];
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_ONE"].var_ac3cabe46a40321 = &function_fb6f9845d4b69ce;
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_ONE"].var_5a661ee1da961f0b = "br_reusable_loot_cache_bongo";

  thread function_951e1e707f1f2e0a();

  level callback::add(#"lootcacheaddadditionalloot", &function_6bb8672488e6f3fe);
  level callback::add("quest_item_used", &function_599cbcea46396590);
  namespace_d140b0f877922129::function_a6c30643d0d1bdec("REV_BONGO_DEMPSEY_ONE");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);

  if(!isDefined(activity_instance.var_332f929de1894b2b.var_d636a792d37c3436)) {
    activity_instance.var_332f929de1894b2b.var_d636a792d37c3436 = getdvarint(@ "hash_dda50ddc0b12354a", 5);
  }

  namespace_d140b0f877922129::function_f80325596346f8e3(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  foreach(player in activity_instance.playerparticipants) {
    player setplayerdata(level.var_6f9b00680ed002d8, "operatorMissionStarted", "REV_BONGO_DEMPSEY_ONE", 1);
  }

  activity_instance.var_f746c41fb5a94fc7 = 0;
  activity_instance.var_abf599d4d8f8b392 = 0;
  namespace_91370be5565ac2ee::function_a0a94881bc380bbf(0, activity_instance);
  namespace_91370be5565ac2ee::updateprogress(0, activity_instance, activity_instance.var_332f929de1894b2b.var_d636a792d37c3436);
  level callback::add(#"game_ended", &function_cf7e0fbbd1e7f02c);
  namespace_d140b0f877922129::function_2d3a0d2ebec9534b(activity_instance);
}

function function_550394e5f1d931eb(params) {
  activity_instance = self;
  namespace_d140b0f877922129::onplayerkilled(activity_instance, params.victim);

  if(activity_instance.var_abf599d4d8f8b392) {
    return;
  }

  if(isDefined(params.attacker) && params.attacker != params.victim && activity_participation::function_e7fc1202ac164928(activity_instance, params.attacker)) {
    activity_instance.var_f746c41fb5a94fc7 += 1;
    namespace_91370be5565ac2ee::updateprogress(activity_instance.var_f746c41fb5a94fc7, activity_instance, activity_instance.var_332f929de1894b2b.var_d636a792d37c3436);

    if(activity_instance.var_f746c41fb5a94fc7 >= activity_instance.var_332f929de1894b2b.var_d636a792d37c3436) {
      activity_instance.var_abf599d4d8f8b392 = 1;
      level callback::callback(#"hash_fd40124149a96c8f", {
        #var_3511d5d55cc8dbe2: 1, #activityinstance: activity_instance
      });
    }
  }
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_d140b0f877922129::function_da716dafcf40f8d2(activity_instance);
}

function private function_cf7e0fbbd1e7f02c(params) {
  namespace_d140b0f877922129::function_b626e878bcce66c0(params.winner, "REV_BONGO_DEMPSEY_ONE");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_d140b0f877922129::function_7af74d49b1f930e9(activity_instance);
}

function private function_951e1e707f1f2e0a() {
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x48>", "<dev string:x4e>", &function_2fc506139a451e01);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6d>", "<dev string:x7f>", &function_eb7991aa2b476574);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x99>", "<dev string:xab>", &function_b3e041e8bb4a1a0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc5>", "<dev string:xd6>", &function_b8672ad335a0a1b9);
  devgui::function_77df7fe7dd273e10();
  level thread function_60251d3506f7495();
}

function private function_60251d3506f7495() {
  while(true) {
    waitframe();

    if(!isDefined(level.players)) {
      continue;
    }

    var_8dc1e280c03c37f1 = level.players;
    var_6e4cf32910d62e5b = getDvar(@ "hash_6680968c4b8d69c3");

    if(isDefined(var_6e4cf32910d62e5b)) {
      foreach(player in level.players) {
        if(player.name == var_6e4cf32910d62e5b) {
          var_8dc1e280c03c37f1 = [player];
          break;
        }
      }
    }

    var_4eb4fb904b92f39e = getdvarint(@ "hash_977d3224f431646c", 0);

    if(var_4eb4fb904b92f39e) {
      setDvar(@ "hash_977d3224f431646c", 0);
      function_2fc506139a451e01(var_8dc1e280c03c37f1);
    }
  }
}

function private function_eb7991aa2b476574(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  var_4954d8298fe45ae5 = [];

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("<dev string:xf8>");

    if(!activityinstance) {
      continue;
    }

    if(var_4954d8298fe45ae5[activityinstance.id]) {
      continue;
    }

    var_4954d8298fe45ae5[activityinstance.id] = 1;

    if(activityinstance.var_abf599d4d8f8b392) {
      continue;
    }

    activityinstance.var_f746c41fb5a94fc7 += 1;
    namespace_91370be5565ac2ee::updateprogress(activityinstance.var_f746c41fb5a94fc7, activityinstance, activityinstance.var_332f929de1894b2b.var_d636a792d37c3436);

    if(activityinstance.var_f746c41fb5a94fc7 >= activityinstance.var_332f929de1894b2b.var_d636a792d37c3436) {
      activityinstance.var_abf599d4d8f8b392 = 1;
      level callback::callback(#"hash_fd40124149a96c8f", {
        #var_3511d5d55cc8dbe2: 1, #activityinstance: activityinstance
      });
    }
  }
}

function private function_b3e041e8bb4a1a0(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("<dev string:xf8>");

    if(!activityinstance || activityinstance.var_abf599d4d8f8b392) {
      continue;
    }

    activityinstance.var_f746c41fb5a94fc7 = activityinstance.var_332f929de1894b2b.var_d636a792d37c3436;
    namespace_91370be5565ac2ee::updateprogress(activityinstance.var_f746c41fb5a94fc7, activityinstance, activityinstance.var_332f929de1894b2b.var_d636a792d37c3436);
    activityinstance.var_abf599d4d8f8b392 = 1;
    level callback::callback(#"hash_fd40124149a96c8f", {
      #var_3511d5d55cc8dbe2: 1, #activityinstance: activityinstance
    });
    return;
  }
}

function private function_b8672ad335a0a1b9(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_81dad986b18aa89(var_8dc1e280c03c37f1, "<dev string:xf8>");
}

function private function_2fc506139a451e01(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_49bfdfbd9ca98114(var_8dc1e280c03c37f1, "<dev string:xf8>");
}

# /