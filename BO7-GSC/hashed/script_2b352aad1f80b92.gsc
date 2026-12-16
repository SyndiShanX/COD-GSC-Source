/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b352aad1f80b92.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\points.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using script_38234c6dc0321d2a;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_rb.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_9972523f9872e5a4;

function private function_2e563ff1483f0c39(var_d7b8bd7f80a05bd8, var_19c1efa9c09f3626) {
  value = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", #"hash_e0f1dfd9209666a6") ?? 0;

  if(var_19c1efa9c09f3626 == 1) {
    value = utility::function_5362640c80ccf9c5(value, var_d7b8bd7f80a05bd8);
  } else {
    value = utility::function_911d2d3c6d773726(value, var_d7b8bd7f80a05bd8);
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", #"hash_e0f1dfd9209666a6", value);
}

function private function_a33bd7dd9039f692(var_d7b8bd7f80a05bd8) {
  value = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", #"hash_e0f1dfd9209666a6") ?? 0;
  return utility::function_e98a690ce7443031(value, var_d7b8bd7f80a05bd8) ?? 0;
}

function function_835943bd8dc5f7a0() {
  level namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_ee575c1855ff9288", &function_28ceefcedd6c5cff);
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("begin_round_logic");
  level thread function_38a6222ef07dc6d6("vt_hr_offer_light", 0);
  level.var_f4f0b61b1640b63 = spawnStruct();
  level.var_f4f0b61b1640b63.var_2aa517a1174d109c = [];
  s_switch = utility::getStruct("tmp_v_go_button");
  level.var_f4f0b61b1640b63.var_d8548a311cf7ae3f = spawnscriptable(%"hash_27390420a8e454b1", s_switch.origin, s_switch.angles);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level callback::add(#"hash_fdb7c9b3f46244da", &function_a26bff79822c02eb);
    level callback::add("on_round_start", &function_b73edeedad956f71);
  }

  var_fe5f2915e877cb8c = ["hand", "fire", "water", "life"];
  var_52421312ab11a3f6 = utility::getStructArray("tmp_v_cube");

  if(getdvarint(@ "hash_e888c9fdc9ffdf08")) {
    var_52421312ab11a3f6 = utility::getStructArray("<dev string:x24>");
  }

  foreach(cube in var_52421312ab11a3f6) {
    scriptable = spawnscriptable(%"hash_7c61731d806acd63", cube.origin, cube.angles);
    interaction::function_2558ae94964fd952(scriptable, &function_2b496d21ccc39962);
    var_a1179bfbbe57a3f7 = utility::array_random(var_fe5f2915e877cb8c);
    var_fe5f2915e877cb8c = arrayremove(var_fe5f2915e877cb8c, var_a1179bfbbe57a3f7);
    scriptable.var_6362d08871315bcf = cube;
    scriptable.var_7be3d52e21910f39 = var_a1179bfbbe57a3f7;
    scriptable setscriptablepartstate("model", scriptable.var_7be3d52e21910f39);
    level.var_f4f0b61b1640b63.var_2aa517a1174d109c[level.var_f4f0b61b1640b63.var_2aa517a1174d109c.size] = scriptable;
  }

  level thread function_18e91bd433a1ca83();
  var_d5202020fc76e672 = utility::getStruct("tmp_v_vessel");
  var_d9b4e2d18be02353 = utility::getStruct(var_d5202020fc76e672.target);
  level.var_f4f0b61b1640b63.var_af5f83f6fd09869c = utility::spawn_model(%"hash_6ae1bf89bd3b877c", var_d5202020fc76e672.origin, var_d5202020fc76e672.angles);
  level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_ce5ebbea940ecbb9 = var_d5202020fc76e672;
  level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_d8802ac40ca4e2da = var_d9b4e2d18be02353;
  level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c = [];
  var_cc9dbb3fbaaec44e = utility::getStruct("tmp_v_interact_left");
  level.var_f4f0b61b1640b63.interact = zm_quest::function_91f9590e98d57ff6(var_cc9dbb3fbaaec44e, &function_94fc7e843370125a, undefined, "hidden");
  level.var_f4f0b61b1640b63.interact.angles = var_cc9dbb3fbaaec44e.angles;
  level.var_f4f0b61b1640b63.interact.side = "left";
  level.var_f4f0b61b1640b63.var_47fc666b426f4a73 = getEnt("tmp_ground_2", "targetname").origin;

  function_68aeb41a854a3fe6();

  level zm_save::function_1f44a48caae2acbf();

  if(function_a33bd7dd9039f692(0)) {
    var_7f6d986604ac2977 = utility::getStructArray("tmp_v_block_slot_right");
    var_cd7128c5bc666b1 = ["water", "life", "hand", "fire"];

    foreach(i, var_9b19a902922a31d4 in var_7f6d986604ac2977) {
      foreach(cube in level.var_f4f0b61b1640b63.var_2aa517a1174d109c) {
        if(cube.var_7be3d52e21910f39 == var_cd7128c5bc666b1[i]) {
          var_d6edcf36266a5735 = cube;
          break;
        }
      }

      var_d6edcf36266a5735.origin = var_9b19a902922a31d4.origin;
      var_d6edcf36266a5735.angles = var_9b19a902922a31d4.angles;
      var_d6edcf36266a5735 setscriptablepartstate("usable", "off");
    }

    function_596128becdf13eca(1);
  }
}

function private function_18e91bd433a1ca83() {
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.players) {
      if(player hasperk("specialty_death_perception")) {
        player setclientomnvar("te_cu_vis", 1);
        continue;
      }

      player setclientomnvar("te_cu_vis", 0);
    }

    wait 1;
  }
}

function private function_2b496d21ccc39962(player) {
  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 0)) {
    return;
  }

  self notify(#"hash_efc5484d35c6ace7");

  iprintlnbold(self.var_7be3d52e21910f39);

  player val::set("cubin", "weapon", 0);
  self setscriptablepartstate("usable", "off");
  self setscriptablepartstate("model", self.var_7be3d52e21910f39 + "_glow");

  if(!self.var_2b5735cebe76a081) {
    self.var_2b5735cebe76a081 = utility::spawn_model("tag_origin", self.origin, self.angles);
    self scriptablesetparententity(self.var_2b5735cebe76a081);
  }

  self.var_2b5735cebe76a081 playsoundonmovingent("evt_scarab_mq_cubepuzzle_cube_pickup");

  while(player useButtonPressed() && namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 0) && !istrue(self.off)) {
    var_247d22c685c1b9db = anglesToForward(player getplayerangles());
    v_offset = player getEye() + var_247d22c685c1b9db * 40;
    trace_results = trace::ray_trace(player getEye(), v_offset, undefined, undefined, undefined, undefined, undefined, [self]);

    if(trace_results["fraction"] < 0.98) {
      v_offset = trace_results["position"] - var_247d22c685c1b9db * 6;
    }

    self.var_2b5735cebe76a081 moveTo(v_offset, 0.1);
    self.var_2b5735cebe76a081 rotateTo(player getplayerangles(1) + (0, 180, 0), 0.1);
    waitframe();
  }

  if(isDefined(player)) {
    player val::reset("cubin", "weapon");
  }

  function_27f561c2346d5f29(self, player);
}

