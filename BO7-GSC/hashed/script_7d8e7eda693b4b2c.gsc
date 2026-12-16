/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d8e7eda693b4b2c.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_sq_twins_cs.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_9ba5062a7d567546;

function private autoexec __init__system__() {
  system::register(#"hash_dc50ed9d1317a8fa", #"zm_quest", &function_df6cd058a20c334b, &function_6ad42473e01dcf28);
}

function private function_df6cd058a20c334b() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level.var_3d074dfa9f1794bb = zm_quest::get_quest(#"hash_dc50ed9d1317a8fa");
  level._effect["ruby_sq_tw_spawn"] = loadfxasset("vfx_sat_zm_two_sisters_spawn");
  level._effect["ruby_sq_reward_spawn"] = loadfxasset("vfx_t10_levels_zm_opal_ritual_bowl_transition");
  zm_quest::register_quest_step(#"hash_dc50ed9d1317a8fa", #"hash_5c37e5de259860dd", &function_a7b5ce20ce2f0fd2);
  zm_quest::register_quest_step(#"hash_dc50ed9d1317a8fa", #"hash_5c37e4de25985f2a", &function_a7b5cf20ce2f1205);
  zm_quest::register_quest_step(#"hash_dc50ed9d1317a8fa", #"hash_5c37e3de25985d77", &function_a7b5cc20ce2f0b6c);
  zm_quest::register_quest_step(#"hash_dc50ed9d1317a8fa", #"hash_5c37e2de25985bc4", &function_a7b5cd20ce2f0d9f);
  zm_quest::register_quest_step(#"hash_dc50ed9d1317a8fa", #"hash_a04d1d7b71625468", &function_837643b347d92ac3);
  namespace_83d411cd3abd58c1::main();
}

function private function_6ad42473e01dcf28() {
  level callback::add("museum_exhibit_interact", &function_9ddef256632b3f6c);

  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_dc50ed9d1317a8fa");
}

function private function_9ddef256632b3f6c(params) {
  if(params.var_b9831a011c9a507b != "vo_twins") {
    return;
  }

  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled") || level utility::flag("ruby_ee_tw_start") || !zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number())) {
    playsoundatpos(params.interact.origin, "amb_ee_ts_radio_static");
    return;
  }

  playsoundatpos(params.interact.origin, "amb_ee_ts_sister_dissolve");
  wait 5;
  level utility::flag_set("ruby_ee_tw_start");
}

function private function_33362e20417d3a18(params) {
  if(!params.interact.var_6769eb6aa44f1537) {
    return;
  }

  level notify(#"hash_54d05a1409bb7f91");
  wait 8;
  params.interact.var_6769eb6aa44f1537 = undefined;
}

function private function_f3f63d4de6efb37f() {
  if(!isDefined(level.var_3d074dfa9f1794bb.var_5f47a00454cbef6a)) {
    level.var_3d074dfa9f1794bb.var_5f47a00454cbef6a = [];
  }

  var_32a3107e997acd94 = utility::getStructArray("ruby_museum_interact");

  do {
    var_cda500c03124e0b1 = utility::array_random(var_32a3107e997acd94);
  }
  while(var_cda500c03124e0b1.script_noteworthy == "vo_twins" || var_cda500c03124e0b1.script_noteworthy == "ruby_museum_rocket" || arraycontains(level.var_3d074dfa9f1794bb.var_5f47a00454cbef6a, var_cda500c03124e0b1));

  var_cda500c03124e0b1.interact.var_6769eb6aa44f1537 = 1;
  level.var_3d074dfa9f1794bb.var_5f47a00454cbef6a[level.var_3d074dfa9f1794bb.var_5f47a00454cbef6a.size] = var_cda500c03124e0b1;
  level thread function_12996950fae749c2(var_cda500c03124e0b1);
  return var_cda500c03124e0b1;
}

function private function_12996950fae749c2(var_cda500c03124e0b1) {
  level endon(#"hash_54d05a1409bb7f91");

  while(true) {
    wait randomintrange(10, 20);
    playsoundatpos(var_cda500c03124e0b1.origin, "amb_ee_ts_sister_static");
  }
}

function private function_a7b5ce20ce2f0fd2(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("ruby_ee_tw_start");
}

function private function_a7b5cf20ce2f1205(b_skipped, var_97787b06ac7d7c0f) {
  level waittill(#"on_round_end");
  var_cda500c03124e0b1 = function_f3f63d4de6efb37f();
  level callback::add("museum_exhibit_interact", &function_33362e20417d3a18);
  level waittill(#"hash_54d05a1409bb7f91");
  playsoundatpos(var_cda500c03124e0b1.origin, "amb_ee_ts_sister_dissolve");
  wait 5;
}

function private function_a7b5cc20ce2f0b6c(b_skipped, var_97787b06ac7d7c0f) {
  level waittill(#"on_round_end");
  var_cda500c03124e0b1 = function_f3f63d4de6efb37f();
  level waittill(#"hash_54d05a1409bb7f91");
  playsoundatpos(var_cda500c03124e0b1.origin, "amb_ee_ts_sister_dissolve");
  wait 5;
}

function private function_a7b5cd20ce2f0d9f(b_skipped, var_97787b06ac7d7c0f) {
  level waittill(#"on_round_end");
  var_cda500c03124e0b1 = function_f3f63d4de6efb37f();
  level waittill(#"hash_54d05a1409bb7f91");
  playsoundatpos(var_cda500c03124e0b1.origin, "amb_ee_ts_sister_dissolve");
  wait 5;
}

function private function_837643b347d92ac3(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_a3096f29d8e54667();
  level utility::flag_wait("ruby_sq_tw_complete");
}

function private function_a3096f29d8e54667() {
  var_aeed8c2ff147e9bf = ["sat_cin_zm_vig_fly_sisters_standing", "sat_cin_zm_vig_fly_sisters_dance", "sat_cin_zm_vig_fly_sisters_chalk_both"];
  var_1fb0e131c89db725 = utility::getStructArray("ruby_sq_tw_scenes");

  foreach(str_scene in var_aeed8c2ff147e9bf) {
    scene::add_scene_func(str_scene, &function_bdfe82a43bd1c0f9, "callback_play");
  }

  while(true) {
    s_scene = utility::array_random(var_1fb0e131c89db725);
    str_scene = utility::array_random(var_aeed8c2ff147e9bf);
    str_shot = undefined;

    if(str_scene == "sat_cin_zm_vig_fly_sisters_standing") {
      str_shot = "idle_holding_hands";
    }

    playFX(level._effect["ruby_sq_tw_spawn"], s_scene.origin);
    s_scene.script_scenescriptbundle = str_scene;
    s_scene thread scene::play(undefined, str_shot);

    level thread utility::draw_circle(s_scene.origin, 48, (0, 1, 0), 1, 0, 999);

    s_scene waittill(#"hash_c0a3113a12eab159");
    level utility::flag_set("ruby_sq_tw_complete");
    playsoundatpos(s_scene.origin, "amb_ee_ts_sister_dissolve");
    level waittill(#"on_round_end");
  }
}

function private function_bdfe82a43bd1c0f9() {
  a_ents = scene::get_entities();

  foreach(ent in a_ents) {
    ent.var_2fc3a5fb762afb6e = 1;
    ent setscriptablepartstate("reveal", "reveal_in");
  }

  trigger = spawn("trigger_radius", self.origin, 0, 200, 100);
  trigger playLoopSound("amb_ee_ts_sister_music_lp");

  while(trigger) {
    trigger waittill(#"trigger", player);

    if(isPlayer(player)) {
      break;
    }
  }

  trigger stoploopsound("amb_ee_ts_sister_music_lp");
  trigger delete();
  self notify(#"hash_c0a3113a12eab159");

  foreach(ent in a_ents) {
    ent setscriptablepartstate("reveal", "reveal_out");
  }

  wait 3;
  level thread function_4500aa8d71c49672(self.origin);
  scene::stop();

  foreach(ent in a_ents) {
    ent delete();
  }
}

function private function_4500aa8d71c49672(v_loc) {
  playFX(level._effect["ruby_sq_reward_spawn"], v_loc);
  var_8b5270de14dff72e = arrayrandomize(namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_ee_rewards", "Default"));
  spawnoptions = common_item::function_65c7b093a7001815(v_loc);

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    var_c46478ea26ca5613 = var_8b5270de14dff72e[i];
    spawneditems = common_item::function_61c2c0251e742ffd(var_c46478ea26ca5613, undefined, spawnoptions);
  }

  if(!isDefined(level.var_3d074dfa9f1794bb.var_92517bb9342029dc)) {
    level.var_3d074dfa9f1794bb.var_92517bb9342029dc = 0;
  }

  if(level.var_3d074dfa9f1794bb.var_92517bb9342029dc < 2) {
    level.var_3d074dfa9f1794bb.var_92517bb9342029dc++;
    common_item::function_61c2c0251e742ffd(%"hash_71e529b5059c785a", 1, spawnoptions);
  }
}