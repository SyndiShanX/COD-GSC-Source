/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b49048b16d1aa75.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_353e34c229ca1589;
#using script_74e6f1aa7cbd0a56;
#using script_ae3d6d8e8ba78b9;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_6fc7cdd28bf754d;

function private autoexec __init__system__() {
  system::register(#"hash_a985fc927dcb5eef", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_BONGO_KAGAN_ONE", &activity_type_init);
}

function activity_type_init() {
  if(getdvarint(@ "hash_438a4e0403c821c5", 0) || game_utility_mp::privatematch()) {
    return;
  }

  activity_common::function_944074f3079c1d4e("REV_BONGO_KAGAN_ONE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_BONGO_KAGAN_ONE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_BONGO_KAGAN_ONE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_BONGO_KAGAN_ONE", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_46854ef105fa2798", "BONGO_OPERATOR_MISSION_KAGAN01_VARIANT");

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9)) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9 = [];
  }

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"])) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"] = {};
  }

  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"].var_166f98c8f8ce7dfd = % "hash_31a9e818b756dea7";
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"].var_7c09add8925e28a9 = getdvarfloat(@ "hash_c42d00bc33cbbb8", 0.25);
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"].var_3e59c5268003950a = [];
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"].var_ac3cabe46a40321 = &function_fb6f9845d4b69ce;
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"].var_5a661ee1da961f0b = "saw_bongo_safecrack_safe_hackable";
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"].targetrank = 5;

  thread function_951e1e707f1f2e0a();

  level callback::add(#"lootcacheaddadditionalloot", &function_dcd6919e90135135);
  level callback::add("quest_item_used", &function_6c41fb1074085195);
  namespace_d140b0f877922129::function_a6c30643d0d1bdec("REV_BONGO_KAGAN_ONE");
}

function private function_dcd6919e90135135(params) {
  namespace_d140b0f877922129::function_68a6c21034d12407(params.cache, "REV_BONGO_KAGAN_ONE");
}

