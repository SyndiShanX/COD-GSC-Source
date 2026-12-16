/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\powerups.gsc
***************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scripted_widgets;
#using scripts\common\telemetry_utils;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace powerups;

function init_powerups(var_7e380e26624e5828, var_52d60db24fd81a96) {
  level utility::flag_set("drop_powerups");
  root = function_8ee77fc699f9d8c3();
  root.active_powerups = [];
  root.powerups = [];
  root.powerup_index = 0;
  root.var_5134fa8c12a565f4 = [];
  root.var_cdd9ffb88ab17460 = [];
  level thread function_d93b89fbd5e68ea3(var_7e380e26624e5828, var_52d60db24fd81a96);
  utility::registersharedfunc(#"powerups", #"droppowerup", &powerup_drop);
  utility::registersharedfunc(#"powerups", #"hash_aeb891e72a415957", &function_b6d20332b27fa42e);
  utility::registersharedfunc(#"powerups", #"hash_a25fdc7ee24539fb", &function_8ee77fc699f9d8c3);
  utility::registersharedfunc(#"powerups", #"hash_4ca007fc716f1af9", &function_ec104e299cd2d1);
  val::register("scorepoints_scalar", 1, 1, "$self", &function_5cb0a152ad1ff64b, "$value");
}

function private function_d93b89fbd5e68ea3(var_7e380e26624e5828, var_52d60db24fd81a96) {
  utility::flag_wait("system_preinit_complete");
  root = function_8ee77fc699f9d8c3();
  var_2cc3ba9aadfddd29 = function_7b1dd8e8c5ce76a0();

  if(!isDefined(var_2cc3ba9aadfddd29.powerup_list)) {
    return;
  }

  list_index = 0;

  foreach(var_7e690d3f5faf54cf in var_2cc3ba9aadfddd29.powerup_list) {
    if(isDefined(var_7e690d3f5faf54cf.ref) && isDefined(var_7e690d3f5faf54cf.bundle)) {
      if(!level.var_4276627efc461310) {
        if(!root.powerups[var_7e690d3f5faf54cf.ref]) {
          var_43167bfe595831d4 = 0;

          foreach(var_7875d0043fbb8d7a in root.var_a6a5825829772acb) {
            if(var_7e690d3f5faf54cf.ref == var_7875d0043fbb8d7a.str_powerup) {
              var_43167bfe595831d4 = 1;
              break;
            }
          }

          if(!var_43167bfe595831d4) {
            continue;
          }
        }
      }

      var_7e6429656ae89659 = getscriptbundle("powerup:" + var_7e690d3f5faf54cf.bundle);
      root.powerups[var_7e690d3f5faf54cf.ref] = var_7e6429656ae89659;
      root.var_5134fa8c12a565f4[var_7e690d3f5faf54cf.ref] = list_index;

      if(var_7e690d3f5faf54cf.var_7c2ee7d43eb79692) {
        root.var_cdd9ffb88ab17460[root.var_cdd9ffb88ab17460.size] = var_7e690d3f5faf54cf.ref;
      }

      if(var_7e6429656ae89659.var_fbd1d40e26e75047) {
        level._effect["powerup_grabbed" + "_override_" + var_7e690d3f5faf54cf.ref] = loadfxasset(var_7e6429656ae89659.var_fbd1d40e26e75047);
      }

      if(var_7e6429656ae89659.vfxidle) {
        level._effect["powerup_on" + "_override_" + var_7e690d3f5faf54cf.ref] = loadfxasset(var_7e6429656ae89659.vfxidle);
      }

      if(var_7e6429656ae89659.var_47d6c10b5d99024c) {
        level._effect["powerup_intro" + "_override_" + var_7e690d3f5faf54cf.ref] = loadfxasset(var_7e6429656ae89659.var_47d6c10b5d99024c);
      }
    }

    list_index++;
  }

  root.var_cdd9ffb88ab17460 = arrayrandomize(root.var_cdd9ffb88ab17460);
  function_b866c9218ee4cb7("unique_powerup_enable", var_2cc3ba9aadfddd29.var_8541fbf4ae54527c);
  function_b866c9218ee4cb7("drop_event_incremental_number_per_player", var_2cc3ba9aadfddd29.drop_event_incremental_number_per_player);

  if(isarray(var_2cc3ba9aadfddd29.var_a2b75e993aeb848b)) {
    drop_event_ranges = [];

    foreach(range in var_2cc3ba9aadfddd29.var_a2b75e993aeb848b) {
      range_struct = spawnStruct();
      range_struct.n_players = range.player_number;
      range_struct.n_min = range.min;
      range_struct.n_max = range.max;
      range_struct.var_45162660329a9117 = range.var_65560c13c2545f58;
      range_struct.str_label = range.category_label;
      drop_event_ranges[drop_event_ranges.size] = range_struct;
    }

    function_b866c9218ee4cb7("drop_event_ranges", drop_event_ranges);
  }

  function_b866c9218ee4cb7("drop_height_offset", var_2cc3ba9aadfddd29.drop_height_offset ?? 0);
  function_b866c9218ee4cb7("model_drop_delay_max", var_2cc3ba9aadfddd29.model_drop_delay_max ?? 0);
  function_b866c9218ee4cb7("model_drop_delay_min", var_2cc3ba9aadfddd29.model_drop_delay_min ?? 0);
  function_b866c9218ee4cb7("model_drop_delay_distance_outer", var_2cc3ba9aadfddd29.model_drop_delay_distance_outer ?? 0);
  function_b866c9218ee4cb7("model_drop_delay_distance_inner", var_2cc3ba9aadfddd29.model_drop_delay_distance_inner ?? 0);
  function_b866c9218ee4cb7("intro_vfx_label", var_2cc3ba9aadfddd29.intro_vfx_label);
  function_b866c9218ee4cb7("intro_vfx_duration", var_2cc3ba9aadfddd29.intro_vfx_duration);
  function_b866c9218ee4cb7("idle_vfx_label", var_2cc3ba9aadfddd29.idle_vfx_label);
  function_b866c9218ee4cb7("grabbed_vfx_label", var_2cc3ba9aadfddd29.grabbed_vfx_label);
  function_b866c9218ee4cb7("grabbed_vfx_duration", var_2cc3ba9aadfddd29.grabbed_vfx_duration);
  root.show_splash = getdvarint(@ "hash_c33094fc634b0af", var_2cc3ba9aadfddd29.showsplash) == 1;
  var_42efb9f71e125a92 = function_b866c9218ee4cb7("powerup_ammo_spacing_min", int(var_2cc3ba9aadfddd29.ammo_spacing_min ?? 0));
  var_42ccc3f71dec28d8 = function_b866c9218ee4cb7("powerup_ammo_spacing_max", int(var_2cc3ba9aadfddd29.ammo_spacing_max ?? 0));

  if(var_42ccc3f71dec28d8 != 0 || var_42efb9f71e125a92 != 0) {
    if(var_42ccc3f71dec28d8 > var_42efb9f71e125a92) {
      root.var_e976cc211ff8126 = function_c22fadb914bc23e8(var_42efb9f71e125a92, var_42ccc3f71dec28d8);
    } else {
      assertmsg("<dev string:x24>" + root.var_169c06f1fc1a8e07);
    }
  }

  if(isarray(root.var_a6a5825829772acb)) {
    foreach(struct in root.var_a6a5825829772acb) {
      _register(struct.str_powerup, struct.func_grab_powerup, struct.func_should_drop_with_regular_powerups, struct.var_73b0c01f8e3a1d0e);
    }

    root.var_a6a5825829772acb = undefined;
  }

  if(isDefined(var_52d60db24fd81a96)) {
    level[[var_52d60db24fd81a96]]();
  }

  level callback::add(var_7e380e26624e5828, &function_7deddab7c77d78af);
  function_2178610fb2f11836(var_2cc3ba9aadfddd29.var_c3b00301afe5cb49, var_2cc3ba9aadfddd29.var_eddc3b66598afe6e);
  level utility::flag_set("init_powerups_complete");
}

function private function_2178610fb2f11836(widget, var_59e2ff60bf69c885 = 0) {
  if(getdvarint(@ "hash_e6afce2cf5cf7515", 0) != 0) {
    return;
  }

  level utility::flag_wait("scripted_widgets_initialized");

  if(isDefined(widget)) {
    level.var_33a08f6a2f94c379 = spawnStruct();
    level.var_33a08f6a2f94c379.container_widget = widget;
    level.var_33a08f6a2f94c379.var_59e2ff60bf69c885 = var_59e2ff60bf69c885;
    level.var_33a08f6a2f94c379.var_7d3ee4c53d0b8b0b = scripted_widgets::function_d0e2238a41650c33(widget, "powerup_timer", "default");
    level.var_33a08f6a2f94c379.omnvars = [];
    var_5f18eb167d8ddc0b = scripted_widgets::function_73c35dc22a35edd7(widget, "powerup_timer", "default");

    foreach(ref, omnvar_data in var_5f18eb167d8ddc0b) {
      level.var_33a08f6a2f94c379.omnvars[ref] = omnvar_data;
    }
  }
}

function private function_e5dcea2a52856a7d(ref, widget_type) {
  if(!isDefined(self.var_33a08f6a2f94c379)) {
    self.var_33a08f6a2f94c379 = {};
  }

  if(!isDefined(self.var_33a08f6a2f94c379.available_indices)) {
    self.var_33a08f6a2f94c379.available_indices = [];

    for(i = 0; i < level.var_33a08f6a2f94c379.var_7d3ee4c53d0b8b0b; i++) {
      self.var_33a08f6a2f94c379.available_indices[i] = i + 1;
    }
  }

  assert(self.var_33a08f6a2f94c379.available_indices.size);

  if(!isDefined(self.var_33a08f6a2f94c379.active_refs)) {
    self.var_33a08f6a2f94c379.active_refs = [];
  }

  if(self.var_33a08f6a2f94c379.available_indices.size > 0) {
    assert(!isDefined(self.var_33a08f6a2f94c379.active_refs[ref]));
    self.var_33a08f6a2f94c379.active_refs[ref] = {};
    self.var_33a08f6a2f94c379.active_refs[ref].index = self.var_33a08f6a2f94c379.available_indices[0];
    self.var_33a08f6a2f94c379.active_refs[ref].widget_type = widget_type;
    self.var_33a08f6a2f94c379.available_indices[0] = undefined;
    function_cdc669dbc8ea2101(self.var_33a08f6a2f94c379.available_indices);
    function_40b07dc3ae3520f1(self.var_33a08f6a2f94c379.active_refs[ref].index);
  }
}

function private function_75dcb7086d508346(ref) {
  if(isDefined(self.var_33a08f6a2f94c379.active_refs[ref])) {
    index = self.var_33a08f6a2f94c379.active_refs[ref].index;
    self.var_33a08f6a2f94c379.available_indices[self.var_33a08f6a2f94c379.available_indices.size] = index;
    self.var_33a08f6a2f94c379.active_refs[ref] = undefined;
    return index;
  }
}

function private function_19d4f402e75718b9(ref, omnvar_ref, value) {
  omnvar_data = level.var_33a08f6a2f94c379.omnvars[omnvar_ref];
  self setclientomnvar(omnvar_data.name + "_" + self.var_33a08f6a2f94c379.active_refs[ref].index, value);
}

function private function_e8317f75910ea265(ref, omnvar_ref) {
  omnvar_data = level.var_33a08f6a2f94c379.omnvars[omnvar_ref];
  return self getclientomnvar(omnvar_data.name + "_" + self.var_33a08f6a2f94c379.active_refs[ref].index);
}

function private function_f7c7363346559438(ref, omnvar_ref) {
  omnvar_data = level.var_33a08f6a2f94c379.omnvars[omnvar_ref];
  self setclientomnvar(omnvar_data.name + "_" + self.var_33a08f6a2f94c379.active_refs[ref].index, omnvar_data.default_value);
}

function private function_40b07dc3ae3520f1(index) {
  foreach(omnvar_data in level.var_33a08f6a2f94c379.omnvars) {
    self setclientomnvar(omnvar_data.name + "_" + index, omnvar_data.default_value);
  }
}

function function_3256f3fe5ec58fa7(ref) {
  return isDefined(ref) && isDefined(self.var_33a08f6a2f94c379.active_refs[ref]);
}

function function_7b172522096ca688(ref, bundle_index, time, widget_type = "default") {
  widget_index = scripted_widgets::function_9645e4a362be7ddf(level.var_33a08f6a2f94c379.container_widget, "powerup_timer", widget_type);

  if(!(isDefined(ref) && isDefined(bundle_index) && isDefined(time) && isDefined(widget_index))) {
    assertmsg("<dev string:x57>" + level.var_33a08f6a2f94c379.container_widget + "<dev string:x101>" + widget_type + "<dev string:x107>");
  }

  time = function_6e23b8d822e83d13(time);

  if(function_3256f3fe5ec58fa7(ref)) {
    function_69ed04128798825d(ref, time);
    return;
  }

  self endon(#"death_or_disconnect");
  level utility::flag_wait("init_powerups_complete");

  if(!scripted_widgets::is_active("powerup_timers")) {
    poweruplist = function_7b1dd8e8c5ce76a0();

    if(isDefined(poweruplist.var_3842b59bcd04fedb)) {
      self setclientomnvar("powerup_list_alignment", int(poweruplist.var_3842b59bcd04fedb));
    }

    scripted_widgets::create("powerup_timers", level.var_33a08f6a2f94c379.container_widget, {
      #var_59e2ff60bf69c885: level.var_33a08f6a2f94c379.var_59e2ff60bf69c885
    });
    anchorhorz = scripted_widgets::function_7a574ded475049b4(poweruplist.var_dff32fb4d0af5fdd);
    var_cc08fb82477fa218 = scripted_widgets::function_6c8fe12ce87722d6(poweruplist.var_284a12a8bbf4a3);
    anchorx = poweruplist.var_b7820cdcd7846b78 ?? 0;
    anchory = poweruplist.var_b7820ddcd7846dab ?? 0;
    scripted_widgets::set_position("powerup_timers", anchorx, anchory, anchorhorz, var_cc08fb82477fa218);
  }

  function_e5dcea2a52856a7d(ref, scripted_widgets::function_5391ec4fe37ab5fb(level.var_33a08f6a2f94c379.container_widget, "powerup_timer", widget_type));
  function_19d4f402e75718b9(ref, #"widget_type_index", widget_index);
  function_19d4f402e75718b9(ref, #"bundle_index", bundle_index);
  function_19d4f402e75718b9(ref, #"time", int(time));
}

function function_e9316ecd77ceb343(ref) {
  if(!isDefined(level.var_33a08f6a2f94c379) || !function_3256f3fe5ec58fa7(ref)) {
    return;
  }

  self.var_33a08f6a2f94c379.active_refs[ref].var_ea39dccd6be02fad = undefined;
  self.var_33a08f6a2f94c379.active_refs[ref].lifetime = undefined;
  function_19d4f402e75718b9(ref, #"widget_type_index", 0);
  function_75dcb7086d508346(ref);

  if(self.var_33a08f6a2f94c379.active_refs.size == 0) {
    scripted_widgets::destroy("powerup_timers");
  }
}

function private function_6e23b8d822e83d13(time) {
  if(time == -1) {
    time = 0;
  }

  return time;
}

function function_69ed04128798825d(ref, time) {
  if(!function_3256f3fe5ec58fa7(ref)) {
    return;
  }

  self endon(#"death_or_disconnect");
  level utility::flag_wait("init_powerups_complete");
  time = function_6e23b8d822e83d13(time);

  if(self.var_33a08f6a2f94c379.active_refs[ref].var_ea39dccd6be02fad) {
    var_dd9a26086a9975e0 = self.var_33a08f6a2f94c379.active_refs[ref].lifetime - (gettime() - self.var_33a08f6a2f94c379.active_refs[ref].var_ea39dccd6be02fad) * 0.001;
  }

  prev_time = var_dd9a26086a9975e0 ?? function_e8317f75910ea265(ref, #"time");

  if(prev_time > time) {
    return;
  }

  time = int(time);
  function_19d4f402e75718b9(ref, #"time", time);

  if(time == prev_time) {
    function_19d4f402e75718b9(ref, #"reset", !function_e8317f75910ea265(ref, #"reset"));
  }
}

function function_658b388b426b5b21(ref, state) {
  if(!function_3256f3fe5ec58fa7(ref)) {
    return;
  }

  self endon(#"death_or_disconnect");
  level utility::flag_wait("init_powerups_complete");
  omnvar_data = level.var_33a08f6a2f94c379.omnvars[#"state"];
  scripted_widgets::set_state(self.var_33a08f6a2f94c379.active_refs[ref].widget_type, state, omnvar_data.name + "_" + self.var_33a08f6a2f94c379.active_refs[ref].index);
}

function function_4fe1a07e88475888(event) {
  level callback::add(event, &function_7deddab7c77d78af);
}

function function_7b1dd8e8c5ce76a0() {
  root = function_8ee77fc699f9d8c3();

  if(!isDefined(root.var_bc5a63dac07aab6d)) {
    if(isDefined(level.var_e8f32c6b86d70c9b)) {
      var_e8f32c6b86d70c9b = "poweruplist:" + level.var_e8f32c6b86d70c9b;
      root.var_169c06f1fc1a8e07 = level.var_e8f32c6b86d70c9b;
    } else {
      var_e8f32c6b86d70c9b = undefined;
      var_cd16a2e74383ea61 = getactivemapinfobundle();

      if(var_cd16a2e74383ea61.var_cd51ef46319a3cd9.size > 0) {
        foreach(var_d133ebf480fb7306 in var_cd16a2e74383ea61.var_cd51ef46319a3cd9) {
          if(isDefined(var_d133ebf480fb7306.var_ba79544e38e6026) && var_d133ebf480fb7306.gametype == getxhash(level.gametype)) {
            var_e8f32c6b86d70c9b = "poweruplist:" + var_d133ebf480fb7306.var_ba79544e38e6026;
            root.var_169c06f1fc1a8e07 = var_d133ebf480fb7306.var_ba79544e38e6026;
            break;
          }
        }
      }

      if(!isDefined(var_e8f32c6b86d70c9b) && isDefined(var_cd16a2e74383ea61.var_cd51ef46319a3cd9) && var_cd16a2e74383ea61.var_cd51ef46319a3cd9.size > 0) {
        foreach(var_d133ebf480fb7306 in var_cd16a2e74383ea61.var_cd51ef46319a3cd9) {
          if(isDefined(var_d133ebf480fb7306.var_ba79544e38e6026) && !isDefined(var_d133ebf480fb7306.gametype)) {
            var_e8f32c6b86d70c9b = "poweruplist:" + var_d133ebf480fb7306.var_ba79544e38e6026;
            root.var_169c06f1fc1a8e07 = var_d133ebf480fb7306.var_ba79544e38e6026;
            break;
          }
        }
      }

      if(!isDefined(var_e8f32c6b86d70c9b) && isDefined(level.gametypebundle.powerup_list)) {
        var_e8f32c6b86d70c9b = "poweruplist:" + level.gametypebundle.powerup_list;
        root.var_169c06f1fc1a8e07 = level.gametypebundle.powerup_list;
      } else if(!isDefined(var_e8f32c6b86d70c9b) && isDefined(level.gamemodebundle.powerup_list)) {
        var_e8f32c6b86d70c9b = "poweruplist:" + level.gamemodebundle.powerup_list;
        root.var_169c06f1fc1a8e07 = level.gamemodebundle.powerup_list;
      }

      assert(isDefined(var_e8f32c6b86d70c9b), "<dev string:x109>");
    }

    root.var_bc5a63dac07aab6d = getscriptbundle(var_e8f32c6b86d70c9b);
  }

  return root.var_bc5a63dac07aab6d;
}

function register_powerup(str_powerup, func_grab_powerup, func_should_drop_with_regular_powerups, var_73b0c01f8e3a1d0e) {
  root = function_8ee77fc699f9d8c3();

  if(isarray(root.powerups) && root.powerups.size > 0) {
    _register(str_powerup, func_grab_powerup, func_should_drop_with_regular_powerups, var_73b0c01f8e3a1d0e);
    return;
  }

  function_c149fab9d6702af(str_powerup, func_grab_powerup, func_should_drop_with_regular_powerups, var_73b0c01f8e3a1d0e);
}

function _register(str_powerup, func_grab_powerup, func_should_drop_with_regular_powerups, var_73b0c01f8e3a1d0e) {
  root = function_8ee77fc699f9d8c3();

  if(isDefined(root.powerups[str_powerup])) {
    root.powerups[str_powerup].func_grab_powerup = func_grab_powerup;
    root.powerups[str_powerup].func_should_drop_with_regular_powerups = func_should_drop_with_regular_powerups ?? &func_should_always_drop;
    root.powerups[str_powerup].var_73b0c01f8e3a1d0e = var_73b0c01f8e3a1d0e;

    function_654d981230f75708(str_powerup);
  }
}

function function_c149fab9d6702af(str_powerup, func_grab_powerup, func_should_drop_with_regular_powerups, var_73b0c01f8e3a1d0e) {
  root = function_8ee77fc699f9d8c3();

  if(!isarray(root.var_a6a5825829772acb)) {
    root.var_a6a5825829772acb = [];
  }

  struct = spawnStruct();
  struct.str_powerup = str_powerup;
  struct.func_grab_powerup = func_grab_powerup;
  struct.func_should_drop_with_regular_powerups = func_should_drop_with_regular_powerups;
  struct.var_73b0c01f8e3a1d0e = var_73b0c01f8e3a1d0e;
  root.var_a6a5825829772acb[root.var_a6a5825829772acb.size] = struct;
}

function function_6e35a3de4867269a(str_powerup) {
  root = function_8ee77fc699f9d8c3();
  return isDefined(root.powerups[str_powerup]);
}

function function_66b5c6704004966d(str_powerup) {
  var_25010e5fd8bea6b9 = function_7b1dd8e8c5ce76a0();

  foreach(var_3621b6ad3fb45884 in var_25010e5fd8bea6b9.powerup_list) {
    if(var_3621b6ad3fb45884.ref == str_powerup && isDefined(var_3621b6ad3fb45884.bundle)) {
      return true;
    }
  }

  return false;
}

function powerup_activate(str_powerup, ent_powerup) {
  assert(isPlayer(self));
  player = self;

  if(function_c6d79568fefa1f13("unique_powerup_enable")) {
    player notify(#"hash_9b99a0f78b78d7dd");
  }

  var_7e6429656ae89659 = function_f8915bbacc690486(str_powerup);

  if(isDefined(var_7e6429656ae89659.func_grab_powerup)) {
    player thread[[var_7e6429656ae89659.func_grab_powerup]](str_powerup, ent_powerup);
  }

  params = spawnStruct();
  params.str_powerup = str_powerup;
  params.powerup_source = ent_powerup.var_ab9d16e865163dda;
  callback::callback("on_powerup_pickup", params);
}

function function_7556927e1bf9f775(str_powerup) {
  return istrue(function_f8915bbacc690486(str_powerup).var_fbe5a107e20cde51);
}

function function_b1314e1e06eb5bb0(str_powerup) {
  return !function_7556927e1bf9f775(str_powerup) && function_f8915bbacc690486(str_powerup).var_742e5fbc6914069a;
}

function function_184b29863b8ce0ca(str_powerup) {
  return !function_7556927e1bf9f775(str_powerup) && function_f8915bbacc690486(str_powerup).var_21670617d54b71ca;
}

function function_7dc56e4550f62595(str_powerup) {
  affected_radius = function_f8915bbacc690486(str_powerup).var_3156c7c5a2f90f39;

  if(isfloat(affected_radius)) {
    return affected_radius;
  }

  return 0;
}

function function_f8915bbacc690486(str_powerup) {
  return function_8ee77fc699f9d8c3().powerups[str_powerup];
}

function function_d9e236f6cd5a99a4(str_powerup, powerup_origin) {
  root = function_8ee77fc699f9d8c3();
  a_players = [];

  if(function_7556927e1bf9f775(str_powerup)) {
    a_players[a_players.size] = self;
  } else if(function_b1314e1e06eb5bb0(str_powerup)) {
    a_players = level.players;
  } else if(function_184b29863b8ce0ca(str_powerup)) {
    str_team = self.team;

    foreach(player in level.players) {
      if(player.team != str_team) {
        a_players[a_players.size] = player;
      }
    }
  } else if(isDefined(root.var_7e48fc8856716bef)) {
    a_players = self[[root.var_7e48fc8856716bef]]();
  } else {
    foreach(player in level.players) {
      if(isPlayer(player) && self.team == player.team) {
        a_players[a_players.size] = player;
      }
    }
  }

  final_players = [];
  var_a4b651af7fa394e9 = function_7dc56e4550f62595(str_powerup);

  if(isDefined(powerup_origin) && var_a4b651af7fa394e9 > 0) {
    foreach(player in a_players) {
      if(player.var_d8b6478c60035b21) {
        continue;
      }

      if(distancesquared(player.origin, powerup_origin) <= squared(var_a4b651af7fa394e9)) {
        final_players[final_players.size] = player;
      }
    }
  } else {
    foreach(player in a_players) {
      if(player.var_d8b6478c60035b21) {
        continue;
      }

      final_players = arraycombineunique(final_players, [player]);
    }
  }

  return final_players;
}

function function_8486470274460fb5(str_powerup, v_spawn_pos, v_spawn_angles) {
  level endon(#"game_ended");
  e_powerup = powerup_drop(str_powerup, v_spawn_pos, -1, 0);

  if(isDefined(e_powerup)) {
    e_powerup.angles = v_spawn_angles;
    e_powerup.mesh_mdl.angles = v_spawn_angles;
    e_powerup setModel("jup_zm_powerup_vfx");
    contents = trace::create_contents(0, 1, 0, 0, 0, 1, 1, 0, 0);
    v_up = anglestoup(e_powerup.angles);
    caststart = e_powerup.origin + v_up * 32;
    castend = caststart + v_up * -100;
    traceresult = trace::ray_trace(caststart, castend, [], contents);

    if(isDefined(traceresult["entity"])) {
      e_powerup linkTo(traceresult["entity"]);
      e_powerup.mesh_mdl linkTo(traceresult["entity"]);
    }
  }
}

function function_7275e99e3c9ca9a2(str_powerup, origin, var_ab9d16e865163dda) {
  if(!isDefined(origin)) {
    assertmsg("<dev string:x192>");
    return;
  }

  offset = (0, 0, function_c6d79568fefa1f13("drop_height_offset"));
  level thread powerup_drop(str_powerup, origin + offset, undefined, undefined, var_ab9d16e865163dda);
}

function powerup_drop(str_powerup, v_spawn_pos, var_9ca572907ff7e08f, var_89d2b9d7158903db, var_ab9d16e865163dda, var_55c58166e3028a7f = 0) {
  self endon(#"powerup_grabbed");
  self endon(#"death");
  root = function_8ee77fc699f9d8c3();
  var_7e6429656ae89659 = function_f8915bbacc690486(str_powerup);
  e_powerup = spawn("script_model", v_spawn_pos);
  e_powerup setModel("tag_origin");

  if(var_55c58166e3028a7f) {
    e_powerup forcenetfieldhighlod(1);
  }

  e_powerup.str_powerup = str_powerup;
  e_powerup function_a512b8c30608ff6(var_7e6429656ae89659.model, 1);
  e_powerup.var_ab9d16e865163dda = var_ab9d16e865163dda ?? "drop";
  function_5aeaf3be3b4690d0(str_powerup);
  offset = (0, 0, function_c6d79568fefa1f13("drop_height_offset"));
  groundent = e_powerup function_17e282bc65b0a5bc(offset);
  e_powerup thread powerup_wobble(e_powerup.mesh_mdl, groundent);
  e_powerup thread powerup_timeout(var_9ca572907ff7e08f);
  e_powerup thread powerup_wait_for_pickup(var_89d2b9d7158903db);
  root.active_powerups[root.active_powerups.size] = e_powerup;
  level notify(#"powerup_dropped", e_powerup);

  if(isDefined(root.dropped_callbacks)) {
    foreach(dc in root.dropped_callbacks) {
      level[[dc]](e_powerup);
    }
  }

  return e_powerup;
}

function function_17e282bc65b0a5bc(offset = (0, 0, 0)) {
  movingplatforminfo = utility::function_7c45b71b8e0d3cff();

  if(isDefined(movingplatforminfo.groundent) && isDefined(movingplatforminfo.localorigin) && isDefined(movingplatforminfo.localangles)) {
    if(movingplatforminfo.groundent.classname == "grenade" || movingplatforminfo.groundent.var_c256a5dce9297dce) {
      return;
    }

    if(isDefined(self.linkedparent)) {
      self.linkedparent linkTo(movingplatforminfo.groundent, "", movingplatforminfo.localorigin, movingplatforminfo.localangles);
    } else {
      self linkTo(movingplatforminfo.groundent, "", movingplatforminfo.localorigin + offset, movingplatforminfo.localangles);
    }

    return movingplatforminfo.groundent;
  }
}

function function_ec104e299cd2d1(func_callback) {
  root = function_8ee77fc699f9d8c3();

  if(!isDefined(root.dropped_callbacks)) {
    root.dropped_callbacks = [];
  }

  root.dropped_callbacks[root.dropped_callbacks.size] = func_callback;
}

function function_5aeaf3be3b4690d0(str_powerup) {
  root = function_8ee77fc699f9d8c3();

  if(isDefined(root.var_e976cc211ff8126)) {
    if(str_powerup == "full_ammo") {
      root.var_e976cc211ff8126 = function_c22fadb914bc23e8(function_c6d79568fefa1f13("powerup_ammo_spacing_min"), function_c6d79568fefa1f13("powerup_ammo_spacing_max"));
      return;
    }

    if(root.var_e976cc211ff8126 > 0) {
      root.var_e976cc211ff8126--;
    }
  }
}

function powerup_wobble(ent_model, groundent) {
  self endon(#"powerup_grabbed");
  self endon(#"powerup_timedout");
  self endon(#"death");
  powerup_info = function_f8915bbacc690486(self.str_powerup);

  if(powerup_info.var_a41bf6dd0fc206a0) {
    return;
  }

  var_f2c2b62e88c590f3 = 40;
  var_4af99d6e3118a32 = 45;
  current_yaw = ent_model.angles[1];

  while(isDefined(ent_model)) {
    waittime = randomfloatrange(4, 5);
    yaw_delta = clamp(randomint(360), 60, 300);
    current_yaw = angleclamp(current_yaw + yaw_delta);
    new_angles = (var_f2c2b62e88c590f3 * -1 + randomint(var_f2c2b62e88c590f3 * 2), current_yaw, var_4af99d6e3118a32 * -1 + randomint(var_4af99d6e3118a32 * 2));
    ent_model function_df5739f0bfd07279(new_angles, waittime, waittime * 0.5, waittime * 0.5);
    wait waittime - 0.1;
  }
}

function powerup_timeout(n_lifetime) {
  if(n_lifetime < 0) {
    return;
  }

  powerup_info = function_f8915bbacc690486(self.str_powerup);

  if(!isDefined(n_lifetime)) {
    n_lifetime = powerup_info.var_60abd2a73af466c4;
  }

  self endon(#"powerup_grabbed");
  self endon(#"death");
  self endon(#"powerup_reset");
  blinktime = 10;
  var_df9bc210fd86790 = max(0, n_lifetime - blinktime);
  wait var_df9bc210fd86790;
  hide_and_show(&powerup_hide, &powerup_show);
  self notify(#"powerup_timedout");

  if(self.mesh_mdl isscriptable() && self.mesh_mdl getscriptablehaspart("sound")) {
    self.mesh_mdl setscriptablepartstate("sound", "timed_out");
  }

  thread function_a87b25471c92808d();
}

function powerup_hide() {
  if(isDefined(self)) {
    self hide();
  }

  if(isDefined(self.mesh_mdl)) {
    if(self.mesh_mdl isscriptable() && self.mesh_mdl getscriptablehaspart("blink")) {
      self.mesh_mdl setscriptablepartstate("blink", "blink_hide");
      return;
    }

    if(self.mesh_mdl isscriptable() && self.mesh_mdl getscriptablehaspart("idle")) {
      self.mesh_mdl setscriptablepartstate("idle", "hide");
      return;
    }

    self.mesh_mdl hide();
  }
}

function powerup_show(var_34a7221848717a01) {
  if(isDefined(self)) {
    self show();
  }

  if(isDefined(self.mesh_mdl)) {
    if(self.mesh_mdl isscriptable() && self.mesh_mdl getscriptablehaspart("blink")) {
      if(var_34a7221848717a01) {
        self.mesh_mdl setscriptablepartstate("blink", "blink_show");
      } else {
        self.mesh_mdl setscriptablepartstate("blink", "blink_show_with_audio");
      }

      return;
    }

    if(self.mesh_mdl isscriptable() && self.mesh_mdl getscriptablehaspart("idle")) {
      self.mesh_mdl setscriptablepartstate("idle", "show");
      return;
    }

    self.mesh_mdl show();
  }
}

function hide_and_show(hide_func, show_func) {
  self endon(#"death");
  var_34a7221848717a01 = 0;

  for(i = 0; i < 40; i++) {
    if(i % 2) {
      self[[show_func]](var_34a7221848717a01);
    } else {
      self[[hide_func]]();
    }

    if(i < 16) {
      wait 0.5;
      continue;
    }

    if(i < 24) {
      var_34a7221848717a01 = 1;
      wait 0.25;
      continue;
    }

    var_34a7221848717a01 = 1;
    wait 0.1;
  }
}

function powerup_delete() {
  if(isDefined(self.e_trigger)) {
    self.e_trigger delete();
  }

  if(isDefined(self.mesh_mdl)) {
    self.mesh_mdl delete();
  }

  root = function_8ee77fc699f9d8c3();

  if(isDefined(self)) {
    root.active_powerups = arrayremove(root.active_powerups, self);
    self delete();
  }
}

function powerup_wait_for_pickup(var_89d2b9d7158903db) {
  self endon(#"death");
  root = function_8ee77fc699f9d8c3();
  var_7e6429656ae89659 = function_f8915bbacc690486(self.str_powerup);
  offset = (0, 0, function_c6d79568fefa1f13("drop_height_offset"));
  origin = self.origin - offset;
  n_trigger_radius = var_89d2b9d7158903db ?? 32;
  adjust_origin = isDefined(var_89d2b9d7158903db) ? self.origin : origin;
  self.e_trigger = spawn("trigger_radius", adjust_origin, 0, n_trigger_radius, 72);
  self.e_trigger enablelinkTo();
  self.e_trigger linkTo(self);

  while(true) {
    self.e_trigger waittill(#"trigger", ent);
    player = ent;

    if(isDefined(root.var_d3bf519d8023999a)) {
      player = ent[[root.var_d3bf519d8023999a]]();
    }

    if(isPlayer(player) && isDefined(level.var_56f90d470cc6babe) && [[level.var_56f90d470cc6babe]](player, var_7e6429656ae89659)) {
      continue;
    }

    if(isPlayer(player) && isDefined(level.var_49f88fccd9b10cde) && [[level.var_49f88fccd9b10cde]](player)) {
      player.var_e1e23a6d9f1887af = 1;
    }

    if(!var_7e6429656ae89659.var_a5947be6c50a6f68 && !isPlayer(player)) {
      continue;
    }

    if(!var_7e6429656ae89659.powerupcanpickupinlaststand && player.inlaststand) {
      continue;
    }

    if(isDefined(self.mesh_mdl)) {
      if(self.mesh_mdl isscriptable() && self.mesh_mdl getscriptablehaspart("sound")) {
        self.mesh_mdl setscriptablepartstate("sound", "pickup");
      }
    }

    var_6216e1417cfb194 = player function_d9e236f6cd5a99a4(self.str_powerup, self.origin);

    foreach(player_sound in var_6216e1417cfb194) {
      if(self.str_powerup == "nuke") {
        continue;
      }

      if(isDefined(var_7e6429656ae89659.var_4dc52de6cf27a39b)) {
        sound_event = var_7e6429656ae89659.var_4dc52de6cf27a39b;
      } else {
        sound_event = "sndevent_powerup_" + self.str_powerup;
      }

      if(isDefined(sound_event)) {
        player_sound playsoundevent(sound_event, player_sound);
        telemetry_utils::function_af2d366f9522f76f("callback_operator_vo", {
          #target: undefined, #speaker: player_sound, #sound_event: sound_event, #sound_type: undefined, #script_func_name: "powerup_wait_for_pickup"});
        continue;
      }

      assertmsg("<dev string:x1b6>" + self.str_powerup + "<dev string:x1d6>");
    }

    if(isDefined(var_7e6429656ae89659.var_45d15f3dfa9e51c3) && !player.var_e1e23a6d9f1887af) {
      if(var_7e6429656ae89659.var_2e24077939ab6ed9) {
        a_players = level.players;
      } else {
        a_players = player function_d9e236f6cd5a99a4(self.str_powerup, self.origin);
      }

      a_players = function_abf7ccf3c1367bcc(a_players, self.str_powerup);

      if(isDefined(level.var_15b710391cd54936)) {
        self thread[[level.var_15b710391cd54936]](a_players, var_7e6429656ae89659.var_45d15f3dfa9e51c3);
      } else {
        foreach(player_sound in a_players) {
          if(isPlayer(player_sound)) {
            player_sound namespace_9d8e359c3b1041e5::playsoundtoplayersharedfunc(var_7e6429656ae89659.var_45d15f3dfa9e51c3, player_sound);
          }
        }
      }
    }

    if(isDefined(player.name)) {
      iprintlnbold(self.str_powerup + "<dev string:x20e>" + player.name);
    }

    level callback::callback(#"player_powerup", {
      #player: player, #powerup: self
    });
    player powerup_activate(self.str_powerup, self);
    player namespace_9d8e359c3b1041e5::dopowerupscoreeventsharedfunc();
    self notify(#"powerup_grabbed", player);
    thread function_a87b25471c92808d(1);
    return;
  }
}

function function_abf7ccf3c1367bcc(a_players, str_powerup) {
  var_f43eb6e734c44585 = a_players;

  if(str_powerup == "nuke") {
    foreach(player in a_players) {
      if(!player val::get("enable_nuke_flash_and_sound")) {
        var_f43eb6e734c44585 = arrayremove(var_f43eb6e734c44585, player);
      }
    }
  }

  return var_f43eb6e734c44585;
}

function get_next_powerup() {
  root = function_8ee77fc699f9d8c3();

  if(isDefined(level.var_3dcd842934704d44)) {
    str_powerup = level.var_3dcd842934704d44;
    level.var_3dcd842934704d44 = undefined;
    return str_powerup;
  }

  if(isDefined(level.var_1972d2e9730827d4)) {
    str_powerup = level.var_1972d2e9730827d4;
    level.var_1972d2e9730827d4 = undefined;
  } else {
    str_powerup = root.var_cdd9ffb88ab17460[root.powerup_index];
    root.powerup_index++;

    if(root.powerup_index >= root.var_cdd9ffb88ab17460.size) {
      root.powerup_index = 0;
      function_961c7bd1e9f77d88(str_powerup);
    }
  }

  return str_powerup;
}

function function_961c7bd1e9f77d88(var_1e7a7b4c5d6da279) {
  root = function_8ee77fc699f9d8c3();
  root.var_cdd9ffb88ab17460 = arrayrandomize(root.var_cdd9ffb88ab17460);

  if(root.var_cdd9ffb88ab17460[0] == var_1e7a7b4c5d6da279) {
    nextpowerup = root.var_cdd9ffb88ab17460[0];
    finalindex = root.var_cdd9ffb88ab17460.size - 1;
    finalpowerup = root.var_cdd9ffb88ab17460[finalindex];
    root.var_cdd9ffb88ab17460[0] = finalpowerup;
    root.var_cdd9ffb88ab17460[finalindex] = nextpowerup;
  }
}

function func_should_always_drop() {
  return true;
}

function func_should_never_drop() {
  return false;
}

function function_7deddab7c77d78af(params) {
  if(!function_a5f57e5f455cefa7()) {
    return;
  }

  if(self.no_powerups) {
    return;
  }

  if(params.einflictor.var_24cdba8441bafdad || params.eattacker.var_24cdba8441bafdad) {
    return;
  }

  root = function_8ee77fc699f9d8c3();

  if(isDefined(root.var_fda058ab47aeb2c0)) {
    if(!self[[root.var_fda058ab47aeb2c0]](params)) {
      return;
    }
  }

  drop_pos = isai(self) ? self.var_5e0be30a5816a64d : self.origin;
  var_ff1fcfacc6a3651d = spawnStruct();
  var_ff1fcfacc6a3651d.var_1a8762e2543626d4 = self.var_1a8762e2543626d4;
  var_ff1fcfacc6a3651d.var_a13bed1ac47e1b2c = self.var_a13bed1ac47e1b2c;
  params.var_ff1fcfacc6a3651d = var_ff1fcfacc6a3651d;

  if(!isDefined(level.var_4e409bf1be2b59f3)) {
    level.var_4e409bf1be2b59f3 = throttle::throttle_initialize("powerup_drop", 1, level.framedurationseconds);
  }

  var_12c4dea275c0eb79 = spawnStruct();
  throttle::throttle_wait_in_queue(level.var_4e409bf1be2b59f3, var_12c4dea275c0eb79);
  var_6b823e4600bbbedf = 1;

  if(isDefined(root.var_702fcdb304535fd8)) {
    params.etarget = self;
    var_6b823e4600bbbedf = level[[root.var_702fcdb304535fd8]](params);
  }

  if(var_6b823e4600bbbedf) {
    var_776477bce23becd4 = undefined;
    var_776477bce23becd4 = function_7168dd778230eb8d();

    if(isDefined(var_776477bce23becd4)) {
      offset = (0, 0, function_c6d79568fefa1f13("drop_height_offset"));
      var_46a13a04a82c4457 = isvector(var_ff1fcfacc6a3651d.var_1a8762e2543626d4) ? var_ff1fcfacc6a3651d.var_1a8762e2543626d4 : (0, 0, 0);
      level thread powerup_drop(var_776477bce23becd4, drop_pos + offset + var_46a13a04a82c4457, undefined, undefined, "drop");
    }
  }
}

function function_7168dd778230eb8d() {
  level endon(#"game_ended");
  root = function_8ee77fc699f9d8c3();

  if(isDefined(level.var_3dcd842934704d44)) {
    str_powerup = level.var_3dcd842934704d44;
    level.var_3dcd842934704d44 = undefined;
    return str_powerup;
  }

  for(n_loop = root.var_cdd9ffb88ab17460.size * 2; n_loop > 0; n_loop--) {
    str_powerup = get_next_powerup();
    powerup_info = function_f8915bbacc690486(str_powerup);

    if(!isDefined(powerup_info.func_should_drop_with_regular_powerups)) {
      return str_powerup;
    }

    is_available = [[powerup_info.func_should_drop_with_regular_powerups]]();

    if(is_available) {
      return str_powerup;
    }
  }
}

function function_b3ef1ccbc3c4bbbb(var_4387ef00ff87c412) {
  function_8ee77fc699f9d8c3().var_84a9df6d63d255dc = var_4387ef00ff87c412;
}

function private function_a5f57e5f455cefa7() {
  root = function_8ee77fc699f9d8c3();

  if(isDefined(root.var_84a9df6d63d255dc)) {
    return root.var_84a9df6d63d255dc;
  }

  return 1;
}

function function_b866c9218ee4cb7(zvar, value) {
  if(!isDefined(value)) {
    return;
  }

  root = function_8ee77fc699f9d8c3();
  root.powerup_vars[zvar] = value;
  return value;
}

function function_c6d79568fefa1f13(zvar) {
  root = function_8ee77fc699f9d8c3();
  return root.powerup_vars[zvar];
}

function powerup_hud_show(str_powerup, n_lifetime, var_b1ad48e9b5475ed1, var_fdc18e3ab4c9896b) {
  self notify("powerup_hud_show_" + str_powerup);
  self endon("powerup_hud_show_" + str_powerup);
  self endon(#"disconnect");
  root = function_8ee77fc699f9d8c3();
  self[[root.var_15d850493eb56845]](self.var_8de0e82f6a27e633[str_powerup], n_lifetime, var_b1ad48e9b5475ed1, var_fdc18e3ab4c9896b);
  self.var_bb807542a9b20cf0[self.var_8de0e82f6a27e633[str_powerup].index] = undefined;
  self.var_8de0e82f6a27e633[str_powerup] = undefined;
  self[[root.var_308566e25655dae1]](str_powerup);
}

function function_e695b30b6c998827(str_powerup) {
  self notify("powerup_hud_show_" + str_powerup);
  self endon("powerup_hud_show_" + str_powerup);
  self endon(#"disconnect");
  root = function_8ee77fc699f9d8c3();

  if(!isDefined(self.var_8de0e82f6a27e633)) {
    self.var_8de0e82f6a27e633 = [];
  }

  if(!isDefined(self.var_8de0e82f6a27e633[str_powerup])) {
    self.var_8de0e82f6a27e633[str_powerup] = spawnStruct();
  }

  if(!isDefined(self.var_bb807542a9b20cf0)) {
    self.var_bb807542a9b20cf0 = [];
  }

  powerupbundle = function_7b1dd8e8c5ce76a0();
  poweruplist = powerupbundle.powerup_list;
  powerupindex = 0;
  spotfound = 0;

  for(i = 0; i < poweruplist.size; i++) {
    var_eeb001bea3c23e58 = isDefined(self.var_bb807542a9b20cf0[i]);
    var_795e5c270c053f91 = var_eeb001bea3c23e58 && self.var_bb807542a9b20cf0[i] == str_powerup;

    if(!var_eeb001bea3c23e58 || var_795e5c270c053f91) {
      if(!spotfound) {
        powerupindex = i;
        spotfound = 1;
        continue;
      }

      self.var_bb807542a9b20cf0[i] = undefined;
    }
  }

  self.var_8de0e82f6a27e633[str_powerup].str_powerup = str_powerup;
  self.var_8de0e82f6a27e633[str_powerup].start = gettime();
  self.var_8de0e82f6a27e633[str_powerup].index = powerupindex;
  self.var_bb807542a9b20cf0[powerupindex] = str_powerup;
  return self.var_8de0e82f6a27e633[str_powerup];
}

function function_ea221632f2262b8d(hud_powerup, n_lifetime) {
  assert(isPlayer(self));
  root = function_8ee77fc699f9d8c3();
  poweruplist = function_7b1dd8e8c5ce76a0();
  assert(isDefined(root.var_5134fa8c12a565f4[hud_powerup.str_powerup]), "<dev string:x225>" + hud_powerup.str_powerup + "<dev string:x237>");
  player = self;
  index = hud_powerup.index;
  var_87b8bf682995ba90 = poweruplist.var_c3b00301afe5cb49;
  refname = "hud_powerup_" + hud_powerup.str_powerup;
  isactive = player function_3256f3fe5ec58fa7(refname);

  if(n_lifetime > 0 && isDefined(var_87b8bf682995ba90) && var_87b8bf682995ba90 != "") {
    state = poweruplist.scriptedwidgethudstate ?? "";

    if(!isactive) {
      player function_7b172522096ca688(refname, root.var_5134fa8c12a565f4[hud_powerup.str_powerup], n_lifetime);
    } else {
      player function_19d4f402e75718b9(refname, #"bundle_index", root.var_5134fa8c12a565f4[hud_powerup.str_powerup]);
      player function_69ed04128798825d(refname, n_lifetime);
    }

    player function_658b388b426b5b21(refname, state);
    return;
  }

  if(isactive) {
    player function_658b388b426b5b21(refname, "hide");
    wait 1.5;
    player function_e9316ecd77ceb343(refname);
  }
}

function function_d7f163b7c83d9b0f(hud_powerup, n_lifetime) {
  assert(isPlayer(self));
  root = function_8ee77fc699f9d8c3();
  poweruplist = function_7b1dd8e8c5ce76a0();
  assert(isDefined(root.var_5134fa8c12a565f4[hud_powerup.str_powerup]), "<dev string:x225>" + hud_powerup.str_powerup + "<dev string:x237>");
  player = self;
  index = root.var_5134fa8c12a565f4[hud_powerup.str_powerup];
  var_87b8bf682995ba90 = poweruplist.var_6b170ffdc629cbea;
  refname = "hud_powerup_vignette";
  isactive = player scripted_widgets::is_active(refname);

  if(n_lifetime > 0 && isDefined(var_87b8bf682995ba90) && var_87b8bf682995ba90 != "") {
    state = poweruplist.var_2b4f7fe5f38ce55f ?? "";
    param = poweruplist.var_826b4ccfdbee4d7b ?? "";

    if(!isactive) {
      player scripted_widgets::create(refname, var_87b8bf682995ba90);
      player scripted_widgets::set_state(refname, state);
      player scripted_widgets::function_93b2788e05115648(refname, param);
    }

    return;
  }

  if(isactive) {
    player scripted_widgets::destroy(refname);
  }
}

function function_b6d20332b27fa42e() {
  if(!isDefined(self.var_bb807542a9b20cf0)) {
    return;
  }

  poweruplist = function_7b1dd8e8c5ce76a0();

  for(i = 0; i < self.var_bb807542a9b20cf0.size; i++) {
    self.var_bb807542a9b20cf0[i] = undefined;
  }

  scripted_widgets::destroy("powerup_timers");
  self.var_33a08f6a2f94c379 = undefined;
}

function function_a512b8c30608ff6(model_name, var_bb8518ebf233b3fd) {
  self endon(#"powerup_grabbed");
  self endon(#"death");
  intro_fx = function_c6d79568fefa1f13("intro_vfx_label");
  var_44978c9a3f2f2188 = var_bb8518ebf233b3fd && isDefined(intro_fx) && utility::fxexists(intro_fx);

  if(var_44978c9a3f2f2188) {
    function_b79649218e0269a(intro_fx);
    wait function_c6d79568fefa1f13("intro_vfx_duration");
  }

  function_b79649218e0269a(function_c6d79568fefa1f13("idle_vfx_label"));
  mdl_delay = function_2fd94c6529903c37();
  wait mdl_delay;
  heightoffset = function_8ee77fc699f9d8c3().powerups[self.str_powerup].var_b83f3503286f1cd6 ?? 0;
  self.mesh_mdl = spawn("script_model", self.origin + (0, 0, heightoffset));
  self.mesh_mdl setModel(model_name);
  self.mesh_mdl linkTo(self);
  self.mesh_mdl.script_noteworthy = "powerup";
  self.mesh_mdl.e_powerup = self;

  if(self.mesh_mdl isscriptable() && self.mesh_mdl getscriptablehaspart("idle")) {
    self.mesh_mdl setscriptablepartstate("idle", "show");
  }

  if(self.mesh_mdl isscriptable() && self.mesh_mdl getscriptablehaspart("sound")) {
    self.mesh_mdl setscriptablepartstate("sound", "spawn");
  }
}

function function_a87b25471c92808d(b_play_fx) {
  self endon(#"death");

  if(isDefined(self.e_trigger)) {
    self.e_trigger delete();
  }

  if(self.mesh_mdl isscriptable() && self.mesh_mdl getscriptablehaspart("idle")) {
    self.mesh_mdl setscriptablepartstate("idle", "hide");
  } else {
    self.mesh_mdl hide();
  }

  grabbed_vfx = function_c6d79568fefa1f13("grabbed_vfx_label");
  var_6524a90f973b0f7 = b_play_fx && isDefined(grabbed_vfx) && utility::fxexists(grabbed_vfx);

  if(var_6524a90f973b0f7) {
    function_b79649218e0269a(grabbed_vfx);
    wait function_c6d79568fefa1f13("grabbed_vfx_duration");
  }

  level callback::callback(#"hash_cde0f0b436df3f75", {
    #powerup: self
  });
  wait 0.05;
  powerup_delete();
}

function function_b79649218e0269a(str_fx_name) {
  if(!isDefined(self)) {
    return;
  }

  if(self.str_powerup) {
    var_3d52b8d7f1fd7031 = str_fx_name + "_override_" + self.str_powerup;

    if(utility::fxexists(var_3d52b8d7f1fd7031)) {
      str_fx_name = var_3d52b8d7f1fd7031;
    }
  }

  if(!utility::fxexists(str_fx_name)) {
    return;
  }

  str_fx = utility::getfx(str_fx_name);
  stop_vfx();
  play_vfx(str_fx);
}

function stop_vfx(str_tag) {
  if(isDefined(self.n_powerup_fx)) {
    stopFXOnTag(self.n_powerup_fx, self, "tag_origin");
    self.n_powerup_fx = undefined;
  }
}

function play_vfx(str_fx) {
  playFXOnTag(str_fx, self, "tag_origin");
  self.n_powerup_fx = str_fx;
}

function function_f379817a62e3850c(powerup_name, var_ec8676c121f888cc) {
  lifetime = function_8ee77fc699f9d8c3().powerups[powerup_name].var_3f03b937c69044df;

  if(!var_ec8676c121f888cc && isDefined(level.powerup_timeout_override)) {
    lifetime = self[[level.powerup_timeout_override]](lifetime);
  }

  return lifetime;
}

function private function_2fd94c6529903c37() {
  root = function_8ee77fc699f9d8c3();
  delay_min = function_c6d79568fefa1f13("model_drop_delay_min");
  delay_max = function_c6d79568fefa1f13("model_drop_delay_max");
  distance_outer = function_c6d79568fefa1f13("model_drop_delay_distance_outer");
  distance_inner = function_c6d79568fefa1f13("model_drop_delay_distance_inner");

  if(root.var_26b80a5124182549) {
    return delay_min;
  }

  e_player = function_47c86977a18df38b(level.players, self.origin);

  if(!isDefined(e_player)) {
    return delay_max;
  }

  n_distance = distance(e_player.origin, self.origin);

  if(n_distance > distance_outer) {
    return delay_min;
  } else if(n_distance < distance_inner) {
    return delay_max;
  }

  n_delay = mapfloat(distance_inner, distance_outer, delay_max, delay_min, n_distance);
  return n_delay;
}

function function_c22fadb914bc23e8(var_e2ef2494b5ca1a96, var_c8eba433ed55684c) {
  return randomintrange(var_e2ef2494b5ca1a96, var_c8eba433ed55684c + 1);
}

function private function_5cb0a152ad1ff64b(value = 1) {
  assert(isPlayer(self));
  assert(isnumber(value));
  scalar = 1;
  var_a069f4cb283fb996 = self.values["scorepoints_scalar"];

  if(isDefined(var_a069f4cb283fb996) && var_a069f4cb283fb996.size) {
    foreach(val in var_a069f4cb283fb996) {
      scalar *= float(val);
    }
  }

  root = function_8ee77fc699f9d8c3();
  self[[root.var_a53a6962d153065f]](scalar);
}

function function_8ee77fc699f9d8c3() {
  if(!isDefined(level.powerups_root)) {
    level.powerups_root = spawnStruct();
  }

  return level.powerups_root;
}

function function_21b0a13e208153a7() {
  root = function_8ee77fc699f9d8c3();
  return root.active_powerups;
}

function function_8b1f8d27becba0c6(a_params) {
  str_powerup = a_params[0];
  spawn_method = int(a_params[1]);

  switch (spawn_method) {
    case 0:
      level.var_3dcd842934704d44 = str_powerup;
      break;
    case 1:
      function_3f5d414a1bc72839(str_powerup);
      break;
    case 2:
      function_4b7bb717051ea70(str_powerup);
      break;
    case 3:
      function_1c467de2a31cd198(str_powerup);
      break;
    default:
      iprintlnbold("<dev string:x29d>");
      break;
  }
}

function function_3f5d414a1bc72839(str_powerup) {
  offset = (0, 0, function_c6d79568fefa1f13("<dev string:x2c4>"));
  v_spawn_pos = devgui::function_97024c0a6d1256a6() + offset - (0, 0, 8);

  if(isDefined(v_spawn_pos) && isDefined(function_f8915bbacc690486(str_powerup))) {
    e_powerup = namespace_9d8e359c3b1041e5::droppowerupsharedfunc(str_powerup, v_spawn_pos);
  }
}

function function_4b7bb717051ea70(str_powerup) {
  var_7e6429656ae89659 = function_f8915bbacc690486(str_powerup);

  if(isDefined(var_7e6429656ae89659.func_grab_powerup)) {
    level.players[0] thread[[var_7e6429656ae89659.func_grab_powerup]](str_powerup);
  }
}

function function_1c467de2a31cd198(str_powerup) {
  player = level.players[0] function_3fd14633385ebb34();

  if(!isDefined(player)) {
    return;
  }

  var_7e6429656ae89659 = function_f8915bbacc690486(str_powerup);

  if(isDefined(var_7e6429656ae89659.func_grab_powerup)) {
    player thread[[var_7e6429656ae89659.func_grab_powerup]](str_powerup);
  }
}

function function_3fd14633385ebb34() {
  startpos = self getEye();
  viewangles = self getplayerangles();
  fwd = anglesToForward(viewangles);
  endpos = startpos + fwd * 10000;
  playercontent = ["<dev string:x2d7>"];
  var_e1c801cb433b89d0 = physics_createcontents(playercontent);
  playertrace = trace::sphere_trace(startpos, endpos, 5, self, var_e1c801cb433b89d0, 0);
  traceent = playertrace["<dev string:x2f6>"];

  if(isPlayer(traceent)) {
    return traceent;
  }

  return;
}

function function_654d981230f75708(powerup_ref) {
  tokens = strtok(powerup_ref, "<dev string:x2fd>");

  for(i = 0; i < tokens.size; i++) {
    first = tokens[i][0];
    tokens[i] = toupper(first) + getsubstr(tokens[i], 1, tokens[i].size);
  }

  powerup_name = function_5d044133536d0766("<dev string:x2ff>", tokens);
  devgui::function_9082edeb5db93280("<dev string:x301>");
  devgui::function_cd4e263c1f3018ae("<dev string:x311>" + powerup_name, "<dev string:x324>" + powerup_ref + "<dev string:x339>", &function_8b1f8d27becba0c6);
  devgui::function_cd4e263c1f3018ae("<dev string:x33c>" + powerup_name, "<dev string:x324>" + powerup_ref + "<dev string:x34f>", &function_8b1f8d27becba0c6);
  devgui::function_cd4e263c1f3018ae("<dev string:x352>" + powerup_name, "<dev string:x324>" + powerup_ref + "<dev string:x362>", &function_8b1f8d27becba0c6);
  devgui::function_cd4e263c1f3018ae("<dev string:x365>" + powerup_name, "<dev string:x324>" + powerup_ref + "<dev string:x375>", &function_8b1f8d27becba0c6);
  devgui::function_77df7fe7dd273e10();
}

# /