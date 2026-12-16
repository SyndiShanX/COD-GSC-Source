/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_430a91bb3cca0f9d.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_4a3480d2e0833b9b;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;

#namespace namespace_d370a52623bdb053;

function private autoexec __init__system__() {
  system::register(#"hash_77f09da33840da5a", #"activity_common", &init, undefined);
}

function private init() {
  activity_common::registeractivitytype("WZ_CONTRACT_IRONCLAD_CRASH_SITE_PHASE", &activity_type_init);
}

function private activity_type_init() {
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_CRASH_SITE_PHASE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_CRASH_SITE_PHASE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_CRASH_SITE_PHASE", 2, &function_e41c4c348649ca8d);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_CRASH_SITE_PHASE", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_46d7c173f1f4b5fc", "cq_crash_site_decoy");
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_7c9548c79df52c3d", "cq_crash_site_explode");
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_4cb2c43c17cae363", "cq_crash_site_isotope");
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_7f8e5fdf686cbce5", "cq_crash_site_generic");

  function_e843548d6ce02b75();
}

function private activity_setup() {
  activity = self;
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  activity.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  assert(activity.var_332f929de1894b2b.var_d912bf2a672aedba, "<dev string:x24>");
  activity.analytics = {};
  additionalspawndata = activity_instance_common::function_a45920af4495e9f(activity);

  while(gettime() < (additionalspawndata.minstarttime ?? 0)) {
    wait 1;
  }

  var_8d3cb462fdc3bf0b = additionalspawndata.origin ?? activity_instance_common::function_776ee11e7acc64a5(activity);
  var_de904733ae772326 = anglesToForward(additionalspawndata.angles ?? (0, 0, 0));
  spawnoffset = activity.var_332f929de1894b2b.horizontaloffset * var_de904733ae772326 + (0, 0, activity.var_332f929de1894b2b.verticaloffset);
  spawnorigin = var_8d3cb462fdc3bf0b + spawnoffset;
  activity function_84435eabebcc1992(spawnorigin, var_8d3cb462fdc3bf0b);
  activity_instance_common::function_46135a69bddfec2c(activity);
}

function private function_84435eabebcc1992(spawnorigin, var_8d3cb462fdc3bf0b) {
  activity = self;
  activity.analytics.start_time = gettime();
  contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1);
  groundtrace = br_public::function_3881e27a5abdb6ff(var_8d3cb462fdc3bf0b, 5000, -5000, contents);
  var_8d3cb462fdc3bf0b = groundtrace["position"];
  impactnormal = groundtrace["normal"] ?? (0, 0, 1);
  payload = [#"teamselect", level.elite_ironclad.var_d87e380efda88326 ?? "axis"];
  activity.droneanchor = spawn("script_model", spawnorigin);
  activity.droneanchor setModel(activity.var_332f929de1894b2b.dronemodel);
  activity.droneanchor forcenetfieldhighlod(1);
  droneangles = vectortoangles(var_8d3cb462fdc3bf0b - spawnorigin);
  activity.droneanchor rotateTo(droneangles, 0.1);
  activity.var_d912bf2a672aedba = activity.droneanchor getlinkedscriptableinstance();
  activity.var_d912bf2a672aedba.activity = activity;
  activity.var_d912bf2a672aedba setscriptablepartstate("drone", "flying");
  var_188b36f6a8c963d = activity.droneanchor gettagorigin("tag_nose_tip") + (0, 0, 20) - activity.droneanchor.origin;
  activity.objectivescriptable = spawnscriptable(activity.var_332f929de1894b2b.objectivescriptable, var_188b36f6a8c963d, (0, 0, 0), activity.droneanchor, payload);
  var_e644af5f106e4090 = activity.var_332f929de1894b2b.var_e4151888d1db13b2;
  activity.droneanchor moveTo(var_8d3cb462fdc3bf0b, var_e644af5f106e4090);
  activity.droneanchor waittill(#"movedone");
  var_d40d553e25232d45 = var_8d3cb462fdc3bf0b - spawnorigin;
  var_72ae21a1d0e13a0a = vectorcross(var_d40d553e25232d45, impactnormal);
  var_d40d553e25232d45 = vectorcross(impactnormal, var_72ae21a1d0e13a0a);
  activity.droneanchor rotateTo(vectortoangles(var_d40d553e25232d45), 0.1);
  inflictor = spawn("script_origin", var_8d3cb462fdc3bf0b);
  inflictor.team = "team_hundred_ninety";
  radiusdamage(var_8d3cb462fdc3bf0b, activity.var_332f929de1894b2b.var_b636b224bf90c8aa, activity.var_332f929de1894b2b.var_c32c339a4058aed8, activity.var_332f929de1894b2b.var_70861c0703a20042, inflictor, "MOD_EXPLOSIVE", undefined, 0, 0);
  inflictor delete();
  earthquake(activity.var_332f929de1894b2b.var_e1b54aa40c2c5e22, activity.var_332f929de1894b2b.var_70da7ea5d761b19a, var_8d3cb462fdc3bf0b, activity.var_332f929de1894b2b.var_58b73e9aef1dbd9b);
  playrumbleonposition("damage_heavy", var_8d3cb462fdc3bf0b);
  activity.var_d912bf2a672aedba setscriptablepartstate("drone", "explode");
  var_8e344ccc29b72241 = getEnt("champ_quest_drone_crashed_01", "targetname");
  var_e47ac8eeffb763b9 = vectorNormalize(impactnormal) * 27 + vectorNormalize(var_72ae21a1d0e13a0a) * 43 - vectorNormalize(var_d40d553e25232d45) * 27;
  collision = spawn("script_model", activity.droneanchor.origin + var_e47ac8eeffb763b9);
  collision.angles = vectortoangles(var_d40d553e25232d45);
  collision clonebrushmodeltoscriptmodel(var_8e344ccc29b72241);
  function_27215fd2a657f1b9();
}

function private function_27215fd2a657f1b9() {
  if(level.elite_ironclad.var_19fbf41a40c9aaf4) {
    return;
  }

  hud_util::showsplashtoallexceptteam(level.elite_ironclad.var_d87e380efda88326, #"hash_f867a2ffb4757aa9", undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  level.elite_ironclad.var_19fbf41a40c9aaf4 = 1;
}

function private activity_begin() {
  activity = self;
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  wait 4;
  var_cbf2696af3924e4b = activity.droneanchor gettagorigin("tag_turret_null") + (0, 0, 30);
  interact = interaction::register_interact(var_cbf2696af3924e4b, 100, &function_41cdbebf0a2d6a8a, &function_7c6c1dcef498b4c);
  interact setusefov(activity.var_332f929de1894b2b.var_c85e594571065d3f);
  interact setuserange(activity.var_332f929de1894b2b.var_89836b2e8b84b281);
  interact setusepriority(-2);
  interact sethintdisplayrange(activity.var_332f929de1894b2b.var_89836b2e8b84b281);
  interact sethintonobstruction("show");
  interact sethintdisplayrange(500);
  interact setCursorHint("HINT_BUTTON");
  interact setuseholdduration(activity.var_332f929de1894b2b.var_831125c68bd3a519);
  interact.activity = self;
  activity.interact = interact;

  if(getdvarint(@ "hash_690d7a4c938829b2", 1)) {
    interact disableplayeruseforallplayers();

    foreach(player in level.teamdata[level.elite_ironclad.var_d87e380efda88326]["players"]) {
      interact enableplayeruse(player);
    }
  } else {
    interact enableplayeruseforallplayers();
  }

  activity.var_d912bf2a672aedba function_dc47ca2beac60417(1);
  activity thread function_6b9f6bd3769cf431();
}

function private function_6b9f6bd3769cf431() {
  activity = self;
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  activity endon(#"interact");
  origin = activity_instance_common::function_776ee11e7acc64a5(activity);

  while(!br_circle::function_6bf5d4e680297398(origin, br_circle::getdangercircleorigin(), max(0, br_circle::getdangercircleradius() + 500))) {
    wait 1;
  }

  wait 5;

  if(getdvarint(@ "hash_5df5fc871adbf3f3", 0) == 1) {
    function_ea529310a25b48c8(0);
    return;
  }

  activity.ended_reason = "Gas";
  activity_instance_common::endactivity(activity, 0);
}

function private function_e41c4c348649ca8d() {
  activity = self;
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");

  if(activity.var_d912bf2a672aedba) {
    activity.var_d912bf2a672aedba function_dc47ca2beac60417(0);
  }

  a = activity.analytics;
  origin = activity_instance_common::function_776ee11e7acc64a5(activity);
  dlog_recordevent("dlog_event_br_elite_ironclad_crash_site", ["start_time", a.start_time ?? 0, "opened_time", a.opened_time ?? 0, "crash_type", a.crash_type ?? "unknown", "ended_reason", a.ended_reason ?? "unknown", "opened_by", a.opened_by ?? 0, "x", origin[0], "y", origin[1], "z", origin[2]]);

  if(activity.successfullycompleted) {
    if(activity.var_332f929de1894b2b.var_8aa44f37c2b20275) {
      hud_util::showsplashtoallexceptteam(activity.team, activity.var_332f929de1894b2b.var_8aa44f37c2b20275, undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
    }

    function_ea529310a25b48c8(1);
  }
}

function private function_d4acef179eb9f9b2() {
  activity = self;
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");

  if(isent(activity.ExclusionZone)) {
    exclusion_zones::function_5fc2ac1152c0aa19(activity.ExclusionZone);
  }

  if(activity.droneanchor) {
    if(activity.var_d912bf2a672aedba) {
      activity.var_d912bf2a672aedba scriptableclearparententity();
    }

    activity.droneanchor delete();
  }

  if(activity.var_d912bf2a672aedba) {
    activity.var_d912bf2a672aedba freescriptable();
  }

  if(activity.interact) {
    activity.interact delete();
  }
}

function private function_ea529310a25b48c8(success) {
  foreach(activity in level.activities.instances) {
    if(activity_instance_common::getactivitytype(activity) != "WZ_CONTRACT_IRONCLAD_CRASH_SITE_PHASE") {
      continue;
    }

    if(activity.analytics) {
      activity.analytics.ended_reason = success ? "Isotope Taken" : "Gas (secondary)";
    }

    if(activity_instance_common::getactivitystate(activity) == "Active") {
      activity_instance_common::endactivity(activity, success);
      continue;
    }

    if(activity_instance_common::getactivitystate(activity) == "Idle" || activity_instance_common::getactivitystate(activity) == "Spawned") {
      activity_instance_common::function_9aeeabe50fc9cc3e(activity);
    }
  }
}

function private function_7c6c1dcef498b4c(interact, player) {
  if(activity_instance_common::getactivitystate(interact.activity) == "Active") {
    return {
      #string: &"BR_ELITE_IRONCLAD/CRASH_SITE_INTERACT_HINT", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_41cdbebf0a2d6a8a(player) {
  activity = self.activity;
  activity notify(#"interact");

  if(activity_instance_common::getactivitystate(activity) != "Active") {
    return;
  }

  if(self.opened) {
    return;
  }

  self.opened = 1;
  scriptable = activity.var_d912bf2a672aedba;
  var_9ac3f19a48889292 = activity.var_332f929de1894b2b.var_8b9eeaed01cca0a7[0].variant_object;
  activity.analytics.opened_time = gettime();
  activity.analytics.ended_reason = "Opened";
  activity.analytics.opened_by = player getplayerunoid();

  switch (var_9ac3f19a48889292.type) {
    case #"hash_ea256e4dfdcd4d77":
      scriptable function_28a47daea983eb41(player);
      break;
    case #"hash_c9bdec2b0d7cb706":
      scriptable function_51688f72b3304aae(player);
      break;
    case #"hash_2907d09f733ad254":
      scriptable function_74a60e71df43b98(player);
      break;
    case #"hash_905ceab4f05782fa":
      if(!isDefined(level.elite_ironclad.var_dbbb053f04b8dada)) {
        level.elite_ironclad.var_dbbb053f04b8dada = 0;
      }

      switch (level.elite_ironclad.var_dbbb053f04b8dada) {
        case 0:
          scriptable function_28a47daea983eb41(player);
          break;
        case 1:
          scriptable function_51688f72b3304aae(player);
          break;
        case 2:
          scriptable function_74a60e71df43b98(player);
          break;
        default:
          assertmsg("<dev string:x4f>");
          break;
      }

      level.elite_ironclad.var_dbbb053f04b8dada++;
      break;
    default:
      assertmsg("<dev string:x71>");
      break;
  }
}

function private function_28a47daea983eb41(player) {
  activity = self.activity;
  activity.analytics.crash_type = "decoy";
  activity.var_d912bf2a672aedba function_dc47ca2beac60417(0);
  self setscriptablepartstate("variants", "steam");
  activity namespace_3192fb6d0258167::function_cb4750c84882dd07("crash_site_decoy", [player]);
}

function private function_51688f72b3304aae(player) {
  activity = self.activity;
  activity.analytics.crash_type = "explode";
  activity.var_d912bf2a672aedba function_dc47ca2beac60417(0);
  self setscriptablepartstate("variants", "explode");
  var_9ac3f19a48889292 = activity.var_332f929de1894b2b.var_8b9eeaed01cca0a7[0].variant_object;
  damageorigin = self.origin + (0, 0, 50);
  inflictor = spawn("script_origin", damageorigin);
  inflictor.team = "team_hundred_ninety";
  radiusdamage(damageorigin, var_9ac3f19a48889292.var_168114e449fa7d24, var_9ac3f19a48889292.var_511aa83aee8bac7e, var_9ac3f19a48889292.var_dc733e056de9baac, inflictor, "MOD_EXPLOSIVE", undefined, 0, 0);
  inflictor delete();
  level thread function_4bbeb7c4ef145c15(activity, self.origin);
  activity namespace_3192fb6d0258167::function_cb4750c84882dd07("crash_site_explode", [player]);
}

function private function_74a60e71df43b98(player) {
  activity = self.activity;
  activity.analytics.crash_type = "isotope";
  activity.var_d912bf2a672aedba function_dc47ca2beac60417(0);
  self setscriptablepartstate("variants", "isotope spawn");
  wait 0.4;
  origin = activity.droneanchor gettagorigin("tag_turret_null");
  spawnoptions = common_item::function_65c7b093a7001815(origin);
  spawnoptions.critical = 1;
  scriptable = common_item::function_61c2c0251e742ffd(%"hash_5fb15d7c2a806cf5", 1, spawnoptions);
  activity.var_bb1d8da7823929c3.var_1a77745498fc23c.var_649e7425ef553196 = scriptable.type;
  activity namespace_3192fb6d0258167::function_cb4750c84882dd07("crash_site_isotope", [player]);
}

function private function_dc47ca2beac60417(usable) {
  if(usable) {
    self setscriptablepartstate("drone", "usable");
    return;
  }

  self.activity.interact disableplayeruseforallplayers();
  self setscriptablepartstate("drone", "inactive");
  self.activity.objectivescriptable calloutmarkerping::function_608710c894185549();
  self.activity.objectivescriptable setscriptablepartstate("objective", "hidden");
}

function private function_4bbeb7c4ef145c15(activity, origin) {
  var_9ac3f19a48889292 = activity.var_332f929de1894b2b.var_8b9eeaed01cca0a7[0].variant_object;
  var_cd373ee20eadd44a = var_9ac3f19a48889292.var_ee9c38a1105e1406 * 2;
  var_e57a27720b8d6564 = exclusion_zones::function_13326ea977bfb539(origin, (0, 0, 0), (0, 0, 0), 1, 1, 2);
  activity.ExclusionZone = level.exclusionzones[var_e57a27720b8d6564];
  activity.ExclusionZone exclusion_zones::function_a1a887e23f767ba0((var_cd373ee20eadd44a, var_cd373ee20eadd44a, var_cd373ee20eadd44a), var_9ac3f19a48889292.var_47fe3811c99b4151);
  wait var_9ac3f19a48889292.var_47fe3811c99b4151;
  activity.ExclusionZone exclusion_zones::function_a1a887e23f767ba0((0, 0, 0), var_9ac3f19a48889292.var_d0d09b9a64ca87c0);
  wait var_9ac3f19a48889292.var_d0d09b9a64ca87c0;

  if(isent(activity.ExclusionZone)) {
    exclusion_zones::function_5fc2ac1152c0aa19(activity.ExclusionZone);
    activity.ExclusionZone = undefined;
  }
}

function private function_e843548d6ce02b75() {
  devgui::function_9082edeb5db93280("<dev string:x8a>");
  devgui::function_cd4e263c1f3018ae("<dev string:xd0>", "<dev string:xe1>" + "<dev string:xe8>" + "<dev string:xfc>", &function_9a1aff0bf0994844);
  devgui::function_cd4e263c1f3018ae("<dev string:x102>", "<dev string:xe1>" + "<dev string:x115>" + "<dev string:xfc>", &function_9a1aff0bf0994844);
  devgui::function_cd4e263c1f3018ae("<dev string:x12b>", "<dev string:xe1>" + "<dev string:x13e>" + "<dev string:xfc>", &function_9a1aff0bf0994844);
  devgui::function_cd4e263c1f3018ae("<dev string:x154>", "<dev string:xe1>" + "<dev string:xe8>" + "<dev string:x167>", &function_9a1aff0bf0994844);
  devgui::function_cd4e263c1f3018ae("<dev string:x16e>", "<dev string:xe1>" + "<dev string:x181>" + "<dev string:xfc>", &function_9a1aff0bf0994844);
  devgui::function_cd4e263c1f3018ae("<dev string:x197>", "<dev string:x1b9>", &function_daca743698b07c84);
  devgui::function_cd4e263c1f3018ae("<dev string:x1cd>", "<dev string:x1ec>", &function_daca743698b07c84);
  devgui::function_cd4e263c1f3018ae("<dev string:x201>", "<dev string:x21f>", &function_a168e65f19c4fe17);
  devgui::function_cd4e263c1f3018ae("<dev string:x239>", "<dev string:x25c>", &function_a168e65f19c4fe17);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x277>", "<dev string:x289>", &function_2fb6ea6961d5c213, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x29b>", "<dev string:x2b1>", &function_2dd0c65ae56681ba);
  devgui::function_77df7fe7dd273e10();
}

function private function_9a1aff0bf0994844(params) {
  activityvariant = params[0];
  var_7a80bc34c741ba44 = params[1] == "<dev string:x2c1>";
  player = level.players[0];
  bestdistance = undefined;

  foreach(struct in level.elite_ironclad.script_structs["<dev string:x2c6>"]) {
    distance = distance2dsquared(player.origin, struct.origin);

    if(!isDefined(bestdistance) || distance < bestdistance) {
      bestdistance = distance;
      beststruct = struct;
    }
  }

  location = beststruct.origin ?? anglesToForward(player.angles) * 250 + player.origin;
  sphere(beststruct.origin, 55, (1, 1, 0), 0, 200);
  print3d(beststruct.origin + (0, 0, 40), "<dev string:x2da>", (1, 1, 1), 1, 1, 200, 1);
  activity = activity_instance_common::function_9b387cb1af0d5b4b(activityvariant, location, {
    #angles: beststruct.angles ?? (0, 0, 0), #origin: location
  });

  if(var_7a80bc34c741ba44) {
    activity_participation::function_bc67362dace4370c(activity, player);
  }
}

function private function_2dd0c65ae56681ba(params) {
  foreach(struct in level.elite_ironclad.script_structs["<dev string:x2c6>"]) {
    var_dd0cc7dd327a0391 = activity_instance_common::function_9b387cb1af0d5b4b("<dev string:xe8>", struct.origin, {
      #angles: struct.angles, #origin: struct.origin
    });
    var_dd0cc7dd327a0391.objectivescriptable setscriptablepartstate("<dev string:x2ee>", "<dev string:x2f8>");
    waitframe();
  }
}

function private function_2fb6ea6961d5c213(params) {
  while(true) {
    foreach(struct in level.elite_ironclad.script_structs["<dev string:x2c6>"]) {
      sphere(struct.origin, 45, (1, 0, 0), 0, 21);
      print3d(struct.origin, "<dev string:x2ff>" + (struct.script_index ?? "<dev string:x317>"), (1, 1, 1), 1, 1, 21, 1);
    }

    wait 1;
  }
}

function private function_daca743698b07c84(params) {
  success = params[0] == "<dev string:x2c1>";
  player = level.players[0];
  var_79c089db5027ef57 = [];

  foreach(activityinstance in activity_common::function_394486cf35d84dc8()) {
    if(activity_instance_common::getactivitytype(activityinstance) != "<dev string:x318>") {
      continue;
    }

    if(activity_instance_common::getactivitystate(activityinstance) != "<dev string:x33e>") {
      continue;
    }

    var_79c089db5027ef57[var_79c089db5027ef57.size] = activityinstance;
  }

  if(var_79c089db5027ef57.size == 0) {
    return;
  }

  closestinstance = activity_common::function_3eba33db536a1da6(player.origin, var_79c089db5027ef57);

  if(closestinstance) {
    activity_instance_common::endactivity(closestinstance, success);
  }
}

function private function_a168e65f19c4fe17(params) {
  var_9654ce52a9d367cc = params[0] == "<dev string:x2c1>";
  player = level.players[0];

  foreach(activityinstance in activity_common::function_394486cf35d84dc8()) {
    if(activity_instance_common::getactivitytype(activityinstance) != "<dev string:x318>") {
      continue;
    }

    if(activity_instance_common::getactivitystate(activityinstance) != "<dev string:x33e>") {
      continue;
    }

    if(var_9654ce52a9d367cc) {
      activity_participation::function_bc67362dace4370c(activityinstance, player);
      continue;
    }

    activity_participation::function_61aa2b2879f2c0a2(activityinstance, player);
  }
}

# /