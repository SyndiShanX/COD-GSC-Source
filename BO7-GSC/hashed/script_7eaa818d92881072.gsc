/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7eaa818d92881072.gsc
**********************************************/

#using scripts\mp\player_banter.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\bots\bots;

#namespace namespace_b3a30d17a3ea65f7;

function private autoexec __init__system__() {
  system::register(#"hash_4e3c3d39a87d97f2", undefined, undefined, &post_main);
}

function post_main() {
  level utility::flag_wait("zm_sat_firefly_script_slorpy_quest_cs_completed");

  if(game_utility::function_21211f3255f8ea58()) {
    logstring("[ZM Firefly Slorpy EE DEBUG] : Return - not enable in survival mode ");
    return;
  }

  if(!getdvarint(@ "hash_dfe5227c40e9c4e0", 0)) {
    level function_fd4b9e8c57ebc42c(0);
    logstring("[ZM Firefly Slorpy EE DEBUG] : not enable_firefly_ee ");
    return;
  }

  level thread function_e158f3d24c8bcbf0();
}

function private function_e158f3d24c8bcbf0() {
  level endon(#"game_ended");

  level thread init_debug();

  level._effect["soda_spawn_faucet"] = loadfxasset("vfx_sat_levels_zm_firefly_ee_soda_spawn_faucet");
  level utility::flag_wait("begin_round_logic");

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_2081cc64ead887db") == 1) {
    level.players[0].var_9cbdd70caf571160 = 0;
    level.players[0].var_17569d43ee1098e7 = 0;
  }

  foreach(player in level.players) {
    if(!isDefined(player.var_128049716dc1a868)) {
      player.var_128049716dc1a868 = [];
    }

    if(!isDefined(player.var_17569d43ee1098e7)) {
      player.var_17569d43ee1098e7 = 1;
    }

    if(!isDefined(player.var_9cbdd70caf571160)) {
      player.var_9cbdd70caf571160 = 1;
    }

    if(!isDefined(player.var_94aa0893ed1e7d7b)) {
      player.var_94aa0893ed1e7d7b = [];
    }
  }

  var_d5d3d603929c817a = utility::getStructArray("sq_slorpy_cup_loc", "targetname");
  level.var_74f8d403aa817cfe = arraysort(var_d5d3d603929c817a, undefined, &function_3ac8f69a6ccd0c83);
  soda_fountain = getEnt("slorpy_soda_fountain", "script_noteworthy");
  level.soda_fountain = [];
  level.soda_fountain["tag_juice_1"] = soda_fountain gettagorigin("tag_juice_1");
  level.soda_fountain["tag_juice_2"] = soda_fountain gettagorigin("tag_juice_2");
  level.soda_fountain["tag_juice_3"] = soda_fountain gettagorigin("tag_juice_3");
  level.soda_fountain["tag_juice_4"] = soda_fountain gettagorigin("tag_juice_4");
  level.var_d9baa2f7feaa2ec = spawn("script_model", soda_fountain.origin, 0);
  soda_fountain delete();
  level thread function_914a88811e83567f();
  level function_fd4b9e8c57ebc42c();
  level callback::add(#"player_spawned", &function_10c43056e02efc95);
  level callback::add(#"player_disconnect", &on_player_disconnect);
  scriptable::scriptable_adddamagedcallback(&function_89761752e30bf577);
}

function private function_3ac8f69a6ccd0c83(var_3bae9e1206fa5bce, var_8320a10c5025fb9f) {
  if(int(var_3bae9e1206fa5bce.script_parameters) < int(var_8320a10c5025fb9f.script_parameters)) {
    return true;
  }

  return false;
}

function private function_10c43056e02efc95(params) {
  player = self;
  function_fd4b9e8c57ebc42c();
  logstring("[ZM Firefly Slorpy EE DEBUG] : [on_player_hotjoin] - Player: " + player.name + " setup_all_ingredients ");

  foreach(var_72b9afa0b60fdb01 in level.var_74f8d403aa817cfe) {
    if(var_72b9afa0b60fdb01.var_1f64f52a3ddbc562 && var_72b9afa0b60fdb01.var_1f64f52a3ddbc562.owningplayer) {
      continue;
    }

    var_1f64f52a3ddbc562 = function_ce7b10b337c39774(player, var_72b9afa0b60fdb01);

    if(var_72b9afa0b60fdb01.interact) {
      var_72b9afa0b60fdb01.interact.var_1f64f52a3ddbc562 = var_1f64f52a3ddbc562;
      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_player_hotjoin] - Player: " + player.name + " allocated interaction ");
    }

    logstring("[ZM Firefly Slorpy EE DEBUG] : [on_player_hotjoin] - Player: " + player.name + " spawn_soda_cup ");
    break;
  }
}

function on_player_disconnect(params) {
  logstring("[ZM Firefly Slorpy EE DEBUG] : [on_player_disconnect] - Player: " + self.name + " disconnected ");

  foreach(var_72b9afa0b60fdb01 in level.var_74f8d403aa817cfe) {
    if(var_72b9afa0b60fdb01.var_1f64f52a3ddbc562 && var_72b9afa0b60fdb01.var_1f64f52a3ddbc562.owningplayer == self) {
      var_72b9afa0b60fdb01.var_1f64f52a3ddbc562 freescriptable();
      var_72b9afa0b60fdb01.var_1f64f52a3ddbc562 = undefined;
      var_72b9afa0b60fdb01.interact.canuse = 0;
      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_player_disconnect] - Player: " + self.name + " removed cup ");
    }
  }
}

function function_89761752e30bf577(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "zm_sat_firefly_slorpy_cup") {
    return;
  }

  if(instance.var_12b8037df7d89857 || !instance.full) {
    return;
  }

  if(isPlayer(eattacker) && eattacker == instance.owningplayer) {
    if(smeansofdeath == "MOD_MELEE") {
      foreach(player in level.players) {
        instance.interact thread function_3e0b22996f87d303(player, instance.perk, eattacker);
      }
    }

    waitframe();

    if(instance) {
      instance freescriptable();
    }

    level.var_97ee0160d02c4c49 = arrayremove(level.var_97ee0160d02c4c49, instance);
  }
}

