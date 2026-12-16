/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29671ac656d696b1.gsc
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

#namespace namespace_b37536a7c3b80d6d;

function private autoexec __init__system__() {
  system::register(#"hash_a52188a97f06bdd7", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_BONGO_MASON_ONE", &activity_type_init);
}

function activity_type_init() {
  if(getdvarint(@ "hash_98cf13eec614dd55", 0) || game_utility_mp::privatematch()) {
    return;
  }

  activity_common::function_944074f3079c1d4e("REV_BONGO_MASON_ONE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_BONGO_MASON_ONE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_BONGO_MASON_ONE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_BONGO_MASON_ONE", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_54405a3684325584", "BONGO_OPERATOR_MISSION_MASON01_VARIANT");

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9)) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9 = [];
  }

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"])) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"] = {};
  }

  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"].var_166f98c8f8ce7dfd = % "hash_18d94f5c1d8b14a2";
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"].var_7c09add8925e28a9 = getdvarfloat(@ "hash_2954e0eb5cc32480", 0.75);
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"].var_3e59c5268003950a = [];
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"].var_ac3cabe46a40321 = &function_fb6f9845d4b69ce;
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"].targetrank = 10;
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"].var_5a661ee1da961f0b = "bongo_crate_drop";

  thread function_951e1e707f1f2e0a();

  level callback::add(#"lootcacheaddadditionalloot", &function_9ffb7ec41cd454d1);
  level callback::add("quest_item_used", &function_6c41fb1074085195);
  namespace_d140b0f877922129::function_a6c30643d0d1bdec("REV_BONGO_MASON_ONE");
}

function private function_9ffb7ec41cd454d1(params) {
  namespace_d140b0f877922129::function_68a6c21034d12407(params.cache, "REV_BONGO_MASON_ONE");
}

function private onplayerdeath(params) {
  attacker = params.attacker;

  if(!isPlayer(attacker)) {
    return;
  }

  activityinstance = attacker namespace_d140b0f877922129::function_a6777c1e450f38eb("REV_BONGO_MASON_ONE");

  if(!activityinstance) {
    return;
  }

  namespace_d140b0f877922129::onplayerkilled(activityinstance, params.victim);
}

