/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_22ed15caf7b638ea.gsc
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
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_485ebb3dc5c06cfe;

function private autoexec __init__system__() {
  system::register(#"hash_8d676f5c9002515f", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_BONGO_KAGAN_THREE", &activity_type_init);
}

function activity_type_init() {
  if(getdvarint(@ "hash_ce80d7e80552f8f6", 0) || game_utility_mp::privatematch()) {
    return;
  }

  activity_common::function_944074f3079c1d4e("REV_BONGO_KAGAN_THREE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_BONGO_KAGAN_THREE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_BONGO_KAGAN_THREE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_BONGO_KAGAN_THREE", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_329b48359dd33cc3", "BONGO_OPERATOR_MISSION_6_VARIANT1");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &function_550394e5f1d931eb, "REV_BONGO_KAGAN_THREE");

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9)) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9 = [];
  }

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_THREE"])) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_THREE"] = {};
  }

  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_THREE"].var_166f98c8f8ce7dfd = % "hash_b5bca0c596c25a6";
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_THREE"].var_3e59c5268003950a = [];
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_THREE"].var_ac3cabe46a40321 = &function_fb6f9845d4b69ce;
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_KAGAN_THREE"].targetrank = 5;

  thread function_951e1e707f1f2e0a();

  level callback::add(#"player_death", &function_2cac31b8bd17bd78);
  level callback::add("quest_item_used", &function_599cbcea46396590);
  level callback::add(#"game_ended", &function_cf7e0fbbd1e7f02c);
  level callback::add(#"on_squad_eliminated", &onsquadeliminated);
  namespace_d140b0f877922129::function_a6c30643d0d1bdec("REV_BONGO_KAGAN_THREE");
}

function private function_2cac31b8bd17bd78(params) {
  attacker = params.attacker;
  victim = params.victim;

  if(!isPlayer(attacker)) {
    return;
  }

  if(!namespace_d140b0f877922129::function_47de17c601c7222c(attacker, "REV_BONGO_KAGAN_THREE")) {
    return;
  }

  var_155cdc4ebc7b9e8a = ["target_hunt", "hop_vehicle_bounty"];
  var_1384637964ef9c21 = activity_participation::function_e8eabd79cc49540e(attacker);

  foreach(instanceid, info in var_1384637964ef9c21) {
    activity_instance = level.activities.instances[instanceid];

    if(!activity_instance || activity_instance.type != "BR_CONTRACT_BOUNTY") {
      continue;
    }

    if(!isDefined(function_f02c63b99c9614c9(var_155cdc4ebc7b9e8a, activity_instance.varianttag))) {
      continue;
    }

    if(victim != activity_instance.targetplayer) {
      continue;
    }

    dropchance = getdvarfloat(@ "hash_d87d4411700a9521", level.var_d847a874ce516a1b["REV_BONGO_KAGAN_THREE"].var_7c09add8925e28a9);
    var_f4ae39d843f53383 = randomfloatrange(0, 1) <= dropchance;

    if(!var_f4ae39d843f53383) {
      continue;
    }

    spawnposition = victim.origin;
    scriptable = namespace_d140b0f877922129::function_6926d8f89a57b5f5(spawnposition, "REV_BONGO_KAGAN_THREE");
  }
}

function private function_599cbcea46396590(params) {
  if(params.bundle.ref != "saw_consumable_operator_mission_6_pda_device") {
    return;
  }

  namespace_d140b0f877922129::function_6c41fb1074085195(self, "REV_BONGO_KAGAN_THREE", "BONGO_OPERATOR_MISSION_6_VARIANT1");
}

function private function_fb6f9845d4b69ce(player, activityinstance) {
  return activityinstance.var_3a54ef203197b9a2;
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);

  if(!isDefined(activity_instance.var_332f929de1894b2b.var_61187086ed42dee7)) {
    activity_instance.var_332f929de1894b2b.var_61187086ed42dee7 = getdvarint(@ "hash_e0f0b4208bfd843a", 3);
  }

  namespace_d140b0f877922129::function_f80325596346f8e3(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  foreach(player in activity_instance.playerparticipants) {
    player setplayerdata(level.var_6f9b00680ed002d8, "operatorMissionStarted", "REV_BONGO_KAGAN_THREE", 1);
  }

  activity_instance.var_61187086ed42dee7 = 0;
  activity_instance.var_3a54ef203197b9a2 = 0;
  namespace_91370be5565ac2ee::function_a0a94881bc380bbf(0, activity_instance);
  namespace_91370be5565ac2ee::updateprogress(0, activity_instance, activity_instance.var_332f929de1894b2b.var_61187086ed42dee7);
  namespace_d140b0f877922129::function_2d3a0d2ebec9534b(activity_instance);
}

function private function_da2ff809aed048f9(attacker, objweapon) {
  if(!isPlayer(attacker) || !objweapon) {
    return false;
  }

  var_5617f9d80d30cacf = attacker item_weapon::function_af299135a62729b8(objweapon);

  if(isDefined(var_5617f9d80d30cacf) && var_5617f9d80d30cacf != attacker.team) {
    return true;
  }

  return false;
}

function private function_550394e5f1d931eb(params) {
  activity_instance = self;
  namespace_d140b0f877922129::onplayerkilled(activity_instance, params.victim);

  if(activity_instance.var_3a54ef203197b9a2) {
    return;
  }

  if(isDefined(params.attacker) && params.attacker != params.victim && activity_participation::function_e7fc1202ac164928(activity_instance, params.attacker)) {
    objweapon = params.attacker.currentweapon;

    if(function_da2ff809aed048f9(params.attacker, objweapon)) {
      activity_instance.var_61187086ed42dee7++;
      namespace_91370be5565ac2ee::updateprogress(activity_instance.var_61187086ed42dee7, activity_instance, activity_instance.var_332f929de1894b2b.var_61187086ed42dee7);

      if(activity_instance.var_61187086ed42dee7 >= activity_instance.var_332f929de1894b2b.var_61187086ed42dee7) {
        activity_instance.var_3a54ef203197b9a2 = 1;
        level callback::callback(#"hash_fd40124149a96c8f", {
          #var_3511d5d55cc8dbe2: 1, #activityinstance: activity_instance
        });
      }
    }
  }
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_d140b0f877922129::function_da716dafcf40f8d2(activity_instance);
}

function private function_cf7e0fbbd1e7f02c(params) {
  namespace_d140b0f877922129::function_cabb96b963d2979f("REV_BONGO_KAGAN_THREE");
}

function private onsquadeliminated(params) {
  namespace_d140b0f877922129::onsquadeliminated("REV_BONGO_KAGAN_THREE");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_d140b0f877922129::function_7af74d49b1f930e9(activity_instance);
}

function private function_951e1e707f1f2e0a() {
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x48>", "<dev string:x4e>", &function_74d2bd5b58c6010c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6d>", "<dev string:x7f>", &function_1e1d7e90f062d73f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x99>", "<dev string:xab>", &function_a2e9b1c8772836ab);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc5>", "<dev string:xd6>", &function_fdc07334d6d09014);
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

    var_4eb4fb904b92f39e = getdvarint(@ "hash_a8985eef711b7dd1", 0);

    if(var_4eb4fb904b92f39e) {
      setDvar(@ "hash_a8985eef711b7dd1", 0);
      function_74d2bd5b58c6010c(var_8dc1e280c03c37f1);
    }
  }
}

