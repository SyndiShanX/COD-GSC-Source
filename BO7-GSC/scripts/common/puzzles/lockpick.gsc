/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\puzzles\lockpick.gsc
***********************************************/

#using script_24f7ed44210ca8cc;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace lockpick;

function private autoexec __init__system__() {
  system::register(#"lockpick", undefined, &function_6619032dbf14d027, undefined);
}

function private function_6619032dbf14d027() {
  ui::lui_registercallback("lockpick_unlocked", &lockpick_unlocked);
  ui::lui_registercallback("lockpick_closed", &lockpick_closed);
  level.lockpicking = spawnStruct();
  level.lockpicking.var_cc8d2991c138d9da = &function_7c88d0b38d7ab4f4;
  level.lockpicking.control_type = 1;

  setdevdvarifuninitialized(@ "hash_bd06b6a7b8fb118f", -1);
}

function private function_18b5273ec6ae0548(allow_exit = 1) {
  helper_prompts = [];
  helper_prompts["prompt_control"] = &"LOCKPICK/PICK_CONTROL";

  if(allow_exit) {
    helper_prompts["prompt_exit"] = &"scripted_widget_common/cancel_activate_prompt";
  }

  return helper_prompts;
}

function function_7c88d0b38d7ab4f4(params) {
  params = strtok(params, " ");
  var_220a2b1a36124a5c = {};
  self.lockpick = spawnStruct();
  self.lockpick.pins = 3;
  self.lockpick.difficulty = 1;
  self.lockpick.var_432b7a8a93ac5bc = 1;
  self.lockpick.enable_callback = &function_6005c5654adcdbad;
  self.lockpick.disable_callback = &function_e63772fed94d1286;

  foreach(param in params) {
    if(isstartstr(param, "lockpick")) {
      kvp = strtok(param, ":");

      if(kvp.size == 2) {
        switch (kvp[0]) {
          case #"hash_d37c9212baf19360":
            self.lockpick.pins = int(kvp[1]);
            break;
          case #"hash_77ab53744e1b8275":
            if(kvp[1] == "easy") {
              self.lockpick.difficulty = 0;
            } else if(kvp[1] == "medium") {
              self.lockpick.difficulty = 1;
            } else if(kvp[1] == "hard") {
              self.lockpick.difficulty = 2;
            } else if(kvp[1] == "veryhard") {
              self.lockpick.difficulty = 3;
            }

            break;
          case #"hash_f492ed4acdf8da83":
            self.lockpick.var_432b7a8a93ac5bc = kvp[1] != "0";
            break;
          case #"hash_a8e1f0acdeca55a5":
            self.lockpick.param = kvp[1];
            break;
        }
      }
    }
  }
}

function function_6005c5654adcdbad() {
  self notify(#"lockpick_door_enable");
  self endon(#"lockpick_door_enable");
  self endon(#"entitydeleted");
  self endon(#"hash_3464c0ca0f7aea6c");
  self.lockpick.var_6e64d22e9a7af6e0 = &function_bc12c16f8b01017e;
  self.open_struct.var_3de5f173c0cfbb1e = 1;
  self notify(#"hash_8d9c05eb098dfdbf");

  while(true) {
    self waittill(#"trigger");

    if(!self.isbashing && self.locked && isDefined(self.lockpick)) {
      level.player thread function_d2ac3bf81c58ca5(self.lockpick.pins, self.lockpick.difficulty, self.lockpick.var_432b7a8a93ac5bc, self, &function_19b73bcdbcf1890a);
    }
  }
}

function function_19b73bcdbcf1890a(var_8ff670d2c6fc5c73) {
  var_8ff670d2c6fc5c73.lockpick = undefined;
}

function function_e63772fed94d1286() {
  self notify(#"hash_3464c0ca0f7aea6c");
  self.lockpick.var_6e64d22e9a7af6e0 = undefined;
}

function function_bc12c16f8b01017e() {
  var_6f4d9827bbf28dee = self.door.lockpick.hint_string;
  var_f7e9246629474dba = self.door.lockpick.hint_icon;
  self.door.lockpick.hint_string = &"lockpick/cursor_hint";
  self.door.lockpick.hint_icon = "hud_icon_objective_lock";
  self.cursor_hint_ent setusewhenhandsoccupied(0);
  self.cursor_hint_ent setusewhenhandsoccupied(1);
  self.door.lockpick.hint_icon = "ui_shared_transparent";

  if(var_6f4d9827bbf28dee != self.door.lockpick.hint_string) {
    self.cursor_hint_ent setHintString(self.door.lockpick.hint_string);
  }

  if(var_f7e9246629474dba != self.door.lockpick.hint_icon) {
    self.cursor_hint_ent sethinticon(self.door.lockpick.hint_icon);
  }
}

function function_6b34017dceb51514(func) {
  level.lockpicking.var_746578a7e7de83be = func;
}

function function_88ca4ed267b1102e() {
  level.lockpicking.var_746578a7e7de83be = undefined;
}

function function_61e52cfa6772fe89(pins, difficulty, var_432b7a8a93ac5bc, var_4a12e33cf5ced339, var_553f5745561e24fb, close_callback, display_dist, use_dist) {
  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"hash_b3f879a1ae3130ac");

  if(isDefined(self.cursor_hint_ent)) {
    return;
  }

  self.var_3de5f173c0cfbb1e = 1;
  self.var_127a8e3076527ea9 = 1;
  hint_ent = self;

  if(isDefined(self.cursor_hint_ent)) {
    hint_ent = self.cursor_hint_ent;
  }

  while(isDefined(hint_ent)) {
    hint_ent waittill(#"trigger", player);
    player thread function_d2ac3bf81c58ca5(pins, difficulty, var_432b7a8a93ac5bc, self, var_553f5745561e24fb, close_callback);
  }
}

function function_11df95c76286e6e9() {
  self.var_127a8e3076527ea9 = undefined;
}

function function_73b536e01081758f(var_185bc3566a8c51fd = 1) {
  var_abe2f8570b0604e = "Hide";

  if(!var_185bc3566a8c51fd) {
    var_abe2f8570b0604e = "Show";
  }

  if(utility::issharedfuncdefined(#"helper_bar_prompts", #"set_state")) {
    utility::callsharedfunc(#"helper_bar_prompts", #"set_state", var_abe2f8570b0604e);
  }
}

function function_d2ac3bf81c58ca5(pins, difficulty, var_432b7a8a93ac5bc, var_8ff670d2c6fc5c73, var_553f5745561e24fb, close_callback, hide_controls, var_fe3faf7c1bed309b) {
  assert(pins > 0 && pins <= 5);
  assert(difficulty >= 0 && difficulty <= 3);

  if(!val::get("allow_lockpick")) {
    return;
  }

  if(isDefined(level.lockpicking.var_746578a7e7de83be) && !self[[level.lockpicking.var_746578a7e7de83be]](var_8ff670d2c6fc5c73)) {
    return;
  }

  if(utility::callsharedfunc(#"hint", #"exists", "lockpick_hint")) {
    utility::callsharedfunc(#"hint", #"add_wait", "lockpick_hint", undefined, undefined, "lockpick_hint_close", undefined, undefined, 0);
  }

  val::set_array("allow_lockpick", ["allow_equipment_wheel", "allow_spy_cam", "allow_interactive_map", "allow_lockpick", "allow_keypad_puzzle", "allow_frequency_puzzle", "allow_cipher_puzzle", "allow_skill_select", "allow_reward_select", "allow_connection_puzzle"], 0);
  val::set("allow_lockpick", "weapon", 0);
  scripted_widgets::create("lockpick", "scripted_widget_lockpick");
  scripted_widgets::set_position("lockpick", 0, 0, 1, 1);

  if(!isDefined(hide_controls)) {
    hide_controls = 0;
  }

  function_73b536e01081758f(hide_controls);

  if(!isDefined(self.lockpick)) {
    self.lockpick = spawnStruct();
  }

  if(isDefined(var_8ff670d2c6fc5c73.lockpick.param)) {
    level.player function_b554aa7f699db841(var_8ff670d2c6fc5c73.lockpick.param);
  }

  self.lockpick.var_8ff670d2c6fc5c73 = var_8ff670d2c6fc5c73;
  self.lockpick.var_553f5745561e24fb = var_553f5745561e24fb;
  self.lockpick.close_callback = close_callback;
  self.lockpick.var_fe3faf7c1bed309b = var_fe3faf7c1bed309b;
  control_type = level.lockpicking.control_type;

  var_d9b5ffadcf1c681a = getdvarint(@ "hash_bd06b6a7b8fb118f");

  if(var_d9b5ffadcf1c681a > 0 && var_d9b5ffadcf1c681a < 2) {
    control_type = var_d9b5ffadcf1c681a;
  }

  fields = [];
  fields["difficulty"] = difficulty;
  fields["pins"] = pins;
  fields["allow_exit"] = var_432b7a8a93ac5bc;
  fields["control_type"] = control_type;

  if(utility::issharedfuncdefined(#"helper_bar_prompts", #"add_array")) {
    utility::callsharedfunc(#"helper_bar_prompts", #"add_array", "lockpick", function_18b5273ec6ae0548(var_432b7a8a93ac5bc), 1);
  }

  if(utility::issharedfuncdefined(#"helper_bar_prompts", #"set_position")) {
    utility::callsharedfunc(#"helper_bar_prompts", #"set_position", -333, -200);
  }

  scripted_widgets::function_dd7a63eea5bde0dc("lockpick", fields, 1);
  namespace_2e2cfc2d2aa907c8::hide("lockpick", "Lockpicking", 1, 1);
  val::set("allow_lockpick", "allow_movement", 0);
  val::set("allow_lockpick", "freezecontrols_allowlook", 1);
  val::set("allow_lockpick", "cg_drawcrosshair", 0);
  val::set("allow_lockpick", "usability", 0);

  if(!var_fe3faf7c1bed309b) {
    self enablephysicaldepthoffieldscripting(3);
    self setphysicaldepthoffield(1, 0, 10);
  }

  thread function_115dc62938b72268();
}

function function_b554aa7f699db841(param) {
  if(isDefined(param)) {
    scripted_widgets::function_93b2788e05115648("lockpick", param);
  }
}

function function_f4fd27ae554a83d7(delay) {
  scripted_widgets::destroy("lockpick");

  if(utility::issharedfuncdefined(#"helper_bar_prompts", #"remove_group")) {
    utility::callsharedfunc(#"helper_bar_prompts", #"remove_group", "lockpick");
  }

  if(isDefined(delay)) {
    wait delay;
  }

  namespace_2e2cfc2d2aa907c8::reset("lockpick");
  val::reset_all("allow_lockpick");

  if(!self.lockpick.var_fe3faf7c1bed309b) {
    self disablephysicaldepthoffieldscripting();
  }
}

function function_4393316036935974(delay = 0.2, var_43545361a51842e5 = 0) {
  if(scripted_widgets::is_active("lockpick")) {
    if(var_43545361a51842e5) {
      scripted_widgets::set_state("lockpick", "JostleReset");
    } else {
      scripted_widgets::set_state("lockpick", "Reset");
    }

    wait max(delay, 0.2);
    scripted_widgets::set_state("lockpick", "Default");
  }
}

function function_b2724b1a6b5c67cb() {
  return level utility::flag("scripted_widgets_initialized") && scripted_widgets::is_active("lockpick");
}

function function_933f801e9442bb5e(control_type) {
  assert(control_type >= 0 && control_type < 2);
  level.lockpicking.control_type = control_type;
}

function private function_115dc62938b72268() {
  self endon("scripted_widget_destroyed_" + "lockpick");
  self waittill(#"death");
  thread function_f4fd27ae554a83d7();
}

function private lockpick_unlocked(val) {
  self notify(#"unlocked");

  if(isDefined(self.lockpick.var_8ff670d2c6fc5c73)) {
    self.lockpick.var_8ff670d2c6fc5c73 notify(#"unlocked");
  }

  if(isDefined(self.lockpick.var_553f5745561e24fb)) {
    self thread[[self.lockpick.var_553f5745561e24fb]](self.lockpick.var_8ff670d2c6fc5c73);
  }

  if(isDefined(self.lockpick) && isDefined(self.lockpick.var_8ff670d2c6fc5c73) && self.lockpick.var_8ff670d2c6fc5c73.var_127a8e3076527ea9) {
    self.lockpick.var_8ff670d2c6fc5c73 function_11df95c76286e6e9();
  }

  function_f4fd27ae554a83d7(0.5);
}

function private lockpick_closed(val) {
  self notify(#"lockpick_closed");

  if(isDefined(self.lockpick.var_8ff670d2c6fc5c73)) {
    self.lockpick.var_8ff670d2c6fc5c73 notify(#"lockpick_closed");
  }

  if(isDefined(self.lockpick.close_callback)) {
    self thread[[self.lockpick.close_callback]](self.lockpick.var_8ff670d2c6fc5c73);
  }

  function_f4fd27ae554a83d7();
}