function private function_27f561c2346d5f29(cube, player) {
  if(cube.off) {
    return;
  }

  if(function_ab58d7936bf8d2df(cube)) {
    return;
  }

  cube setscriptablepartstate("model", cube.var_7be3d52e21910f39);
  cube.var_2b5735cebe76a081 playsoundonmovingent("evt_scarab_mq_cubepuzzle_cube_putdown");

  if(player) {
    v_dir = player getvelocity() / 2;
  }

  if(!isDefined(contents)) {
    contents = trace::create_default_contents(1);
  }

  var_d89a90a303d13694 = cube.var_2b5735cebe76a081.origin + (v_dir ?? (0, 0, 0));
  var_c1f88f1b737563be = utility::function_5918594658d3ffba(var_d89a90a303d13694, 0, -512, 48, contents);

  if(!var_c1f88f1b737563be && player) {
    var_c1f88f1b737563be = utility::function_5918594658d3ffba(player.origin, 32, -512, 48, contents);

    if(!var_c1f88f1b737563be) {
      var_d89a90a303d13694 = player.origin;
    }
  }

  v_drop = utility::drop_to_ground(var_c1f88f1b737563be ?? var_d89a90a303d13694, 0, undefined, undefined, contents);
  var_4671f41f4c5cc36 = 2116;

  if(distancesquared(v_drop, level.var_f4f0b61b1640b63.var_47fc666b426f4a73) < var_4671f41f4c5cc36) {
    v_drop = getgroundposition(var_c1f88f1b737563be ?? var_d89a90a303d13694, 1, 30);
  }

  v_drop += (0, 0, 4);
  var_27838677a3d781a0 = distance(cube.var_2b5735cebe76a081.origin, v_drop) / 0.35;
  n_wait = cube.var_2b5735cebe76a081 zm_quest::fake_physicslaunch(v_drop, var_27838677a3d781a0);
  cube.var_2b5735cebe76a081 rotateTo((0, cube.var_2b5735cebe76a081.angles[1], 0), n_wait);
  wait n_wait / 2;

  if(function_ab58d7936bf8d2df(cube)) {
    return;
  }

  wait n_wait / 2;
  var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(cube.var_2b5735cebe76a081.origin);

  if(!issubstr(var_8c4fe62d01999d1e.script_zone_name, "zone_nw_temple") || issubstr(var_8c4fe62d01999d1e.script_zone_name, "zone_nw_temple_exter")) {
    playsoundatpos(cube.origin, "evt_fail_stinger");
    function_6bf570150b8f96ba(cube);
    return;
  }

  cube setscriptablepartstate("usable", "on");
  level thread function_aeb8fadb9a52cff7(cube);
}

