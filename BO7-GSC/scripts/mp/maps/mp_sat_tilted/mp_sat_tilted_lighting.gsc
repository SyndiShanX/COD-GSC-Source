/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_tilted\mp_sat_tilted_lighting.gsc
********************************************************************/

#using scripts\common\lighting;
#using scripts\common\utility;

#namespace mp_sat_tilted_lighting;

function main() {
  level.var_bf57e97b7b97342e = ["we_bootup_sequence_floor_lights_01", "we_bootup_sequence_arc_lights_01", "we_bootup_sequence_floor_lights_02", "we_bootup_sequence_arc_lights_02", "we_bootup_sequence_floor_lights_03", "we_bootup_sequence_floor_lights_04", "we_bootup_sequence_floor_lights_red"];
  level.var_ef5669bc916c8697 = getEntArray("light", #code_classname);

  foreach(light in level.var_ef5669bc916c8697) {
    light.var_f1f3f9d81ee550fe = light getlightintensity();

    if(light.var_f1f3f9d81ee550fe == 0) {
      light.var_f1f3f9d81ee550fe = 1;
    }

    light.var_198da0e3ae64c3b4 = light.script_clear_intensity ?? 1;
    light.var_395f854ee68164ae = light.script_intensity ?? 2;
    light.var_395f844ee681627b = light.script_intensity2 ?? 3;
    light.var_6d850159b33e7ca6 = light.script_intensity2 ?? 5;
  }

  function_5eb662be4b1962c5();
  level thread function_e4c01cac3cf74f8();
  level thread function_a53511836057a7c6();
  level.var_98b60b10461d5e5d = getEntArray("light_nuke_top", #targetname);
  level.var_ce0bdb645d71f477 = getEntArray("light_nuke_middle", #targetname);
  level.var_6bf65126cd4aa555 = getEntArray("light_nuke_bottom", #targetname);
  level.var_53f86973e92e4f01 = arraycombine(level.var_98b60b10461d5e5d, level.var_ce0bdb645d71f477, level.var_6bf65126cd4aa555);
  level.var_273734706020ddf9 = getEntArray("light_archie_head", #targetname);
  level.var_147e3f1fac4824d3 = getEntArray("light_flasher_cap_red", #script_noteworthy);
  level.var_acace9c8aefc03a7 = getentitylessscriptablearray("light_flasher_cap_red", #script_noteworthy);
  level thread function_12a9a43bf2abdbe();
}

function function_eefaa8a1b597a4b3() {
  level endon(#"game_ended");
  function_8f8813a40839970a(3);
  level thread function_638ee2e57a5e3616();
  level thread function_5934a9e3f4f55417();
  level thread function_d04ba4338241c261();
  level waittill(#"hash_af8b3180d8a99f6a");
  function_8f8813a40839970a(3);
}

function private function_8f8813a40839970a(var_8f87a41867448e34) {
  level endon(#"game_ended");

  for(i = 0; i < var_8f87a41867448e34; i++) {
    for(h = 0; h < level.var_bf57e97b7b97342e.size; h++) {
      deactivateworldevent(level.var_bf57e97b7b97342e[h] + "_up", 1);
    }

    deactivateworldevent("we_bootup_sequence_bumper_lights" + "_down", 1);
    deactivateworldevent("we_bootup_sequence_nuke_signs" + "_down", 1);
    wait 0.2;

    for(h = 0; h < level.var_bf57e97b7b97342e.size; h++) {
      activateworldevent(level.var_bf57e97b7b97342e[h] + "_up", 1);
    }

    activateworldevent("we_bootup_sequence_bumper_lights" + "_down", 1);
    activateworldevent("we_bootup_sequence_nuke_signs" + "_down", 1);
    wait 0.2;
  }

  deactivateworldevent("we_bootup_sequence_nuke_signs" + "_down", 1);
}

function private function_638ee2e57a5e3616() {
  level endon(#"game_ended");

  for(h = 0; h < level.var_bf57e97b7b97342e.size; h++) {
    level thread function_baa1b6010b2c0276(level.var_bf57e97b7b97342e[h] + "_down", 0.8);
    wait 0.3;
  }

  wait 1.5;
  level notify(#"hash_521865896bef2be5");
  wait 0.5;

  for(h = level.var_bf57e97b7b97342e.size - 1; h > 0; h--) {
    level thread function_baa1b6010b2c0276(level.var_bf57e97b7b97342e[h] + "_up", 0.8);
    wait 0.3;
  }

  wait 0.8;
  level notify(#"hash_af8b3180d8a99f6a");
}

function private function_baa1b6010b2c0276(var_3d70dc98e3a9fa36, var_92808738b4b74410) {
  level endon(#"game_ended");
  activateworldevent(var_3d70dc98e3a9fa36);
  wait var_92808738b4b74410;
  deactivateworldevent(var_3d70dc98e3a9fa36);
}

function private function_5934a9e3f4f55417() {
  level endon(#"game_ended");
  deactivateworldevent("we_bootup_sequence_bumper_lights" + "_down", 1);
  wait 1.5;
  activateworldevent("we_bootup_sequence_bumper_lights" + "_down");
  wait 0.8;
  deactivateworldevent("we_bootup_sequence_bumper_lights" + "_down");
  level waittill(#"hash_521865896bef2be5");
  wait 1.5;
  activateworldevent("we_bootup_sequence_bumper_lights" + "_up");
  wait 0.8;
  deactivateworldevent("we_bootup_sequence_bumper_lights" + "_up");
}

function private function_d04ba4338241c261() {
  level endon(#"game_ended");
  deactivateworldevent("we_bootup_sequence_nuke_signs" + "_down", 1);
  wait 3;
  activateworldevent("we_bootup_sequence_nuke_signs" + "_down");
  wait 0.8;
  deactivateworldevent("we_bootup_sequence_nuke_signs" + "_down");
  level waittill(#"hash_521865896bef2be5");
  activateworldevent("we_bootup_sequence_nuke_signs" + "_up");
  wait 0.8;
  deactivateworldevent("we_bootup_sequence_nuke_signs" + "_up");
}

function function_ee8db67cf0cce54c() {
  level endon(#"game_ended");
  function_869d396414612b1c("--.");
  wait 0.5;
  function_869d396414612b1c("-");
  wait 0.5;
  function_869d396414612b1c("..-.");
  wait 0.5;
  function_869d396414612b1c("---");
  wait 0.72;
  function_869d396414612b1c("-.");
  wait 0.5;
  function_869d396414612b1c("..-");
  wait 0.5;
  function_869d396414612b1c("-.-");
  wait 0.5;
  function_869d396414612b1c(".");
}

function private function_869d396414612b1c(var_6474b8a21a016b33) {
  level endon(#"game_ended");

  for(i = 0; i < var_6474b8a21a016b33.size; i++) {
    function_f10754a921506267(level.var_acace9c8aefc03a7, level.var_acace9c8aefc03a7[i].var_395f854ee68164ae);
    function_1bf98f235681cd55(level.var_147e3f1fac4824d3, level.var_147e3f1fac4824d3[i].var_395f854ee68164ae);

    switch (var_6474b8a21a016b33[i]) {
      case #"hash_311003bc01bd2598":
        wait 0.74;
        break;
      case #"hash_311006bc01bd2a51":
        wait 0.24;
        break;
      default:
        break;
    }

    function_f10754a921506267(level.var_acace9c8aefc03a7, 1);
    function_1bf98f235681cd55(level.var_147e3f1fac4824d3, 1);
    wait 0.24;
  }
}

function private function_f10754a921506267(var_85fcf44f9e99698a, n_value) {
  foreach(var_eed63a3a98a66a39 in var_85fcf44f9e99698a) {
    if(n_value === 1) {
      var_eed63a3a98a66a39 setscriptablepartstate("base", "light_inactive");
      continue;
    }

    var_eed63a3a98a66a39 setscriptablepartstate("base", "light_active");
  }
}

function function_621ab01934993bfd() {
  level endon(#"game_ended");

  if(level.var_a1e68565e802c3cf) {
    return;
  }

  wait 7;
  function_1bf98f235681cd55(level.var_6bf65126cd4aa555, level.var_6bf65126cd4aa555[0].var_395f844ee681627b);
  wait 0.2;
  function_1bf98f235681cd55(level.var_6bf65126cd4aa555, level.var_6bf65126cd4aa555[0].var_395f854ee68164ae);
  function_1bf98f235681cd55(level.var_ce0bdb645d71f477, level.var_ce0bdb645d71f477[0].var_395f844ee681627b);
  wait 0.2;
  function_1bf98f235681cd55(level.var_6bf65126cd4aa555, level.var_6bf65126cd4aa555[0].var_395f854ee68164ae);
  function_1bf98f235681cd55(level.var_ce0bdb645d71f477, level.var_ce0bdb645d71f477[0].var_395f854ee68164ae);
  function_1bf98f235681cd55(level.var_98b60b10461d5e5d, level.var_98b60b10461d5e5d[0].var_395f854ee68164ae);
  wait 0.2;
  function_1bf98f235681cd55(level.var_6bf65126cd4aa555, 1);
  function_1bf98f235681cd55(level.var_ce0bdb645d71f477, 1);
  function_1bf98f235681cd55(level.var_98b60b10461d5e5d, 1);
  wait 0.2;
  function_1bf98f235681cd55(level.var_6bf65126cd4aa555, level.var_6bf65126cd4aa555[0].var_395f854ee68164ae);
  function_1bf98f235681cd55(level.var_ce0bdb645d71f477, level.var_ce0bdb645d71f477[0].var_395f854ee68164ae);
  function_1bf98f235681cd55(level.var_98b60b10461d5e5d, level.var_98b60b10461d5e5d[0].var_395f854ee68164ae);
  wait 0.2;
  function_1bf98f235681cd55(level.var_6bf65126cd4aa555, 1);
  function_1bf98f235681cd55(level.var_ce0bdb645d71f477, 1);
  function_1bf98f235681cd55(level.var_98b60b10461d5e5d, 1);
  wait 0.2;
  function_1bf98f235681cd55(level.var_6bf65126cd4aa555, level.var_6bf65126cd4aa555[0].var_395f854ee68164ae);
  function_1bf98f235681cd55(level.var_ce0bdb645d71f477, level.var_ce0bdb645d71f477[0].var_395f854ee68164ae);
  function_1bf98f235681cd55(level.var_98b60b10461d5e5d, level.var_98b60b10461d5e5d[0].var_395f854ee68164ae);
  wait 0.2;
  function_1bf98f235681cd55(level.var_6bf65126cd4aa555, 1);
  function_1bf98f235681cd55(level.var_ce0bdb645d71f477, 1);
  function_1bf98f235681cd55(level.var_98b60b10461d5e5d, 1);
}

function private function_1bf98f235681cd55(var_ef5669bc916c8697, n_value) {
  foreach(light in var_ef5669bc916c8697) {
    light setlightintensity(light.var_f1f3f9d81ee550fe * n_value);
  }
}

function function_c83267584553ecc(var_94df53508b7a5a75) {
  if(var_94df53508b7a5a75) {
    level.var_a1e68565e802c3cf = 1;

    foreach(var_1e84fddec1775872 in level.var_6bf65126cd4aa555) {
      var_1e84fddec1775872 thread lighting::function_a6b7ccf4c5f2d94a(0.5, var_1e84fddec1775872.var_f1f3f9d81ee550fe * var_1e84fddec1775872.var_395f854ee68164ae);
    }

    foreach(var_9cd45cf2f81a4250 in level.var_ce0bdb645d71f477) {
      var_9cd45cf2f81a4250 thread lighting::function_a6b7ccf4c5f2d94a(0.5, var_9cd45cf2f81a4250.var_f1f3f9d81ee550fe * var_9cd45cf2f81a4250.var_395f854ee68164ae);
    }

    foreach(var_6796df1271185ae6 in level.var_98b60b10461d5e5d) {
      var_6796df1271185ae6 thread lighting::function_a6b7ccf4c5f2d94a(0.5, var_6796df1271185ae6.var_f1f3f9d81ee550fe * var_6796df1271185ae6.var_395f854ee68164ae);
    }

    return;
  }

  level.var_a1e68565e802c3cf = 0;

  foreach(var_1e84fddec1775872 in level.var_6bf65126cd4aa555) {
    var_1e84fddec1775872 thread lighting::function_a6b7ccf4c5f2d94a(0.4, 0);
  }

  foreach(var_6796df1271185ae6 in level.var_98b60b10461d5e5d) {
    var_6796df1271185ae6 thread lighting::function_a6b7ccf4c5f2d94a(0.4, 0);
  }
}

function private function_12a9a43bf2abdbe() {
  var_a96c4703d4ba5084 = getEntArray("light_track_triangle_dir", #targetname);
  var_72f5d035cd40419 = getEntArray("light_track_triangle_src", #targetname);
  level.var_a96c4703d4ba5084 = sortbydistance(var_a96c4703d4ba5084, (-1024, 0, 0));
  level.var_72f5d035cd40419 = sortbydistance(var_72f5d035cd40419, (-1024, 0, 0));
}

function private function_163a3c3d2b99c13b() {
  level endon(#"game_ended");

  for(i = 0; i < level.var_a96c4703d4ba5084.size; i++) {
    light = level.var_a96c4703d4ba5084[i];
    var_330ce41c77078610 = level.var_72f5d035cd40419[i];
    light setlightintensity(light.var_f1f3f9d81ee550fe * light.var_395f854ee68164ae);
    var_330ce41c77078610 setlightintensity(var_330ce41c77078610.var_f1f3f9d81ee550fe * var_330ce41c77078610.var_395f854ee68164ae);
    wait 0.18;
    light setlightintensity(light.var_f1f3f9d81ee550fe);
    var_330ce41c77078610 setlightintensity(var_330ce41c77078610.var_f1f3f9d81ee550fe);
  }
}

function function_906efdae673be431() {
  level endon(#"game_ended");

  for(i = 0; i < 6; i++) {
    level thread function_163a3c3d2b99c13b();
    wait 1;
  }
}

function private function_e4c01cac3cf74f8() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_5038d4bb7a0c52e1 = getnoentvolumearray("trigger_lgt_increase_intensity", #script_noteworthy);

  foreach(var_72d7b0ac5704580d in var_5038d4bb7a0c52e1) {
    var_9afbfe36eb5b2452 = getentitylessscriptablearray(var_72d7b0ac5704580d.targetname, #target)[0];
    var_72d7b0ac5704580d.var_9afbfe36eb5b2452 = var_9afbfe36eb5b2452;
    var_a417530be4519022 = getEntArray(var_72d7b0ac5704580d.target, #targetname);

    if(isDefined(var_a417530be4519022) && var_a417530be4519022.size > 0) {
      var_72d7b0ac5704580d.var_a417530be4519022 = var_a417530be4519022;
      var_72d7b0ac5704580d thread function_447e3b775ac01c1();
    }
  }
}

function private function_447e3b775ac01c1() {
  level endon(#"game_ended");
  var_810fd43c9089dd00 = 0;

  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent) && !var_810fd43c9089dd00) {
      var_810fd43c9089dd00 = 1;

      foreach(var_e086a4d5d62b1ccd in self.var_a417530be4519022) {
        var_e086a4d5d62b1ccd setlightintensity(var_e086a4d5d62b1ccd.var_f1f3f9d81ee550fe * var_e086a4d5d62b1ccd.var_6d850159b33e7ca6);
      }

      if(isDefined(self.var_9afbfe36eb5b2452)) {
        self.var_9afbfe36eb5b2452 setscriptablepartstate("light_anim", "light_occupied");
      }

      while(var_810fd43c9089dd00) {
        var_d533005d2a3ed1b2 = 0;

        foreach(e_player in level.players) {
          if(isalive(e_player) && e_player istouching(self)) {
            var_d533005d2a3ed1b2 = 1;
            break;
          }
        }

        var_810fd43c9089dd00 = var_d533005d2a3ed1b2;
        wait 0.1;
      }

      foreach(var_e086a4d5d62b1ccd in self.var_a417530be4519022) {
        var_e086a4d5d62b1ccd setlightintensity(var_e086a4d5d62b1ccd.var_f1f3f9d81ee550fe);
      }

      if(isDefined(self.var_9afbfe36eb5b2452)) {
        self.var_9afbfe36eb5b2452 setscriptablepartstate("light_anim", "idle");
      }
    }
  }
}

function private function_5eb662be4b1962c5() {
  a_triggers = getEntArray("launcher", #targetname);

  foreach(trigger in a_triggers) {
    var_a417530be4519022 = getEntArray(trigger.script_fxid, #targetname);

    if(isDefined(var_a417530be4519022) && var_a417530be4519022.size > 0) {
      trigger.var_a417530be4519022 = var_a417530be4519022;
      trigger thread function_1c8c3210b26b4ae0();
    }
  }
}

function private function_1c8c3210b26b4ae0() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"hash_5f7a6d6c5da68aad");

    foreach(var_e086a4d5d62b1ccd in self.var_a417530be4519022) {
      var_e086a4d5d62b1ccd notify(#"hash_8bab1f7794f54e87");
      var_e086a4d5d62b1ccd notify(#"hash_d04ebaa9a4e368fd");
      var_e086a4d5d62b1ccd thread function_e2987ad374776536();
    }
  }
}

function private function_e2987ad374776536() {
  level endon(#"game_ended");
  self endon(#"hash_8bab1f7794f54e87");
  self setlightintensity(self.var_f1f3f9d81ee550fe * self.var_395f854ee68164ae);
  wait 0.1;
  self setlightintensity(self.var_f1f3f9d81ee550fe * self.var_198da0e3ae64c3b4);
  wait 0.08;
  self setlightintensity(self.var_f1f3f9d81ee550fe * self.var_395f854ee68164ae);
  wait 0.1;
  self setlightintensity(self.var_f1f3f9d81ee550fe * self.var_198da0e3ae64c3b4);
  wait 0.08;
  self setlightintensity(self.var_f1f3f9d81ee550fe * self.var_395f854ee68164ae);
  wait 0.1;
  self setlightintensity(self.var_f1f3f9d81ee550fe * self.var_198da0e3ae64c3b4);
  wait 0.08;
  lighting::function_a6b7ccf4c5f2d94a(0.7, self.var_f1f3f9d81ee550fe * self.var_395f844ee681627b);
  wait 0.2;
  lighting::function_a6b7ccf4c5f2d94a(0.7, self.var_f1f3f9d81ee550fe);
}

function function_170f9e1418db25f5(params) {
  level thread function_ae9dbcfa2fa9492d(int(params[0]));
}

function function_ae9dbcfa2fa9492d(var_765ac23d62873722) {
  level endon(#"game_ended");
  level notify(#"hash_678cf06d93b2a431");
  level endon(#"hash_678cf06d93b2a431");
  var_c67653c479848c73 = self.var_273734706020ddf9[0];
  i = 0;

  while(i < var_765ac23d62873722) {
    var_c67653c479848c73 thread lighting::function_a6b7ccf4c5f2d94a(0.2, var_c67653c479848c73.var_f1f3f9d81ee550fe * var_c67653c479848c73.var_395f854ee68164ae);
    wait 0.2;
    var_c67653c479848c73 thread lighting::function_a6b7ccf4c5f2d94a(0.1, var_c67653c479848c73.var_f1f3f9d81ee550fe);
    wait 0.1;
    i += 0.3;
  }
}

function private function_a53511836057a7c6() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  level.var_4feedd37b9a96e8 = [getentitylessscriptablearray("doomsday_1", #targetname)[0], getentitylessscriptablearray("doomsday_2", #targetname)[0], getentitylessscriptablearray("doomsday_3", #targetname)[0]];
}

function function_eda7d6b7f7f9b838() {
  level endon(#"game_ended");
  wait 3.5;

  for(i = level.var_4feedd37b9a96e8.size - 1; i >= 0; i--) {
    level.var_4feedd37b9a96e8[i] setscriptablepartstate("base", "toggle");
    wait 1;
  }

  wait 0.2;

  foreach(var_30303b97b375ab03 in level.var_4feedd37b9a96e8) {
    var_30303b97b375ab03 setscriptablepartstate("base", "base");
  }
}