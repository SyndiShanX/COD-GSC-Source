/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cf99d60d77d12eb.gsc
*********************************************/

#using script_4e1f1a7ef824ddd5;
#using scripts\common\string_messaging_util.gsc;
#using scripts\common\player_broadcasting;
#using scripts\common\system;

#namespace namespace_1b399d08202b861f;

function private autoexec __init__system__() {
  system::register(#"hash_17a211813478c07c", undefined, &function_e9680ccc39b004db, undefined);
}

function private function_e9680ccc39b004db() {
  player_broadcasting::function_f5e10214f3edd9df("StringText", &function_ec9eda8a64cd5d1e);
  player_broadcasting::function_f5e10214f3edd9df("StringReference", &function_607e3a0d045b4fb1);
  player_broadcasting::function_f5e10214f3edd9df("Omnvar", &function_81fd4e7d576bb);
}

function function_cdcae179fad195e6(players, broadcast_instance, var_40aaeaf7a06cf890, broadcast_command) {
  omnvar_name = namespace_2aca03e533f9f843::function_cb600fd486bdb72a(var_40aaeaf7a06cf890);
  omnvar_type = namespace_2aca03e533f9f843::function_7993e978a51f1a99(var_40aaeaf7a06cf890);
  var_bae54c46de9c2c0d = namespace_2aca03e533f9f843::function_e66727a6acee8a5f(var_40aaeaf7a06cf890);

  if(broadcast_command == 0 || broadcast_command == 1) {
    omnvar_value = undefined;

    if(omnvar_type == "dynamic") {
      var_7cef713213064ef1 = namespace_2aca03e533f9f843::function_e2456da4d8c9ce1(broadcast_instance, var_40aaeaf7a06cf890, 0);

      if(isDefined(var_7cef713213064ef1)) {
        if(var_7cef713213064ef1.type == "ProgressTracker") {
          var_f03f252dfe7001 = var_7cef713213064ef1.value;
          progress_data = namespace_2aca03e533f9f843::function_66deba6127b6ba4(var_7cef713213064ef1.format, var_f03f252dfe7001.startingprogressvalue, var_f03f252dfe7001.currentprogressvalue, var_f03f252dfe7001.finalprogressvalue);
          omnvar_value = [0];
        } else {
          omnvar_value = var_7cef713213064ef1.value;
        }
      }
    } else {
      omnvar_value = namespace_2aca03e533f9f843::function_223197707cc140fe(var_40aaeaf7a06cf890);
    }

    if(var_bae54c46de9c2c0d) {
      if(!isarray(players)) {
        players = [players];
      }

      foreach(player in players) {
        player setclientomnvar(omnvar_name, omnvar_value);
      }

      return;
    }

    setomnvar(omnvar_name, omnvar_value);
  }
}

function function_ec9eda8a64cd5d1e(players, broadcast_instance, broadcast_command) {
  assert(broadcast_instance player_broadcasting::getbroadcasttype() == "<dev string:x24>");
  data_objects = broadcast_instance player_broadcasting::function_d95fdf9867bbbdc3();

  if(data_objects.size == 0 || broadcast_command == 2) {
    return;
  }

  for(var_ca5c5d5b39d3d0cb = 0; var_ca5c5d5b39d3d0cb < data_objects.size; var_ca5c5d5b39d3d0cb++) {
    data_object = data_objects[var_ca5c5d5b39d3d0cb];
    text = data_object.variant_object.stringtext;
    style = data_object.variant_object.stringtextstyle;

    if(isstring(text) && isstring(style)) {
      text = function_8019a8fecb85939a(text, broadcast_instance, data_object);

      if(style == "<dev string:x2f>") {
        iprintlnbold(text);
      } else {
        iprintln(text);
      }

      continue;
    }

    assertmsg("<dev string:x42>");
  }
}

function function_81fd4e7d576bb(players, broadcast_instance, broadcast_command) {
  assert(broadcast_instance player_broadcasting::getbroadcasttype() == "<dev string:x98>");
  data_objects = broadcast_instance player_broadcasting::function_d95fdf9867bbbdc3();

  if(data_objects.size == 0) {
    return;
  }

  for(var_ca5c5d5b39d3d0cb = 0; var_ca5c5d5b39d3d0cb < data_objects.size; var_ca5c5d5b39d3d0cb++) {
    data_object = data_objects[var_ca5c5d5b39d3d0cb];
    function_cdcae179fad195e6(players, broadcast_instance, data_object, broadcast_command);
  }
}

function function_607e3a0d045b4fb1(players, broadcast, broadcast_command) {
  string_messaging_util::function_1c934d8a432c54d7(players, broadcast, broadcast_command);
}

function private function_8019a8fecb85939a(var_b06bbdd3aa93d566, broadcast_instance, data_object) {
  var_2da83fd2fe2a2497 = namespace_2aca03e533f9f843::function_4f657490daa8ca51(data_object);
  var_13c97ed309c06230 = var_2da83fd2fe2a2497.size;

  for(var_dea3985ee297b6e = 0; var_dea3985ee297b6e < var_13c97ed309c06230; var_dea3985ee297b6e++) {
    var_7cef713213064ef1 = namespace_2aca03e533f9f843::function_e2456da4d8c9ce1(broadcast_instance, data_object, var_dea3985ee297b6e);

    if(isDefined(var_7cef713213064ef1) && isDefined(var_7cef713213064ef1.value)) {
      var_ce74707260227c0e = var_7cef713213064ef1.value;

      if(var_7cef713213064ef1.type != "String") {
        var_ce74707260227c0e = string(var_ce74707260227c0e);
      }

      replacement_substring = "&&" + string(var_dea3985ee297b6e);
      string_array = strtok(var_b06bbdd3aa93d566, " ");
      var_e8d941be4c32ca58 = [];

      for(string_index = 0; string_index < string_array.size; string_index++) {
        substr = string_array[string_index];
        var_e8d941be4c32ca58[string_index] = substr == replacement_substring ? var_ce74707260227c0e : substr;
      }

      var_b06bbdd3aa93d566 = function_5d044133536d0766(" ", var_e8d941be4c32ca58);
    }
  }

  return var_b06bbdd3aa93d566;
}