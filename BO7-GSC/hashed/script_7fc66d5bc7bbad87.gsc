/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7fc66d5bc7bbad87.gsc
**********************************************/

#using script_15cfcb3ef3b9c20b;
#using script_4e1f1a7ef824ddd5;
#using script_7c5632db7555b4f5;
#using scripts\common\player_broadcasting;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\hud_message;

#namespace namespace_8f542cd1b399b165;

function private autoexec __init__system__() {
  system::register(#"hash_591c4253c5bbb3e4", undefined, &function_c9072aa6f7bb6939, undefined);
}

function private function_c9072aa6f7bb6939() {
  player_broadcasting::function_f5e10214f3edd9df("TitleSplash", &function_8592b9f0e25c74d3);
  player_broadcasting::function_f5e10214f3edd9df("Music", &function_7091f1584806a2e9);
  player_broadcasting::function_f5e10214f3edd9df("Overlord", &function_581b6faa1b75918f);
  player_broadcasting::function_f5e10214f3edd9df("OverlordList", &function_a19dc5d50cb148b7);
}

function function_8accbce154447e83(players, var_40aaeaf7a06cf890, broadcast_command) {
  musicevent = namespace_2aca03e533f9f843::function_822c710a6d0e6dae(var_40aaeaf7a06cf890);

  if(!isDefined(musicevent)) {
    musicevent = #"";
  }

  musicevent = getxhash(musicevent);
  delay = namespace_2aca03e533f9f843::function_d0f7937bb785acc4(var_40aaeaf7a06cf890);

  if(!isDefined(delay)) {
    delay = 0;
  }

  if(broadcast_command == 0 || broadcast_command == 1) {
    level utility::delaythread(delay, &musicbank_utility::function_5aca66c390aa347d, players, musicevent);
    return;
  }

  if(broadcast_command == 2) {
    level musicbank_utility::function_4f253fd35ec68cbc(players, musicevent);
  }
}

function function_ad4e2822c5f9b8f9(players, broadcast_instance, var_40aaeaf7a06cf890, broadcast_command) {
  splash_reference = namespace_2aca03e533f9f843::function_a0c228acf304b0b6(var_40aaeaf7a06cf890);
  var_71a21227cb691e60 = namespace_2aca03e533f9f843::function_f239baab75e464dd(var_40aaeaf7a06cf890);
  var_1c512636c3e42329 = namespace_2aca03e533f9f843::function_c7ae09f981d840dc(var_40aaeaf7a06cf890);

  if(!isDefined(var_1c512636c3e42329)) {
    var_1c512636c3e42329 = 0;
  }

  if(broadcast_command == 0 || broadcast_command == 1) {
    if(!isarray(players)) {
      players = [players];
    }

    var_b1c3e8331e3357ae = undefined;
    var_7cef713213064ef1 = namespace_2aca03e533f9f843::function_e2456da4d8c9ce1(broadcast_instance, var_40aaeaf7a06cf890, 0);

    if(isDefined(var_7cef713213064ef1) && var_7cef713213064ef1.type == "Integer") {
      var_b1c3e8331e3357ae = var_7cef713213064ef1.value;
    }

    foreach(player in players) {
      player utility::delaythread(var_1c512636c3e42329, &hud_message::showsplash, splash_reference, var_b1c3e8331e3357ae, undefined, undefined, 1, var_71a21227cb691e60);
    }
  }
}

function function_514e0038daf37703(players, var_40aaeaf7a06cf890, broadcast_command) {
  var_8866b3b1d0cba966 = namespace_2aca03e533f9f843::function_252db8813aaa17aa(var_40aaeaf7a06cf890);
  var_93361e22570ab9ac = namespace_2aca03e533f9f843::function_31e84005fb5b9b08(var_40aaeaf7a06cf890);

  if(!isDefined(var_93361e22570ab9ac)) {
    var_93361e22570ab9ac = 0;
  }

  var_cad6b041c8301bf1 = namespace_2aca03e533f9f843::function_3d27a1ebdd4c4ce6(var_40aaeaf7a06cf890);
  var_af051b958b08800e = namespace_2aca03e533f9f843::function_8f40b0da2744bec2(var_40aaeaf7a06cf890);

  if(broadcast_command == 0 || broadcast_command == 1) {
    if(!isarray(players)) {
      players = [players];
    }

    if(var_cad6b041c8301bf1) {
      thread overlord::playconversation(var_8866b3b1d0cba966, players, var_93361e22570ab9ac, var_af051b958b08800e);
      return;
    }

    thread overlord::playevent(var_8866b3b1d0cba966, players, var_93361e22570ab9ac);
  }
}

function function_7091f1584806a2e9(players, broadcast, broadcast_command) {
  assert(broadcast player_broadcasting::getbroadcasttype() == "<dev string:x24>");
  data_objects = broadcast player_broadcasting::function_d95fdf9867bbbdc3();

  if(data_objects.size == 0) {
    return;
  }

  for(var_ca5c5d5b39d3d0cb = 0; var_ca5c5d5b39d3d0cb < data_objects.size; var_ca5c5d5b39d3d0cb++) {
    data_object = data_objects[var_ca5c5d5b39d3d0cb];
    function_8accbce154447e83(players, data_object, broadcast_command);
  }
}

function function_8592b9f0e25c74d3(players, broadcast_instance, broadcast_command) {
  assert(broadcast_instance player_broadcasting::getbroadcasttype() == "<dev string:x2a>");
  data_objects = broadcast_instance player_broadcasting::function_d95fdf9867bbbdc3();

  if(data_objects.size == 0) {
    return;
  }

  for(var_ca5c5d5b39d3d0cb = 0; var_ca5c5d5b39d3d0cb < data_objects.size; var_ca5c5d5b39d3d0cb++) {
    data_object = data_objects[var_ca5c5d5b39d3d0cb];
    function_ad4e2822c5f9b8f9(players, broadcast_instance, data_object, broadcast_command);
  }
}

function function_581b6faa1b75918f(players, broadcast, broadcast_command) {
  assert(broadcast player_broadcasting::getbroadcasttype() == "<dev string:x36>");
  data_objects = broadcast player_broadcasting::function_d95fdf9867bbbdc3();

  if(data_objects.size == 0) {
    return;
  }

  for(var_ca5c5d5b39d3d0cb = 0; var_ca5c5d5b39d3d0cb < data_objects.size; var_ca5c5d5b39d3d0cb++) {
    data_object = data_objects[var_ca5c5d5b39d3d0cb];
    function_514e0038daf37703(players, data_object, broadcast_command);
  }
}

function function_a19dc5d50cb148b7(players, broadcast, broadcast_command) {
  assert(broadcast player_broadcasting::getbroadcasttype() == "<dev string:x3f>");
  data_objects = broadcast player_broadcasting::function_d95fdf9867bbbdc3();

  if(data_objects.size == 0) {
    return;
  }

  for(var_ca5c5d5b39d3d0cb = 0; var_ca5c5d5b39d3d0cb < data_objects.size; var_ca5c5d5b39d3d0cb++) {
    data_object = data_objects[var_ca5c5d5b39d3d0cb];
    var_25db3b2bbc646e56 = utility::array_random(data_object.overlordlistdata);
    function_514e0038daf37703(players, var_25db3b2bbc646e56.variant_object, broadcast_command);
  }
}