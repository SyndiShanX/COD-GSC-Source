/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_507e5fcbce6623c2.gsc
**********************************************/

#using script_14d76aa023628152;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_2b51dca51198db31;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_3ab6e780a7cbd499;
#using script_61b40095fd0502f0;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using script_7775f591698cd091;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\objective_marker_bundle_helper;
#using scripts\common\scene;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\emp_debuff;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;

#namespace namespace_5cee5ac23dd803c2;

function private autoexec __init__system__() {
  system::register(#"hash_e0aba899e536c321", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_DESTROY_SUPPLIES", &function_463b7a0cad84079a);
}

function function_463b7a0cad84079a() {
  activity_common::function_944074f3079c1d4e("REV_OB_DESTROY_SUPPLIES", 0, &function_3d575cbc46e01124);
  activity_common::function_944074f3079c1d4e("REV_OB_DESTROY_SUPPLIES", 1, &function_640024db743f9e64);
  activity_common::function_944074f3079c1d4e("REV_OB_DESTROY_SUPPLIES", 2, &function_b18956b4cb6f3350);
  activity_common::function_944074f3079c1d4e("REV_OB_DESTROY_SUPPLIES", 3, &function_311ec4dd484bc3fb);
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_ecd4f836350dd94f, "REV_OB_DESTROY_SUPPLIES");
  activity_common::function_2dd4f07fa5c3e911("PlayerExitedAwarenessZone", &function_a632ed8597bc3a0b, "REV_OB_DESTROY_SUPPLIES");
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_86f4091657fdabf7, "REV_OB_DESTROY_SUPPLIES");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_927e6f9865b60802, "REV_OB_DESTROY_SUPPLIES");
  scriptable::scriptable_addusedcallbackbypart("ob_supply_bombzone", &function_c13bd7c5f3e5dbcd);
}

function function_3d575cbc46e01124() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(getdvarint(@ "hash_19f9ca91e2fc48b", 0)) {
    thread function_92eb9e3081bb15cd();
  }

  self.var_11169ae0af2b5d18 = utility::getStruct(self.varianttag, "script_noteworthy");
  self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.var_11169ae0af2b5d18.origin);
  self.var_271b79911658d573 = utility::getStructArray(self.var_11169ae0af2b5d18.target, "targetname");
  self.var_52a983c22f284851 = 0;
  self.var_2e7ac44817aeaf5c = 0;
  self.var_31026d7ca0ad6e7c = [];
  self.var_20da2aff20ec5c5e = [];
  self.var_a7ebeb583e76a0d = -1;
  self.var_7c8ac045f1d4ae1f = 0;
  thread function_57811a138347a55e();
  waitframe();
  namespace_20068dc888f24d36::function_32cfd42b1e17145d();
  namespace_d6b7e33ec877018f::function_934ca6cc64ad906d();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_640024db743f9e64() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  foreach(pos in self.var_271b79911658d573) {
    profilestart();
    var_48f10adf3afedead = function_d988497461f23508(pos);
    profilestop();
    self.var_31026d7ca0ad6e7c[self.var_31026d7ca0ad6e7c.size] = var_48f10adf3afedead;
  }

  function_f57905725d609409();
  childthread function_9e0ec69eb7fc82ac();
  thread function_d75b51975c8b5879();

  while(self.var_52a983c22f284851 < self.var_31026d7ca0ad6e7c.size) {
    wait 0.2;
  }

  if(gettime() <= self.var_511b071d67775c39) {
    self.var_472e700fbdb23d61 = #"hash_2d3f10a0945b9d7e";
    self.var_511b071d67775c39 = undefined;
  }

  activity_instance_common::endactivity(self, 1);
}

