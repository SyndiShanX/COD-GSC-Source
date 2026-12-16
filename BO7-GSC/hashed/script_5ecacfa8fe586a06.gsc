/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5ecacfa8fe586a06.gsc
**********************************************/

#using scripts\mp\electric_power_switch.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\interaction.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\killstreaks\zm_robot_controller.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using script_56e2519a4d33f9a2;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\killstreaks\zm_robot_controller_primary.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;

#namespace namespace_b9c0d53f5fd6e030;

function private autoexec __init__system__() {
  system::register(#"hash_b92f39da6a91c324", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  if(isusingmatchrulesdata() && !getmatchrulesdata("zmData", "papQuest")) {
    var_9771fb5a02fdc84f = getEntArray("head_tube_clip", #targetname);

    if(var_9771fb5a02fdc84f.size) {
      for(i = 0; i < var_9771fb5a02fdc84f.size; i++) {
        var_9771fb5a02fdc84f[i] delete();
      }
    }

    return;
  }

  level.var_d81bd225c0a774f2 = spawnStruct();
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"investigate_island", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"hash_9fe83a6822d77562", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"explore_head", &function_7d6d5f3ab952bc0b, &function_60062148e78b7470);
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"reactivate_robot", &function_7d6d643ab952c70a, &function_60062848e78b83d5);
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"hash_f1001076b01afa31", &function_7d6d653ab952c93d, &function_60062748e78b81a2);
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"find_keycard", &function_7d6d623ab952c2a4, &function_60062648e78b7f6f);
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"hash_c732e218d59ed929", &function_7d6d633ab952c4d7, &function_60062548e78b7d3c);
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"hash_16150452522333d6", &function_7d6d583ab952aca6, &function_60062c48e78b8ca1);
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"get_remote", &function_7d6d593ab952aed9, &function_60062b48e78b8a6e);
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"hash_7308a014981cb8a5", &function_7d71e63ab957dac7, &function_60019e48e7865e80);
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"hash_6e5532f77e42c61c", &function_7d71e53ab957d894, &function_60019f48e78660b3);
  zm_quest::register_quest_step(#"hash_b92f39da6a91c324", #"release_pap", &function_7d71e83ab957df2d, &function_6001a048e78662e6);
}

