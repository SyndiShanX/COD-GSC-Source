/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_141bfaec85682a58.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3d4b3584d0660f20;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_b6e1b91bd537d5b;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\hints;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_c6771d95cd4ff4de;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_fb46870598a7e13f", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_JUNGLE_INTRO";
  activity_common::registeractivitytype("OB_LEO_JUNGLE_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_INTRO", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_JUNGLE_INTRO");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_8564a567010cf0bd();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.request_ids = [];
  activity_instance thread function_f321c110d6975f76();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {
  activity_instance = self;
}

function function_8564a567010cf0bd() {}

function function_f321c110d6975f76() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_jungle_intro_weapon", "jungle_mansion_complete", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_jungle_intro_equipment", "jungle_mansion_complete", 1);
  utility::exploder("leo_nic_rocks_falling");
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 3, undefined, level.players, undefined, undefined, 1);
  level thread namespace_4fae4dbdcfe7db94::function_46c7dd890b4e2bbb();
  level thread namespace_4fae4dbdcfe7db94::function_3c8a17513e90ef86();
  thread namespace_9ecaa3f24c4e395f::function_5bd091dd6159ca17();

  foreach(player in level.players) {
    player thread function_e6b075450cd7819d();
  }

  thread function_a26311e723c8876a();
  thread function_ea05c1f97d182453();
  thread namespace_9ecaa3f24c4e395f::function_4bce3beb25d647f9("jungle_menendez_taunt_1", "jungle_intro_vo_complete");
  level utility::flag_wait("flag_jungle_intro_complete");
  activity_instance_common::endactivity(self, 1);
}

function function_e6b075450cd7819d() {
  var_41d3d405fb309263 = getEnt("trig_ability_case_tutorial", "targetname");
  var_816926b4b2d4b31d = [];

  while(true) {
    var_41d3d405fb309263 waittill(#"trigger", var_b075bf5fecbc413);

    if(var_816926b4b2d4b31d[var_b075bf5fecbc413 getentitynumber()] || isautopilot(var_b075bf5fecbc413)) {
      continue;
    }

    var_816926b4b2d4b31d[var_b075bf5fecbc413 getentitynumber()] = 1;
    var_b075bf5fecbc413 utility::callsharedfunc(#"hint", #"add_wait", "ability_crate_hint", undefined, undefined, "hint_close_anim_complete", undefined, undefined, 0, ["HintDisplay", "DialogueSpeaker", "SkillSelect"]);
  }
}

function function_a26311e723c8876a() {
  struct = utility::getStruct("jungle_intro_ability_case_struct", "targetname");

  if(isDefined(struct)) {
    struct.tag_origin = utility::function_1808878d1c511ce8(struct.origin, struct.angles);
    namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_mega_jump", undefined, #"tactical");

    foreach(player in level.players) {
      player thread function_ce54b9e6dbc1a7c2(struct);
    }

    return;
  }

  foreach(player in level.players) {
    player thread ob_story_mission_utils::function_a1cd17816bae5f6();
  }

  foreach(player in level.players) {
    player thread function_7b8e95b2b01b827f();
  }
}

function function_ce54b9e6dbc1a7c2(struct) {
  self endon(#"disconnect");
  thread hints::function_ccd82ecebe5d387e(struct.tag_origin, "jungle_intro_mega_jump_waypoint", undefined, undefined, undefined, 0, undefined, undefined, "player_used_ability_case");
  thread function_5f96489e055043eb();
  function_20ce7f5956f0ad56();
  level utility::flag_set("flag_jungle_intro_player_has_ability");
  thread ob_story_mission_utils::function_f7d0042d74a8305e();
  thread function_7b8e95b2b01b827f();
}

function function_5f96489e055043eb() {
  level utility::flag_wait("flag_jungle_village_combat_start");
  self notify(#"player_used_ability_case");
}

function function_13fe58d8c957fd25() {
  self endon(#"death_or_disconnect");
  trig = getEnt("jungle_intro_mega_jump_hint_3", "targetname");

  while(true) {
    trig waittill(#"trigger", player);

    if(self == player) {
      self notify(#"hash_17468ca0327c5fd5");
      return;
    }

    waitframe();
  }
}

function function_bb456f17c35792c0() {
  player = self;
  return player utility::ent_flag("player_equipped_mega_jump");
}

function function_20ce7f5956f0ad56() {
  self endon(#"death_or_disconnect");
  self waittill(#"hash_c4b3f6231bd9326d", ref, slot);

  if(ref == "equip_super_mega_jump") {
    utility::ent_flag_set("player_equipped_mega_jump");
  }
}

function function_7b8e95b2b01b827f() {
  self endon(#"death_or_disconnect");
  player = self;
  wait 4;
  player thread function_7df6d94cf7a37415();
  player hints::function_877f39954b831832("leo_mega_jump_hint", &"sat_ob_story_missions/leo_mega_jump_hint", undefined, &function_44a6562572712d1e);
  trig = getEnt("jungle_intro_mega_jump_hint_2", "targetname");

  if(isDefined(trig)) {
    trig waittill(#"trigger", player);
    player hints::function_877f39954b831832("leo_mega_jump_hint_2", &"sat_ob_story_missions/leo_mega_jump_hint_2", 10);
  }

  trig = getEnt("jungle_intro_mega_jump_hint_3", "targetname");

  if(isDefined(trig)) {
    trig waittill(#"trigger", player);
    player notify(#"hash_96796cdf694143ac");
    player hints::function_877f39954b831832("leo_mega_jump_hint_3", &"sat_ob_story_missions/leo_mega_jump_hint_3", 10);
  }
}

function function_44a6562572712d1e() {
  player = self;
  return player utility::ent_flag("player_used_mega_jump");
}

function function_7df6d94cf7a37415() {
  self endon(#"death_or_disconnect");
  self notifyonplayercommand("mega_jump", "+smoke");
  self waittill(#"mega_jump");
  utility::ent_flag_set("player_used_mega_jump");
  self notifyonplayercommandremove("mega_jump", "+smoke");
}

function function_ea05c1f97d182453() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level utility::flag_wait("jungle_intro_vo_complete");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_4194f104fb0af16c");
  struct = utility::getStruct("jungle_intro_obj_marker_end", "targetname");
  self.var_8029d4363972e15 = ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin, undefined, undefined, "sat_ob_objectivemarker_storymissionmain");
}