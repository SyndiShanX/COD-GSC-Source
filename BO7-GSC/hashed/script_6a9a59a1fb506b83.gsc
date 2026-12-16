/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6a9a59a1fb506b83.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_74e6f1aa7cbd0a56;
#using script_ae3d6d8e8ba78b9;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;

#namespace namespace_485eb63dc5c061ff;

function private autoexec __init__system__() {
  system::register(#"hash_8d67745c900259de", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_BONGO_DEMPSEY_THREE", &activity_type_init);
}

function private function_ee3d1b857b89f0d8(params) {
  magicbox = params.var_349a0723ed9ac19c;
  scriptable = namespace_d140b0f877922129::function_68a6c21034d12407(magicbox, "REV_BONGO_DEMPSEY_THREE");
}

function private function_599cbcea46396590(params) {
  if(params.bundle.ref != "saw_consumable_operator_mission_9_aether_canister") {
    return;
  }

  namespace_d140b0f877922129::function_6c41fb1074085195(self, "REV_BONGO_DEMPSEY_THREE", "BONGO_OPERATOR_MISSION_9_VARIANT1");
}

function private function_fb6f9845d4b69ce(player, activityinstance) {
  return activityinstance.var_9b240e308c76bfa8 == 1;
}

function activity_type_init() {
  if(getdvarint(@ "hash_ce80e2e805531127", 0) || game_utility_mp::privatematch()) {
    return;
  }

  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_THREE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_THREE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_THREE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_THREE", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_329b55359dd352da", "BONGO_OPERATOR_MISSION_9_VARIANT1");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &function_550394e5f1d931eb, "REV_BONGO_DEMPSEY_THREE");
  activity_common::function_2dd4f07fa5c3e911("BRAgentKilledMoment", &function_36e82b3eaa874d78, "REV_BONGO_DEMPSEY_THREE");

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9)) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9 = [];
  }

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_THREE"])) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_THREE"] = {};
  }

  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_THREE"].var_166f98c8f8ce7dfd = % "hash_70c888a2760a6459";
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_THREE"].var_7c09add8925e28a9 = getdvarfloat(@ "hash_687b7e35100af22e", 0.1);
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_THREE"].var_3e59c5268003950a = [];
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_THREE"].var_ac3cabe46a40321 = &function_fb6f9845d4b69ce;
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_THREE"].targetrank = 5;
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_THREE"].var_5a661ee1da961f0b = "t10_zm_mystery_box_all_fxanim_collmap_bongo";

  thread function_951e1e707f1f2e0a();

  level callback::add("magicbox_used", &function_ee3d1b857b89f0d8);
  level callback::add("quest_item_used", &function_599cbcea46396590);
  level callback::add(#"game_ended", &function_cf7e0fbbd1e7f02c);
  level callback::add(#"on_squad_eliminated", &onsquadeliminated);
  namespace_d140b0f877922129::function_a6c30643d0d1bdec("REV_BONGO_DEMPSEY_THREE");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);

  if(!isDefined(activity_instance.var_332f929de1894b2b.var_6806256def2ae9f6)) {
    activity_instance.var_332f929de1894b2b.var_6806256def2ae9f6 = getdvarint(@ "hash_3d15589b2e9a1400", 75);
  }

  namespace_d140b0f877922129::function_f80325596346f8e3(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  foreach(player in activity_instance.playerparticipants) {
    player setplayerdata(level.var_6f9b00680ed002d8, "operatorMissionStarted", "REV_BONGO_DEMPSEY_THREE", 1);
  }

  activity_instance.var_6806256def2ae9f6 = 0;
  activity_instance.var_9b240e308c76bfa8 = 0;
  namespace_91370be5565ac2ee::function_a0a94881bc380bbf(0, activity_instance);
  namespace_91370be5565ac2ee::updateprogress(0, activity_instance, activity_instance.var_332f929de1894b2b.var_6806256def2ae9f6);
  namespace_d140b0f877922129::function_2d3a0d2ebec9534b(activity_instance);
}

function private function_36e82b3eaa874d78(params) {
  activity_instance = self;
  agent = params.agent;

  if(!agent || agent.type != "zombie" || activity_instance.var_9b240e308c76bfa8) {
    return;
  }

  attacker = params.attacker;

  if(!isPlayer(attacker) || !activity_participation::function_e7fc1202ac164928(activity_instance, attacker)) {
    return;
  }

  activity_instance.var_6806256def2ae9f6++;
  namespace_91370be5565ac2ee::updateprogress(activity_instance.var_6806256def2ae9f6, activity_instance, activity_instance.var_332f929de1894b2b.var_6806256def2ae9f6);

  if(activity_instance.var_6806256def2ae9f6 >= activity_instance.var_332f929de1894b2b.var_6806256def2ae9f6) {
    activity_instance.var_9b240e308c76bfa8 = 1;
    level callback::callback(#"hash_fd40124149a96c8f", {
      #var_3511d5d55cc8dbe2: 1, #activityinstance: activity_instance
    });
  }
}

