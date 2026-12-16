/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_rm_mountain\mp_sat_rm_mountain_fx.gsc
************************************************************************/

#namespace mp_sat_rm_mountain_fx;

function main() {
  activateworldevent("we_vfx_camera_snow");
  level thread function_15c103706a01e62e();
  var_ae92086294e1e115 = ["we_vfx_window_snow_roof_001", "we_vfx_window_snow_roof_002", "we_vfx_window_snow_roof_003", "we_vfx_window_snow_roof_004", "we_vfx_window_snow_roof_005", "we_vfx_window_snow_roof_006", "we_vfx_window_snow_roof_007", "we_vfx_window_snow_roof_008", "we_vfx_window_snow_med_001", "we_vfx_window_snow_med_002", "we_vfx_window_snow_med_003", "we_vfx_window_snow_med_004"];
  var_70c4b363f61954e3 = 36;

  for(i = 1; i < var_70c4b363f61954e3 + 1; i++) {
    if(i < 9) {
      var_ae92086294e1e115[var_ae92086294e1e115.size] = "we_vfx_window_snow_sml_00" + i;
      continue;
    }

    var_ae92086294e1e115[var_ae92086294e1e115.size] = "we_vfx_window_snow_sml_0" + i;
  }

  level.var_fa306b437637e4be = [];

  foreach(str_name in var_ae92086294e1e115) {
    var_9df4344bab550d5d = getglassarray(str_name)[0];

    if(isDefined(var_9df4344bab550d5d)) {
      level.var_fa306b437637e4be[str_name] = var_9df4344bab550d5d;
    }
  }

  level thread function_f48339e80ab3f2b2();
}

function function_15c103706a01e62e() {
  level endon(#"disconnect");
  level waittill(#"hash_f0290833d43669e3");
  deactivateworldevent("we_vfx_camera_snow", 1);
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