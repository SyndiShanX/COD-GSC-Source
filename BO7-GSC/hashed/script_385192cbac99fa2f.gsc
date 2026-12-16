/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_385192cbac99fa2f.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_74e6f1aa7cbd0a56;
#using script_ae3d6d8e8ba78b9;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\stationary_notes;

#namespace namespace_b37534a7c3b80907;

function private autoexec __init__system__() {
  system::register(#"hash_a5218aa97f06c13d", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  if(!issubstr("bongo", game_utility::getgametype())) {
    return;
  }

  activity_common::registeractivitytype("REV_BONGO_MASON_THREE", &activity_type_init);
}

function activity_type_init() {
  if(getdvarint(@ "hash_98cf11eec614d8ef", 0) || game_utility_mp::privatematch()) {
    return;
  }

  activity_common::function_944074f3079c1d4e("REV_BONGO_MASON_THREE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_BONGO_MASON_THREE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_BONGO_MASON_THREE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_BONGO_MASON_THREE", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06("wz_sat_bongo_mission_mason03", "BONGO_OPERATOR_MASON03_VARIANT");

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9)) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9 = [];
  }

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"])) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"] = {};
  }

  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_166f98c8f8ce7dfd = % "hash_797682d03976f2d";
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_3e59c5268003950a = [];
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_ac3cabe46a40321 = &function_fb6f9845d4b69ce;
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_9d2e44852a88ce03 = [];

  thread function_951e1e707f1f2e0a();

  thread function_af68a5f851f7c656();
  level callback::add(#"game_ended", &function_cf7e0fbbd1e7f02c);
  level callback::add(#"on_squad_eliminated", &onsquadeliminated);
  level callback::add("quest_item_used", &function_6c41fb1074085195);
  namespace_d140b0f877922129::function_a6c30643d0d1bdec("REV_BONGO_MASON_THREE");
}

function private function_6c41fb1074085195(params) {
  if(params.bundle.ref != "wz_consumable_mission_mason03_shirt") {
    return;
  }

  namespace_d140b0f877922129::function_6c41fb1074085195(self, "REV_BONGO_MASON_THREE", "BONGO_OPERATOR_MASON03_VARIANT");
}

function private function_fb6f9845d4b69ce(player, activityinstance) {
  return activityinstance.var_228bb0856f583012;
}

function private onsquadeliminated(params) {
  namespace_d140b0f877922129::onsquadeliminated("REV_BONGO_MASON_THREE");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].targetrank = 5;
  namespace_d140b0f877922129::function_f80325596346f8e3(activity_instance);
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function private function_af68a5f851f7c656() {
  thread function_9da725d6a38b8050();
  thread function_115ccec8d02cc94f();
}

function private function_9da725d6a38b8050() {
  level endon(#"game_ended");
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_c9fbb36a2137756a = utility::getStructArray("brloot_mission_character_mason03_shirt", "targetname");

  if(!level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_c9fbb36a2137756a) {
    assertmsg("<dev string:x24>");
    return;
  }

  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  var_de3ed55ade5cf461 = [];

  foreach(spawn in level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_c9fbb36a2137756a) {
    spawnpoint = getxhash("" + int(spawn.origin[0]) + "_" + int(spawn.origin[1]) + "_" + int(spawn.origin[2]));

    if(var_de3ed55ade5cf461[spawnpoint]) {
      continue;
    }

    namespace_d140b0f877922129::function_6926d8f89a57b5f5(spawn.origin, "REV_BONGO_MASON_THREE");
    var_de3ed55ade5cf461[spawnpoint] = 1;
  }
}

function private function_115ccec8d02cc94f() {
  level endon(#"game_ended");
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_20b7e3f2dfdae452 = utility::getStructArray("brloot_mission_character_mason03_heliport", "targetname");

  if(!level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_20b7e3f2dfdae452) {
    assertmsg("<dev string:x54>");
    return;
  }

  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_acb59894ad5809e8 = [];
  var_de3ed55ade5cf461 = [];

  foreach(spawnpoint in level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_20b7e3f2dfdae452) {
    spawnkey = getxhash("" + int(spawnpoint.origin[0]) + "_" + int(spawnpoint.origin[1]) + "_" + int(spawnpoint.origin[2]));

    if(var_de3ed55ade5cf461[spawnkey]) {
      continue;
    }

    function_c73caeaa0b61ecfd(spawnpoint.origin, spawnpoint.angles);
    var_de3ed55ade5cf461[spawnkey] = 1;
  }
}

function private function_c73caeaa0b61ecfd(origin, angles) {
  scriptable = spawnscriptable(%"brloot_mission_character_mason03_heliport", origin, angles);
  namespace_d140b0f877922129::function_8e5d45280dbbe155(scriptable, &function_889025e7b082992f);
  scriptable.noteid = 8;
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_acb59894ad5809e8[level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_acb59894ad5809e8.size] = scriptable;

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_f2f58bf9823da453)) {
    level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_f2f58bf9823da453 = [];
  }

  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_f2f58bf9823da453[level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_f2f58bf9823da453.size] = scriptable;
}

function private function_889025e7b082992f(player) {
  activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("REV_BONGO_MASON_THREE");

  if(!activityinstance || activityinstance.var_228bb0856f583012) {
    return;
  }

  activityinstance.var_228bb0856f583012 = 1;
  thread stationary_notes::snote_onuse(self, undefined, undefined, player, 0);
  level callback::callback(#"hash_fd40124149a96c8f", {
    #var_3511d5d55cc8dbe2: 1, #activityinstance: activityinstance
  });
  player waittill(#"note_closed");

  foreach(scriptable in level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_f2f58bf9823da453) {
    namespace_d140b0f877922129::function_6d65f2901017f45b(activityinstance, scriptable);
  }
}

function activity_begin() {
  activityinstance = self;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");

  foreach(player in activityinstance.playerparticipants) {
    player setplayerdata(level.var_6f9b00680ed002d8, "operatorMissionStarted", "REV_BONGO_MASON_THREE", 1);
  }

  activityinstance.var_228bb0856f583012 = 0;
  activityinstance.var_acb59894ad5809e8 = level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["REV_BONGO_MASON_THREE"].var_acb59894ad5809e8;
  namespace_91370be5565ac2ee::function_a0a94881bc380bbf(0, activityinstance);
  namespace_d140b0f877922129::function_2d3a0d2ebec9534b(activityinstance);
}

function private function_cf7e0fbbd1e7f02c(params) {
  namespace_d140b0f877922129::function_cabb96b963d2979f("REV_BONGO_MASON_THREE");
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_d140b0f877922129::function_da716dafcf40f8d2(activity_instance);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_d140b0f877922129::function_7af74d49b1f930e9(activity_instance);
}

function private function_951e1e707f1f2e0a() {
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x87>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xab>", "<dev string:xb1>", &function_64ae1cde6f924a64);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd0>", "<dev string:xe2>", &function_a85827eb924786c7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfc>", "<dev string:x10d>", &function_9541f373cd5dc31c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12f>", "<dev string:x13f>", &function_8e96f715e48c0b9a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14d>", "<dev string:x16d>", &function_f806a0ee713dc21f);
  devgui::function_77df7fe7dd273e10();
  level thread function_60251d3506f7495();
}

function private function_8e96f715e48c0b9a() {
  level endon(#"game_ended");

  while(true) {
    foreach(starter in level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["<dev string:x18a>"].var_3e59c5268003950a) {
      debug::sphere(starter.origin, 250, "<dev string:x1a0>");
    }

    wait 5;
  }
}

function private function_f806a0ee713dc21f() {
  level endon(#"game_ended");

  while(true) {
    foreach(starter in level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9["<dev string:x18a>"].var_acb59894ad5809e8) {
      debug::sphere(starter.origin, 250, "<dev string:x1a0>");
    }

    wait 5;
  }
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

    var_d7b44f7f1943d2b1 = getdvarint(@ "hash_9e8993f91859911", 0);

    if(var_d7b44f7f1943d2b1) {
      setDvar(@ "hash_9e8993f91859911", 0);
      function_64ae1cde6f924a64(var_8dc1e280c03c37f1);
    }
  }
}

function private function_a85827eb924786c7(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player namespace_d140b0f877922129::function_a6777c1e450f38eb("<dev string:x18a>");

    if(!activityinstance || activityinstance.var_228bb0856f583012) {
      continue;
    }

    activityinstance.var_228bb0856f583012 = 1;
    level callback::callback(#"hash_fd40124149a96c8f", {
      #var_3511d5d55cc8dbe2: 1, #activityinstance: activityinstance
    });
    return;
  }
}