function private function_550394e5f1d931eb(params) {
  namespace_d140b0f877922129::onplayerkilled(self, params.victim);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_d140b0f877922129::function_da716dafcf40f8d2(activity_instance);
}

function private function_cf7e0fbbd1e7f02c(params) {
  namespace_d140b0f877922129::function_cabb96b963d2979f("REV_BONGO_DEMPSEY_THREE");
}

function private onsquadeliminated(params) {
  namespace_d140b0f877922129::onsquadeliminated("REV_BONGO_DEMPSEY_THREE");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_d140b0f877922129::function_7af74d49b1f930e9(activity_instance);
}

function private function_951e1e707f1f2e0a() {
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4a>", "<dev string:x50>", &function_18c209622fcc0232);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x71>", "<dev string:x83>", &function_51f0898a69db87dc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9f>", "<dev string:xb1>", &function_3ac7b7e37144688);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xcd>", "<dev string:xde>", &function_bfb20bc8419f3289);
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

    var_4eb4fb904b92f39e = getdvarint(@ "hash_977d3424f43168d2", 0);

    if(var_4eb4fb904b92f39e) {
      setDvar(@ "hash_977d3424f43168d2", 0);
      function_18c209622fcc0232(var_8dc1e280c03c37f1);
    }
  }
}

function private function_51f0898a69db87dc(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  var_4954d8298fe45ae5 = [];

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("<dev string:x102>");

    if(!activityinstance) {
      continue;
    }

    if(var_4954d8298fe45ae5[activityinstance.id]) {
      continue;
    }

    var_4954d8298fe45ae5[activityinstance.id] = 1;

    if(activityinstance.var_9b240e308c76bfa8) {
      continue;
    }

    activityinstance.var_6806256def2ae9f6++;
    namespace_91370be5565ac2ee::updateprogress(activityinstance.var_6806256def2ae9f6, activityinstance, activityinstance.var_332f929de1894b2b.var_6806256def2ae9f6);

    if(activityinstance.var_6806256def2ae9f6 >= activityinstance.var_332f929de1894b2b.var_6806256def2ae9f6) {
      activityinstance.var_9b240e308c76bfa8 = 1;
      level callback::callback(#"hash_fd40124149a96c8f", {
        #var_3511d5d55cc8dbe2: 1, #activityinstance: activityinstance
      });
    }
  }
}

function private function_3ac7b7e37144688(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("<dev string:x102>");

    if(!activityinstance || activityinstance.var_9b240e308c76bfa8) {
      continue;
    }

    activityinstance.var_6806256def2ae9f6 = activityinstance.var_332f929de1894b2b.var_6806256def2ae9f6;
    namespace_91370be5565ac2ee::updateprogress(activityinstance.var_6806256def2ae9f6, activityinstance, activityinstance.var_332f929de1894b2b.var_6806256def2ae9f6);
    activityinstance.var_9b240e308c76bfa8 = 1;
    level callback::callback(#"hash_fd40124149a96c8f", {
      #var_3511d5d55cc8dbe2: 1, #activityinstance: activityinstance
    });
    return;
  }
}

function private function_bfb20bc8419f3289(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_81dad986b18aa89(var_8dc1e280c03c37f1, "<dev string:x102>");
}

function private function_18c209622fcc0232(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_49bfdfbd9ca98114(var_8dc1e280c03c37f1, "<dev string:x102>");
}

# /