function function_b18956b4cb6f3350(activity_succeeded) {
  if(self.var_f7507fb1e706161b) {
    objidpoolmanager::returnobjectiveid(self.var_f7507fb1e706161b);
    self.var_f7507fb1e706161b = undefined;
  }

  if(self.var_31026d7ca0ad6e7c) {
    foreach(var_4ee403dd380e3e88 in self.var_31026d7ca0ad6e7c) {
      var_4ee403dd380e3e88 function_7653c765b6c7b815();

      if(var_4ee403dd380e3e88.var_1674515c4a4c0655) {
        foreach(player in var_4ee403dd380e3e88.var_1674515c4a4c0655) {
          if(player) {
            player.var_c6e1464ec410750f = 1;
          }
        }
      }

      if(var_4ee403dd380e3e88.objidnum) {
        objidpoolmanager::returnobjectiveid(var_4ee403dd380e3e88.objidnum);
        var_4ee403dd380e3e88.objidnum = undefined;
      }
    }
  }

  namespace_d6b7e33ec877018f::function_36bad4a225ab3edb();
}

function function_311ec4dd484bc3fb() {
  foreach(var_4ee403dd380e3e88 in self.var_31026d7ca0ad6e7c) {
    var_4ee403dd380e3e88 freescriptable();
  }

  thread function_22b72129baa7fe99();
  namespace_20068dc888f24d36::function_efed3b94b1f93a();

  if(self.var_f7507fb1e706161b) {
    objidpoolmanager::returnobjectiveid(self.var_f7507fb1e706161b);
    self.var_f7507fb1e706161b = undefined;
  }

  if(self.var_31026d7ca0ad6e7c) {
    foreach(var_4ee403dd380e3e88 in self.var_31026d7ca0ad6e7c) {
      if(var_4ee403dd380e3e88.objidnum) {
        objidpoolmanager::returnobjectiveid(var_4ee403dd380e3e88.objidnum);
        var_4ee403dd380e3e88.objidnum = undefined;
      }
    }
  }
}

function function_ecd4f836350dd94f(relevantinfostruct) {
  foreach(player in relevantinfostruct.playerlist) {
    if(arraycontains(self.playerparticipants, player)) {
      continue;
    }

    var_538c0694c880e740 = player squad_utility::getsquadmembers();

    if(arrayintersection(var_538c0694c880e740, self.var_20da2aff20ec5c5e).size > 0) {
      activity_participation::function_bc67362dace4370c(self, player, "PlayerJoinedSquad");
    }
  }
}

function function_a632ed8597bc3a0b(relevantinfostruct) {
  player_list = relevantinfostruct.playerlist;

  if(self.var_2e7ac44817aeaf5c == self.var_31026d7ca0ad6e7c.size) {
    return;
  }

  foreach(player in player_list) {
    if(!activity_participation::function_e7fc1202ac164928(self, player)) {
      continue;
    }

    activity_participation::function_61aa2b2879f2c0a2(self, player, 1);
    namespace_20068dc888f24d36::function_894ac80e038636c5("wcadestroychargefail", [player]);
  }
}

function function_86f4091657fdabf7(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_29047ddb8e61612d = self.var_52a983c22f284851 ?? 0;
  maxprogress = self.var_271b79911658d573.size;
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, var_29047ddb8e61612d, maxprogress);
}

function function_927e6f9865b60802(var_8fb6571535ac1544) {}

function function_d988497461f23508(spawn_struct) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  origin = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(spawn_struct.origin);
  angles = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(spawn_struct.angles);
  var_48f10adf3afedead = spawnscriptable("sat_ob_destroy_supply_scriptable", origin, angles);
  var_48f10adf3afedead.activity_instance = activity_instance;
  var_48f10adf3afedead function_522f8eb8dc4b4f13();
  var_48f10adf3afedead childthread function_868f37fc74733f44();
  var_48f10adf3afedead setscriptablepartstate(#"audio_loop", #"on");
  var_48f10adf3afedead.script_label = spawn_struct.script_label;
  return var_48f10adf3afedead;
}

