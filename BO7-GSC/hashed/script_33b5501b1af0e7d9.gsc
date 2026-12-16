/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_33b5501b1af0e7d9.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_interaction.gsc;
#using script_35efc59124dbb5db;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_575f4843912c9847;

function init() {
  data = {
    #var_5b42e1407bbf2de: function_8043543ddf118a00(), #var_56abf60a02e628e5: function_f58d0aaa0f3417ff()
  };
  level.var_c5f7d1ce60726379.var_1e5d973acb8a3591 = data;
  utility::flag_set(#"hash_1493705bf8ae8a10");
}

function execute(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait(#"hash_1493705bf8ae8a10");
  function_db2a85e7c1b59a61();
  utility::flag_wait_any("papq_truck_engine_started", "open_sesame");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  utility::flag_set("papq_truck_engine_started");
  function_575f4843912c9847(!var_e4988207ae5366a6);
  function_db4d51a2aeb2492a();
}

function private function_f58d0aaa0f3417ff() {
  truck = utility::getent_or_struct("pap_quest_step_2_spawn_node_truck_future", "script_noteworthy");
  var_24530bda17a64b03 = utility::getStruct("pap_quest_step_2_dest_node_truck_future", "script_noteworthy");

  if(!isDefined(truck)) {
    return;
  }

  truck scriptmodelplayanimdeltamotionfrompos("sat_fxanim_zm_truck_mil_move_start", truck.origin, truck.angles);
  truck.var_404b0ba467e79637 = var_24530bda17a64b03;
  var_a0e8aeea51aa070a = getEnt("pap_quest_step_2_collision_truck_future", #script_noteworthy);
  var_a0e8aeea51aa070a linkTo(truck);
  return truck;
}

function private function_8043543ddf118a00() {
  truck = utility::getent_or_struct("pap_quest_step_2_spawn_node_truck_past", "script_noteworthy");
  var_24530bda17a64b03 = utility::getStruct("pap_quest_step_2_dest_node_truck_past", "script_noteworthy");
  var_903fe858e5cacdff = utility::getStruct("pap_quest_step_2_truck_interaction", "script_noteworthy");

  if(!isDefined(truck)) {
    return;
  }

  truck scriptmodelplayanimdeltamotionfrompos("sat_fxanim_zm_truck_mil_move_start", truck.origin, truck.angles);
  truck.var_404b0ba467e79637 = var_24530bda17a64b03;
  truck.interaction = zm_quest::function_91f9590e98d57ff6(var_903fe858e5cacdff.origin, &function_bcb9b1d7bf4c6f7a, &function_1c9f7de28505488e, "small");
  var_a0e8aeea51aa070a = getEnt("pap_quest_step_2_collision_truck_past", #script_noteworthy);
  var_a0e8aeea51aa070a linkTo(truck);
  return truck;
}

function private function_bcb9b1d7bf4c6f7a(player) {
  if(self.in_use || isDefined(player) && player.interactions_disabled || !player function_bccdbbd59f8ae19b()) {
    return;
  }

  self.in_use = 1;
  player val::set("using_papq_truck", "killstreaks", 0);
  player zm_interaction::function_307c21197e0798d4(&"zm_sat_mantis/papq_starting_truck");
  player zm_quest::function_eb3a5a6c3f4f3ba6({
    #var_d7c6a535c5ff30e1: "using_papq_truck"});
  result = player zm_interaction::function_df340931f1a0fe6e(1, self, self.var_cfb168905b4e59ca);
  player zm_quest::function_b94186b3fb991490({
    #var_d7c6a535c5ff30e1: "using_papq_truck"});
  player zm_interaction::function_7c7ed762cd4d0333();

  if(result) {
    zm_quest::function_9170db4686f796e2();
    wait 1;
    utility::flag_set("papq_truck_engine_started");
    thread function_fe70f17765654562(player, level.var_c5f7d1ce60726379.var_1e5d973acb8a3591.var_5b42e1407bbf2de.origin);
    return;
  }

  wait 1;
  self.in_use = 0;
}

function private function_1c9f7de28505488e(interact, player) {
  if(isDefined(player) && player.interactions_disabled || interact.in_use) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  hint = {
    #icon: "alien_perk_engineer", #buttoncallout: &"shared_hintstrings/hint_interact", #description: &"zm_sat_mantis/papq_start_truck", #title: &"zm_sat_mantis/papq_truck", #type: "HINT_BUTTON"};

  if(!player function_bccdbbd59f8ae19b()) {
    hint.aux_text = &"zm_sat_mantis/papq_need_truck_keys";
    hint.interactable = 0;
  }

  return hint;
}

function private function_bccdbbd59f8ae19b() {
  return zm_quest::function_6b5f09e88a4edfce(#"mantis_instruments", 0, #"sat_zm_quest_mantis_papq_truck_keys", self);
}

function private function_575f4843912c9847(var_94829edcf06f8248 = 1) {
  var_5b42e1407bbf2de = level.var_c5f7d1ce60726379.var_1e5d973acb8a3591.var_5b42e1407bbf2de;
  var_56abf60a02e628e5 = level.var_c5f7d1ce60726379.var_1e5d973acb8a3591.var_56abf60a02e628e5;
  var_3fea16a86373191 = zone_manager::function_90e5c3e2272b0130(var_5b42e1407bbf2de.origin);
  var_a0e1b9bb9d1e10e4 = zone_manager::function_90e5c3e2272b0130(var_56abf60a02e628e5.origin);
  var_5b42e1407bbf2de.interaction zm_quest::function_9170db4686f796e2();

  if(var_94829edcf06f8248) {
    var_5b42e1407bbf2de playsoundonmovingent("evt_quest_pap_mantis_truck_unlock");
  }

  var_5b42e1407bbf2de scriptmodelplayanimdeltamotionfrompos("sat_fxanim_zm_truck_mil_move", var_5b42e1407bbf2de.origin, var_5b42e1407bbf2de.angles);
  var_56abf60a02e628e5 scriptmodelplayanimdeltamotionfrompos("sat_fxanim_zm_truck_mil_move", var_56abf60a02e628e5.origin, var_56abf60a02e628e5.angles);
  var_19440a3a023611f5 = getEnt("pap_quest_step_2_collision_truck_past", #script_noteworthy);
  var_ed90a86bbbc8566e = getEnt("pap_quest_step_2_collision_truck_future", #script_noteworthy);
  var_19440a3a023611f5 connectpaths();
  var_ed90a86bbbc8566e connectpaths();
  zone_manager::function_b59ce32b3b1a7b17(var_3fea16a86373191.script_zone_name, 1);
  zone_manager::function_b59ce32b3b1a7b17(var_a0e1b9bb9d1e10e4.script_zone_name, 1);
}

function private function_db2a85e7c1b59a61() {
  if(level zm_sat_mantis::function_80daf2f20b4e6e6d()) {
    return;
  }

  var_5b42e1407bbf2de = level.var_c5f7d1ce60726379.var_1e5d973acb8a3591.var_5b42e1407bbf2de;
  namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_69a26aa656916aca", var_5b42e1407bbf2de, "papq_truck", 150, 1, {
    #var_b8acd07eb7e38c4e: {
      #future: #"hash_a580f6b981b231ff", #past: #"hash_f71e6b42189a1a3c"}, #var_7be076c9078045aa: #"hash_28d63457c71bcedb"});
}

function private function_db4d51a2aeb2492a(params) {
  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_69a26aa656916aca");
}

function private function_fe70f17765654562(player, location) {
  utility::flag_waitopen_all_array(["mantis_vo_twins_banter_active", "end_of_round_vo_playing"]);
  utility::flag_set("mantis_vo_twins_banter_active");
  var_e08e43086d97578a = randomint(2);

  if(var_e08e43086d97578a == 0) {
    playsoundatpos(location, "dx_zm_mpwp_mapp_lvtw_mpp1sttrka1ln1");
    wait 2.5;
    playsoundatpos(location, "dx_zm_mpwp_mapp_detw_mpp1sttrka1ln2");
    wait 3.5;
  } else {
    playsoundatpos(location, "dx_zm_mpwp_mapp_detw_mpp1sttrka2ln1");
    wait 6.5;
    playsoundatpos(location, "dx_zm_mpwp_mapp_lvtw_mpp1sttrka2ln2");
    wait 4;
  }

  player zm_vo::function_8c1a12974bd11f01(#"hash_28d63457c71bcedb", #"bc_flavor_player_positive");
  utility::flag_clear("mantis_vo_twins_banter_active");
}