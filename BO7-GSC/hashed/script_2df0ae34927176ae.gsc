/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2df0ae34927176ae.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using script_17ecb46df92fab1;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1b56c93663a131b8;
#using script_2399696a9d953451;
#using scripts\mp\interaction.gsc;
#using script_29f10005ee7ec78c;
#using script_2ac9beb1e2a3768f;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\mp\ob\systems\ob_locksandkeys.gsc;
#using script_315aa86810d944c;
#using script_33603468db56cdce;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3edd59d0d3fc3262;
#using script_48f5e14d6e16ff6;
#using script_59f396d64c2b4347;
#using script_5fc1b76d5342bc8c;
#using script_61b40095fd0502f0;
#using script_636bd827a012af12;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_7e49e414c2648d6f;
#using script_7eec43ec23035126;
#using script_96d3ed6f46e10f4;
#using script_d4343cc8d54c793;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\chyron;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\objective_marker_bundle_helper;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_f31776cecbd542c8;

function private autoexec __init__system__() {
  system::register(#"hash_d72cf2a56e2971d1", undefined, &function_196c93bfff8c2437, undefined);
}

function private function_196c93bfff8c2437() {
  level._effect["sag_boss_sniper_laser"] = loadfxasset("vfx_sat_ob_sag_prya_red_laser_beam");
  level._effect["sag_boss_sniper_trail"] = loadfxasset("vfx_sat_ob_sag_prya_tracer_largebolt_w");
  level._effect["sag_boss_sniper_glint"] = loadfxasset("vfx_sat_sag_boss_sniper_glint");
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(!var_bee88dc45b24de19.var_49178f6e5c220274) {
    return;
  }

  if(getdvarint(@ "hash_de02dc15c4554e0e", 0)) {
    return;
  }

  level.var_2d8511c2818cdd93 = [];
  level.var_9ff6ee3074298a7 = [];

  if(!isDefined(level.var_bb304e3db12ec3c7)) {
    level.var_bb304e3db12ec3c7 = [];
  }

  level callback::add(#"hash_cc06eb1d45f33a0c", &onplayerjoinsquad);
  level callback::add(#"player_disconnect", &function_7d01d9bdc1a809c5);
  level callback::add(#"hash_cef9136f9b434dc1", &function_7d01d9bdc1a809c5);
  level.var_7244c9b844ee8842 = [];
  utility::registersharedfunc(#"hash_ffee3e5d5e51da13", #"hash_b5deae02f491843f", &ob_story_mission_utils::function_97fcb77435f4ba9b, 1);
  thread function_b358163be4dcc93b();
  thread function_abbe6eab99c995d1();
  thread function_b82d1fbbea8afad7();
}

function function_b82d1fbbea8afad7() {
  level endon(#"game_ended");
  utility::flag_wait("sag_cs_init_complete");
  var_b05eb757e15ed0e8 = ["respawn_points_van", "respawn_points_art_warehouse", "respawn_points_heliport", "respawn_points_restricted", "respawn_points_electric", "respawn_points_ruins", "respawn_points_ruins_2", "respawn_points_stronghold"];
  level.var_6209aa2f9c5149e4 = [];

  foreach(t in var_b05eb757e15ed0e8) {
    level.var_6209aa2f9c5149e4[t] = utility::getStructArray(t, "targetname");
  }
}

function function_9010e6ae67c72f52(var_cd7e11dc688992d4, var_308733e8f18f6ecf, var_62e46f7d044c1a4f) {
  if(isDefined(var_308733e8f18f6ecf)) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
    var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09(var_308733e8f18f6ecf), var_62e46f7d044c1a4f);
    return;
  }

  respawnpoints = "";

  switch (var_cd7e11dc688992d4.var_ee4dff6c24f787f8) {
    case 0:
      if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 0) {
        respawnpoints = "art_warehouse";
        var_62e46f7d044c1a4f = 0.35;
      } else if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 1) {
        respawnpoints = "heliport";
        var_62e46f7d044c1a4f = 0.6;
      }

      break;
    case 1:
      if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 0) {
        respawnpoints = "restricted";
        var_62e46f7d044c1a4f = 0.35;
      } else if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 1) {
        respawnpoints = "electric";
        var_62e46f7d044c1a4f = 0.6;
      }

      break;
    case 2:
      if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 0) {
        respawnpoints = "ruins";
        var_62e46f7d044c1a4f = 0.35;
      } else if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 1) {
        respawnpoints = "ruins_2";
        var_62e46f7d044c1a4f = 0.6;
      }

      break;
  }

  if(respawnpoints != "") {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
    var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09(respawnpoints), var_62e46f7d044c1a4f);
  }
}

function function_2e4c5c12fbdf9e09(targetname) {
  prefix = "respawn_points_";
  return level.var_6209aa2f9c5149e4[prefix + targetname];
}

function function_b358163be4dcc93b() {
  for(structs = utility::getStructArray("boss_teleport_art_warehouse"); !structs.size; structs = utility::getStructArray("boss_teleport_art_warehouse")) {
    wait 0.5;
  }

  utility::flag_set("sag_cs_init_complete");
}

function function_abbe6eab99c995d1() {
  utility::flag_wait("sag_cs_init_complete");
  function_e495dd127d00b297(["boss_teleport_art_warehouse", "boss_teleport_heliport"]);

  if(getdvarint(@ "hash_eda1a22d0e17ac1a", 1) > 0) {
    function_e495dd127d00b297(["boss_teleport_restricted_area", "boss_teleport_electric_area"]);
    function_e495dd127d00b297(["boss_teleport_strongholdhill", "boss_teleport_strongholdhill_2"]);
  }

  thread spawnScriptables();

  var_c794aeed96d42f0a = [["<dev string:x24>", &function_518eee3bd007cea9], ["<dev string:x37>", &function_462e71b64ad07c87]];

  for(var_719b80983f19b2f5 = 0; var_719b80983f19b2f5 < var_c794aeed96d42f0a.size; var_719b80983f19b2f5++) {
    devgui::function_9082edeb5db93280("<dev string:x4a>" + var_c794aeed96d42f0a[var_719b80983f19b2f5][0] + "<dev string:x5a>");

    foreach(var_61823943a2893ebc, var_650330e1a99e0dee in level.var_326b134b5d097db8) {
      for(index = 0; index < var_650330e1a99e0dee.var_da19c46d51e07ef1.size; index++) {
        params = var_719b80983f19b2f5 + "<dev string:x5c>" + var_61823943a2893ebc + "<dev string:x6b>" + index;
        devgui::function_cd4e263c1f3018ae(var_650330e1a99e0dee.var_da19c46d51e07ef1[index] + "<dev string:x6d>" + "<dev string:x6f>", params + "<dev string:x6b>" + 1, var_c794aeed96d42f0a[var_719b80983f19b2f5][1], 0);
        devgui::function_cd4e263c1f3018ae(var_650330e1a99e0dee.var_da19c46d51e07ef1[index] + "<dev string:x6d>" + "<dev string:x79>", params + "<dev string:x6b>" + 0, var_c794aeed96d42f0a[var_719b80983f19b2f5][1], 0);
      }
    }

    devgui::function_77df7fe7dd273e10();
  }

  devgui::function_9082edeb5db93280("<dev string:x85>");
  devgui::function_cd4e263c1f3018ae("<dev string:xae>", "<dev string:xb7>", &function_d160b153b5d87983, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xc5>", "<dev string:xca>", &function_d160b153b5d87983, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xd6>", "<dev string:xda>", &function_d160b153b5d87983, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xe5>", "<dev string:xe9>", &function_d160b153b5d87983, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xf4>", "<dev string:xfa>", &function_d160b153b5d87983, 1);
  devgui::function_77df7fe7dd273e10();
}

function function_d160b153b5d87983(params) {
  if(!isDefined(level.var_777b5ed7edd75e81)) {
    level.var_777b5ed7edd75e81 = [];
  }

  level.var_777b5ed7edd75e81[level.var_777b5ed7edd75e81.size] = params[0];
}

function private function_e495dd127d00b297(var_7160746cfbc44fe) {
  if(!isDefined(level.var_326b134b5d097db8)) {
    level.var_326b134b5d097db8 = [];
  }

  new_location = spawnStruct();
  new_location.var_e26932b14b792eb3 = 0;
  new_location.var_5b37ae8285315e61 = [];

  new_location.var_da19c46d51e07ef1 = var_7160746cfbc44fe;

  foreach(index, location in var_7160746cfbc44fe) {
    new_location.var_5b37ae8285315e61[index] = utility::getStructArray(location);
  }

  level.var_326b134b5d097db8[level.var_326b134b5d097db8.size] = new_location;
}

function private function_3e8c283e78134d75() {
  if(!isDefined(var_a2f06d79347ba577)) {
    var_a2f06d79347ba577 = [];
  }

  var_a2f06d79347ba577 = namespace_b5d6686c7416637::function_a315cc5d1dee425a("e_cover_sag");
  waitframe();
  function_5da3abd6d959353d();
}

function private function_5da3abd6d959353d() {
  namespace_20068dc888f24d36::function_32cfd42b1e17145d("e_covernode_sag");
}

function private function_c78eeef255b15019() {
  var_2dacb2f84d565515 = utility::getStructArray("s_sag_turret", "targetname");
  level thread namespace_b5d6686c7416637::function_fc6e58e10547459b(var_2dacb2f84d565515);
}

function private function_6548903e8b873802() {
  var_91e77627e4a7d6b4 = utility::getStructArray("s_sag_mine", "targetname");

  if(var_91e77627e4a7d6b4) {
    foreach(var_14a76cb6a80e2177 in var_91e77627e4a7d6b4) {
      var_b564d06c6abe9c09 = namespace_20068dc888f24d36::function_d12ca4c58fe5faf0();
      mine = namespace_b5d6686c7416637::function_9e645c16d9c070a7(var_14a76cb6a80e2177.origin, undefined, var_b564d06c6abe9c09, undefined, var_14a76cb6a80e2177.angles, 1);
    }
  }
}

function private function_fcbe8a08b77fb506() {
  structs = utility::getStructArray("sag_objective_location", "targetname");

  foreach(struct in structs) {
    radius = struct.radius ?? 1000;
    function_1c4c7ef874191be2("sag_objective_location", struct.origin, radius, 1);
  }
}

function private function_d6792934196f53d8() {
  var_c71ee435a07462be = utility::getStructArray("s_sag_ammocrate", "targetname");

  if(var_c71ee435a07462be) {
    foreach(var_a99ada28b9646d59 in var_c71ee435a07462be) {
      var_907a9b6ddad6e01f = spawnscriptable("military_ammo_restock_story", var_a99ada28b9646d59.origin, var_a99ada28b9646d59.angles);
      var_907a9b6ddad6e01f setscriptablepartstate("military_ammo_restock_story", "useable_on");
    }

    var_907a9b6ddad6e01f = spawnscriptable("military_ammo_restock_story", (11935.7, -28961.5, 4051.94), (0, -55, 0));
    var_907a9b6ddad6e01f setscriptablepartstate("military_ammo_restock_story", "useable_on");
  }
}

