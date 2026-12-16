/****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\puzzles\frequency_matching_puzzle.gsc
****************************************************************/

#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_1f55da66d893325b;

function private autoexec __init__system__() {
  system::register(#"frequency_matching_puzzle", undefined, undefined, &post_main);
}

function private post_main() {
  ui::lui_registercallback("frequency_puzzle_matching", &function_b86a9605acd4d4a7);
  ui::lui_registercallback("frequency_puzzle_closed", &function_5de683bf6f9d243c);
  ui::lui_registercallback("frequency_puzzle_freq_dial_pos", &function_c33abfa893670c17);
  ui::lui_registercallback("frequency_puzzle_amp_dial_pos", &function_3972ecee78e597fd);

  setdvarifuninitialized(@ "hash_a4fbcc8ed46ce3cb", 0);
  setdevdvar(@ "hash_a437d6d2e885946", 5, 0, 63);
  setdevdvar(@ "hash_9113594d56b0bf35", 0.4, 0, 0.5);
  setdevdvar(@ "hash_da86cdceec41c53a", 2, 0, 31);
  setdevdvar(@ "hash_bebdf830d89c7985", 0.5, 0, 1);
}

function private function_18b5273ec6ae0548(allow_exit = 1, match_frequency = 1, use_stick_rotation_controls = 0) {
  helper_prompts = [];

  if(use_stick_rotation_controls) {
    helper_prompts["prompt_amplitude"] = [ &"frequency_matching_puzzle/amplitude_controls", &"FREQUENCY_MATCHING_PUZZLE/AMPLITUDE_ROTATE_CONTROLS_GAMEPAD"];

    if(match_frequency) {
      helper_prompts["prompt_phase"] = [ &"frequency_matching_puzzle/frequency_controls", &"FREQUENCY_MATCHING_PUZZLE/FREQUENCY_ROTATE_CONTROLS_GAMEPAD"];
    } else {
      helper_prompts["prompt_phase"] = [ &"frequency_matching_puzzle/phase_controls", &"FREQUENCY_MATCHING_PUZZLE/PHASE_ROTATE_CONTROLS_GAMEPAD"];
    }
  } else {
    helper_prompts["prompt_amplitude"] = [ &"frequency_matching_puzzle/amplitude_controls", &"frequency_matching_puzzle/amplitude_controls_gamepad"];

    if(match_frequency) {
      helper_prompts["prompt_phase"] = [ &"frequency_matching_puzzle/frequency_controls", &"frequency_matching_puzzle/frequency_controls_gamepad"];
    } else {
      helper_prompts["prompt_phase"] = [ &"frequency_matching_puzzle/phase_controls", &"frequency_matching_puzzle/phase_controls_gamepad"];
    }
  }

  if(allow_exit) {
    helper_prompts["prompt_exit"] = &"scripted_widget_common/cancel_activate_prompt";
  }

  return helper_prompts;
}

function function_29215231924e9130(widget, freq = 5, var_3eb28c4f7846059c = 0.4, peaks = 0, rate = 5, falloff = 0, perturbation = 0, allow_exit = 1, match_frequency = 1, difficulty = "easy", time = 1, var_194c3ef49c0313d9 = 1, param = "Default", use_set_frequencies = 0, use_stick_rotation_controls = 0) {
  if(!val::get("allow_frequency_puzzle")) {
    return false;
  }

  val::set("freq_match_puzzle", "allow_movement", 0);
  val::set("freq_match_puzzle", "freezecontrols_allowlook", 1);
  val::set("freq_match_puzzle", "cg_drawcrosshair", 0);
  val::set("freq_match_puzzle", "usability", 0);
  val::set("freq_match_puzzle", "show_hud", 0);
  val::set_array("freq_match_puzzle", arrayremove(["allow_equipment_wheel", "allow_spy_cam", "allow_interactive_map", "allow_lockpick", "allow_keypad_puzzle", "allow_frequency_puzzle", "allow_cipher_puzzle", "allow_skill_select", "allow_reward_select", "allow_connection_puzzle"], "allow_frequency_puzzle"), 0);

  if(utility::callsharedfunc(#"hint", #"exists", "radio_signal_hint")) {
    utility::callsharedfunc(#"hint", #"add_wait", "radio_signal_hint", undefined, undefined, "radio_signal_hint_close", undefined, undefined, 0);
  }

  self.var_38a5b2e851fe7867 = spawnStruct();
  self.var_38a5b2e851fe7867.time = time;
  self.var_38a5b2e851fe7867.var_44d36925a7312a1a = 0;
  self.var_38a5b2e851fe7867.var_4b6b53fd75a0fa6e = 0;
  fields = [];
  fields["frequency"] = freq;
  fields["amplitude"] = var_3eb28c4f7846059c;
  fields["peaks"] = peaks;
  fields["rate"] = rate;
  fields["falloff"] = falloff;
  fields["perturbation"] = perturbation + 0.5;
  fields["allow_exit"] = allow_exit;
  fields["match_frequency"] = match_frequency;
  fields["show_master_frequency"] = var_194c3ef49c0313d9;
  fields["use_set_frequencies"] = use_set_frequencies;
  fields["use_stick_rotation_controls"] = use_stick_rotation_controls;
  scripted_widgets::create("freq_match_puzzle", "scripted_widget_frequency_matching_puzzle");
  scripted_widgets::set_position("freq_match_puzzle", 0, 0, 1, 1);
  scripted_widgets::function_dd7a63eea5bde0dc("freq_match_puzzle", fields, 1);
  scripted_widgets::set_state("freq_match_puzzle", difficulty);
  scripted_widgets::function_93b2788e05115648("freq_match_puzzle", param);

  if(utility::issharedfuncdefined(#"helper_bar_prompts", #"add_array")) {
    utility::callsharedfunc(#"helper_bar_prompts", #"add_array", "freq_match_puzzle", function_18b5273ec6ae0548(allow_exit, match_frequency, use_stick_rotation_controls));
  }

  if(utility::issharedfuncdefined(#"helper_bar_prompts", #"set_position")) {
    utility::callsharedfunc(#"helper_bar_prompts", #"set_position", 0, -48);
  }

  thread function_76488a7f1bab069b();
  thread function_8f14e3f891aaac1d();
  thread function_56c1aab2118a86a3();
  return true;
}

function function_4b8de1a9e27d3e0e(var_60ef8a311df4940c = 0.5, var_956a6190eed5874 = 0.5) {
  freq = var_60ef8a311df4940c * 63;
  var_3eb28c4f7846059c = var_956a6190eed5874 * 0.4;
  scripted_widgets::function_f15c5dfb6c0f57c7("freq_match_puzzle", "frequency", freq);
  scripted_widgets::function_f15c5dfb6c0f57c7("freq_match_puzzle", "amplitude", var_3eb28c4f7846059c);
}

function function_55f4f04c541fa560(difficulty) {
  if(scripted_widgets::is_active("freq_match_puzzle")) {
    scripted_widgets::set_state("freq_match_puzzle", difficulty);
  }
}

function function_2f4903b164fb7a58() {
  if(scripted_widgets::is_active("freq_match_puzzle")) {
    fields = scripted_widgets::function_1cbc8727b7beb808("freq_match_puzzle", ["allow_exit", "match_frequency"]);
    fields["frequency"] = randomintrange(2, 12);
    fields["amplitude"] = randomfloatrange(0.2, 0.45);
    fields["peaks"] = 0;
    fields["rate"] = randomintrange(2, 10);
    fields["falloff"] = 0;
    fields["perturbation"] = 0.5;
    scripted_widgets::function_dd7a63eea5bde0dc("freq_match_puzzle", fields, 1);
  }
}

function function_b4fc559992010c5() {
  return self.var_38a5b2e851fe7867.var_44d36925a7312a1a ?? 0;
}

function function_b7e2ea8ea350df87() {
  return self.var_38a5b2e851fe7867.var_4b6b53fd75a0fa6e ?? 0;
}

function private function_b86a9605acd4d4a7(val) {
  if(val != 0) {
    self notify(#"hash_f90c8d78d953e77a");
    thread function_d6efd5e53bc84a09();
    return;
  }

  self notify(#"hash_89c208d9e1bb6b0");
}

function private function_c33abfa893670c17(val) {
  if(utility::issharedfuncdefined(#"engine", #"setomnvarforallclients")) {
    if(val != 0) {
      utility::callsharedfunc(#"engine", #"setomnvarforallclients", "freq_puzzle_player_freq_dial_position", val);
      return;
    }

    utility::callsharedfunc(#"engine", #"setomnvarforallclients", "freq_puzzle_player_freq_dial_position", -1);
  }
}

function private function_3972ecee78e597fd(val) {
  if(utility::issharedfuncdefined(#"engine", #"setomnvarforallclients")) {
    if(val != 0) {
      utility::callsharedfunc(#"engine", #"setomnvarforallclients", "freq_puzzle_player_amp_dial_position", val);
      return;
    }

    utility::callsharedfunc(#"engine", #"setomnvarforallclients", "freq_puzzle_player_amp_dial_position", -1);
  }
}

function private function_76488a7f1bab069b() {
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"hash_aec8b78765e093c2", val);

    if(isDefined(self.var_38a5b2e851fe7867) && isDefined(self.var_38a5b2e851fe7867.var_44d36925a7312a1a)) {
      self.var_38a5b2e851fe7867.var_44d36925a7312a1a = function_86c3455a48ce14f1(val);
    }
  }
}

function private function_8f14e3f891aaac1d() {
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"hash_c953d931dfa699d5", val);

    if(isDefined(self.var_38a5b2e851fe7867) && isDefined(self.var_38a5b2e851fe7867.var_4b6b53fd75a0fa6e)) {
      self.var_38a5b2e851fe7867.var_4b6b53fd75a0fa6e = function_86c3455a48ce14f1(val);
    }
  }
}

function private function_86c3455a48ce14f1(var_9081c73f42100d5) {
  var_e10a8a6895a21581 = var_9081c73f42100d5[var_9081c73f42100d5.size - 1];

  if(var_e10a8a6895a21581 > 100) {
    return ((var_e10a8a6895a21581 - 100) * -1 / 100);
  }

  return var_e10a8a6895a21581 / 100;
}

function private function_d6efd5e53bc84a09() {
  self notify(#"frequency_match_puzzle_timer");
  self endon(#"frequency_match_puzzle_timer");
  self endon(#"hash_1e7535a07a89e865");
  self endon(#"hash_89c208d9e1bb6b0");
  self endon(#"death_or_disconnect");

  if(isDefined(self.var_38a5b2e851fe7867) && isDefined(self.var_38a5b2e851fe7867.time)) {
    wait self.var_38a5b2e851fe7867.time;
  }

  self notify(#"hash_ab6f2341fd1e1df0");

  if(utility::issharedfuncdefined(#"signal_detected", #"hash_1ae6fdae3354a581")) {
    utility::callsharedfunc(#"signal_detected", #"hash_1ae6fdae3354a581");
  }

  scripted_widgets::function_f15c5dfb6c0f57c7("freq_match_puzzle", "success", 1);

  if(utility::issharedfuncdefined(#"frequency_puzzle", #"puzzle_complete")) {
    thread utility::callsharedfunc(#"frequency_puzzle", #"puzzle_complete");
    return;
  }

  thread function_5de683bf6f9d243c();
}

function private function_56c1aab2118a86a3() {
  self endon(#"disconnect");
  self endon(#"hash_1e7535a07a89e865");
  self waittill(#"death");
  thread function_5de683bf6f9d243c();
}

function function_5de683bf6f9d243c(val) {
  scripted_widgets::destroy("freq_match_puzzle");
  self notify(#"hash_1e7535a07a89e865");
  self.var_38a5b2e851fe7867 = undefined;
  val::reset_all("freq_match_puzzle");

  if(utility::issharedfuncdefined(#"helper_bar_prompts", #"remove_group")) {
    utility::callsharedfunc(#"helper_bar_prompts", #"remove_group", "freq_match_puzzle");
  }

  utility::callsharedfunc(#"frequency_puzzle", #"puzzle_closed");
}