function function_9e0ec69eb7fc82ac() {
  var_217df86d790d5a91 = [];
  var_beb335f971237047 = [];
  var_21d0a2e34f14af98 = [];
  var_c1ca81eab612db1a = self.var_11169ae0af2b5d18.radius ?? 2000;

  while(true) {
    wait 0.2;

    if(self.var_2e7ac44817aeaf5c < self.var_31026d7ca0ad6e7c.size) {
      player_array = function_d63fe6a4c08ba6f5(self.var_11169ae0af2b5d18.origin, 4000, 2000, 0, var_217df86d790d5a91);

      foreach(player in player_array) {
        namespace_20068dc888f24d36::function_894ac80e038636c5("wcadestroychargebrief", [player]);
        var_217df86d790d5a91[var_217df86d790d5a91.size] = player;
      }
    }

    player_array = function_d63fe6a4c08ba6f5(self.var_11169ae0af2b5d18.origin, var_c1ca81eab612db1a, 2000, 0, var_21d0a2e34f14af98);

    foreach(player in player_array) {
      if(!namespace_e55955ff7520be97::function_a5abbbd5e6dac189(player, [self]) && !activity_participation::function_7d9e88b09010d55a(player, self.varianttag)) {
        continue;
      }

      if(!arraycontains(var_beb335f971237047, player) && self.var_2e7ac44817aeaf5c < self.var_31026d7ca0ad6e7c.size) {
        var_beb335f971237047[var_beb335f971237047.size] = player;
        namespace_20068dc888f24d36::function_894ac80e038636c5("wcadestroychargeexp", [player]);
      }

      var_21d0a2e34f14af98[var_21d0a2e34f14af98.size] = player;
      function_b6a9cd8d57eff74c(player);
    }

    foreach(player in var_21d0a2e34f14af98) {
      if(!namespace_e55955ff7520be97::function_a5abbbd5e6dac189(player, [self]) && !activity_participation::function_7d9e88b09010d55a(player, self.varianttag) || distance2dsquared(player.origin, self.var_11169ae0af2b5d18.origin) > squared(var_c1ca81eab612db1a * 1.25)) {
        function_ea7f57c7b9edee68(player);
        var_21d0a2e34f14af98 = arrayremove(var_21d0a2e34f14af98, player);
      }
    }
  }
}