function private function_9541f373cd5dc31c(var_8dc1e280c03c37f1) {
  namespace_d140b0f877922129::function_81dad986b18aa89(var_8dc1e280c03c37f1, "<dev string:x18a>");
}

function private function_64ae1cde6f924a64(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  if(!var_8dc1e280c03c37f1) {
    return;
  }

  namespace_d140b0f877922129::function_49bfdfbd9ca98114(var_8dc1e280c03c37f1, "<dev string:x18a>");

  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  if(!var_8dc1e280c03c37f1) {
    return;
  }

  castcontents = trace::create_contents(0, 1, 1, 0, 1, 0);

  foreach(player in var_8dc1e280c03c37f1) {
    if(!player.origin || !isPlayer(player)) {
      continue;
    }

    eyeposition = player getEye();
    playerforward = anglesToForward(player getplayerangles());
    castend = eyeposition + playerforward * 600;
    castresult = trace::ray_trace(eyeposition, castend, player, castcontents);

    if(!isDefined(castresult)) {
      continue;
    }

    if(castresult.size != 0) {
      castend = castresult["<dev string:x1a5>"] + playerforward * 0.1;
    }

    function_c73caeaa0b61ecfd(castend + (randomintrange(5, 25), randomintrange(5, 25), randomintrange(5, 25)), (0, 0, 0));
    return;
  }
}

# /