function private function_aeb8fadb9a52cff7(cube) {
  cube endon(#"hash_efc5484d35c6ace7");
  wait 5;
  level waittill(#"on_round_end");
  cube setscriptablepartstate("model", "off");
  cube setscriptablepartstate("usable", "off");
  wait 1;
  cube.var_2b5735cebe76a081.origin = cube.var_6362d08871315bcf.origin;
  cube.var_2b5735cebe76a081.angles = cube.var_6362d08871315bcf.angles;
  wait 0.5;
  cube setscriptablepartstate("usable", "on");
  cube setscriptablepartstate("model", cube.var_7be3d52e21910f39);
}

function private function_ab58d7936bf8d2df(cube, var_98bf9e1167bf7b79 = "left", var_5c907e13da5756d6 = 0) {
  if(cube.off || cube.var_c73496e2485e061c) {
    return;
  }

  var_7f6d986604ac2977 = utility::getStructArray("tmp_v_block_slot_" + var_98bf9e1167bf7b79);
  var_4ab26c2ecd72d137 = arraycopy(var_7f6d986604ac2977 ?? []);

  foreach(slot in var_4ab26c2ecd72d137) {
    if(slot.cube) {
      var_4ab26c2ecd72d137 = arrayremove(var_4ab26c2ecd72d137, slot);
    }
  }

  if(!var_4ab26c2ecd72d137.size) {
    return;
  }

  var_826d77632ca2003f = 5;

  foreach(slot in var_4ab26c2ecd72d137) {
    if(slot.script_noteworthy == "4") {
      var_1d14bb7e81d2609c = slot;
    }

    if(int(slot.script_noteworthy) < var_826d77632ca2003f) {
      var_826d77632ca2003f = int(slot.script_noteworthy);
      var_fbc268db0a98ac30 = slot;
    }
  }

  if(distancesquared(cube.origin, var_1d14bb7e81d2609c.origin) < 4096) {
    level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c = arrayremove(level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c, cube);
    var_fbc268db0a98ac30.cube = cube;
    cube.slot = var_fbc268db0a98ac30;

    if(cube.var_7be3d52e21910f39 == "hand") {
      function_6badf7074b09e5ce(0);
    }

    level utility::flag_set("cube_in_motion");
    cube.var_2b5735cebe76a081 unlink();
    cube.var_c73496e2485e061c = 1;

    if(var_5c907e13da5756d6) {
      cube.var_2b5735cebe76a081 playsoundonmovingent("evt_scarab_mq_cubepuzzle_cube_from_mover");
      forward_offset = anglesToForward(var_1d14bb7e81d2609c.angles) * 12;
      cube.var_2b5735cebe76a081 moveTo(cube.origin + forward_offset, 0.3, 0.2, 0);
      cube.var_2b5735cebe76a081 waittill(#"movedone");
      cube.var_2b5735cebe76a081 moveTo(var_1d14bb7e81d2609c.origin + forward_offset, 0.75, 0.25, 0.25);
      cube.var_2b5735cebe76a081 rotateTo(var_1d14bb7e81d2609c.angles, 0.75, 0.25, 0.25);
      cube.var_2b5735cebe76a081 waittill(#"movedone");
      cube.var_2b5735cebe76a081 moveTo(var_1d14bb7e81d2609c.origin, 0.3, 0, 0.2);
    } else {
      cube.var_2b5735cebe76a081 playsoundonmovingent("evt_scarab_mq_cubepuzzle_cube_place_into_holder");
      cube.var_2b5735cebe76a081 moveTo(var_1d14bb7e81d2609c.origin, 0.5);
      cube.var_2b5735cebe76a081 rotateTo(var_1d14bb7e81d2609c.angles, 0.5);
    }

    cube.var_2b5735cebe76a081 waittill(#"movedone");
    cube.var_c73496e2485e061c = undefined;

    if(var_fbc268db0a98ac30 != var_1d14bb7e81d2609c) {
      n_move_time = 0.75 / int(var_fbc268db0a98ac30.script_noteworthy);
      cube.var_2b5735cebe76a081 moveTo(var_fbc268db0a98ac30.origin, n_move_time);
      wait n_move_time;
    }

    b_success = function_d5f6f7ad144ec359(var_fbc268db0a98ac30, cube, var_98bf9e1167bf7b79);

    if(b_success) {
      playsoundatpos(cube.origin, "uin_zm_common_pickup_item_important");
      cube setscriptablepartstate("model", cube.var_7be3d52e21910f39);
    }

    var_1058da8bcb214c1d = 1;

    foreach(slot in var_7f6d986604ac2977) {
      if(!slot.cube) {
        var_1058da8bcb214c1d = 0;
      }
    }

    if(var_1058da8bcb214c1d) {
      foreach(var_db73e9231dcb75a5 in level.var_f4f0b61b1640b63.var_2aa517a1174d109c) {
        var_db73e9231dcb75a5 setscriptablepartstate("vfx", "on");
      }

      if(var_98bf9e1167bf7b79 == "right") {
        level thread function_596128becdf13eca();
      } else {
        level utility::flag_set("v_puzzle_usable");
        level utility::flag_set("v_puzzle_started");

        if(level.var_f4f0b61b1640b63.var_d8548a311cf7ae3f getscriptablepartstate("sound") != "on") {
          level.var_f4f0b61b1640b63.var_d8548a311cf7ae3f setscriptablepartstate("sound", "on");
        }
      }
    }

    if(var_98bf9e1167bf7b79 == level.var_f4f0b61b1640b63.interact.side && level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c.size < 2) {
      function_b730c984f486fbc(var_98bf9e1167bf7b79);
    } else {
      function_b730c984f486fbc(var_98bf9e1167bf7b79, 0);
    }

    level utility::flag_clear("cube_in_motion");
    return 1;
  }
}

function private function_d5f6f7ad144ec359(var_4108ecc20cf047a9, cube, var_98bf9e1167bf7b79) {
  if(cube.var_7be3d52e21910f39 == "hand") {
    return true;
  }

  if(var_4108ecc20cf047a9.script_noteworthy == "1") {
    return true;
  }

  var_5ae6d55a83904821 = function_89d28d5e4c4b1a0e(int(var_4108ecc20cf047a9.script_noteworthy) - 1, var_98bf9e1167bf7b79);
  var_e30318f81ae0dce0 = var_5ae6d55a83904821.cube.var_7be3d52e21910f39;

  if(var_e30318f81ae0dce0 == "hand") {
    return true;
  }

  if((var_e30318f81ae0dce0 == "fire" || cube.var_7be3d52e21910f39 == "fire") && (cube.var_7be3d52e21910f39 == "water" || cube.var_7be3d52e21910f39 == "life" || var_e30318f81ae0dce0 == "water" || var_e30318f81ae0dce0 == "life")) {
    function_6badf7074b09e5ce(0);

    foreach(var_d4cd87b0e4589512 in level.var_f4f0b61b1640b63.var_2aa517a1174d109c) {
      if(var_d4cd87b0e4589512.slot) {
        var_d4cd87b0e4589512.slot.cube = undefined;
      }

      level thread function_6bf570150b8f96ba(var_d4cd87b0e4589512);
    }

    playsoundatpos(cube.origin, "evt_scarab_mq_cubepuzzle_cube_destruction");
    function_b730c984f486fbc(var_98bf9e1167bf7b79, 0);
    function_93ce83f5c6e45665(0);
    level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c = [];

    if(var_98bf9e1167bf7b79 == "right") {
      level thread function_de8b7566af613f6a(var_98bf9e1167bf7b79);
    }

    return false;
  }

  return true;
}

function private function_b730c984f486fbc(var_98bf9e1167bf7b79, var_e12f26713e8411c0 = 1) {
  var_4ab26c2ecd72d137 = utility::getStructArray("tmp_v_block_slot_" + var_98bf9e1167bf7b79);

  foreach(slot in var_4ab26c2ecd72d137) {
    if(slot.cube) {
      if(var_e12f26713e8411c0) {
        slot.cube setscriptablepartstate("model", slot.cube.var_7be3d52e21910f39 + "_glow");
        continue;
      }

      slot.cube setscriptablepartstate("model", slot.cube.var_7be3d52e21910f39);
    }
  }
}

function private function_93ce83f5c6e45665(var_e12f26713e8411c0 = 1) {
  foreach(cube in level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c) {
    if(cube.off) {
      continue;
    }

    if(var_e12f26713e8411c0) {
      cube setscriptablepartstate("model", cube.var_7be3d52e21910f39 + "_glow");
      continue;
    }

    cube setscriptablepartstate("model", cube.var_7be3d52e21910f39);
  }
}

function private function_6bf570150b8f96ba(cube) {
  level utility::flag_clear("v_puzzle_started");

  if(cube.slot) {
    cube.slot.cube = undefined;
    cube.slot = undefined;
  }

  if(cube.var_2b5735cebe76a081) {
    cube.var_2b5735cebe76a081 unlink();
  }

  cube setscriptablepartstate("model", "off");
  cube setscriptablepartstate("usable", "off");
  cube.off = 1;
  level waittill(#"on_round_end");

  if(cube.var_2b5735cebe76a081) {
    cube.var_2b5735cebe76a081.origin = cube.var_6362d08871315bcf.origin;
    cube.var_2b5735cebe76a081.angles = cube.var_6362d08871315bcf.angles;
  }

  cube.off = undefined;
  cube setscriptablepartstate("usable", "on");
  cube setscriptablepartstate("model", cube.var_7be3d52e21910f39);
}

function private function_94fc7e843370125a(player) {
  if(!level utility::flag("v_puzzle_usable") || !level utility::flag("v_puzzle_started") || level utility::flag("v_vessel_in_motion")) {
    return;
  }

  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 0)) {
    return;
  }

  v_start = player utility::function_cb612570614b3();
  v_end = v_start + anglesToForward(player getplayerangles()) * 100;
  trace = trace::ray_trace(v_start, v_end, [player, level.var_f4f0b61b1640b63.var_af5f83f6fd09869c], undefined, 0, 1, 1);

  if(trace["scriptable"] && trace["scriptable"].var_7be3d52e21910f39) {
    cube = trace["scriptable"];

    if(cube.var_c73496e2485e061c) {
      return;
    }

    if(arraycontains(level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c, cube)) {
      level utility::flag_clear("v_puzzle_usable");
      cube setscriptablepartstate("vfx", "on");
      function_ab58d7936bf8d2df(cube, self.side, 1);
      player playRumbleOnEntity("damage_heavy");
      level utility::flag_set("v_puzzle_usable");
      return;
    }

    if(level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c.size == 2) {
      return;
    }

    if(level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c.size == 1 && level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c[0].var_7be3d52e21910f39 != "hand" && cube.var_7be3d52e21910f39 != "hand") {
      return;
    }

    level utility::flag_clear("v_puzzle_usable");
    cube setscriptablepartstate("vfx", "on");
    b_success = function_b4bba63f96b99103(cube, player);

    if(b_success) {
      level utility::flag_set("v_puzzle_usable");
    }

    return;
  }

  if(getdvarint(@ "hash_e888c9fdc9ffdf08")) {
    level thread utility::draw_arrow_time(v_start, trace["<dev string:x34>"], (1, 0, 0), 10);
  }
}

function private function_6c9d677b0fb49e1a(n_delay, v_pos, var_8d10d03c81fb35fd) {
  wait n_delay;
  playsoundatpos(v_pos, var_8d10d03c81fb35fd);
}

function private function_b4bba63f96b99103(cube, player) {
  if(cube.var_c73496e2485e061c || level utility::flag("v_vessel_in_motion")) {
    return false;
  }

  level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c[level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c.size] = cube;

  if(cube.var_7be3d52e21910f39 == "hand") {
    var_9b19a902922a31d4 = utility::getStruct("tmp_v_vessel_slot1" + self.side);
  } else {
    var_9b19a902922a31d4 = utility::getStruct("tmp_v_vessel_slot2" + self.side);
  }

  level utility::flag_set("cube_in_motion");
  forward_offset = anglesToForward(var_9b19a902922a31d4.angles) * 12;
  cube.var_c73496e2485e061c = 1;
  cube.var_2b5735cebe76a081 playsoundonmovingent(#"hash_80fb56642a5257b6");
  cube.var_2b5735cebe76a081 moveTo(cube.origin + forward_offset, 0.3, 0.2, 0);
  cube.var_2b5735cebe76a081 waittill(#"movedone");
  cube.var_2b5735cebe76a081 moveTo(var_9b19a902922a31d4.origin + forward_offset, 0.75, 0.25, 0.25);
  cube.var_2b5735cebe76a081 rotateTo(var_9b19a902922a31d4.angles, 0.75, 0.25, 0.25);
  cube.var_2b5735cebe76a081 waittill(#"movedone");

  if(isDefined(player)) {
    player playRumbleOnEntity("damage_heavy");
  }

  cube.var_2b5735cebe76a081 moveTo(var_9b19a902922a31d4.origin, 0.3, 0, 0.2);
  wait 0.5;

  if(!cube.off) {
    var_66221021ec64ec12 = int(cube.slot.script_noteworthy);
    cube.slot.cube = undefined;
    cube.slot = undefined;
    var_cbcd1d3390e1d875 = 0;
  }

  for(i = var_66221021ec64ec12; i < 4; i++) {
    var_a53e04f049fc270c = function_89d28d5e4c4b1a0e(i + 1, self.side);
    var_a234016e4b1ca1a = var_a53e04f049fc270c.cube;

    if(!var_a234016e4b1ca1a) {
      continue;
    }

    playworldsound(var_a234016e4b1ca1a.origin, #"hash_c41ba31e8a1333f5");
    cube.var_c73496e2485e061c = 1;
    var_a234016e4b1ca1a.var_2b5735cebe76a081 moveTo(var_a234016e4b1ca1a.var_2b5735cebe76a081.origin - (0, 0, 8), 0.25);
    var_38c3e111e1a60c36 = function_89d28d5e4c4b1a0e(i, self.side);
    var_38c3e111e1a60c36.cube = var_a234016e4b1ca1a;
    var_a234016e4b1ca1a.slot = var_38c3e111e1a60c36;
    var_a53e04f049fc270c.cube = undefined;
    var_cbcd1d3390e1d875 = 1;
  }

  wait 0.3;

  if(var_cbcd1d3390e1d875 && isDefined(player)) {
    player playRumbleOnEntity("damage_heavy");
  }

  var_4ab26c2ecd72d137 = utility::getStructArray("tmp_v_block_slot_" + self.side);

  foreach(slot in var_4ab26c2ecd72d137) {
    if(slot.cube && slot.cube != cube) {
      function_d5f6f7ad144ec359(slot, slot.cube, self.side);
    }
  }

  foreach(var_16daf273428a2df7 in level.var_f4f0b61b1640b63.var_2aa517a1174d109c) {
    var_16daf273428a2df7.var_c73496e2485e061c = undefined;
  }

  if(cube.off) {
    level utility::flag_clear("v_puzzle_usable");
    level utility::flag_clear("cube_in_motion");
    return false;
  }

  cube.var_2b5735cebe76a081 linkTo(level.var_f4f0b61b1640b63.var_af5f83f6fd09869c);
  level utility::flag_clear("cube_in_motion");

  if(cube.var_7be3d52e21910f39 == "hand") {
    function_6badf7074b09e5ce(1);
  }

  if(level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c.size == 2) {
    level utility::flag_clear("v_puzzle_usable");
    function_b730c984f486fbc(self.side, 0);
    function_93ce83f5c6e45665();
  }

  return true;
}

function private function_89d28d5e4c4b1a0e(n_index, var_98bf9e1167bf7b79) {
  var_4ab26c2ecd72d137 = utility::getStructArray("tmp_v_block_slot_" + var_98bf9e1167bf7b79);

  foreach(slot in var_4ab26c2ecd72d137) {
    if(int(slot.script_noteworthy) == n_index) {
      return slot;
    }
  }
}

function private function_6badf7074b09e5ce(var_e12f26713e8411c0 = 1) {
  var_d8548a311cf7ae3f = level.var_f4f0b61b1640b63.var_d8548a311cf7ae3f;

  if(var_e12f26713e8411c0) {
    var_d8548a311cf7ae3f setscriptablepartstate("base", "on");
    var_d8548a311cf7ae3f namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_2b456d1dc0c8fb12, 1);
    return;
  }

  var_d8548a311cf7ae3f setscriptablepartstate("base", "off");
  var_d8548a311cf7ae3f namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_2b456d1dc0c8fb12, 0);
}

function private function_2b456d1dc0c8fb12(params) {
  if(!isPlayer(params.eattacker) || !namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(params.eattacker, 0, 0)) {
    return params.idamage;
  }

  namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_2b456d1dc0c8fb12, 0);
  self setscriptablepartstate("base", "hit");
  level thread function_de8b7566af613f6a(level.var_f4f0b61b1640b63.interact.side);
  return -1;
}

function private function_de8b7566af613f6a(var_20cffba9e8152e48) {
  self notify(#"hash_4d09cc2dcdca85e4");
  self endon(#"hash_4d09cc2dcdca85e4");

  if(level utility::flag("cube_in_motion")) {
    level utility::flag_waitopen("cube_in_motion");

    foreach(cube in level.var_f4f0b61b1640b63.var_2aa517a1174d109c) {
      if(cube.off && level.var_f4f0b61b1640b63.interact.side == "left") {
        return;
      }
    }
  }

  level utility::flag_set("v_vessel_in_motion");
  level utility::flag_clear("v_puzzle_usable");
  activateworldevent("we_sat_zm_scarab_puzzle_groove");
  wait 0.5;

  if(!level.var_f4f0b61b1640b63.interact) {
    return;
  }

  function_b730c984f486fbc(var_20cffba9e8152e48, 0);
  function_93ce83f5c6e45665(0);

  if(self.origin) {
    playrumblelooponposition("low_highfreq", self.origin);
  }

  if(var_20cffba9e8152e48 == "left") {
    v_move = level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_d8802ac40ca4e2da.origin;
    level.var_f4f0b61b1640b63.interact.side = "right";
    level.var_f4f0b61b1640b63.interact.origin = utility::getStruct("tmp_v_interact_right").origin;
  } else {
    v_move = level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_ce5ebbea940ecbb9.origin;
    level.var_f4f0b61b1640b63.interact.side = "left";
    level.var_f4f0b61b1640b63.interact.origin = utility::getStruct("tmp_v_interact_left").origin;
  }

  level.var_f4f0b61b1640b63.var_af5f83f6fd09869c playsoundonmovingent(#"hash_ed0fb9e24446d840");
  level.var_f4f0b61b1640b63.var_af5f83f6fd09869c moveTo(v_move, 4);
  level.var_f4f0b61b1640b63.var_af5f83f6fd09869c waittill(#"movedone");
  level utility::flag_clear("v_vessel_in_motion");
  level utility::flag_set("v_puzzle_usable");
  deactivateworldevent("we_sat_zm_scarab_puzzle_groove");
  function_93ce83f5c6e45665();

  if(level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c.size < 2 && function_89d28d5e4c4b1a0e(1, level.var_f4f0b61b1640b63.interact.side).cube) {
    function_b730c984f486fbc(level.var_f4f0b61b1640b63.interact.side);
  }

  foreach(cube in level.var_f4f0b61b1640b63.var_af5f83f6fd09869c.var_2aa517a1174d109c) {
    if(cube.var_7be3d52e21910f39 == "hand") {
      function_6badf7074b09e5ce(1);
    }
  }

  stopallrumbles();
}

function private function_88137c31a4cc40a8(cube) {
  switch (cube.var_7be3d52e21910f39) {
    case #"hash_7651db02434beff0":
      string = "W";
      color = (0, 0, 1);
      break;
    case #"hash_ceb098150f024a39":
      string = "F";
      color = (1, 0, 0);
      break;
    case #"hash_6f991839e820093f":
      string = "L";
      color = (0, 1, 0);
      break;
    case #"hash_cc8437548a4a4480":
      string = "D";
      color = (1, 1, 1);
      break;
  }

  while(cube) {
    if(cube getscriptablepartstate("model") == "on") {
      print3d(cube.origin, string, color);
    }

    waitframe();
  }
}

function function_596128becdf13eca(var_af2051f0bc799da2) {
  if(level utility::flag("hr_v_opened")) {
    return;
  }

  level utility::flag_set("hr_v_opened");
  function_2e563ff1483f0c39(0, 1);

  if(!zm_quest::function_b0a5181ebe7bb905()) {
    level callback::add(#"hash_fdb7c9b3f46244da", &function_a26bff79822c02eb);
  }

  level utility::flag_clear("v_puzzle_usable");
  level.var_f4f0b61b1640b63.interact freescriptable();
  function_b730c984f486fbc("right", 0);
  activateworldevent("we_sat_zm_scarab_vhr_idle");
  var_fa401a8a7b0cb947 = utility::getStruct("ven_srm_int");
  var_d4127ece161f3bf5 = (-4235.01, 2083.99, 1513);
  level.var_45e7e2011b0c506d = spawnscriptable(%"hash_fd1010bf5ae7b17", var_d4127ece161f3bf5, var_fa401a8a7b0cb947.angles);
  level.var_45e7e2011b0c506d setscriptablepartstate("base", "on_poo");
  level.var_45e7e2011b0c506d setscriptablepartstate("pool_audio", "idle");

  if(!var_af2051f0bc799da2) {
    playsoundatpos(var_fa401a8a7b0cb947.origin, "evt_scarab_mq_cubepuzzle_wall_open");
    playrumblelooponposition("steady_rumble", var_fa401a8a7b0cb947.origin);
    earthquake(0.25, 8, var_fa401a8a7b0cb947.origin, 4000);
  }

  a_doors = getEntArray("ven_srm_ent", #targetname);

  foreach(door in a_doors) {
    door notsolid();

    if(int(door.script_noteworthy) > 0) {
      var_3c83467b03b6c8e6 = door;
    }
  }

  var_1df428cbe1430bab = rotatevectorinverted(level.var_f4f0b61b1640b63.var_d8548a311cf7ae3f.origin - var_3c83467b03b6c8e6.origin, var_3c83467b03b6c8e6.angles);
  level.var_f4f0b61b1640b63.var_d8548a311cf7ae3f scriptablesetparententity(var_3c83467b03b6c8e6, var_1df428cbe1430bab, (0, 0, 0));
  var_f1be77dc9d0b94af = 5;

  if(var_af2051f0bc799da2) {
    var_f1be77dc9d0b94af = 0.05;
    v_offset = anglesToForward((0, 135, 0)) * 10;
    var_3c83467b03b6c8e6 moveTo(var_3c83467b03b6c8e6.origin + v_offset, var_f1be77dc9d0b94af);
    wait var_f1be77dc9d0b94af;
  } else {
    v_offset = anglesToForward((0, 135, 0)) * 10;
    var_3c83467b03b6c8e6 moveTo(var_3c83467b03b6c8e6.origin + v_offset, 1.5);
    wait 2;
    activateworldevent("we_vfx_hidden_room_door_open_dust_v");
  }

  level.var_f4f0b61b1640b63.var_d8548a311cf7ae3f setscriptablepartstate("sound", "end");
  activateworldevent("we_lgt_secret_room_veytharion");

  if(!var_af2051f0bc799da2) {
    level thread namespace_9d8e359c3b1041e5::droppowerupsharedfunc("free_perk", var_fa401a8a7b0cb947.origin + (0, 0, 32));
  }

  foreach(door in a_doors) {
    door moveTo(door.origin + (0, 0, int(door.script_noteworthy)), var_f1be77dc9d0b94af);
  }

  zm_quest::function_91f9590e98d57ff6(var_fa401a8a7b0cb947.origin, &function_f4ae0c537ce2a427, &function_4e17b571acaf8c96, "hidden");

  if(!zm_quest::function_b0a5181ebe7bb905()) {
    level callback::add("on_round_start", &function_b73edeedad956f71);
  }

  if(!var_af2051f0bc799da2) {
    wait 5.5;
    stopallrumbles();
  }

  level.var_f4f0b61b1640b63 = undefined;
}

function private function_4e17b571acaf8c96(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_f4ae0c537ce2a427(player) {
  if(self.var_b7f49f911660ffc0 || !namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 0)) {
    return;
  }

  self.var_b7f49f911660ffc0 = 1;
  level utility::flag_set("call_the_rains");

  if(level.var_45e7e2011b0c506d) {
    level.var_45e7e2011b0c506d setscriptablepartstate("pool_audio", "activated");
  }

  activateworldevent("we_sat_zm_scarab_vhr_active");
  deactivateworldevent("we_sat_zm_scarab_vhr_idle");
  wait 4;
  activateworldevent("we_sat_zm_scarab_vhr_active_loop");
  level waittill(#"on_round_end");

  if(level.var_45e7e2011b0c506d) {
    level.var_45e7e2011b0c506d setscriptablepartstate("pool_audio", "idle");
  }

  deactivateworldevent("we_sat_zm_scarab_vhr_active");
  deactivateworldevent("we_sat_zm_scarab_vhr_active_loop");
  activateworldevent("we_sat_zm_scarab_vhr_idle");
  self.var_b7f49f911660ffc0 = undefined;
}

function private function_b73edeedad956f71(params) {
  if(level utility::flag("call_the_rains")) {
    level utility::flag_clear("call_the_rains");
    level callback::callback(#"hash_fdb7c9b3f46244da", params);
  }
}

function function_a26bff79822c02eb(params) {
  self notify(#"hash_da9a3b16991524eb");
  self endon(#"hash_da9a3b16991524eb");

  iprintlnbold("<dev string:x3d>");

  namespace_b390d82c7dc91370::function_2a311bb411c253bc();

  while(true) {
    level waittill(#"on_round_end");

    if(!level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
      namespace_b390d82c7dc91370::function_8c76b7030e848cf6();
      return;
    }
  }
}

function function_4837c98d2f12b2bc() {
  trigger = getnoentvolumearray("cals_ch_t", #targetname)[0];

  if(!trigger) {
    return;
  }

  level zm_save::function_1f44a48caae2acbf();

  for(var_f78a8a358290e80b = 0; var_f78a8a358290e80b < 4 && function_a33bd7dd9039f692(1 + var_f78a8a358290e80b); var_f78a8a358290e80b++) {}

  if(var_f78a8a358290e80b == 4) {
    function_15c042a972d1bd3c(1);
    return;
  }

  i = var_f78a8a358290e80b;

  while(i < 4) {
    i++;
    tile = getEnt("cals_ch_" + i, #targetname);
    tile.var_b7b6b076095da147 = tile.origin;
    tile.var_8ce8a6b3be830a39 = tile.origin + (0, 0, 3);
    tile playSound(#"hash_8817bc774fd98ee2");
    tile moveTo(tile.var_8ce8a6b3be830a39, 1);
    tile waittill(#"movedone");

    iprintlnbold("<dev string:x4b>" + i);

    while(true) {
      trigger waittill(#"trigger", player);

      if(!isPlayer(player) || !zm_utility::function_de1e44f3eebff7d(player) || player.inlaststand || player.var_d4289715060904d1) {
        continue;
      }

      b_success = undefined;

      if(player isonground() && distancesquared(player.origin, tile.origin) < 576) {
        player.var_d4289715060904d1 = 1;
        b_success = player function_f3663348c5c3d079(tile, i);

        if(b_success) {
          function_2e563ff1483f0c39(1 + i - 1, 1);
          break;
        }

        continue;
      }

      player.var_d4289715060904d1 = undefined;
    }
  }

  function_15c042a972d1bd3c();
}

function function_15c042a972d1bd3c(var_af2051f0bc799da2) {
  if(level utility::flag("hr_c_opened")) {
    return;
  }

  level utility::flag_set("hr_c_opened");
  level namespace_3a4065374e79757b::function_446e6e39d7feeb7c(["zone_se_temple_finalroom"], #"hash_fbe0dd520b625cb1");
  function_2e563ff1483f0c39(4, 1);
  var_cc9dbb3fbaaec44e = utility::getStruct("cal_srm_mote_spawn");
  level.var_fa70818e51423610 = spawnscriptable(%"hash_fd1010bf5ae7b17", var_cc9dbb3fbaaec44e.origin, var_cc9dbb3fbaaec44e.angles);
  level.var_fa70818e51423610 setscriptablepartstate("base", "on_lan");
  level.var_fa70818e51423610 setscriptablepartstate("lantern_audio", "idle");
  interact = zm_quest::function_91f9590e98d57ff6(var_cc9dbb3fbaaec44e.origin, &function_376e9dfa27fc220a, &function_4e17b571acaf8c96, "hidden");
  interact.var_73fb7d069fe8d933 = var_cc9dbb3fbaaec44e;
  level.var_a49d56295c2c3969 = spawnscriptable(%"hash_1343e719c59033f7", var_cc9dbb3fbaaec44e.origin, var_cc9dbb3fbaaec44e.angles);

  if(!var_af2051f0bc799da2) {
    playrumblelooponposition("steady_rumble", var_cc9dbb3fbaaec44e.origin);
    earthquake(0.25, 8.5, var_cc9dbb3fbaaec44e.origin, 4000);
    activateworldevent("we_vfx_hidden_room_door_open_dust_c");
  }

  level.var_a49d56295c2c3969 utility::function_7c10ea82c1e305b8("idle_fx", "on");
  var_f1be77dc9d0b94af = var_af2051f0bc799da2 ? 0.05 : 5;
  playsoundatpos(var_cc9dbb3fbaaec44e.origin, "evt_scarab_mq_tilepuzzle_wall_open");
  var_67543c1a9fad1136 = getEntArray("cals_srm_ent", #targetname);

  foreach(var_8d35515160df2742 in var_67543c1a9fad1136) {
    var_8d35515160df2742 moveTo(var_8d35515160df2742.origin - (0, 0, 148), var_f1be77dc9d0b94af);
  }

  var_69920889d77b6206 = utility::getStructArray("cal_srm_mote");

  foreach(s_spawn in var_69920889d77b6206) {
    namespace_5d17a4414aff63f6::function_9ff53054c89e44ed(s_spawn);
  }

  if(!var_af2051f0bc799da2) {
    wait 5.5;
    stopallrumbles();
  }
}

function private function_f3663348c5c3d079(tile, var_d40e9ee4eeeb5444) {
  level utility::flag_clear("fail_cal_chal");
  self playRumbleOnEntity("damage_heavy");
  self earthquakeforplayer(0.15, 0.5, tile.origin, 64);
  tile playSound(#"hash_21a22a79b7510ba0");
  tile moveTo(tile.var_b7b6b076095da147, 0.5);
  tile waittill(#"movedone");
  tile.n_hits = 0;
  thread function_9a15041a08636a3b(tile);
  var_ad8b274417815b62 = utility::getStructArray("cals_ch_tg" + var_d40e9ee4eeeb5444);
  a_targets = [];

  foreach(var_5990ce3727e634d1 in var_ad8b274417815b62) {
    scriptable = spawnscriptable(%"hash_5728676741fb6a70", var_5990ce3727e634d1.origin, var_5990ce3727e634d1.angles);
    scriptable namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_8e82ae10532c99b8, 1);
    scriptable.var_8dcdc931f5aca8a7 = tile;
    a_targets[a_targets.size] = scriptable;
  }

  var_170515a1da8772ce = getEntArray("cals_ch_cover_" + var_d40e9ee4eeeb5444, #targetname);

  foreach(var_6b6617bca1869d4d in var_170515a1da8772ce) {
    var_6b6617bca1869d4d hide();
  }

  str_result = level utility::waittill_notify_or_timeout_return("cal_chal_next", 15);

  if(self) {
    var_a393e718f020dc26 = !self.var_d4289715060904d1;
    self.var_d4289715060904d1 = undefined;
  }

  if(str_result != "cal_chal_next" || level utility::flag("fail_cal_chal")) {
    iprintlnbold("<dev string:x5c>" + var_d40e9ee4eeeb5444);

    playsoundatpos(tile.origin, "evt_fail_stinger");

    foreach(var_6b6617bca1869d4d in var_170515a1da8772ce) {
      var_6b6617bca1869d4d show();
    }

    level notify(#"cal_chal_next");

    foreach(target in a_targets) {
      target freescriptable();
    }

    level thread function_1021cb9352ab4ed(tile.origin);
    blocker = createnavbadplacebybounds(tile.origin, (36, 36, 24), tile.angles);
    tile moveTo(tile.var_b7b6b076095da147 - (0, 0, 750), 1.5, 0.1);
    playworldsound(tile.origin, #"hash_ea0886f3ed8cfc9a");
    wait 60;
    playworldsound(tile.origin + (0, 0, 750), #"evt_scarab_mq_tilepuzzle_tile_reset");
    tile moveTo(tile.var_8ce8a6b3be830a39 + (0, 0, 1), 3, 0, 2);
    tile waittill(#"movedone");
    tile moveTo(tile.var_8ce8a6b3be830a39, 0.3, 0.2, 0.1);
    tile waittill(#"movedone");
    destroynavobstacle(blocker);
    return false;
  }

  tile playSound(#"evt_scarab_mq_tilepuzzle_tile_complete");

  iprintlnbold("<dev string:x69>" + var_d40e9ee4eeeb5444);

  return true;
}

function private function_1021cb9352ab4ed(origin) {
  level endon(#"game_ended");
  a_zombies = getaiarrayinradius(origin, 50, "team_two_hundred");

  foreach(zombie in a_zombies) {
    if((!isDefined(zombie.aicategory) || zombie.aicategory == "normal") && !zombie zombie_knockdown::function_19d6107cb6bdff5c()) {
      zombie thread zombie_knockdown::function_6fc167d4a3590991(origin, 200, 30);
      waitframe();
    }
  }
}

function private function_8e82ae10532c99b8(params) {
  if(!isPlayer(params.eattacker) || self.b_hit) {
    return -1;
  }

  params.eattacker playRumbleOnEntity("damage_light");
  self.b_hit = 1;
  self.var_8dcdc931f5aca8a7.n_hits++;

  if(self.var_8dcdc931f5aca8a7.n_hits > 3) {
    level notify(#"cal_chal_next");
  }

  self setscriptablepartstate("base", "hit");
  utility::delaycall(1, &freescriptable);
  return params.idamage;
}

function private function_9a15041a08636a3b(tile) {
  level endon(#"cal_chal_next");

  while(isalive(self) && self isonground() && distancesquared(self.origin, tile.origin) < 576) {
    wait 0.25;
  }

  if(isalive(self)) {
    self.var_d4289715060904d1 = undefined;
  }

  level utility::flag_set("fail_cal_chal");
  level notify(#"cal_chal_next");
}

function private function_71b483f1203e2039(player) {
  var_eb8fc40490886d0a = player points::function_8f0a9502ff7321a();

  if(var_eb8fc40490886d0a >= 400) {
    return true;
  }

  return false;
}

function private function_376e9dfa27fc220a(player) {
  if(self.var_b7f49f911660ffc0 || !namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 0)) {
    return;
  }

  self.var_b7f49f911660ffc0 = 1;
  playworldsound(self.origin, #"hash_cff7bfa3e42e72c1");
  level.var_a49d56295c2c3969 utility::function_7c10ea82c1e305b8("pulse_fx", "on");
  player playRumbleOnEntity("damage_heavy");
  wait 1.5;
  playworldsound(self.origin, #"hash_3dda46959f648cd1");

  for(i = 0; i < 4; i++) {
    s_dest = function_5712d5206a5ce73d();
    level thread function_2a285f77fdca72e3(self.var_73fb7d069fe8d933, s_dest);
    wait randomfloatrange(0.75, 2);
  }

  level.var_fa70818e51423610 setscriptablepartstate("lantern_audio", "off");
  level.var_a49d56295c2c3969 utility::function_7c10ea82c1e305b8("idle_fx", "off");
  level.var_a49d56295c2c3969 utility::function_7c10ea82c1e305b8("pulse_fx", "off");
  level waittill(#"on_round_end");
  level.var_fa70818e51423610 setscriptablepartstate("lantern_audio", "idle");
  level.var_a49d56295c2c3969 utility::function_7c10ea82c1e305b8("idle_fx", "on");
  self.var_b7f49f911660ffc0 = undefined;
}

function function_5712d5206a5ce73d() {
  var_93e602c38b80aa91 = level.var_15313fda32ee3aa3.var_cda555f949bd894f;

  foreach(var_cd04d14a508eda15 in level.var_15313fda32ee3aa3.var_c9b8f22d382189d6) {
    if(!isDefined(var_cd04d14a508eda15.current_struct)) {
      continue;
    }

    if(arraycontains(var_93e602c38b80aa91, var_cd04d14a508eda15.current_struct)) {
      var_93e602c38b80aa91 = arrayremove(var_93e602c38b80aa91, var_cd04d14a508eda15.current_struct);
    }
  }

  if(var_93e602c38b80aa91.size == 0) {
    for(i = 0; i < level.var_15313fda32ee3aa3.var_c9b8f22d382189d6.size; i++) {
      var_793c5ec4f16a018b = level.var_15313fda32ee3aa3.var_c9b8f22d382189d6[i];

      if(var_793c5ec4f16a018b.var_648eef0ab0822c74) {
        continue;
      }

      if(isDefined(var_793c5ec4f16a018b) && isDefined(var_793c5ec4f16a018b.current_struct) && arraycontains(level.var_15313fda32ee3aa3.var_cda555f949bd894f, var_793c5ec4f16a018b.current_struct)) {
        var_93e602c38b80aa91[var_93e602c38b80aa91.size] = var_793c5ec4f16a018b.current_struct;
        var_793c5ec4f16a018b namespace_5d17a4414aff63f6::function_216192e73c3a6da1();
        break;
      }
    }
  }

  return utility::array_random(var_93e602c38b80aa91);
}

function private function_2a285f77fdca72e3(struct, s_dest) {
  var_1057042939a83249 = namespace_5d17a4414aff63f6::function_9ff53054c89e44ed(struct);
  var_1057042939a83249.current_struct = s_dest;
  var_1057042939a83249 utility::function_7c10ea82c1e305b8("extra_explosion_fx", "on");
  var_1057042939a83249 utility::function_7c10ea82c1e305b8("body", "fly_into_forge");
  var_1057042939a83249 endon(#"mote_moving");
  var_1057042939a83249 endon(#"mote_in_use");
  wait 0.5;
  playrumbleonposition("damage_light", struct.origin);
  path = [];
  total_time = 0;

  while(true) {
    if(!isDefined(struct.target)) {
      break;
    }

    if(path.size > 0) {
      var_71d6803b87dffba9 = (randomfloatrange(-50, 50), randomfloatrange(-50, 50), randomfloatrange(-50, 50));
    } else {
      var_71d6803b87dffba9 = (0, 0, 0);
    }

    path[path.size] = struct.origin + var_71d6803b87dffba9;
    var_667a4f7febbf8d4c = utility::getStruct(struct.target, "targetname");
    total_time += distance(struct.origin, var_667a4f7febbf8d4c.origin) / 200;
    struct = var_667a4f7febbf8d4c;
  }

  path[path.size] = s_dest.origin - (0, 0, 10);
  path[path.size] = s_dest.origin;
  var_1057042939a83249.e_mover utility::function_2159dd4196ff4b81(path, total_time, 1, 0, 0, 1, 0.5);

  if(isDefined(var_1057042939a83249) && isDefined(var_1057042939a83249.e_mover)) {
    var_1057042939a83249.e_mover.angles = (0, 0, 0);
    var_1057042939a83249 utility::function_7c10ea82c1e305b8("extra_explosion_fx", "on");
    var_1057042939a83249 namespace_5d17a4414aff63f6::function_af255fa65d6d08f7();
  }
}

function private function_38a6222ef07dc6d6(str_targetname, var_e12f26713e8411c0 = 1) {
  self notify(#"hash_3640a78d8750dbdb");
  self endon(#"hash_3640a78d8750dbdb");
  light = getEnt(str_targetname, #targetname);

  if(!light) {
    return;
  }

  if(!var_e12f26713e8411c0) {
    light function_82bcffd59d3fb411(0);
    return;
  }

  var_2b2ad07bd5ea01f6 = 100;
  n_max = 8000 - var_2b2ad07bd5ea01f6;
  var_f208f4f1a3745e92 = n_max / 20;

  for(i = 0; i < 20; i++) {
    var_2b2ad07bd5ea01f6 += var_f208f4f1a3745e92;
    light function_82bcffd59d3fb411(var_2b2ad07bd5ea01f6);
    wait 0.1;
  }
}

function private function_28ceefcedd6c5cff(params) {
  var_c36117ffab455319 = params[0];

  if(var_c36117ffab455319 == "v") {
    level thread function_596128becdf13eca();
    return;
  }

  if(var_c36117ffab455319 == "c") {
    level thread function_15c042a972d1bd3c();
    return;
  }

  level thread function_596128becdf13eca();
  level thread function_15c042a972d1bd3c();
}

function private function_68aeb41a854a3fe6() {
  devgui::function_9082edeb5db93280("<dev string:x79>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x98>", "<dev string:xb4>", &function_3ba91fd22410e773);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc1>", "<dev string:xe1>", &function_c460441c81f2cb71);
  devgui::function_77df7fe7dd273e10();
}

function private function_3ba91fd22410e773() {
  player = level.players[0];

  if(!level.var_f4f0b61b1640b63 || !level.var_f4f0b61b1640b63.var_2aa517a1174d109c.size) {
    iprintlnbold("<dev string:x101>");
    return;
  }

  if(!isDefined(level.var_f4f0b61b1640b63.var_b43429303fec68d7)) {
    level.var_f4f0b61b1640b63.var_b43429303fec68d7 = 0;
  }

  n_index = level.var_f4f0b61b1640b63.var_b43429303fec68d7 % level.var_f4f0b61b1640b63.var_2aa517a1174d109c.size;
  cube = level.var_f4f0b61b1640b63.var_2aa517a1174d109c[n_index];
  v_forward = anglesToForward(cube.angles);
  v_dest = cube.origin + v_forward * 60;
  player setOrigin(v_dest);
  level.var_f4f0b61b1640b63.var_b43429303fec68d7 = (n_index + 1) % level.var_f4f0b61b1640b63.var_2aa517a1174d109c.size;
  iprintlnbold("<dev string:x11f>" + n_index + 1 + "<dev string:x133>" + level.var_f4f0b61b1640b63.var_2aa517a1174d109c.size);
}

function private function_c460441c81f2cb71() {
  level thread function_15c042a972d1bd3c();
  var_83f691373139a53a = utility::getStruct("<dev string:x137>");
  var_83f691373139a53a.var_73fb7d069fe8d933 = var_83f691373139a53a;
  var_83f691373139a53a.var_b7f49f911660ffc0 = undefined;
  var_83f691373139a53a function_376e9dfa27fc220a(level.players[0]);
}

# /