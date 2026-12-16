/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a7771b340b2999c.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_74e6f1aa7cbd0a56;
#using script_ae3d6d8e8ba78b9;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\loot\common_item;

#namespace namespace_485eb53dc5c05fcc;

function private autoexec __init__system__() {
  system::register(#"hash_8d67755c90025b91", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_BONGO_DEMPSEY_TWO", &activity_type_init);
}

function init() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  var_17167ff6115b2e7b = level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_TWO"].var_cbd9e5ad8221acb2;
  spawncount = getdvarint(@ "hash_d388513031ce3f3e", 2);
  var_668497edb96e293f = [];

  while(var_668497edb96e293f.size < spawncount && var_17167ff6115b2e7b.size > 0) {
    randomindex = randomint(var_17167ff6115b2e7b.size);
    var_668497edb96e293f[var_668497edb96e293f.size] = var_17167ff6115b2e7b[randomindex];
    var_17167ff6115b2e7b[randomindex] = undefined;

    if(isint(randomindex)) {
      function_cdc669dbc8ea2101(var_17167ff6115b2e7b);
    }
  }

  foreach(struct in var_668497edb96e293f) {
    spawn_options = common_item::function_bc5ff2958b71a708(struct.origin);
    scriptable = common_item::function_61c2c0251e742ffd(%"hash_34dce2f35b546dd4", 1, spawn_options);
  }

  level.var_d989f9f26d1a3d86 = getentitylessscriptablearray("OPERATOR_MISSION_8_PAINT_CANS", "script_noteworthy");

  foreach(scriptable in level.var_d989f9f26d1a3d86) {
    interaction::function_2558ae94964fd952(scriptable, &function_3b9a46b789a0b8f1);
    scriptable function_7653c765b6c7b815();

    foreach(player in level.players) {
      scriptable function_d6a7b7ef13a57f38(player);
    }
  }
}

function function_599cbcea46396590(params) {
  if(params.bundle.ref != "saw_consumable_operator_mission_8_dog_tag") {
    return;
  }

  namespace_d140b0f877922129::function_6c41fb1074085195(self, "REV_BONGO_DEMPSEY_TWO", "BONGO_OPERATOR_MISSION_8_VARIANT1");
}

