/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74256c1eb0dd700f.gsc
**********************************************/

#using script_15cfcb3ef3b9c20b;
#using script_169d47bdecd29782;
#using script_260830c4068c44eb;
#using script_33603468db56cdce;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using scripts\anim\dialogue;
#using scripts\common\scene;
#using scripts\common\utility;

#namespace namespace_bb2bd5f5af696f59;

function libra_infil() {
  wait 2;
  overlord::function_be2d6dc71f97faa6("libra_infil");
}

function infil_analysis_enemy_callout() {
  overlord::playconversation("infil_analysis_enemy_callout");
}

function infil_analysis_enemy_falling_back() {
  overlord::playconversation("infil_analysis_enemy_falling_back");
  wait 2;
  overlord::playconversation("analysis_keep_pushing");
}

function function_9f3e772fdda470fe() {
  level utility::flag_wait_all("flag_infil_analysis_guy_01_spawned", "flag_infil_analysis_guy_02_spawned");
  level thread function_adeea487542f3762();
}

function function_adeea487542f3762() {
  level.infil_analysis_guy_01 endon(#"death");
  level.infil_analysis_guy_02 endon(#"death");
  level.infil_analysis_guy_01 endon(#"stop_conversation");
  level.infil_analysis_guy_02 endon(#"stop_conversation");
  level.infil_analysis_guy_01 thread function_46ce9803d147aa66();
  level.infil_analysis_guy_02 thread function_46ce9703d147a833();
  wait 3;
  level.infil_analysis_guy_01 dialogue::say("dx_wc_ibra_anal_guie_thatswhatshewantsits");
  wait 0.5;
  level.infil_analysis_guy_02 dialogue::say("dx_wc_ibra_anal_guig_isshecrazyhowmanyuni");
  wait 0.5;
  level.infil_analysis_guy_01 dialogue::say("dx_wc_ibra_anal_guie_threehundredcratesto");
  wait 0.5;
  level.infil_analysis_guy_02 dialogue::say("dx_wc_ibra_anal_guig_sheiscrazyfineletsge");
}

function function_46ce9803d147aa66() {
  utility::waittill_any("stop_conversation", "stealth_curious", "death", "stealth_combat", "combat", "cover_blown", "event_combat", "investigate");
  level utility::flag_set("flag_analysis_alerted");

  if(isDefined(level.infil_analysis_guy_02)) {
    level.infil_analysis_guy_02 notify(#"stop_conversation");
  }

  if(isalive(self)) {
    self endon(#"death");
    self notify(#"stop_conversation");
    dialogue::function_2fe10366c7ca1ea1();
    self stopsounds();
    dialogue::say("dx_wc_ibra_anal_guie_huh");
    utility::set_battlechatter(1);
  }
}

function function_46ce9703d147a833() {
  utility::waittill_any("stop_conversation", "stealth_curious", "death", "stealth_combat", "combat", "cover_blown", "event_combat", "investigate");
  level utility::flag_set("flag_analysis_alerted");

  if(isDefined(level.infil_analysis_guy_01)) {
    level.infil_analysis_guy_01 notify(#"stop_conversation");
  }

  if(isalive(self)) {
    self endon(#"death");
    self notify(#"stop_conversation");
    dialogue::function_2fe10366c7ca1ea1();
    self stopsounds();
    dialogue::say("dx_wc_ibra_anal_guig_guardsguards");
    utility::set_battlechatter(1);
  }
}

function function_dc94c2dcc025c9ea() {
  level utility::flag_wait("flag_analysis_alerted");

  if(isalive(level.infil_analysis_guy_01)) {
    level.infil_analysis_guy_01 utility::function_227c1c2c6c7ebd6a("combat");
  }

  if(isalive(level.infil_analysis_guy_02)) {
    level.infil_analysis_guy_02 utility::function_227c1c2c6c7ebd6a("combat");
  }

  wait 2;
  var_9cb935770b102fef = utility::getStructArray("analysis_pa_org");
  function_141bf08d084d7caf(var_9cb935770b102fef, "dx_wc_ibra_anal_gpa1_dangerthreatdetected");
  wait 4;
  function_141bf08d084d7caf(var_9cb935770b102fef, "dx_wc_ibra_anal_gpa1_emergencyprotocoleng");
}

function infil_data_center() {
  level utility::flag_wait("flag_analysis_entry_vo");
  overlord::playconversation("infil_data_center");
  level utility::flag_set("flag_infil_data_center_done");
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_analysis_investigate");
}

function storage_intro() {
  overlord::playconversation("storage_intro");
  level utility::flag_set("flag_storage_intro_done");
}

function function_1ace583b05093a83() {
  level.var_ad944ad4f49676f4 endon(#"death");
  level.var_ad944dd4f4967d8d endon(#"death");
  wait 2;
  level.var_ad944ad4f49676f4 dialogue::say("dx_wc_ibra_anal_guif_itsthem");
  wait 0.5;
  level.var_ad944dd4f4967d8d dialogue::say("dx_wc_ibra_anal_guif_sealtheroom");
}

function function_df50aa1861f9312e() {
  overlord::playevent("libra_storage_other_control_room", level.players, undefined, undefined, 1);
}

function storage_combat_mop_them_up() {
  overlord::playevent("storage_combat_mop_them_up", level.players, undefined, undefined, 1);
}

function storage_combat_clear() {
  wait 1;
  overlord::playevent("storage_combat_clear", level.players, undefined, undefined, 1);
  level utility::flag_set("flag_storage_combat_clear_done");
}

function storage_exit() {
  overlord::playconversation("storage_exit");
}

function storage_shut_down_robotic_lines() {
  overlord::playevent("storage_shut_down_robotic_lines", level.players, undefined, undefined, 1);
}

function storage_one_line_disabled() {
  overlord::playevent("storage_one_line_disabled", level.players, undefined, undefined, 1);
  wait 1;
  overlord::playevent("libra_storage_other_control_room", level.players, undefined, undefined, 1);
}

function storage_one_more_left() {
  overlord::playevent("storage_one_more_left", level.players, undefined, undefined, 1);
}

function storage_all_lines_disabled() {
  overlord::playevent("storage_all_lines_disabled", level.players, undefined, undefined, 1);
  level utility::flag_set("flag_storage_all_lines_disabled_done");
}

function storage_end_karma_update() {
  overlord::playconversation("storage_end_karma_update");
}

function storage_end_hallucination() {
  if(!level utility::flag("flag_storage_end_hallucination_vo_played")) {
    level utility::flag_set("flag_storage_end_hallucination_vo_played");
    overlord::playconversation("storage_end_hallucination");
  }
}

function function_fcdbcf5317d4606c() {
  wait 1;
  overlord::playconversation("armor_upgrade_3");
}

function function_2bd2a20509795364() {
  level utility::flag_wait("flag_spawn_packing_room_1");
  wait 1.5;
  overlord::playconversation("packing_intro_contact");
  wait 0.5;
  overlord::playconversation("packing_intro_weapons_free");
}

function function_55716109d4008c27() {
  level.packing_intro_enemy_01 endon(#"death");
  level.packing_intro_enemy_02 endon(#"death");
  level.packing_intro_enemy_01 endon(#"stop_conversation");
  level.packing_intro_enemy_02 endon(#"stop_conversation");
  level.var_d5bd0c331c36de44 = ["stop_conversation", "new_enemy", "damage", "ally_damaged", "bulletwhizby", "grenade_danger", "explosion", "gunshot", "gunshot_impact", "stealth_curious", "death", "stealth_combat", "combat", "cover_blown", "event_combat", "investigate"];
  level.packing_intro_enemy_01 thread function_e2db08aa28ffe747();
  level.packing_intro_enemy_02 thread function_e2db09aa28ffe97a();
  level utility::flag_wait("flag_packing_entrance_door_opened");
  level.packing_intro_enemy_02 dialogue::say("dx_wc_ibra_anal_guia_whatdoyoumeanstayher");
  wait 0.5;
  level.packing_intro_enemy_01 dialogue::say("dx_wc_ibra_anal_guig_youwanttofacethemorf");
}

function function_e2db08aa28ffe747() {
  level utility::flag_wait("flag_packing_entrance_door_opened");
  utility::waittill_any_in_array(level.var_d5bd0c331c36de44);

  if(isDefined(level.packing_intro_enemy_02)) {
    level.packing_intro_enemy_02 notify(#"stop_conversation");
  }

  if(isalive(self)) {
    self endon(#"death");
    self notify(#"stop_conversation");
    self.scene_root scene::stop();
    self stopanimScripted();
    self notify(#"stop_loop");
    self notify(#"stop_animmode");
    self setgoalpos(self.origin);
    self.newenemyreaction = 1;
    self.forcenewenemyreaction = 1;
    self.dodangerreact = 1;
    self.dangerreactduration = 3000;
    dialogue::function_2fe10366c7ca1ea1();
    self stopsounds();
    level utility::delaythread(0.5, &utility::flag_set, "flag_spawn_packing_room_1");
    dialogue::say("dx_wc_ibra_anal_guia_theyrehere");
    utility::set_battlechatter(1);
    thread namespace_56c17948148b183f::go_to_node();
  }
}

function function_e2db09aa28ffe97a() {
  level utility::flag_wait("flag_packing_entrance_door_opened");
  utility::waittill_any_in_array(level.var_d5bd0c331c36de44);

  if(isDefined(level.packing_intro_enemy_01)) {
    level.packing_intro_enemy_01 notify(#"stop_conversation");
  }

  if(isalive(self)) {
    self endon(#"death");
    self notify(#"stop_conversation");
    self.scene_root scene::stop();
    self stopanimScripted();
    self notify(#"stop_loop");
    self notify(#"stop_animmode");
    self setgoalpos(self.origin);
    self.newenemyreaction = 1;
    self.forcenewenemyreaction = 1;
    self.dodangerreact = 1;
    self.dangerreactduration = 2000;
    dialogue::function_2fe10366c7ca1ea1();
    self stopsounds();
    level utility::delaythread(0.5, &utility::flag_set, "flag_spawn_packing_room_1");
    wait 1;
    dialogue::say("dx_wc_ibra_anal_guig_theyllruineverything");
    utility::set_battlechatter(1);
    thread namespace_56c17948148b183f::go_to_node();
  }
}

function robotic_arm_callout() {
  overlord::playconversation("robotic_arm_callout");
  level utility::flag_set("flag_robotic_arm_callout_done");
}

function robotic_arm_upper_complete() {
  overlord::playconversation("robotic_arm_upper_complete");
  level utility::flag_set("flag_robotic_arm_upper_complete_done");
}

function robotic_arm_second_callout() {
  overlord::playconversation("robotic_arm_second_callout");
  level utility::flag_set("flag_robotic_arm_second_callout_done");
}

function one_module_left() {
  level utility::flag_wait_any("flag_packing_robotic_arms_group_02_group_destroyed", "flag_packing_robotic_arms_group_03_group_destroyed");
  overlord::playconversation("one_module_left");
}

function function_63b3f54e8edb4941() {
  msg = level utility::flag_wait_any_return("flag_all_robotic_packing_modules_destroyed", "flag_packing_2_combat_done");

  if(msg == "flag_all_robotic_packing_modules_destroyed") {
    overlord::playevent("robotic_arms_destroyed", level.players, undefined, undefined, 1);
    wait 0.5;

    if(!level utility::flag("flag_packing_2_combat_done")) {
      overlord::playevent("good_work_finish_guild", level.players, undefined, undefined, 1);
      ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_storage_clean_up");
      level utility::flag_wait("flag_packing_2_combat_done");
      wait 0.5;
      overlord::playevent("packing_area_clear", level.players, undefined, undefined, 1);
      ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_analysis_investigate");
    } else {
      overlord::playevent("packing_area_clear", level.players, undefined, undefined, 1);
      ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_analysis_investigate");
    }
  } else {
    overlord::playevent("packing_area_clear", level.players, undefined, undefined, 1);
    wait 0.5;

    if(!level utility::flag("flag_all_robotic_packing_modules_destroyed")) {
      level utility::flag_wait("flag_all_robotic_packing_modules_destroyed");
      wait 0.5;
      overlord::playevent("robotic_arms_destroyed", level.players, undefined, undefined, 1);
      ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_analysis_investigate");
    } else {
      overlord::playevent("robotic_arms_destroyed", level.players, undefined, undefined, 1);
      ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_analysis_investigate");
    }
  }

  wait 0.5;
  overlord::playevent("packing_nice_work", level.players, undefined, undefined, 1);
  level utility::flag_set("flag_packing_nice_work_done");
}

function function_18a76214127aea90() {
  level waittill(#"vo_karma_patchmein");
  overlord::function_be2d6dc71f97faa6("vo_karma_patchmein");
  level waittill(#"vo_karma_alot");
  overlord::function_be2d6dc71f97faa6("vo_karma_alot");
  level waittill(#"vo_karma_bioreactor");
  overlord::function_be2d6dc71f97faa6("vo_karma_bioreactor");
}

function ambush_intro() {
  wait 1;
  level utility::flag_set("flag_ambush_intro_vo_start");
  overlord::playconversation("ambush_intro");
  level utility::flag_set("flag_ambush_intro_vo_done");
}

function ambush_kagan() {
  level utility::flag_wait("flag_ambush_guild_bots_incoming_vo_done");
  wait 1;
  overlord::playconversation("ambush_need_an_exit_new");
  level utility::flag_set("flag_ambush_new_exit");
  wait 2;
  overlord::playconversation("ambush_kagan");
  level utility::flag_set("flag_ambush_kagan_done");
}

function function_21fdf872c3bfa9e2() {
  overlord::playconversation("ambush_feels_like_a_trap");
  level utility::flag_set("flag_activate_ambush_gas");
  wait 1;
  overlord::playconversation("ambush_definitely_a_trap");
  level utility::flag_set("ff_intro_vo_done");
  wait 0.5;
  overlord::playconversation("ff_everywhere");
  level utility::flag_set("flag_ff_everywhere_vo_done");
}

function function_5e3b8b82f97f3a65() {
  level utility::flag_wait_all("flag_ambush_kagan_done", "flag_ambush_ff_powersource_hint");
  overlord::playconversation("ff_powersource_hint");
}

function ambush_guild_bots_incoming() {
  var_9cb935770b102fef = utility::getStructArray("ambush_intro_pa_org");
  function_141bf08d084d7caf(var_9cb935770b102fef, "dx_wc_ibra_prep_gpa1_emergencyprotocoleng");
  wait 4;
  overlord::playconversation("ambush_guild_bots_incoming");
  level utility::flag_set("flag_ambush_guild_bots_incoming_vo_done");
}

function ambush_kagan_taunt_01() {
  level utility::flag_wait("flag_ambush_kagan_taunt_01");
  overlord::playconversation("ambush_kagan_taunt_01");
}

function ambush_kagan_taunt_02() {
  level utility::flag_wait("flag_ambush_kagan_taunt_02");
  overlord::playconversation("ambush_kagan_taunt_02");
}

function function_979eeafe3c920c52() {
  level endon(#"flag_ambush_exit_accessible");
  level utility::flag_wait("flag_ambush_final_ff_hint");
  overlord::playconversation("ambush_final_ff_hint_01");
  wait 8;
  overlord::playconversation("ambush_final_ff_hint_02");
  level notify(#"end_ambush_exit_access_waypoint_org_canceler");
  level thread namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("ambush_exit_access_waypoint_org");
  level thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "ambush_final_ff_hint_waypoint_org", undefined, "ambush_final_ff_hint_waypoint_org_waypoint_done", undefined, undefined, 1, 0);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_ambush_exit_accessible", "ambush_final_ff_hint_waypoint_org");
}

function ambush_exit_intro() {
  overlord::playconversation("ambush_exit_intro");
}

function ambush_exit_outro() {
  overlord::playconversation("ambush_exit_outro");
}

function ambush_exit_tunnel() {
  level utility::flag_wait("flag_ambush_exit_tunnel_vo");
  overlord::playconversation("ambush_exit_tunnel");
  level utility::flag_set("flag_ambush_exit_tunnel_vo_done");
}

function armory_prepare() {
  level utility::flag_wait_all("flag_ambush_exit_tunnel_vo_done", "flag_armory_entered");
  overlord::playconversation("armory_prepare");
}

function function_c51fdb5e5b9750f7(position) {
  playsoundatpos(position, "dx_wc_ibra_prep_gpa1_accessdenied");
}

function function_7d261949ca5c976c() {
  playsoundatpos(level.mech_activation_button.origin, "dx_wc_ibra_prep_gpa1_mechdiagnosticcontro_01");
}

function armory_to_processing_intro() {
  if(!level utility::flag("flag_armory_to_processing_intro_played")) {
    wait 1;
    overlord::playconversation("armory_to_processing_intro");
    level utility::flag_set("flag_armory_to_processing_intro_played");
  }
}

function armory_prepare_mech_online() {
  level utility::flag_wait("flag_armory_to_processing_intro_played");
  overlord::playconversation("armory_prepare_mech_online");
}

function fire_at_the_door() {
  if(level utility::flag("flag_armory_to_processing_door_destroyed")) {
    return;
  }

  if(!level utility::flag("flag_fire_at_the_door_played")) {
    level utility::flag_set("flag_fire_at_the_door_played");
    overlord::playevent("fire_at_the_door", level.players, undefined, undefined, 1);
  }
}

function bring_the_heat() {
  if(level utility::flag("flag_armory_to_processing_door_destroyed")) {
    return;
  }

  if(level utility::flag("flag_fire_at_the_door_played")) {
    if(!level utility::flag("flag_bring_the_heat_played")) {
      level utility::flag_set("flag_bring_the_heat_played");
      overlord::playevent("bring_the_heat", level.players, undefined, undefined, 1);
    }
  }
}

function wrong_door() {
  if(level utility::flag("flag_armory_to_processing_door_destroyed")) {
    return;
  }

  if(!level utility::flag("flag_wrong_door_played")) {
    level utility::flag_set("flag_wrong_door_played");
    overlord::playevent("wrong_door", level.players, undefined, undefined, 1);
  }
}

function function_7ff852a04609d104() {
  if(level utility::flag("flag_armory_to_processing_intro_played")) {
    overlord::playconversation("armory_prepare_door_open");
  }
}

function function_2ccb8eb3d3d3a28b() {
  level utility::flag_wait("flag_armory_to_processing_door_destroyed");
  var_9cb935770b102fef = utility::getStructArray("armory_pa_position");
  function_141bf08d084d7caf(var_9cb935770b102fef, "dx_wc_ibra_prep_gpa1_emergencyprotocoleng");
  wait 3;
  function_141bf08d084d7caf(var_9cb935770b102fef, "dx_wc_ibra_prep_gpa1_attackattackattack");
}

function last_of_them() {
  overlord::playconversation("last_of_them");
}

function function_da4d5cd12fc53798() {
  level utility::flag_wait("flag_armory_prepare_lab_checkin");
  overlord::playconversation("armory_prepare_outro");
}

function function_f89e87cea1bfa588() {
  var_9cb935770b102fef = utility::getStructArray("backtrack_pa_position");
  level waittill(#"pa_vo_caution");
  function_141bf08d084d7caf(var_9cb935770b102fef, "dx_wc_ibra_proc_gpa1_caution");
  level waittill(#"pa_vo_standclear");
  function_141bf08d084d7caf(var_9cb935770b102fef, "dx_wc_ibra_proc_gpa1_standclearofbaydoors");
}

function processing_enemies_enter() {
  overlord::playconversation("processing_enemies_enter");
}

function karma_door_hatch_intro() {
  overlord::playevent("karma_door_hatch_intro", level.players, undefined, undefined, 1);
}

function get_the_hatch_open() {
  overlord::playconversation("processing_doors_intro");
}

function last_chance_walk_away() {
  overlord::function_be2d6dc71f97faa6("last_chance_walk_away");
}

function set_up_a_perimeter() {
  overlord::function_be2d6dc71f97faa6("set_up_a_perimeter");
}

function someone_get_the_hatch_open() {
  overlord::function_be2d6dc71f97faa6("someone_get_the_hatch_open");
}

function open_the_hatch() {
  overlord::function_be2d6dc71f97faa6("open_the_hatch");
}

function just_walk_away() {
  overlord::function_be2d6dc71f97faa6("just_walk_away");
}

function doesnt_have_to_end_like_this() {
  overlord::function_be2d6dc71f97faa6("doesnt_have_to_end_like_this");
}

function function_d01c999544f8769b() {
  overlord::playconversation("processing_hatch_stopped1");
}

function function_d01c9a9544f878ce() {
  overlord::playconversation("processing_hatch_stopped2");
}

function open_the_hatch_nag_1() {
  overlord::function_be2d6dc71f97faa6("open_the_hatch_nag_1");
}

function open_the_hatch_nag_2() {
  overlord::function_be2d6dc71f97faa6("open_the_hatch_nag_2");
}

function one_side_is_open() {
  overlord::function_be2d6dc71f97faa6("one_side_is_open");
}

function one_side_needs_attention() {
  overlord::function_be2d6dc71f97faa6("one_side_needs_attention");
}

function one_side_stopped() {
  overlord::function_be2d6dc71f97faa6("one_side_stopped");
}

function both_sides_stopped() {
  overlord::function_be2d6dc71f97faa6("both_sides_stopped");
}

function get_both_opening() {
  overlord::function_be2d6dc71f97faa6("get_both_opening");
}

function processing_doors_done() {
  overlord::playconversation("processing_doors_done");
}

function processing_lift_intro() {
  overlord::playconversation("processing_lift_intro");
}

function raise_the_bioreactor_initial_nag() {
  overlord::function_be2d6dc71f97faa6("raise_the_bioreactor_initial_nag");
}

function function_8aa312181dbb61dc() {
  overlord::function_be2d6dc71f97faa6("its_working");
}

function raise_the_bioreactor_fakeout() {
  overlord::playconversation("raise_the_bioreactor_fakeout");
}

function raise_the_bioreactor_fakeout2() {
  overlord::playconversation("raise_the_bioreactor_fakeout2");
}

function function_5f84a16cb0dd4025() {
  level waittill(#"hash_865244b1b12094a4");
  overlord::playconversation("bioreactor_dropping");
}

function someone_get_on_a_wheel() {
  overlord::function_be2d6dc71f97faa6("someone_get_on_a_wheel");
}

function bioreactor_raised() {
  overlord::playconversation("bioreactor_raised");
}

function function_e6d7bd2e11019817(dropping = 0) {
  var_4f18c5423c6147a5 = ["bioreactor_wheel_nag1", "bioreactor_wheel_nag2", "bioreactor_wheel_nag3", "bioreactor_wheel_nag4"];
  var_c8f4ac50289ac49b = ["bioreactor_dropping_wheel_nag1", "bioreactor_dropping_wheel_nag2", "bioreactor_dropping_wheel_nag3", "bioreactor_dropping_wheel_nag4"];

  if(!isDefined(level.var_3eced10f7fd20dff)) {
    level.var_3cbbf0b3b728123f = 0;
  }

  if(!isDefined(level.var_b53b97a18337a9c3)) {
    level.var_b53b97a18337a9c3 = 0;
  }

  if(level.var_3eced10f7fd20dff > var_4f18c5423c6147a5.size) {
    level.var_3eced10f7fd20dff = 0;
  }

  if(level.var_b53b97a18337a9c3 > var_c8f4ac50289ac49b.size) {
    level.var_b53b97a18337a9c3 = 0;
  }

  if(dropping) {
    overlord::function_be2d6dc71f97faa6(var_c8f4ac50289ac49b[level.var_b53b97a18337a9c3]);
    level.var_b53b97a18337a9c3++;
    return;
  }

  overlord::function_be2d6dc71f97faa6(var_4f18c5423c6147a5[level.var_b53b97a18337a9c3]);
  level.var_b53b97a18337a9c3++;
}

function pump_intro() {
  overlord::playconversation("pump_intro");
}

function function_8947cee07a7554a2(flagname) {
  nags = ["terminal_nag_1", "terminal_nag_2", "terminal_nag_3"];
  function_a42a4ebb7fd9eb2(nags, flagname, 6, 24, 0);
}

function function_f805165af02db7e3(flagname) {
  nags = ["terminal_hack_nag_1"];
  function_a42a4ebb7fd9eb2(nags, flagname);
}

function function_6eef5d7f759f2d0f(flagname) {
  nags = ["terminal_nag_50_1", "terminal_nag_50_2", "terminal_nag_50_3"];
  function_a42a4ebb7fd9eb2(nags, flagname);
}

function function_4b06d8d9452f636d(flagname) {
  nags = ["terminal_nag_75_1", "terminal_nag_75_2", "terminal_nag_75_3", "terminal_nag_final"];
  function_a42a4ebb7fd9eb2(nags, flagname);
}

function function_7bef0b49cdca7ab3(flagname) {
  nags = ["terminal_nag_50_1"];
  function_a42a4ebb7fd9eb2(nags, flagname);
}

function hack_intro() {
  level notify(#"hash_1641bb509e7d7426");
  overlord::playconversation("hack_intro");
  thread overlord::playconversation("hack_intro2");
  wait 0.5;
}

function we_are_in() {
  overlord::function_be2d6dc71f97faa6("we_are_in");
}

function pressure_systems_disabled() {
  overlord::function_be2d6dc71f97faa6("pressure_systems_disabled");
}

function starting_to_heat_up() {
  overlord::function_be2d6dc71f97faa6("starting_to_heat_up");
}

function pressure_25() {
  overlord::playconversation("pressure_25");
  wait 2;
  releasing_the_pressure();
}

function releasing_the_pressure() {
  overlord::function_be2d6dc71f97faa6("releasing_the_pressure");
}

function pressure_50() {
  overlord::playconversation("pressure_50");
  wait 2;
  interfering_with_the_pressure();
}

function interfering_with_the_pressure() {
  overlord::function_be2d6dc71f97faa6("interfering_with_the_pressure");
}

function pressure_rising_again() {
  overlord::function_be2d6dc71f97faa6("pressure_rising_again");
}

function pressure_75() {
  overlord::playconversation("pressure_75");
  wait 2;
  interfering_with_the_pressure();
}

function restart_pressure_initial() {
  overlord::playconversation("restart_pressure_initial");
}

function pressure_less_than_50_restart_it() {
  overlord::function_be2d6dc71f97faa6("pressure_less_than_50_restart_it");
}

function pressure_between_50_and_75_restart_it() {
  overlord::function_be2d6dc71f97faa6("pressure_between_50_and_75_restart_it");
}

function pressure_between_75_and_90_restart_it() {
  overlord::function_be2d6dc71f97faa6("pressure_between_75_and_90_restart_it");
}

function pressure_between_90_and_100_restart_it() {
  overlord::function_be2d6dc71f97faa6("pressure_between_90_and_100_restart_it");
}

function pressure_critical() {
  overlord::playconversation("pressure_critical");
}

function backtrack_taunt() {
  wait 1;
  overlord::playevent("backtrack_taunt", level.players, undefined, undefined, 1);
}

function backtrack_everyone_out() {
  overlord::playevent("backtrack_everyone_out", level.players, undefined, undefined, 1);
}

function function_ae9d00c72f92ab8d() {
  utility::flag_wait("flag_backtrack_dont_stop");
  overlord::function_be2d6dc71f97faa6("backtrack_dont_stop");
  utility::flag_wait("flag_backtrack_keep_moving");
  overlord::function_be2d6dc71f97faa6("backtrack_keep_moving");
  utility::flag_wait("flag_backtrack_final_stretch");
  overlord::playconversation("backtrack_final_stretch");
}

function function_797b343d16462f92() {
  level endon(#"flag_backtrack_done");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  wait 1;
  var_9cb935770b102fef = utility::getStructArray("backtrack_pa_position");

  if(isDefined(var_9cb935770b102fef)) {
    backtrack_everyone_out();
    level thread function_ae9d00c72f92ab8d();
    wait 1;
    function_141bf08d084d7caf(var_9cb935770b102fef, "dx_wc_ibra_back_gpa1_danger");
    wait 1.25;
    function_141bf08d084d7caf(var_9cb935770b102fef, "dx_wc_ibra_back_gpa1_systemfailureimminen");
    wait 8;
    function_141bf08d084d7caf(var_9cb935770b102fef, "dx_wc_ibra_back_gpa1_warning");
    wait 8;
    function_141bf08d084d7caf(var_9cb935770b102fef, "dx_wc_ibra_back_gpa1_evacuateimmediately");
  }
}

function function_1055913c2de99997() {
  level endon(#"hash_9a5dcc9c994ec18b");
  level endon(#"flag_escape_done");
  var_9cb935770b102fef = utility::getStructArray("escape_pa_position");
  waitframe();

  if(isDefined(var_9cb935770b102fef)) {
    if(!isDefined(level.var_501353d53c9fee5a)) {
      level.var_501353d53c9fee5a = [];

      foreach(position in var_9cb935770b102fef) {
        ent = position utility::spawn_script_origin();
        level.var_501353d53c9fee5a[level.var_501353d53c9fee5a.size] = ent;
      }
    }

    function_141bf08d084d7caf(level.var_501353d53c9fee5a, "dx_wc_ibra_back_gpa1_systemfailureimminen");
    wait 5;
    function_141bf08d084d7caf(level.var_501353d53c9fee5a, "dx_wc_ibra_back_gpa1_warning");
    wait 1.5;
    function_141bf08d084d7caf(level.var_501353d53c9fee5a, "dx_wc_ibra_back_gpa1_evacuateimmediately");
  }
}

function escape_intro() {
  wait 2;
  overlord::playconversation("escape_intro");
}

function escape_taking_on_water() {
  utility::flag_wait("flag_escape_gauntlet_catwalk_01");
  level notify(#"hash_61db21d769f4ca03");
  waitframe();
  overlord::playconversation("escape_taking_on_water");
}

function escape_under_water() {
  utility::flag_wait("flag_escape_under_water");
  level notify(#"hash_61db21d769f4ca03");
  waitframe();
  overlord::playconversation("escape_under_water");
}

function function_4e092d323fe15060() {
  if(isDefined(level.var_501353d53c9fee5a)) {
    foreach(ent in level.var_501353d53c9fee5a) {
      ent stopsounds();
    }
  }
}

function boss1_intro() {
  overlord::playconversation("boss1_intro");
}

function boss2_intro() {
  overlord::playconversation("boss2_intro");
}

function boss3_intro() {
  overlord::playconversation("boss3_intro");
}

function boss1_disabled() {
  overlord::playconversation("boss1_disabled");
}

function boss2_disabled() {
  overlord::playconversation("boss2_disabled");
}

function boss3_disabled() {
  overlord::playconversation("boss3_disabled");
}

function boss1_gone() {
  overlord::playconversation("boss1_gone");
}

function boss2_gone() {
  overlord::playconversation("boss2_gone");
}

function function_7238a3a74c67a4c0(delay, var_34faf19a73b4b970, var_d31690ba97fe1586) {
  level endon(var_d31690ba97fe1586);
  wait delay;
  overlord::function_be2d6dc71f97faa6(var_34faf19a73b4b970);
}

function function_2b55c178656b6fa7(var_63db04cb080a1079, var_2cbb0c864d069058, nags) {
  level endon(#"hash_ad45311b34cc0f29");

  if(!isarray(var_2cbb0c864d069058)) {
    var_2cbb0c864d069058 = [var_2cbb0c864d069058];
  }

  foreach(var_34faf19a73b4b970 in var_2cbb0c864d069058) {
    overlord::function_be2d6dc71f97faa6(var_34faf19a73b4b970);
  }

  function_a42a4ebb7fd9eb2(nags, var_63db04cb080a1079, undefined, undefined, 0);
}

function function_f1436a95780d3552() {
  if(!isDefined(level.var_e1351f5ce003ae68)) {
    level.var_e1351f5ce003ae68 = 1;
  } else {
    return;
  }

  level thread function_52da046ab79eb38e();
  nags = ["mech_moved_center1", "mech_moved_center2", "mech_moved_center3", "mech_moved_center4", "mech_moved_center5", "mech_moved_center6"];
  level thread function_e7d9b01118f00044(nags, "player_downed", 10, "stop_mech_vo");
  nags = ["mech_moved_center1", "mech_moved_center2", "mech_moved_center3", "mech_moved_center4", "mech_moved_center5", "mech_moved_center6"];
  level thread function_e7d9b01118f00044(nags, "mech_in_middle", 0, "stop_mech_vo");
  nags = ["new_mech1", "new_mech2"];
  level thread function_e7d9b01118f00044(nags, "new_mech", 0, "stop_mech_vo");
  nags = ["mech_cant_damage1", "mech_cant_damage2", "mech_cant_damage3"];
  level thread function_e7d9b01118f00044(nags, "cant_damage_mech", 8, "stop_mech_vo");
  thread function_742492c948e3a7bb();
  nags = ["mech_beam1", "mech_beam2", "mech_beam3"];
  level thread function_e7d9b01118f00044(nags, "mech_beam_hit_player", 8, "stop_mech_vo");
  nags = ["mech_repulsor1", "mech_repulsor2"];
  level thread function_e7d9b01118f00044(nags, "mech_repulsed", 20, "stop_mech_vo");
  nags = ["focus_on_mech1", "focus_on_mech2", "focus_on_mech3", "focus_on_mech4", "focus_on_mech5"];
  level thread function_e7d9b01118f00044(nags, "grunt_killed", 30, "stop_mech_vo");
}

function function_52da046ab79eb38e() {
  if(!isarray(level.players) || !isDefined(level.players[0])) {
    return;
  }

  utility::waittill_any_ents_array(level.players, "last_stand_enter");
  wait 2;
  overlord::function_be2d6dc71f97faa6("boss_banter1");
}

function function_67e8df158fe9ce29() {
  self endon(#"death");

  if(!isDefined(level.var_1eadc2badd6a74af)) {
    while(true) {
      self waittill(#"health_pct", var_35069c22d08b1f24);

      if(var_35069c22d08b1f24 > 0.01 && var_35069c22d08b1f24 <= 0.25) {
        break;
      }
    }

    level.var_1eadc2badd6a74af = 1;
    overlord::function_be2d6dc71f97faa6("boss_banter2");
  }
}

function boss_forcefields_activate() {
  wait 3.5;
  overlord::playconversation("boss_forcefields_activate");
}

function boss_cradle_bombs_explode() {
  wait 2;
  overlord::playconversation("boss_cradle_bombs_explode");
}

function function_742492c948e3a7bb() {
  level waittill(#"supply_drop");
  overlord::playconversation("first_boss_supply_drop");
  wait 15;
  nags = ["mech_supply_crate1", "mech_supply_crate2", "mech_supply_crate3", "mech_supply_crate4", "mech_supply_crate5", "mech_supply_crate6", "mech_supply_crate7", "mech_supply_crate9", "mech_supply_crate10", "mech_supply_crate11"];
  level thread function_e7d9b01118f00044(nags, "supply_drop", 15, "stop_supply_drop_vo", "pause_supply_drop_vo");

  while(!utility::flag("stage3_done")) {
    level waittill(#"finish_mech");
    utility::flag_set("pause_supply_drop_vo");
    level waittill(#"hash_e684436f9ec295d9");
    wait 5;
    utility::flag_clear("pause_supply_drop_vo");
  }

  level notify(#"stop_supply_drop_vo");
}

function function_141bf08d084d7caf(var_9cb935770b102fef, alias) {
  if(soundexists(alias)) {
    foreach(pos in var_9cb935770b102fef) {
      if(isent(pos)) {
        pos playSound(alias);
        continue;
      }

      playsoundatpos(pos.origin, alias);
    }
  }
}

function function_a42a4ebb7fd9eb2(nags, flagname, delay = 6, max_delay = 18, var_a1712295e270d336 = 1) {
  level endon(flagname);

  if(!var_a1712295e270d336) {
    wait delay;
  } else {
    delay /= 2;
  }

  i = 0;

  while(!utility::flag(flagname)) {
    overlord::function_be2d6dc71f97faa6(nags[i]);
    delay *= 2;

    if(delay > max_delay) {
      delay = max_delay;
    }

    i++;

    if(i >= nags.size) {
      i = 0;
    }

    wait delay;
  }
}

function function_e7d9b01118f00044(nags, notify_str, var_ace252447b09b3d3, var_d31690ba97fe1586, var_37f156914decf0c7) {
  level endon(var_d31690ba97fe1586);

  for(i = 0; true; i = 0) {
    self waittill(notify_str);

    if(!isDefined(var_37f156914decf0c7) || !utility::flag(var_37f156914decf0c7)) {
      overlord::function_be2d6dc71f97faa6(nags[i]);
      wait var_ace252447b09b3d3;
      i++;

      if(i >= nags.size) {}
    }
  }
}