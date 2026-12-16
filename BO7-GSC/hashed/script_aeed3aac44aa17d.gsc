/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_aeed3aac44aa17d.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_boss_fight.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_rej.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_ee_richtofen.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_63ee16c54ceb8b9;

function private autoexec __init__system__() {
  system::register(#"locust_mq", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_42aabbfc77596f77", 0)) {
    return;
  }

  level.var_7e07a266d5318a7f = spawnStruct();
  zm_quest::register_quest_step(#"locust_mq", #"hash_191e39148b091f7", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"locust_mq", #"boss_fight", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
}

function private post_main() {
  if(!getdvarint(@ "hash_42aabbfc77596f77", 0)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level thread function_fddfe644055041bb();
  zm_quest::function_3c363613c60958f5("mq_encounter_starting");
  zm_save::function_1f44a48caae2acbf();
  utility::flag_wait("onStartGameTypeFinished");
  level thread zm_quest::start_quest(#"locust_mq");

  debug_init();
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_1476479f5c802699();
  utility::flag_wait("mq_step_01");
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_step_01");
  }

  profilestop();
}

function private function_fddfe644055041bb() {
  utility::flag_wait("scriptables_ready");
  var_6bc30692b046164b = utility::getStruct("mq_vi_la");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c817647b7df435b7", var_6bc30692b046164b);
}

function private function_1476479f5c802699() {
  level endon(#"mq_step_01");
  utility::flag_wait("mq_rl_step_05");
  var_6bc30692b046164b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c817647b7df435b7");
  var_774909bfd92a2a52 = spawnscriptable(%"sat_zm_prop_virgil", var_6bc30692b046164b.origin, var_6bc30692b046164b.angles);
  var_774909bfd92a2a52 setscriptablepartstate(#"hash_a009428fda2291ab", #"active");
  namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_c817647b7df435b7", var_774909bfd92a2a52);
  utility::flag_set("mq_step_01");
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  function_dbec36aeacd69af0();
  utility::flag_wait("boss_vote_passed");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_e3aec2d006eaaee5", #"hash_c6726fcf33a632ae");
    utility::flag_clear("mq_bs_show_guidance");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  zm_round_spawning::function_b1aacaee86092345(1, "locust_boss_pause_round_spawning");
  zm_utility::function_d65026d5f7ec85db();
  utility::array_thread(level.players, &namespace_20a35fb89d031e70::function_77bf79da6a2825ec);
  level thread namespace_20a35fb89d031e70::start_boss_fight(1);
  utility::flag_wait("mq_step_02");
  utility::flag_clear("mq_encounter_starting");
  zm_round_spawning::function_b1aacaee86092345(0, "main_quest_pause_spawning");
  zm_quest::function_4eefe6de31f5ddab(#"locust_mq", #"quest_complete", 1);
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_step_02");
  }

  terminal = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b7a3714875e632df");
  terminal setusableenabled(0);
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_c817647b7df435b7");
  profilestop();
}

function private function_dbec36aeacd69af0() {
  namespace_e495dd30b8e3f508::function_f21a15d97f7a2fef(#"hash_1cf6abe19aa81d01", 1);
  terminal = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b7a3714875e632df");
  terminal interaction::function_9dc19595e406d839(&function_1191b063c9744f64);
  terminal interaction::function_316e9b54139e4683(&function_633af15aa56f9304);
}

function private function_1191b063c9744f64(player) {
  if(!zm_quest::function_f98968f17772726c(1)) {
    return;
  }

  if(namespace_e34b8c1692e43f7d::function_bd49eada343b664e()) {
    return;
  }

  if(namespace_bc6cf6669176d9b1::function_bd49eada343b664e()) {
    return;
  }

  self setusableenabled(0);
  thread function_465a9d78b0e8cd54(player);
}

function private function_633af15aa56f9304(interact, player) {
  if(!zm_quest::function_f98968f17772726c(1) || namespace_e34b8c1692e43f7d::function_bd49eada343b664e() || namespace_bc6cf6669176d9b1::function_bd49eada343b664e()) {
    return {
      #interactable: 0, #icon: "ui_icon_zm_ping_enemy_boss", #aux_text: &"zm_sat_locust/hint_mq_final_fight_unavail_desc", #description: &"zm_sat_locust/hint_mq_final_fight_desc", #title: &"zm_sat_locust/hint_mq_final_fight_title", #type: "HINT_BUTTON"};
  }

  return {
    #icon: "ui_icon_zm_ping_enemy_boss", #buttoncallout: &"shared_hintstrings/enter_button", #description: &"zm_sat_locust/hint_mq_final_fight_desc", #title: &"zm_sat_locust/hint_mq_final_fight_title", #type: "HINT_BUTTON"};
}

function private function_465a9d78b0e8cd54(player) {
  var_a765a497b222f7e3 = spawnStruct();
  var_a765a497b222f7e3.var_13b821efe9485acc = &"hash_368ffead421750f5";
  var_a765a497b222f7e3.description = &"zm_hud/start_final_encounter";
  var_61379032dd337c5f = zm_quest::vote_think(player, var_a765a497b222f7e3);
  dialogue = !player zm_vo::function_ffbc5f3a740d86ad() ? "dx_zm_lomn_4bls_typa_ml4bbfv" : "dx_zm_lomn_4bls_typa_ml4bbfvpu";

  if(var_61379032dd337c5f) {
    utility::flag_set("mq_encounter_starting");

    foreach(player in utility::get_alive_players()) {
      if(player.var_420915a121e1cc41) {
        player notify(#"hash_c14f946ebf4aaea3");
      }
    }
  }

  namespace_e495dd30b8e3f508::function_a8b578b47e763d0f(dialogue);

  if(var_61379032dd337c5f) {
    utility::flag_set("boss_vote_passed");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_clear("mq_bs_show_guidance");
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }

    level.var_6f7c74f0631d7019 = 1;
    utility::flag_set("mq_step_01");
    return;
  }

  utility::delaycall(1, &setusableenabled, 1);
}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  zm_quest::function_bc99f123a684344f(#"locust_mq");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x24>", "<dev string:x3c>", &function_fc3e984df968a1f7);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_fc3e984df968a1f7() {
  zm_utility::open_sesame();
  var_3fb6e6959465a40a = [#"hash_b92f39da6a91c324", #"hash_709d77ab2b2005c5", #"hash_d1612ed5d50da819", #"hash_7b26a8bb39d7312", #"hash_9a9f22ecb2a5ad11"];

  foreach(quest in var_3fb6e6959465a40a) {
    if(!zm_quest::function_99235977fdf12feb(quest)) {
      zm_quest = zm_quest::get_quest(quest);

      foreach(step in zm_quest.steps) {
        zm_quest::function_e65609834444650c(step);
      }
    }
  }
}

# /