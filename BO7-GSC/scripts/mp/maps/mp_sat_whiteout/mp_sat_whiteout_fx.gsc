/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_whiteout\mp_sat_whiteout_fx.gsc
******************************************************************/

#namespace mp_sat_whiteout_fx;

function main() {
  var_d45df6ca65893c35 = getnoentvolumearray("sliding_door", #script_noteworthy);

  foreach(var_8f6ed79b9d5f1e58 in var_d45df6ca65893c35) {
    if(isDefined(var_8f6ed79b9d5f1e58.script_fxid)) {
      var_8f6ed79b9d5f1e58 thread function_baaf8c7cf8ff411a(var_8f6ed79b9d5f1e58.script_fxid);
    }
  }

  var_ae92086294e1e115 = ["we_vfx_skylight01_snow_gust", "we_vfx_skylight02_snow_gust", "we_vfx_skylight03_snow_gust", "we_vfx_skylight04_snow_gust", "we_vfx_skylight05_snow_gust", "we_vfx_skylight06_snow_gust", "we_vfx_skylight07_snow_gust", "we_vfx_skylight08_snow_gust", "we_vfx_window01_snow_gust", "we_vfx_window02_snow_gust", "we_vfx_window03_snow_gust", "we_vfx_window04_snow_gust"];
  level.var_fa306b437637e4be = [];

  foreach(str_name in var_ae92086294e1e115) {
    var_9df4344bab550d5d = getglassarray(str_name)[0];

    if(isDefined(var_9df4344bab550d5d)) {
      level.var_fa306b437637e4be[str_name] = var_9df4344bab550d5d;
    }
  }

  level thread function_f48339e80ab3f2b2();
}

function function_baaf8c7cf8ff411a(var_3010e50387765f09) {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"open_start");
    activateworldevent(var_3010e50387765f09);
    self waittill(#"close_start");
    deactivateworldevent(var_3010e50387765f09, 1);
  }
}

function function_f48339e80ab3f2b2() {
  level endon(#"hash_ae78a05a1f3ffddb");

  while(level.var_fa306b437637e4be.size > 0) {
    var_58e3ef9316f62aba = level.var_fa306b437637e4be;

    foreach(var_a0608ff2bd8168ff in var_58e3ef9316f62aba) {
      if(isDefined(var_a0608ff2bd8168ff)) {
        if(isglassdestroyed(var_a0608ff2bd8168ff)) {
          str_index = function_f02c63b99c9614c9(var_58e3ef9316f62aba, var_a0608ff2bd8168ff);
          activateworldevent(str_index);
          level.var_fa306b437637e4be[str_index] = undefined;

          if(isint(str_index)) {
            function_cdc669dbc8ea2101(level.var_fa306b437637e4be);
          }
        }
      }
    }

    waitframe();
  }
}