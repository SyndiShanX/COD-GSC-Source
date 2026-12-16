/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7390fc30ef0c4bdc.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_380ce71bf263d28b;
#using script_46a67238111daff0;
#using script_4bf17c7c52d3ed18;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_fc6a66b92e03bbb8;

function init() {
  level.ztron.weather = spawnStruct();
  level.ztron.weather.var_2dee7dd5d8a924a5 = undefined;
  var_13cea6d3d032946 = getscriptbundle(%"hash_7acd4e32c073cce");
  level.ztron.weather.enabled = var_13cea6d3d032946.var_f0607bd0a95e7f35;

  if(level.ztron.weather.enabled) {
    level.ztron.weather.var_a6a02e850d86a8e0 = [];

    foreach(index, config in var_13cea6d3d032946.var_dad545d56c6d105d) {
      config.index = index;
      level.ztron.weather.var_a6a02e850d86a8e0[config.arenaname] = config;
    }

    level.ztron.weather.var_aa0cce5602cde086 = [];

    foreach(config in var_13cea6d3d032946.var_36cde0699d460e4f) {
      level.ztron.weather.var_aa0cce5602cde086[config.type] = config;
      utility::add_fx("ztron_weather_" + config.type, config.scenefx);
    }

    function_5c9db23f864db0();
  }

  level.ztron.var_d2cdda04885d49d2 = 0;
}

