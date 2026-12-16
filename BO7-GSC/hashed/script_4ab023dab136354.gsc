/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ab023dab136354.gsc
*********************************************/

#using script_141c197ecc2ac486;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_49e4a4c208f44b76;
#using script_53d999e26576a580;
#using script_593b7ff8a86f3264;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using script_7205ecdd81d5e6ae;
#using script_79fbd4500c9b77a3;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\conditional_container;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\flags;
#using scripts\mp\hud_message;
#using scripts\mp\sentientpoolmanager;

#namespace namespace_eb94dd254a56055c;

function private autoexec __init__system__() {
  system::register(#"hash_548393224135b299", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BONGO_DRONE_HUNT", &function_7657296fd156081e);
}

function init() {
  level endon(#"game_ended");

  if(!level.var_f5bf057b25e2864b) {
    return;
  }

  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  deflist = namespace_9085ae059032a84f::function_326a5e04c9b438f5("BONGO_DRONE_HUNT");

  if(deflist.size == 0) {
    return;
  }

  var_21801058b31e9e6b = [];

  foreach(variant, def in deflist) {
    var_21801058b31e9e6b[var_21801058b31e9e6b.size] = variant;
  }

  var_21801058b31e9e6b = arrayrandomize(var_21801058b31e9e6b);
  spawncount = int(var_21801058b31e9e6b.size * level.var_f5bf057b25e2864b.var_2a675a93b055954f);
  spawnlist = utility::array_slice(var_21801058b31e9e6b, 0, spawncount);

  foreach(variant in spawnlist) {
    activity_instance_common::function_9b387cb1af0d5b4b(variant);
  }
}

function function_7657296fd156081e() {
  activity_common::function_944074f3079c1d4e("BONGO_DRONE_HUNT", 0, &function_79a838827df4466e);
  activity_common::function_944074f3079c1d4e("BONGO_DRONE_HUNT", 1, &function_1d1a57e95cea1796);
  activity_common::function_944074f3079c1d4e("BONGO_DRONE_HUNT", 2, &function_71c8164a87b6eff2);
  activity_common::function_944074f3079c1d4e("BONGO_DRONE_HUNT", 3, &function_4d6945de814426fd);
  activity_common::function_944074f3079c1d4e("BONGO_DRONE_HUNT", 4, &function_cfb6aea44c7a6e15);
  activity_common::function_944074f3079c1d4e("BONGO_DRONE_HUNT", 5, &function_7b6a5d5efa2fd4d);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_5ece2f5bd491cb70, "BONGO_DRONE_HUNT");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_cf56ea1273d33760, "BONGO_DRONE_HUNT");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_575b8a8eb839e630, "BONGO_DRONE_HUNT");
  activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &function_c7871b7129e9c0c8, "BONGO_DRONE_HUNT");
  activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &function_30153763db12d7c8, "BONGO_DRONE_HUNT");
  utility::add_fx("drone_damaged_smoke_vfx", "vfx_sat_drone_damage_trail_smk");
  utility::add_fx("drone_scan_vfx", "vfx_jup_gameplay_spy_drones_scan");
  utility::add_fx("helper_drone_explode", "vfx_sat_drone_hit_damage_explo");
  level.var_3d0e64bfc40b241b = throttle::throttle_initialize("ob_drone_move", 1, level.framedurationseconds ?? 0.1);
  customproperties = namespace_9085ae059032a84f::function_9129cd8075c85c09(getscriptbundle(%"hash_377ff07375dd7ac8"));
  level.var_f5bf057b25e2864b = {};
  level.var_f5bf057b25e2864b.var_4531031c457be57b = utility::getStructArray("harvesterorb_exclusion_area", "targetname");
  level.var_f5bf057b25e2864b.var_2a675a93b055954f = utility::function_48f723fdc612ec65(@ "hash_7ac1d288e315e279", 1, customproperties.spawnpercent);
  level.var_f5bf057b25e2864b.var_1204ae2e4bfd2455 = function_d6ebd78cfb967e79();
  function_917ecb108bc83c14();
  namespace_4c0cb62a98f39451::function_a04a87ce2edcdd82();

  function_e843548d6ce02b75();
}

function private function_917ecb108bc83c14() {
  if(game_utility::getmapname() == "mp_saw_mechanics") {
    namespace_6867e47a41d524a::main();
    return;
  }

  namespace_b4f87ed2446b483a::main();
}

function function_79a838827df4466e() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_91c91f4a631c481d = activityvariantdefinition;
  function_bc041d7a3efbfe87(activity_instance.varianttag, activity_instance.var_91c91f4a631c481d);
  self.difficulty_region = function_b951365c8dad777d();
  self.var_4555610f800bc20b = ["marshall", "karma"];
  thread function_5d9975a916cca6ce();
}

