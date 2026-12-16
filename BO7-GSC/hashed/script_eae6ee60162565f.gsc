/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_eae6ee60162565f.gsc
*********************************************/

#using script_6c2f6a14fa53759e;
#using scripts\common\devgui;
#using scripts\common\metabone;

#namespace namespace_b5dd132ff08d93f9;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_phobos";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function function_3da045e0b55b8624() {
  self.var_6bd34fe247d81b08 = [];
  self.var_dd5368b731b100a = [];
  var_201eac6212f6e89 = 0;

  while(var_201eac6212f6e89 < 8) {
    self.var_6bd34fe247d81b08[var_201eac6212f6e89] = "attached";
    self.var_dd5368b731b100a[var_201eac6212f6e89] = 0;
    var_201eac6212f6e89 += 1;
  }

  function_f5f7e13fa2805ac3();

  if(debug_metabones()) {
    level thread function_e60e963d7a9840b5();
  }
}

function function_b6fd756e481363de(var_eae043900dddd71d) {
  assert(isDefined(self.var_f6120eeb2c3892c1));
  var_201eac6212f6e89 = 0;

  while(var_201eac6212f6e89 < 8) {
    var_eae043900dddd71d metabone::function_169ab69956ed127(function_faf02266e62f041e(var_201eac6212f6e89), 1);
    var_eae043900dddd71d.var_dd5368b731b100a[var_201eac6212f6e89] = metabone::function_906751e54d1bf5b3(function_faf02266e62f041e(var_201eac6212f6e89)) * self.var_f6120eeb2c3892c1;
    var_201eac6212f6e89 += 1;
  }
}

function private on_metabone_destroyed(params) {
  metabone_name = params.metabone_name;

  if(self getscriptablehaspart(metabone_name)) {
    self setscriptablepartstate(metabone_name, "destroyed");
    metabone::set_metabone_state(metabone_name, "destroyed");
    self.var_6bd34fe247d81b08[function_a942f50fc5857b63(metabone_name)] = "destroyed";
  }
}

function function_ade6bd8d44bfe960(is_open) {
  metabone::function_169ab69956ed127("mouth", is_open);
}

function function_dc169a4b0c87f34d(var_eae043900dddd71d, var_4ecbecea68f9f02a = 8) {
  function_531fb76ceb1fb276(var_eae043900dddd71d, ["attached"], "destroyed", var_4ecbecea68f9f02a);
}

function function_2b7c1d11b4ee6412(var_eae043900dddd71d, var_4ecbecea68f9f02a = 8) {
  function_531fb76ceb1fb276(var_eae043900dddd71d, ["attached"], "vomitted", var_4ecbecea68f9f02a);
}

function function_9824f865944fa41d(var_eae043900dddd71d, var_4ecbecea68f9f02a = 8) {
  function_531fb76ceb1fb276(var_eae043900dddd71d, ["vomitted", "destroyed"], "attached", var_4ecbecea68f9f02a);
}

function function_d106078919e7275f() {
  var_3c28a6e5d0d71406 = 0;
  var_201eac6212f6e89 = 0;

  while(var_201eac6212f6e89 < 8) {
    if(self.var_6bd34fe247d81b08[var_201eac6212f6e89] == "attached") {
      var_3c28a6e5d0d71406 += 1;
    }

    var_201eac6212f6e89 += 1;
  }

  return var_3c28a6e5d0d71406;
}

function function_c10db7381048f2b(var_eae043900dddd71d) {
  var_201eac6212f6e89 = 0;

  while(var_201eac6212f6e89 < 8) {
    var_5e3e7b6055cb1f81 = function_faf02266e62f041e(var_201eac6212f6e89);
    var_f0eef09f67c94327 = "not_attached";
    var_eae043900dddd71d setscriptablepartstate(var_5e3e7b6055cb1f81, var_f0eef09f67c94327);
    var_201eac6212f6e89 += 1;
  }
}

function function_31d6081ab7b8a56a(var_eae043900dddd71d) {
  var_201eac6212f6e89 = 0;

  while(var_201eac6212f6e89 < 8) {
    var_5e3e7b6055cb1f81 = function_faf02266e62f041e(var_201eac6212f6e89);
    metabone_state = var_eae043900dddd71d metabone::function_81906360882441d4(var_5e3e7b6055cb1f81);
    var_f0eef09f67c94327 = metabone_state == "attached" ? "regenerated" : metabone_state;
    var_eae043900dddd71d setscriptablepartstate(var_5e3e7b6055cb1f81, var_f0eef09f67c94327);
    var_201eac6212f6e89 += 1;
  }
}

