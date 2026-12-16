/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\nvg.gsc
***********************************************/

#using script_49e4a4c208f44b76;
#using script_63a08d721a3267bc;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\analyticslog;
#using scripts\mp\flags;

#namespace nvg;

function runnvg() {
  val::nuke("nvg");

  if(!flags::gameflag("prematch_done") && isDefined(self.infil)) {
    val::set("runNVG", "nvg", 0);
    thread allownvgsatmatchstart();
  } else {
    val::reset_all("runNVG");
  }

  if(!isDefined(self.pers["useNVG"])) {
    self.pers["useNVG"] = 0;
  }

  if(!isDefined(self.pers["killstreak_forcedNVGOff"])) {
    self.pers["killstreak_forcedNVGOff"] = 0;
  }

  thread function_3cacc0efc9e11170();
  thread function_56123d6181dc1406();
  thread nvg_monitor();
}

function allownvgsatmatchstart() {
  self notify(#"hash_858974e8e59205d6");
  self endon(#"hash_858974e8e59205d6");
  self endon(#"disconnect");
  flags::gameflagwait("prematch_done");
  val::reset_all("runNVG");
}

function clearnvg(clearmodel) {
  if(isDefined(self.nvg3rdpersonmodel)) {
    if(clearmodel) {
      self detach(self.nvg3rdpersonmodel, "j_head");
    }

    self.nvg3rdpersonmodel = undefined;
  }
}

function savenvgstate() {
  if(self isnightvisionon()) {
    self.pers["useNVG"] = 1;
    return;
  }

  if(!self isnightvisionon() && !self.pers["killstreak_forcedNVGOff"]) {
    self.pers["useNVG"] = 0;
  }
}

function nvg_monitor() {
  self notify(#"nvg_monitor");
  self endon(#"nvg_monitor");
  self endon(#"disconnect");

  while(true) {
    result = utility::waittill_any_return("night_vision_on", "night_vision_off", "death");

    if(!isDefined(result)) {
      continue;
    }

    if(result == "death") {
      if(isbrgamemode() && game_utility::getgametype() == "dmz") {
        self nightvisionviewoff(1);
        function_2aa63e84655a8f87(0);
      }

      break;
    }

    enabled = result == "night_vision_on";
    function_2aa63e84655a8f87(enabled);
  }
}

function function_2aa63e84655a8f87(isenabled) {
  savenvgstate();
  nvg_update3rdperson(isenabled);

  if(isenabled) {
    level notify(#"hash_d94a0708ab9a7c55");
  }

  function_137d72b11872dddf(isenabled);
  var_92a7c5d235ba6859 = gettime();
  duration = var_92a7c5d235ba6859 - (isDefined(self.var_16a022999cfde024) ? self.var_a7a18d0e9d96f58a : 0);
  analyticslog::logevent_nvgtoggled(gettime(), self.lifeid, self.origin, isenabled, duration, "none");
  self.var_a7a18d0e9d96f58a = var_92a7c5d235ba6859;
}

function function_3cacc0efc9e11170() {
  level endon(#"game_ended");
  self notify(#"hash_b0b48ccd0f7eb6c4");
  self endon(#"hash_b0b48ccd0f7eb6c4");
  thread function_c9cc80d35516ab43();
  self endon(#"disconnect");

  while(true) {
    self waittill(#"pickup_object");
    childthread function_52f4a4182eecfa26();

    if(utility::is_player_gamepad_enabled()) {
      function_c3a79132fb26cc7e(0);
    }

    utility::waittill_any("manual_drop", "force_manual_drop", "manual_drop_cleanup", "bomb_planted", "death");

    if(utility::is_player_gamepad_enabled()) {
      function_c3a79132fb26cc7e(1);
    }
  }
}

function function_c9cc80d35516ab43() {
  self endon(#"hash_b0b48ccd0f7eb6c4");
  self endon(#"disconnect");
  level waittill(#"start_game_ended");

  if(isDefined(self)) {
    function_c3a79132fb26cc7e(0);
  }
}

function function_137d72b11872dddf(isenabled) {
  togglelight = isenabled ? "on" : "off";
  self setscriptablepartstate("3PLight", togglelight, 0);
}

function function_56123d6181dc1406() {
  level endon(#"game_ended");
  self notify(#"hash_631229f66b0bb06c");
  self endon(#"hash_631229f66b0bb06c");
  self endon(#"disconnect");
  self endon(#"death");

  while(true) {
    childthread function_9d21f3cb9cbff047("grenade_pullback");
    childthread function_9d21f3cb9cbff047("weapon_switch");
    childthread function_9d21f3cb9cbff047("offhand_end");
    self waittill(#"hash_a53f98f3b83ff269", newweapon);

    if(!isDefined(newweapon) || !function_50f2960cc66d5e9b(newweapon)) {
      function_d540b9a052b971d7(1);
    } else {
      function_d540b9a052b971d7(0);
    }

    if(self.pers["useNVG"]) {
      function_137d72b11872dddf(function_938e6eaf1e289d9f());
    }
  }
}

function function_9d21f3cb9cbff047(waittillstring) {
  self endon(#"hash_a53f98f3b83ff269");
  self waittill(waittillstring, weapon);
  self notify(#"hash_a53f98f3b83ff269", weapon);
}

function function_938e6eaf1e289d9f() {
  cantoggle = istrue(self.var_89a0227aedb04d0c);
  return cantoggle;
}

function function_d540b9a052b971d7(cantoggle) {
  if(cantoggle) {
    self.var_89a0227aedb04d0c = 1;
    return;
  }

  self.var_89a0227aedb04d0c = undefined;
}

function function_50f2960cc66d5e9b(weapon) {
  if(!isDefined(weapon.basenamehash)) {
    return 0;
  }

  switch (weapon.basenamehash) {
    case % "super_remote_map_mp":
    case % "hb_sensor_mp":
    case % "ks_remote_device_mp":
    case % "ks_remote_map_mp":
    case % "super_remote_device_mp":
    case % "iw9_me_riotshield_mp":
      return 1;
    default:
      return 0;
  }
}

function function_52f4a4182eecfa26() {
  self endon(#"manual_drop");
  self endon(#"force_manual_drop");
  self notify(#"hash_bbde4cfb14e56980");
  self endon(#"hash_bbde4cfb14e56980");

  while(true) {
    self waittill(#"input_type_changed");
    function_c3a79132fb26cc7e(!utility::is_player_gamepad_enabled());
  }
}

function function_c3a79132fb26cc7e(isallowed) {
  if(isallowed) {
    val::reset_all("blockNVGs");
    return;
  }

  val::set("blockNVGs", "nvg", 0);
}

function nvg_get3rdpersonupmodel() {
  modelup = undefined;

  if(isDefined(level.nvgheadoverrides[self.operatorcustomization.head])) {
    modelup = level.nvgheadoverrides[self.operatorcustomization.head]["up"];
  }

  modeloverride = getDvar(@ "hash_59fbd1482230b72f");

  if(modeloverride) {
    modelup = modeloverride;
  }

  return modelup;
}

function nvg_get3rdpersondownmodel() {
  modeldown = undefined;

  if(isDefined(level.nvgheadoverrides[self.operatorcustomization.head])) {
    modeldown = level.nvgheadoverrides[self.operatorcustomization.head]["down"];
  }

  modeloverride = getDvar(@ "hash_59fbd1482230b72f");

  if(modeloverride) {
    modeldown = modeloverride;
  }

  return modeldown;
}

function nvg_update3rdperson(enabled) {
  if(isDefined(self.nvg3rdpersonmodel)) {
    self detach(self.nvg3rdpersonmodel, "j_head");
    self.nvg3rdpersonmodel = undefined;
  }

  if(getdvarint(@ "hash_e3e35ec6cd674ca", 0) == 1) {
    return;
  }

  if(enabled) {
    modeldown = nvg_get3rdpersondownmodel();

    if(isDefined(modeldown)) {
      self.nvg3rdpersonmodel = modeldown;
      self attach(self.nvg3rdpersonmodel, "j_head");
    }

    return;
  }

  modelup = nvg_get3rdpersonupmodel();

  if(isDefined(modelup)) {
    self.nvg3rdpersonmodel = modelup;
    self attach(self.nvg3rdpersonmodel, "j_head");
  }
}

function function_c58b7b66805088f5() {
  return utility::function_2a082dafe6f4bd5b() && !namespace_b89e5a196c93a093::isbackpackinventoryenabled() && !self.gulag;
}