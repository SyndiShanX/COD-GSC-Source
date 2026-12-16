/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\field_upgrades\field_upgrades_energy_mine.gsc
***************************************************************************/

#using script_16ea1b94f0f381b3;
#using script_2b51dca51198db31;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\equipmentroundscaling.gsc;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\supers;

#namespace namespace_4ace059a22241a23;

function private autoexec __init__system__() {
  system::register(#"energy_mine", undefined, undefined, &init);
}

function init() {
  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_energy_mine");

  if(!isDefined(superbundle)) {
    return;
  }

  level._effect["energy_mine_stationary"] = loadfxasset("vfx_jup_ob_gameplay_zm_fld_energy_mine_lvl1_orb");
  level._effect["energy_mine_explosion1"] = loadfxasset("vfx_t10_gameplay_zm_fld_energy_mine_lvl1_activate");
  level._effect["energy_mine_explosion3"] = loadfxasset("vfx_jup_ob_gameplay_zm_fld_energy_mine_lvl5_activate");
  level._effect["energy_mine_explosion4"] = loadfxasset("vfx_t10_gameplay_zm_fld_energy_mine_lvl5_activate_fre_boost");
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_energy_mine", &function_b5e3040c706be183, &function_2b2aebdbe4c31672, &function_86d628850f4f36c6, &function_985cbaadae8a7e56, undefined, &function_b5e3040c706be183);
  supers_mp::registersuperextraweapon("super_energy_mine", "energy_mine_ball_mp");
  utility::registersharedfunc(#"hash_164d868b715756f5", #"hash_74e2166164e298df", &function_6896d1c4a283bd40);
  level.var_514a41bbe88f801d = [];

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3a>", "<dev string:x4b>");
  devgui::add_devgui_command("<dev string:x78>", "<dev string:x8c>");
  devgui::function_77df7fe7dd273e10();

  sweapon = undefined;

  if(isDefined(level.weaponmetadata[%"energy_mine"])) {
    if(!isDefined(level.weaponmetadata[%"energy_mine"].weaponobj)) {
      sweapon = makeweapon(level.weaponmetadata[%"energy_mine"].weapon);
      level.weaponmetadata[%"energy_mine"].weaponobj = sweapon;
    } else {
      sweapon = level.weaponmetadata[%"energy_mine"].weaponobj;
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0) && isDefined(sweapon)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", sweapon.basename, &on_killed_medal);
  }
}

function function_b5e3040c706be183() {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_high_capacity") && !isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::giveperk("specialty_overcharge_field_upgrade");
  }
}

function function_2b2aebdbe4c31672() {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_high_capacity") && isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::removeperk("specialty_overcharge_field_upgrade");
  }
}

