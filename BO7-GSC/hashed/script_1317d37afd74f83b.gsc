/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1317d37afd74f83b.gsc
**********************************************/

#using script_10f6fed49001c470;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_400030cfadc03f31;
#using scripts\mp\br\gametypes\br_lootchopper.gsc;
#using script_4f9ce8d249a99f4a;
#using script_5218f92aaa1d8675;
#using script_53d999e26576a580;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_695729716dc6f653;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\hostmigration;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;

#namespace namespace_a51eacc5f33e2ef7;

function private autoexec __init__system__() {
  system::register(#"hash_c326b8c166bd5219", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("WZ_CONTRACT_IRONCLAD_CHOPPER_PHASE", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_CHOPPER_PHASE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_CHOPPER_PHASE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_CHOPPER_PHASE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_CHOPPER_PHASE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("BRPlayerEnterGulagMoment", &function_bcb80088eedf87f8, "WZ_CONTRACT_IRONCLAD_CHOPPER_PHASE");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerRespawnedMoment", &function_e96fbdc2693d698d, "WZ_CONTRACT_IRONCLAD_CHOPPER_PHASE");
  level.var_7d6255ef4f065d54 = {};
  level.var_7d6255ef4f065d54.var_d2958f8f05865d78 = utility::function_48f723fdc612ec65(@ "hash_e417538156777b68", 0.2, level.gametypebundle.var_d2958f8f05865d78);
  level.var_7d6255ef4f065d54.var_ffa2c5fe1c38cb78 = utility::function_edc4cc03e9e60b3e(@ "scr_br_quest_bonus_enabled", 1, level.gametypebundle.var_ffa2c5fe1c38cb78);
  level.var_7d6255ef4f065d54.var_1900cf632676172b = utility::function_edc4cc03e9e60b3e(@ "hash_fc594163bc63961b", 5, level.gametypebundle.var_1900cf632676172b);
  level.var_7d6255ef4f065d54.var_286863dc363b45d0 = utility::function_edc4cc03e9e60b3e(@ "hash_868a4514edae1c1d", 1, level.gametypebundle.var_286863dc363b45d0);
  level.var_7d6255ef4f065d54.var_e83b3fcdc1140057 = utility::function_edc4cc03e9e60b3e(@ "hash_204a8db4e2568b1a", 1, level.gametypebundle.var_e83b3fcdc1140057);
  level.var_7d6255ef4f065d54.var_9939a6cfcebfbb3b = utility::function_edc4cc03e9e60b3e(@ "hash_199d84d3cc607999", 1, level.gametypebundle.var_9939a6cfcebfbb3b);
  level.var_7d6255ef4f065d54.var_20505960f9ad627c = utility::function_edc4cc03e9e60b3e(@ "hash_b2afac77f34710f2", 1, level.gametypebundle.var_20505960f9ad627c);
  level.var_7d6255ef4f065d54.var_5e5cf709bf9e63fe = utility::function_edc4cc03e9e60b3e(@ "hash_a5140d137c41afac", 1, level.gametypebundle.var_5e5cf709bf9e63fe);
  level.var_7d6255ef4f065d54.var_b537b9201a25433 = utility::function_edc4cc03e9e60b3e(@ "hash_789080dab16431b1", 1, level.gametypebundle.var_b537b9201a25433);
  function_f95499e17498c229();
  init_dev_gui();
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  activity_instance.analytics = {};
  activity_instance.var_672e189f5075b9cf = {
    #var_9dd85acd5abb3dcd: 0, #activity_instance: activity_instance
  };
  activity_instance.var_c97d49efe8f83b9a = {
    #var_9dd85acd5abb3dcd: 1, #activity_instance: activity_instance
  };
  squad_size = br_public::function_ab5e009b1898c081();
  activity_instance.var_a346cbd10878dc33 = utility::function_edc4cc03e9e60b3e(@ "hash_313eeb8da499ed5a", 10000, activity_instance.var_332f929de1894b2b.var_8f588d88e244c51e[squad_size].var_a346cbd10878dc33);

  level.elite_ironclad.var_d0a537b6b1bae3cf = activity_instance;

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.analytics.start_time = gettime();
  hud_util::showsplashtoteam(activity_instance.team, "elite_ironclad_chopper_start", undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  activity_instance namespace_5c4d20478f7c27fb::function_4e9e312232df58ab("elite_ironclad_chopper_hunt");
  level.elite_ironclad.var_449fbce3a1386b34.state = 3;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();
  function_881b6729969b3c19();
  level callback::add(#"player_item_pickup", &function_c27b3e8cc537cbec, activity_instance.var_672e189f5075b9cf);
  level callback::add(#"player_item_drop", &function_c27b3e8cc537cbec, activity_instance.var_c97d49efe8f83b9a);
  level callback::add(#"hash_6be17d27fe58c7b1", &function_c27b3e8cc537cbec, activity_instance.var_c97d49efe8f83b9a);
  activity_instance thread function_6b9f6bd3769cf431();
}

function activity_ended() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance.analytics.end_time = gettime();

  if(isDefined(activity_instance.chopper)) {
    if(!isDefined(activity_instance.analytics.var_e488f47c368d1e0f)) {
      activity_instance.analytics.var_e488f47c368d1e0f = activity_instance.chopper.maxhealth - activity_instance.chopper.health;
    }
  }

  activity_succeeded = activity_instance_common::function_6bb0be4a3940d6e3(activity_instance);

  if(activity_succeeded && activity_instance.var_332f929de1894b2b.var_1ff3ac3b7136a04d) {
    hud_util::showsplashtoallexceptteam(activity_instance.team, activity_instance.var_332f929de1894b2b.var_1ff3ac3b7136a04d, undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  }

  activity_instance function_893d27ff9f4a36b2(-1);
  setomnvar("ui_br_show_objective_path", 0);

  if(isDefined(activity_instance.var_204bef2a4e702219)) {
    activity_instance.var_204bef2a4e702219 delete();
    activity_instance.var_204bef2a4e702219 = undefined;
  }
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  level callback::remove(#"player_item_pickup", &function_c27b3e8cc537cbec, activity_instance.var_672e189f5075b9cf);
  level callback::remove(#"player_item_drop", &function_c27b3e8cc537cbec, activity_instance.var_c97d49efe8f83b9a);
  level callback::remove(#"hash_6be17d27fe58c7b1", &function_c27b3e8cc537cbec, activity_instance.var_c97d49efe8f83b9a);
  activity_instance function_893d27ff9f4a36b2(-1);
  setomnvar("ui_br_show_objective_path", 0);
  a = activity_instance.analytics;
  dlog_recordevent("dlog_event_br_elite_ironclad_chopper", ["start_time", a.start_time ?? 0, "end_time", a.end_time ?? 0, "end_reason", a.end_reason ?? "unknown", "damage_taken", a.var_e488f47c368d1e0f ?? 0, "crate_x", a.var_5c90bbc9c717ca30[0] ?? 0, "crate_y", a.var_5c90bbc9c717ca30[1] ?? 0, "crate_z", a.var_5c90bbc9c717ca30[2] ?? 0]);
}

function private function_6b9f6bd3769cf431() {
  activity = self;
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  activity endon(#"hash_7f56f456d1553778");

  while(!isDefined(activity.crate) || !br_circle::function_6bf5d4e680297398(activity.crate.origin, br_circle::getdangercircleorigin(), max(0, br_circle::getdangercircleradius() + 500))) {
    wait 1;
  }

  wait 5;
  activity.analytics.end_reason = "Gas";
  activity_instance_common::endactivity(activity, 0);
}

function function_217720e28a0d9d73(chopper) {
  activity = self;
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  activity endon(#"hash_9c3e2191e0214d77");
  chopper.progress = 0;
  activity function_893d27ff9f4a36b2(chopper.progress);
  max_distance = distance2d((chopper.spawn_info.var_4c93b37547ba809b.origin[0], chopper.spawn_info.var_4c93b37547ba809b.origin[1], 0), (chopper.spawn_info.end_location.origin[0], chopper.spawn_info.end_location.origin[1], 0));
  distance = distance2d((chopper.origin[0], chopper.origin[1], 0), (chopper.spawn_info.end_location.origin[0], chopper.spawn_info.end_location.origin[1], 0));

  while(isDefined(chopper) && distance > 1000) {
    wait 0.1;

    if(isDefined(chopper.var_f924da9eea96f5b8) || !chopper.var_611debc92887a848) {
      continue;
    }

    distance = distance2d((chopper.origin[0], chopper.origin[1], 0), (chopper.spawn_info.end_location.origin[0], chopper.spawn_info.end_location.origin[1], 0));
    progress = distance > 0 ? int(100 - distance * 100 / max_distance) : 0;

    if(progress > chopper.progress) {
      chopper.progress = clamp(progress, 0, 100);
      activity function_893d27ff9f4a36b2(chopper.progress);
    }
  }

  activity notify(#"hash_9dc9cfd4934380e0");
  activity function_893d27ff9f4a36b2(-1);
  setomnvar("ui_br_show_objective_path", 0);

  if(isDefined(chopper)) {
    activity.analytics.var_e488f47c368d1e0f = chopper.maxhealth - chopper.health;
    chopper chopper_support::choppersupport_cleanup();
  }

  activity.analytics.end_reason = "Flew Away";
  activity_instance_common::endactivity(activity, 0);
}

function function_f95499e17498c229() {
  namespace_1999aeb00a58bdf6::init();
  level.var_b4c8dcabb0437344 = 1;
  utility::registersharedfunc(#"br_elitechopper", #"elitechopper_oncrateuse", &function_c82ea5054e106d3f);
}

function function_881b6729969b3c19() {
  activity_instance = self;
  spawn_info = activity_instance function_e6790ae36fe99ff3();
  var_2ce51ab4f30cab58 = {
    #var_fd885ad762a02c09: utility::function_edc4cc03e9e60b3e(@ "hash_7e79213f381510ae", 20, activity_instance.var_332f929de1894b2b.var_fd885ad762a02c09), #var_63ccbd180a0cb0e5: utility::function_edc4cc03e9e60b3e(@ "hash_8eb030e9323082b9", 0, activity_instance.var_332f929de1894b2b.var_63ccbd180a0cb0e5), #model: "veh9_mil_air_heli_hind_nuke_weapons", #vehicletype: "veh9_mil_air_heli_hind_nophysics_br_cq", #lifetime: activity_instance.var_332f929de1894b2b.var_c782e0f6720e6dbd, #endposition: spawn_info.end_location, #startingposition: spawn_info.start_location, #accel: activity_instance.var_332f929de1894b2b.var_db8e9a38ce1d2bf1, #speed: activity_instance.var_332f929de1894b2b.var_279abac14446c08a
  };
  setomnvar("ui_br_objective_path_start_x", int(spawn_info.start_location.origin[0]));
  setomnvar("ui_br_objective_path_start_y", int(spawn_info.start_location.origin[1]));
  setomnvar("ui_br_objective_path_end_x", int(spawn_info.end_location.origin[0]));
  setomnvar("ui_br_objective_path_end_y", int(spawn_info.end_location.origin[1]));
  setomnvar("ui_br_show_objective_path", 1);
  chopper = br_lootchopper::lootchopper_spawn(spawn_info.var_4c93b37547ba809b, var_2ce51ab4f30cab58);
  chopper.spawn_info = spawn_info;
  chopper.var_f03e89372b1412a0 = "hitvehicle";

  if(level.var_7d6255ef4f065d54.var_e83b3fcdc1140057) {
    activity_instance.var_204bef2a4e702219 = function_928ec8215c082d1(chopper);
  }

  if(getdvarint(@ "hash_ff1331225be623d0", 0)) {
    objectiveiconid = objidpoolmanager::requestobjectiveid(1);

    if(objectiveiconid != -1) {
      objidpoolmanager::objective_add_objective(objectiveiconid, "<dev string:x24>", spawn_info.start_location.origin, "<dev string:x2b>", "<dev string:x4e>");
      objidpoolmanager::objective_playermask_showtoall(objectiveiconid);
    }

    objectiveiconid = objidpoolmanager::requestobjectiveid(1);

    if(objectiveiconid != -1) {
      objidpoolmanager::objective_add_objective(objectiveiconid, "<dev string:x24>", spawn_info.end_location.origin, "<dev string:x2b>", "<dev string:x4e>");
      objidpoolmanager::objective_playermask_showtoall(objectiveiconid);
    }
  }

  if(isDefined(chopper)) {
    activity_instance.chopper = chopper;
    chopper.activity = activity_instance;

    if(!getdvarint(@ "hash_4905985d9a3997f", 0)) {
      chopper.patrolfunc = &function_5be2ea70f7c40763;
      chopper.var_7eff079c201c90b9 = &function_51c541daff62b8f;
    }

    chopper.lootfunc = &function_29bab5b8c95666eb;
    chopper.gettargetfunc = &function_b9d0768db39dff27;
    chopper.leavefunc = &function_2118f65b3dbf7671;
    chopper.var_5087068ea6aa76fa = &function_fab70accd9b7aa5a;
    chopper.health = activity_instance.var_a346cbd10878dc33;
    chopper.maxhealth = activity_instance.var_a346cbd10878dc33;
    objidpoolmanager::update_objective_icon(chopper.objectiveiconid, "ui_map_icon_elite_attack_chopper_cq");
    objidpoolmanager::function_b525bee82d7796da(chopper.objectiveiconid, &"vehicles/nuclear_chopper");
    objidpoolmanager::update_objective_setbackground(chopper.objectiveiconid, 1);
    objidpoolmanager::update_objective_setzoffset(chopper.objectiveiconid, 200);
    objidpoolmanager::function_373aaf492aabde6f(chopper.objectiveiconid, 246, 192, 72);
    chopper.scriptedobjid = chopper.objectiveiconid;
    activity_instance.objectiveiconid = chopper.objectiveiconid;
    function_fd9ed552c76d6299(chopper.objectiveiconid);
    objective_showtoplayersinmask(chopper.objectiveiconid);

    if(getdvarint(@ "hash_25134c98936f6c13", 1)) {
      objidpoolmanager::update_objective_state(chopper.objectiveiconid, "current");
    }

    activity_instance thread function_fd7ed28773e02d4f(chopper);
    activity_instance thread function_217720e28a0d9d73(chopper);
    return;
  }

  logstring("br_elite_chopper_quest::spawn_chopper - no chopper was spawned!");

  if(getdvarint(@ "hash_7200b73568c19e2", 1)) {
    var_12224e01d73eba98 = spawnStruct();
    circle_center = br_circle::getnextsafecircleorigin();
    var_12224e01d73eba98.origin = (circle_center[0], circle_center[1], 10000);
    var_12224e01d73eba98.activity = activity_instance;
    var_12224e01d73eba98 function_29bab5b8c95666eb();
  }
}

function private function_bcb80088eedf87f8(params) {
  if(self.objectiveiconid) {
    objective_removeclientfrommask(self.objectiveiconid, params.player);
    objective_showtoplayersinmask(self.objectiveiconid);
  }
}

function private function_e96fbdc2693d698d(params) {
  if(self.objectiveiconid) {
    objective_addclienttomask(self.objectiveiconid, params.player);
    objective_showtoplayersinmask(self.objectiveiconid);
  }
}

function private function_e6790ae36fe99ff3() {
  var_694b6cae88e02b2f = function_6868c35ddf672d64();
  spawn_position = function_bf86d5281a04a204(var_694b6cae88e02b2f);
  var_ecedba1f45fc0075 = function_cb32e560869f7a96(var_694b6cae88e02b2f);
  end_position = function_76227b2e513d6c6(var_694b6cae88e02b2f);
  return {
    #var_b19beefa54dead46: var_694b6cae88e02b2f.var_b19beefa54dead46, #end_location: {
      #origin: end_position
    }, #var_4c93b37547ba809b: {
      #origin: var_ecedba1f45fc0075
    }, #start_location: {
      #origin: spawn_position
    }
  };
}

function private function_6868c35ddf672d64() {
  var_39a4a40726264651 = br_circle::getsafecircleorigin();
  var_d3fb25b30951cc1e = br_circle::getsafecircleradius();
  var_54609a12b75c69d9 = br_circle::getnextsafecircleorigin() ?? var_39a4a40726264651;
  var_65a86a3faf11e3a6 = br_circle::getnextsafecircleradius() ?? var_d3fb25b30951cc1e;
  var_4b7050ae8991ac5f = br_circle::getrandompointinboundscircle(var_39a4a40726264651, var_d3fb25b30951cc1e, 1, 1) * (1, 1, 0);
  var_b19beefa54dead46 = br_circle::getrandompointinboundscircle(var_54609a12b75c69d9, var_65a86a3faf11e3a6 * self.var_332f929de1894b2b.var_cd6afba03638d3d7, 0, 1) * (1, 1, 0);
  direction = vectorNormalize(var_b19beefa54dead46 - var_4b7050ae8991ac5f);
  return {
    #var_b19beefa54dead46: var_b19beefa54dead46, #direction: direction, #var_4b7050ae8991ac5f: var_4b7050ae8991ac5f, #next: {
      #radius: var_65a86a3faf11e3a6, #center: var_54609a12b75c69d9
    }, #current: {
      #radius: var_d3fb25b30951cc1e, #center: var_39a4a40726264651
    }
  };
}

function private function_bf86d5281a04a204(var_694b6cae88e02b2f) {
  var_eb3f881793e08ebc = utility::function_edc4cc03e9e60b3e(@ "hash_e61953b7e3732736", 0, self.var_332f929de1894b2b.var_573fddaa4e616ed6);
  spawn_position = var_694b6cae88e02b2f.var_4b7050ae8991ac5f - var_694b6cae88e02b2f.direction * var_eb3f881793e08ebc;
  spawn_position = br::getoffsetspawnoriginmultitrace(spawn_position, (0, 0, 10000));
  return spawn_position;
}

function private function_76227b2e513d6c6(var_694b6cae88e02b2f) {
  var_604496dcdfd6dc4c = var_694b6cae88e02b2f.current.radius * 2 * 0.75;
  var_49afe58e30f58ad9 = 0;
  end_location = var_694b6cae88e02b2f.var_4b7050ae8991ac5f;

  while(var_49afe58e30f58ad9 < var_694b6cae88e02b2f.current.radius) {
    end_location = var_694b6cae88e02b2f.var_4b7050ae8991ac5f + var_694b6cae88e02b2f.direction * (var_604496dcdfd6dc4c + var_49afe58e30f58ad9);
    end_location *= (1, 1, 0);
    end_location = br::getoffsetspawnoriginmultitrace(end_location, (0, 0, 10000));

    if(outofbounds::ispointinoutofbounds(end_location) || br_circle::function_6bf5d4e680297398(end_location, br_circle::getdangercircleorigin(), br_circle::getdangercircleradius())) {
      break;
    }

    var_49afe58e30f58ad9 += 500;
  }

  return end_location;
}

function private function_cb32e560869f7a96(var_694b6cae88e02b2f) {
  var_4c93b37547ba809b = br::getoffsetspawnoriginmultitrace(var_694b6cae88e02b2f.var_4b7050ae8991ac5f, (0, 0, 10000));
  return var_4c93b37547ba809b;
}

function function_fab70accd9b7aa5a(targ, targetvehicle, searchfortarget) {
  ang = 0;

  if(level.elite_ironclad.var_d87e380efda88326) {
    players = teams::getteamdata(level.elite_ironclad.var_d87e380efda88326, "players");

    foreach(player in players) {
      if(player == targ.player) {
        ang += self.activity.var_332f929de1894b2b.var_8b9098f4fa3c77a0;
      }
    }
  }

  if(isDefined(self.attackers)) {
    foreach(attackerinfo in self.attackers) {
      if(attackerinfo.player == targ.player) {
        if(gettime() - attackerinfo.lastdamagetime < self.activity.var_332f929de1894b2b.var_d71573ed399bf9db) {
          ang += self.activity.var_332f929de1894b2b.var_bd6272a5dcf4bfe6;
        }
      }
    }
  }

  return ang;
}

function private function_c27b3e8cc537cbec(params, var_b19ce51dfc12b7f8) {
  if(!getdvarint(@ "hash_ee5b7469e62f2b7d", 0)) {
    return;
  }

  if(params.itembundlename != % "hash_18bbe4ece9b75940" && params.itembundlename != % "hash_5fb15d7c2a806cf5") {
    return;
  }

  activity_instance = var_b19ce51dfc12b7f8.activity_instance;
  chopper = activity_instance.chopper;

  if(!var_b19ce51dfc12b7f8.var_9dd85acd5abb3dcd && params.player.team != activity_instance.team) {
    if(getdvarint(@ "hash_839c23829c79a457", 0)) {
      println("<dev string:x5a>" + activity_instance.var_332f929de1894b2b.var_35d3bca474154747);
    }

    chopper vehicle_setspeed(0, activity_instance.var_332f929de1894b2b.var_35d3bca474154747);
    return;
  }

  var_e0bf21f3b37e1fa6 = getdvarint(@ "hash_ecadb1ef3ab6442f");
  resume_speed = var_e0bf21f3b37e1fa6 ? var_e0bf21f3b37e1fa6 : activity_instance.var_332f929de1894b2b.var_825ee6f224c3b17c;
  reason = var_b19ce51dfc12b7f8.var_9dd85acd5abb3dcd ? "item_dropped_or_removed_resume" : "owner_item_pickup_resume";

  if(getdvarint(@ "hash_839c23829c79a457", 0)) {
    println("<dev string:xb3>" + reason + "<dev string:xe6>" + resume_speed + "<dev string:xef>" + activity_instance.var_332f929de1894b2b.var_35d3bca474154747);
  }

  chopper vehicle_setspeed(resume_speed, activity_instance.var_332f929de1894b2b.var_35d3bca474154747);
}

function function_b9d0768db39dff27() {
  targets = [];

  if(level.elite_ironclad.var_d87e380efda88326) {
    players = teams::getteamdata(level.elite_ironclad.var_d87e380efda88326, "players");
    targets = arraycombine(targets, players);
  }

  if(isDefined(self.attackers)) {
    foreach(attackerinfo in self.attackers) {
      if(isDefined(attackerinfo.player)) {
        if(gettime() - attackerinfo.lastdamagetime < self.activity.var_332f929de1894b2b.var_d71573ed399bf9db) {
          targets = arraycombineunique(targets, [attackerinfo.player]);
        }
      }
    }
  }

  return targets;
}

function function_5be2ea70f7c40763(var_a10117e6e0077ea9) {
  var_f50d248ef7a1bb2d = self.currentaction;

  if(self.currentaction != "patrol") {
    if(var_f50d248ef7a1bb2d == "attacking") {
      self.var_407c4370d6a87679 = gettime();
    }

    self.currentaction = "patrol";
  } else if(self.currentaction == "patrol" && !var_a10117e6e0077ea9) {
    return;
  }

  self clearlookatent();
  self setneargoalnotifydist(300);
  var_e0bf21f3b37e1fa6 = getdvarint(@ "hash_ecadb1ef3ab6442f");

  while(true) {
    if(self.currentaction == "attacking") {
      self.var_407c4370d6a87679 = gettime();
      waitframe();
      continue;
    }

    if(var_a10117e6e0077ea9) {
      var_f3b24900dcebb7bd = var_e0bf21f3b37e1fa6 ? var_e0bf21f3b37e1fa6 : self.activity.var_332f929de1894b2b.var_825ee6f224c3b17c;
      self vehicle_setspeed(var_f3b24900dcebb7bd, self.activity.var_332f929de1894b2b.var_35d3bca474154747);
      self.var_611debc92887a848 = 1;
      chopper_support::choppersupport_movetolocation(self.spawn_info.end_location, 0);
    } else {
      if(chopper_support::choppersupport_checkifactivetargets()) {
        self.var_407c4370d6a87679 = gettime();
      }

      if(isDefined(self.var_407c4370d6a87679) && gettime() - self.var_407c4370d6a87679 > self.activity.var_332f929de1894b2b.var_7a7f4dc94b34e202) {
        if(isDefined(self.var_f924da9eea96f5b8)) {
          self vehicle_setspeed(self.activity.var_332f929de1894b2b.var_3869bfd005e598d3, self.activity.var_332f929de1894b2b.var_31102ae4ce6a01f0);
          chopper_support::choppersupport_movetolocation(self.var_f924da9eea96f5b8, 0);
          self.var_f924da9eea96f5b8 = undefined;
        }

        var_f3b24900dcebb7bd = var_e0bf21f3b37e1fa6 ? var_e0bf21f3b37e1fa6 : self.activity.var_332f929de1894b2b.var_825ee6f224c3b17c;
        self vehicle_setspeed(var_f3b24900dcebb7bd, self.activity.var_332f929de1894b2b.var_35d3bca474154747);
        chopper_support::choppersupport_movetolocation(self.spawn_info.end_location, 0);
      } else {
        allenemies = [];
        sumvectors = (0, 0, 0);

        foreach(player in function_b9d0768db39dff27()) {
          if(player == self.owner) {
            continue;
          }

          if(level.teambased && player.team == self.owner.team) {
            continue;
          }

          if(!player player::isreallyalive()) {
            continue;
          }

          sumvectors += player.origin;
          allenemies[allenemies.size] = player;
        }

        if(isDefined(sumvectors) && allenemies.size > 0) {
          newlocation = sumvectors / allenemies.size;
          newlocation = br::getoffsetspawnoriginmultitrace(newlocation, (0, 0, 10000));
          self.pathgoal = newlocation;
          chopper_support::choppersupport_movetolocation(newlocation);
        }
      }
    }

    hostmigration::function_e4966571d4968fe9(0.1);
  }
}

function function_29bab5b8c95666eb() {
  chopper = self;
  droplocation = br_lootchopper::lootchopper_finddroplocation(chopper.origin + (0, 0, 500));
  crate = airdrop::function_30f0e86320b9c8cc(chopper.origin, droplocation);

  if(isDefined(crate)) {
    activity = chopper.activity;
    crate.activity = activity;
    activity.crate = crate;
    level.elite_ironclad.var_1bf6412a1508273c = chopper.origin;
  }

  wait 2;
  chopper.activity namespace_5c4d20478f7c27fb::function_4e9e312232df58ab("elite_ironclad_chopper_loot");
  level.elite_ironclad.var_449fbce3a1386b34.state = 4;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();
}

function function_c82ea5054e106d3f(player) {
  activity = self.activity;
  common_item::function_45c338c4003d5f13(self, 0);
  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  spawnoptions.critical = 1;
  spawnoptions.spawnoptions = 1;
  spawnoptions.spawnoptions = [self];
  harddrive = common_item::function_61c2c0251e742ffd(%"hash_18bbe4ece9b75940", 1, spawnoptions);
  var_f67995529827f79 = common_cache::function_73fc13f2febd3a2("br_elite_ironclad_chopper_crate");

  if(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount)) {
    common_item::function_38cde6a6acb68ea6(var_f67995529827f79.spawnlistname, var_f67995529827f79.spawncount, spawnoptions);
  }

  activity.var_649e7425ef553196 = harddrive.type;
  activity.analytics.var_5c90bbc9c717ca30 = self.origin;
  airdrop::makecrateunusable();
  waitframe();
  self setscriptablepartstate(#"capture_effect", #"land_fade", 0);
  activity notify(#"hash_7f56f456d1553778");
}

function function_fd7ed28773e02d4f(newchopper) {
  level endon(#"game_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_9dc9cfd4934380e0");
  activity_instance = self;
  newchopper waittill(#"death");
  self notify(#"hash_9c3e2191e0214d77");
  activity_instance function_893d27ff9f4a36b2(-1);
  setomnvar("ui_br_show_objective_path", 0);
  activity_instance.analytics.var_e488f47c368d1e0f = newchopper.maxhealth - newchopper.health;
  activity_instance.analytics.end_reason = "Shot Down";
  level thread br_public::brleaderdialogteam("mission_elite_chopper_heli_destroy", self.teams[0], undefined, 8.5);
}

function function_2118f65b3dbf7671() {
  self vehicle_setspeed(self.activity.var_332f929de1894b2b.var_bb088ea825edf21f, self.activity.var_332f929de1894b2b.var_8ca31ed8b0eab824);
}

function function_51c541daff62b8f() {
  self.var_407c4370d6a87679 = gettime();

  if(!isDefined(self.var_f924da9eea96f5b8)) {
    self.var_f924da9eea96f5b8 = {
      #origin: self.origin
    };
  }
}

function function_893d27ff9f4a36b2(progress) {
  activity_instance = self;
  team_players = teams::getteamdata(activity_instance.team, "players");

  foreach(player in team_players) {
    player setclientomnvar("ui_chopper_progress", progress);
  }
}

function private function_928ec8215c082d1(chopper) {
  if(!isDefined(chopper)) {
    return;
  }

  halfsize = chopper getboundshalfsize();
  halfsize = (min(halfsize[0], 350), min(halfsize[1], 320), min(halfsize[2], 150));
  proxy = spawn("trigger_box", chopper.origin, 0, halfsize, halfsize);
  proxy enablelinkTo();
  proxy linkTo(chopper, "tag_origin");
  proxy.chopper = chopper;
  proxy thread function_a955679cb9da2cee();
  return proxy;
}

function private function_a955679cb9da2cee() {
  level endon(#"game_ended");
  self.chopper endon(#"death");
  proxy = self;
  chopper = proxy.chopper;
  var_3f4f6f4e52021b44 = level.var_7d6255ef4f065d54.var_5e5cf709bf9e63fe;
  var_ac4e98a0c25cab63 = level.var_7d6255ef4f065d54.var_b537b9201a25433;
  var_bf9bcf92c37f2991 = level.var_7d6255ef4f065d54.var_9939a6cfcebfbb3b;
  var_91183ef389263cc = level.var_7d6255ef4f065d54.var_20505960f9ad627c;

  while(isDefined(proxy) && isDefined(chopper)) {
    proxy waittill(#"trigger", hitent);

    if(!isDefined(hitent) || hitent == chopper) {
      continue;
    }

    targetent = hitent;

    if(isPlayer(hitent) && isDefined(hitent.vehicle)) {
      targetent = hitent.vehicle;
    }

    if(!isDefined(targetent) || targetent == chopper) {
      continue;
    }

    now = gettime();

    if(isDefined(targetent.var_de1bbc1dfaa9134e) && now < targetent.var_de1bbc1dfaa9134e) {
      continue;
    }

    targetent.var_de1bbc1dfaa9134e = now + 300;
    var_a5474a05c7246f90 = targetent.origin;
    var_cecd7b799e179dd = vectorNormalize(var_a5474a05c7246f90 - chopper.origin);

    if(!isDefined(var_cecd7b799e179dd)) {
      var_cecd7b799e179dd = (0, 0, 0);
    }

    if(targetent.classname == "script_vehicle") {
      if(var_3f4f6f4e52021b44) {
        targetent dodamage(150, targetent.origin, chopper, chopper, "MOD_TRIGGER_HURT", "danger_circle_br");
      }

      if(var_ac4e98a0c25cab63) {
        targetent vehicle_setvelocity(var_cecd7b799e179dd * 650 + (0, 0, 120));
      }

      continue;
    }

    if(isPlayer(targetent)) {
      if(var_bf9bcf92c37f2991) {
        targetent dodamage(100, targetent.origin, chopper, chopper, "MOD_TRIGGER_HURT", "danger_circle_br");
      }

      if(var_91183ef389263cc) {
        targetent setvelocity(var_cecd7b799e179dd * 500 + (0, 0, 180));
      }

      continue;
    }
  }
}

function private init_dev_gui() {
  devgui::function_9082edeb5db93280("<dev string:xf7>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x13f>", "<dev string:x14c>", &function_675d0a89eec3045a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x159>", "<dev string:x16f>", &function_a75f22f579e636ae);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x185>", "<dev string:x19a>", &function_5b6d86f99d867021);
  devgui::function_77df7fe7dd273e10();
}

function function_675d0a89eec3045a() {
  activity_instance = level.elite_ironclad.var_d0a537b6b1bae3cf;

  if(isDefined(activity_instance.chopper)) {
    activity_instance.chopper dodamage(activity_instance.chopper.maxhealth, activity_instance.chopper.origin);
  }

  if(isDefined(activity_instance.var_204bef2a4e702219)) {
    activity_instance.var_204bef2a4e702219 delete();
    activity_instance.var_204bef2a4e702219 = undefined;
  }
}

function function_a75f22f579e636ae() {
  function_abe085224ac4e6e6(100, 50);
}

function function_5b6d86f99d867021() {
  function_abe085224ac4e6e6(20, 10);
}

function function_abe085224ac4e6e6(speed, accel) {
  activity_instance = level.elite_ironclad.var_d0a537b6b1bae3cf;

  if(isDefined(activity_instance.chopper)) {
    activity_instance.chopper vehicle_setspeed(speed, accel);
  }
}

# /