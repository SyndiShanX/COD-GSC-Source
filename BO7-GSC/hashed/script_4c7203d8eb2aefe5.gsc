/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4c7203d8eb2aefe5.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_33603468db56cdce;
#using script_3edd59d0d3fc3262;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_59f396d64c2b4347;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_72c560c01b74f3db;
#using script_78c71390bb3043df;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\armor;
#using scripts\mp\class;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;

#namespace namespace_b19471c739bf2c83;

function private autoexec __init__system__() {
  system::register(#"hash_2264bdb5648a0821", undefined, &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(!var_bee88dc45b24de19.var_49178f6e5c220274) {
    return;
  }

  activity_common::registeractivitytype("REV_OB_AQUARIUS_VIRUS_UPLOAD", &activity_type_init);
  level callback::add(#"hash_cc06eb1d45f33a0c", &function_a14472827f675095);
  classtableentry = getscriptbundle(hashcat(%"classtableentry:", "classtableentry_sat_ob_aqua_default"));
  level.var_a90977ed16d411e4 = {
    #var_580e4aea7c7b515e: "starting_loadout", #var_2ca80bcc5333a5a4: class::function_79947c7814a64d0e(classtableentry)
  };
  level thread function_5a69483deb65050e();
}

function function_ecb06595429c1285(vehicle) {
  vehicle.spawndata.og_script_startinghealth = vehicle.maxhealth;
  vehicle.maxhealth = 850;
  vehicle.health = vehicle.maxhealth;
  vehicle.spawndata.script_startinghealth = vehicle.maxhealth;
}

function function_5cff4aa048be5622(vehicle) {
  level thread function_175d3787b3fd8ccb(vehicle);
}

function private function_175d3787b3fd8ccb(vehicle) {
  level endon(#"game_ended");
  vehicle endon(#"death");
  wait 3;
  vehicle.spawndata.og_script_startinghealth = vehicle.maxhealth;
  vehicle.maxhealth = getdvarfloat(@ "hash_5a444c1a84bc71fc", 1500);
  vehicle.health = vehicle.maxhealth;
  vehicle.spawndata.script_startinghealth = vehicle.maxhealth;
}

function function_5a69483deb65050e() {
  level endon(#"game_ended");
  utility::flag_wait("aqua_activity_cs_completed");

  if(level.var_922df4c2e9a7cb99) {
    logprint("[Aqua Respawn]", "setup_respawn_points(..) entered and returned as level.respawn_points_aqua was defined.");
    logprint("[Aqua Respawn]", " level.respawn_points_aqua size = " + level.var_922df4c2e9a7cb99.size);
    return;
  }

  var_b05eb757e15ed0e8 = ["respawn_points_gas_station", "respawn_points_pre_colosseum", "respawn_points_colosseum", "respawn_points_pre_descend", "respawn_points_post_descend", "respawn_points_post_smoke", "respawn_points_bar", "respawn_points_pre_boxing", "respawn_points_post_tablet", "respawn_points_pre_wave_defend", "respawn_points_pre_wave_defend_closer", "respawn_points_outro"];
  level.var_922df4c2e9a7cb99 = [];

  foreach(t in var_b05eb757e15ed0e8) {
    level.var_922df4c2e9a7cb99[t] = utility::getStructArray(t, "targetname");
  }
}

function function_eff49af9973cb6e3(var_8fe65b23a5b0f090, flag, respawn_target, endonstr) {
  level endon(#"game_ended");

  if(endonstr) {
    level endon(endonstr);
  }

  utility::flag_wait(flag);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09(respawn_target));
}

function function_2e4c5c12fbdf9e09(targetname) {
  prefix = "respawn_points_";
  return level.var_922df4c2e9a7cb99[prefix + targetname];
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_VIRUS_UPLOAD", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_VIRUS_UPLOAD", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_VIRUS_UPLOAD", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_VIRUS_UPLOAD", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_AQUARIUS_VIRUS_UPLOAD");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_AQUARIUS_VIRUS_UPLOAD");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.var_5ac2b33a07d16f6a = [];
  logstring("[AquaVirus] activity_setup() Ran for - Virus Upload");
  level.var_96462728cc38d238 = activity_instance;

  if(!isDefined(level.var_96462728cc38d238.var_d5778468af2e8b6c)) {
    logstring("[AquaVirus] level.aqua_virus_upload_activity.sam_interaction_scriptable NOT DEFINED - Virus Upload");
    struct = utility::getStruct("aqua_sam_site_interact_struct", "targetname");
    level.var_96462728cc38d238.var_d5778468af2e8b6c = spawnscriptable("sat_ob_aquarius_sam_site_keyboard", struct.origin, struct.angles);
    interact = interaction::function_2558ae94964fd952(level.var_96462728cc38d238.var_d5778468af2e8b6c, &function_c6b24dfa5abf657);
    interact interaction::function_e4a4753e6eac02d7();
    level.var_96462728cc38d238.var_d5778468af2e8b6c setscriptablepartstate("model", "visible");
    level.var_96462728cc38d238.var_d5778468af2e8b6c setscriptablepartstate("sam_launch_interact", "unusable");
    level.var_96462728cc38d238.var_d5778468af2e8b6c setscriptablepartstate("sam_hack_interact", "usable");
    level.var_96462728cc38d238.var_d5778468af2e8b6c function_7653c765b6c7b815();
    level.var_96462728cc38d238.var_d5778468af2e8b6c.activity_instance = activity_instance;
    logstring("[AquaVirus] level.aqua_virus_upload_activity.sam_interaction_scriptable DEFINED - Virus Upload");
  }

  thread colosseum_exclusion_zone(activity_instance);
  thread function_7b577344640620d4(activity_instance);
  function_a25acb62ddab20e2("aqua_encounter", 1);
  function_272596173a3c0468();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  logstring("[AquaVirus] activity_begin() Ran for - Virus Upload");
  setdvarifuninitialized(@ "hash_f9fb0f40bb53d30d", 8000);
  level.var_813e53419af3da75 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[activity_instance.varianttag];
  thread function_1b10585c0a2c7dc6(activity_instance, activity_instance.varianttag);
}

function private function_d626cc76cae468c1(player, loadout) {
  logstring("[Aqua]: Entered giveStartingLoadoutToPlayer func(..) with values: player.current_loadout_key = " + player.var_424d3c02b8e7ec3c + " loadout.loadout_key: " + loadout.var_580e4aea7c7b515e);
  logstring("[Aqua]: LOADOUT DETAILS: ");

  foreach(var_612a560a80193b89 in loadout.var_2ca80bcc5333a5a4) {
    logstring("[Aqua]: LOADOUT DETAILS: " + var_612a560a80193b89);
  }

  if(loadout && player.var_424d3c02b8e7ec3c != loadout.var_580e4aea7c7b515e) {
    logstring("[Aqua]: Entered giveStartingLoadoutToPlayer func(..) ");
    player thread ob_story_mission_utils::function_96a2f57e9afcdff1(player, loadout.var_2ca80bcc5333a5a4, 2, "primary", 1);
    player.var_424d3c02b8e7ec3c = loadout.var_580e4aea7c7b515e;
    player armor::setarmorhealth(player.maxarmorhealth);
    platecount = player armor::function_22290101992e4874();
    platemax = 2;
    var_1fd4f9927be13502 = platemax - platecount;
    player armor::function_164c824617d7e8d7(var_1fd4f9927be13502);
  }
}

function function_3f8c1ad4f6f4c06c(loadout) {
  self notify(#"hash_332bd9440fd35d0b");
  self endon(#"hash_332bd9440fd35d0b");
  level endon(#"game_ended");
  self endon(#"disconnect");
  player = self;
  namespace_299913de46d0a77::function_6cbd020a22fe877b(player, #"aqua_virus");
  logstring("[Aqua]: Entered loadout func via assignAquaLoadoutWhenApplicable(..) ");

  if(!isDefined(player)) {
    player thread ob_story_mission_utils::function_96a2f57e9afcdff1(player, loadout.var_2ca80bcc5333a5a4, 2, "primary", 1);
    player.var_424d3c02b8e7ec3c = loadout.var_580e4aea7c7b515e;
    assertmsg("<dev string:x24>");
    return;
  }

  function_d626cc76cae468c1(player, level.var_a90977ed16d411e4);
}

function function_a14472827f675095(params) {
  self notify(#"hash_38f2edb419045439");
  self endon(#"hash_38f2edb419045439");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::flag_wait("scriptables_ready");
  namespace_299913de46d0a77::function_6cbd020a22fe877b(self, #"aqua_virus");
  self.var_1f7c1a5f16a94bfe = 1;
  thread function_c30841c325da9a4c();
  utility::flag_set("cleanup_prop_only_merc_camps");
  utility::flag_set("aqua_virus_started");
  colosseum_rhino_drops = utility::getStructArray("colosseum_rhino_drops", "targetname");

  if(colosseum_rhino_drops.size) {
    level.var_e2f4b643d9aa57ae = colosseum_rhino_drops;
  }

  thread function_3f8c1ad4f6f4c06c(level.var_a90977ed16d411e4);
  thread function_a44955a679343676();
  squad_leader = squad_utility::getsquadleader(self.team, self.sessionsquadid) ?? self;

  if(self == squad_leader) {
    level.modifyvehicledamage = &function_90acb293460f5584;
    level thread function_39752cdce172dab9(function_6807462c6149a8cc(squad_leader));
    level thread function_866eccd9c868dd38();
    level thread function_d10c2cc866a965ca();
    level thread function_7ed2850e4c42582c();
    logstring("Aqua Mission virus_upload started for squad: " + squad_leader.sessionsquadid);
  }

  childthread function_4a88b972a328643d();

  if(!isDefined(level.var_96462728cc38d238.var_5ac2b33a07d16f6a[self.sessionsquadid])) {
    var_8fe65b23a5b0f090 = {
      #sessionsquadid: self.sessionsquadid, #team: self.team
    };
    level.var_96462728cc38d238.var_5ac2b33a07d16f6a[self.sessionsquadid] = var_8fe65b23a5b0f090;
    level.var_96462728cc38d238 function_1e0fcbbec2b70d02(self, 1);
    level.var_96462728cc38d238 thread function_88dc6a42f7b5b091(self.sessionsquadid, var_8fe65b23a5b0f090);
  } else {
    var_8fe65b23a5b0f090 = level.var_96462728cc38d238.var_5ac2b33a07d16f6a[self.sessionsquadid];

    if(!utility::flag("interacted_with_samsite_keyboard_aqua_virus")) {
      level.var_96462728cc38d238 function_1e0fcbbec2b70d02(self, 1);
    }
  }

  activity_participation::function_bc67362dace4370c(level.var_96462728cc38d238, self, "PlayerJoinedOther");

  foreach(var_8a52f1ad442f7d5c in level.var_119fe64f857f4bc7) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_8a52f1ad442f7d5c, [self]);
  }

  obj_struct = utility::getStruct("sat_aqua_stadium_hack_objective");
  org = obj_struct.origin;
  level.var_120de43b3b35edf5 = obj_struct;
  thread function_aefe8caf1f5df55b(level.var_96462728cc38d238, var_8fe65b23a5b0f090, org);
  thread function_8beaa8dae73d24d1(org, 1000, var_8fe65b23a5b0f090);
  squad_leader = squad_utility::getsquadleader(self.team, self.sessionsquadid) ?? self;
  var_8fe65b23a5b0f090 waittill(#"interacted_with_samsite_keyboard_aqua_virus");
  utility::flag_set("sam_site_breadcrumb_obj_done");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09("pre_wave_defend_closer"), 0.75);
  level thread ob_story_mission_utils::function_f8ad706c61de1955(level.var_a6760aca843741a7, [self]);
  var_8fe65b23a5b0f090 waittill(#"hash_86f83d4e6503fe47");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09("outro"), 0.95);
  squad_leader = squad_utility::getsquadleader(self.team, self.sessionsquadid) ?? self;

  if(self == squad_leader) {
    squad = squad_leader squad_utility::getsquadmembers(squad_leader.team, 0);
    level ob_story_mission_utils::function_bf67716fb8dfd3d4(level.var_a6760aca843741a7, squad);
    logstring("[Aqua] Hide objective marker for all players in squad: " + level.var_a6760aca843741a7 + " :SID" + self.sessionsquadid);
    thread function_528cadacad738ebd(var_64bb57aa2d6e8b35);
    namespace_299913de46d0a77::mark_complete(squad, #"aqua_virus");
    level.modifyvehicledamage = undefined;
  }

  var_8fe65b23a5b0f090 notify(#"hash_3c3bfcc0c8906b5e");
}

function function_a44955a679343676() {
  self endon(#"disconnect");
  utility::ent_flag_wait("squad_play_begin");
  var_22cc9074f5c0c4f6 = #"health_upgrade";
  var_ae7ec803e51561ca = 2;

  if(!function_9c687beafaa9c227(self, var_22cc9074f5c0c4f6, var_ae7ec803e51561ca)) {
    utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_22cc9074f5c0c4f6, var_ae7ec803e51561ca, undefined, 0);
  }
}

function function_9c687beafaa9c227(player, skillref, var_ae7ec803e51561ca) {
  var_dca458d5323eaa16 = player.var_dca458d5323eaa16;

  if(!isDefined(var_dca458d5323eaa16)) {
    return false;
  }

  if(var_dca458d5323eaa16[skillref] && var_dca458d5323eaa16[skillref] == var_ae7ec803e51561ca) {
    return true;
  }

  return false;
}

function function_aefe8caf1f5df55b(activity_instance, var_8fe65b23a5b0f090, org) {
  ob_story_mission_utils::function_b3e9457491e7af72(%"hash_3102a760e04d5591", [self]);
  thread function_c5ea3c0d07b92049(activity_instance, var_8fe65b23a5b0f090);

  if(getdvarint(@ "hash_3d946ef6f19eb0c9", 0) <= 0) {
    utility::flag_wait("sam_site_breadcrumb_obj_done");
  }

  if(!isDefined(level.var_a6760aca843741a7)) {
    level.var_a6760aca843741a7 = level ob_story_mission_utils::function_b9cb179f9577f32a(level.var_96462728cc38d238.var_d5778468af2e8b6c.origin, 51, [self], "sat_ob_objectivemarker_storymissionmain");
    activity_instance namespace_d7fa4530141146a5::function_e27cc6376feeb35c(level.var_a6760aca843741a7, 0, 1);
    return;
  }

  level ob_story_mission_utils::function_b4f8ffb53f1b8f04(level.var_a6760aca843741a7, [self]);
}

function function_c5ea3c0d07b92049(activity_instance, var_8fe65b23a5b0f090) {
  if(utility::flag("sam_site_breadcrumbs_setup")) {
    return;
  }

  utility::flag_set("sam_site_breadcrumbs_setup");
  var_3172cc47163b6d34 = "sam_site_breadcrumb_obj_done";
  var_2ec40eb41a3473d8 = "sam_site_breadcrumb_obj_done_for_player";
  var_95744c12a9bd0d73 = "sam_site";
  activity_instance thread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_95744c12a9bd0d73, "sat_ob_objectivemarker_location", var_3172cc47163b6d34, var_2ec40eb41a3473d8, function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090), 0, 0, undefined, 1);
  activity_instance thread function_7bed1ba221664947(var_95744c12a9bd0d73, activity_instance.playerparticipants);
  level waittill(var_3172cc47163b6d34);
  utility::flag_set(var_3172cc47163b6d34);
}

function function_7bed1ba221664947(var_95744c12a9bd0d73, players) {
  level endon(#"game_ended");
  level endon(#"sam_site_breadcrumb_obj_done");
  utility::flag_wait_any("interacted_with_samsite_keyboard_aqua_virus", "checkpoint_set_samsite");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(var_95744c12a9bd0d73, players);
  level notify(#"sam_site_breadcrumb_obj_done");
}

function function_c30841c325da9a4c() {
  level endon(#"game_ended");

  if(level.var_5b6cb530301bf0ea) {
    return;
  }

  level.var_5b6cb530301bf0ea = 1;
  var_e62ddf25df72a992 = ["MERC_CAMP_Q2_COLOSSEUM", "MERC_CAMP_Q2_ROMAN_CANALS"];
  var_5ff513710d2b2eee = utility::getStructArray("activity_nexus_variant", "targetname");
  var_dc3ca1ff0848e9f7 = [];

  foreach(variant in var_5ff513710d2b2eee) {
    if(variant.activity_bundle == "sat_activitydefinition_merccamp") {
      if(variant.name == var_e62ddf25df72a992[0] || variant.name == var_e62ddf25df72a992[1]) {
        var_dc3ca1ff0848e9f7[var_dc3ca1ff0848e9f7.size] = variant;
      }
    }
  }

  index = 0;

  foreach(var_eba51bde0fecd3a1 in var_dc3ca1ff0848e9f7) {
    var_3c1d904663e7a4df = spawnStruct();
    var_3c1d904663e7a4df.var_c4ba58fd936d79f1 = var_eba51bde0fecd3a1;
    var_3c1d904663e7a4df.var_c4ba58fd936d79f1.script_noteworthy = var_eba51bde0fecd3a1.name;
    var_3c1d904663e7a4df namespace_a3061e69625629c5::function_5e2d5400919cff77();
    var_3c1d904663e7a4df namespace_a3061e69625629c5::function_21811bb0afce307f();
    index++;
  }
}

function function_c6b24dfa5abf657(player) {
  scriptable = self;

  if(!isPlayer(player) || player.inlaststand || !isalive(player)) {
    return;
  }

  scriptable function_720b2869a86123c(player, scriptable);
}

function function_720b2869a86123c(player, scriptable) {
  if(player.var_e39ecdb6e8092826 || player.var_7d8f815745a82164 || player.inlaststand || player.isjuggernaut) {
    player hud_message::showerrormessage(%"mp/cannot_use_generic");
    return;
  }

  var_8fe65b23a5b0f090 = level.var_96462728cc38d238.var_5ac2b33a07d16f6a[player.sessionsquadid];
  squadmembers = function_1cf398b684dcfd81(player);

  foreach(squadmember in squadmembers) {
    function_1e0fcbbec2b70d02(squadmember, 0);
  }

  var_8fe65b23a5b0f090 notify(#"interacted_with_samsite_keyboard_aqua_virus");
  utility::flag_set("interacted_with_samsite_keyboard_aqua_virus");
  thread function_be702266b5df011b(squadmembers);
  thread function_e91c46daa7e53dcc(var_8fe65b23a5b0f090);
}

function function_39752cdce172dab9(var_895edce3d0eec99f) {
  level endon(#"game_ended");
  utility::flag_wait("ai_spawn_director_create_script_processed");
  var_6777a23cfefe63da = utility::getStructArray("aqua_defend_artillery", "script_noteworthy");
  var_c82495b395fe1268 = utility::getStructArray("aqua_defend_artillery_briefcase", "script_noteworthy");

  if(!utility::flag("aqua_spawned_supply_caches_defend")) {
    utility::flag_set("aqua_spawned_supply_caches_defend");
    thread namespace_299913de46d0a77::function_e6799e9a19df2365("aqua_supplycrate_defense_rhino", %"hash_d0d85b47adff61b");
    thread namespace_299913de46d0a77::function_e6799e9a19df2365("aqua_supplycrate_defense_sentry", %"hash_2b3246afa958bad8");
  }

  if(getdvarint(@ "hash_591eecc29d24e1c0", 1)) {
    item = function_8bce40e7e5477bdb(var_c82495b395fe1268[0].origin);
    item2 = function_8bce40e7e5477bdb(var_c82495b395fe1268[1].origin);
    item thread function_48e3efb3ea4dbc32(level.var_96462728cc38d238, 1);
    item2 thread function_48e3efb3ea4dbc32(level.var_96462728cc38d238, 1);
    return;
  }

  foreach(struct in var_6777a23cfefe63da) {
    ks = function_4631d0ed5d05501d("brloot_killstreak_clusterstrike", struct.origin);
    ks thread function_48e3efb3ea4dbc32(level.var_96462728cc38d238, 1);
  }
}

function function_4631d0ed5d05501d(killstreakref, origin) {
  var_88a8281b36a969db = spawnscriptable(killstreakref, origin, (0, 0, 0));
  return var_88a8281b36a969db;
}

function function_8beaa8dae73d24d1(org, dist, var_8fe65b23a5b0f090) {
  player = self;
  player endon(#"disconnect");
  var_8fe65b23a5b0f090 endon(#"hash_6721ce3e1233662b");
  level endon(#"checkpoint_set_samsite");
  dist_sq = squared(dist);
  var_26c9a9129fa725cd = squared(dist * 1.2);

  while(true) {
    var_1080b64fe084155f = distancesquared(self.origin, org);

    if(var_1080b64fe084155f < dist_sq) {
      var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
      var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09("pre_wave_defend"), 0.7);
      thread function_d788d1f736f77059(var_64bb57aa2d6e8b35);
      utility::flag_set("checkpoint_set_samsite");
      break;
    }

    wait 1;
  }
}

function function_88dc6a42f7b5b091(sessionsquadid, var_8fe65b23a5b0f090) {
  activity_instance = self;
  activity_instance endon(#"hash_1b6b9613636daa6a");
  var_8fe65b23a5b0f090 waittill(#"hash_3c3bfcc0c8906b5e");
  wait 1;
  activity_instance.var_5ac2b33a07d16f6a[sessionsquadid] = undefined;
}

function function_1e0fcbbec2b70d02(player, toggle) {
  if(!player) {
    logstring("[AquaVirus] toggle_sam_keyboard_for_player(..) --> player is undefined ");
  }

  if(!level.var_96462728cc38d238.var_d5778468af2e8b6c) {
    logstring("[AquaVirus] toggle_sam_keyboard_for_player(..) --> SAM INTERACTION SCRIPTABLE is undefinedfor player:" + player.name);
  }

  if(toggle) {
    level.var_96462728cc38d238.var_d5778468af2e8b6c setscriptablepartstate(#"sam_hack_interact", #"usable");
    level.var_96462728cc38d238.var_d5778468af2e8b6c enablescriptableplayeruse(player);
    level thread function_ea16a95e9e36ed66(player);
    logstring("[AquaVirus] EnableScriptablePlayerUse(..) --> scriptable enabled for player:" + player.name);
    return;
  }

  level.var_96462728cc38d238.var_d5778468af2e8b6c disablescriptableplayeruse(player);
  player playsoundtoplayer("fly_aqua_sam_site_laptop", player);
  logstring("[AquaVirus] DisableScriptablePlayerUse(..) --> scriptable DISABLED for player:" + player.name);
}

function function_ea16a95e9e36ed66(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  level.var_96462728cc38d238 endon(#"instance_destroyed");
  wait 1;

  if(isDefined(level.var_96462728cc38d238.var_d5778468af2e8b6c) && isDefined(player)) {
    level.var_96462728cc38d238.var_d5778468af2e8b6c enablescriptableplayeruse(player);
  }
}

function function_4a88b972a328643d() {
  self waittill(#"hash_1b6b9613636daa6a");

  if(level.var_a6760aca843741a7) {
    level ob_story_mission_utils::function_bf67716fb8dfd3d4(level.var_a6760aca843741a7, [self]);
  }

  var_c17611ff015c65f0 = level.var_96462728cc38d238.var_5ac2b33a07d16f6a[self.sessionsquadid].var_c17611ff015c65f0;

  if(var_c17611ff015c65f0) {
    foreach(scriptable in level.var_96462728cc38d238.var_9f697fb00baa6cef[var_c17611ff015c65f0]) {
      scriptable disablescriptableplayeruse(self);
    }
  }

  level.var_96462728cc38d238.var_5ac2b33a07d16f6a[self.sessionsquadid] = undefined;
  thread function_a14472827f675095({});
}

function colosseum_exclusion_zone(activity_instance) {
  struct = utility::getStruct("colosseum_exclusion_zone", "targetname");
  function_1c4c7ef874191be2("colosseum_zone", struct.origin, 2000, 1);
  thread function_cb1874669e655110("colosseum_zone", activity_instance);
}

function function_7b577344640620d4(activity_instance) {
  structs = utility::getStructArray("defend_exclusion_zones", "targetname");

  foreach(index, struct in structs) {
    zone_name = "defend_zone" + index;
    function_1c4c7ef874191be2(zone_name, struct.origin, struct.radius, 1);
    thread function_cb1874669e655110(zone_name, activity_instance);
  }
}

function function_cb1874669e655110(zone_name, activity_instance) {
  level endon(#"game_ended");
  activity_instance utility::waittill_any("activity_ended", "instance_destroyed");
  function_71799ce2c69ce5a9(zone_name);
}

function function_d10c2cc866a965ca() {
  utility::flag_wait("ai_spawn_director_create_script_processed");
  utility::flag_wait("aqua_virus_started");
  var_5941cfe1e75cf800 = utility::getStructArray("deletion_trigger", "targetname");

  foreach(deletion_trigger in var_5941cfe1e75cf800) {
    deletion_trigger thread function_dbed131e2babc68a();
  }

  var_7841ce3c7f6ddd42 = utility::getStructArray("trigger_pre_defend_attackers_backtrack_below", "targetname");
  ai_spawn_director::array_spawn_function_targetname("pre_defend_attackers_backtrack_below", &function_1d2c333960197a30);
  var_f32b85721e37300 = utility::getStructArray("trigger_pre_defend_attackers_backtrack_below_2", "targetname");
  var_d5cd491c1b213915 = utility::getStructArray("trigger_pre_defend_attackers_front_below", "targetname");
  ai_spawn_director::array_spawn_function_targetname("pre_defend_attackers_backtrack_below_2", &function_1d2c333960197a30);

  foreach(var_1475372cb5c4de0b in var_f32b85721e37300) {
    var_1475372cb5c4de0b thread function_ccd4fcb9798399ab();
  }

  foreach(var_1475372cb5c4de0b in var_7841ce3c7f6ddd42) {
    var_1475372cb5c4de0b thread function_ccd4fcb9798399ab();
  }

  foreach(var_1534972594914a50 in var_d5cd491c1b213915) {
    var_1534972594914a50 thread function_ccd4fcb9798399ab();
  }

  var_76644a4ac622442b = utility::getStruct("trigger_pre_defend_attackers_backtrack", "targetname");
  ai_spawn_director::array_spawn_function_targetname("pre_defend_attackers_backtrack", &function_1d2c333960197a30);
  var_76644a4ac622442b thread function_ccd4fcb9798399ab(undefined, undefined, ["interacted_with_samsite_keyboard_aqua_virus", "sam_site_breadcrumb_obj_done"]);
}

function function_785c407aec148599(requestid, userdata, agent, data) {
  if(!level.var_53153714629116b9) {
    thread function_33e0c4bb5e08c704(userdata);
    level.var_53153714629116b9 = 1;
  }

  agent.script_noteworthy = data.script_noteworthy;
  agent.disabledropfromcombat = 1;
  agent thread function_8b4e5edcb924d49();
}

function function_1d2c333960197a30() {
  self endon(#"death");
  thread function_a78b309831334955();
  function_8b4e5edcb924d49();
  thread function_83b79367566ea3a7();
}

function function_83b79367566ea3a7() {
  self endon(#"death");
  utility::flag_wait("checkpoint_set_samsite");
  self setgoalpos(level.var_120de43b3b35edf5.origin);
}

function function_8b4e5edcb924d49() {
  agent = self;
  agent.disabledropfromcombat = 1;

  if(agent.stealth_enabled) {
    agent setstealthstate("combat");
  }

  var_e7687cd7f6c0c0dc = utility::getStructArray("colo_defense_ai_goal", "targetname");
  var_4e878d7d0d490a4d = var_e7687cd7f6c0c0dc[0].origin;
  var_c586c93e1fc6087a = 4256;
  agent function_fa32376aaa88a7a2(var_4e878d7d0d490a4d, var_c586c93e1fc6087a);
  agent forcethreatupdate();
}

function function_dbed131e2babc68a() {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", who);

    if(who.owner && isPlayer(who.owner)) {
      break;
    }

    if(isPlayer(who)) {
      break;
    }
  }

  if(self.target) {
    var_1bd6aee4956f8bbc = utility::getStruct(self.target, "targetname");

    if(var_1bd6aee4956f8bbc) {
      var_1bd6aee4956f8bbc notify(#"delete_me");
    }
  }
}

function function_ccd4fcb9798399ab(delete_trigger, requestids, endonstr) {
  self endon(#"death");
  self endon(#"delete_me");

  if(endonstr) {
    if(isarray(endonstr)) {
      foreach(str in endonstr) {
        level endon(str);
      }
    } else {
      level endon(endonstr);
    }
  }

  while(true) {
    self waittill(#"trigger", who);

    if(who.owner && isPlayer(who.owner)) {
      break;
    }

    if(isPlayer(who)) {
      break;
    }
  }

  if(self.target) {
    spawned = ai_spawn_director::array_spawn_targetname(self.target);
  }

  if(requestids) {
    if(isarray(requestids)) {
      foreach(requestid in requestids) {
        function_ef57f478f96b050c(requestid, 1);
      }
    } else {
      function_ef57f478f96b050c(requestids, 1);
    }
  }

  if(delete_trigger) {
    delete_trigger notify(#"delete_me");
  }
}

function function_866eccd9c868dd38() {
  var_63faf18fb7dc135e = utility::getStructArray("aqua_ammocrate", "targetname");

  if(var_63faf18fb7dc135e) {
    foreach(var_a99ada28b9646d59 in var_63faf18fb7dc135e) {
      var_907a9b6ddad6e01f = spawnscriptable("military_ammo_restock_story", var_a99ada28b9646d59.origin, var_a99ada28b9646d59.angles);
      var_907a9b6ddad6e01f thread function_48e3efb3ea4dbc32(level.var_96462728cc38d238, 1);
    }
  }
}

function private function_272596173a3c0468() {
  if(!isDefined(var_2f54c2aa4c83c7c6)) {
    var_2f54c2aa4c83c7c6 = [];
  }

  var_2f54c2aa4c83c7c6 = namespace_b5d6686c7416637::function_a315cc5d1dee425a("e_cover_aqua");
  waitframe();
  function_600406be1c075254();
}

function private function_600406be1c075254() {
  namespace_20068dc888f24d36::function_32cfd42b1e17145d("e_covernode_aqua");
}

function function_7ed2850e4c42582c() {
  level endon(#"game_ended");
  encounter = "enc_aqua_colo_start_spawns";
  var_9d3e08e39a9b603e = ai_spawn_director::function_80502e55e6a8229a(encounter);

  if(!isDefined(var_9d3e08e39a9b603e)) {
    assertmsg("<dev string:x56>");
    return;
  }

  function_ef57f478f96b050c(var_9d3e08e39a9b603e, 1);
}

function function_1c8a566403d6414c(squad_leader) {
  level endon(#"game_ended");
  var_7c7ea3e914b8bc8e = 750;
  obj_struct = utility::getStruct("sat_aqua_stadium_hack_objective");
  dist_sq = var_7c7ea3e914b8bc8e * var_7c7ea3e914b8bc8e;

  if(!isDefined(obj_struct)) {
    return;
  }

  while(true) {
    squadmembers = function_1cf398b684dcfd81(squad_leader);
    closestplayer = function_47c86977a18df38b(squadmembers, obj_struct.origin, 4000);

    if(!isDefined(closestplayer)) {
      wait 2;
      continue;
    }

    var_1080b64fe084155f = distancesquared(closestplayer.origin, obj_struct.origin);

    if(var_1080b64fe084155f < dist_sq) {
      break;
    }

    wait 2;
  }

  encounter = "enc_aqua_colo_first_vtol";
  var_9d3e08e39a9b603e = ai_spawn_director::function_80502e55e6a8229a(encounter);

  if(!isDefined(var_9d3e08e39a9b603e)) {
    assertmsg("<dev string:x56>");
    return;
  }

  ai_spawn_director::function_baa5d26d8804d5da(var_9d3e08e39a9b603e, &function_3179bdeeed86a40c);
  function_ef57f478f96b050c(var_9d3e08e39a9b603e, 1);
}

function function_8bce40e7e5477bdb(origin) {
  level.var_97db93a6b414090d = 1;
  spawnoptions = common_item::function_bc5ff2958b71a708(origin, (0, 0, 0));
  spawnoptions.var_fd47e835523b473f = 1;
  itemcount = getdvarint(@ "hash_34cda70a0a2dddd0", 1);
  item = common_item::function_61c2c0251e742ffd(%"hash_4705d6700ed9daf3", itemcount, spawnoptions);
  return item;
}

function function_e91c46daa7e53dcc(var_8fe65b23a5b0f090) {
  level endon(#"game_ended");
  level.var_96462728cc38d238 endon(#"instance_destroyed");
  encounters = ["enc_aqua_colo_wave_1", "enc_aqua_colo_wave_2", "enc_aqua_colo_wave_3"];
  var_ec44db0a73297ca1 = [2, 3];
  issolo = function_6807462c6149a8cc(var_8fe65b23a5b0f090) && getdvarint(@ "hash_451feabf8bff2c16", 0) < 1;
  var_f6533e39e2f5fc1e = 1;
  var_972060457dfe8c2a = 0;
  var_ff1c0228208f7e16 = 3;

  if(getdvarint(@ "hash_6e908105693cbbac", 0)) {
    var_ff1c0228208f7e16 = 0;
  }

  while(var_f6533e39e2f5fc1e < var_ff1c0228208f7e16 + 1) {
    if(var_972060457dfe8c2a >= encounters.size) {
      var_972060457dfe8c2a = encounters.size - 1;
    }

    var_bd3dc139b2001bb2 = encounters[var_972060457dfe8c2a];
    var_972060457dfe8c2a++;

    if(issolo) {
      var_bd3dc139b2001bb2 += "_solo";
    }

    var_4bd3c6b05068a0f1 = ai_spawn_director::function_80502e55e6a8229a(var_bd3dc139b2001bb2);

    if(!isDefined(var_4bd3c6b05068a0f1)) {
      assertmsg("<dev string:x88>");
      return;
    }

    level.var_290f8ca9cefc1182 = [];
    ai_spawn_director::function_71b3c575c1426546(var_4bd3c6b05068a0f1, &function_3a7ea95cbf10c760);
    ai_spawn_director::function_baa5d26d8804d5da(var_4bd3c6b05068a0f1, &function_3179bdeeed86a40c);
    ai_spawn_director::function_b28d0dc6aeb87f0b(var_4bd3c6b05068a0f1, &function_f308805dfe015bf6);
    function_64ac8c4e752f4dca(var_4bd3c6b05068a0f1, 0);
    ai_spawn_director::function_5a08798970350207(var_4bd3c6b05068a0f1, &function_ebaa67bb90b9d359, {
      #var_8fe65b23a5b0f090: var_8fe65b23a5b0f090
    });
    waitframe();
    function_ef57f478f96b050c(var_4bd3c6b05068a0f1, 1);
    thread function_ee5e6f920b374432("ENEMY WAVE " + var_f6533e39e2f5fc1e + " SPAWNED", 4);
    wait 1;
    thread function_ee301d0287703c3f(var_4bd3c6b05068a0f1, var_8fe65b23a5b0f090);

    if(!issolo && arraycontains(var_ec44db0a73297ca1, var_f6533e39e2f5fc1e)) {
      level thread function_f017d1f1a79d6590(5, var_bd3dc139b2001bb2, var_4bd3c6b05068a0f1);
    }

    level utility::waittill_any_timeout(15, "colosseum_adds_unloaded");

    if(var_f6533e39e2f5fc1e > 1) {
      thread function_1263b8508a5f0bb4(0, var_bd3dc139b2001bb2, var_8fe65b23a5b0f090);
    }

    thread function_45d86dd0354b97ef(var_8fe65b23a5b0f090, var_4bd3c6b05068a0f1, issolo);
    utility::flag_wait_or_timeout("colosseum_defense_wave_killed" + var_4bd3c6b05068a0f1 + var_8fe65b23a5b0f090.sessionsquadid, 240);
    var_8fe65b23a5b0f090 notify(#"hash_9a17027044454aa5");
    utility::flag_clear("colosseum_defense_wave_killed" + var_4bd3c6b05068a0f1 + var_8fe65b23a5b0f090.sessionsquadid);
    var_f6533e39e2f5fc1e++;

    if(var_f6533e39e2f5fc1e >= var_ff1c0228208f7e16 + 1) {
      function_17ee483eb76a9759(var_4bd3c6b05068a0f1, 1, 0);
    }
  }

  var_9fdc98661586bd8a = utility::getStruct("aqua_defense_center", "targetname");
  function_1c4c7ef874191be2("colosseum_exclusion_zone", var_9fdc98661586bd8a.origin, 4400, 1);
  level.var_e2f4b643d9aa57ae = undefined;
  waitframe();
  var_8fe65b23a5b0f090 notify(#"hash_86f83d4e6503fe47");
}

function function_f308805dfe015bf6(requestid, userdata, vehicle) {
  if(vehicle) {
    if(vehicle.classname_mp && issubstr(vehicle.classname_mp, "vtol")) {
      vehicle.spawndata.og_script_startinghealth = vehicle.maxhealth;
      vehicle.maxhealth = getdvarfloat(@ "hash_5a444c1a84bc71fc", 1500);
      vehicle.health = vehicle.maxhealth;
      vehicle.spawndata.script_startinghealth = vehicle.maxhealth;
    } else if(vehicle.classname_mp && issubstr(vehicle.classname_mp, "medium_truck_ob")) {
      vehicle.spawndata.og_script_startinghealth = vehicle.maxhealth;
      vehicle.maxhealth = 850;
      vehicle.health = vehicle.maxhealth;
      vehicle.spawndata.script_startinghealth = vehicle.maxhealth;
    }

    vehicle thread function_48e3efb3ea4dbc32(level.var_96462728cc38d238, 1);
  }
}

function function_1263b8508a5f0bb4(delay, var_76f11b3baebcb02a, var_8fe65b23a5b0f090) {
  level endon(#"game_ended");
  wait delay;
  toks = strtok(var_76f11b3baebcb02a, "_");
  var_b57c29b446893115 = int(toks[4]);
  var_21218af87f1bb86e = ["aqua_nag_defend_north_01", "aqua_nag_defend_north_02", "aqua_nag_defend_north_03"];
  var_febe7a920d33befa = ["dx_wc_waqu_amid_davi_letsclearthisplaceou", "aqua_samy_theyrecomingin", "aqua_harp_thatsrightcomegetyou", "aqua_harp_aherosworkisneverdon", "aqua_amid_tacb_enemyvtolinbound"];

  switch (var_b57c29b446893115) {
    case 1:
    default:
      var_21218af87f1bb86e = ["aqua_nag_defend_west_01", "aqua_nag_defend_west_02", "aqua_nag_defend_west_03"];
      break;
    case 2:
      var_21218af87f1bb86e = ["aqua_nag_defend_north_01", "aqua_nag_defend_north_02", "aqua_nag_defend_north_03"];
      break;
    case 3:
      var_21218af87f1bb86e = ["aqua_nag_defend_west_01", "aqua_nag_defend_west_02", "aqua_nag_defend_west_03", "aqua_nag_defend_north_01", "aqua_nag_defend_north_02", "aqua_nag_defend_north_03"];
      break;
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  overlord::playevent(utility::array_random(var_21218af87f1bb86e), var_64bb57aa2d6e8b35.players, undefined, undefined, 1);
  overlord::playevent(utility::array_random(var_febe7a920d33befa), var_64bb57aa2d6e8b35.players, undefined, undefined, 0);
}

function function_ee301d0287703c3f(var_4bd3c6b05068a0f1, var_8fe65b23a5b0f090) {
  level endon(#"game_ended");
  var_8fe65b23a5b0f090 endon(#"hash_9a17027044454aa5");
  level.var_96462728cc38d238 endon(#"instance_destroyed");
  wait 5;

  while(true) {
    requestdata = function_9b649316adcccbaa(var_4bd3c6b05068a0f1);

    foreach(agent in requestdata.ai) {
      agent thread function_3460e9d7d3acc3f9(agent);
      waitframe();
    }

    wait 2;
  }
}

function function_f017d1f1a79d6590(delay, var_76f11b3baebcb02a, var_4bd3c6b05068a0f1) {
  level endon(#"game_ended");
  level notify(#"hash_97a5a89b5fd69b37");
  level endon(#"hash_97a5a89b5fd69b37");
  var_2d323b8acaac80b9 = utility::getStruct("sat_aqua_stadium_dawg_droppoint_north", "script_noteworthy");
  Westpoint = utility::getStruct("sat_aqua_stadium_dawg_droppoint_west", "script_noteworthy");
  toks = strtok(var_76f11b3baebcb02a, "_");
  var_b57c29b446893115 = toks[4];
  wait delay;
  var_c938a1fede524680 = Westpoint;

  switch (var_b57c29b446893115) {
    case 1:
    default:
      var_c938a1fede524680 = var_2d323b8acaac80b9;
      break;
    case 2:
      var_c938a1fede524680 = Westpoint;
      break;
    case 3:
      var_c938a1fede524680 = utility::array_random([var_2d323b8acaac80b9, Westpoint]);
      break;
  }

  requestdata = function_9b649316adcccbaa(var_4bd3c6b05068a0f1);

  if(!isDefined(requestdata) || requestdata.ai.size <= 0) {
    return;
  }

  owner = requestdata.ai[0];

  foreach(ai in requestdata.ai) {
    if(isalive(ai)) {
      owner = ai;
      break;
    }
  }

  if(!isDefined(owner)) {
    return;
  }

  namespace_20068dc888f24d36::function_ded5fcf7673a2ae6(owner, var_c938a1fede524680.origin, var_c938a1fede524680.angles);

  while(!isDefined(level.var_5e6217ef7ffd4108)) {
    waitframe();
  }

  if(isDefined(level.var_5e6217ef7ffd4108)) {
    foreach(dawg in level.var_5e6217ef7ffd4108) {
      if(distance2d(dawg.origin, var_c938a1fede524680.origin) <= 500) {
        level.var_76b0ec5ef079ba1a = dawg;
        dawg thread function_114e8002f0fd023f(dawg);
        break;
      }
    }
  }
}

function function_114e8002f0fd023f(dawg) {
  level endon(#"game_ended");
  dawg waittill(#"death");
  level.var_76b0ec5ef079ba1a = undefined;
}

function function_45d86dd0354b97ef(var_8fe65b23a5b0f090, var_4bd3c6b05068a0f1, issolo) {
  level endon(#"game_ended");
  var_8fe65b23a5b0f090 endon(#"hash_9a17027044454aa5");
  wait 20;
  requestdata = function_9b649316adcccbaa(var_4bd3c6b05068a0f1);

  if(!isDefined(requestdata) || requestdata.ai.size <= 0) {
    return;
  }

  var_68e6d44e3ecae5a8 = requestdata.ai.size;
  var_d4ee1427da91d23e = 2;

  while(var_68e6d44e3ecae5a8 > var_d4ee1427da91d23e) {
    requestdata = function_9b649316adcccbaa(var_4bd3c6b05068a0f1);
    var_3f30c39f3624bcce = [];

    foreach(ai in requestdata.ai) {
      if(function_2eb3ffb07421fa40(ai)) {
        var_3f30c39f3624bcce[var_3f30c39f3624bcce.size] = ai;
      }
    }

    if(var_3f30c39f3624bcce.size <= 15) {
      function_ee5e6f920b374432(var_3f30c39f3624bcce.size + " Enemies Remaining in the wave", 1);
    } else {
      wait 1;
    }

    var_68e6d44e3ecae5a8 = var_3f30c39f3624bcce.size;

    if(isDefined(level.var_76b0ec5ef079ba1a)) {
      var_68e6d44e3ecae5a8++;
    }

    wait 1;
  }

  utility::flag_set("colosseum_defense_wave_killed" + var_4bd3c6b05068a0f1 + var_8fe65b23a5b0f090.sessionsquadid);
}

function function_2eb3ffb07421fa40(agent) {
  if(agent.var_b4b292a00215f014) {
    return false;
  }

  if(isDefined(agent.vehicle) && !isDefined(agent.var_123fa86d8e7a38ab)) {
    agent.var_123fa86d8e7a38ab = gettime();
  }

  if(isDefined(agent.var_123fa86d8e7a38ab)) {
    if(gettime() - agent.var_123fa86d8e7a38ab > 45000) {
      return false;
    }
  }

  return true;
}

function function_ee5e6f920b374432(text, duration) {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_31159fd583f97077", 0) < 1) {
    return;
  }

  for(i = 0; i < duration; i++) {
    iprintlnbold(text);
    wait 1;
  }
}

function function_6807462c6149a8cc(var_1e4b67c294a4ef74) {
  squadmembers = function_1cf398b684dcfd81(var_1e4b67c294a4ef74);
  return squadmembers.size <= 1;
}

function function_1cf398b684dcfd81(var_1e4b67c294a4ef74) {
  if(!(isDefined(var_1e4b67c294a4ef74.team) && isDefined(var_1e4b67c294a4ef74.sessionsquadid))) {
    return [];
  }

  team = var_1e4b67c294a4ef74.team;
  sessionsquadid = var_1e4b67c294a4ef74.sessionsquadid;

  if(!isDefined(level.squaddata[team][sessionsquadid])) {
    return [];
  }

  squadmembers = level.squaddata[team][sessionsquadid].players;
  return squadmembers;
}

function function_74fc295528fa8a34(array, timeout) {
  array = utility::array_removedead_or_dying(array);
  var_5c1de0abd2963073 = 0;

  while(!var_5c1de0abd2963073 && array.size > 0) {
    array = utility::array_removedead_or_dying(array);
    var_5c1de0abd2963073 = timeout <= 0;
    timeout--;
    wait 1;
  }
}

function function_3a7ea95cbf10c760(requestid, instance, agent, ai_data) {
  agent thread function_50e31c88529fa506(agent);
}

function function_50e31c88529fa506(agent) {
  level endon(#"game_ended");
  agent endon(#"death");
  color = (1, 1, 1);

  while(true) {
    if(agent.agent_type && issubstr(agent.agent_type, "<dev string:xb2>")) {
      color = (1, 0, 0);
    }

    if(getdvarint(@ "hash_31159fd583f97077", 0)) {
      sphere(agent.origin, 30, color, 0, 1);
    }

    waitframe();
  }
}

function function_3179bdeeed86a40c(requestid, instance, agent, ai_data) {
  level notify(#"colosseum_adds_unloaded");
  agent thread function_3460e9d7d3acc3f9(agent);
}

function function_a78b309831334955() {
  self endon(#"death");
  level.var_96462728cc38d238 utility::waittill_any("activity_ended", "instance_destroyed");
  logstring("[Aqua Ai] ai_despawn_on_activity_destroyed(..)called for entity: ");
  self.diequietly = 1;
  self.nocorpse = 1;
  self.damageshield = 0;
  self kill();
}

function function_3460e9d7d3acc3f9(agent) {
  self notify(#"hash_86d108c4ebf43c5e");
  self endon(#"hash_86d108c4ebf43c5e");
  level endon(#"game_ended");
  agent endon(#"death");
  wait 2;

  while(isDefined(agent.vehicle)) {
    wait 1;
  }

  agent thread function_a78b309831334955();
  var_e4961505078ce01d = 128;
  var_80779a41a0e9d0d5 = 128;
  var_8b47817530a74089 = utility::getStructArray("colo_defense_ai_goal", "targetname")[0];

  while(true) {
    if(!isDefined(agent.agent_type)) {
      var_e4961505078ce01d = 128;
      var_80779a41a0e9d0d5 = 128;
    } else {
      switch (agent.agent_type) {
        case #"hash_35426323287075f7":
          var_e4961505078ce01d = 550;
          var_80779a41a0e9d0d5 = 550;
          break;
        case #"hash_f225e5a4224c2cd1":
          var_e4961505078ce01d = 700;
          var_80779a41a0e9d0d5 = 700;
          break;
        case #"hash_da4b43b677fe967c":
          var_e4961505078ce01d = 700;
          var_80779a41a0e9d0d5 = 700;
          break;
        case #"hash_5f8798444ae19b14":
          var_e4961505078ce01d = 700;
          var_80779a41a0e9d0d5 = 700;
          break;
        case #"hash_65769757416362fc":
          var_e4961505078ce01d = 700;
          var_80779a41a0e9d0d5 = 700;
          break;
        case #"hash_7f90d78c4da0571f":
          var_e4961505078ce01d = 700;
          var_80779a41a0e9d0d5 = 700;
          break;
        case #"hash_8ebf2fd951b8d532":
        default:
          var_e4961505078ce01d = 64;
          var_80779a41a0e9d0d5 = 64;
          break;
      }
    }

    agent.var_27b2b7f3e5ca4eb6 = 0;
    agent.var_d2ae771f551eb98b = 0;

    if(!issubstr(agent.agent_type, "dawg")) {
      if(agent.stealth_enabled) {
        agent setstealthstate("combat");
      }
    }

    if(distance2d(self.origin, var_8b47817530a74089.origin) <= 1000) {
      var_e4961505078ce01d *= 1.3;
      var_80779a41a0e9d0d5 = var_e4961505078ce01d * 1.3;
    }

    goalradius = var_e4961505078ce01d;
    var_923b1600ce40b163 = var_80779a41a0e9d0d5;
    player = function_c0e273138b06742c();
    agent.goalradius = int(goalradius);
    agent.script_goalradius = goalradius;
    agent.goalheight = var_923b1600ce40b163;
    agent.script_goalheight = var_923b1600ce40b163;
    agent function_8b4e5edcb924d49();
    var_e7687cd7f6c0c0dc = utility::getStructArray("colo_defense_ai_goal", "targetname");

    if(player) {
      agent getenemyinfo(player);

      if(distance2d(self.origin, player.origin) <= 500) {
        agent ai_behavior::function_4a3c03bb49dd5d76(utility::array_random(var_e7687cd7f6c0c0dc).origin, var_e4961505078ce01d, 0);
      } else {
        dist = distance2d(self.origin, player.origin);

        if(dist >= 4096) {
          agent ai_behavior::function_4a3c03bb49dd5d76(utility::array_random(var_e7687cd7f6c0c0dc).origin, var_e4961505078ce01d, 0);
        } else {
          agent ai_behavior::function_4a3c03bb49dd5d76(getclosestpointonnavmesh(player.origin), var_e4961505078ce01d, 0);
        }
      }
    } else {
      agent ai_behavior::function_4a3c03bb49dd5d76(utility::array_random(var_e7687cd7f6c0c0dc).origin, var_e4961505078ce01d, 0);
    }

    wait 3;
  }
}

function function_90acb293460f5584(data) {
  vehicle = self;

  if(!isDefined(vehicle.classname_mp) || !isDefined(data.objweapon.basename)) {
    return data.damage;
  }

  if(vehicle.classname_mp == "veh_sat_mil_vtol_ob_infil" && data.objweapon.basename == "sat_remote_robot_arm_gun_mp") {
    data.damage += 40;
  }

  return data.damage;
}

function function_c0e273138b06742c() {
  activitystruct = function_28890aa04eb7564();
  var_e7687cd7f6c0c0dc = utility::getStructArray("colo_defense_ai_goal", "targetname");

  if(isDefined(activitystruct.playerparticipants)) {
    return sortbydistance(activitystruct.playerparticipants, var_e7687cd7f6c0c0dc[0].origin)[0];
  }
}

function function_ebaa67bb90b9d359(requestid, squaddata) {
  utility::flag_set("flag_colosseum_defend_enemies_spawned" + requestid + squaddata.var_8fe65b23a5b0f090.sessionsquadid);
}

function function_4157852ee682139c(requestid, userdata, wavenumber) {
  return true;
}

function function_6bd522d66d806f06(requestid, userdata, var_ed6db8a39c3296d8) {
  utility::flag_set("colosseum_defense_wave_killed" + requestid);
}

function function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);

  if(!var_64bb57aa2d6e8b35.players.size) {
    var_8fe65b23a5b0f090 notify(#"hash_70db2fae739a03df");
  }

  return var_64bb57aa2d6e8b35.players;
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_1b10585c0a2c7dc6(activity, variant) {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance waittill(#"instance_destroyed");
  wait 1;

  if(isDefined(level.var_813e53419af3da75)) {
    logstring("[AquaVirus] - restarting activity from level.aqua_virus_info");
    level namespace_f072bc6489450c19::function_d65108bd52726c7c(level.var_813e53419af3da75);
    return;
  }

  logstring("[AquaVirus] - FAILED to find level.aqua_virus_info");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  logstring("[AquaVirus] DESTROYING ACTIVITY ");

  if(activity_instance.var_d5778468af2e8b6c) {
    activity_instance.var_d5778468af2e8b6c freescriptable();
    activity_instance.var_d5778468af2e8b6c = undefined;
  }

  logstring("[AquaVirus] Cleaning up Squad Structs for Activity ");
  activity_instance.var_5ac2b33a07d16f6a = [];

  if(level.var_a6760aca843741a7) {
    level ob_story_mission_utils::function_356faab252b1720a(level.var_a6760aca843741a7);
    level.var_a6760aca843741a7 = undefined;
  }

  function_a25acb62ddab20e2("aqua_encounter", 0);
  setdvarifuninitialized(@ "hash_f9fb0f40bb53d30d", 0);
  activity_instance endon(#"instance_destroyed");
}

function function_cb3c402b71a62d43() {
  return (0, 0, 0);
}

function function_470b4f0cecef4cf4(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  logstring("[AquaVirus] PLAYER joined ACTIVITY - Virus Upload");
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  logstring("[AquaVirus] PLAYER left ACTIVITY - Virus Upload");
  activity_instance = self;

  if(!activity_instance.playerparticipants.size) {
    level notify(#"hash_8ea2d5813fbf0735");
    var_75d3eeb9e68d8545 = activity_instance.var_5ac2b33a07d16f6a;

    foreach(var_cd7e11dc688992d4 in var_75d3eeb9e68d8545) {
      logstring("[AquaVirus] Cleaning up Squad Struct in player_left_activity(..) for " + var_cd7e11dc688992d4.squad_leader.name);
      var_cd7e11dc688992d4 notify(#"completed");
    }

    activity_instance.var_5ac2b33a07d16f6a = [];

    if(activity_instance_common::getactivitystate(activity_instance) == "Active") {
      activity_instance_common::endactivity(activity_instance, 0);
    }
  }
}

function function_28890aa04eb7564() {
  return level.var_96462728cc38d238;
}

function function_824f1759ae19838a() {
  activity = function_28890aa04eb7564();
  var_75d3eeb9e68d8545 = activity.var_5ac2b33a07d16f6a;
  var_f68d1141ea1c4af2 = [];

  foreach(var_cd7e11dc688992d4 in var_75d3eeb9e68d8545) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
    var_f68d1141ea1c4af2[var_f68d1141ea1c4af2.size] = var_64bb57aa2d6e8b35;
  }

  return var_f68d1141ea1c4af2;
}

function function_33e0c4bb5e08c704(var_8fe65b23a5b0f090) {
  level endon(#"game_ended");
  utility::flag_wait("post_tablet_conversation_done");
  var_c9dbc79084727092 = var_8fe65b23a5b0f090.players;
  overlord::playconversation("aqua_intro_kagan_conversation", var_c9dbc79084727092);
}

function function_d788d1f736f77059(var_8fe65b23a5b0f090) {
  if(level.var_a65fd7a07a374921) {
    return;
  }

  var_c9dbc79084727092 = var_8fe65b23a5b0f090.players;
  level.var_a65fd7a07a374921 = 1;
  overlord::playconversation("aqua_reach_sam_site_area_convo", var_c9dbc79084727092);
}

function function_be702266b5df011b(var_c9dbc79084727092) {
  overlord::playconversation("aqua_interact_computer_wave_defend_begin_convo", var_c9dbc79084727092);
}

function function_528cadacad738ebd(var_8fe65b23a5b0f090) {
  var_c9dbc79084727092 = var_8fe65b23a5b0f090.players;
  overlord::playconversation("aqua_sam_launcher_post_defend_convo", var_c9dbc79084727092);
}

function function_48e3efb3ea4dbc32(activity_instance, var_e50d0aed2048476b) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!isDefined(activity_instance)) {
    activity_instance = level.var_96462728cc38d238;
  }

  activity_instance utility::waittill_any("activity_ended", "instance_destroyed");

  if(isent(self) && !var_e50d0aed2048476b) {
    activity_instance namespace_10644456bd81b45c::function_360d7e0860217cf4(self);
  }

  if(isent(self)) {
    self delete();
    return;
  }

  if(self isscriptableinstance()) {
    self freescriptable();
  }
}