function activity_setup() {
  activityinstance = self;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  activityinstance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activityinstance);

  if(!isDefined(activityinstance.var_332f929de1894b2b.cacheopencount)) {
    activityinstance.var_332f929de1894b2b.cacheopencount = getdvarint(@ "hash_da8d6238ad086e81", 25);
  }

  if(!isDefined(activityinstance.var_332f929de1894b2b.var_5824042b34fe5a0a)) {
    activityinstance.var_332f929de1894b2b.var_5824042b34fe5a0a = getdvarint(@ "hash_2d1c5c2c82e14798", 10);
  }

  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"].cacheopencount = int(activityinstance.var_332f929de1894b2b.cacheopencount);
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"].targetrank = int(activityinstance.var_332f929de1894b2b.var_5824042b34fe5a0a);
  level callback::add(#"game_ended", &function_cf7e0fbbd1e7f02c);
  level callback::add(#"cache_opened", &function_ff0cca529842eb06);
  level callback::add(#"on_squad_eliminated", &onsquadeliminated);
  level callback::add(#"player_death", &onplayerdeath);
  namespace_d140b0f877922129::function_f80325596346f8e3(activityinstance);
  activity_instance_common::function_46135a69bddfec2c(activityinstance);
}

function private onsquadeliminated(params) {
  namespace_d140b0f877922129::onsquadeliminated("REV_BONGO_MASON_ONE");
}

function activity_begin() {
  activityinstance = self;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");

  foreach(player in activityinstance.playerparticipants) {
    player setplayerdata(level.var_6f9b00680ed002d8, "operatorMissionStarted", "REV_BONGO_MASON_ONE", 1);
  }

  activityinstance.cacheopencount = 0;
  activityinstance.var_d77f04ab12dc4fa7 = 0;
  namespace_91370be5565ac2ee::function_a0a94881bc380bbf(0, activityinstance);
  namespace_91370be5565ac2ee::updateprogress(activityinstance.cacheopencount, activityinstance, level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"].cacheopencount);
  namespace_d140b0f877922129::function_2d3a0d2ebec9534b(activityinstance);
}

function private function_6c41fb1074085195(params) {
  if(params.bundle.ref != "wz_consumable_mission_mason01_dossier") {
    return;
  }

  namespace_d140b0f877922129::function_6c41fb1074085195(self, "REV_BONGO_MASON_ONE", "BONGO_OPERATOR_MISSION_MASON01_VARIANT");
}

function private function_fb6f9845d4b69ce(player, activityinstance) {
  return activityinstance.var_d77f04ab12dc4fa7;
}

function private function_cf7e0fbbd1e7f02c(params) {
  namespace_d140b0f877922129::function_cabb96b963d2979f("REV_BONGO_MASON_ONE");
}

function private function_ff0cca529842eb06(params) {
  activityinstance = params.player namespace_d140b0f877922129::function_a6777c1e450f38eb("REV_BONGO_MASON_ONE");

  if(!activityinstance || activityinstance.var_d77f04ab12dc4fa7) {
    return;
  }

  activityinstance.cacheopencount++;
  namespace_91370be5565ac2ee::updateprogress(activityinstance.cacheopencount, activityinstance);

  if(activityinstance.cacheopencount >= level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_ONE"].cacheopencount) {
    activityinstance.var_d77f04ab12dc4fa7 = 1;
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
  namespace_d140b0f877922129::function_7af74d49b1f930e9(activity_instance);
}

function private function_951e1e707f1f2e0a() {
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x46>", "<dev string:x4c>", &function_8ec1eac01c556f70);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x69>", "<dev string:x7b>", &function_2db9374f6223f67f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x93>", "<dev string:xa5>", &function_d078604169ef1c93);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xbd>", "<dev string:xce>", &function_1be908ad1ae2bc18);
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

    var_4eb4fb904b92f39e = getdvarint(@ "hash_9e8973f918594ab", 0);

    if(var_4eb4fb904b92f39e) {
      setDvar(@ "hash_9e8973f918594ab", 0);
      function_8ec1eac01c556f70(var_8dc1e280c03c37f1);
    }
  }
}

function private function_2db9374f6223f67f(var_8dc1e280c03c37f1) {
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

    if(activityinstance.var_d77f04ab12dc4fa7) {
      continue;
    }

    activityinstance.cacheopencount++;
    namespace_91370be5565ac2ee::updateprogress(activityinstance.cacheopencount, activityinstance);

    if(activityinstance.cacheopencount >= level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["<dev string:xee>"].cacheopencount) {
      activityinstance.var_d77f04ab12dc4fa7 = 1;
      level callback::callback(#"hash_fd40124149a96c8f", {
        #var_3511d5d55cc8dbe2: 1, #activityinstance: activityinstance
      });
    }
  }
}

function private function_d078604169ef1c93(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("<dev string:xee>");

    if(!activityinstance || activityinstance.var_d77f04ab12dc4fa7) {
      continue;
    }

    activityinstance.cacheopencount = level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["<dev string:xee>"].cacheopencount;
    namespace_91370be5565ac2ee::updateprogress(activityinstance.cacheopencount, activityinstance);
    activityinstance.var_d77f04ab12dc4fa7 = 1;
    level callback::callback(#"hash_fd40124149a96c8f", {
      #var_3511d5d55cc8dbe2: 1, #activityinstance: activityinstance
    });
    return;
  }
}

function private function_1be908ad1ae2bc18(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_81dad986b18aa89(var_8dc1e280c03c37f1, "<dev string:xee>");
}

function private function_8ec1eac01c556f70(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_49bfdfbd9ca98114(var_8dc1e280c03c37f1, "<dev string:xee>");
}

# /