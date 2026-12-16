/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7017690291f0d39c.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1d517e4b72132535;
#using script_202e04c9289e7ba8;
#using script_2327814f79a82228;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\agents\agent_utils.gsc;
#using script_636bd827a012af12;
#using script_72c560c01b74f3db;
#using script_b15152321286ea3;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn_audio;

#namespace namespace_f573006e36c70d1d;

function private autoexec __init__system__() {
  system::register(#"hash_a7cf093451b45f4e", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_CAPRICORN_HIJACK_VIP";
  activity_common::registeractivitytype("OB_CAPRICORN_HIJACK_VIP", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK_VIP", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK_VIP", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK_VIP", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_CAPRICORN_HIJACK_VIP");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  mp_sat_ob_capricorn::function_b235c904b2fb0fc2("hijacked");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start();
  }

  level.stealth.head_shot_dist = 64;
  level.default_goalradius = 20;

  if(!utility::flag("flag_hijack_hatch_moving")) {
    namespace_4777a3a658cd16d9::function_cae930a2ff198ee(1);
  }

  if(!isDefined(level.var_6e3f69e7a9cbc97)) {
    level.var_6e3f69e7a9cbc97 = [];
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance main();
  activity_instance_common::endactivity(activity_instance, 1);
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

function start() {
  activity_instance = self;
  namespace_94dcf7afcbce50b9::function_6000b34e76e11764();
}

function main() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  thread function_6af3deacfe587eb1();
  thread namespace_b2ac20120137938a::function_ed3ccaf93d404bfd();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_HIJACK_HATCH");
  var_a49c101edca9ddf2 = utility::getStruct("sat_scene_cin_hijacked_vip");
  var_a49c101edca9ddf2 scene::pre_stream(undefined, undefined, -1);
  var_a49c101edca9ddf2 scene::init();
  var_54a3637c62442684 = level.players.size < 3 ? "ai_hijack_below_deck" : "ai_hijack_below_deck_3p";
  level.var_fbe9f417a730b6f7 = ai_spawn_director::array_spawn_targetname(var_54a3637c62442684);
  thread function_de1d0803493d6854(level.var_fbe9f417a730b6f7);
  level.var_297a341fa6645a98 = function_46f9072493651dc9(level.var_6e3f69e7a9cbc97);
  level.var_297a341fa6645a98 = arraycombine(level.var_297a341fa6645a98, level.var_fbe9f417a730b6f7);
  thread namespace_4777a3a658cd16d9::function_1854b09f9fdae7f0(level.var_297a341fa6645a98);
  thread namespace_4777a3a658cd16d9::function_430b7bd10dd96198(level.var_297a341fa6645a98, "encounter_hijack_below_sp_style");
  var_cc9dbb3fbaaec44e = utility::getStruct("OB_CAPRICORN_HIJACK_VIP_INTERACT");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_hijack_vip_door", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "vip_door_reached", undefined, undefined, 0, 1, 0, 0, 1, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_vip_door_opened", "capricorn_hijack_vip_door");
  interact = interaction::register_interact(var_cc9dbb3fbaaec44e.origin, 64, &function_947b2457aa19a3c1, &"sat_ob_story_missions_capricorn/ob_capricorn_hijack_vip_interact_title");
  interact setCursorHint("HINT_BUTTON");
  thread function_f366cb5d2387d574();
  thread function_475d1e241307627();
  level utility::flag_wait("flag_vo_hijacked_below_deck_callout");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_HIJACK_VIP");
  interact waittill(#"hash_7ca9643045420a95", player);
  interact delete();
  level utility::flag_set("flag_vip_door_opened");

  if(level.Capricorn.var_5a4cc1c983294d5) {
    coop::function_806fae511d5f0af8("sat_wc_capricorn_stealth");
  }

  Initiator = spawnStruct();
  Initiator.origin = (2931.2, -6363.1, 697);
  options = spawnStruct();
  options.var_cf3cd026b466658c = "player_regroup_vip_complete";
  options.Initiator = Initiator;
  options.var_f30dcea9829795ca = 1;
  options.var_227ead15d2892709 = 1;
  options.triggerradius = 500;
  thread coop::function_164d95b45992525(options);
  level utility::flag_wait("player_regroup_vip_complete");
  function_a9e0ea346dfd7720();
  thread namespace_4777a3a658cd16d9::function_cae930a2ff198ee(0);
  level.stealth.head_shot_dist = 8;
  ob_story_mission_utils::function_f20a9fe6c594f5b3(1);

  foreach(player in level.players) {
    player thread coop::player_fade_with_shader(1, 0.3);
  }

  wait 0.3;
  thread function_b92bd8544cbfa311();
  namespace_76de21d55cf80789::function_ef590f5a067bcaf5();
  function_6918b9ff1f3634dc(var_cc9dbb3fbaaec44e.origin);
  level thread function_89e0f08352209dd7();
  function_3016c03d17f0e3ea();
  thread namespace_ffc2a71e3b519b58::function_959c14409cd93823("cin_op_cap_vip");
  childthread function_99a8deac2d77bbad();
  var_a49c101edca9ddf2 scene::play();
  level notify(#"hash_b29d9f05517f40bc");
  ob_story_mission_utils::function_f20a9fe6c594f5b3(0);

  if(level.var_e19cd2015fc229d1 && level.players[0]) {
    level.players[0] function_277146ff1489921c();
    mp_sat_ob_capricorn::function_4fb7fff71f7b9c03();
  }

  ob_story_mission_utils::function_2686bb512b355040("OB_CAPRICORN_HIJACK_BOSS");
  thread function_63983dcb7f0cee33();
}

function private function_277146ff1489921c() {
  self endon(#"death_or_disconnect");
  utility::ent_flag_wait_or_timeout("player_additional_stream_pos_waiting", 3);
}

function function_99a8deac2d77bbad() {
  level endon(#"hash_b29d9f05517f40bc");
  level.var_e19cd2015fc229d1 = 0;
  level waittill(#"scene_skip_fade_start");
  level.var_e19cd2015fc229d1 = 1;
}

function function_de1d0803493d6854(agents) {
  level endon(#"game_ended");
  level endon(#"flag_vip_door_opened");

  for(var_c112b48cf84bf865 = function_46f9072493651dc9(agents); true; var_c112b48cf84bf865 = function_46f9072493651dc9(agents)) {
    if(var_c112b48cf84bf865.size == 0) {
      level utility::flag_set("vo_lower_deck_agents_eliminated");
      return;
    }

    wait 2;
  }
}

function private function_6af3deacfe587eb1() {
  self endon(#"instance_destroyed");
  level utility::flag_wait("flag_vo_hijacked_below_deck_callout_done");

  foreach(player in level.players) {
    hint_string = player usinggamepad() ? &"sat_ob_story_missions_capricorn/ob_capricorn_active_camo_hint" : &"sat_ob_story_missions_capricorn/ob_capricorn_active_camo_hint_kbm";
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_active_camo", hint_string, 10);
  }
}

function function_89e0f08352209dd7() {
  level endon(#"hash_8f06a3938d8d7959");

  foreach(player in level.players) {
    player thread coop::player_fade_with_shader(1, 0);
  }

  foreach(player in level.players) {
    player thread coop::player_fade_with_shader(0, 0.3);
  }

  level waittill(#"sat_scene_cin_hijacked_vip_fade_to_black");

  foreach(player in level.players) {
    player thread coop::player_fade_with_shader(1, 0.5);
  }
}

function function_63983dcb7f0cee33() {
  level notify(#"hash_8f06a3938d8d7959");

  foreach(player in level.players) {
    player thread coop::player_fade_with_shader(0, 1);
  }
}

function function_3016c03d17f0e3ea() {
  doors = getEntArray("OB_CAPRICORN_VIP_ROOM_DOOR", "targetname");

  foreach(door in doors) {
    door delete();
  }
}

function function_6918b9ff1f3634dc(origin) {
  scriptables = getscriptablearrayinradius(undefined, undefined, origin, 2500);
  var_56386c49237ad032 = getentitylessscriptablearray(undefined, undefined, origin, 1000);
  scriptables = arraycombine(scriptables, var_56386c49237ad032);

  foreach(loot in scriptables) {
    if(loot getscriptableisloot()) {
      utility::callsharedfunc(#"game", #"hash_46d169cc2f231f1b", loot);
      continue;
    }

    if(loot.isequipment) {
      loot delete();
    }
  }

  removeallcorpses();
}

function private function_947b2457aa19a3c1(player) {
  self notify(#"hash_7ca9643045420a95", player);
}

function private player_setup(player) {
  activity_instance = self;
  utility::callsharedfunc(#"gametype", #"hash_b64530c1428fda8", player);
}

function function_a9e0ea346dfd7720() {
  utility::kill_exploder("firework");
}

function function_b92bd8544cbfa311() {
  level callback::remove(#"on_ai_killed", &namespace_b2ac20120137938a::function_7a1349e4446a1b89);

  if(level.var_6e3f69e7a9cbc97) {
    foreach(agent in level.var_6e3f69e7a9cbc97) {
      agent agent_utils::despawnagent();
    }
  }

  if(level.var_fbe9f417a730b6f7) {
    foreach(agent in level.var_fbe9f417a730b6f7) {
      agent agent_utils::despawnagent();
    }
  }

  level notify(#"hash_ce1beab8d583d077");
}

function function_475d1e241307627() {
  var_9e6df2220ab18644 = 0;

  while(!var_9e6df2220ab18644) {
    var_a050c4d9af5cd131 = 1;

    foreach(player in level.players) {
      if(!isalive(player) || !isDefined(player.stealth)) {
        continue;
      }

      if(getstealthmaxthreat(player) >= 1) {
        break;
      }

      var_9e6df2220ab18644 = 1;
    }

    waitframe();
  }

  threat_sight::threat_sight_set_enabled(1);
}

function function_f366cb5d2387d574() {
  self notify(#"hash_eb1b32e9f59d452d");
  self endon(#"hash_eb1b32e9f59d452d");
  level endon(#"hash_ce1beab8d583d077");
  level waittill(#"hijack_stealth_lost");
  var_3167942be6b7f3ac = function_87d6a87907cb5f7("sight");
  function_7926d25768d660e3("sight", 1);
  level waittill(#"flag_vip_door_opened");
  function_7926d25768d660e3("sight", var_3167942be6b7f3ac);
}