function activity_type_init() {
  if(getdvarint(@ "hash_ce80e1e805530ef4", 0) || game_utility_mp::privatematch()) {
    return;
  }

  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_TWO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_TWO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_TWO", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_BONGO_DEMPSEY_TWO", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_329b56359dd3548d", "BONGO_OPERATOR_MISSION_8_VARIANT1");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &function_550394e5f1d931eb, "REV_BONGO_DEMPSEY_TWO");
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_TWO"] = {};
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_TWO"].var_cbd9e5ad8221acb2 = utility::getStructArray("OPERATOR_MISSION_8_DOG_TAG_SPAWN", "script_noteworthy");
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_TWO"].var_166f98c8f8ce7dfd = % "hash_34dce2f35b546dd4";
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_DEMPSEY_TWO"].var_3e59c5268003950a = [];

  thread function_951e1e707f1f2e0a();

  level callback::add("quest_item_used", &function_599cbcea46396590);
  level thread init();
  namespace_d140b0f877922129::function_a6c30643d0d1bdec("REV_BONGO_DEMPSEY_TWO");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_d989f9f26d1a3d86 = getentitylessscriptablearray("OPERATOR_MISSION_8_PAINT_CANS", "script_noteworthy");
  namespace_d140b0f877922129::function_f80325596346f8e3(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  foreach(player in activity_instance.playerparticipants) {
    player setplayerdata(level.var_6f9b00680ed002d8, "operatorMissionStarted", "REV_BONGO_DEMPSEY_TWO", 1);
  }

  activity_instance.progresscount = 0;
  activity_instance.var_acb59894ad5809e8 = [];

  for(i = 0; i < activity_instance.var_d989f9f26d1a3d86.size; i++) {
    activity_instance.var_acb59894ad5809e8[activity_instance.var_acb59894ad5809e8.size] = activity_instance.var_d989f9f26d1a3d86[i];
  }

  namespace_d140b0f877922129::function_2d3a0d2ebec9534b(activity_instance, "useable");
  activityvariantdefinition = activity_instance namespace_9085ae059032a84f::function_837a0c8626c9b419();
  var_f2d9e7c8174d06a3 = namespace_9085ae059032a84f::function_d32fa66f2924c90d(activityvariantdefinition);

  if(!isDefined(var_f2d9e7c8174d06a3)) {
    return;
  }

  activityindex = function_43b5ed5a14a56573(#"hash_4411c2664941d558", var_f2d9e7c8174d06a3);
  players = activity_instance.playerparticipants;
  namespace_e55955ff7520be97::function_674cca638cafcae3(players, activity_instance, "ui_activity_index", activityindex, -1);
  namespace_91370be5565ac2ee::updateprogress(0, activity_instance, 10);
  activity_instance namespace_d140b0f877922129::function_ccbc489c228fd653(activity_instance.var_d989f9f26d1a3d86);
}

function function_3b9a46b789a0b8f1(player) {
  activity_instance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("REV_BONGO_DEMPSEY_TWO");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  scriptable = self;

  foreach(var_5f02c97fead5e121 in activity_instance.playerparticipants) {
    scriptable disablescriptableplayeruse(var_5f02c97fead5e121);

    if(scriptable scriptablemaskallowed()) {
      scriptable function_d6a7b7ef13a57f38(var_5f02c97fead5e121);
    }
  }

  currentcount = activity_instance.progresscount + 1;
  activity_instance.progresscount = currentcount;
  namespace_91370be5565ac2ee::updateprogress(currentcount, activity_instance, 10);
  player playsoundtoplayer("evt_sat_bo_spraycan_pickup", player);

  if(currentcount == 10) {
    foreach(var_5f02c97fead5e121 in activity_instance.playerparticipants) {
      activity_instance game_utility::questcircle_hidefromplayer(var_5f02c97fead5e121);
    }

    activity_instance_common::endactivity(activity_instance, 1);
  }
}

function function_550394e5f1d931eb(params) {
  namespace_d140b0f877922129::onplayerkilled(self, params.victim);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_d140b0f877922129::function_da716dafcf40f8d2(activity_instance);
  activityvariantdefinition = activity_instance namespace_9085ae059032a84f::function_837a0c8626c9b419();
  var_f2d9e7c8174d06a3 = namespace_9085ae059032a84f::function_d32fa66f2924c90d(activityvariantdefinition);

  if(!isDefined(var_f2d9e7c8174d06a3)) {
    return;
  }

  players = activity_instance.playerparticipants;
  namespace_e55955ff7520be97::function_674cca638cafcae3(players, activity_instance, "ui_activity_index", -1, -1);
  activity_instance game_utility::questcircle_hidefromall();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_d140b0f877922129::function_7af74d49b1f930e9(activity_instance);
}

function private function_951e1e707f1f2e0a() {
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x48>", "<dev string:x4e>", &function_cdd89f140d97000b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6d>", "<dev string:x81>", &function_991413b9ad85b124);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9e>", "<dev string:xaf>", &function_3d4283d4519f3673);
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

    var_4eb4fb904b92f39e = getdvarint(@ "hash_977d3524f4316b05", 0);

    if(var_4eb4fb904b92f39e) {
      setDvar(@ "hash_977d3524f4316b05", 0);
      function_cdd89f140d97000b(var_8dc1e280c03c37f1);
    }
  }
}

function private function_991413b9ad85b124(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  var_4954d8298fe45ae5 = [];

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("<dev string:xd1>");

    if(!activityinstance) {
      continue;
    }

    if(var_4954d8298fe45ae5[activityinstance.id]) {
      continue;
    }

    var_4954d8298fe45ae5[activityinstance.id] = 1;
    currentcount = activityinstance.progresscount + 1;
    activityinstance.progresscount = currentcount;
    namespace_91370be5565ac2ee::updateprogress(currentcount, activityinstance, 10);

    if(currentcount >= 10) {
      activity_instance_common::endactivity(activityinstance, 1);
    }
  }
}

function private function_3d4283d4519f3673(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_81dad986b18aa89(var_8dc1e280c03c37f1, "<dev string:xd1>");
}

function private function_cdd89f140d97000b(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_49bfdfbd9ca98114(var_8dc1e280c03c37f1, "<dev string:xd1>");
}

# /