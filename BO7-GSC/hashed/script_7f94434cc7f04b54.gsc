/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f94434cc7f04b54.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\ui;
#using scripts\common\utility;

#namespace namespace_3f13d4e764676677;

function autoexec init() {
  if(getdvarint(@ "hash_311ace67d8fa9823", 1) == 0) {
    return;
  }

  level ui::lui_registercallback("toggle_camera_view", &function_d566a147fead1cc4);
  callback::add(#"player_spawned", &function_8f0941e4910c2d09);
  level.var_c57ff57d8b66d391 = 1;
  callback::add(#"player_connect", &function_1c077eb1ecd1777e);
}

function private function_1c077eb1ecd1777e(params) {
  thread function_9d2174ef02e374c5();
}

function private function_9d2174ef02e374c5() {
  thread function_8f0941e4910c2d09();

  if(!isbot(self)) {
    self notifyonplayercommand("zm_down_press", "+actionslot 2");
    self notifyonplayercommand("zm_down_release", "-actionslot 2");
    self notifyonplayercommand("zm_down_toggle", "third_person_toggle");
  }

  thread function_947ad0e23995cada();
}

function private function_947ad0e23995cada() {
  self endon(#"disconnect");
  var_3cb45f3e8fffbb05 = 0;
  var_b5fa3e733d8bfb48 = 500;
  var_2e7980c6e49ab862 = var_b5fa3e733d8bfb48 / 1000;
  var_d3081cc8b026a873 = 1000;
  value = undefined;

  while(true) {
    if(var_3cb45f3e8fffbb05 == 0) {
      value = utility::waittill_any_return("zm_down_press", "zm_down_release", "zm_down_toggle");
    } else {
      value = utility::waittill_any_timeout(var_2e7980c6e49ab862, "zm_down_release");
    }

    if(!isalive(self) || !isDefined(value)) {
      continue;
    }

    if(isDefined(self.var_6eec07112ad043b8) && gettime() < self.var_6eec07112ad043b8 + var_d3081cc8b026a873) {
      var_3cb45f3e8fffbb05 = 0;
      continue;
    }

    var_f1a4fb89f4d20731 = 0;

    if(value == "zm_down_release") {
      var_3cb45f3e8fffbb05 = 0;
    } else if(value == "timeout" || value == "zm_down_toggle") {
      var_f1a4fb89f4d20731 = 1;
      var_3cb45f3e8fffbb05 = 0;
    } else if(var_3cb45f3e8fffbb05 == 0) {
      var_3cb45f3e8fffbb05 = gettime();
    }

    if(var_f1a4fb89f4d20731) {
      function_34c3c4b41d5d08ac();
    }
  }
}

function private function_34c3c4b41d5d08ac(override) {
  if(!isPlayer(self)) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(isDefined(self.var_7efe9d6a267112b9)) {
    return;
  }

  if(isalive(self) && !self isvehicleactive() && !self.disable_third_person_toggle && !self isemoteactive()) {
    var_4e696c1264ef4e4a = self getcamerathirdperson();

    if(isDefined(override)) {
      var_4e696c1264ef4e4a = !override;
    }

    self setcamerathirdperson(!var_4e696c1264ef4e4a);
    self setclientomnvar("ui_toggle_third_person", !var_4e696c1264ef4e4a);
    self notify(#"toggle_third_person");
    self setplayerdata("common", "mpProgression", "thirdPerson", !var_4e696c1264ef4e4a);
  }
}

function private function_8f0941e4910c2d09(params) {
  var_2f074dacf1c6f38f = self getplayerdata("common", "mpProgression", "thirdPerson");

  if(!isDefined(var_2f074dacf1c6f38f)) {
    return;
  }

  if(var_2f074dacf1c6f38f) {
    function_34c3c4b41d5d08ac(1);
    return;
  }

  function_34c3c4b41d5d08ac(0);
}

function private function_d566a147fead1cc4(entnum) {
  function_34c3c4b41d5d08ac();
}