function private function_531fb76ceb1fb276(var_eae043900dddd71d, var_690a4a8b66ba9b3d, to_state, var_4ecbecea68f9f02a = 8) {
  assert(var_4ecbecea68f9f02a > 0 && var_4ecbecea68f9f02a <= 8);
  var_50685abdb788ca6 = var_4ecbecea68f9f02a;
  var_eb1d7836468772f1 = function_a4599a6b8748a692();
  var_201eac6212f6e89 = 0;

  while(var_201eac6212f6e89 < var_eb1d7836468772f1.size && var_50685abdb788ca6 > 0) {
    var_af46edf67aa6acb5 = var_eb1d7836468772f1[var_201eac6212f6e89];

    if(arraycontains(var_690a4a8b66ba9b3d, var_eae043900dddd71d.var_6bd34fe247d81b08[var_af46edf67aa6acb5])) {
      var_50685abdb788ca6 -= 1;
      var_eae043900dddd71d.var_6bd34fe247d81b08[var_af46edf67aa6acb5] = to_state;
      var_5e3e7b6055cb1f81 = function_faf02266e62f041e(var_af46edf67aa6acb5);
      var_f0eef09f67c94327 = to_state == "attached" ? "regenerated" : to_state;
      var_eae043900dddd71d setscriptablepartstate(var_5e3e7b6055cb1f81, var_f0eef09f67c94327);
      var_eae043900dddd71d metabone::set_metabone_state(var_5e3e7b6055cb1f81, to_state);
      var_eae043900dddd71d metabone::function_169ab69956ed127(var_5e3e7b6055cb1f81, to_state == "attached");

      if(to_state == "attached") {
        var_eae043900dddd71d metabone::function_13685edc76d22c67(var_5e3e7b6055cb1f81, var_eae043900dddd71d.var_dd5368b731b100a[var_af46edf67aa6acb5]);
      }
    }

    var_201eac6212f6e89 += 1;
  }
}

function private function_faf02266e62f041e(index) {
  return "attached_zombie_" + index + 1;
}

function private function_a942f50fc5857b63(name) {
  return int(name[name.size - 1]) - 1;
}

function private function_9c06ed81dc59e087(index) {
  return "j_zb_" + index + 1 + "_mainroot";
}

function private function_a4599a6b8748a692() {
  var_af2ae31af43f00f5 = arrayrandomize([0, 1, 2, 3]);
  var_af2ae01af43efa5c = arrayrandomize([4, 5, 6, 7]);
  result = [];

  for(i = 0; i < 4; i++) {
    result[i * 2] = var_af2ae31af43f00f5[i];
    result[i * 2 + 1] = var_af2ae01af43efa5c[i];
  }

  return result;
}

function private function_f5f7e13fa2805ac3() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x4d>", "<dev string:x5a>", &function_36fca53ec895d280);
  devgui::function_cd4e263c1f3018ae("<dev string:x7b>", "<dev string:x89>", &function_36fca53ec895d280);
  devgui::function_cd4e263c1f3018ae("<dev string:xa8>", "<dev string:xb8>", &function_bc4fb7b53d7ca23);
  devgui::function_cd4e263c1f3018ae("<dev string:xdc>", "<dev string:xed>", &function_bc4fb7b53d7ca23);
  devgui::function_cd4e263c1f3018ae("<dev string:x10f>", "<dev string:x11d>", &function_dcb46e9576a97012);
  devgui::function_cd4e263c1f3018ae("<dev string:x13f>", "<dev string:x14e>", &function_dcb46e9576a97012);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x16e>", "<dev string:x17e>", &function_3a4b57ae26f996a5);
  devgui::function_77df7fe7dd273e10();
}

function private function_36fca53ec895d280(params) {
  var_4ecbecea68f9f02a = (params[0] ?? "<dev string:x19c>") != "<dev string:x19e>" ? int(params[0]) : undefined;
  var_eae043900dddd71d = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x1a2>");

  if(isDefined(var_eae043900dddd71d)) {
    function_9824f865944fa41d(var_eae043900dddd71d, var_4ecbecea68f9f02a);
  }
}

