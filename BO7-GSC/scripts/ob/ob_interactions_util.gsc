/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\ob_interactions_util.gsc
***********************************************/

#using script_24f7ed44210ca8cc;
#using scripts\mp\interaction.gsc;
#using scripts\anim\utility;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gameobjects;
#using scripts\mp\utility\inventory_utility;

#namespace ob_interactions_util;

function autoexec function_be95214c775d8ba5() {
  thread function_7bbda210f641c827();
}

function private function_a499139fe37d9b2a(interact_struct) {
  self endon(#"interaction_complete");
  self endon(#"hash_7150920856a3d3bf");
  self waittill(#"disconnect");

  if(interact_struct) {
    interact_struct.var_1674515c4a4c0655 = arrayremove(interact_struct.var_1674515c4a4c0655, self);
  }
}

function function_c7b5806740384a61(var_c5142e0d1342bef0, player, var_74b8918d075c659e, interact_struct = undefined, var_94e834d8b01bd0a3 = 1, showprogress = 1, requirehold = 0, progresstype = 13, var_80bfb1a398f1fca5 = undefined, var_dcce58d6b9dd7056 = requirehold) {
  player endon(#"disconnect");
  isgestureweapon = function_51c6b68f19da9a0b(var_c5142e0d1342bef0);

  if(!function_cb0dd281d0e0f4ba(var_c5142e0d1342bef0) && !isgestureweapon) {
    return false;
  }

  if(player.using_device) {
    return false;
  }

  player setclientomnvar("ui_hackingdevice_state", -1);

  if(progresstype < 0) {
    player setclientomnvar("ui_clink_interaction_type", 0);
    player setclientomnvar("ui_clink_interaction_progress", -1);
    player setclientomnvar("ui_clink_interaction_require_hold", 0);
  }

  player.using_device = 1;
  player.var_80bfb1a398f1fca5 = var_80bfb1a398f1fca5;

  if(var_80bfb1a398f1fca5) {
    player namespace_2e2cfc2d2aa907c8::hide("ClinkInteractions", ["ClinkInteractions"], 1, 1);
    thread function_4157916a3aa064bd(player, var_80bfb1a398f1fca5);
  }

  if(isDefined(interact_struct)) {
    if(!isDefined(interact_struct.var_1674515c4a4c0655)) {
      interact_struct.var_1674515c4a4c0655 = [];
    }

    interact_struct.var_1674515c4a4c0655[interact_struct.var_1674515c4a4c0655.size] = player;
    interact_struct disablescriptableplayeruse(player);
    player thread function_a499139fe37d9b2a(interact_struct);
  }

  if(isgestureweapon) {
    function_1e247b5853916cac(var_c5142e0d1342bef0, player, var_94e834d8b01bd0a3);
  } else {
    var_c5142e0d1342bef0 = function_6f888f678b89efe1(var_c5142e0d1342bef0, player, var_94e834d8b01bd0a3);
  }

  player setclientomnvar("ui_hackingdevice_state", 0);
  thread function_7dcdb43e6ab59160(player);
  thread function_aac0387380a1edc4(player, var_74b8918d075c659e);
  player setscriptablepartstate("hacking_audio", "start", 0);

  if(requirehold) {
    thread function_ad47db30969d2902(player);
  } else {
    thread watchcancel(player);
  }

  if(showprogress) {
    if(progresstype < 0) {
      player setclientomnvar("ui_clink_interaction_type", int(abs(progresstype)));
      player setclientomnvar("ui_clink_interaction_progress", 0);

      if(var_dcce58d6b9dd7056) {
        player setclientomnvar("ui_clink_interaction_require_hold", requirehold ? 1 : 0);
      }
    } else {
      player setclientomnvar("ui_securing", progresstype);
      player setclientomnvar("ui_securing_progress", 0);
    }
  }

  speedmult = player function_5418d931d7a9c2c2();
  var_74b8918d075c659e /= speedmult;
  buttontime = 0;

  while(buttontime < var_74b8918d075c659e) {
    if(player.var_c6e1464ec410750f || !isalive(player) || player.fauxdeath) {
      player setscriptablepartstate("hacking_audio", "fail", 0);

      if(showprogress) {
        if(progresstype < 0) {
          player setclientomnvar("ui_clink_interaction_type", 0);
        } else {
          player setclientomnvar("ui_securing", 0);
          player setclientomnvar("ui_securing_progress", 0);
        }
      }

      if(isgestureweapon) {
        function_9326d575e2d5591e(var_c5142e0d1342bef0, player);
      } else {
        player inventory_utility::getridofweapon(var_c5142e0d1342bef0);
        player function_e3b1d4261027fb9c();
      }

      if(isDefined(interact_struct)) {
        interact_struct enablescriptableplayeruse(player);
        interact_struct.var_1674515c4a4c0655 = arrayremove(interact_struct.var_1674515c4a4c0655, player);
      }

      player.using_device = 0;
      player notify(#"hash_7150920856a3d3bf");
      return false;
    }

    buttontime += level.framedurationseconds;

    if(showprogress) {
      if(progresstype < 0) {
        player setclientomnvar("ui_clink_interaction_progress", clamp(buttontime / var_74b8918d075c659e, 0, 1));
      } else {
        player setclientomnvar("ui_securing_progress", clamp(buttontime / var_74b8918d075c659e, 0, 1));
      }
    }

    waitframe();
  }

  player setscriptablepartstate("hacking_audio", "success", 0);

  if(showprogress) {
    if(progresstype < 0) {
      player setclientomnvar("ui_clink_interaction_progress", 1);
      player setclientomnvar("ui_clink_interaction_type", 0);
    } else {
      player setclientomnvar("ui_securing", 0);
      player setclientomnvar("ui_securing_progress", 0);
    }
  }

  if(isgestureweapon) {
    function_9326d575e2d5591e(var_c5142e0d1342bef0, player, 1);
  } else {
    player inventory_utility::getridofweapon(var_c5142e0d1342bef0);
    player function_e3b1d4261027fb9c();
  }

  if(isDefined(interact_struct)) {
    interact_struct enablescriptableplayeruse(player);
    interact_struct.var_1674515c4a4c0655 = arrayremove(interact_struct.var_1674515c4a4c0655, player);

    foreach(var_8eb28f188d97ed72 in interact_struct.var_1674515c4a4c0655) {
      var_8eb28f188d97ed72 notify(#"cancel");
    }
  }

  if(player) {
    if(!isbot(player)) {
      player notifyonplayercommandremove("cancel", "+weapnext");
      player notifyonplayercommandremove("cancel", "-weapnext");
    }

    player notifyonplayercommandremove("cancel", "-usereload");
    player notifyonplayercommandremove("cancel", "-activate");
  }

  player.using_device = 0;
  player notify(#"interaction_complete");

  if(var_80bfb1a398f1fca5) {
    player namespace_2e2cfc2d2aa907c8::reset(player.var_80bfb1a398f1fca5);
  }

  return true;
}

function private function_5418d931d7a9c2c2() {
  if(self.var_4bf65e3e1e897f1f) {
    return self.var_4bf65e3e1e897f1f;
  }

  return 1;
}

function private function_4157916a3aa064bd(player, var_80bfb1a398f1fca5) {
  player endon(#"interaction_complete");
  player endon(#"disconnect");
  player waittill(#"death");
  player namespace_2e2cfc2d2aa907c8::reset(var_80bfb1a398f1fca5);
}

function private function_cb0dd281d0e0f4ba(var_c5142e0d1342bef0) {
  if(var_c5142e0d1342bef0 != "sat_hacking_device_ob") {
    return false;
  }

  return true;
}

function private function_8516e71d08d745bb(gesture) {
  if(gesture != "sat_ges_offhand_1h_intel_pickup") {
    return false;
  }

  return true;
}

function private function_51c6b68f19da9a0b(weaponname) {
  return weaponname == "earpiece_press_sat_ob";
}

function private function_6f888f678b89efe1(var_c5142e0d1342bef0, player, var_94e834d8b01bd0a3) {
  var_e2b4f1c85347e964 = makeweapon(var_c5142e0d1342bef0);
  player inventory_utility::_giveweapon(var_e2b4f1c85347e964, undefined, undefined, 0);
  player setweaponammostock(var_e2b4f1c85347e964, 0);
  player setweaponammoclip(var_e2b4f1c85347e964, 0);
  player function_5612a3182e4b7d52(var_94e834d8b01bd0a3);
  player gameobjects::switchtouseweapon(var_e2b4f1c85347e964, 1);
  return var_e2b4f1c85347e964;
}

function private function_1e247b5853916cac(var_c5142e0d1342bef0, player, var_94e834d8b01bd0a3) {
  player function_5612a3182e4b7d52(var_94e834d8b01bd0a3);
  player thread utility::function_72b6372d2d8c997(var_c5142e0d1342bef0, 1);
}

function private function_9326d575e2d5591e(var_c5142e0d1342bef0, player, immediate = 0) {
  player function_e3b1d4261027fb9c();

  if(player hasweapon(var_c5142e0d1342bef0)) {
    currentoffhand = player getheldoffhand();
    var_a65c77c9c83554cb = currentoffhand && currentoffhand.basename == var_c5142e0d1342bef0;
    player takeweapon(var_c5142e0d1342bef0);

    if(var_a65c77c9c83554cb && !immediate) {
      msg = player utility::waittill_any_timeout(1, "gesture_stopped");
    }
  }
}

function private function_57ed9717f63bfe03(gesture, player) {
  player canceloffhands();
  player function_5612a3182e4b7d52(1);
  player forceplaygestureviewmodel(gesture, undefined);
}

function private function_a7363caeb2976d61(gesture, player) {
  player function_e3b1d4261027fb9c();
  player stopgestureviewmodel(gesture);

  while(player isgestureplaying(gesture)) {
    waitframe();
  }
}

function private function_5612a3182e4b7d52(var_2d4efe2296ed91cf) {
  if(var_2d4efe2296ed91cf) {
    val::set("using_device", "allow_movement", 0);
    val::set("using_device", "allow_jump", 0);
  }

  val::set("using_device", "gesture", 0);
  val::set("using_device", "weapon_pickup", 0);
  val::set("using_device", "weapon_switch", 0);
  self function_60e112d2e106b00a();
}

function private function_e3b1d4261027fb9c() {
  val::reset_all("using_device");
  self function_7d73d6786e51ae1f();
}

function private watchcancel(player) {
  player endon(#"interaction_complete");
  player endon(#"death_or_disconnect");

  if(!isbot(player)) {
    player notifyonplayercommand("cancel", "+weapnext");
    player notifyonplayercommand("cancel", "-weapnext");
  }

  player.var_c6e1464ec410750f = 0;
  player utility::waittill_any("cancel", "super_use_started");
  player.var_c6e1464ec410750f = 1;

  if(!isbot(player)) {
    player notifyonplayercommandremove("cancel", "+weapnext");
    player notifyonplayercommandremove("cancel", "-weapnext");
  }

  player setscriptablepartstate("hacking_audio", "fail", 0);

  if(player.var_80bfb1a398f1fca5) {
    player namespace_2e2cfc2d2aa907c8::reset(player.var_80bfb1a398f1fca5);
  }
}

function function_b2920b846a11242b(var_d1a8bc40d51e3d65, scriptable, on_use_function, var_aa860069b9a5fc3c, var_eacc7d96bf73810e, var_74b8918d075c659e) {
  scriptable.var_d1a8bc40d51e3d65 = var_d1a8bc40d51e3d65;
  scriptable.on_use_function = on_use_function;
  scriptable.var_aa860069b9a5fc3c = var_aa860069b9a5fc3c;
  scriptable.var_eacc7d96bf73810e = var_eacc7d96bf73810e;
  scriptable = interaction::function_2558ae94964fd952(scriptable, &function_accc1373ed1f3ccd, &function_d43c881ad9724f4e, &function_c5d2defa70bcfd22);
  scriptable interaction::function_3d5329c553924b3();
  scriptable.var_1674515c4a4c0655 = [];
  scriptable.var_74b8918d075c659e = var_74b8918d075c659e;
}

function function_3a40e5af5d2427ec(gesture, scriptable, on_use_function, var_aa860069b9a5fc3c, var_eacc7d96bf73810e, var_35788db5ef3ff129, var_74b8918d075c659e) {
  scriptable.var_ac347e5c598ef18e = gesture;
  scriptable.on_use_function = on_use_function;
  scriptable.var_aa860069b9a5fc3c = var_aa860069b9a5fc3c;
  scriptable.var_eacc7d96bf73810e = var_eacc7d96bf73810e;
  scriptable.var_35788db5ef3ff129 = var_35788db5ef3ff129;
  scriptable = interaction::function_2558ae94964fd952(scriptable, &function_accc1373ed1f3ccd, &function_d43c881ad9724f4e, &function_c5d2defa70bcfd22);
  scriptable interaction::function_3d5329c553924b3();
  scriptable.var_1674515c4a4c0655 = [];
  scriptable.var_74b8918d075c659e = var_74b8918d075c659e;
}

function function_70142b27ee3bb960(origin, angles = (0, 0, 0)) {
  var_eebd9757f2ffe5bd = spawnscriptable("ob_hacking_device_default", origin, angles);
  return var_eebd9757f2ffe5bd;
}

function function_e9bcc6f4aa671db7() {
  assert(isDefined(self.var_1674515c4a4c0655), "<dev string:x24>");
  return self.var_1674515c4a4c0655.size > 0;
}

function private function_c5d2defa70bcfd22(player) {
  player endon(#"interaction_complete");
  thread function_ad47db30969d2902(player);

  if(isDefined(self.var_eacc7d96bf73810e)) {
    thread[[self.var_eacc7d96bf73810e]](player);
  }

  if(!function_cb0dd281d0e0f4ba(self.var_d1a8bc40d51e3d65) && !function_8516e71d08d745bb(self.var_ac347e5c598ef18e)) {
    return 0;
  }

  if(player.using_device) {
    return 0;
  }

  player setclientomnvar("ui_hackingdevice_state", -1);
  player.using_device = 1;
  self.wasused = 0;

  if(self.var_d1a8bc40d51e3d65) {
    var_c5142e0d1342bef0 = function_6f888f678b89efe1(self.var_d1a8bc40d51e3d65, player, 1);
  } else {
    function_57ed9717f63bfe03(self.var_ac347e5c598ef18e, player);
  }

  self.var_1674515c4a4c0655[self.var_1674515c4a4c0655.size] = player;
  player setclientomnvar("ui_hackingdevice_state", 0);
  thread function_7dcdb43e6ab59160(player);
  thread function_aac0387380a1edc4(player, self.var_74b8918d075c659e);
  self.var_bb46d5a7ea3aae62 = 0;
  wait 0.2;

  while(!self.wasused) {
    if(!isalive(player) || player.fauxdeath || player.var_c6e1464ec410750f) {
      self disablescriptableplayeruse(player);

      if(var_c5142e0d1342bef0) {
        player inventory_utility::getridofweapon(var_c5142e0d1342bef0, 1);
        wait 0.5;
        player function_e3b1d4261027fb9c();
      } else {
        function_a7363caeb2976d61(self.var_ac347e5c598ef18e, player);
      }

      player.using_device = 0;
      self.var_bb46d5a7ea3aae62 = 1;
      self.var_1674515c4a4c0655 = arrayremove(self.var_1674515c4a4c0655, player);
      player setclientomnvar("ui_hackingdevice_state", -1);
      self enablescriptableplayeruse(player);

      if(self.var_35788db5ef3ff129) {
        self thread[[self.var_35788db5ef3ff129]](player);
      }

      return;
    }

    waitframe();
  }
}

function private function_7dcdb43e6ab59160(player, var_9fb795945c6a8473 = 0.65) {
  player endon(#"cancel");
  player endon(#"super_use_started");
  player endon(#"disconnect");
  wait var_9fb795945c6a8473;

  if(!player.var_c6e1464ec410750f) {
    player setclientomnvar("ui_hackingdevice_state", 1);
  }
}

function private function_aac0387380a1edc4(player, var_726b012d1bedd86b = 2) {
  player endon(#"cancel");
  player endon(#"super_use_started");
  player endon(#"disconnect");
  wait var_726b012d1bedd86b - 0.65;

  if(!player.var_c6e1464ec410750f) {
    player setclientomnvar("ui_hackingdevice_state", 2);
  }
}

function private function_d43c881ad9724f4e(player) {
  if(isDefined(self.var_aa860069b9a5fc3c)) {
    [[self.var_aa860069b9a5fc3c]](player);
  }
}

function private function_accc1373ed1f3ccd(player) {
  self.wasused = 1;
  player notify(#"interaction_complete");

  if(self.var_35788db5ef3ff129) {
    self thread[[self.var_35788db5ef3ff129]](player);
  }

  if(isDefined(self.on_use_function)) {
    thread[[self.on_use_function]](player);
  }

  if(self.var_dc502194ad8f6f01) {
    self setscriptablepartstate("interact", "unusable");
  }

  if(self.var_d1a8bc40d51e3d65) {
    var_bb7b9f3e99426c4d = getdvarint(@ "hash_7c14bd5d6a04f082", 1);
    player inventory_utility::getridofweapon(self.var_d1a8bc40d51e3d65, var_bb7b9f3e99426c4d);
    player function_e3b1d4261027fb9c();
  } else {
    function_a7363caeb2976d61(self.var_ac347e5c598ef18e, player);
  }

  if(isDefined(player)) {
    player notifyonplayercommandremove("cancel", "-usereload");
    player notifyonplayercommandremove("cancel", "-activate");
  }

  player.using_device = 0;

  if(isarray(self.var_1674515c4a4c0655)) {
    if(isPlayer(player) && arraycontains(self.var_1674515c4a4c0655, player)) {
      self.var_1674515c4a4c0655 = arrayremove(self.var_1674515c4a4c0655, player);
    }

    if(self.var_1674515c4a4c0655.size > 0) {
      foreach(var_60a18211288345a4 in self.var_1674515c4a4c0655) {
        if(self.var_d1a8bc40d51e3d65) {
          var_60a18211288345a4 function_f80e05693bd6a7e5(self.var_d1a8bc40d51e3d65);
          continue;
        }

        var_60a18211288345a4 function_274323340522ae7a(self.var_ac347e5c598ef18e);
      }

      self.var_1674515c4a4c0655 = [];
    }
  }

  if(self.var_dc502194ad8f6f01) {
    self freescriptable();
  }
}

function private function_ad47db30969d2902(player) {
  player endon(#"interaction_complete");
  player endon(#"death_or_disconnect");
  player.var_c6e1464ec410750f = 0;
  player notifyonplayercommand("cancel", "-usereload");
  player notifyonplayercommand("cancel", "-activate");
  wait 0.2;

  if(player useButtonPressed(1)) {
    player utility::waittill_any("cancel", "super_use_started");
    player.var_c6e1464ec410750f = 1;
  } else {
    player.var_c6e1464ec410750f = 1;
  }

  if(player.var_80bfb1a398f1fca5) {
    player namespace_2e2cfc2d2aa907c8::reset(player.var_80bfb1a398f1fca5);
  }

  player setclientomnvar("ui_hackingdevice_state", -1);
  player notifyonplayercommandremove("cancel", "-usereload");
  player notifyonplayercommandremove("cancel", "-activate");
}

function function_f80e05693bd6a7e5(var_548f2c5a041171d7) {
  if(isDefined(self.using_device)) {
    if(!self.using_device) {
      return;
    }

    var_c5142e0d1342bef0 = makeweapon(var_548f2c5a041171d7);

    if(self.currentweapon == var_c5142e0d1342bef0) {
      inventory_utility::getridofweapon(var_c5142e0d1342bef0, 1);
      self notifyonplayercommandremove("cancel", "-usereload");
      self notifyonplayercommandremove("cancel", "-activate");
      function_e3b1d4261027fb9c();
      self.using_device = 0;
    }
  }
}

function function_274323340522ae7a(gesture) {
  if(isDefined(self.using_device)) {
    if(!self.using_device) {
      return;
    }

    if(self isgestureplaying(gesture)) {
      function_a7363caeb2976d61(gesture, self);
      self notifyonplayercommandremove("cancel", "-usereload");
      self notifyonplayercommandremove("cancel", "-activate");
      self.using_device = 0;
    }
  }
}

function function_575ced8669e25f2c(var_d1a8bc40d51e3d65, var_31b15f93363a1dd0, var_368d86dac31e178d = "ob_anim_interact", on_use_function, var_aa860069b9a5fc3c, var_eacc7d96bf73810e) {
  var_3fca795b5b4699fa = spawnscriptable(var_368d86dac31e178d, var_31b15f93363a1dd0);

  while(!isDefined(var_3fca795b5b4699fa)) {
    waitframe();
  }

  var_3fca795b5b4699fa setscriptablepartstate("interact", "usable");
  var_3fca795b5b4699fa.var_dc502194ad8f6f01 = 1;
  function_b2920b846a11242b(var_d1a8bc40d51e3d65, var_3fca795b5b4699fa, on_use_function, var_aa860069b9a5fc3c, var_eacc7d96bf73810e);
  return var_3fca795b5b4699fa;
}

function function_7bbda210f641c827(params) {
  wait 5;
  devgui::function_9082edeb5db93280("<dev string:x42>");
  devgui::function_cd4e263c1f3018ae("<dev string:x66>", "<dev string:x71>", &function_12ddba339b222524, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x7b>", "<dev string:x8e>", &function_837cef9d79e08888, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x9f>", "<dev string:xb0>", &function_9fd68f861be26af6, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xc0>", "<dev string:xd9>", &function_aae3834a42b51b61, 1);
  devgui::function_77df7fe7dd273e10();
}

function function_12ddba339b222524(params) {
  var_fab006cdb4f6e516 = function_c7b5806740384a61("<dev string:xf0>", level.players[0], 10);
}

function function_837cef9d79e08888(params) {
  var_fab006cdb4f6e516 = function_c7b5806740384a61("<dev string:x106>", level.players[0], 10);
}

function function_9fd68f861be26af6(params) {
  if(isDefined(level.var_79bc24a684b2badb)) {
    level.var_79bc24a684b2badb freescriptable();
    level.var_79bc24a684b2badb notify(#"death");
  }

  level.var_79bc24a684b2badb = function_70142b27ee3bb960(level.players[0].origin + (30, 30, 0));
  function_b2920b846a11242b("<dev string:xf0>", level.var_79bc24a684b2badb, &function_f8dfcf07aabae6e8);
}

function function_aae3834a42b51b61(params) {
  if(isDefined(level.var_eaec0c9f22642f22)) {
    level.var_eaec0c9f22642f22 freescriptable();
    level.var_eaec0c9f22642f22 notify(#"death");
  }

  level.var_eaec0c9f22642f22 = function_70142b27ee3bb960(level.players[0].origin + (30, 30, 0));
  function_3a40e5af5d2427ec("<dev string:x11c>", level.var_eaec0c9f22642f22, &function_f8dfcf07aabae6e8);
}

function function_f8dfcf07aabae6e8(params) {}

# /