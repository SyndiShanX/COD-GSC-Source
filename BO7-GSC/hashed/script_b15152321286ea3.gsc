/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b15152321286ea3.gsc
*********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\utility;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn_audio;

#namespace namespace_b2ac20120137938a;

function function_becc256d8063b1e4() {}

function function_54aedada81a53a9e() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  level endon(#"hijack_stealth_lost");
  wait 0.5;
  thread function_78d79145eed25e6e();

  if(!utility::flag("flag_hijacked_upper_vo_setup")) {
    thread function_74baa68ac6330f31();
    overlord::playconversation("long_meeting");
    level thread utility::flag_set_delayed("active_camo_vo_done", 1.5);
    overlord::playconversation("active_camo");
    level utility::flag_set("flag_hijacked_upper_vo_setup");
  }

  if(!utility::flag("hijack_vo_stealth_regained_done")) {
    childthread function_7c9bfa0c3c06bb84();
  }
}

function function_74baa68ac6330f31() {
  level endon(#"hash_f5e61985274d6283");
  level utility::flag_wait("flag_vo_hijacked_office_location");
  thread function_4fe800b160fb526d();

  if(level.Capricorn.var_ccc3a6a9da7d61df) {
    overlord::playconversation("office_lower_level");
    level utility::flag_set("office_lower_level_vo_done");
  }
}

function function_4fe800b160fb526d() {
  level endon(#"hash_f5e61985274d6283");
  level utility::flag_wait("office_lower_level_vo_done");
  level utility::flag_clear("flag_vo_hijacked_hatch_callout");
  level utility::flag_wait("flag_vo_hijacked_hatch_callout");

  if(utility::flag("flag_hijack_deck_cleared") || level.Capricorn.var_ccc3a6a9da7d61df) {
    overlord::function_be2d6dc71f97faa6("access_hatch_here");
    return;
  }

  overlord::function_be2d6dc71f97faa6("access_hatch_here_detected");
  level utility::flag_wait("flag_hijack_hatch_used");
  overlord::function_be2d6dc71f97faa6("access_hatch_here");
}

function function_1c1517482ac28436() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  level endon(#"hijack_stealth_lost");
  thread function_78d79145eed25e6e();

  if(utility::flag("hijack_vo_stealth_regained_done")) {
    return;
  }

  childthread function_7c9bfa0c3c06bb84();
}

function function_7c9bfa0c3c06bb84() {
  level endon(#"hash_f5e61985274d6283");
  level endon(#"hijack_stealth_lost");

  if(!utility::flag("vo_stealth_agents_eliminated")) {
    level utility::flag_wait("vo_stealth_agents_eliminated");
    postfix = level.Capricorn.var_ccc3a6a9da7d61df ? "" : "_detected";
    overlord::playconversation("clear_upper_deck" + postfix);
  }
}

function function_78d79145eed25e6e() {
  level endon(#"hash_579fd1702d3a0678");

  while(true) {
    level waittill(#"hijack_stealth_lost", var_ea57a162fa2807a);

    if(var_ea57a162fa2807a) {
      overlord::playconversation("so_much_for_low_profile");
    }

    level utility::flag_wait("flag_hijack_deck_cleared");

    if(!utility::flag("office_lower_level_vo_done")) {
      overlord::playconversation("stealth_regained_marking_hatch");
      level utility::flag_set("office_lower_level_vo_done");
    } else {
      overlord::playconversation("stealth_regained");
    }

    level utility::flag_set("hijack_vo_stealth_regained_done");
  }
}

function function_77e90a7ddc10cee5() {
  overlord::playconversation("enemies_investigating");
}

function function_ed3ccaf93d404bfd() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  childthread function_87b190fd803c934f();
  level utility::flag_wait("flag_vo_hijacked_below_deck_callout");
  level notify(#"hash_f5e61985274d6283");
  postfix = level.Capricorn.var_ccc3a6a9da7d61df ? "" : "_detected";
  overlord::playconversation("contact_below" + postfix);

  if(postfix == "_detected") {
    level utility::flag_wait("flag_vo_lower_deck_enemies");
    overlord::function_be2d6dc71f97faa6("guild_below_watch_your_corners");
  }

  level utility::flag_set("flag_vo_hijacked_below_deck_callout_done");
  level utility::flag_wait("flag_vo_hijacked_office_callout");
  postfix = level.Capricorn.var_ccc3a6a9da7d61df ? "" : "_detected";
  overlord::playconversation("he_must_hear_us" + postfix);
}

function private function_87b190fd803c934f() {
  while(true) {
    level waittill(#"hijack_stealth_lost", var_ea57a162fa2807a);

    if(var_ea57a162fa2807a) {
      overlord::playconversation("so_much_for_low_profile");
    }

    level waittill(#"hash_82106cbc92f8a1e1");
    overlord::playconversation("stealth_regained");
  }
}

function function_7a1349e4446a1b89(agent, eattacker) {
  if(level.Capricorn.var_ca4d33c68cd82653 && level.Capricorn.var_ca4d33c68cd82653 + 15000 > gettime()) {
    return;
  }

  var_6838d5e3827188e6 = "stealth_kill_reaction_";

  for(var_f7d7f31b0d92ec76 = randomintrange(1, 9); var_f7d7f31b0d92ec76 == level.Capricorn.var_493a1fde4406ea4e; var_f7d7f31b0d92ec76 = randomintrange(1, 9)) {}

  wait 0.8;

  if(!level.Capricorn.var_ccc3a6a9da7d61df) {
    return;
  }

  if(overlord::function_dce0a14273dfa0a8(level.players)) {
    return;
  }

  level.Capricorn.var_493a1fde4406ea4e = var_f7d7f31b0d92ec76;
  level.Capricorn.var_ca4d33c68cd82653 = gettime();
  overlord::function_be2d6dc71f97faa6("stealth_kill_reaction_" + var_f7d7f31b0d92ec76);
}

function function_4e424ef6fb2890c9() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  overlord::playconversation("plan_c");
}

function function_70b337000fbf32e4() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  overlord::playconversation("trying_to_sink_us");
  level notify(#"hash_89416ff8164e95a");
  thread function_fa23253124ecf126();
  overlord::playconversation("vtol_missile_barrage");
}

function function_30e75f7924f1d947() {}

function function_fa23253124ecf126() {
  level waittill(#"hash_579fd1702d3a0678");
  wait 2;
  overlord::playconversation("well_it_was_effective");
}

function function_b7b1f84516c76aba() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  level utility::flag_wait("flag_vo_forge_hostiles_callout");
  overlord::function_be2d6dc71f97faa6("hostiles_below");
  thread function_3b9361c3d6ba1cf5();
}

function function_3b9361c3d6ba1cf5() {
  level endon(#"hash_76b4e9772fd8b453");
  level utility::flag_wait_all("forge_infiltrate_encounter_completed", "encounter_forge_arena_ambient_completed");
  level notify(#"hash_df21172b42d83eed");
  overlord::playconversation("if_karma_could_hack");
}

function function_65f98bae67c258f8(var_f2bb8a544f0bad81) {
  level endon(#"hash_df21172b42d83eed");
  level utility::flag_wait("flag_vo_forge_infiltrate_bots_activating");
  overlord::function_be2d6dc71f97faa6("forge_blackhat_hint", undefined, 1.5);
  wait 1;

  if(gettime() < var_f2bb8a544f0bad81 + 10000) {
    foreach(player in level.players) {
      player utility::callsharedfunc(#"hint", #"close", "hint_active_roll", 1);
    }
  }

  wait 0.5;
  level notify(#"hash_118798b0f3f8cad");
  level utility::flag_wait_or_timeout("flag_vo_forge_infiltrate_reinforcements", 8.5);
  overlord::playconversation("testing_area_enemies");
}

function function_9b983e53f389b1d2() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  level utility::flag_wait("flag_elevator_first_interact");
  level notify(#"hash_76b4e9772fd8b453");
  namespace_ffc2a71e3b519b58::function_9e5691439028c657();
  wait 2.25;
  overlord::playconversation("elevators_locked_down");
  level utility::flag_set("flag_elevator_lockdown_vo_finished");
  thread function_1967bfebc076cebd();
  level utility::flag_wait("flag_vo_forge_elevator_reinforcement");
  overlord::function_be2d6dc71f97faa6("forge_ambush_1_start", undefined, 0.2);
  level utility::flag_wait("flag_vo_forge_before_security_room");
  overlord::playconversation("security_room_enemies");
  wait 1;
  level utility::flag_wait_any("flag_vo_forge_security_clear_enemies", "forge_encounter_showroom_completed");

  if(!utility::flag("forge_encounter_showroom_completed")) {
    overlord::function_be2d6dc71f97faa6("clear_the_room_of_hostiles");
    level utility::flag_wait("forge_encounter_showroom_completed");
  }

  if(!utility::flag("flag_forge_computer_room_unlocked")) {
    overlord::function_be2d6dc71f97faa6("get_that_door_open");
  }

  if(!utility::flag("flag_vo_hacking_started")) {
    level utility::flag_wait("flag_forge_computer_room_unlocked");
    overlord::playconversation("security_room_terminal");
  }

  if(!utility::flag("flag_vo_hacking_started")) {
    nags = ["nag_hack_terminal"];
    childthread function_e912963a5aaf5005(nags, "forge_security_computer_activated", 60, 60);
  }

  thread function_3a7ce40fb526664f();
  level utility::flag_wait("flag_vo_hacking_started");
  overlord::playconversation("hack_start");
}

function function_1967bfebc076cebd() {
  level endon(#"flag_forge_center_ff_destroyed");
  level utility::flag_wait("flag_vo_forge_first_forcefield");
  triggers = getnoentvolumearray("trigger_forge_disable_ff_vo", #targetname);

  if(triggers[0]) {
    triggers[0] waittill(#"trigger", player);
    overlord::function_be2d6dc71f97faa6("plasma_field_2");
    level utility::flag_set("flag_forge_plasma_field_1_vo_done");
  }
}

function function_3a7ce40fb526664f() {
  level waittill(#"hash_579fd1702d3a0678");
  level utility::flag_wait("flag_3rd_computer_completed");
  thread overlord::playconversation("lockdown_lifted");
}

function function_28b4b60636d0796f() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  level utility::flag_wait("forge_turret_intro");
  childthread function_8c0950b3582ab9c7();
  childthread function_778e51980da8cb4a();
  childthread function_9284ca6c0faab41e();
  namespace_ffc2a71e3b519b58::function_43582e4ab39b18d9();
  wait 2;
  overlord::playconversation("turret_boss_activated");
  level utility::flag_set("vo_turret_intro_done");
}

function function_743fe0fa381b8be4() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  level utility::flag_wait_any("flag_forge_turret_destroyed", "forge_elevator_vo_going_down");

  if(!utility::flag("forge_elevator_vo_going_down")) {
    overlord::playconversation("turret_boss_defeated");
  }

  level utility::flag_wait("forge_elevator_vo_going_down");
  overlord::playconversation("heading_down");
  level utility::flag_wait("forge_ambush_2_start");
  overlord::playconversation("forge_ambush_2_start");
  level utility::flag_wait_any("flag_vo_forge_elevator_clear_enemies", "forge_elevator_encounter_completed");

  if(!utility::flag("forge_elevator_encounter_completed")) {
    overlord::function_be2d6dc71f97faa6("take_em_down");
    level utility::flag_wait("forge_elevator_encounter_completed");
  }

  overlord::function_be2d6dc71f97faa6("forge_ambush_2_clear");
  thread function_5af03e0e432dd98c();
  nags = ["nag_elevator_forge_1", "nag_elevator_forge_2"];
  thread function_e912963a5aaf5005(nags, "flag_forge_elevator_interact_done", 60, 60);
}

function function_778e51980da8cb4a() {
  level endon(#"hash_98cc0511f21cc2e");
  level utility::flag_wait("vo_turret_intro_done");
  wait 10;
  overlord::playconversation("weve_gotta_drop_the_field");
  level utility::flag_set("vo_turret_shield_hint_done");
}

function function_8c0950b3582ab9c7() {
  var_e01a18a5b828616b = 0;

  while(var_e01a18a5b828616b < 3) {
    level utility::flag_wait("flag_vo_forge_turret_shield_down");

    if(var_e01a18a5b828616b == 0) {
      level notify(#"hash_98cc0511f21cc2e");
    }

    var_e01a18a5b828616b += 1;
    overlord::function_be2d6dc71f97faa6("turret_boss_shield_down");
    overlord::function_be2d6dc71f97faa6("turret_boss_vulnerable_" + var_e01a18a5b828616b);
    level utility::flag_clear("flag_vo_forge_turret_shield_down");
  }
}

function function_9284ca6c0faab41e() {
  var_259509ae0f77bc44 = 1;

  while(true) {
    level utility::flag_wait("flag_vo_forge_turret_shield_up");

    if(!var_259509ae0f77bc44) {
      overlord::function_be2d6dc71f97faa6("turret_boss_shield_up");
    } else {
      var_259509ae0f77bc44 = 0;
    }

    level utility::flag_clear("flag_vo_forge_turret_shield_up");
  }
}

function function_a0e90de16ea81efb() {
  level endon(#"hash_942bc6ae535ab0c4");
  level utility::flag_wait("flag_vo_forge_shipping_clear_enemies");
  overlord::function_be2d6dc71f97faa6("clear_out_this_room");
}

function function_96b62ba5913a2777() {}

function function_5af03e0e432dd98c() {
  level endon(#"vo_restricted_area_cooling_room_started");
  level waittill(#"hash_579fd1702d3a0678");
  level utility::flag_set("flag_vo_restricted_elevator_dialogue");
  wait 0.5;
  overlord::playconversation("if_we_get_exposed");
  level utility::flag_clear("flag_vo_restricted_elevator_dialogue");
  level notify(#"hash_68d37a25ad6f80cc");
}

function function_181bcaf98baacce2() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  childthread function_bbc22bd633e2c59f();
  level utility::flag_wait("flag_vo_restricted_area_cooling_room");
  level notify(#"vo_restricted_area_cooling_room_started");
  overlord::function_be2d6dc71f97faa6("cooling_room");
  level utility::flag_wait_any("flag_vo_security_area_cooling_room_exit", "flag_vo_restricted_area_cooling_room_clear");

  if(!utility::flag("flag_vo_restricted_area_cooling_room_clear")) {
    overlord::function_be2d6dc71f97faa6("cooling_room_clear_the_room");
    level utility::flag_wait("flag_vo_restricted_area_cooling_room_clear");
  }

  overlord::function_be2d6dc71f97faa6("cooling_room_push_ahead");
  thread function_b300bf6910105273();
}

function function_b300bf6910105273() {
  level utility::flag_wait("flag_vo_restricted_area_computer_callout");
  overlord::function_be2d6dc71f97faa6("quantum_computer_dead_ahead");
}

function function_1d318dd57a696070() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  nags = ["nag_drive_1"];
  thread function_e912963a5aaf5005(nags, "flag_vo_quantum_computer_interact", 60, 0);
  level utility::flag_wait("flag_vo_quantum_computer_interact");
  overlord::function_be2d6dc71f97faa6("decryption_initiating");
  level waittill(#"notetrack_vo_drive_in");
  namespace_ffc2a71e3b519b58::function_38dad91c7a2f349e();
  overlord::playconversation("decryption_defense_start", undefined, 3);
  level utility::flag_wait("flag_computer_defense_wave_01_start");
  overlord::function_be2d6dc71f97faa6("decryption_defense_first_wave");
  level utility::flag_wait("flag_computer_defense_wave_02_start");
  overlord::playconversation("decryption_defense_progress");
  thread function_581b1ae4a01fc9c8();
  level utility::flag_wait("flag_restricted_computer_encounter_done");
  namespace_ffc2a71e3b519b58::function_2ff8989577abc3ce();
  overlord::function_be2d6dc71f97faa6("decryption_defense_complete", undefined, 1);
  nags = ["nag_retrieve_1"];
  thread function_e912963a5aaf5005(nags, "flag_restricted_quantum_computer_interact_completed", 45, 0);
}

function function_bbc22bd633e2c59f() {
  level endon(#"vo_restricted_area_cooling_room_started");
  level utility::flag_wait("flag_vo_restricted_area_experimental_tech");

  if(utility::flag("flag_vo_restricted_elevator_dialogue")) {
    level waittill(#"hash_68d37a25ad6f80cc");
    wait 1;
  }

  overlord::playconversation("wonder_what_kind_of_stuff");
}

function function_581b1ae4a01fc9c8() {
  level waittill(#"notetrack_vo_drive_retrieved");
  overlord::playconversation("decrypted_drive_retrieved", undefined, 1);
}

function function_c0ac404eaba06846() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  level utility::flag_wait("flag_vo_restricted_area_garage_drones_spawned");
  overlord::function_be2d6dc71f97faa6("drones_in_the_air");
  childthread function_9f46fb2a7e0d61b8();
  thread function_6d08b3c7d9bf2bb1();
}

function function_9f46fb2a7e0d61b8() {
  level endon(#"flag_vo_restricted_area_garage_door");
  level utility::flag_wait_or_timeout("flag_vo_restricted_area_garage_open_nag", 300);
  nags = ["nag_garage_door_1", "nag_garage_door_2"];
  thread function_e912963a5aaf5005(nags, "flag_vo_restricted_area_garage_door", 90, 30);
}

function function_6d08b3c7d9bf2bb1() {
  level utility::flag_wait_any("flag_vo_restricted_area_garage_open_nag", "flag_vo_restricted_area_garage_door");
  overlord::playconversation("garage_section_2");
}

function function_d8700cb3aac99139() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  level utility::flag_wait("flag_vo_restricted_area_escape");
  overlord::playconversation("where_do_we_go");
  level utility::flag_wait("flag_vo_restricted_area_walljump");
  overlord::playconversation("walljump_tutorial_hint", undefined, undefined, 1);
  level utility::flag_wait("flag_vo_restricted_area_subway");
  namespace_ffc2a71e3b519b58::function_f91f4c7051e3eb95();
  wait 1;
  thread overlord::playconversation("an_empty_subway_station");
  level utility::flag_wait("flag_vo_restricted_area_subway_flashbang_ambush");
  wait 0.5;
  overlord::playconversation("subway_flashbang_ambush", undefined, 0, 1);
}

function function_2e0780d8e73cdd12() {}

function function_4b74802884508537() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  level utility::flag_wait("flag_vo_roji_find_the_tallest");
  overlord::playconversation("find_the_tallest_roof");
  level utility::flag_wait("flag_roji_near_trainstation");
  overlord::function_be2d6dc71f97faa6("roji_first_building_ground_level");
  wait 3;
  overlord::playconversation("everywhere_we_go_more_guild");
  level utility::flag_wait("flag_vo_roji_train_station_tangos");
  overlord::function_be2d6dc71f97faa6("more_tangos");
  level utility::flag_wait("flag_vo_roji_trainstation_scaffolding");
  overlord::function_be2d6dc71f97faa6("scaffolding_we_need_to_go_up");
  thread function_a4198b6257cc5eef();
}

function function_a4198b6257cc5eef() {
  level waittill(#"hash_579fd1702d3a0678");
  overlord::playconversation("roji_drone_callout");
}

function function_a6f4336c43443f42() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  level utility::flag_init("flag_vo_roof_encourage_active");
  childthread function_35150a796cad2720();
  childthread function_be3ee64be3f0a587();
  childthread function_5443328abeb0fee();
  thread function_e193ad2087d5eec6();
}

function function_35150a796cad2720() {
  while(true) {
    level utility::flag_wait("flag_vo_roji_encourage_1");

    if(!utility::flag("flag_vo_roof_encourage_active")) {
      level utility::flag_set("flag_vo_roof_encourage_active");
      overlord::function_be2d6dc71f97faa6("roof_encourage_1");
      wait 5;
      level utility::flag_clear("flag_vo_roof_encourage_active");
      return;
    }

    wait 1;
    utility::flag_clear("flag_vo_roji_encourage_1");
  }
}

function function_be3ee64be3f0a587() {
  while(true) {
    level utility::flag_wait("flag_vo_roji_encourage_2");

    if(!utility::flag("flag_vo_roof_encourage_active")) {
      level utility::flag_set("flag_vo_roof_encourage_active");
      overlord::function_be2d6dc71f97faa6("roof_encourage_2");
      wait 5;
      level utility::flag_clear("flag_vo_roof_encourage_active");
      return;
    }

    wait 1;
    utility::flag_clear("flag_vo_roji_encourage_2");
  }
}

function function_5443328abeb0fee() {
  while(true) {
    level utility::flag_wait("flag_vo_roji_encourage_3");

    if(!utility::flag("flag_vo_roof_encourage_active")) {
      level utility::flag_set("flag_vo_roof_encourage_active");
      overlord::function_be2d6dc71f97faa6("roof_encourage_3");
      wait 5;
      level utility::flag_clear("flag_vo_roof_encourage_active");
      return;
    }

    wait 1;
    utility::flag_clear("flag_vo_roji_encourage_3");
  }
}

function function_e193ad2087d5eec6() {
  level waittill(#"hash_579fd1702d3a0678");
  overlord::function_be2d6dc71f97faa6("move_speed_upgrade", undefined, 0.1);
}

function function_8f79c47dd1e9da71() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  childthread function_1947b7761b5dd59d();
  childthread function_fde65284c2158d95();
  childthread function_8171b0f0c2a61294();
  level utility::flag_wait("flag_vo_roji_pursuit");
  overlord::playconversation("guild_soldiers_are_everywhere");
  level utility::flag_wait("flag_vo_roji_elevator_callout");
  overlord::function_be2d6dc71f97faa6("we_gotta_get_up_there");
}

function function_1947b7761b5dd59d() {
  while(true) {
    level utility::flag_wait("flag_vo_roji_billboard");
    var_204a31348e0a2de6 = 0;

    while(overlord::function_dce0a14273dfa0a8() && var_204a31348e0a2de6 <= 0.3) {
      wait 0.1;
      var_204a31348e0a2de6 += 0.1;
    }

    if(var_204a31348e0a2de6 <= 0.3) {
      overlord::function_be2d6dc71f97faa6("wall_jump_across_gap");
      return;
    }

    level utility::flag_clear("flag_vo_roji_billboard");
  }
}

function function_fde65284c2158d95() {
  level utility::flag_wait("flag_vo_roji_encourage_4");

  if(!overlord::function_dce0a14273dfa0a8() && !utility::flag("flag_vo_dont_look_down_used")) {
    overlord::function_be2d6dc71f97faa6("roof_encourage_4");
    level utility::flag_set("flag_vo_dont_look_down_used");
  }
}

function function_8171b0f0c2a61294() {
  level utility::flag_wait("flag_vo_roji_encourage_6");

  if(!overlord::function_dce0a14273dfa0a8() && !utility::flag("flag_vo_dont_look_down_used")) {
    overlord::function_be2d6dc71f97faa6("roof_encourage_4");
    level utility::flag_set("flag_vo_dont_look_down_used");
  }
}

function function_eb81b3d5f6e6df7a() {
  level utility::flag_wait("flag_roji_hotel_elevator");
  overlord::function_be2d6dc71f97faa6("rooftop_elevator_callout");
  level utility::flag_wait("flag_vo_roji_ascenders_nag");
  nags = ["nag_elevator_rooftop_1", "nag_elevator_rooftop_2", "nag_elevator_rooftop_3"];
  thread function_e912963a5aaf5005(nags, "roji_roof_elevator_interact_inside_done", 90, 60);
  thread function_1603facb8f27366();
}

function function_f85fc174cd3182fe() {}

function function_1603facb8f27366() {
  level waittill(#"hash_579fd1702d3a0678");
  wait 1;
  overlord::playconversation("colonel_were_in_position");
}

function function_53347a20ac46aab3() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");
  childthread function_f1bfea74e3ea1ceb();
  level waittill(#"notetrack_vo_vtol_arrival");
  overlord::playconversation("the_winged_demon_returns");
  childthread function_eaac89820cd805ea();
  level utility::flag_wait("flag_roof_ground_enemies_1");
  wait 1;
  overlord::playconversation("vtol_reinforcement_1");
  level utility::flag_wait("flag_roof_ground_enemies_2");
  wait 1;
  overlord::playconversation("vtol_reinforcement_2");
  thread function_54a155aa0611cae5();
}

function function_eaac89820cd805ea() {
  for(var_bd35b43c171ba7a0 = 1; true; var_bd35b43c171ba7a0 = 1) {
    level waittill(#"hash_e2db2c6c80297263");
    wait 0.5;

    if(!overlord::function_dce0a14273dfa0a8()) {
      overlord::function_be2d6dc71f97faa6("vtol_bombing_" + var_bd35b43c171ba7a0);
      var_bd35b43c171ba7a0 += 1;

      if(var_bd35b43c171ba7a0 > 4) {}
    }
  }
}

function function_54a155aa0611cae5() {
  level utility::flag_set("flag_vo_emp_plan_wait");
  level waittill(#"hash_579fd1702d3a0678");
  overlord::playconversation("vtol_shields_up");
  utility::flag_set("flag_plant_emp_vo_finished");
}

function function_67d5bc2ad61d01da() {
  level notify(#"hash_579fd1702d3a0678");
  level endon(#"hash_579fd1702d3a0678");

  if(!utility::flag("flag_vo_emp_plan_wait")) {
    utility::flag_set("flag_plant_emp_vo_finished");
  }

  nags = ["nag_emp_1", "nag_emp_2", "nag_emp_3"];
  thread function_e912963a5aaf5005(nags, "flag_vo_emp_planting", 45, 30);
  level waittill(#"notetrack_vo_en12_initiating");
  overlord::function_be2d6dc71f97faa6("initiating_en12_charge");
  level utility::flag_wait("flag_vo_emp_planted");
  overlord::playconversation("en12_charging");
  level utility::flag_wait("flag_vo_halfway_charged");
  overlord::function_be2d6dc71f97faa6("charging_50_percent");
  level utility::flag_wait("flag_vo_position_for_exfil");
  overlord::playconversation("colonel_tell_that_transport");
  level utility::flag_wait("flag_vo_emp_charged");
  overlord::function_be2d6dc71f97faa6("en12_charge_activate");
  level utility::flag_wait("flag_emp_animation_completed");
  overlord::playconversation("it_worked");
  level utility::flag_wait("flag_vtol_crash_done");
  overlord::playconversation("vtol_defeated");
  level utility::flag_set("flag_vtol_defeated_vo_complete");
  level utility::flag_wait("flag_vo_roof_exfil");
  overlord::playconversation("theres_our_ride", undefined, 1);
  wait 0.3;
  level utility::flag_set("flag_exfil_vo_complete");
}

function function_f1bfea74e3ea1ceb() {
  level utility::flag_wait("flag_vo_roof_boss_reinforced_hull");
  overlord::playconversation("vtol_reinforced_hull");
}

function function_e912963a5aaf5005(nags, endflag, waittime, var_6bbf401b692077da) {
  level endon(#"hash_bc93fe3c0f35bfcb");
  childthread function_2884c73b4e25481c(endflag);

  foreach(var_d6e416c773c775b0 in nags) {
    wait waittime;
    overlord::function_be2d6dc71f97faa6(var_d6e416c773c775b0);
    waittime += var_6bbf401b692077da;
  }
}

function function_2884c73b4e25481c(endflag) {
  level utility::flag_wait(endflag);
  level notify(#"hash_bc93fe3c0f35bfcb");
}