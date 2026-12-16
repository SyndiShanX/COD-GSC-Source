/******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_radiation_cloud.gsc
******************************************************************************/

#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_87f0903b1036fcc3;

function main() {
  level thread function_60570506f8e884d6();
}

function function_60570506f8e884d6() {
  function_276924e4b549bad3();
  level callback::add("special_round_start", &function_520e1d4de5728993);
  level callback::add("special_round_end", &function_92220a041c08b6e0);
}

function function_276924e4b549bad3() {
  if(!isDefined(level.var_1c4d7269e9865747)) {
    level.var_1c4d7269e9865747 = {};
  }

  level.var_1c4d7269e9865747.config = getscriptbundle("mantisradiationcloud:zm_sat_mantis_radiation_cloud") ?? {
    #var_cbfbe7513bd633f4: 6, #var_1fc8d27d8ef50e53: 16, #var_ad8b0c7c19aaaf41: 16, #radius: 64, #damageinterval: 0.45, #var_9389ec1b95df92c: 14, #var_9389fc1b95dfb5f: 12, #var_938a0c1b95dfd92: 10, #var_f72fcbee7b1cf0ad: 4, #var_f72fcaee7b1cee7a: 2, #var_f72fc9ee7b1cec47: 0
  };
  var_5ea32d68cbe03d3d = utility::getStructArray("radiation_cloud_spot1", "targetname");
  var_5ea32a68cbe036a4 = utility::getStructArray("radiation_cloud_spot2", "targetname");

  if(var_5ea32d68cbe03d3d.size > 0 && var_5ea32a68cbe036a4.size > 0) {
    function_dc3c111f438c3f41(var_5ea32d68cbe03d3d);
    function_dc3c111f438c3f41(var_5ea32a68cbe036a4);
    return;
  }

  var_bc0bc842440ebfa9 = [(55075, -31301.3, -124.919), (55259.7, -30794.7, -124.176), (54589.8, -30287.2, -122.193), (54422.2, -29923, -124.267), (54838.5, -29602.6, -129.424), (55150.3, -29309.8, -127.408), (55764, -30277.2, -126.819), (56215.1, -30445.7, -116.917), (56379.1, -30882.3, -127.088), (56526.1, -30979, -128.014), (56805.4, -31329.4, -128.936), (57329.4, -31666.4, -120.639), (57271.1, -32152.4, -126.336), (56681.1, -32277.2, -127.29), (55821.4, -31273.3, -134.926), (55804.5, -30719.5, -125)];
  var_b62d5bd46c743d0a = [];

  foreach(point in var_bc0bc842440ebfa9) {
    var_b62d5bd46c743d0a[var_b62d5bd46c743d0a.size] = point + (22528, 0, 0);
  }

  var_bc0bc842440ebfa9 = arraycombine(var_bc0bc842440ebfa9, var_b62d5bd46c743d0a);
  level.var_1c4d7269e9865747.var_562483f71b33627 = var_bc0bc842440ebfa9;
}

function function_dc3c111f438c3f41(var_b019719ed237b270) {
  var_38d576ab26ee9450 = [];

  foreach(struct in var_b019719ed237b270) {
    zone_name = struct.script_noteworthy;

    if(!isDefined(var_38d576ab26ee9450[zone_name])) {
      var_38d576ab26ee9450[zone_name] = [];
    }

    var_38d576ab26ee9450[zone_name][var_38d576ab26ee9450[zone_name].size] = struct.origin;
  }

  if(!isDefined(level.var_1c4d7269e9865747.var_e132147675647baf)) {
    level.var_1c4d7269e9865747.var_e132147675647baf = [];
  }

  level.var_1c4d7269e9865747.var_e132147675647baf[level.var_1c4d7269e9865747.var_e132147675647baf.size] = var_38d576ab26ee9450;
}

function function_520e1d4de5728993(params) {
  function_e8bf00fb6bc347b1();

  if(!getdvarint(@ "hash_bdad9526d87eb158", 0)) {
    level thread function_a6c7368673e53767();
  }
}

