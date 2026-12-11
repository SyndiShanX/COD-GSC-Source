/***********************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: zm_common\zm_fasttravel.gsc
***********************************************/

#using script_4ce5d94e8c797350;
#using scripts\core_common\ai\zombie_utility;
#using scripts\core_common\array_shared;
#using scripts\core_common\callbacks_shared;
#using scripts\core_common\clientfield_shared;
#using scripts\core_common\exploder_shared;
#using scripts\core_common\flag_shared;
#using scripts\core_common\laststand_shared;
#using scripts\core_common\scene_shared;
#using scripts\core_common\spawner_shared;
#using scripts\core_common\struct;
#using scripts\core_common\system_shared;
#using scripts\core_common\util_shared;
#using scripts\core_common\values_shared;
#using scripts\core_common\vehicle_shared;
#using scripts\zm_common\gametypes\globallogic;
#using scripts\zm_common\trials\zm_trial_disable_buys;
#using scripts\zm_common\zm_audio;
#using scripts\zm_common\zm_bgb;
#using scripts\zm_common\zm_challenges;
#using scripts\zm_common\zm_contracts;
#using scripts\zm_common\zm_devgui;
#using scripts\zm_common\zm_score;
#using scripts\zm_common\zm_stats;
#using scripts\zm_common\zm_unitrigger;
#using scripts\zm_common\zm_utility;

#namespace zm_fasttravel;

