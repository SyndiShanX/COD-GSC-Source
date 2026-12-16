/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b6e1b91bd537d5b.gsc
*********************************************/

#using scripts\mp\overlord.gsc;
#using script_2ac9beb1e2a3768f;
#using script_66878054d141dbc0;
#using scripts\anim\dialogue;
#using scripts\common\utility;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;

#namespace namespace_9ecaa3f24c4e395f;

function function_8cf7281eaa34cdc4() {
  if(!isDefined(level.var_9c41f1acfdbfd4cc)) {
    level.var_9c41f1acfdbfd4cc = spawnStruct();
    level.var_9c41f1acfdbfd4cc.team = "allies";
    level.var_9c41f1acfdbfd4cc.name = "David";
  }

  if(!isDefined(level.operator)) {
    level.operator = spawnStruct();
    level.operator.team = "allies";
    level.operator.name = "Hero";
  }

  if(!isDefined(level.ambience)) {
    level.ambience = spawnStruct();
    level.ambience.name = "";
  }
}

function function_76802eae64efc074() {
  level endon(#"flag_central_player_entered_space");
  level utility::flag_wait("flag_intro_encounter_start");
  wait 3;
  overlord::playconversation("guild_intro_start");
  utility::flag_set("flag_stealth_vo_said");
  utility::flag_wait("flag_atrium1_stealth_broke");
  wait 1.5;
  overlord::playconversation("guild_intro_combat_goinghot");
  wait 1;
  overlord::playconversation("enter_atrium");
  utility::flag_wait("flag_atrium_encounter_done");
  wait 1.6;
  overlord::playconversation("atrium1_complete_alldead");
}

function function_31edf6edcc0d5b29() {
  level endon(#"flag_atrium1_stealth_broke");
  level endon(#"hash_757abb83cf4d1d1b");
  struct = utility::getStruct("twoguard_struct_intro", "targetname");
  level thread twoguard_struct_intro(struct);
  trig = getEnt("trig_twoguard_intro", "targetname");
  trig waittill(#"trigger");
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guif_maniskaganaslavedriv", "twoguard_struct_intro");
  wait 1;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guia_alotbutshesaidweregu", "twoguard_struct_intro");
  wait 1;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guif_yeahyeahshesalwaysta", "twoguard_struct_intro");
}

function twoguard_struct_intro(struct) {
  ai = getaiarrayinradius(struct.origin, 128);
  utility::array_thread(ai, &function_880c551c3b291b82);
}

function function_ddca16a1d42a4c14(struct) {
  ai = getaiarrayinradius(struct.origin, 128);
  utility::array_thread(ai, &function_1a9efde59cdf89d4);
}

function function_880c551c3b291b82() {
  self waittill(#"death");
  level notify(#"hash_757abb83cf4d1d1b");
}

function function_1a9efde59cdf89d4() {
  self waittill(#"death");
  level notify(#"hash_74321ce63d5ff6c5");
}

function function_992fc75ffb5cde03() {
  level endon(#"flag_atrium1_stealth_broke");
  level endon(#"hash_74321ce63d5ff6c5");
  struct = utility::getStruct("three_guard_struct_intro", "targetname");
  level thread function_ddca16a1d42a4c14(struct);
  trig = getEnt("trig_threeguard_intro", "targetname");
  trig waittill(#"trigger");
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guig_youhearanythingfromt", "three_guard_struct_intro");
  wait 1;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guif_nahtheyvebeensuperti", "three_guard_struct_intro");
  wait 1;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guie_youthinkitsjustsomek", "three_guard_struct_intro");
  wait 0.6;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guig_nahiheardtheybrought", "three_guard_struct_intro");
  wait 0.8;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guie_noshitwellbiochemist", "three_guard_struct_intro");
  wait 0.6;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guif_bionicsmaybelikecybe", "three_guard_struct_intro");
  wait 0.9;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guig_hellidgoforsomeupgra", "three_guard_struct_intro");
  wait 1;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guie_metoohundredpercent", "three_guard_struct_intro");
  wait 0.5;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guif_notmemanthatkindathi", "three_guard_struct_intro");
  wait 0.6;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guig_wuss", "three_guard_struct_intro");
  wait 0.5;
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_guia_chuckle", "three_guard_struct_intro");
}

function function_cb8d3d0fb7f83140() {
  overlord::function_be2d6dc71f97faa6("searching_enemies_left");
}

function function_24e07a8dafd4edfa() {
  level endon(#"flag_central_player_exiting");
  level utility::flag_wait("flag_central_encounter_start");
  thread function_1557bea1390ec1ae();
  thread function_25e7e6b7b6f65efe();
  thread function_c38c273a4357984d();
  thread function_6cfbce6b99a02394();
  thread function_4f9dd18af778eae7();
  level utility::flag_wait("flag_central_player_entered_space");
  overlord::function_be2d6dc71f97faa6("guild_presentation_soundstage");
  wait 1;
  level utility::flag_set("flag_central_initial_vo_done");
  wait 1.5;
  thread namespace_ffc8435b0f244783::function_f098c4894a2adcfa();
  function_bff5063e5cb50c64("dx_wc_mleo_scrn_oney_thankstoyoutheguilds_01", "pa_struct_stage");
  wait 1;
  level utility::flag_set("flag_stage_bots_vo_done");
  level utility::flag_wait("flag_central_guild_bots_dead");
  wait 20;
  overlord::function_be2d6dc71f97faa6("guild_destroy_nodes_done");
}

function function_1557bea1390ec1ae() {
  level endon(#"flag_central_player_entered_space");
  overlord::playconversation("guild_atrium");
  level utility::flag_set("flag_connection_puzzle_vo_said");
  level utility::flag_wait("flag_presentation_puzzle_opened");
  overlord::playconversation("guild_presentation_hack");
}

function function_25e7e6b7b6f65efe() {
  level thread function_1cd6e26e2a62b10a();
  level endon(#"flag_presentation_ff_destroyed");
  level utility::flag_wait("flag_central_player_exiting");
  wait 1;
  overlord::function_be2d6dc71f97faa6("guild_forcefield_eliminate");
  wait 10;
  level utility::flag_set("flag_presentation_ff_nag_said");
  overlord::function_be2d6dc71f97faa6("guild_forcefield_kill_power");
  wait 5;
  overlord::function_be2d6dc71f97faa6("guild_forcefield_follow_wires");
  wait 5;
  overlord::function_be2d6dc71f97faa6("guild_forcefield_far_side");
  wait 5;
  overlord::function_be2d6dc71f97faa6("guild_forcefield_shoot_power");
}

function function_1cd6e26e2a62b10a() {
  level utility::flag_wait("flag_presentation_ff_destroyed");
  overlord::playconversation("ff_destroyed");
}

function function_c38c273a4357984d() {
  level utility::flag_wait("flag_stage_bots_activated");
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_gpa1_securityprotocolacti", "pa_struct_stage");
  overlord::function_be2d6dc71f97faa6("guild_presentation_machines_active");
  overlord::function_be2d6dc71f97faa6("guild_presentation_machines_clear");
}

function function_6cfbce6b99a02394() {
  level endon(#"flag_presentation_ff_destroyed");
  level utility::flag_wait("flag_central_player_exiting");
  wait 0.5;
  overlord::playconversation("guild_destroy_nodes_reinforcements");
}

function function_4f9dd18af778eae7() {
  level utility::flag_wait("flag_central_guild_bots_dead");
  wait 1;
  overlord::playconversation("guild_presentation_post_combat");
}

function function_8502c26b5c1ac5f4() {
  level utility::flag_wait("flag_central_nodes_interact_used");
  level endon(#"flag_central_node_damaged");
  wait 20;
  overlord::playconversation("guild_destroy_nodes_nag");
}

function function_e8cd5e78115a7b7b() {
  level endon(#"flag_central_nodes_destroyed");
  level waittill(#"hash_446bd2704ac8667d");
}

function function_eb8dcfcada984e40() {
  level.var_6f1a5d8af14fe5b1 = [];
  level.var_6f1a5d8af14fe5b1[level.var_6f1a5d8af14fe5b1.size] = "dx_wc_mleo_scrn_oney_theguildwillbringpea";
  level.var_6f1a5d8af14fe5b1[level.var_6f1a5d8af14fe5b1.size] = "dx_wc_mleo_scrn_oney_powerrestswiththosew";
  level.var_6f1a5d8af14fe5b1[level.var_6f1a5d8af14fe5b1.size] = "dx_wc_mleo_scrn_oney_withyourhardworktheg";
  level.var_6f1a5d8af14fe5b1[level.var_6f1a5d8af14fe5b1.size] = "dx_wc_mleo_scrn_oney_togetherweareforging";
  level.var_6f1a5d8af14fe5b1[level.var_6f1a5d8af14fe5b1.size] = "dx_wc_mleo_scrn_oney_whensecuritymatterst";
  var_c19ad3d3d543124e = getnoentvolumearray("guild_facility_tv_triggers", "targetname");

  foreach(var_ab93a709786be209 in var_c19ad3d3d543124e) {
    var_ab93a709786be209 thread function_e5155030a5aebde0();
  }
}

function function_e5155030a5aebde0() {
  self waittill(#"trigger");
  var_ed92d3edd3eded9 = utility::getStruct(self.target);

  if(isDefined(var_ed92d3edd3eded9.script_noteworthy)) {
    vo = var_ed92d3edd3eded9.script_noteworthy;
  } else {
    vo = utility::array_random(level.var_6f1a5d8af14fe5b1);
    level.var_6f1a5d8af14fe5b1 = arrayremove(level.var_6f1a5d8af14fe5b1, vo);
  }

  if(utility::cointoss()) {
    snd::play("evt_leo_guild_jingle", var_ed92d3edd3eded9.targetname);
    wait 2.5;
  }

  function_bff5063e5cb50c64(vo, var_ed92d3edd3eded9.targetname);
}

function function_a6f99e9f9c59f406() {
  level endon(#"flag_leo_macguffin_igc_start");
  thread function_738712d5faa5fa22();
  level utility::flag_wait("flag_labs_start_vignettes");
  overlord::playconversation("guild_labs_scientists");
  thread function_1420feba1e607c43();
  thread function_be132ac8dfd64343();
  level utility::flag_wait("flag_guild_labs_player_near_exit");
  overlord::function_be2d6dc71f97faa6("guild_labs_end");
}

function function_738712d5faa5fa22() {
  level endon(#"flag_labs_security_ff_destroyed");
  level endon(#"flag_guild_labs_player_entered_office");
  level utility::flag_wait("flag_labs_forcefields_start");
  wait 2;
  overlord::function_be2d6dc71f97faa6("guild_forcefield_cut_power");
  wait 10;
  overlord::function_be2d6dc71f97faa6("guild_forcefield_get_through");
  wait 10;
  overlord::function_be2d6dc71f97faa6("guild_forcefield_check_security");
}

function function_1420feba1e607c43() {
  level endon(#"flag_leo_macguffin_igc_start");
  level utility::flag_wait("flag_guild_labs_player_near_vats");
  overlord::playconversation("guild_labs_vats");
}

function function_be132ac8dfd64343() {
  level endon(#"flag_leo_macguffin_igc_start");
  level utility::flag_wait("flag_guild_labs_player_near_bodies");
  overlord::playconversation("guild_labs_bodies");
}

function function_78d45029af357e6a() {
  wait 1;
  overlord::playconversation("guild_quantum_enter");
  level utility::flag_wait("facility_macguffin_core_tried");
  function_bff5063e5cb50c64("dx_wc_mleo_lprc_gpa1_noaccesslockdowninef", "quantum_hatch_struct");
  overlord::playconversation("guild_quantum_core_tried");
  level utility::flag_wait("flag_quantum_one_console_interacted");
  overlord::function_be2d6dc71f97faa6("guild_hacking_protocols");
  level utility::flag_wait("flag_quantum_one_console_overriden");
  overlord::playconversation("guild_quantum_first_terminal");
  thread function_4d2a8803120b0263();
}

function function_667070c25a48438e() {
  level endon(#"hash_4769c5989f8bd1ae");
  level endon(#"facility_macguffin_item_ready");
  wait 30;
  overlord::function_be2d6dc71f97faa6("guild_forcefield_way_up");
  wait 20;
  overlord::function_be2d6dc71f97faa6("guild_forcefield_climb_up");
}

function function_4d2a8803120b0263() {
  level endon(#"facility_macguffin_item_ready");
  wait 20;
  overlord::function_be2d6dc71f97faa6("guild_quantum_nag");
}

function function_e809568876c590f8() {
  overlord::playconversation("guild_quantum_drive_exposed");
  level utility::flag_wait("facility_macguffin_core_item_acquired");
  overlord::function_be2d6dc71f97faa6("guild_quantum_bots_spawned");
  level utility::flag_wait("facility_macguffin_core_start_plant");
  wait 1;
  overlord::playconversation("guild_quantum_grabbed_drive");
  thread function_259e6ff864b3d275();
  level utility::flag_wait("flag_quantum_one_explosive_planted");
  overlord::function_be2d6dc71f97faa6("guild_quantum_first_explosive");
  level utility::flag_wait("flag_quantum_two_explosives_planted");
  overlord::function_be2d6dc71f97faa6("guild_quantum_second_explosive");
  level utility::flag_wait("flag_quantum_three_explosives_planted");
  overlord::function_be2d6dc71f97faa6("guild_quantum_third_explosive");
  level utility::flag_wait("flag_quantum_all_explosives_planted");
  overlord::function_be2d6dc71f97faa6("guild_quantum_all_explosives");
}

function function_259e6ff864b3d275() {
  level endon(#"flag_quantum_all_explosives_planted");
  wait 20;
  overlord::playconversation("guild_quantum_explosives_nag_1");
  wait 20;
  overlord::playconversation("guild_quantum_explosives_nag_2");
  wait 20;
  overlord::playconversation("guild_quantum_explosives_nag_3");
}

function function_94fcafe7f38c8407() {
  level utility::flag_wait("flag_labs_escape_encounter_start");
  wait 5;
  overlord::function_be2d6dc71f97faa6("guild_escape_1_lotta_guys");
  wait 5;
  overlord::playconversation("guild_escape_1_combat");
  level utility::flag_wait("flag_escape_1_door_1_closed");
  thread function_bff5063e5cb50c64("dx_wc_mleo_lprc_gpa1_alertsecuritybreachd", "pa_struct_labs");
  overlord::function_be2d6dc71f97faa6("guild_labs_hard_lock");
  level utility::flag_wait("flag_escape_1_door_3_closed");
  wait 0.5;
  overlord::playconversation("guild_escape_1_doors");
}

function function_d49675d525105897() {}

function function_45e8bdf7946d2ae7() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance childthread function_5a618ffb1ca251c4();
}

function function_5a618ffb1ca251c4() {
  level endon(#"facility_escape_2_complete");
  level utility::flag_set("flag_nm_gassed");
  overlord::playconversation("guild_post_cradle_hall");
  function_bff5063e5cb50c64("dx_wc_mleo_lptc_gpa1_containmentbreachall", "pa_struct_cradle");
  overlord::playconversation("guild_containment_failure");
  level utility::flag_wait("flag_central_escape_enemies_spawned");
  overlord::playconversation("guild_exfil_cradle_react");
  level utility::flag_wait("flag_central_escape_enemies_spawned_2");
  overlord::playconversation("guild_exfil_cradle_react_2");
  wait 1;
  overlord::playconversation("guild_exfil_menendez_react");
  childthread function_f4e889b1fce69e0a();
  level utility::flag_wait("flag_atrium_escape_encounter_start");
  wait 2;
  overlord::playconversation("guild_exfil_menendez_thats_enough");
  childthread function_b67530aa14985ceb();
  level utility::flag_wait("flag_escape_2_player_near_nic_exit");
  overlord::function_be2d6dc71f97faa6("guild_exfil_exit");
  level utility::flag_wait("flag_escape_2_player_near_nic_exit");
  overlord::playconversation("guild_nic_transition");
  level utility::flag_wait("flag_escape_2_player_in_trippy_hall");
  overlord::function_be2d6dc71f97faa6("guild_exfil_levels_spiking");
}

function function_ab00d45482a86e6() {
  central_to_cradle_door = getEnt("central_to_cradle_door", "script_noteworthy");
  central_to_cradle_door waittill(#"trigger");
}

function function_f4e889b1fce69e0a() {
  level endon(#"flag_atrium_escape_encounter_start");
  wait 15;
  overlord::playconversation("guild_didnt_forget");
}

function function_b67530aa14985ceb() {
  level endon(#"flag_escape_2_player_in_trippy_hall");
  wait 10;
  overlord::playconversation("guild_exfil_menendez_dont_listen");
}

function function_8532b0cfc0c248a(agent) {
  lines = ["dx_wc_mleo_lptc_guia_ahhahhhhnofuck", "dx_wc_mleo_lptc_guia_gahhhhh", "dx_wc_mleo_lptc_guia_ahhhhhhhwhatthefuck", "dx_wc_mleo_lptc_guia_getawayfrommeaghhh", "dx_wc_mleo_lptc_guie_nononoo", "dx_wc_mleo_lptc_guie_whatthefuckareyoudoi", "dx_wc_mleo_lptc_guie_wahhhhh", "dx_wc_mleo_lptc_guie_ohgodahhhhhh"];
  alias = utility::array_random(lines);
  agent dialogue::say(alias);
}

function function_115cf73d8205c888(agent) {
  lines = ["dx_wc_mleo_lptc_guif_fuckingkillyougrahh", "dx_wc_mleo_lptc_guif_diediegrahh", "dx_wc_mleo_lptc_guif_graghhhh", "dx_wc_mleo_lptc_guif_gahhgraaghhhh", "dx_wc_mleo_lptc_guif_ahhhhhhhh", "dx_wc_mleo_lptc_guig_fuckingpieceofgrahhh", "dx_wc_mleo_lptc_guig_killgrahhallyou", "dx_wc_mleo_lptc_guig_aghhhhh"];
  alias = utility::array_random(lines);
  agent dialogue::say(alias);
}

function function_5bd091dd6159ca17() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance childthread function_589647bdbe1df774();
  level utility::flag_set("flag_nm_jungle_start");
}

function function_589647bdbe1df774() {
  wait 1;
  overlord::playconversation("jungle_intro");
  level utility::flag_set("jungle_intro_vo_complete");
  wait 2;

  if(!utility::flag("flag_jungle_intro_player_has_ability")) {
    overlord::playconversation("jungle_intro_ability_crate");
    wait 2;
  }

  overlord::playconversation("jungle_intro_floating_rocks");
}

function function_b14917005280c04e(var_ca908a6a83b8fb50) {
  self endon(#"death");
  var_e37202d52b131f70 = [];
  var_e37202d52b131f70[var_e37202d52b131f70.size] = "dx_wc_mleo_lcbt_mend_sufferdavidsuffernow";
  var_e37202d52b131f70[var_e37202d52b131f70.size] = "dx_wc_mleo_lcbt_mend_thereisnoescapingme";
  var_e37202d52b131f70[var_e37202d52b131f70.size] = "dx_wc_mleo_lcbt_mend_iamwithyounowforever";
  var_e37202d52b131f70[var_e37202d52b131f70.size] = "dx_wc_mleo_lcbt_mend_areyousureyousawthel";
  var_e37202d52b131f70[var_e37202d52b131f70.size] = "dx_wc_mleo_lcbt_mend_iwillnotgoquietly";
  var_e37202d52b131f70[var_e37202d52b131f70.size] = "dx_wc_mleo_lcbt_mend_youwillnotforgetme";
  var_e37202d52b131f70[var_e37202d52b131f70.size] = "dx_wc_mleo_lcbt_mend_ifeelyourfeardavid";
  var_e37202d52b131f70[var_e37202d52b131f70.size] = "dx_wc_mleo_lcbt_mend_yourlineiscursed";
  var_e37202d52b131f70[var_e37202d52b131f70.size] = "dx_wc_mleo_lcbt_mend_iwillnotletyourest";
  var_10930a70287a7731 = var_e37202d52b131f70;
  var_54895679b8e8f90d = undefined;

  if(isDefined(var_ca908a6a83b8fb50)) {
    level utility::flag_wait(var_ca908a6a83b8fb50);
  }

  randomfloatrange(3.5, 5.5);

  while(true) {
    arrayrandomize(var_10930a70287a7731);
    vo = utility::array_random(var_10930a70287a7731);

    if(vo == var_54895679b8e8f90d) {
      while(true) {
        vo = utility::array_random(var_10930a70287a7731);

        if(vo != var_54895679b8e8f90d) {
          break;
        }

        waitframe();
      }
    }

    dialogue::say(vo);
    var_54895679b8e8f90d = vo;
    var_10930a70287a7731 = arrayremove(var_10930a70287a7731, vo);

    if(var_10930a70287a7731.size == 0) {
      var_10930a70287a7731 = var_e37202d52b131f70;
    }

    wait randomintrange(12, 14);
  }
}

function function_4bce3beb25d647f9(var_eba9fd7be4379cf9, var_ca908a6a83b8fb50) {
  if(isDefined(var_ca908a6a83b8fb50)) {
    level utility::flag_wait(var_ca908a6a83b8fb50);
  }

  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", 3, undefined, level.players, undefined, undefined, 1);

  if(isDefined(var_eba9fd7be4379cf9)) {
    overlord::playconversation(var_eba9fd7be4379cf9);
  }
}

function function_d80456549097a669() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance childthread function_b89d06aa6ff8fcca();
}

function function_b89d06aa6ff8fcca() {
  overlord::playconversation("jungle_village_intro_nicaragua");
  level utility::flag_wait("flag_jungle_village_combat_start");
  wait 2;
  overlord::playconversation("jungle_village_guild_appears");
  level thread function_3418632cf58a4fb6();
  level utility::flag_wait_any("flag_jungle_village_hill_enc_retreat", "flag_jungle_village_start_first_machete_attack");
  level utility::flag_set("flag_nm_machete_comment");
  var_43535a0cd101c76b = utility::function_30dbabe3200518b("machete_target_tutorial", #targetname);

  while(true) {
    var_8a9d308345320821 = var_43535a0cd101c76b getscriptablepartstate("impact", 1);

    if(var_8a9d308345320821 == "show") {
      break;
    }

    wait 0.5;
  }

  overlord::playconversation("jungle_village_machete_attack");
  level utility::flag_wait("flag_jungle_village_second_machete_attack");
  overlord::function_be2d6dc71f97faa6("jungle_village_second_machete_attack");
  level utility::flag_wait("flag_jungle_village_center_approach_enc_spawn");
  overlord::playconversation("jungle_village_combat_banter");
  level utility::flag_wait("flag_jungle_village_center_enc_spawn");
  overlord::function_be2d6dc71f97faa6("jungle_village_making_progress");
  level utility::flag_wait("jungle_village_combat_done");
  overlord::playconversation("jungle_village_combat_done");
}

function function_3418632cf58a4fb6() {
  level endon(#"flag_jungle_village_hill_enc_retreat");
  level utility::flag_wait("flag_jungle_village_first_kill");
  overlord::playconversation("jungle_village_taking_out_guild_enemies");
}

function function_a1ae4f6c7232a3e7() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance childthread function_f34e414d8396aac4();
  function_53ad5f2b62284499();
  function_276cd63e44b103b2();
  function_357d9a5c08dc58be();
  function_24bc62d309c352e8();
  function_94980c1bbf96a6bd();
}

function function_f34e414d8396aac4() {
  wait 1;
  overlord::function_be2d6dc71f97faa6("menendez_battle_start");
  level utility::flag_set("menendez_said_opening_line");
}

function function_53ad5f2b62284499() {
  level.var_fe9f3dc96b8294f4 = [];
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_ifeelyourfeardavid";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_thiswillbetheendofyo";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_makeyourpeacewithdea";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_iwillnotletyourest";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_thereisnoescapingme";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_iamwithyounowforever";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_yourlineiscursed";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_hahaha";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_ahahaha";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_hahahaha";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_ahahahaha";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_hahahahaha";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_ahahahahaha";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_hehhehhehhehheh";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_hehhehhehhehhehheh";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_ohhohhohhahaha";
  level.var_fe9f3dc96b8294f4[level.var_fe9f3dc96b8294f4.size] = "dx_wc_mleo_lcbt_mend_ohhohhohhahahaha";
}

function function_a641d59919b24d4d() {
  if(level.var_fe9f3dc96b8294f4.size < 1) {
    function_53ad5f2b62284499();
  }

  if(!utility::flag("flag_played_first_menendez_cant_be_hurt_line")) {
    utility::flag_set("flag_played_first_menendez_cant_be_hurt_line");
    vo = level.var_fe9f3dc96b8294f4[0];
    level.var_fe9f3dc96b8294f4 = arrayremove(level.var_fe9f3dc96b8294f4, vo);
  } else {
    vo = utility::array_random(level.var_fe9f3dc96b8294f4);
    level.var_fe9f3dc96b8294f4 = arrayremove(level.var_fe9f3dc96b8294f4, vo);
  }

  level.Menendez waittill(#"teleport_done");

  if(level.Menendez.var_a12c1158c80b4d33) {
    return;
  }

  level.Menendez dialogue::say(vo);
}

function function_276cd63e44b103b2() {
  level.var_a274327ad123708b = [];
  level.var_a274327ad123708b[level.var_a274327ad123708b.size] = "dx_wc_mleo_lcbt_mend_hahaha";
  level.var_a274327ad123708b[level.var_a274327ad123708b.size] = "dx_wc_mleo_lcbt_mend_ahahaha";
  level.var_a274327ad123708b[level.var_a274327ad123708b.size] = "dx_wc_mleo_lcbt_mend_hahahaha";
  level.var_a274327ad123708b[level.var_a274327ad123708b.size] = "dx_wc_mleo_lcbt_mend_ahahahaha";
  level.var_a274327ad123708b[level.var_a274327ad123708b.size] = "dx_wc_mleo_lcbt_mend_hahahahaha";
  level.var_a274327ad123708b[level.var_a274327ad123708b.size] = "dx_wc_mleo_lcbt_mend_ahahahahaha";
  level.var_a274327ad123708b[level.var_a274327ad123708b.size] = "dx_wc_mleo_lcbt_mend_hehhehhehhehheh";
  level.var_a274327ad123708b[level.var_a274327ad123708b.size] = "dx_wc_mleo_lcbt_mend_hehhehhehhehhehheh";
  level.var_a274327ad123708b[level.var_a274327ad123708b.size] = "dx_wc_mleo_lcbt_mend_ohhohhohhahaha";
  level.var_a274327ad123708b[level.var_a274327ad123708b.size] = "dx_wc_mleo_lcbt_mend_ohhohhohhahahaha";
}

function function_c832989d0bf1b212() {
  if(level.var_a274327ad123708b.size < 1) {
    function_276cd63e44b103b2();
  }

  vo = utility::array_random(level.var_a274327ad123708b);
  level.var_a274327ad123708b = arrayremove(level.var_a274327ad123708b, vo);
  level.Menendez waittill(#"teleport_done");
  level.Menendez dialogue::say(vo);
}

function function_357d9a5c08dc58be() {
  level.var_428861369ef3c321 = [];
  level.var_428861369ef3c321[level.var_428861369ef3c321.size] = "dx_wc_mleo_lcbt_mend_arisesoldiersitistim";
  level.var_428861369ef3c321[level.var_428861369ef3c321.size] = "dx_wc_mleo_lcbt_mend_iwillbringyousuchpai";
  level.var_428861369ef3c321[level.var_428861369ef3c321.size] = "dx_wc_mleo_lcbt_mend_thesemonstersfightfo";
  level.var_428861369ef3c321[level.var_428861369ef3c321.size] = "dx_wc_mleo_lcbt_mend_cometomeyoumonstrous";
  level.var_428861369ef3c321[level.var_428861369ef3c321.size] = "dx_wc_mleo_lcbt_mend_riseupanddomybidding";
  level.var_428861369ef3c321[level.var_428861369ef3c321.size] = "dx_wc_mleo_lcbt_mend_comecomeanddoyourblo";
  level.var_428861369ef3c321[level.var_428861369ef3c321.size] = "dx_wc_mleo_lcbt_mend_awakenandshedsomeblo";
  level.var_428861369ef3c321[level.var_428861369ef3c321.size] = "dx_wc_mleo_lcbt_mend_thatsitfightfightfor";
  level.var_428861369ef3c321[level.var_428861369ef3c321.size] = "dx_wc_mleo_lcbt_mend_youllneverleaveherea";
  level.var_428861369ef3c321[level.var_428861369ef3c321.size] = "dx_wc_mleo_lcbt_mend_myforcesareendless";
}

function function_84f64aba9bceb39c() {
  if(level.var_428861369ef3c321.size < 1) {
    function_357d9a5c08dc58be();
  }

  if(!utility::flag("flag_played_first_menendez_summoning_line")) {
    utility::flag_set("flag_played_first_menendez_summoning_line");
    vo = level.var_428861369ef3c321[0];
    level.var_428861369ef3c321 = arrayremove(level.var_428861369ef3c321, vo);
  } else {
    vo = utility::array_random(level.var_428861369ef3c321);
    level.var_428861369ef3c321 = arrayremove(level.var_428861369ef3c321, vo);
  }

  level.Menendez dialogue::say(vo);
  level.Menendez notify(#"said_vo_line");
}

function function_24bc62d309c352e8() {
  level.var_3b1fbdf7e84ead3 = [];
  level.var_3b1fbdf7e84ead3[level.var_3b1fbdf7e84ead3.size] = "dx_wc_mleo_lcbt_mend_bladesfalltotheearth";
  level.var_3b1fbdf7e84ead3[level.var_3b1fbdf7e84ead3.size] = "dx_wc_mleo_lcbt_mend_imgoingtocutyouthefu";
  level.var_3b1fbdf7e84ead3[level.var_3b1fbdf7e84ead3.size] = "dx_wc_mleo_lcbt_mend_youwillbeslicedtorib";
  level.var_3b1fbdf7e84ead3[level.var_3b1fbdf7e84ead3.size] = "dx_wc_mleo_lcbt_mend_iwillslityourgoddamn";
  level.var_3b1fbdf7e84ead3[level.var_3b1fbdf7e84ead3.size] = "dx_wc_mleo_lcbt_mend_fallfallnow";
  level.var_3b1fbdf7e84ead3[level.var_3b1fbdf7e84ead3.size] = "dx_wc_mleo_lcbt_mend_illsliceyoufromearto";
}

function function_bafe23e84f513772() {
  if(level.var_3b1fbdf7e84ead3.size < 1) {
    function_24bc62d309c352e8();
  }

  if(!utility::flag("flag_played_first_menendez_machete_line")) {
    utility::flag_set("flag_played_first_menendez_machete_line");
    vo = level.var_3b1fbdf7e84ead3[0];
    level.var_3b1fbdf7e84ead3 = arrayremove(level.var_3b1fbdf7e84ead3, vo);
  } else {
    vo = utility::array_random(level.var_3b1fbdf7e84ead3);
    level.var_3b1fbdf7e84ead3 = arrayremove(level.var_3b1fbdf7e84ead3, vo);
  }

  level.Menendez dialogue::say(vo);
  level.Menendez notify(#"said_vo_line");
}

function function_810032fd4c26542c() {
  if(!isDefined(level.var_8d21d3de30793054)) {
    level.var_8d21d3de30793054 = 8;
  }

  if(level.var_8d21d3de30793054 > 0) {
    overlord::playconversation("jungle_mansion_defend_ally_machete_" + level.var_8d21d3de30793054);
    level.var_8d21d3de30793054--;
    wait 1;
  }

  if(!isDefined(level.var_4c50b3db0f00beab)) {
    level.var_4c50b3db0f00beab = 1;
  }

  overlord::playconversation("jungle_mansion_defend_machetes_falling_" + level.var_4c50b3db0f00beab);

  if(level.var_4c50b3db0f00beab > 4) {
    level.var_4c50b3db0f00beab = 1;
    return;
  }

  level.var_4c50b3db0f00beab++;
}

function function_a65dfef372c1f7be() {
  level endon(#"hash_aab34fe95e899cdf");

  while(true) {
    level utility::flag_wait("all_machetes_landed");
    level utility::flag_clear("all_machetes_landed");
    overlord::playconversation("jungle_mansion_defend_machete_pickup_nag_1");
    level utility::flag_wait("all_machetes_landed");
    level utility::flag_clear("all_machetes_landed");
    overlord::playconversation("jungle_mansion_defend_machete_pickup_nag_2");
    level utility::flag_wait("all_machetes_landed");
    level utility::flag_clear("all_machetes_landed");
    overlord::playconversation("jungle_mansion_defend_machete_pickup_nag_3");
  }
}

function function_8c2446115a20c61f() {
  level endon(#"hash_2e8affb0a8181c9c");
  nag = 1;

  while(true) {
    level waittill(#"hash_aab34fe95e899cdf");
    overlord::playconversation("jungle_mansion_defend_machete_use_nag_" + nag);

    if(nag > 5) {
      nag = 1;
    } else {
      nag++;
    }

    wait 10;
  }
}

function function_94980c1bbf96a6bd() {
  level.var_8e31e1aade8004e8 = [];
  level.var_8e31e1aade8004e8[level.var_8e31e1aade8004e8.size] = "dx_wc_mleo_lcbt_mend_imbaaack";
  level.var_8e31e1aade8004e8[level.var_8e31e1aade8004e8.size] = "dx_wc_mleo_lcbt_mend_cantgetridofmethatea";
  level.var_8e31e1aade8004e8[level.var_8e31e1aade8004e8.size] = "dx_wc_mleo_lcbt_mend_iwillalwayscomeback";
  level.var_8e31e1aade8004e8[level.var_8e31e1aade8004e8.size] = "dx_wc_mleo_lcbt_mend_illneverstaydead";
  level.var_8e31e1aade8004e8[level.var_8e31e1aade8004e8.size] = "dx_wc_mleo_lcbt_mend_asalwaysireturn";
}

function function_a23c5819c07794c4() {
  if(!isDefined(level.var_51f2c89bc319f8bd)) {
    level.var_51f2c89bc319f8bd = 1;
  }

  overlord::playconversation("jungle_mansion_defend_menendez_hit_" + level.var_51f2c89bc319f8bd);
  thread function_8d316e797eb4240(level.var_51f2c89bc319f8bd);

  if(level.var_51f2c89bc319f8bd > 4) {
    level.var_51f2c89bc319f8bd = 1;
  } else {
    level.var_51f2c89bc319f8bd++;
  }

  level.Menendez waittill(#"teleport_done");

  if(level.var_8e31e1aade8004e8.size < 1) {
    return;
  }

  vo = utility::array_random(level.var_8e31e1aade8004e8);
  level.var_8e31e1aade8004e8 = arrayremove(level.var_8e31e1aade8004e8, vo);
  level.Menendez dialogue::say(vo);
}

function function_8d316e797eb4240(var_bcef8c0fd0cddd5f) {
  if(var_bcef8c0fd0cddd5f > 4) {
    return;
  }

  wait 1;
  overlord::playconversation("jungle_mansion_defend_ally_reinforcement_" + var_bcef8c0fd0cddd5f);
}

function function_1e0ad802a1e58250() {
  if(!isDefined(level.var_43643d2170c118c1)) {
    level.var_43643d2170c118c1 = 1;
  }

  if(level.var_43643d2170c118c1 > 4) {
    return;
  }

  overlord::playconversation("jungle_mansion_defend_ally_missed_" + level.var_43643d2170c118c1);
}

function function_1d1ed620cc2b6a30() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance childthread function_b690d0bbc0f6e7bb();
}

function function_b690d0bbc0f6e7bb() {
  level utility::flag_set("flag_jungle_escape_end_vo_complete");
}

function function_bff5063e5cb50c64(alias, var_e3f9bd1dd3e18f7f) {
  if(!isDefined(var_e3f9bd1dd3e18f7f)) {
    source = level.players[0];
  } else {
    source = utility::getStruct(var_e3f9bd1dd3e18f7f);
  }

  if(!isDefined(source)) {
    iprintlnbold("<dev string:x24>" + var_e3f9bd1dd3e18f7f);

    return;
  }

  ent = spawn("script_origin", source.origin);
  ent dialogue::say(alias);
  ent thread function_fe62d8c07699f5d6();
}

function function_fe62d8c07699f5d6() {
  while(dialogue::is_speaking()) {
    waitframe();
  }

  self delete();
}