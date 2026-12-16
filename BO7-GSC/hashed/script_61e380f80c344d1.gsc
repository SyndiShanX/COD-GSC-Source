/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61e380f80c344d1.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\weaponmetadata.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_f9729c60380b35b3;

function private autoexec __init__system__() {
  system::register(#"hash_62fa177e567c04e2", undefined, undefined, &post_init);
}

function private post_init() {
  if(!getdvarint(@ "hash_bb9c6e9d56b8b577", 0)) {
    return;
  }

  if(game_utility::function_21211f3255f8ea58()) {
    return;
  }

  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("scriptables_ready");
  zm_quest::register_quest_step(#"mantis_ee_lost_key", #"hash_b591ac302d08d93", &function_803dcf7ace0b83b9, &function_3bc64f7912a72a5e);
  zm_quest::register_quest_step(#"mantis_ee_lost_key", #"hash_477b0d8876d8d28f", &function_803dcc7ace0b7d20, &function_3bc64e7912a7282b);
  zm_quest::register_quest_step(#"mantis_ee_lost_key", #"hash_8ba085619c7e1688", &function_803dcd7ace0b7f53, &function_3bc64d7912a725f8);
  zm_quest::register_quest_step(#"mantis_ee_lost_key", #"hash_b4233d6a7f324d67", &function_803dd27ace0b8a52, &function_3bc6547912a7355d);
  zm_quest::register_quest_step(#"mantis_ee_lost_key", #"hash_89681be15451d30c", &function_803dd37ace0b8c85, &function_3bc6537912a7332a);
  zm_quest::register_quest_step(#"mantis_ee_lost_key", #"open_crate", &function_803da07ace0b1c5c, &function_3bc6a27912a7e0e7);
  clip = getEnt("lost_key_crate_clip", "script_noteworthy");

  if(clip) {
    clip connectpaths();
    clip notsolid();
  }

  level._effect["pot_damage_effect"] = loadfxasset("vfx_iw8_prop_script_uk_foliage_plant_potted_fern_01_hanging_debris");
  level thread function_be6c8e3631474706();
  level callback::add("quest_item_used", &function_10d5490574837f85);
  level utility::flag_wait("begin_round_logic");
  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"mantis_ee_lost_key");
  level thread function_4f02561e89c6398c();

  function_f46e878e8ec6035e();
}

function private function_be6c8e3631474706() {
  level.var_78063ddc3c438563 = utility::getStructArray("sq_lost_key_container_loc", "targetname");
  level.var_6fbbf4bf418609c7 = utility::getStruct("sq_lost_key_crate_loc", "targetname");
  level.var_6da703457ef89407 = 0;

  for(i = 0; i < level.var_78063ddc3c438563.size; i++) {
    loc = level.var_78063ddc3c438563[i];
    loc thread function_afe6fdf6f4041dd5(i);
  }
}

function function_afe6fdf6f4041dd5(n_index) {
  self.var_c503500995aa2f03 = 0;
  self.var_ab20f5da85948717 = 0;
  self.var_b627885373f8fabd = utility::spawn_model("uk_foliage_plant_potted_fern_01_hanging", self.origin, self.angles);
  self.var_b627885373f8fabd setCanDamage(1);
  thread function_ba830cab5c2b4126();

  if(!isDefined(self.index)) {
    self.index = n_index;
  }
}

function function_9e8f8aabba3a30c8(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "sat_zm_sat_scriptable_lost_key_container_pot" || instance.destroyed) {
    return;
  }

  if(!isPlayer(eattacker)) {
    return;
  }

  var_2da768e7fb40c2bf = self.parent;
  var_2da768e7fb40c2bf.var_c503500995aa2f03 = 1;

  if(var_2da768e7fb40c2bf.var_ab20f5da85948717 && !utility::flag("start_boss_fight")) {
    level.var_6da703457ef89407++;
    playsoundatpos(var_2da768e7fb40c2bf.origin, #"hash_a8d89ece993dce2b");

    switch (level.var_6da703457ef89407) {
      case 1:
        level utility::flag_set("found_first_key");
        eattacker thread play_vo(#"hash_8f5589a17d65db0a", 1);
        break;
      case 2:
        level utility::flag_set("found_second_key");
        break;
      case 3:
        level utility::flag_set("found_third_key");
        break;
      case 4:
        level utility::flag_set("found_fourth_key");
        break;
      case 5:
        level utility::flag_set("found_fifth_key");
        eattacker thread play_vo(#"hash_4f1335026dd47b7b", 0);
        zm_quest::function_cfc1e3884ae813ac(var_2da768e7fb40c2bf.origin + (0, 0, 50), getrandomnavpoint(var_2da768e7fb40c2bf.origin, 150), %"hash_7ce7933eb28adac5");
        utility::flag_set("lost_key_drop");
        break;
    }

    var_2da768e7fb40c2bf.var_ab20f5da85948717 = 0;

    if(var_2da768e7fb40c2bf.var_cc32dd827033ebb5) {
      var_2da768e7fb40c2bf.var_cc32dd827033ebb5 delete();
    }
  } else if(!utility::flag("lost_key_failed") && !utility::flag("lost_key_drop")) {
    level thread function_558d85b131798741();
    level thread zm_quest::restart_quest(#"mantis_ee_lost_key");
  }

  if(self) {
    self freescriptable();
  }
}

function function_ba830cab5c2b4126() {
  level endon(#"game_ended");

  while(true) {
    self.var_b627885373f8fabd waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(utility::flag("start_boss_fight")) {
      continue;
    }

    if(!isPlayer(attacker)) {
      continue;
    }

    self.var_c503500995aa2f03 = 1;

    if(self.var_b627885373f8fabd && self.var_b627885373f8fabd.origin) {
      playFX(level._effect["pot_damage_effect"], self.var_b627885373f8fabd.origin);
    }

    zm_quest::function_6265be8d0549e1b1(#"mantis_ee_lost_key", #"hash_e1cf349ab6fc611d");

    if(self.var_ab20f5da85948717 && !utility::flag("start_boss_fight")) {
      level.var_6da703457ef89407++;
      playsoundatpos(self.var_b627885373f8fabd.origin, #"hash_a8d89ece993dce2b");

      switch (level.var_6da703457ef89407) {
        case 1:
          level utility::flag_set("found_first_key");
          attacker thread play_vo(#"hash_8f5589a17d65db0a", 1);
          zm_quest::function_4eefe6de31f5ddab(#"mantis_ee_lost_key", #"hash_2084ea61da130cae", self.index);
          break;
        case 2:
          level utility::flag_set("found_second_key");
          zm_quest::function_4eefe6de31f5ddab(#"mantis_ee_lost_key", #"hash_f7e8f6c9bda536c2", self.index);
          break;
        case 3:
          level utility::flag_set("found_third_key");
          zm_quest::function_4eefe6de31f5ddab(#"mantis_ee_lost_key", #"hash_84cc28427b8ea945", self.index);
          break;
        case 4:
          level utility::flag_set("found_fourth_key");
          zm_quest::function_4eefe6de31f5ddab(#"mantis_ee_lost_key", #"hash_421c0daceea1a0ee", self.index);
          break;
        case 5:
          level utility::flag_set("found_fifth_key");
          attacker thread play_vo(#"hash_4f1335026dd47b7b", 0);
          zm_quest::function_4eefe6de31f5ddab(#"mantis_ee_lost_key", #"hash_f4e4e922dcbac399", self.index);

          if(self.target) {
            var_4b6f53419623d0ff = utility::getStruct(self.target);
            var_5d911459431eafb7 = getclosestpointonnavmesh(var_4b6f53419623d0ff.origin);
            level thread zm_quest::function_cfc1e3884ae813ac(self.origin, var_5d911459431eafb7, %"hash_7ce7933eb28adac5");
          } else {
            zm_quest::function_cfc1e3884ae813ac(self.origin + (0, 0, 50), getrandomnavpoint(self.origin, 150), %"hash_7ce7933eb28adac5");
          }

          utility::flag_set("lost_key_drop");
          break;
      }

      self.var_ab20f5da85948717 = 0;

      if(self.var_cc32dd827033ebb5) {
        self.var_cc32dd827033ebb5 delete();
      }
    } else if(!utility::flag("lost_key_failed") && !utility::flag("lost_key_drop")) {
      level thread function_558d85b131798741();
      level thread zm_quest::restart_quest(#"mantis_ee_lost_key");
    }

    if(self.var_b627885373f8fabd) {
      self.var_b627885373f8fabd delete();
    }

    if(self.var_c503500995aa2f03) {
      break;
    }

    waitframe();
  }
}

function private function_803dcf7ace0b83b9(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  if(utility::flag("lost_key_failed")) {
    level waittill(#"hash_1341555b3190641a");
    utility::flag_clear("lost_key_failed");
  }

  level thread function_5038f5c667611330();
  level utility::flag_wait("found_first_key");
}

function private function_3bc64f7912a72a5e(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_6da703457ef89407++;
    function_53f960e596935b5b();
    level utility::flag_set("found_first_key");
  }
}

function private function_803dcc7ace0b7d20(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_5038f5c667611330();
  level utility::flag_wait("found_second_key");
}

function private function_3bc64e7912a7282b(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_6da703457ef89407++;
    function_53f960e596935b5b();
    level utility::flag_set("found_second_key");
  }
}

function private function_803dcd7ace0b7f53(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_5038f5c667611330();
  level utility::flag_wait("found_third_key");
}

function private function_3bc64d7912a725f8(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_6da703457ef89407++;
    function_53f960e596935b5b();
    level utility::flag_set("found_third_key");
  }
}

function private function_803dd27ace0b8a52(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_5038f5c667611330();
  level utility::flag_wait("found_fourth_key");
}

function private function_3bc6547912a7355d(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_6da703457ef89407++;
    function_53f960e596935b5b();
    level utility::flag_set("found_fourth_key");
  }
}

function private function_803dd37ace0b8c85(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_5038f5c667611330();
  level utility::flag_wait("found_fifth_key");
}

function private function_3bc6537912a7332a(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_6da703457ef89407++;
    function_53f960e596935b5b();
    level utility::flag_set("found_fifth_key");
  }
}

function private function_803da07ace0b1c5c(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    utility::flag_set("lost_key_drop");
    utility::flag_set("lost_key_pickup");
    return;
  }

  utility::flag_wait("lost_key_pickup");
  level thread function_6248b4a94e8ee2c5();
  level utility::flag_wait("lost_key_ee_compeleted");
}

function private function_3bc6a27912a7e0e7(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("lost_key_ee_compeleted");

    if(level.var_6fbbf4bf418609c7.reward_cache) {
      level.var_6fbbf4bf418609c7.reward_cache delete();
    }

    clip = getEnt("lost_key_crate_clip", "script_noteworthy");

    if(clip) {
      clip connectpaths();
      clip notsolid();
    }
  }
}

function function_5038f5c667611330() {
  var_bc4f5542412fa64d = [];

  foreach(loc in level.var_78063ddc3c438563) {
    if(loc && !loc.var_c503500995aa2f03) {
      var_bc4f5542412fa64d[var_bc4f5542412fa64d.size] = loc;
    }
  }

  if(var_bc4f5542412fa64d.size > 0) {
    var_c4ae55f82e4886ca = zm_quest::function_73720cdf21c3cfd7(#"mantis_ee_lost_key", #"hash_e1cf349ab6fc611d");

    if(var_c4ae55f82e4886ca) {
      foreach(loc in var_bc4f5542412fa64d) {
        if(loc.index == var_c4ae55f82e4886ca) {
          var_186a41495b4b4bd2 = loc;
          break;
        }
      }
    } else {
      var_186a41495b4b4bd2 = utility::array_random(var_bc4f5542412fa64d);
    }

    var_186a41495b4b4bd2.var_ab20f5da85948717 = 1;
    var_186a41495b4b4bd2.var_cc32dd827033ebb5 = utility::spawn_model(var_186a41495b4b4bd2.script_noteworthy, var_186a41495b4b4bd2.origin + (0, 0, -30), var_186a41495b4b4bd2.angles);

    if(var_186a41495b4b4bd2.index) {
      zm_quest::function_4eefe6de31f5ddab(#"mantis_ee_lost_key", #"hash_e1cf349ab6fc611d", var_186a41495b4b4bd2.index);
    }

    var_186a41495b4b4bd2 thread function_68bc6af79054efd();
  }
}

function function_4f02561e89c6398c() {
  level endon(#"game_ended");
  level endon(#"lost_key_ee_compeleted");

  while(true) {
    level waittill(#"pre_timetravel_done");
    duration = level.timetravel.data.var_112499166fd9e386 + level.timetravel.data.var_7637b7d83be7adf4;
    wait duration;

    foreach(loc in level.var_78063ddc3c438563) {
      if(loc && loc.var_c503500995aa2f03) {
        loc thread function_afe6fdf6f4041dd5();
      }
    }

    level notify(#"hash_1341555b3190641a");
  }
}

function function_558d85b131798741() {
  level.var_6da703457ef89407 = 0;
  level.var_78063ddc3c438563 = utility::getStructArray("sq_lost_key_container_loc", "targetname");

  foreach(loc in level.var_78063ddc3c438563) {
    if(loc.var_ab20f5da85948717) {
      loc.var_ab20f5da85948717 = 0;
      loc.var_cc32dd827033ebb5 delete();
    }
  }

  level utility::flag_clear("found_first_key");
  level utility::flag_clear("found_second_key");
  level utility::flag_clear("found_third_key");
  level utility::flag_clear("found_fourth_key");
  level utility::flag_clear("found_fifth_key");
  utility::flag_set("lost_key_failed");
}

function function_68bc6af79054efd() {
  level endon(#"game_ended");
  self.var_cc32dd827033ebb5 endon(#"death");
  self.var_ab47d60368ed0380 = [];

  while(isDefined(self.var_cc32dd827033ebb5)) {
    foreach(player in level.players) {
      if(player zombie_perks::has_perk("specialty_death_perception") && namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
        if(distancesquared(player.origin, self.origin) < squared(300)) {
          if(!arraycontains(self.var_ab47d60368ed0380, player)) {
            self.var_ab47d60368ed0380 = arraycombineunique(self.var_ab47d60368ed0380, [player]);
            self.var_cc32dd827033ebb5 showtoplayer(player);
            self.var_cc32dd827033ebb5 hudoutlineenableforclient(player, "death_perception_mantis_mq");
          }

          continue;
        }

        if(arraycontains(self.var_ab47d60368ed0380, player)) {
          self.var_ab47d60368ed0380 = arrayremove(self.var_ab47d60368ed0380, player);
          self.var_cc32dd827033ebb5 hudoutlinedisableforclient(player);
          self.var_cc32dd827033ebb5 hidefromplayer(player);
        }
      }
    }

    wait 0.1;
  }
}

function function_10d5490574837f85(params) {
  itembundle = params.bundle;
  player = params.player;

  if(itembundle.ref == "sat_zm_quest_mantis_ee_lost_key") {
    player playsoundtoteam("evt_ee_complete_success_stinger", player.team);
    utility::flag_set("lost_key_pickup");
    zm_quest::function_4eefe6de31f5ddab(#"mantis_ee_lost_key", #"hash_852313ee81aa4dac", 1);
  }
}

function function_6248b4a94e8ee2c5() {
  level utility::flag_wait("begin_round_logic");
  var_4c2e06924cf3cc6a = % "hash_30d1f71d3877d096";
  var_51e7762161c87a69 = level.var_6fbbf4bf418609c7;
  var_51e7762161c87a69.reward_cache = utility::spawn_model(var_51e7762161c87a69.script_noteworthy, var_51e7762161c87a69.origin, var_51e7762161c87a69.angles);
  var_da6fb44cbe49338d = [];
  clip = getEnt("lost_key_crate_clip", "script_noteworthy");

  if(clip) {
    clip disconnectPaths();
    clip solid();
  }

  playsoundatpos(level.var_6fbbf4bf418609c7.origin, #"hash_ceba5926772db5b0");

  foreach(player in level.players) {
    var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_lost_key_ee_rewards", "Default");
    interact = common_cache::function_74364c32a1e82886(var_4c2e06924cf3cc6a, var_51e7762161c87a69.origin + (0, 0, 30), 50, &function_20c57d37ed73018a);
    interact sethintonobstruction("show");
    common_cache::function_61ef9e0b74e10aaf(interact.cache, var_8b5270de14dff72e);

    for(i = 0; i < var_8b5270de14dff72e.size; i++) {
      item_name = var_8b5270de14dff72e[i];
      weapondata = undefined;

      if(common_item::function_3cba34a99d02cd9(item_name) == "weapon") {
        var_7459e788130a8c38 = getscriptbundlefieldvalues(item_name, [#"baseweapon", #"rarity"]);
        weaponname = var_7459e788130a8c38.baseweapon;
        rarity = var_7459e788130a8c38.rarity;
        var_45e2a5990e58404e = player weaponmetadata::function_c68204eff69ed046(weaponname);

        if(isDefined(var_45e2a5990e58404e)) {
          item_name = item_weapon::function_3da93a43aae4473d(var_45e2a5990e58404e.basename, rarity);
          weapondata = item_weapon::function_fdc74b9be99fda2f(var_45e2a5990e58404e);
          weapondata.rarity = rarity;
          weapondata.weaponobj = var_45e2a5990e58404e;
        }
      }

      var_af5796be0851ac17 = !isDefined(weapondata);
      common_cache::function_990ee9d9acd2d1d5(interact.cache, player, item_name, undefined, var_af5796be0851ac17, undefined, weapondata);
    }

    interact enableplayeruse(player);
    var_da6fb44cbe49338d[var_da6fb44cbe49338d.size] = interact;
    interact.owner = player;

    foreach(otherplayer in level.players) {
      if(otherplayer != player) {
        interact disableplayeruse(otherplayer);
      }
    }
  }

  level thread function_fdf18b61df226cc3(var_da6fb44cbe49338d, var_51e7762161c87a69.reward_cache);
}

function function_fdf18b61df226cc3(var_da6fb44cbe49338d, var_2c6a22ec78a6b37e) {
  level endon(#"game_ended");
  level thread function_38c9bc2223b03(var_2c6a22ec78a6b37e);

  while(var_da6fb44cbe49338d.size > 0) {
    var_d57394a345db40cf = [];

    foreach(cache_interact in var_da6fb44cbe49338d) {
      if(cache_interact) {
        if(common_cache::iscontainerempty(cache_interact.cache) || !isPlayer(cache_interact.owner)) {
          cache_interact notify(#"death");

          if(cache_interact) {
            cache_interact delete();
          }

          continue;
        }

        var_d57394a345db40cf[var_d57394a345db40cf.size] = cache_interact;
      }
    }

    var_da6fb44cbe49338d = var_d57394a345db40cf;
    wait 0.1;
  }

  level notify(#"hash_c2afd573bd86d7e0");
  level utility::flag_set("lost_key_ee_compeleted");
}

function function_38c9bc2223b03(var_2c6a22ec78a6b37e) {
  level endon(#"game_ended");
  level waittill(#"hash_c2afd573bd86d7e0");
  level waittill(#"pre_timetravel_done");
  duration = level.timetravel.data.var_112499166fd9e386 + level.timetravel.data.var_7637b7d83be7adf4;
  wait duration;

  if(var_2c6a22ec78a6b37e) {
    var_2c6a22ec78a6b37e delete();
  }

  clip = getEnt("lost_key_crate_clip", "script_noteworthy");

  if(clip) {
    clip connectpaths();
    clip notsolid();
  }
}

function function_20c57d37ed73018a(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function play_vo(var_5b9974b3989bb6b2, var_1fc51011987c93fe) {
  level endon(#"game_ended");
  var_d737580b6b81a394 = "";

  if(var_1fc51011987c93fe) {
    var_d737580b6b81a394 = #"bc_flavor_player_positive";
  } else {
    var_d737580b6b81a394 = #"bc_flavor_player_negative";
  }

  wait 1;
  thread zm_vo::function_8c1a12974bd11f01(var_5b9974b3989bb6b2, var_d737580b6b81a394);
}

function function_53f960e596935b5b() {
  var_c4f1208d870591b6 = zm_quest::function_73720cdf21c3cfd7(#"mantis_ee_lost_key", #"hash_2084ea61da130cae");
  var_c4f11f8d87058f83 = zm_quest::function_73720cdf21c3cfd7(#"mantis_ee_lost_key", #"hash_f7e8f6c9bda536c2");
  var_c4f11e8d87058d50 = zm_quest::function_73720cdf21c3cfd7(#"mantis_ee_lost_key", #"hash_84cc28427b8ea945");
  var_c4f1258d87059cb5 = zm_quest::function_73720cdf21c3cfd7(#"mantis_ee_lost_key", #"hash_421c0daceea1a0ee");
  var_c4f1248d87059a82 = zm_quest::function_73720cdf21c3cfd7(#"mantis_ee_lost_key", #"hash_f4e4e922dcbac399");

  foreach(loc in level.var_78063ddc3c438563) {
    if(var_c4f1208d870591b6) {
      if(loc.index == var_c4f1208d870591b6) {
        loc function_7ec707e8c35c4f50();
        break;
      }
    }

    if(var_c4f11f8d87058f83) {
      if(loc.index == var_c4f11f8d87058f83) {
        loc function_7ec707e8c35c4f50();
        break;
      }
    }

    if(var_c4f11e8d87058d50) {
      if(loc.index == var_c4f11e8d87058d50) {
        loc function_7ec707e8c35c4f50();
        break;
      }
    }

    if(var_c4f1258d87059cb5) {
      if(loc.index == var_c4f1258d87059cb5) {
        loc function_7ec707e8c35c4f50();
        break;
      }
    }

    if(var_c4f1248d87059a82) {
      if(loc.index == var_c4f1248d87059a82) {
        loc function_7ec707e8c35c4f50();
        level utility::flag_wait_all("zm_quest_initialized", "scriptables_ready", "begin_round_logic");

        if(zm_quest::function_73720cdf21c3cfd7(#"mantis_ee_lost_key", #"hash_852313ee81aa4dac")) {
          level thread function_6248b4a94e8ee2c5();
        } else if(loc.target) {
          var_4b6f53419623d0ff = utility::getStruct(loc.target);
          var_5d911459431eafb7 = getclosestpointonnavmesh(var_4b6f53419623d0ff.origin);
          level thread zm_quest::function_cfc1e3884ae813ac(loc.origin, var_5d911459431eafb7, %"hash_7ce7933eb28adac5");
          utility::flag_set("lost_key_drop");
        } else {
          zm_quest::function_cfc1e3884ae813ac(self.origin + (0, 0, 50), getrandomnavpoint(self.origin, 150), %"hash_7ce7933eb28adac5");
        }

        break;
      }
    }
  }
}

function function_7ec707e8c35c4f50() {
  self.var_c503500995aa2f03 = 1;
  self.var_ab20f5da85948717 = 0;

  if(self.var_b627885373f8fabd) {
    self.var_b627885373f8fabd delete();
  }

  level.var_78063ddc3c438563 = arrayremove(level.var_78063ddc3c438563, self);
}

function function_f46e878e8ec6035e() {
  root = "<dev string:x24>";
  devgui::function_9082edeb5db93280(root + "<dev string:x41>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x48>", "<dev string:x48>", &function_a04a3ff68025264);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x61>", "<dev string:x61>", &function_aa439f41068c67ba);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x74>", "<dev string:x74>", &function_a361a1f427a6c42a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x87>", "<dev string:x87>", &function_15aadba181fa2ac3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9b>", "<dev string:x9b>", &function_a10ed930d9527a27);
  devgui::function_77df7fe7dd273e10();
}

function function_a04a3ff68025264() {
  level endon(#"game_ended");
  level.var_78063ddc3c438563 = utility::getStructArray("<dev string:xb0>", "<dev string:xca>");

  foreach(loc in level.var_78063ddc3c438563) {
    loc thread drawsphere();
  }
}

function function_aa439f41068c67ba() {
  function_6248b4a94e8ee2c5();
}

function function_a361a1f427a6c42a() {
  foreach(loc in level.var_78063ddc3c438563) {
    var_4b6f53419623d0ff = utility::getStruct(loc.target);
    var_5d911459431eafb7 = getclosestpointonnavmesh(var_4b6f53419623d0ff.origin);
    item = level zm_quest::function_cfc1e3884ae813ac(loc.origin, var_5d911459431eafb7, %"hash_7ce7933eb28adac5");
    wait 1;

    if(item) {
      item thread drawsphere((0, 0, 1));
    }
  }
}

function drawsphere(color) {
  self notify(#"hash_dc8b34de5fd41fd5");
  self endon(#"hash_dc8b34de5fd41fd5");
  level endon(#"game_ended");

  if(self.var_b627885373f8fabd) {
    self.var_b627885373f8fabd endon(#"death");
  }

  var_8ffb5fae1c3df313 = color ?? (1, 1, 1);
  draw_origin = self.origin - (0, 0, 20);

  while(true) {
    if(self.var_c503500995aa2f03) {
      break;
    }

    if(self.var_ab20f5da85948717) {
      var_8ffb5fae1c3df313 = (1, 1, 0);
    }

    sphere(draw_origin, 10, var_8ffb5fae1c3df313, 0);
    waitframe();
  }
}

function function_15aadba181fa2ac3() {
  level utility::flag_set("<dev string:xd5>");
}

function function_a10ed930d9527a27() {
  level utility::flag_clear("<dev string:xd5>");
}

# /