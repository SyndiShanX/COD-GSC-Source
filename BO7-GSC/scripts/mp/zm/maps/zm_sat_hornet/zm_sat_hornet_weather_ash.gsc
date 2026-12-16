/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_weather_ash.gsc
**************************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_assault_rounds.gsc;
#using scripts\mp\health_overcharge.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_weather_sakura.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\operator;

#namespace namespace_c885ed79305d37ad;

function private autoexec __init__system__() {
  system::register(#"hash_1f5b0c783fb22464", undefined, &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {
  if(getdvarint(@ "hash_cbef0ddae90ff2fd", 0) || getdvarint(@ "hash_169846c664077bf", 0) || getdvarint(@ "zombie_cheat", 0) == 2) {
    return;
  }
}

function private function_b6be002ded91274c() {
  level.var_5393d0ee668cd203 = spawnStruct();
  level.var_5393d0ee668cd203.e_attacker = utility::spawn_tag_origin((0, 0, 0), (0, 0, 0));
  level.var_5393d0ee668cd203.var_110f8886053692a9 = [];
  level.var_5393d0ee668cd203.var_d00124e666da1b91 = [];
  level.var_5393d0ee668cd203.var_68d58ff6130ff40c = undefined;
  level.var_5393d0ee668cd203.var_9ce4eb0e965d3383 = ["zone_west_bailey", "zone_broken_turrets", "zone_lava_tubes", "zone_third_bailey", "zone_lava_garden", "zone_second_bailey", "zone_main_bailey", "zone_main_keep"];
  level.var_5393d0ee668cd203.var_8df87ec7768fe92 = [];
  level.var_5393d0ee668cd203.var_9458277376443720 = 0;
  level.var_5393d0ee668cd203.var_222db28c0bf0a5ff = [];
  level.var_5393d0ee668cd203.var_c6edc8acdc76dbbc = 0;
  level utility::flag_set("ash_initialized");

  foreach(zone_name in ["zone_west_bailey", "zone_broken_turrets", "zone_lava_tubes", "zone_third_bailey", "zone_lava_garden", "zone_second_bailey", "zone_main_bailey", "zone_main_keep"]) {
    var_c507babffa8153f6 = getentitylessscriptablearray(zone_name + "_fsr", #targetname);

    foreach(sbl in var_c507babffa8153f6) {
      trigger = spawn("noent_volume_trigger_rotatable_radius", sbl.origin, 0, 45, 45);
      sbl.trigger = trigger;
    }
  }

  if(getdvarint(@ "hash_cbef0ddae90ff2fd", 0) || getdvarint(@ "hash_169846c664077bf", 0) || getdvarint(@ "zombie_cheat", 0) == 2 || getxhash(level.gametype) == #"zm_rb_survival" || getxhash(level.gametype) == #"zm_rb_r_mod_survival" || getxhash(level.gametype) == #"zm_rb_echo") {
    return;
  }

  level thread function_46247889fc02e4a2();
  level thread function_76950327dedc71a2();
  level.var_5393d0ee668cd203.var_c6edc8acdc76dbbc = 1;
  level thread function_23209fdefd8f349f();
  level callback::add(#"player_connect", &on_player_connect);
  level callback::add("zm_exfil_started", &function_bec4471aa87cccfa);
  utility::registersharedfunc(#"hash_8e7d5fde8d2988ea", #"hash_d30bb13aeefc1502", &function_5427d818111abe81);
  utility::registersharedfunc(#"hash_8e7d5fde8d2988ea", #"hash_d5dd5499f9b039ad", &function_7a19ad415c25ca72);
  utility::registersharedfunc(#"hash_8e7d5fde8d2988ea", #"hash_a3b5e79a2097cdf9", &function_6f9a9c8f4f91f3a4);
  utility::registersharedfunc(#"hash_8e7d5fde8d2988ea", #"hash_b1637e4daf0e7578", &function_502a6d0994562459);
  utility::registersharedfunc(#"hash_8e7d5fde8d2988ea", #"hash_f6b5bb373b59aa61", &function_209997c5345ab152);

  function_8f6f8570fbd3c2ab();
}

function private on_player_connect(params) {
  wait 1;

  if(self) {
    setglobalsoundcontext("zm_hornet_ash_storm", "off", undefined, self);
  }
}

function function_6f9a9c8f4f91f3a4(zone_name) {
  zone_name = function_fbb7d4c98261e273(zone_name);
  level endon("sh_" + zone_name + "_end");
  var_c31641ff8c12a51c = getentitylessscriptablearray(zone_name + "_fsr", #targetname);

  foreach(sbl in var_c31641ff8c12a51c) {
    sbl setscriptablepartstate("fx", "active");
    sbl setscriptablepartstate("ping", "active");
  }

  level thread function_b7abeb217c303763(zone_name, var_c31641ff8c12a51c);

  if(var_c31641ff8c12a51c.size) {
    var_a14073ad92ddcee4 = var_c31641ff8c12a51c[0].origin;
    level thread function_60aff241085c1187(var_a14073ad92ddcee4, zone_name);
  }

  level thread function_303d28f6d20b3329(zone_name);

  foreach(Fissure in var_c31641ff8c12a51c) {
    Fissure.trigger thread function_afd81c852e0dbb38(zone_name);
  }

  var_7bac485ea6870407 = function_e0ee2ac72585867c(zone_name);

  if(var_7bac485ea6870407) {
    activateworldevent(var_7bac485ea6870407);
  }

  wait 18;
  level notify("sh_" + zone_name + "_fissure_end");
  level.var_5393d0ee668cd203.var_110f8886053692a9 = arraycombineunique(level.var_5393d0ee668cd203.var_110f8886053692a9, [zone_name]);

  if(level.var_e713f539f4109aec.var_e40bea69fbfbed9f[zone_name + "_tree"]) {
    tree = level.var_e713f539f4109aec.var_e40bea69fbfbed9f[zone_name + "_tree"];
    tree.var_df00f5fbf4a6d195 = 1;
    namespace_f286a3f58e7dcb12::function_a50dd195493a814a(tree);
  }

  level callback::callback("ash_start", {
    #zone_name: zone_name
  });

  if(level.var_5393d0ee668cd203.var_160b0b1f71aadde2) {
    level thread function_17c9d94eccb26376(zone_name);
  }
}

function function_502a6d0994562459(zone_name) {
  zone_name = function_fbb7d4c98261e273(zone_name);
  function_d670d08a3999a23b(zone_name);
  function_57be775aa3215a0f(zone_name);
  level notify("sh_" + zone_name + "_end");

  if(isDefined(level.var_5393d0ee668cd203.var_1aa58ef0445ed42a[zone_name])) {
    foreach(waypoint in level.var_5393d0ee668cd203.var_1aa58ef0445ed42a[zone_name]) {
      if(isDefined(waypoint.sbl)) {
        waypoint.sbl freescriptable();
        waypoint.sbl = undefined;
      }
    }
  }

  var_c31641ff8c12a51c = getentitylessscriptablearray(zone_name + "_fsr", #targetname);

  foreach(sbl in var_c31641ff8c12a51c) {
    sbl setscriptablepartstate("fx", "none");
    sbl setscriptablepartstate("ping", "none");
  }

  var_7bac485ea6870407 = function_e0ee2ac72585867c(zone_name);

  if(var_7bac485ea6870407) {
    deactivateworldevent(var_7bac485ea6870407);
  }

  level.var_5393d0ee668cd203.var_110f8886053692a9 = arrayremove(level.var_5393d0ee668cd203.var_110f8886053692a9, zone_name);

  if(level.var_e713f539f4109aec.var_e40bea69fbfbed9f[zone_name + "_tree"]) {
    tree = level.var_e713f539f4109aec.var_e40bea69fbfbed9f[zone_name + "_tree"];
    tree.var_df00f5fbf4a6d195 = undefined;
  }

  level callback::callback("ash_end", {
    #zone_name: zone_name
  });
}

function function_d8678c685a005f29(var_cfdcb332178e0755, var_811c02e55f3d1615) {
  if(!level.var_5393d0ee668cd203.var_c6edc8acdc76dbbc) {
    return;
  }

  foreach(zone_name in var_cfdcb332178e0755) {
    zone_name = function_fbb7d4c98261e273(zone_name);

    if(var_811c02e55f3d1615) {
      level.var_5393d0ee668cd203.var_222db28c0bf0a5ff = arraycombineunique(level.var_5393d0ee668cd203.var_222db28c0bf0a5ff, [zone_name]);
    }

    level.var_5393d0ee668cd203.var_110f8886053692a9 = arraycombineunique(level.var_5393d0ee668cd203.var_110f8886053692a9, [zone_name]);
  }
}

function function_91ad74da91af1982(var_cfdcb332178e0755) {
  if(!level.var_5393d0ee668cd203.var_c6edc8acdc76dbbc) {
    return;
  }

  foreach(zone_name in var_cfdcb332178e0755) {
    zone_name = function_fbb7d4c98261e273(zone_name);
    level.var_5393d0ee668cd203.var_110f8886053692a9 = arrayremove(level.var_5393d0ee668cd203.var_110f8886053692a9, zone_name);
    level.var_5393d0ee668cd203.var_222db28c0bf0a5ff = arrayremove(level.var_5393d0ee668cd203.var_222db28c0bf0a5ff, zone_name);
  }
}

function function_989fd2b3918fb9da() {
  if(level.var_5393d0ee668cd203.var_110f8886053692a9.size > 0) {
    return true;
  }

  return false;
}

function function_8928ea3a422bbcaf() {
  return level.var_5393d0ee668cd203.var_110f8886053692a9;
}

function function_209997c5345ab152(zone_name) {
  zone_name = function_fbb7d4c98261e273(zone_name);

  if(namespace_132acff499720d13::function_bb933b778292b564(zone_name)) {
    return;
  }

  function_502a6d0994562459(zone_name);
}

function function_5dde27d39fd118f8(var_87886397e909c08b) {
  assert(isarray(var_87886397e909c08b), "<dev string:x24>");
  level.var_5393d0ee668cd203.var_d00124e666da1b91 = arraycombineunique(level.var_5393d0ee668cd203.var_d00124e666da1b91, var_87886397e909c08b);
}

function function_47a5488a0aa46868(var_87886397e909c08b) {
  assert(isarray(var_87886397e909c08b), "<dev string:x56>");
  level.var_5393d0ee668cd203.var_d00124e666da1b91 = arrayremove(level.var_5393d0ee668cd203.var_d00124e666da1b91, var_87886397e909c08b);
}

function function_e70ef2bcaeeb4818() {
  level.var_5393d0ee668cd203.var_d00124e666da1b91 = [];
}

function function_6adf58aedf42ac94(var_68d58ff6130ff40c) {
  level.var_5393d0ee668cd203.var_68d58ff6130ff40c = var_68d58ff6130ff40c;
}

function function_fd4a6b44da66d985() {
  level.var_5393d0ee668cd203.var_68d58ff6130ff40c = undefined;
}

function function_e707f195e72929f7() {
  return level.var_5393d0ee668cd203.var_2245d9bc57b3af88;
}

function function_b9de21f5d423463e(zone_name) {
  if(!zone_name) {
    return 0;
  }

  zone_name = function_fbb7d4c98261e273(zone_name);
  return arraycontains(level.var_5393d0ee668cd203.var_110f8886053692a9, zone_name);
}

function function_35ed61636451860f(zone) {
  var_30ce8804a393293f = function_fbb7d4c98261e273(zone);
  level.var_5393d0ee668cd203.var_9ce4eb0e965d3383 = arraycombineunique(level.var_5393d0ee668cd203.var_9ce4eb0e965d3383, [var_30ce8804a393293f]);
}

function function_a0ca938f7360747e(zone) {
  var_30ce8804a393293f = function_fbb7d4c98261e273(zone);
  level.var_5393d0ee668cd203.var_9ce4eb0e965d3383 = arrayremove(level.var_5393d0ee668cd203.var_9ce4eb0e965d3383, var_30ce8804a393293f);

  if(isDefined(var_30ce8804a393293f) && arraycontains(level.var_5393d0ee668cd203.var_110f8886053692a9, var_30ce8804a393293f)) {
    function_502a6d0994562459(var_30ce8804a393293f);
  }
}

function function_cff2bd52eb1e7aac(var_701ad85cf1d2b144) {
  if(var_701ad85cf1d2b144) {
    level utility::flag_set("pause_ambient_ash");
    return;
  }

  level utility::flag_clear("pause_ambient_ash");
}

function function_5427d818111abe81(params) {
  level utility::flag_set("pause_ambient_ash");
  var_cfdcb332178e0755 = function_8928ea3a422bbcaf();

  foreach(zone_name in var_cfdcb332178e0755) {
    level function_502a6d0994562459(zone_name);
  }
}

function function_7a19ad415c25ca72(params) {
  var_cfdcb332178e0755 = namespace_132acff499720d13::function_cd788a98271f8ae();

  foreach(zone_name in var_cfdcb332178e0755) {
    if(namespace_132acff499720d13::function_bb933b778292b564(zone_name)) {
      function_6f9a9c8f4f91f3a4(zone_name);
    }
  }

  level utility::flag_clear("pause_ambient_ash");
}

function private function_46247889fc02e4a2() {
  level endon(#"game_ended");

  while(true) {
    var_dba59a980ccc8fd2 = randomintrange(10, 13);
    level thread function_3266b3d84fd5054c();
    var_c7e47b3982f42610 = getdvarint(@ "hash_4c7d3a34bdc1720f", 60);
    function_b4cd6594bf96b6a6(var_dba59a980ccc8fd2 * var_c7e47b3982f42610);
    function_7db00b2776b59c87();
    zone_name = function_b2d2de925469e422();
    zone_name = function_fbb7d4c98261e273(zone_name);
    level.var_5393d0ee668cd203.var_9458277376443720 = 1;
    var_bd114e85d25ea21 = function_3eb6284f0040cc23(zone_name);

    if(!var_bd114e85d25ea21) {
      continue;
    }

    function_6f9a9c8f4f91f3a4(zone_name);
    level.var_5393d0ee668cd203.var_261a5841db6c1515 = zone_name;
    var_d66e203e83cd2cdb = function_9618619ab04e15f1();
    wait var_d66e203e83cd2cdb * var_c7e47b3982f42610;
    function_502a6d0994562459(zone_name);
    level.var_5393d0ee668cd203.var_2245d9bc57b3af88 = level.var_5393d0ee668cd203.var_261a5841db6c1515;
    level.var_5393d0ee668cd203.var_261a5841db6c1515 = undefined;
    level notify(#"hash_d8b18c7935a7018");
  }
}

function private function_b4cd6594bf96b6a6(wait_seconds) {
  num_ticks = wait_seconds / 30;

  for(i = 0; i < num_ticks; i++) {
    time_elapsed = i * 30;

    if(level.var_5393d0ee668cd203.var_68d58ff6130ff40c && level.var_5393d0ee668cd203.var_68d58ff6130ff40c <= time_elapsed) {
      return;
    }

    wait 30;
  }
}

function private function_3266b3d84fd5054c() {
  self notify(#"hash_7663d47adf91efd3");
  self endon(#"hash_7663d47adf91efd3");
  level endon(#"game_ended");
  level.var_5393d0ee668cd203.var_8582314a4af246a4 = [];
  level.var_5393d0ee668cd203.var_2c92dba8e5cbdbe0 = 0;

  while(true) {
    function_7db00b2776b59c87();

    foreach(player in level.players) {
      zone = player zone_manager::get_current_zone();

      if(isDefined(zone.script_zone_name) && isDefined(level.var_5393d0ee668cd203.var_8582314a4af246a4[zone.script_zone_name])) {
        level.var_5393d0ee668cd203.var_8582314a4af246a4[zone.script_zone_name]++;
        level.var_5393d0ee668cd203.var_2c92dba8e5cbdbe0++;
        continue;
      }

      if(isDefined(zone.script_zone_name)) {
        level.var_5393d0ee668cd203.var_8582314a4af246a4[zone.script_zone_name] = 1;
        level.var_5393d0ee668cd203.var_2c92dba8e5cbdbe0++;
      }
    }

    frequency = getdvarint(@ "hash_efad4704e186f32a", 30);
    wait frequency;
  }
}

function private function_b2d2de925469e422() {
  if(level.var_5393d0ee668cd203.var_d00124e666da1b91.size > 0) {
    zone_name = utility::array_random(level.var_5393d0ee668cd203.var_d00124e666da1b91);
    return zone_name;
  }

  total = level.var_5393d0ee668cd203.var_2c92dba8e5cbdbe0;

  if(total > 0) {
    foreach(zone_name, var_60f814850b8a5003 in level.var_5393d0ee668cd203.var_8582314a4af246a4) {
      if(var_60f814850b8a5003 / total > 0.5 && !function_3ced0ba772b3d4a3(zone_name) && !function_656f09008aa80736(zone_name) && !function_b9de21f5d423463e(zone_name)) {
        return zone_name;
      }
    }

    if(level.var_5393d0ee668cd203.var_2c92dba8e5cbdbe0 > 0) {
      var_ad430148a3718ad6 = randomint(level.var_5393d0ee668cd203.var_2c92dba8e5cbdbe0);
      var_109bb2233d55aae3 = 0;

      foreach(zone_name, var_60f814850b8a5003 in level.var_5393d0ee668cd203.var_8582314a4af246a4) {
        var_109bb2233d55aae3 += var_60f814850b8a5003;

        if(var_ad430148a3718ad6 < var_109bb2233d55aae3) {
          if(!function_3ced0ba772b3d4a3(zone_name) && !function_656f09008aa80736(zone_name) && !function_b9de21f5d423463e(zone_name)) {
            return zone_name;
          }
        }
      }
    }
  }

  var_ff5a5087b9a12730 = zone_manager::function_31e3d31ce876498();
  zone = utility::array_random(var_ff5a5087b9a12730);

  if(function_3ced0ba772b3d4a3(zone.script_zone_name) || function_b9de21f5d423463e(zone.script_zone_name)) {
    foreach(var_75332bdebed78bcc in var_ff5a5087b9a12730) {
      if(!function_3ced0ba772b3d4a3(var_75332bdebed78bcc.script_zone_name) && !function_b9de21f5d423463e(var_75332bdebed78bcc.script_zone_name)) {
        return var_75332bdebed78bcc.script_zone_name;
      }
    }
  }

  return zone.script_zone_name;
}

function private function_656f09008aa80736(zone_name) {
  if(!level.var_5393d0ee668cd203.var_9458277376443720) {
    if(arraycontains(["zone_main_keep"], zone_name)) {
      return true;
    }
  }

  return false;
}

function private function_3ced0ba772b3d4a3(zone_name) {
  if(!level utility::flag("ar_active") || !level.var_aa68f0927495c6f6.var_af25b3c79b1063ba) {
    return false;
  }

  var_30ce8804a393293f = function_fbb7d4c98261e273(zone_name);
  var_e50080547879e440 = namespace_132acff499720d13::function_7ef58899cffe2533(level.var_aa68f0927495c6f6.var_af25b3c79b1063ba);

  if(var_30ce8804a393293f && arraycontains(var_e50080547879e440, var_30ce8804a393293f)) {
    return true;
  }

  return false;
}

function private function_76950327dedc71a2() {
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.players) {
      zone = player zone_manager::get_current_zone();
      var_c6f009a0bd81d68d = function_daf6a34790090dfa(player, level.var_5393d0ee668cd203.var_110f8886053692a9, zone.script_zone_name);

      if(var_c6f009a0bd81d68d && !player.var_6f98ca792876bfa5) {
        player function_a2a66d232a119aa7(zone.script_zone_name);
        continue;
      }

      if(!var_c6f009a0bd81d68d && player.var_6f98ca792876bfa5) {
        player function_d824e1781fea47b8();
      }
    }

    wait 0.5;
  }
}

function private function_303d28f6d20b3329(zone_name) {
  level endon(#"game_ended");
  level endon("sh_" + zone_name + "_end");
  level endon("sh_" + zone_name + "_fissure_end");

  while(true) {
    foreach(player in level.players) {
      zone = player zone_manager::get_current_zone();
      var_6a1d3ff72a5518a1 = issubstr(zone.script_zone_name, zone_name);

      if(var_6a1d3ff72a5518a1 && !player.var_f55d3825cd68fedd) {
        player.var_f55d3825cd68fedd = zone_name;
        player function_86a814df0be96c3b();
        continue;
      }

      if(!var_6a1d3ff72a5518a1 && player.var_f55d3825cd68fedd == zone_name) {
        player.var_f55d3825cd68fedd = undefined;
        player function_d824e1781fea47b8();
      }
    }

    wait 0.5;
  }
}

function private function_d670d08a3999a23b(zone_name) {
  foreach(player in level.players) {
    if(player.var_f55d3825cd68fedd) {
      player.var_f55d3825cd68fedd = undefined;
      player function_d824e1781fea47b8();
    }
  }
}

function private function_fbb7d4c98261e273(zone_name) {
  var_93d84a67723d6fe6 = strtok(zone_name, "_");

  if(var_93d84a67723d6fe6.size > 3) {
    var_ed0268456daaf2df = var_93d84a67723d6fe6[0] + "_" + var_93d84a67723d6fe6[1] + "_" + var_93d84a67723d6fe6[2];
    return var_ed0268456daaf2df;
  }

  return zone_name;
}

function private function_daf6a34790090dfa(player, var_64501d816aa4e5d9, var_77898ab40e53d0ae) {
  foreach(var_aa93f3353f73d48d in var_64501d816aa4e5d9) {
    if(issubstr(var_77898ab40e53d0ae, var_aa93f3353f73d48d)) {
      return true;
    }
  }

  return false;
}

function private function_7db00b2776b59c87() {
  while(level utility::flag("pause_ambient_ash")) {
    level utility::flag_waitopen("pause_ambient_ash");
    wait 30;
  }
}

function function_9618619ab04e15f1() {
  n_round = zm_utility::get_round_number();

  if(n_round >= 100) {
    return 4;
  } else if(n_round >= 50) {
    return 3.25;
  } else if(n_round >= 30) {
    return 2.5;
  }

  return 2;
}

function private function_60aff241085c1187(origin, zone_name) {
  level endon(#"game_ended");
  level endon("sh_" + zone_name + "_end");

  while(true) {
    foreach(player in level.players) {
      player thread function_e396e905ca6f16be(origin, zone_name);
      player function_1424d4f7ff5404c5(0.13, 0.1, 0.06, 27, origin, 512, 1024, 2048);
    }

    wait 27;
  }
}

function private function_e396e905ca6f16be(origin, zone_name) {
  self endon(#"death_or_disconnect");
  var_71383e7d81cf0b37 = 0.5;
  counter = 0;
  var_2e66d8edbbb7bba4 = 1048576;

  while(counter < 27) {
    var_4a106c04597a18bf = distancesquared(self.origin, origin);

    if(var_4a106c04597a18bf < var_2e66d8edbbb7bba4) {
      self playrumblelooponentity("low_highfreq");
    } else {
      self stoprumble("low_highfreq");
    }

    counter += var_71383e7d81cf0b37;
    wait var_71383e7d81cf0b37;
  }

  self stoprumble("low_highfreq");
}

function private function_afd81c852e0dbb38(zone_name) {
  level endon(#"game_ended");
  level endon("sh_" + zone_name + "_end");

  while(true) {
    self waittill(#"trigger", ent);

    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(ent) && !self.var_496fe6f4a03bd689) {
      self.var_496fe6f4a03bd689 = 1;
      thread function_e6c1d4dab51d2665(ent, zone_name);
    }
  }
}

function private function_e6c1d4dab51d2665(player, zone_name) {
  level endon(#"game_ended");
  level endon("sh_" + zone_name + "_end");
  player endon(#"death_or_disconnect");

  while(true) {
    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player) && player istouching(self)) {
      player dodamage(15, player.origin, level.var_5393d0ee668cd203.e_attacker);
      player shellshock(%"frag_grenade_mp", 4, 0);
      wait 2;
      continue;
    }

    self.var_496fe6f4a03bd689 = undefined;
    return;
  }
}

function private function_a2a66d232a119aa7(zone_name) {
  self.var_6f98ca792876bfa5 = 1;
  self.var_7663a13406e7fef1 = undefined;
  self playRumbleOnEntity("damage_heavy");
  pbgpostfxbundleend(self, %"hash_490b633fdb71bfcd");
  pbgpostfxbundlestart(self, %"hash_4c75c8d8cc1daa11");

  if(!self.var_e39ecdb6e8092826 && !self.isjuggernaut) {
    self setscriptablepartstate("hornet_ash_vfx", "on", 0);
  }

  zone_name = function_fbb7d4c98261e273(zone_name);

  if(!isDefined(self.var_d850a8005d90a474)) {
    self.var_d850a8005d90a474 = arraycontains(level.var_5393d0ee668cd203.var_222db28c0bf0a5ff, zone_name);
  }

  setglobalsoundcontext("zm_hornet_ash_storm", zone_name, undefined, self);

  if(!self.var_d850a8005d90a474) {
    musicbank_utility::function_386364349468bbb3(#"hash_28ff547165b70790");
  }

  thread function_ae8a3b2f44969511();
  thread function_98b58622894448ea();
}

function private function_86a814df0be96c3b() {
  self playRumbleOnEntity("damage_light");
  pbgpostfxbundlestart(self, %"hash_490b633fdb71bfcd");

  if(!self.var_e39ecdb6e8092826 && !self.isjuggernaut) {
    self setscriptablepartstate("hornet_ash_vfx", "tell", 0);
  }
}

function private function_d824e1781fea47b8() {
  setglobalsoundcontext("zm_hornet_ash_storm", "off", undefined, self);

  if(!self.var_d850a8005d90a474) {
    musicbank_utility::function_386364349468bbb3(#"zm_sat_hornet");
  }

  self.var_d850a8005d90a474 = undefined;
  pbgpostfxbundleend(self, %"hash_4c75c8d8cc1daa11");
  pbgpostfxbundleend(self, %"hash_490b633fdb71bfcd");

  if(!self.var_e39ecdb6e8092826 && !self.isjuggernaut) {
    self setscriptablepartstate("hornet_ash_vfx", "off", 0);
    self setscriptablepartstate("hornet_ash_vfx", "out", 0);
  }

  self notify(#"hash_9c8df18cf032988c");
  val::reset_all("in_ash");
  self.var_6f98ca792876bfa5 = undefined;
}

function private function_ae8a3b2f44969511() {
  self endon(#"hash_9c8df18cf032988c");
  self endon(#"death_or_disconnect");
  wait 4;

  while(true) {
    wait 1;

    if(!self.var_d850a8005d90a474 && !function_99ae5e3e485356ca()) {
      var_4e00ee8d01ee7fa3 = 3;

      if(zm_utility::get_round_number() < 30) {
        var_4e00ee8d01ee7fa3 = 2;
      }

      self dodamage(var_4e00ee8d01ee7fa3, self.origin, level.var_5393d0ee668cd203.e_attacker, undefined, "MOD_SUICIDE", "<explicitweaponnone>", "none", undefined, 2);
    }
  }
}

function private function_98b58622894448ea() {
  self endon(#"hash_9c8df18cf032988c");
  self endon(#"death_or_disconnect");
  var_caa01be35e965632 = randomfloatrange(2, 4);
  wait var_caa01be35e965632;

  while(true) {
    if(!self.var_89ff21882a827bae && !function_99ae5e3e485356ca() && !function_9ea6cd65be0b8bba() && !utility::ent_flag("dark_flare_active") && !self isremotecontrolling() && !self.var_e39ecdb6e8092826 && !self.isjuggernaut) {
      current_weapon = self getcurrentweapon();

      if(current_weapon && current_weapon != level.weaponnone && !self.var_3f5a99125501442b && !self.var_21705a2222b59815 && current_weapon.basename != "sat_ks_compound_mp") {
        self canceloffhands();
        self releaseoffhand();
        self stopanimscriptsceneevent();
        self stopgestureviewmodel();

        if(self isviewmodelanimplaying()) {
          self stopviewmodelanim();
        }

        self forceplaygestureviewmodel("iw9_ges_gas_cough");
        var_1594d83e711851b1 = 1;
      }

      function_aec9657d510f9486();
      thread function_460675acc183236f(1.6);
      var_67e265f0bab19113 = randomfloatrange(8, 10);
      wait var_67e265f0bab19113;

      if(var_1594d83e711851b1) {
        self stopgestureviewmodel("iw9_ges_gas_cough");
      }

      continue;
    }

    var_67e265f0bab19113 = randomfloatrange(2, 4);
    wait var_67e265f0bab19113;
  }
}

function private function_460675acc183236f(var_64344c2915be3ecc) {
  self endon(#"death_or_disconnect");
  val::set("in_ash", "sprint", 0);
  val::set("in_ash", "supersprint", 0);
  wait var_64344c2915be3ecc;
  val::reset_all("in_ash");
}

function private function_aec9657d510f9486() {
  if(level utility::flag("player_banter_playing") || player_banter::function_4e1aff6241ebea8()) {
    return;
  }

  if(overlord::function_5b9a94f0c7f2bb5b() || overlord::function_2a4336a2a72f769c()) {
    return;
  }

  var_4f05c713178aed7f = zm_vo::function_8c1a12974bd11f01("hornet_ash_take_damage");

  if(var_4f05c713178aed7f) {
    return;
  }

  if(operator::isfemale()) {
    cough_amount = game["dialogue"]["allies_female_cough"].size;
    current_cough = randomint(cough_amount);
    soundalias = game["dialogue"]["allies_female_cough"][current_cough];
  } else {
    cough_amount = game["dialogue"]["allies_male_cough"].size;
    current_cough = randomint(cough_amount);
    soundalias = game["dialogue"]["allies_male_cough"][current_cough];
  }

  self playsoundtoplayer("gas_player_cough", self, self);
  self playsoundtoteam(soundalias, self.team, self, self);
}

function private function_99ae5e3e485356ca() {
  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide") && self issprintsliding()) {
    return true;
  }

  return false;
}

function private function_9ea6cd65be0b8bba() {
  return self.var_44c8fd4fb28eb652;
}

function private function_621714c6ec29e60d() {
  return zm_quest::function_9b18c35fba5c3d31();
}

function private function_23209fdefd8f349f() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_sat_hornet_weather_create_script_completed");
  var_c5c3e3916a3a20ca = utility::getStructArray("cb_waypoint");
  var_1aa58ef0445ed42a = [];

  foreach(waypoint in var_c5c3e3916a3a20ca) {
    if(waypoint.target && !var_1aa58ef0445ed42a[waypoint.target]) {
      var_1aa58ef0445ed42a[waypoint.target] = [waypoint];
      continue;
    }

    if(var_1aa58ef0445ed42a[waypoint.target]) {
      var_1aa58ef0445ed42a[waypoint.target][var_1aa58ef0445ed42a[waypoint.target].size] = waypoint;
    }
  }

  all_zones = getarraykeys(var_1aa58ef0445ed42a);

  foreach(zone in all_zones) {
    var_e82bee2dc78e8125 = [0, 0, 0, 0, 0, 0, 0, 0];

    foreach(waypoint in var_1aa58ef0445ed42a[zone]) {
      var_70314bd7a62bf2b9 = waypoint.script_noteworthy;
      var_e82bee2dc78e8125[int(var_70314bd7a62bf2b9) - 1] = waypoint;
    }

    var_1aa58ef0445ed42a[zone] = var_e82bee2dc78e8125;
  }

  level.var_5393d0ee668cd203.var_1aa58ef0445ed42a = var_1aa58ef0445ed42a;
}

function function_17c9d94eccb26376(zone_name) {
  level endon("sh_" + zone_name + "_end");
  var_dff4fec8fafee8cb = undefined;
  var_6568991131b921b1 = undefined;
  var_6252ffb3087b31df = undefined;

  foreach(waypoint in level.var_5393d0ee668cd203.var_1aa58ef0445ed42a[zone_name]) {
    var_6252ffb3087b31df = waypoint;
    function_dcf9fc1783273029(waypoint);
    var_6568991131b921b1 = function_1d1b5d39f825c4e3(waypoint.origin, 32, 64);
    var_6252ffb3087b31df = undefined;
    function_cfb7404f232d93dc(waypoint);

    if(var_6568991131b921b1) {
      var_6568991131b921b1 playsoundtoplayer("evt_success_stinger", var_6568991131b921b1);
    }

    var_dff4fec8fafee8cb = level.var_5393d0ee668cd203.var_1aa58ef0445ed42a[zone_name][level.var_5393d0ee668cd203.var_1aa58ef0445ed42a[zone_name].size - 2];
  }

  level thread function_3a227e5690673573(zone_name, var_dff4fec8fafee8cb, var_6568991131b921b1);
}

function private function_dcf9fc1783273029(s_waypoint) {
  s_waypoint.sbl = spawnscriptable(%"hash_763aae4ac2105177", s_waypoint.origin);
}

function private function_cfb7404f232d93dc(s_waypoint) {
  s_waypoint.sbl freescriptable();
  s_waypoint.sbl = undefined;
}

function function_1d1b5d39f825c4e3(origin, radius, height = undefined) {
  level endon(#"game_ended");
  var_3b6722972c36b0b4 = spawn("noent_volume_trigger_rotatable_radius", origin, 0, radius, height);

  while(true) {
    var_3b6722972c36b0b4 waittill(#"trigger", ent);

    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(ent) && ent function_a153d005cc1fc4bc()) {
      var_3b6722972c36b0b4 delete();
      return ent;
    }
  }
}

function function_a153d005cc1fc4bc() {
  var_8df8a9a80fce4a3 = namespace_3b8461e49e1c492b::function_498c1e052b23b090("near_skr");
  return var_8df8a9a80fce4a3 > 0;
}

function private function_3a227e5690673573(zone_name, var_33622892d16ccc6d, player) {
  function_502a6d0994562459(zone_name);
  var_ae539027274feaf9 = spawnscriptable(%"zm_sat_hornet_oth_trail", var_33622892d16ccc6d.origin, var_33622892d16ccc6d.angles);
  var_ae539027274feaf9 setscriptablepartstate("visual", "tian");
  var_ae539027274feaf9 utility::delaycall(5, &freescriptable);
  player playsoundtoplayer("evt_ee_complete_success_stinger", player);
  wait 2.5;
  namespace_f286a3f58e7dcb12::function_9af3e00cc4771e5(player);
  level notify("sh_" + zone_name + "_cl");
}

function private function_bec4471aa87cccfa(sparams) {
  level endon(#"game_ended");
  level endon(#"exfil_failed");
  level utility::flag_set("pause_ambient_ash");
  level utility::flag_wait("exfil_active");
  var_2c35e1f3da109a5e = level.var_d59cf14644e9665e.var_2c35e1f3da109a5e;

  while(!var_2c35e1f3da109a5e) {
    var_2c35e1f3da109a5e = level.var_d59cf14644e9665e.var_2c35e1f3da109a5e;
    wait 0.25;
  }

  if(!var_2c35e1f3da109a5e.size) {
    return;
  }

  var_c48e22b7bbfb6ac7 = [];

  foreach(var_b56fad0e72116e21 in var_2c35e1f3da109a5e) {
    var_b56fad0e72116e21 = function_fbb7d4c98261e273(var_b56fad0e72116e21);

    if(!arraycontains(level.var_5393d0ee668cd203.var_110f8886053692a9, var_b56fad0e72116e21)) {
      continue;
    }

    if(level.var_5393d0ee668cd203.var_261a5841db6c1515 == var_b56fad0e72116e21) {
      function_502a6d0994562459(var_b56fad0e72116e21);
      level.var_5393d0ee668cd203.var_261a5841db6c1515 = undefined;
      continue;
    }

    function_502a6d0994562459(var_b56fad0e72116e21);
    var_c48e22b7bbfb6ac7[var_c48e22b7bbfb6ac7.size] = var_b56fad0e72116e21;
  }

  level thread function_8ff3011620f1a902(var_c48e22b7bbfb6ac7);
}

function private function_8ff3011620f1a902(var_c48e22b7bbfb6ac7) {
  level endon(#"game_ended");
  level utility::flag_waitopen("exfil_active");
  level utility::flag_clear("pause_ambient_ash");

  foreach(zone_name in var_c48e22b7bbfb6ac7) {
    if(function_ef793db5a9ca214d(zone_name)) {
      function_6f9a9c8f4f91f3a4(zone_name);
    }
  }
}

function private function_ef793db5a9ca214d(zone_name) {
  if(!level.var_aa68f0927495c6f6 || !level.var_aa68f0927495c6f6.var_35233896c682d3ea) {
    return false;
  }

  foreach(var_e917a56fdbc933d8 in level.var_aa68f0927495c6f6.var_35233896c682d3ea) {
    var_717cd3d37211f99c = function_7ef58899cffe2533(var_e917a56fdbc933d8);

    foreach(var_106097f06989cea7 in var_717cd3d37211f99c) {
      if(function_fbb7d4c98261e273(var_106097f06989cea7) == zone_name) {
        return true;
      }
    }
  }

  return false;
}

function private function_7ef58899cffe2533(var_e917a56fdbc933d8) {
  switch (var_e917a56fdbc933d8) {
    case #"hash_4a3f2b24bb25e893":
      return ["zone_west_bailey", "zone_broken_turrets"];
    case #"hash_4a3f2c24bb25ea26":
      return ["zone_lava_tubes", "zone_third_bailey"];
    case #"hash_4a3f2d24bb25ebb9":
      return ["zone_lava_garden", "zone_second_bailey"];
    case #"hash_4a3f2e24bb25ed4c":
      return ["zone_main_bailey", "zone_main_keep"];
    default:
      return [];
  }
}

function private function_3eb6284f0040cc23(zone) {
  var_30ce8804a393293f = function_fbb7d4c98261e273(zone);

  if(var_30ce8804a393293f && arraycontains(level.var_5393d0ee668cd203.var_9ce4eb0e965d3383, var_30ce8804a393293f)) {
    return true;
  }

  return false;
}

function private function_e0ee2ac72585867c(zone_name) {
  switch (zone_name) {
    case #"hash_4650e8a67fbfcb73":
      return "we_vfx_ash_2ndbailey";
    case #"hash_a77d2285bb702858":
      return "we_vfx_ash_3rdbailey";
    case #"hash_903a5c034eb5e6b9":
      return "we_vfx_ash_brokenturrets";
    case #"hash_97ed6ef0fe9821f3":
      return "we_vfx_ash_castle";
    case #"hash_cb60019c2ae8e5e":
      return "we_vfx_ash_lavagarden";
    case #"hash_c28edce4e7606f36":
      return "we_vfx_ash_lavatubes";
    case #"hash_e8f6d9298dd0504c":
      return "we_vfx_ash_mainbailey";
    case #"hash_d5e7630614fde63a":
      return "we_vfx_ash_westbailey";
    default:
      return;
  }
}

function private function_b7abeb217c303763(zone_name, var_c31641ff8c12a51c) {
  level endon("sh_" + zone_name + "_end");

  if(!isDefined(level.var_5393d0ee668cd203.var_8df87ec7768fe92[zone_name])) {
    level.var_5393d0ee668cd203.var_8df87ec7768fe92[zone_name] = [];
  }

  foreach(i, sbl in var_c31641ff8c12a51c) {
    var_3017d07087bdb6c1 = level.var_a74764204d9643c;
    level.var_a74764204d9643c = undefined;
    obj_name = "fsr_obj_" + zone_name + "_" + i;
    objid = zm_quest::function_b98d4144845ffc13(obj_name, 0, "sat_ui_icon_zm_fissure", undefined, "active", sbl.origin, 0, &"ZM_SAT_HORNET/FSR_PG", undefined, 0, 0);

    if(isDefined(objid)) {
      level.var_5393d0ee668cd203.var_8df87ec7768fe92[zone_name][level.var_5393d0ee668cd203.var_8df87ec7768fe92[zone_name].size] = objid;
      level thread function_7c1046f794c56dac(objid, zone_name);
    }

    level.var_a74764204d9643c = var_3017d07087bdb6c1;
  }
}

function private function_7c1046f794c56dac(objid, zone_name) {
  level endon("sh_" + zone_name + "_end");
  function_6d950100aec1d712(objid, 1);
  objective_settint(objid, 255, 0, 0);

  while(true) {
    function_caa27562d30d9b57(objid, 1, 0, 0.5);
    function_caa27562d30d9b57(objid, 0, 1, 0.5);
    wait 0.5;
  }
}

function private function_caa27562d30d9b57(objid, var_cab6a12db0116c48, target_alpha, duration_seconds) {
  if(duration_seconds <= 0) {
    function_6d950100aec1d712(objid, target_alpha);
    return;
  }

  step = (target_alpha - var_cab6a12db0116c48) / duration_seconds * level.framedurationseconds;
  alpha = var_cab6a12db0116c48;

  while(alpha != target_alpha) {
    alpha = clamp(alpha + step, 0, 1);
    function_6d950100aec1d712(objid, alpha);
    waitframe();
  }
}

function private function_57be775aa3215a0f(zone_name) {
  if(!isDefined(level.var_5393d0ee668cd203.var_8df87ec7768fe92[zone_name])) {
    return;
  }

  foreach(objid in level.var_5393d0ee668cd203.var_8df87ec7768fe92[zone_name]) {
    zm_quest::function_935902a323ff8f4a(objid);
  }

  level.var_5393d0ee668cd203.var_8df87ec7768fe92[zone_name] = undefined;
}

function private function_8f6f8570fbd3c2ab() {
  devgui::function_9082edeb5db93280("<dev string:x8b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa2>", "<dev string:xb8>", &function_190934715d760449, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc1>", "<dev string:xd5>", &function_fe508e36994d4d58, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xdc>", "<dev string:xec>", &function_4e4e0e2bd90b8843, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_190934715d760449() {
  player = level.players[0];
  zone = player zone_manager::get_current_zone();
  zone_name = function_fbb7d4c98261e273(zone.script_zone_name);
  level thread function_6f9a9c8f4f91f3a4(zone_name);
}

function private function_fe508e36994d4d58() {
  player = level.players[0];
  zone = player zone_manager::get_current_zone();
  zone_name = function_fbb7d4c98261e273(zone.script_zone_name);
  function_502a6d0994562459(zone_name);
}

function private function_4e4e0e2bd90b8843() {
  var_c507babffa8153f6 = getentitylessscriptablearray("<dev string:xf3>", "<dev string:xfb>");

  if(!isDefined(level.var_5393d0ee668cd203.var_2cf6eb896c5ca51a)) {
    level.var_5393d0ee668cd203.var_2cf6eb896c5ca51a = 1;
  }

  foreach(Fissure in var_c507babffa8153f6) {
    if(level.var_5393d0ee668cd203.var_2cf6eb896c5ca51a) {
      Fissure setscriptablepartstate("<dev string:x10d>", "<dev string:x110>");
      Fissure setscriptablepartstate("<dev string:x117>", "<dev string:x110>");
      continue;
    }

    Fissure setscriptablepartstate("<dev string:x10d>", "<dev string:x11c>");
    Fissure setscriptablepartstate("<dev string:x117>", "<dev string:x11c>");
  }
}

# /