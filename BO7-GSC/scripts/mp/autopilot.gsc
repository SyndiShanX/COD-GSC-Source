/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\autopilot.gsc
**************************************/

#using script_6276e85e5a96fa38;
#using scripts\common\callbacks;
#using scripts\common\scripted_widgets;
#using scripts\mp\bots\bots;
#using scripts\mp\bots\bots_personality;
#using scripts\mp\bots\bots_util;

#namespace autopilot;

function initialize(var_56da166135602a9f, var_9ec61746afb314e2, var_41823fbec6e42cc0) {
  assert(!isDefined(level.autopilot));
  level.autopilot = spawnStruct();
  level.autopilot.var_3564d4561f8e39f6 = &function_7beafe7feb64f319;
  level.autopilot.var_94abf03bbaf9fe40 = &function_fdbe338ebfc9287d;
  level.autopilot.var_c4f4308cd814658d = var_56da166135602a9f ?? &function_361fa6c2c4638a39;
  level.autopilot.var_4f8260d1c5f43ba1 = var_9ec61746afb314e2 ?? &function_cada5d214acf3668;

  if(isDefined(var_41823fbec6e42cc0)) {
    if(isarray(var_41823fbec6e42cc0)) {
      assert(var_41823fbec6e42cc0.size != 0);
      level.autopilot.var_b70508c0fd60adb0 = var_41823fbec6e42cc0;
      level.autopilot.var_4a9712fc1e07a8e1 = &function_12308b38368141e2;
    } else {
      assert(isfunction(var_41823fbec6e42cc0));
      level.autopilot.var_4a9712fc1e07a8e1 = var_41823fbec6e42cc0;
    }
  }

  callback::add(#"player_spawned", &onplayerspawned);
}

function private function_7beafe7feb64f319() {
  while(!isDefined(level.bot_variables_initialized)) {
    waitframe();
  }

  self notify(#"hash_25935ca619fc61e5");

  if(getdvarint(@ "hash_fe3e7c107fe932a0", 1) == 1) {
    if(!scripted_widgets::is_active("autopilot_indicator")) {
      scripted_widgets::create("autopilot_indicator", "scripted_widget_generic_text");
      scripted_widgets::function_f15c5dfb6c0f57c7("autopilot_indicator", "locstring_index", getlocstringindex(&"shared_hintstrings/autopilot"));
      scripted_widgets::set_state("autopilot_indicator", "BottomCenter");
      scripted_widgets::set_position("autopilot_indicator", 0, -150, 1, 2);
    }
  }

  self function_960e507a760027e5(1);
  self.entity_number = self getentitynumber();
  assert(isDefined(level.autopilot));

  if(isDefined(level.autopilot.var_4f8260d1c5f43ba1)) {
    self[[level.autopilot.var_4f8260d1c5f43ba1]]();
  }

  if(!isDefined(self.var_f188ea8f251285a0)) {
    self.var_f188ea8f251285a0 = 1;
  }

  namespace_c54aa8935cdfac9f::bot_set_difficulty("regular");
  bots::function_7226c9d17a3ed27(self.var_f188ea8f251285a0, 1);

  if(self botgetdifficultysetting("advancedPersonality") && self botgetdifficultysetting("strategyLevel") > 0) {
    bots_personality::function_cc26fb6ecde979dc(0);
  }

  if(bots_util::function_deef484b5b3a3977()) {
    self._blackboard = self getaiblackboard();
  }

  if(self.var_f188ea8f251285a0) {
    bots::function_da11fef8993884fd();
  }

  self.var_f188ea8f251285a0 = 0;
  bots::function_abd267784d89d474();
  bots::bot_restart_think_threads();
  thread function_a7196e74ccccbfc4();
  thread watchdeaththread();
}

function private function_a7196e74ccccbfc4() {
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level waittill(#"game_ended");
  self.pers[#"hash_1d057e7863454d0e"] = 1;
  self playerexitautopilotmode();
}

function private watchdeaththread() {
  self endon(#"exit_autopilot");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(#"death");
  self.pers[#"hash_1d057e7863454d0e"] = 1;
  self playerexitautopilotmode();
}

function private onplayerspawned(params) {
  if(!self.pers[#"hash_1d057e7863454d0e"]) {
    return;
  }

  self.pers[#"hash_1d057e7863454d0e"] = undefined;
  self function_ffb0711adb6d8d0d();
}

function private function_fdbe338ebfc9287d() {
  self notify(#"exit_autopilot");

  if(scripted_widgets::is_active("autopilot_indicator")) {
    scripted_widgets::destroy("autopilot_indicator");
  }

  assert(isDefined(level.autopilot));

  if(isDefined(level.autopilot.var_4a9712fc1e07a8e1)) {
    self[[level.autopilot.var_4a9712fc1e07a8e1]]();
  }

  if(isalive(self)) {
    bots::function_d6d7302eef28e1ae();
  }

  bots::function_2bc9768ae531395e();
  self._blackboard = undefined;
  self function_960e507a760027e5(0);

  if(isalive(self) && getdvarfloat(@ "hash_876e1130767adf57", -1) > 0) {
    thread function_3ce1c38d17ea81f7();
  }
}

function private function_3ce1c38d17ea81f7() {
  self endon(#"disconnect");
  self endon(#"hash_25935ca619fc61e5");
  afktime = 0;

  while(true) {
    prev_origin = self.origin;
    var_212ab9c84f332814 = self getplayerangles();
    wait 1;
    afktime += 1;

    if(distance(prev_origin, self.origin) > 5 || distance(var_212ab9c84f332814, self getplayerangles()) > 5) {
      afktime = 0;
    }

    if(afktime >= getdvarfloat(@ "hash_876e1130767adf57", -1)) {
      self function_ffb0711adb6d8d0d();
    }
  }
}

function private function_361fa6c2c4638a39() {
  if(!isalive(self)) {
    self.pers[#"hash_1d057e7863454d0e"] = undefined;
    return false;
  }

  return true;
}

function private function_cada5d214acf3668() {}

function private function_12308b38368141e2() {
  assert(isDefined(level.autopilot.var_b70508c0fd60adb0));

  foreach(signal in level.autopilot.var_b70508c0fd60adb0) {
    self notify(signal);
  }
}