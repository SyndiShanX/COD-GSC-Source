/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_13d1045efbac1c12.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2399696a9d953451;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\common\equipment\at_mine.gsc;
#using script_3edd59d0d3fc3262;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_5560f3066718e34c;
#using script_5fc1b76d5342bc8c;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using script_96d3ed6f46e10f4;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using scripts\anim\shared;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\hud_util;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\weapons;

#namespace cancer_confront;

function private autoexec __init__system__() {
  system::register(#"hash_884c504203d296d9", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(!var_bee88dc45b24de19.var_49178f6e5c220274) {
    return;
  }

  activity_common::registeractivitytype("REV_OB_CANCER_CONFRONT", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_CANCER_CONFRONT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_CANCER_CONFRONT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_CANCER_CONFRONT", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_OB_CANCER_CONFRONT", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_CANCER_CONFRONT");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_CANCER_CONFRONT");
  level._effect["cancer_capture_ring"] = loadfxasset("vfx_sat_sco_capture_zone_1");
  level._effect["vfx_cancer_cradle_shatter_01"] = loadfxasset("vfx_sat_levels_mp_sat_avalon_cradle_shattered_01");
  level._effect["vfx_cancer_cradle_shatter_04"] = loadfxasset("vfx_sat_levels_mp_sat_avalon_cradle_shattered_crack_04_med_low_vapor");
  level._effect["vfx_cancer_cradle_shatter_05"] = loadfxasset("vfx_sat_levels_mp_sat_avalon_cradle_shattered_crack_05_med_low_vapor");
  level._effect["vfx_cancer_cradle_shatter_06"] = loadfxasset("vfx_sat_levels_mp_sat_avalon_cradle_shattered_crack_06_sml_low_vapor");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.mines = [];
  activity_instance.sentries = [];
  activity_instance.var_8e17b5411300c66d = {};
  activity_instance.var_8e17b5411300c66d.should_spawn = 0;
  activity_instance.var_8e17b5411300c66d.var_2c45ba8286e266cc = 0;
  activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf = [];
  activity_instance thread function_8bd17e1e8dabef81();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  level.var_41afaeeb40e38a58 = undefined;
  activity_instance thread function_46b8f4111ca6fb33();
  activity_instance thread function_a818ecaba9b1b05();
}

