/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\zm\systems\zm_ascender.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\scriptable_ascender;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\movers;

#namespace zm_ascender;

function function_a9780a38ea67567c() {
  setdvarifuninitialized(@ "hash_9f1d1d4c6c0f2312", 30000);
  setdvarifuninitialized(@ "hash_973d6daab791940c", 1000);
  level.var_4a2b136251e33414 = [];
  scriptable_ascender::function_959621fba91be23a(&function_9f85b8ada3863ae8);
  scriptable_ascender::function_432ef320b0c53fcd(&function_43c3c3d9aaf771c);
  scriptable_ascender::function_784813a62abce5fe(&function_787ff6af177fe7d);
  level callback::add(#"player_spawned", &on_player_spawned);
  scene::function_85b13b837056bc8b(&function_863400ee147fd3a5);
  level thread function_6cccdf51c54f72a();
  level thread function_a544953a2bd49293();
}

function function_863400ee147fd3a5() {
  foreach(player in level.players) {
    if(player isonascender()) {
      player dropoffascender();
    }
  }
}

function on_player_spawned(params) {
  self endon(#"death_or_disconnect");

  while(true) {
    var_aa5d43a86b42a501 = utility::waittill_any_return("ascender_attached", "ascender_detached", "ascender_detach_complete");

    if(isDefined(var_aa5d43a86b42a501)) {
      switch (var_aa5d43a86b42a501) {
        case #"hash_b3be49d9cabfb7d9":
          val::set("zm_ascender", "damage", 0);
          val::set("zm_ascender", "ignoreme", 1);
          utility::delaythreadendon(7, "ascender_detached", &val::reset_all, "zm_ascender");

          if(isDefined(self.var_aa5d43a86b42a501)) {
            player_num = self getentitynumber();
            var_9c4403ebd896b639 = getdvarint(@ "hash_9f1d1d4c6c0f2312", 30000);
            self.var_aa5d43a86b42a501.var_cf68d25aa48aecf7[player_num][self.var_aa5d43a86b42a501.move_direction] = gettime() + var_9c4403ebd896b639;
          }

          callback::callback("on_ascender_attach", {});
          break;
        case #"hash_37c27bc6d09cd900":
        case #"hash_3b9faeba1872878f":
          self.var_aa5d43a86b42a501 = undefined;
          utility::delaythreadendon(2, "ascender_attached", &val::reset_all, "zm_ascender");
          callback::callback("on_ascender_detach", {});
          break;
      }
    }
  }
}

function private function_c436d626d8c26b41(edgeindex) {
  if(!isDefined(level.var_4a2b136251e33414[edgeindex])) {
    var_aa5d43a86b42a501 = spawnStruct();
    var_aa5d43a86b42a501.var_cf68d25aa48aecf7 = [];
    var_aa5d43a86b42a501.var_f8a5326029ae6aa8 = [];
    var_aa5d43a86b42a501.var_5f9fd30e4732505d = 0;
    var_aa5d43a86b42a501.var_8a688e6343f7abb5 = undefined;
    var_aa5d43a86b42a501.move_direction = undefined;
    level.var_4a2b136251e33414[edgeindex] = var_aa5d43a86b42a501;
  }

  return level.var_4a2b136251e33414[edgeindex];
}

function private function_1242c977edfa3644(edgeindex) {
  if(!isDefined(self.var_aa5d43a86b42a501)) {
    self.var_aa5d43a86b42a501 = level function_c436d626d8c26b41(edgeindex);
  }

  return self.var_aa5d43a86b42a501;
}

function private function_a2e216d16f3c5565(instance, player, edgeindex, isinverted) {
  var_aa5d43a86b42a501 = instance function_1242c977edfa3644(edgeindex);

  if(instance.is_locked) {
    return 1;
  }

  if(!player val::get("ascender_use")) {
    return 4;
  }

  current_time = gettime();

  if(!isDefined(var_aa5d43a86b42a501.move_direction) || var_aa5d43a86b42a501.move_direction == isinverted) {
    player_num = player getentitynumber();

    if(!isDefined(var_aa5d43a86b42a501.var_cf68d25aa48aecf7[player_num])) {
      var_aa5d43a86b42a501.var_cf68d25aa48aecf7[player_num] = [];
    }

    var_cf68d25aa48aecf7 = var_aa5d43a86b42a501.var_cf68d25aa48aecf7[player_num][isinverted] ?? current_time;

    if(var_cf68d25aa48aecf7 <= current_time) {
      var_8a688e6343f7abb5 = var_aa5d43a86b42a501.var_8a688e6343f7abb5 ?? current_time;

      if(var_8a688e6343f7abb5 <= current_time) {
        return 0;
      } else {
        return 2;
      }
    } else {
      return 3;
    }

    return;
  }

  return 2;
}

function function_43c3c3d9aaf771c(instance, player, edgeindex, isinverted, isvertical) {
  if(!isDefined(player)) {
    return 0;
  }

  var_ee2edcd69b962bec = function_a2e216d16f3c5565(instance, player, edgeindex, isinverted);

  if(!player utility::callsharedfunc(#"bgb", #"hash_e47d9b7a1bc28040")) {
    return 0;
  }

  can_use = var_ee2edcd69b962bec == 0;

  if(can_use) {
    var_9491bb7e3a47b08b = getdvarint(@ "hash_973d6daab791940c", 1000);
    instance.var_aa5d43a86b42a501.var_8a688e6343f7abb5 = gettime() + var_9491bb7e3a47b08b;
  }

  return can_use;
}

function function_787ff6af177fe7d(instance, player, edgeindex, isinverted, isvertical, ascendervec) {
  if(!isDefined(player)) {
    return;
  }

  player callback::callback("on_zipline_attach", {
    #isvertical: isvertical
  });
  instance thread function_46947e65339e27f8(player, edgeindex, isinverted);
}

function private function_46947e65339e27f8(player, edgeindex, isinverted) {
  var_aa5d43a86b42a501 = function_1242c977edfa3644(edgeindex);
  var_aa5d43a86b42a501.var_f8a5326029ae6aa8[player getentitynumber()] = gettime();
  var_aa5d43a86b42a501.var_5f9fd30e4732505d++;

  if(var_aa5d43a86b42a501.var_5f9fd30e4732505d == 1) {
    var_aa5d43a86b42a501.move_direction = isinverted;
  } else {
    assert(var_aa5d43a86b42a501.move_direction == isinverted);
  }

  player.var_aa5d43a86b42a501 = var_aa5d43a86b42a501;
  result = player utility::waittill_any_timeout(1, "death_or_disconnect", "ascender_attached");

  if(result == "ascender_attached") {
    player utility::waittill_any("death_or_disconnect", "ascender_detached", "ascender_detach_complete");
  } else if(isDefined(player)) {
    assert(!player isonascender());
    player.var_aa5d43a86b42a501 = undefined;
  }

  assert(var_aa5d43a86b42a501.var_5f9fd30e4732505d > 0);
  var_aa5d43a86b42a501.var_5f9fd30e4732505d--;

  if(var_aa5d43a86b42a501.var_5f9fd30e4732505d == 0) {
    var_aa5d43a86b42a501.move_direction = undefined;
  }
}

function private function_ffe2b544d3ddab32(hintstruct, isvertical, isgoingup) {
  if(isvertical) {
    hintstruct.string = isgoingup ? &"mp/use_auto_ascender" : &"mp/use_auto_descender";
  } else {
    hintstruct.string = &"mp/use_zipline";
  }

  hintstruct.type = "HINT_BUTTON";
}

function private function_9f85b8ada3863ae8(instance, player, edgeindex, isvertical, isinverted, isgoingup) {
  var_a9f3c0e226c3839d = spawnStruct();
  var_ee2edcd69b962bec = function_a2e216d16f3c5565(instance, player, edgeindex, isinverted);

  if(var_ee2edcd69b962bec == 1) {
    var_a9f3c0e226c3839d.string = isvertical ? &"shared_hintstrings/ascender_locked" : &"shared_hintstrings/zipline_locked";
    var_a9f3c0e226c3839d.type = "HINT_NOBUTTON";
  } else {
    var_aa5d43a86b42a501 = instance function_1242c977edfa3644(edgeindex);
    var_38dcba4bda19d18a = var_aa5d43a86b42a501.var_f8a5326029ae6aa8[player getentitynumber()];

    if(isDefined(var_38dcba4bda19d18a) && gettime() - var_38dcba4bda19d18a <= 500) {
      function_ffe2b544d3ddab32(var_a9f3c0e226c3839d, isvertical, isgoingup);
    } else {
      switch (var_ee2edcd69b962bec) {
        case 2:
          var_a9f3c0e226c3839d.string = isvertical ? &"shared_hintstrings/ascender_in_use" : &"shared_hintstrings/zipline_in_use";
          var_a9f3c0e226c3839d.type = "HINT_NOBUTTON";
          break;
        case 3:
          var_a9f3c0e226c3839d.string = isvertical ? &"shared_hintstrings/ascender_cooldown" : &"shared_hintstrings/zipline_cooldown";
          var_a9f3c0e226c3839d.type = "HINT_NOBUTTON";
          break;
        case 4:
          var_a9f3c0e226c3839d.string = &"";
          var_a9f3c0e226c3839d.type = "HINT_NOICON";
          break;
        default:
          function_ffe2b544d3ddab32(var_a9f3c0e226c3839d, isvertical, isgoingup);
          break;
      }
    }
  }

  return var_a9f3c0e226c3839d;
}

function function_a544953a2bd49293() {
  level endon(#"game_ended");
  level utility::flag_wait("begin_round_logic");
  ascender_scriptables = getentitylessscriptablearray("locked_ascender_zipline", #script_noteworthy);

  foreach(ascender in ascender_scriptables) {
    ascender thread function_e90c18bbcd5854dc();
  }
}

function function_e90c18bbcd5854dc() {
  level endon(#"game_ended");
  self.is_locked = 1;
  self setscriptablepartstate("top", "off");
  var_aff673a82177b71d = [];

  if(isDefined(self.target)) {
    var_aff673a82177b71d = getscriptablearray(self.target, #targetname);
  }

  if(isDefined(self.script_parameters)) {
    level utility::flag_wait(self.script_parameters);
  }

  if(var_aff673a82177b71d.size > 0) {
    foreach(rope in var_aff673a82177b71d) {
      rope setscriptablepartstate("base", "opening");
    }
  }

  self.is_locked = 0;
  self setscriptablepartstate("top", "use");
}

function function_6cccdf51c54f72a() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  ascender_scriptables = getscriptablearray("zm_forcefield_ziplines", #script_noteworthy);
  var_6a6ac1b8c8917231 = getEntArray("ascender_geo_unresolved_col", #targetname);

  foreach(ascender in ascender_scriptables) {
    utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", ascender, "icon");
  }

  utility::array_thread(ascender_scriptables, &function_202012530c0567da);
  utility::array_thread(var_6a6ac1b8c8917231, &function_202012530c0567da);
}

function function_202012530c0567da() {
  level endon(#"game_ended");
  self endon(#"death");
  self.unresolved_collision_func = &movers::unresolved_collision_void;
}