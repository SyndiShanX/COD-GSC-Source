/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2327814f79a82228.gsc
**********************************************/

#using script_169d47bdecd29782;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1d517e4b72132535;
#using script_202e04c9289e7ba8;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_636bd827a012af12;
#using script_72c560c01b74f3db;
#using script_b15152321286ea3;
#using script_cb233a7d6343014;
#using scripts\anim\utility_common;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\chyron;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn_audio;
#using scripts\mp\operator;

#namespace namespace_4777a3a658cd16d9;

function private autoexec __init__system__() {
  system::register(#"hash_c0f1b8d3250b3256", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_CAPRICORN_HIJACK";
  activity_common::registeractivitytype("OB_CAPRICORN_HIJACK", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_CAPRICORN_HIJACK");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  mp_sat_ob_capricorn::function_b235c904b2fb0fc2("hijacked");
  thread ob_story_mission_utils::function_74568e1a469e1eba("p1_activity_hijacked_weapons", "hijack_staged_gear_clean_up", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("p1_activity_hijacked_equipment", "hijack_staged_gear_clean_up", 1);

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start();
  }

  var_43196519179db1b4 = getnoentvolumearray("capricorn_hijacked_collision_oob_trigger", #targetname);

  if(isDefined(var_43196519179db1b4)) {
    activity_instance.var_9d944daedbacb3fd = getEnt("capricorn_hijacked_collision_oob", #targetname);

    if(isDefined(activity_instance.var_9d944daedbacb3fd)) {
      activity_instance thread function_420aebb7dddb9d97(var_43196519179db1b4[0], activity_instance.var_9d944daedbacb3fd);
    }
  }

  level.stealth.head_shot_dist = 64;
  level.default_goalradius = 20;
  function_f0b3fabf4e8634e2();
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
}

function main() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  namespace_94dcf7afcbce50b9::function_6000b34e76e11764();
  utility::flag_wait("squad_play_begin");

  foreach(player in level.players) {
    player utility::function_3097ce0f6896559b("capricorn_hijack");
  }

  chyron::function_d41002779543c80e();
  thread function_d8ade03e7166f728();
  level.Capricorn.var_5a4cc1c983294d5 = 1;
  thread function_1854b09f9fdae7f0(level.var_6e3f69e7a9cbc97);
  stealth_manager::set_stealth_bundle("sat_stealth_ob_sm_capricorn");
  activity_instance function_d4c388ea68a033ed();
}

function private function_d4c388ea68a033ed() {
  thread function_6af3deacfe587eb1();
  var_54a3637c62442684 = level.is_squad_size_small ? "ai_hijack_above_deck" : "ai_hijack_above_deck_3p";
  level.var_6e3f69e7a9cbc97 = ai_spawn_director::array_spawn_targetname(var_54a3637c62442684);
  thread function_430b7bd10dd96198(level.var_6e3f69e7a9cbc97, "encounter_hijack_deck_sp_style_whole");
  thread function_ecea4a0e2838ca7b(level.var_6e3f69e7a9cbc97);
  thread namespace_ffc2a71e3b519b58::function_b259141b5aa7eeee();
  thread function_a2e17af9e656441e();
  thread function_bd4b3434ca8b324d();
  level utility::flag_wait("flag_hijack_hatch_opened");
}

function private function_bd4b3434ca8b324d() {
  level endon(#"hijack_stealth_lost");
  function_c192141687d174b6();
  function_41ac942ce2450a62();
  function_d00da5d05eac9987();
}

function private function_c192141687d174b6() {
  level endon(#"hijack_stealth_lost");
  thread namespace_b2ac20120137938a::function_54aedada81a53a9e();
  namespace_76de21d55cf80789::function_79c1b913ce172ac5(self, "hijack_encounter_trigger_combat", undefined, &namespace_76de21d55cf80789::function_952687d67d74fdef);
  namespace_76de21d55cf80789::function_79c1b913ce172ac5(self, "hijack_encounter_trigger_non_combat", undefined, undefined, undefined, 1);
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_HIJACK_SEARCH");
  level utility::flag_wait("office_lower_level_vo_done");
  level utility::flag_set("phase_search_for_fukasawa_done");
}

function private function_41ac942ce2450a62() {
  level endon(#"hijack_stealth_lost");
  level utility::flag_wait("phase_search_for_fukasawa_done");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_HIJACK_HATCH");

  foreach(player in level.players) {
    player childthread function_9983386482f44330();
  }

  childthread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_hijack_hatch_room", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "hatch_waypoint_reached", "player_hatch_waypoint_reached", undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  thread function_64596a03afb0354b();
  thread namespace_b2ac20120137938a::function_1c1517482ac28436();
  level waittill(#"hash_82f8af73af71fd08");
  level utility::flag_set("phase_access_lower_deck_done");
}

function private function_9983386482f44330() {
  level endon(#"hatch_waypoint_reached");
  self waittill(#"player_hatch_waypoint_reached");
  level thread mp_sat_ob_capricorn::cancel_waypoint_objective_handler("capricorn_hijack_hatch_room");
  level notify(#"hash_82f8af73af71fd08");
}

function function_64596a03afb0354b() {
  level endon(#"phase_access_lower_deck_done");
  level waittill(#"hijack_stealth_lost");
  level thread mp_sat_ob_capricorn::cancel_waypoint_objective_handler("capricorn_hijack_hatch_room");
}

function private function_d00da5d05eac9987() {
  level endon(#"hijack_stealth_lost");
  level utility::flag_wait("phase_access_lower_deck_done");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_HIJACK_HATCH");
  var_540d5ab4ed5ae513 = utility::getStruct("OB_CAPRICORN_HIJACK_VIP_HATCH_INTERACT");
  childthread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_hijack_hatch", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "hatch_interact_reached", undefined, undefined, 1, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  var_540d5ab4ed5ae513 = interaction::register_interact(var_540d5ab4ed5ae513.origin, 64, &function_2dfcf43aa6b1ee9c, &"sat_ob_story_missions_capricorn/ob_capricorn_hijack_vip_hatch_interact_title");
  var_540d5ab4ed5ae513 setCursorHint("HINT_BUTTON");
  thread function_8c36dd6a83decb44(var_540d5ab4ed5ae513);
  var_540d5ab4ed5ae513 waittill(#"hash_4365c731f24266e");
  level utility::flag_set("flag_hijack_hatch_used");
  namespace_ffc2a71e3b519b58::function_fd50fb5f7c965eb(var_540d5ab4ed5ae513.origin);
  level thread mp_sat_ob_capricorn::cancel_waypoint_objective_handler("capricorn_hijack_hatch");

  if(var_540d5ab4ed5ae513) {
    var_540d5ab4ed5ae513 delete();
  }

  level utility::flag_set("flag_hijack_hatch_opened");
}

function function_8c36dd6a83decb44(var_540d5ab4ed5ae513) {
  level endon(#"flag_hijack_hatch_opened");
  level waittill(#"hijack_stealth_lost");
  level thread mp_sat_ob_capricorn::cancel_waypoint_objective_handler("capricorn_hijack_hatch");

  if(var_540d5ab4ed5ae513) {
    var_540d5ab4ed5ae513 delete();
  }
}

function private function_a2e17af9e656441e() {
  self notify(#"hash_22ffe378f7473a69");
  self endon(#"hash_22ffe378f7473a69");
  level endon(#"flag_hijack_hatch_opened");
  level waittill(#"hijack_stealth_lost");
  function_bcd1605a69874d35();

  if(!level utility::flag("phase_search_for_fukasawa_done")) {
    function_c192141687d174b6();
  }

  if(!level utility::flag("phase_access_lower_deck_done")) {
    function_41ac942ce2450a62();
  }

  function_d00da5d05eac9987();
}

function function_bcd1605a69874d35() {
  iprintlnbold("<dev string:x24>");

  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_HIJACK_CLEAR_DECK");
  var_3167942be6b7f3ac = function_87d6a87907cb5f7("sight");
  function_7926d25768d660e3("sight", 1);
  ais = getaiunittypearray("bad_guys", "all");
  arraysort(ais, undefined, &function_8055e3616007a57d, 1);

  iprintlnbold("<dev string:x4c>");

  var_80af234d6dc2eee4 = getEnt("encounter_hijack_deck_sp_style_whole", #targetname);

  foreach(agent in ais) {
    if(!isalive(agent)) {
      continue;
    }

    if(!agent getgoalentity()) {
      agent setgoalvolumeauto(var_80af234d6dc2eee4);
    }

    agent function_630eac6fd6900a61("sat_ob_sm_capricorn_hijack", 1);
    agent thread function_372b5e6894ad8b83(1);
    wait 2;
  }

  level thread function_55485011a42b0048();
  level thread function_8e16af215cf33dcb();
  level utility::flag_wait("flag_hijack_no_agents_remain");
  function_7926d25768d660e3("sight", var_3167942be6b7f3ac);
  level utility::flag_set("flag_hijack_deck_cleared");
  level utility::flag_wait("hijack_vo_stealth_regained_done");
}

function private function_55485011a42b0048() {
  self notify(#"hash_19ab79686f9e584e");
  self endon(#"hash_19ab79686f9e584e");
  level endon(#"game_ended");

  while(getaicount("bad_guys", "all") > 0) {
    waitframe();
  }

  level utility::flag_set("flag_hijack_no_agents_remain");
}

function private function_8e16af215cf33dcb() {
  self notify(#"hash_202aa0ecd9c75a29");
  self endon(#"hash_202aa0ecd9c75a29");
  level endon(#"game_ended");

  if(level utility::flag("flag_hijack_no_agents_remain")) {
    return;
  }

  level endon(#"flag_hijack_no_agents_remain");
  var_9c60ec6f0566695d = getdvarint(@ "hash_b9397f88ababeb07", 2);

  for(var_65bdf92ba0d81efe = getaiunittypearray("bad_guys", "all"); var_65bdf92ba0d81efe.size > 0; var_65bdf92ba0d81efe = function_46f9072493651dc9(var_65bdf92ba0d81efe)) {
    iprintlnbold("<dev string:x83>");

    foreach(agent in var_65bdf92ba0d81efe) {
      if(isalive(agent)) {
        var_da70eaab8c150c82 = agent.enemy && agent isincombat();

        if(var_65bdf92ba0d81efe.size < var_9c60ec6f0566695d) {
          agent function_372b5e6894ad8b83(1, 200);
        } else if(agent.goalradius > 1200) {
          agent function_372b5e6894ad8b83(!var_da70eaab8c150c82, 1200);
        } else {
          agent function_372b5e6894ad8b83(!var_da70eaab8c150c82, max(agent.goalradius - 20, 600));
        }

        wait 2;
      }
    }
  }
}

function private function_f06704d000c94229() {
  closest_player = undefined;
  closest_distance = -1;

  foreach(player in level.players) {
    if(!isalive(player) || player.sessionstate != "playing") {
      continue;
    }

    var_955a679f57c867b3 = distancesquared(self.origin, player.origin);

    if(!isDefined(closest_player) || var_955a679f57c867b3 < closest_distance) {
      closest_player = player;
      closest_distance = var_955a679f57c867b3;
    }
  }

  return closest_player;
}

function private function_372b5e6894ad8b83(aggressive, goalradius) {
  self endon(#"death");
  closest_player = function_f06704d000c94229();

  if(closest_player) {
    self.goalradius = goalradius ?? distance(self.origin, closest_player.origin);

    if(aggressive) {
      self getenemyinfo(closest_player);

      if(self.stealth) {
        self setstealthstate("combat");
      }
    }

    if(self.subclass == "ob_shielded") {
      self setgoalpos(closest_player.origin);
      return;
    }

    if(self getgoalentity() != closest_player) {
      self setgoalentity(closest_player, 1000);
    }
  }
}

function private function_8055e3616007a57d(var_e06081928b07ab43, var_e06082928b07ad76) {
  var_24342a39fffb31b = var_e06081928b07ab43 function_f06704d000c94229();
  var_24343a39fffb54e = var_e06082928b07ad76 function_f06704d000c94229();

  if(!var_24342a39fffb31b || !var_24343a39fffb54e) {
    return false;
  }

  return distancesquared(var_e06081928b07ab43.origin, var_24342a39fffb31b.origin) < distancesquared(var_e06082928b07ad76.origin, var_24343a39fffb54e.origin);
}

function private function_6af3deacfe587eb1() {
  self endon(#"instance_destroyed");
  level utility::flag_wait("active_camo_vo_done");

  foreach(player in level.players) {
    hint_string = player usinggamepad() ? &"sat_ob_story_missions_capricorn/ob_capricorn_active_camo_hint" : &"sat_ob_story_missions_capricorn/ob_capricorn_active_camo_hint_kbm";
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_active_camo", hint_string, 10);
  }
}

function function_ecea4a0e2838ca7b(agents) {
  level endon(#"game_ended");
  level endon(#"flag_hijack_hatch_opened");

  for(var_c112b48cf84bf865 = function_46f9072493651dc9(agents); true; var_c112b48cf84bf865 = function_46f9072493651dc9(agents)) {
    if(var_c112b48cf84bf865.size == 0) {
      level utility::flag_set("vo_stealth_agents_eliminated");
      return;
    }

    wait 2;
  }
}

function private player_setup(player) {
  activity_instance = self;

  if(isDefined(activity_instance.var_9d944daedbacb3fd)) {
    activity_instance.var_9d944daedbacb3fd hidefromplayer(player, 1);
  }

  utility::callsharedfunc(#"gametype", #"hash_b64530c1428fda8", player);
  function_8ae646dfd1e4aa81();
}

function private function_8ae646dfd1e4aa81() {
  var_a2684dedbb3accf6 = [];

  foreach(player in level.players) {
    var_c94fe7a52bb293af = player function_66df206dec9fe1ae();
    models = operator::function_fb2ad6ca3c6b708d(var_c94fe7a52bb293af);
    var_a2684dedbb3accf6 = arraycombine(var_a2684dedbb3accf6, models);
  }

  if(var_a2684dedbb3accf6.size > 0) {
    foreach(player in level.players) {
      player thread utility::player_prestream_assets("capricorn_hijack", "model", var_a2684dedbb3accf6, undefined, -1);
    }
  }
}

function private function_420aebb7dddb9d97(trigger, var_710013f653649f8a) {
  self endon(#"instance_destroyed");
  trigger endon(#"delete");
  var_402968d13fbd9b0e = [];

  while(true) {
    trigger waittill(#"trigger", player);
    player_number = player getentitynumber();

    if(!var_402968d13fbd9b0e[player_number]) {
      var_402968d13fbd9b0e[player_number] = 1;
      var_710013f653649f8a showtoplayer(player);
    }
  }
}

function function_430b7bd10dd96198(agentarray, var_fdf4e2a8efe68eef) {
  if(!level callback::exists(#"on_ai_killed", &namespace_b2ac20120137938a::function_7a1349e4446a1b89)) {
    level callback::add(#"on_ai_killed", &namespace_b2ac20120137938a::function_7a1349e4446a1b89);
  }

  foreach(agent in agentarray) {
    agent function_630eac6fd6900a61("sat_ob_sm_capricorn_hijack_stealth", 1);
    agent.goalradius = 20;
    agent aisettargetspeed(56);
    var_4fd0476f6ba5b2c2 = var_fdf4e2a8efe68eef;

    if(var_fdf4e2a8efe68eef == "encounter_hijack_deck_sp_style_whole" && agent.script_noteworthy) {
      var_4fd0476f6ba5b2c2 = agent.script_noteworthy == "front" ? "encounter_hijack_deck_sp_style_front" : "encounter_hijack_deck_sp_style_back";
    }

    goal = getEnt(var_4fd0476f6ba5b2c2, #targetname);

    if(goal) {
      agent setgoalvolumeauto(goal);
    }

    thread function_1ef9cc6c10a833eb(agent);
    thread function_21270bb60f9b92a2(agent, agentarray);
  }
}

function private function_efe6625a71431c35(var_1c613db2a7bc0a43) {
  self endon(var_1c613db2a7bc0a43);
  self endon(#"stealth_combat");
  self endon(#"startCombatRush");

  while(true) {
    print3d(self.origin + (0, 0, 100), var_1c613db2a7bc0a43, (1, 1, 0), 1, 2, 1);
    waitframe();
  }
}

function private function_1ef9cc6c10a833eb(agent) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent endon(#"stealth_combat");
  agent endon(#"startCombatRush");
  level endon(#"hijack_cover_blown");

  while(true) {
    while(!isDefined(agent.currentnode) || !isDefined(agent.currentnode.script_ent_flag_wait)) {
      agent waittill(#"goal");
    }

    if(getdvarint(@ "hash_70271e44ed1f3b15", 0)) {
      agent childthread function_efe6625a71431c35(agent.currentnode.script_ent_flag_wait);
    }

    var_4f278650c39965ae = strtok(agent.currentnode.script_ent_flag_wait, "_");
    distance = undefined;

    if(var_4f278650c39965ae[1]) {
      distance = int(var_4f278650c39965ae[1]);
    }

    var_16e92ffd85c4d22e = var_4f278650c39965ae[0] == "sight";
    notify_string = agent.currentnode.script_ent_flag_wait;
    var_7b735cd706995d76 = 0;

    while(!var_7b735cd706995d76) {
      foreach(player in level.players) {
        if(distance) {
          if(distance * distance < distance2dsquared(agent.origin, player.origin)) {
            continue;
          }
        }

        if(var_16e92ffd85c4d22e && !utility_common::player_can_see_ai(player, agent, 0.4)) {
          continue;
        }

        interactionid = agent getinteractionid();

        if(interactionid) {
          abortinteraction(interactionid);
        }

        agent utility::ent_flag_set(notify_string);
        var_7b735cd706995d76 = 1;
        break;
      }

      wait 0.4;
    }
  }
}

function function_d8ade03e7166f728() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level utility::flag_wait("hijack_stealth_check_01");
  level utility::flag_wait("hijack_stealth_check_02");

  if(!level.Capricorn.var_5a4cc1c983294d5) {
    function_4c72e80a83674020();
  }

  level utility::flag_wait("hijack_stealth_check_03");
}

function function_4c72e80a83674020() {
  if(level utility::flag("flag_hijack_hatch_opened") || level utility::flag("flag_hijack_deck_cleared")) {
    return;
  }

  if(!level utility::flag("hijack_stealth_check_01") && !level utility::flag("hijack_spawned_reinforce_1")) {
    function_f5cb195acd34de42("ai_encounter_capricorn_hijacked_reinforcement_01", "encounter_hijack_deck_sp_style_whole");
    level utility::flag_set("hijack_spawned_reinforce_1");
    return;
  }

  if(!level utility::flag("hijack_stealth_check_03") && !level utility::flag("hijack_spawned_reinforce_2")) {
    function_f5cb195acd34de42("ai_encounter_capricorn_hijacked_reinforcement_02", "encounter_hijack_deck_sp_style_whole");
    level utility::flag_set("hijack_spawned_reinforce_2");
    return;
  }

  if(!level utility::flag("hijack_stealth_check_04") && !level utility::flag("hijack_spawned_reinforce_3") && !level utility::flag("hijack_spawned_reinforce_2")) {
    function_f5cb195acd34de42("ai_encounter_capricorn_hijacked_reinforcement_03", "encounter_hijack_deck_sp_style_whole");
    level utility::flag_set("hijack_spawned_reinforce_3");
  }
}

function function_f5cb195acd34de42(targetname, goalvolume) {
  activity_instance = self;
  var_671b55344bb0546d = namespace_76de21d55cf80789::function_dd54dae45031dade(targetname, 1, 1, 2, 1);
  datastruct = spawnStruct();
  datastruct.goalvolume = getEnt(goalvolume, #targetname);

  if(var_671b55344bb0546d.size > 0) {
    ai_spawn_director::function_71b3c575c1426546(var_671b55344bb0546d[0], &function_b7652d44f72fb16, datastruct);
    function_fbe9bb47edbe2d7c(var_671b55344bb0546d[0]);
  }
}

function function_b7652d44f72fb16(requestid, userdata, agent, data) {
  if(userdata.goalvolume) {
    if(!agent getgoalentity()) {
      agent setgoalvolumeauto(userdata.goalvolume);
    }

    agent thread function_372b5e6894ad8b83(1, 600);
  }
}

function function_1854b09f9fdae7f0(agentarray) {
  self notify(#"hash_672cebf389e59459");
  self endon(#"hash_672cebf389e59459");
  level endon(#"hash_ce1beab8d583d077");
  level.Capricorn.var_ccc3a6a9da7d61df = 1;

  while(true) {
    if(anyone_in_combat() || stealth_manager::anyone_in_hunt()) {
      wait 2;

      if(anyone_in_combat()) {
        level notify(#"hijack_stealth_lost", level.Capricorn.var_5a4cc1c983294d5);

        if(level.Capricorn.var_5a4cc1c983294d5) {
          function_4c72e80a83674020();
          function_146e8f1295cb1928(agentarray);
          threat_sight::threat_sight_set_enabled(0);
        }

        level.Capricorn.var_5a4cc1c983294d5 = 0;
        level.Capricorn.var_ccc3a6a9da7d61df = 0;
        level callback::remove(#"on_ai_killed", &namespace_b2ac20120137938a::function_7a1349e4446a1b89);
        return;
      }
    } else {
      foreach(player in level.players) {
        if(player getclientomnvar("ui_stealth_system_enabled") == 0) {
          player setclientomnvar("ui_stealth_system_enabled", 1);
        }
      }
    }

    wait 0.2;
  }
}

function private anyone_in_combat() {
  if(!level.stealth) {
    return false;
  }

  if(stealthgetanyaiincombat()) {
    return true;
  }

  now = gettime();

  if(now > (level.stealth.var_2d8aaec46dd267d5 ?? 0)) {
    level.stealth.var_2d8aaec46dd267d5 = now + 50;
    level.stealth.var_9be35a0934f7debc = undefined;
    ais = getaiunittypearray("bad_guys", "all");

    foreach(guy in ais) {
      if(!guy.stealth && guy.enemy && arraycontains(level.players, guy.enemy)) {
        level.stealth.var_9be35a0934f7debc = 1;
        break;
      }
    }
  }

  return istrue(level.stealth.var_9be35a0934f7debc);
}

function function_21270bb60f9b92a2(agent, agentarray) {
  level endon(#"game_ended");
  agent endon(#"death");
  agent endon(#"stealth_combat");
  agent endon(#"startCombatRush");
  level endon(#"hijack_stealth_lost");
  level endon(#"hijack_cover_blown");

  while(true) {
    agent waittill(#"stealth_state_change", var_dfdae8bfef5472d4, ai);

    if(var_dfdae8bfef5472d4 == 0 && agent.var_7a84781005a5b751) {
      thread function_7f6981af60d54ade(agentarray);
    }

    waitframe();
  }
}

function function_7f6981af60d54ade(agentarray) {
  level utility::flag_set("hijack_cover_blown");
  thread namespace_b2ac20120137938a::function_77e90a7ddc10cee5();

  foreach(agent in agentarray) {
    if(agent isininvestigate()) {
      continue;
    }

    agent.var_7a84781005a5b751 = 1;

    if(agent.currentnode && agent.currentnode.script_ent_flag_wait) {
      agent utility::ent_flag_set(agent.currentnode.script_ent_flag_wait);
    }

    interactionid = agent getinteractionid();

    if(interactionid && agent.currentnode.script_onlyidle) {
      despawninteraction(interactionid);
    }

    if(agent.currentnode && agent.currentnode.script_label) {
      agent.currentnode.interaction = agent.currentnode.script_label;
      agent.currentnode.script_onlyidle = 0;
      agent thread namespace_56c17948148b183f::go_to_node(agent.currentnode);
    }

    agent.goalradius = 32;
  }
}

function function_146e8f1295cb1928(agentarray) {
  foreach(agent in agentarray) {
    agent setstealthstate("combat");
  }
}

function function_10cb28afaba3a350() {
  level.Capricorn.var_6353561922b4b067 = getEntArray("OB_CAPRICORN_HIJACK_VIP_HATCH_MODEL", "targetname");

  foreach(var_cd9c29d2a72e044e in level.Capricorn.var_6353561922b4b067) {
    var_cd9c29d2a72e044e delete();
  }
}

function function_cae930a2ff198ee(is_open) {
  function_f0b3fabf4e8634e2();
  offset = is_open == 1 ? (-105, 0, 0) : (105, 0, 0);

  foreach(var_cd9c29d2a72e044e in level.Capricorn.var_6353561922b4b067) {
    var_cd9c29d2a72e044e.angles += offset;
    var_cd9c29d2a72e044e.col show();
  }

  level.Capricorn.var_6279fd467e91f432 freescriptable();
}

function private function_2dfcf43aa6b1ee9c(player) {
  foreach(var_cd9c29d2a72e044e in level.Capricorn.var_6353561922b4b067) {
    thread function_581410bd387555a7(var_cd9c29d2a72e044e);
  }

  self notify(#"hash_4365c731f24266e", player);
}

function private function_f0b3fabf4e8634e2() {
  level.Capricorn.var_6353561922b4b067 = getEntArray("OB_CAPRICORN_HIJACK_VIP_HATCH_MODEL", "targetname");

  foreach(var_cd9c29d2a72e044e in level.Capricorn.var_6353561922b4b067) {
    col = getEnt(var_cd9c29d2a72e044e.target, "targetname");
    col linkTo(var_cd9c29d2a72e044e);
    var_cd9c29d2a72e044e.col = col;
  }

  level.Capricorn.var_6279fd467e91f432 = spawnscriptable("t10_door_boat_hatch_02", level.Capricorn.var_6353561922b4b067[0].origin, level.Capricorn.var_6353561922b4b067[0].angles);
}

function private function_581410bd387555a7(var_cd9c29d2a72e044e, open = 1) {
  offset = open == 1 ? (-105, 0, 0) : (105, 0, 0);

  if(open) {
    level utility::flag_set("flag_hijack_hatch_moving");
    var_cd9c29d2a72e044e rotateby(offset, 5, 2, 1);
    playrumblelooponposition("capricorn_world_light", var_cd9c29d2a72e044e.origin);
    wait 2.5;
    var_cd9c29d2a72e044e.col hide();
    level.Capricorn.var_6279fd467e91f432 freescriptable();
    wait 2.5;
    stopallrumbles();
    level utility::flag_clear("flag_hijack_hatch_moving");
    return;
  }

  var_cd9c29d2a72e044e.angles += offset;
  var_cd9c29d2a72e044e.col show();
}