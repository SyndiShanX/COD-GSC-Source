/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d92a7d1d91c8e9.gsc
*********************************************/

#using script_14d76aa023628152;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_37e6b1587adf7c3d;
#using script_3ab6e780a7cbd499;
#using script_400030cfadc03f31;
#using scripts\mp\uav_tower.gsc;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using script_7775f591698cd091;
#using script_7eca8aa39a084054;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;

#namespace namespace_91f62ba99d2af747;

function private autoexec __init__system__() {
  system::register(#"hash_f603f7330a687382", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_SUPPLY_DROP", &function_bd7aef78899644f1);
}

function function_bd7aef78899644f1() {
  activity_common::function_944074f3079c1d4e("REV_OB_SUPPLY_DROP", 0, &function_59547e5490d6b5ff);
  activity_common::function_944074f3079c1d4e("REV_OB_SUPPLY_DROP", 3, &function_76fdf0e71b99341c);
  activity_common::function_944074f3079c1d4e("REV_OB_SUPPLY_DROP", 2, &function_c13a6b087504afbf);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_SUPPLY_DROP");
  level.towerusetime = getdvarfloat(@ "scr_uav_tower_use_time", 5);
  uav_tower::scriptmodelanims();
  utility::registersharedfunc("ob_supply_drop_computer_station", #"hack", &function_33098cdba53c5f16);
  utility::registersharedfunc("ob_supply_drop_computer_station", #"start_hacking", &function_ad481f061d06b322);
  scriptable::scriptable_addusedcallbackbypart("supply_drop_computer_station_usable", &function_a5e5a8e5e605833);
  thread function_1d7810a0393e4c99();
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, 1);
}

function function_59547e5490d6b5ff() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_bf3e93c4275b67e8 = namespace_4a69edc3725e741::function_ee700758cb24d61f(self.varianttag);
  self.var_2020d87ab8c5f43 = self.var_91c91f4a631c481d.requireblackhat;
  var_12ab4d3baad7009a = spawnStruct();
  var_12ab4d3baad7009a.var_7ea9cd2acef9a15a = self.var_91c91f4a631c481d.var_14de30929d791f66;
  var_12ab4d3baad7009a.scriptkey = "activity_supply_drop";
  var_12ab4d3baad7009a.activity_instance = self;
  var_12ab4d3baad7009a.var_ef6f80c6b8c978b0 = &function_6a8629a1a322550;
  var_12ab4d3baad7009a.usetimeoverride = 6;
  var_12ab4d3baad7009a.var_e7b18ae1138556ae = "sat_ob_activity_supply_drops";
  self.var_12ab4d3baad7009a = var_12ab4d3baad7009a;
  var_614c34d5d1f05642 = utility::getStruct(self.varianttag, "script_noteworthy");
  origin = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(var_614c34d5d1f05642.origin);
  angles = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(var_614c34d5d1f05642.angles);
  var_c331eec35ae09a48 = spawnscriptable("sat_ob_supply_drop_computer_station", origin, angles);
  self.var_c331eec35ae09a48 = var_c331eec35ae09a48;
  self.var_c331eec35ae09a48 interaction::function_316e9b54139e4683(&function_ca23e17ef100653b);
  var_c331eec35ae09a48.activity_instance = self;
  var_6780714ae7fff864 = utility::getStructArray(var_614c34d5d1f05642.target, "targetname");

  if(var_6780714ae7fff864.size > 0) {
    var_c331eec35ae09a48.var_beec06aae23869c2 = utility::array_random(var_6780714ae7fff864);
  }

  self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(var_c331eec35ae09a48.var_beec06aae23869c2.origin);
  self.var_c331eec35ae09a48.disabled = 1;
  self.var_c331eec35ae09a48 setscriptablepartstate(#"objective", #"hide");
  namespace_d6b7e33ec877018f::function_934ca6cc64ad906d();
  self.var_c331eec35ae09a48.disabled = 0;
  self.var_c331eec35ae09a48 setscriptablepartstate(#"objective", #"show");
  namespace_1d3efb0653be7db7::function_9c6b2d04234d7b5e(self, self.var_c331eec35ae09a48);

  var_c331eec35ae09a48 utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "ob_supply_drop_computer_station");
  self.var_c331eec35ae09a48 setscriptablepartstate(#"supply_drop_computer_station_usable", #"usable");
  function_1e95216eb362bc35();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_c13a6b087504afbf() {
  namespace_d6b7e33ec877018f::function_36bad4a225ab3edb();

  if(self.var_c331eec35ae09a48) {
    self.var_c331eec35ae09a48 setscriptablepartstate(#"supply_drop_computer_station_usable", #"unusable");
  }

  activity_succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(!activity_succeeded) {
    if(self.var_78059c8980382916) {
      function_6b04d28c8d639ddd(self.var_78059c8980382916);
      self.var_78059c8980382916 setscriptablepartstate("objective", "inactive", 0);
      thread function_10b44ada12dd3ab7(self.var_78059c8980382916);
    }

    if(self.var_59af0b58285eafbc) {
      foreach(crate in self.var_59af0b58285eafbc) {
        crate thread function_246396b3ffe0f5a9();
      }
    }
  }
}

function private function_1d7810a0393e4c99() {
  utility::flag_wait("airdrop_init_crate_data");
  leveldata = airdrop::getleveldata("sat_ob_activity_supply_drops");
  leveldata.capturestring = &"sat_ob_activities/activity_supply_drop_capture";
  leveldata.basemodel = "sat_ava_storage_lootbox_01_fxanim_ob_supply_activity";
  leveldata.mountmantlemodel = undefined;
  leveldata.supportsownercapture = 0;
  leveldata.headicon = undefined;
  leveldata.minimapicon = "ui_map_icon_jugg_drop";
  leveldata.usepriority = -1;
  leveldata.usefov = 180;
  leveldata.friendlyuseonly = 0;
  leveldata.ownerusetime = 2.5;
  leveldata.otherusetime = 2.5;
  leveldata.var_58f58ae1d854e3e4 = 1;
  leveldata.activatecallback = &namespace_6b322b49d0321852::function_fb6c3479f030388c;
  leveldata.capturecallback = &namespace_6b322b49d0321852::function_485a75456c8c1ba7;
  leveldata.destroycallback = &namespace_6b322b49d0321852::function_ac7efea98467d107;
  leveldata.destroyoncapture = 0;
  leveldata.isdropcrate = 1;
  leveldata.nevertimeout = 1;
  leveldata.objectid = "override_locks";
}

function private function_10b44ada12dd3ab7(plane) {
  plane endon(#"death");

  while(true) {
    self waittill(#"hash_40c27de397ac93e3", crate);
    crate thread function_246396b3ffe0f5a9();
  }
}

function private function_246396b3ffe0f5a9() {
  self notify(#"hash_55dc19d10900e5e0");
  self endon(#"hash_55dc19d10900e5e0");
  self endon(#"death");
  function_6b04d28c8d639ddd(self);
  self setscriptablepartstate("ob_supply_drop", "usable_with_no_objective_and_ping");

  if(isDefined(self.var_336fa3335fffac6a)) {
    self.var_336fa3335fffac6a setscriptablepartstate(#"smoke_signal", #"off", 0);
    self.var_336fa3335fffac6a freescriptable();
  }

  if(!self.isusable) {
    self waittill(#"crate_dropped");
  }

  airdrop::deactivatecrate(1);
  airdrop::monitorimpactend();
  thread namespace_6b322b49d0321852::function_ef1b5c1ce4991a7c(180);
}

function private function_6b04d28c8d639ddd(scriptable) {
  if(scriptable.var_d26c6dba74c8a179) {
    foreach(player in scriptable.var_d26c6dba74c8a179) {
      var_4ad71f4b8d1454b6 = scriptable.var_58cc57d664322d1d[player getentitynumber()];
      player.var_7c3b24113ae1820f[var_4ad71f4b8d1454b6] = undefined;
      scriptable.var_58cc57d664322d1d[player getentitynumber()] = undefined;
      scriptable.var_d26c6dba74c8a179[player getentitynumber()] = undefined;
    }
  }

  scriptable calloutmarkerping::function_608710c894185549();
}

function function_76fdf0e71b99341c() {
  if(isDefined(self.var_c331eec35ae09a48.anim_node)) {
    self.var_c331eec35ae09a48.anim_node delete();
  }

  if(self.var_c331eec35ae09a48) {
    self.var_c331eec35ae09a48 freescriptable();
  }

  if(self.var_da9112fb5199f4a2.size > 0) {
    namespace_b5d6686c7416637::function_3604220db3a0a0cf(self.var_da9112fb5199f4a2);
  }

  namespace_20068dc888f24d36::function_efed3b94b1f93a();
}

function function_33098cdba53c5f16(var_e47a9edb8bd5d971, attacker) {
  self.activity_instance notify(#"hash_83784f210afe107d", "by_black_hat");
  utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
  thread function_af6d154e2b1dd455(attacker);
  self setscriptablepartstate(#"supply_drop_computer_station_usable", #"unusable");
  thread function_ee123ed866289414(self.activity_instance, self.var_beec06aae23869c2.origin, self.var_beec06aae23869c2.radius);
}

function function_a5e5a8e5e605833(instance, part, state, player, bautouse, usestring) {
  instance thread function_c81c163bc4541024(player);
}

function private function_c81c163bc4541024(player) {
  if(self.var_1674515c4a4c0655.size || self.disabled) {
    return;
  }

  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, self, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    self.activity_instance notify(#"hash_83784f210afe107d", "by_black_hat");
    utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
    thread function_af6d154e2b1dd455(player);
    self setscriptablepartstate(#"supply_drop_computer_station_usable", #"unusable");
    thread function_ee123ed866289414(self.activity_instance, self.var_beec06aae23869c2.origin, self.var_beec06aae23869c2.radius);
    level callback::callback(#"hash_91f2a0e70afebfe1", {
      #activity_instance: self.activity_instance, #var_348c69fddae40dc6: #"hash_b083169c6da221d9", #player: player
    });
  }
}

function function_ad481f061d06b322(params) {
  player = params.hacker;
  black_hat_data = params.black_hat_data;
  assert(isDefined(player) && isDefined(black_hat_data));
  player endon(#"death_or_disconnect");
  var_c331eec35ae09a48 = self;

  while(black_hat_data.state == "hacking") {
    wait 0.2;
  }

  if(isDefined(black_hat_data.var_aa778d21f7d75252)) {
    black_hat_data.var_aa778d21f7d75252 = 0;
  }
}

function function_ca23e17ef100653b(usable, player) {
  if(usable.var_1674515c4a4c0655.size) {
    if(arraycontains(usable.var_1674515c4a4c0655, player)) {
      return {
        #string: &"", #type: "HINT_NOICON"};
    } else {
      return {
        #string: &"sat_ob_activities/interaction_hacking_in_progress", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  if(usable.disabled) {
    return {
      #string: &"sat_ob_activities/activity_supply_drop_disabled", #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"sat_ob_activities/activity_supply_drop_call", #type: "HINT_NOICON"};
}

function function_af6d154e2b1dd455(player) {
  self endon(#"death");
  self.activity_instance.var_a4350e73a4097c74 = 1;
  squad = player squad_utility::getsquadmembers(undefined, 0);
  self.activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcasupplydropbrief", squad);

  if(isDefined(self.var_beec06aae23869c2)) {
    valid_pos = self.var_beec06aae23869c2.origin;
  } else {
    valid_pos = getclosestpointonnavmesh(self.origin + vectorNormalize(anglesToForward(self.angles)) * -350);
  }

  self.activity_instance notify(#"hash_eda2046b3a4c3ac1");
  thread namespace_6b322b49d0321852::function_989989bf968b8c87(valid_pos, undefined, 1, self.activity_instance.var_12ab4d3baad7009a, self.activity_instance, squad);
}

function function_6a8629a1a322550(player) {
  activity_instance = self.var_ebdee6c72f36a868.activity_instance;
  activity_participation::function_bc67362dace4370c(activity_instance, player, "PlayerJoinedInteract");
  namespace_9085ae059032a84f::updateprogress(1, activity_instance);

  if(self.var_987667fbf7b04d39) {
    activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcasupplydropcradle", [player]);
    wait 3;
  }

  wait 1;
  activity_instance thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcasupplydropsuccess");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_ee123ed866289414(activityinstance, origin, radius = 5000) {
  activityinstance namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:enc_ob_supply_drop_guards", origin, radius, 1, 1, 1, 2);
}

function function_1e95216eb362bc35() {
  self endon(#"activity_ended");

  if(isDefined(self.varianttag) && isDefined(self.var_c331eec35ae09a48.var_beec06aae23869c2.script_noteworthy)) {
    var_edd0cb6e9ee724e9 = "supply_drop_cover_" + self.varianttag + "_" + self.var_c331eec35ae09a48.var_beec06aae23869c2.script_noteworthy;
    self.var_da9112fb5199f4a2 = namespace_b5d6686c7416637::function_a315cc5d1dee425a(var_edd0cb6e9ee724e9);
    waitframe();
    namespace_20068dc888f24d36::function_32cfd42b1e17145d();
  }
}

function function_4f26a430a459c9c1() {
  self endon(#"interact_finished");

  if(getdvarint(@ "hash_88139d8050929519", 0) != 12345678) {
    return;
  }

  wait level.towerusetime * 0.6;
  setDvar(@ "hash_f2ad6e3c99187b3d", "<dev string:x24>");
}

function function_85416d5e40ce3dbb(original_origin, var_313b5fa657b67797) {
  level endon(#"game_ended");

  while(true) {
    sphere(original_origin + (0, 0, 35), 5, (1, 0, 1), 0, level.frameduration);
    sphere(original_origin + var_313b5fa657b67797, 5, (0, 0, 1), 0, level.frameduration);
    waitframe();
  }
}

# /