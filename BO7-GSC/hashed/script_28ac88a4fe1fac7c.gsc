/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28ac88a4fe1fac7c.gsc
**********************************************/

#using script_34f07e700cc942a5;
#using scripts\mp\gametypes\frun_free_run.gsc;

#namespace namespace_e1afdb47ec3f7674;

function init() {
  var_b6c5b49b8adb4c73 = killdrop::function_cf89378d072ff892(%"hash_3d65b47ddbfb172a");
  var_b6c5b49b8adb4c73.var_d1e5ba2547561fb5 = &function_d1e5ba2547561fb5;
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_cc391870082dcf41.var_b6c5b49b8adb4c73 = var_b6c5b49b8adb4c73;
}

function function_cbc2bc1bb506cbcd() {
  var_f20290286bc433ac = 19;
  var_1b4795c9fa57ec8d = int(self getplayerdata("mp", "collectedCoinsBitmask"));

  for(zoneindex = 1; zoneindex <= 9; zoneindex++) {
    var_f82305073049db68 = 1;

    while(true) {
      var_d9ea87adf72ef5ce = "coin_spawn_" + zoneindex + "_" + var_f82305073049db68;
      spawndata = level.struct_class_names["script_noteworthy"][var_d9ea87adf72ef5ce];

      if(!spawndata) {
        break;
      }

      var_9caced7085870162 = 1 << var_f20290286bc433ac;
      var_450f44b37bbbb11 = (var_1b4795c9fa57ec8d &var_9caced7085870162) != 0;

      if(!var_450f44b37bbbb11) {
        var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
        var_99b8974ea5285e5e = killdrop::function_f2801b21f06fa312(self, 0, spawndata[0].origin, 1, var_cc391870082dcf41.var_b6c5b49b8adb4c73);
        var_99b8974ea5285e5e.var_f485e9dd096f9100 = var_f20290286bc433ac;
        var_99b8974ea5285e5e.visual.angles = spawndata[0].angles ?? (0, 0, 0);
      }

      var_f20290286bc433ac++;
      var_f82305073049db68++;

      if(var_f20290286bc433ac >= 38) {
        return;
      }
    }
  }
}

function private function_d1e5ba2547561fb5(var_5a805780cfe22e90) {
  var_1b4795c9fa57ec8d = self getplayerdata("mp", "collectedCoinsBitmask");
  var_1b4795c9fa57ec8d = function_e74edf669e1ddceb(var_1b4795c9fa57ec8d, var_5a805780cfe22e90.var_f485e9dd096f9100);
  self setplayerdata("mp", "collectedCoinsBitmask", var_1b4795c9fa57ec8d);
}