function private function_1e1d7e90f062d73f(var_8dc1e280c03c37f1) {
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

    if(activityinstance.var_3a54ef203197b9a2) {
      continue;
    }

    activityinstance.var_61187086ed42dee7++;
    namespace_91370be5565ac2ee::updateprogress(activityinstance.var_61187086ed42dee7, activityinstance, activityinstance.var_332f929de1894b2b.var_61187086ed42dee7);

    if(activityinstance.var_61187086ed42dee7 >= activityinstance.var_332f929de1894b2b.var_61187086ed42dee7) {
      activityinstance.var_3a54ef203197b9a2 = 1;
      level callback::callback(#"hash_fd40124149a96c8f", {
        #var_3511d5d55cc8dbe2: 1, #activityinstance: activityinstance
      });
    }
  }
}

function private function_a2e9b1c8772836ab(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("<dev string:xf8>");

    if(!activityinstance || activityinstance.var_3a54ef203197b9a2) {
      continue;
    }

    activityinstance.var_61187086ed42dee7 = activityinstance.var_332f929de1894b2b.var_61187086ed42dee7;
    namespace_91370be5565ac2ee::updateprogress(activityinstance.var_61187086ed42dee7, activityinstance, activityinstance.var_332f929de1894b2b.var_61187086ed42dee7);
    activityinstance.var_3a54ef203197b9a2 = 1;
    level callback::callback(#"hash_fd40124149a96c8f", {
      #var_3511d5d55cc8dbe2: 1, #activityinstance: activityinstance
    });
    return;
  }
}

function private function_fdc07334d6d09014(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_81dad986b18aa89(var_8dc1e280c03c37f1, "<dev string:xf8>");
}

function private function_74d2bd5b58c6010c(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_49bfdfbd9ca98114(var_8dc1e280c03c37f1, "<dev string:xf8>");
}

# /