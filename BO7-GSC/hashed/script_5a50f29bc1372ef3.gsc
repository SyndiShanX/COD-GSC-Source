/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a50f29bc1372ef3.gsc
**********************************************/

#using script_34f07e700cc942a5;

#namespace namespace_2dcfcd87c7be8a15;

function init() {
  if(!game[#"hash_afc5977efa9bd5cf"].var_7deb2b87c100328c) {
    return;
  }

  var_b6c5b49b8adb4c73 = killdrop::function_cf89378d072ff892(%"hash_2c3395a7186d715");
  var_b6c5b49b8adb4c73.var_d1e5ba2547561fb5 = &function_d1e5ba2547561fb5;
  game[#"hash_afc5977efa9bd5cf"].var_b6c5b49b8adb4c73 = var_b6c5b49b8adb4c73;
}

function function_cbc2bc1bb506cbcd() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_f20290286bc433ac = 39;
  var_1b4795c9fa57ec8d = int(self getplayerdata("mp", "collectedCoinsBitmask"));

  for(zoneindex = 1; zoneindex <= 9; zoneindex++) {
    var_f82305073049db68 = 1;

    while(true) {
      var_d9ea87adf72ef5ce = "fr2_coin_spawn_" + zoneindex + "_" + var_f82305073049db68;
      spawndata = level.struct_class_names["script_noteworthy"][var_d9ea87adf72ef5ce];

      if(!spawndata) {
        break;
      }

      var_9caced7085870162 = 1 << var_f20290286bc433ac;
      var_450f44b37bbbb11 = (var_1b4795c9fa57ec8d &var_9caced7085870162) != 0;

      if(!var_450f44b37bbbb11) {
        var_99b8974ea5285e5e = killdrop::function_f2801b21f06fa312(self, 0, spawndata[0].origin, 1, var_cc391870082dcf41.var_b6c5b49b8adb4c73);
        var_99b8974ea5285e5e.var_f485e9dd096f9100 = var_f20290286bc433ac;
        var_99b8974ea5285e5e.visual.angles = spawndata[0].angles ?? (0, 0, 0);
      }

      var_f20290286bc433ac++;
      var_f82305073049db68++;

      if(var_f20290286bc433ac >= 64) {
        return;
      }
    }
  }

  if(getdvarint(@ "hash_ce50b9128d9ce5ec", 0)) {
    level thread function_dc2c8e21c67985c2();
  }
}

function private function_d1e5ba2547561fb5(var_5a805780cfe22e90) {
  var_1b4795c9fa57ec8d = self getplayerdata("mp", "collectedCoinsBitmask");
  var_1b4795c9fa57ec8d = function_e74edf669e1ddceb(var_1b4795c9fa57ec8d, var_5a805780cfe22e90.var_f485e9dd096f9100);
  self setplayerdata("mp", "collectedCoinsBitmask", var_1b4795c9fa57ec8d);
}

function private function_dc2c8e21c67985c2() {
  self notify(#"hash_d382bae7f3223002");
  self endon(#"hash_d382bae7f3223002");
  level endon(#"game_ended");

  for(zoneindex = 1; zoneindex <= 9; zoneindex++) {
    for(var_f82305073049db68 = 1; true; var_f82305073049db68++) {
      var_d9ea87adf72ef5ce = "<dev string:x24>" + zoneindex + "<dev string:x34>" + var_f82305073049db68;
      spawndata = level.struct_class_names["<dev string:x36>"][var_d9ea87adf72ef5ce];

      if(!spawndata) {
        break;
      }

      level thread function_ea7ea923238f2bd7(spawndata[0].origin);
    }
  }
}

function private function_ea7ea923238f2bd7(origin) {
  level endon(#"game_ended");

  while(true) {
    sphere(origin, 16, (1, 1, 0), 0, 1);
    waitframe();
  }
}

# /