/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f66f07e6c7f10d3.gsc
**********************************************/

#namespace namespace_f38c32a1da95aa5e;

function function_b1bc7585877a1c3b(var_1fbcd7f03d9a866c, var_d7e948beccc7bf2a, var_b56563f040bb2ae0, var_b2a793a44db51748, var_37f1fa4d722ed0f3) {
  data = {
    #var_37f1fa4d722ed0f3: var_37f1fa4d722ed0f3, #var_b2a793a44db51748: var_b2a793a44db51748, #var_b56563f040bb2ae0: var_b56563f040bb2ae0, #var_d7e948beccc7bf2a: var_d7e948beccc7bf2a, #var_1fbcd7f03d9a866c: var_1fbcd7f03d9a866c
  };
  return data;
}

function function_9f90663225cff18c(data, debug_enabled = 0) {
  var_c3dfb7d08cfcfc19 = 0;
  data.current_streak = function_20398d1c2edb25eb(data) + 1;

  if(data.var_98bbe415f6ce205d || data.current_streak >= data.var_1fbcd7f03d9a866c) {
    var_c3dfb7d08cfcfc19 = function_3a2c20b484f3a4f1(data);
    data.var_24a801d185f07d87 = gettime() + var_c3dfb7d08cfcfc19 * 1000;
    data.var_98bbe415f6ce205d = 1;

    if(debug_enabled) {
      self iprintlnbold("<dev string:x24>" + var_c3dfb7d08cfcfc19);
    }
  } else {
    if(debug_enabled) {
      self iprintlnbold("<dev string:x47>" + data.current_streak + "<dev string:x50>" + data.var_1fbcd7f03d9a866c);
    }
  }

  thread function_f66cd4d6b5e695b8(data, debug_enabled);
  result = {
    #var_2ca1cd018ecc2b85: var_c3dfb7d08cfcfc19, #var_cb880b6019a11a8e: data.var_98bbe415f6ce205d
  };
  return result;
}

function function_eb29e53e2d6556b3(data, debug_enabled = 0) {
  data.current_streak = 0;
  data.var_98bbe415f6ce205d = 0;

  if(debug_enabled) {
    self iprintlnbold("<dev string:x54>" + data.var_1fbcd7f03d9a866c);
  }
}

function function_20398d1c2edb25eb(data) {
  return data.current_streak ?? 0;
}

function private function_3a2c20b484f3a4f1(data) {
  current_time = gettime();
  data.var_24a801d185f07d87 = data.var_24a801d185f07d87 ?? 0;
  var_403955311d00f6de = 0;

  if(current_time < data.var_24a801d185f07d87) {
    var_403955311d00f6de = (data.var_24a801d185f07d87 - current_time) * 0.001;
  }

  var_2ca1cd018ecc2b85 = var_403955311d00f6de + data.var_b56563f040bb2ae0;

  if(var_2ca1cd018ecc2b85 > data.var_b2a793a44db51748) {
    var_2ca1cd018ecc2b85 = data.var_b2a793a44db51748;
  }

  return var_2ca1cd018ecc2b85;
}

function private function_f66cd4d6b5e695b8(data, debug_enabled = 0) {
  self notify(data.var_37f1fa4d722ed0f3);
  self endon(data.var_37f1fa4d722ed0f3);
  self endon(#"death");
  wait data.var_d7e948beccc7bf2a;
  debug_enabled = !(data.var_98bbe415f6ce205d && gettime() < data.var_24a801d185f07d87);
  function_eb29e53e2d6556b3(data, debug_enabled);
}