function function_92220a041c08b6e0(params) {
  level notify(#"hash_15b37960176646dd");
  function_e8bf00fb6bc347b1();
}

function function_e8bf00fb6bc347b1() {
  foreach(player in level.players) {
    if(player.var_cbcff40af44c5cac) {
      pbgpostfxbundleend(player, level.var_1c4d7269e9865747.config.var_dc543a8344b43db2);
      player.var_cbcff40af44c5cac = undefined;
    }

    player.var_a6f839964f669381 = undefined;
  }

  level.var_1c4d7269e9865747.clouds = [];
}

function function_a6c7368673e53767() {
  config = level.var_1c4d7269e9865747.config;
  var_bc0bc842440ebfa9 = [];

  if(level.var_1c4d7269e9865747.var_e132147675647baf && level.var_1c4d7269e9865747.var_e132147675647baf.size > 0) {
    foreach(var_ed230d63f7b6e37 in level.var_1c4d7269e9865747.var_e132147675647baf) {
      var_cdd017920bdcd421 = [];

      foreach(origins in var_ed230d63f7b6e37) {
        var_7502d53fb32fa3a9 = 0;
        var_2f55df27272f0d95 = arraycopy(origins);
        function_cdc669dbc8ea2101(var_2f55df27272f0d95);

        while(var_7502d53fb32fa3a9 < config.var_cbfbe7513bd633f4 && var_2f55df27272f0d95.size > 0) {
          random_index = randomintrange(0, var_2f55df27272f0d95.size);
          var_cdd017920bdcd421[var_cdd017920bdcd421.size] = var_2f55df27272f0d95[random_index];
          var_2f55df27272f0d95[random_index] = undefined;

          if(isint(random_index)) {
            function_cdc669dbc8ea2101(var_2f55df27272f0d95);
          }

          var_7502d53fb32fa3a9++;
        }
      }

      var_44856e6cdd540d02 = randomintrange(config.var_1fc8d27d8ef50e53, config.var_ad8b0c7c19aaaf41 + 1);

      while(var_cdd017920bdcd421.size > var_44856e6cdd540d02) {
        index = randomint(var_cdd017920bdcd421.size);
        var_cdd017920bdcd421[index] = undefined;

        if(isint(index)) {
          function_cdc669dbc8ea2101(var_cdd017920bdcd421);
        }
      }

      var_bc0bc842440ebfa9 = arraycombine(var_bc0bc842440ebfa9, var_cdd017920bdcd421);
    }
  } else {
    var_bc0bc842440ebfa9 = level.var_1c4d7269e9865747.var_562483f71b33627;
  }

  foreach(origin in var_bc0bc842440ebfa9) {
    spawn_point = utility::drop_to_ground(origin, 200);

    if(!isDefined(spawn_point)) {
      continue;
    }

    cloud = spawn("script_model", spawn_point);
    cloud setModel("tag_origin");
    cloud.scriptable = spawnscriptable(level.var_1c4d7269e9865747.config.var_3f0fdbb8bd1b51b1, spawn_point);
    cloud.scriptable scriptablesetparententity(cloud);
    cloud.scriptable setscriptablepartstate("base", "spawn");
    cloud thread function_c354222be3fe843b();

    if(!isDefined(level.var_1c4d7269e9865747.clouds)) {
      level.var_1c4d7269e9865747.clouds = [];
    }

    level.var_1c4d7269e9865747.clouds[level.var_1c4d7269e9865747.clouds.size] = cloud;
  }

  foreach(cloud in level.var_1c4d7269e9865747.clouds) {
    cloud.trigger = spawn("trigger_radius", cloud.origin, 0, config.radius, config.radius);
    cloud.trigger thread function_4e1401ab91a4ad62(config);
  }
}

function function_4e1401ab91a4ad62(config) {
  level endon(#"game_ended");
  level endon(#"hash_15b37960176646dd");

  while(true) {
    self waittill(#"trigger", player);

    if(isPlayer(player)) {
      player thread function_f8c65ace4e8a909(config, self);
    }
  }
}

function function_f8c65ace4e8a909(config, trigger) {
  level endon(#"game_ended");
  level endon(#"hash_15b37960176646dd");
  self endon(#"death_or_disconnect");
  player = self;

  if(player.var_a6f839964f669381) {
    return;
  }

  player.var_a6f839964f669381 = 1;
  var_8e9ea79d2de85116 = 4;
  var_4a899f0b43c1a0ce = gettime();

  while(isDefined(trigger) && player istouching(trigger)) {
    elapsed = (gettime() - var_4a899f0b43c1a0ce) / 1000;
    var_786baafee0050f49 = 0;

    if(elapsed >= config.var_f72fcbee7b1cf0ad) {
      var_786baafee0050f49 = config.var_9389ec1b95df92c;
    } else if(elapsed >= config.var_f72fcaee7b1cee7a) {
      var_786baafee0050f49 = config.var_9389fc1b95dfb5f;
    } else if(elapsed >= config.var_f72fc9ee7b1cec47) {
      var_786baafee0050f49 = config.var_938a0c1b95dfd92;
    }

    if(var_786baafee0050f49 > 0 && !player::isinlaststand(player)) {
      if(!player.var_cbcff40af44c5cac) {
        pbgpostfxbundlestart(player, level.var_1c4d7269e9865747.config.var_dc543a8344b43db2);
        player.var_cbcff40af44c5cac = 1;
      }

      var_8e9ea79d2de85116++;

      if(var_8e9ea79d2de85116 >= 4) {
        var_8e9ea79d2de85116 = 0;
        player playSound(#"hash_ad71d645a56af75a");
      }

      player dodamage(var_786baafee0050f49, player.origin, player);
    }

    wait config.damageinterval;
  }

  if(player.var_cbcff40af44c5cac) {
    pbgpostfxbundleend(player, level.var_1c4d7269e9865747.config.var_dc543a8344b43db2);
    player.var_cbcff40af44c5cac = undefined;
  }

  player.var_a6f839964f669381 = undefined;
}

function function_c354222be3fe843b() {
  level endon(#"game_ended");
  level waittill(#"hash_15b37960176646dd");
  self.scriptable setscriptablepartstate("base", "remove");
  wait 3;
  self.scriptable freescriptable();
  self.trigger delete();
  self delete();
}