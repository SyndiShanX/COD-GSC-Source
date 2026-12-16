/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_171e4f4a4ea34c0.gsc
*********************************************/

#using scripts\autotests\autotests;

#namespace namespace_685ac019b10c38ac;

function main() {
  if(getdvarint(@ "hash_7bc6113e60d8d2ee", 0) == 0) {
    return;
  }

  function_b8a21478634d956e();

  if(getdvarint(@ "hash_7bc6113e60d8d2ee", 0) > 1) {
    function_7b4af50274f4d644();
  }
}

function private function_b8a21478634d956e() {
  function_27df804d25b97aa2();
  function_99d12a17e657d05c();
  function_c841c48c86d9e9a2();
}

function private failed(test_name) {
  autotests::function_d84657f448aaeef6(test_name, 0, "scripts/autotests/gscunittest/test_gscunittest_undefined_struct_array_object.gsc", 41);
}

function private passed(test_name) {
  autotests::function_d84657f448aaeef6(test_name, 1, "scripts/autotests/gscunittest/test_gscunittest_undefined_struct_array_object.gsc", 47);
}

function private function_27df804d25b97aa2() {
  var_96c2f39a5398f6b = undefined;
  var_2d88319231153658 = 2020;
  test_name = "no array, some var";

  if(isDefined(var_96c2f39a5398f6b[var_2d88319231153658])) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  test_name = "level no array, some var";

  if(isDefined(level.var_96c2f39a5398f6b[var_2d88319231153658])) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  var_2d88319231153658 = undefined;
  test_name = "no array, some var undefined";

  if(isDefined(var_96c2f39a5398f6b[var_2d88319231153658])) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  test_name = "level no array, some var undefined";

  if(isDefined(level.var_96c2f39a5398f6b[var_2d88319231153658])) {
    failed(test_name);
    return;
  }

  passed(test_name);
}

function private function_99d12a17e657d05c() {
  var_50ff0b4d5af2fa8f = undefined;
  test_name = "no struct, some var";

  if(isDefined(var_50ff0b4d5af2fa8f.var_2d88319231153658)) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  test_name = "level no struct, some var";

  if(isDefined(level.var_50ff0b4d5af2fa8f.var_2d88319231153658)) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  var_2d88319231153658 = undefined;
  test_name = "no struct, some var undefined";

  if(isDefined(var_50ff0b4d5af2fa8f.var_2d88319231153658)) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  test_name = "level no struct, some var undefined";

  if(isDefined(level.var_50ff0b4d5af2fa8f.var_2d88319231153658)) {
    failed(test_name);
    return;
  }

  passed(test_name);
}

function private function_c841c48c86d9e9a2() {
  if(!isDefined(level.players[0])) {
    failed("cannot run undefined object test; run again when player is spawned");
  }

  player = level.players[0];
  var_2d88319231153658 = 2020;
  test_name = "player, no struct, some var";

  if(isDefined(player.var_50ff0b4d5af2fa8f.var_2d88319231153658)) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  test_name = "player, no array, some var";

  if(isDefined(player.var_96c2f39a5398f6b[var_2d88319231153658])) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  var_2d88319231153658 = undefined;
  test_name = "player, no struct, some var undefined";

  if(isDefined(player.var_50ff0b4d5af2fa8f.var_2d88319231153658)) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  test_name = "player, no array, some var undefined";

  if(isDefined(player.var_96c2f39a5398f6b[var_2d88319231153658])) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  player = undefined;
  var_2d88319231153658 = 2020;
  test_name = "no player, no struct, some var";

  if(isDefined(player.var_50ff0b4d5af2fa8f.var_2d88319231153658)) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  test_name = "no player, no array, some var";

  if(isDefined(player.var_96c2f39a5398f6b[var_2d88319231153658])) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  var_2d88319231153658 = undefined;
  test_name = "no player, no struct, some var undefined";

  if(isDefined(player.var_50ff0b4d5af2fa8f.var_2d88319231153658)) {
    failed(test_name);
  } else {
    passed(test_name);
  }

  test_name = "no player, no array, some var undefined";

  if(isDefined(player.var_96c2f39a5398f6b[var_2d88319231153658])) {
    failed(test_name);
    return;
  }

  passed(test_name);
}

function private function_a6bc820cc006089a() {
  var_7845fa6ab7993444[0] = 100;
  level.var_a456bde87d71ed35[0] = 100;
}

function private function_7b4af50274f4d644() {
  function_533e7a6484071f20();
}

function private function_533e7a6484071f20() {
  var_2b918f584870d408 = undefined;
  var_2b918f584870d408.var_908d9d29b78ebe08[0] = 100;
}