function main() {
  self notify(#"hash_a4daf3f299790ff6");
  self endon(#"hash_a4daf3f299790ff6");
  level endon(#"ztron_game_is_over");
  function_118f675e6049a8e0();
  function_65f469a70e3d9a68();
}

function function_118f675e6049a8e0() {
  profilestart();
  level.ztron.var_fa9ef452c4700db8 = [];
  function_50eedb5998facaab();
  profilestop();
}

function function_c66678f1a8379c69(arenaname, var_ee3421b52f190676, var_5ef40f1d34fcd67d, var_77acbb72c2b060e3, var_3ca3b49cd136d7b2 = 15) {
  profilestart();
  assert(isDefined(var_ee3421b52f190676), "<dev string:x24>");
  assert(var_5ef40f1d34fcd67d >= 0 && var_5ef40f1d34fcd67d <= 100, "<dev string:x3f>");

  if(!isDefined(level.ztron.weather.var_a6a02e850d86a8e0[arenaname])) {
    assertmsg("<dev string:x62>" + arenaname + "<dev string:x82>");
    profilestop();
    return;
  }

  var_9850b5edfcba7974 = spawnStruct();
  var_9850b5edfcba7974.type = var_ee3421b52f190676;
  var_9850b5edfcba7974.chance = var_5ef40f1d34fcd67d;
  var_9850b5edfcba7974.weight = 1;
  var_9850b5edfcba7974.index = level.ztron.weather.var_a6a02e850d86a8e0[arenaname].index;
  var_9850b5edfcba7974.var_3ca3b49cd136d7b2 = var_3ca3b49cd136d7b2;

  foreach(weather in level.ztron.weather.var_a6a02e850d86a8e0[arenaname].var_b7d73c550e910ff8) {
    if(weather.weather == var_ee3421b52f190676) {
      found = 1;
      var_9850b5edfcba7974.weight = weather.weatherweight;
      break;
    }
  }

  if(found) {
    level.ztron.var_fa9ef452c4700db8[level.ztron.var_fa9ef452c4700db8.size] = var_9850b5edfcba7974;

    if(isDefined(var_77acbb72c2b060e3)) {
      level thread function_5f41209984bdae7(var_77acbb72c2b060e3);
    }
  } else {
    assertmsg("<dev string:x9d>" + var_ee3421b52f190676 + "<dev string:xaf>" + arenaname);
  }

  profilestop();
}

function function_5f41209984bdae7(note) {
  level notify("kill_" + note);
  level endon("kill_" + note);

  while(true) {
    self waittill(note);
    type = function_fac71ebf61f6b039();
    namespace_9b1aa3bb57fcf203::debugmsg("Weather trigger change on note: " + note + " Weather set to type: " + (type ?? "not defined"));
  }
}

function function_fac71ebf61f6b039() {
  profilestart();

  if(level.ztron.var_fa9ef452c4700db8.size == 0) {
    profilestop();
    return undefined;
  }

  var_68f804111cf98f33 = arrayrandomize(level.ztron.var_fa9ef452c4700db8);

  foreach(weather in var_68f804111cf98f33) {
    idx = 4 - level.ztron.arena_rounds_left;
    bit = 1 << idx;

    if((weather.var_3ca3b49cd136d7b2 &bit) == 0) {
      continue;
    }

    roll = randomint(100);

    if(roll < weather.chance) {
      function_9704785874515afe(weather.type, weather.weight);
      profilestop();
      return weather.type;
    }
  }

  function_9704785874515afe("Sunny", 1);
  profilestop();
  return "Sunny";
}

function function_e43312a4fcdadc8a() {
  setomnvar("ztron_weather_dust", 0);
  setomnvar("ztron_weather_wetness", 0);
  setomnvar("ztron_weather_snow", 0);
}

function function_50eedb5998facaab() {
  function_e43312a4fcdadc8a();

  if(isDefined(level.ztron.weather.currentfx)) {
    level.ztron.weather.currentfx = namespace_b477ed59276103f8::stopfx(level.ztron.weather.currentfx);
  }
}

function function_9704785874515afe(var_ee3421b52f190676, value) {
  function_50eedb5998facaab();

  switch (var_ee3421b52f190676) {
    case #"hash_bebb517756471c2c":
      break;
    case #"hash_8c9319cf2fe96de5":
      setomnvar("ztron_weather_dust", value);
      break;
    case #"hash_15e95a0e184b2218":
      setomnvar("ztron_weather_wetness", value);
      break;
    case #"hash_e19944f87352932":
      setomnvar("ztron_weather_snow", value);
      break;
    default:
      assert(0, "<dev string:xd8>" + var_ee3421b52f190676);
      break;
  }

  var_aa0cce5602cde086 = level.ztron.weather.var_aa0cce5602cde086[var_ee3421b52f190676];

  if(isDefined(var_aa0cce5602cde086.scenefx)) {
    state = namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c();
    origin = undefined;

    if(state == 1) {
      origin = level.ztron.var_9b6f9b0f3846ad94.center.origin;

      if(var_ee3421b52f190676 == "Snow") {
        points = [];
        spots = level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09;

        foreach(spot in spots) {
          points[points.size] = spot.origin;
        }

        var_ec886a5687d95420 = level.ztron.game_laps;

        if(randomint(100) <= 1) {
          var_ec886a5687d95420 += 1;
        }

        for(i = 0; i < var_ec886a5687d95420; i++) {
          points = arrayrandomize(points);
          namespace_7d5ca6a8d30282e6::function_9509010ecd2ce68(origin, points);
        }
      }
    } else if(state == 3) {
      origin = level.ztron.var_8a9067aa4cd65369.var_5290e343e7cabade;
    } else if(state == 5) {
      origin = level.ztron.slayer.var_9b6f9b0f3846ad94.center.origin;
    }

    if(isDefined(origin)) {
      level.ztron.weather.currentfx = namespace_b477ed59276103f8::function_574a3236c59da7d8("ztron_weather_" + var_aa0cce5602cde086.type, origin);
    }
  }
}

function function_7a2117987200404f(state) {
  if(!(getdvarint(@ "hash_35f771b555f29316", 1) == 1)) {
    return;
  }

  level.ztron.var_d2cdda04885d49d2 = state;
  function_662cbbb51a33fd();
  namespace_9b1aa3bb57fcf203::debugmsg("^^^^ LightState being set to:" + level.ztron.var_d2cdda04885d49d2);
}

function function_65f469a70e3d9a68(lightstate = 0) {
  if(!(getdvarint(@ "hash_35f771b555f29316", 1) == 1)) {
    return;
  }

  level.ztron.var_d2cdda04885d49d2 = lightstate;
  function_7a2117987200404f(level.ztron.var_d2cdda04885d49d2);
}

function function_8bfe19c4541053f2() {
  if(!(getdvarint(@ "hash_35f771b555f29316", 1) == 1)) {
    return;
  }

  lightstate = level.ztron.var_d2cdda04885d49d2 + 1;

  if(lightstate > 3) {
    lightstate = 0;
  }

  return lightstate;
}

function function_26d10b2eea51d79b() {
  if(!(getdvarint(@ "hash_35f771b555f29316", 1) == 1)) {
    return;
  }

  level.ztron.var_d2cdda04885d49d2 = function_8bfe19c4541053f2();
  function_7a2117987200404f(level.ztron.var_d2cdda04885d49d2);
  return level.ztron.var_d2cdda04885d49d2;
}

function function_662cbbb51a33fd() {
  foreach(player in level.players) {
    player function_71715e0f568a17c();
  }
}

function function_71715e0f568a17c() {
  if(self.ztron.var_d2cdda04885d49d2 && self.ztron.var_d2cdda04885d49d2 != level.ztron.var_d2cdda04885d49d2) {
    function_35de8f488e8ade0a();
  }

  if(level.ztron.var_d2cdda04885d49d2 != 0) {
    self function_a565dafac620d68e(function_bcb7a022d76a0f25(level.ztron.var_d2cdda04885d49d2));
    self.ztron.var_d2cdda04885d49d2 = level.ztron.var_d2cdda04885d49d2;
  }
}

function function_35de8f488e8ade0a() {
  if(self.ztron.var_d2cdda04885d49d2) {
    self function_72cf2eee8e035013(function_bcb7a022d76a0f25(self.ztron.var_d2cdda04885d49d2));
    self.ztron.var_d2cdda04885d49d2 = undefined;
  }
}

function function_bcb7a022d76a0f25(state) {
  switch (state) {
    case 1:
      return % "hw_sat_lightstate_force_1";
    case 2:
      return % "hw_sat_lightstate_force_2";
    case 3:
      return % "hw_sat_lightstate_force_3";
    default:
      assert(0, "<dev string:xef>" + state);
      return % "";
  }
}

function function_3e55a54591eb3a41(params) {
  weather = params[0];
  var_96f8dc2714ebb55a = level.ztron.var_fa9ef452c4700db8;

  if(isDefined(var_96f8dc2714ebb55a)) {
    foreach(var_a6a02e850d86a8e0 in var_96f8dc2714ebb55a) {
      if(var_a6a02e850d86a8e0.type == weather) {
        function_9704785874515afe(weather, var_a6a02e850d86a8e0.weight);
        return;
      }
    }
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    var_f8eee19cbf24bb49 = level.ztron.weather.var_a6a02e850d86a8e0[level.ztron.var_9b6f9b0f3846ad94.name];

    if(var_f8eee19cbf24bb49) {
      foreach(var_d0d9384f5c35ca34 in var_f8eee19cbf24bb49.var_b7d73c550e910ff8) {
        if(var_d0d9384f5c35ca34.weather == weather) {
          function_9704785874515afe(weather, var_d0d9384f5c35ca34.weatherweight);
          return;
        }
      }
    }
  }

  function_9704785874515afe(weather, 1);
}

function function_5d42b7c02e78a6c1(params) {
  state = int(params[0]);
  function_7a2117987200404f(state);
}

function function_5c9db23f864db0() {
  devgui::function_9082edeb5db93280("<dev string:x105>");
  devgui::function_cd4e263c1f3018ae("<dev string:x116>", "<dev string:x11c>" + "<dev string:x116>", &function_3e55a54591eb3a41);
  devgui::function_cd4e263c1f3018ae("<dev string:x128>", "<dev string:x11c>" + "<dev string:x128>", &function_3e55a54591eb3a41);
  devgui::function_cd4e263c1f3018ae("<dev string:x12d>", "<dev string:x11c>" + "<dev string:x131>", &function_3e55a54591eb3a41);
  devgui::function_cd4e263c1f3018ae("<dev string:x139>", "<dev string:x11c>" + "<dev string:x139>", &function_3e55a54591eb3a41);
  devgui::function_77df7fe7dd273e10();

  if(getdvarint(@ "hash_35f771b555f29316", 1) == 1) {
    devgui::function_9082edeb5db93280("<dev string:x13e>");
    devgui::function_cd4e263c1f3018ae("<dev string:x14d>", "<dev string:x15b>" + 0, &function_5d42b7c02e78a6c1);
    devgui::function_cd4e263c1f3018ae("<dev string:x16a>", "<dev string:x15b>" + 1, &function_5d42b7c02e78a6c1);
    devgui::function_cd4e263c1f3018ae("<dev string:x175>", "<dev string:x15b>" + 2, &function_5d42b7c02e78a6c1);
    devgui::function_cd4e263c1f3018ae("<dev string:x180>", "<dev string:x15b>" + 3, &function_5d42b7c02e78a6c1);
    devgui::function_77df7fe7dd273e10();
  }
}

# /