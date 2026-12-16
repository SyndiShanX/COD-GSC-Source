/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4b83724b6ad1f6d.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_telescope.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_8a6d229f3cd54afb;

function private autoexec __init__system__() {
  system::register(#"hash_83497d29c3f8c7ff", #"zm_quest", &function_c0f1d42a2695c1d4, &function_dbcfc02d389f395);
}

function private function_c0f1d42a2695c1d4() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level._effect["ruby_js_image"] = loadfxasset("vfx_sat_levels_zm_ruby_jump_scare_camera");
  zm_quest::register_quest_step(#"hash_83497d29c3f8c7ff", #"activate_jumpscare", &function_3b75b34199b08e80, &function_91db4f8b8dc9a7f8);
}

function private function_dbcfc02d389f395() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level utility::flag_wait("zm_init_done");
  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_83497d29c3f8c7ff");
}

function private function_3b75b34199b08e80(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("ruby_telescope_setup_complete");
  var_1be5586316eb3191 = utility::getStruct("ruby_ee_js");
  var_e08fb3ecef124223 = utility::spawn_model(%"sat_zm_pipe_organ_regurgirator_skull", var_1be5586316eb3191.origin, var_1be5586316eb3191.angles, undefined, 0.3);
  namespace_d5b50a63442b1dde::function_b095db21aed570fe(var_e08fb3ecef124223, 0, var_1be5586316eb3191);
  level callback::add("telescope_target_acquired", &function_50ef9de1963b87c5, {
    #skull: var_e08fb3ecef124223
  });
  level utility::flag_wait("ruby_js_play");
  level.var_316f2923d9c0cf05.var_e08fb3ecef124223 = var_e08fb3ecef124223;
  level callback::remove("telescope_target_acquired", &function_50ef9de1963b87c5, {
    #skull: var_e08fb3ecef124223
  });
}

function private function_50ef9de1963b87c5(params, info) {
  if(params.ent != info.skull) {
    return;
  }

  level notify(#"hash_d45f00309d87f964");
  level thread function_8e001968c6c7f832();
}

function private function_8e001968c6c7f832() {
  level endon(#"hash_6c9d582df1401e3d");
  level endon(#"hash_7204514368c42e73");
  level endon(#"ruby_js_play");
  level waittill(#"hash_d45f00309d87f964");
  level waittill(#"hash_d45f00309d87f964");
  level utility::flag_set("ruby_js_play");
}

function private function_91db4f8b8dc9a7f8(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_set("ruby_js_play");
  player = level.var_316f2923d9c0cf05.user;

  if(b_skipped) {
    player = level.players[0];
  }

  if(isalive(player) && level.var_316f2923d9c0cf05.var_5c2bcd7427b332a7) {
    level utility::flag_set("ruby_js_active");
    player notifyonplayercommandremove("telescope_exit", "+stance");
    player notifyonplayercommandremove("telescope_exit", "+prone");
    player notifyonplayercommandremove("telescope_exit", "+movedown");
    player playsoundtoplayer("evt_ruby_ee_jump_scare_stinger", player);
    playfxontagforclients(level._effect["ruby_js_image"], level.var_316f2923d9c0cf05.var_5c2bcd7427b332a7, "tag_player", player);
    wait 1;
    level utility::flag_clear("ruby_js_active");
    level.var_316f2923d9c0cf05.var_14ccff5cb5659a7d thread namespace_d5b50a63442b1dde::function_72b79a760dd653d6(player);
  }

  if(level.var_316f2923d9c0cf05.var_e08fb3ecef124223) {
    namespace_d5b50a63442b1dde::function_b28785f5286548e3(level.var_316f2923d9c0cf05.var_e08fb3ecef124223);
    level.var_316f2923d9c0cf05.var_e08fb3ecef124223 delete();
  }
}