function function_5d9975a916cca6ce() {
  self.var_4531031c457be57b = level.var_f5bf057b25e2864b.var_4531031c457be57b;

  thread function_747beb71e1fc0331();

  self.settings = self.var_91c91f4a631c481d;
  var_5ebf76b3e597be85 = self.settings.var_2858c1d9ffae3f84.var_3af1960784817aa8;
  self.location = activity_instance_common::function_776ee11e7acc64a5(self);
  self.spawn_pos = getgroundposition(self.location, 300);
  var_8e33ec0b4c9eca36 = self.spawn_pos[2] + randomfloatrange(var_5ebf76b3e597be85.var_9d4b464f832c27d3, var_5ebf76b3e597be85.var_9d6e5c4f83529fed);
  self.spawn_pos = (self.spawn_pos[0], self.spawn_pos[1], var_8e33ec0b4c9eca36);
  spawnoptions = {
    #showhealthbar: 1, #goal: #"surveying", #var_2e324f70088600b3: 1, #canmove: 1, #spawnpos: self.spawn_pos, #enableaimassist: 1, #candamage: 1
  };
  var_efb293e5d8628aff = namespace_4c0cb62a98f39451::function_d664e23d9508b462(spawnoptions, self);
  turret::function_6697525b8034338a(var_efb293e5d8628aff);
  var_efb293e5d8628aff sentientpoolmanager::registersentient("Drone", var_efb293e5d8628aff.team, undefined, undefined, 1, 0);
  var_efb293e5d8628aff namespace_4c0cb62a98f39451::function_e0de4dce57ae487();
  var_efb293e5d8628aff callback::add(#"on_ping", &function_27a18c325b9b3bc2);
  self.drone = var_efb293e5d8628aff;
  var_efb293e5d8628aff thread namespace_4c0cb62a98f39451::function_dbc3536438aea5e0();
  var_efb293e5d8628aff thread namespace_4c0cb62a98f39451::function_ca8bc107d17150f6();
  var_efb293e5d8628aff setscriptablepartstate(#"drone", #"activity");

  if(!isDefined(level.var_4cbb173d17f01f07)) {
    level.var_4cbb173d17f01f07 = [];
  }

  level.var_4cbb173d17f01f07[level.var_4cbb173d17f01f07.size] = var_efb293e5d8628aff;

  var_efb293e5d8628aff thread namespace_4c0cb62a98f39451::function_5fc6b44c9edd444a();

  utility::callsharedfunc(#"bongo", #"hash_ccf830b44797af61", var_efb293e5d8628aff, 1);
}

function function_27a18c325b9b3bc2(params) {
  thread calloutmarkerping::function_3c501da3379eca0a(params.player, params.pingindex, undefined, undefined, self.pingtimeout);
}

function function_b951365c8dad777d() {
  difficulty_region = undefined;

  if(isDefined(level.var_bd706167fc97713c)) {
    difficulty_region = [[level.var_bd706167fc97713c]](activity_instance_common::function_776ee11e7acc64a5(self));
  }

  if(!isDefined(difficulty_region) || difficulty_region == "difficulty_undefined") {
    return "difficulty_easy";
  }

  return difficulty_region;
}

function function_1d1a57e95cea1796() {
  thread function_710f0a9a49728d51();
  thread function_68d25922ee4eb099();
}

function private function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["drone_hunt_" + variantname + "_approach"])) {
    game["dialog"]["drone_hunt_" + variantname + "_approach"] = data.var_4310ead0bb84e72b;
    game["dialog"]["drone_hunt_" + variantname + "_success"] = data.var_722663430868f18e;
  }
}

function private function_68d25922ee4eb099() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    self waittill(#"hash_9981568651d54ff1", helperdrone);
    helperdrone sentientpoolmanager::registersentient("Drone", helperdrone.team, undefined, undefined, 1, 0);
  }
}