function private autoexec __init__system__() {
  system::register(#"zm_fasttravel", &preinit, &postinit, undefined, undefined);
}

function private preinit() {
  init_clientfields();
  function_44a82004("power_on");
  level flag::init(#"disable_fast_travel");

  zm_devgui::add_custom_devgui_callback(&function_dd6276f3);
  adddebugcommand("<dev string:x38>");
  adddebugcommand("<dev string:x8c>");
  adddebugcommand("<dev string:xde>");
}

function init_clientfields() {
  clientfield::register("world", "fasttravel_exploder", 1, 1, "int");
  clientfield::register("scriptmover", "" + #"wormhole_fx", 1, 2, "int");
  clientfield::register("toplayer", "player_stargate_fx", 1, 1, "int");
  clientfield::register("toplayer", "player_chaos_light_rail_fx", 1, 1, "int");
  clientfield::register("toplayer", "fasttravel_teleport_sfx", 1, 1, "int");
  clientfield::register("toplayer", "" + #"hash_638ce9451eb0ea49", 1, 3, "int");
  clientfield::register("allplayers", "fasttravel_start_fx", 1, 1, "counter");
  clientfield::register("allplayers", "fasttravel_end_fx", 1, 1, "counter");
  clientfield::register("allplayers", "fasttravel_rail_fx", 1, 2, "int");
  clientfield::register("allplayers", "" + #"hash_1747eb69683ce477", 1, 1, "int");
}

function function_44a82004(str_flag) {
  if(!isDefined(level.var_5bfd847e)) {
    level.var_5bfd847e = str_flag;
  }
}

function private postinit() {
  var_7b5d3a70 = &function_2d4bda34;

  if(isDefined(level.var_a5689564)) {
    var_7b5d3a70 = level.var_a5689564;
  }

  a_s_fasttravel_locs = struct::get_array("fasttravel_trigger", "targetname");

  foreach(s_loc in a_s_fasttravel_locs) {
    level thread[[var_7b5d3a70]](s_loc);
  }

  callback::on_spawned(&function_cdbbf1ee);
  level.a_b_ziplines = [];

  for(i = 0; i < 4; i++) {
    level.a_b_ziplines[i] = 0;
  }

  var_a3101e2f = getEntArray("fasttravel_dropout", "targetname");

  foreach(var_d70a9989 in var_a3101e2f) {
    var_d70a9989 setHintString(#"hash_499c3242364f1755");
    var_d70a9989 thread function_5165d69();
  }

  if(!is_true(level.var_d0fafce1)) {
    level thread function_1ab837f6();
  }

  s_room = struct::get("s_teleport_room_1", "targetname");

  if(isDefined(s_room)) {
    level.var_16fecec8 = 1;
    scene::add_scene_func("p8_fxanim_zm_zod_wormhole_bundle", &wormhole_fx);
    scene::add_scene_func("p8_fxanim_zm_office_wormhole_bundle", &wormhole_fx);
    scene::add_scene_func("p8_fxanim_zm_zod_wormhole_looping_bundle", &function_ac7928bd);
    scene::add_scene_func("p8_fxanim_zm_office_wormhole_looping_bundle", &function_ac7928bd);
  }

  level.var_d03afa3 = [];
  level.var_1dbf5163 = &function_d06e636b;
  level.var_3c84697b = &function_b9c7ccbb;
}

function wormhole_fx(a_ents) {
  e_wormhole = a_ents[getfirstarraykey(a_ents)];

  do {
    util::wait_network_frame();
  }
  while(!e_wormhole isplayinganimScripted());

  e_wormhole clientfield::set("" + #"wormhole_fx", zm_utility::get_story());
}

function function_ac7928bd(a_ents) {
  e_wormhole = a_ents[getfirstarraykey(a_ents)];

  do {
    util::wait_network_frame();
  }
  while(!e_wormhole isplayinganimScripted());

  e_wormhole clientfield::set("" + #"wormhole_fx", 2);
}

function function_cdbbf1ee() {
  self.var_9c7b96ed = [];
}

function function_2d4bda34(s_loc) {
  s_loc.unitrigger_stub = spawnStruct();
  s_loc.unitrigger_stub.origin = s_loc.origin;
  s_loc.unitrigger_stub.angles = s_loc.angles;
  s_loc.unitrigger_stub.script_unitrigger_type = "unitrigger_box_use";
  s_loc.unitrigger_stub.cursor_hint = "HINT_NOICON";
  s_loc.unitrigger_stub.require_look_at = 0;
  s_loc.unitrigger_stub.script_string = s_loc.script_string;
  s_loc.unitrigger_stub.script_noteworthy = s_loc.script_noteworthy;
  s_loc.unitrigger_stub.multi_line = s_loc.multi_line;
  str_flags = isDefined(s_loc.var_a92d1b24) ? s_loc.var_a92d1b24 : s_loc.level_flag_required;

  if(isDefined(str_flags)) {
    s_loc.unitrigger_stub.var_a92d1b24 = util::create_flags_and_return_tokens(str_flags);
  }

  s_loc.unitrigger_stub.zombie_cost = s_loc.zombie_cost;
  s_loc.unitrigger_stub.var_638d9008 = s_loc.var_638d9008;
  s_loc.unitrigger_stub.var_8d5d092c = s_loc.unitrigger_stub.script_string;
  s_loc.unitrigger_stub.delay = s_loc.delay;
  s_loc.unitrigger_stub.used = 0;

  if(isDefined(s_loc.unitrigger_stub.delay)) {
    s_loc.unitrigger_stub flag::init("delayed");
  }

  if(isDefined(level.var_829d6a97)) {
    s_loc[[level.var_829d6a97]]();
  }

  s_loc.unitrigger_stub.prompt_and_visibility_func = &function_5c18a7f4;
  zm_unitrigger::unitrigger_force_per_player_triggers(s_loc.unitrigger_stub, 1);
  zm_unitrigger::register_static_unitrigger(s_loc.unitrigger_stub, &function_6cde5436);
}

function function_5c18a7f4(player) {
  if(!isDefined(self.hint_string)) {
    self.hint_string = [];
  }

  n_player_index = player getentitynumber();

  if(!is_true(player.var_16735873)) {
    self setvisibletoplayer(player);
  } else {
    self setinvisibletoplayer(player);
  }

  player globallogic::function_d96c031e();

  if(isDefined(level.var_e9737821)) {
    b_can_use = self[[level.var_e9737821]](player, self.stub.var_8d5d092c);
  } else {
    b_can_use = self function_c52e8ba(player, self.stub.var_8d5d092c);
  }

  if(!is_true(player.var_9c7b96ed[self.stub.var_8d5d092c])) {
    if(isDefined(player.rock_cliff_scotland_04_closed_lod1_b45d8bc9d5647932003cc8a9d)) {
      n_cost = player.rock_cliff_scotland_04_closed_lod1_b45d8bc9d5647932003cc8a9d;
    } else if(isDefined(self.stub)) {
      n_cost = self.stub.zombie_cost;
    } else {
      n_cost = self.zombie_cost;
    }
  }

  if(isDefined(self.hint_string[n_player_index]) && self.hint_string[n_player_index] !== " ") {
    if(zm_trial_disable_buys::is_active() && !isDefined(level.var_a29299fb)) {
      self sethintstringforplayer(player, #"hash_55d25caf8f7bbb2f");
    } else if(isDefined(n_cost)) {
      self sethintstringforplayer(player, self.hint_string[n_player_index], n_cost);
    } else {
      self sethintstringforplayer(player, self.hint_string[n_player_index]);
    }
  }

  return b_can_use;
}

function function_c52e8ba(player, var_8d5d092c) {
  b_result = 0;

  if(!isDefined(self.hint_string)) {
    self.hint_string = [];
  }

  n_player_index = player getentitynumber();

  if(!self function_d06e636b(player)) {
    self.hint_string[n_player_index] = #"";
  } else if(isDefined(self.stub.var_a92d1b24) && !level flag::get_all(self.stub.var_a92d1b24)) {
    self.hint_string[n_player_index] = #"zombie/fasttravel_locked";
    b_result = 1;
  } else if(is_true(player.var_9c7b96ed[var_8d5d092c])) {
    self.hint_string[n_player_index] = #"zombie/generic_fasttravel_cooldown";
    b_result = 1;
  } else if(isDefined(self.stub.delay) && !self.stub flag::get("delayed")) {
    self.hint_string[n_player_index] = #"zombie/fasttravel_delay";
    b_result = 1;
  } else {
    if(player function_8b1a219a()) {
      self.hint_string[n_player_index] = #"zombie/fasttravel_generic_use_keyboard";
    } else {
      self.hint_string[n_player_index] = #"zombie/fasttravel_generic_use";
    }

    b_result = 1;
  }

  return b_result;
}

function function_d06e636b(player) {
  if(!level flag::get(level.var_5bfd847e)) {
    return false;
  } else if(!zombie_utility::is_player_valid(player)) {
    return false;
  } else if(is_true(player.var_16735873) && isDefined(self.stub) && self.stub.script_string !== "dropout") {
    return false;
  } else if(is_true(player.var_564dec14)) {
    return false;
  } else if(player isthrowinggrenade() || player isusingoffhand()) {
    return false;
  } else if(level flag::get(#"disable_fast_travel")) {
    return false;
  }

  return true;
}

function function_6cde5436() {
  level endon(#"end_game");
  var_8d5d092c = self.stub.var_8d5d092c;

  while(true) {
    waitresult = self waittill(#"trigger");
    player = waitresult.activator;

    if(player zm_utility::in_revive_trigger()) {
      continue;
    }

    if(player zm_utility::is_drinking()) {
      continue;
    }

    if(player isthrowinggrenade() || player isusingoffhand()) {
      continue;
    }

    if(zm_trial_disable_buys::is_active() && !isDefined(level.var_a29299fb)) {
      continue;
    }

    if(is_true(player.var_564dec14)) {
      continue;
    }

    if(is_true(player.var_16735873)) {
      continue;
    }

    if(!zm_utility::is_player_valid(player)) {
      continue;
    }

    if(isDefined(self.stub.var_a92d1b24) && !level flag::get_all(self.stub.var_a92d1b24)) {
      continue;
    }

    if(is_true(player.var_9c7b96ed[var_8d5d092c])) {
      continue;
    }

    if(isDefined(self.stub.delay) && !self.stub flag::get("delayed")) {
      continue;
    }

    if(isDefined(player.rock_cliff_scotland_04_closed_lod1_b45d8bc9d5647932003cc8a9d)) {
      n_cost = player.rock_cliff_scotland_04_closed_lod1_b45d8bc9d5647932003cc8a9d;
    } else if(isDefined(self.stub)) {
      n_cost = self.stub.zombie_cost;
    } else {
      n_cost = self.zombie_cost;
    }

    if(isDefined(level.var_91171ae5)) {
      n_cost = player[[level.var_91171ae5]](self);
    }

    if(!player zm_score::can_player_purchase(n_cost)) {
      player iprintln("<dev string:x12a>");

      player zm_audio::create_and_play_dialog(#"general", #"outofmoney");
      continue;
    }

    player zm_score::minus_to_player_score(n_cost);
    player contracts::increment_zm_contract(#"contract_zm_fast_travel");
    level notify(#"fasttravel_bought", {
      #player: player
    });
    player notify(#"fasttravel_bought");

    if(isDefined(level.var_352c9e03)) {
      player[[level.var_352c9e03]](self);
    }

    if(isDefined(self.stub)) {
      player thread function_b9c7ccbb(self.stub, self.stub.multi_line);
      continue;
    }

    player thread function_b9c7ccbb(self);
  }
}

function function_b9c7ccbb(var_12230d08, var_829a20a8 = 0) {
  level endon(#"end_game");
  self endon(#"death");
  n_index = get_player_index(self);
  str_start_loc = var_12230d08.script_string;
  self.var_388ee880 = str_start_loc;
  self.var_3011d31c = 0;
  level notify(str_start_loc + "_start", {
    #player: self, #s_unitrigger: var_12230d08
  });
  var_4500bf3f = var_12230d08.script_noteworthy;
  var_8d5d092c = var_12230d08.var_8d5d092c;
  var_12230d08.used = 1;

  switch (var_4500bf3f) {
    case #"traverse":
      if(var_829a20a8) {
        if(str_start_loc === "dropout") {
          n_idx = self.var_85c91ccc;
        } else {
          n_idx = function_de173abb(str_start_loc);

          if(!isDefined(n_idx)) {
            return;
          }

          self.var_85c91ccc = n_idx;
        }

        nd_path_start = getvehiclenode("fasttravel_" + str_start_loc + "_start_" + n_idx, "targetname");
        var_384528 = getvehiclenode("fasttravel_" + str_start_loc + "_zipline_end_" + n_idx, "targetname");
        str_notify = "fasttravel_" + str_start_loc + "_zipline_end_" + n_idx;
      } else {
        nd_path_start = getvehiclenode("fasttravel_" + str_start_loc + "_start", "targetname");
        str_notify = str_start_loc + "_end";
      }

      var_5314bd63 = getEnt("veh_fasttravel_cam", "targetname");
      self function_66d020b0(var_5314bd63, nd_path_start, undefined, str_notify, undefined, var_12230d08, undefined, undefined);
      break;
    case #"flinger":
    case #"teleport":
      n_idx = function_de173abb(str_start_loc);

      if(!isDefined(n_idx)) {
        return;
      }

      self.var_85c91ccc = n_idx;
      str_notify = "fasttravel_" + str_start_loc + "_end_" + n_idx;
      self function_66d020b0(undefined, undefined, undefined, str_notify, undefined, var_12230d08, undefined, undefined);
      break;
  }

  if(!var_829a20a8) {
    var_f0bbde5 = self function_c78572ab(str_start_loc);
  }

  vgt_vtx_cnt_en = 1;
  var_f499ccef = 1;

  if(var_4500bf3f == "traverse") {
    if(is_true(level.var_2053e15f)) {
      vgt_vtx_cnt_en = 0;
    } else {
      util::wait_network_frame();

      if(is_true(level.var_9d19ea6d) || is_true(level.var_7ac95f85)) {
        var_f499ccef = 0;
      }
    }
  } else if(var_4500bf3f == "flinger") {
    var_f499ccef = 0;
  }

  if(vgt_vtx_cnt_en) {
    self function_2aed1d83(var_f0bbde5, var_f499ccef);

    if(isDefined(level.var_1e47389a)) {
      self thread[[level.var_1e47389a]]();
    }
  }

  if(isDefined(self.var_a5a050c1)) {
    n_cooldown_timer = self.var_a5a050c1;
  } else if(isDefined(level.var_a5a050c1)) {
    n_cooldown_timer = level.var_a5a050c1;
  } else {
    n_cooldown_timer = 30;
  }

  self function_c1f603e(var_12230d08, n_cooldown_timer, var_8d5d092c);
  self notify(#"fasttravel_cooldown_done", {
    #var_9fa6220c: var_12230d08
  });
}

function function_c78572ab(str_start_loc) {
  if(self.var_3011d31c) {
    var_6a4c362c = function_7a74dbfd(str_start_loc + "_dropdown_end_");
    var_f0bbde5 = self function_d4fbc062(var_6a4c362c);
  } else {
    var_6a4c362c = function_7a74dbfd(str_start_loc + "_end_");
    var_f0bbde5 = self function_d4fbc062(var_6a4c362c);
  }

  return var_f0bbde5;
}

function function_2aed1d83(var_f0bbde5, var_b3733073 = 1) {
  self dontinterpolate();
  self setOrigin(var_f0bbde5.origin);
  self setvelocity((0, 0, 0));

  if(var_b3733073 && !isDefined(var_f0bbde5.angles)) {
    println("<dev string:x13f>" + (isDefined(var_f0bbde5.origin) ? var_f0bbde5.origin : "<dev string:x16b>") + "<dev string:x17f>");
  }

  if(var_b3733073 && isDefined(var_f0bbde5.angles)) {
    self setplayerangles(var_f0bbde5.angles);
  }

  self function_e61d152a();
  self.var_16735873 = 0;
  self thread function_f86439bc();
}

function function_f86439bc() {
  level endon(#"end_game");
  self endon(#"death");
  var_e9a9a32a = 1;

  do {
    util::wait_network_frame();
    var_e9a9a32a = 0;
    players = getPlayers();

    foreach(e_player in players) {
      if(!isDefined(e_player)) {
        continue;
      }

      n_distance_squared = distance2dsquared(e_player.origin, self.origin);

      if(self != e_player && !is_true(e_player.var_16735873) && n_distance_squared <= 1024) {
        iprintlnbold("<dev string:x1a3>");

        var_e9a9a32a = 1;
        break;
      }
    }
  }
  while(var_e9a9a32a);

  self.var_f4e33249 = undefined;
}

function function_de173abb(str_loc) {
  var_33c06362 = level.a_b_ziplines.size;

  for(i = 0; i < var_33c06362; i++) {
    n_idx = randomint(var_33c06362);

    if(level.a_b_ziplines[n_idx] == 0) {
      level.a_b_ziplines[n_idx] = 1;
      return n_idx;
    }
  }

  return undefined;
}

function get_player_index(e_player) {
  a_players = getPlayers(e_player.team);

  for(i = 0; i < a_players.size; i++) {
    if(e_player == a_players[i]) {
      return i;
    }
  }
}

function function_7a74dbfd(str_targetname) {
  var_6a4c362c = [];

  for(i = 0; i < 4; i++) {
    var_f0bbde5 = struct::get(str_targetname + i);
    assert(isDefined(var_f0bbde5), "<dev string:x1cb>" + str_targetname + i);

    if(!isDefined(var_6a4c362c)) {
      var_6a4c362c = [];
    } else if(!isarray(var_6a4c362c)) {
      var_6a4c362c = array(var_6a4c362c);
    }

    var_6a4c362c[var_6a4c362c.size] = var_f0bbde5;
  }

  return var_6a4c362c;
}

function function_66d020b0(var_5314bd63, nd_path_start, var_384528, str_notify, var_6c365dbf, var_12230d08, var_5817f611, var_8f1ba730 = 0, var_6e7468ee = 1, var_c3cd6081 = 1, var_1605b07a = 0, var_1f8fbe0b = 0) {
  level endon(#"end_game");
  self endoncallback(&function_79766c56, #"bled_out", #"death");
  self.var_16735873 = 1;
  self.b_ignore_fow_damage = 1;
  self notify(#"hash_217479a2ecb64b4");

  if(var_1605b07a) {
    if(is_true(self.var_b895a3ff)) {
      if(isDefined(level.var_655e32ec)) {
        self[[level.var_655e32ec]]();
      }
    }
  }

  self function_7a607f29(var_12230d08);
  self.var_f4e33249 = 1;
  self val::set(#"fasttravel", "freezecontrols", 1);
  self val::set(#"fasttravel", "show_hud", 0);

  if(isDefined(level.var_996e8a57)) {
    if(self namespace_f0b43eb5::is_active()) {
      self namespace_f0b43eb5::function_7e30f24c();
    } else if(isDefined(self.var_9e09931e) && self.var_9e09931e > 0) {
      self namespace_f0b43eb5::function_ada590f5();
    }
  }

  if(self isinvehicle() && !isDefined(self.var_e1fd941b)) {
    self unlink();
    util::wait_network_frame();
  }

  if(isDefined(var_12230d08)) {
    var_5817f611 = var_12230d08.script_string;
    self.var_5817f611 = var_5817f611;
    var_44c6df03 = var_12230d08.var_cafe149c;
  }

  if(!var_8f1ba730) {
    while(level.var_d03afa3[var_5817f611] === 1) {
      util::wait_network_frame();
    }

    level thread function_78e3c2ba(var_5817f611);
  }

  foreach(e_player in getPlayers()) {
    e_player clientfield::set_player_uimodel("WorldSpaceIndicators.bleedOutModel" + self getentitynumber() + ".hide", 1);
  }

  if(!self laststand::player_is_in_laststand() && isalive(self)) {
    str_stance = self getstance();

    if(self isstanceallowed("stand")) {
      switch (str_stance) {
        case #"crouch":
          self setstance("stand");

          if(var_c3cd6081) {
            wait 0.2;
          }

          break;
        case #"prone":
          self setstance("stand");

          if(var_c3cd6081) {
            wait 1;
          }

          break;
      }
    }
  }

  if(isDefined(var_6c365dbf)) {
    if(isarray(var_6c365dbf)) {
      self util::create_streamer_hint(var_6c365dbf[0].origin, var_6c365dbf[0].angles, 1);
    } else {
      self util::create_streamer_hint(var_6c365dbf.origin, var_6c365dbf.angles, 1);
    }
  }

  self notify(#"player_begin_fasttravel_rail", {
    #var_9fa6220c: var_12230d08
  });

  self zm_challenges::debug_print("<dev string:x1ef>");

  self zm_stats::increment_challenge_stat(#"fast_travels");

  if(!is_true(self.var_472e3448)) {
    self stopsounds();
  }

  if(!isDefined(var_12230d08) || isDefined(var_12230d08) && !is_true(var_12230d08.var_694cbc6f)) {
    self ghost();
  }

  self thread function_946fc2d6();
  self clientfield::increment("fasttravel_start_fx", 1);

  if(isDefined(var_5314bd63)) {
    self thread fasttravel_spline(var_5314bd63, nd_path_start, var_384528);
  } else if(isDefined(var_12230d08) && var_12230d08.script_noteworthy === "flinger") {
    self thread fasttravel_flinger(var_6c365dbf, var_12230d08);
  } else if(is_true(level.var_16fecec8)) {
    var_896486fb = struct::get(var_12230d08.script_string, "script_name");
    self thread function_a78584c0(var_6c365dbf, var_896486fb, var_1f8fbe0b);
  } else {
    self thread function_62686dda(var_6c365dbf);
  }

  self waittill(#"fasttravel_over");
  self.b_ignore_fow_damage = 0;
  self flag::set(#"fasttravel_done");

  if(isDefined(var_5314bd63)) {
    self clientfield::set("fasttravel_rail_fx", 0);
    self clientfield::set_to_player("player_chaos_light_rail_fx", 0);
    self clientfield::set("" + #"hash_1747eb69683ce477", 0);
    util::wait_network_frame();
    self allowcrouch(1);
    self allowprone(1);
  } else {
    self val::reset(#"fasttravel", "freezecontrols");
  }

  if(isDefined(var_44c6df03)) {
    self clientfield::increment(var_44c6df03, 1);
  } else {
    self clientfield::increment("fasttravel_end_fx", 1);
  }

  self show();

  if(isDefined(self.var_85c91ccc)) {
    level.a_b_ziplines[self.var_85c91ccc] = 0;
  }

  if(isDefined(str_notify)) {
    level notify(str_notify);
  }

  if(isDefined(var_6c365dbf)) {
    self util::clear_streamer_hint();
  }

  self.var_5817f611 = undefined;
  self notify(#"fasttravel_finished", {
    #var_9fa6220c: var_12230d08
  });

  foreach(e_player in getPlayers()) {
    e_player clientfield::set_player_uimodel("WorldSpaceIndicators.bleedOutModel" + self getentitynumber() + ".hide", 0);
  }

  if(is_true(var_6e7468ee) && isDefined(level.var_34eb792d)) {
    thread[[level.var_34eb792d]](self, var_12230d08);
  }

  self util::delay(0.3, undefined, &zm_audio::create_and_play_dialog, #"fast_travel", #"end");
  self flag::clear(#"fasttravel_done");
}

function function_78e3c2ba(var_5817f611) {
  level endon(#"end_game");
  level.var_d03afa3[var_5817f611] = 1;
  util::wait_network_frame(2);
  level.var_d03afa3[var_5817f611] = undefined;
}

function function_7a607f29(var_12230d08) {
  self.var_f22c83f5 = 1;
  self.var_e75517b1 = 1;
  self val::set(#"fasttravel", "ignoreme", 1);
  b_disable_weapons = 1;

  if(isDefined(var_12230d08) && is_true(var_12230d08.var_638d9008)) {
    b_disable_weapons = 0;
  }

  if(b_disable_weapons) {
    if(self isusingoffhand()) {
      self forceoffhandend();
    }

    self val::set(#"fasttravel", "disable_weapons", 1);
  }

  self bgb::suspend_weapon_cycling();
  self.bgb_disabled = 1;
  self util::magic_bullet_shield();
}

function function_e61d152a() {
  self.var_f22c83f5 = 0;
  self.var_e75517b1 = 0;
  self val::reset(#"fasttravel", "ignoreme");
  self val::reset(#"fasttravel", "disable_weapons");
  self val::reset(#"fasttravel", "show_hud");

  if(isDefined(level.var_996e8a57)) {
    if(self namespace_f0b43eb5::is_active()) {
      self namespace_f0b43eb5::function_b4759cf8();
    } else if(isDefined(self.var_9e09931e) && self.var_9e09931e > 0) {
      self namespace_f0b43eb5::function_d38641f1();
    }
  }

  self.bgb_disabled = 0;
  self bgb::resume_weapon_cycling();
  self util::stop_magic_bullet_shield();
}

function function_79766c56(str_notify) {
  self function_e61d152a();
  self val::reset(#"fasttravel", "freezecontrols");
  self allowcrouch(1);
  self allowprone(1);
  self.var_f4e33249 = undefined;
  self.var_16735873 = 0;
  self val::reset(#"fasttravel", "show_hud");

  if(isDefined(level.var_996e8a57)) {
    if(self namespace_f0b43eb5::is_active()) {
      self namespace_f0b43eb5::function_b4759cf8();
      return;
    }

    if(isDefined(self.var_9e09931e) && self.var_9e09931e > 0) {
      self namespace_f0b43eb5::function_d38641f1();
    }
  }
}

function fasttravel_spline(var_5314bd63, nd_path_start, var_384528) {
  self endon(#"death");

  while(true) {
    self.vh_rail = spawner::simple_spawn_single(var_5314bd63);

    if(isDefined(self.vh_rail)) {
      break;
    }

    waitframe(1);
  }

  self.vh_rail val::set("fasttravel_spline", "takedamage", 0);
  self.vh_rail val::set("fasttravel_spline", "allowdeath", 0);
  self.vh_rail setignorepauseworld(1);

  if(isDefined(level.var_a38d293a)) {
    self.vh_rail setacceleration(level.var_a38d293a);
  } else {
    self.vh_rail setacceleration(40);
  }

  if(isDefined(level.var_ce0f67cf)) {
    self.vh_rail setspeed(level.var_ce0f67cf);
  } else {
    self.vh_rail setspeed(55);
  }

  self.vh_rail setturningability(0.03);
  self.vh_rail.origin = nd_path_start.origin;
  self.vh_rail.angles = nd_path_start.angles;
  self dontinterpolate();
  self setOrigin(nd_path_start.origin);

  if(!is_true(level.var_9d19ea6d) && !is_true(level.var_7ac95f85)) {
    self setplayerangles(nd_path_start.angles);
  }

  self.vh_rail.e_parent = self;

  if(is_true(level.var_dfd49265)) {
    self playerlinktodelta(self.vh_rail, undefined, 0.5, 0, 0, 0, 0);
  } else if(is_true(level.var_9d19ea6d)) {
    self playerlinktodelta(self.vh_rail, undefined, 0.5, 180, 180, 180, 180, 1, 0);
  } else if(is_true(level.var_7ac95f85)) {
    self playerlinktodelta(self.vh_rail, undefined, 0.5, 180, 180, 20, 20);
  } else {
    self playerlinktodelta(self.vh_rail, undefined, 0.5, 30, 30, 15, 30);
  }

  self val::reset(#"fasttravel", "freezecontrols");
  self allowcrouch(0);
  self allowprone(0);
  self.vh_rail vehicle::get_on_path(nd_path_start);
  util::wait_network_frame();
  self clientfield::set("fasttravel_rail_fx", 1);
  self clientfield::set("" + #"hash_1747eb69683ce477", 1);
  self thread function_ab80021(var_384528);
}

function function_62686dda(var_6c365dbf) {
  var_a16f5b07 = self.origin;
  self playRumbleOnEntity(#"zm_fasttravel_vortex_rumble");
  wait 0.5;
  self clientfield::set_to_player("player_stargate_fx", 1);

  if(isDefined(self.var_3487fff6)) {
    self clientfield::set_to_player(self.var_3487fff6, 1);
  } else {
    self clientfield::set_to_player("fasttravel_teleport_sfx", 1);
  }

  if(isDefined(var_6c365dbf)) {
    if(isarray(var_6c365dbf)) {
      var_f0bbde5 = self function_d4fbc062(var_6c365dbf);
    } else {
      var_f0bbde5 = var_6c365dbf;
    }

    self function_2aed1d83(var_f0bbde5);
  }

  str_alias = #"zmb_fasttravel_teleport_start_npc";

  if(isDefined(self.var_1bfa91a)) {
    str_alias += self.var_1bfa91a;
  }

  playSoundAtPosition(str_alias, var_a16f5b07);
  wait 0.5;
  self clientfield::set_to_player("player_stargate_fx", 0);

  if(isDefined(self.var_3487fff6)) {
    self clientfield::set_to_player(self.var_3487fff6, 0);
  } else {
    self clientfield::set_to_player("fasttravel_teleport_sfx", 0);
  }

  str_alias = #"zmb_fasttravel_teleport_end_npc";

  if(isDefined(self.var_1bfa91a)) {
    str_alias += self.var_1bfa91a;
  }

  self playSound(str_alias);
  self notify(#"fasttravel_over");
}

function function_946fc2d6() {
  level endon(#"end_game");
  self endon(#"death");
  self waittill(#"fasttravel_over");
  a_enemies = level.ai[#"axis"];

  if(isDefined(a_enemies) && a_enemies.size) {
    a_potential_targets = array::get_all_closest(self.origin, a_enemies, undefined, undefined, 640);
    var_ecfe5e20 = array::filter(a_potential_targets, 0, &function_6c856fde);

    if(var_ecfe5e20.size > 0) {
      foreach(zombie in var_ecfe5e20) {
        if(is_true(zombie.completed_emerging_into_playable_area)) {
          zombie zombie_utility::setup_zombie_knockdown(self);
        }
      }
    }
  }
}

function function_6c856fde(e_zombie) {
  if(e_zombie.zm_ai_category === #"normal") {
    return true;
  }

  return false;
}

function function_c1f603e(var_12230d08, n_cooldown, var_8d5d092c) {
  level endon(#"end_game");
  self endon(#"death");

  if(var_8d5d092c == "no_cooldown") {
    return;
  }

  self.var_9c7b96ed[var_8d5d092c] = 1;

  if(self hasperk(#"specialty_cooldown")) {
    n_cooldown *= 0.5;
  }

  if(isDefined(var_12230d08)) {
    var_12230d08 waittilltimeout(n_cooldown, #"cancel_fasttravel_cooldown");
  } else {
    wait n_cooldown;
  }

  self.var_9c7b96ed[var_8d5d092c] = 0;
}

function function_5165d69() {
  level endon(#"end_game");

  while(true) {
    waitresult = self waittill(#"trigger");
    player = waitresult.activator;

    if(!isDefined(player)) {
      assert(0, "<dev string:x21a>");
      continue;
    }

    var_616025ba = getvehiclenode("fasttravel_dropdown_" + player.var_388ee880 + "_start", "targetname");

    if(!isDefined(var_616025ba)) {
      assert(0, "<dev string:x25d>");
      continue;
    }

    if(!isDefined(player.vh_rail)) {
      assert(0, "<dev string:x282>");
      continue;
    }

    player endon(#"death");
    player.var_3011d31c = 1;
    player notify(#"switch_rail");
    player.vh_rail vehicle::detach_path();
    player.vh_rail vehicle::get_on_path(var_616025ba);
    player clientfield::set("fasttravel_rail_fx", 2);
    player.vh_rail vehicle::go_path();
    player notify(#"fasttravel_over");
    player unlink();
    wait 0.3;

    if(isDefined(player.vh_rail)) {
      player.vh_rail delete();
    }
  }
}

function function_1ab837f6() {
  level endon(#"end_game");
  level waittill(#"all_players_spawned");
  level flag::wait_till(level.var_5bfd847e);
  level clientfield::set("fasttravel_exploder", 1);
  a_s_fasttravel_locs = struct::get_array("fasttravel_trigger", "targetname");

  foreach(s_loc in a_s_fasttravel_locs) {
    if(isDefined(s_loc.unitrigger_stub.delay)) {
      s_loc.unitrigger_stub flag::delay_set(s_loc.unitrigger_stub.delay, "delayed");
    }
  }
}

function function_ab80021(var_384528) {
  level endon(#"end_game");
  self endon(#"disconnect", #"switch_rail");
  self playrumblelooponentity(#"zm_fasttravel_vortex_rumble");

  if(isDefined(self.vh_rail)) {
    self.vh_rail vehicle::go_path();
  }

  if(isDefined(var_384528)) {
    if(isDefined(self.vh_rail)) {
      self.vh_rail.origin = var_384528.origin;
    }

    self dontinterpolate();
    self setOrigin(var_384528.origin);
    self setplayerangles(var_384528.angles);

    if(isDefined(self.vh_rail)) {
      self.vh_rail vehicle::get_on_path(var_384528);
      self.vh_rail vehicle::go_path();
    }
  }

  self stoprumble(#"zm_fasttravel_vortex_rumble");
  self notify(#"fasttravel_over");
  self unlink();
  wait 0.3;

  if(isDefined(self.vh_rail)) {
    self.vh_rail delete();
  }
}

function private function_e4af83af(s_teleport_room) {
  util::wait_network_frame();
  self.var_805b8325 = spawn("script_origin", s_teleport_room.origin);
  self.var_805b8325.angles = s_teleport_room.angles;
  e_linker = self;

  if(isDefined(self.var_e1fd941b)) {
    e_linker = self.var_e1fd941b;
  }

  e_linker linkTo(self.var_805b8325);
}

function private function_fdb3b5(var_a16f5b07, s_teleport_room, var_98b11ed9) {
  util::wait_network_frame();
  self dontinterpolate();
  self setOrigin(s_teleport_room.origin);
  self setplayerangles(s_teleport_room.angles);

  if(isDefined(self.var_3487fff6)) {
    self clientfield::set_to_player(self.var_3487fff6, 1);
  } else {
    self clientfield::set_to_player("fasttravel_teleport_sfx", 1);
  }

  str_alias = #"zmb_fasttravel_teleport_start_npc";

  if(isDefined(self.var_1bfa91a)) {
    str_alias += self.var_1bfa91a;
  }

  playSoundAtPosition(str_alias, var_a16f5b07);
  println("<dev string:x2cd>" + self getplayercamerapos());
  self childthread function_e4af83af(s_teleport_room);
  waittillframeend();
  self playrumblelooponentity(#"zm_fasttravel_vortex_rumble");
  self clientfield::set_to_player("" + #"hash_638ce9451eb0ea49", var_98b11ed9);
}

function function_a78584c0(var_6c365dbf, var_896486fb, var_1f8fbe0b = 0) {
  level endon(#"end_game");
  self endoncallback(&function_9ff6bcf6, #"death");
  var_a16f5b07 = self.origin;
  self allowcrouch(0);
  self allowprone(0);
  var_1e1e92e9 = [];

  for(i = 0; i < 4; i++) {
    str_name = "s_teleport_room_" + i + 1;
    var_1e1e92e9[i] = struct::get(str_name, "targetname");
  }

  if(!isDefined(level.var_98b11ed9)) {
    level.var_98b11ed9 = 0;
  }

  s_teleport_room = var_1e1e92e9[level.var_98b11ed9];
  level.var_98b11ed9++;
  var_98b11ed9 = level.var_98b11ed9;

  if(level.var_98b11ed9 >= var_1e1e92e9.size) {
    level.var_98b11ed9 = 0;
  }

  self childthread function_fdb3b5(var_a16f5b07, isDefined(var_896486fb) ? var_896486fb : s_teleport_room, var_98b11ed9);
  v_vortex_origin = s_teleport_room.origin + anglesToForward(s_teleport_room.angles) * 1000;
  var_291fc0f7 = struct::spawn(v_vortex_origin, s_teleport_room.angles - (0, 90, 0));
  self function_82c1415f(var_291fc0f7, var_1f8fbe0b);
  self clientfield::set_to_player("" + #"hash_638ce9451eb0ea49", 0);

  if(isDefined(self.var_805b8325)) {
    self.var_805b8325 delete();
    self.var_805b8325 = undefined;
  }

  if(isDefined(var_6c365dbf)) {
    if(isarray(var_6c365dbf)) {
      var_f0bbde5 = self function_d4fbc062(var_6c365dbf);
    } else {
      var_f0bbde5 = var_6c365dbf;
    }

    self function_2aed1d83(var_f0bbde5);
  }

  if(isDefined(self.var_3487fff6)) {
    self clientfield::set_to_player(self.var_3487fff6, 0);
  } else {
    self clientfield::set_to_player("fasttravel_teleport_sfx", 0);
  }

  str_alias = #"zmb_fasttravel_teleport_end_npc";

  if(isDefined(self.var_1bfa91a)) {
    str_alias += self.var_1bfa91a;
  }

  self playSound(#"zmb_fasttravel_teleport_end_npc");
  self allowcrouch(1);
  self allowprone(1);
  self notify(#"fasttravel_over", {
    #str_type: #"vortex"});
}

function function_9ff6bcf6(var_c34665fc) {
  if(isDefined(self) && isDefined(self.var_805b8325)) {
    self.var_805b8325 delete();
  }
}

function function_183c691b(var_1f8fbe0b = 0) {
  if(zm_utility::get_story() == 1) {
    if(var_1f8fbe0b) {
      return "p8_fxanim_zm_office_wormhole_looping_bundle";
    }

    return "p8_fxanim_zm_office_wormhole_bundle";
  }

  if(var_1f8fbe0b) {
    return "p8_fxanim_zm_zod_wormhole_looping_bundle";
  }

  return "p8_fxanim_zm_zod_wormhole_bundle";
}

function function_b6e62bc1() {
  if(isDefined(level.var_f3901984)) {
    return level.var_f3901984;
  }

  str_scene = function_183c691b();
  return scene::function_12479eba(str_scene);
}

function function_c88e13b1(duration = 1) {
  wait duration;
  level notify(#"halfway_done_with_vortex_fx");
}

function function_82c1415f(var_291fc0f7, var_1f8fbe0b = 0) {
  level endon(#"end_game");
  var_e830c896 = function_183c691b(var_1f8fbe0b);
  duration = function_b6e62bc1();
  duration /= 2;
  level thread function_c88e13b1(duration);

  if(!isDefined(level.var_f3901984)) {
    if(var_1f8fbe0b) {
      var_291fc0f7 thread scene::play(var_e830c896);
      level util::streamer_wait();
      var_291fc0f7 thread scene::stop(var_e830c896);
    } else {
      var_291fc0f7 scene::play(var_e830c896);
    }
  } else if(var_1f8fbe0b) {
    var_291fc0f7 thread scene::play(var_e830c896);
    level util::streamer_wait();
    wait level.var_f3901984;
    var_291fc0f7 thread scene::stop(var_e830c896);
  } else {
    var_291fc0f7 thread scene::play(var_e830c896);
    wait level.var_f3901984;
    var_291fc0f7 thread scene::stop(var_e830c896);
  }

  self stoprumble(#"zm_fasttravel_vortex_rumble");
  var_291fc0f7 struct::delete();
}

function function_d4fbc062(var_6a4c362c) {
  n_index = get_player_index(self);
  a_e_players = getPlayers();

  if(self function_60d91d03(var_6a4c362c[n_index], a_e_players)) {
    return var_6a4c362c[n_index];
  }

  foreach(var_f0bbde5 in var_6a4c362c) {
    if(var_f0bbde5 == var_6a4c362c[n_index]) {
      continue;
    }

    if(self function_60d91d03(var_f0bbde5, a_e_players)) {
      return var_f0bbde5;
    }
  }

  iprintln("<dev string:x2e4>");

  return var_6a4c362c[n_index];
}

function function_60d91d03(var_f0bbde5, a_e_players) {
  if(isDefined(level.var_11b26237)) {
    var_65d61e3a = level.var_11b26237 * level.var_11b26237;
  } else {
    var_65d61e3a = 1024;
  }

  b_safe = 1;
  assert(isDefined(var_f0bbde5), "<dev string:x318>");

  foreach(e_player in a_e_players) {
    if(is_true(e_player.var_16735873)) {
      continue;
    }

    if(abs(var_f0bbde5.origin[2] - e_player.origin[2]) > 60) {
      continue;
    }

    if(distance2dsquared(var_f0bbde5.origin, e_player.origin) > var_65d61e3a) {
      continue;
    }

    b_safe = 0;
    break;
  }

  return b_safe;
}

function fasttravel_flinger(var_6c365dbf, var_12230d08) {
  level endon(#"end_game");
  self endoncallback(&function_672d56c7, #"death");
  self.var_46e13a5f = util::spawn_model("tag_origin", self.origin, self.angles);
  self playerlinkTo(self.var_46e13a5f);

  if(isDefined(var_6c365dbf)) {
    if(isarray(var_6c365dbf)) {
      var_f0bbde5 = self function_d4fbc062(var_6c365dbf);
    } else {
      var_f0bbde5 = var_6c365dbf;
    }

    var_c9a46783 = var_f0bbde5;
  } else {
    var_c9a46783 = struct::get(var_12230d08.var_5d8fb38b, "targetname");
  }

  n_time = self.var_46e13a5f zm_utility::fake_physicslaunch(var_c9a46783.origin, var_12230d08.var_152a43e0);
  wait n_time;
  self notify(#"fasttravel_over");

  if(isDefined(self.var_46e13a5f)) {
    self.var_46e13a5f delete();
  }
}

function function_672d56c7() {
  if(isDefined(self.var_46e13a5f)) {
    self.var_46e13a5f delete();
  }
}

function function_dd6276f3(cmd) {
  switch (cmd) {
    case #"start_looping":
      if(!is_true(level.var_2a40310c)) {
        level.var_2a40310c = 1;
        level thread function_8d419972(0);
      }

      break;
    case #"stop_looping":
      if(is_true(level.var_2a40310c)) {
        level.var_2a40310c = 0;
      }

      break;
    case #"play_once":
      if(!is_true(level.var_2a40310c)) {
        level.var_2a40310c = 1;
        level thread function_8d419972(1);
      }

      break;
  }
}

function function_8d419972(b_play_once) {
  level endon(#"end_game");
  s_loc = struct::spawn((0, 0, 0));
  player = level.players[0];
  player endon(#"disconnect");
  var_78e5d9d1 = player.origin;
  v_start_angles = player.angles;

  while(is_true(level.var_2a40310c)) {
    player function_a78584c0(s_loc);

    if(is_true(b_play_once)) {
      level.var_2a40310c = 0;
    }
  }

  player setOrigin(var_78e5d9d1);
  player setplayerangles(v_start_angles);
}