function private function_fd4b9e8c57ebc42c(var_7cc8750aa7cac27b = 1) {
  level endon(#"game_ended");
  level utility::flag_wait("begin_round_logic");

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!player.var_d95d3d95bda38330) {
      player.var_d95d3d95bda38330 = [];
      logstring("[ZM Firefly Slorpy EE DEBUG] : [spawn_ingredient] - Player: " + player.name + " slorpy_spawned_ingredient");

      if(!isDefined(player.var_128049716dc1a868)) {
        player.var_128049716dc1a868 = [];
      }

      if(!isDefined(player.var_17569d43ee1098e7)) {
        player.var_17569d43ee1098e7 = 1;
      }

      if(!isDefined(player.var_9cbdd70caf571160)) {
        player.var_9cbdd70caf571160 = 1;
      }

      if(!isDefined(player.var_94aa0893ed1e7d7b)) {
        player.var_94aa0893ed1e7d7b = [];
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_d6ba6d8405078caa") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "old_milk";
      } else {
        var_c6ece209ff5a563b = level function_61c9f446814a8585("sq_slorpy_old_milk_locs", "zm_sat_firefly_slorpy_old_milk", "old_milk", "uin_zm_common_pickup_item_bottle", var_7cc8750aa7cac27b);
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_bc15787442b9d885") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "eggs";
      } else {
        var_1318284425848970 = level function_61c9f446814a8585("sq_slorpy_eggs_locs", "zm_sat_firefly_slorpy_eggs", "eggs", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_e801c490a555b3f") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "weeds";
      } else {
        var_fd6789227790f6d4 = level function_61c9f446814a8585("sq_slorpy_weeds_locs", "zm_sat_firefly_slorpy_weeds", "weeds", "uin_zm_common_pickup_item", var_7cc8750aa7cac27b);
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_9bc74b575b74526f") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "sugar";
      } else {
        var_6d1aeb93efe14296 = level function_61c9f446814a8585("sq_slorpy_sugar_locs", "zm_sat_firefly_slorpy_sugar", "sugar", "uin_zm_common_pickup_item", var_7cc8750aa7cac27b);
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_318ac2365f7ee7d4") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "peppers";
      } else {
        var_9731082529f7c62b = level function_61c9f446814a8585("sq_slorpy_peppers_locs", "zm_sat_firefly_slorpy_peppers", "peppers", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_5ce662de54b75c95") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "berries";
      } else {
        var_a850a3e9910b7ab2 = level function_61c9f446814a8585("sq_slorpy_berries_locs", "zm_sat_firefly_slorpy_berries", "berries", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_acd0737e2d8b4938") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "gas";
      } else {
        var_2c6ee95c56c1231b = level function_61c9f446814a8585("sq_slorpy_gas_locs", "zm_sat_firefly_slorpy_gas", "gas", "uin_zm_common_pickup_item_bottle", var_7cc8750aa7cac27b);
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_17a60a55e79f085f") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "lemons";
      } else {
        var_686a0f04059d0c6e = level function_61c9f446814a8585("sq_slorpy_lemons_locs", "zm_sat_firefly_slorpy_lemons", "lemons", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_c7ace54ff4cb1976") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "beans";
      } else {
        var_7958aa9e2856bb6d = level function_61c9f446814a8585("sq_slorpy_beans_locs", "zm_sat_firefly_slorpy_beans", "beans", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_24dcb96d13c50b05") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "fish";
      } else {
        var_53aedef5d3c037f4 = level function_61c9f446814a8585("sq_slorpy_fish_locs", "zm_sat_firefly_slorpy_fish", "fish", "uin_zm_common_pickup_item_important", var_7cc8750aa7cac27b);
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_fab1d40db870ea52") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "stim";
      } else {
        var_e9690b3e7b98010b = level function_61c9f446814a8585("sq_slorpy_stim_locs", "zm_sat_firefly_slorpy_stim", "stim", "uin_zm_common_pickup_item", var_7cc8750aa7cac27b);
      }

      if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_b0fd48b1078f21b9") == 1) {
        player.var_128049716dc1a868[player.var_128049716dc1a868.size] = "toliet_cleaner";
      } else {
        var_87d4a55283da29b4 = level function_61c9f446814a8585("sq_slorpy_toliet_cleaner_locs", "zm_sat_firefly_slorpy_toliet_cleaner", "toliet_cleaner", "uin_zm_common_pickup_item", var_7cc8750aa7cac27b);
      }

      if(getdvarint(@ "hash_2e4d13950c7083bd", 0)) {
        if(var_c6ece209ff5a563b) {
          var_c6ece209ff5a563b thread drawsphere((1, 0, 0), "<dev string:x24>");
        }

        if(var_1318284425848970) {
          var_1318284425848970 thread drawsphere((1, 0, 0), "<dev string:x2d>");
        }

        if(var_fd6789227790f6d4) {
          var_fd6789227790f6d4 thread drawsphere((1, 0, 0), "<dev string:x32>");
        }

        if(var_6d1aeb93efe14296) {
          var_6d1aeb93efe14296 thread drawsphere((0, 1, 0), "<dev string:x38>");
        }

        if(var_9731082529f7c62b) {
          var_9731082529f7c62b thread drawsphere((0, 1, 0), "<dev string:x43>");
        }

        if(var_a850a3e9910b7ab2) {
          var_a850a3e9910b7ab2 thread drawsphere((0, 1, 0), "<dev string:x4b>");
        }

        if(var_2c6ee95c56c1231b) {
          var_2c6ee95c56c1231b thread drawsphere((1, 1, 0), "<dev string:x53>");
        }

        if(var_686a0f04059d0c6e) {
          var_686a0f04059d0c6e thread drawsphere((1, 1, 0), "<dev string:x57>");
        }

        if(var_7958aa9e2856bb6d) {
          var_7958aa9e2856bb6d thread drawsphere((1, 1, 0), "<dev string:x5e>");
        }

        if(var_53aedef5d3c037f4) {
          var_53aedef5d3c037f4 thread drawsphere((0, 0, 1), "<dev string:x64>");
        }

        if(var_e9690b3e7b98010b) {
          var_e9690b3e7b98010b thread drawsphere((0, 0, 1), "<dev string:x69>");
        }

        if(var_87d4a55283da29b4) {
          var_87d4a55283da29b4 thread drawsphere((0, 0, 1), "<dev string:x6e>");
        }
      }
    }
  }
}

function private function_61c9f446814a8585(struct, mdl, var_1d763b980873fa61, sound, var_7cc8750aa7cac27b = 1) {
  profilestart();
  var_124a442b8f6d3fe7 = utility::getStruct(struct, "targetname");
  var_46895c3659ca16d0 = utility::getStructArray(var_124a442b8f6d3fe7.target, "targetname");
  var_13eb79b17730ac6e = utility::array_random(var_46895c3659ca16d0);

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(player.var_d95d3d95bda38330[var_1d763b980873fa61]) {
      continue;
    }

    var_70d9d20e5183172d = [#"teamselect", player getentitynumber()];
    item = spawnscriptable(mdl, var_13eb79b17730ac6e.origin, var_13eb79b17730ac6e.angles, undefined, var_70d9d20e5183172d);
    item.var_7a65426f252841e7 = 1;
    item.owningplayer = player;
    player.var_d95d3d95bda38330[var_1d763b980873fa61] = 1;

    if(!var_7cc8750aa7cac27b) {
      logstring("[ZM Firefly Slorpy EE DEBUG] : [spawn_ingredient] - Player: " + player.name + " only spawned " + var_1d763b980873fa61);
      profilestop();
      return var_13eb79b17730ac6e;
    }

    if(!var_13eb79b17730ac6e.interact) {
      var_13eb79b17730ac6e.interact = zm_quest::function_91f9590e98d57ff6(var_13eb79b17730ac6e.origin + (0, 0, 10), &function_e89db81b60520c54, &function_6c1096c0e5b4fc96, "small");
      var_13eb79b17730ac6e.interact.flag = var_124a442b8f6d3fe7.script_parameters;
      var_13eb79b17730ac6e.interact.trace = var_124a442b8f6d3fe7.script_noteworthy;
      var_13eb79b17730ac6e.interact.sound = sound;
      logstring("[ZM Firefly Slorpy EE DEBUG] : [spawn_ingredient] - Player: " + player.name + " spawned " + var_1d763b980873fa61 + " interaction");
    }

    if(!isDefined(var_13eb79b17730ac6e.interact.a_ents)) {
      var_13eb79b17730ac6e.interact.a_ents = [];
    }

    if(var_13eb79b17730ac6e.interact.a_ents.size > 0) {
      temp_array = [];

      foreach(ent in var_13eb79b17730ac6e.interact.a_ents) {
        if(ent && !ent.owningplayer) {
          ent freescriptable();
          continue;
        }

        temp_array[temp_array.size] = ent;
      }

      var_13eb79b17730ac6e.interact.a_ents = temp_array;
    }

    var_13eb79b17730ac6e.interact.a_ents[var_13eb79b17730ac6e.interact.a_ents.size] = item;
    var_13eb79b17730ac6e.interact.var_1bf9826c4ba60221 = var_1d763b980873fa61;
    logstring("[ZM Firefly Slorpy EE DEBUG] : [spawn_ingredient] - Player: " + player.name + " spawned " + var_1d763b980873fa61);
  }

  logstring("[ZM Firefly Slorpy EE DEBUG] : [spawn_ingredient] - " + var_1d763b980873fa61 + " spawned complete ");
  profilestop();
  return var_13eb79b17730ac6e;
}

function function_e89db81b60520c54(player) {
  foreach(ent in self.a_ents) {
    if(ent.owningplayer == player) {
      if(!player.var_128049716dc1a868 || !self.var_1bf9826c4ba60221) {
        continue;
      }

      if(arraycontains(player.var_128049716dc1a868, self.var_1bf9826c4ba60221)) {
        logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_item_interact] - " + player.name + " already have ingredient");
        return;
      }

      if(!isDefined(player.var_128049716dc1a868)) {
        player.var_128049716dc1a868 = [];
      }

      player.var_128049716dc1a868[player.var_128049716dc1a868.size] = self.var_1bf9826c4ba60221;

      if(ent) {
        ent freescriptable();
      }

      playsoundatpos(self.origin, self.sound);
      function_5f08e08d719515d0(self.var_1bf9826c4ba60221);

      iprintlnbold("<dev string:x7d>" + self.var_1bf9826c4ba60221);

      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_item_interact] - " + player.name + " pickup ingredient");
      return;
    }
  }
}

function function_6c1096c0e5b4fc96(interact, player) {
  sphere(interact.origin, 10, (1, 0, 0), 0);

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_f6d601707f02a833(interact, player) {
  ignoregroup = level.players;
  trace = trace::ray_trace(player getEye(), interact.origin, ignoregroup);

  if(trace) {
    sphere(interact.origin, 10, (1, 0, 0), 0);
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_914a88811e83567f() {
  level.var_c554dbd8ca767043 = ["old_milk", "eggs", "weeds"];
  level.var_cc2ba027017f2102 = ["sugar", "peppers", "berries"];
  level.var_d65e6c7c80a4cab2 = ["gas", "lemons", "beans"];
  level.var_ee8b894e73278eee = ["fish", "stim", "toliet_cleaner"];
  level.var_97ee0160d02c4c49 = [];
  level.var_a74d38187a8b4e43 = [];
  level.var_b36e782c2a966ee0 = [];

  foreach(var_72b9afa0b60fdb01 in level.var_74f8d403aa817cfe) {
    interact = zm_quest::function_91f9590e98d57ff6(var_72b9afa0b60fdb01.origin, &function_1fa0e4f95fde5d01, &function_f6d601707f02a833, "small");
    var_72b9afa0b60fdb01.interact = interact;
    level.var_b36e782c2a966ee0[level.var_b36e782c2a966ee0.size] = interact;
  }

  var_c66fb92a2a6f722d = 0;

  foreach(player in level.players) {
    var_72b9afa0b60fdb01 = level.var_74f8d403aa817cfe[var_c66fb92a2a6f722d];
    var_1f64f52a3ddbc562 = function_ce7b10b337c39774(player, var_72b9afa0b60fdb01);
    var_c66fb92a2a6f722d++;
  }
}

function function_ce7b10b337c39774(player, spawn_loc, var_7a65426f252841e7 = 1) {
  var_70d9d20e5183172d = [#"teamselect", player getentitynumber()];
  item = spawnscriptable(%"zm_sat_firefly_slorpy_cup", spawn_loc.origin, spawn_loc.angles, undefined, var_70d9d20e5183172d);
  item.var_7a65426f252841e7 = var_7a65426f252841e7;

  if(var_7a65426f252841e7) {
    item.owningplayer = player;
  } else {
    item.owningplayer = undefined;
  }

  level.var_97ee0160d02c4c49[level.var_97ee0160d02c4c49.size] = item;
  spawn_loc.var_1f64f52a3ddbc562 = item;
  interact = spawn_loc.interact;

  if(interact) {
    interact.var_1f64f52a3ddbc562 = item;
    item.interact = interact;
  }

  logstring("[ZM Firefly Slorpy EE DEBUG] : [spawn_soda_cup] - " + player.name + " spawn cup");
  return item;
}

function function_1fa0e4f95fde5d01(player) {
  ignoregroup = level.players;
  trace = trace::ray_trace(player getEye(), self.origin, ignoregroup);

  if(!trace) {
    logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " trace failed");
    return;
  }

  var_1f64f52a3ddbc562 = self.var_1f64f52a3ddbc562;

  if(!var_1f64f52a3ddbc562) {
    logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " cup undefined");
    return;
  }

  if(var_1f64f52a3ddbc562.perk && var_1f64f52a3ddbc562.var_12b8037df7d89857) {
    if(var_1f64f52a3ddbc562.perk == "bad") {
      thread function_d5e94cab3996607c(player);
    } else {
      thread function_cdff5c379ff50960(player, var_1f64f52a3ddbc562.perk);
    }

    iprintlnbold("<dev string:x86>");

    logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " can drink public soda");
    return;
  }

  if(var_1f64f52a3ddbc562.owningplayer != player) {
    logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " is not the cup owningPlayer");
    return;
  }

  if(!isDefined(player.var_128049716dc1a868) || !isDefined(player.var_17569d43ee1098e7) || player.var_17569d43ee1098e7 == 0 || player.var_128049716dc1a868.size <= 2) {
    iprintlnbold("<dev string:xa4>");

    playsoundatpos(self.origin, #"hash_1d0b4a49b3e98301");
    logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " don't have slorpy_ingredients or can not use slorpy");
    return;
  }

  if(arraycompare(arraysort(player.var_128049716dc1a868, undefined, undefined, 0, undefined, 1), arraysort(level.var_c554dbd8ca767043, undefined, undefined, 0, undefined, 1)) && player.var_128049716dc1a868.size == level.var_c554dbd8ca767043.size) {
    if(player.var_9cbdd70caf571160) {
      thread function_bcc2cc41e01b22fb(player, "specialty_juggernog");

      iprintlnbold("<dev string:xdf>");

      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " make jugg");
    } else {
      thread function_cdff5c379ff50960(player, "specialty_juggernog");

      iprintlnbold("<dev string:xea>");

      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " gained jugg");
    }

    return;
  }

  if(arraycompare(arraysort(player.var_128049716dc1a868, undefined, undefined, 0, undefined, 1), arraysort(level.var_cc2ba027017f2102, undefined, undefined, 0, undefined, 1)) && player.var_128049716dc1a868.size == level.var_cc2ba027017f2102.size) {
    if(player.var_9cbdd70caf571160) {
      thread function_bcc2cc41e01b22fb(player, "specialty_speedcola");

      iprintlnbold("<dev string:xf7>");

      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " make speed");
    } else {
      thread function_cdff5c379ff50960(player, "specialty_speedcola");

      iprintlnbold("<dev string:x103>");

      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " gained speed");
    }

    return;
  }

  if(arraycompare(arraysort(player.var_128049716dc1a868, undefined, undefined, 0, undefined, 1), arraysort(level.var_d65e6c7c80a4cab2, undefined, undefined, 0, undefined, 1)) && player.var_128049716dc1a868.size == level.var_d65e6c7c80a4cab2.size) {
    if(player.var_9cbdd70caf571160) {
      thread function_bcc2cc41e01b22fb(player, "specialty_staminup");

      iprintlnbold("<dev string:x111>");

      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " make stam");
    } else {
      thread function_cdff5c379ff50960(player, "specialty_staminup");

      iprintlnbold("<dev string:x11c>");

      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " gained stam");
    }

    return;
  }

  if(arraycompare(arraysort(player.var_128049716dc1a868, undefined, undefined, 0, undefined, 1), arraysort(level.var_ee8b894e73278eee, undefined, undefined, 0, undefined, 1)) && player.var_128049716dc1a868.size == level.var_ee8b894e73278eee.size) {
    if(player.var_9cbdd70caf571160) {
      thread function_bcc2cc41e01b22fb(player, "specialty_quickrevive");

      iprintlnbold("<dev string:x129>");

      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " make revive");
    } else {
      thread function_cdff5c379ff50960(player, "specialty_quickrevive");

      iprintlnbold("<dev string:x136>");

      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " gained revive");
    }

    return;
  }

  if(player.var_128049716dc1a868.size > 0) {
    if(player.var_9cbdd70caf571160) {
      thread function_bcc2cc41e01b22fb(player, "bad");

      iprintlnbold("<dev string:x145>");

      logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " make bad");
      return;
    }

    thread function_d5e94cab3996607c(player);

    iprintlnbold("<dev string:x14f>");

    logstring("[ZM Firefly Slorpy EE DEBUG] : [on_slorpy_cup_interact] - " + player.name + " gained bad");
  }
}

