/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_21f6168ac622f17e.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1d517e4b72132535;
#using script_2399696a9d953451;
#using script_260830c4068c44eb;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_2ac9beb1e2a3768f;
#using script_2bf5529af94c9a0;
#using scripts\mp\ob\systems\ob_locksandkeys.gsc;
#using script_3016732d4c7eef02;
#using script_33e3590e7eb028f3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using script_3baaedef64f29ab7;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4cd4ef577b89a116;
#using script_4eee71e010baa1aa;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using scripts\mp\objective_marker_bundle_helper_mp.gsc;
#using script_5fc1b76d5342bc8c;
#using script_5fe72c07c7c7fc91;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using script_6549c4611bbb9960;
#using script_66878054d141dbc0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_72c560c01b74f3db;
#using script_76a9469bdb2c8bb1;
#using script_7b1e082b2533e255;
#using scripts\anim\shared;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\ai_lookat;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\math;
#using scripts\common\save;
#using scripts\common\scene;
#using scripts\common\screens;
#using scripts\common\scriptable;
#using scripts\common\scripted_widgets;
#using scripts\common\swim_common;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;
#using scripts\mp\coop;
#using scripts\mp\emp_debuff;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\loot\common_item_ammo;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\radiation;
#using scripts\mp\weapons;

#namespace namespace_3e6626bdf8d0fbba;

function player_setup(params) {
  ob_gametype_story_mission::function_bdbb24f577154fa7("sat_wingsuit_ob_sm", 1);
  knife = makeweapon("sat_me_knife_mp");
  item_weapon::function_40e1cbd0e1f47d1a(knife, 2);
}

function function_6580b97e11295b79() {}

function function_34a3d0cff5de2d7d() {
  if(utility::flag("flag_area_denial_zone_init_complete") && isarray(level.var_117f58399f256fb6.var_a7391b703cb9fd3)) {
    foreach(radiation in level.var_117f58399f256fb6.var_a7391b703cb9fd3) {
      level.var_117f58399f256fb6.var_a7391b703cb9fd3 = arrayremove(level.var_117f58399f256fb6.var_a7391b703cb9fd3, radiation);
      radiation radiation::destroy();
    }
  }
}

function function_fe0b04783865b1e7(var_16728df27a59954d) {
  self notify(#"hash_6addeb8d17960e65");
  self endon(#"hash_6addeb8d17960e65");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  while(isDefined(var_16728df27a59954d)) {
    a_players = ob_story_mission_utils::function_5d03384bb6625b2e();
    var_c82e00cb432f0666 = sortbydistancecullbyradius(a_players, var_16728df27a59954d.origin, var_16728df27a59954d.radius);

    foreach(player in a_players) {
      if(!arraycontains(var_c82e00cb432f0666, player)) {
        player notify(#"hash_3e3a4c0ff24d6c0");
      }
    }

    wait 1;
  }
}

function function_7da3d7491a75f0a8(a_structs, var_f49262f59ad113b3, var_5c81841369a17676 = 0.2) {
  level endon(#"OB_GEMINI_CABIN_BARRAGE_COMPLETE");
  player = self;

  if(!isDefined(a_structs) || a_structs.size <= 0) {
    iprintln("<dev string:x24>");

    return;
  }

  if(!isarray(a_structs)) {
    a_structs = [a_structs];
  }

  while(!isDefined(level.var_2fe4b1e7f416da36)) {
    wait 0.1;
  }

  while(true) {
    if(player utility::ent_flag("player_in_adz") && player function_bfc100cd304ce8d2()) {
      wait var_5c81841369a17676;
      i = randomint(a_structs.size);
      coop::teleport_player(player, a_structs[i]);
    }

    wait 0.5;
  }
}

function function_bfc100cd304ce8d2() {
  player = self;
  var_dac75f4116c98678 = undefined;
  var_f1d15ddbe0d00619 = undefined;

  switch (level.var_2fe4b1e7f416da36) {
    case #"hash_ed156e54800b5a8e":
      var_dac75f4116c98678 = level.var_3fda6558f07648ce.origin;
      var_f1d15ddbe0d00619 = 3111696;
      break;
    case #"hash_3e51565afccd6946":
      var_dac75f4116c98678 = level.var_8eaf623a9c2bee66.origin;
      var_f1d15ddbe0d00619 = 14776336;
      break;
    case #"hash_a8b4265e671b26e3":
      var_dac75f4116c98678 = level.var_b2bfddd3241c7b59.origin;
      var_f1d15ddbe0d00619 = 7311616;
      break;
  }

  if(!isDefined(var_dac75f4116c98678) || !isDefined(var_f1d15ddbe0d00619)) {
    return false;
  }

  dist = distance2dsquared(player.origin, var_dac75f4116c98678);

  if(dist >= var_f1d15ddbe0d00619) {
    return true;
  }

  return false;
}

function function_493684a608913f17() {}

function function_e9681bbfa6c91f07() {
  activity_instance = self;
  var_992d4e41399d10ef = utility::getStruct("s_tunnels_anteroom_ability_case_01", "targetname");

  if(isDefined(var_992d4e41399d10ef)) {
    if(!isDefined(var_992d4e41399d10ef.angles)) {
      var_992d4e41399d10ef.angles = (0, 0, 0);
    }

    if(isDefined(var_992d4e41399d10ef)) {
      activity_instance thread ob_story_mission_utils::function_516cfe2bb1eed11f(var_992d4e41399d10ef.origin, "super_survival_life_drain", "super_drone_launcher", "default", var_992d4e41399d10ef.angles);
    }
  }
}

function function_501b62568cd67932() {
  activity_instance = self;
  var_992d4e41399d10ef = utility::getStruct("s_tunnels_mine_ability_case_01", "targetname");

  if(isDefined(var_992d4e41399d10ef)) {
    if(!isDefined(var_992d4e41399d10ef.angles)) {
      var_992d4e41399d10ef.angles = (0, 0, 0);
    }

    activity_instance thread ob_story_mission_utils::function_516cfe2bb1eed11f(var_992d4e41399d10ef.origin, "super_teleport", undefined, "tactical", var_992d4e41399d10ef.angles);
  }
}

function function_139e7e4c5feaaa9d() {
  activity_instance = self;
  var_992d4e41399d10ef = utility::getStruct("s_ability_case_underground", "targetname");

  if(isDefined(var_992d4e41399d10ef)) {
    if(!isDefined(var_992d4e41399d10ef.angles)) {
      var_992d4e41399d10ef.angles = (0, 0, 0);
    }

    var_4f5ed47fac4c0f11 = {
      #delay: 2, #endon_string: "flag_underground_completed", #var_a9496e34ebda5db: &"sat_ob/hint_bubble_shield_gamepad", #var_b53628100ef29954: &"sat_ob/hint_bubble_shield_kbm", #var_6b5540ee0d534b31: "hint_bubble_shield", #equipment_ref: "super_bubble_shield"};
    activity_instance thread ob_story_mission_utils::function_516cfe2bb1eed11f(var_992d4e41399d10ef.origin, "super_survival_life_drain", "super_bubble_shield", "default", var_992d4e41399d10ef.angles, undefined, undefined, var_4f5ed47fac4c0f11);
  }
}

function function_2566c2c723955fa5() {}

function function_a91d3ea2a794cb12(var_9c1a5bf92e81ce5b) {
  level endon(#"game_ended");
  player = self;
  player endon(#"disconnect", #"hash_5394c05476669f37");

  if(isDefined(player.var_7578dec0f44f0145)) {
    return;
  }

  player.var_7578dec0f44f0145 = spawnStruct();
  player.var_7578dec0f44f0145.var_1c5d1f639385aa8a = 1;
  waitframe();
  player.var_7578dec0f44f0145.struct_array = function_dcbcae7678809479(var_9c1a5bf92e81ce5b);
  player.var_7578dec0f44f0145.obj_id = player function_bd37bec66d719885(player.var_7578dec0f44f0145.struct_array[0].origin);
  waitframe();
  player childthread function_a4dd5afd504581af();
  player childthread function_a943af5a6a61da97();
  player childthread function_99c88251b79b9058();
  player childthread function_9002581ee8a91e98();
  z_offset = 48;
  var_c7b1aae8162d8b58 = 0;
  var_a86c88c7c43c1148 = "flag_tunnels_anteroom_located";

  while(var_c7b1aae8162d8b58 < player.var_7578dec0f44f0145.struct_array.size) {
    if(level utility::flag("flag_tunnels_solitary_complete")) {
      var_9cb9f3eadb9fffe0 = 30;
    } else {
      var_9cb9f3eadb9fffe0 = 20;
    }

    objidpoolmanager::update_objective_position(player.var_7578dec0f44f0145.obj_id, player.var_7578dec0f44f0145.struct_array[var_c7b1aae8162d8b58].origin + (0, 0, z_offset));
    player childthread function_7a19f3b18cf7118f(var_9cb9f3eadb9fffe0, var_a86c88c7c43c1148, "notify_gemini_tunnels_nag_player");

    if(var_c7b1aae8162d8b58 - 2 >= 0) {
      level childthread function_2fc6e000cdb0e31e(player.var_7578dec0f44f0145, player, var_c7b1aae8162d8b58 - 2);
    }

    level childthread function_1f4a1bb61fd7c3de(player.var_7578dec0f44f0145, player, var_c7b1aae8162d8b58);
    player.var_7578dec0f44f0145 waittill(#"update_objective_position", var_c7b1aae8162d8b58);
    var_c7b1aae8162d8b58++;
  }

  if(isDefined(player.var_7578dec0f44f0145)) {
    player function_18430f521ce49eca();
    player.var_7578dec0f44f0145 = undefined;
  }

  player notify(#"hash_5394c05476669f37");
}

function private function_bd37bec66d719885(obj_origin) {
  player = self;
  player endon(#"death_or_disconnect");
  z_offset = 48;
  obj_id = objective_marker_bundle_helper_mp::mp_createobjectivemarkerfrombundlexhash(%"hash_278b31a6010fa171");
  objidpoolmanager::objective_set_play_intro(obj_id, 0);
  objidpoolmanager::objective_set_play_outro(obj_id, 0);
  objidpoolmanager::update_objective_position(obj_id, obj_origin + (0, 0, z_offset));
  objidpoolmanager::function_47538e88c008b84b(obj_id);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  player thread function_1090e73af055171c(obj_id);
  return obj_id;
}

function private function_1090e73af055171c(obj_id) {
  player = self;
  player endon(#"hash_f532810665d10e07");
  player waittill(#"death_or_disconnect");

  if(!objidpoolmanager::function_fb05d646a96ed99e(obj_id)) {
    objidpoolmanager::returnobjectiveid(obj_id);
  }
}

function private function_b8875dd873572315() {
  player = self;
  player endon(#"death_or_disconnect");

  if(!isDefined(player.var_7578dec0f44f0145) || !isDefined(player.var_7578dec0f44f0145.obj_id)) {
    return;
  }

  objidpoolmanager::function_47538e88c008b84b(player.var_7578dec0f44f0145.obj_id);
  function_2b8e3d3ae2a6414a(player.var_7578dec0f44f0145.obj_id, 1);
  ob_story_mission_utils::function_e7dea8423bedc2b6(player.var_7578dec0f44f0145.obj_id, level.players);
}

function private function_706ced214bbe6fc4() {
  player = self;
  player endon(#"death_or_disconnect");

  if(!isDefined(player.var_7578dec0f44f0145) || !isDefined(player.var_7578dec0f44f0145.obj_id)) {
    return;
  }

  objidpoolmanager::objective_playermask_addshowplayer(player.var_7578dec0f44f0145.obj_id, player);
  function_2b8e3d3ae2a6414a(player.var_7578dec0f44f0145.obj_id, 0);
}

function private function_18430f521ce49eca() {
  player = self;
  player endon(#"death_or_disconnect");

  if(!isDefined(player.var_7578dec0f44f0145) || !isDefined(player.var_7578dec0f44f0145.obj_id)) {
    return;
  }

  ob_story_mission_utils::function_6c52650cb36dd9d3(player.var_7578dec0f44f0145.obj_id, [player]);

  if(!objidpoolmanager::function_fb05d646a96ed99e(player.var_7578dec0f44f0145.obj_id)) {
    objidpoolmanager::returnobjectiveid(player.var_7578dec0f44f0145.obj_id);
  }

  player notify(#"hash_f532810665d10e07");
}

function private function_a4dd5afd504581af() {
  player = self;
  player endon(#"disconnect", #"hash_5394c05476669f37");
  level utility::flag_wait("flag_tunnels_anteroom_located");

  if(isDefined(player.var_7578dec0f44f0145)) {
    objidpoolmanager::objective_set_play_intro(player.var_7578dec0f44f0145.obj_id, 0);
    objidpoolmanager::objective_set_play_outro(player.var_7578dec0f44f0145.obj_id, 0);
    waitframe();
    player function_706ced214bbe6fc4();
  }
}

function private function_99c88251b79b9058() {
  player = self;
  player endon(#"disconnect", #"hash_5394c05476669f37");
  level endon(#"flag_tunnels_anteroom_complete");
  player utility::ent_flag_wait("flag_ent_tunnels_prison_player_died");

  if(isDefined(player.var_7578dec0f44f0145)) {
    player function_18430f521ce49eca();
    player.var_7578dec0f44f0145 = undefined;
  }

  player notify(#"hash_5394c05476669f37");
}

function private function_9002581ee8a91e98() {
  player = self;
  player endon(#"disconnect", #"hash_5394c05476669f37");
  level utility::flag_wait("flag_tunnels_anteroom_catchup_complete");

  if(isDefined(player.var_7578dec0f44f0145)) {
    player function_18430f521ce49eca();
    player.var_7578dec0f44f0145 = undefined;
  }

  player notify(#"hash_5394c05476669f37");
}

function private function_a943af5a6a61da97() {
  player = self;
  player endon(#"disconnect", #"hash_5394c05476669f37");
  player utility::ent_flag_wait_any("flag_trig_tunnels_prison_transition_complete", "flag_ent_tunnels_anteroom_player_entered");

  if(isDefined(player.var_7578dec0f44f0145)) {
    player function_18430f521ce49eca();
    player.var_7578dec0f44f0145 = undefined;
  }

  player notify(#"hash_5394c05476669f37");
}

function private function_7a19f3b18cf7118f(var_9cb9f3eadb9fffe0 = 30, var_a86c88c7c43c1148, var_3d6f3f82399832aa) {
  player = self;
  player endon(#"disconnect", #"hash_5394c05476669f37");
  player.var_7578dec0f44f0145 endon(#"update_objective_position");

  if(isDefined(player.var_7578dec0f44f0145)) {
    player function_b8875dd873572315();
  }

  if(player.var_7578dec0f44f0145.var_1c5d1f639385aa8a) {
    if(getdvarint(@ "hash_ba456a5b60ed68f8", 0)) {
      var_9cb9f3eadb9fffe0 = 1;
    } else if(isDefined(var_a86c88c7c43c1148) && utility::flag(var_a86c88c7c43c1148)) {
      if(var_9cb9f3eadb9fffe0 > 1) {
        var_9cb9f3eadb9fffe0 *= 0.5;
      }
    }

    wait var_9cb9f3eadb9fffe0;

    if(isDefined(var_3d6f3f82399832aa)) {
      player notify(var_3d6f3f82399832aa);
    }
  } else if(isDefined(var_a86c88c7c43c1148) && utility::flag(var_a86c88c7c43c1148) || getdvarint(@ "hash_ba456a5b60ed68f8", 0)) {
    wait 1;
  } else {
    wait 3;
  }

  if(isDefined(player.var_7578dec0f44f0145)) {
    objidpoolmanager::objective_set_play_intro(player.var_7578dec0f44f0145.obj_id, 0);
    objidpoolmanager::objective_set_play_outro(player.var_7578dec0f44f0145.obj_id, 0);
    waitframe();
    player function_706ced214bbe6fc4();
  }
}

function function_1e590b97eb1115f() {}

function function_508164fb69acf840(var_9c1a5bf92e81ce5b, player, z_offset = 48, var_9cb9f3eadb9fffe0 = 0, var_3d6f3f82399832aa) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");

  if(!isDefined(player.var_b562cf166ddfb76b)) {
    player.var_b562cf166ddfb76b = spawnStruct();
  }

  player.var_b562cf166ddfb76b.var_1c5d1f639385aa8a = 1;
  player.var_b562cf166ddfb76b.struct_array = function_dcbcae7678809479(var_9c1a5bf92e81ce5b);
  player.var_b562cf166ddfb76b.obj_id = function_70fecc661764c00a(player.var_b562cf166ddfb76b.struct_array[0].origin, [player], z_offset, undefined, undefined, "active");
  ob_story_mission_utils::function_f8ad706c61de1955(player.var_b562cf166ddfb76b.obj_id, level.players);
  var_c7b1aae8162d8b58 = 0;
  waitframe();

  while(var_c7b1aae8162d8b58 < player.var_b562cf166ddfb76b.struct_array.size) {
    objidpoolmanager::update_objective_position(player.var_b562cf166ddfb76b.obj_id, player.var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].origin + (0, 0, z_offset));
    activity_instance childthread function_f4c235c4db66fd34(player, var_9cb9f3eadb9fffe0, undefined, undefined, var_3d6f3f82399832aa);

    if(var_c7b1aae8162d8b58 - 2 >= 0) {
      level childthread function_2fc6e000cdb0e31e(player.var_b562cf166ddfb76b, player, var_c7b1aae8162d8b58 - 2);
    }

    level childthread function_1f4a1bb61fd7c3de(player.var_b562cf166ddfb76b, player, var_c7b1aae8162d8b58);
    player.var_b562cf166ddfb76b waittill(#"update_objective_position", var_c7b1aae8162d8b58);
    var_c7b1aae8162d8b58++;
  }

  ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
}

function function_70fecc661764c00a(obj_struct, player, z_offset = 48, str_key = "script_noteworthy", var_a88efda3ed4a07b = "sat_ob_objectivemarker_location", var_5c1e2edd181eedfc = "current", var_a5963fd6f5dfd4e1 = 0) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  var_56afad12f2e025e3 = undefined;

  if(isvector(obj_struct)) {
    var_56afad12f2e025e3 = obj_struct;
  } else if(isstruct(obj_struct)) {
    var_f5594f9951890a3d = obj_struct;
    var_56afad12f2e025e3 = var_f5594f9951890a3d.origin;
  } else {
    var_f5594f9951890a3d = utility::getStruct(obj_struct, str_key);
    var_56afad12f2e025e3 = var_f5594f9951890a3d.origin;

    if(!isDefined(var_f5594f9951890a3d)) {
      assertmsg("<dev string:x5c>" + str_key + "<dev string:x72>" + obj_struct);
    }
  }

  a_players = undefined;

  if(isDefined(player)) {
    if(isarray(player)) {
      a_players = player;
    } else {
      a_players = [player];
    }
  }

  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_56afad12f2e025e3, z_offset, a_players, var_a88efda3ed4a07b, var_a5963fd6f5dfd4e1, 0, 0);
  objective_state(obj_id, var_5c1e2edd181eedfc);

  if(player && !isarray(player)) {
    player thread function_9c749c3cb88a743c(obj_id);
  }

  return obj_id;
}

function function_b811ad4b7f403c2c(obj_struct, player, z_offset = 48, str_key = "script_noteworthy", var_9cb9f3eadb9fffe0 = 30, var_8d9e784788b733bd, var_3d6f3f82399832aa, var_a5963fd6f5dfd4e1 = 0) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");

  if(isDefined(var_8d9e784788b733bd)) {
    if(isarray(var_8d9e784788b733bd)) {
      foreach(ent_flag in var_8d9e784788b733bd) {
        if(player utility::ent_flag(ent_flag)) {
          return;
        }

        player endon(ent_flag);
      }
    } else {
      if(player utility::ent_flag(var_8d9e784788b733bd)) {
        return;
      }

      player endon(var_8d9e784788b733bd);
    }
  }

  var_b562cf166ddfb76b = player.var_b562cf166ddfb76b;
  var_b562cf166ddfb76b.obj_id = function_70fecc661764c00a(obj_struct, player, z_offset, str_key, undefined, "active");

  if(isDefined(var_b562cf166ddfb76b)) {
    activity_instance ob_story_mission_utils::function_f8ad706c61de1955(var_b562cf166ddfb76b.obj_id, level.players);
  }

  wait var_9cb9f3eadb9fffe0;

  if(isDefined(var_3d6f3f82399832aa)) {
    player notify(var_3d6f3f82399832aa);
  }

  if(isDefined(var_b562cf166ddfb76b)) {
    if(var_a5963fd6f5dfd4e1) {
      objidpoolmanager::objective_set_play_intro(var_b562cf166ddfb76b.obj_id, 1);
      objidpoolmanager::objective_set_play_outro(var_b562cf166ddfb76b.obj_id, 1);
    } else {
      objidpoolmanager::objective_set_play_intro(var_b562cf166ddfb76b.obj_id, 0);
      objidpoolmanager::objective_set_play_outro(var_b562cf166ddfb76b.obj_id, 0);
    }

    waitframe();
    ob_story_mission_utils::function_b4f8ffb53f1b8f04(var_b562cf166ddfb76b.obj_id, [player]);
  }
}

function private function_f4c235c4db66fd34(player, var_9cb9f3eadb9fffe0 = 30, var_a86c88c7c43c1148, flag_endon, var_3d6f3f82399832aa) {
  var_b562cf166ddfb76b = player.var_b562cf166ddfb76b;
  var_b562cf166ddfb76b endon(#"update_objective_position");

  if(isDefined(flag_endon)) {
    if(utility::flag(flag_endon)) {
      return;
    }

    level endon(flag_endon);
  }

  if(isDefined(var_b562cf166ddfb76b)) {
    ob_story_mission_utils::function_f8ad706c61de1955(var_b562cf166ddfb76b.obj_id, level.players);
  }

  if(var_b562cf166ddfb76b.var_1c5d1f639385aa8a) {
    if(isDefined(var_a86c88c7c43c1148) && utility::flag(var_a86c88c7c43c1148) || getdvarint(@ "hash_ba456a5b60ed68f8", 0)) {
      if(var_9cb9f3eadb9fffe0 > 1) {
        var_9cb9f3eadb9fffe0 *= 0.5;
      }
    }

    wait var_9cb9f3eadb9fffe0;

    if(isDefined(var_3d6f3f82399832aa)) {
      player notify(var_3d6f3f82399832aa);
    }
  } else if(isDefined(var_a86c88c7c43c1148) && utility::flag(var_a86c88c7c43c1148) || getdvarint(@ "hash_ba456a5b60ed68f8", 0)) {
    wait 1;
  } else {
    wait 3;
  }

  if(isDefined(var_b562cf166ddfb76b)) {
    objidpoolmanager::objective_set_play_intro(var_b562cf166ddfb76b.obj_id, 0);
    objidpoolmanager::objective_set_play_outro(var_b562cf166ddfb76b.obj_id, 0);
    waitframe();
    ob_story_mission_utils::function_b4f8ffb53f1b8f04(var_b562cf166ddfb76b.obj_id, [player]);
  }
}

function private function_2fc6e000cdb0e31e(var_b562cf166ddfb76b, player, var_c7b1aae8162d8b58) {
  player notify(#"hash_1e9ed8c6dc4e8a3b");
  player endon(#"hash_1e9ed8c6dc4e8a3b");
  var_7ae605d773736268 = squared(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].radius);

  while(distancesquared(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].origin, player.origin) > var_7ae605d773736268) {
    waitframe();
  }

  if(isDefined(var_b562cf166ddfb76b)) {
    if(getdvarint(@ "hash_ba456a5b60ed68f8", 0)) {
      iprintlnbold("<dev string:x75>");
    }

    var_b562cf166ddfb76b notify(#"update_objective_position", var_c7b1aae8162d8b58);
    var_b562cf166ddfb76b.var_1c5d1f639385aa8a = 0;
  }
}

function private function_1f4a1bb61fd7c3de(var_b562cf166ddfb76b, player, var_c7b1aae8162d8b58) {
  player notify(#"hash_995d51abce8498f9");
  player endon(#"hash_995d51abce8498f9");
  player endon(#"death_or_disconnect");

  if(isDefined(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].script_flag_wait)) {
    level utility::flag_wait(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].script_flag_wait);
  } else {
    var_7ae605d773736268 = squared(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].radius);

    if(!isDefined(player) || !isDefined(player.origin)) {
      return;
    }

    while(distancesquared(var_b562cf166ddfb76b.struct_array[var_c7b1aae8162d8b58].origin, player.origin) > var_7ae605d773736268) {
      if(!isDefined(player) || !isDefined(player.origin)) {
        return;
      }

      waitframe();
    }
  }

  if(isDefined(var_b562cf166ddfb76b)) {
    if(getdvarint(@ "hash_ba456a5b60ed68f8", 0)) {
      iprintlnbold("<dev string:xa0>");
    }

    var_b562cf166ddfb76b notify(#"update_objective_position", var_c7b1aae8162d8b58);
    var_b562cf166ddfb76b.var_1c5d1f639385aa8a = 1;
  }
}

function private function_dcbcae7678809479(var_3ca8aff3d1e9fc14) {
  struct_array = [];
  var_a7e592730ca3725f = utility::getStruct(var_3ca8aff3d1e9fc14, "script_noteworthy");

  while(true) {
    struct_array[struct_array.size] = var_a7e592730ca3725f;

    if(!isDefined(var_a7e592730ca3725f.target)) {
      break;
    }

    var_4284f14914bb21db = utility::getStruct(var_a7e592730ca3725f.target, "targetname");

    if(!isDefined(var_4284f14914bb21db)) {
      return;
    }

    var_a7e592730ca3725f = var_4284f14914bb21db;
    waitframe();
  }

  return struct_array;
}

function function_7a621dc87829fa67(var_23282659da705907, z_offset = 80, a_players, var_a88efda3ed4a07b = "sat_ob_objectivemarker_storymissionmain") {
  if(!self.var_b8a81212f5cac515) {
    self.var_b8a81212f5cac515 = [];
  }

  obj_id = namespace_d7fa4530141146a5::function_de87bf7072515cd3(var_a88efda3ed4a07b);
  self.var_b8a81212f5cac515[self.var_b8a81212f5cac515.size] = obj_id;
  objidpoolmanager::objective_set_play_intro(obj_id, 0);
  objidpoolmanager::objective_set_play_outro(obj_id, 0);
  waitframe();
  objidpoolmanager::update_objective_onentity(obj_id, var_23282659da705907);
  objidpoolmanager::update_objective_setzoffset(obj_id, z_offset);
  ob_story_mission_utils::function_b4f8ffb53f1b8f04(obj_id, a_players);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  return obj_id;
}

function function_9c749c3cb88a743c(obj_id) {
  self notify(#"hash_b96c0fba871cf02f");
  self endon(#"hash_b96c0fba871cf02f");
  player = self;
  player waittill(#"disconnect");

  if(obj_id && !objidpoolmanager::function_fb05d646a96ed99e(obj_id)) {
    objidpoolmanager::returnobjectiveid(obj_id);
  }
}

function function_c346435ed6d8395e(var_49b30b1eee2bf508, var_bd2b115cd32ceec8, var_d848490afb75da8c = 256, timeout = 15) {
  level endon(#"game_ended");

  if(!isDefined(var_b865f83464c149eb)) {
    var_b865f83464c149eb = [];
  }

  var_8798ee0eb1388ac1 = var_d848490afb75da8c;
  timer = timeout;
  var_5f8953f62f14ab88 = 0;

  if(isDefined(var_bd2b115cd32ceec8.radius)) {
    var_8798ee0eb1388ac1 = var_bd2b115cd32ceec8.radius;
  }

  if(isDefined(var_bd2b115cd32ceec8)) {
    if(isstruct(var_bd2b115cd32ceec8) || isent(var_bd2b115cd32ceec8)) {
      while(true) {
        var_dce79ddf9e318abd = ob_story_mission_utils::function_5d03384bb6625b2e();
        var_b865f83464c149eb = getplayersinradius(var_bd2b115cd32ceec8.origin, var_8798ee0eb1388ac1, undefined, 1);

        switch (var_b865f83464c149eb.size) {
          case 0:
            timer = timeout;
            var_5f8953f62f14ab88 = 0;
            break;
          case 1:
            if(var_b865f83464c149eb.size < var_dce79ddf9e318abd.size) {
              var_5f8953f62f14ab88 = 1;
            } else if(var_b865f83464c149eb.size == var_dce79ddf9e318abd.size) {
              utility::flag_set(var_49b30b1eee2bf508);
              return;
            }

            break;
          case 2:
          case 3:
          case 4:
          case 5:
            utility::flag_set(var_49b30b1eee2bf508);
            return;
          default:

            iprintlnbold("<dev string:xca>");

            break;
        }

        wait 1;

        if(var_5f8953f62f14ab88 == 1) {
          timer -= 1;
        }

        if(timer <= 0) {
          iprintlnbold("<dev string:xfd>");

          utility::flag_set(var_49b30b1eee2bf508);
          var_5f8953f62f14ab88 = 0;
          return;
        }
      }
    }

    return;
  }

  iprintlnbold("<dev string:x12b>");

  return;
}

function function_8ff6409d7606f259(player, var_8255c570fc13ae61, z_offset, var_a88efda3ed4a07b, var_ac2c0371b649d62e, flag_endon, timeout, distance_threshold = 1000, var_8d9feb37b0cd4b83 = 0) {
  player endon(#"disconnect");
  activity_instance = self;

  if(!isDefined(var_8255c570fc13ae61)) {
    iprintln("<dev string:x150>");

    return;
  }

  var_ac2c0371b649d62e = var_ac2c0371b649d62e ?? player;
  var_ac2c0371b649d62e endon(flag_endon);

  if(isvector(var_8255c570fc13ae61)) {
    activity_instance thread function_d70a05f5303797f(player, var_8255c570fc13ae61, z_offset, var_ac2c0371b649d62e, flag_endon, timeout, var_8d9feb37b0cd4b83);
  } else {
    activity_instance thread function_9bc337e1709b11a3(player, var_8255c570fc13ae61, z_offset, var_ac2c0371b649d62e, flag_endon, timeout);
    var_8255c570fc13ae61 = var_8255c570fc13ae61.origin;
  }

  var_5988382a72613f3c = 0;

  if(distance_threshold >= 0) {
    while(true) {
      if(!var_5988382a72613f3c && distance2dsquared(player.origin, var_8255c570fc13ae61) < squared(distance_threshold)) {
        player notify(#"show_objective_waypoint");
        var_5988382a72613f3c = 1;
      } else if(var_5988382a72613f3c && distance2dsquared(player.origin, var_8255c570fc13ae61) >= squared(distance_threshold)) {
        player notify(#"hide_objective_waypoint");
        var_5988382a72613f3c = 0;
      }

      waitframe();
    }

    return;
  }

  player notify(#"show_objective_waypoint");
}

function function_d70a05f5303797f(player, obj_origin, z_offset, var_ac2c0371b649d62e, flag_endon, timeout, var_8d9feb37b0cd4b83) {
  if(isDefined(timeout)) {
    player endon(#"disconnect");
  }

  activity_instance = self;
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(obj_origin, z_offset, [player], undefined, var_8d9feb37b0cd4b83);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  objective_state(obj_id, "active");

  while(true) {
    if(!isent(player) || !isent(var_ac2c0371b649d62e)) {
      break;
    }

    msg = utility::waittill_any_ents_return(player, "show_objective_waypoint", var_ac2c0371b649d62e, flag_endon);

    if(!arraycontains(activity_instance.var_b8a81212f5cac515, obj_id)) {
      break;
    }

    if(msg == flag_endon) {
      ob_story_mission_utils::function_356faab252b1720a(obj_id, [player]);
      break;
    }

    objective_state(obj_id, "current");

    if(isDefined(timeout)) {
      result = utility::function_22939e0bc589604e(timeout, player, "death", player, "hide_objective_waypoint", var_ac2c0371b649d62e, flag_endon);
    } else {
      result = utility::waittill_any_ents_return_params(player, "death", player, "hide_objective_waypoint", var_ac2c0371b649d62e, flag_endon);
    }

    objective_state(obj_id, "active");

    if(result["message"] == flag_endon || result["message"] == "timeout") {
      ob_story_mission_utils::function_356faab252b1720a(obj_id, [player]);
      break;
    }
  }
}

function function_9bc337e1709b11a3(player, var_23282659da705907, z_offset, var_ac2c0371b649d62e, flag_endon, timeout) {
  activity_instance = self;
  obj_id = player ob_story_mission_utils::function_804834359f20ef5a(var_23282659da705907, z_offset, [player]);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  objective_state(obj_id, "active");

  while(true) {
    msg = utility::waittill_any_ents_return(player, "show_objective_waypoint", var_ac2c0371b649d62e, flag_endon);

    if(msg == flag_endon) {
      ob_story_mission_utils::function_356faab252b1720a(obj_id, [player]);
      break;
    }

    objective_state(obj_id, "current");

    if(isDefined(timeout)) {
      result = utility::function_22939e0bc589604e(timeout, player, "death", player, "hide_objective_waypoint", var_ac2c0371b649d62e, flag_endon);
    } else {
      result = utility::waittill_any_ents_return_params(player, "death", player, "hide_objective_waypoint", var_ac2c0371b649d62e, flag_endon);
    }

    objective_state(obj_id, "active");

    if(result["message"] == flag_endon || result["message"] == "timeout") {
      ob_story_mission_utils::function_356faab252b1720a(obj_id, [player]);
      break;
    }
  }
}

function function_51abe74c06f0d1de() {}

function function_cb22040a105c067c(var_2be7acb48382282c = 0) {
  var_dd0de8be86c399a4 = getEntArray("cabin_breakable_wall_scr", #targetname);

  foreach(var_bd04b002ae623bb2 in var_dd0de8be86c399a4) {
    if(var_2be7acb48382282c) {
      function_1b58e4f70c369583(var_bd04b002ae623bb2);
      continue;
    }

    if(!var_bd04b002ae623bb2.var_6d2261292da7de78) {
      function_1b58e4f70c369583(var_bd04b002ae623bb2);
      break;
    }
  }
}

function private function_1b58e4f70c369583(var_bd04b002ae623bb2) {
  if(!var_bd04b002ae623bb2.var_6d2261292da7de78) {
    var_bd04b002ae623bb2.var_6d2261292da7de78 = 1;
    var_c81e88e3869679e1 = utility::getStructArray(var_bd04b002ae623bb2.script_noteworthy + "_attackpoint", "targetname");
    attractor = utility::getStruct(var_bd04b002ae623bb2.script_noteworthy + "_attractor", "targetname");
    var_bd04b002ae623bb2.Barrier = getEnt(var_bd04b002ae623bb2.script_noteworthy + "_barrier", #targetname);
    var_bd04b002ae623bb2 setCanDamage(1);
    var_bd04b002ae623bb2.health = 140;
    player_team = function_29dfb8ef412360e0();

    if(!isDefined(attractor)) {
      attractor = var_bd04b002ae623bb2;
    }

    if(!isDefined(attractor.angles)) {
      attractor.angles = (0, 0, 0);
    }

    var_bd04b002ae623bb2.attractor = zombie_attractor_manager::add_attractor(attractor, 2, 450, 1, undefined, &function_168a50a87de78300, undefined, player_team);
    zombie_attractor_manager::function_a46b4b348405aec3(var_bd04b002ae623bb2.attractor, var_c81e88e3869679e1);
    zombie_attractor_manager::function_a2aab3762aaa055f(var_bd04b002ae623bb2.attractor, attractor.origin + (0, 0, 32), (16, 32, 32), attractor.angles);
    var_bd04b002ae623bb2.attractor.var_9aaae8ef943ddb6a = var_bd04b002ae623bb2;
    var_bd04b002ae623bb2 childthread function_a12771d68d12c2d7(var_bd04b002ae623bb2.attractor, var_c81e88e3869679e1, 0);
  }
}

function private function_a12771d68d12c2d7(attractor, var_c81e88e3869679e1, var_6af945c8e95c7e11 = 0) {
  self endon(#"destroyed");
  self.count = 0;
  var_913d00236714a01d = 3;
  self.var_57b23dfe8b243c52 = 0;
  self.var_9080ef8ca0ff19ef = 0;
  function_6635be19a7c4ff1b(self.script_noteworthy + "_portal", 0);

  while(true) {
    self waittill(#"damage", amount, attacker, direction, point, damage_type, modelname, tagname, partname, idflags, objweapon);

    if(!ob::nightmare()) {
      if(arraycontains(level.players, attacker) || attacker.classname == "script_vehicle") {
        self.health += amount;

        iprintln("<dev string:x19d>" + string(self.health));

        continue;
      }
    }

    if(self.health <= 98 && self.var_57b23dfe8b243c52 == 0) {
      self.var_57b23dfe8b243c52 = 1;
      self setscriptablepartstate("main", "damaged");
      function_6635be19a7c4ff1b(self.script_noteworthy + "_portal", 1);
    }

    if(self.health <= 0) {
      if(self.count < var_913d00236714a01d) {
        self.health = 1;
      } else if(var_6af945c8e95c7e11) {
        var_78ea831d67ecf720 = zombie_attractor_manager::function_c9e40c55fa068d00(attractor).size == var_c81e88e3869679e1.size;

        if(var_78ea831d67ecf720) {
          break;
        }
      } else {
        break;
      }
    }

    iprintln("<dev string:x19d>" + string(self.health));

    self notify(#"hash_98a30199d21a9b0b");
    self.count++;
  }

  self.var_9080ef8ca0ff19ef = 1;
  self setscriptablepartstate("main", "dead");
  self.Barrier hide();
  function_3df71e728f6a208e();
}

function function_3df71e728f6a208e(shouldrumble = 1) {
  if(!isDefined(self.Barrier)) {
    self.Barrier = getEnt(self.script_noteworthy + "_barrier", #targetname);
  }

  if(!self.var_57b23dfe8b243c52) {
    self.var_57b23dfe8b243c52 = 1;
    self setscriptablepartstate("main", "damaged");
  }

  if(!self.var_9080ef8ca0ff19ef) {
    self.var_9080ef8ca0ff19ef = 1;
    self setscriptablepartstate("main", "dead");
    self.Barrier hide();
  }

  self.Barrier connectpaths();

  if(isDefined(self.attractor)) {
    zombie_attractor_manager::remove_attractor(self.attractor);
  }

  if(shouldrumble) {
    earthquake(0.5, 1, self.origin, 550);
    playrumbleonposition("grenade_rumble", self.origin);
  }
}

function function_cf2cc5972c63bd9e() {
  var_dd0de8be86c399a4 = getEntArray("cabin_breakable_wall_scr", #targetname);

  foreach(var_3137aca17277e7ed in var_dd0de8be86c399a4) {
    var_3137aca17277e7ed notify(#"destroyed");
    var_3137aca17277e7ed function_3df71e728f6a208e();
  }
}

function private function_168a50a87de78300(attractor, zombie) {
  low_classname = tolower(zombie.classname);

  if(ob::nightmare()) {
    return 0;
  }

  if(!issubstr(low_classname, "zombie_base")) {
    return 0;
  }

  if(zombie utility::ent_flag_exist("flag_cabin_barrage_zombie_inside") && zombie utility::ent_flag("flag_cabin_barrage_zombie_inside")) {
    return 0;
  }

  if(isDefined(zombie.var_bd22ba6c600a23a3)) {
    return 0;
  }

  if(isDefined(level.players)) {
    player = function_47c86977a18df38b(level.players, zombie.origin, 3500);
    var_acfc650bbc746415 = 100;

    if(isDefined(player) && distance2dsquared(zombie.origin, player.origin) + var_acfc650bbc746415 < distance2dsquared(zombie.origin, attractor.source.origin)) {
      return 0;
    }
  }

  if(isalive(zombie) && isDefined(attractor)) {
    return 1;
  }
}

function function_91a5640e9f6d6e59() {}

function function_66a11cbbae4031e6() {
  var_c985c388cd1e8af7 = utility::getStruct("cabin_center_struct", "targetname");
  var_e9409fd8e1a6cb1 = function_d5f3a036e837913("cabin_front_door");
  var_a707fef7fb66f185 = function_d5f3a036e837913("cabin_back_door");
  var_a5720327a60ff4af = function_d5f3a036e837913("cabin_south_door");
  var_a77a15b7a4275d5d = function_d5f3a036e837913("cabin_north_door");
  var_e1e2ea5aa528546d = arraycombine(var_e9409fd8e1a6cb1, var_a707fef7fb66f185, var_a5720327a60ff4af, var_a77a15b7a4275d5d);

  foreach(var_6fcc1aca29d9cc30 in var_e1e2ea5aa528546d) {
    var_6fcc1aca29d9cc30 function_c418bbc62bf5558e();
  }
}

function function_9e815acb231e58dd() {}

function function_620d391188c1c4df(targetname, var_5bd3b17ec72408da, max_time = 72, var_a873be362ff527fc = 12, var_2c303adb6cfb3b2c = 0, var_93b19c02650f1e6a = 1.1, var_7b8f10ef20e988a4 = 1.2, var_8f04646f7f1bd1da = "ob_capture_zone_ring_1", var_dc9e2e7abca8f787) {
  activity_instance = self;

  if(!isDefined(activity_instance.var_30371edbcd339720)) {
    activity_instance.var_30371edbcd339720 = 0;
  }

  if(isarray(save::function_1c77864e253647fc().var_7f2fe4e9154d0b22) && arraycontains(save::function_1c77864e253647fc().var_7f2fe4e9154d0b22, targetname)) {
    capture_zone = namespace_89ee5cd54d80ca21::function_40df18d63bc4331a(targetname, activity_instance);
    capture_zone.complete = 1;
    capture_zone.var_d13a4a43def7fc02 = 1;
    capture_zone function_a016dd4d32872aad(capture_zone);
    capture_zone.var_6cc673577bcfb308 = spawnStruct();
    capture_zone.var_6cc673577bcfb308.var_dc9e2e7abca8f787 = var_dc9e2e7abca8f787 ?? 1;
    return capture_zone;
  }

  scriptable = getscriptablearray(targetname + "_interact", #targetname)[0];

  if(arraycontains(level.interacts, scriptable)) {
    iprintlnbold("<dev string:x1ac>" + targetname + "<dev string:x1c9>");

    return;
  }

  var_6cc673577bcfb308 = spawnStruct();
  var_6cc673577bcfb308.var_8531c30e39a18759 = utility::getStructArray(targetname + "_extra_spawns");
  var_6cc673577bcfb308.var_c660f2c169351f48 = getentitylessscriptablearray(targetname + "_env_model", #targetname);
  var_6cc673577bcfb308.var_5bd3b17ec72408da = var_5bd3b17ec72408da;
  var_6cc673577bcfb308.var_fc86768f71aa63d1 = 400;
  var_6cc673577bcfb308.var_2c303adb6cfb3b2c = var_2c303adb6cfb3b2c;
  var_6cc673577bcfb308.var_8f04646f7f1bd1da = var_8f04646f7f1bd1da;
  var_6cc673577bcfb308.var_dc9e2e7abca8f787 = var_dc9e2e7abca8f787 ?? 1;
  capture_zone = namespace_89ee5cd54d80ca21::function_40df18d63bc4331a(targetname, activity_instance, &"sat_ob_story_missions_gemini/activity_cabin_memory_capture_interact", max_time, var_93b19c02650f1e6a, var_7b8f10ef20e988a4, var_7b8f10ef20e988a4, 1, var_a873be362ff527fc, var_6cc673577bcfb308);
  capture_zone namespace_89ee5cd54d80ca21::function_732739bf2b9ef79f("CALLBACK_CAPTURE_ZONE_ACTIVATED", &function_8dde030581aeaaeb);
  capture_zone namespace_89ee5cd54d80ca21::function_732739bf2b9ef79f("CALLBACK_CAPTURE_ZONE_PROGRESS_CHECKPOINT_REACHED", &function_bc51fb4d893a0ec7);
  capture_zone namespace_89ee5cd54d80ca21::function_732739bf2b9ef79f("CALLBACK_CAPTURE_ZONE_COMPLETE", &function_a016dd4d32872aad);
  capture_zone namespace_89ee5cd54d80ca21::function_732739bf2b9ef79f("CALLBACK_CAPTURE_ZONE_PLAYER_ENTER", &function_a59f2b725d97274d);
  capture_zone namespace_89ee5cd54d80ca21::function_732739bf2b9ef79f("CALLBACK_CAPTURE_ZONE_PLAYER_EXIT", &function_79e80515887de785);
  scriptable.var_b48007062d04e4a4 = getEnt(targetname + "_interact_clip_pillar", #targetname);

  if(scriptable.var_b48007062d04e4a4) {
    scriptable.var_b48007062d04e4a4 show();
  }

  var_b9b429526c93a541 = scriptable getlinkedscriptableinstance();
  var_b9b429526c93a541.capture_zone = capture_zone;
  var_b9b429526c93a541.var_70cfeb7b42260d93 = scriptable;
  var_b9b429526c93a541.var_367c3a7cb3c7ef30 = gettime();
  interact = interaction::function_2558ae94964fd952(var_b9b429526c93a541, &function_19475f97cfc264ad);
  wait 0.5;

  switch (targetname) {
    case #"hash_7f0ad6f4f7e88ae6":
      namespace_60d9b3cbf41663fe::function_e69924b8c42425bd("memory04");
      break;
    case #"hash_c7c751cbb09ff5a0":
      namespace_60d9b3cbf41663fe::function_e69924b8c42425bd("memory03");
      break;
    case #"hash_7cdddb128adaf9b":
      namespace_60d9b3cbf41663fe::function_e69924b8c42425bd("memory02");
      break;
    case #"hash_2bf3c88eec2d5219":
      namespace_60d9b3cbf41663fe::function_e69924b8c42425bd("memory01");
      break;
  }

  waitframe();
  scriptable setscriptablepartstate("base", "usable");
  return capture_zone;
}

function function_19475f97cfc264ad(player) {
  wait_time = 0.5 - (gettime() - self.var_367c3a7cb3c7ef30) / 1000;

  if(wait_time > 0) {
    wait wait_time;
  }

  self setscriptablepartstate("base", "active");
  capture_zone = self.capture_zone;
  var_71815dc2a6a865b = toupper(capture_zone.id);

  if(self.var_70cfeb7b42260d93.var_b48007062d04e4a4) {
    self.var_70cfeb7b42260d93.var_b48007062d04e4a4 hide();
  }

  if(utility::cointoss()) {
    var_21d1215b7850dee8 = "cabin_monitor_a_center_struct";
  } else {
    var_21d1215b7850dee8 = "cabin_monitor_b_center_struct";
  }

  switch (var_71815dc2a6a865b) {
    case #"hash_35861a505531e326":
      level utility::flag_set("flag_cabin_initialmemory_activated");
      var_a6ae3acee9809cb1 = [var_21d1215b7850dee8];
      self.var_70cfeb7b42260d93 thread function_c7a14fa875ed527b(var_a6ae3acee9809cb1, 3.5, "flag_mcz_initial_essence_return");
      self.var_70cfeb7b42260d93 function_7c837ecf65df2e45("memory04", "mcz_initial_tv_lookat", "OB_GEMINI_CABIN_INITIALMEMORY_COMPLETE", "flag_mcz_initial_essence_return");
      break;
    case #"hash_f803ad0f0063453b":
      level utility::flag_set("flag_cabin_memorycapture_basement_activated");
      var_a6ae3acee9809cb1 = ["basement_monitor_essence_struct_1", "basement_monitor_essence_struct_2", "basement_monitor_essence_struct_3", var_21d1215b7850dee8];
      self.var_70cfeb7b42260d93 thread function_c7a14fa875ed527b(var_a6ae3acee9809cb1, 11, "flag_mcz_basement_essence_return");
      self.var_70cfeb7b42260d93 function_7c837ecf65df2e45("memory02", "mcz_basement_tv_lookat", "OB_GEMINI_MCZ_CHECKPOINT_BASEMENT_COMPLETE", "flag_mcz_basement_essence_return");
      break;
    case #"hash_79aed645c0e19679":
      level utility::flag_set("flag_cabin_memorycapture_cliffs_activated");
      var_a6ae3acee9809cb1 = ["cliffs_monitor_essence_struct_1", var_21d1215b7850dee8];
      self.var_70cfeb7b42260d93 thread function_c7a14fa875ed527b(var_a6ae3acee9809cb1, 11, "flag_mcz_cliffs_essence_return");
      self.var_70cfeb7b42260d93 function_7c837ecf65df2e45("memory01", "mcz_cliffs_tv_lookat", "OB_GEMINI_MCZ_CHECKPOINT_CLIFFS_COMPLETE", "flag_mcz_cliffs_essence_return");
      break;
    case #"hash_f3c89e4046164320":
      level utility::flag_set("flag_cabin_memorycapture_woods_activated");
      var_a6ae3acee9809cb1 = ["woods_monitor_essence_struct_1", "woods_monitor_essence_struct_2", var_21d1215b7850dee8];
      self.var_70cfeb7b42260d93 thread function_c7a14fa875ed527b(var_a6ae3acee9809cb1, 11, "flag_mcz_woods_essence_return");
      self.var_70cfeb7b42260d93 function_7c837ecf65df2e45("memory03", "mcz_woods_tv_lookat", "OB_GEMINI_MCZ_CHECKPOINT_WOODS_COMPLETE", "flag_mcz_woods_essence_return");
      break;
  }

  capture_zone = namespace_89ee5cd54d80ca21::function_bafcb5a390b6ed72(capture_zone);
}

function function_a59f2b725d97274d(capture_zone, player) {
  if(isDefined(player)) {
    pbgpostfxbundlestart(player, %"mp_sat_gemini_p2_mcz_inside");

    if(!isDefined(capture_zone.players)) {
      capture_zone.players = [];
    }

    capture_zone.players = arraycombineunique(capture_zone.players, [player]);
    player notify(#"hash_2b0fb044166d113f");
  }
}

function function_79e80515887de785(capture_zone, player) {
  if(isDefined(player)) {
    pbgpostfxbundleend(player, %"mp_sat_gemini_p2_mcz_inside");
    capture_zone.players = arrayremove(capture_zone.players, player);
    player notify(#"hash_cae4511ea71b033");
  }
}

function function_ecf533b4a16fe272() {
  if(isDefined(self.players) && self.players.size > 0) {
    foreach(player in self.players) {
      pbgpostfxbundleend(player, %"mp_sat_gemini_p2_mcz_inside");
    }
  }
}

function function_8dde030581aeaaeb(capture_zone) {
  capture_zone notify(#"hash_106c27ba876ec968");
  earthquake(0.2, 1.5, capture_zone.origin, 900);
  playrumbleonposition("damage_heavy", capture_zone.origin);
  var_71815dc2a6a865b = toupper(capture_zone.id);

  switch (var_71815dc2a6a865b) {
    case #"hash_35861a505531e326":
      level utility::flag_set("OB_GEMINI_MCZ_CHECKPOINT_INITIAL_START");
      scene_name = "sat_cin_gem_cabin_capture_point_memory04";
      break;
    case #"hash_f803ad0f0063453b":
      level utility::flag_set("OB_GEMINI_MCZ_CHECKPOINT_BASEMENT_START");
      scene_name = "sat_cin_gem_cabin_capture_point_memory02";
      break;
    case #"hash_79aed645c0e19679":
      level utility::flag_set("OB_GEMINI_MCZ_CHECKPOINT_CLIFFS_START");
      scene_name = "sat_cin_gem_cabin_capture_point_memory01";
      break;
    case #"hash_f3c89e4046164320":
      level utility::flag_set("OB_GEMINI_MCZ_CHECKPOINT_WOODS_START");
      scene_name = "sat_cin_gem_cabin_capture_point_memory03";
      break;
    default:
      break;
  }

  if(var_71815dc2a6a865b == "MCZ_BASEMENT" || var_71815dc2a6a865b == "MCZ_CLIFFS" || var_71815dc2a6a865b == "MCZ_WOODS") {
    capture_zone function_847200098d0bb915();
    capture_zone function_29296f53e6c18c8b();
  }

  animnode = utility::getStruct(scene_name, "targetname");
  createnavrepulsor(scene_name + "_repulsor", 0, animnode.origin, 50);
  playsoundatpos(capture_zone.origin, "evt_gem_memcap_filter_start");
  capture_zone.var_485db6990b2552d9 = utility::spawn_tag_origin();
  capture_zone.var_485db6990b2552d9.origin = animnode.origin + (0, 0, 48);
  capture_zone thread namespace_e4f4a2557fbf8285::function_7fc4d9dfaf9993f0();
  var_27bf0df4b680334a = function_7d88f737f0e066a3(capture_zone);

  foreach(player in var_27bf0df4b680334a) {
    player notify(#"hash_522ea1c41db4a71c", var_71815dc2a6a865b);
  }

  if(!isDefined(level.var_492a62fa4feeaff3)) {
    level.var_492a62fa4feeaff3 = [];
  }

  level.var_492a62fa4feeaff3[level.var_492a62fa4feeaff3.size] = scene_name + "_repulsor";
  capture_zone thread function_ef9b535c88dde1a6(1);

  if(capture_zone.var_fbc3d2efd888e892) {
    capture_zone thread function_4e8787d4ec5dc204(0);
  }

  capture_zone.activity_instance notify(#"capture_zone_checkpoint_reached");
  capture_zone waittill(#"hash_f42a3f89f73bc0ae");
  var_27bf0df4b680334a = function_7d88f737f0e066a3(capture_zone);

  foreach(player in var_27bf0df4b680334a) {
    player notify(#"hash_eaef87aa8affee95", var_71815dc2a6a865b);
  }
}

function function_a016dd4d32872aad(capture_zone) {
  if(!capture_zone.var_d13a4a43def7fc02) {
    thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", 1.5);
    capture_zone thread namespace_e4f4a2557fbf8285::function_5de781158ddc93b6();
    capture_zone thread function_82b367177d421085(0.2, 1);
    capture_zone thread function_ecf533b4a16fe272();

    if(isDefined(save::function_1c77864e253647fc().var_7f2fe4e9154d0b22)) {
      save::function_1c77864e253647fc().var_7f2fe4e9154d0b22[save::function_1c77864e253647fc().var_7f2fe4e9154d0b22.size] = capture_zone.id;
    } else {
      save::function_1c77864e253647fc().var_7f2fe4e9154d0b22 = [capture_zone.id];
    }

    playsoundatpos(capture_zone.origin, "evt_gem_memcap_filter_end");
  }

  capture_zone.activity_instance notify(#"hash_ec100d0d4d35130e");
  capture_zone notify(#"hash_ec100d0d4d35130e");
  capture_zone.activity_instance.var_30371edbcd339720++;
  capture_zone thread function_ef9b535c88dde1a6(3);
  capture_zone thread function_1bfc6444c1834dd1();
  var_71815dc2a6a865b = toupper(capture_zone.id);
  var_27bf0df4b680334a = function_7d88f737f0e066a3(capture_zone);

  foreach(player in var_27bf0df4b680334a) {
    player notify(#"hash_fe987781d15dd5ac", var_71815dc2a6a865b);
  }

  if(!capture_zone.var_d13a4a43def7fc02) {
    foreach(var_9dd7573b2f9edf70 in self.activity_instance.var_cf92e3443a44a269) {
      if(!var_9dd7573b2f9edf70.complete) {
        return;
      }
    }

    utility::flag_set(capture_zone.var_6cc673577bcfb308.var_5bd3b17ec72408da);
  }
}

function function_bc51fb4d893a0ec7(capture_zone, var_7970178342079bdb) {
  capture_zone notify(#"capture_zone_checkpoint_reached");
  capture_zone.activity_instance notify(#"capture_zone_checkpoint_reached");

  if(var_7970178342079bdb == 1) {
    var_71815dc2a6a865b = toupper(capture_zone.id);

    if(var_71815dc2a6a865b == "MCZ_INITIAL") {
      capture_zone thread function_ef9b535c88dde1a6(2);
    }
  }

  waitframe();

  if(capture_zone.var_fbc3d2efd888e892) {
    switch (var_7970178342079bdb) {
      case 3:
        capture_zone thread function_4e8787d4ec5dc204(1);
        capture_zone notify(#"hash_ced4edcde07ab79e");
        break;
      case 6:
        capture_zone.var_ae616d2093c0318f = 1;
        capture_zone thread function_82b367177d421085(0.2, 1, 1, 7.5);
        capture_zone thread function_ef9b535c88dde1a6(2);
        var_17f63f0393c42063 = "OB_GEMINI_MCZ_CHECKPOINT_WAVE_REACHED_" + toupper(getsubstr(capture_zone.id, 4)) + "_1";
        level utility::flag_set(var_17f63f0393c42063);
        capture_zone notify(#"hash_13d97123076283fa");
        break;
      case 7:
        capture_zone.var_f8e261fe0f7f7d47 = 1;
        capture_zone.var_ae616d2093c0318f = 0;
        break;
      case 8:
        capture_zone thread function_4e8787d4ec5dc204(2);
        break;
      case 9:
        capture_zone notify(#"hash_af4ae76e97ea7ced");
        break;
      default:
        capture_zone.var_f8e261fe0f7f7d47 = 0;
        capture_zone notify(#"capture_zone_checkpoint_complete");
        break;
    }
  }
}

function function_7d88f737f0e066a3(capture_zone) {
  if(!isDefined(capture_zone)) {
    return;
  }

  var_27bf0df4b680334a = function_6a293b884c444a20(level.players, capture_zone.origin, 550);
  return var_27bf0df4b680334a;
}

function private function_1bfc6444c1834dd1() {
  capture_zone = self;
  thread ob_story_mission_utils::function_958a0d193f39ddaa(capture_zone.targetname + "_equipment", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  thread ob_story_mission_utils::function_74568e1a469e1eba(capture_zone.targetname + "_weapon", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);

  if(!level.is_squad_size_small) {
    thread ob_story_mission_utils::function_958a0d193f39ddaa(capture_zone.targetname + "_equipment_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
    thread ob_story_mission_utils::function_74568e1a469e1eba(capture_zone.targetname + "_weapon_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  }

  var_71815dc2a6a865b = toupper(capture_zone.id);

  switch (var_71815dc2a6a865b) {
    case #"hash_f803ad0f0063453b":
      var_38ac8fa3bff07172 = [%"hash_483c1904e1e455b"];
      level utility::flag_set("OB_GEMINI_MCZ_CHECKPOINT_BASEMENT_COMPLETE");
      break;
    case #"hash_79aed645c0e19679":
      var_38ac8fa3bff07172 = [%"hash_44d84403b73c0099"];
      level utility::flag_set("OB_GEMINI_MCZ_CHECKPOINT_CLIFFS_COMPLETE");
      break;
    case #"hash_f3c89e4046164320":
      var_38ac8fa3bff07172 = [%"hash_1c385375ee6fac5b"];
      level utility::flag_set("OB_GEMINI_MCZ_CHECKPOINT_WOODS_COMPLETE");
      break;
    default:
      break;
  }
}

function private function_ef9b535c88dde1a6(shot_num) {
  capture_zone = self;
  var_71815dc2a6a865b = toupper(capture_zone.id);

  if(capture_zone.var_6cc673577bcfb308.var_2c303adb6cfb3b2c) {
    capture_zone waittill(#"capture_zone_checkpoint_complete");
  }

  var_ac081d55b7d07154 = utility::spawn_tag_origin();
  var_ac081d55b7d07154 show();
  var_1653a56429809018 = (0, 0, 0);

  switch (var_71815dc2a6a865b) {
    case #"hash_f803ad0f0063453b":
      var_fa22d0bbbc3e3065 = "memory02";
      break;
    case #"hash_79aed645c0e19679":
      var_fa22d0bbbc3e3065 = "memory01";
      var_1653a56429809018 = (-30, 0, 45);
      break;
    case #"hash_f3c89e4046164320":
      var_fa22d0bbbc3e3065 = "memory03";
      break;
    case #"hash_35861a505531e326":
      var_fa22d0bbbc3e3065 = "memory04";
      break;
    default:
      break;
  }

  capture_zone thread namespace_60d9b3cbf41663fe::function_ebedec484bba1d7e(var_fa22d0bbbc3e3065, shot_num);
  scene_name = "sat_cin_gem_cabin_capture_point_" + var_fa22d0bbbc3e3065;
  var_ac081d55b7d07154.origin = utility::getStruct(scene_name, "targetname").origin + var_1653a56429809018;
  waitframe();

  if(shot_num == 3) {
    capture_zone thread function_76d806a4b11eeda7(capture_zone.origin, var_ac081d55b7d07154);
    return;
  }

  if(shot_num > 1) {
    capture_zone thread function_948a200ad2ff609c(capture_zone.origin, var_ac081d55b7d07154);
  }
}

function private function_948a200ad2ff609c(position, var_ac081d55b7d07154) {
  playFXOnTag(level._effect["memory_pulse"], var_ac081d55b7d07154, "tag_origin");
  shakeduration = 1;
  var_39bbe706cd34d2ec = 0.15;
  var_39deeb06cd5b2370 = 0.1;
  var_39def506cd5b396e = 0.05;
  radiusscalemax = 300;
  radiusscalemid = 600;
  radiusscalemin = 900;

  if(utility::issharedfuncdefined(#"shellshock", #"artillery_earthquake")) {
    [[utility::getsharedfunc(#"shellshock", #"artillery_earthquake")]](position, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin, undefined, 1, 1);
    return;
  }

  earthquake(0.2, 1, position, 900);
  playrumbleonposition("damage_light", position);
}

function private function_76d806a4b11eeda7(position, var_ac081d55b7d07154) {
  playFXOnTag(level._effect["memory_pulse"], var_ac081d55b7d07154, "tag_origin");
  shakeduration = 2;
  var_39bbe706cd34d2ec = 0.3;
  var_39deeb06cd5b2370 = 0.2;
  var_39def506cd5b396e = 0.1;
  radiusscalemax = 500;
  radiusscalemid = 800;
  radiusscalemin = 1200;

  if(utility::issharedfuncdefined(#"shellshock", #"artillery_earthquake")) {
    [[utility::getsharedfunc(#"shellshock", #"artillery_earthquake")]](position, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin, undefined, 1, 1);
    return;
  }

  earthquake(0.4, 2, position, 1200);
  playrumbleonposition("damage_heavy", position);
}

function private function_47341e42682e7cb3(var_7970178342079bdb) {
  capture_zone = self;
  var_22ffc06716e0c27 = capture_zone.var_6cc673577bcfb308.var_c660f2c169351f48[var_7970178342079bdb];

  if(capture_zone.var_6cc673577bcfb308.var_2c303adb6cfb3b2c) {
    capture_zone waittill(#"capture_zone_checkpoint_complete");
  }

  if(!isDefined(var_22ffc06716e0c27)) {
    return;
  }

  if(var_22ffc06716e0c27 getscriptablepartstate("base") == "hidden") {
    var_22ffc06716e0c27 setscriptablepartstate("base", "visible");
  }
}

function function_e85c61fc7fd5f651() {}

function function_847200098d0bb915() {
  capture_zone = self;
  capture_zone.var_fbc3d2efd888e892 = 1;
  capture_zone.should_spawn = 0;
  capture_zone.var_66a818966f37272 = [];
  request_id = ai_spawn_director::function_80502e55e6a8229a(capture_zone.id + "_ai_enc_checkpoints");
  function_ef57f478f96b050c(request_id, 1);
  ai_spawn_director::function_53289c032f506bb1(request_id, &function_a05b8aefef18ad36, capture_zone);
  ai_spawn_director::function_c99d360d62c49a9c(request_id, &function_22dfdcc52cdbe643, capture_zone);
  ai_spawn_director::function_5ee28426adb3b64b(request_id, &function_1529521535a213d9, capture_zone);
  ai_spawn_director::function_5a08798970350207(request_id, &function_f38fb569130ec856, capture_zone);
  ai_spawn_director::function_71b3c575c1426546(request_id, &function_ffa2cca74927b61e, capture_zone);
}

function function_29296f53e6c18c8b() {
  capture_zone = self;
  capture_zone.var_6cacfd07bc448131 = 1;
  capture_zone.var_65be8ea5cc105c13 = 0;
  capture_zone.var_ae616d2093c0318f = 0;
  capture_zone.var_65d38712dbee6b1b = [];
  request_id = ai_spawn_director::function_80502e55e6a8229a(capture_zone.id + "_ai_enc_floodfill");
  function_ef57f478f96b050c(request_id, 1);
  ai_spawn_director::function_53289c032f506bb1(request_id, &function_d11d77bfbe89fe74, capture_zone);
  ai_spawn_director::function_c99d360d62c49a9c(request_id, &function_e6f6d80b59d418a1, capture_zone);
  ai_spawn_director::function_71b3c575c1426546(request_id, &function_80a46fd1983a368c, capture_zone);
  capture_zone thread function_5749e83ec4242541();
}

function private function_4e8787d4ec5dc204(var_f8e261fe0f7f7d47, shouldrumble = 1) {
  capture_zone = self;
  var_f6b06c48314e829f = 0;

  if(var_f8e261fe0f7f7d47 == 0 && !var_f6b06c48314e829f) {
    return;
  }

  request_id = ai_spawn_director::function_80502e55e6a8229a(capture_zone.id + "_ai_enc_checkpoints");

  if(isDefined(capture_zone.var_65ee7be9d254bd14)) {
    function_1a9d724a960fa19d(request_id, capture_zone.var_65ee7be9d254bd14, 0);
  }

  var_65ee7be9d254bd14 = "Checkpoint" + var_f8e261fe0f7f7d47;
  capture_zone.var_65ee7be9d254bd14 = var_65ee7be9d254bd14;
  function_1a9d724a960fa19d(request_id, var_65ee7be9d254bd14, 1);

  if(shouldrumble) {
    earthquake(0.1, 0.75, capture_zone.origin, 900);
    playrumbleonposition("damage_light", capture_zone.origin);
  }

  capture_zone.should_spawn = 1;
  var_17f63f0393c42063 = "OB_GEMINI_MCZ_CHECKPOINT_WAVE_REACHED_" + toupper(getsubstr(capture_zone.id, 4)) + "_" + var_f8e261fe0f7f7d47;
  level utility::flag_set(var_17f63f0393c42063);
  capture_zone notify(#"capture_zone_checkpoint_wave_paused");
}

function private function_db6d58018faeddae() {
  capture_zone = self;
  capture_zone endon(#"hash_a710561cde0b4dde");
  var_ad8a031490e5478a = 1;
  var_d95babe339e10a04 = 35;

  if(true) {
    capture_zone.var_ae616d2093c0318f = 1;
  }

  childthread function_11de3e65b979532e(var_ad8a031490e5478a);

  if(var_d95babe339e10a04 > 0) {
    msg = capture_zone utility::waittill_notify_or_timeout_return("capture_zone_checkpoint_wave_cleared", var_d95babe339e10a04);

    if(msg == "timeout") {
      iprintln("<dev string:x233>");
    }
  } else {
    capture_zone waittill(#"capture_zone_checkpoint_wave_cleared");
  }

  while(capture_zone.trigger.var_acc492acd48c1aaa != 1) {
    wait 0.1;
  }

  capture_zone thread function_82b367177d421085(undefined);
  wait 3.5;
  capture_zone notify(#"capture_zone_checkpoint_complete");
  capture_zone.var_ae616d2093c0318f = 0;
}

function private function_11de3e65b979532e(var_ad8a031490e5478a) {
  capture_zone = self;
  capture_zone endon(#"capture_zone_checkpoint_complete");
  request_id = ai_spawn_director::function_80502e55e6a8229a(capture_zone.id + "_ai_enc_checkpoints");

  for(remaining = ai_spawn_director::function_5d069e637e2d0a05(request_id); remaining.size > var_ad8a031490e5478a; remaining = utility::array_removedead_or_dying(remaining)) {
    wait 0.1;
  }

  wait 1;
  capture_zone notify(#"capture_zone_checkpoint_wave_cleared");
}

function private function_5749e83ec4242541() {
  capture_zone = self;
  capture_zone endon(#"hash_a710561cde0b4dde");
  request_id = ai_spawn_director::function_80502e55e6a8229a(capture_zone.id + "_ai_enc_floodfill");
  var_8980e8758ee7bcfe = 0;
  var_ddef22f242183b22 = randomintrange(0, 2);
  var_f91a8d0be944c4d2 = 6;

  if(level.is_squad_size_small) {
    var_717b3f58721bb2c4 = 0.5;
  } else {
    var_717b3f58721bb2c4 = 0;
  }

  var_71815dc2a6a865b = toupper(capture_zone.id);

  switch (var_71815dc2a6a865b) {
    case #"hash_f803ad0f0063453b":
      var_717b3f58721bb2c4 += 1;
      break;
  }

  while(!capture_zone.complete) {
    if(isDefined(capture_zone.var_22169abe48f1f7ee) && capture_zone.var_fbc3d2efd888e892) {
      function_1a9d724a960fa19d(request_id, capture_zone.var_22169abe48f1f7ee, 0);
    }

    var_71815dc2a6a865b = toupper(capture_zone.id);
    var_de55b6cbfa36bda1 = 2 + var_717b3f58721bb2c4;

    if(!isDefined(capture_zone.var_f8e261fe0f7f7d47)) {
      capture_zone.var_f8e261fe0f7f7d47 = 0;
    }

    switch (capture_zone.var_f8e261fe0f7f7d47) {
      case 1:
        var_de55b6cbfa36bda1 = 1.5 + var_717b3f58721bb2c4;

        if(utility::cointoss()) {
          if(var_ddef22f242183b22 != 0) {
            function_5651cc131c04666(capture_zone, request_id, ["vent_northwest", "east_cliffs", "north"]);
          } else {
            function_5651cc131c04666(capture_zone, request_id, ["vent_southeast", "east_cliffs", "north"]);
          }
        } else if(var_ddef22f242183b22 != 0) {
          function_5651cc131c04666(capture_zone, request_id, ["mcz_basement_northwest", "east_cliffs", "south"]);
        } else {
          function_5651cc131c04666(capture_zone, request_id, ["mcz_basement_southeast", "east_cliffs", "south"]);
        }

        break;
      case 2:
        var_de55b6cbfa36bda1 = 1 + var_717b3f58721bb2c4;

        if(utility::cointoss()) {
          if(var_ddef22f242183b22 != 0) {
            function_5651cc131c04666(capture_zone, request_id, ["vent_northwest", "east_cliffs", "south"]);
          } else {
            function_5651cc131c04666(capture_zone, request_id, ["vent_southeast", "east_cliffs", "south"]);
          }
        } else if(var_ddef22f242183b22 != 0) {
          function_5651cc131c04666(capture_zone, request_id, ["mcz_basement_northwest", "east_cliffs", "south"]);
        } else {
          function_5651cc131c04666(capture_zone, request_id, ["mcz_basement_southeast", "east_cliffs", "south"]);
        }

        break;
      default:
        if(var_ddef22f242183b22 != 0) {
          function_5651cc131c04666(capture_zone, request_id, ["mcz_basement_northwest", "south_cliffs", "west"]);
        } else {
          function_5651cc131c04666(capture_zone, request_id, ["vent_northwest", "south_cliffs", "west"]);
        }

        break;
    }

    if(!capture_zone.var_fbc3d2efd888e892) {
      function_1a9d724a960fa19d(request_id, capture_zone.id, 1);
    }

    if(capture_zone.var_ae616d2093c0318f || !capture_zone.var_8327890ff4f1a28) {
      capture_zone.var_65be8ea5cc105c13 = 0;
    } else {
      capture_zone.var_65be8ea5cc105c13 = 1;
    }

    if(var_8980e8758ee7bcfe >= var_f91a8d0be944c4d2) {
      var_8980e8758ee7bcfe = 0;
      var_ddef22f242183b22 = randomintrange(0, 2);
      wait var_de55b6cbfa36bda1 * 2;
    } else {
      var_8980e8758ee7bcfe++;
    }

    wait var_de55b6cbfa36bda1;
  }
}

function private function_5651cc131c04666(capture_zone, request_id, var_a16811a742ca0143) {
  var_71815dc2a6a865b = toupper(capture_zone.id);

  switch (var_71815dc2a6a865b) {
    case #"hash_f803ad0f0063453b":
      capture_zone.var_22169abe48f1f7ee = var_a16811a742ca0143[0];
      function_1a9d724a960fa19d(request_id, capture_zone.var_22169abe48f1f7ee, 1);
      break;
    case #"hash_79aed645c0e19679":
      capture_zone.var_22169abe48f1f7ee = var_a16811a742ca0143[1];
      function_1a9d724a960fa19d(request_id, capture_zone.var_22169abe48f1f7ee, 1);
      break;
    case #"hash_f3c89e4046164320":
      capture_zone.var_22169abe48f1f7ee = var_a16811a742ca0143[2];
      function_1a9d724a960fa19d(request_id, capture_zone.var_22169abe48f1f7ee, 1);
      break;
  }
}

function function_82b367177d421085(var_1ef4f95baf2e9170 = 0.2, shouldrumble = 0, shouldstun = 0, stun_duration) {
  capture_zone = self;
  var_ce96f226b96916de = [];
  capture_zone.var_66a818966f37272 = utility::array_removedead_or_dying(capture_zone.var_66a818966f37272);
  capture_zone.var_65d38712dbee6b1b = utility::array_removedead_or_dying(capture_zone.var_65d38712dbee6b1b);
  var_ce96f226b96916de = arraycombine(var_ce96f226b96916de, capture_zone.var_66a818966f37272);
  var_ce96f226b96916de = arraycombine(var_ce96f226b96916de, capture_zone.var_65d38712dbee6b1b);
  thread function_b95c324c7b2d9f63(capture_zone.origin, 900, var_1ef4f95baf2e9170, var_ce96f226b96916de, shouldstun, stun_duration);

  if(shouldrumble) {
    if(shouldstun) {
      earthquake(0.1, 0.5, capture_zone.origin, 900);
      playrumbleonposition("damage_light", capture_zone.origin);
      return;
    }

    earthquake(0.2, 1.5, capture_zone.origin, 1800);
    playrumbleonposition("damage_heavy", capture_zone.origin);
  }
}

function function_390e79cb196862c6() {
  agent = self;
  agent endon(#"death");
  var_a8e8b7b08c3d7f84 = 0;

  while(true) {
    if(agent utility::ent_flag("adz_active") && !var_a8e8b7b08c3d7f84) {
      agent zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "ADZ", 20);
      var_a8e8b7b08c3d7f84 = 1;
    } else if(!agent utility::ent_flag("adz_active") && var_a8e8b7b08c3d7f84) {
      agent zombie_utils::function_a8ce00e0448cb6f0("sprint", "ADZ", -1);
      var_a8e8b7b08c3d7f84 = 0;
    }

    wait 1;
  }
}

function private function_9a038c29f2e23108(capture_zone) {
  agent = self;
  agent forcethreatupdate();
  agent function_fa32376aaa88a7a2(capture_zone.origin, capture_zone.var_6cc673577bcfb308.var_fc86768f71aa63d1);
  agent namespace_659599414270bd0a::function_80623a2279a4d888();
  agent val::set("mcz_spawn", "dont_evolve");
  agent utility::ent_flag_set("ghoul_evolve_disabled");
  agent zombie_utils::function_a8ce00e0448cb6f0("run", "Capture", 10);
  var_71815dc2a6a865b = toupper(capture_zone.id);

  switch (var_71815dc2a6a865b) {
    case #"hash_35861a505531e326":
      break;
    case #"hash_f803ad0f0063453b":
      agent thread namespace_b76ff2659823e89d::function_6903092d09bd9aa8();
      break;
    case #"hash_79aed645c0e19679":
      break;
    case #"hash_f3c89e4046164320":
      break;
    default:
      break;
  }
}

function private function_ffa2cca74927b61e(requestid, userdata, agent, data) {
  capture_zone = userdata;
  agent endon(#"death");
  agent function_9a038c29f2e23108(userdata);
  capture_zone.should_spawn = 0;
  capture_zone.var_66a818966f37272[capture_zone.var_66a818966f37272.size] = agent;
}

function private function_80a46fd1983a368c(requestid, userdata, agent, data) {
  capture_zone = userdata;
  agent endon(#"death");
  agent function_9a038c29f2e23108(userdata);
  capture_zone.var_65be8ea5cc105c13 = 0;
  capture_zone.var_65d38712dbee6b1b[capture_zone.var_65d38712dbee6b1b.size] = agent;
}

function function_9638781994177575() {}

function private function_22dfdcc52cdbe643(requestid, userdata) {
  return userdata.should_spawn;
}

function private function_a05b8aefef18ad36(requestid, userdata) {
  if(userdata.complete) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0);
  }

  return userdata.complete;
}

function private function_1529521535a213d9(requestid, userdata) {
  userdata.should_spawn = 0;
  function_fbe9bb47edbe2d7c(requestid);
}

function private function_f38fb569130ec856(requestid, userdata) {
  userdata notify(#"hash_9a6e88c9a65f18a8");

  if(userdata.var_6cc673577bcfb308.var_2c303adb6cfb3b2c) {
    userdata thread function_db6d58018faeddae();
  }
}

function private function_e6f6d80b59d418a1(requestid, userdata) {
  return userdata.var_65be8ea5cc105c13;
}

function private function_d11d77bfbe89fe74(requestid, userdata) {
  if(userdata.complete) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0);
  }

  return userdata.complete;
}

function function_b63fbbb63ab79da6() {}

function function_7c837ecf65df2e45(var_fa22d0bbbc3e3065, var_5320909f912ec31b, flag_endon, var_bca30a29134c57a6) {
  var_e9cfd23380f2fdef = self;

  if(!isDefined(flag_endon)) {
    flag_endon = "OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE";
  }

  if(!isDefined(var_bca30a29134c57a6)) {
    var_bca30a29134c57a6 = "mcz_interact_object_cleaned_up";
  }

  if(!isDefined(var_e9cfd23380f2fdef.angles)) {
    var_e9cfd23380f2fdef.angles = (0, 0, 0);
  }

  animnode = utility::getStruct("sat_cin_gem_cabin_capture_point_monitors_" + var_fa22d0bbbc3e3065, "targetname");
  var_2d661568de2fdc2f = getEnt(var_fa22d0bbbc3e3065 + "_interact_clip", #targetname);
  thread function_47b01a9986d87e94(animnode, var_fa22d0bbbc3e3065, var_e9cfd23380f2fdef, var_2d661568de2fdc2f);
  animnode scene::play(undefined, "path");
  animnode thread scene::play(undefined, "idle_end");

  if(isDefined(var_2d661568de2fdc2f)) {
    var_2d661568de2fdc2f hide();
  }

  var_78f510479a8117f4 = animnode.scenedata.sceneroot scene::get_entity(var_fa22d0bbbc3e3065 + "_white");
  var_78f510479a8117f4 notify(#"hash_c29a0f3aea9ce92");
  playFXOnTag(level._effect["memory_projection"], var_78f510479a8117f4, "tag_full");
  var_e9cfd23380f2fdef unlink();
  var_e9cfd23380f2fdef.origin = var_78f510479a8117f4.origin;
  var_e9cfd23380f2fdef.angles = var_78f510479a8117f4.angles;

  switch (var_5320909f912ec31b) {
    case #"hash_ef4afdcfa1fa3f24":
      var_e9cfd23380f2fdef setscriptablepartstate("base", "monitoring_initial");
      break;
    case #"hash_3d2443674a3756e":
      var_e9cfd23380f2fdef setscriptablepartstate("base", "monitoring_woods");
      break;
    case #"hash_c1cadbc8b9a8e7f1":
      var_e9cfd23380f2fdef setscriptablepartstate("base", "monitoring_basement");
      break;
    case #"hash_6e4570dbf9adc7e7":
      var_e9cfd23380f2fdef setscriptablepartstate("base", "monitoring_cliffs");
      break;
  }

  var_78f510479a8117f4 thread function_e195ed6a458b26e(var_fa22d0bbbc3e3065, flag_endon, var_e9cfd23380f2fdef, var_bca30a29134c57a6);
}

function function_47b01a9986d87e94(animnode, var_fa22d0bbbc3e3065, var_e9cfd23380f2fdef, var_2d661568de2fdc2f) {
  waitframe();
  var_e3e6b2374ae863a6 = animnode.scenedata.sceneroot scene::get_entity(var_fa22d0bbbc3e3065);

  if(isDefined(var_e3e6b2374ae863a6)) {
    var_e9cfd23380f2fdef enablelinkTo();
    var_e9cfd23380f2fdef linkTo(var_e3e6b2374ae863a6);
    playFXOnTag(level._effect["memory_tv_trail"], var_e3e6b2374ae863a6, "tag_origin");

    if(isDefined(var_2d661568de2fdc2f)) {
      var_2d661568de2fdc2f show();
      var_2d661568de2fdc2f enablelinkTo();
      var_2d661568de2fdc2f linkTo(var_e9cfd23380f2fdef);
    }
  }
}

function function_b0cf42c9ef53f8a8(var_9824922d3075d932, var_df7d112f4eeae71c, var_cc00ea39d90f7fc0) {
  self endon(#"hash_c29a0f3aea9ce92");
  self rotateTo(vectortoangles(var_9824922d3075d932 - var_df7d112f4eeae71c), var_cc00ea39d90f7fc0, var_cc00ea39d90f7fc0 / 4, var_cc00ea39d90f7fc0 / 4);
}

function function_e195ed6a458b26e(var_fa22d0bbbc3e3065, flag_endon, var_e9cfd23380f2fdef, var_bca30a29134c57a6) {
  if(isDefined(flag_endon)) {
    level utility::flag_wait(flag_endon);

    if(isDefined(var_e9cfd23380f2fdef) && isDefined(self)) {
      if(var_fa22d0bbbc3e3065 == "memory01") {
        var_57b3fa4eb64deb8c = utility::getStruct("sat_cin_gem_cabin_capture_point_monitors_memory01", "targetname");
        var_57b3fa4eb64deb8c scene::play(undefined, "path_3");
        var_57b3fa4eb64deb8c thread scene::play(undefined, "idle_end_4");
      }

      if(isDefined(var_e9cfd23380f2fdef) && isDefined(self)) {
        var_e9cfd23380f2fdef.origin = self.origin;
        var_e9cfd23380f2fdef.angles = self.angles;
        var_e9cfd23380f2fdef setscriptablepartstate("base", "dead");
        stopFXOnTag(level._effect["memory_projection"], self, "tag_full");
        namespace_60d9b3cbf41663fe::function_5896811a3fcd56ae(var_fa22d0bbbc3e3065);
        wait 2.5;
        var_e9cfd23380f2fdef setscriptablepartstate("base", "finished");
      }
    }

    if(isDefined(var_bca30a29134c57a6)) {
      level utility::flag_set(var_bca30a29134c57a6);
    }

    if(isDefined(self)) {
      self delete();
    }
  }
}

function function_c7a14fa875ed527b(var_a6ae3acee9809cb1, var_cc00ea39d90f7fc0, var_2fd0edb6659aeddb) {
  var_e9cfd23380f2fdef = self;

  if(!isDefined(var_a6ae3acee9809cb1)) {
    iprintln("<dev string:x24e>");

    return;
  }

  level endon(#"OB_GEMINI_CABIN_BARRAGE_COMPLETE");

  if(!isDefined(var_cc00ea39d90f7fc0)) {
    var_cc00ea39d90f7fc0 = 10;
  }

  if(!isDefined(var_2fd0edb6659aeddb)) {
    var_2fd0edb6659aeddb = "mcz_interact_object_cleaned_up";
  }

  if(!isDefined(self.angles)) {
    self.angles = (0, 0, 0);
  }

  level utility::flag_wait(var_2fd0edb6659aeddb);
  var_4b47655c33f51e24 = utility::spawn_tag_origin();
  var_4b47655c33f51e24.origin = self.origin;
  var_4b47655c33f51e24.angles = self.angles;
  var_4b47655c33f51e24 show();
  waitframe();
  playFXOnTag(level._effect["memory_tv_trail"], var_4b47655c33f51e24, "tag_origin");

  if(var_a6ae3acee9809cb1.size > 1) {
    var_c825b792756a2787 = var_cc00ea39d90f7fc0 / var_a6ae3acee9809cb1.size;
  } else {
    var_c825b792756a2787 = var_cc00ea39d90f7fc0;
  }

  foreach(waypoint in var_a6ae3acee9809cb1) {
    if(isvector(waypoint)) {
      var_b192dadc95d65720 = waypoint;
    } else {
      var_aa23cefad18cb0ef = utility::getStruct(waypoint, "targetname");
      var_b192dadc95d65720 = var_aa23cefad18cb0ef.origin;
    }

    var_4b47655c33f51e24 moveTo(var_b192dadc95d65720, var_c825b792756a2787, var_c825b792756a2787 / 4, var_c825b792756a2787 / 4);
    wait var_c825b792756a2787;
  }

  stopFXOnTag(level._effect["memory_tv_trail"], var_4b47655c33f51e24, "tag_origin");
}

function function_4a87bf4cdd442b5a() {}

function function_44166e34e7081b17(var_47be020e8b491307, var_9fbef9660c19a43c, players, options, var_b60496d5b429ae0f) {
  activity_instance = self;

  if(!isDefined(var_9fbef9660c19a43c) || !isDefined(players) || !isDefined(options)) {
    return 0;
  }

  activity_instance namespace_b451b5202140ccde::function_bb923ce693c606f9(var_9fbef9660c19a43c, players, options);
  activity_instance namespace_261e6593c1f614bf::function_6065da0279993033(2, players);
  options.zone_count = var_47be020e8b491307.size;
  activity_instance namespace_261e6593c1f614bf::function_759924b87215156b(0, options.zone_count, players);

  foreach(capture_zone in var_47be020e8b491307) {
    if(capture_zone.complete) {
      activity_instance namespace_261e6593c1f614bf::function_759924b87215156b(capture_zone.activity_instance.var_30371edbcd339720, options.zone_count, players);
      activity_instance namespace_261e6593c1f614bf::function_d84701041f6f95c2(capture_zone.var_6cc673577bcfb308.var_dc9e2e7abca8f787, options.var_e866adf65a6cef87, options.var_e866adf65a6cef87, players);
      continue;
    }

    activity_instance namespace_261e6593c1f614bf::function_d84701041f6f95c2(capture_zone.var_6cc673577bcfb308.var_dc9e2e7abca8f787, 0, options.var_e866adf65a6cef87, players);
    activity_instance thread function_d201cef61ebaf08f(capture_zone, players, options);
  }

  if(isDefined(var_b60496d5b429ae0f)) {
    utility::flag_wait(var_b60496d5b429ae0f);
    activity_instance namespace_261e6593c1f614bf::function_759924b87215156b(0, 1, players);
    activity_instance namespace_261e6593c1f614bf::function_6065da0279993033(0, players);
  }
}

function function_d201cef61ebaf08f(capture_zone, players, options) {
  activity_instance = self;
  end_flag = "OB_GEMINI_CABIN_INITIALMEMORY_COMPLETE";

  if(options.var_e881b77a7f891d0a.size > 1) {
    end_flag = "OB_GEMINI_MCZ_CHECKPOINT_CLIFFS_COMPLETE";

    if(capture_zone == level.var_72db4c7435f864e9) {
      end_flag = "OB_GEMINI_MCZ_CHECKPOINT_BASEMENT_COMPLETE";
    } else if(capture_zone == level.var_34656df8ca05fc73) {
      end_flag = "OB_GEMINI_MCZ_CHECKPOINT_WOODS_COMPLETE";
    }
  }

  while(!utility::flag(end_flag)) {
    if(isDefined(capture_zone.var_62e46f7d044c1a4f)) {
      var_1bfd230c2aef8892 = int(floor(capture_zone.var_62e46f7d044c1a4f * 100));
      var_bb45229f38ea98b7 = capture_zone.activity_instance.var_30371edbcd339720;
      activity_instance namespace_261e6593c1f614bf::function_759924b87215156b(var_bb45229f38ea98b7, options.zone_count, players);
      activity_instance namespace_261e6593c1f614bf::function_d84701041f6f95c2(capture_zone.var_6cc673577bcfb308.var_dc9e2e7abca8f787, var_1bfd230c2aef8892, options.var_e866adf65a6cef87, players);
    }

    wait 1;
  }

  var_bb45229f38ea98b7 = capture_zone.activity_instance.var_30371edbcd339720;
  activity_instance namespace_261e6593c1f614bf::function_759924b87215156b(var_bb45229f38ea98b7, options.zone_count, players);

  if(options.var_e881b77a7f891d0a.size > 1) {
    activity_instance namespace_261e6593c1f614bf::function_d84701041f6f95c2(capture_zone.var_6cc673577bcfb308.var_dc9e2e7abca8f787, options.var_e866adf65a6cef87, options.var_e866adf65a6cef87, players);
  }
}

function function_901626a845998c13() {}

function function_401a0ddccdf00715(var_6d2baa2fe1775ae0) {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  waitframe();
  level.screens_think_func = &screens::screens_think;
  screens::init();
  var_a631634dbbb93ca5 = getscriptablearray(var_6d2baa2fe1775ae0, #script_noteworthy);
  var_4e210c59337060c = getentitylessscriptablearray(var_6d2baa2fe1775ae0, #script_noteworthy);
  var_9498424596754b4f = arraycombine(var_a631634dbbb93ca5, var_4e210c59337060c);

  if(var_9498424596754b4f.size > 0) {
    foreach(screen in var_9498424596754b4f) {
      screen function_99c1d8f91f01aa95();
      waitframe();
    }
  }

  return var_9498424596754b4f;
}

function function_99c1d8f91f01aa95() {
  self endon(#"death");

  if(!isDefined(self.script_parameters)) {
    return;
  }

  if(self getscriptablehaspart("screen")) {
    state = self getscriptablepartstate("screen");

    if(!isDefined(state) || state == "dead" || state == "dead2" || state == "dead3") {
      return;
    }

    if(self getscriptableparthasstate("screen", self.script_parameters)) {
      self setscriptablepartstate("screen", self.script_parameters);
    }
  }
}

function function_1a2dee7491815110(var_e9fa3ad24196fe57, bink_name, var_7aa2c63db4b96592, b_looping, var_6d2baa2fe1775ae0, var_c092065643d7ac5f, var_848edcd21f2fa8aa, var_868503aa2f0d207, var_37a9a56fb48074d6) {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  activity_instance = self;
  waitframe();
  var_a631634dbbb93ca5 = getscriptablearray(var_6d2baa2fe1775ae0, #script_noteworthy);
  var_4e210c59337060c = getentitylessscriptablearray(var_6d2baa2fe1775ae0, #script_noteworthy);
  var_9498424596754b4f = arraycombine(var_a631634dbbb93ca5, var_4e210c59337060c);

  if(isDefined(var_e9fa3ad24196fe57)) {
    level utility::flag_wait(var_e9fa3ad24196fe57);
  }

  var_6545857bdf196919 = ob_story_mission_utils::function_5d03384bb6625b2e();

  foreach(player in var_6545857bdf196919) {
    activity_instance thread function_9ba79a3132ce54d3(player, var_9498424596754b4f, var_c092065643d7ac5f, var_848edcd21f2fa8aa, var_868503aa2f0d207, var_37a9a56fb48074d6);
  }

  level thread function_6d14505a3345bc44(var_9498424596754b4f, bink_name, var_7aa2c63db4b96592, b_looping, var_6d2baa2fe1775ae0, var_c092065643d7ac5f, var_848edcd21f2fa8aa);
}

function function_216caa29c9603d8e(trigger_name, bink_name, var_7aa2c63db4b96592, b_looping, var_6d2baa2fe1775ae0, var_86b3499b4049b8aa, var_c092065643d7ac5f, var_848edcd21f2fa8aa, var_868503aa2f0d207, var_37a9a56fb48074d6) {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  activity_instance = self;
  waitframe();
  var_a631634dbbb93ca5 = getscriptablearray(var_6d2baa2fe1775ae0, #script_noteworthy);
  var_4e210c59337060c = getentitylessscriptablearray(var_6d2baa2fe1775ae0, #script_noteworthy);
  var_9498424596754b4f = arraycombine(var_a631634dbbb93ca5, var_4e210c59337060c);
  trigger = getnoentvolumearray(trigger_name, #targetname)[0];

  if(isDefined(trigger)) {
    while(true) {
      trigger waittill(#"trigger", ent);

      if(isPlayer(ent)) {
        break;
      }

      waitframe();
    }

    if(isDefined(trigger.script_flag_set)) {
      level utility::flag_set(trigger.script_flag_set);
    }
  }

  if(isDefined(var_86b3499b4049b8aa)) {
    utility::flag_set(var_86b3499b4049b8aa);
  }

  if(var_9498424596754b4f.size > 0) {
    var_6545857bdf196919 = ob_story_mission_utils::function_5d03384bb6625b2e();

    foreach(player in var_6545857bdf196919) {
      activity_instance thread function_9ba79a3132ce54d3(player, var_9498424596754b4f, var_c092065643d7ac5f, var_848edcd21f2fa8aa, var_868503aa2f0d207, var_37a9a56fb48074d6);
    }

    level thread function_6d14505a3345bc44(var_9498424596754b4f, bink_name, var_7aa2c63db4b96592, b_looping, var_6d2baa2fe1775ae0, var_c092065643d7ac5f, var_848edcd21f2fa8aa);
  }
}

function function_60475284edbb43a8(var_814ba4e0b8f4dec4 = 1.5, bink_name, var_7aa2c63db4b96592, b_looping, var_6d2baa2fe1775ae0, var_411a50f4676e0707, var_868503aa2f0d207, var_37a9a56fb48074d6, var_539d7ecab403c70) {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  activity_instance = self;
  waitframe();
  var_a631634dbbb93ca5 = getscriptablearray(var_6d2baa2fe1775ae0, #script_noteworthy);
  var_4e210c59337060c = getentitylessscriptablearray(var_6d2baa2fe1775ae0, #script_noteworthy);
  var_9498424596754b4f = arraycombine(var_a631634dbbb93ca5, var_4e210c59337060c);

  if(isDefined(var_411a50f4676e0707)) {
    utility::flag_wait(var_411a50f4676e0707);
  }

  var_c092065643d7ac5f = "flag_" + var_6d2baa2fe1775ae0 + "_end";
  var_848edcd21f2fa8aa = "flag_" + var_6d2baa2fe1775ae0 + "_stop";
  level thread utility::flag_set_delayed(var_848edcd21f2fa8aa, var_814ba4e0b8f4dec4);

  if(var_9498424596754b4f.size > 0) {
    var_6545857bdf196919 = ob_story_mission_utils::function_5d03384bb6625b2e();

    foreach(player in var_6545857bdf196919) {
      activity_instance thread function_9ba79a3132ce54d3(player, var_9498424596754b4f, var_c092065643d7ac5f, var_848edcd21f2fa8aa, var_868503aa2f0d207, var_37a9a56fb48074d6, var_539d7ecab403c70);
    }

    level thread function_6d14505a3345bc44(var_9498424596754b4f, bink_name, var_7aa2c63db4b96592, b_looping, var_6d2baa2fe1775ae0, var_c092065643d7ac5f, var_848edcd21f2fa8aa);
  }
}

function function_9ba79a3132ce54d3(player, var_9498424596754b4f, var_c092065643d7ac5f, var_848edcd21f2fa8aa, var_868503aa2f0d207, var_37a9a56fb48074d6, var_539d7ecab403c70) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  activity_instance = self;
  var_674ee0abdfa99fed = 80;
  far_dist = 160;
  var_3516259d8b318a4a = squared(var_674ee0abdfa99fed);
  var_68683cd0fec692e1 = squared(far_dist);
  var_622d27bf7731f5e9 = 0;
  var_1b551bc3c85b5736 = 0;
  var_5fc2696eaecf3451 = 0;
  var_7639cacc79b5c662 = [];

  if(isDefined(var_539d7ecab403c70) && player utility::ent_flag(var_539d7ecab403c70)) {
    return;
  }

  if(isDefined(var_848edcd21f2fa8aa) && utility::flag(var_848edcd21f2fa8aa)) {
    return;
  }

  while(true) {
    if(isDefined(var_539d7ecab403c70) && player utility::ent_flag(var_539d7ecab403c70)) {
      break;
    }

    if(isDefined(var_848edcd21f2fa8aa) && level utility::flag(var_848edcd21f2fa8aa)) {
      break;
    }

    if(activity_instance.state != "Active") {
      break;
    }

    var_7639cacc79b5c662 = sortbydistancecullbyradius(var_9498424596754b4f, player.origin, far_dist);

    if(isDefined(var_7639cacc79b5c662[0])) {
      if(isDefined(var_37a9a56fb48074d6) && !var_5fc2696eaecf3451) {
        activity_instance function_1ccf2c772a3b527e(player, var_37a9a56fb48074d6, 1);
        var_5fc2696eaecf3451 = 1;
      }

      var_ff045c557257e969 = distancesquared(player.origin, var_7639cacc79b5c662[0].origin);

      if(var_ff045c557257e969 < var_3516259d8b318a4a) {
        player emp_debuff::play_emp_scramble(2);
        var_1b551bc3c85b5736 = 1;

        if(!var_622d27bf7731f5e9) {
          player function_1cdd28af12b71f9c(-5, 1);
          var_622d27bf7731f5e9 = 1;
        }
      } else {
        if(var_1b551bc3c85b5736) {
          player emp_debuff::stop_emp_scramble(2);
          var_1b551bc3c85b5736 = 0;
        }

        player emp_debuff::play_emp_scramble(1);

        if(var_622d27bf7731f5e9) {
          player function_5b4fdb83fe3bc736(1);
          var_622d27bf7731f5e9 = 0;
        }
      }
    } else {
      if(isDefined(var_868503aa2f0d207) && var_5fc2696eaecf3451) {
        activity_instance function_1ccf2c772a3b527e(player, var_868503aa2f0d207, 0);
        var_5fc2696eaecf3451 = 0;
      }

      player emp_debuff::clear_emp_scramble();
      var_1b551bc3c85b5736 = 0;
    }

    wait 1;
  }

  wait 1;
  player emp_debuff::clear_emp_scramble();
  player function_5b4fdb83fe3bc736();

  if(isDefined(var_c092065643d7ac5f)) {
    level utility::flag_set(var_c092065643d7ac5f);
  }

  if(isDefined(var_868503aa2f0d207) && var_5fc2696eaecf3451) {
    activity_instance function_1ccf2c772a3b527e(player, var_868503aa2f0d207, 0);
  }
}

function function_6d14505a3345bc44(var_efbc8c5a72fcd7d2, bink_name, var_7aa2c63db4b96592, b_looping, var_6d2baa2fe1775ae0, var_c092065643d7ac5f, var_848edcd21f2fa8aa) {
  utility::flag_wait("scriptables_ready");
  level notify(#"hash_ef8ffaff5154f13");

  foreach(screen in var_efbc8c5a72fcd7d2) {
    if(screen getscriptableparthasstate("screen", var_7aa2c63db4b96592)) {
      screen setscriptablepartstate("screen", var_7aa2c63db4b96592);
    }

    waitframe();
  }

  waitframe();
  function_3d2da654f996174d(var_efbc8c5a72fcd7d2, var_848edcd21f2fa8aa);

  if(isDefined(var_c092065643d7ac5f)) {
    utility::flag_set(var_c092065643d7ac5f);
  }
}

function function_3d2da654f996174d(var_efbc8c5a72fcd7d2, var_848edcd21f2fa8aa) {
  level endon(#"game_ended", #"bink_complete", #"hash_ef8ffaff5154f13");
  level lui_game_event_aggregator::registeronluieventcallback(&function_b23a53b5824fc944);
  var_99a34f1d773cde7f = [];

  if(isDefined(var_848edcd21f2fa8aa)) {
    if(isarray(var_848edcd21f2fa8aa)) {
      var_99a34f1d773cde7f = arraycombine(var_99a34f1d773cde7f, var_848edcd21f2fa8aa);
    } else {
      var_99a34f1d773cde7f[var_99a34f1d773cde7f.size] = var_848edcd21f2fa8aa;
    }
  }

  utility::flag_wait_any_array(var_99a34f1d773cde7f);

  foreach(screen in var_efbc8c5a72fcd7d2) {
    screen function_99c1d8f91f01aa95();
    waitframe();
  }

  stopcinematicforall();
}

function function_b23a53b5824fc944(channel, val) {
  if(channel == "bink_complete") {
    level notify(#"bink_complete");
  }
}

function function_1ccf2c772a3b527e(player, var_35b236497d02ee67, var_8a3ca1de0a0869d1) {
  activity_instance = self;

  if(utility::flag("flag_player_show_minimap") || utility::flag("flag_tunnels_prison_complete")) {
    return;
  }

  if(var_8a3ca1de0a0869d1) {
    iprintlnbold("<dev string:x290>" + var_35b236497d02ee67);
  } else {
    iprintlnbold("<dev string:x2a3>" + var_35b236497d02ee67);
  }

  activity_instance namespace_b451b5202140ccde::function_dac15947c2d451e9([player]);
  waitframe();
  activity_instance namespace_b451b5202140ccde::function_d3aa02fc5d62637d(var_35b236497d02ee67, [player]);
}

function function_ba1eb1b1d8ba8490() {}

function function_b2a7298af063a503() {
  if(!isDefined(self)) {
    return;
  }

  self endon(#"death");
  var_9f3191ed671fca85 = 225;

  if(isent(level.players[0])) {
    var_9f3191ed671fca85 = squared(level.players[0] getboundshalfsize()[0]);
  }

  n_radius = 32;

  while(true) {
    if(!isalive(self)) {
      return;
    }

    var_6545857bdf196919 = ob_story_mission_utils::function_5d03384bb6625b2e();

    if(!isarray(var_6545857bdf196919)) {
      return;
    }

    var_147f36b70a2f8293 = sortbydistancecullbyradius(var_6545857bdf196919, self.origin, n_radius);

    if(var_147f36b70a2f8293.size > 0) {
      player = var_147f36b70a2f8293[0];
      var_267d83ea41fee0ec = player getcentroid();
      var_8d911e34e027ec8d = self getcentroid();
      playerforward = anglesToForward(player.angles);
      var_c51215b779b5fe59 = vectorNormalize(player.origin - self.origin);

      if(distancesquared(var_267d83ea41fee0ec, var_8d911e34e027ec8d) <= var_9f3191ed671fca85) {
        self function_7f8988ce63c1623d(0);
        wait 3;
      } else if(vectordot(playerforward, var_c51215b779b5fe59) < 0 && distancesquared(var_267d83ea41fee0ec, var_8d911e34e027ec8d) >= 22500) {
        self function_7f8988ce63c1623d(0);
        wait 3;
      } else if(length(player getvelocity()) < 430 && vectordot(playerforward, var_c51215b779b5fe59) > 0) {
        self function_7f8988ce63c1623d(0);
        wait 3;
      } else {
        self function_7f8988ce63c1623d(1);
      }
    }

    waitframe();
  }
}

function function_376f4cf6d212ef9b(var_47a9a3a3a762b48d, var_14b04447cc02d5a9) {
  self endon(#"death");
  ob_story_mission_utils::function_ac2a2440f56b2342("difficulty_low");
  function_677a023b1546ec8(level.players[0]);
  self.dontdroploot = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.var_914a5379b8e8fd3 = 1;
  self.var_91442a0c87df2f49 = 32;
  val::set("zombie_friendly", "allow_unreachable_attack", 0);
  speed = "sprint";

  if(utility::cointoss()) {
    speed = "super_sprint";
  }

  thread function_b2a7298af063a503();
  thread function_321a59001f7e61f();
  thread zombie_utils::function_a8ce00e0448cb6f0(speed, "difficulty_region", 1);

  if(var_47a9a3a3a762b48d) {
    self.var_73d79b5219b914a7 = self.maxhealth;
    self.maxhealth = var_47a9a3a3a762b48d;
  }

  self disableaimassist();
  thread function_d2e963e3d9fd1a0e(5000);
}

function function_321a59001f7e61f() {
  level endon(#"game_ended");
  waypointid = undefined;

  while(true) {
    if(!isalive(self) || !isagent(self) || self.health <= 0 || self.type != "zombie") {
      break;
    }

    a_players = getplayersinradius(self.origin, 1024);

    if(a_players.size > 0 && !isDefined(waypointid)) {
      if(isDefined(level.objectiveidpool.active) && level.objectiveidpool.active.size > 20) {
        wait 1;
        continue;
      }

      waypointid = objidpoolmanager::requestobjectiveid();

      if(isDefined(waypointid)) {
        objidpoolmanager::objective_add_objective(waypointid, "active", self.origin, "hud_icon_minimap_player_enemy_ai", "icon_small");
        objidpoolmanager::update_objective_onentity(waypointid, self);
        objidpoolmanager::update_objective_setbackground(waypointid, 1);
        objidpoolmanager::function_373aaf492aabde6f(waypointid, 0, 255, 0);
        objidpoolmanager::function_586b631e7bbb592a(waypointid, 1);
      }
    } else if(isDefined(waypointid)) {
      if(!objidpoolmanager::function_fb05d646a96ed99e(waypointid)) {
        objidpoolmanager::returnobjectiveid(waypointid);
      }

      waypointid = undefined;
    }

    wait 1;
  }

  if(isDefined(waypointid)) {
    objidpoolmanager::returnobjectiveid(waypointid);
  }
}

function function_11266ff8ae084f14(var_725fccb7a39c4d9e) {
  self endon(#"death", #"hash_755d26458a238372");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isDefined(var_725fccb7a39c4d9e) && !utility::flag(var_725fccb7a39c4d9e)) {
      if(!level.is_squad_size_small || level.players.size > 2) {
        var_9f74b7296c79d3d9 = 80;
      } else {
        var_9f74b7296c79d3d9 = 60;
      }
    } else if(!level.is_squad_size_small || level.players.size > 2) {
      var_9f74b7296c79d3d9 = 30;
    } else {
      var_9f74b7296c79d3d9 = 20;
    }

    if(isDefined(attacker.directorspawndata.script_noteworthy) && isalive(attacker)) {
      switch (attacker.directorspawndata.script_noteworthy) {
        case #"hash_4ad475e6e15635bd":
          var_9f74b7296c79d3d9 += randomintrange(40, 80);
          break;
        case #"hash_c9ce32066612c729":
          var_9f74b7296c79d3d9 += randomintrange(20, 80);
          break;
        case #"hash_953decc7f31226d1":
          var_9f74b7296c79d3d9 += randomintrange(20, 60);
          break;
        case #"hash_5750d6ce52be2eda":
          var_9f74b7296c79d3d9 += randomint(60);
          break;
        default:
          break;
      }
    } else if(isDefined(objweapon) && isDefined(objweapon.basename)) {
      if(objweapon.basename == "sat_vtol_warship_proj_ob") {
        var_9f74b7296c79d3d9 += randomintrange(40, 80);
      } else if(objweapon.basename == "vtol_warship_turret_ob") {
        var_9f74b7296c79d3d9 += randomintrange(20, 80);
      }
    }

    if(var_9f74b7296c79d3d9 > 75) {
      namespace_b76ff2659823e89d::function_61b75f09c6601780();
      self kill();
    } else if(var_9f74b7296c79d3d9 > 50) {
      var_51ef870503967f06 = point[2] - self.origin[2];

      if(var_51ef870503967f06 > 48) {
        namespace_b76ff2659823e89d::dismember_head();
      } else {
        switch (randomint(5)) {
          case 0:
            namespace_b76ff2659823e89d::function_a3c15cd570e1bb61();
            break;
          case 1:
            namespace_b76ff2659823e89d::function_6b9f02ef952ce7bc();
            break;
          default:
            namespace_b76ff2659823e89d::function_14463e39cc414bab(1);
            break;
        }
      }
    } else if(utility::cointoss()) {
      zombie_knockdown::function_a113e6ee43535d37(attacker.origin, damage * 2);
    }

    wait 0.1;
  }
}

function function_a1f6804b27ef0d0e(var_d965d0d3bc6eec0b = "flag_gemini_exfil_igc_begin", var_b5c3d0fdb66bae01 = 1) {
  self notify(#"hash_e49b2e8bb6ed37ce");
  self endon(#"hash_e49b2e8bb6ed37ce");
  level endon(#"game_ended", var_d965d0d3bc6eec0b);
  self endon(#"death");
  player = self;
  var_9d6a912003a4f1fb = undefined;
  var_70c51be3d4733f5a = 0;

  if(utility::ent_flag("flag_prison_ai_corpse_cleanup")) {
    return;
  }

  utility::ent_flag_set("flag_prison_ai_corpse_cleanup");

  while(true) {
    if(!isDefined(self.origin)) {
      return;
    }

    var_847d084dec62c9ef = function_955f614470e71cb2(player.origin, 2048);
    var_847d084dec62c9ef = function_628bac9faa9d1e86(var_847d084dec62c9ef, player.origin, 1);

    if(getdvarint(@ "hash_8b88126412195b30", 0) == 1) {
      iprintlnbold("<dev string:x2b7>" + var_847d084dec62c9ef.size);
    }

    if(var_847d084dec62c9ef.size == 0) {
      wait 1;
      continue;
    }

    var_6328a8d099c428c = getaicount();

    if(var_6328a8d099c428c > 20) {
      switch (level.players.size) {
        case 3:
        case 4:
          var_9d6a912003a4f1fb = 3;
          break;
        case 2:
          var_9d6a912003a4f1fb = 4;
          break;
        case 1:
        default:
          var_9d6a912003a4f1fb = 6;
          break;
      }
    } else {
      switch (level.players.size) {
        case 3:
        case 4:
          var_9d6a912003a4f1fb = 4;
          break;
        case 2:
          var_9d6a912003a4f1fb = 5;
          break;
        case 1:
        default:
          var_9d6a912003a4f1fb = 8;
          break;
      }
    }

    if(var_847d084dec62c9ef.size > var_9d6a912003a4f1fb) {
      if(var_6328a8d099c428c > 30 || var_847d084dec62c9ef.size > 12) {
        var_70c51be3d4733f5a = 1;
      } else if(var_6328a8d099c428c > 20 && var_847d084dec62c9ef.size > 8) {
        var_70c51be3d4733f5a = 1;
      }

      var_e9ddb51fe25d20b0 = var_847d084dec62c9ef.size - var_9d6a912003a4f1fb;
      var_492921b20a7aa385 = var_e9ddb51fe25d20b0;
      var_ab73f7134f0b8e1c = 0;
      var_fb34d7681fe65fd9 = 0;
      var_ab73f7134f0b8e1c = function_441142be438ef9e1(var_847d084dec62c9ef, var_e9ddb51fe25d20b0, 0, 0);
      var_fb34d7681fe65fd9 += var_ab73f7134f0b8e1c;

      if(var_70c51be3d4733f5a && var_ab73f7134f0b8e1c < var_e9ddb51fe25d20b0) {
        var_e9ddb51fe25d20b0 -= var_ab73f7134f0b8e1c;
        var_847d084dec62c9ef = function_5713d46873b29625(var_847d084dec62c9ef);

        if(var_847d084dec62c9ef.size > 0) {
          var_ab73f7134f0b8e1c = function_441142be438ef9e1(var_847d084dec62c9ef, var_e9ddb51fe25d20b0, var_b5c3d0fdb66bae01, 1, 1);
          var_fb34d7681fe65fd9 += var_ab73f7134f0b8e1c;

          if(var_ab73f7134f0b8e1c < var_e9ddb51fe25d20b0) {
            var_e9ddb51fe25d20b0 -= var_ab73f7134f0b8e1c;
            var_847d084dec62c9ef = function_5713d46873b29625(var_847d084dec62c9ef);

            if(var_847d084dec62c9ef.size > 0) {
              var_ab73f7134f0b8e1c = function_441142be438ef9e1(var_847d084dec62c9ef, var_e9ddb51fe25d20b0, var_b5c3d0fdb66bae01, 1);
              var_fb34d7681fe65fd9 += var_ab73f7134f0b8e1c;
            }
          }
        }
      }
    }

    if(getdvarint(@ "hash_8b88126412195b30", 0) == 1) {
      wait 1;

      iprintlnbold("<dev string:x2c1>" + var_fb34d7681fe65fd9 + "<dev string:x2d3>" + var_492921b20a7aa385);
    }

    wait randomfloatrange(2, 4);
  }
}

function private function_441142be438ef9e1(var_847d084dec62c9ef, var_e9ddb51fe25d20b0, var_b5c3d0fdb66bae01 = 1, var_c351a5a5de90a8c7 = 0, var_d161cdef1eaba5a8 = 0, var_d8cfc4b660e7b9f9 = 1) {
  level endon(#"game_ended");
  var_ab73f7134f0b8e1c = 0;
  fov = cos(45);

  if(var_d8cfc4b660e7b9f9) {
    var_dbe23f4abfd54b1a = utility::getfx("vfx_sat_wc_ai_cradle_soldier_death_01");
    var_50e41ead1858f772 = utility::getfx("memory_cradle_dissipate_1");
  }

  for(i = 0; i < var_847d084dec62c9ef.size; i++) {
    if(var_ab73f7134f0b8e1c >= var_e9ddb51fe25d20b0) {
      return 1;
    }

    var_32a74c8283ef2b53 = var_847d084dec62c9ef[i];

    if(isDefined(var_32a74c8283ef2b53)) {
      if(var_b5c3d0fdb66bae01 && isDefined(var_32a74c8283ef2b53.team) && var_32a74c8283ef2b53.team != level.players[0].team) {
        continue;
      }

      var_c2216b35269f71e = within_fov_of_players(var_32a74c8283ef2b53.origin, fov, var_d161cdef1eaba5a8);

      if(var_c351a5a5de90a8c7 || !var_c2216b35269f71e) {
        if(getdvarint(@ "hash_8b88126412195b30", 0) == 1) {
          if(var_c2216b35269f71e) {
            if(var_d161cdef1eaba5a8) {
              color = (1, 1, 0);
            } else {
              color = (1, 0, 0);
            }
          } else {
            color = (0, 0, 1);
          }

          level thread function_927b709d63180a7c(var_32a74c8283ef2b53.origin, 32, 10, color);
        }

        if(var_c2216b35269f71e && var_d8cfc4b660e7b9f9) {
          if(var_32a74c8283ef2b53.team == level.players[0].team) {
            playFX(var_50e41ead1858f772, var_32a74c8283ef2b53.origin);
          } else {
            playFX(var_dbe23f4abfd54b1a, var_32a74c8283ef2b53.origin);
          }

          waitframe();
        }

        if(isDefined(var_32a74c8283ef2b53)) {
          var_32a74c8283ef2b53 delete();
          var_ab73f7134f0b8e1c++;
        }
      }
    }

    waitframe();
  }

  return var_ab73f7134f0b8e1c;
}

function function_17b823f23d4249e3() {}

function function_b95c324c7b2d9f63(origin, radius, var_1ef4f95baf2e9170 = 0.05, var_d8d89c6a1e17cfff, shouldstun = 0, stun_duration = 5) {
  if(!isvector(origin)) {
    return 0;
  }

  var_a9230a9277528281 = getaiarrayinradius(origin, radius, ["team_hundred_ninety", "team_two_hundred"]);

  if(isarray(var_d8d89c6a1e17cfff)) {
    foreach(agent in var_d8d89c6a1e17cfff) {
      if(isai(agent)) {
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
          agent namespace_b76ff2659823e89d::function_61b75f09c6601780();
          agent kill();
        }

        wait var_1ef4f95baf2e9170;
      }
    }
  }
}

function function_202b14bcd4140292(var_5744b013cdb4630 = 1, b_slow = 0) {
  self endon(#"death");
  a_players = utility::get_alive_players();

  if(var_5744b013cdb4630) {
    if(a_players.size > 0) {
      if(b_slow) {
        thread function_993b1192fd926235(a_players[0]);
      } else {
        zombie_utils::function_c2cee1190760989c();
      }
    }

    return;
  }

  thread function_1640ddf216db95ab();
}

function function_52f0905d3e087555(var_a757281358806c5b = 1) {
  self endon(#"death");

  if(var_a757281358806c5b) {
    ai::function_38dbe69f03da5207(int(self.maxhealth * 2));
    self.health = self.maxhealth;
    utility::function_32b24db3127bff40("bound", "bound_on");
    return;
  }

  var_fb2f98f9e8f799fa = self.health;

  if(var_fb2f98f9e8f799fa < self.max_health) {
    self.health = var_fb2f98f9e8f799fa;
  }

  utility::function_32b24db3127bff40("bound", "bound_off");
}

function function_993b1192fd926235(attacker) {
  if(zombie_utils::function_dd3887f0e9e7ff79()) {
    return;
  }

  utility::ent_flag_set("turned");
  params = spawnStruct();
  params.attacker = attacker;
  utility::function_32b24db3127bff40("base", "base_off");
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
  self.health = self.maxhealth;
  self.allowpain = 0;

  if(isDefined(attacker) && isDefined(attacker.team)) {
    self.team = attacker.team;
  }

  self clearpath();
}

function function_1640ddf216db95ab() {
  if(!zombie_utils::function_dd3887f0e9e7ff79()) {
    return;
  }

  utility::ent_flag_clear("turned");
  params = spawnStruct();
  callback::callback("on_brainrot_end", params);
  self.health = self.maxhealth;
  self.allowpain = 1;
  self.team = "neutral";
}

function function_54a189c04c75a149(var_e7775231c9c6a799 = 1, n_radius = 1024) {
  self endon(#"death");

  if(var_e7775231c9c6a799) {
    thread function_d2e963e3d9fd1a0e(n_radius);
    return;
  }

  self notify(#"hash_b46e22e1b2e1a04b");
}

function private function_d2e963e3d9fd1a0e(n_radius) {
  self endon(#"death", #"hash_b46e22e1b2e1a04b");

  while(true) {
    self function_fa32376aaa88a7a2(self.origin, n_radius);
    wait 1;
  }
}

function function_9446ab674b5088db() {
  self notify(#"hash_7398c786a2d39b84");
  utility::function_7c10ea82c1e305b8("gib_head", "gibbed_alive");
  utility::function_7c10ea82c1e305b8("base", "base_off");
  utility::function_7c10ea82c1e305b8("ambient", "off");
  self._blackboard.var_5692974bb0dd3579 = 0;

  if(!asm_bb::bb_movetyperequested("walk")) {
    zombie_utils::function_a8ce00e0448cb6f0("walk", "zombie_base_headless", 28);
  }
}

function function_e22d837e46a7216e(request_id, data, agent, ai_data) {
  agent endon(#"death");
  agent utility::function_7c10ea82c1e305b8("gib_leg_right", "gibbed");
  agent utility::function_7c10ea82c1e305b8("gib_leg_left", "gibbed");
  agent namespace_b76ff2659823e89d::function_7c84cd973f7925ea(1);
}

function function_f5811231f7438b8d(request_id, data, agent, ai_data) {
  agent endon(#"death");
  agent function_54a189c04c75a149(1);

  if(isPlayer(data)) {
    player_target = data;
    agent zombie_utils::function_943c4490a2b966c8(player_target);
  }
}

function function_75a1d247c9b08952(var_b3098453ac2fee44) {
  if(self.subclass != "zombie_base") {
    return;
  }

  if(isDefined(var_b3098453ac2fee44)) {
    namespace_659599414270bd0a::function_2cc7b958a83d151b("script_evolution", var_b3098453ac2fee44);
  }

  self._blackboard.var_30ab8ffc06e38f0a = 1;
  self._blackboard.var_a7ac06c0829177ee = 1;
  namespace_659599414270bd0a::function_341313cbbc642e59(1);
  namespace_659599414270bd0a::function_a746a1dd617df204(100);
  namespace_659599414270bd0a::function_be219a31cf6b00e1(1, undefined, 1);
}

function function_c8cbee5fb3b870c3() {
  if(issubstr(self.subclass, "zombie_vermin")) {
    return;
  }

  if(namespace_659599414270bd0a::function_7922b2bb1359d329()) {
    namespace_659599414270bd0a::function_a6f77ab5aeefaa75();
  }
}

function private function_5b477c1abb5d672f(subclass) {
  if(issubstr(subclass, "zombie_vermin")) {
    time = 4;
  } else if(issubstr(subclass, "zombie_parasite")) {
    time = 10;
  } else if(issubstr(subclass, "zombie_ghoul")) {
    time = 35;
  } else {
    time = 0;
  }

  return int(utility::function_4b74c15943231980(time));
}

function private function_203afe23edb9d304() {
  self endon(#"death");
  utility::function_32b24db3127bff40("transform", "transform_tell");
  wait 3;
  namespace_659599414270bd0a::function_341313cbbc642e59(1);
  namespace_659599414270bd0a::function_be219a31cf6b00e1(1);
  self._blackboard.var_5f2c4e295aea3c41 = 1;

  if(self._blackboard.onTheWall) {
    self._blackboard.var_89af3e0b1e21175 = 1;
  }

  self.var_a13bed1ac47e1b2c = 1;
  self.noragdoll = 1;
  self kill();
}

function function_a9376b156b863dd4(trig_targetname, flag_endon) {
  if(isDefined(flag_endon)) {
    if(level utility::flag(flag_endon)) {
      return;
    }
  }

  var_e8a7038c985f5b9b = getnoentvolumearray(trig_targetname, #targetname);

  if(var_e8a7038c985f5b9b.size == 0) {
    return;
  }

  foreach(trig in var_e8a7038c985f5b9b) {
    thread function_35357ee1c28da6f9(trig, flag_endon);
  }
}

function private function_35357ee1c28da6f9(trig, flag_endon) {
  level endon(#"game_ended", flag_endon);

  if(isDefined(flag_endon)) {
    level endon(flag_endon);
  }

  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(true) {
    trig waittill(#"trigger", data);

    if(isagent(data) && data.type == "zombie") {
      break;
    }
  }

  var_4a6cabf3de0aa5df = getscriptablearray(trig.target, #targetname);
  var_abb5932782e5da66 = getentitylessscriptablearray(trig.target, #targetname);
  var_adda8875a5807ea9 = arraycombine(var_4a6cabf3de0aa5df, var_abb5932782e5da66);

  if(var_adda8875a5807ea9.size == 0) {
    return;
  }

  if(isDefined(var_adda8875a5807ea9[0].script_index)) {
    var_adda8875a5807ea9 = utility::array_sort_by_script_index(var_adda8875a5807ea9);
  } else {
    var_adda8875a5807ea9 = arrayrandomize(var_adda8875a5807ea9);
  }

  for(i = 0; i < var_adda8875a5807ea9.size; i++) {
    if(isDefined(var_adda8875a5807ea9[i])) {
      var_adda8875a5807ea9[i] setscriptablepartstate("base", #"push outward");
      earthquake(0.1, 0.1, var_adda8875a5807ea9[i].origin, 512);
      playrumbleonposition("damage_light", var_adda8875a5807ea9[i].origin);
      wait randomfloatrange(0.5, 1.5);
    }
  }
}

function function_938edcc75e2bb90f(idamage, eattacker, objweapon, smeansofdeath) {
  if(isDefined(eattacker.var_ed7e32b499cce4e0) && isDefined(eattacker.grenadeweapon) && objweapon == eattacker.grenadeweapon) {
    idamage = int(eattacker.var_ed7e32b499cce4e0 * 0.1);
  }

  return idamage;
}

function function_677a023b1546ec8(player) {
  if(zombie_utils::function_dd3887f0e9e7ff79()) {
    return;
  }

  utility::ent_flag_set("turned");
  self.health = self.maxhealth;
  self.allowpain = 0;

  if(isDefined(player) && isDefined(player.team)) {
    self.team = player.team;
  } else {
    iprintlnbold("<dev string:x2ea>");
  }

  self clearpath();
}

function function_6bcecbb730bbec68() {
  utility::ent_flag_wait("stealth_enabled");
  wait 1;
  self.var_2f17175b25d497ef = function_45725eed211aafdf();

  if(isDefined(self.var_2f17175b25d497ef)) {
    utility::function_a5691d86c41d07b6(&function_6907628b3e8e5965, "all");
  }
}

function function_45725eed211aafdf(v_origin) {
  if(isDefined(v_origin)) {
    origin = v_origin;
  } else {
    origin = self.origin;
  }

  if(!isDefined(origin)) {
    return;
  }

  if(isDefined(level.var_5a646ea8e8b153df)) {
    foreach(trig in level.var_5a646ea8e8b153df) {
      if(ispointinvolume(origin, trig)) {
        return trig;
      }
    }
  }
}

function function_bad3d752e10eebc(v_origin) {
  if(isDefined(v_origin)) {
    origin = v_origin;
  } else {
    origin = self.origin;
  }

  player_count = 0;

  if(isDefined(level.var_5a646ea8e8b153df)) {
    var_2f17175b25d497ef = function_45725eed211aafdf(origin);

    if(isDefined(var_2f17175b25d497ef)) {
      foreach(player in level.players) {
        if(ispointinvolume(player.origin, var_2f17175b25d497ef)) {
          player_count++;
        }
      }
    }
  }

  return player_count;
}

function function_6907628b3e8e5965(event) {
  if(!isDefined(self.var_2f17175b25d497ef)) {
    return false;
  }

  if(!ispointinvolume(self.origin, self.var_2f17175b25d497ef)) {
    return false;
  }

  if(!ispointinvolume(event.origin, self.var_2f17175b25d497ef)) {
    return true;
  }

  return false;
}

function function_a8d4d78033f6456d(requestid, var_70f83d0893b6973a, var_68b32a8bafee7061, var_21c07b93c64cefc8 = 512) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(isDefined(var_68b32a8bafee7061)) {
    if(utility::flag(var_68b32a8bafee7061)) {
      return;
    }

    level endon(var_68b32a8bafee7061);
  }

  while(true) {
    if(!isvector(var_70f83d0893b6973a)) {
      return;
    }

    var_22b65f6dbdf06919 = utility::function_4325398d215ecda5(var_70f83d0893b6973a, level.players);

    if(!isDefined(var_22b65f6dbdf06919)) {
      return;
    }

    function_b417a9d813542c31(requestid, [var_22b65f6dbdf06919]);
    var_1f30ece26f79f525 = distance2d(var_70f83d0893b6973a, var_22b65f6dbdf06919.origin) + var_21c07b93c64cefc8;
    data = function_9b649316adcccbaa(requestid);

    foreach(ai in data.ai) {
      if(isDefined(ai)) {
        players = getplayersinradius(ai.origin, 512);

        if(players.size > 0) {
          waitframe();
          continue;
        }

        var_778463950afa2a8e = distance2d(var_70f83d0893b6973a, ai.origin);

        if(var_778463950afa2a8e > var_1f30ece26f79f525) {
          ai function_f1ca11d6adaef60e();
          wait randomfloatrange(0.5, 1.5);
        }
      }

      waitframe();
    }

    wait 2;
  }
}

function function_f1ca11d6adaef60e(var_eacab03c2744d324 = 1) {
  var_88ceefbb76ce4cec = zombie_utils::function_46ea1b3f9d0c30e9();

  if(isDefined(self) && var_eacab03c2744d324 && !var_88ceefbb76ce4cec) {
    self.dontdroploot = 1;
    self.var_a13bed1ac47e1b2c = 1;
    ai::function_dd7b3233e5b07718(1);
  }
}

function function_6fd9eb6c8ad80bbc(params) {
  if(isDefined(params.objweapon) && isPlayer(params.eattacker)) {
    if(params.objweapon.basename == "sat_me_knife_mp") {
      if(params.biscritical) {
        var_1972ec364a0cf63a = self.maxhealth * 0.6;
      } else {
        var_1972ec364a0cf63a = self.maxhealth * 0.3;
      }

      if(!math::within_fov_2d(self.origin, self.angles, params.eattacker.origin, cos(95))) {
        var_1972ec364a0cf63a *= 3;
      }

      return int(var_1972ec364a0cf63a);
    } else if(params.objweapon.basename == "sat_combataxe_ob") {
      if(params.biscritical) {
        var_baa380a3657e4139 = self.maxhealth * 1.5;
      } else {
        var_baa380a3657e4139 = self.maxhealth * 0.8;
      }

      if(!math::within_fov_2d(self.origin, self.angles, params.eattacker.origin, cos(95))) {
        var_baa380a3657e4139 *= 2;
      }

      return int(var_baa380a3657e4139);
    }
  }

  return params.idamage;
}

function function_f53463c3213de6a1(var_faa602d093763f7e, var_f8e7dcf370abd35a, var_217ffa519703fc91, var_4d90ee080bee46bd) {
  self notify(#"hash_42d27bf3a9e26800");
  self endon(#"hash_42d27bf3a9e26800");
  self endon(#"death", #"hash_755d26458a238372");

  if(!isagent(self)) {
    return;
  }

  var_e3a01336ae2f9dfd = undefined;

  if(isDefined(var_faa602d093763f7e)) {
    var_e3a01336ae2f9dfd = utility::getStruct(var_faa602d093763f7e, "targetname");
  }

  n_chance = randomint(26);
  var_6328a8d099c428c = getaicount();

  if(var_6328a8d099c428c > var_217ffa519703fc91) {
    n_chance += 25;
  } else if(var_6328a8d099c428c < var_4d90ee080bee46bd) {
    n_chance -= 25;
  }

  if(isDefined(var_f8e7dcf370abd35a) && utility::flag(var_f8e7dcf370abd35a)) {
    n_chance += 25;
  }

  if(isDefined(self.enemy) && self.enemy.directorspawndata.script_noteworthy == "juggernaut") {
    n_chance += 25;
  } else {
    var_f912c3050ae9e947 = function_d4451e723cacc364(cos(45), 0, 0, 1, 512, 1024);

    if(var_f912c3050ae9e947) {
      n_chance -= 25;
    }
  }

  if(n_chance > 50) {
    if(isDefined(var_e3a01336ae2f9dfd)) {
      magicbullet("sat_ar_eagle_mp", self getEye() + anglesToForward(vectortoangles(self getEye() - var_e3a01336ae2f9dfd.origin + (0, 0, 512)) * 100), self getEye());
      return;
    }

    magicbullet("sat_ar_eagle_mp", self getEye() + anglesToForward(self.angles) * 100, self getEye());
  }
}

function function_b8a6e5d594fbfcc3(struct_targetname, var_36ee0dada2a9d05f, flag_endon, var_7a3200505def1ebd = 0) {
  level endon(#"game_ended");
  s_attractor = utility::getStruct(struct_targetname, "targetname");

  if(!isDefined(s_attractor)) {
    return;
  }

  n_radius = 512;

  if(isDefined(s_attractor.radius)) {
    n_radius = s_attractor.radius;
  }

  if(isDefined(var_36ee0dada2a9d05f)) {
    utility::flag_wait(var_36ee0dada2a9d05f);
  }

  attractor = zombie_attractor_manager::add_attractor(s_attractor, 0, 6000, 0, undefined, &function_d6d3cf48c4c17f4d, 0, "team_hundred_ninety");
  function_331b0b435327b77e(attractor, s_attractor.origin, n_radius);

  if(var_7a3200505def1ebd) {
    thread function_aa737f46d1bac4bd(attractor, s_attractor);
  }

  function_72e7e4ec443bd555(s_attractor, flag_endon, n_radius);
  s_attractor utility::ent_flag_set("flag_remove_noncombat_attractor");
  zombie_attractor_manager::remove_attractor(attractor);
}

function private function_d6d3cf48c4c17f4d(attractor, zombie) {
  if(!isalive(zombie) || !isDefined(attractor)) {
    return false;
  }

  if(zombie utility::ent_flag("scene_active")) {
    return false;
  }

  return true;
}

function private function_72e7e4ec443bd555(s_attractor, flag_endon, n_radius) {
  level endon(flag_endon);
  var_ec68e0c6a4d9ec38 = n_radius * 2;

  while(!utility::flag(flag_endon)) {
    var_6f5c0bece5deb66e = getaiarrayinradius(s_attractor.origin, var_ec68e0c6a4d9ec38, "team_hundred_ninety");

    if(var_6f5c0bece5deb66e.size > 0) {
      break;
    }

    wait 0.1;
  }
}

function private function_331b0b435327b77e(attractor, origin, radius, var_50d7d36595e1100c = 20) {
  level endon(#"game_ended");
  var_4ab26c2ecd72d137 = [];
  var_5d9e3edb71253afb = getrandomnavpoints(origin, radius, var_50d7d36595e1100c);

  for(i = 0; i < var_5d9e3edb71253afb.size; i++) {
    pos = var_5d9e3edb71253afb[i];
    var_75319c5420c61a27 = getclosestpointonnavmesh(var_5d9e3edb71253afb[i]);
    slot = spawnStruct();
    slot.origin = var_75319c5420c61a27;
    var_4ab26c2ecd72d137[var_4ab26c2ecd72d137.size] = slot;
  }

  zombie_attractor_manager::function_a46b4b348405aec3(attractor, var_4ab26c2ecd72d137);
}

function private function_aa737f46d1bac4bd(attractor, s_attractor) {
  level endon(#"game_ended");
  var_ab375741abb2788a = [];

  while(!utility::ent_flag("flag_remove_noncombat_attractor")) {
    var_255232a5c5895cf6 = getaispeciesarray("all", "zombie");

    if(isDefined(var_255232a5c5895cf6) && var_255232a5c5895cf6.size > 0) {
      foreach(zombie in var_255232a5c5895cf6) {
        if(isalive(zombie) && !arraycontains(var_ab375741abb2788a, zombie)) {
          if(zombie.target_attractor == attractor) {
            var_ab375741abb2788a = arraycombineunique(var_ab375741abb2788a, [zombie]);
            zombie thread ai_delete_when_out_of_sight(512, 1024);
          }
        }

        waitframe();
      }
    }

    wait 1;
  }

  waitframe();

  if(var_ab375741abb2788a.size > 0) {
    foreach(zombie in var_ab375741abb2788a) {
      if(isalive(zombie)) {
        zombie notify(#"hash_fc42fb143ecc3617");
      }

      waitframe();
    }
  }
}

function function_871f8c9e25b9a076() {}

function function_4408fb951c105cb4(trigger_targetname, var_4cc0d6c492112ce5, var_68b32a8bafee7061, var_66983e9b7f1e4f98 = 1) {
  level endon(#"game_ended");

  if(isDefined(var_68b32a8bafee7061)) {
    if(level utility::flag(var_68b32a8bafee7061)) {
      return;
    }

    level endon(var_68b32a8bafee7061);
  }

  var_626cc4f7c4470e4e = getEntArray(trigger_targetname, #targetname);
  var_e8a7038c985f5b9b = getnoentvolumearray(trigger_targetname, #targetname);
  var_5cba3aa7cba1a93c = arraycombine(var_626cc4f7c4470e4e, var_e8a7038c985f5b9b);

  if(var_5cba3aa7cba1a93c.size == 0) {
    assertmsg("<dev string:x31e>" + trigger_targetname);
    return;
  }

  var_f8178163be04ed2 = spawnStruct();
  var_f8178163be04ed2.var_66983e9b7f1e4f98 = var_66983e9b7f1e4f98;

  if(isDefined(var_68b32a8bafee7061)) {
    var_f8178163be04ed2.var_68b32a8bafee7061 = var_68b32a8bafee7061;
  }

  thread utility::array_thread(var_5cba3aa7cba1a93c, &function_86f26ea0ba29b10, var_f8178163be04ed2);
  var_f8178163be04ed2 waittill(#"hash_c6eae80684a9ed2b", player);

  if(isDefined(var_4cc0d6c492112ce5)) {
    level utility::flag_set(var_4cc0d6c492112ce5);
  }

  return player;
}

function function_86f26ea0ba29b10(var_f8178163be04ed2) {
  level endon(#"game_ended");

  if(isDefined(var_f8178163be04ed2.var_68b32a8bafee7061)) {
    if(level utility::flag(var_f8178163be04ed2.var_68b32a8bafee7061)) {
      return;
    }

    level endon(var_f8178163be04ed2.var_68b32a8bafee7061);
  }

  while(true) {
    self waittill(#"trigger", data);

    if(var_f8178163be04ed2.var_66983e9b7f1e4f98) {
      if(isPlayer(data) && !isbot(data)) {
        break;
      }

      continue;
    }

    if(isPlayer(data)) {
      break;
    }
  }

  var_f8178163be04ed2 notify(#"hash_c6eae80684a9ed2b", data);
}

function function_c9ef16e04fc11b50(trigger_targetname, var_4cc0d6c492112ce5, n_timeout = 10, var_66983e9b7f1e4f98 = 1) {
  level endon(#"game_ended");
  var_626cc4f7c4470e4e = getEntArray(trigger_targetname, #targetname);
  var_e8a7038c985f5b9b = getnoentvolumearray(trigger_targetname, #targetname);
  var_5cba3aa7cba1a93c = arraycombine(var_626cc4f7c4470e4e, var_e8a7038c985f5b9b);

  if(var_5cba3aa7cba1a93c.size == 0) {
    assertmsg("<dev string:x31e>" + trigger_targetname);
    return;
  }

  var_f8178163be04ed2 = spawnStruct();
  var_f8178163be04ed2.var_66983e9b7f1e4f98 = var_66983e9b7f1e4f98;
  var_f8178163be04ed2.a_players = [];
  thread utility::array_thread(var_5cba3aa7cba1a93c, &function_86f26ea0ba29b10, var_f8178163be04ed2);
  thread function_b589dfb78a3e00a3(var_f8178163be04ed2, n_timeout);
  var_8049135caf426c1d = function_1e99baeb42611a06(var_f8178163be04ed2);
  var_f8178163be04ed2 notify(#"hash_96038e5b7938b4de");

  if(isDefined(var_4cc0d6c492112ce5)) {
    level utility::flag_set(var_4cc0d6c492112ce5);
  }

  return var_8049135caf426c1d;
}

function private function_1e99baeb42611a06(var_f8178163be04ed2) {
  level endon(#"game_ended");
  var_f8178163be04ed2 endon(#"hash_96038e5b7938b4de");
  var_f43eb6e734c44585 = level.players;

  if(var_f8178163be04ed2.var_66983e9b7f1e4f98) {
    foreach(player in var_f43eb6e734c44585) {
      if(isbot(player)) {
        var_f43eb6e734c44585 = arrayremove(var_f43eb6e734c44585, player);
      }
    }
  }

  while(true) {
    var_f8178163be04ed2 waittill(#"hash_c6eae80684a9ed2b", player);

    if(!arraycontains(var_f8178163be04ed2.a_players, player)) {
      var_f8178163be04ed2.a_players = arraycombineunique(var_f8178163be04ed2.a_players, [player]);
    }

    if(var_f8178163be04ed2.a_players.size >= var_f43eb6e734c44585.size) {
      break;
    }

    waitframe();
  }

  return var_f8178163be04ed2.a_players.size >= var_f43eb6e734c44585.size;
}

function private function_b589dfb78a3e00a3(var_f8178163be04ed2, n_timeout) {
  level endon(#"game_ended");
  var_f8178163be04ed2 endon(#"hash_96038e5b7938b4de");
  var_f8178163be04ed2 waittill(#"hash_c6eae80684a9ed2b", player);
  wait utility::function_4b74c15943231980(n_timeout);
  var_f8178163be04ed2 notify(#"hash_96038e5b7938b4de");
}

function function_9509e2570ae46265(trigger_targetname, var_4cc0d6c492112ce5, flag_endon, n_timeout = 10, var_66983e9b7f1e4f98 = 1) {
  level endon(#"game_ended");
  var_626cc4f7c4470e4e = getEntArray(trigger_targetname, #targetname);
  var_e8a7038c985f5b9b = getnoentvolumearray(trigger_targetname, #targetname);
  var_5cba3aa7cba1a93c = arraycombine(var_626cc4f7c4470e4e, var_e8a7038c985f5b9b);

  if(var_5cba3aa7cba1a93c.size == 0) {
    assertmsg("<dev string:x31e>" + trigger_targetname);
    return;
  }

  if(var_5cba3aa7cba1a93c.size > 1) {
    assertmsg("<dev string:x341>" + trigger_targetname);
    return;
  }

  trig = var_5cba3aa7cba1a93c[0];
  var_f8178163be04ed2 = spawnStruct();
  var_f8178163be04ed2.a_players = [];
  var_f43eb6e734c44585 = level.players;

  if(var_66983e9b7f1e4f98) {
    foreach(player in var_f43eb6e734c44585) {
      if(isbot(player)) {
        var_f43eb6e734c44585 = arrayremove(var_f43eb6e734c44585, player);
      }
    }
  }

  trig thread function_78d324e7c1a9e7d(var_f8178163be04ed2, var_f43eb6e734c44585);
  var_8049135caf426c1d = function_65e2b4659eb7e39d(var_f8178163be04ed2, var_f43eb6e734c44585, n_timeout);
  var_f8178163be04ed2 notify(#"hash_29512dea4e516697");

  if(isDefined(var_4cc0d6c492112ce5)) {
    level utility::flag_set(var_4cc0d6c492112ce5);
  }

  return var_8049135caf426c1d;
}

function function_c00e724156609769(trigger, var_66983e9b7f1e4f98) {
  level endon(#"game_ended");
  var_1852ba9fa0ffcf45 = [];

  if(isstring(trigger)) {
    var_626cc4f7c4470e4e = getEntArray(trigger, #targetname);
    var_e8a7038c985f5b9b = getnoentvolumearray(trigger, #targetname);
    var_5cba3aa7cba1a93c = arraycombine(var_626cc4f7c4470e4e, var_e8a7038c985f5b9b);

    if(var_5cba3aa7cba1a93c.size == 0) {
      assertmsg("<dev string:x31e>" + trigger);
      return var_1852ba9fa0ffcf45;
    } else if(var_5cba3aa7cba1a93c.size > 1) {
      assertmsg("<dev string:x341>" + trigger);
      return var_1852ba9fa0ffcf45;
    }

    trig = var_5cba3aa7cba1a93c[0];
  } else {
    trig = trigger;
  }

  a_players = ob_story_mission_utils::function_5d03384bb6625b2e();

  foreach(player in a_players) {
    if(player istouching(trig)) {
      var_1852ba9fa0ffcf45 = arraycombineunique(var_1852ba9fa0ffcf45, [player]);
    }
  }

  return var_1852ba9fa0ffcf45;
}

function private function_78d324e7c1a9e7d(var_f8178163be04ed2, var_f43eb6e734c44585) {
  level endon(#"game_ended");
  var_f8178163be04ed2 endon(#"hash_29512dea4e516697");

  while(true) {
    foreach(player in var_f43eb6e734c44585) {
      if(player istouching(self)) {
        if(!arraycontains(var_f8178163be04ed2.a_players, player)) {
          var_f8178163be04ed2.a_players = arraycombineunique(var_f8178163be04ed2.a_players, [player]);
        }

        continue;
      }

      if(arraycontains(var_f8178163be04ed2.a_players, player)) {
        var_f8178163be04ed2.a_players = arrayremove(var_f8178163be04ed2.a_players, player);
      }
    }

    waitframe();
  }
}

function private function_65e2b4659eb7e39d(var_f8178163be04ed2, var_f43eb6e734c44585, n_timeout) {
  level endon(#"game_ended");
  var_f8178163be04ed2 endon(#"hash_29512dea4e516697");
  var_dd40cf6520d59892 = gettime() + utility::function_4b74c15943231980(n_timeout);

  while(true) {
    if(var_f8178163be04ed2.a_players.size == 0) {
      var_dd40cf6520d59892 = gettime() + utility::function_4b74c15943231980(n_timeout);
      waitframe();
      continue;
    }

    if(var_f8178163be04ed2.a_players.size == var_f43eb6e734c44585.size || n_timeout > 0 && gettime() >= var_dd40cf6520d59892) {
      if(var_f8178163be04ed2.a_players.size > 0) {
        break;
      }
    }

    waitframe();
  }

  return var_f8178163be04ed2.a_players.size == var_f43eb6e734c44585.size;
}

function function_e28ab256acac0688(var_5cba3aa7cba1a93c, var_e841d6518c4f7916 = 1) {
  foreach(trig in var_5cba3aa7cba1a93c) {
    var_e318a553d1d911e0 = trig function_73bd7925ab7e8a36(var_e841d6518c4f7916);

    if(var_e318a553d1d911e0) {
      return true;
    }
  }

  return false;
}

function function_73bd7925ab7e8a36(var_e841d6518c4f7916 = 1) {
  if(var_e841d6518c4f7916) {
    a_players = ob_story_mission_utils::function_5d03384bb6625b2e();
  } else {
    a_players = level.players;
  }

  foreach(player in a_players) {
    if(player istouching(self)) {
      return true;
    }
  }

  return false;
}

function function_639cb13b89345618(a_players, var_7f765cb9e4f35759) {
  count = 0;

  foreach(player in a_players) {
    if(player utility::ent_flag(var_7f765cb9e4f35759)) {
      count++;
    }
  }

  if(count < a_players.size) {
    return false;
  }

  return true;
}

function function_57180a47f178d6d6(trigger_name, var_b6966ed2c8ae1d47) {
  player = self;
  trigger = getnoentvolumearray(trigger_name, #targetname)[0];

  if(trigger) {
    while(true) {
      if(player istouching(trigger)) {
        break;
      }

      waitframe();
    }

    player utility::ent_flag_set(var_b6966ed2c8ae1d47);
  }
}

function function_2882012987ca932d() {
  if(!isDefined(level.trigger_stealth_shadow)) {
    level.trigger_stealth_shadow = [];
  }

  level.trigger_stealth_shadow = getEntArray("trig_tunnels_prison_stealth_shadow", #targetname);

  if(level.trigger_stealth_shadow.size > 0) {
    thread utility::array_thread(level.trigger_stealth_shadow, &function_aeedb05f43818a65);
  }

  level utility::flag_wait("flag_tunnels_anteroom_doors_locked");
  utility::array_delete(level.trigger_stealth_shadow);
  level.trigger_stealth_shadow = undefined;
}

function private function_aeedb05f43818a65() {
  self endon(#"death");
  registerstealthshadowtrigger(self);

  while(true) {
    self waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(player utility::ent_flag_exist("stealth_in_shadow") && player utility::ent_flag("stealth_in_shadow")) {
      continue;
    }

    player thread function_6db05cb6dddb3d62(self);
  }
}

function private function_6db05cb6dddb3d62(trigger) {
  self endon(#"death");
  player::setplayervisibilityflag("stealth_in_shadow");
  setplayerobscured(self, 1);

  while(isDefined(trigger) && self istouching(trigger)) {
    wait 0.1;
  }

  player::function_dc59df84a8dcb0e0("stealth_in_shadow");
  setplayerobscured(self, 0);
}

function function_da056ed98444d295() {}

function function_1ff93f2b1149dd76(origin, radius = 512, var_af9066e32cc4e172 = 1) {
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e();

  if(isDefined(origin)) {
    if(!isDefined(radius) || radius <= 0) {
      a_players = sortbydistance(a_players, origin);
    } else {
      a_players = sortbydistancecullbyradius(a_players, origin, radius);
    }
  }

  if(a_players.size > 0) {
    if(var_af9066e32cc4e172) {
      a_players = arrayrandomize(a_players);
    }

    for(i = 0; i < a_players.size; i++) {
      if(!isbot(a_players[i]) && a_players[i].sessionstate == "playing") {
        return a_players[i];
      }
    }
  }
}

function function_22bc129d80ed2fc7(var_5b721fadd9a64191) {
  self notify(#"hash_b8c601214387d42");
  self endon(#"hash_b8c601214387d42");
  self endon(#"death");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"pickedupweapon");
    function_5f0c7542d0b467df(var_5b721fadd9a64191);
    wait 0.1;
  }
}

function function_eac36da555a7ceb4() {
  self notify(#"hash_da4d13247fe0e5c3");
  self endon(#"hash_da4d13247fe0e5c3");
  player = self;
  player endon(#"disconnect");

  while(true) {
    player utility::waittill_any("pickedupweapon", "weapon_change");

    if(player.currentprimaryweapon.basename != "sat_me_knife_mp") {
      player utility::callsharedfunc(#"hint", #"add_simple", "hint_gemini_tertiary", &"sat_ob/hint_gemini_tertiary_knife", 10);
      return;
    }
  }
}

function function_5f0c7542d0b467df(var_5b721fadd9a64191) {
  foreach(weapon in self.meleeweapons) {
    if(weapon.basename == "sat_me_knife_mp") {
      item_weapon::function_40e1cbd0e1f47d1a(weapon, var_5b721fadd9a64191);
      break;
    }
  }
}

function function_84a5d81fa8784f4f() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self forceweaponinspect();
  waitframe();

  while(self function_985124b0e1e74f2e()) {
    if(self useButtonPressed() || self attackButtonPressed() || self fragButtonPressed() || self secondaryoffhandbuttonPressed() || self meleeButtonPressed()) {
      break;
    }

    waitframe();
  }

  self function_60e112d2e106b00a();
  waitframe();
  self function_7d73d6786e51ae1f();
}

function function_29dfb8ef412360e0() {
  players = ob_story_mission_utils::function_5d03384bb6625b2e();

  if(!isDefined(players[0])) {
    players = level.players;
  }

  if(!isDefined(players[0])) {
    iprintln("<dev string:x36f>");
  }

  return players[0].team;
}

function function_1bb5685e6471069d() {
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e();
  var_6f5c0bece5deb66e = getaiarray();

  if(var_6f5c0bece5deb66e.size == 0) {
    return false;
  }

  foreach(enemy in var_6f5c0bece5deb66e) {
    if(!isalive(enemy)) {
      continue;
    }

    if(isPlayer(enemy.enemy)) {
      return true;
    }
  }

  return false;
}

function function_b89408bec75f5c14(flag_endon, var_ff7969d4eb2f286e, var_db2dd693ffe67898 = 1, var_b6a3b055ccd5f1e1 = 1, var_cbd2d8de295dc63e, player_speed) {
  thread function_11b08751350445fe(var_db2dd693ffe67898, flag_endon, var_ff7969d4eb2f286e);

  if(var_b6a3b055ccd5f1e1) {
    player_utility::function_99d180c3f0ca93b8(self, "iw9_swimming", 2);
  }

  if(isDefined(var_cbd2d8de295dc63e)) {
    thread function_4d2db5d7026cb93f(var_cbd2d8de295dc63e, flag_endon);
  }

  if(isDefined(player_speed)) {
    function_c2850a2d50e50e60(player_speed);
  }

  self.var_d437dcf8578c9305 = 1;
}

function function_9623f1811bc192b4(intensity = "low", duration = 1, flag_endon, var_8d9e784788b733bd) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isDefined(flag_endon) && level utility::flag(flag_endon)) {
    return;
  }

  if(isDefined(var_8d9e784788b733bd) && utility::ent_flag(var_8d9e784788b733bd)) {
    return;
  }

  if(intensity == "low") {
    shakeoverride = "player_soundveil_shake_reduced_mp";
    var_1d38d06d1b0dc98 = 3;
    earthquakeintensity = 0.2;
    rumble = "artillery_rumble_light";
  } else if(intensity == "vlow") {
    shakeoverride = "player_soundveil_shake_reduced_mp";
    var_1d38d06d1b0dc98 = 1;
    earthquakeintensity = 0.1;
    rumble = undefined;
  } else {
    shakeoverride = "player_soundveil_shake_mp";
    var_1d38d06d1b0dc98 = 5;
    earthquakeintensity = 0.5;
    rumble = "artillery_rumble_heavy";
  }

  player_utility::function_99d180c3f0ca93b8(self, shakeoverride, 1);
  emp_debuff::play_emp_scramble(var_1d38d06d1b0dc98);
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", 1.5, flag_endon, [self]);
  earthquake(earthquakeintensity, duration, self.origin, 512);

  if(isDefined(rumble)) {
    playrumbleonposition(rumble, self.origin);
  }

  if(isDefined(flag_endon)) {
    level utility::flag_wait_or_timeout(flag_endon, duration);
  } else {
    wait duration;
  }

  player_utility::function_c14762bb6e0b4edb(self);
  emp_debuff::stop_emp_scramble(var_1d38d06d1b0dc98);
}

function function_16357e04a0cbe73d(var_bbca58854256b0bc, var_c096bb54d4487d30 = 2) {
  self notify(#"hash_a062b65ac757a73a");
  player_utility::function_c14762bb6e0b4edb(self);
  self notify(#"hash_ede4fd47b51b964");
  thread function_3d53a678a99e1268(1, var_c096bb54d4487d30);
  utility::ent_flag_clear("player_camera_sway");
  self.var_d437dcf8578c9305 = 0;
}

function function_11b08751350445fe(var_ac410f1d8148059f = 1, flag_endon, var_ff7969d4eb2f286e = 1, var_4114bccfd16215bf = 0) {
  function_e81a960fc2c1cfe0(var_ac410f1d8148059f);

  if(var_4114bccfd16215bf) {
    thread function_d3628e3a5e8b1088(flag_endon, var_ff7969d4eb2f286e);
    return;
  }

  thread function_91b9d12c388523f9(flag_endon, var_ff7969d4eb2f286e);
}

function function_9ba5ed9b115739b() {
  utility::ent_flag_set("player_camera_sway");
  self.var_c7b6c9bfdbf8d9fc = spawn("script_model", self.origin);
  self.var_c7b6c9bfdbf8d9fc.angles = self getplayerangles();
  self playersetgroundreferenceent(self.var_c7b6c9bfdbf8d9fc);
}

function function_e81a960fc2c1cfe0(var_ac410f1d8148059f = 1, base_duration = 5, var_3d5b2211e88edf48 = 1, var_5246448d7b38f733 = 2, var_383c77ff371414de = 2, var_abf3b8fd5c580283 = 4, var_553c3d5ee85ffb72 = 0.5, var_37564fdc125b1dac = 1) {
  if(!isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    function_9ba5ed9b115739b();
  }

  if(getdvarint(@ "hash_ccecb2781660d0fc") == 1) {
    base_duration *= 4;
    var_ac410f1d8148059f *= 0.25;
  }

  if(var_ac410f1d8148059f >= 1) {
    self.var_c7b6c9bfdbf8d9fc.base_duration = base_duration;
    self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48 = var_3d5b2211e88edf48;
  } else {
    self.var_c7b6c9bfdbf8d9fc.base_duration = base_duration * 1 / var_ac410f1d8148059f;
    self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48 = var_3d5b2211e88edf48 * 1 / var_ac410f1d8148059f;
  }

  self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 = var_5246448d7b38f733 * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de = var_383c77ff371414de * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 = var_abf3b8fd5c580283 * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72 = var_553c3d5ee85ffb72 * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_37564fdc125b1dac = var_37564fdc125b1dac * var_ac410f1d8148059f;
}

function function_2bba09510ee8823d() {
  if(isDefined(self.var_550963bbb003c756)) {
    return self.var_550963bbb003c756;
  }

  return (0, 0, 0);
}

function function_91b9d12c388523f9(flag_endon, var_ff7969d4eb2f286e = 1) {
  self notify(#"hash_7f790220e3ad35e7");
  self endon(#"hash_7f790220e3ad35e7");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    function_e81a960fc2c1cfe0();
  }

  if(var_ff7969d4eb2f286e) {
    self.var_c7b6c9bfdbf8d9fc.angles = function_2bba09510ee8823d();
  } else {
    self.var_c7b6c9bfdbf8d9fc.angles = (0, 0, 0);
    duration = self.var_c7b6c9bfdbf8d9fc.base_duration + self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48;
    self.var_c7b6c9bfdbf8d9fc rotateTo(function_2bba09510ee8823d(), duration, duration * 0.2, duration * 0.4);
    wait duration;
  }

  while(utility::ent_flag("player_camera_sway") && !level utility::flag(flag_endon)) {
    duration = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.base_duration - self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48, self.var_c7b6c9bfdbf8d9fc.base_duration + self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);
    yaw = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 * -1 - self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72, self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733);
    pitch = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de * -1 - self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72, self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de);
    roll = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 * -1 - self.var_c7b6c9bfdbf8d9fc.var_37564fdc125b1dac, self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283);
    self.var_c7b6c9bfdbf8d9fc rotateTo((yaw, pitch, roll) + function_2bba09510ee8823d(), duration, duration * 0.2, duration * 0.4);
    wait duration + randomfloat(self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);

    if(!utility::ent_flag("player_camera_sway") || level utility::flag(flag_endon)) {
      break;
    }

    duration = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.base_duration - self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48, self.var_c7b6c9bfdbf8d9fc.base_duration + self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);
    yaw = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 * -1, self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 + self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72);
    pitch = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de * -1, self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de + self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72);
    roll = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 * -1, self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 + self.var_c7b6c9bfdbf8d9fc.var_37564fdc125b1dac);
    self.var_c7b6c9bfdbf8d9fc rotateTo((yaw, pitch, roll) + function_2bba09510ee8823d(), duration, duration * 0.2, duration * 0.4);
    wait duration + randomfloat(self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);
  }

  if(!level utility::flag(flag_endon)) {
    duration = min(30, self.var_c7b6c9bfdbf8d9fc.base_duration * 2);
    self.var_c7b6c9bfdbf8d9fc rotateTo(function_2bba09510ee8823d(), duration, duration * 0.2, duration * 0.4);
    level utility::flag_wait_or_timeout(flag_endon, duration);
  }

  if(!level utility::flag(flag_endon)) {
    duration = min(60, self.var_c7b6c9bfdbf8d9fc.base_duration * 4);
  } else {
    duration = min(3, self.var_c7b6c9bfdbf8d9fc.base_duration);
  }

  self.var_c7b6c9bfdbf8d9fc rotateTo((0, 0, 0), duration, duration * 0.2, duration * 0.4);
  wait duration;
  wait 0.2;

  if(isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    self playersetgroundreferenceent(undefined);
    self.var_550963bbb003c756 = (0, 0, 0);
    wait 0.2;
    self.var_c7b6c9bfdbf8d9fc delete();
    wait 0.2;
    self.var_c7b6c9bfdbf8d9fc = undefined;
  }
}

function function_d3628e3a5e8b1088(flag_endon, var_ff7969d4eb2f286e = 1) {
  self notify(#"hash_55196d40770c490a");
  self endon(#"hash_55196d40770c490a");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    function_e81a960fc2c1cfe0();
  }

  if(var_ff7969d4eb2f286e) {
    self.var_c7b6c9bfdbf8d9fc.angles = function_2bba09510ee8823d();
  }

  duration = min(3, self.var_c7b6c9bfdbf8d9fc.base_duration);
  self.var_c7b6c9bfdbf8d9fc rotateTo(function_2bba09510ee8823d(), duration, duration * 0.2, duration * 0.4);
  level utility::flag_wait_or_timeout(flag_endon, duration);

  if(!level utility::flag(flag_endon)) {
    duration = min(30, self.var_c7b6c9bfdbf8d9fc.base_duration * 4);
  } else {
    duration = min(3, self.var_c7b6c9bfdbf8d9fc.base_duration);
  }

  self.var_c7b6c9bfdbf8d9fc rotateTo((0, 0, 0), duration, duration * 0.2, duration * 0.4);
  wait duration;
  wait 0.2;

  if(isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    self playersetgroundreferenceent(undefined);
    self.var_550963bbb003c756 = (0, 0, 0);
    wait 0.2;
    self.var_c7b6c9bfdbf8d9fc delete();
  }
}

function function_4d2db5d7026cb93f(intensity = "low", flag_endon) {
  self notify(#"hash_8bb6acba39a2659c");
  self endon(#"hash_8bb6acba39a2659c");
  self endon(#"death_or_disconnect", #"hash_a062b65ac757a73a", #"hash_a74b20c9dd43e5dc");
  level endon(#"flag_tunnels_prison_complete");

  if(intensity == "low") {
    shockfile = % "sound_veil_reduced_mp";
  } else {
    shockfile = % "sound_veil_mp";
  }

  while(isDefined(self) && !level utility::flag("flag_tunnels_prison_complete")) {
    shellshock_utility_cpmp::_shellshock(shockfile, #"stun", 0.5, 0);
    wait 0.5;
  }
}

function function_1cdd28af12b71f9c(var_7127a9fac78f7c72, fov_time) {
  if(!isDefined(self.defaultbasefov)) {
    self.defaultbasefov = getdvarfloat(@ "cg_targetbasefov", 65);
  }

  if(!isDefined(var_7127a9fac78f7c72)) {
    fov_value = self.defaultbasefov;
  } else if(self ispcplayer()) {
    fov_value = clamp(self.defaultbasefov + var_7127a9fac78f7c72, 30, 110);
  } else {
    fov_value = clamp(self.defaultbasefov + var_7127a9fac78f7c72, 30, 170);
  }

  if(!isDefined(fov_time)) {
    fov_time = 0;
  }

  self modifybasefov(fov_value, fov_time);
}

function function_5b4fdb83fe3bc736(fov_time = 0.5) {
  function_1cdd28af12b71f9c(undefined, fov_time);
  self.defaultbasefov = undefined;
}

function function_c2850a2d50e50e60(speed_scale = 0.65, var_c7d03068a1382c47 = "modified_speed") {
  weapons::function_4512b7715789e4cf(var_c7d03068a1382c47, speed_scale);
  weapons::updatemovespeedscale();
}

function function_3d53a678a99e1268(var_8977995536aabcd6 = 0.8, var_2ca1cd018ecc2b85 = 1, var_c7d03068a1382c47 = "modified_speed") {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_ede4fd47b51b964");
  start_speed_scale = 0;

  if(isDefined(self.var_e5996377e9a13e32[var_c7d03068a1382c47])) {
    start_speed_scale = self.var_e5996377e9a13e32[var_c7d03068a1382c47];
  }

  var_1c83185125fa8090 = utility::function_4b74c15943231980(var_2ca1cd018ecc2b85);
  timeelapsed = 0;
  starttime = gettime();

  while(true) {
    timeelapsed = gettime() - starttime;
    frac = min(1, timeelapsed / var_1c83185125fa8090);
    scalar = math::lerp(start_speed_scale, var_8977995536aabcd6, frac);
    weapons::function_4512b7715789e4cf(var_c7d03068a1382c47, scalar);
    weapons::updatemovespeedscale();
    waitframe();
  }
}

function function_bae1261087dc9a83(var_c7d03068a1382c47 = "modified_speed") {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self notify(#"hash_ede4fd47b51b964");
  waitframe();

  if(isDefined(self.var_e5996377e9a13e32[var_c7d03068a1382c47])) {
    weapons::function_986fc44dada307f4(var_c7d03068a1382c47);
  }
}

function function_2f67757085a7d964(var_8d9e784788b733bd, var_dc26775ee2f678d4) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  thread function_558aa04fa245313();

  if(isDefined(var_8d9e784788b733bd) || isDefined(var_dc26775ee2f678d4)) {
    if(isDefined(var_8d9e784788b733bd) && isDefined(var_dc26775ee2f678d4)) {
      utility::waittill_any_ents(level, var_dc26775ee2f678d4, self, var_8d9e784788b733bd);
    } else if(isDefined(var_dc26775ee2f678d4)) {
      level utility::flag_wait(var_dc26775ee2f678d4);
    } else {
      utility::ent_flag_wait(var_8d9e784788b733bd);
    }

    thread function_4812f9b646bab98d();
  }
}

function function_558aa04fa245313() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect", #"hash_3635881c11c7eff2");
  var_6965ef9712a0fc8d = 2;
  self.oobtype = var_6965ef9712a0fc8d;
  oobtimeleft = 10;
  self.oobtimeleft = oobtimeleft * 1000;
  self.oobendtime = int(gettime() + self.oobtimeleft);
  self setclientomnvar("ui_out_of_bounds_type", var_6965ef9712a0fc8d);
  self setclientomnvar("ui_out_of_bounds_countdown", self.oobendtime);
  val::group_set("enterOOB", 0);

  while(true) {
    wait oobtimeleft;
    oobtimeleft = randomfloatrange(5, 29);
    self.oobtimeleft = oobtimeleft * 1000;
    self.oobendtime = int(gettime() + self.oobtimeleft);
    self setclientomnvar("ui_out_of_bounds_countdown", self.oobendtime);
  }
}

function function_4812f9b646bab98d() {
  self notify(#"hash_3635881c11c7eff2");
  self setclientomnvar("ui_out_of_bounds_type", 0);
  self setclientomnvar("ui_out_of_bounds_countdown", 0);
  val::group_reset("enterOOB");
}

function function_178de2439c77b626() {
  foreach(player in level.players) {
    player armor::function_164c824617d7e8d7(3);
    player item_ammo::function_5b3e00ec8cebdbea(undefined, 1, 1, 0);
  }
}

function function_56cd13284dc5e2d9() {
  utility::add_fx("player_cold_breath", "vfx_sat_mp_ob_gem_cold_breath_chd_1");
  level.var_747e2e0a98755952 = 1;
}

function function_96a0e2a80ed29132(var_14edd12998ee8ae6 = "flag_gemini_exfil_igc_begin") {
  self notify(#"hash_3ce7194a587d813a");
  self endon(#"hash_3ce7194a587d813a");
  self endon(#"death");

  if(!isDefined(level.var_747e2e0a98755952)) {
    function_56cd13284dc5e2d9();
  }

  if(!isDefined(self.var_a58705549cbc61d8)) {
    v_eye = self getEye();
    var_468ea283b58f2758 = v_eye - (0, 0, 5);
    var_8c21b829b51b0cb8 = var_468ea283b58f2758 + anglesToForward(self.angles) * 14;
    self.var_a58705549cbc61d8 = utility::spawn_tag_origin(var_8c21b829b51b0cb8, self.angles);
    self.var_a58705549cbc61d8 show();
    self.var_a58705549cbc61d8 linkTo(self);
  }

  waitframe();

  while(!utility::flag(var_14edd12998ee8ae6)) {
    playFXOnTag(level._effect["player_cold_breath"], self.var_a58705549cbc61d8, "tag_origin");
    wait randomfloatrange(8, 12);
  }
}

function function_8f5ecb74b92331c(n_timeout = 5, var_8d9e784788b733bd) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self setdemeanorviewmodel("relaxed", "sat_ges_demeanor_relaxed_gundown_gem");
  waitframe();
  timeout = gettime() + utility::function_4b74c15943231980(n_timeout);

  while(gettime() < timeout) {
    if(isDefined(var_8d9e784788b733bd) && utility::ent_flag(var_8d9e784788b733bd)) {
      break;
    }

    if(self attackButtonPressed()) {
      break;
    }

    if(self playerads() > 0.5) {
      break;
    }

    if(length(self getvelocity()) > 10) {
      break;
    }

    wait 0.1;
  }

  self setdemeanorviewmodel("normal");
}

function function_5e0ec074b46e6e09(var_96577af395901f63, var_610a8cdc6d5cf8f4 = 1.8) {
  player = self;
  level thread namespace_60d9b3cbf41663fe::function_d90053228ff20554(var_610a8cdc6d5cf8f4);
  var_3bbc690b66f44465 = "gemini_prison_underground_start";
  player thread ob_story_mission_utils::function_bc948fc39bbbb4bc(1, var_3bbc690b66f44465);

  if(isDefined(var_96577af395901f63)) {
    level utility::flag_wait(var_96577af395901f63);
  }

  wait var_610a8cdc6d5cf8f4;
  player thread ob_story_mission_utils::function_bc948fc39bbbb4bc(0, var_3bbc690b66f44465);
}

function function_bbf656a0b4c64354(var_68b32a8bafee7061 = "flag_prison_blockade_defeated") {
  level endon(#"game_ended");
  self notify(#"hash_cbe75516c8282118");
  self endon(#"death", #"hash_cbe75516c8282118");

  while(!utility::flag(var_68b32a8bafee7061)) {
    self waittill(#"hash_932dfd9883e7de52", eattacker);

    if(isDefined(eattacker)) {
      if(!isDefined(self.player_attacker) || eattacker != self.player_attacker) {
        function_38eac3bbcb473e50(eattacker);
      }
    }

    wait randomfloatrange(1, 3);
  }
}

function function_24410a0d29b3ba36(einflictor, eattacker, victim, idamage, idflags, smeansofdeath, objweapon, var_ca02bfdd611a56f4, vpoint, vdir, shitloc, psoffsettime, modelindex, partname, lightarmordamage) {
  if(isagent(eattacker) && !eattacker utility::ent_flag("zombie_helper_target") && eattacker.unittype == "soldier" && eattacker.classname != "actor_sat_ob_enemy_specialist_sniper") {
    eattacker utility::ent_flag_set("zombie_helper_target");
    victim notify(#"hash_932dfd9883e7de52", eattacker);
  }
}

function private function_38eac3bbcb473e50(player_attacker) {
  self endon(#"death", #"hash_4fa34e467e5b800d", #"hash_cbe75516c8282118");

  if(!isDefined(player_attacker) || player_attacker.team != "team_hundred_ninety") {
    return;
  }

  childthread function_27b91c371e387d5f(player_attacker);
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e();
  var_33b6d545d1a88b7b = 1;

  if(a_players.size < 3) {
    var_33b6d545d1a88b7b = 2;
  }

  self.player_attacker = player_attacker;

  if(!isDefined(self.zombie_follower)) {
    self.zombie_follower = undefined;
  }

  if(!isDefined(self.zombie_helper)) {
    self.zombie_helper = spawnStruct();
  } else if(isDefined(self.zombie_helper.ai_array) && self.zombie_helper.ai_array.size > 0) {
    return;
  }

  if(!isDefined(self.zombie_helper.ai_array)) {
    self.zombie_helper.ai_array = [];
  }

  while(isDefined(player_attacker)) {
    self.zombie_helper function_662bc797edfdfa9d("zombie_base");
    var_aceca2b20af2d03f = var_33b6d545d1a88b7b - self.zombie_helper.ai_array.size;

    if(var_aceca2b20af2d03f > 0) {
      for(i = 0; i < var_aceca2b20af2d03f; i++) {
        zombie_helper = function_6f1d246d579bca5e(player_attacker);

        if(isDefined(zombie_helper)) {
          assert(player_attacker.team == "<dev string:x38d>", "<dev string:x3a1>");
          childthread function_ec95c5b3bd90bef8(zombie_helper, player_attacker);
        }

        wait 1;
      }

      wait 1;
    }

    wait 1;
  }
}

function private function_6f1d246d579bca5e(player_attacker) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_cbe75516c8282118");

  if(!isDefined(player_attacker)) {
    return;
  }

  player_attacker endon(#"death");
  zombie_helper = undefined;
  a_zombies = getaiarray(self.team);
  a_zombies = sortbydistancecullbyradius(a_zombies, self.origin, 2048);

  if(a_zombies.size > 0) {
    foreach(zombie in a_zombies) {
      if(!isalive(zombie)) {
        continue;
      }

      if(zombie namespace_b76ff2659823e89d::is_crawling()) {
        continue;
      }

      if(zombie utility::ent_flag("ai_nerf")) {
        continue;
      }

      if(zombie.team == "team_hundred_ninety") {
        continue;
      }

      if(zombie utility::ent_flag("scene_active")) {
        continue;
      }

      if(isDefined(zombie.target_attractor)) {
        continue;
      }

      if(zombie == self.zombie_follower) {
        return zombie;
      }

      if(zombie utility::ent_flag("zombie_helper") || zombie utility::ent_flag("zombie_follower")) {
        continue;
      }

      if(isalive(zombie.enemy)) {
        var_eb14336c93af04e7 = distance2dsquared(zombie.origin, zombie.enemy.origin);
        var_fa283f0a884fef70 = distance2dsquared(zombie.origin, self.origin);

        if(var_eb14336c93af04e7 < var_fa283f0a884fef70) {
          continue;
        }
      }

      zombie_helper = zombie;
      break;
    }
  }

  return zombie_helper;
}

function private function_ec95c5b3bd90bef8(zombie_helper, player_attacker) {
  if(!isDefined(zombie_helper)) {
    return;
  }

  zombie_helper utility::ent_flag_set("zombie_helper");
  self.zombie_helper.ai_array = arraycombineunique(self.zombie_helper.ai_array, [zombie_helper]);
  thread function_7534109ecb00056d(zombie_helper, player_attacker);
  zombie_helper function_fa32376aaa88a7a2(player_attacker.origin, 1024);

  if(isDefined(player_attacker)) {
    zombie_helper val::set("zombie_friendly", "allow_unreachable_attack", 1);

    if(!level utility::flag("flag_prison_topside_completed")) {
      zombie_helper.attackeraccuracy = 0.5;
    }

    zombie_helper forcethreatupdate();
    zombie_helper getenemyinfo(player_attacker);
    zombie_helper zombie_utils::function_a8ce00e0448cb6f0("sprint", "zombie_helper", 25);
    zombie_helper function_f2fdf8ef124744e8(0, player_attacker);

    if(getdvarint(@ "hash_6019a9ce3ecebdaa", 0)) {
      childthread function_963a01935b23ce1b(zombie_helper, player_attacker);
    }
  }
}

function private function_27b91c371e387d5f(player_attacker) {
  player_attacker waittill(#"death");
  self notify(#"hash_4fa34e467e5b800d");
}

function private function_7534109ecb00056d(zombie_helper, player_attacker) {
  utility::waittill_any_ents(zombie_helper, "death", player_attacker, "death");

  if(isDefined(zombie_helper) && isDefined(zombie_helper._blackboard)) {
    zombie_helper utility::ent_flag_clear("zombie_helper");
    zombie_helper val::set("zombie_friendly", "allow_unreachable_attack", 0);
    zombie_helper thread ai_nerf(4, "run");
  }

  if(isDefined(self)) {
    self.zombie_helper.ai_array = arrayremove(self.zombie_helper.ai_array, zombie_helper);
  }
}

function function_d2b84d79fdae4fb7(zombie_follower) {
  self endon(#"death");
  zombie_follower waittill(#"death");
  self.zombie_follower = undefined;
}

function function_ee6076d043cfa4d7(zombie_follower) {
  self endon(#"death");
  zombie_follower endon(#"death");
  level utility::flag_wait("flag_prison_blockade_defeated");
  zombie_follower function_54d3d4ceb3d0bc90();
}

function function_963a01935b23ce1b(zombie_helper, player_attacker) {
  self endon(#"death");

  while(isDefined(zombie_helper) && isDefined(player_attacker)) {
    if(!isalive(zombie_helper) || !isalive(player_attacker)) {
      return;
    }

    print3d(player_attacker.origin + (0, 0, 72), "<dev string:x3d9>", (1, 0, 0), 1, 1, 2);
    print3d(zombie_helper.origin + (0, 0, 72), "<dev string:x3e9>", (0, 1, 0), 1, 1, 2);
    thread utility::draw_line_for_time(zombie_helper.origin, player_attacker.origin, 0, 0, 1, 0.1);
    wait 0.1;
  }
}

function function_c8160479b6b7649(zombie_follower) {
  self endon(#"death");

  while(isalive(zombie_follower)) {
    print3d(zombie_follower.origin + (0, 0, 72), "<dev string:x3f7>", (1, 1, 0), 1, 1.5, 2);
    thread utility::draw_line_for_time(zombie_follower.origin, self.origin, 0, 1, 1, 0.1);

    if(isDefined(zombie_follower.enemy)) {
      thread utility::draw_line_for_time(zombie_follower.origin, zombie_follower.enemy.origin, 1, 0, 1, 0.1);
    }

    wait 0.1;
  }
}

function within_fov_of_players(end_origin, fov = 0.707106, var_d161cdef1eaba5a8 = 0) {
  var_250be8e150cff222 = undefined;

  for(i = 0; i < level.players.size; i++) {
    playereye = level.players[i] getEye();
    var_250be8e150cff222 = utility::within_fov(playereye, level.players[i] getplayerangles(), end_origin, fov);

    if(var_250be8e150cff222) {
      if(var_d161cdef1eaba5a8) {
        if(sighttracepassed(playereye, end_origin, 0, level.players[i])) {
          return true;
        } else {
          continue;
        }
      }

      return true;
    }
  }

  return false;
}

function function_420568b6541ce511() {}

function function_51e3aaef58423855(var_557bc1830d7ef7dd, var_228147e58ff654e6, userdata = undefined, var_b60496d5b429ae0f, cleanuptype = 2, var_c60a13eba6baced = 0, var_26c2bffa1edee104, var_2a35c135810dbe22) {
  request_id = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_557bc1830d7ef7dd, 0, 1, 1, cleanuptype);

  if(isDefined(var_228147e58ff654e6)) {
    namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, var_228147e58ff654e6, userdata);
  }

  if(!isDefined(var_26c2bffa1edee104)) {
    var_26c2bffa1edee104 = &function_1d57a24d43e5f893;
  }

  namespace_76de21d55cf80789::function_16b0131751c4fb39(request_id, var_26c2bffa1edee104);

  if(isDefined(var_2a35c135810dbe22)) {
    ai_spawn_director::function_5a08798970350207(request_id, var_2a35c135810dbe22, userdata);
  }

  namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);

  if(self.var_9c4a0b2cae577c1b) {
    self.var_9c4a0b2cae577c1b[request_id].cleanuptype = cleanuptype;
  }

  if(isDefined(var_b60496d5b429ae0f)) {
    thread function_6fa3b0c5823726f3(var_b60496d5b429ae0f, request_id, var_c60a13eba6baced);
  }

  return request_id;
}

function function_1d57a24d43e5f893(request_id, user_data, var_62a6b384c0358219) {
  return true;
}

function function_6fa3b0c5823726f3(var_b60496d5b429ae0f, request_id, var_c60a13eba6baced = 0) {
  level utility::flag_wait(var_b60496d5b429ae0f);

  if(isDefined(self.var_9c4a0b2cae577c1b[request_id])) {
    if(var_c60a13eba6baced) {
      namespace_76de21d55cf80789::function_46dadc3aca2ffac0(request_id, var_c60a13eba6baced);
      return;
    }

    function_6af54a95c8fea484(request_id);
  }
}

function function_6af54a95c8fea484(request_id, var_c60a13eba6baced = 0, var_8c0b9efa3145cbb4 = 1) {
  activityinstance = self;
  var_9c4a0b2cae577c1b = activityinstance.var_9c4a0b2cae577c1b ?? [];
  encounterrequest = var_9c4a0b2cae577c1b[request_id];

  if(isDefined(encounterrequest)) {
    if(encounterrequest.spawntype == 0 && encounterrequest.var_9a413db82b180c81) {
      activity_instance_common::function_32302285cf865c56(activityinstance, undefined, "Active", "AI Director spawn approval for encounter: " + request_id + " was granted");
      encounterrequest.var_9a413db82b180c81 = 0;
    }

    if(isDefined(encounterrequest.cleanuptype)) {
      var_8c0b9efa3145cbb4 = encounterrequest.cleanuptype == 2;
    }

    if(var_8c0b9efa3145cbb4) {
      function_a8c7910253bb1f28(request_id);
    } else {
      ai_spawn_director::function_c0dbeea93ba5e2fe(request_id, 0, var_c60a13eba6baced);
    }

    if(activityinstance.var_9c4a0b2cae577c1b) {
      activityinstance.var_9c4a0b2cae577c1b[request_id] = undefined;
    }
  }
}

function function_97b700689f1e4cbd(var_c60a13eba6baced = 0, var_8c0b9efa3145cbb4 = 1) {
  activityinstance = self;
  var_9c4a0b2cae577c1b = activityinstance.var_9c4a0b2cae577c1b ?? [];

  foreach(requestid, encounterrequest in var_9c4a0b2cae577c1b) {
    activityinstance function_6af54a95c8fea484(requestid, var_c60a13eba6baced, var_8c0b9efa3145cbb4);
  }
}

function function_64f308173dd1484c(request_id, var_cdb665c03b873a33, ai_count = 0) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(true) {
    var_8201a0fe6bdfb03 = function_9b649316adcccbaa(request_id);

    if(!isDefined(var_8201a0fe6bdfb03.ai) || var_8201a0fe6bdfb03.ai.size <= ai_count) {
      break;
    }

    waitframe();
  }

  level utility::flag_set(var_cdb665c03b873a33);
}

function function_33f225491d1d6e10(n_delay) {
  level endon(#"game_ended");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  ai_array = getaiarray();

  if(ai_array.size > 0) {
    foreach(ai in ai_array) {
      if(isDefined(ai)) {
        if(ai.magic_bullet_shield || ai.damageshield) {
          continue;
        }

        ai ai::function_dd7b3233e5b07718(1);
        waitframe();
      }
    }
  }

  waitframe();
  removeallcorpses();
}

function ai_delete_when_out_of_sight(var_8d9a65e2291210e0 = 1024, var_394398f8123a043f = 4096, within_fov = 0.766, var_7792cfd89b3d1495 = 1, var_519555f61d578791 = 1, latency = 0, var_eb569220497c3457 = 1) {
  self notify(#"hash_ac44bd766fc00a48");
  self endon(#"hash_ac44bd766fc00a48");
  self endon(#"death", #"hash_fc42fb143ecc3617");

  while(true) {
    if(!isDefined(self)) {
      return;
    }

    var_f912c3050ae9e947 = function_d4451e723cacc364(within_fov, var_7792cfd89b3d1495, latency, var_eb569220497c3457, var_8d9a65e2291210e0, var_394398f8123a043f);

    if(var_f912c3050ae9e947) {
      if(var_519555f61d578791) {
        thread ai_nerf();
      }
    } else {
      break;
    }

    wait 1;
  }

  function_6db88e9571f4e393();
}

function function_d4451e723cacc364(within_fov = 0.766, var_7792cfd89b3d1495 = 1, latency = 0, var_eb569220497c3457 = 1, var_8d9a65e2291210e0, var_394398f8123a043f) {
  if(!isalive(self)) {
    return;
  }

  self endon(#"death");
  var_b6ed8b80bf860e51 = undefined;

  if(isDefined(var_8d9a65e2291210e0)) {
    var_b6ed8b80bf860e51 = squared(var_8d9a65e2291210e0);
  }

  var_5b917eb1c4da68 = undefined;

  if(isDefined(var_394398f8123a043f)) {
    var_5b917eb1c4da68 = squared(var_394398f8123a043f);
  }

  playerseesme = undefined;

  for(i = 0; i < level.players.size; i++) {
    player = level.players[i];

    if(!isalive(player)) {
      waitframe();
      continue;
    }

    if(var_eb569220497c3457 && function_1126734ff63ac79c()) {
      if(player.sessionstate != "playing") {
        waitframe();
        continue;
      } else if(player::isinlaststand(player)) {
        waitframe();
        continue;
      }
    }

    var_e7ed3aba400093aa = undefined;

    if(isDefined(var_5b917eb1c4da68) || isDefined(var_b6ed8b80bf860e51)) {
      var_e7ed3aba400093aa = distancesquared(player.origin, self.origin);

      if(isDefined(var_5b917eb1c4da68) && var_e7ed3aba400093aa > var_5b917eb1c4da68) {
        waitframe();
        continue;
      }

      if(isDefined(var_b6ed8b80bf860e51) && var_e7ed3aba400093aa < var_b6ed8b80bf860e51) {
        return 1;
      }
    }

    playerseesme = function_3387994d8a0fd69a(player, within_fov, var_7792cfd89b3d1495, latency, var_eb569220497c3457);

    if(playerseesme) {
      return playerseesme;
    }

    waitframe();
  }

  return 0;
}

function private function_3387994d8a0fd69a(player, within_fov = 0.766, var_7792cfd89b3d1495 = 1, latency = 0, var_eb569220497c3457 = 1) {
  if(!isalive(self)) {
    return;
  }

  if(var_eb569220497c3457 && function_1126734ff63ac79c()) {
    if(player.sessionstate != "playing") {
      return 0;
    } else if(player::isinlaststand(player)) {
      return 0;
    }
  }

  self endon(#"death");
  currenttime = gettime();

  if(isDefined(self.playerseesme) && isDefined(self.playerseesmetime) && self.playerseesmetime + latency >= currenttime) {
    assert(isDefined(self.playerseesme));
    return self.playerseesme;
  }

  self.playerseesmetime = currenttime;
  self.playerseesme = undefined;
  playereye = player getEye();

  if(utility::within_fov(playereye, player.angles, self.origin, within_fov)) {
    if(var_7792cfd89b3d1495) {
      feetorigin = self.origin;

      if(sighttracepassed(playereye, feetorigin, 1, player, self)) {
        self.playerseesme = player;
        return self.playerseesme;
      }

      eyeorigin = self getapproxeyepos();

      if(sighttracepassed(playereye, eyeorigin, 1, player, self)) {
        self.playerseesme = player;
        return self.playerseesme;
      }

      midorigin = (eyeorigin + feetorigin) * 0.5;

      if(sighttracepassed(playereye, midorigin, 1, player, self)) {
        self.playerseesme = player;
        return self.playerseesme;
      }
    } else {
      self.playerseesme = player;
    }
  }

  return self.playerseesme;
}

function function_6db88e9571f4e393() {
  if(!isalive(self)) {
    return;
  }

  if(isDefined(self.magic_bullet_shield) && self.magic_bullet_shield) {
    ai::stop_magic_bullet_shield();
  }

  function_c8cbee5fb3b870c3();

  if(!utility::ent_flag("scene_active") && self.type == "zombie") {
    var_88ceefbb76ce4cec = zombie_utils::function_46ea1b3f9d0c30e9();

    if(var_88ceefbb76ce4cec) {
      return;
    }
  }

  self.dontdroploot = 1;
  self.var_a13bed1ac47e1b2c = 1;
  ai::function_dd7b3233e5b07718(1);
}

function function_1126734ff63ac79c() {
  if(!isDefined(self.asmname) || !self asmhasstate(self.asmname, "despawn_in")) {
    return false;
  }

  aliases = archetypegetaliases(self.animsetname, "despawn");

  if(!isDefined(aliases) || aliases.size == 0) {
    return false;
  }

  return true;
}

function function_36dac947a6f0444c() {}

function function_87124b79a77abfe2(flag_endon) {
  if(utility::ent_flag("tunnels_prison_zombie_stealth")) {
    return;
  }

  utility::ent_flag_set("tunnels_prison_zombie_stealth");
  self.stealth_manager = spawnStruct();
  self.stealth_manager.var_d81967536c133f4a = 0;
  self.stealth_manager.var_d0bf10f61a87b364 = [];

  if(getdvarint(@ "hash_3946792eb0b185df", 1)) {
    thread function_40b326d9f4b11a84(flag_endon);
  }

  thread function_96607614cc0fd574(flag_endon);
  level utility::flag_wait(flag_endon);
  level callback::callback(#"hash_c692dcb8a92d659c", {
    #player: self
  });

  if(utility::ent_flag_exist("tunnels_prison_zombie_stealth") && utility::ent_flag("tunnels_prison_zombie_stealth")) {
    utility::ent_flag_clear("tunnels_prison_zombie_stealth");
  }
}

function function_f3ccd56c8ffb732c() {}

function function_40b326d9f4b11a84(flag_endon) {
  self notify(#"hash_39543266646088b0");
  self endon(#"hash_39543266646088b0");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isPlayer(self) || isbot(self)) {
    return;
  }

  utility::ent_flag_init("stealth_heartbeat_on");
  waitframe();

  while(true) {
    time = gettime();
    var_3690a5ceb18541f8 = function_38bae62785e389c0();

    if(isDefined(var_3690a5ceb18541f8)) {
      if(!utility::ent_flag("stealth_heartbeat_on")) {
        function_2646ec7687ec6190();
      }

      pulsesoundalias = var_3690a5ceb18541f8[0];
      childthread function_afb9fbff5d5c50b2(pulsesoundalias);
      var_43e47531d549e6a5 = 1;
      pulsedurationms = var_3690a5ceb18541f8[1] * 1000 * 1 / var_43e47531d549e6a5;

      while(var_43e47531d549e6a5 > 0) {
        pulsestarttime = time;
        childthread function_6dc25b7cb1d4ec58(pulsedurationms);
        self.stealth_manager notify(#"heartbeat", self.stealth_manager.var_c44bd3007878e64);

        while(time < pulsestarttime + pulsedurationms) {
          function_84bea06a6870618c(time, pulsestarttime, pulsedurationms);
          waitframe();
          time = gettime();
        }

        var_43e47531d549e6a5--;
      }

      continue;
    }

    childthread function_c0b71286d23cbd35();
    childthread function_467bd4e484775387();

    if(level utility::flag(flag_endon)) {
      break;
    }

    self waittill(#"hash_146e3f5c8ed38c83");
  }
}

function private function_2646ec7687ec6190() {
  utility::ent_flag_set("stealth_heartbeat_on");
  self notify(#"hash_146e3f5c8ed38c83");
}

function private function_aa2d2234f9d31161() {
  if(utility::ent_flag_exist("stealth_heartbeat_on") && utility::ent_flag("stealth_heartbeat_on")) {
    utility::ent_flag_clear("stealth_heartbeat_on");
  }
}

function private function_afb9fbff5d5c50b2(pulsesoundalias) {
  if(!function_b9ad404983b329fe()) {
    return;
  }

  self playlocalsound(pulsesoundalias, undefined, 1);
  self.stealth_manager.var_9bc78383e120b041 = pulsesoundalias;
}

function private function_b9ad404983b329fe() {
  return !isDefined(self.usingremote);
}

function private function_6dc25b7cb1d4ec58(pulsedurationms) {
  if(swim_common::isbreathcritical() || !function_d2c7b55ea0caadec() || !damage_effects::isdeathsdoor()) {
    return;
  }

  pulseduration = pulsedurationms / 1000;
  wait pulseduration * 0.1;
  childthread function_df023c7ee4259c31("heartbeatSuperLight");
}

function private function_d2c7b55ea0caadec() {
  return !isDefined(self.usingremote);
}

function private function_df023c7ee4259c31(heartbeat) {
  self setscriptablepartstate("heartbeat", heartbeat);
  wait 0.05;
  self setscriptablepartstate("heartbeat", "neutral");
}

function private function_38bae62785e389c0() {
  var_a2c463c293a7b331 = function_efd175ff2dbdcf0f();

  if(isDefined(var_a2c463c293a7b331)) {
    if(var_a2c463c293a7b331 > self.stealth_manager.var_c44bd3007878e64) {
      var_a2c463c293a7b331 = self.stealth_manager.var_c44bd3007878e64 + 1;
    }

    if(getdvarint(@ "hash_cbcab67df9f3904", 0)) {
      if(!isDefined(self.stealth_manager.var_c44bd3007878e64) || var_a2c463c293a7b331 != self.stealth_manager.var_c44bd3007878e64) {
        iprintlnbold("<dev string:x407>" + var_a2c463c293a7b331 + "<dev string:x434>");
      } else {
        iprintlnbold("<dev string:x439>" + var_a2c463c293a7b331);
      }
    }

    self.stealth_manager.var_e507f83d34fc1f70 = var_a2c463c293a7b331;
    self.stealth_manager.var_c44bd3007878e64 = var_a2c463c293a7b331;
    var_23c77a201f62ac58 = function_598cf2c568f27e5();
    return var_23c77a201f62ac58[var_a2c463c293a7b331];
  }
}

function private function_efd175ff2dbdcf0f() {
  var_d0bf10f61a87b364 = getaiarrayinradius(self.origin, 768);
  var_7af08cf7865e5287 = 0;
  var_9a36cfdc86806971 = 0;
  var_a2c463c293a7b331 = undefined;
  var_2f17175b25d497ef = undefined;

  if(isDefined(level.var_5a646ea8e8b153df)) {
    var_2f17175b25d497ef = function_45725eed211aafdf();
  }

  if(var_d0bf10f61a87b364.size > 0) {
    foreach(var_ea616919227739f in var_d0bf10f61a87b364) {
      if(!isalive(var_ea616919227739f)) {
        var_d0bf10f61a87b364 = arrayremove(var_d0bf10f61a87b364, var_ea616919227739f);
        continue;
      }

      if(var_ea616919227739f utility::ent_flag("scene_active") && !var_ea616919227739f utility::ent_flag("scene_zombie_action") && !var_ea616919227739f utility::ent_flag("scene_zombie_stealth") || var_ea616919227739f utility::ent_flag("zombie_no_heartbeat")) {
        var_d0bf10f61a87b364 = arrayremove(var_d0bf10f61a87b364, var_ea616919227739f);
        continue;
      }

      if(isDefined(var_2f17175b25d497ef) && !ispointinvolume(var_ea616919227739f.origin, var_2f17175b25d497ef)) {
        var_d0bf10f61a87b364 = arrayremove(var_d0bf10f61a87b364, var_ea616919227739f);
        continue;
      }

      if(var_ea616919227739f.stealth_bsmstate == 3) {
        if(var_ea616919227739f.enemy == self) {
          self notify(#"hash_df30480e8c432a92");
          self.stealth_manager.var_d0bf10f61a87b364 = [];
          return var_a2c463c293a7b331;
        }

        var_7af08cf7865e5287 = 1;
      }

      waitframe();
    }
  }

  if(var_d0bf10f61a87b364.size > 0) {
    self.stealth_manager.var_d0bf10f61a87b364 = var_d0bf10f61a87b364;

    foreach(var_ea616919227739f in var_d0bf10f61a87b364) {
      if(!isalive(var_ea616919227739f)) {
        var_d0bf10f61a87b364 = arrayremove(var_d0bf10f61a87b364, var_ea616919227739f);
        continue;
      }

      var_228de8fa2c38ccad = undefined;
      var_92b21ca8efb6aef2 = distancesquared(var_ea616919227739f.origin, self.origin);

      if(var_92b21ca8efb6aef2 < squared(150)) {
        var_228de8fa2c38ccad = 1;
      } else if(var_92b21ca8efb6aef2 < squared(250)) {
        var_228de8fa2c38ccad = 2;
      } else if(var_92b21ca8efb6aef2 < squared(400)) {
        var_228de8fa2c38ccad = 3;
      } else if(var_92b21ca8efb6aef2 < squared(512)) {
        var_228de8fa2c38ccad = 4;
      }

      if(var_ea616919227739f utility::ent_flag("scene_active")) {
        if(isDefined(var_228de8fa2c38ccad)) {
          var_228de8fa2c38ccad = minint(4, var_228de8fa2c38ccad + 1);
        } else {
          var_228de8fa2c38ccad = 4;
        }
      } else if(var_ea616919227739f.stealth_bsmstate == 1 || var_ea616919227739f.stealth_bsmstate == 2) {
        if(isDefined(var_228de8fa2c38ccad)) {
          var_228de8fa2c38ccad = maxint(0, var_228de8fa2c38ccad - 1);
        } else {
          var_228de8fa2c38ccad = 4;
        }
      }

      if(var_7af08cf7865e5287) {
        if(isDefined(var_228de8fa2c38ccad)) {
          var_228de8fa2c38ccad = maxint(0, var_228de8fa2c38ccad - 1);
        } else {
          var_228de8fa2c38ccad = 4;
        }
      }

      if(getdvarint(@ "hash_cbcab67df9f3904", 0)) {
        if(isDefined(var_228de8fa2c38ccad) && isDefined(var_ea616919227739f)) {
          r = 1;
          g = 1;
          b = 1;

          switch (var_ea616919227739f.stealth_bsmstate) {
            case 1:
              r = 1;
              g = 1;
              b = 0;
              break;
            case 2:
              r = 1;
              g = 0.5;
              b = 0;
              break;
            case 3:
              r = 1;
              g = 0;
              b = 0;
              break;
            case 0:
            default:
              r = 0;
              g = 1;
              b = 0;
              break;
          }

          level thread utility::function_95445a6684f51c52("<dev string:x45e>" + var_a2c463c293a7b331, var_ea616919227739f.origin + (0, 0, 80), (r, g, b), 0.5, 1, 1);
          level thread utility::draw_line_for_time(self.origin, var_ea616919227739f.origin, r, g, b, 1);
          var_ea616919227739f hudoutlineenable("<dev string:x471>");
          var_ea616919227739f thread function_bcfaa671b262530f(self, 5);
        }
      }

      if(isDefined(var_228de8fa2c38ccad)) {
        if(!isDefined(var_a2c463c293a7b331) || var_228de8fa2c38ccad < var_a2c463c293a7b331) {
          var_a2c463c293a7b331 = var_228de8fa2c38ccad;
        }
      }

      waitframe();
    }
  } else {
    self.stealth_manager.var_d0bf10f61a87b364 = [];
  }

  return var_a2c463c293a7b331;
}

function private function_bcfaa671b262530f(player, timeout) {
  self endon(#"death");
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(isDefined(self) && self getthreatsight(player) > 0) {
    waitframe();
  }

  if(isDefined(timeout)) {
    wait timeout;
  }

  self hudoutlinedisable();
}

function private function_b77f2292b9d41748() {
  return true;
}

function private function_598cf2c568f27e5() {
  return [["evt_gem_heartbeat_plr_superfast", 1.3], ["evt_gem_heartbeat_plr_fast", 1.721], ["evt_gem_heartbeat_plr_med", 1.973], ["evt_gem_heartbeat_plr_slow", 2.321], ["evt_gem_heartbeat_plr_superslow", 2.86]];
}

function private function_84bea06a6870618c(time, pulsestarttime, pulsedurationms) {
  pulsenormalized = (time - pulsestarttime) / pulsedurationms;
  pulsenormalized = math::normalized_offset(pulsenormalized, 0.65);
  self.stealth_manager.var_d81967536c133f4a = 1 - math::normalized_parabola(pulsenormalized);
}

function private function_c0b71286d23cbd35() {
  self endon(#"hash_146e3f5c8ed38c83");

  while(self.stealth_manager.var_c44bd3007878e64 < 5) {
    wait 1;
    self.stealth_manager.var_c44bd3007878e64++;
  }

  self.stealth_manager.var_c44bd3007878e64 = undefined;
  wait 1;
  self notify(#"hash_81ca0f4cef336f55");

  if(utility::ent_flag("stealth_heartbeat_on")) {
    function_aa2d2234f9d31161();
  }
}

function private function_467bd4e484775387() {
  self endon(#"hash_146e3f5c8ed38c83");

  while(true) {
    var_a2c463c293a7b331 = function_efd175ff2dbdcf0f();

    if(isDefined(var_a2c463c293a7b331)) {
      if(!isDefined(self.stealth_manager.var_c44bd3007878e64) || var_a2c463c293a7b331 < self.stealth_manager.var_c44bd3007878e64) {
        function_2646ec7687ec6190();
      }
    }

    wait 1;
  }
}

function function_4eb5eb56aeed92c9() {}

function function_ed27c47ead3f108a(params) {
  agent = self;
  a_players = sortbydistancecullbyradius(level.players, agent.origin, 768);

  if(a_players.size == 0) {
    return;
  }

  if(isstruct(params)) {
    if(params.tostate == params.fromstate) {
      return;
    }

    tostate = params.tostate;
  } else {
    tostate = params;
  }

  foreach(player in a_players) {
    if(!player utility::ent_flag("zombie_stealth_sound_" + tostate)) {
      var_2f17175b25d497ef = undefined;

      if(isDefined(level.var_5a646ea8e8b153df)) {
        var_2f17175b25d497ef = agent function_45725eed211aafdf();

        if(isDefined(var_2f17175b25d497ef) && !ispointinvolume(player.origin, var_2f17175b25d497ef)) {
          waitframe();
          continue;
        }
      }

      if(agent function_eb4cf662c470fb0e(player, tostate)) {
        waitframe();
        continue;
      }

      player utility::ent_flag_set("zombie_stealth_sound_" + tostate);
      player thread utility::ent_flag_clear_delayed("zombie_stealth_sound_" + tostate, 10);
      agent thread function_de35eea65afa890(tostate, player);
    }

    waitframe();
  }
}

function private function_eb4cf662c470fb0e(player, tostate) {
  switch (tostate) {
    case 1:
    case 2:
      var_75de983982817e37 = [3];
      break;
    case 0:
      var_75de983982817e37 = [1, 2, 3];
      break;
    case 3:
    default:
      var_75de983982817e37 = [];
      break;
  }

  var_d0bf10f61a87b364 = getaiarrayinradius(player.origin, 768);

  if(var_d0bf10f61a87b364.size > 0) {
    foreach(var_ea616919227739f in var_d0bf10f61a87b364) {
      if(!isalive(var_ea616919227739f)) {
        continue;
      }

      if(var_ea616919227739f utility::ent_flag("scene_active")) {
        continue;
      }

      if(self == var_ea616919227739f) {
        continue;
      }

      if(arraycontains(var_75de983982817e37, var_ea616919227739f.stealth_bsmstate)) {
        return true;
      }
    }
  }

  return false;
}

function private function_de35eea65afa890(var_7366c32e75220e9b, player) {
  self endon(#"death");
  sound_alias = undefined;
  var_2077c7a7a985e44 = undefined;
  var_8018a64dcc82967d = 0;

  switch (var_7366c32e75220e9b) {
    case 0:
      sound_alias = "evt_zombie_stealth_idle";
      var_2077c7a7a985e44 = "damage_light";
      break;
    case 1:
      sound_alias = "uin_stealth_sighted";
      var_2077c7a7a985e44 = "damage_light";
      var_8018a64dcc82967d = 1;
      break;
    case 2:
      sound_alias = "evt_zombie_stealth_hunt";
      var_2077c7a7a985e44 = "damage_light";
      break;
    case 3:
      sound_alias = "uin_stealth_broken";
      var_2077c7a7a985e44 = "damage_heavy";
      var_8018a64dcc82967d = 1;
      break;
    default:
      break;
  }

  if(!isDefined(sound_alias)) {
    return;
  }

  if(getdvarint(@ "hash_cbcab67df9f3904", 0)) {
    iprintlnbold("<dev string:x485>" + sound_alias);
    r = 1;
    g = 1;
    b = 1;

    switch (var_7366c32e75220e9b) {
      case 1:
        r = 1;
        g = 1;
        b = 0;
        break;
      case 2:
        r = 1;
        g = 0.5;
        b = 0;
        break;
      case 3:
        r = 1;
        g = 0;
        b = 0;
        break;
      case 0:
      default:
        r = 0;
        g = 1;
        b = 0;
        break;
    }

    level thread utility::draw_line_for_time(self.origin, self.origin + (0, 0, 64), r, g, b, 10);
  }

  if(var_8018a64dcc82967d && !utility::ent_flag("scene_active")) {
    return;
  }

  if(isDefined(var_2077c7a7a985e44)) {
    player playRumbleOnEntity(var_2077c7a7a985e44);
  }

  player notify(sound_alias);
  player playlocalsound(sound_alias, undefined, 1);
}

function function_27c00b2ed09f045b() {}

function function_f991a3381bf3ace9() {
  utility::flag_wait("stealth_enabled");

  if(utility::flag("stealth_threat_sight_setup")) {
    return;
  }

  level utility::flag_set("stealth_threat_sight_setup");
  threat_sight::threat_sight_set_enabled(1);
}

function function_dfcbf5f9b3b2e6a0() {
  if(utility::flag("stealth_threat_sight_cleanup")) {
    return;
  }

  level utility::flag_set("stealth_threat_sight_cleanup");
  threat_sight::threat_sight_set_enabled(0);
  setsaveddvar(@ "ai_threatsightnotify", 0);
}

function function_96607614cc0fd574(flag_endon) {
  self notify(#"hash_54a2b9726436f6b4");
  self endon(#"hash_54a2b9726436f6b4");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isPlayer(self) || isbot(self)) {
    return;
  }

  function_f991a3381bf3ace9();
  self.var_ba2f408260f240f1 = spawnStruct();
  self.var_ba2f408260f240f1.active = [];
  self.var_ba2f408260f240f1.var_385fd038d2016eb9 = undefined;
  self.var_ba2f408260f240f1.var_4a7d87299f4df0b7 = undefined;
  self.var_ba2f408260f240f1.var_bbab49237ffbc44d = undefined;
  self.var_ba2f408260f240f1.var_82dd0de366d7fe8a = [];
  val::set("show_stealth_indicator", 1);
  level utility::flag_wait(flag_endon);
  function_dfcbf5f9b3b2e6a0();
  val::set("show_stealth_indicator", 0);
}

function function_e7bb622d01c6b540() {}

function function_b2e3b9ccdce5ec87(struct_targetname, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, var_ab4c49769a763880) {
  var_704f37bf85217934 = utility::getStructArray(struct_targetname, "targetname");

  if(var_704f37bf85217934.size > 0) {
    if(isDefined(var_ab4c49769a763880) && var_704f37bf85217934.size > var_ab4c49769a763880) {
      if(isDefined(var_704f37bf85217934[0].script_index)) {
        var_704f37bf85217934 = utility::array_sort_by_script_index(var_704f37bf85217934);
        var_704f37bf85217934 = utility::array_slice(var_704f37bf85217934, var_ab4c49769a763880);
      } else {
        var_704f37bf85217934 = utility::array_random_slice(var_704f37bf85217934, var_ab4c49769a763880);
      }
    }

    n_delay = undefined;

    foreach(index, s_scene in var_704f37bf85217934) {
      if(var_704f37bf85217934.size > 1) {
        n_delay = index * randomfloatrange(0.5, 1.5);
      }

      if(isDefined(s_scene.script_flag_wait)) {
        var_477770969d059ae3 = s_scene.script_flag_wait;
      }

      if(isDefined(s_scene.script_flag_set)) {
        var_6648ca2a387b174a = s_scene.script_flag_set;
      }

      if(isDefined(var_15b54d3283f6b232)) {
        s_scene.var_15b54d3283f6b232 = var_15b54d3283f6b232;
      }

      switch (s_scene.script_scenescriptbundle) {
        case #"hash_ade665100dfcf865":
          s_scene thread function_dc1fe98b2ae81f42(self, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay);
          break;
        case #"hash_beb6254b424fff40":
          s_scene thread function_dc1fe98b2ae81f42(self, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay, 1);
          break;
        case #"hash_1da6dfe31e12faae":
          s_scene thread function_7d9764238d9c5401(self, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay);
          break;
        case #"hash_92ffeaad2bba0bf8":
        case #"hash_a83f766dcc79c9bb":
        case #"hash_e7d99fba56c9fa3a":
        case #"hash_f0024e66efacac0c":
        case #"hash_f0024f66efacad9f":
        case #"hash_f0025066efacaf32":
          s_scene thread function_cdd368c95024c04f(self, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay);
          break;
        case #"hash_4a0e0b29fcf166d6":
          s_scene thread function_b2756775cf47c934(self, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay);
          break;
        case #"hash_52fd9f148121c988":
          s_scene thread function_10003b09dfd1463b(self, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay);
          break;
        case #"hash_cfe3cfa8e6a1626a":
          s_scene thread function_cb83c9da238555e9(self, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay);
          break;
        case #"hash_9476279e94ab8baf":
          s_scene thread function_4848ed56c271729e(self, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay);
          break;
        case #"hash_a5d60201596c9592":
          s_scene thread function_f7cc57005c8a6db9(self, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay);
          break;
        default:
          break;
      }
    }

    waitframe();
  }
}

function function_4848ed56c271729e(activity_instance, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay) {
  level endon(#"game_ended");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
  scene::add_spawn_function(&function_df0ac467eebfe550, "_object_all_");

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }

    level endon(var_b60496d5b429ae0f);
    thread function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
  }

  thread scene::init();

  if(self.script_noteworthy == "scene_zombie_no_action") {
    return;
  } else if(self.script_count > 0) {
    if(utility::percent_chance(self.script_count)) {
      return;
    }
  }

  thread function_eda1e12edab140ec(var_477770969d059ae3);
  self waittill(#"scene_action");
  thread function_de6c9f2575fca410("scene_zombie_action");

  if(isDefined(var_6648ca2a387b174a)) {
    level utility::flag_set(var_6648ca2a387b174a);
  }

  var_2444bada076a5bd5 = "action_forward";

  if(isDefined(self.player_target) || isDefined(self.target)) {
    var_3809270d18073b55 = undefined;

    if(isDefined(self.player_target)) {
      var_3809270d18073b55 = self.player_target;
    } else {
      var_3809270d18073b55 = utility::getStruct(self.target, "targetname");
    }

    if(isDefined(var_3809270d18073b55)) {
      right = anglestoright(self.angles);
      totarget = vectorNormalize(var_3809270d18073b55.origin - self.origin);
      dot = vectordot(totarget, right);

      if(dot > 0.5) {
        var_2444bada076a5bd5 = "action_right";
      } else if(dot < -0.5) {
        var_2444bada076a5bd5 = "action_left";
      }
    }
  }

  scene::play(undefined, var_2444bada076a5bd5);
  self notify(#"hash_56b980352b4ca4b9");
}

function function_df0ac467eebfe550() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct function_d65cdd8f6bd452b(self);
  scene_struct thread function_3c0ea64bc0d7ba92(self);
  thread function_f993de7ccd5ef57a(scene_struct);
  thread function_7a36df810a6c96be(scene_struct);
  thread function_bd2ea71fed267bc7(scene_struct);
  thread function_bcaff6518851cb8e(scene_struct);
  thread function_5994ddcc80dfdf80(scene_struct);
  var_dbcf4b052318750d = ["both_arms", "right_arm", "left_arm"];
  function_c7a6146a0c58a1e8(scene_struct, 100, 30, var_dbcf4b052318750d);
  scene_struct waittill(#"scene_action");
  utility::ent_flag_set("zombie_scene_action");
}

function function_cb83c9da238555e9(activity_instance, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay) {
  level endon(#"game_ended");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
  scene::add_spawn_function(&function_a562d124b90c646b, "_object_all_");

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }

    level endon(var_b60496d5b429ae0f);
    thread function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
  }

  thread scene::init();

  if(self.script_noteworthy == "scene_zombie_no_action") {
    return;
  } else if(self.script_count > 0) {
    if(utility::percent_chance(self.script_count)) {
      return;
    }
  }

  thread function_eda1e12edab140ec(var_477770969d059ae3);
  self waittill(#"scene_action");
  thread function_de6c9f2575fca410("scene_zombie_action");

  if(isDefined(var_6648ca2a387b174a)) {
    level utility::flag_set(var_6648ca2a387b174a);
  }

  scene::play(undefined, "idle");

  if(self.script_noteworthy == "scene_zombie_no_release") {
    thread scene::play(undefined, ["action_a", "action_b"]);
    self waittill(#"scene_death");
    scene::play(undefined, "death");
    return;
  }

  var_d28547a81bb5b713 = "breakout_action_forward";
  var_776a238690f6b882 = "breakout_end_forward";

  if(isDefined(self.player_target) || isDefined(self.target)) {
    var_3809270d18073b55 = undefined;

    if(isDefined(self.player_target)) {
      var_3809270d18073b55 = self.player_target;
    } else {
      var_3809270d18073b55 = utility::getStruct(self.target, "targetname");
    }

    if(isDefined(var_3809270d18073b55)) {
      right = anglestoright(self.angles);
      totarget = vectorNormalize(var_3809270d18073b55.origin - self.origin);
      dot = vectordot(totarget, right);

      if(dot > 0.5) {
        var_d28547a81bb5b713 = "breakout_action_right";
        var_776a238690f6b882 = "breakout_end_right";
      } else if(dot < -0.5) {
        var_d28547a81bb5b713 = "breakout_action_left";
        var_776a238690f6b882 = "breakout_end_left";
      }
    }
  }

  scene::play(undefined, var_d28547a81bb5b713);
  scene::play(undefined, var_776a238690f6b882);
  self notify(#"hash_56b980352b4ca4b9");
}

function function_a562d124b90c646b() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct function_d65cdd8f6bd452b(self);
  scene_struct thread function_3c0ea64bc0d7ba92(self);
  thread function_7a36df810a6c96be(scene_struct);
  thread function_bd2ea71fed267bc7(scene_struct);
  thread function_bcaff6518851cb8e(scene_struct);
  thread function_ee4ba05febe50a28(scene_struct, 0);
  var_dbcf4b052318750d = ["both_arms", "right_arm", "left_arm"];
  function_c7a6146a0c58a1e8(scene_struct, 100, 30, var_dbcf4b052318750d);
  scene_struct waittill(#"scene_action");
  utility::ent_flag_set("zombie_scene_action");
}

function function_10003b09dfd1463b(activity_instance, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay) {
  level endon(#"game_ended");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
  scene::add_spawn_function(&function_11b93caa8e122a15, "_object_all_");

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }

    level endon(var_b60496d5b429ae0f);
    thread function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
  }

  thread scene::init();
  var_60d7807d826fb0d5 = 0;

  if(self.script_noteworthy == "scene_zombie_no_action") {
    var_60d7807d826fb0d5 = 1;
  } else if(self.script_count > 0) {
    if(utility::percent_chance(self.script_count)) {
      var_60d7807d826fb0d5 = 1;
    }
  }

  if(!var_60d7807d826fb0d5) {
    thread function_eda1e12edab140ec(var_477770969d059ae3);
    self waittill(#"scene_action");
    thread function_de6c9f2575fca410("scene_zombie_action");

    if(isDefined(var_6648ca2a387b174a)) {
      level utility::flag_set(var_6648ca2a387b174a);
    }

    scene::play(undefined, "idle");
    thread scene::play(undefined, "action");
  }

  self waittill(#"scene_death");
  scene::play(undefined, "death");
}

function function_11b93caa8e122a15() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct function_d65cdd8f6bd452b(self);
  scene_struct thread function_3c0ea64bc0d7ba92(self);
  thread function_f993de7ccd5ef57a(scene_struct);
  thread function_7a36df810a6c96be(scene_struct);
  thread function_bd2ea71fed267bc7(scene_struct);
  thread function_bcaff6518851cb8e(scene_struct);
  thread function_ee4ba05febe50a28(scene_struct, 0);
  scene_struct waittill(#"scene_action");
  utility::ent_flag_set("zombie_scene_action");
}

function function_dc1fe98b2ae81f42(activity_instance, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay, var_d84720722df29ada) {
  level endon(#"game_ended");
  self endon(#"scene_cleanup");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  if(isDefined(var_b60496d5b429ae0f) && level utility::flag(var_b60496d5b429ae0f)) {
    return;
  }

  function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
  scene::add_spawn_function(&function_4e0771c9a6ff1074, "_object_all_");
  thread scene::play(undefined, "looping_idle");

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }

    level endon(var_b60496d5b429ae0f);
    thread function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
  }

  waitframe();

  if(self.script_noteworthy == "scene_zombie_no_action") {
    return;
  } else if(self.script_count > 0) {
    if(utility::percent_chance(self.script_count)) {
      return;
    }
  }

  thread function_eda1e12edab140ec(var_477770969d059ae3);
  self waittill(#"scene_action");
  ents = scene::get_entities();
  waitframe();
  thread function_de6c9f2575fca410("scene_zombie_action");

  if(isDefined(var_6648ca2a387b174a)) {
    level utility::flag_set(var_6648ca2a387b174a);
  }

  scene::play(ents, "action");
  self notify(#"hash_56b980352b4ca4b9");

  if(isDefined(var_15b54d3283f6b232)) {
    activity_instance.var_1257dfb513888e8c = spawnStruct();

    if(!isDefined(activity_instance.var_1257dfb513888e8c.ai_array)) {
      activity_instance.var_1257dfb513888e8c.ai_array = [];
    }

    foreach(ent in ents) {
      if(isai(ent) && isalive(ent)) {
        ent thread function_7653e4bbe774fb50(activity_instance.var_1257dfb513888e8c);
      }
    }

    while(activity_instance.var_1257dfb513888e8c.ai_array.size > 0) {
      waitframe();
    }

    level utility::flag_set(var_15b54d3283f6b232);
    activity_instance.var_1257dfb513888e8c = undefined;
  }
}

function function_4e0771c9a6ff1074() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct function_d65cdd8f6bd452b(self);
  scene_struct thread function_3c0ea64bc0d7ba92(self);
  var_60d7807d826fb0d5 = 0;

  if(scene_struct.script_noteworthy == "scene_zombie_no_action") {
    var_60d7807d826fb0d5 = 1;
  }

  if(self.sceneobjectdata.sceneobject.variant_object.name == "Actor 3") {
    utility::ent_flag_set("scene_zombie_no_stealth");

    if(scene_struct.script_scenescriptbundle == "sat_cin_ob_gemini_zombie_ally_multi_eating_corpse") {
      self setModel("c_sat_ava_opforce_grunt_guild_body_1");

      if(isDefined(self.headmodel)) {
        self detach(self.headmodel);
      }

      self.headmodel = "c_sat_ava_opforce_grunt_guild_head_1";
      self attach(self.headmodel);
      self.team = "team_hundred_ninety";
    } else {
      thread function_bcaff6518851cb8e(scene_struct);
      var_dbcf4b052318750d = ["both_arms", "both_legs", "right_leg", "left_arm"];
      function_c7a6146a0c58a1e8(scene_struct, 80, 20, var_dbcf4b052318750d);
    }

    if(var_60d7807d826fb0d5) {
      val::function_fe5fe7cd67808fa1(0);
      self setCanDamage(0);
      thread ai::magic_bullet_shield(1);
    } else {
      self.health = int(max(self.maxhealth * 0.05, 1));
      thread function_7a36df810a6c96be(scene_struct);
    }

    thread function_55e2576e4aa30b5b(scene_struct);
  } else {
    if(var_60d7807d826fb0d5) {
      val::function_fe5fe7cd67808fa1(0);
      self setCanDamage(0);
      thread ai::magic_bullet_shield(1);
    } else if(scene_struct.script_scenescriptbundle == "sat_cin_ob_gemini_zombie_ally_multi_eating_corpse") {
      thread function_7a36df810a6c96be(scene_struct, 1);
      function_376f4cf6d212ef9b();
    } else {
      thread function_7a36df810a6c96be(scene_struct);
    }

    thread function_5994ddcc80dfdf80(scene_struct);
  }

  if(!var_60d7807d826fb0d5) {
    scene_struct waittill(#"scene_action");
    utility::ent_flag_set("zombie_scene_action");
  }
}

function function_55e2576e4aa30b5b(scene_struct) {
  self endon(#"death");
  val::set("zombie_scene", "ignoreall", 1);
  val::set("zombie_scene", "ignoreme", 1);
  self.var_fd5c989cd241b6c4 = 1;
  utility::ent_flag_wait("scene_active");
  waitframe();
  utility::function_adae3a467e19ce3("scene_active");
  utility::ent_flag_set("scene_anim_ended");
  self notify(#"scene_anim_ended");
  function_607c1fe28fcb87cd();
}

function function_7d9764238d9c5401(activity_instance, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay) {
  level endon(#"game_ended");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
  scene::add_spawn_function(&function_45a9f79614aca483, "_object_all_");

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }

    level endon(var_b60496d5b429ae0f);
    thread function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
  }

  thread function_1a0594617045595b(var_477770969d059ae3, var_6648ca2a387b174a);
  self waittill(#"scene_death");
  scene::play(undefined, "death");
}

function function_45a9f79614aca483() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct function_d65cdd8f6bd452b(self);
  scene_struct thread function_3c0ea64bc0d7ba92(self);
  thread function_7a36df810a6c96be(scene_struct);
  thread function_ee4ba05febe50a28(scene_struct);
  val::set("zombie_scene", "toggle_eye_glow", 0);
  self.var_b5ee399a718d6a57 = 1;
  scene_struct waittill(#"scene_action");
  utility::ent_flag_set("zombie_scene_action");
}

function function_1a0594617045595b(var_477770969d059ae3, var_6648ca2a387b174a) {
  level endon(#"game_ended");
  self endon(#"scene_cleanup", #"scene_death");

  if(self.script_noteworthy != "scene_zombie_no_action") {
    thread function_eda1e12edab140ec(var_477770969d059ae3);
    self waittill(#"scene_action");
    thread function_de6c9f2575fca410("scene_zombie_action");

    if(isDefined(var_6648ca2a387b174a)) {
      level utility::flag_set(var_6648ca2a387b174a);
    }
  }

  thread scene::play(undefined, ["action_a", "action_b"]);
}

function function_cdd368c95024c04f(activity_instance, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay, var_7cac3bdf6cebaab3) {
  level endon(#"game_ended");
  self endon(#"scene_cleanup");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  if(isDefined(var_b60496d5b429ae0f) && level utility::flag(var_b60496d5b429ae0f)) {
    return;
  }

  function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
  scene::add_spawn_function(&function_75c14efd52dde499, "_object_all_");
  var_5d373ce3d6540a3 = scene::function_837e044d37c5d180();

  if(arraycontains(var_5d373ce3d6540a3, "death2")) {
    var_cb0330b67c6b63b9 = "death2";
  } else {
    var_cb0330b67c6b63b9 = "death";
  }

  thread scene::play();
  waitframe();

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }

    level endon(var_b60496d5b429ae0f);
    thread function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
  }

  var_60d7807d826fb0d5 = 0;

  if(self.script_noteworthy == "scene_zombie_no_action") {
    var_60d7807d826fb0d5 = 1;
  } else if(self.script_count > 0) {
    if(utility::percent_chance(self.script_count)) {
      var_60d7807d826fb0d5 = 1;
    }
  }

  if(!var_60d7807d826fb0d5) {
    thread function_eda1e12edab140ec(var_477770969d059ae3);
    self waittill(#"scene_action");

    if(isDefined(var_7cac3bdf6cebaab3)) {
      wait var_7cac3bdf6cebaab3;
    }

    thread function_de6c9f2575fca410("scene_zombie_action");

    if(isDefined(var_6648ca2a387b174a)) {
      level utility::flag_set(var_6648ca2a387b174a);
    }

    scene::play(undefined, "idle");
    thread scene::play(undefined, "action");
  }
}

function function_75c14efd52dde499() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct function_d65cdd8f6bd452b(self);
  scene_struct thread function_3c0ea64bc0d7ba92(self);
  scene_struct thread scene::function_26e9262444e640fb(self, "melee_swipe", "Actor 1", 1);
  thread function_f993de7ccd5ef57a(scene_struct);
  thread function_7a36df810a6c96be(scene_struct);
  thread function_ee4ba05febe50a28(scene_struct, 0);
  self.dontdroploot = 1;
  self.var_a13bed1ac47e1b2c = 1;
  val::set("zombie_scene", "allow_dismember", 0);
  scene_struct waittill(#"scene_action");
  thread function_3339a0d0b20cd234(scene_struct);
  utility::ent_flag_set("zombie_scene_action");
}

function function_3339a0d0b20cd234(scene_struct) {
  self endon(#"death");

  while(true) {
    self waittill(#"melee_swipe", intensity);

    if(!isDefined(intensity)) {
      intensity = "light";
    }

    var_6545857bdf196919 = ob_story_mission_utils::function_5d03384bb6625b2e();
    var_147f36b70a2f8293 = sortbydistancecullbyradius(var_6545857bdf196919, self.origin, 64);

    if(var_147f36b70a2f8293.size == 0) {
      waitframe();
      continue;
    }

    fwd = anglesToForward(self.angles);

    for(i = 0; i < var_147f36b70a2f8293.size; i++) {
      player = var_147f36b70a2f8293[i];

      if(isDefined(player)) {
        if(intensity == "heavy") {
          player playsoundtoplayer("fly_ai_zombie_melee_swipe_heavy", player);
          player dodamage(int(min(25, player.maxhealth * 0.15)), self.origin, self, self, "MOD_MELEE");
          player earthquakeforplayer(0.3, 0.3, player.origin, 1000);
          player playRumbleOnEntity("damage_heavy");
          player viewkick(50, self.origin);
          player utility::knockback_flat(player.origin - self.origin, 100);
          continue;
        }

        player playsoundtoplayer("fly_ai_zombie_melee_swipe_light", player);
        player dodamage(int(min(20, player.maxhealth * 0.1)), self.origin, self, self, "MOD_MELEE");
        player earthquakeforplayer(0.25, 0.25, player.origin, 1000);
        player playRumbleOnEntity("damage_light");
        player viewkick(30, self.origin);
      }
    }

    waitframe();
  }
}

function function_b2756775cf47c934(activity_instance, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay) {
  level endon(#"game_ended");
  self endon(#"scene_cleanup");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  if(isDefined(var_b60496d5b429ae0f) && level utility::flag(var_b60496d5b429ae0f)) {
    return;
  }

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }

    level endon(var_b60496d5b429ae0f);
    thread function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
  }

  thread function_a811341faff8de3();
  function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
  scene::add_spawn_function(&function_16be7c291cfdc776, "_object_all_");
  thread scene::play(undefined, ["looping_idle"]);

  if(self.script_noteworthy == "scene_zombie_no_action") {
    return;
  } else if(self.script_count > 0) {
    if(utility::percent_chance(self.script_count)) {
      return;
    }
  }

  thread function_eda1e12edab140ec(var_477770969d059ae3);
  self waittill(#"scene_action");
  thread function_de6c9f2575fca410("scene_zombie_action");

  if(isDefined(var_6648ca2a387b174a)) {
    level utility::flag_set(var_6648ca2a387b174a);
  }

  scene::play(undefined, "action_forward");
  self notify(#"hash_56b980352b4ca4b9");
}

function function_16be7c291cfdc776() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct function_d65cdd8f6bd452b(self);
  scene_struct thread function_3c0ea64bc0d7ba92(self);
  thread function_f993de7ccd5ef57a(scene_struct);
  thread function_7a36df810a6c96be(scene_struct);
  thread function_bd2ea71fed267bc7(scene_struct);
  thread function_bcaff6518851cb8e(scene_struct);
  thread function_5994ddcc80dfdf80(scene_struct);
  scene_struct waittill(#"scene_action");
  utility::ent_flag_set("zombie_scene_action");
}

function function_a811341faff8de3() {
  level endon(#"game_ended");
  self endon(#"scene_cleanup", #"hash_56b980352b4ca4b9");
  self waittill(#"scene_death");
  scene::play(undefined, "death");
}

function function_f7cc57005c8a6db9(activity_instance, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay) {
  level endon(#"game_ended");
  self endon(#"scene_cleanup");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }

    level endon(var_b60496d5b429ae0f);
    thread function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
  }

  function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
  scene::add_spawn_function(&function_aa49c403681321db, "_object_all_");
  thread scene::play(undefined, ["looping_idle_b", "looping_idle_l", "looping_idle_r"]);
}

function function_aa49c403681321db() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct function_d65cdd8f6bd452b(self);
  scene_struct thread function_3c0ea64bc0d7ba92(self);
  thread function_2bfee50ee7f73863(scene_struct);
  zombie_vox::function_2373b7dab1283d18();
  val::set("zombie_scene", "show_healthbar", 0);
  val::set("zombie_scene", "toggle_eye_glow", 0);
  function_c7a6146a0c58a1e8(scene_struct, 80, 30);
}

function function_2bfee50ee7f73863(scene_struct) {
  self endon(#"death");
  val::set("zombie_scene", "ignoreall", 1);
  val::set("zombie_scene", "ignoreme", 1);
  ai::function_38dbe69f03da5207(999999);
  self waittill(#"damage", amount, attacker);

  if(isDefined(scene_struct.var_15b54d3283f6b232) && (isPlayer(attacker) || isPlayer(attacker.owner))) {
    level utility::flag_set(scene_struct.var_15b54d3283f6b232);
  }

  thread function_607c1fe28fcb87cd(self.origin);
}

function function_8c2375146fdf468(activity_instance, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay) {
  level endon(#"game_ended");
  self endon(#"scene_cleanup");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }

    level endon(var_b60496d5b429ae0f);
    thread function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
  }

  function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
  scene::add_spawn_function(&function_688f907534f12a4a, "_object_all_");
  thread scene::play(undefined, ["looping_idle_b", "looping_idle_l", "looping_idle_r", "looping_idle_f"]);
}

function function_688f907534f12a4a() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct function_d65cdd8f6bd452b(self);
  scene_struct thread function_3c0ea64bc0d7ba92(self);
  thread function_c864d54978ff94ea(scene_struct);
  zombie_vox::function_2373b7dab1283d18();
  val::set("zombie_scene", "show_healthbar", 0);
  val::set("zombie_scene", "toggle_eye_glow", 0);
}

function function_c864d54978ff94ea(scene_struct) {
  self endon(#"death");
  val::set("zombie_scene", "ignoreall", 1);
  val::set("zombie_scene", "ignoreme", 1);
  ai::function_38dbe69f03da5207(999999);
  self waittill(#"damage", amount, attacker);

  if(isDefined(scene_struct.var_15b54d3283f6b232) && (isPlayer(attacker) || isPlayer(attacker.owner))) {
    level utility::flag_set(scene_struct.var_15b54d3283f6b232);
  }

  thread function_607c1fe28fcb87cd(self.origin);
}

function function_f993de7ccd5ef57a(scene_struct) {
  level endon(#"game_ended");
  self endon(#"scene_cleanup", #"hash_56b980352b4ca4b9");
  scene_struct waittill(#"scene_action");
  var_da1b4c3ef3365869 = 384;

  if(isDefined(scene_struct.radius)) {
    var_da1b4c3ef3365869 = scene_struct.radius;
  }

  self.var_7e0515195aabdc34 = spawn("noent_volume_trigger_radius", self.origin, 0, var_da1b4c3ef3365869, var_da1b4c3ef3365869);
  self function_28b54d425ee6f778("player, enemy, random_directions", "prohibit");
  self function_f90a9bf2ca30fdea("player, enemy, random_directions", "prohibit");
  self waittill(#"lookat");
  var_19282c47393405be = undefined;

  while(isalive(self) && isDefined(self.var_7e0515195aabdc34)) {
    self.var_7e0515195aabdc34 waittill(#"trigger", triggerent);

    if(isPlayer(triggerent)) {
      closest_player = function_47c86977a18df38b(level.players, self.origin, var_da1b4c3ef3365869);

      if(isDefined(closest_player)) {
        if(isDefined(var_19282c47393405be)) {
          ai_lookat::disablelookatentity(var_19282c47393405be);
        }

        ai_lookat::enablelookatentity(closest_player);
        var_19282c47393405be = closest_player;
        self function_28b54d425ee6f778("player, enemy, random_directions", "neutral");
        self function_f90a9bf2ca30fdea("player, enemy, random_directions", "neutral");
      }

      wait 1;
      continue;
    }

    if(isDefined(var_19282c47393405be) && distancesquared(var_19282c47393405be.origin, self.origin) > squared(var_da1b4c3ef3365869)) {
      ai_lookat::disablelookatentity(var_19282c47393405be);
      var_19282c47393405be = undefined;
      self function_28b54d425ee6f778("player, enemy, random_directions", "prohibit");
      self function_f90a9bf2ca30fdea("player, enemy, random_directions", "prohibit");
    }
  }
}

function function_ee4ba05febe50a28(scene_struct, var_2e93a3c0cf5f3626) {
  self endon(#"death");
  val::set("zombie_scene", "ignoreall", 1);
  val::set("zombie_scene", "ignoreme", 1);

  if(var_2e93a3c0cf5f3626) {
    val::set("zombie_scene", "show_healthbar", 0);
    ai::function_38dbe69f03da5207(999999);
  }

  self waittill(#"damage", amount, attacker);

  if(isDefined(scene_struct.var_15b54d3283f6b232) && (isPlayer(attacker) || isPlayer(attacker.owner))) {
    level utility::flag_set(scene_struct.var_15b54d3283f6b232);
  }

  scene_struct notify(#"scene_death");
}

function function_5994ddcc80dfdf80(scene_struct, var_84287278605f1667) {
  self endon(#"death");
  val::set("zombie_scene", "ignoreall", 1);
  val::set("zombie_scene", "ignoreme", 1);
  var_4d703c943347c9a0 = "difficulty_med";

  if(isDefined(scene_struct.script_parameters)) {
    var_3709821d8214f891 = strtok(scene_struct.script_parameters, ",");

    if(isDefined(var_3709821d8214f891[0])) {
      var_84287278605f1667 = var_3709821d8214f891[0];
    }

    if(isDefined(var_3709821d8214f891[1])) {
      var_4d703c943347c9a0 = var_3709821d8214f891[1];
    }
  }

  if(self.type == "zombie") {
    ob_story_mission_utils::function_ac2a2440f56b2342(var_4d703c943347c9a0);
  }

  utility::ent_flag_wait("scene_active");
  waitframe();
  utility::function_adae3a467e19ce3("scene_active");
  utility::ent_flag_set("scene_anim_ended");
  self notify(#"scene_anim_ended");
  self.dontdroploot = 0;

  if(self.var_fd5c989cd241b6c4) {
    return;
  }

  val::set("zombie_scene", "ignoreall", 0);
  val::set("zombie_scene", "ignoreme", 0);
  waitframe();

  if(isDefined(self.var_73d79b5219b914a7)) {
    ai::function_38dbe69f03da5207(self.var_73d79b5219b914a7);
  }

  if(self.type == "zombie") {
    val::set("zombie_scene", "toggle_eye_glow", 1);
    val::reset("zombie_scene", "allow_dismember");

    if(isDefined(scene_struct.player_target)) {
      zombie_utils::function_943c4490a2b966c8(scene_struct.player_target);
    } else {
      thread function_54a189c04c75a149(1, 512);
    }

    if(isDefined(var_84287278605f1667)) {
      zombie_utils::function_a8ce00e0448cb6f0(var_84287278605f1667, "scene_zombie_speed", 25);
    }

    return;
  }

  waitframe();

  if(!isalive(self)) {
    return;
  }

  self setgoalpos(self.origin, 1024);
  self.goalradius = 1024;
  self.dontevershoot = 0;
}

function function_bd2ea71fed267bc7(scene_struct) {
  self endon(#"death");
  val::set("zombie_scene", "collide_with_ai_allies", 0);
  scene_struct waittill(#"scene_action");
  val::set("zombie_scene", "collide_with_ai_allies", 1);
}

function function_bcaff6518851cb8e(scene_struct) {
  self endon(#"death");
  val::set("zombie_scene", "toggle_eye_glow", 0);
  val::set("zombie_scene", "show_healthbar", 0);
  zombie_vox::function_2373b7dab1283d18();
  scene_struct waittill(#"scene_action");
  zombie_vox::function_21120aecc1ba904b();
  val::reset_all("zombie_scene");
}

function function_eda1e12edab140ec(var_477770969d059ae3, var_1dadec86cf0cbb73 = 0) {
  level endon(#"game_ended");
  self endon(#"scene_action", #"scene_cleanup");

  if(self.script_noteworthy == "scene_zombie_no_distance") {
    return;
  }

  var_687481574cb97716 = self;

  if(isDefined(self.target) && isDefined(utility::getStruct(self.target, "targetname"))) {
    var_687481574cb97716 = utility::getStruct(self.target, "targetname");
  }

  n_radius = 384;

  if(isDefined(var_687481574cb97716.radius)) {
    n_radius = var_687481574cb97716.radius;
  }

  if(var_1dadec86cf0cbb73 && utility::cointoss()) {
    n_radius = randomfloatrange(n_radius * 0.5, n_radius);
  }

  if(isDefined(level.var_5a646ea8e8b153df)) {
    var_2f17175b25d497ef = function_45725eed211aafdf(var_687481574cb97716.origin);
  }

  if(self.script_noteworthy == "scene_zombie_stealth") {
    var_687481574cb97716.var_472047af058e0ae8 = squared(n_radius * 1.5);
    var_687481574cb97716.var_f38b67248f0dad0e = squared(n_radius);
    var_687481574cb97716.var_5f703f5e530a5bfb = squared(n_radius * 0.6);
    var_687481574cb97716.var_ef2a156ac24b0e45 = squared(n_radius * 0.3);
    self.var_97a30df6a30845d6 = utility::spawn_tag_origin();
    self.var_97a30df6a30845d6.origin = self.origin + (0, 0, 64);
    self.var_97a30df6a30845d6.angles = (0, 0, 0);
    self.var_97a30df6a30845d6 show();
    self.var_97a30df6a30845d6.var_ba2f408260f240f1 = [];
    self.var_97a30df6a30845d6.var_e5e301bbfc8d98f9 = undefined;
    self.var_97a30df6a30845d6.scene_struct = self;

    if(!isDefined(level.var_44c957d89048d940)) {
      level.var_44c957d89048d940 = spawnStruct();
    }

    thread function_e33d78a1eb250890(n_radius);
  }

  player_target = undefined;

  while(true) {
    if(isDefined(var_477770969d059ae3) && level utility::flag(var_477770969d059ae3)) {
      [player_target] = sortbydistance(level.players, var_687481574cb97716.origin);
      break;
    }

    if(isDefined(self.var_97a30df6a30845d6)) {
      player_target = function_36962c8ef48a1afa(var_687481574cb97716, n_radius, var_2f17175b25d497ef);
    } else {
      player_target = function_6014c274a043b925(var_687481574cb97716, n_radius, var_2f17175b25d497ef);
    }

    if(isDefined(player_target)) {
      break;
    }

    n_wait = 0.2;

    if(var_1dadec86cf0cbb73) {
      n_wait = randomfloatrange(0.5, 1.5);
    }

    wait n_wait;
  }

  if(isDefined(self.var_97a30df6a30845d6)) {
    self.var_97a30df6a30845d6 thread utility::function_439f7faeb95d2028(3);
  }

  self.player_target = player_target;
  self notify(#"scene_action");
}

function private function_e33d78a1eb250890(n_radius) {
  level endon(#"game_ended");
  scene_struct = self;
  scene_struct endon(#"death", #"scene_action", #"scene_death", #"scene_cleanup");
  wait 1;

  if(scene_struct.var_ce571aad98f98273.size > 0) {
    foreach(ai in scene_struct.var_ce571aad98f98273) {
      ai notify(#"hash_4daa813e845207a4");

      if(ai utility::ent_flag_exist("scene_zombie_no_stealth") && ai utility::ent_flag("scene_zombie_no_stealth")) {
        continue;
      }

      ai utility::ent_flag_set("scene_zombie_stealth");
    }

    if(scene_struct.var_ce571aad98f98273.size == 1) {
      ai = scene_struct.var_ce571aad98f98273[0];
      scene_struct.var_97a30df6a30845d6.origin = ai getEye() + (0, 0, 32);
    }
  }

  entity = scene_struct.var_97a30df6a30845d6;
  entity thread function_9ab4fe6764c20b8c(scene_struct);
  entity endon(#"death");
  currentstate = 0;
  previousstate = 0;
  var_ba2f408260f240f1 = undefined;
  var_124b6d2fb975ddc9 = 0;

  if(getdvarint(@ "hash_ce51cba662c8156f", 0)) {
    entity thread function_ff5f3272ed011897(n_radius);
  }

  while(true) {
    entity function_19e426f8e09115b();

    foreach(player in level.players) {
      var_ba2f408260f240f1 = entity function_82293ef264bd0aeb(player);

      if(var_ba2f408260f240f1.visible) {
        var_ba2f408260f240f1.sight += var_ba2f408260f240f1.rate * level.framedurationseconds;

        if(var_ba2f408260f240f1.sight >= 1) {
          break;
        }
      } else {
        var_ba2f408260f240f1.sight -= var_ba2f408260f240f1.rate * level.framedurationseconds * 2;
      }

      var_ba2f408260f240f1.sight = clamp(var_ba2f408260f240f1.sight, 0, 1);

      if(var_ba2f408260f240f1.sight > 0) {
        if(previousstate != 1) {
          entity thread function_ed27c47ead3f108a(1);
          previousstate = 1;
        }
      } else if(previousstate != 0) {
        entity thread function_ed27c47ead3f108a(0);
        previousstate = 0;
      }

      entity namespace_61f5c23967b35cb3::function_ce93864cf2b9db09(var_ba2f408260f240f1);
    }

    waitframe();
  }

  entity thread function_ed27c47ead3f108a(3);
  entity namespace_61f5c23967b35cb3::function_ce93864cf2b9db09(var_ba2f408260f240f1);
}

function private function_9ab4fe6764c20b8c(scene_struct) {
  level endon(#"game_ended");
  self endon(#"death");
  msg = scene_struct utility::waittill_any_return("death", "scene_action", "scene_death", "scene_cleanup");

  if(msg == "scene_action") {
    wait 1.5;
  }

  foreach(player in level.players) {
    entnum = self getentitynumber();
    refname = "overhead_stealth_display";

    if(player scripted_widgets::function_8e4f996b7b8fdf86(self, refname)) {
      player scripted_widgets::anchored_remove(self, refname);
    }

    if(isDefined(player.var_ba2f408260f240f1)) {
      player.var_ba2f408260f240f1.active[entnum] = undefined;
    }

    self notify(#"hash_6591aaa3669da424");
  }

  waitframe();
  self delete();
}

function private function_ff5f3272ed011897(n_radius) {
  self endon(#"death");

  while(true) {
    var_ba2f408260f240f1 = function_82293ef264bd0aeb(level.players[0]);

    switch (var_ba2f408260f240f1.state) {
      case #"hash_53c68c9d5acbb6b0":
      case #"hash_9e02cd4a0f3ca981":
        color = (1, 0, 0);
        break;
      case #"hash_45b504aaac1d0acf":
      case #"hash_5ee535013b151894":
      case #"hash_e21b072df2b47f94":
        color = (1, 1, 0);
        break;
      case #"hash_213c15af1ed1a3bc":
      default:
        color = (1, 1, 1);
        break;
    }

    sphere(self.origin, n_radius);
    sphere(self.origin, 16, color);
    print3d(self.origin + (0, 0, 20), "<dev string:x49c>" + var_ba2f408260f240f1.sight, (1, 1, 1), 1, 0.25, 1, 1);
    print3d(self.origin + (0, 0, 15), "<dev string:x4a5>" + var_ba2f408260f240f1.visible, (1, 1, 1), 1, 0.25, 1, 1);
    print3d(self.origin + (0, 0, 10), "<dev string:x4af>" + var_ba2f408260f240f1.state, (1, 1, 1), 1, 0.25, 1, 1);

    waitframe();
  }
}

function private function_19e426f8e09115b() {
  entity = self;

  if(entity.var_e5e301bbfc8d98f9) {
    return;
  }

  level.var_44c957d89048d940 utility::function_123ab1b2aa3f4ff9(entity);
  entity.var_e5e301bbfc8d98f9 = 1;
  level notify(#"hash_a5e085f6cdd521a4");
}

function private function_82293ef264bd0aeb(player) {
  var_ba2f408260f240f1 = namespace_61f5c23967b35cb3::function_24984f755625d84b(player);

  if(!isDefined(var_ba2f408260f240f1.sight)) {
    var_ba2f408260f240f1.sight = 0;
  }

  if(!isDefined(var_ba2f408260f240f1.visible)) {
    var_ba2f408260f240f1.visible = 0;
  }

  if(!isDefined(var_ba2f408260f240f1.combat)) {
    var_ba2f408260f240f1.combat = 0;
  }

  if(!isDefined(var_ba2f408260f240f1.var_584547698236b56d)) {
    var_ba2f408260f240f1.var_584547698236b56d = undefined;
  }

  if(!isDefined(var_ba2f408260f240f1.rate)) {
    var_ba2f408260f240f1.rate = 0.1;
  }

  if(!isDefined(var_ba2f408260f240f1.state)) {
    var_ba2f408260f240f1.state = "unaware";
  }

  return var_ba2f408260f240f1;
}

function private function_6014c274a043b925(var_687481574cb97716, n_radius, var_2f17175b25d497ef) {
  level endon(#"game_ended");
  scene_struct = self;
  scene_struct endon(#"scene_action", #"scene_cleanup");
  player_target = undefined;
  var_6545857bdf196919 = ob_story_mission_utils::function_5d03384bb6625b2e();
  var_147f36b70a2f8293 = sortbydistancecullbyradius(var_6545857bdf196919, var_687481574cb97716.origin, n_radius);

  if(var_147f36b70a2f8293.size > 0) {
    for(i = 0; i < var_147f36b70a2f8293.size; i++) {
      player = var_147f36b70a2f8293[i];

      if(isDefined(var_687481574cb97716.height) && player.origin[2] - var_687481574cb97716.origin[2] > var_687481574cb97716.height) {
        continue;
      }

      if(isDefined(var_2f17175b25d497ef) && !ispointinvolume(player.origin, var_2f17175b25d497ef)) {
        continue;
      }

      player_target = player;
      break;
    }
  }

  return player_target;
}

function private function_36962c8ef48a1afa(var_687481574cb97716, n_radius, var_2f17175b25d497ef) {
  level endon(#"game_ended");
  scene_struct = self;
  scene_struct endon(#"death", #"scene_action", #"scene_cleanup");

  while(true) {
    entity = level.var_44c957d89048d940 utility::function_15c8b2fac9e406c1();

    if(isDefined(entity)) {
      break;
    }

    waitframe();
  }

  entity = scene_struct.var_97a30df6a30845d6;
  player_target = undefined;
  var_c0e8e79feb79b04b = undefined;
  var_6545857bdf196919 = ob_story_mission_utils::function_5d03384bb6625b2e();
  a_players = sortbydistance(var_6545857bdf196919, var_687481574cb97716.origin);

  if(a_players.size > 0) {
    for(i = 0; i < a_players.size; i++) {
      player = a_players[i];
      var_ba2f408260f240f1 = entity function_82293ef264bd0aeb(player);

      if(isDefined(var_687481574cb97716.height) && player.origin[2] - var_687481574cb97716.origin[2] > var_687481574cb97716.height) {
        var_ba2f408260f240f1.visible = 0;
        var_ba2f408260f240f1.var_584547698236b56d = player;
        var_ba2f408260f240f1.state = "unaware";
        continue;
      }

      if(isDefined(var_2f17175b25d497ef) && !ispointinvolume(player.origin, var_2f17175b25d497ef)) {
        var_ba2f408260f240f1.visible = 0;
        var_ba2f408260f240f1.var_584547698236b56d = player;
        var_ba2f408260f240f1.state = "unaware";
        continue;
      }

      var_955a679f57c867b3 = distancesquared(var_687481574cb97716.origin, player.origin);
      var_18c26d814c7fbbec = player issprinting();
      stance = player getstance();

      if(var_955a679f57c867b3 > var_687481574cb97716.var_472047af058e0ae8) {
        var_ba2f408260f240f1.visible = 0;
        var_ba2f408260f240f1.var_584547698236b56d = player;
        var_ba2f408260f240f1.state = "unaware";
        continue;
      } else if(var_955a679f57c867b3 > var_687481574cb97716.var_f38b67248f0dad0e) {
        if(var_18c26d814c7fbbec) {
          var_ba2f408260f240f1.visible = 1;
          var_ba2f408260f240f1.var_584547698236b56d = player;
          var_ba2f408260f240f1.state = "investigate";
        } else {
          var_ba2f408260f240f1.visible = 0;
          var_ba2f408260f240f1.var_584547698236b56d = player;
          var_ba2f408260f240f1.state = "unaware";
        }

        continue;
      } else if(!var_18c26d814c7fbbec) {
        var_52de6b331d390591 = sighttracepassed(player getEye(), entity.origin, 0, player);

        if(!var_52de6b331d390591) {
          var_ba2f408260f240f1.visible = 0;
          var_ba2f408260f240f1.var_584547698236b56d = player;
          var_ba2f408260f240f1.state = "unaware";
          continue;
        }

        if(var_955a679f57c867b3 > var_687481574cb97716.var_5f703f5e530a5bfb) {
          if(stance == "stand") {
            var_ba2f408260f240f1.visible = 1;
            var_ba2f408260f240f1.var_584547698236b56d = player;
            var_ba2f408260f240f1.state = "investigate";
          } else {
            var_ba2f408260f240f1.visible = 0;
            var_ba2f408260f240f1.var_584547698236b56d = player;
            var_ba2f408260f240f1.state = "unaware";
          }

          continue;
        } else if(var_955a679f57c867b3 > var_687481574cb97716.var_ef2a156ac24b0e45) {
          if(stance != "stand") {
            var_ba2f408260f240f1.visible = 1;
            var_ba2f408260f240f1.var_584547698236b56d = player;
            var_ba2f408260f240f1.state = "investigate";
            continue;
          }
        }
      }

      if(!isDefined(player_target)) {
        player_target = player;
        var_c0e8e79feb79b04b = var_ba2f408260f240f1;
      }
    }
  }

  if(isDefined(player_target) && isDefined(var_c0e8e79feb79b04b)) {
    var_c0e8e79feb79b04b.visible = 1;
    var_c0e8e79feb79b04b.var_584547698236b56d = player_target;
    var_c0e8e79feb79b04b.state = "alerted";
  }

  entity.var_e5e301bbfc8d98f9 = undefined;
  return player_target;
}

function function_7a36df810a6c96be(scene_struct, var_d84720722df29ada = 0) {
  level endon(#"game_ended");
  scene_struct endon(#"scene_action", #"scene_cleanup");

  if(!var_d84720722df29ada) {
    self.team = "team_two_hundred";
  }

  self.dontdroploot = 1;
  thread function_9d8dbda8eb34a3b9(scene_struct);
  zombie_utils::function_dfae6a5bd222c586(&function_6fd9eb6c8ad80bbc);

  if(var_d84720722df29ada) {
    self waittill(#"damage", amount, attacker);
  } else {
    while(isDefined(self)) {
      self waittill(#"damage", amount, attacker);

      if(isPlayer(attacker) || isPlayer(attacker.owner)) {
        break;
      }

      if(isDefined(self) && isDefined(amount)) {
        self.health += amount;
      }

      waitframe();
    }
  }

  if(!isDefined(self) || amount >= self.health) {
    return;
  }

  if(isPlayer(attacker) || isPlayer(attacker.owner)) {
    scene_struct.player_target = attacker;
  } else {
    [scene_struct.player_target] = sortbydistance(level.players, scene_struct.origin);
  }

  scene_struct notify(#"scene_action");
}

function function_9d8dbda8eb34a3b9(scene_struct) {
  self waittill(#"death", attacker);
  scene_struct notify(#"scene_zombie_death");

  if(isDefined(scene_struct.var_15b54d3283f6b232) && (isPlayer(attacker) || isPlayer(attacker.owner))) {
    level utility::flag_set(scene_struct.var_15b54d3283f6b232);
  }
}

function function_c7a6146a0c58a1e8(scene_struct, var_8a850de3fb5d8cc4, var_c23a2bef26438963, var_77fa987b6b84d1b2 = [], var_624dfccf2cb92d56 = 2) {
  if(!scene_struct.isplaying) {
    wait 1;
  }

  var_9847455af91d0354 = ["both_legs", "both_arms", "left_leg", "right_leg", "left_arm", "right_arm"];

  for(i = 0; i < var_624dfccf2cb92d56 + 1; i++) {
    chance = i == 0 ? var_8a850de3fb5d8cc4 : var_c23a2bef26438963;

    if(!utility::percent_chance(chance)) {
      return;
    }

    var_922e58010d71b4a0 = var_9847455af91d0354[i];

    if(var_77fa987b6b84d1b2.size > 0 && arraycontains(var_77fa987b6b84d1b2, var_922e58010d71b4a0)) {
      continue;
    }

    switch (var_922e58010d71b4a0) {
      case #"hash_e98e93069693d456":
        namespace_b76ff2659823e89d::function_6903092d09bd9aa8();
        break;
      case #"hash_6d5dcfe6977decec":
        namespace_b76ff2659823e89d::function_ea9f5a702fae84ee();
        break;
      case #"hash_12529c46ee2fd68f":
        namespace_b76ff2659823e89d::function_5ffc67d5fab935e3();
        break;
      case #"hash_3341ee903158263a":
        namespace_b76ff2659823e89d::function_23662fef6059e456();
        break;
      case #"hash_657829471a2d778d":
        namespace_b76ff2659823e89d::function_a3c15cd570e1bb61();
        break;
      case #"hash_948f3990649345f0":
        namespace_b76ff2659823e89d::function_6b9f02ef952ce7bc();
        break;
      default:
        break;
    }
  }
}

function function_d4c8d9645e7b9d92(var_b60496d5b429ae0f) {
  level endon(#"game_ended");
  self endon(#"scene_cleanup");

  if(!utility::flag(var_b60496d5b429ae0f)) {
    level utility::waittill_any_ents(level, var_b60496d5b429ae0f, self, "scene_force_cleanup");
  }

  if(isDefined(self.scenedata) && self.scenedata.sceneobjectdata.size > 0) {
    foreach(struct in self.scenedata.sceneobjectdata) {
      if(isagent(struct.entity)) {
        struct.entity val::reset("scene_shot", "non_deletable");
        struct.entity.var_a13bed1ac47e1b2c = 1;
        struct.entity.nocorpse = 1;
        struct.entity thread function_f365b604b2d3544a();
      }

      waitframe();
    }
  }

  scene::cleanup(1);

  if(isDefined(self.var_97a30df6a30845d6)) {
    self.var_97a30df6a30845d6 delete();
  }

  self notify(#"scene_cleanup");
}

function private function_f365b604b2d3544a() {
  self endon(#"death");

  if(self.birthtime >= gettime()) {
    waitframe();
  }

  if(utility::ent_flag("flag_scene_zombie")) {
    thread ai_delete_when_out_of_sight(512, 768);
  }
}

function function_607c1fe28fcb87cd(source_pos) {
  if(!isalive(self)) {
    return;
  }

  val::function_fe5fe7cd67808fa1(1);
  self setCanDamage(1);

  if(!isDefined(source_pos)) {
    source_pos = self.origin;
  }

  self dodamage(self.health + 999999, source_pos);
}

function function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f) {
  if(!isDefined(self.var_ce571aad98f98273)) {
    self.var_ce571aad98f98273 = [];
  }

  thread function_20271b2247dee99f(activity_instance, var_b60496d5b429ae0f);
}

function function_d65cdd8f6bd452b(agent) {
  if(!isDefined(self.var_ce571aad98f98273)) {
    self.var_ce571aad98f98273 = [];
  }

  agent utility::ent_flag_set("flag_scene_zombie");
  self.var_ce571aad98f98273 = arraycombineunique(self.var_ce571aad98f98273, [agent]);
  thread function_15f8c0243471a3be(agent);
}

function private function_15f8c0243471a3be(agent) {
  agent waittill(#"death");
  self.var_ce571aad98f98273 = arrayremove(self.var_ce571aad98f98273, agent);
}

function function_3c0ea64bc0d7ba92(agent) {
  agent endon(#"death");
  wait 1;
  agent.stealth_enabled = 0;
  agent utility::ent_flag_clear("stealth_enabled");
  agent notify(#"hash_4daa813e845207a4");
}

function private function_20271b2247dee99f(activity_instance, var_b60496d5b429ae0f) {
  if(isDefined(var_b60496d5b429ae0f)) {
    level utility::flag_wait(var_b60496d5b429ae0f);
  } else if(isDefined(activity_instance)) {
    activity_instance utility::waittill_any("activity_ended", "instance_destroyed");
  } else {
    return;
  }

  if(isDefined(self.var_ce571aad98f98273) && self.var_ce571aad98f98273.size > 0) {
    foreach(ai in self.var_ce571aad98f98273) {
      if(isDefined(ai) && ai utility::ent_flag("flag_scene_zombie")) {
        ai thread ai_delete_when_out_of_sight(512, 1024);
        waitframe();
      }
    }
  }
}

function private function_de6c9f2575fca410(var_420122c450b58467) {
  if(!isDefined(self.scenedata)) {
    iprintlnbold("<dev string:x4b7>" + self.targetname);

    return;
  }

  if(!isDefined(self.scenedata.sceneroot)) {
    iprintlnbold("<dev string:x4f3>" + self.targetname);

    return;
  }

  ents = self.scenedata.sceneroot scene::get_entities();

  if(ents.size > 0) {
    foreach(ent in ents) {
      if(!isalive(ent)) {
        continue;
      }

      ent utility::ent_flag_set(var_420122c450b58467);
    }
  }

  utility::ent_flag_set(var_420122c450b58467);
}

function function_1f3f685c332568e2(var_858164e3672056f1 = "Prop 1") {
  wait 1;
  prop = scene::get_entity(var_858164e3672056f1);

  if(isDefined(prop)) {
    var_2a345ab3ef50328c = ["c_sat_gem_zombie_cradle_prisoner1_body_anim", "c_sat_gem_zombie_cradle_prisoner2_body_anim", "c_sat_gem_zombie_cradle_prisoner3_body_anim"];
    prop setModel(utility::array_random(var_2a345ab3ef50328c));
  }
}

function function_cdbba7ff079e4eca() {}

function function_5ec3a7bb059e81bb(struct_targetname, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, var_ab4c49769a763880) {
  var_704f37bf85217934 = utility::getStructArray(struct_targetname, "targetname");

  if(var_704f37bf85217934.size > 0) {
    if(isDefined(var_ab4c49769a763880)) {
      if(isDefined(var_704f37bf85217934[0].script_index)) {
        var_704f37bf85217934 = utility::array_sort_by_script_index(var_704f37bf85217934);
        var_704f37bf85217934 = utility::array_slice(var_704f37bf85217934, var_ab4c49769a763880);
      } else {
        var_704f37bf85217934 = utility::array_random_slice(var_704f37bf85217934, var_ab4c49769a763880);
      }
    }

    n_delay = undefined;

    foreach(index, s_scene in var_704f37bf85217934) {
      if(var_704f37bf85217934.size > 1) {
        n_delay = index * randomfloatrange(0.5, 1.5);
      }

      if(isDefined(s_scene.script_flag_wait)) {
        var_477770969d059ae3 = s_scene.script_flag_wait;
      }

      if(isDefined(s_scene.script_flag_set)) {
        var_6648ca2a387b174a = s_scene.script_flag_set;
      }

      if(isDefined(var_15b54d3283f6b232)) {
        s_scene.var_15b54d3283f6b232 = var_15b54d3283f6b232;
      }

      s_scene thread function_f532aad7600ae04a(self, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay);
    }

    waitframe();
  }
}

function function_f532aad7600ae04a(activity_instance, var_477770969d059ae3, var_6648ca2a387b174a, var_15b54d3283f6b232, var_b60496d5b429ae0f, n_delay) {
  level endon(#"game_ended");
  self endon(#"scene_cleanup");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  if(isDefined(var_b60496d5b429ae0f) && level utility::flag(var_b60496d5b429ae0f)) {
    return;
  }

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }

    level endon(var_b60496d5b429ae0f);
    thread function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
  }

  function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
  scene::add_spawn_function(&function_3a123d214509a66d, "_object_all_");

  if(!isDefined(self.script_noteworthy)) {
    var_e32757d0c29da9ee = scene::function_837e044d37c5d180();

    if(var_e32757d0c29da9ee.size == 0) {
      return;
    }

    shotname = utility::array_random(var_e32757d0c29da9ee);
  } else {
    shotname = self.script_noteworthy;
  }

  thread scene::init(undefined, [shotname]);

  while(true) {
    a_ents = scene::get_entities();

    if(a_ents.size > 1) {
      a_ents[0].var_432e2c419fdbb6b4 = a_ents[1];
      a_ents[1].var_432e2c419fdbb6b4 = a_ents[0];
      break;
    }

    waitframe();
  }

  thread function_eda1e12edab140ec(var_477770969d059ae3);
  self waittill(#"scene_action");
  thread function_de6c9f2575fca410("scene_zombie_action");

  if(isDefined(var_6648ca2a387b174a)) {
    level utility::flag_set(var_6648ca2a387b174a);
  }

  function_9e5def9ac88325f7(a_ents);
  scene::play(undefined, shotname);
  self notify(#"hash_56b980352b4ca4b9");
}

function private function_3a123d214509a66d() {
  self endon(#"death");
  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct function_d65cdd8f6bd452b(self);
  scene_struct thread function_3c0ea64bc0d7ba92(self);
  statename = self asmgetcurrentstate(self.asmname);
  asmname = self.asmname;

  if(self.type == "zombie") {
    utility::ent_flag_set("scene_aivsai_zombie");

    if(isDefined(level.players[0]) && isDefined(level.players[0].team)) {
      self.team = level.players[0].team;
    }
  } else {
    utility::ent_flag_set("scene_aivsai_soldier");
    self.team = "team_hundred_ninety";
  }

  function_473adab84a08d60f(scene_struct, 1);

  while(!isDefined(self.var_432e2c419fdbb6b4)) {
    waitframe();
  }

  thread function_e67544915925db09(asmname, statename, scene_struct);
  thread function_5994ddcc80dfdf80(scene_struct);
  thread asm::asm_donotetracks(asmname, statename, &function_64e84c2701332bf3, scene_struct);
  utility::ent_flag_wait("scene_anim_ended");

  if(!isalive(self)) {
    return;
  }

  function_473adab84a08d60f(scene_struct, 0);

  if(utility::ent_flag("scene_aivsai_soldier")) {
    thread function_fa90281665b4f3a4();
  }
}

function private function_473adab84a08d60f(scene_struct, var_b84028f2a0141008) {
  if(!isalive(self)) {
    return;
  }

  if(var_b84028f2a0141008) {
    if(utility::ent_flag("scene_aivsai_soldier")) {
      self animmode("nogravity");
    } else {
      self animmode("zonly_physics");
    }

    val::set("zombie_scene", "ignoreme", 1);
    self.noragdoll = undefined;
    self.script_noragdoll = undefined;
    return;
  }

  self unlink();
  val::reset("zombie_scene", "death");
  val::reset("zombie_scene", "damage");
  val::reset("zombie_scene", "ignoreme");
  self.noragdoll = undefined;
  self.script_noragdoll = undefined;

  if(utility::ent_flag("scene_aivsai_soldier") && asm::asm_eventfired(self.asmname, "weapon_drop")) {
    shared::default_weaponsetup();
    weaponname = self.primaryweapon.basename ?? self.lastweapon.basename;
    weapon = weapon_utility::function_d2c8356dc369d9ce(weaponname);
    shared::forceuseweapon(weapon, "primary");

    if(isDefined(self.droppedweapon)) {
      self.droppedweapon notify(#"death");

      if(self.droppedweapon utility::function_de1f80d93273abf5()) {
        self.droppedweapon freescriptable();
      } else {
        self.droppedweapon delete();
      }

      self.droppedweapon = undefined;
    }
  }
}

function private function_fa90281665b4f3a4() {
  val::reset("zombie_scene", "death");
  val::reset("zombie_scene", "damage");

  if(utility::ent_flag("scene_aivsai_soldier")) {
    function_607c1fe28fcb87cd(self.origin + anglesToForward(self.angles));
    return;
  }

  function_607c1fe28fcb87cd(self.origin);
}

function private function_e67544915925db09(asmname, statename, scene_struct) {
  self endon(#"death", #"scene_anim_ended");
  scene_struct endon(#"scene_cleanup");
  self.var_432e2c419fdbb6b4 utility::waittill_any("death", "entitydeleted");
  self unlink();

  if(utility::ent_flag("scene_aivsai_soldier")) {
    var_bd397b6d595257d9 = asm::asm_eventfired(asmname, "melee_interact");

    if(var_bd397b6d595257d9) {
      if(!asm::asm_eventfired(asmname, "death_ragdoll_delayed")) {
        thread function_fa90281665b4f3a4();
      }

      return;
    }
  }

  function_473adab84a08d60f(scene_struct, 0);
  scene_struct scene::cleanup();
}

function private function_64e84c2701332bf3(note, scene_struct) {
  self endon(#"death", #"scene_anim_ended");
  scene_struct endon(#"scene_cleanup");

  if(note == "sync") {
    if(!utility::ent_flag("scene_anim_ended") && isalive(self.var_432e2c419fdbb6b4)) {
      self unlink();
      self.var_432e2c419fdbb6b4 unlink();
      self linktoblendtotag(self.var_432e2c419fdbb6b4, "tag_sync", 1, 1);
    }

    return;
  }

  if(note == "unsync") {
    self unlink();

    if(isalive(self.var_432e2c419fdbb6b4)) {
      self.var_432e2c419fdbb6b4 unlink();
      self.var_432e2c419fdbb6b4 animmode("zonly_physics");
    }

    self animmode("zonly_physics");

    if(utility::ent_flag("scene_aivsai_zombie")) {
      self notify(#"hash_b18bfc100d1db042");
      self endon(#"hash_b18bfc100d1db042");
      utility::ent_flag_wait("scene_anim_ended");
      return note;
    }

    return;
  }

  if(note == "melee_interact") {
    val::set("zombie_scene", "death", 0);
    val::set("zombie_scene", "damage", 0);
    self function_7f8988ce63c1623d(0);
    val::set("zombie_scene", "collide_with_ai_allies", 0);
    utility::ent_flag_set("scene_aivsai_soldier");
    self.var_fd5c989cd241b6c4 = 1;
    self dodamage(self.health - 1, self.origin, self);
    waitframe();
    function_473adab84a08d60f(scene_struct, 1);
    return;
  }

  if(note == "weapon_drop") {
    function_dde14923c8eeb8d4();
    return;
  }

  if(note == "melee_death") {
    return note;
  }
}

function private function_dde14923c8eeb8d4() {
  if(self.type == "zombie" || !isalive(self)) {
    return;
  }

  shared::dropallaiweapons();

  if(!self.alreadydroppedweapon) {
    self.alreadydroppedweapon = 1;
  }
}

function private function_9e5def9ac88325f7(a_ents, var_7792cfd89b3d1495) {
  level endon(#"game_ended");
  self endon(#"scene_cleanup");
  var_c61aeed7abfa81f2 = 50;

  if(self.script_count > 0) {
    var_c61aeed7abfa81f2 = self.script_count;
  }

  var_80f283118107abb7 = 0;

  while(!var_80f283118107abb7) {
    var_80f283118107abb7 = 0;
    var_3a3fdd16ab7f92da = undefined;
    var_c7aece6f624e4077 = undefined;
    a_ents = function_5713d46873b29625(a_ents);

    if(a_ents.size == 0) {
      return var_80f283118107abb7;
    }

    foreach(ent in a_ents) {
      var_3a3fdd16ab7f92da = function_dac8997488888f23(ent, var_c61aeed7abfa81f2);

      if(isDefined(var_3a3fdd16ab7f92da)) {
        var_80f283118107abb7 = 1;
        return var_80f283118107abb7;
      }
    }

    wait 0.1;
  }
}

function private function_dac8997488888f23(ent, fov) {
  playerseesme = undefined;

  for(i = 0; i < level.players.size; i++) {
    playerseesme = ent function_3387994d8a0fd69a(level.players[i], cos(fov));

    if(isDefined(playerseesme)) {
      return playerseesme;
    }

    waitframe();
  }
}

function function_f434d21435b55fb3() {}

function function_b04c2801b2760aff(struct_targetname, flag_endon, var_b6af767236b898fe = 128) {
  activity_instance = self;
  s_start = utility::getStruct(struct_targetname, "targetname");

  if(!isDefined(s_start)) {
    return;
  }

  if(!isDefined(flag_endon)) {
    flag_endon = "flag_forever";
    activity_instance endon(#"activity_ended", #"instance_destroyed");
  }

  if(level utility::flag(flag_endon)) {
    return;
  }

  level endon(#"game_ended", flag_endon);
  s_start.flag_endon = flag_endon;
  s_start.var_ba8f1739fee70217 = 0;
  s_start.var_b6af767236b898fe = var_b6af767236b898fe;
  level utility::flag_wait("ai_spawn_director_initialized");
  groupid = ai_spawn_director::function_e19f6a00c4bb7490(struct_targetname, 0, 1, 1, 3);
  ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", groupid, &function_89c1b528257f5fb8, s_start);
  ai_spawn_director::function_9893a28f1d682a28(groupid, "sat_civilian", s_start.origin, s_start.angles, undefined, undefined, undefined, "team_hundred_ninety");
  level utility::flag_wait(flag_endon);
  s_start.var_ba8f1739fee70217 = 1;
  wait 1;
  ai_spawn_director::function_d15a5427eec4ebe3(groupid);
}

function function_89c1b528257f5fb8(groupid, data, agent, ai_data) {
  agent endon(#"death");
  s_start = data;
  state = "relaxed";

  if(isDefined(s_start.script_parameters)) {
    state = s_start.script_parameters;
  }

  agent function_2bb28ccf461c72ce("script", 0);
  agent setcivstate(state);
  agent setsolid(0);
  agent setCanDamage(0);
  agent disableaimassist();
  agent enabletraversals(0);
  agent.gender = "male";
  agent.maystumble = 0;
  agent.team = "neutral";
  agent ai::set_ignoreme(1);
  agent ai::set_forcegoal();
  agent setcanusecover(0);
  agent setperk("specialty_no_target", 1);
  agent setperk("specialty_gpsjammer", 1);
  agent setperk("specialty_heartbreaker", 1);
  agent setplayerghost(1);
  agent val::set("ghost_mason", "allow_vo", 0);
  agent val::set("ghost_mason", "show_healthbar", 0);
  agent val::set("ghost_mason", "toggle_eye_glow", 0);
  var_d78cfc71b911871a = 0;

  if(isDefined(s_start.script_noteworthy)) {
    switch (s_start.script_noteworthy) {
      case #"hash_78f5011b23d3e8fa":
        model = "c_sat_npc_amason_tac_body_gem_mem_merged";
        headmodel = "head_c_sat_usa_pl_amason_proto_mem";
        var_ad4aa9a9e227fa8f = 1;
        var_d78cfc71b911871a = 1;
        break;
      case #"hash_27977798b5f50b0f":
      default:
        model = "c_sat_npc_dmason_child_gem_memory_rig_merged";
        headmodel = "head_c_sat_npc_dmason_child_gem_base_mem";
        var_ad4aa9a9e227fa8f = 0;
        var_d78cfc71b911871a = 0;
        break;
    }

    if(isDefined(agent.headmodel)) {
      agent detach(agent.headmodel);
    }

    agent.headmodel = headmodel;
    agent attach(agent.headmodel);
    agent setModel(model);
  }

  waitframe();
  agent thread function_fc3a1e3be0465039(var_ad4aa9a9e227fa8f, var_d78cfc71b911871a);
  agent thread function_297e0ace7ca060bd(s_start);
  agent thread function_fd5d4ce7cdb9d63d(s_start);
  agent thread function_8650b075bc289cb4(s_start);
  agent thread function_91f009e668e8eff6(s_start);
}

function function_fd5d4ce7cdb9d63d(s_start) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_93c2301613c3bdca");
  var_35830db80d051190 = undefined;

  while(!level utility::flag(s_start.flag_endon)) {
    if(utility::ent_flag("ghost_mason_moving")) {
      break;
    }

    closest_player = function_47c86977a18df38b(level.players, self.origin, 3072);

    if(isDefined(closest_player)) {
      self orientmode("face angle", vectortoyaw(closest_player.origin - self.origin));
    } else {
      self orientmode("face current");
    }

    wait 1;
  }

  waitframe();
  self orientmode("face current");
}

function function_297e0ace7ca060bd(s_start) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_93c2301613c3bdca");
  flag_endon = s_start.flag_endon;
  utility::ent_flag_init("ghost_mason_moving");
  var_be17fae8e83d6e7b = utility::getStruct(s_start.target, "targetname");
  self setgoalpos(s_start.origin, 32);
  self.goalradius = 32;
  waitframe();

  if(isDefined(s_start.script_flag_wait)) {
    level utility::flag_wait(s_start.script_flag_wait);
  } else {
    self waittill(#"hash_8bc4da3716736bef");
  }

  var_be17fae8e83d6e7b = utility::getStruct(s_start.target, "targetname");

  while(!level utility::flag(flag_endon)) {
    if(isDefined(var_be17fae8e83d6e7b.script_parameters)) {
      state = var_be17fae8e83d6e7b.script_parameters;
      self setcivstate(state);
      waitframe();
    }

    self setgoalpos(var_be17fae8e83d6e7b.origin, 32);
    utility::ent_flag_set("ghost_mason_moving");
    waitframe();
    function_c6f5e3f9af4da6d6(var_be17fae8e83d6e7b.origin, flag_endon);
    utility::ent_flag_clear("ghost_mason_moving");

    if(var_be17fae8e83d6e7b.script_delete) {
      break;
    }

    if(isDefined(var_be17fae8e83d6e7b.script_flag_wait)) {
      level utility::flag_wait(var_be17fae8e83d6e7b.script_flag_wait);
    }

    n_delay = undefined;

    if(isDefined(var_be17fae8e83d6e7b.script_delay) || isDefined(var_be17fae8e83d6e7b.script_delay_min) || isDefined(var_be17fae8e83d6e7b.script_delay_max)) {
      if(isDefined(var_be17fae8e83d6e7b.script_delay)) {
        n_delay = var_be17fae8e83d6e7b.script_delay;
      } else if(isDefined(var_be17fae8e83d6e7b.script_delay_max)) {
        if(isDefined(var_be17fae8e83d6e7b.script_delay_min)) {
          n_delay = randomfloatrange(var_be17fae8e83d6e7b.script_delay_min, var_be17fae8e83d6e7b.script_delay_max);
        } else {
          n_delay = randomfloat(var_be17fae8e83d6e7b.script_delay_max);
        }
      }
    }

    var_b6adc505acdaec0e = undefined;

    if(isDefined(var_be17fae8e83d6e7b.script_flag_wait)) {
      var_b6adc505acdaec0e = var_be17fae8e83d6e7b.script_flag_wait;
    }

    function_a860d21c8d8d2938(flag_endon, var_b6adc505acdaec0e, n_delay);

    if(isDefined(var_be17fae8e83d6e7b.target)) {
      var_be17fae8e83d6e7b = utility::getStruct(var_be17fae8e83d6e7b.target, "targetname");

      if(isDefined(var_be17fae8e83d6e7b.script_index)) {
        utility::set_movement_speed(var_be17fae8e83d6e7b.script_index);
      }
    } else {
      level utility::flag_wait(flag_endon);
      break;
    }

    wait 0.5;
  }

  wait 0.5;
  thread function_69a22e9763e48c2a();
}

function function_c6f5e3f9af4da6d6(var_44616205278e62f2, flag_endon, n_timeout = 30) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_93c2301613c3bdca");

  if(level utility::flag(flag_endon)) {
    return;
  }

  waitframe();
  var_7ae605d773736268 = squared(self.goalradius);
  start_time = gettime();

  while(!level utility::flag(flag_endon)) {
    if(distance2dsquared(self.origin, var_44616205278e62f2) <= var_7ae605d773736268) {
      break;
    }

    if(gettime() - start_time > utility::function_4b74c15943231980(n_timeout)) {
      break;
    }

    wait 0.5;
  }
}

function function_a860d21c8d8d2938(flag_endon, var_b6adc505acdaec0e, n_delay) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_8bc4da3716736bef", #"hash_93c2301613c3bdca");

  if(level utility::flag(flag_endon)) {
    return;
  }

  waitframe();
  start_time = gettime();
  var_7c41390db31b6861 = 0;

  while(!level utility::flag(flag_endon)) {
    if(isDefined(var_b6adc505acdaec0e)) {
      if(level utility::flag(var_b6adc505acdaec0e)) {
        if(isDefined(n_delay)) {
          if(!var_7c41390db31b6861) {
            start_time = gettime();
            var_7c41390db31b6861 = 1;
          }

          if(gettime() - start_time > utility::function_4b74c15943231980(n_delay)) {
            break;
          }
        } else {
          break;
        }
      }
    } else if(isDefined(n_delay)) {
      if(gettime() - start_time > utility::function_4b74c15943231980(n_delay)) {
        break;
      }
    }

    wait 0.5;
  }
}

function function_91f009e668e8eff6(s_start) {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"damage", amount, attacker);

    if(isPlayer(attacker)) {
      self notify(#"hash_8bc4da3716736bef");
      continue;
    }

    if(isDefined(self) && isDefined(amount)) {
      self.health += amount;
    }

    waitframe();
  }
}

function function_8650b075bc289cb4(s_start) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_45b1db2650b15719");
  var_43dda21da8de3e71 = 256;
  var_7ece44131a8443a4 = s_start.var_b6af767236b898fe;
  var_f8d8dfaa7c1b2ca5 = squared(var_7ece44131a8443a4);

  while(!s_start.var_ba8f1739fee70217) {
    if(isDefined(self.var_25fe8b539e8b2c92)) {
      var_2c74c5d374af506b = self.var_25fe8b539e8b2c92;
    } else {
      var_2c74c5d374af506b = var_43dda21da8de3e71;
    }

    var_2c74c5d374af506b = max(var_7ece44131a8443a4, var_2c74c5d374af506b);
    a_players = getplayersinradius(self.origin, var_2c74c5d374af506b, 128);

    if(a_players.size > 0) {
      if(isDefined(s_start.script_flag_wait) && !level utility::flag(s_start.script_flag_wait)) {
        wait 1;
        continue;
      }

      if(distance2dsquared(a_players[0].origin, self.origin) < var_f8d8dfaa7c1b2ca5) {
        break;
      } else {
        self notify(#"hash_8bc4da3716736bef");
      }
    }

    wait 0.5;
  }

  waitframe();
  thread function_69a22e9763e48c2a();
}

function function_69a22e9763e48c2a() {
  self notify(#"hash_8a09e950ed2ad91f");
  self endon(#"hash_8a09e950ed2ad91f");
  self endon(#"death");
  self notify(#"hash_93c2301613c3bdca");
  var_afb881460a65a72d = self gettagorigin("J_SpineUpper");
  waitframe();
  playFX(level._effect["memory_cradle_dissipate_1"], var_afb881460a65a72d);

  if(isDefined(self.var_e9422d337550fdc5)) {
    self.var_e9422d337550fdc5 unlink();
    self.var_e9422d337550fdc5 delete();
  }

  function_6db88e9571f4e393();
}

function function_fc3a1e3be0465039(var_ad4aa9a9e227fa8f = 0, var_d78cfc71b911871a = 0) {
  playFXOnTag(utility::getfx("memory_cradle_joint_1"), self, "j_spine4");
  playFXOnTag(utility::getfx("memory_cradle_joint_2"), self, "j_knee_le");
  playFXOnTag(utility::getfx("memory_cradle_joint_3"), self, "j_ankle_ri");
  playFXOnTag(utility::getfx("memory_cradle_joint_3"), self, "j_wrist_le");

  if(var_ad4aa9a9e227fa8f) {
    playFXOnTag(utility::getfx("memory_cradle_joint_2"), self, "j_elbow_ri");
    playFXOnTag(utility::getfx("memory_cradle_joint_3"), self, "j_wrist_ri");
    playFXOnTag(utility::getfx("memory_cradle_joint_3"), self, "j_ankle_le");
  }

  if(var_d78cfc71b911871a && self tagexists("tag_eye")) {
    self.var_e9422d337550fdc5 = utility::spawn_tag_origin();
    self.var_e9422d337550fdc5.origin = self gettagorigin("tag_eye");
    self.var_e9422d337550fdc5.angles = self gettagangles("tag_eye");
    self.var_e9422d337550fdc5 linkTo(self, "tag_eye", (-0.8, 0.2, -3.2), (0, 0, 0));
    self.var_e9422d337550fdc5 show();
    waitframe();
    playFXOnTag(utility::getfx("memory_eye_glow"), self.var_e9422d337550fdc5, "tag_origin");
  }
}

function function_67d35ba6fd66bcbc() {}

function function_85abe3355f8a3cce() {
  utility::flag_wait("scriptables_ready");
  namespace_2745d12b842cc671::function_264d6df31b55827();
}

function function_c961de572d334f4a(var_ba4a5755700fc5da, var_e337981a9f4119d5 = 0, var_1d34ce6c14d44921) {
  level utility::flag_wait("scriptables_ready");

  if(var_ba4a5755700fc5da == "away") {
    assert(isDefined(var_1d34ce6c14d44921), "<dev string:x52f>");
    right = anglestoleft(self.angles);
    dot = vectordot(var_1d34ce6c14d44921 - self.origin, right);

    if(dot > 0) {
      var_ba4a5755700fc5da = "right";
    } else if(dot < -0.5) {
      var_ba4a5755700fc5da = "left";
    }
  }

  switch (var_ba4a5755700fc5da) {
    case #"hash_96815ce4f2a3dbc5":
      if(var_e337981a9f4119d5) {
        var_876ac3f20032d29c = "right_50";
      } else {
        var_876ac3f20032d29c = "right_30";
      }

      break;
    default:
      if(var_e337981a9f4119d5) {
        var_876ac3f20032d29c = "left_50";
      } else {
        var_876ac3f20032d29c = "left_30";
      }

      break;
  }

  utility::function_7c10ea82c1e305b8("door", var_876ac3f20032d29c);
}

function function_d5f3a036e837913(door_name, key = #targetname) {
  level utility::flag_wait("scriptables_ready");
  a_doors = [];
  var_c1a3c26ecaef9d01 = getscriptablearray(door_name, key);
  var_5af4a40f62a00ae0 = getentitylessscriptablearray(door_name, key);
  a_doors = arraycombine(var_c1a3c26ecaef9d01, var_5af4a40f62a00ae0);
  return a_doors;
}

function function_9dbbbdb290e452b8(b_freeze = 0) {
  level utility::flag_wait("scriptables_ready");

  if(!self scriptabledoorisclosed()) {
    self scriptabledoorclose();
    waitframe();

    while(true) {
      if(self scriptabledoorisclosed()) {
        break;
      }

      waitframe();
    }
  }

  waitframe();
  self function_c418bbc62bf5558e();

  if(b_freeze) {
    waitframe();
    self scriptabledoorfreeze();
  }
}

function function_ad3c1830db4a83f6() {}

function get_scriptable(name, key, b_assert) {
  level utility::flag_wait("scriptables_ready");

  if(!isDefined(key)) {
    key = #targetname;
  }

  scriptables = function_eaeca15280e0ec7e(name, key);

  if(!isDefined(scriptables)) {
    return;
  }

  return scriptables[0];
}

function function_eaeca15280e0ec7e(name, key, b_assert = 0) {
  level utility::flag_wait("scriptables_ready");

  if(!isDefined(key)) {
    key = #targetname;
  }

  scriptables_entityless = getentitylessscriptablearray(name, key);
  scriptables_entity = getscriptablearray(name, key);
  scriptables = arraycombineunique(scriptables_entityless, scriptables_entity);

  if(b_assert) {
    assert(scriptables.size > 0, "<dev string:x570>" + key + "<dev string:x599>" + name);
  } else if(scriptables.size == 0) {
    iprintln("<dev string:x570>" + key + "<dev string:x599>" + name);

    return;
  }

  return scriptables;
}

function function_31f993aaaf98e9f() {}

function function_2f77a111b3a27dcb(var_428e318c1cb6d290, var_57c515bfb18eec9d) {
  level endon(#"game_ended");
  var_12dad7deb9f58051 = function_3cec8e6066ff5519(var_428e318c1cb6d290);
  waitframe();
  level utility::flag_wait(var_57c515bfb18eec9d);
  var_12dad7deb9f58051 function_be4df5d84a6fb723();
}

function function_bad374b9f21345b(var_428e318c1cb6d290, var_d1e15371edb69d38, var_162a6a38ead99b36, flag_endon, var_b101a92f28acd6df, var_bfb0400ebb017ac8 = 1) {
  level endon(#"game_ended");

  if(isDefined(flag_endon)) {
    if(level utility::flag(flag_endon)) {
      return;
    }

    level endon(flag_endon);
  }

  var_12dad7deb9f58051 = function_3cec8e6066ff5519(var_428e318c1cb6d290);

  if(isDefined(var_b101a92f28acd6df)) {
    var_12dad7deb9f58051 thread function_5994b047f9b878c5(undefined, var_b101a92f28acd6df);
  }

  var_12dad7deb9f58051.var_f822137f607a10a0 = var_12dad7deb9f58051 utility::function_e1bb0bf82dab729e();

  foreach(var_e4f6af52b1c0ae7c in var_12dad7deb9f58051.var_f822137f607a10a0) {
    interaction::function_2558ae94964fd952(var_e4f6af52b1c0ae7c, &function_3904aa25cbff1b99);
    var_e4f6af52b1c0ae7c thread function_48742f1029c7bf98();
    var_e4f6af52b1c0ae7c.var_12dad7deb9f58051 = var_12dad7deb9f58051;

    if(isDefined(flag_endon)) {
      var_e4f6af52b1c0ae7c.flag_endon = flag_endon;
      var_e4f6af52b1c0ae7c thread function_cd162353cad0d349(flag_endon);
    }
  }

  if(var_bfb0400ebb017ac8) {
    var_7e4528f5883c0ab8 = var_12dad7deb9f58051.var_f822137f607a10a0.size;

    for(n_count = 0; n_count < var_7e4528f5883c0ab8; n_count++) {
      var_12dad7deb9f58051 waittill(#"hash_36b5b0c5405f7202");

      if(isDefined(var_162a6a38ead99b36)) {
        utility::flag_set(var_162a6a38ead99b36);
      }
    }
  } else {
    var_12dad7deb9f58051 waittill(#"hash_36b5b0c5405f7202");

    if(isDefined(var_162a6a38ead99b36)) {
      utility::flag_set(var_162a6a38ead99b36);
    }
  }

  waitframe();

  if(var_428e318c1cb6d290 == "e_tunnels_mine_gate_03") {
    var_12dad7deb9f58051 function_8957d627566dd5ec(var_d1e15371edb69d38, "flag_tunnels_mine_gate_03_stuck", "flag_tunnels_mine_gate_03_unstick");
    return;
  }

  var_12dad7deb9f58051 function_be4df5d84a6fb723(var_d1e15371edb69d38);
}

function private function_cd162353cad0d349(flag_endon) {
  utility::flag_wait(flag_endon);
  self function_7653c765b6c7b815();
}

function private function_3904aa25cbff1b99(player) {
  thread function_6edab78a86612ee7(player);
}

function function_6edab78a86612ee7(player) {
  if(isDefined(self.flag_endon) && utility::flag(self.flag_endon)) {
    return;
  }

  player function_bee9a4fd918f536d(self);
  utility::function_7c10ea82c1e305b8("base", "console_on");
  wait 0.5;
  self notify(#"hash_93d4ae4acdfc3ef5");
  self.var_12dad7deb9f58051 notify(#"hash_36b5b0c5405f7202");
  thread function_5e8819aede1d0d5();
}

function function_3cec8e6066ff5519(var_428e318c1cb6d290) {
  level utility::flag_wait("scriptables_ready");
  var_12dad7deb9f58051 = get_scriptable(var_428e318c1cb6d290);
  var_fb13009937c2e7bd = getEntArray(var_428e318c1cb6d290 + "_clip", #targetname);

  if(isDefined(var_fb13009937c2e7bd)) {
    var_12dad7deb9f58051.clip = var_fb13009937c2e7bd;

    foreach(var_ffc21b36955ce30f in var_fb13009937c2e7bd) {
      var_ffc21b36955ce30f disconnectPaths();
    }
  }

  if(isDefined(var_12dad7deb9f58051.target)) {
    var_12dad7deb9f58051.light = get_scriptable(var_12dad7deb9f58051.target);
  } else {
    light = get_scriptable(var_428e318c1cb6d290 + "_light", #targetname, 0);

    if(isDefined(light)) {
      var_12dad7deb9f58051.light = light;
    }
  }

  return var_12dad7deb9f58051;
}

function function_be4df5d84a6fb723(var_93dadeaaaa387a45) {
  if(isDefined(self.clip)) {
    state = "open_fast";
    var_f1be77dc9d0b94af = 3;
    var_ae740a76f0c8ef99 = 1;
    wait 0.5;
    self setscriptablepartstate("main", state);

    if(isDefined(self.light)) {
      if(utility::cointoss()) {
        self.light setscriptablepartstate("main", "on");
      } else {
        self.light setscriptablepartstate("main", "flicker_on");
      }
    }

    time = 0;
    var_2cbe909d48c80c8b = var_f1be77dc9d0b94af / 10 * 4.5;
    var_bc119fe0efb76a2e = ["_combo_left", "_combo_right"];

    while(time <= var_f1be77dc9d0b94af) {
      for(i = 0; i < self.clip.size; i++) {
        if(self.clip.size == 1) {
          var_4bf1322c7358a3c0 = self gettagorigin("tag_door");
        } else {
          var_4bf1322c7358a3c0 = self gettagorigin("tag_door" + var_bc119fe0efb76a2e[i]);
        }

        self.clip[i] moveTo(var_4bf1322c7358a3c0, 0.1);

        if(time >= var_2cbe909d48c80c8b && var_ae740a76f0c8ef99 && isDefined(self.clip[i].spawnflags) && self.clip[i].spawnflags == 1) {
          self.clip[i] connectpaths();
        }
      }

      time += 0.1;
      wait 0.1;
    }

    foreach(var_ffc21b36955ce30f in self.clip) {
      if(var_ae740a76f0c8ef99 && isDefined(var_ffc21b36955ce30f.spawnflags) && var_ffc21b36955ce30f.spawnflags == 1) {
        var_ffc21b36955ce30f connectpaths();
      }
    }
  }

  if(var_ae740a76f0c8ef99 && isDefined(var_93dadeaaaa387a45)) {
    level utility::flag_set(var_93dadeaaaa387a45);
  }
}

function function_8957d627566dd5ec(var_93dadeaaaa387a45, var_dce5f55fb03c69bc, var_1a35de9ca8f0475e) {
  if(isDefined(self.clip)) {
    wait 0.5;
    self setscriptablepartstate("main", "open_slow_partial");
    wait 1.5;
    self setscriptablepartstate("main", "open_slow_stuck");

    if(isDefined(var_dce5f55fb03c69bc)) {
      level utility::flag_set(var_dce5f55fb03c69bc);
    }

    if(isDefined(var_1a35de9ca8f0475e)) {
      level utility::flag_wait(var_1a35de9ca8f0475e);
    }

    var_f1be77dc9d0b94af = 4.3;
    var_2cbe909d48c80c8b = var_f1be77dc9d0b94af / 10 * 5.5;
    time = 0;
    var_bc119fe0efb76a2e = ["_combo_left", "_combo_right"];
    var_ae740a76f0c8ef99 = 1;
    self setscriptablepartstate("main", "open_slow_final");

    if(isDefined(self.light)) {
      self.light setscriptablepartstate("main", "flicker_on");
    }

    while(time <= var_f1be77dc9d0b94af) {
      for(i = 0; i < self.clip.size; i++) {
        var_4bf1322c7358a3c0 = self gettagorigin("tag_door" + var_bc119fe0efb76a2e[i]);
        self.clip[i] moveTo(var_4bf1322c7358a3c0, 0.1);

        if(time >= var_2cbe909d48c80c8b && var_ae740a76f0c8ef99 && isDefined(self.clip[i].spawnflags) && self.clip[i].spawnflags == 1) {
          self.clip[i] connectpaths();
        }
      }

      time += 0.1;
      wait 0.1;
    }

    foreach(var_ffc21b36955ce30f in self.clip) {
      if(var_ae740a76f0c8ef99 && isDefined(var_ffc21b36955ce30f.spawnflags) && var_ffc21b36955ce30f.spawnflags == 1) {
        var_ffc21b36955ce30f connectpaths();
      }
    }
  }

  if(var_ae740a76f0c8ef99 && isDefined(var_93dadeaaaa387a45)) {
    level utility::flag_set(var_93dadeaaaa387a45);
  }
}

function function_5c1bc60cf324e42b() {}

function function_5994b047f9b878c5(var_105cd2475d9949f7, var_b101a92f28acd6df) {
  if(isDefined(var_b101a92f28acd6df)) {
    level utility::flag_wait(var_b101a92f28acd6df);
  }

  if(!utility::function_9f2c41c1dcc8c94("main", "open_fast")) {
    return;
  }

  if(isDefined(self.clip)) {
    state = "close_fast";
    var_6da2596e891440c9 = 3;
    var_4dcff7b91f7ed893 = 1;
    wait 0.5;
    self setscriptablepartstate("main", state);
    time = 0;
    disconnect = var_6da2596e891440c9 / 10 * 4.5;
    var_bc119fe0efb76a2e = ["_combo_left", "_combo_right"];

    while(time <= var_6da2596e891440c9) {
      for(i = 0; i < self.clip.size; i++) {
        if(self.clip.size == 1) {
          var_4bf1322c7358a3c0 = self gettagorigin("tag_door");
        } else {
          var_4bf1322c7358a3c0 = self gettagorigin("tag_door" + var_bc119fe0efb76a2e[i]);
        }

        self.clip[i] moveTo(var_4bf1322c7358a3c0, 0.1);

        if(time >= disconnect && var_4dcff7b91f7ed893 && isDefined(self.clip[i].spawnflags) && self.clip[i].spawnflags == 1) {
          self.clip[i] disconnectPaths();
        }
      }

      time += 0.1;
      wait 0.1;
    }

    foreach(var_ffc21b36955ce30f in self.clip) {
      if(var_4dcff7b91f7ed893 && isDefined(var_ffc21b36955ce30f.spawnflags) && var_ffc21b36955ce30f.spawnflags == 1) {
        var_ffc21b36955ce30f disconnectPaths();
      }
    }
  }

  if(isDefined(var_105cd2475d9949f7)) {
    level utility::flag_set(var_105cd2475d9949f7);
  }

  foreach(var_e4f6af52b1c0ae7c in self.var_f822137f607a10a0) {
    var_e4f6af52b1c0ae7c thread function_bfd9527bf6fdca81();
  }
}

function function_48742f1029c7bf98(var_c91257e51b3536e7 = 1) {
  level utility::flag_wait("scriptables_ready");
  interact = self;
  interact.var_7db9f2b3f965a94 = function_eaeca15280e0ec7e(interact.targetname + "_light", #targetname);
  interact.var_7ff3377610be4955 = function_eaeca15280e0ec7e(interact.targetname + "_light_red", #targetname);
  interact.var_5655a647de41a309 = function_eaeca15280e0ec7e(interact.targetname + "_light_green", #targetname);
  waitframe();

  if(var_c91257e51b3536e7) {
    interact thread function_bfd9527bf6fdca81();
    return;
  }

  interact thread function_5e8819aede1d0d5();
}

function function_bfd9527bf6fdca81(var_1f933d5d35bc8de7 = 0) {
  interact = self;

  if(interact.var_7db9f2b3f965a94.size > 0) {
    foreach(var_2c9775fb57efc38b in interact.var_7db9f2b3f965a94) {
      part = undefined;

      if(var_2c9775fb57efc38b getscriptablehaspart("elevator_light")) {
        part = "elevator_light";
      } else if(var_2c9775fb57efc38b getscriptablehaspart("gate_light")) {
        part = "gate_light";
      } else if(var_2c9775fb57efc38b getscriptablehaspart("bunkerdoor_light")) {
        part = "bunkerdoor_light";
      }

      if(isDefined(part)) {
        if(var_1f933d5d35bc8de7) {
          var_2c9775fb57efc38b utility::function_7c10ea82c1e305b8(part, "opening");
          continue;
        }

        var_2c9775fb57efc38b utility::function_7c10ea82c1e305b8(part, "activated");
      }
    }
  }

  interact function_a7c95e32438889ea(interact.var_5655a647de41a309, 0);
  waitframe();
  interact function_a7c95e32438889ea(interact.var_7ff3377610be4955, 1);
}

function function_5e8819aede1d0d5() {
  interact = self;

  if(interact.var_7db9f2b3f965a94.size > 0) {
    foreach(var_2c9775fb57efc38b in interact.var_7db9f2b3f965a94) {
      part = undefined;

      if(var_2c9775fb57efc38b getscriptablehaspart("elevator_light")) {
        part = "elevator_light";
      } else if(var_2c9775fb57efc38b getscriptablehaspart("gate_light")) {
        part = "gate_light";
      } else if(var_2c9775fb57efc38b getscriptablehaspart("bunkerdoor_light")) {
        part = "bunkerdoor_light";
      }

      if(isDefined(part)) {
        var_2c9775fb57efc38b utility::function_7c10ea82c1e305b8(part, "open");
      }
    }
  }

  interact function_a7c95e32438889ea(interact.var_7ff3377610be4955, 0);
  waitframe();
  interact function_a7c95e32438889ea(interact.var_5655a647de41a309, 1);
}

function function_a7c95e32438889ea(var_f6b0d948330fd524, var_739151de30afad69 = 1) {
  level utility::flag_wait("scriptables_ready");

  if(var_f6b0d948330fd524.size == 0) {
    return;
  }

  foreach(light_controller in var_f6b0d948330fd524) {
    if(var_739151de30afad69) {
      if(isDefined(light_controller.script_noteworthy)) {
        light_controller utility::function_7c10ea82c1e305b8("light_controller", light_controller.script_noteworthy);
      } else {
        light_controller utility::function_7c10ea82c1e305b8("light_controller", "on");
      }

      continue;
    }

    light_controller utility::function_7c10ea82c1e305b8("light_controller", "off");
  }
}

function function_bee9a4fd918f536d(e_scriptable) {
  if(isDefined(self.flag_endon) && utility::flag(e_scriptable.flag_endon)) {
    return;
  }

  player = self;

  if(player isonground()) {
    player function_874ae377c3340ecc(e_scriptable, "sat_ges_button_press_01");
  }
}

#using_animtree("script_model");

function function_874ae377c3340ecc(e_scriptable, var_105d44b16ce5e97d) {
  player = self;

  if(player isgestureplaying()) {
    return 0;
  }

  if(player usinggamepad() == 0 && player getstance() == "crouch") {
    return 0;
  }

  level endon(#"game_ended");
  player endon(#"death");
  player val::set("button_press", "damageshield", 1);
  player val::set("button_press", "damage", 0);

  if(player getstance() == "prone") {
    var_2521f6cde484f0f0 = 0;
    var_fa8f5be62fc0f09d = 0.2;
  } else {
    var_2521f6cde484f0f0 = 0.1;
    var_fa8f5be62fc0f09d = 0.3;
  }

  currentweapon = player getcurrentweapon();

  if(!isDefined(currentweapon) || isnullweapon(currentweapon)) {
    player inventory_utility::_switchtoweaponimmediate(player.primaryweapons[0]);
  }

  blendintime = 0.2;
  gesturetime = 1;
  blendouttime = 0.2;
  player setstance("stand", 1, 1);
  player freezecontrols(1);
  waitframe();
  var_1b05941eab6ab56b = anglestoleft(e_scriptable.angles);
  var_2a1ae3c438a438c3 = anglestoup(e_scriptable.angles);
  var_199bf5088250e455 = anglesToForward(e_scriptable.angles);
  var_811f51a0fa415ebb = e_scriptable.origin;
  var_811f51a0fa415ebb += var_1b05941eab6ab56b * 7.5;
  var_811f51a0fa415ebb += var_2a1ae3c438a438c3 * 47;
  var_811f51a0fa415ebb += var_199bf5088250e455 * 1.5;
  var_10f50841c4b80477 = player.origin[2];
  var_a0fdf33906c8070 = var_811f51a0fa415ebb + var_199bf5088250e455 * 50;
  var_a0fdf33906c8070 = (var_a0fdf33906c8070[0], var_a0fdf33906c8070[1], var_10f50841c4b80477);

  if(!isDefined(player.var_fbd89a51575b1dad)) {
    player.var_fbd89a51575b1dad = spawn("script_arms", var_a0fdf33906c8070, 0, 0, player);
    player.var_fbd89a51575b1dad.animname = player.animname;
    player.var_fbd89a51575b1dad useanimtree(#animtree);
    player.var_fbd89a51575b1dad hide();
  }

  player thread function_9f82ed4b0b59b5c5();

  if(!isDefined(player.var_fbd89a51575b1dad) || !isDefined(player.var_fbd89a51575b1dad.model)) {
    return 0;
  }

  var_29b6a15fd5ee6b1d = vectortoyaw(var_811f51a0fa415ebb - var_a0fdf33906c8070);

  if((player.var_fbd89a51575b1dad.model ?? "") != "" && modelhastag(player.var_fbd89a51575b1dad.model, "tag_view")) {
    player_eye = player.var_fbd89a51575b1dad gettagorigin("tag_view", 0, 1);
  } else {
    player_eye = player.var_fbd89a51575b1dad.origin + (0, 0, player getplayerviewheight());
  }

  pitch = vectortopitch(var_811f51a0fa415ebb - (var_a0fdf33906c8070[0], var_a0fdf33906c8070[1], player_eye[2]));
  var_ce375c32aa1eb857 = (pitch, var_29b6a15fd5ee6b1d, player.angles[2]);
  player.var_fbd89a51575b1dad.angles = var_ce375c32aa1eb857;
  player endon(#"death_or_disconnect");
  player playerlinktoblend(player.var_fbd89a51575b1dad, "tag_player", blendintime);
  wait blendintime - var_2521f6cde484f0f0;
  curweapon = utility::function_64003742d8f5c781(player getcurrentweapon());

  if(isDefined(curweapon) && curweapon.basenamehash != % "none") {
    player forceplaygestureviewmodel(var_105d44b16ce5e97d);
  }

  wait gesturetime - var_fa8f5be62fc0f09d;
  player playerunlinkblend(blendouttime);
  wait blendouttime;
  player freezecontrols(0);
  player notify(#"hash_e1983b910585c395");

  if(isDefined(player.var_fbd89a51575b1dad)) {
    player.var_fbd89a51575b1dad delete();
  }

  player val::reset_all("button_press");
}

function function_9f82ed4b0b59b5c5() {
  self notify(#"hash_893edcb0e476072d");
  self endon(#"hash_893edcb0e476072d");
  player = self;
  player endon(#"hash_e1983b910585c395");
  player waittill(#"death_or_disconnect");

  if(isDefined(player.var_fbd89a51575b1dad)) {
    player.var_fbd89a51575b1dad delete();
  }

  player val::reset_all("button_press");
}

function function_e2b23025ab92d48b() {}

function ai_nerf(var_c93772d0d8fd27c4 = 2, var_361a087ab08adc1c = "walk") {
  if(!isalive(self)) {
    return;
  }

  self endon(#"death");

  if(utility::ent_flag("ai_nerf")) {
    return;
  }

  utility::ent_flag_set("ai_nerf");

  if(isDefined(self.attackeraccuracy)) {
    self.attackeraccuracy *= var_c93772d0d8fd27c4;
  }

  if(self.type == "zombie") {
    zombie_utils::function_a8ce00e0448cb6f0(var_361a087ab08adc1c, "nerf_zombie_speed", 50);
    return;
  }

  self.baseaccuracy *= 0.5;
  ai::function_38dbe69f03da5207(int(self.health * 0.5) + 1);

  if(isDefined(self.armorhealth)) {
    self.armorhealth = int(self.armorhealth * 0.5) + 1;
  }

  self.ignoresuppression = 1;
  self setcoverstate("exposed");
  self.balwayscoverexposed = 1;
  self.defaultcoverselector = % "cover_exposed_nodes";
  self requestcoverfind(1, 1, %"cover_exposed_nodes");
}

function function_41bc1c00b63773ec(var_9190a125fb44a540) {
  if(var_9190a125fb44a540) {
    requestid = ai_spawn_director::function_80502e55e6a8229a(var_9190a125fb44a540);
    requestdata = function_9b649316adcccbaa(requestid);
    var_d1dccb67d3159a35 = requestdata.ai;

    if(!var_d1dccb67d3159a35 || var_d1dccb67d3159a35.size < 1) {
      return;
    }

    if(!isDefined(level.players) || level.players.size < 1) {
      return;
    }

    var_3669f8453d4fcb00 = function_628bac9faa9d1e86(level.players, var_d1dccb67d3159a35[0].origin);
    var_29f845a3122b4c0f = function_628bac9faa9d1e86(var_d1dccb67d3159a35, var_3669f8453d4fcb00[0].origin);
  } else {
    if(!isDefined(level.players) || level.players.size < 1) {
      return;
    }

    var_bb11e66f1db4b247 = utility::array_random(level.players);

    if(!isDefined(var_bb11e66f1db4b247)) {
      return;
    }

    var_d1dccb67d3159a35 = getaiarrayinradius(var_bb11e66f1db4b247.origin, 1500, "team_hundred_ninety");

    if(!var_d1dccb67d3159a35 || var_d1dccb67d3159a35.size < 1) {
      return;
    }

    var_29f845a3122b4c0f = function_628bac9faa9d1e86(var_d1dccb67d3159a35, var_bb11e66f1db4b247.origin);
  }

  var_71a08cbc167f535d = var_29f845a3122b4c0f[0];
  return var_71a08cbc167f535d;
}

function function_cb3d5af3567a0360(dmg_struct) {
  self endon(#"death");
  idamage = dmg_struct.idamage;

  if(!isDefined(self.var_2c744788eadd47bf)) {
    self.var_2c744788eadd47bf = 2;
  }

  if(!isDefined(self.var_dd8bd74f035284e2)) {
    self.var_dd8bd74f035284e2 = [];
  }

  if(isDefined(dmg_struct.eattacker) && dmg_struct.eattacker.type == "zombie") {
    if(!isDefined(self.var_ebf45e75c1ce5986)) {
      self.var_ebf45e75c1ce5986 = 1;
    } else {
      self.var_ebf45e75c1ce5986++;
    }

    self.var_dd8bd74f035284e2 = arraycombineunique(self.var_dd8bd74f035284e2, [dmg_struct.eattacker]);
    var_2c744788eadd47bf = self.var_2c744788eadd47bf * self.var_ebf45e75c1ce5986 * self.var_dd8bd74f035284e2.size;
    idamage *= var_2c744788eadd47bf;
  }

  idamage = minint(int(self.maxhealth * 2), int(idamage));
  return idamage;
}

function function_efa147552d0f3726() {
  var_3426db90687e8e44 = self;
  var_3426db90687e8e44.noragdoll = 1;
  var_3426db90687e8e44.var_7bd2fc702f01b407 = 1;
  var_3426db90687e8e44.var_ea900b480a55e803 = &function_197992c74bde9df3;
}

function function_197992c74bde9df3(corpseent) {
  corpseent endon(#"death");
  wait 0.9;
  var_dbe23f4abfd54b1a = utility::getfx("vfx_sat_wc_ai_cradle_soldier_death_01");

  if(var_dbe23f4abfd54b1a) {
    playFX(var_dbe23f4abfd54b1a, corpseent.origin);
  }

  if(corpseent) {
    corpseent delete();
  }
}

function function_7653e4bbe774fb50(struct) {
  if(!isDefined(self)) {
    return;
  }

  struct.ai_array = arraycombineunique(struct.ai_array, [self]);
  self waittill(#"death");

  if(arraycontains(struct.ai_array, self)) {
    struct.ai_array = arrayremove(struct.ai_array, self);
  }
}

function function_662bc797edfdfa9d(var_9d7431158c03424f) {
  assert(isstruct(self), "<dev string:x59c>");
  assert(isDefined(self.ai_array), "<dev string:x5d1>");
  self.ai_array = utility::array_removedead_or_dying(self.ai_array);

  if(self.ai_array.size > 0 && isDefined(var_9d7431158c03424f)) {
    foreach(ai in self.ai_array) {
      if(isDefined(ai.basearchetype) && ai.basearchetype != var_9d7431158c03424f) {
        self.ai_array = arrayremove(self.ai_array, ai);
      }
    }
  }
}

function function_49efd7275d8ca31f() {}

function function_69be0e21eb4a204(var_68b32a8bafee7061 = "game_ended", var_eb00f0a0f47446de, var_64998aedf3176b8d, var_1d966f6db0739097, var_fec65f128d7860fc) {
  if(!isDefined(var_7bcdd1ca92df4a1e)) {
    var_7bcdd1ca92df4a1e = [];
  }

  var_607df37114abdea0 = spawnStruct();
  var_607df37114abdea0.var_68b32a8bafee7061 = var_68b32a8bafee7061;
  var_607df37114abdea0.var_3f5ae3e953e46232 = getEntArray(var_eb00f0a0f47446de, #script_noteworthy);
  var_607df37114abdea0.turret_weapon = "sat_ob_turret_gemini";
  var_607df37114abdea0.turret_model = "sat_ob_invis_turret";
  var_607df37114abdea0.var_c8d0f7bf20560dc1 = "manual";
  var_607df37114abdea0.fire_rate = 0.2;
  var_607df37114abdea0.var_15668cb175b97ea3 = squared(420);
  var_607df37114abdea0.var_aa2fdeb985d20efd = squared(2816);
  var_607df37114abdea0.var_d5e8629c8341c9b3 = 0.1;
  var_607df37114abdea0.var_3072f14d0661a265 = 0.2;
  var_607df37114abdea0.var_c751931a4041f2b6 = 0.4;
  var_607df37114abdea0.var_fcbfb01fc8c920ee = 0.6;
  var_607df37114abdea0.var_bb908d6e9d233e08 = 0.7;
  var_607df37114abdea0.player_team = function_29dfb8ef412360e0();
  var_607df37114abdea0.var_61b2171dfe09b772 = utility::function_4b74c15943231980(4);
  var_607df37114abdea0.var_618f211dfde385b8 = utility::function_4b74c15943231980(6);
  var_607df37114abdea0.var_7f24f21dbe8a7e25 = squared(32);
  var_607df37114abdea0.var_ba6da73ae06d56a6 = 1;
  var_607df37114abdea0.var_4ccadad193c7f228 = 3;

  if(isDefined(var_64998aedf3176b8d)) {
    var_cc0c85cf928f75cd = utility::getStructArray(var_64998aedf3176b8d, "targetname");
    var_607df37114abdea0.var_b0ed9a16564536fd = var_cc0c85cf928f75cd;
  } else {
    var_607df37114abdea0.var_b0ed9a16564536fd = [];
  }

  if(isDefined(var_1d966f6db0739097)) {
    var_68cf3778b9771d5b = getnoentvolumearray(var_1d966f6db0739097, #targetname)[0];
    var_607df37114abdea0.var_68cf3778b9771d5b = var_68cf3778b9771d5b;
  } else {
    var_607df37114abdea0.var_68cf3778b9771d5b = undefined;
  }

  if(isDefined(var_fec65f128d7860fc)) {
    var_effcb98798e51f60 = getnoentvolumearray(var_fec65f128d7860fc, #targetname)[0];
    var_607df37114abdea0.var_effcb98798e51f60 = var_effcb98798e51f60;
  } else {
    var_607df37114abdea0.var_effcb98798e51f60 = undefined;
  }

  var_607df37114abdea0.var_ecd654f5cb5c92d2 = 5;
  var_607df37114abdea0.var_ecb25ef5cb342e18 = 25;
  var_607df37114abdea0.var_dac3937672dad6ef = 2;
  var_607df37114abdea0.var_daa0817672b467a1 = 4;
  return var_607df37114abdea0;
}

function function_c8fde0e84ad9d3(var_8e9a5dbf318c7736, var_607df37114abdea0, flag_endon) {
  activity_instance = self;
  var_e6d2e3934f5d5a39 = utility::getStructArray(var_8e9a5dbf318c7736, "targetname");

  if(!isDefined(var_e6d2e3934f5d5a39)) {
    println("<dev string:x5fa>");
    return;
  }

  var_563c84cd7c4fb595 = [];

  foreach(var_8f261e776515fd90 in var_e6d2e3934f5d5a39) {
    var_bdbfdeec2ff7d4a4 = function_d891620c5d429cd0(var_8f261e776515fd90);
    turret = function_9e34569a4d2ea550(var_8f261e776515fd90, var_607df37114abdea0, var_bdbfdeec2ff7d4a4);
    turret thread function_a3c7b07a669615df(var_8f261e776515fd90, var_607df37114abdea0, var_bdbfdeec2ff7d4a4, flag_endon);
    turret thread function_91a64db2cf8239f3(var_8f261e776515fd90, var_607df37114abdea0, var_bdbfdeec2ff7d4a4, 1);
    var_563c84cd7c4fb595[var_563c84cd7c4fb595.size] = turret;
    waitframe();
  }

  return var_563c84cd7c4fb595;
}

function function_535532761123a6a9(var_8e9a5dbf318c7736, var_607df37114abdea0) {
  activity_instance = self;
  var_e6d2e3934f5d5a39 = utility::getStructArray(var_8e9a5dbf318c7736, "targetname");

  if(!isDefined(var_e6d2e3934f5d5a39)) {
    println("<dev string:x63b>");
    return;
  }

  level.onplayerdamaged = &function_f6e1830e5e2f98f5;
  players = ob_story_mission_utils::function_5d03384bb6625b2e();

  foreach(player in players) {
    player thread function_a1bd31165a77989(var_607df37114abdea0.var_68b32a8bafee7061);
  }

  var_a32d264e723d415 = getEntArray("trig_damage_minecarts_murderhole", #targetname);

  foreach(var_d04a46347a2f2698 in var_a32d264e723d415) {
    var_d04a46347a2f2698 thread function_be53fdbe21e558c9(var_607df37114abdea0.var_68b32a8bafee7061);
  }

  if(players.size < 3 || level.is_squad_size_small) {
    var_e6d2e3934f5d5a39 = utility::array_slice_random(var_e6d2e3934f5d5a39, 1);
  }

  var_563c84cd7c4fb595 = [];

  foreach(var_8f261e776515fd90 in var_e6d2e3934f5d5a39) {
    var_bdbfdeec2ff7d4a4 = function_d891620c5d429cd0(var_8f261e776515fd90);
    turret = function_9e34569a4d2ea550(var_8f261e776515fd90, var_607df37114abdea0, var_bdbfdeec2ff7d4a4);
    turret thread function_9f1eaf577694f6db(var_8f261e776515fd90, var_607df37114abdea0, var_bdbfdeec2ff7d4a4);
    turret thread function_91a64db2cf8239f3(var_8f261e776515fd90, var_607df37114abdea0, var_bdbfdeec2ff7d4a4);
    var_563c84cd7c4fb595[var_563c84cd7c4fb595.size] = turret;
    waitframe();
  }

  return var_563c84cd7c4fb595;
}

function function_d891620c5d429cd0(var_8f261e776515fd90) {
  var_a648afea39238b85 = utility::spawn_script_origin(var_8f261e776515fd90.origin);
  var_ed92d3edd3eded9 = utility::getStruct(var_8f261e776515fd90.target, "targetname");

  if(isDefined(var_ed92d3edd3eded9)) {
    var_a648afea39238b85.origin = var_ed92d3edd3eded9.origin;
  }

  var_a648afea39238b85.health = 9999;
  var_a648afea39238b85 makeentitysentient("team_hundred_ninety");
  var_a648afea39238b85.ignoreme = 1;
  return var_a648afea39238b85;
}

function function_9e34569a4d2ea550(var_8f261e776515fd90, var_607df37114abdea0, var_bdbfdeec2ff7d4a4) {
  var_38b7d1df80fdd118 = spawn("script_model", var_8f261e776515fd90.origin);
  var_38b7d1df80fdd118 setModel("tag_origin");
  var_38b7d1df80fdd118.angles = var_8f261e776515fd90.angles;
  turretweapon = spawnturret("misc_turret", var_8f261e776515fd90.origin, var_607df37114abdea0.turret_weapon);
  turretweapon setModel(var_607df37114abdea0.turret_model);
  turretweapon.angles = var_38b7d1df80fdd118.angles;
  turretweapon linkTo(var_38b7d1df80fdd118);
  turretweapon turretfireenable();
  turretweapon setmode(var_607df37114abdea0.var_c8d0f7bf20560dc1);
  turretweapon setnodeploy(1);
  turretweapon maketurretinoperable();
  turretweapon setusableenabled(0);
  turretweapon.script_model = var_38b7d1df80fdd118;
  turretweapon.owner = var_bdbfdeec2ff7d4a4;
  turretweapon.player_target = undefined;
  turretweapon.current_target = undefined;
  turretweapon.var_680a2779d4e42a08 = 0;
  turretweapon.target_ent = turretweapon.owner;
  turretweapon settargetentity(turretweapon.target_ent);
  return turretweapon;
}

function function_a3c7b07a669615df(var_8f261e776515fd90, var_607df37114abdea0, var_bdbfdeec2ff7d4a4, flag_endon) {
  level endon(#"game_ended");
  self endon(#"death");

  if(isDefined(var_607df37114abdea0.activity_instance)) {
    var_607df37114abdea0.activity_instance endon(#"activity_ended", #"instance_destroyed");
  }

  iprintln("<dev string:x677>");

  turret = self;
  turret.var_e03c32786aacfda = [];
  var_cb661c94bf1aa480 = randomintrange(1, 3);
  current_target = undefined;
  var_52a695d87aec927c = undefined;
  var_2fd7f49db725a064 = undefined;
  var_164b6fa76a15ee98 = randomfloatrange(2, 4);
  turret.var_48bb0a097aeafec0 = 0;
  turret.var_4ce2be89357100be = 0;
  var_c5c152fa651b3018 = 0;

  if(!turret.var_680a2779d4e42a08) {
    turret laseron();
    turret laserforceon();
    turret.var_680a2779d4e42a08 = 1;
  }

  while(var_cb661c94bf1aa480 > 0) {
    var_60ab41322253e19f = 0.9;
    best_target = turret function_238f93c0d4f6439a(var_607df37114abdea0, var_bdbfdeec2ff7d4a4);

    if(isDefined(best_target)) {
      turret.var_48bb0a097aeafec0 = 0;

      if(best_target != turret.current_target) {
        turret.current_target = undefined;

        if(turret.current_target.var_f9ef82ee1c700ead == turret) {
          turret.current_target.var_f9ef82ee1c700ead = undefined;
        }

        turret.current_target = best_target;
        best_target.var_f9ef82ee1c700ead = turret;
        best_target thread function_88a8ea663eac6b6c(turret, var_607df37114abdea0.var_68b32a8bafee7061);
      }

      var_60ab41322253e19f = var_607df37114abdea0.var_bb908d6e9d233e08;
    } else {
      turret.current_target = undefined;
      var_60ab41322253e19f = var_607df37114abdea0.var_c751931a4041f2b6;

      if(turret.current_target.var_f9ef82ee1c700ead == turret) {
        turret.current_target.var_f9ef82ee1c700ead = undefined;
      }
    }

    if(isDefined(turret.current_target)) {
      target_pos = turret function_d470ce0000c3c770(turret.current_target, var_607df37114abdea0, var_60ab41322253e19f);
      turret.target_ent moveTo(target_pos, var_607df37114abdea0.fire_rate);
    } else {
      turret.var_48bb0a097aeafec0++;
    }

    wait var_607df37114abdea0.fire_rate;

    if(turret.var_4ce2be89357100be > 1 && turret.var_48bb0a097aeafec0 > 12 || turret.var_4ce2be89357100be > 12) {
      var_c5c152fa651b3018 = 1;
    }

    if(utility::flag(var_607df37114abdea0.var_68b32a8bafee7061) || utility::flag(flag_endon) || var_c5c152fa651b3018) {
      var_cb661c94bf1aa480--;
    }
  }

  iprintln("<dev string:x694>");

  if(turret.var_680a2779d4e42a08) {
    turret laseroff();
    turret laserforceoff();
  }

  turret cleartargetentity();
  turret notify(#"hash_47e5dc8a8bbe7ad0");
  waitframe();

  if(isDefined(var_bdbfdeec2ff7d4a4)) {
    var_bdbfdeec2ff7d4a4 delete();
  }

  if(isDefined(turret.script_model)) {
    turret.script_model delete();
  }

  waitframe();
  turret delete();
}

function function_9f1eaf577694f6db(var_8f261e776515fd90, var_607df37114abdea0, var_bdbfdeec2ff7d4a4) {
  level endon(#"game_ended");
  self endon(#"death");

  if(isDefined(var_607df37114abdea0.activity_instance)) {
    var_607df37114abdea0.activity_instance endon(#"activity_ended", #"instance_destroyed");
  }

  turret = self;
  var_8f261e776515fd90.turret = turret;
  var_8f261e776515fd90.var_b6d07bd629f855 = 0;

  iprintln("<dev string:x6b3>");

  turret.var_e03c32786aacfda = [];
  var_cb661c94bf1aa480 = randomintrange(4, 10);
  current_target = undefined;
  var_52a695d87aec927c = undefined;
  var_2fd7f49db725a064 = undefined;
  var_164b6fa76a15ee98 = randomfloatrange(3, 8);

  if(!turret.var_680a2779d4e42a08) {
    turret laseron();
    turret laserforceon();
    turret.var_680a2779d4e42a08 = 1;
  }

  while(var_cb661c94bf1aa480 > 0) {
    var_60ab41322253e19f = 0.1;
    best_target = turret function_9c87bddf58f00d3e(var_607df37114abdea0, var_bdbfdeec2ff7d4a4);

    if(isDefined(best_target)) {
      if(best_target != turret.current_target) {
        turret.current_target = undefined;

        if(turret.current_target.var_f9ef82ee1c700ead == turret) {
          turret.current_target.var_f9ef82ee1c700ead = undefined;
        }

        if(isPlayer(best_target)) {
          best_target thread function_a1bd31165a77989(var_607df37114abdea0.var_68b32a8bafee7061);
          turret.player_target = best_target;
          turret notify(#"new_player_target");
        } else {
          turret.var_7fa368bdb330f23 = undefined;
          turret.var_46df510634c65870 = undefined;
          turret.player_target = undefined;
        }

        turret.current_target = best_target;
        best_target.var_f9ef82ee1c700ead = turret;
      }

      var_f678648c7d396d42 = getaiarray("team_hundred_ninety");

      if(level utility::flag("flag_prison_minecarts_side_cart_end") || utility::flag("flag_minecarts_armory_entrance") || var_f678648c7d396d42.size <= 0) {
        var_60ab41322253e19f = var_607df37114abdea0.var_d5e8629c8341c9b3;
      } else if(isDefined(var_607df37114abdea0.var_68cf3778b9771d5b) && turret.current_target istouching(var_607df37114abdea0.var_68cf3778b9771d5b)) {
        if(isPlayer(turret.current_target)) {
          var_60ab41322253e19f = var_607df37114abdea0.var_fcbfb01fc8c920ee;
        } else {
          var_60ab41322253e19f = var_607df37114abdea0.var_c751931a4041f2b6;
        }
      } else if(isPlayer(turret.current_target)) {
        var_60ab41322253e19f = var_607df37114abdea0.var_c751931a4041f2b6;
      } else {
        var_60ab41322253e19f = var_607df37114abdea0.var_3072f14d0661a265;
      }
    } else {
      turret.current_target = undefined;
      turret.var_7fa368bdb330f23 = undefined;
      turret.var_46df510634c65870 = undefined;
      turret.player_target = undefined;
      var_60ab41322253e19f = var_607df37114abdea0.var_3072f14d0661a265;

      if(turret.current_target.var_f9ef82ee1c700ead == turret) {
        turret.current_target.var_f9ef82ee1c700ead = undefined;
      }
    }

    if(isDefined(turret.current_target)) {
      if(isDefined(turret.var_46df510634c65870) && isDefined(turret.var_7fa368bdb330f23) && isPlayer(turret.current_target)) {
        if(isDefined(turret.var_d084b5a41635d73d) && gettime() - turret.var_46df510634c65870 > turret.var_d084b5a41635d73d * 0.5) {
          var_60ab41322253e19f = var_607df37114abdea0.var_3072f14d0661a265;
          target_pos = turret.var_7fa368bdb330f23 + (randomfloatrange(-128, 128), randomfloatrange(-128, 128), 0);
        } else {
          var_60ab41322253e19f = var_607df37114abdea0.var_c751931a4041f2b6;
          target_pos = turret.var_7fa368bdb330f23;
        }

        target_pos = turret function_d470ce0000c3c770(turret.var_7fa368bdb330f23, var_607df37114abdea0, var_60ab41322253e19f);
      } else {
        target_pos = turret function_d470ce0000c3c770(turret.current_target, var_607df37114abdea0, var_60ab41322253e19f);
      }

      turret.target_ent moveTo(target_pos, var_607df37114abdea0.fire_rate);
    } else if(isDefined(var_607df37114abdea0.var_b0ed9a16564536fd) && var_607df37114abdea0.var_b0ed9a16564536fd.size > 0) {
      if(!isDefined(var_52a695d87aec927c) || !isDefined(var_2fd7f49db725a064) || gettime() - var_2fd7f49db725a064 > var_164b6fa76a15ee98) {
        var_52a695d87aec927c = utility::array_random(var_607df37114abdea0.var_b0ed9a16564536fd);
        var_2fd7f49db725a064 = gettime();
        var_164b6fa76a15ee98 = randomfloatrange(3, 8);
      }

      var_60ab41322253e19f = var_607df37114abdea0.var_3072f14d0661a265;
      target_pos = turret function_d470ce0000c3c770(var_52a695d87aec927c.origin, var_607df37114abdea0, var_60ab41322253e19f);
      turret.target_ent moveTo(target_pos, var_607df37114abdea0.fire_rate);
    }

    wait var_607df37114abdea0.fire_rate;

    if(utility::flag(var_607df37114abdea0.var_68b32a8bafee7061)) {
      var_cb661c94bf1aa480--;
    }
  }

  iprintln("<dev string:x6cb>");

  var_8f261e776515fd90.var_b6d07bd629f855 = 1;

  if(turret.var_680a2779d4e42a08) {
    turret laseroff();
    turret laserforceoff();
    turret.var_680a2779d4e42a08 = 0;
  }

  turret cleartargetentity();
  turret notify(#"hash_47e5dc8a8bbe7ad0");
  waitframe();

  if(isDefined(var_bdbfdeec2ff7d4a4)) {
    var_bdbfdeec2ff7d4a4 delete();
  }

  if(isDefined(turret.script_model)) {
    turret.script_model delete();
  }

  waitframe();
  turret delete();
}

function function_238f93c0d4f6439a(var_607df37114abdea0, var_bdbfdeec2ff7d4a4) {
  turret = self;

  if(isDefined(turret.current_target) && turret function_9e08c3510c901db0(turret.current_target, var_607df37114abdea0)) {
    return turret.current_target;
  }

  var_f792509d72a84f58 = turret function_d6c1991057afc823(var_607df37114abdea0, var_bdbfdeec2ff7d4a4, 1);

  if(isDefined(var_f792509d72a84f58)) {
    return var_f792509d72a84f58;
  }
}

function function_9c87bddf58f00d3e(var_607df37114abdea0, var_bdbfdeec2ff7d4a4) {
  turret = self;

  if(isDefined(turret.current_target) && isPlayer(turret.current_target) && !level utility::flag("flag_prison_minecarts_side_cart_end") && turret function_9e08c3510c901db0(turret.current_target, var_607df37114abdea0)) {
    return turret.current_target;
  } else {
    player_target = turret function_4afec70abea0a832(var_607df37114abdea0);

    if(isDefined(player_target)) {
      return player_target;
    }
  }

  if(isDefined(turret.current_target) && !isPlayer(turret.current_target) && turret function_9e08c3510c901db0(turret.current_target, var_607df37114abdea0)) {
    return turret.current_target;
  }

  var_f792509d72a84f58 = turret function_d6c1991057afc823(var_607df37114abdea0, var_bdbfdeec2ff7d4a4);

  if(isDefined(var_f792509d72a84f58)) {
    return var_f792509d72a84f58;
  }
}

function function_d470ce0000c3c770(current_target, var_607df37114abdea0, var_60ab41322253e19f) {
  turret = self;

  if(isvector(current_target)) {
    origin = current_target;
  } else {
    origin = function_32a445b7c3c42bc2(current_target);
  }

  dist = distancesquared(self.target_ent.origin, origin);

  if(dist < var_607df37114abdea0.var_7f24f21dbe8a7e25) {
    return origin;
  }

  target_pos = (math::lerp(turret.target_ent.origin[0], origin[0], var_60ab41322253e19f), math::lerp(turret.target_ent.origin[1], origin[1], var_60ab41322253e19f), math::lerp(turret.target_ent.origin[2], origin[2], var_60ab41322253e19f));
  return target_pos;
}

function private function_32a445b7c3c42bc2(current_target) {
  origin = current_target.origin;

  if(isPlayer(current_target)) {
    if(isDefined(self.var_68cf3778b9771d5b) && current_target istouching(self.var_68cf3778b9771d5b) && !level utility::flag("flag_prison_minecarts_side_cart_end")) {
      tag = "tag_eye";
    } else {
      tag = "j_spine4";
    }

    if(current_target tagexists(tag)) {
      origin = current_target gettagorigin(tag);
    } else {
      origin += (0, 0, 32);
    }
  } else if(isai(current_target)) {
    if(current_target tagexists("j_spine4")) {
      origin = current_target gettagorigin("j_spine4");
    } else {
      origin += (0, 0, 32);
    }
  } else if(isDefined(self.var_3f5ae3e953e46232) && arraycontains(self.var_3f5ae3e953e46232, current_target)) {
    origin += (0, 0, 48);
  }

  return origin;
}

function private function_4afec70abea0a832(var_607df37114abdea0, targetrange) {
  turret = self;
  potentialplayertargets = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(potentialplayertargets.size > 0) {
    potentialplayertargets = sortbydistance(potentialplayertargets, turret.origin);

    foreach(player in potentialplayertargets) {
      if(isDefined(player.var_f9ef82ee1c700ead) && player.var_f9ef82ee1c700ead != turret) {
        continue;
      }

      can_shoot = turret function_7dc1437e2c6bf207(player, var_607df37114abdea0);

      if(!can_shoot) {
        continue;
      }

      besttarget = player;
      break;
    }
  }

  return besttarget;
}

function private function_d6c1991057afc823(var_607df37114abdea0, var_bdbfdeec2ff7d4a4, var_4137bbcfd1885b44 = 0) {
  turret = self;
  var_6cb9200a36f75518 = getaiarray(var_607df37114abdea0.player_team);

  if(isDefined(var_607df37114abdea0.var_3f5ae3e953e46232)) {
    var_6cb9200a36f75518 = arraycombineunique(var_6cb9200a36f75518, var_607df37114abdea0.var_3f5ae3e953e46232);
  }

  if(var_6cb9200a36f75518.size > 0) {
    var_6cb9200a36f75518 = sortbydistance(var_6cb9200a36f75518, var_bdbfdeec2ff7d4a4.origin);

    foreach(zombie in var_6cb9200a36f75518) {
      if(isDefined(zombie.var_f9ef82ee1c700ead) && zombie.var_f9ef82ee1c700ead != turret) {
        continue;
      }

      if(zombie utility::ent_flag("scene_active") || zombie utility::ent_flag("spawn_animating")) {
        continue;
      }

      if(var_4137bbcfd1885b44) {
        can_shoot = turret function_a1dcfa3a1ac3f403(zombie, var_607df37114abdea0);
      } else {
        can_shoot = turret function_7dc1437e2c6bf207(zombie, var_607df37114abdea0);
      }

      if(!can_shoot) {
        continue;
      }

      besttarget = zombie;
      break;
    }
  }

  return besttarget;
}

function private function_9e08c3510c901db0(target, var_607df37114abdea0) {
  turret = self;

  if(!isalive(target)) {
    return false;
  }

  if(isPlayer(target)) {
    if(player::isinlaststand(target) || target.var_5e3edb8fcd6fac3) {
      turret.var_7fa368bdb330f23 = undefined;
      turret.var_46df510634c65870 = undefined;
      return false;
    }

    if(turret function_7dc1437e2c6bf207(target, var_607df37114abdea0)) {
      turret.var_7fa368bdb330f23 = target.origin;
      turret.var_46df510634c65870 = undefined;
      return true;
    } else if(!isDefined(turret.var_46df510634c65870)) {
      turret.var_46df510634c65870 = gettime();
      turret.var_d084b5a41635d73d = randomfloatrange(var_607df37114abdea0.var_61b2171dfe09b772, var_607df37114abdea0.var_618f211dfde385b8);
      return true;
    } else if(gettime() - turret.var_46df510634c65870 > turret.var_d084b5a41635d73d) {
      turret.var_7fa368bdb330f23 = undefined;
      turret.var_46df510634c65870 = undefined;
      return false;
    } else {
      return true;
    }
  } else if(turret function_7dc1437e2c6bf207(target, var_607df37114abdea0)) {
    return true;
  }

  turret.var_7fa368bdb330f23 = undefined;
  turret.var_46df510634c65870 = undefined;
  return false;
}

function private function_a1dcfa3a1ac3f403(target, var_607df37114abdea0) {
  turret = self;
  var_a84b8ba7fab958ff = turret gettagorigin("tag_flash");
  target_origin = function_32a445b7c3c42bc2(target);
  trace = trace::ray_trace(var_a84b8ba7fab958ff, target_origin, turret.var_e03c32786aacfda, undefined, 0, 1, 1);

  if(trace["entity"] == target) {
    return true;
  }

  return false;
}

function private function_7dc1437e2c6bf207(target, var_607df37114abdea0) {
  turret = self;

  if(isPlayer(target)) {
    if(!isDefined(target) || player::isinlaststand(target) || target.var_5e3edb8fcd6fac3) {
      return false;
    }
  }

  if(isDefined(var_607df37114abdea0.var_effcb98798e51f60) && target istouching(var_607df37114abdea0.var_effcb98798e51f60)) {
    return false;
  }

  var_a84b8ba7fab958ff = turret gettagorigin("tag_flash");
  target_origin = function_32a445b7c3c42bc2(target);
  trace = trace::ray_trace(var_a84b8ba7fab958ff, target_origin, turret.var_e03c32786aacfda, undefined, 0, 1, 1);

  if(trace["entity"] == target) {
    dist = distancesquared(target.origin, turret.origin);

    if(isPlayer(target)) {
      if(dist > var_607df37114abdea0.var_15668cb175b97ea3 && dist < var_607df37114abdea0.var_aa2fdeb985d20efd) {
        return true;
      }
    } else if(dist > var_607df37114abdea0.var_15668cb175b97ea3) {
      return true;
    }
  }

  return false;
}

function function_91a64db2cf8239f3(var_8f261e776515fd90, var_607df37114abdea0, var_bdbfdeec2ff7d4a4, var_4b71d830b72d5bb3 = 0) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_47e5dc8a8bbe7ad0");

  if(isDefined(var_607df37114abdea0.activity_instance)) {
    var_607df37114abdea0.activity_instance endon(#"activity_ended", #"instance_destroyed");
  }

  turret = self;
  n_shots = 0;
  var_7d2c16cf6935c87f = randomintrange(var_607df37114abdea0.var_ecd654f5cb5c92d2, var_607df37114abdea0.var_ecb25ef5cb342e18);

  while(true) {
    if(var_8f261e776515fd90 utility::ent_flag("flag_minecarts_murderhole_pause")) {
      wait 1;
      continue;
    }

    if(isDefined(turret.current_target)) {
      if(var_4b71d830b72d5bb3 || isDefined(var_607df37114abdea0.var_68cf3778b9771d5b) && turret.current_target istouching(var_607df37114abdea0.var_68cf3778b9771d5b) && !utility::flag("flag_minecarts_armory_entrance")) {
        turret shootturret(undefined, var_607df37114abdea0.var_4ccadad193c7f228);
      } else {
        turret shootturret(undefined, var_607df37114abdea0.var_ba6da73ae06d56a6);
      }

      n_shots++;
    }

    if(getdvarint(@ "hash_b41f56a5fac3f5d6", 0)) {
      color = (0, 1, 0);

      if(isDefined(turret.current_target)) {
        if(isent(turret.current_target)) {
          ent_num = turret.current_target getentitynumber();
        } else {
          ent_num = "<dev string:x6e5>";
        }

        if(isPlayer(turret.current_target)) {
          if(isDefined(turret.var_46df510634c65870)) {
            color = (1, 0.5, 0);
            turret thread function_fb2d2ce798d613b2("<dev string:x6e9>" + ent_num, turret.origin + (0, 0, 64), color, 1, 2, var_607df37114abdea0.fire_rate);
          } else {
            color = (1, 0, 0);
            turret thread function_fb2d2ce798d613b2("<dev string:x703>" + ent_num, turret.origin + (0, 0, 64), color, 1, 2, var_607df37114abdea0.fire_rate);
          }
        } else if(arraycontains(var_607df37114abdea0.var_3f5ae3e953e46232, turret.current_target)) {
          color = (1, 0, 1);
          turret thread function_fb2d2ce798d613b2("<dev string:x716>" + ent_num, turret.origin + (0, 0, 64), color, 1, 2, var_607df37114abdea0.fire_rate);
        } else {
          color = (1, 1, 0);
          turret thread function_fb2d2ce798d613b2("<dev string:x72b>" + ent_num, turret.origin + (0, 0, 64), color, 1, 2, var_607df37114abdea0.fire_rate);
        }
      } else {
        color = (0, 1, 0);
        turret thread function_fb2d2ce798d613b2("<dev string:x73e>", turret.origin + (0, 0, 64), color, 1, 2, var_607df37114abdea0.fire_rate);
      }

      level thread debug_utility::drawsphere(turret.origin, 8, var_607df37114abdea0.fire_rate, color);

      if(isDefined(turret.target_ent)) {
        turret thread function_b3849c2107fe5869(turret.target_ent.origin, 4, var_607df37114abdea0.fire_rate, color);
        turret thread function_387f34b54f5db86(turret.origin, turret.target_ent.origin, var_607df37114abdea0.fire_rate, color);
      }
    }

    var_7d2c16cf6935c87f = randomintrange(var_607df37114abdea0.var_ecd654f5cb5c92d2, var_607df37114abdea0.var_ecb25ef5cb342e18);

    if(!isDefined(turret.current_target) || n_shots > var_7d2c16cf6935c87f && !isDefined(turret.player_target)) {
      var_bfc502bbd651a0d1 = randomfloatrange(var_607df37114abdea0.var_dac3937672dad6ef, var_607df37114abdea0.var_daa0817672b467a1);

      if(var_4b71d830b72d5bb3) {
        var_bfc502bbd651a0d1 *= 0.1;
      }

      if(getdvarint(@ "hash_b41f56a5fac3f5d6", 0)) {
        color = (0, 0, 1);
        turret thread function_fb2d2ce798d613b2("<dev string:x74d>", turret.origin + (0, 0, 64), color, 1, 2, var_bfc502bbd651a0d1, "<dev string:x757>");
        turret thread function_b3849c2107fe5869(turret.origin, 8, var_bfc502bbd651a0d1, color, "<dev string:x757>");
      }

      turret utility::waittill_notify_or_timeout("new_player_target", var_bfc502bbd651a0d1);
      n_shots = 0;
    }

    wait var_607df37114abdea0.fire_rate;
  }
}

function function_fb2d2ce798d613b2(text, origin, color, alpha, scale, duration, endonevent, var_5bf65afe54040850) {
  if(!isDefined(var_5bf65afe54040850)) {
    var_5bf65afe54040850 = 1;
  }

  self endon(#"death");

  if(isDefined(endonevent)) {
    self endon(endonevent);
  }

  endtime = gettime() + duration * 1000;

  while(gettime() < endtime) {
    print3d(origin, text, color, alpha, scale, var_5bf65afe54040850);
    timesec = var_5bf65afe54040850 * level.framedurationseconds;
    wait timesec;
  }
}

function function_b3849c2107fe5869(origin, radius, drawtimeseconds, color, endonevent) {
  self endon(#"death");

  if(isDefined(endonevent)) {
    self endon(endonevent);
  }

  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    sphere(origin, radius, color);
    waitframe();
  }
}

function function_387f34b54f5db86(start, end, drawtimeseconds, color, endonevent) {
  self endon(#"death");

  if(isDefined(endonevent)) {
    self endon(endonevent);
  }

  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    line(start, end, color);
    waitframe();
  }
}

function function_be53fdbe21e558c9(flag_endon = "game_ended") {
  level endon(flag_endon);

  while(true) {
    self waittill(#"damage", amount, attacker, direction, point, damagetype, modelname, tagname, partname, idflags, objweapon);

    if(damagetype == "MOD_EXPLOSIVE" || damagetype == "MOD_EXPLOSIVE_BULLET" || damagetype == "MOD_GRENADE" || damagetype == "MOD_GRENADE_SPLASH" || damagetype == "MOD_PROJECTILE_SPLASH") {
      wait 0.1;
      continue;
    }

    if(isPlayer(attacker)) {
      attacker notify(#"hash_8724f8903a5db254");
    }

    wait 0.1;
  }
}

function private function_f6e1830e5e2f98f5(einflictor, eattacker, victim, idamage, idflags, smeansofdeath, objweapon, var_ca02bfdd611a56f4, vpoint, vdir, shitloc, psoffsettime, modelindex, partname, lightarmordamage) {
  if(objweapon.basename == "sat_ob_turret_gemini") {
    self notify(#"hash_f856e9f9429f45c1");
  }
}

function function_a1bd31165a77989(flag_endon = "game_ended") {
  level endon(flag_endon);

  if(utility::ent_flag("player_murderhole_killed_monitor")) {
    return;
  }

  utility::ent_flag_set("player_murderhole_killed_monitor");
  self.var_5e3edb8fcd6fac3 = 0;

  while(true) {
    self waittill(#"death", attacker, meansofdeath, objweapon);

    if(isDefined(objweapon) && getweaponbasename(objweapon) == "sat_ob_turret_gemini") {
      if(!self.var_5e3edb8fcd6fac3) {
        thread function_6adada98a96a5881(flag_endon);
      }
    }

    wait 0.1;
  }
}

function function_88a8ea663eac6b6c(turret, flag_endon = "game_ended") {
  level endon(flag_endon);
  self waittill(#"death", attacker, meansofdeath, objweapon);

  if(isDefined(objweapon) && getweaponbasename(objweapon) == "sat_ob_turret_gemini") {
    turret.var_4ce2be89357100be++;
  }
}

function function_6adada98a96a5881(flag_endon = "game_ended", f_time = 3) {
  level endon(flag_endon);
  self.var_5e3edb8fcd6fac3 = 1;

  while(f_time >= 0) {
    f_time -= 1;
    wait 1;
  }

  self.var_5e3edb8fcd6fac3 = 0;
}

function function_b3d28d8950d59eb3() {}

function function_f9055beb163c061a() {
  level endon(#"game_ended");

  foreach(player in level.players) {
    player thread function_f6dfff807c87079();
  }

  if(!callback::exists(#"player_spawned", &function_f6dfff807c87079)) {
    callback::add(#"player_spawned", &function_f6dfff807c87079);
  }

  utility::flag_wait("flag_player_show_minimap");

  if(callback::exists(#"player_spawned", &function_f6dfff807c87079)) {
    callback::remove(#"player_spawned", &function_f6dfff807c87079);
  }
}

function function_f6dfff807c87079(params) {
  self endon(#"death_or_disconnect");
  player::showminimap();
  player::hideminimap(1);
  level waittill(#"flag_player_show_minimap");
  player::showminimap();
}

function function_2d8173b29358884() {}

function function_6ba38d8e858007a9() {
  if(level utility::flag("flag_tunnels_cradle_vfx")) {
    return;
  }

  level utility::flag_set("flag_tunnels_cradle_vfx");
  var_dc450782bc363805 = 120;

  while(!isDefined(level.var_15c4a9d287f0b17f)) {
    var_dc450782bc363805 = 100;
    wait 0.5;
  }

  debug = 0;
  loop = 0;
  var_7f8619c55ce4a3f4 = {
    #fx_name: "frost_wall", #targetname: "frost_spline_r_m"};
  var_2a51a31070eabe37 = {
    #fx_name: "cradle_vapor_1", #targetname: "frost_spline_red_mist_aa"};
  var_dc1e138751bc845 = spawn("script_model", (0, 0, 0));
  var_dc1e138751bc845 setModel("vfx_energy_beam_core");
  wait 0.5;
  thread function_4726fa67a6953dea(var_dc1e138751bc845, var_dc450782bc363805, debug);
  var_dc1e138751bc845 hide();

  if(!level utility::flag_exist("cradle_edge_vfx_position_set")) {
    level utility::flag_init("cradle_edge_vfx_position_set");
  }

  level utility::flag_wait("cradle_edge_vfx_position_set");
  playFXOnTag(level._effect[var_2a51a31070eabe37.fx_name], var_dc1e138751bc845, "TAG_ORIGIN");
  wait 2;
  var_dc1e138751bc845 show();
  level utility::flag_wait("flag_tunnels_pit_complete");
  stopFXOnTag(level._effect[var_2a51a31070eabe37.fx_name], var_dc1e138751bc845, "TAG_ORIGIN");
  wait 1;
  var_dc1e138751bc845 delete();
}

function function_4726fa67a6953dea(var_d72693b2454d9e76, var_dc450782bc363805, debug) {
  level endon(#"game_ended");
  var_d72693b2454d9e76 endon(#"death");
  wait_time = 2;
  var_589073a027ee8c23 = var_dc450782bc363805;
  var_69c50b2b1f491631 = var_589073a027ee8c23;
  var_85a523b369936a20 = 170;
  var_3153f36e631607c0 = 0;
  var_676500a27b16b344 = 200;

  while(!level utility::flag("flag_tunnels_pit_complete")) {
    a_players = ob_story_mission_utils::function_5d03384bb6625b2e();

    if(a_players.size == 0) {
      break;
    }

    radius = level.var_15c4a9d287f0b17f.radius;
    origin = level.var_15c4a9d287f0b17f.origin;
    a_players = function_628bac9faa9d1e86(a_players, origin);
    origin = (origin[0], origin[1], a_players[0].origin[2]);
    direction = a_players[0].origin + (0, 0, var_69c50b2b1f491631) - origin;
    normal = vectorNormalize(direction);
    var_afb881460a65a72d = origin + normal * radius + normal * var_676500a27b16b344;
    var_d72693b2454d9e76 moveTo(var_afb881460a65a72d, wait_time);
    var_d72693b2454d9e76.angles = vectortoangles(normal);
    level utility::flag_set("cradle_edge_vfx_position_set");

    if(debug) {
      sphere(var_afb881460a65a72d, 32, (0, 0, 1), 0, 30);
      line(origin, var_afb881460a65a72d, (0, 0, 1), 1, 0, 30);
    }

    if(level utility::flag("flag_tunnels_elevator_descend_start")) {
      if(var_3153f36e631607c0 < 30) {
        var_8e50fda16afaaf7 = (pow(var_3153f36e631607c0 * 0.095 - 1, 2) * -1 + 1) * var_85a523b369936a20;
        var_8e50fda16afaaf7 = max(var_8e50fda16afaaf7, -40);
        var_69c50b2b1f491631 = var_589073a027ee8c23 + var_8e50fda16afaaf7;
        var_3153f36e631607c0 += 1;
      }
    }

    if(level utility::flag("flag_trig_tunnels_mine_begin")) {
      var_69c50b2b1f491631 = 100;
    }

    if(level utility::flag("flag_trig_tunnels_mine_adz_02_begin")) {
      var_69c50b2b1f491631 = 100;
    }

    if(level utility::flag("flag_trig_tunnels_mine_progress_09")) {
      var_69c50b2b1f491631 = 100;
    }

    wait wait_time;
  }
}

function function_663e1295ec673e1c(fxtag, var_2b1f270043cc62d2, debug = 0) {
  level endon(#"game_ended");
  fxid = level._effect[var_2b1f270043cc62d2];
  var_bd0970b826f3ea06 = 16;
  waittime = 2;

  while(!level utility::flag("flag_tunnels_pit_complete")) {
    for(i = 0; i < var_bd0970b826f3ea06; i++) {
      forward = vectorNormalize(anglesToForward(fxtag.angles));
      var_71b905996353713e = vectorNormalize(vectorcross(forward, (0, 0, 1)));
      var_71b905996353713e = rotatevector(var_71b905996353713e, (360 / var_bd0970b826f3ea06 * i, 0, 0));
      trace_end = fxtag.origin + var_71b905996353713e * 640;
      var_340a5dfb8872fc1b = vectorNormalize(trace_end - fxtag.origin);
      dotvalue = vectordot((0, 0, -1), var_340a5dfb8872fc1b);

      if(dotvalue > 0.25) {
        end = physicstrace(fxtag.origin, trace_end);
        start = end + var_71b905996353713e * -1 * 10;

        if(distance(end, start) < 32) {
          playFX(fxid, start, forward, var_71b905996353713e * -1);

          if(debug) {
            line(fxtag.origin, trace_end + (0, 0, 5), (1, 0, 1), 1, 0, 60);
            line(start, end, (0, 1, 1), 1, 0, 60);
            sphere(start, 3, (0, 1, 1), 0, 60);
            sphere(end, 3, (1, 0, 1), 0, 60);
          }
        }
      }
    }

    a_players = ob_story_mission_utils::function_5d03384bb6625b2e();

    if(a_players.size == 0) {
      level utility::flag_clear("elevator_cradle_start_vfx");
      break;
    }

    wait waittime;
  }
}

function function_3d7cfc8277ec2f55(var_9439171760c96214, var_1c6fa73542dcdf0d, travel_time, loop, debug = 0) {
  var_40498c8b9866693b = getcsplineidarray(var_1c6fa73542dcdf0d);

  foreach(splineid in var_40498c8b9866693b) {
    thread function_205300cc86ff0230(var_9439171760c96214, splineid, travel_time, loop, debug);
  }
}

function function_205300cc86ff0230(var_9439171760c96214, splineid, travel_time, loop, debug = 0) {
  assert(isDefined(splineid) && isDefined(var_9439171760c96214));
  var_c775aae795524cd6 = function_f98522888759e9fb(splineid);
  splinelength = function_85aab3016ede4b26(splineid);
  pos = function_73867b4f369b65ee(splineid, 0, 0);
  angles = vectortoangles(function_60ab44df77792b6e(splineid, 0, 0));
  waittime = 0.05;
  var_b1f2364bc7091d3 = travel_time / waittime;
  tick = (var_c775aae795524cd6 - 1) / var_b1f2364bc7091d3;
  var_9439171760c96214 moveTo(pos, 1e-05, 0, 0);
  var_9439171760c96214.angles = angles;
  play = 1;

  while(play) {
    play = loop;
    var_3c86888976ab6d9d = 0;
    delta = 0;

    for(i = 0; i < var_c775aae795524cd6 - 1; i++) {
      var_3c86888976ab6d9d = abs(0 + delta);

      while(var_3c86888976ab6d9d <= 1) {
        position = function_73867b4f369b65ee(splineid, i, var_3c86888976ab6d9d);
        forward = vectorNormalize(function_60ab44df77792b6e(splineid, i, var_3c86888976ab6d9d));
        assert(isDefined(forward) && isDefined(position));
        var_9439171760c96214.origin = position;
        var_9439171760c96214.angles = vectortoangles(forward);
        var_3c86888976ab6d9d += tick;

        if(debug) {
          var_71b905996353713e = vectorNormalize(vectorcross(forward, (0, 0, 1)));
          var_71b9049963536f0b = vectorNormalize(vectorcross(forward, var_71b905996353713e));
          line(var_9439171760c96214.origin, var_9439171760c96214.origin + forward * 15, (1, 0, 0), 1, 0, 15);
          line(var_9439171760c96214.origin, var_9439171760c96214.origin + var_71b9049963536f0b * 15, (0, 1, 0), 1, 0, 15);
          line(var_9439171760c96214.origin, var_9439171760c96214.origin + var_71b905996353713e * 15 * -1, (0, 0, 1), 1, 0, 15);
          sphere(var_9439171760c96214.origin, 6, (1, 0, 0), 0, 60);
        }

        wait waittime;
      }

      delta = var_3c86888976ab6d9d - 1;
    }

    if(loop) {
      var_9439171760c96214 moveTo(pos, 1e-05, 0, 0);
    }
  }
}

function function_3e092c4093945972() {}

function function_d6c199899ef5b468(var_f6cb1fa961da261e, var_68b32a8bafee7061, var_8f41231f8f4aaab4) {
  level endon(#"game_ended");

  if(activity_instance_common::isactivityinstance()) {
    self waittill(#"hash_bed19467fcceb7cc");
    waitframe();
  }

  while(!isDefined(level.players[0].origin)) {
    waitframe();
  }

  start_time = gettime();
  start_pos = level.players[0].origin;
  level utility::flag_wait(var_68b32a8bafee7061);
  wait 2;
  end_time = gettime();
  total_time = end_time - start_time;
  seconds = floor(utility::function_6f5d2e1f1ff70482(total_time));
  var_c19fcf8376d04532 = undefined;

  if(isDefined(var_8f41231f8f4aaab4)) {
    var_c19fcf8376d04532 = getEnt(var_8f41231f8f4aaab4, #targetname);

    if(!isDefined(var_c19fcf8376d04532)) {
      var_c19fcf8376d04532 = utility::getStruct(var_8f41231f8f4aaab4, "<dev string:x769>");

      if(!isDefined(var_c19fcf8376d04532)) {
        var_a3df3ba7c330a3ae = getnoentvolumearray(var_8f41231f8f4aaab4, #targetname);

        if(isDefined(var_a3df3ba7c330a3ae)) {
          var_c19fcf8376d04532 = var_a3df3ba7c330a3ae[0];
        }
      }
    }
  }

  if(isDefined(var_c19fcf8376d04532)) {
    var_1f37d22755c7d5b8 = function_1ff93f2b1149dd76(var_c19fcf8376d04532.origin, undefined, 0);
  } else {
    var_1f37d22755c7d5b8 = function_1ff93f2b1149dd76();
  }

  if(isDefined(var_1f37d22755c7d5b8) && isDefined(start_pos)) {
    end_pos = var_1f37d22755c7d5b8.origin;
    total_dist = distance2d(start_pos, end_pos);
  } else {
    total_dist = "<dev string:x774>";
  }

  iprintlnbold(var_f6cb1fa961da261e + "<dev string:x77c>" + function_f759c030bd34a60(seconds) + "<dev string:x784>" + total_dist + "<dev string:x790>");
}

function private function_f759c030bd34a60(time) {
  var_ee54aa0310355301 = "<dev string:x797>";
  mins = int(time / 60);
  var_ad3ff314c1292464 = int(time) % 60;

  if(mins < 10) {
    var_ee54aa0310355301 += "<dev string:x79b>";
  }

  var_ee54aa0310355301 += string(mins);
  var_ee54aa0310355301 += "<dev string:x79d>";

  if(var_ad3ff314c1292464 < 10) {
    var_ee54aa0310355301 += "<dev string:x79b>";
  }

  var_ee54aa0310355301 += string(var_ad3ff314c1292464);
  return var_ee54aa0310355301;
}

function function_c00e991359ce19d9(text, origin, color, alpha, scale, duration, endonevent, var_5bf65afe54040850) {
  if(!isDefined(var_5bf65afe54040850)) {
    var_5bf65afe54040850 = 1;
  }

  self endon(#"death");

  if(isDefined(endonevent)) {
    self endon(endonevent);
  }

  endtime = gettime() + duration * 1000;

  while(gettime() < endtime) {
    print3d(origin, text, color, alpha, scale, var_5bf65afe54040850);
    timesec = var_5bf65afe54040850 * level.framedurationseconds;
    wait timesec;
  }
}

function function_927b709d63180a7c(origin, radius, drawtimeseconds, color, endonevent) {
  self endon(#"death");

  if(isDefined(endonevent)) {
    self endon(endonevent);
  }

  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    sphere(origin, radius, color);
    waitframe();
  }
}

function function_e13be6567f123b13(origin, height, radius, drawtimeseconds, color, endonevent) {
  self endon(#"death");

  if(isDefined(endonevent)) {
    self endon(endonevent);
  }

  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    cylinder(origin, origin + (0, 0, height), radius, color);
    waitframe();
  }
}

function function_222891e317a3f843(start, end, drawtimeseconds, color, endonevent) {
  self endon(#"death");

  if(isDefined(endonevent)) {
    self endon(endonevent);
  }

  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    line(start, end, color);
    waitframe();
  }
}

function function_992f1ecfeefa6c0a(agent, requestid, data) {
  agent endon(#"death");

  while(isDefined(agent)) {
    print3d(agent.origin + (0, 0, 80), "<dev string:x79f>" + istrue(agent.nocorpse));
    waitframe();
  }
}

function function_96afd00ee03dbfe1(agent, requestid, data) {
  agent endon(#"death");

  while(isDefined(agent)) {
    if(agent utility::ent_flag("<dev string:x7a9>")) {
      print3d(agent.origin + (0, 0, 80), "<dev string:x7b0>" + agent.team);
    } else {
      print3d(agent.origin + (0, 0, 80), "<dev string:x7bf>" + agent.team);
    }

    waitframe();
  }
}

function function_20e8be1de4cdc304() {
  level thread function_d7d93537a638e68f("flag_tunnels_solitary_complete", 1, 1, 1);
  level thread function_e13000c77dbe515("flag_tunnels_elevator_descend_end");
  level thread function_d7d93537a638e68f("flag_cabin_barrage_check_on_alex_start", 1, 1, 1);
  level thread function_e13000c77dbe515("flag_cabin_barrage_flood_complete");
  level thread function_d7d93537a638e68f("flag_trig_prison_minecarts_player_entered", 1, 1, 1);
  level thread function_e13000c77dbe515("flag_prison_finalpush_outro_vo_end");
}

function function_d7d93537a638e68f(flag_name, index = 1, var_cb34c97f4beb7f2f = 1, var_ad30c944bbd232d7 = 1, delay) {
  if(isDefined(flag_name)) {
    level utility::flag_wait(flag_name);
  }

  if(isDefined(delay)) {
    wait delay;
  }

  level thread ob_story_mission_utils::function_ecbb860d6714e9f3(index, var_cb34c97f4beb7f2f, var_ad30c944bbd232d7);
}

function function_e13000c77dbe515(flag_name) {
  level utility::flag_wait(flag_name);
  level thread ob_story_mission_utils::function_ecbb860d6714e9f3(0, 1, 1);
}

function function_539f246069fd0fa(var_de1b40e960fbeba0, key = #targetname) {
  level utility::flag_wait("scriptables_ready");
  var_bc6fa27befd14d8f = getEntArray(var_de1b40e960fbeba0, key);

  foreach(FF in var_bc6fa27befd14d8f) {
    FF thread function_d2deadcab5418b58(1, 1);
  }

  var_b2d1d4fb8bbbac95 = getEntArray("nm_shield_part", "script_noteworthy");

  foreach(part in var_b2d1d4fb8bbbac95) {
    part delete();
  }
}

function function_738bc80c3f55c970(var_de1b40e960fbeba0, key = #targetname) {
  level utility::flag_wait("scriptables_ready");

  if(!level.var_ad5a2bd25598da74) {
    scriptable::scriptable_addnotifycallback("force_field_death", &function_84cd530c034b3adb);
    level.var_ad5a2bd25598da74 = 1;
  }

  var_bc6fa27befd14d8f = getEntArray(var_de1b40e960fbeba0, key);

  foreach(FF in var_bc6fa27befd14d8f) {
    FF thread function_cbc719669d04d96();
  }
}

function function_167016d5d5b8a44c() {
  FF = self;
  FF hide(1);
  FF notsolid();

  if(FF.inited) {
    return;
  }

  FF.var_51d890fe4a0d83c9 = getscriptablearray(FF.target, #targetname);
  isdestroyed = 0;

  if(isDefined(FF.var_51d890fe4a0d83c9)) {
    foreach(scriptable in FF.var_51d890fe4a0d83c9) {
      if(scriptable.script_noteworthy == "power_supply") {
        FF.power_supply = scriptable;

        if(!isDefined(scriptable.FF)) {
          scriptable.FF = [];
        }

        isdestroyed = scriptable getscriptablepartstate("force_field_power_supply", 1) == "destroyed";
        scriptable.FF[scriptable.FF.size] = FF;
      }
    }
  }

  if(isDefined(FF.script_linkto)) {
    FF.var_7c4a63493e09272c = FF utility::function_e1bb0bf82dab729e();

    if(isDefined(FF.var_7c4a63493e09272c[0])) {
      FF.var_2e77759b696d866c = FF.var_7c4a63493e09272c[0];
    }
  }

  FF.targetents = getEntArray(FF.target, "targetname");

  if(isDefined(FF.targetents)) {
    foreach(ent in FF.targetents) {
      if(ent.script_noteworthy == "power_cable") {
        FF.power_cable = ent;

        if(!isDefined(FF.power_supply.power_cable)) {
          tokens = strtok(ent.model, "::");

          if(isDefined(tokens[1])) {
            ent.var_c2abe5517437b6d = tokens[1];
          }

          FF.power_supply.power_cable = ent;
        }
      }
    }
  }

  if(isdestroyed) {
    FF.inited = 1;
    FF function_d2deadcab5418b58();
    return;
  }

  FF.targetstructs = utility::getStructArray(FF.target, "targetname");

  if(isDefined(FF.targetstructs)) {
    foreach(struct in FF.targetstructs) {
      if(struct.script_noteworthy == "interact") {
        FF.interact_struct = struct;

        if(!isDefined(struct.FF)) {
          struct.FF = [];
        }

        struct.FF[struct.FF.size] = FF;

        if(!isDefined(struct.interact.FF)) {
          struct.interact.FF = [];
        }

        struct.interact.FF[struct.interact.FF.size] = FF;
        FF.interact = struct.interact;
      }
    }
  }

  FF.inited = 1;
}

function function_cbc719669d04d96() {
  FF = self;
  FF function_167016d5d5b8a44c();

  if(isDefined(FF.on)) {
    return;
  }

  if(isDefined(FF.var_51d890fe4a0d83c9)) {
    foreach(scriptable in FF.var_51d890fe4a0d83c9) {
      if(scriptable.script_noteworthy == "power_supply") {
        if(scriptable getscriptablepartstate("force_field_power_supply", 1) == "destroyed") {
          return;
        }
      }
    }
  }

  FF show();
  FF solid();
  FF.var_2e77759b696d866c setscriptablepartstate("main", "startup");
  var_7e3993c4ec572b61 = getEnt(FF.script_parameters, #script_noteworthy);

  if(isDefined(FF.script_fxid)) {
    utility::exploder(FF.script_fxid);
  }

  if(!isDefined(FF.audio_loop)) {
    FF.audio_loop = snd::play("amb_force_field_lp", FF.origin);
    snd::play("amb_force_field_switch_on", FF.origin);
  }

  FF.on = 1;
}

function function_d2deadcab5418b58(var_51927a6c9c538486, var_6d5a5fa8bcc535ea = 0) {
  FF = self;
  FF function_167016d5d5b8a44c();

  if(var_6d5a5fa8bcc535ea) {
    FF.power_supply setscriptablepartstate("force_field_power_supply", "off");
  }

  FF notsolid();
  FF hide(1);

  if(var_51927a6c9c538486) {
    FF.var_2e77759b696d866c setscriptablepartstate("main", "off");
  } else {
    FF.var_2e77759b696d866c setscriptablepartstate("main", "shut down");
  }

  if(isDefined(FF.script_fxid)) {
    utility::stop_exploder(FF.script_fxid);
  }

  if(isDefined(FF.audio_loop)) {
    snd::stop(FF.audio_loop);
    FF.audio_loop = undefined;
    snd::play("amb_force_field_switch_off", FF.origin);
  }

  if(!var_51927a6c9c538486) {
    if(isDefined(FF.script_flag_set)) {
      level utility::flag_set(FF.script_flag_set);
    }
  }

  FF.on = undefined;
}

function function_84cd530c034b3adb(instance, note, param, var_64ffacba090c91be) {
  if(isDefined(instance.entity.FF)) {
    foreach(FF in instance.entity.FF) {
      if(isDefined(FF.interact)) {
        FF.interact delete();
      }

      FF function_d2deadcab5418b58();
    }
  }
}