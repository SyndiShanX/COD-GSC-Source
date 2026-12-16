/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\active_env\active_env.gsc
****************************************************/

#using script_30b9616be05303bb;
#using script_4d18dbd6f4b1437f;
#using script_645d8ec9686043ed;
#using script_7ee7c047cbdf9d21;
#using scripts\common\active_env\diving_board;
#using scripts\common\active_env\ferris_wheel;
#using scripts\common\utility;

#namespace active_env;

function function_6daf9f8f45acbe37() {
  utility::flag_wait("scriptables_ready");
  function_f2f042d9b73b378();
  var_d37a801556f8f138 = getEntArray("active_env", #script_noteworthy);
  var_938b56d219a9137b = getentitylessscriptablearray("active_env", #script_noteworthy);
  var_f866e7e2f40b4b27 = getnoentvolumearray("active_env", #script_noteworthy);
  var_24234d8e1d562d44 = getentitylessscriptablearray("arcwire_receiver", #script_noteworthy);
  var_fc986b77e2eb711a = utility::getStructArray("active_env", "script_noteworthy");
  var_dc9ef32c949a352c = arraycombine(var_d37a801556f8f138, var_938b56d219a9137b, var_f866e7e2f40b4b27, var_24234d8e1d562d44, var_fc986b77e2eb711a);

  if(var_dc9ef32c949a352c.size == 0) {
    return;
  }

  if(!isDefined(level.var_c1431a6b58631d15)) {
    level.var_c1431a6b58631d15 = [];
  }

  level.var_c1431a6b58631d15["diving_board_trig"] = &diving_board::diving_board;
  level.var_c1431a6b58631d15["firing_range_target"] = &namespace_a53b139e84e26e3a::firing_range_target_init;
  level.var_c1431a6b58631d15["ferris_wheel_spokes"] = &ferris_wheel::function_608ecf2462b35d42;
  level.var_c1431a6b58631d15["launcher"] = &Launcher::function_5afdff4799d6dec1;
  level.var_c1431a6b58631d15["lever_platform"] = &lever_platform::function_ec53aec03819a657;
  level.var_c1431a6b58631d15["roll_up_door"] = &roll_up_door::function_4ddd17c34732d8b7;
  level.var_c1431a6b58631d15["vent_cover"] = &function_df745e8550c16822;
  var_b23933f9dac2ac2 = ["scriptable_t10_door_rollup_garage_lrg_02", "scriptable_t10_door_rollup_garage_med_02", "scriptable_t10_door_rollup_garage_sml_02"];

  foreach(var_1ec7ad8e46c19537 in var_dc9ef32c949a352c) {
    if(isDefined(level.var_c1431a6b58631d15[var_1ec7ad8e46c19537.targetname])) {
      str_name = var_1ec7ad8e46c19537.targetname;
    } else if(isDefined(function_f02c63b99c9614c9(var_b23933f9dac2ac2, var_1ec7ad8e46c19537.classname))) {
      str_name = "roll_up_door";
    } else {
      continue;
    }

    var_1ec7ad8e46c19537 thread[[level.var_c1431a6b58631d15[str_name]]]();
  }
}

function function_d9f741be3d50fcaa(key, var_38a31a16013818cc) {
  if(!isDefined(level.var_c1431a6b58631d15)) {
    level.var_c1431a6b58631d15 = [];
  }

  level.var_c1431a6b58631d15[key] = var_38a31a16013818cc;
}

function function_4efbb9d044a95255(key, var_c1c765e2f7157b71) {
  if(!isDefined(level.var_fc986b77e2eb711a)) {
    level.var_fc986b77e2eb711a = [];
  }

  level.var_fc986b77e2eb711a[level.var_fc986b77e2eb711a.size] = var_c1c765e2f7157b71;
}

function function_f2f042d9b73b378() {
  var_46b7cbb539db7e62 = getentitylessscriptablearray("glass_door_handle", #script_noteworthy);

  foreach(var_c7e6aa95ef54d61 in var_46b7cbb539db7e62) {
    if(isDefined(var_c7e6aa95ef54d61.target)) {
      var_c7e6aa95ef54d61.var_9df4344bab550d5d = getglass(var_c7e6aa95ef54d61.target);
    }

    if(isDefined(var_c7e6aa95ef54d61.var_9df4344bab550d5d)) {
      var_c7e6aa95ef54d61 thread glass_door_handle_watcher();
    }
  }
}

function private glass_door_handle_watcher() {
  level endon(#"hash_ae78a05a1f3ffddb");

  while(true) {
    level waittill(#"glass_destroyed", var_c329557c922b1e69);

    if(var_c329557c922b1e69 == self.var_9df4344bab550d5d) {
      self setscriptablepartstate("base", "dead");
      return;
    }
  }
}

function function_df745e8550c16822() {
  level endon(#"game_ended");
  self.trigger = spawn("noent_volume_trigger_box", self.origin + (0, 0, 30), 0, (70, 50, 30), (70, 50, 30));
  self.trigger.angles = self.angles;
  thread function_1804bf80f6f6c09d();
  function_c317bd3d075d7960();
  self.trigger delete();
}

function private function_c317bd3d075d7960() {
  self endon(#"hash_1e11890183dd1971");
  self waittill(#"hash_7f901d1fd9ec7ba5", einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname);
  var_52e91dc92914217 = anglesToForward(self.angles);
  thread function_65648cba5f08391(vpoint, var_52e91dc92914217);
}

function private function_1804bf80f6f6c09d() {
  level endon(#"game_ended");
  self endon(#"hash_1e11890183dd1971");
  var_75b50d0b1edfe2e4 = anglesToForward(self.angles);

  for(var_e7000cbd4ccc3377 = 0; !var_e7000cbd4ccc3377; var_e7000cbd4ccc3377 = 1) {
    self.trigger waittill(#"trigger", e_ent);

    if(isPlayer(e_ent)) {
      e_player = e_ent;

      if(distancesquared(e_player.origin, self.origin) > 2500) {
        continue;
      }

      var_82e2c3938077edb6 = e_player getvelocity();
      var_d0dfddb67a759416 = vectordot2(var_82e2c3938077edb6, var_75b50d0b1edfe2e4, 1);
      var_4aa4b731f489a681 = abs(var_d0dfddb67a759416) >= 1 - clamp(0.3, 0, 1);
      var_d656739b290e9fd6 = e_player issprintsliding();
      var_672ac7ddf638d1f5 = e_player isdiving();
      var_c0fb7bc022c7f1f0 = (var_672ac7ddf638d1f5 || var_d656739b290e9fd6) && var_4aa4b731f489a681;

      if(!var_c0fb7bc022c7f1f0) {
        continue;
      }

      thread function_65648cba5f08391(self.origin - (0, 0, 15), vectorNormalize(var_82e2c3938077edb6));
    }
  }
}

function function_65648cba5f08391(contactpoint, var_1890299fba4ad409) {
  self setscriptablepartstate(#"model", #"hidden");
  self notify(#"hash_1e11890183dd1971");

  if(issubstr(self.type, "clean::")) {
    model_name = getsubstr(self.type, 7) + "_destr";
  } else {
    model_name = self.type + "_destr";
  }

  var_440c917c29db08ab = spawn("script_model", self.origin);
  var_440c917c29db08ab setModel(model_name);
  var_440c917c29db08ab.angles = self.angles;
  var_440c917c29db08ab setscriptablepartstate("base", #"dead");
  var_440c917c29db08ab physicslaunchserver(contactpoint, var_1890299fba4ad409 * 1000);

  if(!isbrgamemode()) {
    return;
  }

  level endon(#"game_ended");
  var_440c917c29db08ab endon(#"death");
  wait 10;
  var_440c917c29db08ab delete();
}