function function_bcc2cc41e01b22fb(player, perk) {
  level endon(#"game_ended");
  self endon(#"death");
  player.var_9cbdd70caf571160 = 0;
  function_cc9bb30834eeb97b(perk);
  index = 1;

  foreach(var_1f64f52a3ddbc562 in level.var_97ee0160d02c4c49) {
    if(var_1f64f52a3ddbc562 && var_1f64f52a3ddbc562.owningplayer == player) {
      var_1f64f52a3ddbc562 endon(#"death");
      str = "tag_juice_" + index;

      if(player) {
        player playFX(utility::getfx("soda_spawn_faucet"), level.soda_fountain[str]);
        sound = perk == "bad" ? #"hash_eb7769594d817244" : #"hash_924d3f8ba59a230c";
        level.var_d9baa2f7feaa2ec playsoundtoplayer(sound, player);
      }

      wait 0.5;

      if(!var_1f64f52a3ddbc562) {
        continue;
      }

      var_70d9d20e5183172d = [#"teamselect", player getentitynumber()];
      var_1f64f52a3ddbc562.fx = spawnscriptable(%"zm_sat_firefly_slorpy_cup_fx", var_1f64f52a3ddbc562.origin, var_1f64f52a3ddbc562.angles, undefined, var_70d9d20e5183172d);
      remain = 1.4;

      if(remain > 0) {
        wait remain;
      }

      var_1f64f52a3ddbc562 setscriptablepartstate("model", perk);
      var_1f64f52a3ddbc562.perk = perk;
      var_1f64f52a3ddbc562.full = 1;
      self.canuse = 1;
      break;
    }

    index++;
  }
}

function function_3e0b22996f87d303(player, perk, owner) {
  var_1f64f52a3ddbc562 = undefined;
  fx = undefined;

  if(self.var_1f64f52a3ddbc562.fx) {
    fx = self.var_1f64f52a3ddbc562.fx;
  }

  foreach(var_72b9afa0b60fdb01 in level.var_74f8d403aa817cfe) {
    if(var_72b9afa0b60fdb01.var_1f64f52a3ddbc562 == self.var_1f64f52a3ddbc562) {
      var_1f64f52a3ddbc562 = function_ce7b10b337c39774(player, var_72b9afa0b60fdb01, 0);
      var_1f64f52a3ddbc562.var_12b8037df7d89857 = 1;
      var_1f64f52a3ddbc562.perk = perk;
      var_1f64f52a3ddbc562.interact = self;
      var_1f64f52a3ddbc562.owningplayer = owner;
      var_1f64f52a3ddbc562.fx = fx;
      self.var_1f64f52a3ddbc562 = var_1f64f52a3ddbc562;
      var_72b9afa0b60fdb01.var_1f64f52a3ddbc562 = var_1f64f52a3ddbc562;
      level.var_a74d38187a8b4e43[level.var_a74d38187a8b4e43.size] = var_1f64f52a3ddbc562;
      break;
    }
  }

  if(var_1f64f52a3ddbc562 && perk) {
    var_1f64f52a3ddbc562 setscriptablepartstate("model", perk);
    var_1f64f52a3ddbc562 setscriptablepartstate("vfx", "public");
  }

  if(var_1f64f52a3ddbc562.fx) {
    var_1f64f52a3ddbc562.fx setscriptablepartstate("fx", "public");
  }
}

function function_cdff5c379ff50960(player, perk) {
  if(!self.canuse || !self.canuse) {
    return;
  }

  var_1f64f52a3ddbc562 = self.var_1f64f52a3ddbc562;

  if(var_1f64f52a3ddbc562) {
    if(!player zombie_perks::has_perk(perk)) {
      if(var_1f64f52a3ddbc562.var_12b8037df7d89857) {
        foreach(var_148538d3ad006f04 in level.var_a74d38187a8b4e43) {
          if(var_148538d3ad006f04.owningplayer && var_148538d3ad006f04.owningplayer == var_1f64f52a3ddbc562.owningplayer) {
            level.var_a74d38187a8b4e43 = arrayremove(level.var_a74d38187a8b4e43, var_148538d3ad006f04);
            var_148538d3ad006f04 function_9fab52b577040f76();
          }
        }
      } else if(var_1f64f52a3ddbc562.owningplayer == player) {
        player.var_17569d43ee1098e7 = 0;
        function_ba775aaf83443ae();
        level.var_97ee0160d02c4c49 = arrayremove(level.var_97ee0160d02c4c49, var_1f64f52a3ddbc562);
        var_1f64f52a3ddbc562 function_9fab52b577040f76();
        params = spawnStruct();
        params.timestamp = gettime();
        params.questname = #"zm_sat_firefly_slorpy_quest";
        params.var_be82617e5e8087bd = [player];
        params.event = #"zm_sq_quest_complete";
        params.perk = perk;
        level callback::callback(#"hash_6c71d319dc089c27", params);
        level callback::callback("zm_sq_quest_complete", params);
      }

      self.canuse = 0;
      function_b9da91a957cb65a6(player, perk);
    }

    return;
  }

  iprintlnbold("<dev string:x15b>" + perk);

  logstring("[ZM Firefly Slorpy EE DEBUG] : [use_slorpy_cup] - " + player.name + " Already has " + perk);
}

function function_d5e94cab3996607c(player) {
  player endon(#"death_or_disconnect");
  player.var_17569d43ee1098e7 = 0;
  self.var_1f64f52a3ddbc562 function_9fab52b577040f76();
  player utility::function_72b6372d2d8c997("sat_zm_vm_slorpy_ges", 1);
  var_f45c3b9de21d146e = player getgestureanimlength("sat_ges_zm_food_cup_soda_drink");
  wait var_f45c3b9de21d146e;
  player function_cae8a5573a895241();
}

function private function_9fab52b577040f76() {
  var_1f64f52a3ddbc562 = self;

  if(!var_1f64f52a3ddbc562) {
    return;
  }

  if(var_1f64f52a3ddbc562.fx) {
    var_1f64f52a3ddbc562.fx freescriptable();
  }

  var_1f64f52a3ddbc562 freescriptable();
}

function private function_b9da91a957cb65a6(player, perk) {
  player endon(#"death_or_disconnect");
  player utility::function_72b6372d2d8c997("sat_zm_vm_slorpy_ges", 1);
  var_f45c3b9de21d146e = player getgestureanimlength("sat_ges_zm_food_cup_soda_drink");
  wait var_f45c3b9de21d146e;
  player zombie_perks::give_perk(perk, undefined, 0);
  player.var_94aa0893ed1e7d7b = arraycombineunique(player.var_94aa0893ed1e7d7b, [perk]);
  var_485ee1acddf9abdd = 3;
  player zm_vo::function_5b2e2ad6f7c61c71(#"hash_b8474195b0e466b6", undefined, #"hash_751d4557b710b142", undefined, undefined, 1);
}

function function_cae8a5573a895241() {
  if(!self || !isalive(self)) {
    return;
  }

  damage_amount = self.health * 0.5;
  self dodamage(damage_amount, self.origin, self, self, "MOD_UNKNOWN");
  thread function_64f9ae47470f33db();
  self playRumbleOnEntity("heavy_1s");

  if(zm_vo::function_c8eac744bb525580()) {
    player_banter::function_3b5ae9db63bad39(#"hash_ac85134ed37e2034", [self], undefined, 1);
    return;
  }

  battlechatter_mp::trysaylocalsound(self, #"bc_flavor_player_negative", 1.5, undefined, undefined, undefined, undefined, undefined, 1);
}

function function_64f9ae47470f33db() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self setscriptablepartstate("slorpy_vfx", "on");
  wait 5;
  self setscriptablepartstate("slorpy_vfx", "off");
}

function function_5f08e08d719515d0(var_542f918a02161291) {
  if(level.players.size > 1) {
    return;
  }

  if(!isDefined(var_542f918a02161291)) {
    return;
  }

  switch (var_542f918a02161291) {
    case #"hash_f5d49b7b5fd24294":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_d6ba6d8405078caa", 1);
      break;
    case #"hash_4f9bb803d974884f":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_bc15787442b9d885", 1);
      break;
    case #"hash_6fff72ec017932a9":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_e801c490a555b3f", 1);
      break;
    case #"hash_45ed448efa03b365":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_9bc74b575b74526f", 1);
      break;
    case #"hash_1d80c80a7676d49e":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_318ac2365f7ee7d4", 1);
      break;
    case #"hash_fb36696c0708bf42":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_acd0737e2d8b4938", 1);
      break;
    case #"hash_85d6273f501206f9":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_17a60a55e79f085f", 1);
      break;
    case #"hash_b0231e724c1f7b5c":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_c7ace54ff4cb1976", 1);
      break;
    case #"hash_ceb3b9150f04bcc3":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_24dcb96d13c50b05", 1);
      break;
    case #"hash_23cdc38a2fa78bb4":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_fab1d40db870ea52", 1);
      break;
    case #"hash_7d811fafcac35abb":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_b0fd48b1078f21b9", 1);
      break;
    case #"hash_fa59c003de19c947":
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_5ce662de54b75c95", 1);
      break;
    default:
      break;
  }
}

function function_cc9bb30834eeb97b(perk) {
  if(level.players.size > 1) {
    return;
  }

  var_9622ffaaa0d1c2c = 0;

  if(perk == "specialty_juggernog") {
    var_9622ffaaa0d1c2c = 1;
  } else if(perk == "specialty_speedcola") {
    var_9622ffaaa0d1c2c = 2;
  } else if(perk == "specialty_staminup") {
    var_9622ffaaa0d1c2c = 3;
  } else if(perk == "specialty_quickrevive") {
    var_9622ffaaa0d1c2c = 4;
  } else if(perk == "bad") {
    var_9622ffaaa0d1c2c = 0;
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_f4d8ddb17ce12781", var_9622ffaaa0d1c2c);
}

function function_ba775aaf83443ae() {
  if(level.players.size > 1) {
    return;
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_2081cc64ead887db", 1);
}

function init_debug() {
  waitframe();
  root = "<dev string:x168>";
  devgui::function_9082edeb5db93280(root + "<dev string:x17c>");
  devgui::function_cd4e263c1f3018ae("<dev string:x187>", "<dev string:x19d>" + 0, &function_c027de0aadf31c03);
  devgui::function_cd4e263c1f3018ae("<dev string:x1af>", "<dev string:x19d>" + 1, &function_c027de0aadf31c03);
  devgui::function_cd4e263c1f3018ae("<dev string:x1c5>", "<dev string:x19d>" + 2, &function_c027de0aadf31c03);
  devgui::function_cd4e263c1f3018ae("<dev string:x1db>", "<dev string:x19d>" + 3, &function_c027de0aadf31c03);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root + "<dev string:x1f1>");
  devgui::function_cd4e263c1f3018ae("<dev string:x1f7>", "<dev string:x20c>" + "<dev string:x21d>", &function_1dd5dd1c24e45036);
  devgui::function_cd4e263c1f3018ae("<dev string:x231>", "<dev string:x20c>" + "<dev string:x24c>", &function_1dd5dd1c24e45036);
  devgui::function_cd4e263c1f3018ae("<dev string:x260>", "<dev string:x20c>" + "<dev string:x275>", &function_1dd5dd1c24e45036);
  devgui::function_cd4e263c1f3018ae("<dev string:x288>", "<dev string:x20c>" + "<dev string:x2a5>", &function_1dd5dd1c24e45036);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root + "<dev string:x2bb>");
  devgui::function_cd4e263c1f3018ae("<dev string:x2c2>", "<dev string:x2d8>" + "<dev string:x21d>", &function_d9c8446437072884);
  devgui::function_cd4e263c1f3018ae("<dev string:x2ea>", "<dev string:x2d8>" + "<dev string:x24c>", &function_d9c8446437072884);
  devgui::function_cd4e263c1f3018ae("<dev string:x306>", "<dev string:x2d8>" + "<dev string:x275>", &function_d9c8446437072884);
  devgui::function_cd4e263c1f3018ae("<dev string:x31c>", "<dev string:x2d8>" + "<dev string:x2a5>", &function_d9c8446437072884);
  devgui::function_cd4e263c1f3018ae("<dev string:x33a>", "<dev string:x2d8>" + "<dev string:x34f>", &function_d9c8446437072884);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root + "<dev string:x353>");
  devgui::function_cd4e263c1f3018ae("<dev string:x35b>", "<dev string:x36d>" + 1, &function_19941ff8edbcef25);
  devgui::function_cd4e263c1f3018ae("<dev string:x37b>", "<dev string:x36d>" + 2, &function_19941ff8edbcef25);
  devgui::function_cd4e263c1f3018ae("<dev string:x38d>", "<dev string:x36d>" + 3, &function_19941ff8edbcef25);
  devgui::function_cd4e263c1f3018ae("<dev string:x39f>", "<dev string:x36d>" + 4, &function_19941ff8edbcef25);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root + "<dev string:x3b1>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b6>", "<dev string:x3bf>", &function_7232d41451a1cc82);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280(root);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3d3>", "<dev string:x3e5>", &function_4f90b6bca8a3ca25);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f7>", "<dev string:x40a>", &function_8c50c54eb583a051);
  devgui::function_77df7fe7dd273e10();
}

function function_4f90b6bca8a3ca25() {
  player = level.players[0];
  player.var_128049716dc1a868 = undefined;
}

function function_19941ff8edbcef25(params) {
  index = int(params[0]);
  str = "<dev string:x41d>" + index;
  playFX(utility::getfx("<dev string:x428>"), level.soda_fountain[str]);
}

function function_c027de0aadf31c03(params) {
  index = int(params[0]);
  player = level.players[0];
  var_72b9afa0b60fdb01 = level.var_74f8d403aa817cfe[index];
  interact = var_72b9afa0b60fdb01.interact;

  if(!var_72b9afa0b60fdb01.var_1f64f52a3ddbc562) {
    var_72b9afa0b60fdb01.var_1f64f52a3ddbc562 = function_ce7b10b337c39774(player, var_72b9afa0b60fdb01);
  }
}

function private function_1dd5dd1c24e45036(params) {
  str_perk = params[0];
  player = level.players[0];
  player.var_17569d43ee1098e7 = 1;
  player.var_9cbdd70caf571160 = 1;
  player function_3b9f48f184a3c0da(str_perk);

  foreach(var_72b9afa0b60fdb01 in level.var_74f8d403aa817cfe) {
    if(var_72b9afa0b60fdb01.var_1f64f52a3ddbc562 && var_72b9afa0b60fdb01.var_1f64f52a3ddbc562.owningplayer) {
      var_72b9afa0b60fdb01.interact function_1fa0e4f95fde5d01(player);
      break;
    }
  }
}

function private function_3b9f48f184a3c0da(str_perk) {
  player = self;

  switch (str_perk) {
    case #"hash_4485ea5afc8ef4ec":
      player.var_128049716dc1a868 = level.var_c554dbd8ca767043;
      break;
    case #"hash_5b88c6956390309e":
      player.var_128049716dc1a868 = level.var_cc2ba027017f2102;
      break;
    case #"hash_8ce81fd37af3e66b":
      player.var_128049716dc1a868 = level.var_d65e6c7c80a4cab2;
      break;
    case #"hash_47874f94af82bbae":
      player.var_128049716dc1a868 = level.var_ee8b894e73278eee;
      break;
  }

  if(player.var_128049716dc1a868) {
    player.var_128049716dc1a868 = arrayrandomize(player.var_128049716dc1a868);
  }
}

function private function_d9c8446437072884(params) {
  str_perk = params[0];
  player = level.players[0];
  player.var_17569d43ee1098e7 = 1;
  player.var_9cbdd70caf571160 = 1;

  if(player zombie_perks::has_perk(str_perk)) {
    iprintlnbold("<dev string:x15b>" + str_perk);
    return;
  }

  if(str_perk == "<dev string:x34f>") {
    player function_cae8a5573a895241();
    return;
  }

  function_b9da91a957cb65a6(player, str_perk);
}

function drawsphere(color, text) {
  if(!isDefined(text)) {
    text = undefined;
  }

  self notify(#"hash_7c471c335f31f49e");
  self endon(#"hash_7c471c335f31f49e");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    sphere(self.origin, 10, color, 0);
    print3d(self.origin, text, color);
    waitframe();
  }
}

function private function_7232d41451a1cc82() {
  self notify(#"hash_d14aed4bc530a81");
  self endon(#"hash_d14aed4bc530a81");
  level endon(#"game_ended");
  bot = function_bce7f564cc6f4af();

  if(!bot) {
    return;
  }

  bot endon(#"death_or_disconnect");
  bot childthread function_5211fd23236d3eb8();
  bot.var_65a8b55c5c68fc4 = "<dev string:x43a>";
  pos = (-11987, 3386, 500);
  var_b20ef0bf827d0216 = spawn("<dev string:x440>", pos, 0);
  bot playerlinkTo(var_b20ef0bf827d0216);
  bot setOrigin(pos);
  bot setplayerangles((12.8, 125, 0));
  wait 2;
  var_4915c0bd9c8c53e6 = undefined;

  foreach(var_67056ae2fc00b2fb in level.var_74f8d403aa817cfe) {
    if(var_67056ae2fc00b2fb.var_1f64f52a3ddbc562 && var_67056ae2fc00b2fb.var_1f64f52a3ddbc562.owningplayer != bot) {
      continue;
    }

    var_4915c0bd9c8c53e6 = var_67056ae2fc00b2fb;
  }

  if(!var_4915c0bd9c8c53e6) {
    bot.var_65a8b55c5c68fc4 = "<dev string:x44d>";
    return;
  }

  if(!var_4915c0bd9c8c53e6.var_1f64f52a3ddbc562) {
    var_4915c0bd9c8c53e6.var_1f64f52a3ddbc562 = function_ce7b10b337c39774(bot, var_4915c0bd9c8c53e6);
    bot.var_65a8b55c5c68fc4 = "<dev string:x454>";
  }

  wait 2;
  bot.var_65a8b55c5c68fc4 = "<dev string:x45e>";
  bot function_3b9f48f184a3c0da("<dev string:x21d>");
  wait 2;
  bot.var_65a8b55c5c68fc4 = "<dev string:x479>";
  var_4915c0bd9c8c53e6.interact function_1fa0e4f95fde5d01(bot);

  while(!var_4915c0bd9c8c53e6.interact.canuse) {
    waitframe();
    continue;
  }

  bot.var_65a8b55c5c68fc4 = "<dev string:x47e>";
  wait 2;
  bot.var_65a8b55c5c68fc4 = "<dev string:x48c>";
  var_4915c0bd9c8c53e6.interact function_1fa0e4f95fde5d01(bot);
}

function private function_5211fd23236d3eb8() {
  self notify(#"hash_1964d93e7c1dd323");
  self endon(#"hash_1964d93e7c1dd323");
  level endon(#"game_ended");
  bot = self;
  bot endon(#"death_or_disconnect");
  color = (0, 1, 0);

  while(true) {
    if(bot.var_65a8b55c5c68fc4) {
      print3d(bot.origin + (0, 0, 10), bot.var_65a8b55c5c68fc4, color);
    }

    waitframe();
  }
}

function private function_bce7f564cc6f4af() {
  level endon(#"game_ended");
  var_e7a717b43846a16 = level.players.size;

  if(var_e7a717b43846a16 >= 4) {
    iprintlnbold("<dev string:x492>");
    return;
  }

  bots::spawn_bots(1, "<dev string:x4bd>");

  while(true) {
    waitframe();
    var_532abd2efdc2a46a = undefined;

    foreach(index, p in level.players) {
      if(index == 0) {
        continue;
      }

      if(p.var_385e40ff6703c565) {
        continue;
      }

      p.var_385e40ff6703c565 = 1;
      var_532abd2efdc2a46a = p;
      break;
    }

    if(var_532abd2efdc2a46a) {
      return var_532abd2efdc2a46a;
    }
  }
}

function private function_8c50c54eb583a051() {
  me = level.players[0];
  pos = (-11987, 3386, 546);
  angle = (12.8, 125, 0);
  me setOrigin(pos);
  me setplayerangles(angle);
}

# /