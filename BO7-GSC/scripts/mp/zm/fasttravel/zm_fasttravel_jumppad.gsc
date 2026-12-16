/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\fasttravel\zm_fasttravel_jumppad.gsc
**************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\overlord.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\interaction.gsc;
#using script_35ea2ad71d73089b;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_e7c0089ef7995b8c;

function private autoexec __init__system__() {
  system::register(#"hash_347e14637e8066d2", undefined, undefined, &function_ba8fcdc1f040bfcb);
}

function private function_ba8fcdc1f040bfcb() {
  level utility::flag_wait_all("zm_sat_firefly_script_fasttravel_jumppads_create_script_completed", "scriptables_ready");

  if(level.gametypebundle.var_809dd58f8a112f22) {
    level val::group_register("player_ft_jp_jumping", ["usability", "weapon_pickup", "supers", "allow_scripted_bgb_use", "gesture", "killstreaks", "allow_movement", "allow_jump", "crouch", "prone", "slide_boost", "show_hud", "equipment_primary", "equipment_secondary", "damage"]);
    level.var_fb4ce2ccb8add9ab = getentitylessscriptablearray("jumppad_path_end", #script_noteworthy);
  }

  level.var_29dee4dd5bc6e9a0 = getentitylessscriptablearray("zm_jumppad", #targetname);

  for(i = 0; i < level.var_29dee4dd5bc6e9a0.size; i++) {
    var_47aa52fbfb03fb03 = level.var_29dee4dd5bc6e9a0[i];

    if(!isDefined(var_47aa52fbfb03fb03.script_noteworthy)) {
      assertmsg("<dev string:x24>" + var_47aa52fbfb03fb03.origin + "<dev string:x50>");
      continue;
    }

    if(var_47aa52fbfb03fb03 utility::function_de1f80d93273abf5()) {
      var_47aa52fbfb03fb03.scriptable = var_47aa52fbfb03fb03;
    } else {
      var_47aa52fbfb03fb03.scriptable = spawnscriptable(%"sat_zm_fasttravel_jumppad", var_47aa52fbfb03fb03.origin, var_47aa52fbfb03fb03.angles);
    }

    if(!level.gametypebundle.var_809dd58f8a112f22) {
      var_47aa52fbfb03fb03.scriptable utility::function_32b24db3127bff40("ping", "off");
      continue;
    }

    if(isent(var_47aa52fbfb03fb03.scriptable)) {
      var_47aa52fbfb03fb03.scriptable setnodeploy(1);
    }

    foreach(var_daa3d3ee44cd3aae in level.var_fb4ce2ccb8add9ab) {
      if(var_daa3d3ee44cd3aae.script_parameters != var_47aa52fbfb03fb03.script_noteworthy) {
        continue;
      }

      var_47aa52fbfb03fb03.var_daa3d3ee44cd3aae = var_daa3d3ee44cd3aae;
      break;
    }

    if(!isDefined(var_47aa52fbfb03fb03.script_cost)) {
      var_47aa52fbfb03fb03.script_cost = 500;
    }

    var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc = var_47aa52fbfb03fb03 function_c21e5583b1888a1c(var_47aa52fbfb03fb03.script_noteworthy);
    var_47aa52fbfb03fb03.var_7627c2f13d3345b4 = var_47aa52fbfb03fb03.script_timeout ?? 10;
    var_47aa52fbfb03fb03.var_f0e4330fc19232d3 = "ft_jp_offline_" + i;
    var_47aa52fbfb03fb03.var_f23e8f1f1a679229 = &"shared_hintstrings/hint_activate";
    level utility::flag_clear(var_47aa52fbfb03fb03.var_f0e4330fc19232d3);
    var_5b7c062d435507a = var_47aa52fbfb03fb03.scriptable.origin + (0, 0, 1);
    var_47aa52fbfb03fb03.var_b98d4f775e8ad6cb = spawnscriptable(%"sat_zm_fasttravel_jumppad_mark", var_5b7c062d435507a, var_47aa52fbfb03fb03.scriptable.angles);
    var_47aa52fbfb03fb03 function_f1a92f8653005107(var_47aa52fbfb03fb03.target);
    var_47aa52fbfb03fb03.var_a0e88660bda69230 = var_47aa52fbfb03fb03 function_8f2c65e29331e3cc(var_47aa52fbfb03fb03.script_noteworthy);
    var_47aa52fbfb03fb03.scriptable utility::function_32b24db3127bff40("left_location", "default");
    var_47aa52fbfb03fb03.scriptable utility::function_32b24db3127bff40("right_location", "default");

    if(function_4946019cb98261af()) {
      var_47aa52fbfb03fb03 thread function_26d2c1ed70a8c950();
    }

    var_47aa52fbfb03fb03.var_bde645934ace0323[#"hash_f63f3fe263f9e1c2"]["banterName"] = #"hash_f63f3fe263f9e1c2";
    var_47aa52fbfb03fb03.var_bde645934ace0323[#"hash_f63f3fe263f9e1c2"]["battleChatterName"] = #"hash_1d22470fe3f6c458";
    var_47aa52fbfb03fb03.var_bde645934ace0323[#"hash_1ee3af3143bafea"]["banterName"] = #"hash_1ee3af3143bafea";
    var_47aa52fbfb03fb03 utility::ent_flag_set("done_init");
  }

  if(!level.gametypebundle.var_809dd58f8a112f22) {
    return;
  }

  level utility::flag_set("jps_inited");
  callback::add(#"firesale_start", &firesale_start);
  callback::add(#"firesale_end", &firesale_end);

  level thread function_ae916543ab4e6031();
}

function function_4946019cb98261af() {
  if(getdvarint(@ "hash_e757c8ff03546e63", 0)) {
    return false;
  }

  if(getdvarint(@ "hash_c19f48f68b7f6802", 0)) {
    return false;
  }

  if(!level.gametypebundle.var_809dd58f8a112f22) {
    return false;
  }

  if(level.var_96d4f8dc0c3cfea3) {
    return false;
  }

  return true;
}

function private function_c21e5583b1888a1c(var_1fa72d1e70ce08a3) {
  if(isDefined(level.var_e19bd13057298f1e)) {
    return [[level.var_e19bd13057298f1e]](var_1fa72d1e70ce08a3);
  }
}

function private function_8f2c65e29331e3cc(var_1fa72d1e70ce08a3) {
  if(isDefined(level.var_5eadbec443282eb6)) {
    return [[level.var_5eadbec443282eb6]](var_1fa72d1e70ce08a3);
  }
}

function private function_e70c9567a16f753d(var_22217b91e8b9eeed) {
  if(isDefined(level.var_f1588a2f34367fab)) {
    return [[level.var_f1588a2f34367fab]](var_22217b91e8b9eeed);
  }

  return &"";
}

function function_f03330a037a88f47(var_5e1c75975eb34ec4, banterPlayCooldownTime = 0, player) {
  if(overlord::function_dce0a14273dfa0a8() || level utility::flag("overlord_paused")) {
    return;
  }

  banterPlayedPlayers = self.var_bde645934ace0323[var_5e1c75975eb34ec4]["banterPlayedPlayers"];

  if(level utility::flag("player_banter_playing") || self.var_bde645934ace0323[var_5e1c75975eb34ec4]["isBanterCoolingDown"] || !isalive(player) || banterPlayedPlayers && arraycontains(banterPlayedPlayers, player)) {
    return;
  }

  var_8984c1f1eeea88ec = self.var_bde645934ace0323[var_5e1c75975eb34ec4]["banterName"];

  if(!var_8984c1f1eeea88ec) {
    return;
  }

  level overlord::function_724ca7b94bf1fb66(1);

  if(banterPlayCooldownTime == -1) {
    self.var_bde645934ace0323[var_5e1c75975eb34ec4]["banterName"] = undefined;
  }

  var_db75d3de862ce072 = level player_banter::function_3b5ae9db63bad39(var_8984c1f1eeea88ec, [player]);

  if(var_db75d3de862ce072) {
    if(!isDefined(self.var_bde645934ace0323[var_5e1c75975eb34ec4]["banterPlayedPlayers"])) {
      self.var_bde645934ace0323[var_5e1c75975eb34ec4]["banterPlayedPlayers"] = [];
    }

    self.var_bde645934ace0323[var_5e1c75975eb34ec4]["banterPlayedPlayers"][self.var_bde645934ace0323[var_5e1c75975eb34ec4]["banterPlayedPlayers"].size] = player;
  } else if(!player player_banter::function_4e1aff6241ebea8() && self.var_bde645934ace0323[var_5e1c75975eb34ec4]["battleChatterName"]) {
    player zm_vo::function_5b2e2ad6f7c61c71(self.var_bde645934ace0323[var_5e1c75975eb34ec4]["battleChatterName"]);
  }

  level utility::delaythread(1, &overlord::function_724ca7b94bf1fb66, 0);

  if(var_db75d3de862ce072 && banterPlayCooldownTime > 0) {
    self.var_bde645934ace0323[var_5e1c75975eb34ec4]["isBanterCoolingDown"] = 1;
    wait banterPlayCooldownTime;
    self.var_bde645934ace0323[var_5e1c75975eb34ec4]["isBanterCoolingDown"] = 0;
  }
}

function private function_f1a92f8653005107(var_7c8f5223cb76e5b0) {
  self.interact = interaction::function_2558ae94964fd952(self.scriptable, &function_639ca8f277730cfb);
  self.interact interaction::function_316e9b54139e4683(&function_fc756798418d1bb9);
  self.interact.var_bd654eb2035d4834 = "ui_icon_zm_ping_all_other_fast_travel";
  self.interact.var_f27d205e0820d415 = &"shared_hintstrings/fasttravel_title_jumppad";
  self.interact.var_7899dd4d8ac31d1a = self;
  self.interact.myParent = self;
  self.interact.var_2efb9165f56da06d = 1;
  var_b1df0346ae5182aa = utility::getStructArray("fasttravel_jumppad_paths", "target");
  var_7c8f5223cb76e5b0 = strtok(var_7c8f5223cb76e5b0, ",");

  if(var_7c8f5223cb76e5b0.size > 2) {
    assertmsg("<dev string:x8f>");
  }

  var_696d09173a237b79 = [];

  foreach(var_91924ab1040d73db in var_b1df0346ae5182aa) {
    var_83712d4d9808192e = strtok(var_91924ab1040d73db.targetname, ",");

    foreach(var_22217b91e8b9eeed in var_83712d4d9808192e) {
      var_1f42fb5079240912 = undefined;

      for(i = 0; i < var_7c8f5223cb76e5b0.size; i++) {
        var_10f12c7f2b0d3d34 = var_7c8f5223cb76e5b0[i];

        if(var_10f12c7f2b0d3d34 == var_22217b91e8b9eeed) {
          var_1f42fb5079240912 = i;
        }
      }

      if(!isDefined(var_1f42fb5079240912)) {
        continue;
      }

      if(!isDefined(var_91924ab1040d73db.script_noteworthy)) {
        assertmsg("<dev string:x24>" + var_91924ab1040d73db.origin + "<dev string:xe0>");
        continue;
      }

      if(!isDefined(var_696d09173a237b79[var_1f42fb5079240912])) {
        var_696d09173a237b79[var_1f42fb5079240912] = [];
      }

      var_696d09173a237b79[var_1f42fb5079240912]["name"] = var_22217b91e8b9eeed;
      var_696d09173a237b79[var_1f42fb5079240912]["myParent"] = self;

      if(var_91924ab1040d73db.script_noteworthy == "jumppad_path_handle") {
        if(!isDefined(var_91924ab1040d73db.script_parameters)) {
          assertmsg("<dev string:x24>" + var_91924ab1040d73db.origin + "<dev string:x128>");
          continue;
        }

        var_c1f4f10cbaecec14 = strtok(var_91924ab1040d73db.script_parameters, ",");

        if(arraycontains(var_c1f4f10cbaecec14, self.script_noteworthy)) {
          var_696d09173a237b79[var_1f42fb5079240912]["handle"] = var_91924ab1040d73db.origin;
          var_696d09173a237b79[var_1f42fb5079240912]["handle_struct"] = var_91924ab1040d73db;
        }

        continue;
      }

      if(var_91924ab1040d73db.script_noteworthy == "jumppad_path_end") {
        scriptable = spawnscriptable("sat_zm_fasttravel_landingpad", var_91924ab1040d73db.origin, var_91924ab1040d73db.angles);
        var_696d09173a237b79[var_1f42fb5079240912]["end"] = scriptable.origin;
        var_696d09173a237b79[var_1f42fb5079240912]["end_scriptable"] = scriptable;
        continue;
      }

      assertmsg("<dev string:x24>" + var_91924ab1040d73db.origin + "<dev string:x171>");
    }
  }

  var_83292dfa34d734e8 = getentitylessscriptablearray("fasttravel_jumppad_paths", #target);

  foreach(var_4e6382dd0ce55387 in var_83292dfa34d734e8) {
    var_83712d4d9808192e = strtok(var_4e6382dd0ce55387.targetname, ",");

    foreach(var_22217b91e8b9eeed in var_83712d4d9808192e) {
      var_1f42fb5079240912 = undefined;

      for(i = 0; i < var_7c8f5223cb76e5b0.size; i++) {
        var_10f12c7f2b0d3d34 = var_7c8f5223cb76e5b0[i];

        if(var_10f12c7f2b0d3d34 == var_22217b91e8b9eeed) {
          var_1f42fb5079240912 = i;
        }
      }

      if(!isDefined(var_1f42fb5079240912)) {
        continue;
      }

      if(!isDefined(var_4e6382dd0ce55387.script_noteworthy)) {
        assertmsg("<dev string:x24>" + var_4e6382dd0ce55387.origin + "<dev string:xe0>");
        continue;
      }

      if(!isDefined(var_696d09173a237b79[var_1f42fb5079240912])) {
        var_696d09173a237b79[var_1f42fb5079240912] = [];
      }

      if(!isDefined(var_696d09173a237b79[var_1f42fb5079240912]["name"])) {
        var_696d09173a237b79[var_1f42fb5079240912]["name"] = var_22217b91e8b9eeed;
      }

      if(!isDefined(var_696d09173a237b79[var_1f42fb5079240912]["myParent"])) {
        var_696d09173a237b79[var_1f42fb5079240912]["myParent"] = self;
      }

      if(var_4e6382dd0ce55387.script_noteworthy == "jumppad_path_end") {
        var_696d09173a237b79[var_1f42fb5079240912]["end"] = var_4e6382dd0ce55387.origin;
        var_696d09173a237b79[var_1f42fb5079240912]["end_scriptable"] = var_4e6382dd0ce55387;
        continue;
      }

      assertmsg("<dev string:x24>" + var_4e6382dd0ce55387.origin + "<dev string:x1bb>");
    }
  }

  self.paths = arraysort(var_696d09173a237b79, undefined, &function_b2a78e2ee069be42);

  for(i = 0; i < self.paths.size; i++) {
    if(!isDefined(self.paths[i]["start"])) {
      self.paths[i]["start"] = self.scriptable.origin + (0, 0, 16);
    }

    if(!isDefined(self.paths[i]["handle"])) {
      var_1b79315579b1df73 = (self.paths[i]["start"] + self.paths[i]["end"]) / 2;
      var_29930b6a681ff9b = distance(self.paths[i]["start"], var_1b79315579b1df73);
      var_9ff7b1b7dd1448a1 = (var_1b79315579b1df73[0], var_1b79315579b1df73[1], var_29930b6a681ff9b);
      self.paths[i]["handle"] = var_9ff7b1b7dd1448a1;
    }

    var_b54fb8a38b69353e = utility::spawn_model(%"sat_zm_jumppads_machine_main_fxanim", self.scriptable.origin, self.scriptable.angles);
    waitframe();
    var_fa7c16548294d3a1 = i == 0 ? "J_screen_right_off" : "J_screen_left_off";
    var_21d8fb87478950ff = var_b54fb8a38b69353e gettagorigin(var_fa7c16548294d3a1);
    var_b54fb8a38b69353e delete();
    waitframe();
    self.paths[i]["monitor_org"] = var_21d8fb87478950ff + (0, 0, -48);
    self.paths[i]["is_monitor_enable"] = 1;
  }

  var_1669aec371992be8 = function_4946019cb98261af() ? !isDefined(self.var_2ef127ef5e8d76fc) : 0;
  thread function_c003dd73c14ee786(undefined, var_1669aec371992be8);
}

function private function_b2a78e2ee069be42(var_ca1b38cd212b2326, var_c73093297de448f8) {
  s_start = var_ca1b38cd212b2326["myParent"];
  var_a84a3372eb33ff01 = anglestoleft(s_start.angles);
  var_5bb75871f7d24a5f = s_start.angles + (0, 180, 0);
  var_868aa72e81bc44e3 = var_ca1b38cd212b2326["end"];
  var_228b4db92b7b9222 = vectorNormalize(var_868aa72e81bc44e3 - s_start.origin);
  var_272da0cf43cdfa30 = vectordot(var_228b4db92b7b9222, var_a84a3372eb33ff01);
  var_fbb3f0293fddf3cf = var_c73093297de448f8["end"];
  var_58053bd372376558 = vectorNormalize(var_fbb3f0293fddf3cf - s_start.origin);
  var_26d35bba9c139602 = vectordot(var_58053bd372376558, var_a84a3372eb33ff01);
  return var_272da0cf43cdfa30 > var_26d35bba9c139602;
}

function private function_26d2c1ed70a8c950() {
  level endon(#"game_ended");
  var_3c2e19ec206e58f3 = [];

  if(isDefined(self.var_2ef127ef5e8d76fc)) {
    var_3c2e19ec206e58f3[var_3c2e19ec206e58f3.size] = self.var_2ef127ef5e8d76fc;
  }

  var_96ec02a507107180 = var_3c2e19ec206e58f3;
  var_96ec02a507107180 = arraycombineunique(var_96ec02a507107180, ["open_sesame"]);

  if((self.var_a0e88660bda69230 == 5 || self.var_a0e88660bda69230 == 6) && getdvarint(@ "hash_af9f3b894ff6a556", 0)) {
    return;
  }

  while(true) {
    level utility::flag_wait_any_array(var_96ec02a507107180);
    function_c003dd73c14ee786(undefined, 1);

    if(var_3c2e19ec206e58f3.size < 1) {
      break;
    }

    level utility::flag_waitopen_all_array(var_3c2e19ec206e58f3);
    utility::function_adae3a467e19ce3("ft_jp_activated");
    level utility::flag_clear(self.var_f0e4330fc19232d3);
    thread function_c003dd73c14ee786(undefined, !isDefined(self.var_2ef127ef5e8d76fc));
    waitframe();
  }
}

function private function_c003dd73c14ee786(var_1f42fb5079240912, var_1669aec371992be8 = 0) {
  self.var_70cc9e94b7438f83 = undefined;
  self.var_ea43fc36897ea11c = undefined;
  self.v_start = undefined;
  self.var_6a6b1bccf42858d7 = undefined;
  self.var_4118aec8470d34de = undefined;
  self.v_end = undefined;
  self.var_5501be6cdcadfa6f = undefined;
  self.var_a107366b72b3e84f = undefined;

  if(isDefined(var_1f42fb5079240912)) {
    self.var_70cc9e94b7438f83 = self.paths[var_1f42fb5079240912]["name"];
    self.var_ea43fc36897ea11c = var_1f42fb5079240912;
    self.v_start = self.paths[var_1f42fb5079240912]["start"];
    self.v_end = self.paths[var_1f42fb5079240912]["end"];
    self.var_5501be6cdcadfa6f = self.paths[var_1f42fb5079240912]["end_scriptable"];
    self.var_6a6b1bccf42858d7 = self.paths[var_1f42fb5079240912]["handle"];
    self.var_4118aec8470d34de = self.paths[var_1f42fb5079240912]["handle_struct"];
    self.var_a107366b72b3e84f = self.paths[var_1f42fb5079240912]["monitor_org"];
  }

  utility::ent_flag_wait("done_init");

  if(!level utility::flag(self.var_f0e4330fc19232d3)) {
    if(var_1669aec371992be8) {
      self.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("model", "can_use");
      level utility::flag_set(self.var_f0e4330fc19232d3);
      self.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("light", "ready");
      self.var_b98d4f775e8ad6cb.var_a5066dd739e56d6c = 1;
    } else {
      self.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("model", "can_use_off");
      self.scriptable utility::function_32b24db3127bff40("left_monitor", "no_power");
      self.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("left_arrow", "no_power");
      self.scriptable utility::function_32b24db3127bff40("right_monitor", "no_power");
      self.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("right_arrow", "no_power");
      self.scriptable utility::function_32b24db3127bff40("light", "no_power");
      self.var_daa3d3ee44cd3aae utility::function_32b24db3127bff40("light", "no_power");

      if(isDefined(self.var_b98d4f775e8ad6cb)) {
        self.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("light", "no_power");
        self.var_b98d4f775e8ad6cb.var_a5066dd739e56d6c = 0;
      }
    }
  }

  self.var_2efb9165f56da06d = 0;
  thread function_206c5d7f6663a07d(var_1669aec371992be8);
  self.var_2efb9165f56da06d = 1;
}

function private function_ace337cfacc18611(var_5501be6cdcadfa6f) {
  var_164fc97cb73e22c1 = function_116beec410790079(var_5501be6cdcadfa6f);

  if(!isDefined(var_164fc97cb73e22c1.var_f0e4330fc19232d3)) {
    return 0;
  }

  return level utility::flag(var_164fc97cb73e22c1.var_f0e4330fc19232d3);
}

function function_116beec410790079(var_5501be6cdcadfa6f) {
  var_164fc97cb73e22c1 = undefined;

  foreach(var_47aa52fbfb03fb03 in level.var_29dee4dd5bc6e9a0) {
    if(var_47aa52fbfb03fb03.script_noteworthy != var_5501be6cdcadfa6f.script_parameters) {
      continue;
    }

    var_164fc97cb73e22c1 = var_47aa52fbfb03fb03;
    break;
  }

  return var_164fc97cb73e22c1;
}

function private function_206c5d7f6663a07d(var_1669aec371992be8) {
  if(!(isDefined(self.var_b98d4f775e8ad6cb) && isDefined(self.scriptable)) || !self.var_b98d4f775e8ad6cb.var_a5066dd739e56d6c) {
    return;
  }

  var_6a558d17bc40667b = 1;
  var_fa8eacad71d8dd50 = 0;
  var_917565ec8de9b531 = undefined;

  for(i = 0; i < 2; i++) {
    var_3f02322e8fd909fc = self.paths[i]["end_scriptable"];
    var_2efb9165f56da06d = self.paths[i]["is_monitor_enable"];
    var_171be05ef4bf5c44 = function_ace337cfacc18611(var_3f02322e8fd909fc);
    can_be_used = var_171be05ef4bf5c44 && !utility::ent_flag("ft_jp_cooldown");
    var_9dfeef2d1cf5839a = undefined;

    if(utility::ent_flag("ft_jp_activated")) {
      var_9dfeef2d1cf5839a = var_2efb9165f56da06d ? "offline" : "active";
    }

    if(!isDefined(var_9dfeef2d1cf5839a)) {
      var_9dfeef2d1cf5839a = can_be_used ? "ready" : "offline";
    }

    var_2d840917563c9f70 = i == 0 ? "right_monitor" : "left_monitor";
    var_627c97aded6f15d = i == 0 ? "right_arrow" : "left_arrow";
    self.scriptable utility::function_32b24db3127bff40(var_2d840917563c9f70, var_9dfeef2d1cf5839a);
    self.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40(var_627c97aded6f15d, var_9dfeef2d1cf5839a);

    if(!can_be_used) {
      var_fa8eacad71d8dd50++;
    }
  }

  if(utility::ent_flag("ft_jp_cooldown") || var_fa8eacad71d8dd50 >= 2) {
    var_6a558d17bc40667b = 0;
  }

  self.var_daa3d3ee44cd3aae utility::function_7c10ea82c1e305b8("light", "ready");
  str_state = utility::ent_flag("ft_jp_activated") ? "active" : undefined;

  if(!isDefined(str_state)) {
    str_state = var_6a558d17bc40667b ? "ready" : "offline";
  }

  self.scriptable utility::function_7c10ea82c1e305b8("light", str_state);
  self.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("light", str_state);

  for(i = 0; i < 2; i++) {
    thread function_bc7123b00a0306d0(i);
  }
}

function private function_bc7123b00a0306d0(var_1f42fb5079240912) {
  level endon(#"game_ended");
  var_47aa52fbfb03fb03 = self;
  var_3f02322e8fd909fc = var_47aa52fbfb03fb03.paths[var_1f42fb5079240912]["end_scriptable"];
  var_171be05ef4bf5c44 = var_47aa52fbfb03fb03 function_ace337cfacc18611(var_3f02322e8fd909fc);
  can_be_used = var_171be05ef4bf5c44 && !var_47aa52fbfb03fb03 utility::ent_flag("ft_jp_cooldown");

  if(can_be_used) {
    return;
  }

  while(!var_171be05ef4bf5c44 || var_47aa52fbfb03fb03 utility::ent_flag("ft_jp_cooldown") || var_47aa52fbfb03fb03 utility::ent_flag("ft_jp_activated")) {
    wait 1;
    var_171be05ef4bf5c44 = var_47aa52fbfb03fb03 function_ace337cfacc18611(var_3f02322e8fd909fc);
  }

  var_47aa52fbfb03fb03 function_c003dd73c14ee786();
}

function private function_c50b15aa808ef6ab(var_6f140d1fbbdc7ed0 = 0, player) {
  level endon(#"game_ended");

  if(!function_4946019cb98261af()) {
    return;
  }

  var_47aa52fbfb03fb03 = self.myParent;
  var_20099fd7e8a9f035 = var_47aa52fbfb03fb03 function_eb155cd88a9a0252(player);

  if(isDefined(var_20099fd7e8a9f035)) {
    var_1f42fb5079240912 = var_20099fd7e8a9f035;
  } else {
    return;
  }

  if(isDefined(var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc) && !level utility::flag(var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc) && !level utility::flag("open_sesame")) {
    return;
  }

  if(var_47aa52fbfb03fb03 utility::ent_flag("ft_jp_activated")) {
    return;
  }

  if(var_47aa52fbfb03fb03 utility::ent_flag("ft_jp_cooldown")) {
    return;
  }

  var_3f02322e8fd909fc = var_47aa52fbfb03fb03.paths[var_1f42fb5079240912]["end_scriptable"];
  var_171be05ef4bf5c44 = var_47aa52fbfb03fb03 function_ace337cfacc18611(var_3f02322e8fd909fc);

  if(!var_6f140d1fbbdc7ed0 && !var_171be05ef4bf5c44) {
    return;
  }

  var_3bfa2559e816889b = getplayersinradius(var_47aa52fbfb03fb03.origin, 85);

  foreach(player in var_3bfa2559e816889b) {
    if(!isalive(player) || !isPlayer(player)) {
      continue;
    }

    if(player::isinlaststand(player)) {
      return;
    }
  }

  if(isDefined(player) && player isemoteactive()) {
    return;
  }

  if(isDefined(level.var_576445c1b2f1d271["override_player_can_use_fasttravel"])) {
    return [[level.var_576445c1b2f1d271["override_player_can_use_fasttravel"]]](self, player);
  }

  return var_1f42fb5079240912;
}

function private function_fc756798418d1bb9(interact, player) {
  var_47aa52fbfb03fb03 = interact.myParent;
  var_f27d205e0820d415 = interact.var_f27d205e0820d415;
  var_bd654eb2035d4834 = interact.var_bd654eb2035d4834;
  var_1f42fb5079240912 = var_47aa52fbfb03fb03 function_eb155cd88a9a0252(player);
  var_3f02322e8fd909fc = var_47aa52fbfb03fb03.paths[var_1f42fb5079240912]["end_scriptable"];
  var_171be05ef4bf5c44 = var_47aa52fbfb03fb03 function_ace337cfacc18611(var_3f02322e8fd909fc);

  if(isDefined(var_1f42fb5079240912)) {
    if(getdvarint(@ "hash_af9f3b894ff6a556", 0) && !var_171be05ef4bf5c44) {
      var_47aa52fbfb03fb03.scriptable utility::function_32b24db3127bff40("left_location", "default");
      var_47aa52fbfb03fb03.scriptable utility::function_32b24db3127bff40("right_location", "default");
    } else if(!isDefined(var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc) || level utility::flag(var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc)) {
      var_bed122b9763eb0b1 = var_1f42fb5079240912 == 0 ? "default" : "jumppad_" + var_47aa52fbfb03fb03.var_a0e88660bda69230;
      var_cffdaa8aa58b632c = var_1f42fb5079240912 == 0 ? "jumppad_" + var_47aa52fbfb03fb03.var_a0e88660bda69230 : "default";
      var_47aa52fbfb03fb03.scriptable utility::function_32b24db3127bff40("left_location", var_bed122b9763eb0b1);
      var_47aa52fbfb03fb03.scriptable utility::function_32b24db3127bff40("right_location", var_cffdaa8aa58b632c);
      var_47aa52fbfb03fb03 thread function_a2630cd13e187c2();
    }
  } else {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  var_fe1c538f0ecad56c = var_47aa52fbfb03fb03.paths[var_1f42fb5079240912]["name"];
  var_47aa52fbfb03fb03.var_3f77d5fa92c1edbb = var_47aa52fbfb03fb03 function_e70c9567a16f753d(var_fe1c538f0ecad56c);
  var_47aa52fbfb03fb03.var_cf8291d7325504a5 = var_47aa52fbfb03fb03.var_3f77d5fa92c1edbb;

  if(!function_4946019cb98261af()) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(!var_171be05ef4bf5c44 && (!isDefined(var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc) || level utility::flag(var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc)) && !var_47aa52fbfb03fb03 utility::ent_flag("ft_jp_cooldown")) {
    return {
      #interactable: 0, #aux_text: &"zm_sat_firefly/jumppad_desc_offline", #buttoncallout: var_47aa52fbfb03fb03.var_f23e8f1f1a679229, #icon: var_bd654eb2035d4834, #description: var_f27d205e0820d415, #title: var_47aa52fbfb03fb03.var_3f77d5fa92c1edbb, #string: &"zm_sat_firefly/jumppad_desc_offline", #type: "HINT_BUTTON"};
  }

  hint_callback = zm_fasttravel::function_a08d0b451453f7b(interact, player);

  if(isDefined(var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc) && !level utility::flag(var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc)) {
    hint_callback.var_776a268784e089af = undefined;
    hint_callback.var_d3e5c3e8160e26e1 = undefined;
  }

  if(var_47aa52fbfb03fb03 utility::ent_flag("ft_jp_activated")) {
    hint_callback.var_776a268784e089af = undefined;
    hint_callback.var_d3e5c3e8160e26e1 = undefined;
    hint_callback.buttoncallout = undefined;
    hint_callback.interactable = 0;

    if(var_47aa52fbfb03fb03.var_db6d02132e77c807 == var_1f42fb5079240912) {
      hint_callback.string = &"shared_hintstrings/fasttravel_desc_active";
      hint_callback.aux_text = &"shared_hintstrings/fasttravel_desc_active";
    }
  }

  return {
    #interactable: hint_callback.interactable, #aux_text: hint_callback.aux_text, #buttoncallout: hint_callback.buttoncallout, #params: hint_callback.params, #var_d3e5c3e8160e26e1: hint_callback.var_d3e5c3e8160e26e1, #var_776a268784e089af: hint_callback.var_776a268784e089af, #icon: var_bd654eb2035d4834, #description: var_f27d205e0820d415, #title: hint_callback.description, #string: hint_callback.string, #type: hint_callback.type
  };
}

function private function_a2630cd13e187c2() {
  self notify(#"hash_5e7b38dcc519e674");
  self endon(#"hash_5e7b38dcc519e674");
  wait 0.75;
  self.scriptable utility::function_32b24db3127bff40("left_location", "default");
  self.scriptable utility::function_32b24db3127bff40("right_location", "default");
}

function function_eb155cd88a9a0252(player) {
  var_47aa52fbfb03fb03 = self;

  for(i = 0; i < 2; i++) {
    var_476d749a12a385b2 = anglesToForward(var_47aa52fbfb03fb03.scriptable.origin);

    if(i == 0) {
      var_14563cbef744dc8 = var_47aa52fbfb03fb03.paths[i]["monitor_org"];
      var_d9bc126cd178e30f = var_476d749a12a385b2 * -24 + var_14563cbef744dc8 + (0, 0, 48);
    } else {
      var_f90c2c5980c722eb = var_47aa52fbfb03fb03.paths[i]["monitor_org"];
      var_7f330ec49fa52084 = var_476d749a12a385b2 * -24 + var_f90c2c5980c722eb + (0, 0, 48);
    }

    org = i == 0 ? var_14563cbef744dc8 : var_f90c2c5980c722eb;
    var_2a6f63844337b3f3 = i == 0 ? var_d9bc126cd178e30f : var_7f330ec49fa52084;
  }

  var_30736d696a032221 = cos(41.5);
  var_d638c536362e6cb9 = cos(60);

  if(isPlayer(player) && player getcamerathirdperson()) {
    tracestart = player getcamerathirdpersonorigin();
    var_30736d696a032221 = cos(80);
  }

  playerangles = player getplayerangles();
  playerlookdir = anglesToForward(playerangles);
  var_f23ba2a621d685da = vectordot(playerlookdir, vectorNormalize(var_14563cbef744dc8 - player.origin));
  var_f6e3f12e2d4d627b = vectordot(playerlookdir, vectorNormalize(var_f90c2c5980c722eb - player.origin));
  tracestart = player getEye();
  var_4c4481566768ddf4 = distance2dsquared(tracestart, var_d9bc126cd178e30f);
  var_8b9dd8cb18073c7d = distance2dsquared(tracestart, var_7f330ec49fa52084);

  if(var_f23ba2a621d685da > var_30736d696a032221 && var_f23ba2a621d685da > var_f6e3f12e2d4d627b || var_4c4481566768ddf4 < squared(33) && var_f23ba2a621d685da > var_d638c536362e6cb9 && var_f23ba2a621d685da > var_f6e3f12e2d4d627b) {
    return 0;
  }

  if(var_f6e3f12e2d4d627b > var_30736d696a032221 || var_8b9dd8cb18073c7d < squared(33) && var_f6e3f12e2d4d627b > var_d638c536362e6cb9) {
    return 1;
  }

  return;
}

function private function_639ca8f277730cfb(activator) {
  level endon(#"game_ended");
  var_47aa52fbfb03fb03 = self.myParent;

  if(var_47aa52fbfb03fb03 utility::ent_flag("ft_jp_activated")) {
    return;
  }

  var_db6d02132e77c807 = function_c50b15aa808ef6ab(undefined, activator);

  if(!isDefined(var_db6d02132e77c807)) {
    return;
  }

  if(!activator currency::attempt_purchase(#"essence", var_47aa52fbfb03fb03.script_cost, 1, 0, #"fast_travel")) {
    return;
  }

  var_47aa52fbfb03fb03 utility::ent_flag_set("ft_jp_activated");
  var_47aa52fbfb03fb03.var_db6d02132e77c807 = var_db6d02132e77c807;
  thread function_31c7b523811b7716(activator);
}

function private function_31c7b523811b7716(activator) {
  level endon(#"game_ended");
  var_47aa52fbfb03fb03 = self.myParent;
  self.activator = activator;
  var_47aa52fbfb03fb03.var_979f054f8705c487 = gettime();
  activator function_660b6423290aca9a(var_47aa52fbfb03fb03, "ft_jp_activated", "on_ft_jp_activated");

  if(!isDefined(var_47aa52fbfb03fb03.var_f3810dac112a83b9)) {
    var_47aa52fbfb03fb03.var_f3810dac112a83b9 = 0;
  }

  if(!isDefined(var_47aa52fbfb03fb03.var_d9741d7275189f0a)) {
    var_47aa52fbfb03fb03.var_d9741d7275189f0a = 0;
  }

  var_47aa52fbfb03fb03.paths[var_47aa52fbfb03fb03.var_db6d02132e77c807]["is_monitor_enable"] = 0;
  self.var_2efb9165f56da06d = var_47aa52fbfb03fb03.paths[var_47aa52fbfb03fb03.var_db6d02132e77c807]["is_monitor_enable"];
  var_47aa52fbfb03fb03 function_c003dd73c14ee786(var_47aa52fbfb03fb03.var_db6d02132e77c807);
  function_e880a30d63756d3c(var_47aa52fbfb03fb03, activator);

  if(var_47aa52fbfb03fb03.attractor) {
    if(var_47aa52fbfb03fb03.var_6955bd85bd65668) {
      var_47aa52fbfb03fb03.var_6955bd85bd65668 delete();
    }

    level zombie_attractor_manager::remove_attractor(var_47aa52fbfb03fb03.attractor);
    var_47aa52fbfb03fb03.attractor = undefined;

    iprintlnbold("<dev string:x1f3>" + self.script_noteworthy + "<dev string:x1fd>" + 0);
  }

  var_47aa52fbfb03fb03 utility::ent_flag_clear("ft_jp_activated");
  var_47aa52fbfb03fb03.paths[var_47aa52fbfb03fb03.var_db6d02132e77c807]["is_monitor_enable"] = 1;
  self.var_2efb9165f56da06d = var_47aa52fbfb03fb03.paths[var_47aa52fbfb03fb03.var_db6d02132e77c807]["is_monitor_enable"];

  if(var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc && !level utility::flag(var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc)) {
    return;
  }

  function_da300e700dea05ee();
}

function private function_da300e700dea05ee() {
  level endon(#"game_ended");
  var_47aa52fbfb03fb03 = self.var_7899dd4d8ac31d1a;
  var_82e30c4150fe2cf4 = self.myParent;

  if(isDefined(level.var_a8bd4fde132565a1)) {
    var_1b91b0e87ee50587 = level.var_a8bd4fde132565a1;
  } else {
    var_1b91b0e87ee50587 = 20;
  }

  if(getdvarint(@ "hash_a2a811a005c27ce7", 0)) {
    var_1b91b0e87ee50587 = level.var_d6ac96657b3d40e7;
  }

  foreach(player in level.players) {
    info = {
      #var_d0e69d16571cf483: var_1b91b0e87ee50587, #player: player
    };

    if(!isDefined(var_47aa52fbfb03fb03.interact.var_b8b1708ca1ae7d42)) {
      var_47aa52fbfb03fb03.interact.var_b8b1708ca1ae7d42 = [];
    }

    var_47aa52fbfb03fb03.interact.var_b8b1708ca1ae7d42[var_47aa52fbfb03fb03.interact.var_b8b1708ca1ae7d42.size] = info;
  }

  var_47aa52fbfb03fb03 utility::ent_flag_set("ft_jp_cooldown");
  level function_660b6423290aca9a(var_47aa52fbfb03fb03, "ft_jp_cooldown", "on_ft_jp_cooldown");
  var_47aa52fbfb03fb03.scriptable utility::function_7c10ea82c1e305b8("light", "cooldown");
  var_47aa52fbfb03fb03.scriptable utility::function_32b24db3127bff40("left_monitor", "cooldown");
  var_47aa52fbfb03fb03.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("left_arrow", "cooldown");
  var_47aa52fbfb03fb03.scriptable utility::function_32b24db3127bff40("right_monitor", "cooldown");
  var_47aa52fbfb03fb03.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("right_arrow", "cooldown");
  var_47aa52fbfb03fb03.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("light", "cooldown");
  var_47aa52fbfb03fb03.var_5501be6cdcadfa6f utility::function_7c10ea82c1e305b8("light", "ready");

  while(var_1b91b0e87ee50587 > 0) {
    wait 1;
    var_1b91b0e87ee50587--;

    foreach(info in var_47aa52fbfb03fb03.interact.var_b8b1708ca1ae7d42) {
      info.var_d0e69d16571cf483 = var_1b91b0e87ee50587;
    }

    if(var_1b91b0e87ee50587 < 1) {
      var_47aa52fbfb03fb03 thread function_c003dd73c14ee786(undefined);
    }
  }

  var_47aa52fbfb03fb03.scriptable utility::function_7c10ea82c1e305b8("light", "ready");
  var_47aa52fbfb03fb03.scriptable utility::function_32b24db3127bff40("left_monitor", "ready");
  var_47aa52fbfb03fb03.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("left_arrow", "ready");
  var_47aa52fbfb03fb03.scriptable utility::function_32b24db3127bff40("right_monitor", "ready");
  var_47aa52fbfb03fb03.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("right_arrow", "ready");
  var_47aa52fbfb03fb03.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("light", "ready");
  var_47aa52fbfb03fb03.interact.var_b8b1708ca1ae7d42 = undefined;
  var_47aa52fbfb03fb03 utility::ent_flag_clear("ft_jp_cooldown");
  var_47aa52fbfb03fb03 function_c003dd73c14ee786(undefined);
}

function private function_e880a30d63756d3c(var_47aa52fbfb03fb03, activator) {
  level endon(#"game_ended");
  var_47aa52fbfb03fb03 = self.myParent;
  var_427b3d2c2f8fb546 = utility::function_6f5d2e1f1ff70482(gettime());
  result = undefined;

  while(true) {
    var_cb0209b713fe3e13 = utility::function_6f5d2e1f1ff70482(gettime()) - var_427b3d2c2f8fb546;

    if(var_cb0209b713fe3e13 > 20) {
      break;
    } else if(result.var_94d1ab5da995e573 || var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc && !level utility::flag(var_47aa52fbfb03fb03.var_2ef127ef5e8d76fc)) {
      break;
    }

    if(var_cb0209b713fe3e13 / 20 < 0.5) {
      var_47aa52fbfb03fb03 thread function_46b561dda2210a1c("active");
    } else {
      var_47aa52fbfb03fb03 thread function_46b561dda2210a1c("active_warning");
    }

    var_9764a587d92077ea = getentarrayinradius(undefined, undefined, var_47aa52fbfb03fb03.origin + (0, 0, 40), 50);

    foreach(ent in var_9764a587d92077ea) {
      if(isDefined(level.var_576445c1b2f1d271["override_jumppad_watchEnter"])) {
        result = [[level.var_576445c1b2f1d271["override_jumppad_watchEnter"]]](var_47aa52fbfb03fb03, ent);

        if(result.var_94d1ab5da995e573) {
          break;
        }
      }

      if(!isalive(ent)) {
        continue;
      }

      if(isPlayer(ent)) {
        if(ent bgb::is_active("anywhere_but_here")) {
          continue;
        }

        if(ent utility::ent_flag("player_ft_jp_jumping")) {
          continue;
        }

        if(ent.var_e39ecdb6e8092826 || ent.var_946d3fe38a85ecfb) {
          continue;
        }

        if(ent killstreak_utility::function_a5054fd7c6a8fbf8()) {
          var_359cad62d73f79e5 = ent killstreak_utility::function_9215693d851efb5();
          var_f485422f78ea700e = 0;
          var_915fe9724b881bf1 = 0;

          foreach(killstreak in var_359cad62d73f79e5) {
            if(!killstreak) {
              continue;
            }

            var_2cc9ca3e902aff51 = isstring(killstreak) ? killstreak : killstreak.streakname;

            if(!var_2cc9ca3e902aff51 || !isstring(var_2cc9ca3e902aff51)) {
              continue;
            }

            if(var_2cc9ca3e902aff51 == "sentry_gun") {
              var_f485422f78ea700e = 1;
              break;
            }

            if(var_2cc9ca3e902aff51 == "dawg") {
              var_915fe9724b881bf1 = 1;
              break;
            }
          }

          if(!var_f485422f78ea700e && !var_915fe9724b881bf1) {
            continue;
          }
        }
      } else {
        if(!(isDefined(ent.aicategory) && isDefined(ent.health) && isDefined(ent.maxhealth)) || ent.type != "zombie" || !zm_utility::function_b93288512cab9b8c(ent)) {
          continue;
        }

        if(ent utility::function_9f2c41c1dcc8c94("brainrot", "brainrot_on")) {
          continue;
        }

        if(ai::function_4dfef669cb588e3f(ent)) {
          continue;
        }

        if(ent.var_8b8cea407e5fee86) {
          continue;
        }

        if(ent.aicategory != "normal") {
          current_time = utility::function_6f5d2e1f1ff70482(gettime());

          if(!isDefined(ent.var_a462751bcfbb8f32) || current_time - ent.var_f0fa83bb73a3d56 > 5) {
            ent.var_f0fa83bb73a3d56 = utility::function_6f5d2e1f1ff70482(gettime());
            ent zombie_stun::stun_ai(0.25);
          }

          if(!isDefined(ent.var_a462751bcfbb8f32) || current_time - ent.var_a462751bcfbb8f32 > 2) {
            var_d7fa33d8c5c34c60 = ent.aicategory == "special" ? 25 : 18;
            var_c492e466fbdd226c = var_d7fa33d8c5c34c60 * 0.01 * ent.maxhealth;

            if(ent.health - var_c492e466fbdd226c > 0) {
              ent.var_a462751bcfbb8f32 = utility::function_6f5d2e1f1ff70482(gettime());
              ent dodamage(var_c492e466fbdd226c, ent.origin, activator, activator, "MOD_UNKNOWN", level.weaponnone, "none", undefined, 536936448);
              continue;
            }
          } else {
            continue;
          }
        }
      }

      if(ent.var_d1c4c78b9fb7d153) {
        continue;
      }

      ent.var_d1c4c78b9fb7d153 = 1;

      if(isPlayer(ent)) {
        ent playrumblelooponentity("low_highfreq");
        ent thread function_b4fb5aba8ce528cb(var_47aa52fbfb03fb03);
      } else {
        ent thread function_232232fd1e1f4c44(var_47aa52fbfb03fb03, activator);
      }

      if(var_9764a587d92077ea.size > 0) {
        wait 1;
      }
    }

    waitframe();
  }
}

function private function_46b561dda2210a1c(var_cf861766ba2efd44) {
  if(self.var_cf861766ba2efd44 == var_cf861766ba2efd44) {
    return;
  }

  level endon(#"ft_jp_cooldown");
  self.var_cf861766ba2efd44 = var_cf861766ba2efd44;

  switch (var_cf861766ba2efd44) {
    case #"hash_bee8aefcdf5a9a8f":
      self.scriptable utility::function_7c10ea82c1e305b8("light", "active");
      self.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40("light", "active");
      var_d2e5c1af6192bf34 = self.var_db6d02132e77c807 == 0 ? "right_monitor" : "left_monitor";
      var_27df7ec234583129 = self.var_db6d02132e77c807 == 0 ? "right_arrow" : "left_arrow";
      self.scriptable utility::function_32b24db3127bff40(var_d2e5c1af6192bf34, "active");
      self.var_b98d4f775e8ad6cb utility::function_32b24db3127bff40(var_27df7ec234583129, "active");
      self.var_5501be6cdcadfa6f utility::function_7c10ea82c1e305b8("light", "active");
      break;
    case #"hash_f2fc9daf75707f7c":
      self.scriptable utility::function_7c10ea82c1e305b8("light", "active_warning");
      var_b659106f96277915 = 0.5;
      var_ae5b0bc5cbc75184 = 20 * var_b659106f96277915 / 2;
      thread function_d1d0cc42eec0d177(var_ae5b0bc5cbc75184, "slow_blink");
      wait var_ae5b0bc5cbc75184;
      thread function_d1d0cc42eec0d177(var_ae5b0bc5cbc75184, "fast_blink");
      break;
    default:
      break;
  }
}

function private function_d1d0cc42eec0d177(time, var_68c4832a66a5bd58) {
  level endon(#"ft_jp_cooldown");
  var_e273a3c3affc79c0 = var_68c4832a66a5bd58 == "slow_blink" ? 0.5 : 0.2;
  var_427b3d2c2f8fb546 = utility::function_6f5d2e1f1ff70482(gettime());
  var_dba85351d068027f = utility::function_6f5d2e1f1ff70482(gettime());

  while(utility::ent_flag("ft_jp_activated")) {
    var_cb0209b713fe3e13 = utility::function_6f5d2e1f1ff70482(gettime()) - var_427b3d2c2f8fb546;

    if(var_cb0209b713fe3e13 > time) {
      break;
    }

    var_accd314243f33286 = utility::function_6f5d2e1f1ff70482(gettime()) - var_dba85351d068027f;

    if(var_accd314243f33286 == 0 || var_accd314243f33286 > var_e273a3c3affc79c0) {
      var_7f5aa577c714d7c5 = self.scriptable utility::function_9f2c41c1dcc8c94("light", "active") ? "active_warning" : "active";
      self.scriptable utility::function_7c10ea82c1e305b8("light", var_7f5aa577c714d7c5);
      var_dba85351d068027f = utility::function_6f5d2e1f1ff70482(gettime());
    }

    waitframe();
  }
}

function firesale_start(params) {
  level endon(#"hash_bc1b7ff017a8cd87");

  foreach(var_47aa52fbfb03fb03 in level.var_29dee4dd5bc6e9a0) {
    if(!isDefined(var_47aa52fbfb03fb03.model)) {
      continue;
    }

    if(!isDefined(var_47aa52fbfb03fb03.var_efb81cce3516fda)) {
      var_47aa52fbfb03fb03.var_efb81cce3516fda = var_47aa52fbfb03fb03.script_cost;
      var_47aa52fbfb03fb03.script_cost = 10;
    }
  }
}

function private firesale_end(params) {
  foreach(var_47aa52fbfb03fb03 in level.var_29dee4dd5bc6e9a0) {
    if(isDefined(var_47aa52fbfb03fb03.var_efb81cce3516fda)) {
      var_47aa52fbfb03fb03.script_cost = var_47aa52fbfb03fb03.var_efb81cce3516fda;
      var_47aa52fbfb03fb03.var_efb81cce3516fda = undefined;
    }
  }
}

function private function_b4fb5aba8ce528cb(var_47aa52fbfb03fb03) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  utility::ent_flag_set("player_ft_jp_jumping");
  var_650afee77554228c = {
    #var_3d543e7b37cd3b82: var_47aa52fbfb03fb03.var_5501be6cdcadfa6f, #var_47aa52fbfb03fb03: var_47aa52fbfb03fb03
  };
  callback::remove(#"player_death", &function_ec784a6ec6152322, var_650afee77554228c);
  callback::remove(#"player_disconnect", &function_ec784a6ec6152322, var_650afee77554228c);
  callback::remove(#"player_laststand", &function_ec784a6ec6152322, var_650afee77554228c);
  callback::add(#"player_death", &function_ec784a6ec6152322, var_650afee77554228c);
  callback::add(#"player_disconnect", &function_ec784a6ec6152322, var_650afee77554228c);
  callback::add(#"player_laststand", &function_ec784a6ec6152322, var_650afee77554228c);
  var_47aa52fbfb03fb03.player = self;
  var_47aa52fbfb03fb03.var_f3810dac112a83b9++;
  var_47aa52fbfb03fb03 thread function_ebd554d79b478ed9(self);
  thread function_517ee20ade4a94a0(var_47aa52fbfb03fb03);
  var_47aa52fbfb03fb03 utility::ent_flag_set("ft_jp_occupied");
  wait 1;
  var_47aa52fbfb03fb03 utility::ent_flag_clear("ft_jp_occupied");
}

function private function_ec784a6ec6152322(sparams, var_650afee77554228c) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_47aa52fbfb03fb03 = var_650afee77554228c.var_47aa52fbfb03fb03;
  var_3d543e7b37cd3b82 = var_650afee77554228c.var_3d543e7b37cd3b82;
  var_47aa52fbfb03fb03.var_f3810dac112a83b9--;

  if(var_47aa52fbfb03fb03 utility::ent_flag("ft_jp_activated")) {
    str_state = var_47aa52fbfb03fb03.var_f3810dac112a83b9 > 0 ? "active_warning" : "active";
  } else {
    str_state = "ready";
  }

  var_3d543e7b37cd3b82 utility::function_7c10ea82c1e305b8("light", str_state);
  var_3d543e7b37cd3b82 utility::function_7c10ea82c1e305b8("base", "launch_impact");
  var_3d543e7b37cd3b82 utility::function_7c10ea82c1e305b8("audio", "launch_impact");

  if(self.var_33681be528280814) {
    self.var_33681be528280814 delete();
  }

  if(self) {
    utility::function_7c10ea82c1e305b8("fasttravel_jumppad", "default");
    level utility::flag_wait("zm_game_over");
    pbgpostfxbundleend(self, "sat_zm_speed_blur_jumppad");
    self notify(#"hash_4e3a3286f4001d78");
    self unlink();
  }
}

function private function_ebd554d79b478ed9(player) {
  self notify(#"hash_65fd39a4374019d2");
  self endon(#"hash_65fd39a4374019d2");

  if(!self.attractor) {
    self.var_6955bd85bd65668 = utility::spawn_model("tag_origin", self.scriptable.origin, self.scriptable.angles);
    self.attractor = zombie_attractor_manager::add_attractor(self.var_6955bd85bd65668, 0, 250, 0, undefined, &function_d77f501bc4974a9);

    iprintlnbold("<dev string:x1f3>" + self.script_noteworthy + "<dev string:x1fd>" + 1);
  }

  self.var_84a416d87f32ced1 = self.var_d9741d7275189f0a + 9;
  var_8011a8ea1ab5c2f0 = gettime() + 6000;

  while(var_8011a8ea1ab5c2f0 > gettime() && self.var_d9741d7275189f0a < self.var_84a416d87f32ced1 && utility::ent_flag("ft_jp_activated") && isalive(player)) {
    wait randomfloatrange(0.4, 0.7);
  }

  if(self.attractor) {
    if(self.var_6955bd85bd65668) {
      self.var_6955bd85bd65668 delete();
    }

    level zombie_attractor_manager::remove_attractor(self.attractor);
    self.attractor = undefined;

    iprintlnbold("<dev string:x1f3>" + self.script_noteworthy + "<dev string:x1fd>" + 0);
  }
}

function private function_d77f501bc4974a9(attractor, zombie) {
  if(!isDefined(zombie.aicategory) || zombie.type != "zombie" || !zm_utility::function_b93288512cab9b8c(zombie)) {
    return false;
  }

  if(self.var_d9741d7275189f0a >= self.var_84a416d87f32ced1) {
    return false;
  }

  if(zombie.var_b6206f35623ae208) {
    return false;
  }

  if(zombie utility::function_9f2c41c1dcc8c94("base", "base_purple_eyes") || zombie utility::function_9f2c41c1dcc8c94("brainrot", "brainrot_on")) {
    return false;
  }

  if(ai::function_4dfef669cb588e3f(zombie)) {
    return false;
  }

  return true;
}

function private function_517ee20ade4a94a0(var_47aa52fbfb03fb03) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  v_end = var_47aa52fbfb03fb03.v_end;
  v_start = var_47aa52fbfb03fb03.v_start;
  var_6a6b1bccf42858d7 = var_47aa52fbfb03fb03.var_6a6b1bccf42858d7;
  var_3d543e7b37cd3b82 = var_47aa52fbfb03fb03.var_5501be6cdcadfa6f;
  var_47aa52fbfb03fb03 utility::delaythread(1, &function_f03330a037a88f47, #"hash_f63f3fe263f9e1c2", 180, self);
  self canceloffhands();
  self releaseoffhand();
  killstreakdeploy::streakdeploy_cancelalldeployments();
  self notify(#"equip_deploy_cancel");
  self stopgestureviewmodel();
  self stopanimscriptsceneevent();

  if(self isviewmodelanimplaying()) {
    self stopviewmodelanim();
  }

  function_660b6423290aca9a(var_47aa52fbfb03fb03, "player_ft_jp_entered", "on_player_ft_jp_entered");
  thread function_841de8eff1f819a5(&function_21640a7b128edf3f, "player_ft_jp_exited", 10);
  self.var_33681be528280814 = utility::spawn_tag_origin(self.origin, self.angles);
  self playerlinktodelta(self.var_33681be528280814, "tag_origin", 1, 180, 180, 180, 45, 1);
  self earthquakeforplayer(0.18, 0.5, var_47aa52fbfb03fb03.origin, 250);
  thread function_b7430fcf9bcd3b74(self.var_33681be528280814, 0.15, "low_highfreq");
  var_47aa52fbfb03fb03.scriptable utility::function_7c10ea82c1e305b8("base", "launch");
  var_47aa52fbfb03fb03.scriptable utility::function_7c10ea82c1e305b8("audio", "launch");
  self playlocalsound(#"evt_zm_jumppad_launch_plr");
  utility::function_7c10ea82c1e305b8("fasttravel_jumppad", "launch");
  pbgpostfxbundlestart(self, "sat_zm_speed_blur_jumppad");
  var_d351bfdc03bee94a = distance(v_start, v_end);
  var_23021dfd2809ef9c = var_47aa52fbfb03fb03.var_4118aec8470d34de.script_wait_01_min ?? 3;
  var_2ad458b893dfbd96 = var_47aa52fbfb03fb03.var_4118aec8470d34de.script_wait_01_max ?? 5;
  time = math::remap(var_d351bfdc03bee94a, 0, 2500, var_23021dfd2809ef9c, var_2ad458b893dfbd96);
  time = clamp(time, var_23021dfd2809ef9c, var_2ad458b893dfbd96);

  if(player::isinlaststand(self)) {
    level callback::add(#"hash_e03b7ef9f05c63b6", &function_2253c7d485ddaa04);
  }

  var_3d543e7b37cd3b82 utility::function_7c10ea82c1e305b8("light", "active_warning");
  var_64cf32a0e253f53f = var_47aa52fbfb03fb03.paths[var_47aa52fbfb03fb03.var_ea43fc36897ea11c]["path_percent_override"];
  self.var_33681be528280814 utility::function_8001268940441423(v_start, v_end, var_6a6b1bccf42858d7, time, var_47aa52fbfb03fb03.var_4734fc996f874eff.var_c522f719aa2099c7, 1, var_64cf32a0e253f53f);
  self unlink();
  self.var_33681be528280814 delete();

  if(!level.var_3420c3b459efe467.var_aeed379e47cb1b23.var_94327e40bc639663) {
    var_47aa52fbfb03fb03 utility::delaythread(2, &function_f03330a037a88f47, #"hash_1ee3af3143bafea", 180, self);
  }

  function_660b6423290aca9a(var_47aa52fbfb03fb03, "player_ft_jp_exited", "on_player_ft_jp_exited");

  while(var_64cf32a0e253f53f <= 1 && !self isonground() && !self isswimming()) {
    waitframe();
  }

  function_660b6423290aca9a(var_47aa52fbfb03fb03, "player_ft_jp_landed", "on_player_ft_jp_landed");
  callback::remove(#"player_death", &function_ec784a6ec6152322, var_47aa52fbfb03fb03);
  callback::remove(#"player_disconnect", &function_ec784a6ec6152322, var_47aa52fbfb03fb03);
  callback::remove(#"player_laststand", &function_ec784a6ec6152322, var_47aa52fbfb03fb03);
  utility::ent_flag_clear("player_ft_jp_jumping");
  utility::function_7c10ea82c1e305b8("fasttravel_jumppad", "default");
  pbgpostfxbundleend(self, "sat_zm_speed_blur_jumppad");
  earthquake(0.75, 1, v_end, 512);
  playrumbleonposition("heavy_1s", v_end);
  self playRumbleOnEntity("low_highfreq");
  utility::delaycallendon(1, "death_or_disconnect", &stoprumble, "low_highfreq");

  if(player::isinlaststand(self)) {
    level callback::remove(#"hash_e03b7ef9f05c63b6", &function_2253c7d485ddaa04);
  }

  var_a06d5e80cdd7fe44 = getplayersandaiarrayinradius(v_end, 512);

  foreach(ent in var_a06d5e80cdd7fe44) {
    if(!isalive(ent)) {
      continue;
    }

    if(!isPlayer(ent)) {
      if(zm_utility::function_b93288512cab9b8c(ent)) {
        ent thread zombie_knockdown::function_6fc167d4a3590991(ent.origin);
      }

      continue;
    } else if(ent == self) {
      continue;
    }

    vdir = vectorNormalize(ent.origin - v_end + (0, 0, 10));
    ent utility::delaycall(0, &knockback, vdir, 500);
  }

  if(var_47aa52fbfb03fb03 utility::ent_flag("ft_jp_activated")) {
    str_state = var_47aa52fbfb03fb03.var_f3810dac112a83b9 > 0 ? "active_warning" : "active";
  } else {
    str_state = "ready";
  }

  if(isDefined(var_3d543e7b37cd3b82)) {
    var_3d543e7b37cd3b82 utility::function_7c10ea82c1e305b8("light", str_state);
    var_3d543e7b37cd3b82 utility::function_7c10ea82c1e305b8("base", "launch_impact");
    var_3d543e7b37cd3b82 utility::function_7c10ea82c1e305b8("audio", "launch_impact");
  }

  var_47aa52fbfb03fb03.var_f3810dac112a83b9--;
  wait 2;
  self.var_d1c4c78b9fb7d153 = 0;
  val::reset("player_ft_jp_jumping", "ignoreme");
}

function private function_2253c7d485ddaa04(var_e32f061e1333fd02) {
  var_e32f061e1333fd02.var_8ad6422844d77fb1 = 1;
}

function private function_660b6423290aca9a(var_47aa52fbfb03fb03, str_notify, var_531b7acf112cb1d) {
  params = spawnStruct();
  params.var_47aa52fbfb03fb03 = var_47aa52fbfb03fb03;
  params.interact = var_47aa52fbfb03fb03.interact;
  params.player = self;
  level notify(str_notify);
  self notify(str_notify);
  callback::callback(var_531b7acf112cb1d, params);
}

function private function_841de8eff1f819a5(var_c5ebf0318d8ed1f4, str_notify, var_b0e7036baf2a1364) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self[[var_c5ebf0318d8ed1f4]](1);
  result = utility::waittill_notify_or_timeout_return(str_notify, var_b0e7036baf2a1364);

  if(result == "timeout") {
    self.var_d1c4c78b9fb7d153 = 0;
    val::reset("player_ft_jp_jumping", "ignoreme");
    val::reset("player_ft_jp_jumping", "ignore_playable_area_check");
  }

  self[[var_c5ebf0318d8ed1f4]](0);
}

function private function_21640a7b128edf3f(var_141d492cb56438d5 = 1) {
  if(var_141d492cb56438d5) {
    val::group_set("player_ft_jp_jumping", 0);
    zm_fasttravel::function_12b11b69ea8587b8(1);
    val::set("player_ft_jp_jumping", "ignore_playable_area_check", 1);
    val::set("player_ft_jp_jumping", "allow_toggle_third_person", 0);
    val::set("player_ft_jp_jumping", "ignoreme", 1);
    self capturnrate(90, 135);
    return;
  }

  val::group_reset("player_ft_jp_jumping");
  val::reset("player_ft_jp_jumping", "ignore_playable_area_check");
  val::reset("player_ft_jp_jumping", "allow_toggle_third_person");
  zm_fasttravel::function_12b11b69ea8587b8(0);
  self capturnrate(999, 999);
}

function function_b7430fcf9bcd3b74(var_bd112cbcc29d0292, n_scale, var_2c9997925f5b83e7) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_bd112cbcc29d0292 endon(#"death");
  self endon(#"hash_4e3a3286f4001d78");
  var_bd112cbcc29d0292 waittill(#"hash_f6e798501093ab72");
  self setshowcontrail(1);

  while(utility::ent_flag("player_ft_jp_jumping")) {
    self earthquakeforplayer(n_scale, 0.1, self.origin, 64);
    self playRumbleOnEntity(var_2c9997925f5b83e7);
    wait 0.1;
  }

  self notify(#"hash_9cd906c92066876");
  self setshowcontrail(0);
  self stoprumble("low_highfreq");
}

function private function_232232fd1e1f4c44(var_47aa52fbfb03fb03, activator) {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.var_b6206f35623ae208) {
    return;
  }

  var_47aa52fbfb03fb03.zombie = self;
  var_47aa52fbfb03fb03.var_d9741d7275189f0a++;
  thread function_dd50d6a3e6deafc5(var_47aa52fbfb03fb03, activator);
  var_47aa52fbfb03fb03 utility::ent_flag_set("ft_jp_occupied");
  wait 1;
  var_47aa52fbfb03fb03 utility::ent_flag_clear("ft_jp_occupied");
}

function private function_dd50d6a3e6deafc5(var_47aa52fbfb03fb03, activator) {
  level endon(#"game_ended");
  self endon(#"death");
  self.kiastring = #"zombie_kia_mission_kill";
  self.var_5d3022108c155ed4 = #"zombie_kia_mission_kill";
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.b_ignore_cleanup = 1;
  self motionwarpcancel();
  var_51e535e1ed3212a3 = var_47aa52fbfb03fb03.origin;

  if(isDefined(var_47aa52fbfb03fb03.var_9e04c26d8d00b22)) {
    result = [[var_47aa52fbfb03fb03.var_9e04c26d8d00b22]](self, activator);
  } else if(self.aicategory == "normal") {
    start = var_47aa52fbfb03fb03.origin;
    end = var_47aa52fbfb03fb03.var_6a6b1bccf42858d7;
    var_a2edc5cf45eced9e = vectorNormalize(end - start);
    self.ragdollimpactvector = var_a2edc5cf45eced9e * 15000;
    self.ragdollhitloc = "torso_lower";
    self.do_immediate_ragdoll = 1;
    callback::add("killed_body_cloned", &function_4760c0b52f43fa4c);
  } else {
    self.forceannihilate = 1;
    var_bd112cbcc29d0292 = utility::spawn_tag_origin(self.origin, self.angles);
    self linkTo(var_bd112cbcc29d0292);
    var_d351bfdc03bee94a = distance(var_47aa52fbfb03fb03.v_start, var_47aa52fbfb03fb03.v_end);
    time = math::remap(var_d351bfdc03bee94a, 0, 2500, 3, 5);
    time = clamp(time, 3, 5);

    if(!self.var_16347ea3a61cc834) {
      path_percent = 0.15;
      time *= 2;
    }

    function_4e5a9d7a27d5931b(var_47aa52fbfb03fb03, var_bd112cbcc29d0292, time, path_percent);
    var_51e535e1ed3212a3 = self.origin;
  }

  params = spawnStruct();
  params.scoreevent = #"zombie_kia_mission_kill";
  activator callback::callback("zombie_score_event", params);
  utility::ent_flag_set("ft_jp_kill");
  self dodamage(self.health, var_51e535e1ed3212a3, activator, var_47aa52fbfb03fb03.scriptable, "MOD_UNKNOWN", undefined, undefined, undefined, 536936448);
}

function private function_4760c0b52f43fa4c(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(self) && isDefined(body)) {
    body.origin += (0, 0, 25);
  }
}

function function_4e5a9d7a27d5931b(var_9f3cac99ec5eeae9, var_bd112cbcc29d0292, time, path_percent) {
  level endon(#"game_ended");
  self endon(#"death");
  var_bd112cbcc29d0292 utility::function_8001268940441423(var_9f3cac99ec5eeae9.v_start, var_9f3cac99ec5eeae9.v_end, var_9f3cac99ec5eeae9.var_6a6b1bccf42858d7, time, var_9f3cac99ec5eeae9.var_4734fc996f874eff.var_c522f719aa2099c7, 0, path_percent);
  self unlink();

  if(path_percent < 1) {
    self.origin = var_bd112cbcc29d0292.origin;
    var_bd112cbcc29d0292 delete();
    return;
  }

  self.origin = getclosestpointonnavmesh(var_9f3cac99ec5eeae9.v_end);
  var_bd112cbcc29d0292 delete();

  do {
    waitframe();
  }
  while(!self isonground() && !self isswimming());

  nearby_ai = getaiarrayinradius(var_9f3cac99ec5eeae9.v_end, 512);

  foreach(ai in nearby_ai) {
    if(!zm_utility::function_b93288512cab9b8c(ai) || ai == self || ai zombie_knockdown::function_19d6107cb6bdff5c()) {
      continue;
    }

    ai thread zombie_knockdown::function_6fc167d4a3590991(ai.origin);
  }
}

function private function_ae916543ab4e6031() {
  devgui::function_9082edeb5db93280("<dev string:x20a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x223>", "<dev string:x237>", &function_e0a5c5a06e0fb596);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x24c>", "<dev string:x26a>", &function_37699a881aa6d31b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x282>", "<dev string:x2a1>", &function_5b52b209f47fc626);
  devgui::function_77df7fe7dd273e10();

  for(i = 0; i < level.var_29dee4dd5bc6e9a0.size; i++) {
    var_9f3cac99ec5eeae9 = level.var_29dee4dd5bc6e9a0[i];
    var_9f3cac99ec5eeae9.var_4734fc996f874eff = spawnStruct();
    var_9f3cac99ec5eeae9.var_4734fc996f874eff.var_c522f719aa2099c7 = 0;
    devgui::function_9082edeb5db93280("<dev string:x20a>" + var_9f3cac99ec5eeae9.script_noteworthy);
    devgui::function_cd4e263c1f3018ae("<dev string:x2c5>", "<dev string:x2d5>" + var_9f3cac99ec5eeae9.var_a0e88660bda69230, &function_4e577742fdd2745);
    devgui::function_cd4e263c1f3018ae("<dev string:x2e5>", "<dev string:x300>" + var_9f3cac99ec5eeae9.var_a0e88660bda69230, &function_40feb13a6b1c574b);
    devgui::function_77df7fe7dd273e10();
  }
}

function private function_e0a5c5a06e0fb596() {
  for(i = 0; i < level.var_29dee4dd5bc6e9a0.size; i++) {
    params = [];
    params[params.size] = i;
    function_4e577742fdd2745(params);
    wait 0.5;
  }
}

function private function_4e577742fdd2745(params) {
  var_a0e88660bda69230 = int(params[0]);
  var_9f3cac99ec5eeae9 = level.var_29dee4dd5bc6e9a0[var_a0e88660bda69230];

  if(isDefined(var_9f3cac99ec5eeae9.var_2ef127ef5e8d76fc) && !level utility::flag(var_9f3cac99ec5eeae9.var_2ef127ef5e8d76fc)) {
    iprintlnbold("<dev string:x313>" + var_9f3cac99ec5eeae9.script_noteworthy + "<dev string:x33c>");

    return;
  }

  if(level utility::flag(var_9f3cac99ec5eeae9.var_f0e4330fc19232d3)) {
    iprintlnbold(var_9f3cac99ec5eeae9.script_noteworthy + "<dev string:x33e>");

    return;
  }

  iprintlnbold(var_9f3cac99ec5eeae9.script_noteworthy + "<dev string:x354>");

  var_9f3cac99ec5eeae9 function_c003dd73c14ee786(undefined, 1);
}

function private function_37699a881aa6d31b() {
  for(i = 0; i < level.var_29dee4dd5bc6e9a0.size; i++) {
    params = [];
    params[params.size] = i;
    function_40feb13a6b1c574b(params);
    wait 0.5;
  }
}

function private function_40feb13a6b1c574b(params) {
  var_a0e88660bda69230 = int(params[0]);
  var_9f3cac99ec5eeae9 = level.var_29dee4dd5bc6e9a0[var_a0e88660bda69230];
  var_9f3cac99ec5eeae9.var_4734fc996f874eff.var_c522f719aa2099c7 = !var_9f3cac99ec5eeae9.var_4734fc996f874eff.var_c522f719aa2099c7;

  iprintlnbold("<dev string:x362>" + var_9f3cac99ec5eeae9.script_noteworthy + "<dev string:x379>" + var_9f3cac99ec5eeae9.var_4734fc996f874eff.var_c522f719aa2099c7);
}

function private function_5b52b209f47fc626() {
  var_d8730b135fad8877 = !getdvarint(@ "hash_a2a811a005c27ce7", 0);
  setDvar(@ "hash_a2a811a005c27ce7", var_d8730b135fad8877);

  iprintlnbold("<dev string:x37c>" + var_d8730b135fad8877);
}

# /