function function_868f37fc74733f44() {
  self waittill(#"bomb_planted", var_36ffb15abee4b430);
  Awareness_Zone = self.activity_instance.var_8339fb4f2d23dabf.zones["Awareness_Zone"].spheres[0];
  var_6a6d70d3da67863f = getplayersinradius(Awareness_Zone.origin, Awareness_Zone.radius);
  var_28990d6c4721478d = var_36ffb15abee4b430 squad_utility::getsquadmembers();
  var_142908e9f0d5324b = arrayintersection(var_6a6d70d3da67863f, var_28990d6c4721478d);
  var_bdbbb0af5e7e44d1 = arrayremove(var_142908e9f0d5324b, self.activity_instance.playerparticipants);

  foreach(player in var_bdbbb0af5e7e44d1) {
    var_6dc31c70ccb1f64f = player == var_36ffb15abee4b430 ? "PlayerJoinedInteract" : "PlayerJoinedSquad";
    activity_participation::function_bc67362dace4370c(self.activity_instance, player, var_6dc31c70ccb1f64f);
  }

  self.activity_instance.var_20da2aff20ec5c5e[self.activity_instance.var_20da2aff20ec5c5e.size] = var_36ffb15abee4b430;
  self.activity_instance.var_2e7ac44817aeaf5c += 1;
  thread function_eef769dbcdf00aaf(30);

  thread function_b97cf2388310b18a();

  var_a7f39cb92414c7cd = 0;

  while(var_a7f39cb92414c7cd < 30) {
    if(self.var_e28622aa04767977) {
      break;
    }

    var_a7f39cb92414c7cd++;
    wait 1;
  }

  objidpoolmanager::returnobjectiveid(self.objidnum);
  self.objidnum = undefined;
  function_ea52fec09fd4fa32();
  self.activity_instance.var_52a983c22f284851 += 1;
  namespace_9085ae059032a84f::updateprogress(self.activity_instance.var_52a983c22f284851, self.activity_instance);

  if(self.activity_instance.var_52a983c22f284851 == self.activity_instance.var_31026d7ca0ad6e7c.size) {
    thread function_b924645f4bf1d312();
  }

  if(self.activity_instance.var_52a983c22f284851 == self.activity_instance.var_31026d7ca0ad6e7c.size) {
    self.activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcadestroychargesuc", undefined, undefined, undefined, undefined, &function_a282d6d6418298a9);
    return;
  }

  self.activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcadestroychargeblast");
}

function function_a282d6d6418298a9(var_73f4f05f29c6770a) {
  if(var_73f4f05f29c6770a == "wcadestroychargesuc_kagan" || var_73f4f05f29c6770a == "wcadestroychargesuc_razor") {
    return ["wcadestroychrgclpbck", "wcadestroychargerslw"];
  }
}

function function_c13bd7c5f3e5dbcd(instance, part, state, player, bautouse, usestring) {
  if(player.var_e39ecdb6e8092826 || player.var_7d8f815745a82164 || player.inlaststand || player.isjuggernaut) {
    player hud_message::showerrormessage(%"mp/cannot_use_generic");
    return;
  }

  instance thread function_fb9c1eaeb2412dc6(player);
}

function private function_fb9c1eaeb2412dc6(player) {
  if(self.var_1674515c4a4c0655.size) {
    return;
  }

  self setscriptablepartstate(#"ob_supply_bombzone", #"unusable_planting");
  self.activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcadestroychargehack", [player]);

  if(!self.var_d56943deb30184ab) {
    thread function_51b96f3e1b13fad6();
    self.var_d56943deb30184ab = 1;
  }

  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, self, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    if(!isDefined(self.activity_instance.var_511b071d67775c39)) {
      self.activity_instance.var_511b071d67775c39 = gettime() + 60300;
    }

    self setscriptablepartstate(#"ob_supply_bombzone", #"unusable_planted");
    self.activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcadestroychargersdelay", [player]);
    self.activity_instance notify(#"hash_2069901c0abf5f10");
    self.activity_instance.var_7c8ac045f1d4ae1f = 1;
    self.var_1c3e67311b5a2cb7 = 1;
    self notify(#"bomb_planted", player);
    return;
  }

  if(self.activity_instance.state == "Active") {
    self setscriptablepartstate(#"ob_supply_bombzone", #"usable");
  }
}

function function_51b96f3e1b13fad6() {
  activity_instance = self.activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_62af4e109e8f9aeb = 1;

  if(isDefined(activity_instance.encounterid)) {
    foreach(label in ["_a", "_b"]) {
      if(label == self.script_label) {
        function_1a9d724a960fa19d(activity_instance.encounterid, "backup" + label, 1);
        continue;
      }

      function_1a9d724a960fa19d(activity_instance.encounterid, "backup" + label, 0);
    }

    if(self.activity_instance.var_11169ae0af2b5d18.script_parameters == "indoor") {
      function_1a9d724a960fa19d(activity_instance.encounterid, "smoke_bomb_infil", 1);
      function_1a9d724a960fa19d(activity_instance.encounterid, "vtol_infil", 0);
      function_1a9d724a960fa19d(activity_instance.encounterid, "parachute_infil", 0);
    } else if(self.activity_instance.var_11169ae0af2b5d18.script_parameters == "vtol_infil") {
      function_1a9d724a960fa19d(activity_instance.encounterid, "smoke_bomb_infil", 0);
      function_1a9d724a960fa19d(activity_instance.encounterid, "vtol_infil", 1);
      function_1a9d724a960fa19d(activity_instance.encounterid, "parachute_infil", 0);
      var_62af4e109e8f9aeb = 0;
    } else {
      function_1a9d724a960fa19d(activity_instance.encounterid, "smoke_bomb_infil", 0);
      function_1a9d724a960fa19d(activity_instance.encounterid, "vtol_infil", 0);
      function_1a9d724a960fa19d(activity_instance.encounterid, "parachute_infil", 1);
    }

    if(var_62af4e109e8f9aeb) {
      self waittill(#"bomb_planted");
    }

    activity_instance.var_a7ebeb583e76a0d++;
  }
}

function function_b924645f4bf1d312() {}

function function_ea52fec09fd4fa32() {
  self setscriptablepartstate(#"ob_supply_bombzone", #"unusable_destroyed");
  wait 2;
  self notify(#"exploded");
  explosionpos = self.origin + (0, 0, 50);
  physicsexplosionsphere(explosionpos, 200, 100, 3);
  radiusdamage(explosionpos, 750, 500, 10, undefined, "MOD_EXPLOSIVE");
  self setscriptablepartstate(#"audio_loop", #"off");

  if(getdvarint(@ "hash_fe9a68bfacea1b40", 0) != 1) {
    thread function_b6a0345f45205c47(self.origin, 750);
  }

  wait 0.05;
  self.var_3a5672b4f0421eb0 = 1;
}

function private function_b6a0345f45205c47(position, radius) {
  var_33707f5992b255f = emp_debuff::empdebuff_get_emp_ents(position, radius);
  players = getplayersinradius(position, radius);
  var_72a25bddcd8c5091 = makeweapon("emp_pulse_mp");
  var_33707f5992b255f = arraycombineunique(var_33707f5992b255f, players);

  foreach(ent in var_33707f5992b255f) {
    data = damage_utility::packdamagedata(self, ent, 1, var_72a25bddcd8c5091);
    isvehicle = ent vehicle::is_vehicle();

    if(isPlayer(ent)) {
      ent thread function_9d0c0427aa229571(10);
      continue;
    }

    if(isvehicle) {
      ent thread emp_debuff::function_1fdeda386a85c7c7(data, 60);
      continue;
    }

    if(ent.subclass == "dawg" && "inactive" == ent.mode) {
      continue;
    }

    ent thread emp_debuff::function_1fdeda386a85c7c7(data, 30);
  }
}

function private function_9d0c0427aa229571(duration_seconds) {
  self endon(#"disconnect");
  emp_debuff::play_emp_scramble(5);
  utility::waittill_any_timeout(duration_seconds, "emp_removed");
  emp_debuff::stop_emp_scramble(5);
}

function function_f57905725d609409() {
  var_69385dcfd71caa3f = utility::drop_to_ground(self.var_11169ae0af2b5d18.origin) + (0, 0, 200);
  self.var_f7507fb1e706161b = objective_marker_bundle_helper::function_d98e9d627f2d8c28("sat_ob_supplies_site_activity_marker");
  objidpoolmanager::update_objective_position(self.var_f7507fb1e706161b, var_69385dcfd71caa3f);
  var_b1fa80e8a41b41ed = % "hovercard:hovercard_sat_ob_power_supply_objective_marker";
  var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", var_b1fa80e8a41b41ed);
  objidpoolmanager::function_1a27e9b999215f16(self.var_f7507fb1e706161b, var_69d5f874185e2a53);
}

function function_b6a9cd8d57eff74c(player) {
  objidpoolmanager::objective_playermask_hidefrom(self.var_f7507fb1e706161b, player);

  foreach(site in self.var_31026d7ca0ad6e7c) {
    if(isDefined(site.objidnum)) {
      objidpoolmanager::objective_playermask_addshowplayer(site.objidnum, player);
    }
  }
}

function function_ea7f57c7b9edee68(player) {
  objidpoolmanager::objective_playermask_addshowplayer(self.var_f7507fb1e706161b, player);

  foreach(site in self.var_31026d7ca0ad6e7c) {
    if(isDefined(site.objidnum)) {
      objidpoolmanager::objective_playermask_hidefrom(site.objidnum, player);
    }
  }
}

function function_522f8eb8dc4b4f13() {
  if(!isDefined(self.objidnum)) {
    self.objidnum = objective_marker_bundle_helper::function_d98e9d627f2d8c28("sat_ob_supplies_site_marker");
    objidpoolmanager::update_objective_position(self.objidnum, self.origin + (0, 0, 45));
    objidpoolmanager::function_eb808b97701a4793(self.objidnum);
  }
}

function function_eef769dbcdf00aaf(var_ccd5594a8890e558) {
  self endon(#"death");
  self endon(#"exploded");
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  objidpoolmanager::function_b525bee82d7796da(self.objidnum, &"sat_ob_activities/activity_destroy_supplies_bomb_countdown");
  objidpoolmanager::objective_show_progress(self.objidnum, 1);
  var_306e2b1ca46dc18c = 0;

  while(true) {
    if(var_306e2b1ca46dc18c == var_ccd5594a8890e558) {
      objidpoolmanager::objective_set_progress(self.objidnum, 1);
      break;
    }

    var_b166eefa9b1e3b99 = var_306e2b1ca46dc18c / var_ccd5594a8890e558;
    objidpoolmanager::objective_set_progress(self.objidnum, var_b166eefa9b1e3b99);
    var_306e2b1ca46dc18c = min(var_306e2b1ca46dc18c + 0.5, var_ccd5594a8890e558);
    wait 0.5;
  }
}

function function_cb266856cf4930af() {
  self.var_58afb2144dfbd866 = [];

  while(true) {
    if(!isDefined(self) || !self.objidnum) {
      return;
    }

    players = getplayersinradius(self.origin, 150);

    if(self.activity_instance function_951559308f6feaf6()) {
      players = arrayintersection(players, self.activity_instance.playerparticipants);
    }

    foreach(player in players) {
      if(!arraycontains(self.var_58afb2144dfbd866, player)) {
        objidpoolmanager::function_beebd729a49b6cc3(player);

        if(objidpoolmanager::function_72efeaceb614613a(self.objidnum, player, 1, 2, &"sat_ob_activities/activity_destroy_supplies_bomb_countdown")) {
          self.var_58afb2144dfbd866[self.var_58afb2144dfbd866.size] = player;
          objidpoolmanager::objective_pin_player(self.objidnum, player);
        }
      }
    }

    foreach(player_nearby in self.var_58afb2144dfbd866) {
      if(isalive(player_nearby) && distance2dsquared(self.origin, player_nearby.origin) < 24750) {
        continue;
      }

      objidpoolmanager::function_6ac40386d1cd0d9a(self.objidnum, player_nearby);
      objidpoolmanager::objective_unpin_player(self.objidnum, player_nearby);
      self.var_58afb2144dfbd866 = arrayremove(self.var_58afb2144dfbd866, player_nearby);
    }

    waitframe();
  }
}

function function_d75b51975c8b5879() {
  self.encounterid = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.varianttag, 1, 0, 1, 2);

  if(isDefined(self.encounterid)) {
    namespace_76de21d55cf80789::function_52d1342183200a8f(self.encounterid, &function_23b1a8df1c24cd04, self);
    function_1a9d724a960fa19d(self.encounterid, self.difficulty_region, 1);
    ai_spawn_director::function_5c8b22954b3bfa37(self.encounterid, &function_5e07aff9ca505517, [self]);
  }

  var_800c2bb10a61a860 = self.varianttag + "_charging_pad";
  self.var_7aa66b4cbd92fe02 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_800c2bb10a61a860, 1, 0, 1, 2);

  if(isDefined(self.var_7aa66b4cbd92fe02)) {
    namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_7aa66b4cbd92fe02, &function_23b1a8df1c24cd04, self);
  }
}

function function_23b1a8df1c24cd04(requestid, activity_instance, agent, data) {
  agent endon(#"death");

  if(agent.subclass == "dawg") {
    namespace_20068dc888f24d36::function_e71ebb740229bec2(agent);
    agent thread function_288436f0a3ca071(activity_instance);
  }

  if(issubstr(agent.agent_type, "guild_bot")) {
    agent emp_debuff::set_apply_emp_callback(&function_6370ac38d5ee2ad8);
    emp_debuff::add_emp_ent(agent);
    agent emp_debuff::set_clear_emp_callback(&function_2fa2fb155fd9df11);
  }

  if(data.waveindex == 0) {
    if(data.spawnfilter == #"guild_bot_charging_pad" || data.spawnfilter == #"hash_68062e0e1e375253" || data.spawnfilter == #"dawg_charging_pad") {
      var_b9854b8f09c42ff7 = undefined;

      foreach(site in activity_instance.var_31026d7ca0ad6e7c) {
        if(!site.script_label || !data.script_parameters) {
          if(!var_b9854b8f09c42ff7 || distance2dsquared(var_b9854b8f09c42ff7.origin, agent.origin) > distance2dsquared(site.origin, agent.origin)) {
            var_b9854b8f09c42ff7 = site;
          }

          continue;
        }

        if(site.script_label == data.script_parameters) {
          var_b9854b8f09c42ff7 = site;
          break;
        }
      }

      if(!var_b9854b8f09c42ff7.var_1c3e67311b5a2cb7) {
        activity_instance thread function_8e231efbddecc102(agent);
        activity_instance thread function_1815c73148aa764d(agent, var_b9854b8f09c42ff7);
      }
    }
  }
}

function function_288436f0a3ca071(activity_instance) {
  self endon(#"death");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(true) {
    closest_distsq = 999999999;
    var_4b22821b73373a65 = undefined;

    foreach(site in activity_instance.var_31026d7ca0ad6e7c) {
      dist = distancesquared(site.origin, self.origin);

      if(dist < closest_distsq && !site.var_3a5672b4f0421eb0) {
        closest_distsq = dist;
        var_4b22821b73373a65 = site;
      }
    }

    if(!var_4b22821b73373a65) {
      return;
    }

    dawg::function_be8f466b087210a0(var_4b22821b73373a65.origin);
    wait 10;
  }
}

function function_6370ac38d5ee2ad8(data) {
  self._blackboard.shockedendtime = gettime() + 30000;
  self._blackboard.var_ba9517cfc0287af8 = gettime();

  if(self.allowpain && self asmhaspainstate(self.asmname)) {
    self asmevalpaintransition(self.asmname);
  }

  self setscriptablepartstate(#"shockstickvfx", #"vfx_start");
}

function function_2fa2fb155fd9df11(data) {
  self setscriptablepartstate(#"shockstickvfx", #"off");
}

function function_5e07aff9ca505517(requestid, userdata, wavenumber) {
  activity_instance = userdata[0];
  return activity_instance.var_a7ebeb583e76a0d == wavenumber;
}

function private function_57811a138347a55e() {
  self endon(#"activity_ended");

  if(isDefined(self.var_11169ae0af2b5d18.script_noteworthy)) {
    var_edd0cb6e9ee724e9 = "cover_" + self.var_11169ae0af2b5d18.script_noteworthy;
    self.var_da9112fb5199f4a2 = namespace_b5d6686c7416637::function_a315cc5d1dee425a(var_edd0cb6e9ee724e9);
  }
}

function private function_22b72129baa7fe99() {
  if(self.var_da9112fb5199f4a2.size > 0) {
    namespace_b5d6686c7416637::function_3604220db3a0a0cf(self.var_da9112fb5199f4a2);
  }
}

function private function_951559308f6feaf6() {
  return self.type == "REV_OB_SUPPLY_CHAIN";
}

function function_8e231efbddecc102(robot) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  robot endon(#"death");
  robot.var_24954f14e27b448d = 0;
  robot val::set("supply_site_charging", "ignoreme", 1);
  robot val::set("supply_site_charging", "ignoreall", 1);
  robot val::set("supply_site_charging", "damage", 0);
  robot.script_pushable_by_ai = 0;
  robot.script_pushable = 0;
  robot.var_1b42fde5e2f63855 = 1;

  if(issubstr(robot.agent_type, "guild_bot")) {
    scene_root = spawnStruct();
    scene_root.origin = robot.origin;
    scene_root.angles = robot.angles;
    scene_root scene::init([robot], "idle", "sat_ai_guildbot_folded");
    scene_root thread scene::play([robot], "idle");
    robot.scene_root = scene_root;
    robot callback::add(#"asm_death_anim", &function_90e45f2a0031143e);
    robot val::set("supply_site_charging", "allow_battlechatter_vo", 0);
  }

  if(robot.subclass == "dawg") {
    robot.mode = "inactive";
    robot.var_e88e025ae79c116e = 1;
    robot.turret val::set("supply_site_charging", "damage", 0);
  }

  return true;
}

function function_1815c73148aa764d(robot, var_7fec6d131f9e2827) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  robot endon(#"death");

  if(isDefined(var_7fec6d131f9e2827)) {
    var_7fec6d131f9e2827 waittill(#"bomb_planted");
  } else {
    script::demoforcesre("Can't find the linked charge station scriptable for a charging pad in + " + self.varianttag);
    return;
  }

  thread function_b243861eda729c19(robot);
}

function private function_90e45f2a0031143e(params) {
  if(self.scene_root) {
    self.scene_root scene::stop();
    self.scene_root = undefined;
  }
}

function private function_b243861eda729c19(robot) {
  robot.var_24954f14e27b448d = 1;
  robot val::set("supply_site_charging", "ignoreme", 0);
  robot val::set("supply_site_charging", "ignoreall", 0);
  robot val::set("supply_site_charging", "damage", 1);
  robot.script_pushable_by_ai = 1;
  robot.script_pushable = 1;
  robot.var_1b42fde5e2f63855 = undefined;

  if(issubstr(robot.agent_type, "guild_bot")) {
    robot val::set("supply_site_charging", "allow_battlechatter_vo", 1);
    robot.scene_root scene::play([robot], utility::array_random(["exit_01", "exit_02", "exit_03", "exit_04"]));
    robot.scene_root = undefined;
    return;
  }

  if(robot.subclass == "dawg") {
    robot.turret val::set("supply_site_charging", "damage", 1);
    robot.mode = "attack";
  }
}

function function_b97cf2388310b18a() {
  level endon(#"game_ended");
  self endon(#"exploded");

  while(true) {
    if(getdvarint(@ "hash_2840695f42f0e94a", 0)) {
      setDvar(@ "hash_2840695f42f0e94a", 0);
      self.var_e28622aa04767977 = 1;
    }

    wait 0.2;
  }
}

function function_92eb9e3081bb15cd() {
  level endon(#"game_ended");

  while(true) {
    color = (1, 1, 1);

    foreach(struct in self.var_8339fb4f2d23dabf.zones) {
      if(isDefined(struct.spheres[0].origin) && isDefined(struct.spheres[0].radius)) {
        if(struct.spheres[0].associatedspatialzonename == "<dev string:x24>") {
          color = (0, 0, 1);
        } else if(struct.spheres[0].associatedspatialzonename == "<dev string:x3b>") {
          color = (1, 0, 0);
        }

        utility::draw_circle(struct.spheres[0].origin, struct.spheres[0].radius, color, 1, 0, level.frameduration);
      }
    }

    waitframe();
  }
}

# /