function activity_setup() {
  activityinstance = self;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  activityinstance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activityinstance);

  if(!isDefined(activityinstance.var_332f929de1894b2b.var_d636a792d37c3436)) {
    activityinstance.var_332f929de1894b2b.var_d636a792d37c3436 = getdvarint(@ "hash_83031ac88dc9dfab", 5);
  }

  if(!isDefined(activityinstance.var_332f929de1894b2b.targetrank)) {
    activityinstance.var_332f929de1894b2b.targetrank = getdvarint(@ "hash_b15ac641baead72e", 5);
  }

  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"].var_d636a792d37c3436 = int(activityinstance.var_332f929de1894b2b.var_d636a792d37c3436);
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"].targetrank = int(activityinstance.var_332f929de1894b2b.targetrank);
  level callback::add(#"game_ended", &function_cf7e0fbbd1e7f02c);
  level callback::add(#"player_death", &onplayerdeath);
  level callback::add(#"on_squad_eliminated", &onsquadeliminated);
  namespace_d140b0f877922129::function_f80325596346f8e3(activityinstance);
  activity_instance_common::function_46135a69bddfec2c(activityinstance);
}

function private function_6c41fb1074085195(params) {
  if(params.bundle.ref != "wz_consumable_mission_kagan01_harddrive") {
    return;
  }

  namespace_d140b0f877922129::function_6c41fb1074085195(self, "REV_BONGO_KAGAN_ONE", "BONGO_OPERATOR_MISSION_KAGAN01_VARIANT");
}

function activity_begin() {
  activityinstance = self;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");

  foreach(player in activityinstance.playerparticipants) {
    player setplayerdata(level.var_6f9b00680ed002d8, "operatorMissionStarted", "REV_BONGO_KAGAN_ONE", 1);
  }

  if(!isDefined(activityinstance.var_c215b0497761ba92)) {
    activityinstance.var_c215b0497761ba92 = 0;
  }

  activityinstance.var_c3af98bd545dfcdf = 0;
  namespace_91370be5565ac2ee::function_a0a94881bc380bbf(0, activityinstance);
  namespace_91370be5565ac2ee::updateprogress(0, activityinstance, level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"].var_d636a792d37c3436);
  namespace_d140b0f877922129::function_2d3a0d2ebec9534b(activityinstance);
}

function private function_fb6f9845d4b69ce(player, activityinstance) {
  return activityinstance.var_c3af98bd545dfcdf;
}

function private onsquadeliminated(params) {
  namespace_d140b0f877922129::onsquadeliminated("REV_BONGO_KAGAN_ONE");
}

function private function_cf7e0fbbd1e7f02c(params) {
  namespace_d140b0f877922129::function_cabb96b963d2979f("REV_BONGO_KAGAN_ONE");
}

function private onplayerdeath(params) {
  attacker = params.attacker;

  if(!isPlayer(attacker)) {
    return;
  }

  activityinstance = attacker namespace_d140b0f877922129::function_a6777c1e450f38eb("REV_BONGO_KAGAN_ONE");

  if(!activityinstance) {
    return;
  }

  namespace_d140b0f877922129::onplayerkilled(activityinstance, params.victim);

  if(!utility::issharedfuncdefined(#"hash_de066086d926c544", #"hash_89cf90274de1da20")) {
    return;
  }

  if(!utility::callsharedfunc(#"hash_de066086d926c544", #"hash_89cf90274de1da20", attacker.origin)) {
    return;
  }

  function_a7361c704a21e9a7(activityinstance);
}

function private function_a7361c704a21e9a7(activityinstance) {
  if(activityinstance.var_c3af98bd545dfcdf) {
    return;
  }

  activityinstance.var_c215b0497761ba92++;
  namespace_91370be5565ac2ee::updateprogress(activityinstance.var_c215b0497761ba92, activityinstance);
  function_635f793f73fde8bb(activityinstance);
}

function private function_635f793f73fde8bb(activityinstance) {
  if(activityinstance.var_c3af98bd545dfcdf) {
    return;
  }

  if(activityinstance.var_c215b0497761ba92 >= level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_ONE"].var_d636a792d37c3436) {
    activityinstance.var_c3af98bd545dfcdf = 1;
    level callback::callback(#"hash_fd40124149a96c8f", {
      #var_3511d5d55cc8dbe2: 1, #activityinstance: activityinstance
    });
  }
}

function activity_ended(activity_succeeded) {
  activityinstance = self;
  activityinstance endon(#"instance_destroyed");
  namespace_d140b0f877922129::function_da716dafcf40f8d2(activityinstance);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function private function_951e1e707f1f2e0a() {
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x46>", "<dev string:x4c>", &function_26aa5431896460c8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x69>", "<dev string:x7b>", &function_6c5fa576d7eb4a81);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x93>", "<dev string:xa5>", &function_209268bb600ce93);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xbd>", "<dev string:xce>", &function_6c9a937fe8bae760);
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

    var_4eb4fb904b92f39e = getdvarint(@ "hash_a8985cef711b796b", 0);

    if(var_4eb4fb904b92f39e) {
      setDvar(@ "hash_a8985cef711b796b", 0);
      function_26aa5431896460c8(var_8dc1e280c03c37f1);
    }
  }
}

function private function_6c5fa576d7eb4a81(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  var_4954d8298fe45ae5 = [];

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("<dev string:xee>");

    if(!activityinstance) {
      continue;
    }

    if(var_4954d8298fe45ae5[activityinstance.id]) {
      continue;
    }

    var_4954d8298fe45ae5[activityinstance.id] = 1;
    function_a7361c704a21e9a7(activityinstance);
  }
}

function private function_209268bb600ce93(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("<dev string:xee>");

    if(!activityinstance) {
      continue;
    }

    function_635f793f73fde8bb(activityinstance);

    if(activityinstance.var_c3af98bd545dfcdf) {
      return;
    }
  }
}

function private function_6c9a937fe8bae760(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_81dad986b18aa89(var_8dc1e280c03c37f1, "<dev string:xee>");
}

function private function_26aa5431896460c8(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_49bfdfbd9ca98114(var_8dc1e280c03c37f1, "<dev string:xee>");
}

# /