function function_a818ecaba9b1b05() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"hash_7c23a60301f5800e");
  level utility::flag_clear("flag_cancer_resort_elevator_reveal");
  level utility::flag_clear("flag_cancer_penthouse_saferoom_vo_done");
  level utility::flag_clear("flag_cancer_cradle_influence_end");
  level callback::add(#"player_spawned", &function_f051e0a3532afe35, activity_instance);
  var_707e2473484a8efb = level.var_aff8b187fbf77518[activity_instance.playerparticipants[0].sessionsquadid];
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  var_2a967179b9d0ed94 = utility::getStructArray("cancer_saferoom_teleport", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_2a967179b9d0ed94, 0.33);
  var_707e2473484a8efb = level.var_aff8b187fbf77518[activity_instance.playerparticipants[0].sessionsquadid];
  var_707e2473484a8efb notify(#"hash_12d5cf384c4e5158");
  namespace_b451b5202140ccde::function_dac15947c2d451e9(var_64bb57aa2d6e8b35.players);
  overlord::function_e155a19c69aed191(activity_instance.playerparticipants);

  if(level.var_30e6c9f02fa6bf2c) {
    foreach(player in activity_instance.playerparticipants) {
      objidpoolmanager::objective_playermask_hidefrom(level.var_30e6c9f02fa6bf2c, player);
    }
  }

  var_cc349b458e65d865 = utility::getStruct("sat_ob_cancer_confront_start_marker", "targetname");
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_cancer_prelude", {
    #timeout: 26, #Initiator: var_cc349b458e65d865, #structs: var_2a967179b9d0ed94, #players: activity_instance.playerparticipants
  });
  var_707e2473484a8efb notify(#"hash_8dfc963adcf4bf");
  var_707e2473484a8efb notify(#"hash_924bee8343f36b42");
  activity_instance thread function_c4bb1f257f6bd2ce();
  activity_instance.var_2c45ba8286e266cc = 0;
  activity_instance thread function_f9bb89bde044aebd();
  activity_instance childthread function_4b3fada1990a8b35("trig_cancer_penthouse_bookcase", "notify_cancer_office_exited");
  activity_instance childthread function_f5f96308c887d27d();
  activity_instance childthread function_1d9cf241bd68265c();
  activity_instance childthread function_e5ca1b1f291e38b5();
  activity_instance thread function_cef440c15147d666(var_707e2473484a8efb);
  activity_instance thread function_fced7f97646c55fd();
  activity_instance waittill(#"hash_30feb2f649d146d9");
  activity_instance childthread function_93a8fc2b2e83fe15();
  activity_instance waittill(#"hash_f0c47e3beabb6cb0");
  var_707e2473484a8efb notify(#"hash_426247e792ae6db7");
  activity_instance waittill(#"hash_5ac7d5a544c10b7d");
  activity_instance childthread function_b348933d41c58472();
  var_707e2473484a8efb notify(#"hash_30bb638bb30f6cb0");
  activity_instance utility::flag_wait("notify_cancer_falkner_defeated");
  var_707e2473484a8efb notify(#"hash_c9d94531e9824938");
  activity_instance waittill(#"hvt_confirmed");
  var_707e2473484a8efb notify(#"hash_77a5c5df855b8aab");
  level utility::flag_clear("flag_cancer_falkner_bodyguards_defeated");
  level utility::flag_clear("notify_cancer_falkner_defeated");
  level utility::flag_clear("hvt_spawned");
  var_cc349b458e65d865 = {};
  var_cc349b458e65d865.origin = activity_instance.var_a1cef16160342665.origin;
  var_2a967179b9d0ed94 = utility::getStructArray("cancer_post_confront_teleport", "targetname");

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player coop::function_eb6e09941acb48e9();
  }

  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_cancer_closer", {
    #var_cd36d07b9fd39207: 1, #timeout: 75, #Initiator: var_cc349b458e65d865, #structs: var_2a967179b9d0ed94, #players: var_64bb57aa2d6e8b35.players
  });
  level thread function_bad9ca0bef1f301e(activity_instance, var_64bb57aa2d6e8b35);
}

function function_bad9ca0bef1f301e(activity_instance, var_64bb57aa2d6e8b35) {
  foreach(player in var_64bb57aa2d6e8b35.players) {
    activity_participation::function_61aa2b2879f2c0a2(activity_instance, player, 1);
  }

  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"cancer_confront");
  activity_instance_common::endactivity(activity_instance, 1);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance thread activity_cleanup();
}

function activity_cleanup() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  level utility::flag_clear("flag_cancer_falkner_bodyguards_defeated");
  level utility::flag_clear("notify_cancer_falkner_defeated");
  level utility::flag_clear("hvt_spawned");
  level utility::flag_clear("flag_cancer_penthouse_saferoom_vo_done");
  level.var_41afaeeb40e38a58 = undefined;
  level callback::remove(#"player_spawned", &function_f051e0a3532afe35);
  activity_instance thread function_bfb3870ecd5ba9cd();
  activity_instance thread function_fa0284c050f31749();
  level utility::flag_set("flag_cancer_cradle_influence_end");

  foreach(sentry in activity_instance.sentries) {
    if(isDefined(sentry)) {
      sentry notify(#"kill_turret", 0, 1);
    }
  }

  foreach(mine in activity_instance.mines) {
    if(isDefined(mine)) {
      mine thread at_mine::at_mine_destroy();
    }
  }

  if(activity_instance.var_3fca795b5b4699fa) {
    activity_instance.var_3fca795b5b4699fa freescriptable();
  }

  if(activity_instance.var_75b078357b73a0e7) {
    activity_instance.var_75b078357b73a0e7 freescriptable();
  }

  if(activity_instance.var_75b078357b73a0e7.var_3547f3baaa6e420) {
    activity_instance.var_75b078357b73a0e7.var_3547f3baaa6e420 hide();
    activity_instance.var_75b078357b73a0e7.var_3547f3baaa6e420 connectpaths();
  }

  if(activity_instance.var_59e460eefc6f9bc8) {
    activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(activity_instance.var_59e460eefc6f9bc8);
  }

  if(activity_instance.var_c81bcc6798360dfd) {
    activity_instance.var_c81bcc6798360dfd delete();
  }

  if(activity_instance.var_11a372783225f8e8) {
    activity_instance function_fa0284c050f31749();
  }

  if(activity_instance.var_c876030a1fa9f175) {
    activity_instance.var_c876030a1fa9f175 freescriptable();
  }

  if(isDefined(activity_instance.var_a1cef16160342665)) {
    activity_instance.var_a1cef16160342665 scene::stop();
    activity_instance.var_a1cef16160342665 scene::cleanup(1);
  }

  if(activity_instance.var_8acf37bb8e644fd0) {
    ob_story_mission_utils::function_352aa3aab98a0618(activity_instance.var_8acf37bb8e644fd0);
  }

  if(isalive(activity_instance.var_5e9b00987e437ae2)) {
    activity_instance.var_5e9b00987e437ae2 dodamage(1, activity_instance.var_5e9b00987e437ae2.origin);
  }

  activity_instance thread namespace_76de21d55cf80789::function_2574b40bde3bd456(1);
}

function function_cb3c402b71a62d43() {
  return (0, 0, 0);
}

function function_470b4f0cecef4cf4() {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    if(player.var_1348ae8d95a313d0 && player.var_c74f7917cd01d5b1) {
      objidpoolmanager::objective_playermask_hidefrom(player.var_1348ae8d95a313d0, player);
      function_2b8e3d3ae2a6414a(player.var_1348ae8d95a313d0, 1);
      player.var_c74f7917cd01d5b1 = arrayremove(player.var_c74f7917cd01d5b1, player.var_1348ae8d95a313d0);
      objective_delete(player.var_1348ae8d95a313d0);
    }
  }

  if(!activity_instance.var_89ab118787ef606f && activity_instance.var_75b078357b73a0e7) {
    foreach(player in player_list) {
      activity_instance.var_75b078357b73a0e7 enablescriptableplayeruse(player);
    }
  }

  if(activity_instance.var_dc21504e32f2eda6 && isent(activity_instance.var_dc21504e32f2eda6)) {
    foreach(player in player_list) {
      activity_instance.var_dc21504e32f2eda6 showtoplayer(player);
    }
  }

  if(activity_instance.var_8acf37bb8e644fd0 && isent(activity_instance.var_8acf37bb8e644fd0)) {
    foreach(player in player_list) {
      activity_instance.var_8acf37bb8e644fd0 showtoplayer(player);
    }
  }

  if(activity_instance.var_d084144714e08adc) {
    activity_instance thread function_68eb2f3b0a8d487b();
  }
}

function player_left_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  if(activity_instance.var_75b078357b73a0e7) {
    foreach(player in player_list) {
      activity_instance.var_75b078357b73a0e7 disablescriptableplayeruse(player);
    }
  }

  if(activity_instance.var_dc21504e32f2eda6 && isent(activity_instance.var_dc21504e32f2eda6)) {
    foreach(player in player_list) {
      activity_instance.var_dc21504e32f2eda6 hidefromplayer(player);
    }
  }

  if(activity_instance.var_8acf37bb8e644fd0 && isent(activity_instance.var_8acf37bb8e644fd0)) {
    foreach(player in player_list) {
      activity_instance.var_8acf37bb8e644fd0 hidefromplayer(player);
    }
  }

  if(activity_instance.var_d084144714e08adc) {
    foreach(player in player_list) {
      player ob_story_mission_utils::function_5a707116af438c92();
    }
  }
}

function function_46b8f4111ca6fb33() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(true) {
    if(activity_instance.playerparticipants.size <= 0) {
      activity_instance_common::endactivity(activity_instance, 1);
      break;
    }

    wait 1;
  }
}

function function_8bd17e1e8dabef81() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"hash_8e936085d447aaa");
  starter = undefined;

  while(!starter) {
    if(isarray(activity_instance.var_d916a0349fb35326)) {
      foreach(struct in activity_instance.var_d916a0349fb35326) {
        if(struct.scriptable.type == "sat_ob_cancer_confront_activity_starter") {
          starter = struct.scriptable;
          break;
        }
      }
    }

    waitframe();
  }

  starter function_7653c765b6c7b815();
  starter setscriptablepartstate("nexus_activity_joiner_phone", "hidden");
  level.var_41afaeeb40e38a58 = starter;
}

function function_2721dd94e149d6a5() {}

function function_1d9cf241bd68265c() {
  activity_instance = self;
  wait 1;
  activity_instance.var_11a372783225f8e8 = [];
  activity_instance.var_5b5d8e85bd99b2ff = [];
  activity_instance function_5ac80c784a4a1c9f();
  activity_instance thread function_51b65bc6737c4b1f();
  activity_instance childthread function_ad97f98bdb704596();
  activity_instance childthread function_40195dc5ab560dec();
}

function private function_5ac80c784a4a1c9f() {
  activity_instance = self;
  var_58a65da482ce86da = getnoentvolumearray("trig_cancer_ambush_lab", #targetname);
  var_5996f1bc18ca0bca = getnoentvolumearray("trig_cancer_ambush_bookcase", #targetname);
  var_4686a019ad67b7ef = getnoentvolumearray("trig_cancer_ambush_transmitter_visible", #targetname);
  var_6323fe90cce1856 = getnoentvolumearray("trig_cancer_ambush_initial_enc", #targetname);
  var_2e09b992c3710f85 = getnoentvolumearray("trig_cancer_ambush_cannon_enc", #targetname);

  foreach(trigger in var_58a65da482ce86da) {
    activity_instance childthread function_4b3fada1990a8b35(trigger, "notify_cancer_ambush_zombie_lab");
  }

  foreach(trigger in var_5996f1bc18ca0bca) {
    activity_instance childthread function_4b3fada1990a8b35(trigger, "notify_cancer_ambush_zombie_bookcase");
  }

  foreach(trigger in var_4686a019ad67b7ef) {
    activity_instance childthread function_4b3fada1990a8b35(trigger, "notify_ambush_transmitter_visible");
  }

  foreach(trigger in var_6323fe90cce1856) {
    activity_instance childthread function_4b3fada1990a8b35(trigger, "notify_cancer_ambush_zombie_intro");
  }

  foreach(trigger in var_2e09b992c3710f85) {
    activity_instance childthread function_4b3fada1990a8b35(trigger, "notify_cancer_ambush_zombie_cannon");
  }
}

function function_ad97f98bdb704596() {
  activity_instance = self;
  requestid = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("cancer_confront_ambush_enc", 0, 0, 1, 0);
  activity_instance.var_4a834134126561d8 = {};
  activity_instance.var_4a834134126561d8.requestid = requestid;
  data = function_9b649316adcccbaa(activity_instance.var_4a834134126561d8.requestid);

  if(data.status == 1) {
    activity_instance.var_4a834134126561d8.should_spawn = 0;
    activity_instance.var_4a834134126561d8.var_2c45ba8286e266cc = 0;
    function_ef57f478f96b050c(requestid, 1);
    activity_instance namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &function_77ee3eda4096ea5b, activity_instance.var_4a834134126561d8);
    activity_instance namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(requestid, &function_bd321aea8a1632a8, activity_instance.var_4a834134126561d8);
    activity_instance namespace_76de21d55cf80789::function_202051e510314502(requestid, &function_461ac0c9d89c858e, activity_instance.var_4a834134126561d8);
    activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(requestid, &function_1643d2f9b4e4119f, activity_instance);
  }

  activity_instance function_acd307eb7ceacc0e();
  activity_instance utility::delaythread(3, &function_c3405e0bcb4c2965);
}

function private function_acd307eb7ceacc0e() {
  activity_instance = self;
  activity_instance waittill(#"notify_cancer_ambush_zombie_lab");
  activity_instance function_eeccad9106d24b5a(activity_instance.var_4a834134126561d8, "cancer_ambush_topofstairs");
  activity_instance waittill(#"notify_cancer_ambush_zombie_bookcase");
  activity_instance function_eeccad9106d24b5a(activity_instance.var_4a834134126561d8, "cancer_ambush_crawlout");
  activity_instance waittill(#"notify_cancer_ambush_zombie_intro");
  activity_instance function_eeccad9106d24b5a(activity_instance.var_4a834134126561d8, "cancer_ambush_cannon");
}

function private function_77ee3eda4096ea5b(requestid, userdata) {
  if(userdata.var_2c45ba8286e266cc) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 1, 1);
  }

  return userdata.var_2c45ba8286e266cc;
}

function private function_bd321aea8a1632a8(requestid, userdata) {
  return userdata.should_spawn;
}

function private function_461ac0c9d89c858e(requestid, userdata) {
  userdata.should_spawn = 0;
  function_fbe9bb47edbe2d7c(requestid);
}

function private function_1643d2f9b4e4119f(requestid, userdata, agent, data) {
  agent endon(#"death");
  activity_instance = userdata;
  activity_instance.var_4a834134126561d8.should_spawn = 0;
  userdata function_9c01a6fc5e8fa884(requestid, userdata, agent, data);
}

function private function_eeccad9106d24b5a(encounter, var_65ee7be9d254bd14, var_e1e238d02180ca5b = 0) {
  activity_instance = self;

  if(!encounter) {
    iprintlnbold("<dev string:x24>");

    return;
  }

  if(isDefined(encounter.var_65ee7be9d254bd14)) {
    function_1a9d724a960fa19d(encounter.requestid, encounter.var_65ee7be9d254bd14, 0);
  }

  encounter.var_65ee7be9d254bd14 = var_65ee7be9d254bd14;
  function_1a9d724a960fa19d(encounter.requestid, var_65ee7be9d254bd14, 1);
  encounter.should_spawn = 1;

  if(var_e1e238d02180ca5b) {
    center = utility::getStruct(activity_instance.varianttag + "_center");
    earthquake(0.2, 0.75, center.origin, 600);
    playrumbleonposition("damage_light", center.origin);
  }
}

function private function_5371438b128a23fb(targetname, hasdelay = 0, var_e1e238d02180ca5b = 0) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_9d4a56f1d3c95270 = getentitylessscriptablearray(targetname, #targetname);

  if(var_9d4a56f1d3c95270.size > 0) {
    foreach(var_485aac139ab53a3 in var_9d4a56f1d3c95270) {
      var_485aac139ab53a3 setscriptablepartstate("vfx", var_485aac139ab53a3.script_noteworthy);
    }

    return;
  }

  var_f89ed03076ae5d39 = utility::getStructArray(targetname, "targetname");

  foreach(var_af1cf58221dbee90 in var_f89ed03076ae5d39) {
    var_af1cf58221dbee90 function_7f678f0e36a3acf9(1, var_e1e238d02180ca5b);
    playsoundatpos(var_af1cf58221dbee90.origin, "evt_cancer_cradle_shatter_init");
    activity_instance.var_11a372783225f8e8[activity_instance.var_11a372783225f8e8.size] = var_af1cf58221dbee90;

    if(hasdelay) {
      wait randomfloatrange(0.35, 0.65);
    }
  }
}

function private function_fa0284c050f31749() {
  activity_instance = self;

  if(activity_instance.var_11a372783225f8e8) {
    foreach(var_af1cf58221dbee90 in activity_instance.var_11a372783225f8e8) {
      var_af1cf58221dbee90 function_7f678f0e36a3acf9(0);
    }

    activity_instance.var_11a372783225f8e8 = [];
  }

  var_c792430326eb9b8f = getentitylessscriptablearray(activity_instance.varianttag + "_cancer_ambush_cradle_shatters", #targetname);

  foreach(var_851db4ff8d073d46 in var_c792430326eb9b8f) {
    var_851db4ff8d073d46 setscriptablepartstate("vfx", "off");
  }
}

function private function_7f678f0e36a3acf9(var_bcbff0270055a8e5 = 1, shouldrumble = 0) {
  var_669f70e91089aa48 = self;

  if(var_bcbff0270055a8e5) {
    if(!var_669f70e91089aa48.var_69a5c07987659cdf) {
      if(!isDefined(level._effect[var_669f70e91089aa48.script_noteworthy])) {
        assertmsg("<dev string:x38>" + (isxhash(var_669f70e91089aa48.script_noteworthy) ? getxhashsourcename(var_669f70e91089aa48.script_noteworthy) : var_669f70e91089aa48.script_noteworthy) + "<dev string:x3c>");
        return;
      }

      var_669f70e91089aa48.var_69a5c07987659cdf = spawnfx(utility::getfx(var_669f70e91089aa48.script_noteworthy), var_669f70e91089aa48.origin, anglesToForward(var_669f70e91089aa48.angles));
    }

    triggerfx(var_669f70e91089aa48.var_69a5c07987659cdf, -2);

    if(shouldrumble && utility::cointoss()) {
      earthquake(0.05, 0.1, var_669f70e91089aa48.origin, 500);
      playrumbleonposition("damage_light", var_669f70e91089aa48.origin);
    }

    return;
  }

  if(!var_bcbff0270055a8e5 && var_669f70e91089aa48.var_69a5c07987659cdf) {
    var_669f70e91089aa48.var_69a5c07987659cdf delete();
    var_669f70e91089aa48.var_69a5c07987659cdf = undefined;
  }
}

function private function_ad3a2bbd5a53814e(targetname) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_8435a4b4137d0fa9 = getentitylessscriptablearray(targetname, #targetname);

  if(var_8435a4b4137d0fa9.size > 0) {
    foreach(var_c8da2de666cc62c0 in var_8435a4b4137d0fa9) {
      var_c8da2de666cc62c0 setscriptablepartstate("vfx", "on");
      wait 0.5;
    }

    return;
  }

  var_44638588a90854b7 = utility::getStructArray(targetname, "targetname");

  foreach(var_7817ceef6b28071e in var_44638588a90854b7) {
    var_c8da2de666cc62c0 = spawnscriptable("sat_ob_cancer_cradle_fog", var_7817ceef6b28071e.origin, var_7817ceef6b28071e.angles);
    var_c8da2de666cc62c0 setscriptablepartstate("vfx", "on");
    activity_instance.var_5b5d8e85bd99b2ff[activity_instance.var_5b5d8e85bd99b2ff.size] = var_c8da2de666cc62c0;
    wait 0.5;
  }
}

function private function_bfb3870ecd5ba9cd() {
  activity_instance = self;

  if(activity_instance.var_5b5d8e85bd99b2ff) {
    foreach(var_749c422d40e7b876 in activity_instance.var_5b5d8e85bd99b2ff) {
      var_749c422d40e7b876 freescriptable();
    }

    activity_instance.var_5b5d8e85bd99b2ff = [];
  }

  var_c792430326eb9b8f = getentitylessscriptablearray(activity_instance.varianttag + "_cancer_ambush_cradle_shatters", #targetname);

  foreach(var_851db4ff8d073d46 in var_c792430326eb9b8f) {
    var_851db4ff8d073d46 setscriptablepartstate("vfx", "off");
  }
}

function private function_51b65bc6737c4b1f() {
  activity_instance = self;
  activity_instance utility::delaythread(0.5, &function_5371438b128a23fb, "cancer_ambush_cradle_shatters_intro_lab", 1, 1);
  activity_instance waittill(#"notify_cancer_ambush_zombie_lab");
  activity_instance thread function_5371438b128a23fb(activity_instance.varianttag + "_cancer_ambush_cradle_shatters_lab", 1, 1);
  activity_instance thread function_ad3a2bbd5a53814e(activity_instance.varianttag + "_cancer_ambush_cradle_fog_bookcase");
  activity_instance waittill(#"notify_cancer_ambush_zombie_bookcase");
  activity_instance thread function_5371438b128a23fb(activity_instance.varianttag + "_cancer_ambush_cradle_shatters_bookcase", 1, 1);
  activity_instance thread function_ad3a2bbd5a53814e(activity_instance.varianttag + "_cancer_ambush_cradle_fog_bathroom");
  activity_instance waittill(#"notify_cancer_ambush_zombie_intro");
  activity_instance thread function_5371438b128a23fb(activity_instance.varianttag + "_cancer_ambush_cradle_shatters", 1, 1);
  activity_instance thread function_ad3a2bbd5a53814e(activity_instance.varianttag + "_cancer_ambush_cradle_fog");
}

function function_f9bb89bde044aebd() {
  activity_instance = self;
  duration = 6;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", duration, undefined, activity_instance.playerparticipants, undefined, undefined, 1);

  foreach(player in activity_instance.playerparticipants) {
    player thread function_d73bf81f4b6169be(activity_instance);
    player playlocalsound("evt_cancer_feedback_lr");
  }

  wait duration;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", duration, "flag_cancer_cradle_influence_end", activity_instance.playerparticipants, undefined, undefined, 1);
  activity_instance waittill(#"hash_30feb2f649d146d9");
  level utility::flag_set("flag_cancer_cradle_influence_end");
}

function function_d73bf81f4b6169be(activity_instance) {
  player = self;
  player endon(#"death_or_disconnect");
  player function_16ebcc5ed60568e5();
  player thread function_1850847b8fb181d8(activity_instance);
  player thread function_3d53a678a99e1268(0.8, 6, "cancer_ambush_move_scalar", activity_instance);
  player val::set("cancer_confront_post_stun", "sprint", 0);
  activity_instance utility::waittill_notify_or_timeout("notify_cancer_office_exited", 20);
  player notify(#"hash_ede4fd47b51b964");
  waitframe();
  player val::reset_all("cancer_confront_post_stun");
  player weapons::function_986fc44dada307f4("cancer_ambush_move_scalar");
  player weapons::updatemovespeedscale();
}

function function_1850847b8fb181d8(activity_instance) {
  player = self;
  player endon(#"death_or_disconnect");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"hash_30feb2f649d146d9");
  activity_instance endon(#"hash_7c23a60301f5800e");

  while(true) {
    player earthquakeforplayer(0.3, 3, player.origin, 128);
    player playRumbleOnEntity("light_2s");
    wait 6;
  }
}

function function_3d53a678a99e1268(var_8977995536aabcd6 = 0.8, var_2ca1cd018ecc2b85 = 5, var_c7d03068a1382c47 = "cancer_ambush_move_scalar", activity_instance) {
  player = self;
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"hash_ede4fd47b51b964");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"notify_cancer_office_exited");
  activity_instance endon(#"hash_7c23a60301f5800e");
  start_speed_scale = 0.3;
  var_1c83185125fa8090 = utility::function_4b74c15943231980(var_2ca1cd018ecc2b85);
  timeelapsed = 0;
  starttime = gettime();

  while(true) {
    timeelapsed = gettime() - starttime;
    frac = min(1, timeelapsed / var_1c83185125fa8090);
    scalar = math::lerp(start_speed_scale, var_8977995536aabcd6, frac);
    player weapons::function_4512b7715789e4cf(var_c7d03068a1382c47, scalar);
    player weapons::updatemovespeedscale();
    waitframe();
  }
}

function function_16ebcc5ed60568e5(duration = 7) {
  player = self;
  player endon(#"death_or_disconnect");
  gestureref = "vm_ges_shockstick_react";
  player thread function_afc2e004153810a2();
  player thread function_7ef4461c28419b11();
  player val::set("cancer_confront_stun", "damage", 0);
  player val::set("cancer_confront_stun", "allow_movement", 0);
  player val::set("cancer_confront_stun", "allow_jump", 0);
  player val::set("cancer_confront_stun", "crouch", 0);
  player val::set("cancer_confront_stun", "freezecontrols", 1);
  player val::set("cancer_confront_stun", "freezecontrols_allowlook", 1);
  player val::set("cancer_confront_stun", "weapon_switch", 0);
  player val::set("cancer_confront_stun", "fire", 0);
  player val::set("cancer_confront_stun", "reload", 0);
  player val::set("cancer_confront_stun", "equipment_primary", 0);
  player val::set("cancer_confront_stun", "equipment_secondary", 0);
  player val::set("cancer_confront_stun", "supers", 0);
  player val::set("cancer_confront_stun", "killstreaks", 0);
  wait 0.1;

  if(isalive(player) && player.sessionstate == "playing" && !player.inlaststand) {
    curweapon = player getcurrentweapon();

    if(isDefined(curweapon)) {
      if(weapon::isfistweapon(curweapon)) {
        gestureref = "vm_ges_shockstick_react_fists";
      }

      while(isalive(player) && player.sessionstate == "playing" && !player isgestureplaying(gestureref) && !player.inlaststand) {
        player forceplaygestureviewmodel(gestureref);
        waitframe();
      }
    }
  }

  wait duration;
  player thread function_a22ddb7f43e91c06(gestureref);
  player notify(#"hash_aa17555d868cde42");
  player notify(#"hash_44eca903866c7b31");
}

function private function_afc2e004153810a2() {
  self notify(#"hash_465607e640211339");
  self endon(#"hash_465607e640211339");
  self waittill(#"hash_aa17555d868cde42");
  val::reset_all("cancer_confront_stun");
}

function private function_7ef4461c28419b11() {
  self notify(#"hash_7d64a6f6e09ad07b");
  self endon(#"hash_7d64a6f6e09ad07b");
  self endon(#"hash_44eca903866c7b31");
  self endon(#"disconnect");
  self waittill(#"death");
  val::reset_all("cancer_confront_stun");
}

function private function_a22ddb7f43e91c06(gestureref) {
  self notify(#"hash_daab43ba12bfac03");
  self endon(#"hash_daab43ba12bfac03");
  self stopgestureviewmodel(gestureref);
}

function give_upgrade() {
  activity_instance = self;
  wait 1.5;
  player = activity_instance.playerparticipants[0];
  var_64bb57aa2d6e8b35 = teams::getsquaddata(player.team, player.sessionsquadid);

  if(var_64bb57aa2d6e8b35) {
    ob_story_mission_utils::function_eee81c6c2c7fdb3(var_64bb57aa2d6e8b35);
    level thread overlord::playevent("tacb_wcarmorupgrade", var_64bb57aa2d6e8b35.players, 1, 1, 1);
  }
}

function function_f051e0a3532afe35(params, activity_instance) {
  player = self;

  if(arraycontains(activity_instance.playerparticipants, player)) {
    agents = getaiarrayinradius(player.origin, 300, "team_hundred_ninety");

    foreach(agent in agents) {
      if(agent.type == "zombie") {
        agent kill();
      }
    }
  }
}

function function_c4c9f5094bc12298() {}

function function_e5ca1b1f291e38b5() {
  activity_instance = self;
  spawn_struct = utility::getStruct(activity_instance.varianttag + "_radio_tower_spawn_struct", "targetname");
  var_c5c81b268e1c2b87 = getEnt("cancer_radio_tower_markup", #targetname);
  var_c5c81b268e1c2b87 show();
  var_c5c81b268e1c2b87 disconnectPaths();
  var_75b078357b73a0e7 = spawnscriptable("sat_ob_cancer_radio_tower", spawn_struct.origin, spawn_struct.angles);
  var_75b078357b73a0e7.activity_instance = activity_instance;
  activity_instance.var_75b078357b73a0e7 = var_75b078357b73a0e7;
  activity_instance.var_75b078357b73a0e7.var_3547f3baaa6e420 = var_c5c81b268e1c2b87;
  var_75b078357b73a0e7 setscriptablepartstate("music", "on");
  activity_instance childthread function_6aa395fb6a2e1ffc();
  activity_instance childthread function_2deee207b2e394fe();
  activity_instance waittill(#"hash_125a9ce8a272461d");
  interaction::function_2558ae94964fd952(var_75b078357b73a0e7, &function_9ee58626462e166c);
  var_75b078357b73a0e7 setscriptablepartstate("interact", "usable");
  var_75b078357b73a0e7 function_7653c765b6c7b815();

  foreach(player in activity_instance.playerparticipants) {
    var_75b078357b73a0e7 enablescriptableplayeruse(player);
  }

  var_59e460eefc6f9bc8 = function_455e8fb262f93e43(var_75b078357b73a0e7);
  activity_instance.var_59e460eefc6f9bc8 = var_59e460eefc6f9bc8;
}

function function_9ee58626462e166c(player) {
  self endon(#"death");
  scriptable = self;
  scriptable function_7653c765b6c7b815();
  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, 2, undefined, 1, 1, 1, -1, "ClinkInteractions");

  if(var_fab006cdb4f6e516) {
    scriptable.activity_instance notify(#"hash_30feb2f649d146d9");
    scriptable function_7653c765b6c7b815();
    scriptable.activity_instance.var_89ab118787ef606f = 1;
    scriptable.activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(scriptable.activity_instance.var_59e460eefc6f9bc8);
    return;
  }

  foreach(player in scriptable.activity_instance.playerparticipants) {
    scriptable enablescriptableplayeruse(player);
  }
}

function function_6aa395fb6a2e1ffc() {
  activity_instance = self;
  activity_instance endon(#"hash_f0c47e3beabb6cb0");
  activity_instance endon(#"hash_7c23a60301f5800e");
  var_f3805e2ba269b37c = 562500;
  var_570640a265b13e3d = 1562500;

  while(activity_instance.var_75b078357b73a0e7) {
    foreach(player in activity_instance.playerparticipants) {
      player_dist = distancesquared(player.origin, activity_instance.var_75b078357b73a0e7.origin);

      if(player_dist > var_f3805e2ba269b37c && player_dist < var_570640a265b13e3d) {
        level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", 2, undefined, [player], undefined, undefined, 1);
        continue;
      }

      if(player_dist > var_570640a265b13e3d) {
        level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", 2, undefined, [player], undefined, undefined, 1);
      }
    }

    wait 8;
  }
}

function function_2deee207b2e394fe() {
  activity_instance = self;
  activity_instance endon(#"hash_f0c47e3beabb6cb0");
  activity_instance endon(#"hash_7c23a60301f5800e");
  center_origin = activity_instance.var_75b078357b73a0e7.origin;

  while(true) {
    nearby_players = function_d63fe6a4c08ba6f5(center_origin, 3000, 1000, 0);

    foreach(player in activity_instance.playerparticipants) {
      if(!arraycontains(nearby_players, player)) {
        activity_instance thread function_7b53a62e7291eca2([player]);
      }
    }

    wait 1;
  }
}

function function_55a11af1ddb5ab60() {}

function function_93a8fc2b2e83fe15() {
  activity_instance = self;
  vfx_struct = utility::getStruct(activity_instance.varianttag + "_capture_vfx_location", "targetname");
  activity_instance.vfx_struct = vfx_struct;
  activity_instance.var_c81bcc6798360dfd = spawnfx(utility::getfx("cancer_capture_ring"), vfx_struct.origin, anglesToForward(vfx_struct.angles));
  triggerfx(activity_instance.var_c81bcc6798360dfd);
  activity_instance.var_dc21504e32f2eda6 = function_4c3e50b4ca2f6d55(activity_instance.var_75b078357b73a0e7.origin, activity_instance.playerparticipants, 350, "sat_ob_objectivemarker_storymissionmain");

  foreach(player in activity_instance.playerparticipants) {
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_defend_circles", &"sat_ob/hint_defend_circles", 10);
  }

  activity_instance namespace_261e6593c1f614bf::function_759924b87215156b(0, 100, activity_instance.playerparticipants);
  activity_instance childthread function_1af1993440aa0f29(vfx_struct.origin);
  activity_instance childthread function_f29c4219343e7f3c();
  activity_instance.var_4e3a36b61f66ec7c = 1;
  activity_instance function_7042d4fe06a09786();
}

function function_221345a4ede0abb4() {}

function private function_c3405e0bcb4c2965() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"hash_7c23a60301f5800e");
  activity_instance endon(#"hash_f0c47e3beabb6cb0");
  requestid = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(activity_instance.varianttag + "_holdout_floodfill", 1, 0, 1, 0);
  activity_instance.var_a8a228b7bebe6d73 = {};
  activity_instance.var_a8a228b7bebe6d73.requestid = requestid;
  activity_instance.var_a8a228b7bebe6d73.should_spawn = 0;
  activity_instance.var_a8a228b7bebe6d73.var_2c45ba8286e266cc = 0;
  activity_instance.var_a8a228b7bebe6d73.var_de55b6cbfa36bda1 = 7.5;
  activity_instance.var_a8a228b7bebe6d73.var_804aafce7930fbdf = [];
  activity_instance namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &function_35925d2b5ec7bf8a, activity_instance.var_a8a228b7bebe6d73);
  activity_instance namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(requestid, &function_ad2a6180256bae9f, activity_instance.var_a8a228b7bebe6d73);
  activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(requestid, &function_f07d2f8c91ac04fe, activity_instance);
  activity_instance childthread function_6c2840fa71e49550();
}

function private function_35925d2b5ec7bf8a(requestid, userdata) {
  if(userdata.var_2c45ba8286e266cc) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 1, 0);
  }

  return userdata.var_2c45ba8286e266cc;
}

function private function_ad2a6180256bae9f(requestid, userdata) {
  return userdata.should_spawn;
}

function private function_f07d2f8c91ac04fe(requestid, userdata, agent, data) {
  agent endon(#"death");
  activity_instance = userdata;
  activity_instance.var_a8a228b7bebe6d73.should_spawn = 0;
  activity_instance.var_a8a228b7bebe6d73.var_804aafce7930fbdf[activity_instance.var_a8a228b7bebe6d73.var_804aafce7930fbdf.size] = agent;
  userdata function_9c01a6fc5e8fa884(requestid, userdata, agent, data);
}

function private function_6c2840fa71e49550() {
  activity_instance = self;

  while(!activity_instance.var_a8a228b7bebe6d73.var_2c45ba8286e266cc) {
    activity_instance.var_a8a228b7bebe6d73.should_spawn = 1;
    var_483f634a8c152ca0 = 0;

    if(activity_instance.playerparticipants.size <= 2) {
      var_483f634a8c152ca0 += 2.5;
    }

    if(!activity_instance.var_e503b08fd390964e) {
      var_483f634a8c152ca0 += 3.5;
    }

    iprintlnbold("buffer: " + var_483f634a8c152ca0);

    if(!activity_instance.var_4e3a36b61f66ec7c) {
      wait 15;
      continue;
    }

    wait activity_instance.var_a8a228b7bebe6d73.var_de55b6cbfa36bda1 + var_483f634a8c152ca0;
  }
}

function function_8f09f7111144e180() {}

function private function_7042d4fe06a09786() {
  activity_instance = self;
  requestid = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(activity_instance.varianttag + "_holdout_waves", 1, 0, 1, 0);
  activity_instance.var_c4bc8e12e94b7008 = {};
  activity_instance.var_c4bc8e12e94b7008.requestid = requestid;
  activity_instance.var_c4bc8e12e94b7008.should_spawn = 0;
  activity_instance.var_c4bc8e12e94b7008.var_2c45ba8286e266cc = 0;
  activity_instance.var_c4bc8e12e94b7008.var_804aafce7930fbdf = [];
  activity_instance namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &function_7da46cdb13a78d5, activity_instance.var_c4bc8e12e94b7008);
  activity_instance namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(requestid, &function_a1075ce282aa04ac, activity_instance.var_c4bc8e12e94b7008);
  activity_instance namespace_76de21d55cf80789::function_202051e510314502(requestid, &function_a7ffbf5e70ac5e1e, activity_instance.var_c4bc8e12e94b7008);
  activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(requestid, &function_446dc86a22b8e2a1, activity_instance);
}

function private function_7da46cdb13a78d5(requestid, userdata) {
  if(userdata.var_2c45ba8286e266cc) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 1, 0);
  }

  return userdata.var_2c45ba8286e266cc;
}

function private function_a1075ce282aa04ac(requestid, userdata) {
  return userdata.should_spawn;
}

function private function_a7ffbf5e70ac5e1e(requestid, userdata) {
  userdata.should_spawn = 0;
  function_fbe9bb47edbe2d7c(requestid);
}

function private function_446dc86a22b8e2a1(requestid, userdata, agent, data) {
  agent endon(#"death");
  activity_instance = userdata;
  activity_instance.var_c4bc8e12e94b7008.should_spawn = 0;
  activity_instance.var_c4bc8e12e94b7008.var_804aafce7930fbdf[activity_instance.var_c4bc8e12e94b7008.var_804aafce7930fbdf.size] = agent;
  userdata function_9c01a6fc5e8fa884(requestid, userdata, agent, data);
}

function private function_9c01a6fc5e8fa884(requestid, userdata, agent, data) {
  agent endon(#"death");
  activity_instance = self;
  agent forcethreatupdate();
  struct = utility::getStruct(activity_instance.varianttag + "_center");
  agent function_fa32376aaa88a7a2(struct.origin, 2000);

  if(activity_instance.var_4e3a36b61f66ec7c) {
    agent zombie_utils::function_a8ce00e0448cb6f0("run", activity_instance.varianttag, 10);
  } else {
    agent zombie_utils::function_a8ce00e0448cb6f0("walk", activity_instance.varianttag, 10);
  }

  if(agent.classname == "actor_sat_spawner_zombie_base_ob_falkner") {
    agent.nocorpse = 1;
    agent childthread function_55af8f05392613ac(activity_instance);
  }
}

function function_f29c4219343e7f3c() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"hash_f0c47e3beabb6cb0");
  activity_instance endon(#"hash_7c23a60301f5800e");
  activity_instance waittill(#"NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_10");

  iprintlnbold("<dev string:x5e>");

  activity_instance function_442d869007ff5215();
  activity_instance waittill(#"NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_20");

  iprintlnbold("<dev string:x76>");

  if(activity_instance.var_a8a228b7bebe6d73) {
    activity_instance.var_a8a228b7bebe6d73.var_de55b6cbfa36bda1 -= 0.85;
  }

  if(activity_instance.playerparticipants.size > 2) {
    activity_instance function_eeccad9106d24b5a(activity_instance.var_c4bc8e12e94b7008, "cancer_holdout_small_horde", 1);
  }

  activity_instance waittill(#"NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_40");

  iprintlnbold("<dev string:x8e>");

  if(activity_instance.var_a8a228b7bebe6d73) {
    activity_instance.var_a8a228b7bebe6d73.var_de55b6cbfa36bda1 -= 0.85;
  }

  if(activity_instance.playerparticipants.size > 2) {
    activity_instance function_eeccad9106d24b5a(activity_instance.var_c4bc8e12e94b7008, "cancer_holdout_medium_horde", 1);
  } else {
    activity_instance function_eeccad9106d24b5a(activity_instance.var_c4bc8e12e94b7008, "cancer_holdout_small_horde", 1);
  }

  activity_instance waittill(#"NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_60");

  iprintlnbold("<dev string:xa6>");

  if(activity_instance.var_a8a228b7bebe6d73) {
    activity_instance.var_a8a228b7bebe6d73.var_de55b6cbfa36bda1 -= 0.85;
  }

  if(activity_instance.playerparticipants.size > 2) {
    activity_instance function_eeccad9106d24b5a(activity_instance.var_c4bc8e12e94b7008, "cancer_holdout_horde", 1);
  } else {
    activity_instance function_eeccad9106d24b5a(activity_instance.var_c4bc8e12e94b7008, "cancer_holdout_medium_horde", 1);
  }

  activity_instance waittill(#"NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_80");

  iprintlnbold("<dev string:xbe>");

  if(activity_instance.var_a8a228b7bebe6d73) {
    activity_instance.var_a8a228b7bebe6d73.var_de55b6cbfa36bda1 -= 0.85;
  }

  if(activity_instance.playerparticipants.size > 2) {
    activity_instance function_eeccad9106d24b5a(activity_instance.var_c4bc8e12e94b7008, "cancer_holdout_horde", 1);
    return;
  }

  activity_instance function_eeccad9106d24b5a(activity_instance.var_c4bc8e12e94b7008, "cancer_holdout_horde", 1);
}

function function_1af1993440aa0f29(center_origin) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_9be7830517972935 = 0;
  progress = 0;
  activity_instance childthread function_e8e6f4bbc3752e65(10, "NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_10");
  activity_instance childthread function_e8e6f4bbc3752e65(20, "NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_20");
  activity_instance childthread function_e8e6f4bbc3752e65(40, "NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_40");
  activity_instance childthread function_e8e6f4bbc3752e65(60, "NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_60");
  activity_instance childthread function_e8e6f4bbc3752e65(80, "NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_80");
  activity_instance childthread function_e8e6f4bbc3752e65(90, "NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_90");

  while(progress < 90) {
    result = activity_instance function_b32d3495883dabe2(activity_instance.playerparticipants, center_origin);

    if(result) {
      activity_instance notify(#"hash_241b818bca64b25f");
      progress += 1;
      activity_instance.var_e503b08fd390964e = 1;
    } else {
      activity_instance notify(#"hash_286f42bd15b9b009");
      activity_instance.var_e503b08fd390964e = 0;
    }

    progress = max(progress, 0);
    var_790468bb38baf4b0 = mapfloat(0, 90, 0, 100, progress);
    var_790468bb38baf4b0 = int(var_790468bb38baf4b0);
    activity_instance.var_9be7830517972935 = var_790468bb38baf4b0;

    if(activity_instance.playerparticipants.size > 0) {
      activity_instance namespace_261e6593c1f614bf::function_759924b87215156b(var_790468bb38baf4b0, 100, activity_instance.playerparticipants);
    }

    if(progress >= 90) {
      break;
    }

    cylinder(center_origin - (0, 0, 100), center_origin + (0, 0, 100), 300, (1, 0, 1), 0, 5);

    wait 1;
  }

  ob_story_mission_utils::function_356faab252b1720a(activity_instance.var_dc21504e32f2eda6, activity_instance.playerparticipants);
  activity_instance.var_c81bcc6798360dfd delete();
  activity_instance.var_75b078357b73a0e7 setscriptablepartstate("music", "off");

  if(activity_instance.var_a8a228b7bebe6d73) {
    activity_instance.var_a8a228b7bebe6d73.var_2c45ba8286e266cc = 1;
  }

  if(activity_instance.var_c4bc8e12e94b7008) {
    activity_instance.var_c4bc8e12e94b7008.var_2c45ba8286e266cc = 1;
  }

  if(activity_instance.var_c4bc8e12e94b7008) {
    activity_instance.var_c4bc8e12e94b7008.var_2c45ba8286e266cc = 1;
  }

  activity_instance thread function_bfb3870ecd5ba9cd();
  activity_instance thread function_fa0284c050f31749();
  activity_instance function_7b905484e4beb72e(center_origin);
  activity_instance notify(#"hash_f0c47e3beabb6cb0");
}

function function_e8e6f4bbc3752e65(var_f3f37f96aa6f6307, var_331d56c421e9bc54) {
  activity_instance = self;

  while(activity_instance.var_9be7830517972935 < var_f3f37f96aa6f6307) {
    wait 1;
  }

  activity_instance notify(var_331d56c421e9bc54);
}

function function_7b905484e4beb72e(center_origin) {
  activity_instance = self;
  var_731b96fe729ebbf9 = [];

  if(activity_instance.var_a8a228b7bebe6d73) {
    activity_instance.var_a8a228b7bebe6d73.var_804aafce7930fbdf = utility::array_removedead_or_dying(activity_instance.var_a8a228b7bebe6d73.var_804aafce7930fbdf);
    var_731b96fe729ebbf9 = arraycombine(var_731b96fe729ebbf9, activity_instance.var_a8a228b7bebe6d73.var_804aafce7930fbdf);
  }

  if(activity_instance.var_c4bc8e12e94b7008) {
    activity_instance.var_c4bc8e12e94b7008.var_804aafce7930fbdf = utility::array_removedead_or_dying(activity_instance.var_c4bc8e12e94b7008.var_804aafce7930fbdf);
    var_731b96fe729ebbf9 = arraycombine(var_731b96fe729ebbf9, activity_instance.var_c4bc8e12e94b7008.var_804aafce7930fbdf);
  }

  activity_instance childthread function_b95c324c7b2d9f63(center_origin, 400, undefined, var_731b96fe729ebbf9);
}

function function_fced7f97646c55fd() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"hash_f0c47e3beabb6cb0");
  max_time = 140;
  current_time = max_time;
  current_time = int(current_time);
  namespace_261e6593c1f614bf::function_1ee77ed07dcad9b7(current_time, activity_instance.playerparticipants);
  activity_instance.var_c3dcc695a14067f7 = 0;

  while(true) {
    if(!activity_instance.var_e503b08fd390964e) {
      current_time -= 1;
      current_time = int(current_time);

      if(activity_instance.playerparticipants.size > 0) {
        namespace_261e6593c1f614bf::function_2b2cdf8a2b3a224c(0, activity_instance.playerparticipants);
        namespace_261e6593c1f614bf::function_1ee77ed07dcad9b7(current_time, activity_instance.playerparticipants);
      }
    } else if(activity_instance.playerparticipants.size > 0) {
      namespace_261e6593c1f614bf::function_2b2cdf8a2b3a224c(1, activity_instance.playerparticipants);
    }

    if(current_time <= 0) {
      break;
    } else if(current_time > 10 && current_time <= 30) {
      activity_instance notify(#"notify_cancer_transmitter_timer_warning");
    } else if(current_time > 0 && current_time <= 10) {
      activity_instance notify(#"hash_4a3475f29233abbf");
      activity_instance.var_c3dcc695a14067f7 = 1;
    }

    wait 1;
  }

  activity_instance thread function_9ce9acaa4892b39();
}

function function_9ce9acaa4892b39() {
  activity_instance = self;
  activity_instance notify(#"hash_7c23a60301f5800e");
  var_2a967179b9d0ed94 = utility::getStructArray("cancer_saferoom_reset_teleport", "targetname");
  activity_instance thread function_7b53a62e7291eca2(activity_instance.playerparticipants, 1);
  activity_instance thread function_f5949e380a725462();
  wait 1.3;
  activity_instance thread activity_cleanup();
  activity_instance thread namespace_76de21d55cf80789::function_2574b40bde3bd456(1);
  wait 0.25;
  var_707e2473484a8efb = level.var_aff8b187fbf77518[activity_instance.playerparticipants[0].sessionsquadid];

  if(var_707e2473484a8efb) {
    namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_7e8e22c6486bac0c", activity_instance.playerparticipants);
    var_707e2473484a8efb.var_261e6593c1f614bf = {
      #difficulty: 3, #state: 2, #name: % "hash_7e8e22c6486bac0c"};
    activity_instance thread function_cc9842ce1393d06(var_707e2473484a8efb);
  }

  level ob_story_mission_utils::function_d5c26a8718a339cd(level.var_30e6c9f02fa6bf2c, activity_instance.playerparticipants);
  interact_struct = utility::getStruct("cancer_confront_reset_interact", "targetname");
  var_c876030a1fa9f175 = spawnscriptable("sat_ob_cancer_confront_activity_starter", interact_struct.origin, interact_struct.angles);
  var_c876030a1fa9f175 setscriptablepartstate("nexus_activity_joiner_phone", "visible");
  interaction::function_2558ae94964fd952(var_c876030a1fa9f175, &function_23f87ac9d8c0cf46);
  var_c876030a1fa9f175 function_7653c765b6c7b815();

  foreach(player in activity_instance.playerparticipants) {
    var_c876030a1fa9f175 enablescriptableplayeruse(player);
  }

  activity_instance thread function_bfb3870ecd5ba9cd();
  activity_instance thread function_fa0284c050f31749();
  var_c876030a1fa9f175.activity_instance = activity_instance;
  activity_instance.var_c876030a1fa9f175 = var_c876030a1fa9f175;
}

function function_7b53a62e7291eca2(players, reset = 0) {
  activity_instance = self;
  var_2a967179b9d0ed94 = utility::getStructArray("cancer_saferoom_teleport", "targetname");

  if(reset) {
    var_2a967179b9d0ed94 = utility::getStructArray("cancer_saferoom_reset_teleport", "targetname");
  }

  foreach(player in players) {
    player thread hud_util::fade_out(0.1, "white");
  }

  wait 0.1;
  coop::teleport_players(players, var_2a967179b9d0ed94);

  foreach(player in players) {
    player thread function_16ebcc5ed60568e5(2);
  }

  wait 1.3;

  foreach(player in players) {
    player thread hud_util::fade_in(1, "white");
  }
}

function function_23f87ac9d8c0cf46(player) {
  scriptable = self;
  scriptable.activity_instance thread function_a818ecaba9b1b05();
  scriptable freescriptable();
}

function function_b32d3495883dabe2(var_75d307dc39c381ca, center_origin) {
  nearby_players = function_d63fe6a4c08ba6f5(center_origin, 300, 100, 1);

  foreach(player in nearby_players) {
    if(arraycontains(var_75d307dc39c381ca, player)) {
      return true;
    }
  }

  return false;
}

function function_f3354577c4081e23() {
  activity_instance = self;
  var_7a5519b397129bcc = utility::getStructArray(activity_instance.varianttag + "_mine", "targetname");

  if(isDefined(var_7a5519b397129bcc)) {
    foreach(struct in var_7a5519b397129bcc) {
      var_b564d06c6abe9c09 = namespace_20068dc888f24d36::function_d12ca4c58fe5faf0();
      mine = namespace_b5d6686c7416637::function_9e645c16d9c070a7(struct.origin, undefined, var_b564d06c6abe9c09, undefined, struct.angles, 1);
      activity_instance.mines[activity_instance.mines.size] = mine;
    }
  }

  turret_structs = utility::getStructArray(activity_instance.varianttag + "_turret", "targetname");

  if(isDefined(turret_structs)) {
    foreach(struct in turret_structs) {
      struct.var_39d44780b528c773 = 1;
      sentry = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(struct);

      if(isDefined(sentry.colmodel)) {
        sentry.colmodel show();
      }

      activity_instance.sentries[activity_instance.sentries.size] = sentry;
    }
  }
}

function function_a5ce46fad935c62() {}

function function_40195dc5ab560dec() {
  activity_instance = self;
  spawn_struct = utility::getStruct(activity_instance.varianttag + "_initial_fake_falkner", "targetname");
  activity_instance.var_fe9894ad8f6898f0 = ai_spawn_director::function_e19f6a00c4bb7490(activity_instance.varianttag + "initial_fake_falkner", 0, 1, 1);
  ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", activity_instance.var_fe9894ad8f6898f0, &function_c28dc00f966257e2, activity_instance);
  ai_spawn_director::function_9893a28f1d682a28(activity_instance.var_fe9894ad8f6898f0, "sat_ob_enemy_hvt_heavytactician_falkner", spawn_struct.origin, spawn_struct.angles, 1, 1, 1, "team_hundred_ninety");
}

function function_442d869007ff5215() {
  activity_instance = self;
  requestid = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(activity_instance.varianttag + "_fake_falkners", 1, 0, 1, 0);
  activity_instance.var_8e17b5411300c66d.requestid = requestid;
  activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(requestid, &function_929707c3c81e6bbf, activity_instance);
  activity_instance namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(requestid, &function_ec18a66c7786d762, activity_instance.var_8e17b5411300c66d);
  activity_instance namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &function_e6afbfbee2c3a57b, activity_instance.var_8e17b5411300c66d);
  activity_instance childthread function_150fe2cd00b5c8d9();
  activity_instance notify(#"hash_a69a534c97cff15");
}

function function_929707c3c81e6bbf(requestid, activity_instance, agent, data) {
  activity_instance.var_8e17b5411300c66d.should_spawn = 0;
  activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf[activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf.size] = agent;
  agent.nocorpse = 1;
  agent.allowpain = 0;
  agent.var_70fbc1727d54c322 = 1;
  struct = utility::getStruct(activity_instance.varianttag + "_center");
  agent function_fa32376aaa88a7a2(struct.origin, 500);
  agent thread function_58bd72761958941(activity_instance);
  agent utility::set_battlechatter(0);
  agent thread function_55af8f05392613ac(activity_instance);
  agent thread function_90f42231951d362c(activity_instance);
}

function function_c28dc00f966257e2(requestid, activity_instance, agent, data) {
  agent.nocorpse = 1;
  agent.ignoreall = 1;
  agent.allowpain = 0;
  agent.var_70fbc1727d54c322 = 1;
  agent utility::set_battlechatter(0);
  agent thread function_55af8f05392613ac(activity_instance);
  agent thread function_90f42231951d362c(activity_instance);
  agent thread function_c9718673d8ade24c(activity_instance);
  activity_instance.var_5e9b00987e437ae2 = agent;
}

function function_c9718673d8ade24c(activity_instance) {
  self.animname = "scene_sat_cin_cancer_terminal_idle";
  animnode = utility::getStruct("scene_sat_cin_cancer_terminal_idle", "targetname");
  animnode thread scene::play([self], "Idle");
  self setCanDamage(1);
}

function function_ec18a66c7786d762(requestid, userdata) {
  return userdata.should_spawn;
}

function function_e6afbfbee2c3a57b(requestid, userdata) {
  if(userdata.var_2c45ba8286e266cc) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 1, 0);
  }

  return userdata.var_2c45ba8286e266cc;
}

function function_58bd72761958941(activity_instance) {
  self endon(#"death");
  self.fixednode = 1;

  if(self.directorspawndata.script_noteworthy == "fake_falkner_static" || !self.directorspawndata.script_noteworthy) {
    self.dontevershoot = 1;
    self.var_c21ab247b16d758e = 0;
    self setallowshooting(0);
  } else if(self.directorspawndata.script_noteworthy == "fake_falkner_shooter") {
    if(activity_instance.playerparticipants) {
      if(activity_instance.playerparticipants.size == 0) {
        iprintln("<dev string:xd6>");
      } else if(activity_instance.playerparticipants.size < 3) {
        self.baseaccuracy = 0.25;
      }
    }

    self.ignoreall = utility::cointoss();
  }

  while(true) {
    if(self.directorspawndata.script_noteworthy == "fake_falkner_static" || !self.directorspawndata.script_noteworthy) {
      break;
    }

    if(self.ignoreall) {
      wait 2;
    } else {
      wait 6;
    }

    if(self.directorspawndata.script_noteworthy == "fake_falkner_shooter") {
      self.ignoreall = 0;
    }
  }
}

function function_150fe2cd00b5c8d9() {
  activity_instance = self;

  while(!activity_instance.var_8e17b5411300c66d.var_2c45ba8286e266cc) {
    if(isDefined(activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf)) {
      activity_instance.var_8e17b5411300c66d.var_93da89b29a00a1f9 = 0;

      foreach(guy in activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf) {
        if(guy.directorspawndata.script_noteworthy == "fake_falkner_shooter" && isalive(guy)) {
          activity_instance.var_8e17b5411300c66d.var_93da89b29a00a1f9 = 1;
        }
      }
    }

    activity_instance.var_8e17b5411300c66d.should_spawn = !activity_instance.var_8e17b5411300c66d.var_93da89b29a00a1f9;
    wait 1;

    if(activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf.size > 0) {
      activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf = utility::array_removedead_or_dying(activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf);
    }

    wait 18;
  }

  activity_instance.var_8e17b5411300c66d.should_spawn = 0;
}

function function_55af8f05392613ac(activity_instance) {
  agent = self;
  agent endon(#"death");
  agent waittill(#"damage", damage, attacker, direction_vec, point, damagetype, modelname, tagname, partname, idflags, objweapon);
  level thread function_6be7bc069ebb77a3(agent.origin + (0, 0, 15), agent.angles);
  wait 0.6;
  animnode = utility::getStruct("scene_sat_cin_cancer_terminal_idle", "targetname");
  animnode scene::stop();
  animnode scene::cleanup();

  if(agent.basearchetype == "soldier") {
    if(agent.directorspawndata.script_noteworthy == "fake_falkner_shooter") {
      activity_instance notify(#"hash_762172a6f05a544b");

      if(activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf.size > 0) {
        foreach(decoy in activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf) {
          decoy dodamage(1, agent.origin);
        }
      }
    }

    activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf = arrayremove(activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf, agent);
  }

  agent kill();
}

function function_90f42231951d362c(activity_instance) {
  agent = self;
  agent endon(#"death");
  dist = 90000;
  too_close = 0;

  while(!too_close && isalive(agent)) {
    foreach(player in activity_instance.playerparticipants) {
      if(distancesquared(player.origin, agent.origin) < dist) {
        agent dodamage(1, agent.origin);
        too_close = 1;
        break;
      }
    }

    wait 0.1;
  }
}

function function_b22d2b4dc37a2466() {}

function function_b348933d41c58472() {
  activity_instance = self;
  activity_instance.var_610ba7e5d3a5a6bb = [];
  var_836b80285d028ab3 = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(activity_instance.varianttag + "_encounter_hvt", 0, 0, 1, 0);
  activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(var_836b80285d028ab3, &function_92f68350953f4fc8, activity_instance);
  activity_instance namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(var_836b80285d028ab3, &function_4eb52d60084b815a, activity_instance);
  function_ef57f478f96b050c(var_836b80285d028ab3, 1);
  function_64ac8c4e752f4dca(var_836b80285d028ab3, 0);
  activity_instance notify(#"hash_40d3780ca9146bfe");
  activity_instance thread function_3e5bdc56e04b9f0d();
}

function function_4eb52d60084b815a(request_id, activity_instance) {
  maxhealth = activity_instance.hvts[0].maxhealth;
  activity_instance function_44de213cc1ec0fdb(maxhealth, maxhealth);
}

function function_92f68350953f4fc8(requestid, activity_instance, agent, data) {
  activity_instance.var_610ba7e5d3a5a6bb[activity_instance.var_610ba7e5d3a5a6bb.size] = agent;

  if(data.script_noteworthy) {
    switch (data.script_noteworthy) {
      case #"hash_28474aab2b1db048":
        function_68d5886d8d142670(requestid, activity_instance, agent, data);
        var_216baae8265fb6a = agent;
        break;
      default:
        break;
    }
  } else {
    if(!isDefined(var_822d6cf18bd306b1)) {
      var_822d6cf18bd306b1 = [];
    }

    var_822d6cf18bd306b1[var_822d6cf18bd306b1.size] = agent;
    agent utility::set_battlechatter(1);
  }

  if(var_216baae8265fb6a && var_822d6cf18bd306b1) {
    namespace_6280c51a6036a58a::function_6198eaa0deba2b53(var_216baae8265fb6a, var_822d6cf18bd306b1);

    iprintln("<dev string:x113>" + var_216baae8265fb6a.classname);

    return;
  }

  iprintlnbold("<dev string:x128>");
}

function function_3e5bdc56e04b9f0d() {
  activity_instance = self;
  activity_instance endon(#"notify_cancer_falkner_defeated");

  while(!activity_instance.var_610ba7e5d3a5a6bb || activity_instance.var_610ba7e5d3a5a6bb.size <= 1) {
    waitframe();
  }

  while(activity_instance.var_610ba7e5d3a5a6bb.size > 1) {
    activity_instance.var_610ba7e5d3a5a6bb = utility::array_removedead_or_dying(activity_instance.var_610ba7e5d3a5a6bb);
    waitframe();
  }

  activity_instance notify(#"notify_cancer_falkner_bodyguards_defeated");
  level utility::flag_set("flag_cancer_falkner_bodyguards_defeated");
  activity_instance.var_32c2e3f15a29e202 = 1;
  activity_instance thread function_49fe020b562fe385();
}

function function_49fe020b562fe385() {
  activity_instance = self;
  activity_instance endon(#"hvt_confirmed");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  dist = 50;
  var_79c7dac97f5d46b1 = dist * dist;
  wait 5;

  while(activity_instance.FALKNER) {
    var_9fb69959917677bf = getclosestpointonnavmesh(activity_instance.FALKNER.origin);

    if(distancesquared(var_9fb69959917677bf, activity_instance.FALKNER.origin) > var_79c7dac97f5d46b1) {
      break;
    }

    wait 0.1;
  }

  activity_instance utility::flag_set("notify_cancer_falkner_defeated");
  activity_instance notify(#"hvt_confirmed");
}

function function_68d5886d8d142670(requestid, activity_instance, agent, data) {
  activity_instance utility::flag_set("hvt_spawned");
  agent.nocorpse = 1;
  agent.var_24954f14e27b448d = 0;
  agent.var_e94a0381e288005e = #"activity_scorpio_interior";

  if(activity_instance.playerparticipants.size > 2) {
    agent.maxhealth *= 4;
    agent.health = agent.maxhealth;
    agent.armorhealth *= 4;
  }

  activity_instance.FALKNER = agent;

  if(!isDefined(activity_instance.hvts)) {
    activity_instance.hvts = [];
  }

  activity_instance.hvts[activity_instance.hvts.size] = agent;
  activity_instance thread function_e3bbc2d827a20273(agent);
  activity_instance thread function_a008810195f3a277(agent);
  agent utility::set_battlechatter(0);

  if(isDefined(agent.battlechatter.npcid)) {
    agent.battlechatter.npcid = "1";
  }
}

function function_be181681782643d8(data) {
  if(!isDefined(data.script_noteworthy)) {
    data.script_noteworthy = "";
  }

  switch (data.script_noteworthy) {
    case #"hash_fa4dbdf6bd80bf52":
      weapon = weapon_utility::function_d2c8356dc369d9ce("sat_pi_timir_mp");
      self giveweapon(weapon);
      shared::forceuseweapon(weapon, "primary");
      break;
    case #"hash_fa50b4f6bd82efbe":
      weapon = weapon_utility::function_d2c8356dc369d9ce("sat_sh_husky_mp");
      self giveweapon(weapon);
      shared::forceuseweapon(weapon, "primary");
      break;
  }
}

function function_e3bbc2d827a20273(hvt) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(isalive(hvt)) {
    hvt waittill(#"damage", damage, attacker, direction_vec, point, damagetype, modelname, tagname, partname, idflags, objweapon);

    if(activity_instance.var_d084144714e08adc) {
      activity_instance.var_d084144714e08adc.health -= damage;
      activity_instance function_68eb2f3b0a8d487b();
    }
  }
}

function function_a008810195f3a277(hvt) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  hvt ai::disable_long_death();
  hvt ai::magic_bullet_shield();
  total_damage = 0;

  while(true) {
    hvt waittill(#"damage");

    if(activity_instance.var_d084144714e08adc.health <= 10) {
      break;
    }
  }

  activity_instance.var_d084144714e08adc = undefined;

  foreach(player in activity_instance.playerparticipants) {
    player ob_story_mission_utils::function_5a707116af438c92();
  }

  activity_instance notify(#"hash_6d758e050a7b3154");
  hvt.animname = "falkner_downed";
  animnode = {
    #angles: hvt.angles, #origin: hvt.origin
  };
  animnode scene::set_scriptbundle("scene_sat_cancer_confront_falkner_downed");
  animnode thread scene::play(hvt);
  activity_instance.var_a1cef16160342665 = animnode;

  if(!activity_instance.var_32c2e3f15a29e202) {
    if(activity_instance.var_610ba7e5d3a5a6bb) {
      activity_instance.var_610ba7e5d3a5a6bb = utility::array_removedead_or_dying(activity_instance.var_610ba7e5d3a5a6bb);

      foreach(agent in activity_instance.var_610ba7e5d3a5a6bb) {
        agent thread function_fb37fc9d3df4f2fc();
      }
    }

    if(activity_instance.var_610ba7e5d3a5a6bb.size) {
      activity_instance utility::waittill_notify_or_timeout("notify_cancer_falkner_bodyguards_defeated", 30);
    }
  }

  if(activity_instance.var_610ba7e5d3a5a6bb) {
    activity_instance.var_610ba7e5d3a5a6bb = utility::array_removedead_or_dying(activity_instance.var_610ba7e5d3a5a6bb);

    foreach(agent in activity_instance.var_610ba7e5d3a5a6bb) {
      if(!agent.magic_bullet_shield) {
        agent kill();
      }
    }
  }

  activity_instance utility::flag_set("notify_cancer_falkner_defeated");
  activity_instance thread give_upgrade();
  function_b819a63db101c6e(animnode);
}

function function_b819a63db101c6e(hvt) {
  activity_instance = self;
  var_707e2473484a8efb = level.var_aff8b187fbf77518[activity_instance.playerparticipants[0].sessionsquadid];
  var_3fca795b5b4699fa = spawnscriptable("sat_ob_cancer_hvt_interact", hvt.origin, hvt.angles);
  var_3fca795b5b4699fa setscriptablepartstate("interact", "usable");
  activity_instance.var_3fca795b5b4699fa = var_3fca795b5b4699fa;
  interact = interaction::function_2558ae94964fd952(var_3fca795b5b4699fa, &function_7b7eeca29088bc1d);
  interact.activity_instance = activity_instance;
  var_3fca795b5b4699fa disableplayeruseforallplayers();

  foreach(player in activity_instance.playerparticipants) {
    var_3fca795b5b4699fa enableplayeruse(player);
  }
}

function function_7b7eeca29088bc1d(player) {
  interact = self;
  interact.activity_instance notify(#"hvt_confirmed");
  interact freescriptable();

  if(isDefined(interact.activity_instance.var_a1cef16160342665)) {
    interact.activity_instance.var_a1cef16160342665 scene::stop();
    interact.activity_instance.var_a1cef16160342665 scene::cleanup(1);
  }
}

function function_6be7bc069ebb77a3(origin, angles) {
  scriptable = spawnscriptable("ob_sat_cradle_spawn_vfx", origin, angles);
  scriptable setscriptablepartstate("body", "cradle_spawn_start");
  wait randomfloatrange(3.5, 5);
  scriptable freescriptable();
}

function function_fb37fc9d3df4f2fc() {
  self endon(#"death");
  assert(self.unittype != "<dev string:x13a>");

  while(!function_889d56bd1e8182a5(self)) {
    var_fb82ea42f3461323 = 0;

    while(isalive(self.enemy) && isPlayer(self.enemy) && distancesquared(self.origin, self.enemy.origin) <= 262144) {
      var_fb82ea42f3461323 = 1;
      self.pathenemyfightdist = 0;
      self.pathenemylookahead = 0;
      self.var_b35099cc0a791f1b = 0;
      self setbtgoalRadius(2, 256);
      self setbtgoalpos(2, self.enemy.origin);
      wait 5;
    }

    if(var_fb82ea42f3461323) {
      continue;
    }

    despawnpos = function_27714d830591cc56(self);
    starttime = gettime();

    if(isDefined(despawnpos)) {
      self setbtgoalpos(2, despawnpos);
      self setbtgoalRadius(2, 256);
      self waittill(#"bt_goal");
    }

    waittime = getdvarfloat(@ "hash_273a7f3e61e64e35", 10);
    timediffseconds = (gettime() - starttime) / 1000;

    if(timediffseconds < waittime) {
      wait waittime - timediffseconds;
    }
  }

  function_54bebf33574792b1();
}

function function_54bebf33574792b1() {
  self endon(#"death");
  assert(self.unittype != "<dev string:x13a>");
  self.var_b6fba264632f0984 = "despawn";
  self.nocorpse = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.dropweapon = 0;
  self.nodrop = 1;

  if(self.magic_bullet_shield) {
    ai::stop_magic_bullet_shield();
  }

  self kill();
}

function function_44de213cc1ec0fdb(health, maxhealth) {
  activity_instance = self;
  var_d084144714e08adc = spawnStruct();
  var_d084144714e08adc.health = health;
  var_d084144714e08adc.maxhealth = maxhealth;

  foreach(player in activity_instance.playerparticipants) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_falkner", var_d084144714e08adc);
  }

  activity_instance.var_d084144714e08adc = var_d084144714e08adc;
}

function function_68eb2f3b0a8d487b(isimmune = 0) {
  activity_instance = self;

  foreach(player in activity_instance.playerparticipants) {
    player ob_story_mission_utils::function_e231206f1628d4c6(1);

    if(isimmune) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
      continue;
    }

    if(isDefined(player.var_71c37977095602df)) {
      player ob_story_mission_utils::function_8461cd72518a3a5b();
    }
  }
}

function function_db28ca36c8436e26() {}

function private function_f5f96308c887d27d() {
  activity_instance = self;
  activity_instance childthread function_8b8ded6761f22fc7();
  activity_instance childthread function_6c261791242d1444();
  activity_instance childthread function_4e464e105ab731a1();
  activity_instance childthread function_fda68ab933819bf4();
  activity_instance childthread function_3feb2abf67b0ca0f();
  activity_instance childthread function_67dc8899ad00b720();
  activity_instance childthread function_1909c06d324df85b();
  activity_instance thread function_2763e3c748581c92();
}

function private function_8b8ded6761f22fc7() {
  activity_instance = self;
  overlord::playconversation("cancer_penthouse_saferoom_disruption_conversation", activity_instance.playerparticipants);
  activity_instance notify(#"hash_843baf00e2f1d4dc");
}

function private function_6c261791242d1444() {
  activity_instance = self;
  activity_instance waittill(#"notify_cancer_ambush_zombie_bookcase");
  overlord::playevent("cancer_penthouse_hostiles_detected", activity_instance.playerparticipants);
}

function private function_4e464e105ab731a1() {
  activity_instance = self;
  activity_instance endon(#"hash_30feb2f649d146d9");
  activity_instance waittill(#"notify_ambush_transmitter_visible");
  overlord::playconversation("cancer_penthouse_transmitter_encountered_conversation", activity_instance.playerparticipants);
  activity_instance notify(#"hash_125a9ce8a272461d");
  activity_instance utility::waittill_notify_or_timeout("notify_cancer_transmitter_timer_warning", 15);
  overlord::playevent("dx_wc_wcan_cflf_davi_letsmove", activity_instance.playerparticipants);

  if(activity_instance.var_59e460eefc6f9bc8) {
    ob_story_mission_utils::function_a20b40a12195dad1(activity_instance.var_59e460eefc6f9bc8, activity_instance.playerparticipants);
  }
}

function private function_fda68ab933819bf4() {
  activity_instance = self;
  activity_instance endon(#"hash_f0c47e3beabb6cb0");
  activity_instance waittill(#"hash_30feb2f649d146d9");
  overlord::playevent("cancer_transmitter_hack_start", activity_instance.playerparticipants);
  activity_instance childthread function_2957e30377a8ab0b();
  activity_instance childthread function_ec16ab41c25ca1b8();
  activity_instance childthread function_e962d0847cd76f90();
  activity_instance childthread function_d6442249af359d44();
}

function private function_2957e30377a8ab0b() {
  activity_instance = self;
  var_a1163c8eec5c1da4 = 5;
  var_fc86114500827599 = 15;
  var_fd50fd72773c570a = 30;

  while(true) {
    activity_instance waittill(#"hash_286f42bd15b9b009");

    if(!activity_instance.var_c3dcc695a14067f7) {
      activity_instance childthread function_76f6428f6988e8b0(1, var_a1163c8eec5c1da4);
      activity_instance childthread function_76f6428f6988e8b0(2, var_fc86114500827599);
      activity_instance childthread function_76f6428f6988e8b0(3, var_fd50fd72773c570a);
    } else {
      activity_instance childthread function_76f6428f6988e8b0(2, var_a1163c8eec5c1da4);
    }

    activity_instance waittill(#"hash_241b818bca64b25f");
    ob_story_mission_utils::function_6c52650cb36dd9d3(activity_instance.var_dc21504e32f2eda6, activity_instance.playerparticipants);
  }
}

function private function_76f6428f6988e8b0(var_ca34485b0facc87d, timeout) {
  activity_instance = self;
  activity_instance endon(#"hash_241b818bca64b25f");
  wait timeout;
  ob_story_mission_utils::function_a20b40a12195dad1(activity_instance.var_dc21504e32f2eda6, activity_instance.playerparticipants);

  switch (var_ca34485b0facc87d) {
    case 1:
      overlord::playevent("cancer_nag_transmitter_left_1", activity_instance.playerparticipants);
      break;
    case 2:
      overlord::playevent("cancer_nag_transmitter_left_2", activity_instance.playerparticipants);
      break;
    case 3:
    default:
      overlord::playevent("cancer_nag_transmitter_left_3", activity_instance.playerparticipants);
      break;
  }
}

function private function_ec16ab41c25ca1b8() {
  activity_instance = self;
  activity_instance endon(#"hash_762172a6f05a544b");
  activity_instance waittill(#"hash_a69a534c97cff15");
  overlord::playconversation("cancer_penthouse_transmitter_fake_falkner_encountered_conversation", activity_instance.playerparticipants);
}

function private function_e962d0847cd76f90() {
  activity_instance = self;
  activity_instance waittill(#"hash_762172a6f05a544b");
  overlord::playconversation("cancer_penthouse_transmitter_fake_falkner_killed_conversation", activity_instance.playerparticipants);
}

function private function_d6442249af359d44() {
  activity_instance = self;
  activity_instance waittill(#"NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_40");
  overlord::playevent("cancer_penthouse_cradle_zombies_sky", activity_instance.playerparticipants);
  activity_instance waittill(#"NOTIFY_HOLDOUT_PROGRESS_CHECKPOINT_80");
  overlord::playconversation("cancer_penthouse_transmitter_near_complete_conversation", activity_instance.playerparticipants);
}

function private function_3feb2abf67b0ca0f() {
  activity_instance = self;
  activity_instance waittill(#"hash_f0c47e3beabb6cb0");
  overlord::playevent("cancer_transmitter_signal_deactivated", activity_instance.playerparticipants, undefined, undefined, 1);
  activity_instance notify(#"hash_5ac7d5a544c10b7d");
}

function private function_67dc8899ad00b720() {
  activity_instance = self;
  activity_instance endon(#"hash_6d758e050a7b3154", #"notify_cancer_falkner_defeated");
  activity_instance utility::flag_wait("hvt_spawned");
  activity_instance childthread function_2985833c0ce2f9c0();
  overlord::playconversation("cancer_falkner_battle_intro_conversation", activity_instance.playerparticipants, 1.5);
  activity_instance notify(#"NOTIFY_FALKNER_BATTLE_INTRO_VO_COMPLETED");
}

function private function_2985833c0ce2f9c0() {
  activity_instance = self;
  notify_msg = activity_instance utility::waittill_any_return("NOTIFY_FALKNER_BATTLE_INTRO_VO_COMPLETED", "notify_cancer_falkner_bodyguards_defeated");

  if(notify_msg != "notify_cancer_falkner_bodyguards_defeated") {
    overlord::playevent("cancer_falkner_battle_hes_not_alone", activity_instance.playerparticipants);
    activity_instance waittill(#"notify_cancer_falkner_bodyguards_defeated");
  } else {
    activity_instance waittill(#"NOTIFY_FALKNER_BATTLE_INTRO_VO_COMPLETED");
  }

  wait 1.5;
  overlord::playevent("cancer_falkner_battle_taunt", activity_instance.playerparticipants);
}

function private function_1909c06d324df85b() {
  activity_instance = self;
  activity_instance endon(#"hvt_confirmed");
  activity_instance waittill(#"hash_6d758e050a7b3154");
  overlord::playconversation("cancer_falkner_battle_end_conversation", activity_instance.playerparticipants);

  if(!utility::flag("flag_cancer_falkner_bodyguards_defeated")) {
    overlord::playevent("cancer_falkner_clear_bodyguards", activity_instance.playerparticipants);
    level utility::flag_wait("flag_cancer_falkner_bodyguards_defeated");
    overlord::playevent("cancer_skyscraper_theyre_down", activity_instance.playerparticipants);
  }

  overlord::playevent("cancer_grab_falkner", activity_instance.playerparticipants);
}

function private function_cc9842ce1393d06(var_707e2473484a8efb) {
  var_707e2473484a8efb endon(#"hash_12d5cf384c4e5158");
  activity_instance = self;
  overlord::playevent("cancer_penthouse_saferoom_terminal_found_falkner_lab", activity_instance.playerparticipants);
  overlord::playevent("cancer_penthouse_saferoom_worth_taking_look", activity_instance.playerparticipants);
}

function private function_2763e3c748581c92() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed", #"hash_f0c47e3beabb6cb0");
  activity_instance waittill(#"hash_7c23a60301f5800e");
  overlord::function_e155a19c69aed191(activity_instance.playerparticipants);

  if(activity_instance.var_89ab118787ef606f) {
    overlord::playevent("cancer_transmitter_deactivation_failed", activity_instance.playerparticipants);
  }
}

function function_24839ae3697b8e50() {}

function function_cef440c15147d666(var_707e2473484a8efb) {
  activity_instance = self;
  activity_instance waittill(#"hash_843baf00e2f1d4dc");
  activity_instance thread function_79539bba143d761e(var_707e2473484a8efb);
  activity_instance waittill(#"hash_30feb2f649d146d9");
  activity_instance thread function_426e8c11386496d5(var_707e2473484a8efb);
  activity_instance utility::flag_wait("hvt_spawned");
  activity_instance thread function_31a69e85d814a1d3(var_707e2473484a8efb);
  activity_instance utility::flag_wait("notify_cancer_falkner_defeated");
  activity_instance thread function_60697390b25a90c8(var_707e2473484a8efb);
}

function function_79539bba143d761e(var_707e2473484a8efb) {
  activity_instance = self;
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_6648e994a1070671", activity_instance.playerparticipants);
  var_707e2473484a8efb.var_261e6593c1f614bf = {
    #difficulty: 3, #state: 2, #name: % "hash_6648e994a1070671"};
  activity_instance.var_8acf37bb8e644fd0 = ob_story_mission_utils::function_ab06e28322870f4(activity_instance.var_75b078357b73a0e7.origin, 1250, activity_instance.playerparticipants);
  activity_instance waittill(#"notify_ambush_transmitter_visible");
  ob_story_mission_utils::function_352aa3aab98a0618(activity_instance.var_8acf37bb8e644fd0);
  activity_instance waittill(#"hash_125a9ce8a272461d");
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_455cc9bf715d136f", activity_instance.playerparticipants);
  var_707e2473484a8efb.var_261e6593c1f614bf = {
    #difficulty: 3, #state: 2, #name: % "hash_455cc9bf715d136f"};
}

function function_426e8c11386496d5(var_707e2473484a8efb) {
  activity_instance = self;
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_700ae1f21ec781d5", activity_instance.playerparticipants);
  var_707e2473484a8efb.var_261e6593c1f614bf = {
    #difficulty: 3, #state: 2, #name: % "hash_700ae1f21ec781d5"};
  activity_instance waittill(#"hash_f0c47e3beabb6cb0");
  var_707e2473484a8efb notify(#"hash_cb417506fb764fb2");
  namespace_261e6593c1f614bf::function_1ee77ed07dcad9b7(0, activity_instance.playerparticipants);
}

function function_31a69e85d814a1d3(var_707e2473484a8efb) {
  activity_instance = self;
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_3dd6831ddb99619f", activity_instance.playerparticipants);
  var_707e2473484a8efb.var_261e6593c1f614bf = {
    #difficulty: 3, #state: 2, #name: % "hash_3dd6831ddb99619f"};
  activity_instance.var_dc21504e32f2eda6 = function_5fc29e832e1dc539(activity_instance.FALKNER, activity_instance.playerparticipants, 85, "sat_ob_objectivemarker_boss");
}

function function_60697390b25a90c8(var_707e2473484a8efb) {
  activity_instance = self;
  ob_story_mission_utils::function_356faab252b1720a(activity_instance.var_dc21504e32f2eda6, activity_instance.playerparticipants);
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_61780a086802dd0c", activity_instance.playerparticipants);
  var_707e2473484a8efb.var_261e6593c1f614bf = {
    #difficulty: 3, #state: 2, #name: % "hash_61780a086802dd0c"};

  while(!activity_instance.var_3fca795b5b4699fa) {
    waitframe();
  }

  activity_instance.var_dc21504e32f2eda6 = function_4c3e50b4ca2f6d55(activity_instance.var_3fca795b5b4699fa.origin, activity_instance.playerparticipants, 40, "sat_ob_objectivemarker_storymissionmain");
  activity_instance waittill(#"hvt_confirmed");
  ob_story_mission_utils::function_356faab252b1720a(activity_instance.var_dc21504e32f2eda6, activity_instance.playerparticipants);
}

function function_ebe88782cc2865e4() {}

function function_455e8fb262f93e43(var_f79217c51b1644c3) {
  activity_instance = self;
  var_59e460eefc6f9bc8 = activity_instance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_storymissionmain", 1, 1);
  v_forward = anglesToForward(var_f79217c51b1644c3.angles);
  var_69385dcfd71caa3f = var_f79217c51b1644c3.origin + v_forward * 30 + (0, 0, 60);
  objidpoolmanager::objective_set_play_intro(var_59e460eefc6f9bc8, 0);
  objidpoolmanager::objective_set_play_outro(var_59e460eefc6f9bc8, 0);
  objidpoolmanager::update_objective_position(var_59e460eefc6f9bc8, var_69385dcfd71caa3f);
  return var_59e460eefc6f9bc8;
}

function function_5fc29e832e1dc539(entity, squad, z_offset, var_a88efda3ed4a07b) {
  activity_instance = self;

  if(!isDefined(activity_instance.var_b8a81212f5cac515)) {
    activity_instance.var_b8a81212f5cac515 = [];
  }

  var_dc21504e32f2eda6 = activity_instance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_boss");
  activity_instance.var_b8a81212f5cac515[activity_instance.var_b8a81212f5cac515.size] = var_dc21504e32f2eda6;
  objidpoolmanager::objective_set_play_intro(var_dc21504e32f2eda6, 0);
  objidpoolmanager::objective_set_play_outro(var_dc21504e32f2eda6, 0);
  objidpoolmanager::update_objective_onentity(var_dc21504e32f2eda6, entity);
  objidpoolmanager::update_objective_setzoffset(var_dc21504e32f2eda6, z_offset);
  ob_story_mission_utils::function_b4f8ffb53f1b8f04(var_dc21504e32f2eda6, squad);
  function_2b8e3d3ae2a6414a(var_dc21504e32f2eda6, 0);
  return var_dc21504e32f2eda6;
}

function function_4c3e50b4ca2f6d55(var_fd619ef91ad348ab, squad, z_offset, var_a88efda3ed4a07b = "sat_ob_objectivemarker_storymissionmain") {
  activity_instance = self;

  if(!isDefined(activity_instance.var_b8a81212f5cac515)) {
    activity_instance.var_b8a81212f5cac515 = [];
  }

  var_dc21504e32f2eda6 = namespace_d7fa4530141146a5::function_de87bf7072515cd3(var_a88efda3ed4a07b);
  activity_instance.var_b8a81212f5cac515[activity_instance.var_b8a81212f5cac515.size] = var_dc21504e32f2eda6;
  objidpoolmanager::objective_set_play_intro(var_dc21504e32f2eda6, 0);
  objidpoolmanager::objective_set_play_outro(var_dc21504e32f2eda6, 0);
  objidpoolmanager::update_objective_position(var_dc21504e32f2eda6, var_fd619ef91ad348ab + (0, 0, z_offset));
  objidpoolmanager::function_47538e88c008b84b(var_dc21504e32f2eda6);
  ob_story_mission_utils::function_b4f8ffb53f1b8f04(var_dc21504e32f2eda6, squad, 0);
  function_2b8e3d3ae2a6414a(var_dc21504e32f2eda6, 0);
  return var_dc21504e32f2eda6;
}

function function_6947009142975441() {}

function function_c4bb1f257f6bd2ce() {
  activity_instance = self;

  foreach(player in activity_instance.playerparticipants) {
    player setsoundsubmix("mp_sat_ob_cancer_saferoom_mx_mute");
    player setsoundsubmix("mp_sat_ob_cancer_saferoom_occ_mx_mute", 1);
  }
}

function function_f5949e380a725462() {
  activity_instance = self;

  foreach(player in activity_instance.playerparticipants) {
    player clearsoundsubmix("mp_sat_ob_cancer_saferoom_mx_mute", 1);
    player setsoundsubmix("mp_sat_ob_cancer_saferoom_occ_mx_mute", 1);
  }
}

function function_9a0936d2fa27ef7() {}

function function_4b3fada1990a8b35(trigger_name, var_ecdeb0673fd37d58) {
  activity_instance = self;
  activity_instance endon(var_ecdeb0673fd37d58);

  if(isstring(trigger_name)) {
    trigger = getnoentvolumearray(trigger_name, #targetname)[0];
  } else {
    trigger = trigger_name;
  }

  if(!trigger) {
    assertmsg("<dev string:x141>" + trigger_name);
    return;
  }

  var_8e8a0ccf37a88121 = 0;

  while(!var_8e8a0ccf37a88121) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      foreach(player in activity_instance.playerparticipants) {
        if(player == ent) {
          var_8e8a0ccf37a88121 = 1;
          break;
        }
      }
    }
  }

  activity_instance notify(var_ecdeb0673fd37d58);
}

function function_b95c324c7b2d9f63(origin, radius, var_1ef4f95baf2e9170 = 0.05, var_d8d89c6a1e17cfff, shouldstun = 0, stun_duration = 5) {
  activity_instance = self;

  foreach(var_8e17b5411300c66d in activity_instance.var_8e17b5411300c66d.var_804aafce7930fbdf) {
    if(isalive(var_8e17b5411300c66d)) {
      var_8e17b5411300c66d dodamage(1, var_8e17b5411300c66d.origin);
    }
  }

  var_a9230a9277528281 = getaiarrayinradius(origin, radius, ["team_hundred_ninety", "team_two_hundred"]);

  if(isarray(var_d8d89c6a1e17cfff)) {
    foreach(agent in var_d8d89c6a1e17cfff) {
      if(isai(agent) && !agent.magic_bullet_shield) {
        var_a9230a9277528281 = arraycombineunique(var_a9230a9277528281, [agent]);
      }
    }
  }

  if(var_a9230a9277528281.size > 0) {
    var_a9230a9277528281 = sortbydistance(var_a9230a9277528281, origin);

    for(i = 0; i < var_a9230a9277528281.size; i++) {
      if(isDefined(var_a9230a9277528281[i])) {
        agent = var_a9230a9277528281[i];

        if(shouldstun) {
          agent zombie_stun::stun_ai(stun_duration + randomfloatrange(0.5, 1.5));
        } else {
          agent.forceannihilate = 1;
          agent kill();
        }

        wait var_1ef4f95baf2e9170;
      }
    }
  }
}