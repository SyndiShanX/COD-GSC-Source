/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_48f9d5bebaf0b897.gsc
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
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace namespace_485eba3dc5c06acb;

function private autoexec __init__system__() {
  system::register(#"hash_8d67705c90025312", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BONGO_OPERATOR_MISSION_5", &activity_type_init);
}

function init() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  deflist = namespace_9085ae059032a84f::function_326a5e04c9b438f5("BONGO_OPERATOR_MISSION_5");

  if(deflist.size == 0) {
    return;
  }

  var_21801058b31e9e6b = [];

  foreach(variant, def in deflist) {
    var_21801058b31e9e6b[var_21801058b31e9e6b.size] = variant;
  }

  foreach(variant in var_21801058b31e9e6b) {
    activity_instance_common::function_9b387cb1af0d5b4b(variant);
  }
}

function activity_type_init() {
  if(getdvarint(@ "hash_ce80d6e80552f6c3", 0) || game_utility_mp::privatematch()) {
    return;
  }

  activity_common::function_944074f3079c1d4e("BONGO_OPERATOR_MISSION_5", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BONGO_OPERATOR_MISSION_5", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BONGO_OPERATOR_MISSION_5", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BONGO_OPERATOR_MISSION_5", 3, &function_d4acef179eb9f9b2);
  activity_common::function_9fd46b47e0d8481d(7, &function_9af87475d798c56d);

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["BONGO_OPERATOR_MISSION_5"])) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["BONGO_OPERATOR_MISSION_5"] = {};
  }

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["BONGO_OPERATOR_MISSION_5"].poistructs)) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["BONGO_OPERATOR_MISSION_5"].poistructs = [];
  }

  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["BONGO_OPERATOR_MISSION_5"].poistructs["OPERATOR_MISSION_5_POI1"] = utility::getStruct("OPERATOR_MISSION_5_POI1", "script_noteworthy");
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["BONGO_OPERATOR_MISSION_5"].poistructs["OPERATOR_MISSION_5_POI2"] = utility::getStruct("OPERATOR_MISSION_5_POI2", "script_noteworthy");
  thread init();
  namespace_d140b0f877922129::function_a6c30643d0d1bdec("BONGO_OPERATOR_MISSION_5");
}

function private function_9af87475d798c56d(relevantparameters) {
  activity_participation::function_d9a1042dcc00e541(relevantparameters);
  activity_instance = relevantparameters[0];
  interactscriptables = relevantparameters[1];
  activity_instance.var_e81b4f88cb7e0823 = interactscriptables;
  activity_instance thread function_3fcbf5ededf07606();

  if(!(getdvarint(@ "hash_8399c43fb235fee2", 0) == 1)) {
    return;
  }

  spawnchance = getdvarfloat(@ "hash_4a4774a251abd369", 0.5);
  var_fa24a4cd1f4011c8 = randomfloatrange(0, 1) <= spawnchance;

  if(!var_fa24a4cd1f4011c8) {
    foreach(interactscriptable in interactscriptables) {
      if(isDefined(interactscriptable)) {
        interactscriptable setscriptablepartstate("nexus_activity_joiner_phone", "visible_no_icon");
        interactscriptable function_7653c765b6c7b815();
      }
    }

    return;
  }
}

function private function_3fcbf5ededf07606() {
  activity_instance = self;
  activity_instance endon(#"hash_8e936085d447aaa");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(true) {
    interval = getdvarfloat(@ "hash_eafdffe4cd1c5633", 9);
    wait interval;

    foreach(var_bbc264f4bd50f301 in activity_instance.var_e81b4f88cb7e0823) {
      if(isDefined(var_bbc264f4bd50f301)) {
        playsoundatpos(var_bbc264f4bd50f301.origin, "evt_sat_bo_phone_ring");
      }
    }
  }
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_11169ae0af2b5d18 = level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["BONGO_OPERATOR_MISSION_5"].poistructs[activity_instance.varianttag];
  activity_instance.var_d989f9f26d1a3d86 = getentitylessscriptablearray(activity_instance.var_11169ae0af2b5d18.targetname, "target");

  for(i = 0; i < activity_instance.var_d989f9f26d1a3d86.size; i++) {
    scriptable = activity_instance.var_d989f9f26d1a3d86[i];
    interaction::function_2558ae94964fd952(scriptable, &function_3b9a46b789a0b8f1);
    scriptable function_7653c765b6c7b815();

    foreach(player in level.players) {
      scriptable function_d6a7b7ef13a57f38(player);
    }
  }

  namespace_d140b0f877922129::function_f80325596346f8e3(activity_instance);
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance notify(#"hash_8e936085d447aaa");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  foreach(player in activity_instance.playerparticipants) {
    player setplayerdata(level.var_6f9b00680ed002d8, "operatorMissionStarted", "BONGO_OPERATOR_MISSION_5", 1);
  }

  activityjoininteracts = level.activities.var_3a2ba6751c464ab7[self.id] ?? [];

  foreach(var_bbc264f4bd50f301 in activityjoininteracts) {
    var_bbc264f4bd50f301 setscriptablepartstate("nexus_activity_joiner_phone", "visible_no_icon");
    var_bbc264f4bd50f301 function_7653c765b6c7b815();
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
  activity_instance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("BONGO_OPERATOR_MISSION_5");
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
  devgui::function_502a7d5e4d9dfa5b("<dev string:x46>", "<dev string:x5a>", &function_5b7d9a27fef07ca9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x75>", "<dev string:x86>", &function_cf13fa7f76045736);
  devgui::function_77df7fe7dd273e10();
}

function private function_5b7d9a27fef07ca9(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  var_4954d8298fe45ae5 = [];

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("<dev string:xa6>");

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

function private function_cf13fa7f76045736(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_81dad986b18aa89(var_8dc1e280c03c37f1, "<dev string:xa6>");
}

# /