function private function_bc4fb7b53d7ca23(params) {
  var_4ecbecea68f9f02a = (params[0] ?? "<dev string:x19c>") != "<dev string:x19e>" ? int(params[0]) : undefined;
  var_eae043900dddd71d = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x1a2>");

  if(isDefined(var_eae043900dddd71d)) {
    function_dc169a4b0c87f34d(var_eae043900dddd71d, var_4ecbecea68f9f02a);
  }
}

function private function_dcb46e9576a97012(params) {
  var_4ecbecea68f9f02a = (params[0] ?? "<dev string:x19c>") != "<dev string:x19e>" ? int(params[0]) : undefined;
  var_eae043900dddd71d = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x1a2>");

  if(isDefined(var_eae043900dddd71d)) {
    function_2b7c1d11b4ee6412(var_eae043900dddd71d, var_4ecbecea68f9f02a);
  }
}

function private function_3a4b57ae26f996a5(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x1b0>", @ "hash_42cc88f79284e95a");

  if(debug_metabones()) {
    level thread function_e60e963d7a9840b5();
    return;
  }

  level notify(#"hash_7fab44819f54de8a");
}

function private function_e60e963d7a9840b5() {
  level endon(#"hash_7fab44819f54de8a");

  while(true) {
    var_eae043900dddd71d = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x1a2>");

    if(!isDefined(var_eae043900dddd71d)) {
      waitframe();
      continue;
    }

    if(!isDefined(var_eae043900dddd71d.var_78398e27e63a4d21)) {
      var_eae043900dddd71d.var_78398e27e63a4d21 = [];
      var_201eac6212f6e89 = 0;

      while(var_201eac6212f6e89 < 8) {
        var_eae043900dddd71d.var_78398e27e63a4d21[var_201eac6212f6e89] = var_eae043900dddd71d metabone::function_906751e54d1bf5b3(function_faf02266e62f041e(var_201eac6212f6e89));
        var_201eac6212f6e89 += 1;
      }
    }

    var_201eac6212f6e89 = 0;

    while(var_201eac6212f6e89 < 8) {
      if(!var_eae043900dddd71d tagexists(function_9c06ed81dc59e087(var_201eac6212f6e89))) {} else {
        var_2fc95c493809115c = var_eae043900dddd71d gettagorigin(function_9c06ed81dc59e087(var_201eac6212f6e89));
        var_f0cc4bd6cdefefd1 = "<dev string:x1c7>" + var_201eac6212f6e89 + 1 + "<dev string:x1cc>" + var_eae043900dddd71d.var_6bd34fe247d81b08[var_201eac6212f6e89];
        var_30138857b078696d = var_eae043900dddd71d.var_6bd34fe247d81b08[var_201eac6212f6e89] == "<dev string:x1d0>" ? (0, 1, 0) : (0.6, 0.2, 0.2);

        if(var_eae043900dddd71d.var_6bd34fe247d81b08[var_201eac6212f6e89] == "<dev string:x1d0>" && var_eae043900dddd71d.var_78398e27e63a4d21[var_201eac6212f6e89] != (var_eae043900dddd71d metabone::function_906751e54d1bf5b3(function_faf02266e62f041e(var_201eac6212f6e89)) ?? 0)) {
          var_eae043900dddd71d.var_78398e27e63a4d21[var_201eac6212f6e89] = var_eae043900dddd71d metabone::function_906751e54d1bf5b3(function_faf02266e62f041e(var_201eac6212f6e89)) ?? 0;
          var_30138857b078696d = (1, 0, 0);
          sphere(var_2fc95c493809115c, 15, var_30138857b078696d, 1, 20);
        }

        var_17ca149867a0eb0c = var_2fc95c493809115c + anglestoup(var_eae043900dddd71d gettagangles(function_9c06ed81dc59e087(var_201eac6212f6e89))) * 36;
        print3d(var_17ca149867a0eb0c, var_f0cc4bd6cdefefd1, var_30138857b078696d, 1, 0.25);
        line(var_2fc95c493809115c, var_17ca149867a0eb0c, var_30138857b078696d, 0.5, 1);
      }

      var_201eac6212f6e89 += 1;
    }

    waitframe();
  }
}

function private debug_metabones() {
  return getdvarint(@ "hash_42cc88f79284e95a", 0) > 0;
}

# /