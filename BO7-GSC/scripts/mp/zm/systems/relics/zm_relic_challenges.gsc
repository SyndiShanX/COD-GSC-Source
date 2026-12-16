/****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\relics\zm_relic_challenges.gsc
****************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\interaction.gsc;
#using script_49e4a4c208f44b76;
#using script_4bf223434bdc0646;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_61b40095fd0502f0;
#using scripts\common\ai\aitypes\zombie_shade\zombie_shade_loot_consume.gsc;
#using script_657e27b4628aaf50;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_exfil_sat.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\ae_utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hud_message;

#namespace namespace_280f87ba3e1aae8a;

function private autoexec __init__system__() {
  system::register(#"hash_b9b76232db2c5b13", undefined, undefined, &function_678266d57d8dc10b);
}

function function_678266d57d8dc10b() {
  if(!getdvarint(@ "hash_efdacc1f05df4bb2") && !level.var_8a98c33a6b47db4a) {
    return;
  }

  level thread function_46318015d84d9c9c();

  function_26a87ef344f8c066();
}

function function_46318015d84d9c9c() {
  utility::registersharedfunc(#"relics", #"hash_451c73a6e8610575", &function_613ece531099836c);
  utility::registersharedfunc(#"relics", #"hash_92f85ae2899481f9", &function_f4e21bb3d60470a2);
  utility::registersharedfunc(#"relics", #"hash_fa38053c35d06488", &function_7a3ab9a462873d15);
  level._effect[#"hash_c8bb89e284b41a34"] = loadfxasset("vfx_t10_gameplay_zm_points_of_power_trap_inside_3p");
  level._effect[#"hash_4cb6afd5f8c35d31"] = loadfxasset("vfx_t10_gameplay_zm_loot_trail_legendary");
  callback::add(#"hash_1c0d5271eaecb02d", &function_478f86b7a9f3719c);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_451c73a6e8610575", &function_b03373a907a5d47c);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_fa38053c35d06488", &function_7a3ab9a462873d15);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_81cef8565801bc72", &function_dae076aac4ed4a4d);
}

function function_118f0068f03dc97f(var_13966754f1d14be6, var_c566bafc8de72e52, var_758e205ec8d1c0a9, var_6682abccda33a41, var_10d9037598090239) {
  utility::registersharedfunc(var_13966754f1d14be6, #"hash_cb02e0a4c4ea830d", var_c566bafc8de72e52);
  utility::registersharedfunc(var_13966754f1d14be6, #"hash_1ce3a63041775f04", var_758e205ec8d1c0a9);

  if(var_6682abccda33a41) {
    utility::registersharedfunc(var_13966754f1d14be6, #"hash_e042082431a803da", var_6682abccda33a41);
  }

  if(var_10d9037598090239) {
    utility::registersharedfunc(var_13966754f1d14be6, #"hash_f50e57484a42476e", var_10d9037598090239);
  }
}

function function_613ece531099836c(var_596590136b015a9e, var_c5018437db1be57d, var_276b20dd7d396c42) {
  self notify(#"hash_a3d01dce1a38e8db");
  self endon(#"hash_a3d01dce1a38e8db");

  if(!isDefined(level.var_c4ffb30e278ebec8)) {
    return;
  }

  var_3a47bd8649a3086c = level.var_c4ffb30e278ebec8[var_596590136b015a9e].var_f7e80a0ac856b06b;

  if(!isxhashasset(var_3a47bd8649a3086c)) {
    var_3a47bd8649a3086c = getxhashasset("relic_challenge:" + var_3a47bd8649a3086c);
  }

  level.var_65cedb384457695e = {};
  level.var_65cedb384457695e.bundle = getscriptbundle(var_3a47bd8649a3086c);
  level.var_65cedb384457695e.var_596590136b015a9e = var_596590136b015a9e;
  level.var_65cedb384457695e.var_276b20dd7d396c42 = var_276b20dd7d396c42;
  level namespace_c4ffb30e278ebec8::function_8603fa8bc8d11175();
  level utility::waittill_any_timeout(3, "relics_deactivated");
  level thread utility::callsharedfunc(level.var_65cedb384457695e.bundle.modifiertype, #"hash_cb02e0a4c4ea830d");
  level thread function_a67deb554faab7b6();
  level.var_65cedb384457695e.var_3a04ef2068c13fc9 = 1;
  level.var_65cedb384457695e.var_221f8a198c178951 = level.var_65cedb384457695e.bundle.waveamount;
  level.var_65cedb384457695e.kills = 0;
  level.var_65cedb384457695e.var_1aed0a0bd5c86d64 = 1;
  level.var_65cedb384457695e.var_9a568e9248bb7e76 = "none";
  level.var_65cedb384457695e.var_1bb38d27b26a307f = "WAVE_BASE";

  if(!isDefined(level.var_65cedb384457695e.var_5f5a4c78392f70e1)) {
    level.var_65cedb384457695e.var_5f5a4c78392f70e1 = 0;
  }

  level.var_65cedb384457695e.var_1cf69a25ca9cefdc = [];
  level.var_65cedb384457695e.var_189abf4197963d87 = 1;
  level.var_65cedb384457695e.var_5a5572cb1045b08f = level.var_65cedb384457695e.bundle.waveamount;

  if(level.var_65cedb384457695e.bundle.var_bdc2eceba3810f8 > 0) {
    level.var_65cedb384457695e.var_5a5572cb1045b08f = level.var_65cedb384457695e.bundle.var_bdc2eceba3810f8;
  }

  function_720b5a51388b94b5();
  level.var_65cedb384457695e.var_d4cfa5fb0531122c = [];

  foreach(entry in level.var_65cedb384457695e.bundle.var_659c0fbec56df060) {
    level.var_65cedb384457695e.var_d4cfa5fb0531122c[entry.overridesubclass] = entry.spawnersubclass;
  }

  var_f0b80e6e8e56dcd7 = "super_aether_shroud";
  level.var_65cedb384457695e.postfxbundle = level.var_926e98bf69477553[var_f0b80e6e8e56dcd7].var_67f9d640c30063e7;

  if(level.var_c4ffb30e278ebec8[var_596590136b015a9e].tier) {
    switch (level.var_c4ffb30e278ebec8[var_596590136b015a9e].tier) {
      case 1:
        var_f0b80e6e8e56dcd7 = level.var_7cbe31c66e6e65da["easy"].var_32140760af0ab16f;
        break;
      case 2:
        var_f0b80e6e8e56dcd7 = level.var_7cbe31c66e6e65da["medium"].var_32140760af0ab16f;
        break;
      case 3:
        var_f0b80e6e8e56dcd7 = level.var_7cbe31c66e6e65da["hard"].var_32140760af0ab16f;
        break;
      default:
        break;
    }

    level.var_65cedb384457695e.postfxbundle = var_f0b80e6e8e56dcd7;

    if(level.var_65cedb384457695e.var_5633fa3bad23e21b) {
      level.var_65cedb384457695e.postfxbundle = level.var_65cedb384457695e.var_5633fa3bad23e21b;
    }

    foreach(player in level.players) {
      if(!getdvarint(@ "hash_53fdf0902a70f4dd")) {
        pbgpostfxbundlestart(player, level.var_65cedb384457695e.postfxbundle);
      }
    }

    utility::callsharedfunc(#"relics", #"hash_740ebfbd9ecd064f", level.var_c4ffb30e278ebec8[var_596590136b015a9e].tier);
    level utility::callsharedfunc(#"relics", #"hash_fffe3af0c01c0420", level.var_c4ffb30e278ebec8[var_596590136b015a9e].tier);
  }

  level.var_65cedb384457695e.var_f0b80e6e8e56dcd7 = var_f0b80e6e8e56dcd7;
  zm_round_spawning::function_b1aacaee86092345(1, "relic_challenge_begin");
  level utility::callsharedfunc(#"relics", #"hash_ef2fe1dfec487c71");
  var_dc3b3f2455215151 = getaiarray("team_two_hundred");

  foreach(ai in var_dc3b3f2455215151) {
    if(ai.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.ejectedsubclass) {
      ai.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.ejectedsubclass = undefined;
    }
  }

  function_fa45a45eabc7f559();
  zm_quest::function_943d56a5fe5194de(1, var_dc3b3f2455215151);
  var_6099d3f6ae78f315 = 0;

  switch (level.players.size) {
    case 2:
      var_6099d3f6ae78f315 = level.var_65cedb384457695e.bundle.var_775c5e44423ff508;
      break;
    case 3:
      var_6099d3f6ae78f315 = level.var_65cedb384457695e.bundle.var_34a3ccb38a2d4293;
      break;
    case 4:
      var_6099d3f6ae78f315 = level.var_65cedb384457695e.bundle.var_65298c51cc7a904a;
      break;
    default:
      break;
  }

  level.var_65cedb384457695e.bundle.var_f528330bcb9dbd5c.killsneeded += var_6099d3f6ae78f315;
  level.var_65cedb384457695e.bundle.var_1b60eba83ccfc385.killsneeded += var_6099d3f6ae78f315;
  level.var_65cedb384457695e.bundle.var_68c10c658bb1eaf.killsneeded += var_6099d3f6ae78f315;
  var_81a88c868799b089 = getscriptbundle(level.var_65cedb384457695e.bundle.var_ed2af4ca9756d69f);
  zm_quest::function_61f7df5fddf96cd1();
  zm_quest::function_cd1f2fee4749fb0a(1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_9f49b2a045ece8ae(0, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_bf63bf6d044ad598(level.var_65cedb384457695e.var_189abf4197963d87, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_49f2a6a3c1320a6d(level.var_65cedb384457695e.var_5a5572cb1045b08f, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  level.var_65cedb384457695e.var_81a88c868799b089 = var_81a88c868799b089;
  level.var_65cedb384457695e.var_8435a4b4137d0fa9 = [];
  level callback::add("on_relic_challenge_objective_updated", &function_c8a0f59f58a21a44);
  level callback::callback("on_relic_challenge_objective_updated");
  zm_quest::function_3c363613c60958f5("relic_challenge_active");
  level utility::flag_set("relic_challenge_active");
  level.var_9075568a1189c7c9 = 1;
  level.var_6f7c74f0631d7019 = 1;
  level thread function_e2a39d56b9a0431b();
  level thread function_1a2172027f36bef8();
  level callback::add(#"on_ai_killed", &function_a76f7bc479248301);
  level callback::add(#"player_spawned", &on_player_spawn);
  level callback::add("special_round_start", &function_a67deb554faab7b6);
  level callback::add("on_zombie_viper_eject", &on_zombie_viper_eject);
  level callback::callback(#"hash_cc320162d769daec");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_1c1045bc5f007321");

  foreach(player in level.players) {
    player playlocalsound(#"hash_3a6f936f234c0772");
    player.var_9fb6f9710ba1c1cb = 1;
    player.var_fe51dfbe86583eb2 = 1;

    if(player.dawg) {
      player notify(#"killstreak_cancel");
      player callback::callback(#"killstreak_cancel");
      player.dawg dawg::function_f98e1e6151761c09();
    }
  }

  if(level utility::flag("exfil_window_active")) {
    namespace_6538eb3d75c4239b::function_e6d25909c7962ebf("disable");
    namespace_6538eb3d75c4239b::function_ca4b478da8448624(0);
  }

  level thread function_c9f01891fea40763();
  level thread function_c2e2628a2153edd9();
}

function function_c9f01891fea40763(round_number) {
  self notify(#"hash_2fba497a12bbedc7");
  self endon(#"hash_2fba497a12bbedc7");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  level.var_8266f83b288a2265 = 1;

  while(level.var_8266f83b288a2265) {
    if(level.var_65cedb384457695e.var_1c47584a404d3e80) {
      while(level.var_65cedb384457695e.var_1c47584a404d3e80) {
        wait 1;
      }
    }

    var_3ea17ee00a8efd43 = function_d07ee4921bf4e74b(level.var_65cedb384457695e.var_3a04ef2068c13fc9);
    var_b0245466ae6c8a7a = function_d07ee4921bf4e74b(level.var_65cedb384457695e.var_3a04ef2068c13fc9 + 1);

    if((var_3ea17ee00a8efd43 != var_b0245466ae6c8a7a || level.var_65cedb384457695e.var_3a04ef2068c13fc9 == level.var_65cedb384457695e.var_221f8a198c178951) && level.var_65cedb384457695e.var_1bb38d27b26a307f == "WAVE_BASE") {
      level.var_65cedb384457695e.var_1bb38d27b26a307f = "WAVE_BASE_MILESTONE";
    }

    function_149962a238edbe60(var_3ea17ee00a8efd43);
    var_cf16460c5f637668 = function_c64bef3463dfa312();
    level.var_65cedb384457695e.var_9a568e9248bb7e76 = var_3ea17ee00a8efd43;
    var_1c3d219b34d9181b = level.var_65cedb384457695e.bundle.var_618de9e73de3a48d;
    round_number = zm_round_logic::function_c00961f92fc28240();
    round_number = maxint(round_number, var_1c3d219b34d9181b);

    if(!isDefined(level.var_65cedb384457695e.var_fb53deeb0d392b43.var_d52e7c104c81b620)) {
      level.var_65cedb384457695e.var_fb53deeb0d392b43.var_d52e7c104c81b620 = level.var_a009ab14ee0d3223.var_63a0ca44b877a390;
    }

    var_5b845706f6ce8670 = clampint(level.var_65cedb384457695e.var_fb53deeb0d392b43.var_d52e7c104c81b620, 1, level.var_a009ab14ee0d3223.var_63a0ca44b877a390);

    foreach(player in level.players) {
      var_c60105d2445aa45f = "zombie_base";
      var_c60105d2445aa45f = function_c212402f99fdec90();
      var_cd0d7d20957ea238 = var_c60105d2445aa45f;

      if(level.var_65cedb384457695e.var_d4cfa5fb0531122c[var_cd0d7d20957ea238]) {
        var_cd0d7d20957ea238 = level.var_65cedb384457695e.var_d4cfa5fb0531122c[var_cd0d7d20957ea238];
      }

      var_de48a45b1c40e0e4 = zone_spawner::function_6776c0f9111aaf8f(var_cd0d7d20957ea238, undefined, 1);

      if(level.var_65cedb384457695e.var_5f5a4c78392f70e1 < var_5b845706f6ce8670) {
        level thread function_fcc576ce75ae207c(var_c60105d2445aa45f, var_de48a45b1c40e0e4, round_number);
      }

      if(level.var_65cedb384457695e.var_1bb38d27b26a307f == "WAVE_SPECIAL" || level.var_65cedb384457695e.var_1bb38d27b26a307f == "WAVE_ELITE") {
        var_827e514206fd3d08 = function_312bb4d3627a90f3();
        var_c60105d2445aa45f = var_827e514206fd3d08[0];
        var_8935a1b05cebb359 = var_827e514206fd3d08[1];

        if(level.var_65cedb384457695e.var_5f5a4c78392f70e1 < level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
          var_4dd2d8ec20913af9 = level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].var_268594af3c908e17;
          var_728d451bcb08700b = level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].spawns.size;
          var_f39bc03f61d4d152 = level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].kills;
          var_e1181bcbdc3a70e7 = level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].var_9457e9e31482056a;
          var_7817852a70418b3c = level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].var_d74c533c8c787344 ?? 0;

          if(var_c60105d2445aa45f != "none" && var_728d451bcb08700b < var_4dd2d8ec20913af9 && var_f39bc03f61d4d152 + var_728d451bcb08700b + var_7817852a70418b3c < var_e1181bcbdc3a70e7) {
            var_cd0d7d20957ea238 = var_c60105d2445aa45f;

            if(level.var_65cedb384457695e.var_d4cfa5fb0531122c[var_cd0d7d20957ea238]) {
              var_cd0d7d20957ea238 = level.var_65cedb384457695e.var_d4cfa5fb0531122c[var_cd0d7d20957ea238];
            }

            var_de48a45b1c40e0e4 = zone_spawner::function_6776c0f9111aaf8f(var_cd0d7d20957ea238, undefined, 1);
            level thread function_fcc576ce75ae207c(var_c60105d2445aa45f, var_de48a45b1c40e0e4, round_number, var_8935a1b05cebb359);
            wait 2;
          }
        }
      }

      wait 0.1;
    }

    wait var_cf16460c5f637668;
  }
}

function function_d07ee4921bf4e74b(Wave) {
  var_6479ffdd9d94769b = Wave / level.var_65cedb384457695e.bundle.waveamount;
  var_9a568e9248bb7e76 = "EARLY";

  if(var_6479ffdd9d94769b >= (level.var_65cedb384457695e.bundle.var_8507b70b3844950e ?? 0.5)) {
    var_9a568e9248bb7e76 = "MID";
  }

  if(var_6479ffdd9d94769b >= (level.var_65cedb384457695e.bundle.var_98bad84bf937e26c ?? 0.7)) {
    var_9a568e9248bb7e76 = "LATE";
  }

  return var_9a568e9248bb7e76;
}

function function_149962a238edbe60(var_3ea17ee00a8efd43) {
  switch (var_3ea17ee00a8efd43) {
    case #"hash_1093cc9874dcca5c":
      level.var_65cedb384457695e.var_fb53deeb0d392b43 = level.var_65cedb384457695e.bundle.var_f528330bcb9dbd5c;
      break;
    case #"hash_17970e6c9cbefa65":
      level.var_65cedb384457695e.var_fb53deeb0d392b43 = level.var_65cedb384457695e.bundle.var_1b60eba83ccfc385;
      break;
    case #"hash_f2d854ff09e04b81":
      level.var_65cedb384457695e.var_fb53deeb0d392b43 = level.var_65cedb384457695e.bundle.var_68c10c658bb1eaf;
      break;
  }

  level.var_65cedb384457695e.var_ec98c1654d0d906e = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_dcb404a73232af0c;
  level.var_65cedb384457695e.var_1c0860c81ed13b9a = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_67a76eafc8d821b0;
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"].var_268594af3c908e17 = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_50145cca0513485a ?? 1;
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["elite"].var_268594af3c908e17 = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_394a7e1b0616eaf6 ?? 1;
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"].var_9457e9e31482056a = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_837e0574f31c935c ?? 1;
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["elite"].var_9457e9e31482056a = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_f4c0a00318672138 ?? 1;
}

function private function_c212402f99fdec90() {
  chance = randomfloat(1);

  if(chance > 0) {
    if(chance <= level.var_65cedb384457695e.var_1c0860c81ed13b9a) {
      spawnlist = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_eefaecdadba4c710 ?? % "hash_259b0495f7dcfde6";
      var_8200d28bbef302ba = namespace_c7157c2cd884c5d5::function_d34f63bc9c24e432(spawnlist);
    } else if(chance <= level.var_65cedb384457695e.var_ec98c1654d0d906e) {
      spawnlist = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_31dc7cf98b0b2ba4 ?? % "hash_1e9e596bf75c59c6";
      var_8200d28bbef302ba = namespace_c7157c2cd884c5d5::function_d34f63bc9c24e432(spawnlist);
    } else {
      spawnlist = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_3a84da23cebed7be ?? % "hash_2574e003c509f5b6";
      var_8200d28bbef302ba = namespace_c7157c2cd884c5d5::function_d34f63bc9c24e432(spawnlist);
    }
  } else {
    spawnlist = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_3a84da23cebed7be ?? % "hash_2574e003c509f5b6";
    var_8200d28bbef302ba = namespace_c7157c2cd884c5d5::function_d34f63bc9c24e432(spawnlist);
  }

  aitype = function_b3988325430ce242(var_8200d28bbef302ba);
  subclass = ai::function_29ab862ec4f51541(aitype);

  if(var_8200d28bbef302ba) {
    var_96ddccc65fc85b29 = 0;

    if(level.var_d85265655f6db38a[var_8200d28bbef302ba]) {
      switch (level.var_d85265655f6db38a[var_8200d28bbef302ba]) {
        case #"hash_8c089e813083e510":
          if(level.var_65cedb384457695e.var_f14205270ba8b400["special"].size < level.var_65cedb384457695e.var_fb53deeb0d392b43.var_3d26c170530f1c33) {
            var_96ddccc65fc85b29 = 1;
          }

          break;
        case #"hash_7b0e2f2ed84f34":
          if(level.var_65cedb384457695e.var_f14205270ba8b400["elite"].size < level.var_65cedb384457695e.var_fb53deeb0d392b43.var_e7560fec69225d47) {
            var_96ddccc65fc85b29 = 1;
          }

          break;
        default:
          break;
      }
    }

    if(!var_96ddccc65fc85b29) {
      spawnlist = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_3a84da23cebed7be ?? % "hash_2574e003c509f5b6";
      var_8200d28bbef302ba = namespace_c7157c2cd884c5d5::function_d34f63bc9c24e432(spawnlist);
    }
  }

  return var_8200d28bbef302ba;
}

function private function_312bb4d3627a90f3() {
  var_7d943ff266699fc = "none";
  var_1bb38d27b26a307f = level.var_65cedb384457695e.var_1bb38d27b26a307f;
  spawn_list = undefined;
  var_8200d28bbef302ba = undefined;

  switch (var_1bb38d27b26a307f) {
    case #"hash_e820a757d6d47da4":
      spawn_list = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_31dc7cf98b0b2ba4;
      var_7d943ff266699fc = "special";
      break;
    case #"hash_6c074fddf9239ee8":
      spawn_list = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_eefaecdadba4c710;
      var_7d943ff266699fc = "elite";
      break;
  }

  var_4dd2d8ec20913af9 = level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_7d943ff266699fc].var_268594af3c908e17;
  var_728d451bcb08700b = level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_7d943ff266699fc].spawns.size ?? 0;

  if(level.var_65cedb384457695e.var_fb53deeb0d392b43.var_1f7ba93a1fe614ca && var_728d451bcb08700b < var_4dd2d8ec20913af9) {
    level.var_65cedb384457695e.var_b623a5ae0d4b37b2 = var_728d451bcb08700b;
    choices = 0;

    while(!var_8200d28bbef302ba && choices <= 3) {
      if(level.var_65cedb384457695e.var_b623a5ae0d4b37b2 == level.var_65cedb384457695e.var_3bc9e0e1ef15c384) {
        level.var_65cedb384457695e.var_b623a5ae0d4b37b2++;
      }

      var_8200d28bbef302ba = namespace_c7157c2cd884c5d5::function_3925bfe0a9aed36d(spawn_list, level.var_65cedb384457695e.var_b623a5ae0d4b37b2);

      if(!var_8200d28bbef302ba) {
        level.var_65cedb384457695e.var_b623a5ae0d4b37b2 = 0;
        choices++;
        continue;
      }

      level.var_65cedb384457695e.var_3bc9e0e1ef15c384 = level.var_65cedb384457695e.var_b623a5ae0d4b37b2;
    }
  } else {
    var_8200d28bbef302ba = namespace_c7157c2cd884c5d5::function_d34f63bc9c24e432(spawn_list);
  }

  if(level.var_65cedb384457695e.var_fb53deeb0d392b43.var_a8fcfbffa7c7cc3e) {
    if(!issubstr(var_8200d28bbef302ba, "_hvt")) {
      if(function_b3988325430ce242(var_8200d28bbef302ba + "_hvt")) {
        var_8200d28bbef302ba += "_hvt";
      } else {
        switch (var_8200d28bbef302ba) {
          case #"hash_e7da8821c456119c":
            var_8200d28bbef302ba = "zombie_mimic_hvt_emp";
            break;
          default:
            break;
        }
      }
    }
  }

  return [var_8200d28bbef302ba, var_7d943ff266699fc];
}

function private function_c64bef3463dfa312() {
  return level.var_65cedb384457695e.var_fb53deeb0d392b43.var_b3297c85320534b ?? 1.5;
}

function function_fcc576ce75ae207c(var_c60105d2445aa45f, spawner, round_number, var_8935a1b05cebb359) {
  level endon(#"hash_fdd9b3f6f53961fc");

  if(!spawner) {
    return;
  }

  if(!isDefined(level.var_65cedb384457695e.var_5f5a4c78392f70e1)) {
    return;
  }

  if(level.var_65cedb384457695e.var_1c47584a404d3e80) {
    return;
  }

  if(var_8935a1b05cebb359) {
    level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].var_d74c533c8c787344++;
  }

  level.var_65cedb384457695e.var_5f5a4c78392f70e1++;
  var_8f7b7db3f139ec68 = 1;

  if(issubstr(var_c60105d2445aa45f, "galileo")) {
    var_8f7b7db3f139ec68 = 0;
    spawn_point = utility::callsharedfunc(#"zombie_galileo", #"hash_688117f2993e46d5");

    if(spawn_point) {
      zombie = function_91390f94f4579fac(spawn_point);
    }
  }

  if(var_8f7b7db3f139ec68) {
    zombie = agent_manager::spawn_agent(var_c60105d2445aa45f, spawner.origin, spawner.angles, "team_two_hundred");

    if(zombie && isalive(zombie)) {
      zombie zombie_utils::function_b9f07a39b299f9d6(round_number, 1);
    }
  }

  var_8c2db094245b0cd1 = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_88a2e48792cee5a4 ?? 0;

  if(zombie && isalive(zombie)) {
    zombie.var_9be2475c09610551 = 1;
    zombie.var_15598d8e493afe88 = 1;
    zombie.ignore_enemy_count = 1;
    zombie.var_825b17c932865df = 1;
    zombie.var_73754e976e7672a6 = 1;
    zombie zombie_utils::function_b9f07a39b299f9d6(round_number + var_8c2db094245b0cd1, 0);

    if(!isDefined(zombie.var_13518fb33ec73cc)) {
      zombie.var_13518fb33ec73cc = round_number;
    }

    zombie thread function_1bc464f15faed8c2(round_number);
  }

  if(var_8935a1b05cebb359) {
    level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].var_d74c533c8c787344--;
  }

  if(!level.var_65cedb384457695e || level.var_65cedb384457695e.var_1c47584a404d3e80) {
    zombie function_908a1b8613e50514();
    zombie kill();
    return;
  }

  if(isDefined(zombie.subclass) && issubstr(zombie.subclass, "zombie_shade")) {
    zombie namespace_5b17cb78d88b124c::function_20b7d83929d84799(1);
  }

  if(isDefined(zombie.subclass) && issubstr(zombie.subclass, "zombie_base")) {
    b_success = zombie utility::function_7c10ea82c1e305b8("base", "base_r_mod_red_eyes");

    if(!b_success) {
      zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    }
  } else if(isDefined(zombie.subclass) && issubstr(zombie.subclass, "zombie_karkinos")) {
    b_success = zombie utility::function_7c10ea82c1e305b8("eyes", "red");

    if(!b_success) {
      zombie utility::function_7c10ea82c1e305b8("eyes", "purple");
    }
  } else {
    b_success = zombie utility::function_7c10ea82c1e305b8("base", "base_r_mod_red_eyes");

    if(!b_success) {
      b_success = zombie utility::function_7c10ea82c1e305b8("eyes", "r_mod_red_eyes");

      if(!b_success) {
        zombie utility::function_7c10ea82c1e305b8("eyes", "purple");
      }
    }
  }

  if(zombie.aicategory != "normal") {
    zombie.var_50c96a5c56dab386 = &function_317320d6a89416ca;
    zombie.var_f895c28d17024434 = 1;

    if(!var_8935a1b05cebb359) {
      zombie.var_50afe5df97ddaf4 = level.var_65cedb384457695e.var_f14205270ba8b400[zombie.aicategory].size;
      zombie.var_5d7d933c4401f510 = zombie.aicategory;

      if(isarray(level.var_65cedb384457695e.var_f14205270ba8b400[zombie.aicategory])) {
        level.var_65cedb384457695e.var_f14205270ba8b400[zombie.aicategory][level.var_65cedb384457695e.var_f14205270ba8b400[zombie.aicategory].size] = zombie;
      }
    }
  }

  if(!level.var_65cedb384457695e.var_55fa97ff4c8976a3) {
    zombie.no_powerups = 1;
  }

  zombie.var_5a3f5e72ec19cac1 = var_8935a1b05cebb359;

  if(zombie.var_5a3f5e72ec19cac1) {
    zombie.var_c5e59046df518a67 = level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].spawns.size;
    level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].spawns[level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].spawns.size] = zombie;
    zombie thread function_f4319b6598471901();
  }

  zombie zone_spawner::function_ce10e453e7f7bb8e(spawner);
  return zombie;
}

function private function_1bc464f15faed8c2(round_number) {
  var_9c040d829dff8366 = zm_round_spawning::function_6211dbc10409aa10(zm_round_logic::function_c00961f92fc28240());

  if(utility::getsharedfunc(#"relics", #"hash_b2dd3117e28e0ada")) {
    utility::callsharedfunc(#"relics", #"hash_b2dd3117e28e0ada");
    return;
  }

  if(var_9c040d829dff8366 == "walk") {
    wait 2;

    if(self && isalive(self)) {
      movespeed = zm_round_spawning::function_6211dbc10409aa10(round_number);
      utility::callsharedfunc(#"zombie_utils", #"setmovespeed", movespeed, "relic_challenge", 9);
    }
  }

  if(level.var_65cedb384457695e.bundle.var_7cebb18cad192dd7) {
    if(self && isalive(self)) {
      var_77d36e81a6f92b70 = "run";

      if(issubstr(self.subclass, "zombie_base")) {
        start_frac = (level.var_65cedb384457695e.var_3a04ef2068c13fc9 - 1) / level.var_65cedb384457695e.var_221f8a198c178951;
        chance = lerp(0.4, 0.6, start_frac);

        if(chance) {
          var_77d36e81a6f92b70 = "run";
        } else {
          var_77d36e81a6f92b70 = "walk";
        }

        utility::callsharedfunc(#"zombie_utils", #"setmovespeed", var_77d36e81a6f92b70, "relic_challenge", 9);
      }
    }
  }
}

function function_f4319b6598471901() {
  self endon(#"death");
  level endon(#"hash_fdd9b3f6f53961fc");
  wait 1;

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.ejectedsubclass) {
    if(!isDefined(self.var_e128f7e1227e3b81)) {
      self.var_e128f7e1227e3b81 = {};
    }

    self.var_e128f7e1227e3b81.var_5a3f5e72ec19cac1 = self.var_5a3f5e72ec19cac1;
  }

  wait 2;

  if(self tagexists("j_spine4")) {
    playFXOnTag(level._effect[#"hash_c8bb89e284b41a34"], self, "j_spine4");
  } else if(self tagexists("j_spine2")) {
    playFXOnTag(level._effect[#"hash_c8bb89e284b41a34"], self, "j_spine2");
  }

  self.objectiveid = function_72f2b20fb6f167fd(self, 1, undefined, 100);
}

function private function_a76f7bc479248301(params) {
  if(!isagent(self)) {
    return;
  }

  if(!level.var_65cedb384457695e) {
    return;
  }

  if(!self.var_9be2475c09610551) {
    return;
  }

  level.var_65cedb384457695e.var_5f5a4c78392f70e1--;

  if(self.var_5a3f5e72ec19cac1 && isDefined(self.var_c5e59046df518a67)) {
    function_d1d6dd6cec48c855();
    level.var_65cedb384457695e.var_e71ce30e1325fbe7[self.var_5a3f5e72ec19cac1].spawns[self.var_c5e59046df518a67] = undefined;

    if(isint(self.var_c5e59046df518a67)) {
      function_cdc669dbc8ea2101(level.var_65cedb384457695e.var_e71ce30e1325fbe7[self.var_5a3f5e72ec19cac1].spawns);
    }

    if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.ejectedsubclass) {
      if(!isDefined(self.var_e128f7e1227e3b81)) {
        self.var_e128f7e1227e3b81 = {};
      }

      self.var_e128f7e1227e3b81.var_5a3f5e72ec19cac1 = self.var_5a3f5e72ec19cac1;
      level.var_65cedb384457695e.var_e71ce30e1325fbe7[self.var_5a3f5e72ec19cac1].var_d74c533c8c787344++;
      function_d00cb2cd140a16b5();

      foreach(enemy in level.var_65cedb384457695e.var_e71ce30e1325fbe7[self.var_5a3f5e72ec19cac1].spawns) {
        enemy function_72f2b20fb6f167fd(enemy, 1, undefined, 100);
      }

      return;
    }
  }

  if(params.victim.var_b6fba264632f0984 == "zm_cleanup") {
    return;
  }

  if(params.eattacker.classname == "worldspawn") {
    if(params.einflictor.targetname == "trap_attacker") {} else if(!self.var_9afdcc3313206f6e) {
      if(!self.var_57700436ec65d38c.size > 0 || self.nuked) {
        return;
      }
    }
  }

  if(self.var_50afe5df97ddaf4) {
    level.var_65cedb384457695e.var_f14205270ba8b400[self.aicategory][self.var_50afe5df97ddaf4] = undefined;

    if(isint(self.var_50afe5df97ddaf4)) {
      function_cdc669dbc8ea2101(level.var_65cedb384457695e.var_f14205270ba8b400[self.aicategory]);
    }
  }

  if(level.var_65cedb384457695e.bundle.var_25fc8c65de3a970c || level.var_65cedb384457695e.var_3bc08f51893973a) {
    return;
  }

  level.var_65cedb384457695e.kills++;

  if(self.var_5a3f5e72ec19cac1) {
    level.var_65cedb384457695e.var_e71ce30e1325fbe7[self.var_5a3f5e72ec19cac1].kills++;

    if(self tagexists("j_spine4")) {
      stopFXOnTag(level._effect[#"hash_c8bb89e284b41a34"], self, "j_spine4");
    } else {
      stopFXOnTag(level._effect[#"hash_c8bb89e284b41a34"], self, "tag_origin");
    }

    var_9c351380b943a2da = undefined;

    switch (self.var_5a3f5e72ec19cac1) {
      case #"hash_8c089e813083e510":
        var_9c351380b943a2da = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_837e0574f31c935c;
        break;
      case #"hash_7b0e2f2ed84f34":
        var_9c351380b943a2da = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_f4c0a00318672138;
        break;
      default:
        break;
    }

    function_d00cb2cd140a16b5();

    foreach(enemy in level.var_65cedb384457695e.var_e71ce30e1325fbe7[self.var_5a3f5e72ec19cac1].spawns) {
      enemy function_72f2b20fb6f167fd(enemy, 1, undefined, 100);
    }

    var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
    var_184ab040ca3c70a2 = var_9c351380b943a2da;
    var_ac59acecbb5adb61 = level.var_65cedb384457695e.var_e71ce30e1325fbe7[self.var_5a3f5e72ec19cac1].kills;

    if(!var_184ab040ca3c70a2 > 0) {
      return;
    }

    var_e4f9c7ba1ee3e69e = var_ac59acecbb5adb61 / var_184ab040ca3c70a2;
    var_e4f9c7ba1ee3e69e = clamp(var_e4f9c7ba1ee3e69e, 0, 1);
    var_e4f9c7ba1ee3e69e *= 100;
    var_fe0e62bba060478e = #"hash_c870eabe9bdde807";
    var_fe0e62bba060478e = function_2877e19d99dc6597(var_fe0e62bba060478e);
    zm_quest::function_9f49b2a045ece8ae(var_e4f9c7ba1ee3e69e, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);

    iprintlnbold("<dev string:x24>" + toupper(self.var_5a3f5e72ec19cac1) + "<dev string:x2c>" + level.var_65cedb384457695e.var_e71ce30e1325fbe7[self.var_5a3f5e72ec19cac1].kills + "<dev string:x2f>" + var_9c351380b943a2da);
  }

  if(level.var_65cedb384457695e.kills < level.var_65cedb384457695e.var_fb53deeb0d392b43.killsneeded) {
    iprintlnbold("<dev string:x24>" + level.var_65cedb384457695e.kills + "<dev string:x2f>" + level.var_65cedb384457695e.var_fb53deeb0d392b43.killsneeded);

    var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
    var_184ab040ca3c70a2 = level.var_65cedb384457695e.var_fb53deeb0d392b43.killsneeded;
    var_ac59acecbb5adb61 = level.var_65cedb384457695e.kills;
    var_e4f9c7ba1ee3e69e = var_ac59acecbb5adb61 / var_184ab040ca3c70a2;
    var_e4f9c7ba1ee3e69e = clamp(var_e4f9c7ba1ee3e69e, 0, 1);
    var_e4f9c7ba1ee3e69e *= 100;
    zm_quest::function_9f49b2a045ece8ae(var_e4f9c7ba1ee3e69e, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
    return;
  }

  function_2c84f339a1e20a66();
}

function function_2c84f339a1e20a66() {
  var_c7869fe21b882d8f = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_837e0574f31c935c ?? 0;
  var_c934ff3fed6f1cb = level.var_65cedb384457695e.var_fb53deeb0d392b43.var_f4c0a00318672138 ?? 0;

  switch (level.var_65cedb384457695e.var_1bb38d27b26a307f) {
    case #"hash_3404d12adaad147c":
      foreach(player in level.players) {
        player playlocalsound(#"hash_3a6f936f234c0772");
      }

      function_6c96f35bc477937b(0);
      return;
    case #"hash_73e1d2c5068acf41":
      function_720b5a51388b94b5();

      iprintlnbold("<dev string:x33>");

      if(level.var_65cedb384457695e.bundle.var_55f354d5fa5652a9 && var_c7869fe21b882d8f > 0) {
        level.var_65cedb384457695e.var_189abf4197963d87++;
      }

      foreach(player in level.players) {
        if(var_c7869fe21b882d8f > 0) {
          player playlocalsound(#"hash_555c1d0c7cc5f4ee");
        }
      }

      level.var_65cedb384457695e.var_1bb38d27b26a307f = "WAVE_SPECIAL";
      var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
      var_fe0e62bba060478e = #"hash_c870eabe9bdde807";
      var_fe0e62bba060478e = function_2877e19d99dc6597(var_fe0e62bba060478e);
      zm_quest::function_cd1f2fee4749fb0a(1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
      zm_quest::function_9f49b2a045ece8ae(0, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
      zm_quest::function_bf63bf6d044ad598(level.var_65cedb384457695e.var_189abf4197963d87, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
      zm_quest::function_49f2a6a3c1320a6d(level.var_65cedb384457695e.var_5a5572cb1045b08f, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);

      if(var_c7869fe21b882d8f > 0) {
        params = {
          #var_add3b1aca5b1ef96: var_fe0e62bba060478e
        };
        level callback::callback("on_relic_challenge_objective_updated", params);
      }

      break;
    case #"hash_e820a757d6d47da4":
      if(level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"].kills >= var_c7869fe21b882d8f) {
        if(var_c934ff3fed6f1cb > 0) {
          level function_f0ebe68a03d04f31();
        }
      }

      break;
    case #"hash_6c074fddf9239ee8":
      break;
  }

  if(level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"].kills >= var_c7869fe21b882d8f && level.var_65cedb384457695e.var_e71ce30e1325fbe7["elite"].kills >= var_c934ff3fed6f1cb) {
    iprintlnbold("<dev string:x50>" + level.var_65cedb384457695e.var_189abf4197963d87 + "<dev string:x56>");

    if(var_c7869fe21b882d8f > 0 || var_c934ff3fed6f1cb > 0) {
      level function_6c96f35bc477937b(1, 1);
      return;
    }

    level function_6c96f35bc477937b(0, 1);
  }
}

function function_f0ebe68a03d04f31() {
  iprintlnbold("<dev string:x62>");

  foreach(player in level.players) {
    player playlocalsound(#"hash_24339ff71fb52ab7");
  }

  level.var_65cedb384457695e.var_1bb38d27b26a307f = "WAVE_ELITE";

  if(level.var_65cedb384457695e.bundle.var_55f354d5fa5652a9) {
    level.var_65cedb384457695e.var_189abf4197963d87++;
  }

  var_fe0e62bba060478e = #"hash_c870eabe9bdde807";
  var_fe0e62bba060478e = function_2877e19d99dc6597(var_fe0e62bba060478e);
  zm_quest::function_cd1f2fee4749fb0a(1, level.var_65cedb384457695e.var_81a88c868799b089.ref, var_fe0e62bba060478e);
  zm_quest::function_9f49b2a045ece8ae(0, 1, level.var_65cedb384457695e.var_81a88c868799b089.ref, var_fe0e62bba060478e);
  zm_quest::function_bf63bf6d044ad598(level.var_65cedb384457695e.var_189abf4197963d87, 1, level.var_65cedb384457695e.var_81a88c868799b089.ref, var_fe0e62bba060478e);
  zm_quest::function_49f2a6a3c1320a6d(level.var_65cedb384457695e.var_5a5572cb1045b08f, 1, level.var_65cedb384457695e.var_81a88c868799b089.ref, var_fe0e62bba060478e);
  params = {
    #var_add3b1aca5b1ef96: var_fe0e62bba060478e
  };
  level callback::callback("on_relic_challenge_objective_updated", params);
}

function function_720b5a51388b94b5() {
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"] = {};
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["elite"] = {};
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"].kills = 0;
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["elite"].kills = 0;
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"].spawns = [];
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["elite"].spawns = [];
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"].var_268594af3c908e17 = 0;
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["elite"].var_268594af3c908e17 = 0;
  level.var_65cedb384457695e.var_f14205270ba8b400["special"] = [];
  level.var_65cedb384457695e.var_f14205270ba8b400["elite"] = [];
  level.var_65cedb384457695e.var_b623a5ae0d4b37b2 = 0;
  level.var_65cedb384457695e.var_3bc9e0e1ef15c384 = undefined;
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"].var_d74c533c8c787344 = 0;
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["elite"].var_d74c533c8c787344 = 0;
}

function function_6c96f35bc477937b(var_9f3c43e0cd156cd, var_26623703d99cceec) {
  level.var_65cedb384457695e.kills = 0;
  level.var_65cedb384457695e.var_3a04ef2068c13fc9++;
  level.var_65cedb384457695e.var_189abf4197963d87++;
  level.var_65cedb384457695e.var_1aed0a0bd5c86d64 = 1;

  iprintlnbold("<dev string:x50>" + level.var_65cedb384457695e.var_189abf4197963d87);

  if(var_9f3c43e0cd156cd) {
    var_dc3b3f2455215151 = getaiarray("team_two_hundred");
    function_fa45a45eabc7f559();
    zm_quest::function_af20f0024f68affb(1, var_dc3b3f2455215151);
    function_d00cb2cd140a16b5();
  }

  if(var_26623703d99cceec) {
    level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"].kills = 0;
    level.var_65cedb384457695e.var_e71ce30e1325fbe7["elite"].kills = 0;
    level.var_65cedb384457695e.var_1bb38d27b26a307f = "WAVE_BASE";
  }

  var_ff91a56bba9be87b = #"hash_c870eabe9bdde807";
  var_ff91a56bba9be87b = function_2877e19d99dc6597(var_ff91a56bba9be87b);
  zm_quest::function_cd1f2fee4749fb0a(1, level.var_65cedb384457695e.var_81a88c868799b089.ref, var_ff91a56bba9be87b);
  zm_quest::function_cd1f2fee4749fb0a(1, level.var_65cedb384457695e.var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_9f49b2a045ece8ae(0, 1, level.var_65cedb384457695e.var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_bf63bf6d044ad598(level.var_65cedb384457695e.var_189abf4197963d87, 1, level.var_65cedb384457695e.var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_49f2a6a3c1320a6d(level.var_65cedb384457695e.var_5a5572cb1045b08f, 1, level.var_65cedb384457695e.var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  params = {
    #var_add3b1aca5b1ef96: level.var_65cedb384457695e.bundle.ref
  };
  level callback::callback("on_relic_challenge_objective_updated", params);

  if(level.var_b2524341f96394fe) {
    function_7a3ab9a462873d15();
    return;
  }

  if(level.var_65cedb384457695e.var_3a04ef2068c13fc9 > level.var_65cedb384457695e.var_221f8a198c178951) {
    function_7a3ab9a462873d15();
    return;
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, getxhash("relic_stage_" + level.var_65cedb384457695e.var_3a04ef2068c13fc9));
}

function function_7a3ab9a462873d15(params, var_c5acdbec60b34aab = 1, var_276b20dd7d396c42) {
  if(!var_c5acdbec60b34aab) {
    waitframe();
  }

  level.var_8266f83b288a2265 = 0;
  level notify(#"hash_fdd9b3f6f53961fc");
  level thread utility::callsharedfunc(level.var_65cedb384457695e.bundle.modifiertype, #"hash_1ce3a63041775f04");
  var_dc3b3f2455215151 = getaiarray("team_two_hundred");
  function_7c480257523d142e(var_dc3b3f2455215151);
  level zm_quest::function_af20f0024f68affb(1, var_dc3b3f2455215151);
  function_d00cb2cd140a16b5();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"relic_complete");
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_800c32584de16273 = #"hash_c870eabe9bdde807";
  var_800c32584de16273 = function_2877e19d99dc6597(var_800c32584de16273);
  zm_quest::function_a62dc5b7c911530();
  zm_quest::function_fba942a1cfd85f5d(0, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_fba942a1cfd85f5d(0, 1, var_81a88c868799b089.ref, var_800c32584de16273);
  level callback::remove(#"player_spawned", &on_player_spawn);
  level.var_9075568a1189c7c9 = 0;
  level.var_6f7c74f0631d7019 = 0;
  wait 3;
  postfxbundle = level.var_926e98bf69477553[level.var_65cedb384457695e.var_f0b80e6e8e56dcd7].var_67f9d640c30063e7;

  foreach(player in level.players) {
    if(!getdvarint(@ "hash_53fdf0902a70f4dd")) {
      pbgpostfxbundleend(player, level.var_65cedb384457695e.postfxbundle);
    }
  }

  level thread function_834b256c06132a78(level.var_65cedb384457695e.var_596590136b015a9e, var_276b20dd7d396c42);
  wait 1;
  utility::callsharedfunc(#"relics", #"hash_92c4c6c317514acf");
  utility::callsharedfunc(#"relics", #"hash_c9559b5984f63640");
  wait 5;
  setomnvar("is_relic_challenge_active", 0);

  foreach(player in level.players) {
    if(var_c5acdbec60b34aab) {
      player thread hud_message::showsplash("sat_zm_r_mod_challenge_completed");
      player playlocalsound("uin_rbz_relics_cursedtrial_complete");
    }

    player.var_9fb6f9710ba1c1cb = 0;
    player.var_fe51dfbe86583eb2 = 0;
  }

  zm_round_spawning::function_b1aacaee86092345(0, "relic_challenge_begin");
  level callback::remove(#"on_ai_killed", &function_a76f7bc479248301);
  level callback::remove("special_round_start", &function_a67deb554faab7b6);
  level callback::remove("on_zombie_viper_eject", &on_zombie_viper_eject);
  level callback::remove("on_relic_challenge_objective_updated", &function_c8a0f59f58a21a44);
  params = {
    #var_c5acdbec60b34aab: var_c5acdbec60b34aab, #var_2cec3a304ac8ac34: level.var_65cedb384457695e.var_596590136b015a9e, #var_ea012ed8b56727b4: level.var_c4ffb30e278ebec8[level.var_65cedb384457695e.var_596590136b015a9e].lootid
  };
  level utility::flag_clear("relic_challenge_active");
  level callback::callback(#"hash_1c0d5271eaecb02d", params);
  level thread function_6d50eca22569c178();
  level thread function_73a9b8be3e968345();
  level namespace_c4ffb30e278ebec8::function_c77b86d2155c15cc();
  wait 2;
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"] = undefined;
  level.var_65cedb384457695e.var_e71ce30e1325fbe7["elite"] = undefined;
  level.var_65cedb384457695e.var_fb53deeb0d392b43 = undefined;
  level.var_65cedb384457695e = undefined;

  if(level utility::flag("exfil_window_active")) {
    namespace_6538eb3d75c4239b::function_e6d25909c7962ebf("available");
    namespace_6538eb3d75c4239b::function_ca4b478da8448624(1);
  }
}

function function_f4e21bb3d60470a2(var_5da41f753c50cd3d, var_c5018437db1be57d, var_276b20dd7d396c42) {
  level thread function_834b256c06132a78(var_5da41f753c50cd3d, var_276b20dd7d396c42);
  thread function_613ece531099836c(var_5da41f753c50cd3d, undefined, var_276b20dd7d396c42);
  wait 3;
  var_b150570733dbed3e = level.var_c4ffb30e278ebec8[var_5da41f753c50cd3d].lootid;
  setomnvar("is_relic_challenge_active", 1);

  if(var_b150570733dbed3e > 0) {
    setomnvar("ui_r_mod_challenge_lootid", level.var_c4ffb30e278ebec8[var_5da41f753c50cd3d].lootid);
  }

  wait 3;
  var_676d263263775034 = hashcat(#"hash_e80aeb5d60895855", level.var_c4ffb30e278ebec8[var_5da41f753c50cd3d].tier);

  foreach(player in level.players) {
    player thread hud_message::showsplash("sat_zm_r_mod_challenge_activated");
    player playlocalsound(var_676d263263775034);
  }
}

function function_834b256c06132a78(var_5da41f753c50cd3d, var_276b20dd7d396c42, var_316e94b963228f9c) {
  level endon(#"hash_fdd9b3f6f53961fc");
  var_ca2e8e7581f5a468 = undefined;
  var_ec0a78dec5939f5 = var_316e94b963228f9c ?? level.players;

  if(level.var_c4ffb30e278ebec8[var_5da41f753c50cd3d].tier) {
    switch (level.var_c4ffb30e278ebec8[var_5da41f753c50cd3d].tier) {
      case 1:
        var_ca2e8e7581f5a468 = level.var_7cbe31c66e6e65da["easy"].var_37a9d1ce936e5fd6;
        break;
      case 2:
        var_ca2e8e7581f5a468 = level.var_7cbe31c66e6e65da["medium"].var_37a9d1ce936e5fd6;
        break;
      case 3:
        var_ca2e8e7581f5a468 = level.var_7cbe31c66e6e65da["hard"].var_37a9d1ce936e5fd6;
        break;
      default:
        break;
    }
  }

  level thread function_497c10ca2aefef79(var_ca2e8e7581f5a468);

  foreach(player in var_ec0a78dec5939f5) {
    player val::set("relic_portal", "ignoreme", 1);
    player val::set("relic_portal", "freezecontrols", 1);
    level thread game_utility::fadetoblackforplayerkeepui(player, 1, 0.6);
  }

  wait 1.2;

  foreach(player in var_ec0a78dec5939f5) {
    level thread game_utility::fadetoblackforplayerkeepui(player, 0, 0.6);
  }

  if(var_ca2e8e7581f5a468) {
    foreach(player in var_ec0a78dec5939f5) {
      if(isPlayer(player)) {
        player setclientomnvar("ui_zm_bink_overlay_state", 1);
        player playcinematicforplayer(var_ca2e8e7581f5a468, 1);
      }
    }
  }

  foreach(player in var_ec0a78dec5939f5) {
    if(!var_ca2e8e7581f5a468) {
      player thread zm_fasttravel::function_60628df0e15b562b();
    }

    if(var_276b20dd7d396c42 && isstruct(var_276b20dd7d396c42)) {
      player thread zm_fasttravel::function_cbb08198e7c84adf(var_276b20dd7d396c42, player, undefined, undefined);
    }
  }

  wait 6;

  foreach(player in var_ec0a78dec5939f5) {
    if(isPlayer(player)) {
      player stopcinematicforplayer(0, 1);
      player setclientomnvar("ui_zm_bink_overlay_state", 0);
    }
  }

  foreach(player in var_ec0a78dec5939f5) {
    player val::reset("relic_portal", "ignoreme");
    player val::reset("relic_portal", "freezecontrols");
  }
}

function private function_497c10ca2aefef79(var_ca2e8e7581f5a468) {
  if(var_ca2e8e7581f5a468) {
    preloadcinematicforall(var_ca2e8e7581f5a468);
  }
}

function private function_317320d6a89416ca() {
  var_6e30eb840c024a84 = % "hash_6ef0e000b02578bc";
  var_245f1c4b1d5b3e81 = 1;
  zombie_droppos = self.origin;
  var_16bbbc8e16421337 = {
    #droppos: zombie_droppos ?? self.origin, #dropquantity: var_245f1c4b1d5b3e81, #droplist: var_6e30eb840c024a84
  };
  return var_16bbbc8e16421337;
}

function private function_c2e2628a2153edd9() {
  self notify(#"hash_83dc71f879959c50");
  self endon(#"hash_83dc71f879959c50");
  level endon(#"hash_fdd9b3f6f53961fc");

  while(level.var_65cedb384457695e) {
    if(level.var_65cedb384457695e.var_1bb38d27b26a307f == "WAVE_SPECIAL" || level.var_65cedb384457695e.var_1bb38d27b26a307f == "WAVE_ELITE") {
      foreach(key, var_8935a1b05cebb359 in level.var_65cedb384457695e.var_e71ce30e1325fbe7) {
        var_e9807e09127a4075 = 0;

        for(i = 0; i < var_8935a1b05cebb359.spawns.size; i++) {
          enemy = var_8935a1b05cebb359.spawns[i];

          if(enemy.var_9be2475c09610551 && enemy.var_5a3f5e72ec19cac1 != key || !enemy.health || enemy.health <= 0) {
            level.var_65cedb384457695e.var_e71ce30e1325fbe7[key].spawns[i] = undefined;
            var_e9807e09127a4075 = 1;
            enemy function_908a1b8613e50514();
            enemy kill();
          }
        }

        if(var_e9807e09127a4075) {
          function_cdc669dbc8ea2101(level.var_65cedb384457695e.var_e71ce30e1325fbe7[key].spawns);
        }
      }
    }

    foreach(key, var_e7f8722db5dd5f50 in level.var_65cedb384457695e.var_f14205270ba8b400) {
      var_e9807e09127a4075 = 0;

      for(i = 0; i < var_e7f8722db5dd5f50.size; i++) {
        enemy = var_e7f8722db5dd5f50[i];

        if(enemy.var_9be2475c09610551 && enemy.var_5d7d933c4401f510 != key || !enemy.health || enemy.health <= 0) {
          level.var_65cedb384457695e.var_f14205270ba8b400[key][i] = undefined;
          var_e9807e09127a4075 = 1;
          enemy function_908a1b8613e50514();
          enemy kill();
        }
      }

      if(var_e9807e09127a4075) {
        function_cdc669dbc8ea2101(level.var_65cedb384457695e.var_f14205270ba8b400[key]);
      }
    }

    wait 5;
  }
}

function private function_a67deb554faab7b6(params) {
  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63 || utility::flag("special_round_is_ongoing")) {
    level thread zm_round_logic::function_895fdc21ab019efe();
  }

  zm_quest::function_823ee6000b6e1947(zm_round_logic::function_c00961f92fc28240() - 1);
  zm_quest::function_823ee6000b6e1947(zm_round_logic::function_c00961f92fc28240());
  level waittill(#"on_round_start");
  wait 1;

  if(level.var_65cedb384457695e) {
    level utility::callsharedfunc(#"relics", #"hash_ef2fe1dfec487c71");
    zm_quest::function_61f7df5fddf96cd1();
  }
}

function private on_player_spawn(params) {
  if(isalive(self) && level.var_65cedb384457695e && !level utility::flag("zm_game_over")) {
    function_834b256c06132a78(level.var_65cedb384457695e.var_596590136b015a9e, level.var_65cedb384457695e.var_276b20dd7d396c42, [self]);

    if(!getdvarint(@ "hash_53fdf0902a70f4dd")) {
      pbgpostfxbundlestart(self, level.var_65cedb384457695e.postfxbundle);
    }
  }
}

function private function_c8a0f59f58a21a44(params) {
  level function_94804310fd96a338(params.var_add3b1aca5b1ef96);
  level function_87a91c1272a94b6d();
  level function_5b823355b98bf619();
}

function private function_6d50eca22569c178(params) {
  level function_6bf32c1561355470();
}

function function_94804310fd96a338(var_add3b1aca5b1ef96) {
  self notify(#"hash_341f0540be5c3f2e");
  self endon(#"hash_341f0540be5c3f2e");
  level notify(#"hash_46c89cade4c1c9cb");
  var_3ea17ee00a8efd43 = function_d07ee4921bf4e74b(level.var_65cedb384457695e.var_3a04ef2068c13fc9);
  level function_1fcd94399ea579c0(var_3ea17ee00a8efd43, level.var_65cedb384457695e.var_81a88c868799b089, var_add3b1aca5b1ef96);
}

function private function_1fcd94399ea579c0(var_3ea17ee00a8efd43, var_81a88c868799b089, var_add3b1aca5b1ef96) {
  var_dd95cfbe999009ba = 0;
  time_limit = 0;

  switch (var_3ea17ee00a8efd43) {
    case #"hash_1093cc9874dcca5c":
      var_dd95cfbe999009ba = level.var_65cedb384457695e.bundle.var_f528330bcb9dbd5c.hastimelimit;
      time_limit = level.var_65cedb384457695e.bundle.var_f528330bcb9dbd5c.timelimit;
      break;
    case #"hash_17970e6c9cbefa65":
      var_dd95cfbe999009ba = level.var_65cedb384457695e.bundle.var_1b60eba83ccfc385.hastimelimit;
      time_limit = level.var_65cedb384457695e.bundle.var_1b60eba83ccfc385.timelimit;
      break;
    case #"hash_f2d854ff09e04b81":
      var_dd95cfbe999009ba = level.var_65cedb384457695e.bundle.var_68c10c658bb1eaf.hastimelimit;
      time_limit = level.var_65cedb384457695e.bundle.var_68c10c658bb1eaf.timelimit;
      break;
    default:
      break;
  }

  if(var_dd95cfbe999009ba && time_limit) {
    level.var_65cedb384457695e.timer = time_limit;
    level thread function_b0144a68cc07031b(var_3ea17ee00a8efd43, time_limit, var_81a88c868799b089, var_add3b1aca5b1ef96);
  }
}

function private function_b0144a68cc07031b(var_3ea17ee00a8efd43, time_limit, var_81a88c868799b089, var_add3b1aca5b1ef96) {
  self notify(#"hash_4499b9cf729d16d");
  self endon(#"hash_4499b9cf729d16d");
  level endon(#"hash_fdd9b3f6f53961fc");
  level endon(#"hash_46c89cade4c1c9cb");
  wait 3;

  while(level.var_65cedb384457695e.timer > 0) {
    var_bcea3474e557ed0d = var_add3b1aca5b1ef96 ?? level.var_65cedb384457695e.bundle.ref;
    zm_quest::function_612a9ad0db22c29c(level.var_65cedb384457695e.timer * 1000, 1, var_81a88c868799b089.ref, var_bcea3474e557ed0d);
    wait 1;
    level.var_65cedb384457695e.timer--;
  }

  level thread function_7a3ab9a462873d15(undefined, 0);
}

function function_2877e19d99dc6597(var_fe0e62bba060478e) {
  ref = var_fe0e62bba060478e;

  switch (ref) {
    case #"hash_c870eabe9bdde807":
      if(isDefined(level.var_65cedb384457695e.timer) && !level.var_65cedb384457695e.bundle.var_e0409c7b372bbda3) {
        ref = #"hash_7461dc80650df9f";
      }

      break;
    default:
      break;
  }

  return ref;
}

function private function_5b823355b98bf619() {
  if(!level.var_65cedb384457695e.bundle.var_25fc8c65de3a970c) {
    return;
  }

  function_d0182e053f3cb39a();

  if(level.var_8266f83b288a2265) {
    var_dc3b3f2455215151 = getaiarray("team_two_hundred");
    function_7c480257523d142e(var_dc3b3f2455215151);
    level thread zm_quest::function_af20f0024f68affb(1, var_dc3b3f2455215151);
  }
}

function private function_d0182e053f3cb39a() {
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = level.var_65cedb384457695e.bundle.ref;
  var_fe0e62bba060478e = function_2877e19d99dc6597(var_fe0e62bba060478e);
  zm_quest::function_cd1f2fee4749fb0a(1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  zm_quest::function_bf63bf6d044ad598(level.var_65cedb384457695e.var_189abf4197963d87, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  zm_quest::function_49f2a6a3c1320a6d(level.var_65cedb384457695e.var_5a5572cb1045b08f, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);

  if(level.var_65cedb384457695e.timer) {
    zm_quest::function_612a9ad0db22c29c(level.var_65cedb384457695e.timer * 1000, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  }
}

function private function_87a91c1272a94b6d() {
  if(!level.var_65cedb384457695e.bundle.var_7cebb18cad192dd7) {
    return;
  }

  level.var_65cedb384457695e.var_1c47584a404d3e80 = 1;
  function_3fb4d6ed63bdb9d1();

  if(!level.var_65cedb384457695e.var_34b1e759ca7b2c8a.size > 0) {
    level function_3292a188c0cba137();
  } else {
    if(level.var_8266f83b288a2265) {
      var_dc3b3f2455215151 = getaiarray("team_two_hundred");
      function_7c480257523d142e(var_dc3b3f2455215151);
      level thread zm_quest::function_af20f0024f68affb(1, var_dc3b3f2455215151);
    }

    level thread function_34ab54355d93c140();

    foreach(fog in level.var_65cedb384457695e.var_8435a4b4137d0fa9) {
      if(fog) {
        function_2e54c3f3f1db874c(level.var_c8da2de666cc62c0);
        level.var_c8da2de666cc62c0 = undefined;
      }
    }
  }

  var_ac5bda2cc2c41d09 = level.var_65cedb384457695e.var_3a04ef2068c13fc9 - 2;
  var_fbef1faed7cafffd = level.var_65cedb384457695e.var_34b1e759ca7b2c8a[var_ac5bda2cc2c41d09].scriptable;

  if(var_fbef1faed7cafffd) {
    var_fbef1faed7cafffd utility::function_7c10ea82c1e305b8("vfx", "hide");
    var_fbef1faed7cafffd utility::function_7c10ea82c1e305b8("base", "Disable");
    var_fbef1faed7cafffd.var_94d1ab5da995e573 = 1;
  }

  point_index = level.var_65cedb384457695e.var_3a04ef2068c13fc9 - 1;
  var_33204fbe5c51ece4 = level.var_65cedb384457695e.var_34b1e759ca7b2c8a[point_index].scriptable;

  if(var_33204fbe5c51ece4 && !var_33204fbe5c51ece4.var_929a3ff666a99dac) {
    var_33204fbe5c51ece4 utility::function_7c10ea82c1e305b8("base", "Usable");
    var_33204fbe5c51ece4.var_94d1ab5da995e573 = 0;
  }

  var_2731708e4687815b = level.var_65cedb384457695e.var_34b1e759ca7b2c8a[point_index];

  switch (point_index) {
    case 0:
      level thread function_5a0cfcb9a26ab9a9("fog_1", var_2731708e4687815b);
      break;
    case 1:
      level thread function_5a0cfcb9a26ab9a9("fog_2", var_2731708e4687815b);
      break;
    case 2:
      level thread function_5a0cfcb9a26ab9a9("fog_3", var_2731708e4687815b);
      break;
    case 3:
      level thread function_5a0cfcb9a26ab9a9("fog_4", var_2731708e4687815b);
      break;
    case 4:
      level thread function_5a0cfcb9a26ab9a9("fog_5", var_2731708e4687815b);
      break;
    case 5:
      level thread function_5a0cfcb9a26ab9a9("fog_6", var_2731708e4687815b);
      break;
  }

  level.var_65cedb384457695e.var_8435a4b4137d0fa9 = function_5713d46873b29625(level.var_65cedb384457695e.var_8435a4b4137d0fa9);
  level.var_65cedb384457695e.var_8435a4b4137d0fa9[level.var_65cedb384457695e.var_8435a4b4137d0fa9.size] = level.var_c8da2de666cc62c0;

  foreach(player in level.players) {
    if(player.relic_trial_fog) {
      player.relic_trial_fog freescriptable();
      player.relic_trial_fog = undefined;
    }

    if(var_2731708e4687815b) {
      var_70d9d20e5183172d = [#"teamselect", player getentitynumber()];
      player.relic_trial_fog = spawnscriptable(%"sat_zm_cr_trial_smoke", var_2731708e4687815b.origin, var_2731708e4687815b.angles, undefined, var_70d9d20e5183172d);
      player.relic_trial_fog.var_7a65426f252841e7 = 1;
      player.relic_trial_fog.owningplayer = player;
      player.var_c988a33ae9d58429 = 1;
    }
  }

  level thread function_668d74cd878b3535();
}

function function_5a0cfcb9a26ab9a9(partstate, var_2731708e4687815b) {
  level endon(#"hash_fdd9b3f6f53961fc");
  level endon(#"game_ended");
  level endon(#"relic_challenge_holdout_started");
  level.var_c8da2de666cc62c0 = spawnscriptable(%"zm_cr_t_fow", var_2731708e4687815b.origin, var_2731708e4687815b.angles);
  level.var_c8da2de666cc62c0 utility::function_7c10ea82c1e305b8(partstate, "off");
  level.var_c8da2de666cc62c0.partstate = partstate;
  level.var_80e7ffc7b42ab9b8 = spawnscriptable(%"zm_cr_t_fow", var_2731708e4687815b.origin, var_2731708e4687815b.angles);
  level.var_80e7ffc7b42ab9b8 utility::function_7c10ea82c1e305b8(partstate, "rise");
  level.var_80e7ffc7b42ab9b8.partstate = partstate;
  wait 25;
  level.var_c8da2de666cc62c0 utility::function_7c10ea82c1e305b8(partstate, "loop");
  wait 1;

  if(level.var_80e7ffc7b42ab9b8) {
    level.var_80e7ffc7b42ab9b8 utility::function_7c10ea82c1e305b8(partstate, "off");
    level.var_80e7ffc7b42ab9b8 freescriptable();
    level.var_80e7ffc7b42ab9b8 = undefined;
  }

  wait 4;

  foreach(player in level.players) {
    player.var_c988a33ae9d58429 = 1;

    if(player.relic_trial_fog) {
      player.relic_trial_fog utility::function_7c10ea82c1e305b8("trial_fog", "on_damaging");
    }
  }
}

function function_2e54c3f3f1db874c(scriptable) {
  scriptable utility::function_7c10ea82c1e305b8(scriptable.partstate, "fade");
  waitframe();

  if(scriptable) {
    scriptable freescriptable();
  }
}

function function_668d74cd878b3535() {}

function private function_3fb4d6ed63bdb9d1() {
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, "_activate_point");
  var_fe0e62bba060478e = function_2877e19d99dc6597(var_fe0e62bba060478e);
  zm_quest::function_cd1f2fee4749fb0a(1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  zm_quest::function_bf63bf6d044ad598(level.var_65cedb384457695e.var_189abf4197963d87, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  zm_quest::function_49f2a6a3c1320a6d(level.var_65cedb384457695e.var_5a5572cb1045b08f, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
  zm_quest::function_612a9ad0db22c29c(30000, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
}

function private function_8644546a4ef8dad0() {
  var_81a88c868799b089 = level.var_65cedb384457695e.var_81a88c868799b089;
  var_fe0e62bba060478e = hashcat(level.var_65cedb384457695e.bundle.ref, "_activate_point");
  var_fe0e62bba060478e = function_2877e19d99dc6597(var_fe0e62bba060478e);
  zm_quest::function_fba942a1cfd85f5d(0, 1, var_81a88c868799b089.ref, var_fe0e62bba060478e);
}

function private function_3292a188c0cba137() {
  level.var_65cedb384457695e.var_34b1e759ca7b2c8a = [];

  for(i = 0; i < level.var_65cedb384457695e.bundle.waveamount; i++) {
    struct = utility::getStruct("crf_z_" + i, "targetname");

    if(struct) {
      level.var_65cedb384457695e.var_34b1e759ca7b2c8a[level.var_65cedb384457695e.var_34b1e759ca7b2c8a.size] = struct;
      struct.scriptable = spawnscriptable(%"sat_zm_cr_hold_point", struct.origin, struct.angles);
      struct.scriptable.var_a3432f322a6401cb = i;
      struct.scriptable = interaction::function_2558ae94964fd952(struct.scriptable, &function_2bf04a2a285ded6a);
      struct.scriptable utility::function_7c10ea82c1e305b8("base", "Disable");
      struct.scriptable.var_94d1ab5da995e573 = 1;
      struct.scriptable.radius = 500 - 50 * i;
    }
  }

  level thread function_78b95b16df547af3();
}

function private function_2bf04a2a285ded6a(player) {
  if(self.var_94d1ab5da995e573) {
    return;
  }

  self.var_929a3ff666a99dac = 1;
  self.var_df00f5fbf4a6d195 = 1;
  utility::function_7c10ea82c1e305b8("base", "Activated");

  iprintlnbold("<dev string:x7d>" + self.var_a3432f322a6401cb);

  foreach(point in level.var_65cedb384457695e.var_34b1e759ca7b2c8a) {
    if(point.scriptable != self) {
      point.scriptable utility::function_7c10ea82c1e305b8("base", "Disable");
      point.scriptable.var_94d1ab5da995e573 = 1;
    }
  }

  thread function_272002d689adb393();
}

function private function_272002d689adb393() {
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  level notify(#"relic_challenge_holdout_started");
  level.var_c8da2de666cc62c0 utility::function_32b24db3127bff40(level.var_c8da2de666cc62c0.partstate, "loop");

  if(level.var_80e7ffc7b42ab9b8) {
    level.var_80e7ffc7b42ab9b8 utility::function_7c10ea82c1e305b8(level.var_80e7ffc7b42ab9b8.partstate, "off");
    level.var_80e7ffc7b42ab9b8 freescriptable();
    level.var_80e7ffc7b42ab9b8 = undefined;
  }

  level.var_65cedb384457695e.var_1c47584a404d3e80 = 0;
  level.var_65cedb384457695e.var_b5a51ee87e132641 = self;
  thread function_2e8813d15836598c();
  var_83beaa896eded17a = 16;
  radius = self.radius - 80;
  origin = self.origin - (0, 0, 15);
  self.var_3a2755f4a76fdf40 = [];

  for(i = 0; i < var_83beaa896eded17a; i++) {
    var_f1bbe9fc5799e3b3 = 360 / var_83beaa896eded17a * i;
    var_74b69cab898e775d = (radius * cos(var_f1bbe9fc5799e3b3), radius * sin(var_f1bbe9fc5799e3b3), 0);
    point = origin + var_74b69cab898e775d;
    var_9e9bcd3c5818482a = getclosestpointonnavmesh(point);
    var_b68cd29328272bc3 = spawnscriptable(%"sat_zm_cr_point_edge", var_9e9bcd3c5818482a - (0, 0, 15));
    self.var_3a2755f4a76fdf40[self.var_3a2755f4a76fdf40.size] = var_b68cd29328272bc3;
  }

  zm_quest::function_cd1f2fee4749fb0a(1, level.var_65cedb384457695e.var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_9f49b2a045ece8ae(0, 1, level.var_65cedb384457695e.var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_bf63bf6d044ad598(level.var_65cedb384457695e.var_189abf4197963d87, 1, level.var_65cedb384457695e.var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_49f2a6a3c1320a6d(level.var_65cedb384457695e.var_5a5572cb1045b08f, 1, level.var_65cedb384457695e.var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
}

function private function_78b95b16df547af3() {
  self notify(#"hash_bde23f55724241d");
  self endon(#"hash_bde23f55724241d");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  level endon(#"hash_504b1c414da068af");
  utility::waittill_notify_or_timeout("relic_challenge_holdout_started", 31);

  while(level.var_65cedb384457695e) {
    wait 1;

    foreach(player in level.players) {
      if(isPlayer(player) && isalive(player)) {
        if(!player val::get("freezecontrols") && player.var_c988a33ae9d58429) {
          player dodamage(25, player.origin, player, player, "MOD_UNKNOWN");
        }
      }
    }
  }
}

function private function_2e8813d15836598c() {
  self notify(#"hash_4bb25a0dbf67ab2b");
  self endon(#"hash_4bb25a0dbf67ab2b");
  level endon(#"game_ended");
  level endon(#"hash_fdd9b3f6f53961fc");
  level endon(#"hash_504b1c414da068af");

  while(level.var_65cedb384457695e) {
    self.var_376a57fb35155f07 = function_d63fe6a4c08ba6f5(self.origin, self.radius, 2000);

    foreach(player in level.players) {
      if(isalive(player) && arraycontains(self.var_376a57fb35155f07, player)) {
        player.var_c988a33ae9d58429 = 0;

        if(player.relic_trial_fog) {
          player.relic_trial_fog utility::function_7c10ea82c1e305b8("trial_fog", "on");
        }

        continue;
      }

      if(!player.var_c988a33ae9d58429) {
        player.var_c988a33ae9d58429 = 1;

        if(player.relic_trial_fog) {
          player.relic_trial_fog utility::function_7c10ea82c1e305b8("trial_fog", "on_damaging");
        }
      }
    }

    wait 0.5;
  }
}

function private function_34ab54355d93c140(scriptable) {
  if(level.var_65cedb384457695e.var_b5a51ee87e132641) {
    level notify(#"hash_504b1c414da068af");

    foreach(player in level.players) {
      player.var_c988a33ae9d58429 = 1;

      if(player.relic_trial_fog) {
        player.relic_trial_fog utility::function_7c10ea82c1e305b8("trial_fog", "off");
      }

      for(i = 0; i < level.var_65cedb384457695e.var_b5a51ee87e132641.var_3a2755f4a76fdf40.size; i++) {
        if(level.var_65cedb384457695e.var_b5a51ee87e132641.var_3a2755f4a76fdf40[i]) {
          level.var_65cedb384457695e.var_b5a51ee87e132641.var_3a2755f4a76fdf40[i] freescriptable();
        }

        waitframe();
      }
    }

    level.var_65cedb384457695e.var_b5a51ee87e132641.var_3a2755f4a76fdf40 = function_5713d46873b29625(level.var_65cedb384457695e.var_b5a51ee87e132641.var_3a2755f4a76fdf40);
  }

  if(level.var_8266f83b288a2265) {
    function_78b95b16df547af3();
  }
}

function private function_6bf32c1561355470() {
  if(!level.var_65cedb384457695e.bundle.var_7cebb18cad192dd7) {
    return;
  }

  level thread function_8644546a4ef8dad0();

  if(level.var_65cedb384457695e.var_34b1e759ca7b2c8a.size > 0) {
    foreach(var_8597e590f80cdb28 in level.var_65cedb384457695e.var_34b1e759ca7b2c8a) {
      if(var_8597e590f80cdb28.scriptable) {
        var_8597e590f80cdb28.scriptable freescriptable();
      }
    }
  }

  foreach(fog in level.var_65cedb384457695e.var_8435a4b4137d0fa9) {
    if(fog) {
      level function_2e54c3f3f1db874c(fog);
      fog = undefined;
    }
  }

  level.var_65cedb384457695e.var_34b1e759ca7b2c8a = undefined;
}

function function_be4a49fcbc695364() {
  if(!isent(self) || !isagent(self)) {
    return;
  }

  if(isalive(self) && !self.magic_bullet_shield && !self.var_698cf8d8d4a8cbb9) {
    ai::magic_bullet_shield(1);
    val::set("relic_trial_damage_shield", "damageshield_allow_delete", 1);
  }
}

function function_908a1b8613e50514() {
  if(self.magic_bullet_shield || val::get("damageshield")) {
    ai::stop_magic_bullet_shield();
  }
}

function function_fa45a45eabc7f559() {
  if(level.var_e8893f9b0f558ccf.size > 0) {
    foreach(galileo in level.var_e8893f9b0f558ccf) {
      if(galileo && !galileo.var_9be2475c09610551) {
        galileo.var_190f8e8daa83f8c = 1;
      }
    }
  }
}

function function_7c480257523d142e(var_dc3b3f2455215151) {
  if(level.var_e8893f9b0f558ccf.size > 0) {
    foreach(galileo in level.var_e8893f9b0f558ccf) {
      if(galileo && !galileo.var_9be2475c09610551) {
        galileo.var_190f8e8daa83f8c = undefined;
      }
    }
  }

  foreach(ai in var_dc3b3f2455215151) {
    if(ai.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.ejectedsubclass) {
      ai.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.ejectedsubclass = undefined;
    }
  }
}

function function_1a2172027f36bef8() {
  if(level.var_e8893f9b0f558ccf.size > 0 && utility::issharedfuncdefined(#"zombie_galileo", #"teleport_to_location")) {
    foreach(galileo in level.var_e8893f9b0f558ccf) {
      wait 2;

      if(galileo && isalive(galileo)) {
        var_47135e9b022aa12e = utility::getStruct("heat_beam_target");

        if(var_47135e9b022aa12e.origin) {
          galileo thread utility::callsharedfunc(#"zombie_galileo", #"teleport_to_location", var_47135e9b022aa12e.origin);
        }
      }
    }

    return;
  }

  if(level.var_e8893f9b0f558ccf.size == 0) {
    spawn_point = utility::callsharedfunc(#"zombie_galileo", #"hash_688117f2993e46d5");
    function_91390f94f4579fac(spawn_point);
  }
}

function private function_91390f94f4579fac(spawn_point) {
  origin = spawn_point.origin;
  galileo = agent_manager::spawn_agent("zombie_galileo", origin);

  if(isDefined(galileo)) {
    galileo.var_825b17c932865df = 1;
    galileo.var_15598d8e493afe88 = 1;
    galileo.ignore_enemy_count = 1;
    galileo.var_1dee334bf7b8a2d9 = 1;

    if(utility::issharedfuncdefined(#"zombie_galileo", #"hash_76210cd74bf2bcec")) {
      galileo utility::callsharedfunc(#"zombie_galileo", #"hash_76210cd74bf2bcec", 0.35);
    }

    galileo val::set("galileo", "ignore_cleanup", 1);
    galileo val::set("galileo", "allow_dismember", 0);
    galileo callback::add("on_zombie_ai_killed", &function_60126efbf44e5b4c);

    if(utility::issharedfuncdefined(#"zombie_galileo", #"hash_830823cb567739ec")) {
      galileo utility::callsharedfunc(#"zombie_galileo", #"hash_d39922daee6d1b06");
    }

    if(utility::issharedfuncdefined(#"zombie_galileo", #"deploy")) {
      galileo utility::callsharedfunc(#"zombie_galileo", #"deploy", spawn_point);
    }

    if(!isDefined(level.var_e8893f9b0f558ccf)) {
      level.var_e8893f9b0f558ccf = [];
    }

    level.var_e8893f9b0f558ccf[level.var_e8893f9b0f558ccf.size] = galileo;
    level.var_37401c80961cea2b = 1;
  }

  return galileo;
}

function private function_60126efbf44e5b4c(params) {
  if(self.subclass == "zombie_galileo") {
    level.var_e8893f9b0f558ccf = arrayremove(level.var_e8893f9b0f558ccf, self);
  }
}

function private on_zombie_viper_eject(params) {
  if(params.var_e128f7e1227e3b81.var_5a3f5e72ec19cac1 && params.var_2b369b25435c6dbe) {
    zombie = params.var_2b369b25435c6dbe;
    var_8935a1b05cebb359 = params.var_e128f7e1227e3b81.var_5a3f5e72ec19cac1;
    zombie.var_9be2475c09610551 = 1;
    zombie.var_5a3f5e72ec19cac1 = var_8935a1b05cebb359;
    zombie.var_c5e59046df518a67 = level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].spawns.size;
    zombie.var_9afdcc3313206f6e = 1;
    level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].spawns[level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].spawns.size] = zombie;
    zombie.var_15598d8e493afe88 = 1;
    zombie.ignore_enemy_count = 1;

    if(!level.var_65cedb384457695e.var_55fa97ff4c8976a3) {
      zombie.no_powerups = 1;
    }

    if(level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].var_d74c533c8c787344 > 0) {
      level.var_65cedb384457695e.var_e71ce30e1325fbe7[var_8935a1b05cebb359].var_d74c533c8c787344--;
    }

    zombie function_f4319b6598471901();
  }
}

function private function_478f86b7a9f3719c(params) {
  if(!params.var_ea012ed8b56727b4) {
    return;
  }

  if(!params.var_c5acdbec60b34aab) {
    return;
  }

  foreach(player in level.players) {
    if(!isPlayer(player)) {
      return;
    }

    if(!player utility::callsharedfunc(#"challenges", #"hash_abec5b6ff2cce352")) {
      return;
    }

    aeeventname = #"zm_relic_challenge_complete";
    aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
    roundnumber = level.var_6781718da4f78d1c.roundnumber ?? 0;
    eventparams = [];
    utility::callsharedfunc(#"challenges", #"hash_20d6b9ff2d84e1e7", aeeventname, eventparams);
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_round_number")] = roundnumber;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_relic_loot_id")] = params.var_ea012ed8b56727b4;
    player function_2e45314624fdfdb8(aeeventid, eventparams);
  }
}

function private function_72f2b20fb6f167fd(ent, var_8f93fe2f61b27c56 = 1, str_label, offset) {
  if(isent(ent)) {
    level.var_a74764204d9643c = undefined;
    objectiveid = zm_quest::function_dc297429579c6e7f("relic_challenge_milestone_wave", 2, "ui_icon_zm_objective", "icon_small_medium", "current", ent, offset, str_label, undefined, 0, var_8f93fe2f61b27c56);
    level.var_a74764204d9643c = 1;
  }

  level.var_65cedb384457695e.var_1cf69a25ca9cefdc[objectiveid] = ent;
  function_d1d6dd6cec48c855();
  return objectiveid;
}

function private function_d00cb2cd140a16b5() {
  foreach(id, ent in level.var_65cedb384457695e.var_1cf69a25ca9cefdc) {
    zm_quest::function_935902a323ff8f4a(id);
  }
}

function private function_d1d6dd6cec48c855() {
  foreach(objective_id, var_3f7a32caeb01f4b6 in level.var_65cedb384457695e.var_1cf69a25ca9cefdc) {
    if(!var_3f7a32caeb01f4b6.var_5a3f5e72ec19cac1 || !isalive(var_3f7a32caeb01f4b6)) {
      zm_quest::function_935902a323ff8f4a(objective_id);
    }
  }
}

function function_73a9b8be3e968345() {
  level.var_96d4f8dc0c3cfea3 = 0;

  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"hash_a33e784c7bb751b3")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"hash_a33e784c7bb751b3");
  }

  if(utility::issharedfuncdefined(#"hash_cc52730feee091fd", #"hash_52c219199ae85ba") && utility::issharedfuncdefined(#"hash_33950fc5465e7cdc", #"hash_a6489be8eef67a3d")) {
    if(level.Workshop && level.Workshop.door_is_open == 0 && level.Workshop.var_d5403a837ca3983f) {
      level.Workshop.door thread utility::callsharedfunc(#"hash_cc52730feee091fd", #"hash_52c219199ae85ba", 1);
      utility::callsharedfunc(#"hash_33950fc5465e7cdc", #"hash_a6489be8eef67a3d");
    }
  }

  if(utility::issharedfuncdefined(#"hash_8e7d5fde8d2988ea", #"hash_d5dd5499f9b039ad")) {
    utility::callsharedfunc(#"hash_8e7d5fde8d2988ea", #"hash_d5dd5499f9b039ad");
  }
}

function function_e2a39d56b9a0431b() {
  level.var_96d4f8dc0c3cfea3 = 1;
  level utility::callsharedfunc(#"relics", #"hash_e2ca0a7af3d23b7b");

  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"hash_c7aedc0f4fc1d71e")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"hash_c7aedc0f4fc1d71e");
  }

  if(utility::issharedfuncdefined(#"hash_cc52730feee091fd", #"hash_cbceda57769d1e60") && utility::issharedfuncdefined(#"hash_33950fc5465e7cdc", #"hash_1efa92fc552bb393")) {
    if(level.Workshop && level.Workshop.door_is_open) {
      level.Workshop.var_d5403a837ca3983f = 1;
      level.Workshop.door thread utility::callsharedfunc(#"hash_cc52730feee091fd", #"hash_cbceda57769d1e60", 0);
      utility::callsharedfunc(#"hash_33950fc5465e7cdc", #"hash_1efa92fc552bb393");
    }
  }

  if(utility::issharedfuncdefined(#"hash_e0a3f4f5c77a87ef", #"hash_b6522670fc51bbbc") && level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen.size > 0) {
    var_e98afa0589b6a836 = [];
    var_e98afa0589b6a836[var_e98afa0589b6a836.size] = "ammo_cache";
    var_e98afa0589b6a836[var_e98afa0589b6a836.size] = "arsenal";
    var_e98afa0589b6a836[var_e98afa0589b6a836.size] = "crafting_table";
    var_e98afa0589b6a836[var_e98afa0589b6a836.size] = "magicbox";
    var_e98afa0589b6a836[var_e98afa0589b6a836.size] = "pack_a_punch";
    var_e98afa0589b6a836[var_e98afa0589b6a836.size] = "perk_machine";
    var_e98afa0589b6a836[var_e98afa0589b6a836.size] = "perk_machine_choice";

    foreach(type in var_e98afa0589b6a836) {
      if(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type].size > 0) {
        foreach(instance in level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type]) {
          level utility::callsharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_b6522670fc51bbbc", instance, type);
        }
      }
    }
  }

  if(utility::issharedfuncdefined(#"hash_8e7d5fde8d2988ea", #"hash_d30bb13aeefc1502")) {
    utility::callsharedfunc(#"hash_8e7d5fde8d2988ea", #"hash_d30bb13aeefc1502");
  }
}

function function_b03373a907a5d47c(params) {
  var_596590136b015a9e = getxhashasset("relic:" + params[0]);
  var_4446fb7b6b8c9fc2 = level.var_c4ffb30e278ebec8[var_596590136b015a9e];

  if(!var_4446fb7b6b8c9fc2) {
    return;
  }

  tier = var_4446fb7b6b8c9fc2.tier;
  portal = level.var_39919ce9d7e181ff;

  switch (tier) {
    case 1:
      loc = level.var_39919ce9d7e181ff;
      break;
    case 2:
      loc = level.var_a32e584ceb8b4012;
      break;
    case 3:
      loc = level.var_bfe520ab0ebcfc6f;
      break;
  }

  if(!level.var_65cedb384457695e) {
    level thread utility::callsharedfunc(#"relics", #"hash_92f85ae2899481f9", var_596590136b015a9e, undefined, loc);
  }
}

function function_dae076aac4ed4a4d(params) {
  switch (level.var_65cedb384457695e.var_1bb38d27b26a307f) {
    case #"hash_e820a757d6d47da4":
      level.var_65cedb384457695e.var_e71ce30e1325fbe7["special"].kills = 999;
      break;
    case #"hash_6c074fddf9239ee8":
      level.var_65cedb384457695e.var_e71ce30e1325fbe7["elite"].kills = 999;
      break;
    default:
      level.var_65cedb384457695e.kills = 999;
      break;
  }

  function_2c84f339a1e20a66();
}

function function_26a87ef344f8c066() {
  devgui::function_9082edeb5db93280("<dev string:x8e>");
  devgui::function_cd4e263c1f3018ae("<dev string:xa3>" + "<dev string:xbc>", "<dev string:xd4>" + "<dev string:xbc>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xa3>" + "<dev string:xeb>", "<dev string:xd4>" + "<dev string:xeb>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xa3>" + "<dev string:x108>", "<dev string:xd4>" + "<dev string:x108>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xa3>" + "<dev string:x122>", "<dev string:xd4>" + "<dev string:x122>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xa3>" + "<dev string:x13a>", "<dev string:xd4>" + "<dev string:x13a>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x152>" + "<dev string:x168>", "<dev string:xd4>" + "<dev string:x168>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x152>" + "<dev string:x17e>", "<dev string:xd4>" + "<dev string:x17e>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x152>" + "<dev string:x194>", "<dev string:xd4>" + "<dev string:x194>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x152>" + "<dev string:x1a9>", "<dev string:xd4>" + "<dev string:x1a9>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x152>" + "<dev string:x1c1>", "<dev string:xd4>" + "<dev string:x1c1>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x1db>" + "<dev string:x1f3>", "<dev string:xd4>" + "<dev string:x1f3>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x1db>" + "<dev string:x20c>", "<dev string:xd4>" + "<dev string:x20c>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x1db>" + "<dev string:x226>", "<dev string:xd4>" + "<dev string:x226>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x240>" + "<dev string:x258>", "<dev string:xd4>" + "<dev string:x258>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x240>" + "<dev string:x270>", "<dev string:xd4>" + "<dev string:x270>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x240>" + "<dev string:x288>", "<dev string:xd4>" + "<dev string:x288>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x240>" + "<dev string:x29f>", "<dev string:xd4>" + "<dev string:x29f>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x240>" + "<dev string:x2b4>", "<dev string:xd4>" + "<dev string:x2b4>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x240>" + "<dev string:x2cb>", "<dev string:xd4>" + "<dev string:x2cb>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x2e3>" + "<dev string:x2fb>", "<dev string:xd4>" + "<dev string:x2fb>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x2e3>" + "<dev string:x312>", "<dev string:xd4>" + "<dev string:x312>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x2e3>" + "<dev string:x32b>", "<dev string:xd4>" + "<dev string:x32b>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x2e3>" + "<dev string:x341>", "<dev string:xd4>" + "<dev string:x341>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x2e3>" + "<dev string:x359>", "<dev string:xd4>" + "<dev string:x359>", &function_d76d0055595073e8, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x2e3>" + "<dev string:x370>", "<dev string:xd4>" + "<dev string:x370>", &function_d76d0055595073e8, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x387>", "<dev string:x39c>", &function_49d2fdbab16089fd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b7>", "<dev string:x3ce>", &function_afa3d034e9651126, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e6>", "<dev string:x3fa>", &function_16acc9fc41097df9, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x414>", "<dev string:x424>", &function_b64f99deaa7b9671, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x43a>", "<dev string:x44a>", &function_b1a7ba87b5946eb9, 0);
  devgui::function_77df7fe7dd273e10();
}

function function_d76d0055595073e8(params) {
  function_b03373a907a5d47c(params);
}

function function_49d2fdbab16089fd() {
  if(!level.var_65cedb384457695e.postfxbundle) {
    return;
  }

  if(level.var_148ec50009f04174) {
    level.var_148ec50009f04174 = 0;
  } else {
    level.var_148ec50009f04174 = 1;
  }

  foreach(player in level.players) {
    if(level.var_148ec50009f04174) {
      pbgpostfxbundlestart(player, level.var_65cedb384457695e.postfxbundle);
      continue;
    }

    pbgpostfxbundleend(player, level.var_65cedb384457695e.postfxbundle);
  }
}

function function_afa3d034e9651126() {
  level.var_b2524341f96394fe = !level.var_b2524341f96394fe;
  iprintlnbold("<dev string:x460>" + level.var_b2524341f96394fe);
}

function function_16acc9fc41097df9() {
  function_7a3ab9a462873d15();
}

function function_b1a7ba87b5946eb9() {
  if(level.var_65cedb384457695e.timer) {
    level.var_65cedb384457695e.timer = 1;
  }
}

function function_b64f99deaa7b9671() {
  function_dae076aac4ed4a4d();
}

# /