function private post_main() {
  level thread function_219e7880e881245c();

  if(isusingmatchrulesdata() && !getmatchrulesdata("zmData", "papQuest")) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level thread function_a5617f98171099d7();
  level thread function_cf50f2c7630f627();
  level thread function_7ee5395dd3aa374c();
  level thread function_e23dbe27b5cbc543();
  level thread function_44de487299d3156b();
  level thread function_3ab5d177ac4927a3();
  level thread function_fe40c374cbd53b4e();
  level thread function_8aa3994b6dddbcfa();
  utility::add_fx("ejection_tube_splat", "vfx_sat_levels_zm_locust_pap_blood_explo");
  level thread function_bf8431b80fb4d28();
  level thread function_93c240a01cfb71b4();
  level val::set(#"hash_b92f39da6a91c324", "task_logic_activate", 0);
  level callback::add(#"hash_3f5e2e699aadded2", &function_f91a3207ced59367);
  zm_save::function_1f44a48caae2acbf();

  if(zm_save::function_fcccc3d2a616b1c7()) {
    quest = zm_quest::get_quest(#"hash_b92f39da6a91c324");

    if(isDefined(quest) && quest.completed) {
      level val::reset(#"hash_b92f39da6a91c324", "task_logic_activate");
    }
  }

  level thread function_1cb650abec36ed98();
  utility::flag_wait("begin_round_logic");
  wait 4;
  level thread zm_quest::start_quest(#"hash_b92f39da6a91c324");
}

function private function_219e7880e881245c() {
  utility::flag_wait("scriptables_ready");
  var_6ef5bb7453229b53 = utility::getStructArray("elec_switch_trigger", "targetname");

  foreach(SS in var_6ef5bb7453229b53) {
    assert(isDefined(SS.var_98a008d15f044e1c));
    SS.var_98a008d15f044e1c setscriptablepartstate(#"base", #"hide");
  }
}

function private function_bf8431b80fb4d28() {
  utility::flag_wait("scriptables_ready");

  while(level.var_db52bcfd04d45a7a.size == 0) {
    waitframe();
  }

  s_pap = level.var_db52bcfd04d45a7a[0];

  while(!isDefined(s_pap.var_370acb837a3a86c3)) {
    waitframe();
  }

  s_pap.var_370acb837a3a86c3.interact setusableenabled(0);
  s_pap.var_370acb837a3a86c3 setscriptablepartstate(#"warp", #"warp_out");
  level.var_d81bd225c0a774f2.mdl = s_pap.var_370acb837a3a86c3;
}

function private function_93c240a01cfb71b4() {
  level endon(#"game_ended");
  utility::flag_wait("open_sesame");
  zm_quest::function_11b75e2232ce3d4([#"release_pap", 1]);
}

function private function_4be5ada6fbe45dee() {
  var_31f936ed7dcceb79 = [];
  var_31f936ed7dcceb79[var_31f936ed7dcceb79.size] = ["db_shipyard", "db_downtown"];
  var_31f936ed7dcceb79[var_31f936ed7dcceb79.size] = ["db_shipyard_to_fishery", "db_downtown_to_fishery"];
  var_31f936ed7dcceb79[var_31f936ed7dcceb79.size] = ["db_fishery_to_foundry", "db_fishery_to_village"];
  level thread function_e654bd26e0e71a98(var_31f936ed7dcceb79);
}

function private function_e654bd26e0e71a98(var_fd0a6e8cdbdb804a) {
  for(i = 0; i < var_fd0a6e8cdbdb804a.size; i++) {
    var_94edb4e2cdecf57e = [];
    var_ded4cfc465511be9 = [];
    var_ec8ae15e417706ce = var_fd0a6e8cdbdb804a[i];

    foreach(var_b875378e4a45d8a4 in var_ec8ae15e417706ce) {
      s_doorbuy = namespace_e495dd30b8e3f508::function_a248d8d8b92fd0a5(var_b875378e4a45d8a4);

      if(!isDefined(s_doorbuy)) {
        continue;
      }

      origin = s_doorbuy.origin ?? s_doorbuy.parent.origin;
      s_doorbuy.objid = zm_quest::function_b98d4144845ffc13(s_doorbuy.target2, 0, "ui_icon_zm_objective", "icon_small_medium", "current", origin, 0, undefined, undefined, 1, i == 0);
      var_94edb4e2cdecf57e[var_94edb4e2cdecf57e.size] = s_doorbuy.script_flag_set;
      var_ded4cfc465511be9[var_ded4cfc465511be9.size] = s_doorbuy.objid;
    }

    if(var_94edb4e2cdecf57e.size == var_ec8ae15e417706ce.size) {
      msg = utility::function_b50230bef1a7445a(var_94edb4e2cdecf57e);
    }

    foreach(var_c47a0f2b8bc66500 in var_ded4cfc465511be9) {
      zm_quest::function_935902a323ff8f4a(var_c47a0f2b8bc66500);
    }
  }
}

function private function_f91a3207ced59367(params) {
  if(!params.was_timeout) {
    return false;
  }

  if(!utility::flag("pap_step_04")) {
    return false;
  }

  if(!arraycontains(level.var_db1ca16030498d75.interactions, params.node.enter)) {
    return false;
  }

  params.type = "ejection";
  return true;
}

function private function_a5617f98171099d7() {
  if(zm_save::function_1dda3554974a999e()) {
    return;
  }

  var_ca9ea3a1c13708e3 = getdvarfloat(@ "hash_d0ececc1223173ac", 2.5);

  if(var_ca9ea3a1c13708e3 > 0) {
    level callback::add(#"player_connect", &on_player_connect);
    utility::flag_set("intro_hold");
  }

  utility::flag_wait("loading_screen_fade_out_begin");
  wait 1;
  var_b9f035ad9375c3b4 = gettime();
  scene_struct = utility::getStruct("virgil_game_start_walk");
  var_588b7a93f3429ac9 = ["loop"];
  scene::add_scene_func(scene_struct, &function_931241ba4e6c6e9b, "callback_play");
  scene_struct thread scene::play(undefined, var_588b7a93f3429ac9);

  if(var_ca9ea3a1c13708e3 > 0) {
    level thread function_b9b0d136e49b53ac(var_ca9ea3a1c13708e3);
  }

  utility::flag_wait("zm_fade_from_black_start");
  var_268a976aec755bf = utility::function_6f5d2e1f1ff70482(gettime() - var_b9f035ad9375c3b4);
  wait max(0.1, 1.75 - var_268a976aec755bf);
  scene::remove_scene_func(scene_struct, &function_931241ba4e6c6e9b, "callback_play");
  var_588b7a93f3429ac9 = ["walking"];
  activateworldevent("we_vfx_sat_virgil_footstep_house_dust");
  scene_struct thread scene::play(scene_struct.virgil, var_588b7a93f3429ac9);
  level waittill(#"hash_65712e6cc3a82496");
  scene_struct.virgil invisiblenotsolid();
}

function private function_931241ba4e6c6e9b() {
  [virgil] = scene::get_entities();
  virgil.var_60c99a09945a608e = 1;
  virgil setsolid(0);
  self.virgil = virgil;
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  level thread function_4be5ada6fbe45dee();

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("zone_changed", &function_a2924fd3a5e566b7);
  utility::flag_wait("pap_step_01");
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("pap_step_01");
  }

  level callback::remove("zone_changed", &function_a2924fd3a5e566b7);
  profilestop();
}

function private function_a2924fd3a5e566b7(params) {
  if(params.zone_struct.zone_name == "zone_fishery") {
    utility::flag_set("pap_step_01");
  }
}

function private on_player_connect(params) {
  level endon(#"zm_game_over");
  level endon(#"game_ended");
  level endon(#"hash_cb727cb00637d491");
  self endon(#"death_or_disconnect");

  if(utility::flag("intro_hold")) {
    self waittill(#"giveloadout");

    if(!utility::flag("intro_hold")) {
      return;
    }

    val::set("intro_hold", "freezecontrols", 1);
    val::set("intro_hold", "ignoreme", 1);
    val::set("intro_hold", "allow_scripted_bgb_use", 0);
    wait 5;
    utility::flag_clear("intro_hold");
    val::reset_all("intro_hold");
  }
}

function private function_b9b0d136e49b53ac(hold_time) {
  level endon(#"zm_game_over");
  level endon(#"game_ended");
  wait hold_time;
  utility::flag_clear("intro_hold");
  utility::array_thread(level.players, &val::reset_all, "intro_hold");
  level callback::remove(#"player_connect", &on_player_connect);
  level notify(#"hash_cb727cb00637d491");
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_94edb4e2cdecf57e = ["zone_foundry_bought", "zone_village_bought"];
  utility::flag_wait_any_array(var_94edb4e2cdecf57e);
  var_7212030635613f2b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8301750fe6b8c206");

  foreach(var_19b53850f2e8875a in var_7212030635613f2b) {
    if(var_19b53850f2e8875a.Repaired) {
      level namespace_e495dd30b8e3f508::function_68d02dd51f9cb2d4(#"hash_b92f39da6a91c324", #"hash_9fe83a6822d77562", undefined, undefined, level.var_d81bd225c0a774f2.var_d7a6e17ced074faf);
      continue;
    }

    var_19b53850f2e8875a setscriptablepartstate(#"usable", #"enabled");

    if(!level.var_a74764204d9643c) {
      var_19b53850f2e8875a setscriptablepartstate(#"objective", #"enabled");
    }
  }

  utility::flag_wait("pap_step_02");
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_5c17d005f778f8dc")) {
    head = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5c17d005f778f8dc");
    head setscriptablepartstate(#"effects", #"power_on");
  }

  if(skipped || var_e4988207ae5366a6) {
    var_7212030635613f2b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8301750fe6b8c206");

    foreach(var_19b53850f2e8875a in var_7212030635613f2b) {
      var_19b53850f2e8875a function_2bde0dc96ab6632d(undefined, 1);
    }
  }

  profilestop();
}

function private function_cf50f2c7630f627() {
  utility::flag_wait("scriptables_ready");
  var_7212030635613f2b = [];
  var_2a29d5274e5d7750 = utility::getStructArray("quest_pap_ambrose");

  foreach(var_65b63149bb7a7b03 in var_2a29d5274e5d7750) {
    var_19b53850f2e8875a = spawnscriptable(%"sat_zm_prop_ambrose", var_65b63149bb7a7b03.origin, angleclamp180(var_65b63149bb7a7b03.angles));
    var_19b53850f2e8875a.script_flag = var_65b63149bb7a7b03.script_noteworthy;
    var_19b53850f2e8875a.script_int = var_19b53850f2e8875a.script_flag != "foot_power";
    var_19b53850f2e8875a setscriptablepartstate(#"usable", #"off");
    var_19b53850f2e8875a setscriptablepartstate(#"objective", #"off");
    interaction::function_2558ae94964fd952(var_19b53850f2e8875a, &function_1dd683818962164d);
    var_7212030635613f2b[var_7212030635613f2b.size] = var_19b53850f2e8875a;
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_8301750fe6b8c206", var_7212030635613f2b);
  level.var_d81bd225c0a774f2.var_52c5f6e1ae2566e9 = var_7212030635613f2b.size;
  level.var_d81bd225c0a774f2.var_d7a6e17ced074faf = 0;
}

function private function_1dd683818962164d(player) {
  self setscriptablepartstate(#"usable", #"off");
  thread function_e471c9164717c0b(player);
}

function private function_e471c9164717c0b(player) {
  self notify(#"hash_68ec599a3db32a2c");
  self endon(#"hash_68ec599a3db32a2c");
  params = {
    #var_c606ae2ef145f67e: &"shared_hintstrings/repairing", #use_object: self, #hold_time: 2, #var_d7c6a535c5ff30e1: #"hash_48bdb413e6b26abc"};
  result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);

  if(result) {
    function_2bde0dc96ab6632d(player, 0);
    return;
  }

  utility::delaycall(1, &setscriptablepartstate, #"usable", #"enabled");
}

function private function_2bde0dc96ab6632d(player, skipped = 0) {
  self setscriptablepartstate(#"body", #"hash_e20d6d9f9af145d");
  self setscriptablepartstate(#"usable", #"off");
  self setscriptablepartstate(#"objective", #"off");
  self.Repaired = 1;
  level.var_d81bd225c0a774f2.var_d7a6e17ced074faf++;
  activateworldevent(self.script_flag == "foot_power" ? "we_sat_zm_power_foot" : "we_sat_zm_power_shoulder");

  if(!skipped) {
    level namespace_e495dd30b8e3f508::function_68d02dd51f9cb2d4(#"hash_b92f39da6a91c324", #"hash_9fe83a6822d77562", undefined, undefined, level.var_d81bd225c0a774f2.var_d7a6e17ced074faf);
  }

  utility::flag_set(self.script_flag);
  value = zm_quest::function_73720cdf21c3cfd7(#"hash_b92f39da6a91c324", #"hash_21e339c3dcbf9bfa") ?? 0;
  value = utility::function_5362640c80ccf9c5(value, self.script_int);
  zm_quest::function_4eefe6de31f5ddab(#"hash_b92f39da6a91c324", #"hash_21e339c3dcbf9bfa", value);

  if(level.var_d81bd225c0a774f2.var_d7a6e17ced074faf == level.var_d81bd225c0a774f2.var_52c5f6e1ae2566e9) {
    if(player) {
      player thread zm_vo::function_8c1a12974bd11f01(#"hash_4d1c712ed2f4907", #"bc_flavor_player_positive");
    }

    utility::flag_set("pap_step_02");
    return;
  }

  if(player) {
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive");
  }
}

function private function_1cb650abec36ed98() {
  if(!zm_save::function_1dda3554974a999e()) {
    return;
  }

  if(zm_quest::function_81d3aa805b848ed8(#"hash_b92f39da6a91c324", #"hash_9fe83a6822d77562")) {
    return;
  }

  value = zm_quest::function_73720cdf21c3cfd7(#"hash_b92f39da6a91c324", #"hash_21e339c3dcbf9bfa") ?? 0;

  if(value == 0) {
    return;
  }

  var_50b5b9767b0c4bea = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8301750fe6b8c206");

  foreach(var_84430dc676713e1d in var_50b5b9767b0c4bea) {
    if(!utility::function_e98a690ce7443031(value, var_84430dc676713e1d.script_int)) {
      continue;
    }

    var_84430dc676713e1d function_2bde0dc96ab6632d(undefined, 1);
  }
}

function private function_7d6d5f3ab952bc0b(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_a8a15f03eca0ceb8();
  level callback::add("zone_changed", &function_47b2f88c4269cdd9);
  utility::flag_wait("pap_step_03");
}

function private function_60062148e78b7470(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("pap_step_03");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread zm_quest::function_ad7936cf139a7fd7(5, 1, 0);
  }

  level callback::remove("zone_changed", &function_47b2f88c4269cdd9);
  profilestop();
}

function private function_a8a15f03eca0ceb8() {
  level endon(#"game_ended");
  var_31f936ed7dcceb79 = [];
  var_31f936ed7dcceb79[var_31f936ed7dcceb79.size] = ["db_foundry_back", "db_village_back"];
  level function_e654bd26e0e71a98(var_31f936ed7dcceb79);
  flags = [];

  foreach(point in level.var_db1ca16030498d75.interactions) {
    if(!isDefined(point.script_flag_set)) {
      continue;
    }

    point.objid = zm_quest::function_b98d4144845ffc13(point.script_flag_set, 0, "ui_icon_zm_objective", "icon_small_medium", "current", point.origin, 16, undefined, undefined, 1, 0);
    flags[flags.size] = point.script_flag_set;
  }

  utility::flag_wait_any_array(["foot_rap", "shoulder_rap"]);

  foreach(flag in flags) {
    zm_quest::function_935902a323ff8f4a(flag);
  }
}

function private function_47b2f88c4269cdd9(params) {
  if(params.zone_struct.zone_name == "zone_robot_head") {
    utility::flag_set("pap_step_03");
    thread function_65f8992c7c4e7725();
  }
}

function private function_65f8992c7c4e7725() {
  level endon(#"zm_game_over");
  self endon(#"death_or_disconnect");

  if(self.var_420915a121e1cc41) {
    self waittill(#"fasttravel_finished");
  }

  thread zm_vo::function_8c1a12974bd11f01(#"hash_aff2676a01629246", #"hash_5212ed7ec42f115a");
}

function private function_379652b5f6f85150(params) {
  if(arraycontains(level.var_db1ca16030498d75.interactions, params.interact)) {
    return false;
  }

  return true;
}

function private function_7d6d643ab952c70a(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  terminal = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b7a3714875e632df");
  terminal.objid = zm_quest::function_b98d4144845ffc13(#"hash_b7a3714875e632df", 0, "ui_icon_zm_objective", "icon_small_medium", "current", terminal.origin + anglesToForward(terminal.angles) * 36, 64, undefined, undefined, 1, 0);
  utility::flag_wait("pap_step_04");
}

function private function_60062848e78b83d5(skipped, var_e4988207ae5366a6) {
  profilestart();
  activateworldevent("we_sat_zm_power_on");

  if(skipped || var_e4988207ae5366a6) {
    terminal = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b7a3714875e632df");
    terminal function_6251d858b797f13b();
  }

  profilestop();
}

function private function_7ee5395dd3aa374c() {
  utility::flag_wait("scriptables_ready");
  terminal = getEnt("robot_terminal", #targetname);
  robot_map = getEnt("robot_map", #targetname);
  interaction::register_interact(terminal, 96, &function_6251d858b797f13b, &function_c17e629d3b291777);
  terminal sethintonobstruction("show");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_b7a3714875e632df", terminal);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"robot_map", robot_map);
}

function private function_6251d858b797f13b(player) {
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  playsoundatpos((3114, 9688, 1790), "evt_pap_robot_power_on");
  self setusableenabled(0);
  setglobalsoundcontext("zm_locust_robot_head", "activated");

  if(!utility::flag("power_on")) {
    var_6ef5bb7453229b53 = utility::getStructArray("elec_switch_trigger", "targetname");
    var_6ef5bb7453229b53[0].interact electric_power_switch::function_e17b8c37ab7db9f2(player);
  }

  zm_quest::function_935902a323ff8f4a(#"hash_b7a3714875e632df");

  if(player) {
    self playSound("evt_pap_console_button_interact", undefined, self);

    if(player_banter::function_8e5652ae847ece02()) {
      player_banter::function_850de641659a4090();
    }

    level thread namespace_e495dd30b8e3f508::function_a8b578b47e763d0f("dx_zm_lpwp_lpp1_typa_lpp1acvpor");
    wait 2;
  }

  if(player) {
    self setscriptablepartstate(#"display", #"Reboot");
  } else {
    self setscriptablepartstate(#"display", #"hash_1cf6aee19aa8221a");
  }

  robot_map = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"robot_map");
  robot_map setscriptablepartstate(#"display", #"Online");

  if(player) {
    scene_struct = level.var_d81bd225c0a774f2.var_d3191ed1ef4f94;
    scene_struct.var_4b4eaac0e815c2a7 = scene_struct.script_index == 0 ? 1 : 4;
    activateworldevent("we_tube_activate_" + scene_struct.var_4b4eaac0e815c2a7);
  }

  utility::flag_set("pap_step_04");
}

function private function_c17e629d3b291777(usable, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_robot_terminal_activate", #type: "HINT_BUTTON"};
}

function private function_7d6d653ab952c93d(skipped, var_e4988207ae5366a6) {
  if(var_e4988207ae5366a6 && !isDefined(level.var_d81bd225c0a774f2.var_d3191ed1ef4f94)) {
    level function_e23dbe27b5cbc543();
  }

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add(#"hash_462433e659e82d48", &function_38d1ba160b9b0734);
  level thread function_e55da933a819ced7();
  utility::flag_wait("pap_step_05");
}

function private function_60062748e78b81a2(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    function_e55da933a819ced7(1);
    utility::flag_set("pap_step_05");
  }

  foreach(var_d3823b80b1397854 in level.var_8fe3af26d8a02f6e.interactions) {
    if(var_d3823b80b1397854.in_use) {
      continue;
    }

    var_d3823b80b1397854 setscriptablepartstate("interact", "enabled_64");
  }

  level callback::remove(#"hash_462433e659e82d48", &function_38d1ba160b9b0734);
  level callback::remove(#"hash_3e4093a7794b1a98", &function_ebd480f4e632188d);
  profilestop();
}

function private function_e23dbe27b5cbc543() {
  self notify(#"hash_73014cf45a587f66");
  self endon(#"hash_73014cf45a587f66");

  if(zm_save::function_1dda3554974a999e()) {
    utility::flag_wait("zm_save_level_restore_keys_complete");
    idx = zm_quest::function_73720cdf21c3cfd7(#"hash_b92f39da6a91c324", #"hash_e08ecbd662d2d949");
  }

  if(!isDefined(idx)) {
    idx = utility::cointoss();
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_b92f39da6a91c324", #"hash_e08ecbd662d2d949", idx);
  var_bf05c3168959c2db = utility::getStructArray("locust_pap_zm_tube");
  var_bf05c3168959c2db = utility::array_sort_by_script_index(var_bf05c3168959c2db);
  scene_struct = var_bf05c3168959c2db[idx];
  var_9771fb5a02fdc84f = getEntArray("head_tube_clip", #targetname);

  if(var_9771fb5a02fdc84f.size) {
    var_9771fb5a02fdc84f = utility::array_sort_by_script_index(var_9771fb5a02fdc84f);

    for(i = 0; i < var_9771fb5a02fdc84f.size; i++) {
      if(i == idx) {
        scene_struct.var_9771fb5a02fdc84f = var_9771fb5a02fdc84f[i];
        continue;
      }

      var_9771fb5a02fdc84f[i] delete();
    }
  }

  level.var_d81bd225c0a774f2.var_d3191ed1ef4f94 = scene_struct;
  var_9b27954d4b4e440e = utility::getStruct(scene_struct.target);
  var_9b27954d4b4e440e.var_577c501d05c94e2 = utility::getStruct(var_9b27954d4b4e440e.target);
  level.var_d81bd225c0a774f2.var_9b27954d4b4e440e = var_9b27954d4b4e440e;
  var_2bb3c93124521d70 = ["stuck"];
  scene_struct thread scene::play(undefined, var_2bb3c93124521d70);
}

function private function_e55da933a819ced7(skipped = 0) {
  level endon(#"game_ended");
  level endon(#"pap_step_05");
  utility::array_call(level.var_8fe3af26d8a02f6e.interactions, &setscriptablepartstate, "interact", "default");
  scene_struct = level.var_d81bd225c0a774f2.var_d3191ed1ef4f94;

  if(!skipped) {
    [corpse] = scene_struct scene::get_entities();
    var_d3823b80b1397854 = function_47c86977a18df38b(level.var_8fe3af26d8a02f6e.interactions, corpse.origin, 72);
    corpse.objid = zm_quest::function_b98d4144845ffc13(#"hash_863a135608f911fc", 0, "ui_icon_zm_objective", "icon_small_medium", "current", var_d3823b80b1397854.origin, 32, undefined, undefined, 1, 0);
    origin = corpse.origin + anglesToForward(corpse.angles) * 16 + (0, 0, 24);
    namespace_e495dd30b8e3f508::function_abbae1f498a00649("pap_step_05", origin, 1024);
    level.var_d81bd225c0a774f2.var_9b27954d4b4e440e.var_4467388ac031e589 = gettime();
    corpse playsoundevent(%"hash_6223b71849482c6f");
    playsoundatpos(var_d3823b80b1397854.origin, "evt_pap_corpse_eject");
    var_2bb3c93124521d70 = ["eject"];
    scene_struct scene::play(corpse, var_2bb3c93124521d70);
    deactivateworldevent("we_tube_activate_" + scene_struct.var_4b4eaac0e815c2a7);
    level callback::add(#"hash_3e4093a7794b1a98", &function_ebd480f4e632188d);
    level thread namespace_e495dd30b8e3f508::function_a8b578b47e763d0f("dx_zm_lpwp_lpp1_typa_lpp1cpsejd", 1);
    level thread function_abcb1deb1ea69ce1();
  } else {
    scene_struct thread scene::cleanup(1);
  }

  if(scene_struct.var_9771fb5a02fdc84f) {
    scene_struct.var_9771fb5a02fdc84f delete();
  }

  utility::array_call(level.var_8fe3af26d8a02f6e.interactions, &setscriptablepartstate, "interact", "enabled_64");
}

function private function_ebd480f4e632188d(params) {
  zm_quest::function_935902a323ff8f4a(#"hash_863a135608f911fc");
  var_9b27954d4b4e440e = level.var_d81bd225c0a774f2.var_9b27954d4b4e440e;
  var_577c501d05c94e2 = var_9b27954d4b4e440e.var_577c501d05c94e2;

  if(isDefined(var_9b27954d4b4e440e.var_4467388ac031e589)) {
    time_difference = (gettime() - var_9b27954d4b4e440e.var_4467388ac031e589) / 1000;
  } else {
    time_difference = 0;
  }

  if(time_difference < 25) {
    var_9b27954d4b4e440e thread scene::play();
    level waittill(#"hash_73c0520c6f205198");
  }

  playsoundatpos(var_577c501d05c94e2.origin, "evt_pap_corpse_splat");
  playFX(utility::getfx("ejection_tube_splat"), var_577c501d05c94e2.origin);
  utility::flag_set("pap_step_05");
}

function private function_38d1ba160b9b0734(params) {
  return false;
}

function private function_abcb1deb1ea69ce1() {
  var_ec428ca55ae51c0e = ["dx_zm_lpwp_lpp1_lvtw_lpp1cerspa1ln1", "dx_zm_lpwp_lpp1_detw_lpp1cerspa1ln2"];
  var_ec428ba55ae519db = ["dx_zm_lpwp_lpp1_detw_lpp1cerspa2ln1", "dx_zm_lpwp_lpp1_lvtw_lpp1cerspa2ln2"];
  namespace_e495dd30b8e3f508::function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db);
}

function private function_7d6d623ab952c2a4(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_577c501d05c94e2 = level.var_d81bd225c0a774f2.var_9b27954d4b4e440e.var_577c501d05c94e2;
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: var_577c501d05c94e2.angles, #spawnorigin: var_577c501d05c94e2.origin, #asset: % "zmloot_sat_locust_quest_abner"};
  keycard = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);

  if(!level.var_a74764204d9643c) {
    keycard setscriptablepartstate(#"objective", #"enabled");
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_b3820157cc8abee6", keycard);
  level callback::add("quest_item_used", &function_6f9df07ed5c11a31);
  utility::flag_wait("pap_step_06");
}

function private function_60062648e78b7f6f(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_b3820157cc8abee6")) {
      keycard = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b3820157cc8abee6");
      keycard freescriptable();
    }

    utility::flag_set("pap_step_06");
    zm_quest::function_b57dfe9625966b0b(#"hash_b92f39da6a91c324", 0, #"admin_keycard", 1);
  }

  zm_quest::function_935902a323ff8f4a(#"hash_9b891cdb4ff6570d");
  level callback::remove("quest_item_used", &function_6f9df07ed5c11a31);
  profilestop();
}

function private function_6f9df07ed5c11a31(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_abner") {
    utility::flag_set("pap_step_06");
    zm_quest::function_b57dfe9625966b0b(#"hash_b92f39da6a91c324", 0, #"admin_keycard", 1);
    zm_quest::function_55fa563df88a2834(#"hash_b92f39da6a91c324", #"admin_keycard", 1, params.player);
    params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_d408e3f30b000a6f", #"bc_flavor_player_positive");
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
  }
}

function private function_7d6d633ab952c4d7(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  occupants = arraycombine(zone_manager::function_91bf10cdf9f58492("zone_foundry_factory"), zone_manager::function_91bf10cdf9f58492("zone_foundry_factory_hall"));

  if(occupants.size > 0) {
    utility::flag_set("pap_step_07");
  } else {
    level thread function_6f418267c97a71fc();
    level callback::add("zone_changed", &function_8677f8dc77f8b32d);
  }

  utility::flag_wait("pap_step_07");
}

function private function_60062548e78b7d3c(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("pap_step_07");
  }

  level callback::remove("zone_changed", &function_8677f8dc77f8b32d);
  profilestop();
}

function private function_6f418267c97a71fc() {
  level endon(#"pap_step_07");
  var_31f936ed7dcceb79 = [];
  var_31f936ed7dcceb79[var_31f936ed7dcceb79.size] = ["db_foundry_factory"];
  level function_e654bd26e0e71a98(var_31f936ed7dcceb79);
  var_c350535463bbc0a1 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9696caf7ce6cceae");

  if(!level.var_a74764204d9643c) {
    var_c350535463bbc0a1.reader utility::function_32b24db3127bff40(#"objective", #"enabled");
  }
}

function private function_8677f8dc77f8b32d(params) {
  if(params.zone_struct.zone_name == "zone_foundry_factory" || params.zone_struct.zone_name == "zone_foundry_factory_hall") {
    utility::flag_set("pap_step_07");
  }
}

function private function_7d6d583ab952aca6(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_c350535463bbc0a1 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9696caf7ce6cceae");

  if(!level.var_a74764204d9643c) {
    var_c350535463bbc0a1.reader utility::function_32b24db3127bff40(#"objective", #"enabled");
  }

  var_c350535463bbc0a1.reader setscriptablepartstate(#"usable", #"enabled");
  utility::flag_wait("pap_step_08");
}

function private function_60062c48e78b8ca1(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    var_c350535463bbc0a1 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9696caf7ce6cceae");
    var_c350535463bbc0a1.reader function_b123c5445732906e();
  }

  profilestop();
}

function private function_44de487299d3156b() {
  doors = getEntArray("pap_door", #targetname);
  var_40be060335ef6caf = getEnt("foundry_factory_power_room_door", #targetname);
  window = getEnt("pap_foundry_window", #targetname);
  window.blocker = getEnt(var_40be060335ef6caf.target, #targetname);
  spawners = utility::getStructArray("quest_pap_spawn_area");
  var_b9ec9b7e9a2456a8 = utility::getStruct("quest_pap_reader");
  reader = spawnscriptable(%"sat_zm_prop_abner_reader", var_b9ec9b7e9a2456a8.origin, var_b9ec9b7e9a2456a8.angles);
  interaction::function_2558ae94964fd952(reader, &function_b123c5445732906e);
  var_2dad18cbe1ea2226 = utility::function_11a2ebb045201379(doors, 1) + (0, 0, 48) + anglestoleft(doors[0].angles) * 4;
  var_cf1ed9f26e4dd49d = interaction::register_interact(var_2dad18cbe1ea2226, 32, &function_52c48c11b98c7e37, &"zm_sat_locust/hint_door_locked", undefined, undefined, undefined, "HINT_NOBUTTON");
  var_c350535463bbc0a1 = {
    #var_cf1ed9f26e4dd49d: var_cf1ed9f26e4dd49d, #reader: reader, #spawners: spawners, #window: window, #var_40be060335ef6caf: var_40be060335ef6caf, #doors: doors
  };
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_9696caf7ce6cceae", var_c350535463bbc0a1);
}

function private function_52c48c11b98c7e37(player) {}

function private function_b123c5445732906e(player) {
  if(utility::flag("pap_step_08")) {
    return;
  }

  self setscriptablepartstate(#"usable", #"disabled");
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);

  if(!zm_quest::function_6b5f09e88a4edfce(#"hash_b92f39da6a91c324", 0, #"admin_keycard")) {
    utility::delaycall(1, &setscriptablepartstate, #"usable", #"enabled");
    self setscriptablepartstate(#"effects", #"failure");
    return;
  } else {
    self setscriptablepartstate(#"effects", #"success");
    self setscriptablepartstate(#"model", #"unlocked");

    if(player) {
      player thread zm_vo::function_8c1a12974bd11f01(#"hash_fb14adec552b7498", #"bc_flavor_player_positive");
    }
  }

  utility::flag_set("pap_step_08");
  utility::flag_set("zone_foundry_factory_power_room_opened");
  utility::function_32b24db3127bff40(#"objective", #"disabled");
  station = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_de3a46bf23adb2cb");

  if(!level.var_a74764204d9643c) {
    station.controller setscriptablepartstate(#"objective", #"enabled");
  }

  level thread function_ca4d34132ff6325(!isDefined(player));
}

function private function_ca4d34132ff6325(skipped = 0) {
  var_c350535463bbc0a1 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9696caf7ce6cceae");
  var_c350535463bbc0a1.var_cf1ed9f26e4dd49d delete();

  if(!skipped) {
    playsoundatpos((-1973, 5642, 410), "evt_pap_foundry_door_open");
    var_d3b270f7f077bed2 = 3;

    foreach(var_a4034c53b96db253 in var_c350535463bbc0a1.spawners) {
      points = getrandomnavpoints(var_a4034c53b96db253.origin, var_a4034c53b96db253.radius, var_d3b270f7f077bed2, undefined);

      for(i = 0; i < var_d3b270f7f077bed2; i++) {
        var_30085f70fc117162 = {
          #angles: (0, randomfloat(360), 0), #origin: points[i]
        };
        params = {
          #var_8c952aadf2e827bc: 1, #var_707da3d8103e2714: 1, #var_30085f70fc117162: var_30085f70fc117162, #aitypes: [{
            #type: "zombie_base", #weight: 70
          }, {
            #type: "zombie_base_armored_light", #weight: 30
          }]
        };
        zombie = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);
      }

      waitframe();
    }

    time = 1;

    foreach(door in var_c350535463bbc0a1.doors) {
      pos = door.origin + anglesToForward(door.angles) * -76;
      door moveTo(pos, time);
      door notsolid();
    }

    var_c350535463bbc0a1.window movez(102, time);
    wait time * 0.66;
  }

  var_c350535463bbc0a1.window.blocker delete();
  var_c350535463bbc0a1.window delete();
  var_c350535463bbc0a1.var_40be060335ef6caf delete();
  utility::array_delete(var_c350535463bbc0a1.doors);
}

function private function_7d6d593ab952aed9(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  station = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_de3a46bf23adb2cb");
  station.controller setscriptablepartstate(station.controller function_84ad2f70189ee7c3(), #"visible");
  level callback::add(#"player_item_pickup", &function_5ca52fc18d8039ef);
  utility::flag_wait("pap_step_09");
}

function private function_60062b48e78b8a6e(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_de3a46bf23adb2cb")) {
    station = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_de3a46bf23adb2cb");
  }

  if(skipped || var_e4988207ae5366a6) {
    if(!var_e4988207ae5366a6) {
      if(station.controller) {
        station.controller utility::function_32b24db3127bff40(#"objective", #"none");
      }

      if(station && station.controller && level.player && isalive(level.player)) {
        namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_b92f39da6a91c324", #"get_remote", "<dev string:x24>" + level.player.name + "<dev string:x43>" + isalive(level.player));
        common_item::function_22b9c8f7c5be4264(station.controller, station.controller function_84ad2f70189ee7c3(), #"visible", level.player, 0);
      }
    } else if(station.controller) {
      station.controller freescriptable();
    }

    utility::flag_set("pap_step_09");
    zm_quest::function_b57dfe9625966b0b(#"hash_b92f39da6a91c324", 0, #"robot_controller", 1);
  }

  setomnvar(o "ui_item_bernard_primary_allowed", 1);
  level callback::remove(#"player_item_pickup", &function_5ca52fc18d8039ef);
  profilestop();
}

function private function_3ab5d177ac4927a3() {
  utility::flag_wait("robot_controllers_init");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_de3a46bf23adb2cb", level.var_ef891914a34059d4["primary"]);
  level callback::add(#"killstreak_can_trigger", &function_8d72823f2d366bb4);
}

function private function_8d72823f2d366bb4(params) {
  if(params.bundle.killstreakref == "zm_bernard_primary") {
    params.var_1b38ed24a6c4e157 = undefined;
    params.var_d7e928147d9afb66 = % "zm_sat_locust/killstreak_bernard_unlinked";
  }
}

function private function_5ca52fc18d8039ef(params) {
  if(params.itembundle.scriptable == % "zmloot_sat_locust_quest_bernard_primary") {
    utility::flag_set("pap_step_09");
    zm_quest::function_b57dfe9625966b0b(#"hash_b92f39da6a91c324", 0, #"robot_controller", 1);
    zm_quest::function_55fa563df88a2834(#"hash_b92f39da6a91c324", #"robot_controller", 1, params.player);
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
    dialogue = !params.player zm_vo::function_ffbc5f3a740d86ad() ? "dx_zm_lpwp_lpp1_typa_lpp1purorm" : "dx_zm_lpwp_lpp1_typa_lpp1purormpr";
    namespace_e495dd30b8e3f508::function_a8b578b47e763d0f(dialogue);

    if(params.player) {
      params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_b98761fd6f1f90bc", #"bc_flavor_player_positive");
    }
  }
}

function private function_7d71e63ab957dac7(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_f5742fd38082fc27 = utility::getStruct("quest_pap_circle");
  level.var_d81bd225c0a774f2 game_utility::questcircle_showtoall();
  level.var_d81bd225c0a774f2.mdl.objid = zm_quest::function_b98d4144845ffc13(#"pap_island", 0, "ui_icon_zm_objective", "icon_small_medium", "current", var_f5742fd38082fc27.origin, undefined, undefined, undefined, 1, 1);
  groundpos = getgroundposition(var_f5742fd38082fc27.origin, 8);
  interact = spawnscriptable(%"sat_zm_interact_locust", groundpos + (0, 0, 24));
  interact.fx = spawnfx(utility::getfx("glocke_drop_landing_indicator"), groundpos);
  interact setscriptablepartstate(#"interact", #"enabled_96");
  triggerfx(interact.fx);
  interaction::function_2558ae94964fd952(interact, &function_e0a52becd17a51e2, undefined, undefined, &function_26cda0e5d8c1d8d2);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_81258590ec0e96cb", interact);
  utility::flag_wait("pap_step_10");
}

function private function_60019e48e7865e80(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("pap_step_10");
  }

  level.var_d81bd225c0a774f2 game_utility::questcircle_delete();
  zm_quest::function_935902a323ff8f4a(#"pap_island");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_81258590ec0e96cb")) {
    interact = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_81258590ec0e96cb");
    interact.fx delete();
    interact freescriptable();
  }

  profilestop();
}

function private function_fe40c374cbd53b4e() {
  var_f5742fd38082fc27 = utility::getStruct("quest_pap_circle");
  level.var_d81bd225c0a774f2 game_utility::questcircle_create("testCircle_Orange", var_f5742fd38082fc27.origin, 64);
}

function private function_e0a52becd17a51e2(player) {
  self setscriptablepartstate(#"interact", #"default");
  streakinfo = player killstreak_utility::createstreakinfo("zm_bernard_primary", player);
  streakinfo.var_41f8a434fae6074f = 1;
  player namespace_66b62bb6aa6f22b4::function_95593d8d1cb71405(streakinfo);
  utility::flag_set("pap_step_10");
  namespace_e495dd30b8e3f508::function_a8b578b47e763d0f("dx_zm_lpwp_lpp2_typa_lpp2bgresy");
  player thread zm_vo::function_8c1a12974bd11f01(#"hash_5497db9c7df23a78", #"hash_5212ed7ec42f115a");
}

function private function_26cda0e5d8c1d8d2(usable, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_pap_sync", #type: "HINT_BUTTON"};
}

function private function_7d71e53ab957d894(skipped, var_e4988207ae5366a6) {
  function_4077ce318e4f6d25();

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_8ae9f52439cbf094();
  utility::flag_wait("pap_step_11");
}

function private function_60019f48e78660b3(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped && namespace_e495dd30b8e3f508::function_af18f666095ad854("pap_sync")) {
    namespace_e495dd30b8e3f508::function_19389ef61ee729d0("pap_sync");
  }

  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("pap_holdout");

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("pap_step_11");
  }

  level callback::remove("zone_changed", &function_bee639aa5dc162a);
  level.var_d81bd225c0a774f2 game_utility::questcircle_delete();
  zm_quest::function_935902a323ff8f4a(#"pap_island");
  profilestop();
}

function private function_4077ce318e4f6d25() {
  var_f5742fd38082fc27 = utility::getStruct("quest_pap_circle");
  level.var_d81bd225c0a774f2 game_utility::questcircle_create("testCircle_Orange", var_f5742fd38082fc27.origin, var_f5742fd38082fc27.radius);
  level.var_d81bd225c0a774f2 game_utility::questcircle_showtoall();
}

function private function_8ae9f52439cbf094() {
  utility::flag_wait("begin_round_logic");
  level thread function_6855c0f075d99040();
  level thread function_525f0c3d63bec51b();
}

function private function_6855c0f075d99040() {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_b364a320004f626c = zm_round_logic::function_c00961f92fc28240();
  } else {
    var_b364a320004f626c = 10;
  }

  params = {
    #var_aad97459ddb147b7: 10, #var_98f23c369371e8ec: 1, #var_d346909023f61570: 1, #var_b364a320004f626c: var_b364a320004f626c, #var_17701b6cda5a0d3a: "zombie_base", #var_1e899b25f3766233: 1, #var_5b9a86092022ff31: [zone_manager::function_14488b22d0abde53("zone_fishery")], #name: "pap_sync"};

  if(!level callback::exists("zone_changed", &function_bee639aa5dc162a)) {
    level callback::add("zone_changed", &function_bee639aa5dc162a);
  }

  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("pap_holdout", ["zone_fishery", "zone_fishery_lab"], #"hash_a49c21dea82dedfe");
  namespace_e495dd30b8e3f508::function_901a247a61053ba6(params);
}

function private function_525f0c3d63bec51b() {
  level endon(#"zm_game_over");
  level endon(#"pap_step_11");
  total_time = 45;
  var_8c82a1ea2c97fc6f = int(ceil(total_time / level.framedurationseconds) * level.frameduration);
  var_411b5aadbfbe3128 = level.frameduration;
  rate = 0;
  var_a4130bc13b1e3e04 = 0;
  var_a19d01d7a35bd64c = 0;

  while(rate < var_8c82a1ea2c97fc6f) {
    players = function_553661671e19df66();

    if(players.size > 0) {
      if(var_a4130bc13b1e3e04 == 0) {
        utility::array_call(players, &playsoundevent, %"hash_513744ae1a8735e6");
      }

      rate += var_411b5aadbfbe3128;
      var_5798b94641746a54 = rate / var_8c82a1ea2c97fc6f * 60;
      var_a4130bc13b1e3e04 = rate / var_8c82a1ea2c97fc6f * 100;
      zm_quest::function_9f49b2a045ece8ae(var_5798b94641746a54, 1, #"hash_b92f39da6a91c324", #"hash_6e5532f77e42c61c");
      var_b903628dc6f832ef = int(var_a4130bc13b1e3e04);

      if(var_b903628dc6f832ef > 0 && var_b903628dc6f832ef % 5 == 0 && var_b903628dc6f832ef != var_a19d01d7a35bd64c) {
        utility::array_call(players, &playsoundevent, %"hash_759a48be0a17d26d");
        var_a19d01d7a35bd64c = var_b903628dc6f832ef;
      }
    }

    waitframe();
  }

  utility::array_call(players, &playsoundevent, %"hash_7c449f989767c8b");
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("pap_holdout");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_75384de1068c04c3");
  namespace_e495dd30b8e3f508::function_19389ef61ee729d0("pap_sync");
  utility::flag_set("pap_step_11");
}

function private function_bee639aa5dc162a(params) {
  if(params.zone_struct.zone_name == "zone_fishery" || params.zone_struct.zone_name == "zone_fishery_lab" || !isDefined(params.var_8ae71adf8dda3776)) {
    occupants = function_553661671e19df66();

    if(occupants.size == 0 && namespace_e495dd30b8e3f508::function_af18f666095ad854("pap_sync")) {
      utility::array_call(utility::get_alive_players(), &playsoundevent, %"hash_3397ebc7b8f91548");
      namespace_e495dd30b8e3f508::function_19389ef61ee729d0("pap_sync");
      level thread namespace_e495dd30b8e3f508::function_a8b578b47e763d0f("dx_zm_lpwp_lpp2_typa_lpp2paresy");
      return;
    }

    if(occupants.size > 0 && !namespace_e495dd30b8e3f508::function_af18f666095ad854("pap_sync")) {
      level thread function_6855c0f075d99040();
    }
  }
}

function private function_553661671e19df66() {
  occupants = zone_manager::function_91bf10cdf9f58492("zone_fishery");
  occupants = arraycombineunique(occupants, zone_manager::function_91bf10cdf9f58492("zone_fishery_lab"));
  return occupants;
}

function private function_7d71e83ab957df2d(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level.var_d81bd225c0a774f2 game_utility::questcircle_create("testCircle_Orange", level.var_d81bd225c0a774f2.mdl.origin, 128);
  level.var_d81bd225c0a774f2 game_utility::questcircle_showtoall();
  level.var_d81bd225c0a774f2.mdl.objid = zm_quest::function_b98d4144845ffc13(#"hash_fed5b6835d677487", 0, "ui_icon_zm_objective", "icon_small_medium", "current", level.var_d81bd225c0a774f2.mdl.origin + (0, 0, 32), 100, undefined, undefined, 1, 1);
  level callback::add(#"hash_2767e511882e6794", &function_7ce7006a64c98248);
  level callback::add(#"hash_2eec00c5f9affd9b", &function_4207c13c1322c496);
  level thread function_715b1353c32bd103();
  utility::flag_wait("pap_step_12");
}

function private function_6001a048e78662e6(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("pap_step_12");
  }

  level.var_6eb19557a84e3314.var_57067fd45c59acc5 = 1;
  level.var_6eb19557a84e3314.var_2ceebe70523dfb47 = 1;
  level.var_d81bd225c0a774f2 game_utility::questcircle_delete();
  level.var_d81bd225c0a774f2.mdl.interact setusableenabled(0);
  level.var_d81bd225c0a774f2.mdl setscriptablepartstate(#"warp", #"warp_in_fast");
  players = function_553661671e19df66();

  if(players.size > 0) {
    player = function_47c86977a18df38b(players, level.var_d81bd225c0a774f2.mdl.origin);
    player thread zm_vo::function_8c1a12974bd11f01(#"papq_react", #"bc_flavor_player_positive");
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"pap_blocker")) {
    blocker = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"pap_blocker");
    blocker.fx setscriptablepartstate(#"sat_zm_locust_pap_blocker", #"explode");
    blocker.fx utility::delaycall(5, &freescriptable);
    blocker delete();
  }

  zm_quest::function_935902a323ff8f4a(#"hash_fed5b6835d677487");
  level callback::remove(#"hash_2767e511882e6794", &function_7ce7006a64c98248);
  level callback::remove(#"hash_2eec00c5f9affd9b", &function_4207c13c1322c496);
  level callback::remove(#"killstreak_can_trigger", &function_8d72823f2d366bb4);
  level.var_6eb19557a84e3314.var_f0aea41dde4e372b = 1;
  utility::flag_set("power_on_pap");
  level val::reset(#"hash_b92f39da6a91c324", "task_logic_activate");

  if(!getdvarint(@ "hash_42aabbfc77596f77", 0) && namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_25f192b7bac57fef")) {
    station = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_25f192b7bac57fef");
    station.controller setscriptablepartstate(station.controller function_84ad2f70189ee7c3(), #"visible");
    setomnvar(o "ui_item_bernard_secondary_allowed", 1);
  }

  level thread namespace_e495dd30b8e3f508::function_f21a15d97f7a2fef(#"hash_1cf6ade19aa82067");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_8aa3994b6dddbcfa() {
  blocker = getEnt("pap_blocker", #targetname);

  if(blocker) {
    blocker.fx = spawnscriptable(%"sat_zm_locust_pap_blocker", blocker.origin, blocker.angles);
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"pap_blocker", blocker);
  }
}

function private function_715b1353c32bd103() {
  if(zm_save::function_1dda3554974a999e() && !utility::flag("begin_round_logic")) {
    utility::flag_wait("begin_round_logic");
  }

  occupants = function_553661671e19df66();

  if(occupants.size == 0) {
    occupants = utility::get_alive_players();
  }

  assert(occupants.size > 0);
  player = function_b21056d585c710d(occupants, level.var_d81bd225c0a774f2.mdl.origin);

  if(!player) {
    assert(level.players.size, "<dev string:x4e>");
    player = level.players[0];

    if(!player) {
      return;
    }
  }

  streakinfo = player killstreak_utility::createstreakinfo("zm_bernard_primary", player);
  streakinfo.targetoverride = level.var_d81bd225c0a774f2.mdl.origin;
  streakinfo.var_9384480e6997afd7 = 1;
  player namespace_80492c4ac06f8c69::function_1dc60b956c7a6bf2(streakinfo);
}

function private function_7ce7006a64c98248(params) {
  player = params.player;
  position = params.position;
  streakinfo = params.streakinfo;

  if(!isDefined(streakinfo.targetoverride)) {
    return;
  }

  params.position = level.var_d81bd225c0a774f2.mdl.origin;
  params.type = "delivery_quest";
  level callback::remove(#"hash_2767e511882e6794", &function_7ce7006a64c98248);
}

function private function_4207c13c1322c496(params) {
  level endon(#"pap_step_12");
  drop = params.drop;

  if(drop.params.type != "delivery_quest") {
    return;
  }

  var_e575d6f3c5157b63 = drop.var_e575d6f3c5157b63;
  var_e575d6f3c5157b63.var_64ca754681d50290 = &function_d9939cf9773aaca2;
  level callback::remove(#"hash_2eec00c5f9affd9b", &function_4207c13c1322c496);
  drop waittill(#"drop_completed");
  utility::flag_set_delayed("pap_step_12", 0.25);
}

function private function_d9939cf9773aaca2() {
  self endon(#"death");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"pap_blocker")) {
    blocker = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"pap_blocker");
    blocker.fx setscriptablepartstate(#"sat_zm_locust_pap_blocker", #"explode");
    blocker.fx utility::delaycall(5, &freescriptable);
    blocker delete();
  }
}