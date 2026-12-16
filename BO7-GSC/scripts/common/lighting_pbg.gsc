/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\lighting_pbg.gsc
*******************************************/

#using scripts\common\devgui;

#namespace lighting_pbg;

function function_35c8df2e67331569() {
  level.lighting_pbg = spawnStruct();
  bank_weights = [];
  var_1508479e7db650f0 = 0;

  for(i = 0; i < 8; i++) {
    if(i == var_1508479e7db650f0) {
      bank_weights[bank_weights.size] = 1;
      continue;
    }

    bank_weights[bank_weights.size] = 0;
  }

  level thread function_594bd862a7642d7d(bank_weights, var_1508479e7db650f0);
  level thread function_967c60bb87792910(bank_weights, var_1508479e7db650f0);

  function_6301a5ec973ad2de();
}

function function_eaa082ab7b0c93a8(bank_number, duration) {
  var_535115b221dc7a59 = bank_number - 1;
  level thread function_6031359dead33060(var_535115b221dc7a59, 1, 0, duration, &function_b397d4fbf017c9d1, &function_967c60bb87792910);
}

function function_6031359dead33060(var_535115b221dc7a59, var_824b06e770e22e8c, var_73037ae305218312, duration, var_c1c329f60982c044, var_3d3cf8567f7a821c) {
  level endon(#"game_ended");

  while(level.var_5d46e902ab3adc1d) {
    waitframe();
  }

  bank_weights = [[var_c1c329f60982c044]]();

  if(duration == 0) {
    for(i = 0; i < bank_weights.size; i++) {
      if(i == var_535115b221dc7a59) {
        bank_weights[i] = var_824b06e770e22e8c;
        continue;
      }

      bank_weights[i] = var_73037ae305218312;
    }

    level thread[[var_3d3cf8567f7a821c]](bank_weights, var_535115b221dc7a59);
    return;
  }

  current_time = 0;
  current_percent = 0;
  var_7e03f951f0e4e2a6 = [];
  has_change = 0;

  for(i = 0; i < bank_weights.size; i++) {
    if(i == var_535115b221dc7a59) {
      var_7e03f951f0e4e2a6[i] = var_824b06e770e22e8c - bank_weights[i];
    } else {
      var_7e03f951f0e4e2a6[i] = var_73037ae305218312 - bank_weights[i];
    }

    if(var_7e03f951f0e4e2a6[i] != 0) {
      has_change = 1;
    }
  }

  if(!has_change) {
    return;
  }

  level.var_5d46e902ab3adc1d = 1;

  while(true) {
    var_796988cfa9bc6795 = [];

    for(i = 0; i < bank_weights.size; i++) {
      diff_percent = current_percent;
      weight = bank_weights[i] + var_7e03f951f0e4e2a6[i] * diff_percent;
      var_796988cfa9bc6795[var_796988cfa9bc6795.size] = clamp(weight, 0, 1);
    }

    var_440e0022deca82b5 = [[var_3d3cf8567f7a821c]](var_796988cfa9bc6795, var_535115b221dc7a59);

    if(current_percent >= 1) {
      break;
    }

    current_time += var_440e0022deca82b5;
    current_percent = current_time / duration;
    current_percent = clamp(current_percent, 0, 1);
  }

  level.var_5d46e902ab3adc1d = 0;
}

function private function_967c60bb87792910(bank_weights, var_1508479e7db650f0) {
  level notify(#"hash_1482ce14bf173245");
  level endon(#"game_ended");
  level endon(#"hash_1482ce14bf173245");
  assert(isarray(bank_weights), "<dev string:x24>");
  level.lighting_pbg.var_4670e5534bcf57b4 = bank_weights;
  level.lighting_pbg.var_615390b82c6a4a3a = var_1508479e7db650f0;
  duration = 0;
  function_43ed6e658234890d(7, bank_weights);
  waitframe();
  duration += level.framedurationseconds;
  function_43ed6e658234890d(8, bank_weights);
  waitframe();
  duration += level.framedurationseconds;
  function_43ed6e658234890d(0, bank_weights);
  waitframe();
  duration += level.framedurationseconds;
  function_43ed6e658234890d(2, bank_weights);
  waitframe();
  duration += level.framedurationseconds;
  function_43ed6e658234890d(3, bank_weights);
  waitframe();
  duration += level.framedurationseconds;
  function_43ed6e658234890d(5, bank_weights);
  waitframe();
  duration += level.framedurationseconds;
  function_43ed6e658234890d(6, bank_weights);
  waitframe();
  duration += level.framedurationseconds;
  function_43ed6e658234890d(9, bank_weights);
  waitframe();
  duration += level.framedurationseconds;
  return duration;
}

function function_43ed6e658234890d(bank_option, bank_weights) {
  function_f3bdcf2e5e9a5fcf(bank_option, bank_weights[0], bank_weights[1], bank_weights[2], bank_weights[3], bank_weights[4], bank_weights[5], bank_weights[6], bank_weights[7]);
}

function function_b397d4fbf017c9d1() {
  assert(isDefined(level.lighting_pbg.var_4670e5534bcf57b4), "<dev string:x44>");
  return level.lighting_pbg.var_4670e5534bcf57b4;
}

function function_6777bec0c254a367(bank_number, var_824b06e770e22e8c, duration) {
  assert(var_824b06e770e22e8c >= 0, "<dev string:x7d>");
  assert(var_824b06e770e22e8c <= 1, "<dev string:xa6>");
  var_535115b221dc7a59 = bank_number - 1;
  level thread function_6031359dead33060(var_535115b221dc7a59, var_824b06e770e22e8c, 0, duration, &function_192a51601a755cbb, &function_594bd862a7642d7d);
}

function private function_594bd862a7642d7d(bank_weights, var_1508479e7db650f0) {
  level.lighting_pbg.var_68c6069fb824868a = bank_weights;
  level.lighting_pbg.var_6a8b64f018aa9960 = var_1508479e7db650f0;
  function_43ed6e658234890d(4, bank_weights);
  return level.framedurationseconds;
}

function private function_192a51601a755cbb() {
  assert(isDefined(level.lighting_pbg.var_68c6069fb824868a), "<dev string:xcc>");
  return level.lighting_pbg.var_68c6069fb824868a;
}

function private function_f74ec90b0a9925a3() {
  return level.lighting_pbg.var_6a8b64f018aa9960;
}

function private function_6301a5ec973ad2de() {
  devgui::function_9082edeb5db93280("<dev string:xff>");

  for(i = 0; i < 8; i++) {
    number = i + 1;
    devgui::function_cd4e263c1f3018ae("<dev string:x12b>" + number, "<dev string:x135>" + i, &function_ab8c916141e7d761, i);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x143>");
  value = 1;
  var_d4fe4631c9aa06e6 = 5;

  for(i = 0; i < var_d4fe4631c9aa06e6 + 1; i++) {
    value = clamp(value, 0, 1);
    devgui::function_cd4e263c1f3018ae("<dev string:x16b>" + value, "<dev string:x177>" + value, &function_8fc3cada35bf8f64, value);
    value -= 1 / var_d4fe4631c9aa06e6;
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x18d>");

  for(i = 0; i < 8; i++) {
    number = i + 1;
    devgui::function_cd4e263c1f3018ae("<dev string:x1b3>" + number, "<dev string:x1c3>" + i, &function_9ac6482c6d1b8d6d, i);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_ab8c916141e7d761(params) {
  bank_index = 0;

  if(isDefined(params)) {
    bank_index = int(params[0]);
    bank_number = bank_index + 1;
    iprintlnbold("<dev string:x1d7>" + bank_number);
    function_eaa082ab7b0c93a8(bank_number, 1);
  }
}

function private function_9ac6482c6d1b8d6d(params) {
  bank_index = 0;

  if(isDefined(params)) {
    bank_index = int(params[0]);
    bank_number = bank_index + 1;
    max_weight = 1;
    iprintlnbold("<dev string:x1f1>" + bank_number);

    foreach(w in function_192a51601a755cbb()) {
      if(w > 0) {
        max_weight = w;
        break;
      }
    }

    function_6777bec0c254a367(bank_number, max_weight, 1);
  }
}

function private function_8fc3cada35bf8f64(params) {
  if(!isDefined(params)) {
    return;
  }

  target_weight = float(params[0]);
  function_6777bec0c254a367(function_f74ec90b0a9925a3() + 1, target_weight, 1);
}

# /