function private function_710f0a9a49728d51() {
  self notify(#"hash_291bf0a7b6776b69");
  self endon(#"hash_291bf0a7b6776b69");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.drone waittill(#"hash_c42fbac0424d1ec5");
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self);
  activity_instance_common::endactivity(self, 1);
}

function private function_30153763db12d7c8(var_8fb6571535ac1544) {
  playerlist = var_8fb6571535ac1544.playerlist;
  activity = self;
  var_ddfc1d7422718c77 = undefined;

  if(isDefined(playerlist) && isDefined(activity)) {
    foreach(player in playerlist) {
      player thread hud_message::showsplash("br_bongo_drone_activity_success");
      level thread br_public::brleaderdialogplayer("drone_hunt_" + self.varianttag + "_success", player, 1, undefined, 2, undefined, self.var_91c91f4a631c481d.var_11f87a6ededa3182);

      if(!isDefined(var_ddfc1d7422718c77)) {
        var_ddfc1d7422718c77 = player.team;
      }
    }

    namespace_5c4d20478f7c27fb::function_333e692c891758bb(playerlist, "activitiesCompleted");
  }

  var_99b3f454edb6911 = activity.drone.origin;
  revealradius = activity.var_91c91f4a631c481d.var_1f08572c660d38d8;

  if(var_ddfc1d7422718c77 && var_99b3f454edb6911 && revealradius > 0) {
    thread function_1dc705d7e72af186(var_ddfc1d7422718c77, var_99b3f454edb6911, revealradius, activity.var_91c91f4a631c481d.var_1d983d399d78356a);
  }
}

function private function_1dc705d7e72af186(team, var_99b3f454edb6911, revealradius, durationsec) {
  durationms = maxint(int(durationsec * 1000), 1);

  if(durationsec > 0) {
    triggerportableradarpingteam(var_99b3f454edb6911, team, revealradius, durationms, -1, 0, -1, 0);
  }

  starttime = gettime();

  while(true) {
    wait 0.25;
    var_879b577a5277fd1a = min((gettime() - starttime) / durationms, 1);
    radius = revealradius * var_879b577a5277fd1a;
    utility::callsharedfunc(#"bongo", #"hash_bcaa98394557d852", team, var_99b3f454edb6911, radius);

    if(var_879b577a5277fd1a == 1) {
      break;
    }
  }
}

function function_cfb6aea44c7a6e15() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  centerpoint = undefined;

  if(self.drone && self.drone.origin) {
    centerpoint = self.drone.origin;
  }

  return centerpoint;
}

function private function_575b8a8eb839e630(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}

function private function_c7871b7129e9c0c8(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}

function function_5ece2f5bd491cb70(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  if(!isDefined(self.var_7b2ac829756f4854)) {
    self.var_7b2ac829756f4854 = [];
  }

  foreach(player in var_8fb6571535ac1544.playerlist) {
    if(!arraycontains(self.var_7b2ac829756f4854, player)) {
      self.var_7b2ac829756f4854[self.var_7b2ac829756f4854.size] = player;
      level thread br_public::brleaderdialogplayer("drone_hunt_" + self.varianttag + "_approach", player, 1, undefined, 2, undefined, self.var_91c91f4a631c481d.var_90d2488226a1079f);
    }

    player br_analytics::function_63a0465c6e14c930(self, player);
  }

  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self, {
    #players: player_list
  });
}

function function_cf56ea1273d33760(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    if(isPlayer(player)) {
      if(self.drone.targetplayer && self.drone.targetplayer == player) {
        self.drone namespace_4c0cb62a98f39451::function_c2373db857efa03(self.playerparticipants);
      }

      player notify(#"hash_62e31cf3ec053a0a");
      br_analytics::function_d9845418c8b51cff(self, player);
    }
  }
}

function function_7b6a5d5efa2fd4d(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = getgroundposition(self.drone.origin, 100);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function function_71c8164a87b6eff2() {}

function function_4d6945de814426fd() {
  if(isDefined(self.drone) && self.drone.health > 0) {
    self.drone thread namespace_4c0cb62a98f39451::function_50b8681675cdb7f6(5000);
    return;
  }

  thread namespace_4c0cb62a98f39451::function_5b08f8a38f67c6f2();
}

function private function_d6ebd78cfb967e79() {
  conditions = spawnStruct();
  conditions conditional_container::function_3c3be461141746c0();
  conditional_container::addcondition(conditions, &namespace_d0da5e16db9bad04::function_6d116875d23c858d, "BONGO_DRONE_HUNT");
  conditional_container::addcondition(conditions, &namespace_d0da5e16db9bad04::function_6d116875d23c858d, "BONGO_CRADLE_GAS_BOMB");
  conditional_container::addcondition(conditions, &namespace_d0da5e16db9bad04::function_3427727590420365, ["Active", "Idle"]);
  return conditions;
}

function function_747beb71e1fc0331() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_ef7e4ad0ee928ae4", 1)) {
      foreach(area in self.var_4531031c457be57b) {
        thread utility::draw_circle(area.origin, area.radius, (0, 0, 0), 1, 0, 300);
      }
    }

    wait 0.5;
  }
}

function private function_e843548d6ce02b75() {
  devgui::function_9082edeb5db93280("<dev string:x2b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3d>", "<dev string:x4d>", &function_eb6d2284b6e2cdea);
  devgui::function_77df7fe7dd273e10();
}

function private function_eb6d2284b6e2cdea() {
  foreach(activity in level.activities.instances) {
    if(activity_instance_common::getactivitytype(activity) != "<dev string:x59>") {
      continue;
    }

    activity_instance_common::function_9aeeabe50fc9cc3e(activity);
  }
}

# /