/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5658fdebed9b7d20.gsc
**********************************************/

#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_c017dae07053c49a;

function autoexec script_init() {
  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  utility::flag_wait("scriptables_ready");
  function_807fda30c3d282f9();
}

function function_a602af57bc104159() {
  configs = [];
  configs["dmz_frontend_station_main"] = {
    #max_level: 3, #dvar: @ "hash_6dea73cd84a5251"};
  configs["dmz_frontend_station_3d_printer"] = {
    #max_level: 3, #dvar: @ "hash_e31f4c348740b38c"};
  configs["dmz_frontend_station_armory"] = {
    #max_level: 3, #dvar: @ "hash_bd66c45341078d2"};
  configs["dmz_frontend_station_bossboard"] = {
    #max_level: 3, #dvar: @ "hash_476793ddde5de3ed"};
  configs["dmz_frontend_station_collectible"] = {
    #max_level: 3, #dvar: @ "hash_6809ba514e229a54"};
  configs["dmz_frontend_station_dogtag"] = {
    #max_level: 3, #dvar: @ "hash_e506e818229b3252"};
  configs["dmz_frontend_station_progression"] = {
    #max_level: 3, #dvar: @ "hash_2e326ba557cedad1"};
  configs["dmz_frontend_station_vendor"] = {
    #max_level: 3, #dvar: @ "hash_4b62a8270dded736"};
  configs["dmz_frontend_station_garage"] = {
    #max_level: 3, #dvar: @ "hash_16fe6d76499d2d4d"};
  configs["dmz_frontend_station_stash"] = {
    #max_level: 3, #dvar: @ "hash_16fe6d76499d2d4d"};
  return configs;
}

function function_653448770baa53d5() {
  if(!utility::flag_exist("scriptables_ready")) {
    utility::flag_init("scriptables_ready");
  }

  utility::flag_set("scriptables_ready");
}

function function_807fda30c3d282f9() {
  var_c28990a4f3841e52 = function_a602af57bc104159();
  level.var_bc71528fb7dff025 = getarraykeys(var_c28990a4f3841e52);
  level.frontend_stations = [];
  level.var_efe9f3b2c921e65c = [];

  for(i = 0; i < level.var_bc71528fb7dff025.size; i++) {
    station_name = level.var_bc71528fb7dff025[i];
    var_cdac57201962c9af = getentitylessscriptablearray(station_name, #script_noteworthy);
    var_c42577d69af53501 = getentitylessscriptablearray(station_name + "_support_0", #script_noteworthy);
    var_4413e7f2a1e2f49a = getentitylessscriptablearray(station_name + "_support_1", #script_noteworthy);
    config = var_c28990a4f3841e52[station_name];
    max_level = isDefined(config) ? config.max_level : 3;
    var_558feb29e405ca56 = {
      #var_6e2a242e0383519f: var_4413e7f2a1e2f49a, #var_41efc8bf3e121a16: var_c42577d69af53501, #var_e1248ea08427b879: var_cdac57201962c9af, #var_2e78040d9e12228d: function_4e1a1373da2cc53a(var_4413e7f2a1e2f49a, station_name + "_support_1"), #var_9302742c0875bf88: function_4e1a1373da2cc53a(var_c42577d69af53501, station_name + "_support_0"), #var_8da39227ad61ab13: function_4e1a1373da2cc53a(var_cdac57201962c9af, station_name), #scriptablename: station_name, #max_level: max_level, #current_level: 0, #name: station_name
    };
    level.frontend_stations[i] = var_558feb29e405ca56;
    level.var_efe9f3b2c921e65c[station_name] = var_558feb29e405ca56;
  }

  for(j = 0; j < level.frontend_stations.size; j++) {
    s = level.frontend_stations[j];
    var_84e629300b045227 = isDefined(s.var_8da39227ad61ab13) ? s.var_8da39227ad61ab13.script_noteworthy : "undefined";
    var_3d2a2aefa97bb47b = isDefined(s.var_9302742c0875bf88) ? s.var_9302742c0875bf88.script_noteworthy : "undefined";
    var_8f388ae45f2cc8fa = isDefined(s.var_2e78040d9e12228d) ? s.var_2e78040d9e12228d.script_noteworthy : "undefined";
    function_9543abd5507ae09("Station '" + s.name + "' => main: " + var_84e629300b045227 + ", support0: " + var_3d2a2aefa97bb47b + ", support1: " + var_8f388ae45f2cc8fa);

    if(getdvarint(@ "hash_63cd38d1d70687a3", 0) != 0) {
      if(isDefined(s.var_e1248ea08427b879)) {
        for(k = 0; k < s.var_e1248ea08427b879.size; k++) {
          function_9543abd5507ae09("main_array[" + k + "] = " + s.var_e1248ea08427b879[k].script_noteworthy);
        }
      }

      if(isDefined(s.var_41efc8bf3e121a16)) {
        for(k = 0; k < s.var_41efc8bf3e121a16.size; k++) {
          function_9543abd5507ae09("support0_array[" + k + "] = " + s.var_41efc8bf3e121a16[k].script_noteworthy);
        }
      }

      if(isDefined(s.var_6e2a242e0383519f)) {
        for(k = 0; k < s.var_6e2a242e0383519f.size; k++) {
          function_9543abd5507ae09("support1_array[" + k + "] = " + s.var_6e2a242e0383519f[k].script_noteworthy);
        }
      }
    }
  }

  var_bb95e491a0de9b90 = getdvarint(@ "hash_69806f55a6e09da9", 0);

  for(i = 0; i < level.frontend_stations.size; i++) {
    station = level.frontend_stations[i];
    config = var_c28990a4f3841e52[station.name];
    var_9c3b4bda12674ee7 = var_bb95e491a0de9b90;

    if(isDefined(config)) {
      var_5cc1b09b942da9a = getdvarint(config.dvar, -1);

      if(var_5cc1b09b942da9a >= 0) {
        var_9c3b4bda12674ee7 = var_5cc1b09b942da9a;
      }
    }

    if(var_9c3b4bda12674ee7 > 0) {
      function_74b965628ac9cec1(station.name, var_9c3b4bda12674ee7);
    }
  }

  function_9543abd5507ae09("Initialized: " + level.frontend_stations.size + " stations registered.");
  level.var_34b62ce98a1818b = 0;

  level thread function_1ea187ff812d23a3();
  level thread function_e5d14fab120ed663();
  function_d746e379b9cefa52(var_c28990a4f3841e52);
}

function function_1ea187ff812d23a3() {
  level endon(#"game_ended");
  function_9543abd5507ae09("<dev string:x24>");

  while(getdvarint(@ "hash_6a165ee753e4d9bb", 0) == 0) {
    wait 1;
  }

  function_9543abd5507ae09("<dev string:x35>");

  if(level.var_34b62ce98a1818b == 0) {
    capturetype = getdvarint(@ "hash_6a165ee753e4d9bb", 0);

    if(capturetype == 1) {
      function_caad4ca340bb7891();
    }
  }

  function_9543abd5507ae09("<dev string:x46>");
}

function function_caad4ca340bb7891() {
  wait 10;
  level.var_34b62ce98a1818b = 1;
  var_e993f2cc22195013 = 0;

  for(j = 0; j < level.frontend_stations.size; j++) {
    if(level.frontend_stations[j].max_level > var_e993f2cc22195013) {
      var_e993f2cc22195013 = level.frontend_stations[j].max_level;
    }
  }

  for(i = 0; i <= var_e993f2cc22195013; i++) {
    for(j = 0; j < level.var_bc71528fb7dff025.size; j++) {
      station_name = level.var_bc71528fb7dff025[j];
      function_74b965628ac9cec1(station_name, i);
      function_9543abd5507ae09("<dev string:x55>" + station_name + "<dev string:x5a>" + i);
    }

    wait 10;
  }

  level.var_34b62ce98a1818b = 0;
}

function function_e5d14fab120ed663() {
  level endon(#"game_ended");
  var_37cf073ace53ca6c = -1;

  while(true) {
    test_level = getdvarint(@ "hash_1b89f73ed711ff18", -1);

    if(test_level != var_37cf073ace53ca6c && test_level >= 0) {
      for(i = 0; i < level.frontend_stations.size; i++) {
        function_74b965628ac9cec1(level.frontend_stations[i].name, test_level);
      }

      function_9543abd5507ae09("<dev string:x65>" + test_level);
      var_37cf073ace53ca6c = test_level;
    } else if(test_level < 0 && var_37cf073ace53ca6c >= 0) {
      var_37cf073ace53ca6c = -1;
    }

    wait 1;
  }
}

function function_d746e379b9cefa52(var_c28990a4f3841e52) {
  base_path = "<dev string:x8b>";
  var_97200d585a668263 = 0;
  devgui::function_9082edeb5db93280(base_path + "<dev string:xa5>");

  for(var_d31f0d4f00dc5b64 = 0; var_d31f0d4f00dc5b64 <= 3; var_d31f0d4f00dc5b64++) {
    devgui::function_cd4e263c1f3018ae("<dev string:xb3>" + var_d31f0d4f00dc5b64, "<dev string:xc5>" + var_d31f0d4f00dc5b64, &function_5134619a3e7ae3f3, 1, var_97200d585a668263);
    var_97200d585a668263++;
  }

  devgui::function_77df7fe7dd273e10();

  for(i = 0; i < level.var_bc71528fb7dff025.size; i++) {
    station_name = level.var_bc71528fb7dff025[i];
    config = var_c28990a4f3841e52[station_name];
    max_level = isDefined(config) ? config.max_level : 3;
    display_name = station_name;
    devgui::function_9082edeb5db93280(base_path + display_name + "<dev string:xce>");

    for(var_d31f0d4f00dc5b64 = 0; var_d31f0d4f00dc5b64 <= max_level; var_d31f0d4f00dc5b64++) {
      devgui::function_cd4e263c1f3018ae("<dev string:xd0>" + var_d31f0d4f00dc5b64, "<dev string:xd7>" + station_name + "<dev string:xe2>" + var_d31f0d4f00dc5b64, &function_fdbfd93f3fd6b7e8, 1, var_97200d585a668263);
      var_97200d585a668263++;
    }

    devgui::function_77df7fe7dd273e10();
  }
}

function function_fdbfd93f3fd6b7e8(args) {
  station_name = args[0];
  var_5d1a23b035edc401 = int(args[1]);
  function_74b965628ac9cec1(station_name, var_5d1a23b035edc401);
  function_9543abd5507ae09("<dev string:xe4>" + station_name + "<dev string:x5a>" + var_5d1a23b035edc401);
}

function function_5134619a3e7ae3f3(args) {
  var_5d1a23b035edc401 = int(args[0]);

  for(i = 0; i < level.frontend_stations.size; i++) {
    function_74b965628ac9cec1(level.frontend_stations[i].name, var_5d1a23b035edc401);
  }

  function_9543abd5507ae09("<dev string:xf1>" + var_5d1a23b035edc401);
}

function function_9543abd5507ae09(msg) {
  if(!isDefined(msg)) {
    msg = "<dev string:x114>";
  }

  if(getdvarint(@ "hash_63cd38d1d70687a3", 0) != 0) {
    println("<dev string:x120>" + msg);
  }
}

function function_4e1a1373da2cc53a(scriptable_array, target_name) {
  if(!isDefined(scriptable_array) || !isDefined(target_name)) {
    return;
  }

  for(i = 0; i < scriptable_array.size; i++) {
    if(scriptable_array[i].script_noteworthy == target_name) {
      return scriptable_array[i];
    }
  }
}

function function_c3b146413d497fad(station_name, label, scriptable_obj, target_state) {
  if(getdvarint(@ "hash_63cd38d1d70687a3", 0) == 0) {
    return;
  }

  var_9530074d12c4320 = "undefined";

  if(isDefined(scriptable_obj)) {
    var_9530074d12c4320 = scriptable_obj.script_noteworthy;
  }

  function_9543abd5507ae09("Scriptable Update -> station: " + station_name + " | part: " + label + " | object: " + var_9530074d12c4320 + " | target_state: " + target_state);
}

function function_f453e921336c511b(station_name) {
  if(!isDefined(station_name)) {
    function_9543abd5507ae09("Station name is undefined.");
    return;
  }

  station = level.var_efe9f3b2c921e65c[station_name];

  if(!isDefined(station)) {
    function_9543abd5507ae09("Station not found: " + station_name);
  }

  return station;
}

function function_dbae9da57f7b9ddd(var_a5e6ce59cf856dbd) {
  if(!isDefined(var_a5e6ce59cf856dbd)) {
    function_9543abd5507ae09("Station index is undefined.");
    return "";
  }

  if(var_a5e6ce59cf856dbd < 0 || var_a5e6ce59cf856dbd >= level.frontend_stations.size) {
    function_9543abd5507ae09("Invalid station index: " + var_a5e6ce59cf856dbd);
    return "";
  }

  return level.frontend_stations[var_a5e6ce59cf856dbd].name;
}

function function_312400f853b2f1d8(station_name) {
  station = function_f453e921336c511b(station_name);

  if(!isDefined(station)) {
    return;
  }

  return station.var_8da39227ad61ab13;
}

function function_a663ea97d01e6773(...) {
  println("<dev string:x139>");

  if(!isDefined(level.var_efe9f3b2c921e65c)) {
    function_9543abd5507ae09("frontend_stations_by_name is undefined.");
    return;
  }

  var_c28990a4f3841e52 = function_a602af57bc104159();
  var_82ca2e2270b0544d = getarraykeys(var_c28990a4f3841e52);

  for(i = 0; i < var_82ca2e2270b0544d.size; i++) {
    station_name = var_82ca2e2270b0544d[i];
    config = var_c28990a4f3841e52[station_name];

    if(isDefined(config) && isDefined(config.dvar)) {
      var_5d1a23b035edc401 = getdvarint(config.dvar, -1);

      if(var_5d1a23b035edc401 >= 0) {
        function_74b965628ac9cec1(station_name, var_5d1a23b035edc401);
      }
    }
  }
}

function function_74b965628ac9cec1(station_name, var_5d1a23b035edc401) {
  station = function_f453e921336c511b(station_name);

  if(!isDefined(station) || !isDefined(var_5d1a23b035edc401)) {
    function_9543abd5507ae09("Station name or new level is undefined.");
    return;
  }

  if(var_5d1a23b035edc401 < 0) {
    var_5d1a23b035edc401 = 0;
  }

  if(var_5d1a23b035edc401 > station.max_level) {
    var_5d1a23b035edc401 = station.max_level;
  }

  if(station.current_level == var_5d1a23b035edc401) {
    return;
  }

  function_9543abd5507ae09("Setting station " + station_name + " to level " + var_5d1a23b035edc401 + ".");
  station.current_level = var_5d1a23b035edc401;
  function_33000bcbce67ca1d(station_name);
}

function function_aed5091ff8b4b3ed(station_name) {
  station = function_f453e921336c511b(station_name);

  if(!isDefined(station)) {
    return -1;
  }

  return station.current_level;
}

function function_fae3b3011110309e(station_name) {
  station = function_f453e921336c511b(station_name);

  if(!isDefined(station)) {
    return;
  }

  if(station.current_level < station.max_level) {
    station.current_level++;
  }

  function_33000bcbce67ca1d(station_name);
}

function function_978295f03f85b6ce(station_name) {
  station = function_f453e921336c511b(station_name);

  if(!isDefined(station)) {
    return;
  }

  if(station.current_level > 0) {
    station.current_level--;
  }

  function_33000bcbce67ca1d(station_name);
}

function function_1896df065c80bee9() {
  if(!isDefined(level.frontend_stations)) {
    function_9543abd5507ae09("Frontend stations are undefined.");
    return;
  }

  for(var_a5e6ce59cf856dbd = 0; var_a5e6ce59cf856dbd < level.frontend_stations.size; var_a5e6ce59cf856dbd++) {
    level.frontend_stations[var_a5e6ce59cf856dbd].current_level = 0;
    function_33000bcbce67ca1d(level.frontend_stations[var_a5e6ce59cf856dbd].name);
  }
}

function function_33000bcbce67ca1d(station_name) {
  station = function_f453e921336c511b(station_name);

  if(!isDefined(station)) {
    return;
  }

  var_ebdaadbe9594899a = "level_" + station.current_level;
  function_9543abd5507ae09("Updating visuals for " + station_name + " -> " + var_ebdaadbe9594899a);

  if(isDefined(station.var_e1248ea08427b879)) {
    for(m = 0; m < station.var_e1248ea08427b879.size; m++) {
      obj = station.var_e1248ea08427b879[m];
      partname = station.scriptablename;

      if(isDefined(obj.script_noteworthy) && obj.script_noteworthy) {
        partname = obj.script_noteworthy;
      }

      function_c3b146413d497fad(station.name, "main_array[" + m + "] part:" + partname, obj, var_ebdaadbe9594899a);
      obj setscriptablepartstate(partname, var_ebdaadbe9594899a);
      function_c3b146413d497fad(station.name, "main_array_post[" + m + "] part:" + partname, obj, var_ebdaadbe9594899a);
    }
  }

  if(isDefined(station.var_41efc8bf3e121a16)) {
    for(m = 0; m < station.var_41efc8bf3e121a16.size; m++) {
      obj = station.var_41efc8bf3e121a16[m];
      partname = station.scriptablename;

      if(isDefined(obj.script_noteworthy) && obj.script_noteworthy) {
        partname = obj.script_noteworthy;
      }

      function_c3b146413d497fad(station.name, "support0_array[" + m + "] part:" + partname, obj, var_ebdaadbe9594899a);
      obj setscriptablepartstate(partname, var_ebdaadbe9594899a);
      function_c3b146413d497fad(station.name, "support0_array_post[" + m + "] part:" + partname, obj, var_ebdaadbe9594899a);
    }
  }

  if(isDefined(station.var_6e2a242e0383519f)) {
    for(m = 0; m < station.var_6e2a242e0383519f.size; m++) {
      obj = station.var_6e2a242e0383519f[m];
      partname = station.scriptablename;

      if(isDefined(obj.script_noteworthy) && obj.script_noteworthy) {
        partname = obj.script_noteworthy;
      }

      function_c3b146413d497fad(station.name, "support1_array[" + m + "] part:" + partname, obj, var_ebdaadbe9594899a);
      obj setscriptablepartstate(partname, var_ebdaadbe9594899a);
      function_c3b146413d497fad(station.name, "support1_array_post[" + m + "] part:" + partname, obj, var_ebdaadbe9594899a);
    }
  }
}