function function_86d628850f4f36c6() {
  bundle = level.var_926e98bf69477553["super_energy_mine"];

  if(isDefined(bundle)) {
    var_8d527610348edb8d = bundle.offhandweapon;
    deploysuccess = field_upgrades::function_82a172dd661bf010(var_8d527610348edb8d, "super_energy_mine");

    if(deploysuccess) {
      callback::callback("energy_mine_fired");
      self.var_ab46fdea97c93ccd = 0;

      if(!utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_carousel")) {
        if(bundle.var_8b9eade13fbfb044 && !callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
          callback::add(#"hash_c01295ba6fceedef", &cancel);
        }

        thread function_545972d8c3c735e3();
      }

      return true;
    }
  }

  return false;
}

function function_985cbaadae8a7e56(fromdeath, attacker) {
  return false;
}

function private cancel(params) {
  self notify(#"hash_398875fd90cd5091");

  if(self.var_dfd1f99267e37c7) {
    function_a952d33ae79d78ff(self.var_dfd1f99267e37c7);
    self.var_dfd1f99267e37c7 = undefined;
  }

  if(isarray(self.var_514a41bbe88f801d)) {
    foreach(var_6fdd2f80be44e1bf in self.var_514a41bbe88f801d) {
      var_6fdd2f80be44e1bf notify(#"hash_4dc7aca5f3cc4b43");
      function_a952d33ae79d78ff(var_6fdd2f80be44e1bf);
    }

    self.var_514a41bbe88f801d = undefined;
  }
}

function function_545972d8c3c735e3() {
  level endon(#"game_ended");
  currentweapon = self getcurrentweapon();

  if(!currentweapon.isdualwield) {
    self setscriptablepartstate("wand_fx", "wand_on_energy_mine", 0);
  }

  function_4813981d2fcd93d();
}

function function_4813981d2fcd93d() {
  self endon(#"hash_398875fd90cd5091");
  forward = anglesToForward(self getplayerangles());
  var_bdd4cb6e363cdd81 = "energy_mine_ball_mp";
  result = vehicle::is_in_vehicle();

  if(result) {
    seatid = vehicle_occupancy::function_338f50d73ebf6fe4(self.vehicle, self);
    data = vehicle_occupancy::function_759b1ac7685fb992(self.vehicle, self, seatid);

    if(isDefined(data.origin)) {
      location = data.origin;
      self.var_dfd1f99267e37c7 = function_7cec33c69b90d56a(location, forward * 1, var_bdd4cb6e363cdd81);
    } else {
      location = self.vehicle.origin + (0, 0, 10);
      self.var_dfd1f99267e37c7 = function_7cec33c69b90d56a(location, forward * 1, var_bdd4cb6e363cdd81);
    }
  } else {
    upvector = (0, 0, 1);
    var_d97b6d1cae515316 = 10;
    var_9ee1fd1c9c6aaba8 = 30;
    var_c1ccbf4cfe217a83 = 400;
    origin = self gettagorigin("j_wrist_le", 1);

    if(!isDefined(origin)) {
      origin = self gettagorigin("tag_accessory_left");
    }

    var_1efb0219d589ac0e = origin + upvector * var_d97b6d1cae515316 + forward * var_9ee1fd1c9c6aaba8;
    var_8eb93aaf975c2c0d = forward * var_c1ccbf4cfe217a83 + self getvelocity();
    self.var_dfd1f99267e37c7 = function_7cec33c69b90d56a(var_1efb0219d589ac0e, var_8eb93aaf975c2c0d, var_bdd4cb6e363cdd81);
  }

  var_6fdd2f80be44e1bf = self.var_dfd1f99267e37c7;

  if(isDefined(var_6fdd2f80be44e1bf)) {
    var_76ebd6ade9c8fd2b = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_spire"));
    var_1057dcb625b718ca = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_smart_mine"));
    var_6fdd2f80be44e1bf function_c915df19dca16ca3();

    if(self && !isalive(self)) {
      function_a952d33ae79d78ff(var_6fdd2f80be44e1bf);
      return 0;
    }

    if(var_76ebd6ade9c8fd2b) {
      spawnorigin = var_6fdd2f80be44e1bf.origin;
      utility::callsharedfunc(#"zombie", #"energy_mine_spire", spawnorigin);

      if(isDefined(var_6fdd2f80be44e1bf.var_212f34c4bfd68c6e)) {
        var_6fdd2f80be44e1bf.var_212f34c4bfd68c6e delete();
      }

      if(isDefined(var_6fdd2f80be44e1bf) && isDefined(var_6fdd2f80be44e1bf.scriptable)) {
        var_6fdd2f80be44e1bf.scriptable freescriptable();
      }

      if(isDefined(var_6fdd2f80be44e1bf)) {
        var_6fdd2f80be44e1bf delete();
        self.var_dfd1f99267e37c7 = undefined;
      }
    } else if(var_1057dcb625b718ca) {
      newent = var_6fdd2f80be44e1bf function_970f23549c6c00bf();

      if(isDefined(newent)) {
        var_fdbcde7a8815fea7 = spawnStruct();
        var_fdbcde7a8815fea7.player = self;
        var_fdbcde7a8815fea7.ref = "super_energy_mine";
        newent callback::callback("base_energy_mine_landed", var_fdbcde7a8815fea7);
        var_fdbcde7a8815fea7.subtype = "smart";
        newent callback::callback("energy_mine_subtype_landed", var_fdbcde7a8815fea7);
      }

      if(!isDefined(newent)) {
        function_a952d33ae79d78ff(var_6fdd2f80be44e1bf);
        return 0;
      }

      if(isDefined(var_6fdd2f80be44e1bf)) {
        var_6fdd2f80be44e1bf delete();
        self.var_dfd1f99267e37c7 = undefined;
      }

      var_6fdd2f80be44e1bf = newent;
      var_6fdd2f80be44e1bf.team = self.team;
      var_6fdd2f80be44e1bf thread function_c62f46831f3f5363();

      if(!isDefined(self.var_514a41bbe88f801d)) {
        self.var_514a41bbe88f801d = [];
      }

      self.var_514a41bbe88f801d[self.var_514a41bbe88f801d.size] = var_6fdd2f80be44e1bf;
      level.var_514a41bbe88f801d[level.var_514a41bbe88f801d.size] = var_6fdd2f80be44e1bf;
      utility::callsharedfunc(#"zombie", #"energy_mine_smart_mine", var_6fdd2f80be44e1bf);
    } else {
      newent = var_6fdd2f80be44e1bf function_970f23549c6c00bf();

      if(isDefined(newent)) {
        var_fdbcde7a8815fea7 = spawnStruct();
        var_fdbcde7a8815fea7.player = self;
        var_fdbcde7a8815fea7.ref = "super_energy_mine";
        newent callback::callback("base_energy_mine_landed", var_fdbcde7a8815fea7);
        var_f4c4aa84e3b5bdcd = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_scatter_mine"));

        if(var_f4c4aa84e3b5bdcd) {
          callback::callback("energy_mine_scatter_started", {
            #ref: "super_energy_mine", #player: self
          });
        }

        var_fdbcde7a8815fea7.subtype = var_f4c4aa84e3b5bdcd ? "scatter" : "base";
        newent callback::callback("energy_mine_subtype_landed", var_fdbcde7a8815fea7);
      }

      if(!isDefined(newent)) {
        function_a952d33ae79d78ff(var_6fdd2f80be44e1bf);
        return 0;
      }

      if(isDefined(var_6fdd2f80be44e1bf)) {
        var_6fdd2f80be44e1bf delete();
        self.var_dfd1f99267e37c7 = undefined;
      }

      var_6fdd2f80be44e1bf = newent;
      var_6fdd2f80be44e1bf.team = self.team;
      var_6fdd2f80be44e1bf thread function_c62f46831f3f5363();
      thread function_d8a99b09669dec77(var_6fdd2f80be44e1bf);

      if(!isDefined(self.var_514a41bbe88f801d)) {
        self.var_514a41bbe88f801d = [];
      }

      self.var_514a41bbe88f801d[self.var_514a41bbe88f801d.size] = var_6fdd2f80be44e1bf;
      level.var_514a41bbe88f801d[level.var_514a41bbe88f801d.size] = var_6fdd2f80be44e1bf;
    }

    return;
  }

  function_a952d33ae79d78ff(var_6fdd2f80be44e1bf);
  assertmsg(var_bdd4cb6e363cdd81 + "<dev string:xbc>");
  return 0;
}

function private function_a952d33ae79d78ff(var_6fdd2f80be44e1bf) {
  if(isarray(self.var_514a41bbe88f801d) && var_6fdd2f80be44e1bf) {
    self.var_514a41bbe88f801d = arrayremove(self.var_514a41bbe88f801d, var_6fdd2f80be44e1bf);
  }

  if(!isPlayer(self) && isarray(level.var_514a41bbe88f801d) && var_6fdd2f80be44e1bf) {
    level.var_514a41bbe88f801d = arrayremove(level.var_514a41bbe88f801d, var_6fdd2f80be44e1bf);
  }

  if(var_6fdd2f80be44e1bf.var_212f34c4bfd68c6e) {
    var_6fdd2f80be44e1bf.var_212f34c4bfd68c6e delete();
  }

  if(isDefined(var_6fdd2f80be44e1bf) && isDefined(var_6fdd2f80be44e1bf.scriptable)) {
    var_6fdd2f80be44e1bf.scriptable freescriptable();
  }

  if(var_6fdd2f80be44e1bf) {
    var_6fdd2f80be44e1bf delete();
    var_6fdd2f80be44e1bf = undefined;
  }

  if(!isPlayer(self)) {
    return;
  }

  bundle = level.var_926e98bf69477553["super_energy_mine"];

  if(bundle.var_8b9eade13fbfb044 && (!isarray(self.var_514a41bbe88f801d) || self.var_514a41bbe88f801d.size == 0) && callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }
}

function private function_6896d1c4a283bd40() {
  level function_a952d33ae79d78ff(self);
}

function private function_7cec33c69b90d56a(location, var_8eb93aaf975c2c0d, var_bdb5ee0e261f1a32) {
  var_6fdd2f80be44e1bf = magicgrenademanual(var_bdb5ee0e261f1a32, location, var_8eb93aaf975c2c0d, 99999, self);
  var_6fdd2f80be44e1bf.var_9eb0e951b21fa1ff = 1;
  var_d50054fc3bb38f83 = spawnscriptable("super_energymine_ball", var_6fdd2f80be44e1bf.origin);
  var_d50054fc3bb38f83 scriptablesetparententity(var_6fdd2f80be44e1bf);
  var_6fdd2f80be44e1bf.scriptable = var_d50054fc3bb38f83;
  var_6fdd2f80be44e1bf.scriptable setscriptablepartstate("audio", "fired");
  return var_6fdd2f80be44e1bf;
}

function private function_c62f46831f3f5363() {
  movingplatforminfo = utility::function_7c45b71b8e0d3cff();

  if(isDefined(movingplatforminfo) && isDefined(movingplatforminfo.groundent) && isDefined(movingplatforminfo.localorigin) && isDefined(movingplatforminfo.localangles)) {
    if(isDefined(self.linkedparent)) {
      self.linkedparent linkTo(movingplatforminfo.groundent, "", movingplatforminfo.localorigin, movingplatforminfo.localangles);
      return;
    }

    self linkTo(movingplatforminfo.groundent, "", movingplatforminfo.localorigin, movingplatforminfo.localangles);
  }
}

function function_c915df19dca16ca3() {
  self endon(#"death");
  level endon(#"game_ended");
  var_181b14bb07adf969 = self.origin + (1, 1, 1);
  var_fd3661837ef84f7f = undefined;

  while(true) {
    var_9ea2aedbb79faf73 = utility::function_7c45b71b8e0d3cff();

    if(isDefined(var_9ea2aedbb79faf73)) {
      if(!isDefined(var_fd3661837ef84f7f)) {
        var_fd3661837ef84f7f = var_9ea2aedbb79faf73.worldorigin;
      }

      var_ee9151b9ea94d147 = self.origin - var_181b14bb07adf969;
      var_1217a697fd9e2801 = var_9ea2aedbb79faf73.worldorigin - var_fd3661837ef84f7f;

      if(distancesquared(var_1217a697fd9e2801, var_ee9151b9ea94d147) > 0) {
        var_181b14bb07adf969 = self.origin;
        var_fd3661837ef84f7f = var_9ea2aedbb79faf73.worldorigin;
      } else {
        break;
      }
    } else if(distancesquared(self.origin, var_181b14bb07adf969) > 0) {
      var_181b14bb07adf969 = self.origin;
    } else {
      break;
    }

    wait 0.4;
  }
}

function function_970f23549c6c00bf() {
  self endon(#"death");

  if(!isDefined(self)) {
    return;
  }

  offset = (0, 0, 0);
  ent = utility::spawn_tag_origin(self.origin + offset, (0, 0, 0));
  ent show();
  var_d50054fc3bb38f83 = self.scriptable;
  var_d50054fc3bb38f83 scriptableclearparententity();
  waitframe();
  var_d50054fc3bb38f83 scriptablesetparententity(ent);
  ent.scriptable = var_d50054fc3bb38f83;
  ent.scriptable setscriptablepartstate("audio", "planted");
  ent play_vfx("energy_mine_stationary");
  return ent;
}

function function_d8a99b09669dec77(var_6fdd2f80be44e1bf) {
  var_6fdd2f80be44e1bf endon(#"death");
  var_f6a8fadde02a1385 = function_c287671a696a9f67("energy_mine_deploy_limit");

  if(isDefined(var_f6a8fadde02a1385)) {
    if(!isDefined(self.var_57436ea3d87868a1)) {
      self.var_57436ea3d87868a1 = [];
    }

    self.var_57436ea3d87868a1[self.var_57436ea3d87868a1.size] = var_6fdd2f80be44e1bf;

    if(self.var_57436ea3d87868a1.size > var_f6a8fadde02a1385) {
      var_ff4f266f87210854 = utility::array_get_first_item(self.var_57436ea3d87868a1);

      if(isDefined(var_ff4f266f87210854)) {
        var_ff4f266f87210854.var_ab7ed321b7eab6e3 = 1;
        self.var_57436ea3d87868a1 = arrayremove(self.var_57436ea3d87868a1, var_ff4f266f87210854);
      }
    }

    params = {
      #var_6fdd2f80be44e1bf: var_6fdd2f80be44e1bf
    };
    callback::callback("energy_mine_ball_spawned", params);
  }

  var_ea1ecf4f46089b63 = 0.6;
  var_fec056fdf1d8fbe9 = 1;
  var_bac341e41f9c413f = function_c287671a696a9f67("energy_mine_ai_proximity_distance");
  var_6fdd2f80be44e1bf function_b9fadf90493f85a(self, var_bac341e41f9c413f);
  var_6fdd2f80be44e1bf.tripped = 1;
  var_6fdd2f80be44e1bf.scriptable setscriptablepartstate("audio", "tripped");
  var_f4c4aa84e3b5bdcd = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_scatter_mine"));

  if(isDefined(var_6fdd2f80be44e1bf.var_212f34c4bfd68c6e)) {
    var_6fdd2f80be44e1bf.var_212f34c4bfd68c6e delete();
  }

  if(var_f4c4aa84e3b5bdcd) {
    if(isDefined(var_6fdd2f80be44e1bf)) {
      var_6fdd2f80be44e1bf stop_vfx("energy_mine_stationary");
      var_6fdd2f80be44e1bf play_vfx("energy_mine_explosion1");
      wait var_ea1ecf4f46089b63;

      if(isPlayer(self)) {
        if(isDefined(var_6fdd2f80be44e1bf) && isDefined(var_6fdd2f80be44e1bf.scriptable)) {
          var_6fdd2f80be44e1bf.scriptable setscriptablepartstate("audio", "explosion");
        }

        if(isDefined(var_6fdd2f80be44e1bf)) {
          var_6fdd2f80be44e1bf childthread function_8ad36b9f50d770db(self);
        }
      }
    }

    wait var_ea1ecf4f46089b63;

    if(isDefined(var_6fdd2f80be44e1bf.var_2c3d88b57e7c5da3)) {
      var_6fdd2f80be44e1bf.var_2c3d88b57e7c5da3 notify(#"end_siren_attractor");
    }

    utility::callsharedfunc(#"zombie", #"energy_mine_scatter", var_6fdd2f80be44e1bf.origin);
    wait var_fec056fdf1d8fbe9;

    if(isDefined(self.var_57436ea3d87868a1) && isDefined(var_6fdd2f80be44e1bf)) {
      self.var_57436ea3d87868a1 = arrayremove(self.var_57436ea3d87868a1, var_6fdd2f80be44e1bf);
    }

    function_a952d33ae79d78ff(var_6fdd2f80be44e1bf);
    return;
  }

  if(isDefined(var_6fdd2f80be44e1bf)) {
    var_6fdd2f80be44e1bf stop_vfx("energy_mine_stationary");

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_frequency_boost")) {
      var_6fdd2f80be44e1bf play_vfx("energy_mine_explosion4");
    } else {
      var_6fdd2f80be44e1bf play_vfx("energy_mine_explosion3");
    }

    wait var_ea1ecf4f46089b63;

    if(isPlayer(self)) {
      if(isDefined(var_6fdd2f80be44e1bf) && isDefined(var_6fdd2f80be44e1bf.scriptable)) {
        var_6fdd2f80be44e1bf.scriptable setscriptablepartstate("audio", "explosion");
      }

      if(isDefined(var_6fdd2f80be44e1bf)) {
        var_6fdd2f80be44e1bf childthread function_8ad36b9f50d770db(self);
      }
    }

    var_f667b5279d77acd9 = function_c287671a696a9f67("energy_mine_base_extra_explosion");

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_frequency_boost")) {
      var_f667b5279d77acd9 += 1;
    }

    for(i = 0; i < var_f667b5279d77acd9; i++) {
      wait var_fec056fdf1d8fbe9;

      if(isPlayer(self)) {
        if(isDefined(var_6fdd2f80be44e1bf) && isDefined(var_6fdd2f80be44e1bf.scriptable)) {
          var_6fdd2f80be44e1bf.scriptable setscriptablepartstate("audio", "explosion");
        }

        if(isDefined(var_6fdd2f80be44e1bf)) {
          var_6fdd2f80be44e1bf childthread function_8ad36b9f50d770db(self);
        }

        continue;
      }

      break;
    }

    if(isDefined(var_6fdd2f80be44e1bf.var_2c3d88b57e7c5da3)) {
      var_6fdd2f80be44e1bf.var_2c3d88b57e7c5da3 notify(#"end_siren_attractor");
    }

    callback::callback("energy_mine_delay_ended", {
      #var_47c3df8697d4f26: var_6fdd2f80be44e1bf, #delay_time: var_fec056fdf1d8fbe9, #ref: "super_energy_mine"});
    wait var_fec056fdf1d8fbe9;

    if(isPlayer(self)) {
      if(isDefined(self.var_57436ea3d87868a1) && isDefined(var_6fdd2f80be44e1bf)) {
        self.var_57436ea3d87868a1 = arrayremove(self.var_57436ea3d87868a1, var_6fdd2f80be44e1bf);
      }

      function_a952d33ae79d78ff(var_6fdd2f80be44e1bf);
      return;
    }

    if(isDefined(var_6fdd2f80be44e1bf)) {
      if(var_6fdd2f80be44e1bf.var_212f34c4bfd68c6e) {
        var_6fdd2f80be44e1bf.var_212f34c4bfd68c6e delete();
      }

      if(isDefined(var_6fdd2f80be44e1bf) && isDefined(var_6fdd2f80be44e1bf.scriptable)) {
        var_6fdd2f80be44e1bf.scriptable freescriptable();
      }

      if(var_6fdd2f80be44e1bf) {
        var_6fdd2f80be44e1bf delete();
      }
    }
  }
}

function function_b9fadf90493f85a(e_player, n_radius, var_e356b6c51eb4ed14 = 0) {
  self endon(#"death");

  while(true) {
    if(!isPlayer(e_player)) {
      return;
    }

    if(self.var_ab7ed321b7eab6e3) {
      return;
    }

    var_317a1fff030a6aa1 = e_player function_e641b1ead55d1b6b(n_radius, self.origin, 0);
    var_563c84cd7c4fb595 = e_player function_557ca61ba8c7e6f9(n_radius, self.origin);

    if(var_317a1fff030a6aa1.size > 0) {
      foreach(target in var_317a1fff030a6aa1) {
        if(target.aicategory == "special" || target.aicategory == "elite" || target.aicategory == "hvt") {
          return;
        }
      }
    }

    if(var_e356b6c51eb4ed14 > 0) {
      if(var_317a1fff030a6aa1.size >= var_e356b6c51eb4ed14 || var_563c84cd7c4fb595.size >= var_e356b6c51eb4ed14) {
        return;
      }
    } else if(var_317a1fff030a6aa1.size || var_563c84cd7c4fb595.size) {
      return;
    }

    waitframe();
  }
}

function function_503f063c1aed8cce(var_e7b645d747b24dab, params) {
  if(isDefined(params.player) && isDefined(params.vehicle)) {
    if(!params.vehicle utility::ent_flag_exist("convoy_energy_mine_stopped")) {
      params.player callback::callback("energy_mine_convoy_stopped", params);
      params.vehicle utility::ent_flag_init("convoy_energy_mine_stopped");
    }

    if(var_e7b645d747b24dab >= params.vehicle.health || isDefined(params.vehicle.burningdown)) {
      params.vehicle utility::ent_flag_init("energy_mine_kill");
    }
  }
}

function function_8ad36b9f50d770db(player) {
  self endon(#"hash_4dc7aca5f3cc4b43");

  if(!isPlayer(player)) {
    return;
  }

  var_d0a9d177707a4448 = self.origin;
  var_4222ba307df1d46d = spawnStruct();

  if(!isDefined(level.energy_mine_vehicle_throttle)) {
    level.energy_mine_vehicle_throttle = throttle::throttle_initialize("energy_mine_vehicle_throttle", 1, level.framedurationseconds);
  }

  var_a134472124fa2713 = spawnStruct();

  if(!isDefined(level.energy_mine_ai_throttle)) {
    level.energy_mine_ai_throttle = throttle::throttle_initialize("energy_mine_ai_throttle", 1, level.framedurationseconds);
  }

  var_9875e4b080fe8141 = function_c287671a696a9f67("energy_mine_explosion_radius");
  sweapon = "none";

  if(isDefined(level.weaponmetadata[%"energy_mine"])) {
    if(!isDefined(level.weaponmetadata[%"energy_mine"].weaponobj)) {
      sweapon = makeweapon(level.weaponmetadata[%"energy_mine"].weapon);
      level.weaponmetadata[%"energy_mine"].weaponobj = sweapon;
    } else {
      sweapon = level.weaponmetadata[%"energy_mine"].weaponobj;
    }
  }

  var_e7b645d747b24dab = function_c287671a696a9f67("energy_mine_env_damage");
  self radiusdamage(var_d0a9d177707a4448, var_9875e4b080fe8141, var_e7b645d747b24dab, var_e7b645d747b24dab, player, "MOD_EXPLOSIVE", sweapon, 1);
  vehicles = vehicle_getarrayinradius(var_d0a9d177707a4448, var_9875e4b080fe8141);
  var_1c6810b516e22b44 = spawnStruct();
  var_1c6810b516e22b44.player = player;

  foreach(vehicle in vehicles) {
    if(isDefined(vehicle)) {
      var_1c6810b516e22b44.vehicle = vehicle;
      var_f701773818298fb4 = 1;

      if(isPlayer(vehicle.owner)) {
        if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
          var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, vehicle.owner);
        }
      }

      if(!var_f701773818298fb4) {
        continue;
      }

      if(isDefined(vehicle.owner) && isDefined(vehicle.owner.team) && isDefined(self.team) && vehicle.owner.team != self.team) {
        function_503f063c1aed8cce(var_e7b645d747b24dab, var_1c6810b516e22b44);
      } else if(isDefined(vehicle.team) && vehicle.team != player.team) {
        function_503f063c1aed8cce(var_e7b645d747b24dab, var_1c6810b516e22b44);
      }

      if(isDefined(self) && isDefined(var_d0a9d177707a4448) && isDefined(sweapon) && isPlayer(player)) {
        vehicle dodamage(var_e7b645d747b24dab, var_d0a9d177707a4448, player, self, "MOD_EXPLOSIVE", sweapon);
      }
    }

    throttle::throttle_wait_in_queue(level.energy_mine_vehicle_throttle, var_4222ba307df1d46d);
  }

  turrets = player function_557ca61ba8c7e6f9(var_9875e4b080fe8141, var_d0a9d177707a4448);

  foreach(turret in turrets) {
    if(isDefined(turret)) {
      turret dodamage(turret.maxhealth, var_d0a9d177707a4448, player, self, "MOD_EXPLOSIVE", sweapon);
    }
  }

  var_aa450e92420bce = 0;
  var_317a1fff030a6aa1 = player function_e641b1ead55d1b6b(var_9875e4b080fe8141, var_d0a9d177707a4448, 1);
  var_db10cd1ee78074df = function_c287671a696a9f67("energy_mine_ai_soldier_damage") ?? 100;
  var_12041ab62206c8f9 = function_c287671a696a9f67("energy_mine_ai_base_damage_percent") ?? 2.5;
  var_ad0b57921bc96bf4 = function_c287671a696a9f67("energy_mine_ai_minumum_damage") ?? 50;
  var_375c3e35770652f = 0;

  foreach(ai in var_317a1fff030a6aa1) {
    damage = 0;
    var_9d8e21d3683980ea = 0;

    if(ai && (ai.type == "human" || ai.unittype == "soldier")) {
      damage = var_db10cd1ee78074df;
    } else {
      round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(var_d0a9d177707a4448);
      zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
      damage = int(zombie_base_health * var_12041ab62206c8f9);
      var_9d8e21d3683980ea = 1;
    }

    if(damage == 0) {
      current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(var_d0a9d177707a4448);
      var_5454f57201136c19 = function_c287671a696a9f67("energy_mine_env_damage");
      damage = namespace_35d7a88a59082733::function_4a6cf9bafc91e53(var_5454f57201136c19, current_round, "frag_grenade", ai.aicategory, ai.maxhealth, ai.var_a03f571fe06a52b8);
    }

    if(function_c287671a696a9f67("energy_mine_enable_player_damage")) {
      if(isPlayer(ai)) {
        damage = function_c287671a696a9f67("energy_mine_player_damage");
      }
    }

    hitlocation = ai function_6b34dc2d7d76b823();

    if(damage >= ai.health && !isPlayer(ai)) {
      ai utility::ent_flag_init("energy_mine_kill");
      ai utility::ent_flag_set("energy_mine_kill");
      ai val::set("insta_kill", "kill_on_damage", 1);
      ai val::set("zm_allow_give_super_point", "allow_give_super_point", 0);

      if(isPlayer(player) && utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
        player utility::callsharedfunc(#"medal", #"track_rapid_kill", "energy_mine", sweapon);
      }
    }

    if(damage < var_ad0b57921bc96bf4) {
      damage = var_ad0b57921bc96bf4;
    }

    idflags = 536936448 | (var_9d8e21d3683980ea ? 1073741824 : 0);
    ai dodamage(damage, ai.var_c3680fdb0b9459a2 ?? ai.origin, player, self, "MOD_EXPLOSIVE", sweapon, hitlocation, undefined, idflags);
    ai.var_c3680fdb0b9459a2 = undefined;

    if(!isalive(ai) && !ai.var_33df89471a965163) {
      ai.var_33df89471a965163 = 1;
      v_dir = ai.origin - var_d0a9d177707a4448;
      var_24ed309d808c077a = ai getcorpseentity();

      if(var_375c3e35770652f < 5) {
        if(isDefined(var_24ed309d808c077a)) {
          var_12bed86b076c8833 = clamp(v_dir[0] * 5000, -5000, 5000);
          var_12bed76b076c8600 = clamp(v_dir[1] * 5000, -5000, 5000);
          var_12beda6b076c8c99 = clamp((v_dir[2] + 150) * 5000, 0, 5000);
          v_launch = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
          var_24ed309d808c077a startragdollfromimpact("torso_lower", v_launch);
          var_375c3e35770652f++;
        }
      }
    }

    throttle::throttle_wait_in_queue(level.energy_mine_ai_throttle, var_a134472124fa2713);
    var_aa450e92420bce++;

    if(var_aa450e92420bce == 3) {
      var_aa450e92420bce = 0;
      waitframe();
    }
  }

  var_320758f2946bf86 = damage_utility::function_cf1c753aefa70ea1(player.team);
  var_aa450e92420bce = 0;
  var_257031d3a591e483 = var_9875e4b080fe8141 * var_9875e4b080fe8141;

  foreach(ent in var_320758f2946bf86) {
    if(distancesquared(ent.origin, var_d0a9d177707a4448) <= var_257031d3a591e483) {
      damage = 0;
      var_9d8e21d3683980ea = 0;
      round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(var_d0a9d177707a4448);
      zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
      damage = int(zombie_base_health * var_12041ab62206c8f9);
      var_9d8e21d3683980ea = 1;

      if(damage == 0) {
        current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(var_d0a9d177707a4448);
        var_5454f57201136c19 = function_c287671a696a9f67("energy_mine_env_damage");
        damage = namespace_35d7a88a59082733::function_4a6cf9bafc91e53(var_5454f57201136c19, current_round, "frag_grenade");
      }

      idflags = 536936448 | (var_9d8e21d3683980ea ? 1073741824 : 0);
      ent dodamage(damage, ent.origin, player, self, "MOD_EXPLOSIVE", sweapon, hitlocation, undefined, idflags);
      throttle::throttle_wait_in_queue(level.energy_mine_ai_throttle, var_a134472124fa2713);
      var_aa450e92420bce++;

      if(var_aa450e92420bce == 3) {
        var_aa450e92420bce = 0;
        waitframe();
      }
    }
  }
}

function function_689c49c2f68e773f(player, var_317a1fff030a6aa1, v_origin) {
  var_7f3cf1897bbf6846 = 3;

  foreach(ai in var_317a1fff030a6aa1) {
    if(!isalive(ai)) {
      continue;
    }

    ai thread function_e58ba5c20dc935cc(var_7f3cf1897bbf6846);
    ai zombie_stun::stun_ai(var_7f3cf1897bbf6846);
    waitframe();
  }
}

function private function_6b34dc2d7d76b823() {
  if(self.aicategory == "boss") {
    return;
  }

  hitlocation = "none";

  if(isDefined(self.metabones)) {
    var_caf4e9a8e6600876 = [];
    metabones_def = metabone::get_metabones_def(self.metabones.bundle_name);

    if(isDefined(metabones_def)) {
      foreach(metabone in metabones_def.metabones) {
        if(!self.metabones.info[metabone.name].is_active) {
          continue;
        }

        if(metabone::is_metabone_destroyed(metabone.name)) {
          continue;
        }

        if(!isDefined(metabone.hitlocations)) {
          continue;
        }

        foreach(metabone_hit_loc in metabone.hitlocations) {
          var_caf4e9a8e6600876[var_caf4e9a8e6600876.size] = metabone_hit_loc.hitlocation;
        }
      }

      if(var_caf4e9a8e6600876.size > 0) {
        hitlocation = var_caf4e9a8e6600876[randomintrange(0, var_caf4e9a8e6600876.size)];
      }
    }
  }

  if(hitlocation == "head" || hitlocation == "neck" || hitlocation == "helmet") {
    hitlocation = "none";
  }

  return hitlocation;
}

function function_e641b1ead55d1b6b(n_radius, v_origin, var_785b9da2e4305e41) {
  var_e882fc9221aebb17 = physics_querypoint(v_origin, n_radius, trace::create_character_contents(), undefined, "physicsquery_all");
  var_a7d1d717be62a064 = [];

  foreach(var_777f6f64f92fa683 in var_e882fc9221aebb17) {
    entity = var_777f6f64f92fa683["entity"];

    if(isalive(entity) && (isagent(entity) || isPlayer(entity))) {
      var_f701773818298fb4 = 1;

      if(isPlayer(entity)) {
        if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
          var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, entity);
        }
      } else if(isagent(entity)) {
        if(utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
          var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](self, entity);
        }
      }

      if(!var_f701773818298fb4) {
        continue;
      }

      var_a7d1d717be62a064[var_a7d1d717be62a064.size] = entity;

      if(entity.aicategory == "boss") {
        entity.var_c3680fdb0b9459a2 = var_777f6f64f92fa683["position"];
      }
    }
  }

  var_317a1fff030a6aa1 = [];

  foreach(ai in var_a7d1d717be62a064) {
    if(!isalive(ai)) {
      continue;
    }

    if(ai.team == self.team) {
      continue;
    }

    var_317a1fff030a6aa1[var_317a1fff030a6aa1.size] = ai;
  }

  if(var_785b9da2e4305e41) {
    var_317a1fff030a6aa1 = sortbydistance(var_317a1fff030a6aa1, v_origin);
  }

  return var_317a1fff030a6aa1;
}

function function_557ca61ba8c7e6f9(n_radius, v_origin) {
  var_8bea10a2dd0193d5 = getentarrayinradius("misc_turret", #classname, v_origin, n_radius);
  a_targets = [];

  foreach(turret in var_8bea10a2dd0193d5) {
    if(!isDefined(turret)) {
      continue;
    }

    if(turret.team == self.team) {
      continue;
    }

    var_f701773818298fb4 = 1;

    if(isPlayer(turret.owner)) {
      if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
        var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, turret.owner);
      }
    }

    if(!var_f701773818298fb4) {
      continue;
    }

    a_targets[a_targets.size] = turret;
  }

  return a_targets;
}

function play_vfx(var_f79994219fa99127) {
  playFXOnTag(utility::getfx(var_f79994219fa99127), self, "tag_origin");
}

function stop_vfx(var_f79994219fa99127) {
  stopFXOnTag(utility::getfx(var_f79994219fa99127), self, "tag_origin");
}

function function_e58ba5c20dc935cc(duration) {
  level endon(#"game_ended");
  self endon(#"death");
}

function function_c287671a696a9f67(var_92718a0fa1b5dcae) {
  return field_upgrades::function_5f728868b18ef0c0("super_energy_mine", var_92718a0fa1b5dcae);
}

function function_1342da225794c0f8() {
  return field_upgrades::function_55abafe10f7fd36b("super_energy_mine");
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  self.var_ab46fdea97c93ccd++;
  victim.var_14d3b0ff6745363c = 1;

  if(self.var_ab46fdea97c93ccd == 10) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_deathtrap");

    if(utility::issharedfuncdefined(#"sound", #"hash_4892dcefc1105c7c", 0)) {
      utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", self, #"bc_super_energy_mine_success");
    }
  }

  if(self.var_ab46fdea97c93ccd == 20) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent", 0)) {
      utility::callsharedfunc(#"player", #"doscoreevent", #"medal_fullycharged");
    }

    if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
      utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_fullycharged");
    }
  }

  params = {
    #var_321aa5867f9b207a: 1, #stats: "kills", #inflictor: einflictor, #ref: "super_energy_mine", #field_upgrade: "energy_mine", #victim: victim, #player: self
  };
  callback::callback("on_field_upgrade_kill_track", params);
}