function private spawnScriptables() {
  utility::flag_wait("scriptables_ready");
  var_31fca1348e82e1a2 = function_d567da5e22061f91();
  var_31bfe7041ba1c754 = function_ade700a637f3fdae();
  level.var_bca2cec52d03f8c6 = ob_story_mission_utils::function_a3fe3162ab9f95f3(var_31fca1348e82e1a2, %"nexus_activity_joiner_sagittarius_intro", &function_c127e2c7333fb19a, #"sat_ob_sagittarius_intro", var_31bfe7041ba1c754);
  var_13996ae9917026b1 = utility::getStruct("sag_rfid_reader");

  if(var_13996ae9917026b1) {
    level.sag_rfid_reader = spawnscriptable("ob_activity_sagittarius_step_4_2_interact", var_13996ae9917026b1.origin, var_13996ae9917026b1.angles);
    level.sag_rfid_reader disableplayeruseforallplayers();
  }

  level.var_b04f91e487a091a7 = spawnscriptable("ob_activity_guild_radio_audio", (30259, 1165, 597));

  for(index = 0; index < 5; index++) {
    SERVERS = getentitylessscriptablearray("sag_servers_0" + index + 1, #targetname);

    if(SERVERS) {
      function_53664df9d6e891c4(SERVERS, "base");
    }
  }

  function_9d9ca4a498bd9b64();
  var_9e9d98047da56a59 = utility::getStructArray("sag_killstreak", "targetname");

  foreach(killstreak in var_9e9d98047da56a59) {
    if(killstreak && killstreak.script_noteworthy) {
      var_6c512a4e0254bb6a = killstreak.origin;
      var_8a249bc41ff35167 = var_6c512a4e0254bb6a[0] + "_" + var_6c512a4e0254bb6a[1] + "_" + var_6c512a4e0254bb6a[2];

      if(level.var_bb304e3db12ec3c7[var_8a249bc41ff35167]) {
        continue;
      }

      level.var_bb304e3db12ec3c7[var_8a249bc41ff35167] = 1;
      var_b305a8b22e6f6929 = "obloot_killstreak_" + killstreak.script_noteworthy;
      spawnscriptable(var_b305a8b22e6f6929, var_6c512a4e0254bb6a, killstreak.angles);
    }
  }
}

function private function_62f9c8759de7ae19(var_cd7e11dc688992d4) {
  if(!level.var_4e5b26fefe68335e) {
    level.var_4e5b26fefe68335e = spawnStruct();
    var_26ad585bf3f8d930 = getscriptbundle(%"hash_111848346800e99d");
    var_d5dea03251ea138b = utility::getStructArray("s_sag_drone");

    foreach(var_d9f255374a7007c0 in var_d5dea03251ea138b) {
      var_bfe4c4a479c00465 = region_difficulty_manager::function_e95a73996d4d3229(var_d9f255374a7007c0.origin);
      spawn_options = {
        #var_1b31c832a6f16282: 1, #respawn_on_death: 1, #spawn_angles: var_d9f255374a7007c0.angles, #difficulty_region: var_bfe4c4a479c00465, #var_2858c1d9ffae3f84: var_26ad585bf3f8d930.var_2858c1d9ffae3f84, #goal: #"surveying", #var_2e324f70088600b3: 0, #canmove: 1, #spawnpos: var_d9f255374a7007c0.origin, #enableaimassist: 1, #candamage: 1
      };
      level.var_4e5b26fefe68335e spawn_drone(var_cd7e11dc688992d4, 0, 1, spawn_options);
    }
  }
}

function private function_ade700a637f3fdae() {
  return (0, -90, 0);
}

function private function_d567da5e22061f91() {
  return (2516, -19589, 920);
}

function private onplayerjoinsquad(params) {
  player = self;

  if(getdvarint(@ "hash_5436d5235eac4401", 0)) {
    thread function_d8fee8117384959a(player);
  }

  var_a5655404f198a7ba = level.var_2d8511c2818cdd93[player.sessionsquadid];

  if(!isDefined(var_a5655404f198a7ba) || var_a5655404f198a7ba.var_5ebd07c7dc9fa2ed) {
    var_a5655404f198a7ba = {
      #var_81deeca226ce01c1: [], #var_7080aee967898ed4: 0, #var_2daa3ace3eeb3032: undefined, #var_ee4dff6c24f787f8: undefined, #sessionsquadid: player.sessionsquadid, #team: player.team, #squad_leader: player
    };
    level.var_2d8511c2818cdd93[player.sessionsquadid] = var_a5655404f198a7ba;
    thread function_fd11bbc88a7711cb(var_a5655404f198a7ba);
    thread function_4d218f5d7a697d97(var_a5655404f198a7ba, player.sessionsquadid);
  }

  foreach(var_8a52f1ad442f7d5c in level.var_dd19ba25ac528b3c) {
    namespace_1df2b87c9ee61204::function_a499824164a33b4f(var_8a52f1ad442f7d5c, [player]);
  }

  thread function_d851c0825968ae38(var_a5655404f198a7ba, player);
  player endon(#"disconnect");

  while(getbuildversion() != "SHIP") {
    player waittill(#"hash_1b6b9613636daa6a");
    var_a5655404f198a7ba notify(#"squad_left_match");
    waitframe();
    logstring("[Sagittarius] Restarting for squad ", player.sessionsquadid, " since progress was reset for ", player.name);

    if(player == (squad_utility::getsquadleader(var_a5655404f198a7ba.team, var_a5655404f198a7ba.sessionsquadid) ?? player)) {
      thread function_fd11bbc88a7711cb(var_a5655404f198a7ba);
      thread function_4d218f5d7a697d97(var_a5655404f198a7ba, player.sessionsquadid);
    }
  }
}

function private function_b3daf3fd0739bc90(var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 waittill(#"hash_a23b14930b4c0255", index);
  var_cd7e11dc688992d4.loadoutindex = index;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  var_64bb57aa2d6e8b35 utility::ent_flag_wait("squad_play_begin");

  foreach(player in var_64bb57aa2d6e8b35.players) {
    function_d626cc76cae468c1(player, index);
  }
}

function private function_d626cc76cae468c1(player, index) {
  player ob_story_mission_utils::function_3b9c5aa009cba304("classtable_sat_ob_sagittarius", index, 1);

  if(!player.var_cebe8b1aded0bdea) {
    player function_619f2b974e6c604a(300);
    thread onplayerrespawn(player);
    player.var_cebe8b1aded0bdea = 1;
  }
}

function private function_acc9ecf6cb4bb9a6(loadoutindex) {
  self endon(#"disconnect");
  utility::ent_flag_wait("squad_play_begin");
  function_d626cc76cae468c1(self, loadoutindex);
}

function private onplayerrespawn(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  while(true) {
    player waittill(#"spawned");
    player function_619f2b974e6c604a(300);
  }
}

function private function_7d01d9bdc1a809c5(params) {
  player = self;
  var_cd7e11dc688992d4 = level.var_2d8511c2818cdd93[player.sessionsquadid];
  var_754ac23f63fa61d9 = var_cd7e11dc688992d4.squad_leader == player;
  session_id = player.sessionsquadid;
  player_team = player.team;

  if(var_cd7e11dc688992d4) {
    foreach(callback in var_cd7e11dc688992d4.var_c49c67b9089a7b89) {
      profilestart();
      [[callback]](player, var_cd7e11dc688992d4);
      profilestop();
    }
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(player_team, session_id);

  if(!isDefined(var_64bb57aa2d6e8b35)) {
    level.var_7244c9b844ee8842[session_id] = undefined;
  }

  waitframe();

  if(var_cd7e11dc688992d4 && var_754ac23f63fa61d9) {
    var_f86d0051dddf69b = squad_utility::getsquadleader(player_team, session_id);

    if(var_f86d0051dddf69b) {
      var_cd7e11dc688992d4.squad_leader = var_f86d0051dddf69b;
      return;
    }

    logstring("[Sagittarius] Resetting for squad ", session_id, " since all players left the match.");
    function_eee59895c53d92a0(var_cd7e11dc688992d4);
    var_cd7e11dc688992d4 notify(#"squad_left_match");
    function_216f10c03bf30fc9(var_cd7e11dc688992d4, session_id);
  }
}

function private function_4d218f5d7a697d97(var_cd7e11dc688992d4, sessionsquadid) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 waittill(#"completed");
  function_216f10c03bf30fc9(var_cd7e11dc688992d4, sessionsquadid);
}

function private function_216f10c03bf30fc9(var_cd7e11dc688992d4, sessionsquadid) {
  function_e2116fc30acb3d6f(var_cd7e11dc688992d4);

  if(var_cd7e11dc688992d4.var_e7665325aece18e8) {
    function_53664df9d6e891c4(var_cd7e11dc688992d4.var_e7665325aece18e8, "base");
    var_cd7e11dc688992d4.var_e7665325aece18e8 = undefined;
  }

  foreach(circle in var_cd7e11dc688992d4.var_3ec4323872aed0ef) {
    circle delete();
  }

  foreach(interact in var_cd7e11dc688992d4.interacts) {
    interact delete();
  }

  if(var_cd7e11dc688992d4.var_7aa9afa172654d67.trigger) {
    var_cd7e11dc688992d4.var_7aa9afa172654d67.trigger delete();
  }

  var_cd7e11dc688992d4 ob_story_mission_utils::function_db37c902cddcf209();
  level.var_2d8511c2818cdd93[sessionsquadid] = undefined;
  level.var_9ff6ee3074298a7 = arrayremove(level.var_9ff6ee3074298a7, sessionsquadid);
}

function private function_fd11bbc88a7711cb(var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  function_a25acb62ddab20e2("sag_encounter", 1);
  function_3e8c283e78134d75();
  function_c78eeef255b15019();
  function_6548903e8b873802();
  function_fcbe8a08b77fb506();
  function_d6792934196f53d8();
  function_62f9c8759de7ae19(var_cd7e11dc688992d4);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  var_64bb57aa2d6e8b35 utility::ent_flag_wait("squad_play_begin");
  var_64bb57aa2d6e8b35 childthread function_ac64a73f18550c80(var_cd7e11dc688992d4);
  childthread function_b3daf3fd0739bc90(var_cd7e11dc688992d4);
  childthread function_fa499a401ca76ab5(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  childthread function_7d3a12996186d112(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  childthread sagittarius_stronghold(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  childthread function_e375dee6bcab318e(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
}

function private function_d7be3a8633d69a3b(var_cd7e11dc688992d4) {
  level endon(#"game_ended");
  var_fd1181cb41f2b250 = ["MERC_CAMP_Q4_HELIPORT_01", "MERC_CAMP_Q4_EPIC_BRIDGE", "MERC_CAMP_Q4_FLATS_01", "ROADSIDE_ASSISTANCE_heliport_west_01", "ROADSIDE_ASSISTANCE_antenna_north_01"];
  utility::flag_wait("activity_nexus_init_complete");
  var_cd7e11dc688992d4 utility::ent_flag_wait("mission_activated");
  var_1a8e13a5f7fcac80 = activity_common::function_394486cf35d84dc8();

  foreach(instance in var_1a8e13a5f7fcac80) {
    if(!instance) {
      continue;
    }

    instance.var_e2fbbbbf65e236fe = 1;
    variant_tag = instance.varianttag;

    if(arraycontains(var_fd1181cb41f2b250, variant_tag)) {
      var_ea54c0ab42a167ca = activity_instance_common::function_776ee11e7acc64a5(instance);
      nearby_players = getplayersinradius(var_ea54c0ab42a167ca, 5000);

      if(nearby_players.size > 0) {
        var_fd1181cb41f2b250 = arrayremove(var_fd1181cb41f2b250, variant_tag);
        continue;
      }

      instance.var_92ac5b0ebd14fc08 = 100;
      activity_state = instance.state;

      switch (activity_state) {
        case #"hash_52776813dae194d3":
          activity_instance_common::function_852865f5a195559f(instance);
        case #"hash_d9fe739ef1ff5d6f":
          var_fd1181cb41f2b250 = arrayremove(var_fd1181cb41f2b250, variant_tag);
          function_e5e240f74adf7d03(instance);
          break;
        default:
          activity_instance_common::function_9aeeabe50fc9cc3e(instance);
          break;
      }
    }
  }

  waitframe();

  foreach(variant in var_fd1181cb41f2b250) {
    var_f9e4b4b0e9f9b7c9 = namespace_9085ae059032a84f::getactivitydefinition(variant);

    if(isDefined(var_f9e4b4b0e9f9b7c9)) {
      var_9328138adbe9807b = namespace_9085ae059032a84f::function_9129cd8075c85c09(var_f9e4b4b0e9f9b7c9);
      activity_type = var_9328138adbe9807b.activitytype;
      new_instance = namespace_20068dc888f24d36::function_fe0fd74238abb635(activity_type, variant, "Activity");

      if(new_instance) {
        new_instance.var_e2fbbbbf65e236fe = 1;
        new_instance.var_92ac5b0ebd14fc08 = 100;
      }
    }
  }
}

function private function_e5e240f74adf7d03(activity_instance) {
  var_f9e4b4b0e9f9b7c9 = namespace_9085ae059032a84f::getactivitydefinition(activity_instance.varianttag);
  var_9328138adbe9807b = namespace_9085ae059032a84f::function_9129cd8075c85c09(var_f9e4b4b0e9f9b7c9);
  activity_type = var_9328138adbe9807b.activitytype;

  if(activity_type == "REV_OB_MERC_CAMP") {
    activity_instance thread namespace_a3061e69625629c5::function_6092d36d6b04c071();
  }
}

function private function_9d9ca4a498bd9b64() {
  var_90336f79cc5a8f52 = [["minor_ability_case_aqueduct", "super_mega_jump", undefined, #"tactical"], ["minor_ability_case_warehouse", "super_mega_jump", "super_grappling_hook_sm", #"tactical"], ["minor_ability_case_police", "super_mega_jump", "super_grappling_hook_sm", #"tactical"], ["major_ability_case_bunker", "super_vision_pulse", "super_survival_life_drain", #"default"]];
  level.var_dd19ba25ac528b3c = [];

  foreach(data in var_90336f79cc5a8f52) {
    var_6b8e3f024113f49e = data[0];
    var_465fe7c1010084da = data[1];
    var_465fe6c1010082a7 = data[2];
    slot = data[3];
    struct = utility::getStruct(var_6b8e3f024113f49e, "targetname");

    if(struct) {
      var_78e3fae7e2aae229 = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, var_465fe7c1010084da, var_465fe6c1010082a7, slot, struct.angles);
      namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(var_78e3fae7e2aae229);
      level.var_dd19ba25ac528b3c[level.var_dd19ba25ac528b3c.size] = var_78e3fae7e2aae229;
    }
  }

  var_23a67658150da977 = ["sag_aqueduct_supply", "sag_bunker_supply_1", "sag_bunker_supply_2", "sag_boss_supply"];

  foreach(targetname in var_23a67658150da977) {
    namespace_299913de46d0a77::function_e6799e9a19df2365(targetname);
  }
}

function private function_fa499a401ca76ab5(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  level.var_b04f91e487a091a7 setscriptablepartstate("Radio", "on");
  childthread function_f5ac4f96ca33b9b8(var_cd7e11dc688992d4);
  var_cd7e11dc688992d4 namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"sag_intro");
  var_cd7e11dc688992d4 notify(#"hash_a23b14930b4c0255", 0);
  logstring("[Sagittarius] started for squad: " + var_cd7e11dc688992d4.sessionsquadid);
  var_cd7e11dc688992d4 utility::ent_flag_set("mission_activated");
  level.var_7244c9b844ee8842[var_cd7e11dc688992d4.sessionsquadid] = 1;
  level childthread function_d7be3a8633d69a3b(var_cd7e11dc688992d4);
  var_64bb57aa2d6e8b35 utility::ent_flag_wait("squad_play_begin");
  level thread function_cddb50034003950e(var_cd7e11dc688992d4);
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_sag_intro_flyby", {
    #var_85d59f1ffafd1405: 3, #timeout: 26, #countdown: 0, #squad: var_64bb57aa2d6e8b35
  });
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_sag_territory_load", {
    #var_9f4f6422bf3c04b4: 3, #timeout: 47, #var_f30dcea9829795ca: 1, #countdown: 0, #squad: var_64bb57aa2d6e8b35
  });
  var_cd7e11dc688992d4 notify(#"hash_7d6be3f9bac06483");
  childthread function_cdfe39187377b8f3(var_cd7e11dc688992d4);
  utility::flag_wait("ob_infil_completed");
  var_cd7e11dc688992d4.squad_leader chyron::function_a6d314bf326b0e52("sag_intro");
  overlord::playconversation("completed_the_scan_comms", var_64bb57aa2d6e8b35.players, 3);
  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"sag_intro");

  iprintlnbold("<dev string:x107>");
}

function private function_f5ac4f96ca33b9b8(var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 notify(#"hash_710ef62fa3034b91");
  var_cd7e11dc688992d4 endon(#"hash_710ef62fa3034b91");
  var_6ecc2578353aa55f = [["dx_wc_wsag_sspe_guig_howfarwestaretheysea", 5], ["dx_wc_wsag_sspe_gui6_stadiumithinklittlep", 5], ["dx_wc_wsag_sspe_guig_howfareast", 5], ["dx_wc_wsag_sspe_gui6_almosttothecolosseum", 5], ["dx_wc_wsag_sspe_guig_almostiaskedyourcrew", 5], ["dx_wc_wsag_sspe_gui6_weturnedeverystonetw", 5], ["dx_wc_wsag_sspe_guig_notheyregettingintel", 10]];

  for(index = 0; index < var_6ecc2578353aa55f.size; index++) {
    sound_alias = var_6ecc2578353aa55f[index][0];
    var_d39c92eb5ec4af0c = var_6ecc2578353aa55f[index][1];
    var_acab06e414f9e16f = lookupsoundlength(sound_alias) / 1000;
    var_6ecc2578353aa55f[index][1] = var_acab06e414f9e16f + var_d39c92eb5ec4af0c;
  }

  while(var_6ecc2578353aa55f.size > 0) {
    for(index = 0; index < var_6ecc2578353aa55f.size; index++) {
      sound_alias = var_6ecc2578353aa55f[index][0];
      wait_time = var_6ecc2578353aa55f[index][1];
      snd::play(sound_alias, (30259, 1165, 597));
      wait wait_time;
    }
  }
}

function private function_7d3a12996186d112(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  var_cd7e11dc688992d4 namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"sag_mini_boss");
  var_cd7e11dc688992d4 notify(#"hash_a23b14930b4c0255", 0);

  if(getdvarint(@ "hash_377c5b80178d41f1", 0) < 1) {
    function_9978d07cf786e146(var_cd7e11dc688992d4, %"hash_839eefce8262622", var_64bb57aa2d6e8b35.players);
    var_caa4b9722e6077c6 = (30259, 1165, 597);
    var_f129ebee5ddf9226 = function_123f3470d175c518(var_cd7e11dc688992d4, var_caa4b9722e6077c6, 2200, 1);
    childthread function_ea8bd1192690d3e4(var_f129ebee5ddf9226, var_caa4b9722e6077c6, 2200, 2, var_64bb57aa2d6e8b35);
    childthread function_2a6ba541e258c5(var_cd7e11dc688992d4, getgroundposition(var_f129ebee5ddf9226.origin, 32, 9999), 2200, "investigation_waypoint_reached", "sagittarius_van_circle");
    var_cd7e11dc688992d4 utility::ent_flag_wait("investigation_waypoint_reached");
    thread overlord::playconversation("radio_signal_acquired", var_64bb57aa2d6e8b35.players, undefined, 0);
    var_f129ebee5ddf9226 utility::ent_flag_wait("circle_objective_shrinking_completed");
    var_f129ebee5ddf9226 delete();
    function_9978d07cf786e146(var_cd7e11dc688992d4, %"hash_6790ebea0334544c", var_64bb57aa2d6e8b35.players);
    childthread namespace_bbbb94f0356653a2::function_f19b17747f2036c4(["nag_check_van"], 25, 45, "mini_van_checked", var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
    interact = function_d7b144a0cdbd7cba(var_cd7e11dc688992d4, (30281, 1149, 604), undefined, "duration_short", undefined, "sagittarius_van_handle", undefined, &"sat_ob_activities/contract_sag_find_mini_van_title");
    interact waittill(#"hash_a34ee4e23f5acc6d", player);
    var_cd7e11dc688992d4 notify(#"mini_van_checked");
    var_726e61c62699d639 = "van_regroup_" + var_cd7e11dc688992d4.sessionsquadid;
    var_673fca035832e068 = "boss_cinematic_completed_" + var_cd7e11dc688992d4.sessionsquadid;
    var_2a967179b9d0ed94 = utility::getStructArray("sag_boss_intro_teleport", "script_noteworthy");
    var_64bb57aa2d6e8b35 thread coop::function_dd1f5272db910886("sat_priya_intro", {
      #timeout: 22, #triggerradius: 450, #flag: var_673fca035832e068, #var_cf3cd026b466658c: var_726e61c62699d639, #Initiator: player, #structs: var_2a967179b9d0ed94, #squad: var_64bb57aa2d6e8b35
    });
    level utility::flag_wait(var_726e61c62699d639);
    level utility::flag_clear(var_726e61c62699d639);

    if(coop::function_7ca3c7aac4a3136b()) {
      wait 1;
    }

    var_7983f7594fdea1a3 = getscriptablearray("sag_van", #targetname);

    if(var_7983f7594fdea1a3 && var_7983f7594fdea1a3[0]) {
      var_7983f7594fdea1a3[0] setscriptablepartstate("sag_miniboss", "intro", 0);
    }

    level.var_b04f91e487a091a7 setscriptablepartstate("Radio", "off");
    var_cd7e11dc688992d4 notify(#"hash_710ef62fa3034b91");
    level utility::flag_wait(var_673fca035832e068);
    var_cd7e11dc688992d4 notify(#"hash_62cef73c0e699b02");
    level utility::flag_clear(var_673fca035832e068);
  } else {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      player setOrigin((30518, -2810, 2072));
    }
  }

  childthread function_d4f28d31ebf81234(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  function_9010e6ae67c72f52(var_cd7e11dc688992d4, "van", 0.1);
  var_cd7e11dc688992d4 waittill(#"boss_fight_completed", var_9b64ae01e09cb77e, var_8167e4fa5f224714, var_b86d25df2794fab8);
  overlord::playevent("target_down_check_here", var_64bb57aa2d6e8b35.players);
  waitframe();
  function_9978d07cf786e146(var_cd7e11dc688992d4, %"hash_776e2a9d2adea2f9", var_64bb57aa2d6e8b35.players);
  var_b3eefe3fc356ae8f = var_cd7e11dc688992d4.var_2daa3ace3eeb3032[var_cd7e11dc688992d4.var_7080aee967898ed4];
  var_c84762217e66eb66 = function_d7b144a0cdbd7cba(var_cd7e11dc688992d4, var_9b64ae01e09cb77e + (0, 0, 10), &function_bf7c758810629180, undefined, var_cd7e11dc688992d4, var_b3eefe3fc356ae8f, undefined, &"sat_ob_activities/contract_sag_acquire");
  childthread namespace_bbbb94f0356653a2::function_f19b17747f2036c4(["nag_keycard_1"], 30, 45, "keycard_acquired", var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  var_cd7e11dc688992d4 waittill(#"keycard_acquired", var_68bcf8593916a255);

  if(level.var_7244c9b844ee8842.size < getdvarint(@ "hash_8bfed2d2a7cb81ca", 1) && getdvarint(@ "hash_9cb2755bbb6da0b2", 0)) {
    var_64bb57aa2d6e8b35.players[0] function_679f8fb01354adca();
  }

  var_ded7ff199463ff30 = {
    #angles: var_68bcf8593916a255.angles, #origin: var_68bcf8593916a255.origin
  };
  var_ded7ff199463ff30 scene::play([var_68bcf8593916a255], undefined, "sat_mp_ob_sag_priya_grab");
  function_ee08a4456c7b5cc7(var_cd7e11dc688992d4.var_261e6593c1f614bf, var_cd7e11dc688992d4.var_261e6593c1f614bf.maxprogress, var_64bb57aa2d6e8b35.players);
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(var_b3eefe3fc356ae8f, {
    #squad: var_cd7e11dc688992d4.sessionsquadid, #team: var_cd7e11dc688992d4.team
  });

  if(var_b86d25df2794fab8) {
    thread function_a569be9d8f86df34(var_b86d25df2794fab8, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4);
  }

  overlord::playconversation("karma_we_have_the_access", var_64bb57aa2d6e8b35.players);
  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"sag_mini_boss");

  iprintlnbold("<dev string:x124>");
}

function private function_78c6ac552f42784a() {
  var_8bd7d1fb1102f957 = ai_spawn_director::function_80502e55e6a8229a("sag_aqueduct_ambush_encounter_volume");

  if(isDefined(var_8bd7d1fb1102f957) && function_9b649316adcccbaa(var_8bd7d1fb1102f957).status == 1) {
    function_ef57f478f96b050c(var_8bd7d1fb1102f957, 1);
    ai_spawn_director::function_71b3c575c1426546(var_8bd7d1fb1102f957, &function_cbec0ead63fa35c2);

    iprintlnbold("<dev string:x145>");
  }
}

function private function_cbec0ead63fa35c2(var_38d93398304edde1, var_cd7e11dc688992d4, agent, data) {
  level endon(#"game_ended");
  level endon(#"hash_bc6d9607586e5000");

  if(!isDefined(level.var_7bf9fb25c9ec683c)) {
    level.var_7bf9fb25c9ec683c = [];
  }

  level.var_7bf9fb25c9ec683c[level.var_7bf9fb25c9ec683c.size] = agent;
  agent waittill(#"death");
  level.var_7bf9fb25c9ec683c = arrayremove(level.var_7bf9fb25c9ec683c, agent);

  if(level.var_7bf9fb25c9ec683c.size == 0) {
    level.var_7bf9fb25c9ec683c = undefined;
  }
}

function private function_91c26ad4d7863519(var_cd7e11dc688992d4, var_7578edfd00d6425) {
  level endon(#"game_ended");
  var_cd7e11dc688992d4 utility::waittill_any("hologram_scanned", "completed", "squad_left_match");

  while(true) {
    var_e07e60bea607d138 = 1;

    foreach(player in level.players) {
      if(distance2dsquared(player.origin, var_7578edfd00d6425) < squared(5500)) {
        var_e07e60bea607d138 = 0;
        break;
      }
    }

    if(var_e07e60bea607d138 && level.var_7bf9fb25c9ec683c) {
      level notify(#"hash_bc6d9607586e5000");

      foreach(agent in level.var_7bf9fb25c9ec683c) {
        agent agent_utils::despawnagent();
      }

      level.var_7bf9fb25c9ec683c = undefined;
      break;
    }

    waitframe();
  }
}

function private function_95f09ebc94a546f0(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 endon(#"boss_fight_completed");

  if(!var_cd7e11dc688992d4.var_84c97fb73f83bff6) {
    function_9978d07cf786e146(var_cd7e11dc688992d4, %"hash_5dc57043d73af52e", var_64bb57aa2d6e8b35.players);
  }

  while(true) {
    var_cd7e11dc688992d4 waittill(#"hash_125fb82cce5e15d8");

    if(!var_cd7e11dc688992d4.var_84c97fb73f83bff6) {
      var_cd7e11dc688992d4 waittill(#"hash_50261f923e46d3ed");
      var_cd7e11dc688992d4.var_84c97fb73f83bff6 = 1;

      foreach(player in var_64bb57aa2d6e8b35.players) {
        player utility::callsharedfunc(#"hint", #"add_simple", "hint_scan_decoy", &"sat_ob/hint_scan_echo_unit", 10);
      }
    }

    function_9978d07cf786e146(var_cd7e11dc688992d4, %"hash_359b184eb497d993", var_64bb57aa2d6e8b35.players);
  }
}

function private function_4ee9fda79308b959(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 endon(#"boss_fight_completed");

  while(true) {
    var_cd7e11dc688992d4 waittill(#"hologram_scanned");
    function_9978d07cf786e146(var_cd7e11dc688992d4, %"hash_5dc57043d73af52e", var_64bb57aa2d6e8b35.players);
  }
}

function private function_cf7c095da17079a5(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 endon(#"boss_fight_completed");

  while(true) {
    var_cd7e11dc688992d4 waittill(#"hash_d4fba3b9f235547a");
    wait 0.5;
    utility::callsharedfunc(#"hash_ee55a1b530df94ee", #"hash_da32d345fbc532ff", "medium", 3, undefined, var_64bb57aa2d6e8b35.players, undefined, undefined, 0);
  }
}

function private function_bf7c758810629180(player, var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 notify(#"keycard_acquired", player);
}

function private function_d4f28d31ebf81234(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_c2d8c70c9e8914f6 = undefined;
  var_36fdc13ba4992ae2 = [["sagittarius_aqueduct_hologram_0", "sagittarius_boss_circle_1_path_0", "sagittarius_boss_decoy_1_path_0", "sagittarius_boss_circle_2_path_0", "sagittarius_boss_body_path_0"], ["sagittarius_aqueduct_hologram_1", "sagittarius_boss_circle_1_path_1", "sagittarius_boss_decoy_1_path_1", "sagittarius_boss_circle_2_path_1", "sagittarius_boss_body_path_1"]];

  do {
    var_326b134b5d097db8 = level.var_326b134b5d097db8;
    var_c68c3e402c24de7e = getdvarint(@ "hash_b9a02dde6ac1cea3", 0);
    var_c68c3e402c24de7e = clampint(var_c68c3e402c24de7e, 0, var_326b134b5d097db8.size);
    var_7be5daf70c807d51 = var_c68c3e402c24de7e != 0;

    if(var_c68c3e402c24de7e) {
      var_8cfd1764035d20ed = var_326b134b5d097db8[var_c68c3e402c24de7e];

      if(!var_8cfd1764035d20ed.var_e26932b14b792eb3) {
        var_8cfd1764035d20ed.var_e26932b14b792eb3 = 1;
        var_c2d8c70c9e8914f6 = var_8cfd1764035d20ed.var_5b37ae8285315e61;
        var_cd7e11dc688992d4.var_ee4dff6c24f787f8 = var_c68c3e402c24de7e;
        var_cd7e11dc688992d4.var_2daa3ace3eeb3032 = var_36fdc13ba4992ae2[var_cd7e11dc688992d4.var_ee4dff6c24f787f8];
      }
    } else {
      for(index = 0; index < var_326b134b5d097db8.size; index++) {
        var_8cfd1764035d20ed = var_326b134b5d097db8[index];

        if(!var_8cfd1764035d20ed.var_e26932b14b792eb3) {
          var_8cfd1764035d20ed.var_e26932b14b792eb3 = 1;
          var_c2d8c70c9e8914f6 = var_8cfd1764035d20ed.var_5b37ae8285315e61;
          var_cd7e11dc688992d4.var_ee4dff6c24f787f8 = index;
          var_cd7e11dc688992d4.var_2daa3ace3eeb3032 = var_36fdc13ba4992ae2[var_cd7e11dc688992d4.var_ee4dff6c24f787f8];
          break;
        }
      }
    }

    if(!var_c2d8c70c9e8914f6) {
      iprintlnbold("<dev string:x154>");

      overlord::playevent("priya_move_standby", var_64bb57aa2d6e8b35.players, undefined, 0, 0);
      level waittill(#"hash_445483ee5b317eb2");
    }
  }
  while(!var_c2d8c70c9e8914f6);

  childthread function_95f09ebc94a546f0(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  childthread function_4ee9fda79308b959(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  childthread function_cf7c095da17079a5(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  boss = namespace_d4ef469c9887686a::function_b20ae5703aa66fc3(var_cd7e11dc688992d4, var_c2d8c70c9e8914f6, &function_6a6f34abd0c3f9fd, &function_1dbdf4ce39f3f3e5);
  boss.allowlongdeath = 0;
  boss.deathanimmode = "nophysics";
  boss.noragdoll = 1;
  childthread namespace_bbbb94f0356653a2::function_69bfa840c2e7f264(boss, var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);

  if(!level.var_7bf9fb25c9ec683c || level.var_7bf9fb25c9ec683c.size == 0) {
    thread function_91c26ad4d7863519(var_cd7e11dc688992d4, boss.origin);
    function_78c6ac552f42784a();
  }

  boss waittill(#"death");

  if(isDefined(var_cd7e11dc688992d4.var_dde5404226c05288)) {
    var_cd7e11dc688992d4.var_dde5404226c05288 delete();
  }

  [var_3168f7303670a541, var_48a0231415b4274f] = function_a387c7ed9820a793(boss, 90);
  ob_story_mission_utils::function_eee81c6c2c7fdb3(var_64bb57aa2d6e8b35);
  overlord::playevent("armor_upgrade_1", var_64bb57aa2d6e8b35.players, 0.1, 0, 0);
  wait 2.5;
  spawnoptions = common_item::function_65c7b093a7001815(var_3168f7303670a541 + (0, 0, 10), var_48a0231415b4274f);
  common_item::function_61c2c0251e742ffd(%"hash_72b17f2fec0488d3", undefined, spawnoptions);
  function_e2116fc30acb3d6f(var_cd7e11dc688992d4);
  var_b86d25df2794fab8 = boss getcorpseentity();

  if(var_b86d25df2794fab8) {
    thread function_d7cf408a687b759a(var_b86d25df2794fab8, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4);
  }

  var_cd7e11dc688992d4 notify(#"boss_fight_completed", var_3168f7303670a541, var_48a0231415b4274f, var_b86d25df2794fab8);
  namespace_d4ef469c9887686a::function_365c8f6480690c2e(var_cd7e11dc688992d4);
}

function private function_a569be9d8f86df34(var_b86d25df2794fab8, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  var_cd7e11dc688992d4 endon(#"hash_b26352c1f5202243");
  var_4ffe084f684e2a9b = 4000000;

  while(true) {
    var_aa720a8dac88830b = 1;

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(var_b86d25df2794fab8 && distancesquared(player.origin, var_b86d25df2794fab8.origin) < var_4ffe084f684e2a9b) {
        var_aa720a8dac88830b = 0;
        break;
      }
    }

    if(var_aa720a8dac88830b) {
      if(var_b86d25df2794fab8) {
        var_b86d25df2794fab8 delete();
        var_cd7e11dc688992d4 notify(#"hash_b26352c1f5202243");
      }

      break;
    }

    waitframe();
  }
}

function private function_d7cf408a687b759a(var_b86d25df2794fab8, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 endon(#"hash_b26352c1f5202243");
  var_cd7e11dc688992d4 utility::waittill_any("squad_left_match", "completed");

  if(var_b86d25df2794fab8) {
    var_b86d25df2794fab8 delete();
    var_cd7e11dc688992d4 notify(#"hash_b26352c1f5202243");
  }
}

function private function_a387c7ed9820a793(agent, var_ef81874bf9536578 = 0) {
  corpse = agent getcorpseentity();
  var_3168f7303670a541 = agent.origin;
  var_48a0231415b4274f = agent.angles;

  if(corpse) {
    [var_3168f7303670a541, var_48a0231415b4274f] = function_a05311de2625a536(agent, corpse);
    pairs = function_edc3b09be2f3f34e(var_3168f7303670a541, 25, 6);

    foreach(pair in pairs) {
      hit_ground = !trace::ray_trace_passed(pair[0] + (0, 0, 10), pair[0] - (0, 0, 10));

      if(hit_ground) {
        hit_ground = !trace::ray_trace_passed(pair[1] + (0, 0, 10), pair[1] - (0, 0, 10));
      }

      if(hit_ground) {
        var_a3adac353a533631 = vectortoangles(pair[0] - pair[1])[1] + var_ef81874bf9536578;
        var_48a0231415b4274f = (var_48a0231415b4274f[0], var_a3adac353a533631, var_48a0231415b4274f[2]);

        sphere(pair[0], 10, (1, 0, 0), 1, 300);
        sphere(pair[1], 10, (1, 0, 0), 1, 300);
        line(pair[0], pair[1], (0, 1, 0), 1, 1, 300);

        break;
      }
    }

    corpse.origin = var_3168f7303670a541;
    corpse.angles = var_48a0231415b4274f;
  }

  return [var_3168f7303670a541, var_48a0231415b4274f];
}

function private function_a05311de2625a536(agent, corpse) {
  var_48a0231415b4274f = (1, 0, 0);
  var_3168f7303670a541 = agent.origin;

  if(corpse) {
    ignore_ents = [agent, corpse];
  } else {
    ignore_ents = [agent];
  }

  trace = trace::ray_trace(agent.origin + (0, 0, 100), agent.origin - (0, 0, 10), ignore_ents);

  if(trace && trace["normal"]) {
    normal = vectorNormalize(trace["normal"]);
    down_vector = (0, 0, -1);
    dot = vectordot(down_vector, normal);
    projected = normal * dot;
    forward = vectorNormalize(down_vector - projected);

    if(forward != (0, 0, 0)) {
      right = vectorNormalize(vectorcross(forward, normal));
      angles = vectortoangles(forward);
      var_48a0231415b4274f = angles;
      var_3168f7303670a541 = trace["position"];
    }
  }

  return [var_3168f7303670a541, var_48a0231415b4274f];
}

function private function_edc3b09be2f3f34e(center_origin, radius, var_ccf8564517967d23) {
  pairs = [];
  anglestep = 3.14159 / var_ccf8564517967d23;

  for(i = 0; i < var_ccf8564517967d23; i++) {
    angle = i * anglestep;
    var_b7e4d689fa6d3323 = math::radians_to_degrees(angle);
    x1 = center_origin[0] + radius * cos(var_b7e4d689fa6d3323);
    y1 = center_origin[1] + radius * sin(var_b7e4d689fa6d3323);
    z1 = center_origin[2];
    var_6d3a5bf0c269ee2a = math::radians_to_degrees(angle + 3.14159);
    x2 = center_origin[0] + radius * cos(var_6d3a5bf0c269ee2a);
    y2 = center_origin[1] + radius * sin(var_6d3a5bf0c269ee2a);
    z2 = center_origin[2];
    pairs[pairs.size] = [(x1, y1, z1), (x2, y2, z2)];
  }

  return pairs;
}

function private function_6a6f34abd0c3f9fd(boss, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4) {
  namespace_bbbb94f0356653a2::function_860e2822ee021a99(var_64bb57aa2d6e8b35.players[0].origin, boss.origin, var_64bb57aa2d6e8b35.players);
  var_dde5404226c05288 = function_123f3470d175c518(var_cd7e11dc688992d4, boss.origin, 4000, 1);
  var_cd7e11dc688992d4.var_dde5404226c05288 = var_dde5404226c05288;
  childthread function_ea8bd1192690d3e4(var_dde5404226c05288, boss.origin, 4000, 1, var_64bb57aa2d6e8b35, 1, 1);
  var_b3eefe3fc356ae8f = var_cd7e11dc688992d4.var_2daa3ace3eeb3032[var_cd7e11dc688992d4.var_7080aee967898ed4];
  childthread function_2a6ba541e258c5(var_cd7e11dc688992d4, getgroundposition(var_dde5404226c05288.origin, 32, 9999), 4000, undefined, var_b3eefe3fc356ae8f);
  var_dde5404226c05288 utility::ent_flag_wait("circle_objective_shrinking_completed");
  var_cd7e11dc688992d4.var_7080aee967898ed4++;
  var_cd7e11dc688992d4 notify(#"hash_8b447625fbb572ca");
  thread function_e078cec4848eaf70(boss, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4);
  function_9010e6ae67c72f52(var_cd7e11dc688992d4);
  thread function_2bd21a4d8d84d98b(var_cd7e11dc688992d4, boss);
}

function private function_2bd21a4d8d84d98b(var_cd7e11dc688992d4, boss) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  boss endon(#"death");
  origin = undefined;
  radius = undefined;

  switch (var_cd7e11dc688992d4.var_ee4dff6c24f787f8) {
    case 0:
      if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 0) {
        origin = (33381, -11635, 270);
        radius = 4500;
      } else if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 1) {
        origin = (29686, -21618, 277);
        radius = 4500;
      }

      break;
    case 1:
      if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 0) {
        origin = (26757, -12449, 433);
        radius = 2800;
      } else if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 1) {
        origin = (23083, -20680, 433);
        radius = 2350;
      }

      break;
    case 2:
      if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 0) {} else if(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e == 1) {}

      break;
  }

  if(origin && radius) {
    var_cd7e11dc688992d4.var_dde5404226c05288.origin = (origin[0], origin[1], radius);
    var_cd7e11dc688992d4 waittill(#"hash_125fb82cce5e15d8");
    var_cd7e11dc688992d4.var_dde5404226c05288 delete();
    var_cd7e11dc688992d4.var_dde5404226c05288 = undefined;
  }
}

function private function_1dbdf4ce39f3f3e5(origin, radius, var_cd7e11dc688992d4) {
  var_3e4da7c023d3368e = (0, 0, 80);
  var_b3eefe3fc356ae8f = var_cd7e11dc688992d4.var_2daa3ace3eeb3032[var_cd7e11dc688992d4.var_7080aee967898ed4];
  function_2a6ba541e258c5(var_cd7e11dc688992d4, origin + var_3e4da7c023d3368e, radius, undefined, var_b3eefe3fc356ae8f, "hologram_scanned");
  var_cd7e11dc688992d4.var_7080aee967898ed4++;
}

function private function_e078cec4848eaf70(boss, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  var_cd7e11dc688992d4.var_9be376218db54aba = "sat_ob_objectivemarker_boss";
  var_72b70dd668255f9e = var_cd7e11dc688992d4 ob_story_mission_utils::function_b0fb462142682571(boss, var_64bb57aa2d6e8b35.players, 150);
  objidpoolmanager::objective_set_play_intro(var_72b70dd668255f9e, 0);
  wait 5;
  var_cd7e11dc688992d4 ob_story_mission_utils::function_db37c902cddcf209(var_72b70dd668255f9e, var_64bb57aa2d6e8b35.players);
  var_cd7e11dc688992d4.var_9be376218db54aba = undefined;
}

function private function_e2116fc30acb3d6f(var_cd7e11dc688992d4) {
  if(isDefined(var_cd7e11dc688992d4.var_ee4dff6c24f787f8)) {
    level.var_326b134b5d097db8[var_cd7e11dc688992d4.var_ee4dff6c24f787f8].var_e26932b14b792eb3 = 0;
    var_cd7e11dc688992d4.var_ee4dff6c24f787f8 = undefined;
    level notify(#"hash_445483ee5b317eb2");
  }
}

function private function_36133a06b39806ef(sessionsquadid) {
  return level.var_9ff6ee3074298a7[0] == sessionsquadid;
}

function private function_3bcdfac354444f01() {
  wait 1.4;
  snd::play("dx_wc_wsag_scar_gpa1_userpriyazaveriserve", level.sag_rfid_reader.origin);
}

function private sagittarius_stronghold(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  var_cd7e11dc688992d4 namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"sag_stronghold");
  var_cd7e11dc688992d4 notify(#"hash_a23b14930b4c0255", 0);
  function_13259fcdad7a338e(var_cd7e11dc688992d4);

  if(var_64bb57aa2d6e8b35.var_a2a77a7acd2c4fdb) {
    function_8e60a026fa09af35(var_64bb57aa2d6e8b35.players[0], var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
    return;
  }

  function_9978d07cf786e146(var_cd7e11dc688992d4, %"hash_667700e097517cdf", var_64bb57aa2d6e8b35.players);
  level thread function_2a6ba541e258c5(var_cd7e11dc688992d4, (12056, -29494, 4410), 3000, "stronghold_waypoint_reached", "sagittarius_stronghold");
  overlord::playconversation("fastest_way_there", var_64bb57aa2d6e8b35.players);
  wait 8;
  overlord::playconversation("offer_stands_mason", var_64bb57aa2d6e8b35.players);
  var_cd7e11dc688992d4 utility::ent_flag_wait("stronghold_waypoint_reached");
  function_ee08a4456c7b5cc7(var_cd7e11dc688992d4.var_261e6593c1f614bf, var_cd7e11dc688992d4.var_261e6593c1f614bf.maxprogress, var_64bb57aa2d6e8b35.players);
  level.var_9ff6ee3074298a7[level.var_9ff6ee3074298a7.size] = var_cd7e11dc688992d4.sessionsquadid;

  if(function_36133a06b39806ef(var_cd7e11dc688992d4.sessionsquadid)) {
    function_38cceab373548cbc(var_cd7e11dc688992d4);
  }

  function_9010e6ae67c72f52(var_cd7e11dc688992d4, "stronghold", 0.85);
  overlord::playconversation("data_bunker_ahead", var_64bb57aa2d6e8b35.players);
  childthread function_5818be31fe9030f5(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  function_9978d07cf786e146(var_cd7e11dc688992d4, %"hash_2bb6c4820bb46f2a", var_64bb57aa2d6e8b35.players);
  interact = function_d7b144a0cdbd7cba(var_cd7e11dc688992d4, level.sag_rfid_reader.origin + (0, 0, 3), undefined, undefined, undefined, "sagittarius_stronghold_rfid", undefined, &"sat_ob_activities/contract_sag_access");
  interact waittill(#"hash_a34ee4e23f5acc6d", player);
  var_cd7e11dc688992d4 notify(#"sag_rfid_used");
  function_ee08a4456c7b5cc7(var_cd7e11dc688992d4.var_261e6593c1f614bf, var_cd7e11dc688992d4.var_261e6593c1f614bf.maxprogress, var_64bb57aa2d6e8b35.players);

  if(player) {
    var_1579de9051061ee8 = utility::getStruct("sag_keycard_access_scene");
    childthread function_3bcdfac354444f01();
    var_1579de9051061ee8 scene::play([player]);
  }

  childthread function_7cef2b2e178f316(var_cd7e11dc688992d4);
  thread function_149de59b4a4b0b13(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);

  if(!getdvarint(@ "hash_34d9b26e5863ffc4", 0)) {
    function_351dcb154f801030(var_64bb57aa2d6e8b35, var_cd7e11dc688992d4);
    function_e18f7c477c480f05("antenna_fortress_reinforcements_stronghold", var_cd7e11dc688992d4, &function_969d00de63f249ed, &function_2662ac8a9e548247);
    function_e18f7c477c480f05("antenna_fortress_reinforcements_stronghold_dawg", var_cd7e11dc688992d4, &function_d0fbd932a6b15efe, &function_2662ac8a9e548247);
    function_e18f7c477c480f05("antenna_fortress_reinforcements_ground_vehicles", var_cd7e11dc688992d4, &function_969d00de63f249ed, &function_2662ac8a9e548247, &function_6a21247ea8d6dd7b, &function_9b7c6d0051d6996c);
    var_cd7e11dc688992d4.var_ededefb170ca915f = 1;
    overlord::playconversation("someone_spike_this_server", var_64bb57aa2d6e8b35.players, 2);

    if(var_64bb57aa2d6e8b35.players.size > 2) {
      var_9d1a3b7173131c88 = [[(12666, -29830, 4107), (12675, -29845, 4053.55), 0, "hack_wave_2_mp", 40, "sag_servers_01"], [(12308.8, -30047, 4107), (12317.3, -30061.9, 4053.55), 0, "hack_wave_4", 40, "sag_servers_02"], [(12303.8, -29114, 4107), (12295.1, -29099.1, 4053), 0, "hack_wave_5_mp", 40, "sag_servers_03"]];
    } else {
      var_9d1a3b7173131c88 = [[(12666, -29830, 4107), (12675, -29845, 4053.55), 0, "hack_wave_1", 40, "sag_servers_01"], [(12308.8, -30047, 4107), (12317.3, -30061.9, 4053.55), 0, "hack_wave_2", 40, "sag_servers_02"], [(12303.8, -29114, 4107), (12295.1, -29099.1, 4053.55), 0, "hack_wave_5", 40, "sag_servers_03"]];
    }

    function_9978d07cf786e146(var_cd7e11dc688992d4, %"hash_79dc84d8146f79df", var_64bb57aa2d6e8b35.players, var_9d1a3b7173131c88.size);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      player utility::callsharedfunc(#"hint", #"add_simple", "hint_spike_server", &"sat_ob/hint_spike_server", 10);
    }

    var_c600791254f3c49f = undefined;

    if(!level.var_fe352a40ef1f7efc) {
      level.var_fe352a40ef1f7efc = [];
    }

    for(index = 0; index < var_9d1a3b7173131c88.size; index++) {
      var_eacf8e61c7ef1c87 = var_9d1a3b7173131c88[index][0];
      var_dded389be8dcd4a2 = var_9d1a3b7173131c88[index][1];
      var_f2766324ac20cdca = var_9d1a3b7173131c88[index][2];
      var_515fdafd7ad0a052 = var_9d1a3b7173131c88[index][3];
      var_d29e179bdca0f7a4 = var_9d1a3b7173131c88[index][4];
      var_ceb54efa7706c641 = var_9d1a3b7173131c88[index][5];
      var_138bb1fd34ccf211 = getdvarint(@ "hash_9374f8a53645d8", 0);

      if(var_138bb1fd34ccf211 > 0) {
        var_d29e179bdca0f7a4 = var_138bb1fd34ccf211;
      }

      if(var_515fdafd7ad0a052 && !isDefined(level.var_fe352a40ef1f7efc[var_515fdafd7ad0a052])) {
        level.var_fe352a40ef1f7efc[var_515fdafd7ad0a052] = 0;
      }

      var_8f386b2bddce24c8 = vectorNormalize((var_dded389be8dcd4a2[0], var_dded389be8dcd4a2[1], var_eacf8e61c7ef1c87[2]) - var_eacf8e61c7ef1c87);
      var_42570e801c0e10f9 = vectortoangles(var_8f386b2bddce24c8);
      var_dded389be8dcd4a2 = (var_dded389be8dcd4a2[0] + var_8f386b2bddce24c8[0] * var_f2766324ac20cdca, var_dded389be8dcd4a2[1] + var_8f386b2bddce24c8[1] * var_f2766324ac20cdca, var_dded389be8dcd4a2[2]);
      function_ee08a4456c7b5cc7(var_cd7e11dc688992d4.var_261e6593c1f614bf, index, var_64bb57aa2d6e8b35.players);
      var_cd7e11dc688992d4.var_e7665325aece18e8 = undefined;

      if(function_36133a06b39806ef(var_cd7e11dc688992d4.sessionsquadid) && var_ceb54efa7706c641) {
        var_cd7e11dc688992d4.var_e7665325aece18e8 = getentitylessscriptablearray(var_ceb54efa7706c641, #targetname);
      }

      function_8687b245e15c1418(var_c600791254f3c49f, 0);
      function_8687b245e15c1418(var_515fdafd7ad0a052, 1);
      var_c600791254f3c49f = var_515fdafd7ad0a052;

      if(var_cd7e11dc688992d4.var_c682d4f5f34090b8) {
        var_cd7e11dc688992d4.var_ededefb170ca915f = 1;
        var_cd7e11dc688992d4.var_c682d4f5f34090b8 = 0;
      }

      childthread namespace_bbbb94f0356653a2::function_f19b17747f2036c4(["nag_spike_server_1"], 30, 40, "sag_spike_planted", var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
      function_53664df9d6e891c4(var_cd7e11dc688992d4.var_e7665325aece18e8, "base");
      var_8eca9cf48629ec93 = "sagittarius_stronghold_server_" + index;
      interact = function_d7b144a0cdbd7cba(var_cd7e11dc688992d4, var_eacf8e61c7ef1c87, undefined, undefined, var_cd7e11dc688992d4, var_8eca9cf48629ec93, undefined, &"sat_ob_activities/contract_sag_spike");
      interact waittill(#"hash_a34ee4e23f5acc6d", player);
      var_cd7e11dc688992d4 notify(#"sag_spike_planted");

      if(function_36133a06b39806ef(var_cd7e11dc688992d4.sessionsquadid)) {
        childthread function_c9130f47a5191d00(var_cd7e11dc688992d4);
      }

      if(player) {
        var_83318ad31b0f896c = {
          #angles: var_42570e801c0e10f9, #origin: var_dded389be8dcd4a2
        };
        var_83318ad31b0f896c scene::play([player], undefined, "sat_mp_ob_sag_usb_interact_insert");
      }

      function_53664df9d6e891c4(var_cd7e11dc688992d4.var_e7665325aece18e8, "active");
      childthread function_84795ee591f87a39(var_64bb57aa2d6e8b35, var_cd7e11dc688992d4, var_d29e179bdca0f7a4, var_eacf8e61c7ef1c87);
      var_cd7e11dc688992d4 waittill(#"hash_4edb024e3b7a0280");

      if(index == var_9d1a3b7173131c88.size - 1) {
        function_9978d07cf786e146(var_cd7e11dc688992d4, %"hash_633d00396023afde", var_64bb57aa2d6e8b35.players);
        var_cd7e11dc688992d4 notify(#"hash_4b19242711a637ce");
      }

      function_53664df9d6e891c4(var_cd7e11dc688992d4.var_e7665325aece18e8, "stopped");
      function_4d7d8a33854919e(var_cd7e11dc688992d4, index, var_9d1a3b7173131c88.size, var_64bb57aa2d6e8b35);
      interact = function_d7b144a0cdbd7cba(var_cd7e11dc688992d4, var_eacf8e61c7ef1c87, undefined, undefined, undefined, var_8eca9cf48629ec93, undefined, &"sat_ob_activities/contract_sag_recover");
      interact waittill(#"hash_a34ee4e23f5acc6d", player);
      var_cd7e11dc688992d4 notify(#"sag_spike_grabed");

      if(player && index < var_9d1a3b7173131c88.size - 1) {
        var_fff87d7d0d505068 = {
          #angles: var_42570e801c0e10f9, #origin: var_dded389be8dcd4a2
        };
        var_fff87d7d0d505068 scene::play([player], undefined, "sat_mp_ob_sag_usb_interact_pullout");
      }

      function_53664df9d6e891c4(var_cd7e11dc688992d4.var_e7665325aece18e8, "off");
    }

    var_cd7e11dc688992d4.var_e7665325aece18e8 = undefined;
    function_8687b245e15c1418(var_c600791254f3c49f, 0);
    var_c600791254f3c49f = undefined;
  }

  level.var_9ff6ee3074298a7 = arrayremove(level.var_9ff6ee3074298a7, var_cd7e11dc688992d4.sessionsquadid);
  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"sag_stronghold");
  function_eee59895c53d92a0(var_cd7e11dc688992d4);

  for(i = 0; i < 5; i++) {
    SERVERS = getentitylessscriptablearray("sag_servers_0" + i + 1, #targetname);

    if(SERVERS) {
      if(SERVERS[0] getscriptablepartstate("base") == "off") {
        function_53664df9d6e891c4(SERVERS, "base");
      }
    }
  }

  function_8e60a026fa09af35(player, var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
}

function function_8e60a026fa09af35(player, var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 notify(#"hash_c0c278138dadcb15");
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_stronghold_outro", {
    #timeout: 40, #Initiator: player, #var_8f8f55b6ea6d7aff: 1, #countdown: 0, #squad: var_64bb57aa2d6e8b35
  });
  wait 1;
  var_29c7001cc55ded5a = var_64bb57aa2d6e8b35.players[0];

  foreach(player in var_64bb57aa2d6e8b35.players) {
    if(player isfireteamleader()) {
      var_29c7001cc55ded5a = player;
      break;
    }
  }

  playlistid = var_29c7001cc55ded5a function_ba1793aee415985f() ? getdvarint(@ "hash_fc7c12392fe5b2d5", 264) : getdvarint(@ "hash_3c09a7ed650a4b95", 266);
  level namespace_b3838f71602cbab1::function_a67658b80a231508(var_29c7001cc55ded5a, playlistid, "sat_capricorn_load");

  iprintlnbold("<dev string:x1c5>");

  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"capricorn_launch");
  namespace_299913de46d0a77::function_a9b2a1107e88fc7f(var_64bb57aa2d6e8b35.players, "sat_wc_mission4and5", [#"capricorn_launch", #"capricorn_complete"]);
  var_cd7e11dc688992d4 notify(#"completed");
}

function private function_8687b245e15c1418(var_41c91f0196923af0, var_6f7c6748b659597b) {
  if(!var_41c91f0196923af0) {
    return;
  }

  var_6b932c24dfcaa716 = var_6f7c6748b659597b && !function_af1e93bdbbe9cdbe(var_41c91f0196923af0);
  var_6b932c24dfcaa716 = var_6b932c24dfcaa716 || !var_6f7c6748b659597b && level.var_fe352a40ef1f7efc[var_41c91f0196923af0] <= 0;

  if(var_6b932c24dfcaa716) {
    function_a25acb62ddab20e2(var_41c91f0196923af0, var_6f7c6748b659597b);
  }

  level.var_fe352a40ef1f7efc[var_41c91f0196923af0] += var_6f7c6748b659597b ? 1 : -1;
}

function private function_53664df9d6e891c4(var_6b0e15a038168cbe, state) {
  foreach(Server in var_6b0e15a038168cbe) {
    Server setscriptablepartstate("base", state);
  }
}

function private function_e375dee6bcab318e(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  var_cd7e11dc688992d4 namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"capricorn_complete");
  var_cd7e11dc688992d4 notify(#"hash_a23b14930b4c0255", 0);
  namespace_b451b5202140ccde::setdifficulty(2, var_64bb57aa2d6e8b35.players);
  namespace_b451b5202140ccde::completed(var_64bb57aa2d6e8b35.players, %"hash_66e1a4d7b3fba908", 1);
  var_cd7e11dc688992d4.var_261e6593c1f614bf = {
    #difficulty: 2, #state: 1, #name: % "hash_66e1a4d7b3fba908"};
  interact = function_d7b144a0cdbd7cba(var_cd7e11dc688992d4, (1628, -19186, 956), undefined, "duration_short");
  interact waittill(#"hash_a34ee4e23f5acc6d");
  wait 1;
  var_29c7001cc55ded5a = var_64bb57aa2d6e8b35.players[0];

  foreach(player in var_64bb57aa2d6e8b35.players) {
    if(player isfireteamleader()) {
      var_29c7001cc55ded5a = player;
      break;
    }
  }

  playlistid = var_29c7001cc55ded5a function_ba1793aee415985f() ? getdvarint(@ "hash_fc7c12392fe5b2d5", 264) : getdvarint(@ "hash_3c09a7ed650a4b95", 266);
  level namespace_b3838f71602cbab1::function_a67658b80a231508(var_29c7001cc55ded5a, playlistid, "sat_capricorn_load");

  iprintlnbold("<dev string:x1c5>");

  var_cd7e11dc688992d4 notify(#"completed");
}

function private function_177f7001e9898fff(var_cd7e11dc688992d4) {
  foreach(var_1348ae8d95a313d0 in var_cd7e11dc688992d4.var_c74f7917cd01d5b1) {
    level ob_story_mission_utils::function_db37c902cddcf209(var_1348ae8d95a313d0);
  }

  foreach(scriptable in var_cd7e11dc688992d4.var_9946051df5bb1b76) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      scriptable disablescriptableplayeruse(player);
    }
  }

  var_cd7e11dc688992d4.var_9946051df5bb1b76 = [];
  var_cd7e11dc688992d4.var_c74f7917cd01d5b1 = [];
  var_cd7e11dc688992d4.var_d19f326becc90ca3 = [];
}

function private function_d851c0825968ae38(var_cd7e11dc688992d4, player) {
  player endon(#"disconnect");
  var_cd7e11dc688992d4 utility::ent_flag_wait("mission_activated");
  var_cd7e11dc688992d4 ob_story_mission_utils::function_b4f8ffb53f1b8f04(undefined, [player]);

  if(var_cd7e11dc688992d4.var_bca2cec52d03f8c6) {
    var_cd7e11dc688992d4.var_bca2cec52d03f8c6 enablescriptableplayeruse(player);
  }

  foreach(interact in var_cd7e11dc688992d4.interacts) {
    interact enableplayeruse(player);
  }

  foreach(var_f129ebee5ddf9226 in var_cd7e11dc688992d4.var_3ec4323872aed0ef) {
    var_f129ebee5ddf9226 showtoplayer(player);
  }

  if(var_cd7e11dc688992d4.var_261e6593c1f614bf) {
    namespace_b451b5202140ccde::function_bb923ce693c606f9(var_cd7e11dc688992d4.var_261e6593c1f614bf.asset_name, [player], {
      #difficulty: var_cd7e11dc688992d4.var_261e6593c1f614bf.difficulty, #maxprogress: var_cd7e11dc688992d4.var_261e6593c1f614bf.maxprogress, #state: var_cd7e11dc688992d4.var_261e6593c1f614bf.state
    });
    function_ee08a4456c7b5cc7(var_cd7e11dc688992d4.var_261e6593c1f614bf, var_cd7e11dc688992d4.var_261e6593c1f614bf.current_progress, [player]);
  }

  foreach(var_8a52f1ad442f7d5c in level.var_dd19ba25ac528b3c) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_8a52f1ad442f7d5c, [player]);
  }

  foreach(callback in var_cd7e11dc688992d4.var_5f7eb355aa73fe54) {
    profilestart();
    [[callback]](player, var_cd7e11dc688992d4);
    profilestop();
  }

  if(isDefined(var_cd7e11dc688992d4.loadoutindex)) {
    player thread function_acc9ecf6cb4bb9a6(var_cd7e11dc688992d4.loadoutindex);
  }
}

function private function_4d7d8a33854919e(var_cd7e11dc688992d4, var_b1d0fc8029657b30, var_d26df9e0bd7e12b4, var_64bb57aa2d6e8b35) {
  switch (var_b1d0fc8029657b30) {
    case 0:
      overlord::playevent("server_complete_1_alt", var_64bb57aa2d6e8b35.players);
      childthread function_27fea7e9d7a25cd2(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
      break;
    case 1:
      overlord::playevent("server_complete_2", var_64bb57aa2d6e8b35.players);
      childthread overlord::playconversation("what_are_the_odds", var_64bb57aa2d6e8b35.players, 2);
      break;
    case 2:
      overlord::playevent("server_complete_5", var_64bb57aa2d6e8b35.players);
      childthread namespace_bbbb94f0356653a2::function_f19b17747f2036c4(["nag_grab_spike_1", "nag_grab_spike_1"], 30, 40, "sag_spike_grabed", var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
      break;
  }
}

function private function_9978d07cf786e146(var_cd7e11dc688992d4, asset_name, players, maxprogress = 1) {
  difficulty = 2;
  state = 2;

  if(var_cd7e11dc688992d4.var_261e6593c1f614bf) {
    function_ee08a4456c7b5cc7(var_cd7e11dc688992d4.var_261e6593c1f614bf, var_cd7e11dc688992d4.var_261e6593c1f614bf.maxprogress, players);
    var_cd7e11dc688992d4 namespace_b451b5202140ccde::completed(players, asset_name, state, {
      #difficulty: difficulty, #maxprogress: maxprogress
    }, 1.5);
  } else {
    var_cd7e11dc688992d4 namespace_b451b5202140ccde::function_bb923ce693c606f9(asset_name, players, {
      #difficulty: difficulty, #maxprogress: maxprogress, #state: state
    });
  }

  var_cd7e11dc688992d4.var_261e6593c1f614bf = {
    #state: state, #maxprogress: maxprogress, #difficulty: difficulty, #asset_name: asset_name
  };
}

function private function_ee08a4456c7b5cc7(var_9fc548e14e0e7539, current_progress, players) {
  if(var_9fc548e14e0e7539.maxprogress) {
    namespace_261e6593c1f614bf::function_759924b87215156b(current_progress, var_9fc548e14e0e7539.maxprogress, players);
    var_9fc548e14e0e7539.current_progress = current_progress;
  }
}

function private function_d7b144a0cdbd7cba(var_cd7e11dc688992d4, position, var_1bfe133bcd17b138, duration, var_d0ab2b0578dcd86e = undefined, var_b749fae11a9dc28d = undefined, var_33137e3b7d6f2cd7 = undefined, var_50ec36ef23aeb5c7 = &"jup_ob_objectives/interact_activate") {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

  if(var_b749fae11a9dc28d) {
    objective_struct = utility::getStruct(var_b749fae11a9dc28d);

    if(objective_struct) {
      objective_struct.origin = position + (0, 0, 16);
      var_cd7e11dc688992d4 thread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_b749fae11a9dc28d, var_33137e3b7d6f2cd7, "", undefined, {
        #squad: var_cd7e11dc688992d4.sessionsquadid, #team: var_cd7e11dc688992d4.team
      }, 0, 0, 0, 1);
    } else {
      var_b749fae11a9dc28d = undefined;
    }
  }

  interact = interaction::register_interact(position, 64, &function_c127e2c7333fb19a, var_50ec36ef23aeb5c7, undefined, undefined, undefined, "HINT_BUTTON");
  interact.var_4ee47160354594d1 = var_1bfe133bcd17b138;
  interact.var_b749fae11a9dc28d = var_b749fae11a9dc28d;
  interact.var_cd7e11dc688992d4 = var_cd7e11dc688992d4;
  interact.var_d0ab2b0578dcd86e = var_d0ab2b0578dcd86e;

  if(!isDefined(var_cd7e11dc688992d4.interacts)) {
    var_cd7e11dc688992d4.interacts = [];
  }

  var_cd7e11dc688992d4.interacts[var_cd7e11dc688992d4.interacts.size] = interact;

  if(isDefined(duration)) {
    interact setuseholdduration(duration);
  }

  interact disableplayeruseforallplayers();

  foreach(player in var_64bb57aa2d6e8b35.players) {
    interact enableplayeruse(player);
  }

  return interact;
}

function private function_2a6ba541e258c5(var_cd7e11dc688992d4, origin, radius, var_dafdd6e681e04ce7 = undefined, var_b749fae11a9dc28d = undefined, var_7eac5177221e348d = undefined, var_33137e3b7d6f2cd7 = undefined) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");

  if(var_dafdd6e681e04ce7) {
    var_cd7e11dc688992d4 utility::ent_flag_clear(var_dafdd6e681e04ce7);
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

  if(var_b749fae11a9dc28d) {
    objective_struct = utility::getStruct(var_b749fae11a9dc28d);

    if(objective_struct) {
      objective_struct.origin = origin;
      var_cd7e11dc688992d4 thread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_b749fae11a9dc28d, var_33137e3b7d6f2cd7, "", undefined, {
        #squad: var_cd7e11dc688992d4.sessionsquadid, #team: var_cd7e11dc688992d4.team
      }, 0, 0, 0, 1);
    } else {
      var_b749fae11a9dc28d = undefined;
    }
  }

  while(true) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distance2dsquared(player.origin, origin) < radius * radius) {
        if(var_dafdd6e681e04ce7) {
          var_cd7e11dc688992d4 utility::ent_flag_set(var_dafdd6e681e04ce7);
        }

        if(var_b749fae11a9dc28d) {
          if(var_7eac5177221e348d) {
            var_cd7e11dc688992d4 utility::ent_flag_wait(var_7eac5177221e348d);
          }

          namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(var_b749fae11a9dc28d, {
            #squad: var_cd7e11dc688992d4.sessionsquadid, #team: var_cd7e11dc688992d4.team
          });
        }

        return;
      }
    }

    waitframe();
  }
}

function private function_123f3470d175c518(var_cd7e11dc688992d4, origin, radius, var_f3e4063c0610a758) {
  var_3c64682afac31b6b = origin + vectorNormalize(utility::function_9e0df7b136ab833c()) * radius / 2;

  if(var_f3e4063c0610a758) {
    var_3c64682afac31b6b = origin;
  }

  var_f129ebee5ddf9226 = spawnquestcircle("Quest_Ob", var_3c64682afac31b6b[0], var_3c64682afac31b6b[1], radius, undefined);

  if(!isDefined(var_cd7e11dc688992d4.var_3ec4323872aed0ef)) {
    var_cd7e11dc688992d4.var_3ec4323872aed0ef = [];
  }

  var_cd7e11dc688992d4.var_3ec4323872aed0ef[var_cd7e11dc688992d4.var_3ec4323872aed0ef.size] = var_f129ebee5ddf9226;
  var_f129ebee5ddf9226 hide();
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    var_f129ebee5ddf9226 showtoplayer(player);
  }

  return var_f129ebee5ddf9226;
}

function private function_ea8bd1192690d3e4(var_f129ebee5ddf9226, var_1086689f9274f097, circle_radius, var_6e0c6d8dcf4c621e, var_64bb57aa2d6e8b35, var_731ad32f9ae77d6c, var_6a11edf24e8ec29e) {
  radius = circle_radius;
  var_1ab9156b915c3670 = 0;

  while(var_1ab9156b915c3670 < var_6e0c6d8dcf4c621e) {
    search_radius = radius * radius / 3;

    if(isDefined(var_6a11edf24e8ec29e)) {
      search_radius = radius * radius / var_6a11edf24e8ec29e;
    }

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(var_1086689f9274f097, player.origin) <= search_radius) {
        radius *= 0.5;
        var_3c64682afac31b6b = var_1086689f9274f097 + vectorNormalize(utility::function_9e0df7b136ab833c()) * radius * 0.5;

        if(var_731ad32f9ae77d6c) {
          var_3c64682afac31b6b = var_1086689f9274f097;
        }

        var_f129ebee5ddf9226.origin = (var_3c64682afac31b6b[0], var_3c64682afac31b6b[1], radius);
        var_1ab9156b915c3670++;
      }
    }

    waitframe();
  }

  var_f129ebee5ddf9226 utility::ent_flag_set("circle_objective_shrinking_completed");
}

function private function_c127e2c7333fb19a(player) {
  interact = self;
  interact notify(#"hash_a34ee4e23f5acc6d", player);

  if(isDefined(interact.var_4ee47160354594d1)) {
    [[interact.var_4ee47160354594d1]](player, interact.var_d0ab2b0578dcd86e);
  }

  if(interact.var_b749fae11a9dc28d) {
    namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(interact.var_b749fae11a9dc28d, {
      #squad: interact.var_cd7e11dc688992d4.sessionsquadid, #team: interact.var_cd7e11dc688992d4.team
    });
  }

  interact.var_cd7e11dc688992d4.interacts = arrayremove(interact.var_cd7e11dc688992d4.interacts, interact);
  interact delete();
}

function private function_351dcb154f801030(var_64bb57aa2d6e8b35, var_cd7e11dc688992d4) {
  if(!var_cd7e11dc688992d4.var_7aa9afa172654d67) {
    var_7aa9afa172654d67 = {
      #captureradius: getdvarint(@ "hash_3dc2084cce0efb42", 5000)
    };
    var_7aa9afa172654d67.trigger = spawn("trigger_radius", (12320, -29098, 4000), 0, int(var_7aa9afa172654d67.captureradius), int(var_7aa9afa172654d67.captureradius));
    var_7aa9afa172654d67.objidnum = objective_marker_bundle_helper::function_d98e9d627f2d8c28("sat_ob_objectivemarker_location");
    objidpoolmanager::objective_show_progress(var_7aa9afa172654d67.objidnum, 1);
    objidpoolmanager::objective_playermask_hidefromall(var_7aa9afa172654d67.objidnum);
    childthread function_9f61ff54b916b09(var_7aa9afa172654d67.trigger, var_7aa9afa172654d67.captureradius, var_cd7e11dc688992d4);
    var_cd7e11dc688992d4.var_7aa9afa172654d67 = var_7aa9afa172654d67;
  }
}

function private function_84795ee591f87a39(var_64bb57aa2d6e8b35, var_cd7e11dc688992d4, var_d29e179bdca0f7a4, var_eacf8e61c7ef1c87) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  var_cd7e11dc688992d4 endon(#"hash_4edb024e3b7a0280");
  var_7aa9afa172654d67 = var_cd7e11dc688992d4.var_7aa9afa172654d67;
  current_progress = 0;

  if(var_d29e179bdca0f7a4 <= 0) {
    assertmsg("<dev string:x1d9>");
    var_d29e179bdca0f7a4 = 20;
  }

  objidpoolmanager::update_objective_position(var_7aa9afa172654d67.objidnum, var_eacf8e61c7ef1c87);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    objidpoolmanager::objective_playermask_addshowplayer(var_7aa9afa172654d67.objidnum, player);
  }

  var_cd7e11dc688992d4.var_20761627f257112b = 1;

  while(true) {
    if(var_7aa9afa172654d67.trigger.nearbyplayers.size > 0) {
      current_progress += level.framedurationseconds;
      objidpoolmanager::objective_set_progress(var_7aa9afa172654d67.objidnum, clamp(current_progress / var_d29e179bdca0f7a4, 0, 1));

      if(current_progress >= var_d29e179bdca0f7a4) {
        break;
      }
    }

    waitframe();
  }

  var_cd7e11dc688992d4.var_20761627f257112b = 0;
  objidpoolmanager::objective_playermask_hidefromall(var_7aa9afa172654d67.objidnum);
  objidpoolmanager::objective_set_progress(var_7aa9afa172654d67.objidnum, 0);
  var_cd7e11dc688992d4 notify(#"hash_4edb024e3b7a0280");
}

function private function_e18f7c477c480f05(var_7106dd0ebd51c151, var_cd7e11dc688992d4, var_38d7212c3c6334cc, var_65ed4da14b74c42d, var_780e15b4386ea440, var_829ddd8b0b1fabff) {
  requestid = ai_spawn_director::function_80502e55e6a8229a(var_7106dd0ebd51c151);

  if(isDefined(requestid)) {
    data = function_9b649316adcccbaa(requestid);

    if(data.status == 1) {
      if(var_38d7212c3c6334cc) {
        ai_spawn_director::function_71b3c575c1426546(requestid, var_38d7212c3c6334cc, var_cd7e11dc688992d4);
      }

      if(var_65ed4da14b74c42d) {
        ai_spawn_director::function_53289c032f506bb1(requestid, var_65ed4da14b74c42d, var_cd7e11dc688992d4);
      }

      if(var_780e15b4386ea440) {
        ai_spawn_director::function_c99d360d62c49a9c(requestid, var_780e15b4386ea440, var_cd7e11dc688992d4);
      }

      if(var_829ddd8b0b1fabff) {
        ai_spawn_director::function_5a08798970350207(requestid, var_829ddd8b0b1fabff, var_cd7e11dc688992d4);
      }

      function_ef57f478f96b050c(requestid, 1);
    }
  }
}

function private function_969d00de63f249ed(requestid, var_cd7e11dc688992d4, agent, var_1e29e18b1e9a4ba0) {
  data = function_9b649316adcccbaa(requestid);

  if(data && isagent(agent)) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

    if(var_64bb57aa2d6e8b35.players) {
      closest_player = function_47c86977a18df38b(var_64bb57aa2d6e8b35.players, agent.origin);
      agent getenemyinfo(closest_player);
      agent forcethreatupdate();
      agent function_fa32376aaa88a7a2(data.origin, data.radius);
    }
  }

  level notify(#"hash_8ed2370d7398bf76");
}

function private function_d0fbd932a6b15efe(requestid, var_cd7e11dc688992d4, agent, var_1e29e18b1e9a4ba0) {
  owner = utility::spawn_tag_origin(agent.origin, agent.angles);
  owner.team = "team_hundred_ninety";
  var_d519d283a3562852 = {
    #var_dd69126acf83ac6a: 1
  };
  agent dawg::function_870a7c5b157cdffb(owner, var_d519d283a3562852);
}

function private function_2662ac8a9e548247(requestid, var_cd7e11dc688992d4) {
  return level.var_9ff6ee3074298a7.size == 0;
}

function private function_6a21247ea8d6dd7b(requestid, var_cd7e11dc688992d4) {
  if(var_cd7e11dc688992d4.var_ededefb170ca915f) {
    var_cd7e11dc688992d4.var_ededefb170ca915f = 0;
    return true;
  }

  return false;
}

function private function_9b7c6d0051d6996c(requestid, var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4.var_c682d4f5f34090b8 = 1;
}

function private function_149de59b4a4b0b13(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  level endon(#"game_ended");
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  var_827478266a13c816 = namespace_bbbb94f0356653a2::function_3a6b015435485777(["hostiles_alert_1", "hostiles_alert_2", "hostiles_alert_3", "hostiles_alert_4"]);

  while(true) {
    level waittill(#"hash_8ed2370d7398bf76");
    thread namespace_bbbb94f0356653a2::function_b3c7509b373055bc(var_827478266a13c816, var_64bb57aa2d6e8b35.players, 5);
    wait 15;
  }
}

function private function_5818be31fe9030f5(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  thread function_2a6ba541e258c5(var_cd7e11dc688992d4, (12056, -29494, 4410), 600, "sag_stronghold_entered");
  var_cd7e11dc688992d4 utility::ent_flag_wait("sag_stronghold_entered");
  childthread overlord::playevent("find_the_main_terminal", var_64bb57aa2d6e8b35.players);
  childthread namespace_bbbb94f0356653a2::function_f19b17747f2036c4(["nag_find_server_1"], 35, 50, "sag_rfid_reached", var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  thread function_2a6ba541e258c5(var_cd7e11dc688992d4, level.sag_rfid_reader.origin, 200, "sag_rfid_reached");
  var_cd7e11dc688992d4 utility::ent_flag_wait("sag_rfid_reached");
  childthread overlord::playevent("heres_the_terminal", var_64bb57aa2d6e8b35.players);
  childthread namespace_bbbb94f0356653a2::function_f19b17747f2036c4(["nag_use_card_1"], 35, 50, "sag_rfid_used", var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
}

function private function_27fea7e9d7a25cd2(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  while(true) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      ai_array = getaiarrayinradius(player.origin, 400);

      foreach(ai in ai_array) {
        if(isalive(ai) && ai.type != "zombie") {
          thread overlord::playconversation("im_starting_to_think", var_64bb57aa2d6e8b35.players);
          return;
        }
      }
    }

    waitframe();
  }
}

function private function_9f61ff54b916b09(trigger, radius, var_cd7e11dc688992d4) {
  level endon(#"game_ended");
  trigger endon(#"delete");
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  trigger.nearbyplayers = [];
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

  while(true) {
    trigger waittill(#"trigger", player);

    if(!isPlayer(player) || arraycontains(trigger.nearbyplayers, player) || !arraycontains(var_64bb57aa2d6e8b35.players, player)) {
      continue;
    }

    if(var_cd7e11dc688992d4.var_20761627f257112b) {
      objidpoolmanager::objective_playermask_addshowplayer(var_cd7e11dc688992d4.var_7aa9afa172654d67.objidnum, player);
    }

    trigger.nearbyplayers[trigger.nearbyplayers.size] = player;
    thread function_fbb8372480114be4(trigger, player, radius, var_cd7e11dc688992d4);
  }
}

function private function_fbb8372480114be4(trigger, player, radius, var_cd7e11dc688992d4) {
  trigger endon(#"delete");
  player endon(#"disconnect");
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");

  while(isalive(player) && isDefined(trigger) && distancesquared(trigger.origin, player.origin) < radius * radius) {
    wait 0.2;
  }

  trigger.nearbyplayers = arrayremove(trigger.nearbyplayers, player);

  if(trigger.nearbyplayers.size < 0) {
    level thread overlord::playevent("players_leave_server_radius", teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid).players);
  }

  objidpoolmanager::objective_playermask_hidefrom(var_cd7e11dc688992d4.var_7aa9afa172654d67.objidnum, player);
}

function function_38cceab373548cbc(var_cd7e11dc688992d4) {
  if(!isDefined(var_cd7e11dc688992d4.spawned_bots)) {
    var_cd7e11dc688992d4.spawned_bots = [];
  }

  var_b019719ed237b270 = utility::getStructArray("hack_ambush_guildbot_spawnpoint", "targetname");
  var_cd7e11dc688992d4.spawned_bots = namespace_299913de46d0a77::function_a02051276eee66cf(var_b019719ed237b270, "sag_ambush");
}

function function_c9130f47a5191d00(var_cd7e11dc688992d4) {
  wait 3;

  foreach(bot in var_cd7e11dc688992d4.spawned_bots) {
    bot notify(#"sag_ambush");
  }
}

function private function_cdfe39187377b8f3(var_cd7e11dc688992d4) {
  var_ed7773f159112430 = getEnt("sag_intro_vtol_trigger", #targetname);

  if(var_ed7773f159112430) {
    var_2bef275853ca4f30 = utility::getStructArray("sag_intro_vtol_spawn", "script_noteworthy");
    var_ed7773f159112430 waittill(#"trigger");

    if(level.var_80cdaf8fb770f0de) {
      return;
    }

    level.var_80cdaf8fb770f0de = 1;
    thread function_1d4b6c5210de7862();

    foreach(var_8165c2a7f1992463 in var_2bef275853ca4f30) {
      if(var_8165c2a7f1992463.targetname) {
        var_cd7e11dc688992d4 childthread ob_story_mission_utils::function_273dfd9583646854(var_8165c2a7f1992463.targetname, undefined, 0, 0, 150, 180, 0, 80, 40);
      }
    }
  }
}

function private function_1d4b6c5210de7862() {
  wait 20;
  level.var_80cdaf8fb770f0de = 0;
}

function private function_ac64a73f18550c80(mission) {
  level endon(#"game_ended");
  self notify(#"hash_89a7d04b767c4897");
  self endon(#"hash_89a7d04b767c4897");
  mission endon(#"reset");
  squad = self;
  assert(snd::issquad(squad));
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);

  if(!arraycontains(["sag_intro", "sag_mini_boss", "sag_stronghold"], var_950c5eed6692bff6.var_95187d00e551cc6)) {
    return;
  }

  mission waittill(#"hash_a23b14930b4c0255");
  waittillframeend();
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);
  assert(isstruct(var_950c5eed6692bff6) && isstring(var_950c5eed6692bff6.var_95187d00e551cc6));

  switch (var_950c5eed6692bff6.var_95187d00e551cc6) {
    case #"hash_501f528366644f2b":
    default:
      level utility::flag_wait("ob_infil_completed");
      mission waittill(#"hash_7d6be3f9bac06483");
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "underscore_oneshots_a");
    case #"hash_8860c431a3c394d4":
      namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"sag_mini_boss");

      if(getdvarint(@ "hash_377c5b80178d41f1", 0) < 1) {
        mission utility::ent_flag_wait("investigation_waypoint_reached");
        wait 1.2;
        namespace_6d6019dc2e6fcbab::function_d914b91ea3227c06(squad, "mx_avalon_contract_fail_e", -30, 155, 1, 16, 8);
        mission waittill(#"hash_62cef73c0e699b02");
      }

      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_restricted_area_f_lp", 5, 120, 12, 24, 24);
      mission utility::ent_flag_wait("hologram_scanned");
      mission waittill(#"hash_8b447625fbb572ca");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      wait 2;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_combat_c_lp", 4, 110, 17, 32, 32);
      mission waittill(#"boss_fight_completed", var_3168f7303670a541, var_48a0231415b4274f);
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      mission waittill(#"keycard_acquired", var_68bcf8593916a255);
      wait 0.8;
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_avalon_contract_accept_c");
    case #"hash_3e23d6343e1cd2e5":
      namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"sag_stronghold");
      trigger_radius = spawn("trigger_radius", (12000, -30000, 1800), 0, 5200, 6000);
      trigger_radius snd::function_6586ce2a43bdd77e(squad);
      trigger_radius delete();
      trigger_radius = undefined;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_restricted_area_c_lp", 4, 90, 2, 32, 48);
      mission waittill(#"sag_rfid_used");
      mission waittill(#"sag_spike_planted");
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_avalon_combat_b_lp");
      mission waittill(#"hash_4b19242711a637ce");
      wait 1.33333;
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_avalon_contract_accept_b");
      break;
  }
}

function function_bc361a72e83df6c9() {}

function private function_3263181e5e21e7ff(var_cd7e11dc688992d4, drone, spawn_options) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  drone waittill(#"death");
  var_814a15afca8d55db = drone namespace_afd630c962d60666::function_814a15afca8d55db();
  thread spawn_drone(var_cd7e11dc688992d4, 60, var_814a15afca8d55db, spawn_options);
}

function private spawn_drone(var_cd7e11dc688992d4, delay_time, var_814a15afca8d55db, spawn_options) {
  drone = undefined;
  wait delay_time;

  if(var_814a15afca8d55db) {
    drone = namespace_afd630c962d60666::function_d664e23d9508b462(spawn_options);
    drone namespace_afd630c962d60666::function_e0de4dce57ae487();
    drone thread namespace_afd630c962d60666::function_dbc3536438aea5e0();
    drone thread namespace_afd630c962d60666::function_ca8bc107d17150f6();
    drone thread function_c2a1a725ce145532();

    drone thread namespace_afd630c962d60666::function_5fc6b44c9edd444a();
  } else {
    drone = namespace_afd630c962d60666::function_b6314e90da277a0b(spawn_options.var_cdffe119ed60d14d, [spawn_options.spawnpos], spawn_options.target, spawn_options);
  }

  if(drone && spawn_options.respawn_on_death) {
    thread function_3263181e5e21e7ff(var_cd7e11dc688992d4, drone, spawn_options);
  }

  return drone;
}

function private function_c2a1a725ce145532() {
  self endon(#"main_drone_destroyed");
  self endon(#"hash_8154588cf50b2c1b");
  self endon(#"death");
  utility::waittill_any("drone_first_damage", "player_scanned");
  thread function_626c84bb868d8100();
}

function private function_626c84bb868d8100() {
  drone = self;
  drone endon(#"main_drone_destroyed");
  drone endon(#"hash_8154588cf50b2c1b");
  drone endon(#"death");
  drone namespace_afd630c962d60666::function_b62d57c03a13139d();
  drone utility::waittill_any_timeout(drone.var_4922a62c04b53c20, "engage_phase");
  drone namespace_afd630c962d60666::function_5366327c25ea5eb2();
  level.var_4e5b26fefe68335e thread namespace_afd630c962d60666::function_6395a1838cd983f5(drone, "turret");
}

function private function_13259fcdad7a338e(var_cd7e11dc688992d4) {
  level.doorstrings["locked_no_key"]["sag_stronghold_door"] = &"sat_ob_activities/contract_sag_stronghold_door_locked";
  var_d89aa0ba1ff94d8b = utility::getStruct("sag_stronghold_door_root", "targetname");
  var_30d965d8dd1a062 = getentitylessscriptablearray(undefined, undefined, var_d89aa0ba1ff94d8b.origin, var_d89aa0ba1ff94d8b.radius, "door");
  var_dec65d4cc99e4844 = utility::getStructArray("sag_stronghold_locked_door", "targetname");

  foreach(request in var_dec65d4cc99e4844) {
    var_71783edf3449ce01 = [];
    var_71783edf3449ce01 = namespace_2745d12b842cc671::function_f4d67875159a0119(request, var_71783edf3449ce01, "sag_stronghold_door", 0, 1, var_30d965d8dd1a062, 150);

    foreach(door in var_71783edf3449ce01) {
      if(arraycontains(var_cd7e11dc688992d4.var_81deeca226ce01c1, door)) {
        continue;
      }

      thread function_1fa87feb84f73c9(var_cd7e11dc688992d4, door, request);
      var_cd7e11dc688992d4.var_81deeca226ce01c1 = arraycombineunique(var_cd7e11dc688992d4.var_81deeca226ce01c1, [door]);
    }
  }
}

function private function_1fa87feb84f73c9(var_cd7e11dc688992d4, door, var_f816d0490415a51a) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");
  level endon(#"game_ended");

  if(!isDefined(door.var_ff2df1cef4017193)) {
    door.var_ff2df1cef4017193 = 0;
  }

  if(door.var_ff2df1cef4017193 > 0) {
    door.var_ff2df1cef4017193++;
    return;
  }

  door scriptabledoorclose();

  while(!door scriptabledoorisclosed()) {
    waitframe();
  }

  vehicles = vehicle_getarrayinradius(door.origin, 200);

  foreach(vehicle in vehicles) {
    vehicle.dontspawnhusk = 1;
    thread vehicle::death(vehicle);
  }

  door.keyname = "sag_stronghold_door";
  door function_c418bbc62bf5558e();
  door.locked = 1;
  door.var_ff2df1cef4017193++;
}

function private function_7cef2b2e178f316(var_cd7e11dc688992d4) {
  foreach(door in var_cd7e11dc688992d4.var_81deeca226ce01c1) {
    function_10125f594d674775(door);
  }
}

function private function_10125f594d674775(door) {
  if(door function_4f79c45e0fd47b7f()) {
    namespace_2745d12b842cc671::function_b26544f8905e3a11(door);
    door.locked = 0;
  }
}

function private function_eee59895c53d92a0(var_cd7e11dc688992d4) {
  foreach(door in var_cd7e11dc688992d4.var_81deeca226ce01c1) {
    if(door.var_ff2df1cef4017193 == 1) {
      function_10125f594d674775(door);
    }

    door.var_ff2df1cef4017193 = max(door.var_ff2df1cef4017193 - 1, 0);
  }

  var_cd7e11dc688992d4.var_81deeca226ce01c1 = [];
}

function private function_cddb50034003950e(var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_cd7e11dc688992d4 endon(#"completed");

  if(getdvarint(@ "hash_71f9d7fe7576e5c8", 0)) {
    return;
  }

  utility::flag_wait("sag_cs_init_complete");

  if(!getdvarint(@ "hash_1b7e9f422c8375e4", 0)) {
    if(!isDefined(level.var_2f0070b1bdf13cd0)) {
      level.var_2f0070b1bdf13cd0 = getnoentvolumearray("sag_oob_volume", #targetname);
    }
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  childthread namespace_299913de46d0a77::function_cddb50034003950e(var_64bb57aa2d6e8b35, level.var_2f0070b1bdf13cd0);
}

function private function_d8fee8117384959a(player) {
  player endon(#"disconnect");
  buttondown = 0;

  while(true) {
    if(player buttonPressed("<dev string:x229>")) {
      if(!buttondown) {
        if(!level.player) {
          level.player = player;
        }

        namespace_ea83ef75335221dd::function_6cf247353c5bcf3();
      }

      buttondown = 1;
    } else {
      buttondown = 0;
    }

    waitframe();
  }
}

function private function_518eee3bd007cea9(params) {
  level notify(#"hash_a74718855eb44491");
  level endon(#"hash_a74718855eb44491");

  if(!level.players[0]) {
    return;
  }

  level.players[0] endon(#"disconnect");
  var_61823943a2893ebc = int(params[0]);
  var_17011eaaeed2dd22 = int(params[1]);
  locations = level.var_326b134b5d097db8[var_61823943a2893ebc].var_5b37ae8285315e61[var_17011eaaeed2dd22];

  foreach(location in locations) {
    agent = dospawnaitype("<dev string:x22f>", location.origin, location.angles, 0, 0, 1, 0, "<dev string:x243>");
    waitframe();
    origin = namespace_d4ef469c9887686a::function_4590e1d8b89b0fdf(location.origin, agent);
    agent forceteleport(origin, location.angles, 100000);
    agent ai::function_95ca99d9c8bdf6e8(&namespace_d4ef469c9887686a::function_b49f0876db7860ab);
    agent.deathanimmode = "<dev string:x257>";
    agent.noragdoll = 1;
    agent.ignoreall = 1;
    agent.health = 10;
    agent.allowlongdeath = 0;
    agent enabletraversals(0);
    agent utility::set_movement_speed(0);
    agent.scripted_mode = 1;
    agent.ignoreme = 1;
    level.players[0] setOrigin(location.origin);
    agent waittill(#"death");
    [var_3168f7303670a541, var_48a0231415b4274f] = function_a387c7ed9820a793(agent, 90);

    while(!level.players[0] buttonPressed("<dev string:x261>")) {
      printtoscreen2d(600, 300, "<dev string:x267>", (1, 0, 0), 1.5, 1);
      waitframe();
    }
  }
}

function private function_462e71b64ad07c87(params) {
  level notify(#"hash_19c598a6a9e30bad");
  level endon(#"hash_19c598a6a9e30bad");

  if(!level.players[0]) {
    return;
  }

  level.players[0] endon(#"disconnect");
  var_61823943a2893ebc = int(params[0]);
  var_17011eaaeed2dd22 = int(params[1]);
  var_7ca4e45597027975 = int(params[2]);
  locations = level.var_326b134b5d097db8[var_61823943a2893ebc].var_5b37ae8285315e61[var_17011eaaeed2dd22];
  var_59b043f279afe9f9 = level.var_326b134b5d097db8[var_61823943a2893ebc].var_da19c46d51e07ef1[var_17011eaaeed2dd22];
  var_cd7e11dc688992d4 = level.var_2d8511c2818cdd93[level.players[0].sessionsquadid];

  if(level.var_67b34813a92818bc && level.var_67b34813a92818bc != -1) {
    function_9c33c17f1c093741(level.var_67b34813a92818bc);
    level.var_67b34813a92818bc = undefined;
  }

  file_id = -1;
  var_35e23ee0e0bed49b = 1;

  if(var_7ca4e45597027975) {
    file_name = "<dev string:x282>" + var_59b043f279afe9f9 + "<dev string:x28c>" + getsystemtime() + "<dev string:x28e>";
    var_4d9b4800f5a3930c = "<dev string:x293>";
    file_id = function_b70280649f0c0c0d(file_name, "<dev string:x2a3>", var_4d9b4800f5a3930c);
    level.var_67b34813a92818bc = file_id;
    var_35e23ee0e0bed49b = int(namespace_ea83ef75335221dd::function_dc6ca849abef4a37(level.players[0], "<dev string:x2a9>", 1, 1000, 0));
  }

  for(index = 0; index < var_35e23ee0e0bed49b; index++) {
    if(file_id != -1) {
      function_ca002d660d981cd(file_id, "<dev string:x2cb>" + index + 1 + "<dev string:x2d2>" + var_59b043f279afe9f9);
    }

    foreach(location in locations) {
      start_time = gettime();
      angles = (0, randomintrange(0, 361), 0);
      origin = namespace_d4ef469c9887686a::function_4590e1d8b89b0fdf(location.origin, level.players[0]);
      [Hologram, success] = level.players[0] namespace_d4ef469c9887686a::function_c13da8053fe65a6d(var_cd7e11dc688992d4, origin, angles, 0);
      end_time = gettime();
      level.players[0] setOrigin(origin);

      if(!var_7ca4e45597027975) {
        while(!level.players[0] buttonPressed("<dev string:x261>")) {
          printtoscreen2d(600, 300, "<dev string:x267>", (1, 0, 0), 1.5, 1);
          waitframe();
        }

        while(level.players[0] buttonPressed("<dev string:x261>")) {
          waitframe();
        }
      }

      Hologram thread combat_hologram::function_a1760bfbab69a563(undefined, 1);

      if(file_id != -1) {
        function_ca002d660d981cd(file_id, (success ? "<dev string:x2d6>" : "<dev string:x2e0>") + "<dev string:x2ea>" + origin + "<dev string:x2f4>" + angles + "<dev string:x2fe>" + (end_time - start_time) / 1000 + "<dev string:x30c>");
      }
    }

    if(file_id != -1) {
      function_ca002d660d981cd(file_id, "<dev string:x30e>");
    }
  }

  if(file_id != -1) {
    function_de6ee02f9fb0e262(var_4d9b4800f5a3930c + "<dev string:x6d>" + file_name);
    function_9c33c17f1c093741(file_id);
  }
}

# /