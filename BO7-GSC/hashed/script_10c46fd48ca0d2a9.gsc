/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10c46fd48ca0d2a9.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using script_22bf2244ec619ed7;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_53d999e26576a580;
#using scripts\mp\loot\common_cache.gsc;
#using script_596b87215f1ff115;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\damagefeedback;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_de17882223d5e361;

function private autoexec __init__system__() {
  system::register(#"hash_b14afdf876cb01e6", [#"activity_common", #"hash_b6d8574c0a05ea39", #"hash_20b69f2e04df3783"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_CAMO_CASE", &activity_type_init);
}

function private function_bcee95ddd99d2a15() {
  if(!isDefined(level.var_70e97061620578e4)) {
    level.var_70e97061620578e4 = getdvarint(@ "hash_cc41019001f07dc7", 1);
  }

  return level.var_70e97061620578e4;
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_CAMO_CASE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_CAMO_CASE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_CAMO_CASE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_CAMO_CASE", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06("saw_activity_camocase", "camocase");
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "BR_CAMO_CASE");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "BR_CAMO_CASE");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &function_322ff9de576df571, "BR_CAMO_CASE");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerEnterGulagMoment", &function_bcb80088eedf87f8, "BR_CAMO_CASE");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerRespawnedMoment", &function_bf8f27141ecc5256, "BR_CAMO_CASE");
  common_item::function_c7bbbfcefe78f798("wz_consumable_camocase", &function_4a865e3b211bc8dc);
  level callback::add(#"player_item_pickup", &function_2f0c8c9fe3c88ac9);
  scriptable::scriptable_adddamagedcallback(&function_e7bc238cb9d8fc5c);
  utility::registersharedfunc(#"hash_d03933715f9746cc", #"hash_a9a996be7041689a", &function_3c1c3414cee13e27);
  level.var_6964602795119cbb = getdvarint(@ "hash_545e75285fb10f56", 90);
  function_f78fe19136422c52();
}

function private function_f78fe19136422c52() {
  game["dialog"]["br_camocase_pickup_team"] = "wzan_cacp";
  game["dialog_prefix"]["br_camocase_pickup_team"] = "dx_br_brsd_sddd_";
  game["dialog"]["br_camocase_pickup_enemy"] = "wzan_cace";
  game["dialog_prefix"]["br_camocase_pickup_enemy"] = "dx_br_brsd_sddd_";
  game["dialog"]["br_camocase_extracted_team"] = "wzan_cext";
  game["dialog_prefix"]["br_camocase_extracted_team"] = "dx_br_brsd_sddd_";
  game["dialog"]["br_camocase_extracted_enemy"] = "wzan_caee";
  game["dialog_prefix"]["br_camocase_extracted_enemy"] = "dx_br_brsd_sddd_";
}

function private function_3c1c3414cee13e27(attacker) {
  level.var_ca7b4a253803f535 = self;
  level.var_da7cf5d6d300a97f = attacker;
}

function private function_4a865e3b211bc8dc(var_ccf139b18af9acea) {
  item = var_ccf139b18af9acea.item;

  if(!isDefined(item)) {
    return;
  }

  id = objidpoolmanager::requestobjectiveid(1);
  item.var_d68de7af459eead8 = id;

  if(id > -1) {
    objidpoolmanager::objective_add_objective(id, "invisible", var_ccf139b18af9acea.origin, "hud_icon_loot_squad_loot_box");
    objidpoolmanager::objective_set_play_intro(id, 0);

    foreach(player in level.players) {
      objective_addclienttomask(id, player);
    }

    objective_showtoplayersinmask(id);
    objective_setbackground(id, 1);
    objective_setzoffset(id, 90);
    function_ac9886e0e2860e18(id, 3800, 4000);
    objective_setlabel(id, &"MP/CAMO_CASE_NAME");
    objective_setdescription(id, &"MP/CAMO_CASE_NAME");
    attacker = level.var_da7cf5d6d300a97f;
    var_898243192b0a7eb8 = level.var_ca7b4a253803f535;
    level.var_da7cf5d6d300a97f = undefined;
    level.var_ca7b4a253803f535 = undefined;

    if(isPlayer(attacker)) {
      foreach(teammember in teams::getteamdata(attacker.team, "players")) {
        var_f205ac92aa8fd344 = var_898243192b0a7eb8.var_58cc57d664322d1d[teammember getentitynumber()];

        if(isDefined(var_f205ac92aa8fd344)) {
          pingowner = teammember;
          break;
        }
      }

      if(!isDefined(pingowner)) {
        pingowner = attacker;
      }

      pingindex = var_f205ac92aa8fd344 ?? attacker calloutmarkerping::function_920a63c06abdefe8(item getscriptableindex());

      if(isDefined(pingindex)) {
        foreach(teammember in teams::getteamdata(attacker.team, "players")) {
          objective_removeclientfrommask(id, teammember);
        }

        objective_showtoplayersinmask(id);
        pingowner thread function_6b60179c50d11fff(item, id, pingindex, attacker.team);
      }
    }
  }
}

function private function_6b60179c50d11fff(item, objid, pingindex, team) {
  level endon(#"game_ended");
  waitframe();
  self waittill("predictiveCalloutClear_" + pingindex);

  if(item && item.var_d68de7af459eead8 == objid) {
    foreach(teammember in teams::getteamdata(team, "players")) {
      objective_addclienttomask(objid, teammember);
    }

    objective_showtoplayersinmask(objid);
  }
}

function private function_2f0c8c9fe3c88ac9(params) {
  if(params.itembundlename != % "hash_48eb5e41f57e9d6c") {
    return;
  }

  if(params.item.var_d68de7af459eead8 > -1) {
    objidpoolmanager::returnobjectiveid(params.item.var_d68de7af459eead8);
    params.item.var_d68de7af459eead8 = undefined;
  }

  player = params.player;
  var_d4999499c4bc719 = params.item.var_d4999499c4bc719;

  if(!var_d4999499c4bc719) {
    var_92ac823481a33a5c = utility::callsharedfunc(#"hash_a66e7abea1bd7742", #"hash_40f17a51b123cbc");
    var_d4999499c4bc719 = var_92ac823481a33a5c ? var_92ac823481a33a5c + "_camocase" : "camocase";
  }

  activity_instance = activity_instance_common::function_9b387cb1af0d5b4b(var_d4999499c4bc719, player.origin);
  activity_instance.carrier = player;
  activity_instance.var_d5bddaa1665c67d7 = gettime();
  activity_participation::function_bc67362dace4370c(activity_instance, player, "PlayerJoinedInteract");
  activity_instance function_f24ccc30549447d6(player);
  activity_instance thread function_d89af9f826e5a5cf(player);
  player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"br_camocase_pickup");
  function_154877743557e2ac(player.team);
  function_da268ff80ded9fd3(player.team);
  activity_instance thread function_69e9096cccd40ac6(player);
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);

  if(!function_bcee95ddd99d2a15()) {
    var_831ad82d8c802fd3 = function_414e11d1e4475844(activity_instance);

    if(!var_831ad82d8c802fd3) {
      activity_instance_common::function_9aeeabe50fc9cc3e(activity_instance);
      assertmsg("<dev string:x24>" + activity_instance.instanceid);
      return;
    }

    activity_instance.var_831ad82d8c802fd3 = var_831ad82d8c802fd3;
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(function_bcee95ddd99d2a15()) {
    activity_instance function_261e514bcaa29e53();
    return;
  }

  activity_instance function_1a3ec0eebefd56c5();
}

function private function_261e514bcaa29e53() {
  activity_instance = self;
  activity_instance notify(#"hash_a62b80420cb16e08");
  activity_instance thread function_1d9595fd30d5726d();
  activity_instance thread function_e8b764e540a2934d(activity_instance.carrier.team);
  msg = utility::waittill_any_ents_return(activity_instance, "decryption_complete", level, "post_end_game_splash");
  var_a7e8f2a6a74dd169 = msg == "post_end_game_splash";
  function_3afe435e41fd7122(var_a7e8f2a6a74dd169, activity_instance.carrier.team);

  if(activity_instance.carrier) {
    activity_instance.carrier namespace_97c12caa4d416ca0::function_96204007f35d9ae5("wz_consumable_camocase");
    activity_instance function_ec36dfa51a4c72d2();
    activity_instance function_56bef63e60ecbba9(activity_instance.carrier.team);
    function_a4290702b80cc2f8(activity_instance.carrier.team);
  }

  function_24a33aa8684e3718(activity_instance);
  activity_instance_common::endactivity(activity_instance, 1);
}

function private function_1d9595fd30d5726d() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  wait level.var_6964602795119cbb;
  activity_instance notify(#"decryption_complete");
}

function private function_1a3ec0eebefd56c5() {
  activity_instance = self;
  wait 3;
  activity_instance function_ccb567f1e137fef6();
  msg = utility::waittill_any_ents_return(activity_instance, "extraction_complete", level, "post_end_game_splash");
  var_a7e8f2a6a74dd169 = msg == "post_end_game_splash";
  function_3afe435e41fd7122(var_a7e8f2a6a74dd169, activity_instance.carrier.team);

  if(activity_instance.carrier) {
    activity_instance.carrier namespace_97c12caa4d416ca0::function_96204007f35d9ae5("wz_consumable_camocase");
    activity_instance function_ec36dfa51a4c72d2();
  }

  activity_instance thread function_55f11a01f7f4333a();
  activity_instance waittill(#"hash_d7a57e8c93f6c7b");
  function_24a33aa8684e3718(activity_instance);
  activity_instance_common::endactivity(activity_instance, 1);
}

function private function_69e9096cccd40ac6(carrier) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  wait 10;

  while(isalive(carrier)) {
    var_ef832427c68eff57 = teams::getteamdata(carrier.team, "alivePlayers");

    foreach(teammember in var_ef832427c68eff57) {
      if(!isDefined(teammember)) {
        continue;
      }

      if(teammember br_public::isplayerinorgoingtogulag()) {
        continue;
      }

      teammember namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_b3e53897668ef0b6");
      teammember common_item::function_96119bed8ab4c5d9({
        #count: 25, #type: % "brloot_wz_payment_camocase"}, 1, 1, 1);
    }

    wait 10;
  }
}

function private function_3afe435e41fd7122(var_a7e8f2a6a74dd169, var_3f3dab9d17942de7) {
  foreach(player in level.players) {
    if(var_a7e8f2a6a74dd169 && player.team == var_3f3dab9d17942de7) {
      player hud_message::showsplash(#"hash_bad2d8bc3dede9dd");
      continue;
    }

    if(!var_a7e8f2a6a74dd169 && player.team != var_3f3dab9d17942de7) {
      player hud_message::showsplash(#"br_camocase_lost");
    }
  }
}

function private function_24a33aa8684e3718(activity_instance) {
  challengename = activity_instance.var_332f929de1894b2b.challengename;
  carrier = activity_instance.carrier;

  if(!challengename || !isPlayer(carrier)) {
    return;
  }

  foreach(teammember in teams::getteamdata(carrier.team, "players")) {
    teammember namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_e7d1846eb566028c");
  }

  challenges::function_37e945722d6497f3(carrier, challengename, 1, 1);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  carrier = activity_instance.carrier;

  if(isPlayer(carrier)) {
    var_c885d4deb5f39925 = int((gettime() - activity_instance.var_d5bddaa1665c67d7) * 0.001);
    carrier function_c481658e5b952c1b(activity_instance.successfullycompleted, var_c885d4deb5f39925);
  }
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.var_5498bde4ce288c9f) {
    activity_instance.var_5498bde4ce288c9f freescriptable();
  }

  if(activity_instance.var_4a4f5f46e6e1ecbc) {
    if(activity_instance.var_35dcdac58b50895c) {
      activity_instance br_contract_manager::deletequestobjicon();
    }

    activity_instance.var_4a4f5f46e6e1ecbc delete();
  }

  if(activity_instance.carrier) {
    activity_instance.carrier namespace_97c12caa4d416ca0::function_96204007f35d9ae5("wz_consumable_camocase");
  }

  activity_instance function_4e96d638610c3f0e();
  activity_instance function_ec36dfa51a4c72d2();
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}

function function_322ff9de576df571(var_8fb6571535ac1544) {
  activity_instance = self;
  victim = var_8fb6571535ac1544.victim;

  if(activity_instance.carrier == victim) {
    activity_instance_common::endactivity(activity_instance, 0);
  }
}

function private function_bcb80088eedf87f8(params) {
  if(!isPlayer(params.player)) {
    return;
  }

  if(self.var_a6869205ffa60b8b > -1) {
    objective_removeclientfrommask(self.var_a6869205ffa60b8b, params.player);
  }

  if(self.var_bdad9c369dea9652 > -1) {
    objective_removeclientfrommask(self.var_bdad9c369dea9652, params.player);
  }
}

function private function_bf8f27141ecc5256(params) {
  function_4a8571255cdbf92b(params.player);
}

function private function_414e11d1e4475844(activity_instance) {
  searchorigin = activity_instance.var_441d26d05f86b224;
  var_332f929de1894b2b = activity_instance.var_332f929de1894b2b;
  locations = getunusedlootcachepoints(searchorigin, var_332f929de1894b2b.var_59a4e8f1b64a3aaa, var_332f929de1894b2b.var_5d0823b5fb9026e4, 1);

  if(!locations || locations.size < 1) {
    return;
  }

  bestnode = undefined;
  var_9ff23d40926f7166 = var_332f929de1894b2b.var_59a4e8f1b64a3aaa * var_332f929de1894b2b.var_59a4e8f1b64a3aaa;

  foreach(node in locations) {
    tracestart = node.origin + anglesToForward(node.angles) * 10 + (0, 0, 20);

    if(!trace::sphere_trace_passed(tracestart, tracestart + (0, 0, 10000), 15)) {
      continue;
    }

    distsqrd = distance2dsquared(node.origin, searchorigin);

    if(distsqrd < var_9ff23d40926f7166) {
      var_9ff23d40926f7166 = distsqrd;
      bestnode = node;
    }
  }

  if(bestnode) {
    disablelootspawnpoint(bestnode.index);
  }

  return bestnode;
}

function private function_ccb567f1e137fef6() {
  activity_instance = self;
  var_831ad82d8c802fd3 = activity_instance.var_831ad82d8c802fd3;

  if(!var_831ad82d8c802fd3) {
    assertmsg("<dev string:x6d>" + activity_instance.instanceid);
    return;
  }

  var_4a4f5f46e6e1ecbc = spawn("script_model", var_831ad82d8c802fd3.origin);
  var_4a4f5f46e6e1ecbc.angles = var_831ad82d8c802fd3.angles;
  var_4a4f5f46e6e1ecbc setModel("military_loot_crate_01_br_scavenger_01");
  var_4a4f5f46e6e1ecbc setscriptablepartstate("body", "scavenger_closed");
  var_4a4f5f46e6e1ecbc common_cache::function_e35d5e97bd22367(&function_bd67faa7bb3d04f3);
  var_4a4f5f46e6e1ecbc.activity = activity_instance;
  var_4a4f5f46e6e1ecbc function_7653c765b6c7b815();
  activity_instance.var_4a4f5f46e6e1ecbc = var_4a4f5f46e6e1ecbc;
  activity_instance function_eeca0c0b1d2bbb42();
  activity_instance waittill(#"hash_8b2ae4c24c8eb8f9");
  var_4a4f5f46e6e1ecbc enablescriptableplayeruse(activity_instance.carrier);
  var_4a4f5f46e6e1ecbc setotherent(activity_instance.carrier);
  activity_instance thread function_b2fd5e6885eb8d5c();
}

function private function_b2fd5e6885eb8d5c() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  wait 30;
  activity_instance_common::endactivity(activity_instance, 0);
}

function private function_bd67faa7bb3d04f3(instance, part, state, player, bautouse, usestring) {
  cacheentity = instance.entity;
  activity_instance = cacheentity.activity;

  if(activity_instance.carrier != player) {
    return;
  }

  if(activity_instance.var_35dcdac58b50895c) {
    activity_instance br_contract_manager::deletequestobjicon();
  }

  activity_instance function_a7bf6cbfc740ee8a(cacheentity);
  activity_instance.var_4a4f5f46e6e1ecbc delete();
  activity_instance.var_4a4f5f46e6e1ecbc = undefined;
  player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_741bdcb04fe0c27d");
  activity_instance notify(#"extraction_complete");
}

function private function_a7bf6cbfc740ee8a(var_4a4f5f46e6e1ecbc) {
  activity_instance = self;
  var_332f929de1894b2b = activity_instance.var_332f929de1894b2b;

  if(!var_332f929de1894b2b.var_3e2ad03b8de0eb78 || !var_332f929de1894b2b.var_9b43053f1debe16f) {
    return;
  }

  leftvector = anglestoleft(var_4a4f5f46e6e1ecbc.angles);
  startorigin = var_4a4f5f46e6e1ecbc.origin + (0, 0, 30);
  endorigin = var_4a4f5f46e6e1ecbc.origin + leftvector * 30;
  spawnoptions = common_item::function_f5dfaa3bbdf99a33(endorigin, startorigin, var_4a4f5f46e6e1ecbc.angles);
  spawnoptions.var_8d4f327170228364 = 0;
  spawnoptions.var_9161cf0784b6951d = 0;
  spawnoptions.var_44d5025c8cfbd48e = var_332f929de1894b2b.var_9b43053f1debe16f;
  spawnoptions.var_2321e933cbdf46d8 = 10;
  common_item::function_38cde6a6acb68ea6(var_332f929de1894b2b.var_3e2ad03b8de0eb78, var_332f929de1894b2b.var_9b43053f1debe16f, spawnoptions);
}

function private function_eeca0c0b1d2bbb42() {
  activity_instance = self;
  var_332f929de1894b2b = activity_instance.var_332f929de1894b2b;
  var_3ab925c0e7a8944d = activity_instance.var_831ad82d8c802fd3.origin;
  var_8af46db4ed9de27a = level.package_airdrop.var_afc3b97ba5d5d1ea[randomint(level.package_airdrop.var_afc3b97ba5d5d1ea.size)];
  offset = var_8af46db4ed9de27a.offset;
  spawnorigin = (var_3ab925c0e7a8944d[0] - offset[0], var_3ab925c0e7a8944d[1] - offset[1], var_3ab925c0e7a8944d[2] - offset[2] + 500);
  drone = spawnscriptable(var_332f929de1894b2b.var_42f483d6f33f4bb7, spawnorigin);
  drone setscriptablepartstate(#"model", #"loaded");
  drone.health = var_332f929de1894b2b.dronehealth;
  drone.maxhealth = drone.health;
  drone.activity = activity_instance;
  drone.var_d674b579618cf41c = 1;
  drone.var_8af46db4ed9de27a = var_8af46db4ed9de27a;
  activity_instance.var_5498bde4ce288c9f = drone;
  activity_instance function_b2f3af745110c63f();
  activity_instance thread function_7db638e81343131b();
}

function private function_7db638e81343131b() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  drone = activity_instance.var_5498bde4ce288c9f;
  var_8af46db4ed9de27a = drone.var_8af46db4ed9de27a;
  var_276b76f70de87d56 = 15 + var_8af46db4ed9de27a.traveltime + var_8af46db4ed9de27a.var_ba493c8ae1b4b618;
  activity_instance.var_24ff4253a8beb98c = var_276b76f70de87d56;
  activity_instance notify(#"hash_3b29804502300945");
  drone function_b1fab104e79f7a3b();
  drone setscriptablepartstate(#"move", var_8af46db4ed9de27a.var_d9ea87adf72ef5ce);
  wait var_8af46db4ed9de27a.traveltime + var_8af46db4ed9de27a.var_ba493c8ae1b4b618;

  if(!activity_instance.var_5498bde4ce288c9f) {
    return;
  }

  activity_instance notify(#"hash_8b2ae4c24c8eb8f9");
}

function private function_b1fab104e79f7a3b() {
  drone = self;
  endtime = gettime() + 15000;

  while(gettime() < endtime) {
    var_c6c4c1448228eeb8 = randomint(level.package_airdrop.patrols.size);
    patrol = level.package_airdrop.patrols[var_c6c4c1448228eeb8];

    if(!patrol) {
      continue;
    }

    patrolname = patrol.patrolname;
    var_d30ef0ef2abf559f = patrol.var_16bee1ccefdd6c10;
    var_233a7ffc91bf1c87 = patrol.var_6b70686ee3dbedfc;

    for(var_c6c4c1448228eeb8 = 0; var_c6c4c1448228eeb8 < var_d30ef0ef2abf559f.size; var_c6c4c1448228eeb8++) {
      if(gettime() >= endtime) {
        break;
      }

      drone setscriptablepartstate(patrolname, getxhash("" + var_c6c4c1448228eeb8 + 1));
      wait var_d30ef0ef2abf559f[var_c6c4c1448228eeb8] + var_233a7ffc91bf1c87[var_c6c4c1448228eeb8];
    }

    drone setscriptablepartstate(patrolname, #"0");
  }
}

function private function_b2f3af745110c63f() {
  activity_instance = self;
  activity_instance br_contract_manager::createquestobjicon("saw_ui_map_icon_obj_special_delivery", "current", undefined, activity_instance);
  activity_instance.var_35dcdac58b50895c = activity_instance.objectiveiconid;
  objective_onentity(activity_instance.var_35dcdac58b50895c, activity_instance.var_4a4f5f46e6e1ecbc);
  objective_setzoffset(activity_instance.var_35dcdac58b50895c, 90);
  activity_instance namespace_5c4d20478f7c27fb::function_87a015bf03f9d1f6(activity_instance.var_35dcdac58b50895c);
}

function private function_f24ccc30549447d6(carrier) {
  activity_instance = self;
  var_26ee5bb73fefdf98 = objidpoolmanager::requestobjectiveid(1);
  activity_instance.var_a6869205ffa60b8b = var_26ee5bb73fefdf98;

  if(var_26ee5bb73fefdf98 > -1) {
    objidpoolmanager::objective_add_objective(var_26ee5bb73fefdf98, "current", carrier.origin, "hud_icon_loot_squad_loot_box");
    objidpoolmanager::objective_set_play_intro(var_26ee5bb73fefdf98, 0);
    objidpoolmanager::update_objective_onentity(var_26ee5bb73fefdf98, carrier);
    objective_setzoffset(var_26ee5bb73fefdf98, 90);
    objective_setlabel(var_26ee5bb73fefdf98, &"MP/CAMO_CASE_NAME");
    objective_setdescription(var_26ee5bb73fefdf98, &"MP/CAMO_CASE_NAME");
    objidpoolmanager::function_fc254ec700eebe16(var_26ee5bb73fefdf98, carrier);
    objidpoolmanager::objective_showdistance(var_26ee5bb73fefdf98, 0);
  }

  var_299688fe2e68a9e3 = objidpoolmanager::requestobjectiveid(1);
  activity_instance.var_bdad9c369dea9652 = var_299688fe2e68a9e3;

  if(var_299688fe2e68a9e3 > -1) {
    objidpoolmanager::objective_add_objective(var_299688fe2e68a9e3, "active", carrier.origin, "hud_icon_loot_squad_loot_box");
    objidpoolmanager::objective_set_play_intro(var_299688fe2e68a9e3, 0);
    objidpoolmanager::update_objective_onentity(var_299688fe2e68a9e3, carrier);
    objidpoolmanager::function_373aaf492aabde6f(var_299688fe2e68a9e3, 238, 22, 22, 1);
    objective_setlabel(var_299688fe2e68a9e3, &"MP/CAMO_CASE_NAME");
    objective_setdescription(var_299688fe2e68a9e3, &"MP/CAMO_CASE_NAME");
  }

  foreach(player in level.players) {
    activity_instance function_4a8571255cdbf92b(player);
  }

  carrier br::function_f2d49b5c22624ea2();
  carrier setclientomnvar("ui_br_under_uav", 1);
}

function private function_4a8571255cdbf92b(player) {
  if(!isPlayer(player) || player br_public::isplayerinorgoingtogulag()) {
    return;
  }

  if(self.var_a6869205ffa60b8b > -1 && player.team == self.carrier.team) {
    objective_addclienttomask(self.var_a6869205ffa60b8b, player);
    objective_showtoplayersinmask(self.var_a6869205ffa60b8b);
  }

  if(self.var_bdad9c369dea9652 > -1 && player.team != self.carrier.team) {
    objective_addclienttomask(self.var_bdad9c369dea9652, player);
    objective_showtoplayersinmask(self.var_bdad9c369dea9652);
  }
}

function private function_ec36dfa51a4c72d2() {
  activity_instance = self;

  if(activity_instance.var_a6869205ffa60b8b > -1) {
    objidpoolmanager::returnobjectiveid(activity_instance.var_a6869205ffa60b8b);
    activity_instance.var_a6869205ffa60b8b = undefined;
  }

  if(activity_instance.var_bdad9c369dea9652 > -1) {
    objidpoolmanager::returnobjectiveid(activity_instance.var_bdad9c369dea9652);
    activity_instance.var_bdad9c369dea9652 = undefined;
  }

  carrier = activity_instance.carrier;

  if(carrier) {
    if(!carrier.var_6b6612d9ed859a59) {
      carrier br::function_ccd86d629929e144();
    }

    carrier setclientomnvar("ui_br_under_uav", 0);
  }
}

function private function_d89af9f826e5a5cf(carrier) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(function_bcee95ddd99d2a15()) {
    activity_instance waittill(#"hash_a62b80420cb16e08");
    var_d7d83a85648ecef9 = int(level.var_6964602795119cbb * 1000);
    activity_instance function_4970909f06babe78(carrier, gettime() + var_d7d83a85648ecef9);
    return;
  }

  activity_instance waittill(#"hash_3b29804502300945");
  var_d7d83a85648ecef9 = int((3 + activity_instance.var_24ff4253a8beb98c) * 1000);
  activity_instance function_4970909f06babe78(carrier, gettime() + var_d7d83a85648ecef9);
  activity_instance thread function_664953996fe2d77a(carrier);
}

function private function_4970909f06babe78(carrier, var_d6e47c929231d535) {
  foreach(teammember in teams::getteamdata(carrier.team, "players")) {
    teammember setclientomnvar("ui_br_weapon_case_carrier_id", carrier.sessionuimemberindex);
    teammember setclientomnvar("ui_br_weapon_case_end_time", var_d6e47c929231d535);
    teammember setclientomnvar("ui_br_weapon_case_widget_visibility_state", teammember == carrier ? 1 : 2);
  }
}

function private function_664953996fe2d77a(player) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance waittill(#"hash_8b2ae4c24c8eb8f9");
  var_d6e47c929231d535 = gettime() + 30000;
  player setclientomnvar("ui_br_weapon_case_widget_visibility_state", 4);

  foreach(teammember in teams::getteamdata(player.team, "players")) {
    teammember setclientomnvar("ui_br_weapon_case_end_time", var_d6e47c929231d535);
  }
}

function private function_4e96d638610c3f0e() {
  activity_instance = self;
  carrier = activity_instance.carrier;
  issuccess = activity_instance.successfullycompleted == 1;

  if(!carrier) {
    return;
  }

  foreach(teammember in teams::getteamdata(carrier.team, "players")) {
    teammember setclientomnvar("ui_br_weapon_case_widget_visibility_state", issuccess ? 0 : 3);
  }
}

function private function_55f11a01f7f4333a() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  drone = activity_instance.var_5498bde4ce288c9f;
  var_332f929de1894b2b = activity_instance.var_332f929de1894b2b;

  if(!drone) {
    return;
  }

  drone setscriptablepartstate(#"move", #"exit");
  wait var_332f929de1894b2b.var_f8add68a084d4abf;

  if(!activity_instance.var_5498bde4ce288c9f) {
    return;
  }

  activity_instance.var_5498bde4ce288c9f freescriptable();
  activity_instance.var_5498bde4ce288c9f = undefined;
  activity_instance notify(#"hash_d7a57e8c93f6c7b");
}

function private function_e7bc238cb9d8fc5c(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!instance.var_d674b579618cf41c) {
    return;
  }

  instance.health -= idamage;

  if(isPlayer(eattacker)) {
    eattacker damagefeedback::updatehitmarker("hitequip", instance.health <= 0, 0, 1);
  }

  if(instance.health <= 0) {
    waitframe();
    activity_instance = instance.activity;
    activity_instance.var_5498bde4ce288c9f = undefined;
    instance freescriptable();
    activity_instance_common::endactivity(activity_instance, 0);
  }
}

function private function_da268ff80ded9fd3(var_3f3dab9d17942de7) {
  if(!level.var_eba918121149d9f7) {
    hud_util::showsplashtoallexceptteam(var_3f3dab9d17942de7, #"hash_141c373e2313a094");
    level.var_eba918121149d9f7 = 1;
  }
}

function private function_154877743557e2ac(var_3f3dab9d17942de7) {
  br_public::brleaderdialogteam("br_camocase_pickup_team", var_3f3dab9d17942de7);
  function_e813ab44411244ed("br_camocase_pickup_enemy", var_3f3dab9d17942de7);
}

function private function_56bef63e60ecbba9(var_3f3dab9d17942de7) {
  br_public::brleaderdialogteam("br_camocase_extracted_team", var_3f3dab9d17942de7);
  function_e813ab44411244ed("br_camocase_extracted_enemy", var_3f3dab9d17942de7);
}

function private function_e813ab44411244ed(dialogkey, var_3f3dab9d17942de7) {
  enemyteams = team_utility::getenemyteams(var_3f3dab9d17942de7);

  foreach(enemyteam in enemyteams) {
    br_public::brleaderdialogteam(dialogkey, enemyteam);
  }
}

function private function_e8b764e540a2934d(var_3f3dab9d17942de7) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_bb87b83c9ea74676 = level.var_6964602795119cbb - 10.2;

  if(var_bb87b83c9ea74676 > 0) {
    wait var_bb87b83c9ea74676;
  }

  foreach(player in teams::getteamdata(var_3f3dab9d17942de7, "players")) {
    player playlocalsound(#"hash_5fcd25fde7be00e5");
  }

  activity_instance thread function_311500b20a9bee89(var_3f3dab9d17942de7);
}

function private function_311500b20a9bee89(var_3f3dab9d17942de7) {
  activity_instance = self;
  activity_instance endon(#"decryption_complete");
  activity_instance endon(#"instance_destroyed");
  activity_instance waittill(#"activity_ended");

  foreach(player in teams::getteamdata(var_3f3dab9d17942de7, "players")) {
    player stoplocalsound(#"hash_5fcd25fde7be00e5");
  }
}

function private function_a4290702b80cc2f8(var_3f3dab9d17942de7) {
  foreach(player in teams::getteamdata(var_3f3dab9d17942de7, "players")) {
    player playlocalsound(#"hash_7621826b67a9a53e");
  }
}

function private function_c481658e5b952c1b(is_extraction_successful, time_held_seconds) {
  player = self;
  player dlog_recordplayerevent("dlog_event_br_camocase_hold", ["is_extraction_successful", is_extraction_successful, "time_held_seconds", time_held_seconds]);
}