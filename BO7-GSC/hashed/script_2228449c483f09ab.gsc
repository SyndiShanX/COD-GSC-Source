/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2228449c483f09ab.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_telemetry;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\mp\bots\bots_util;
#using scripts\mp\flags;

#namespace namespace_fa5c3c010feea31c;

function function_45effcfcc139e74a(var_226234d9282b67f1, var_4d21cea83a72feb0, var_b22fbfe3f5d8a1be) {
  autotests::function_408dc80eefa6b939(var_226234d9282b67f1, #"test", var_4d21cea83a72feb0, &function_90387881666b66a6, &function_5c7a3ca5b63a4083, var_b22fbfe3f5d8a1be);
  autotests::function_8037d0283ed66d77(var_226234d9282b67f1, &function_e86bb091569f75da);
}

function function_e86bb091569f75da(var_dc2a42c52e7ea1d6) {
  var_b9f6eca1adc6e9fa = int(var_dc2a42c52e7ea1d6.named["index"] ?? -1);

  if(var_b9f6eca1adc6e9fa < 0) {
    return false;
  }

  var_e8f1301781a50699 = function_35af25b427c6e001();

  if(var_b9f6eca1adc6e9fa != var_e8f1301781a50699) {
    setDvar(@ "hash_2e6e24fa707c7726", var_b9f6eca1adc6e9fa);
    return true;
  }

  return false;
}

function function_35af25b427c6e001() {
  if(hasomnvar(o "hash_91770a7df36ae2f9")) {
    var_e8f1301781a50699 = getomnvar(o "hash_91770a7df36ae2f9");
  }

  if(!isDefined(var_e8f1301781a50699)) {
    var_e8f1301781a50699 = getdvarint(@ "hash_2e6e24fa707c7726", -1);
  }

  return var_e8f1301781a50699;
}

function function_662871d9ef7d6a6c(var_d7839b5dc29c71e6, var_5a77e25b1afd78df) {
  var_2ec1a0bfd8d0c5fd = undefined;

  if(true) {
    var_a36292f447818455 = getnoentvolumearray("noent_volume_minimap", #classname);

    foreach(var_446c53515f292724 in var_a36292f447818455) {
      if(var_446c53515f292724.script_noteworthy == var_d7839b5dc29c71e6) {
        var_2ec1a0bfd8d0c5fd = var_446c53515f292724;
        level.script_noteworthy = var_446c53515f292724.script_noteworthy;
        level.script_parameters = var_446c53515f292724.script_parameters;
        level.var_c9730d48ae5087bf = var_446c53515f292724.origin[2];
        break;
      }
    }
  }

  if(var_2ec1a0bfd8d0c5fd) {
    bounds = function_a1ad2fe6de62f6a(var_2ec1a0bfd8d0c5fd);
    return [[var_5a77e25b1afd78df]](bounds.min, bounds.max);
  }

  return [[var_5a77e25b1afd78df]]();
}

function function_a1ad2fe6de62f6a(volume) {
  halfsize = volume getboundshalfsize();
  InvalidOpCode(0x83, volume.origin[0] + halfsize[0], volume.origin[1] + halfsize[1], {});
}

function function_dc2e211727d1d124(origin) {
  return int(origin[0]) + "_" + int(origin[1]) + "_" + int(origin[2]);
}

function function_e70c153ecbcd28fa() {
  player = autotests_utility_player::get_player();

  if(!isautopilot(player)) {
    player function_ffb0711adb6d8d0d();
    starttime = gettime();

    while(!isautopilot(player)) {
      waitframe();

      if(gettime() - starttime > 1000) {
        autotests::function_d84657f448aaeef6("Player did not enter autopilot mode in 1 second.", 0, "scripts/autotests/mp/autotests_utility_mit.gsc", 108);
        return;
      }
    }
  }

  return player;
}

function function_328c8e9f8f449a0b(value) {
  if(!isDefined(value)) {
    return [-1, -1, -1];
  }

  return [value[0] * 1, value[1] * 1, value[2] * 1];
}

function function_84dbc5f7b3acce80(eventtype, file, result, positions, var_210fff1f5e19cace, var_bcaed025eb4399f7) {
  var_ffbaaf519054403c = autotests_telemetry::function_464ddcba1fc9adbb(positions);
  var_cc9855aedda6b015 = [];

  for(i = 0; i < var_210fff1f5e19cace.size; i++) {
    var_cc9855aedda6b015[i] = spawnStruct();
    var_cc9855aedda6b015[i].type = var_210fff1f5e19cace[i].type;
    var_cc9855aedda6b015[i].description = var_210fff1f5e19cace[i].description;
  }

  var_65e2da2977d085ff = [];

  for(i = 0; i < var_bcaed025eb4399f7.size; i++) {
    var_65e2da2977d085ff[i] = spawnStruct();
    var_65e2da2977d085ff[i].key = var_bcaed025eb4399f7[i].key;
    var_65e2da2977d085ff[i].value = var_bcaed025eb4399f7[i].value;
  }

  event = autotests_telemetry::function_e25d84dbf53bd8ee(var_ffbaaf519054403c, autotests_telemetry::function_141347df00c01588(var_cc9855aedda6b015), eventtype, file, result, autotests_telemetry::function_f65481dc1156878e(var_65e2da2977d085ff));
  autotests_telemetry::function_e05503da4def3d78(event, "spatial_events", undefined, 0);
}

function private function_85eb3b03aba8e321(player) {
  key = "" + player getentitynumber();

  if(!isDefined(level.autotests.var_2d8db9854390eecd.var_28d13cba9347077c[key])) {
    level.autotests.var_2d8db9854390eecd.var_28d13cba9347077c[key] = spawnStruct();
  }

  return level.autotests.var_2d8db9854390eecd.var_28d13cba9347077c[key];
}

function function_e017acd43781f5a3(player) {
  w = function_85eb3b03aba8e321(player);
  w.var_455d3256e67c6c79 = [];
  w.var_2ba36031c49decc4 = [];
  w.var_64509dad304ce77e = [];
  w.var_94052c835737bd85 = 0;
}

function function_51e9e46c136ac9c3(player, name, description, origin) {
  w = function_85eb3b03aba8e321(player);
  w.var_455d3256e67c6c79[w.var_455d3256e67c6c79.size] = function_328c8e9f8f449a0b(origin);
  geo = spawnStruct();
  geo.type = name;
  geo.description = description;
  w.var_2ba36031c49decc4[w.var_2ba36031c49decc4.size] = geo;
}

function function_fc203072b5b37c65(player, key, value) {
  w = function_85eb3b03aba8e321(player);
  var_65e2da2977d085ff = spawnStruct();
  var_65e2da2977d085ff.key = key;
  var_65e2da2977d085ff.value = value ?? "";
  w.var_64509dad304ce77e[w.var_64509dad304ce77e.size] = var_65e2da2977d085ff;
}

function function_3ccb8044cdb16827(player, eventtype, file, result) {
  w = function_85eb3b03aba8e321(player);

  if(w.var_94052c835737bd85) {
    return;
  }

  positions = w.var_455d3256e67c6c79 ?? [];
  var_cc9855aedda6b015 = w.var_2ba36031c49decc4 ?? [];
  var_65e2da2977d085ff = w.var_64509dad304ce77e ?? [];
  var_ffbaaf519054403c = autotests_telemetry::function_464ddcba1fc9adbb(positions);
  event = autotests_telemetry::function_e25d84dbf53bd8ee(var_ffbaaf519054403c, autotests_telemetry::function_141347df00c01588(var_cc9855aedda6b015), eventtype, file, result, autotests_telemetry::function_f65481dc1156878e(var_65e2da2977d085ff));
  autotests_telemetry::function_e05503da4def3d78(event, "spatial_events", undefined, 0);
  w.var_94052c835737bd85 = 1;
}

function private function_62018041898ad91(assetid) {
  Latest = autotests::function_47d83c11a21b624e();

  if(!isDefined(Latest) || !Latest.size) {
    return 0;
  }

  var_22d1945fb4fc0b8d = 0;
  found = 0;

  foreach(var_5b4c4824263e2b3f in Latest) {
    if(var_5b4c4824263e2b3f.asset != assetid) {
      continue;
    }

    found = 1;

    if(var_5b4c4824263e2b3f.var_7db5fcd2474f8bcd == 6) {
      return 6;
    }

    if(!autotests::function_5a030dd4450c1448(var_5b4c4824263e2b3f.var_7db5fcd2474f8bcd)) {
      var_22d1945fb4fc0b8d = 1;
    }
  }

  return found ? var_22d1945fb4fc0b8d : 0;
}

function private function_a67501b11baacf96(var_317c145943e8f752, player) {
  function_e017acd43781f5a3(player);
  autotests::function_6e935ecca01c86b3(var_317c145943e8f752);
  function_fc203072b5b37c65(player, "asset_id", var_317c145943e8f752);
  function_fc203072b5b37c65(player, "script_noteworthy", level.script_noteworthy ?? "");
  function_fc203072b5b37c65(player, "script_parameters", level.script_parameters ?? "");
}

function function_67abb87aa75e6351(config) {
  var_e8f1301781a50699 = function_35af25b427c6e001();

  if(var_e8f1301781a50699 != -1) {
    var_d7839b5dc29c71e6 = getxhash("multi_arena_map_" + var_e8f1301781a50699);
    return function_662871d9ef7d6a6c(var_d7839b5dc29c71e6, config.var_4182163638fd37ed);
  }

  return [[config.var_4182163638fd37ed]]();
}

function function_b9d5c5769852731d(parameters, var_88974562b3d003ba) {
  if(!isDefined(parameters) || parameters.size == 0 || var_88974562b3d003ba == "") {
    return parameters;
  }

  result = [];

  foreach(parameter in parameters) {
    result[result.size] = parameter + var_88974562b3d003ba;
  }

  return result;
}

function function_b7fe9eed6b7b2a72(var_51f2fb6bd8a20fdc, config) {
  parsed = var_51f2fb6bd8a20fdc.var_875fc462a0bca171;
  base = function_4a2e79ad8e28bece(var_51f2fb6bd8a20fdc, config);
  return function_b9d5c5769852731d(base, parsed.var_88974562b3d003ba);
}

function function_4a2e79ad8e28bece(var_51f2fb6bd8a20fdc, config) {
  level.var_98e28357ae38339b = undefined;
  parsed = var_51f2fb6bd8a20fdc.var_875fc462a0bca171;
  range = function_49ecc308f2226722(parsed);

  if(isDefined(range)) {
    return range;
  }

  level.var_98e28357ae38339b = function_67abb87aa75e6351(config);
  return getarraykeys(level.var_98e28357ae38339b);
}

function function_49ecc308f2226722(parsed) {
  if(parsed.var_3a0bd05c14101c3c.size == 0) {
    return;
  }

  if(parsed.var_3a0bd05c14101c3c.size == 2) {
    lower = int(parsed.var_3a0bd05c14101c3c[0]);
    upper = int(parsed.var_3a0bd05c14101c3c[1]);
    result = [];

    for(i = lower; i <= upper; i++) {
      result[result.size] = "index=" + i;
    }

    return result;
  }

  assertmsg("<dev string:x24>" + parsed.var_3a0bd05c14101c3c.size);
  return [];
}

function private function_4ef5978f0b0a72be(var_dc2a42c52e7ea1d6) {
  arenaindex = int(var_dc2a42c52e7ea1d6.named["index"] ?? -1);
  botcount = int(var_dc2a42c52e7ea1d6.named["bots"] ?? 1);
  var_c3014a1a06716dfe = var_dc2a42c52e7ea1d6.var_3a0bd05c14101c3c.size > 0;

  if(botcount > 1) {
    mode = "queue";
  } else if(!var_c3014a1a06716dfe) {
    mode = "sweep";
  } else {
    mode = "single";
  }

  return {
    #params: var_dc2a42c52e7ea1d6, #botcount: botcount, #arenaindex: arenaindex, #mode: mode
  };
}

function function_90387881666b66a6() {
  function_3abe1f9532a7887b("set cg_drawAutotestResultPanel 0");
  autotests::function_236bde2f214dc486(@ "hash_5fdf364fef6ac4d0", 1);
  autotests::function_236bde2f214dc486(@ "hash_aa5c2e28a06af46", 2);
  self.var_53c60e40354410ab = function_4ef5978f0b0a72be(self.var_dc2a42c52e7ea1d6);

  if(self.var_53c60e40354410ab.mode == "sweep" || self.var_53c60e40354410ab.mode == "queue") {
    autotests::function_236bde2f214dc486(@ "hash_9e49766c62b3af0d", 7200);
    autotests::function_236bde2f214dc486(@ "hash_d391034358a8f258", 60);
    self.var_8b1ba281d4d11a1f = &function_1c38128f794d88c1;
  }

  autotests::function_5c8c87763724c132();
  return true;
}

function function_5c7a3ca5b63a4083() {
  autotests_utility::cleanup();
  player = autotests_utility_player::get_player();
  player playerexitautopilotmode();
  level.var_98e28357ae38339b = undefined;
  self.var_53c60e40354410ab = undefined;
  self.var_8b1ba281d4d11a1f = undefined;
  function_3abe1f9532a7887b("set cg_drawAutotestResultPanel 1");
}

function function_a10f1915e22ab0d4(config) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Has parameter?", self.parameters.size >= 1, "scripts/autotests/mp/autotests_utility_mit.gsc", 450);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  m = function_4ef5978f0b0a72be(self.var_dc2a42c52e7ea1d6);

  if(m.arenaindex >= 0) {
    flags::function_2f3408423ccc9b2e("prematch_done");
  }

  if(m.mode == "sweep" || m.mode == "queue") {
    level.var_98e28357ae38339b = function_67abb87aa75e6351(config);

    if(m.mode == "queue") {
      player = function_e70c153ecbcd28fa();
      var_7a5fc346a2701c29 = [player];

      for(i = 1; i < m.botcount; i++) {
        var_7a5fc346a2701c29[var_7a5fc346a2701c29.size] = namespace_7f6baf0172616aef::function_b04d08d80ae08dcb(player, undefined);
      }

      function_cb6b3721b0ea598e(config, var_7a5fc346a2701c29);

      for(i = 1; i < var_7a5fc346a2701c29.size; i++) {
        var_7a5fc346a2701c29[i] namespace_7f6baf0172616aef::cleanup();
      }
    } else {
      function_baaf06480f31345d(config, function_e70c153ecbcd28fa());
    }

    self.var_28d13cba9347077c = undefined;
    return;
  }

  if(!isDefined(level.var_98e28357ae38339b)) {
    level.var_98e28357ae38339b = function_67abb87aa75e6351(config);
  }

  var_317c145943e8f752 = self.var_dc2a42c52e7ea1d6.var_3a0bd05c14101c3c[0];
  player = function_e70c153ecbcd28fa();
  function_a67501b11baacf96(var_317c145943e8f752, player);
  [[config.var_db86da194d47f8f2]](player, var_317c145943e8f752);
  result = function_62018041898ad91(var_317c145943e8f752);
  function_3ccb8044cdb16827(player, config.var_6b7f0911cb91054a, config.var_7c0ad3ecc4eafdbd, result);
  self.var_28d13cba9347077c = undefined;
}

function private function_1c38128f794d88c1(var_5b14b63ab9876cf1) {
  autotests::function_8829c20450ba3a5(var_5b14b63ab9876cf1);

  if(var_5b14b63ab9876cf1.var_7db5fcd2474f8bcd == 6) {
    autotests::function_f35fc169331592f1(var_5b14b63ab9876cf1);
  }
}

function private function_f6f208f3ba085a91(keys) {
  return autotests::function_d3af680806999308(keys);
}

function function_baaf06480f31345d(config, player) {
  foreach(var_317c145943e8f752 in function_f6f208f3ba085a91(getarraykeys(level.var_98e28357ae38339b))) {
    function_a67501b11baacf96(var_317c145943e8f752, player);
    [[config.var_db86da194d47f8f2]](player, var_317c145943e8f752);
    result = function_62018041898ad91(var_317c145943e8f752);
    function_3ccb8044cdb16827(player, config.var_6b7f0911cb91054a, config.var_7c0ad3ecc4eafdbd, result);
  }
}

function function_cb6b3721b0ea598e(config, bots) {
  level.var_c92998934d6deda0 = function_f6f208f3ba085a91(getarraykeys(level.var_98e28357ae38339b));
  level.var_e330ced85839e497 = 0;

  foreach(bot in bots) {
    thread function_fe42af69647a83df(config, bot);
  }

  while(level.var_c92998934d6deda0.size > 0 || level.var_e330ced85839e497 > 0) {
    waitframe();
  }
}

function private function_fe42af69647a83df(config, player) {
  level.var_e330ced85839e497++;

  while(level.var_c92998934d6deda0.size > 0) {
    var_317c145943e8f752 = level.var_c92998934d6deda0[level.var_c92998934d6deda0.size - 1];
    level.var_c92998934d6deda0[level.var_c92998934d6deda0.size - 1] = undefined;
    function_a67501b11baacf96(var_317c145943e8f752, player);
    [[config.var_db86da194d47f8f2]](player, var_317c145943e8f752);
    result = function_62018041898ad91(var_317c145943e8f752);
    function_3ccb8044cdb16827(player, config.var_6b7f0911cb91054a, config.var_7c0ad3ecc4eafdbd, result);
  }

  level.var_e330ced85839e497--;
}

function function_4895ec4bcf553671(datasets) {
  var_3a0bd05c14101c3c = [];
  named = [];
  var_88974562b3d003ba = "";

  foreach(entry in datasets) {
    parts = strtok(entry, "=");

    if(parts.size >= 2) {
      named[parts[0]] = parts[1];
      var_88974562b3d003ba += "$" + parts[0] + "=" + parts[1];
      continue;
    }

    var_3a0bd05c14101c3c[var_3a0bd05c14101c3c.size] = entry;
  }

  result = spawnStruct();
  result.var_3a0bd05c14101c3c = var_3a0bd05c14101c3c;
  result.named = named;
  result.var_88974562b3d003ba = var_88974562b3d003ba;
  return result;
}

function function_8adc45a70f34952d(count, var_c9ebb6fec968f847, var_beb6c75cc70254c5) {
  lookup = [];

  for(i = 0; i < count; i++) {
    startpos = function_678c93e9fb175063(var_c9ebb6fec968f847, var_beb6c75cc70254c5);
    endpos = function_678c93e9fb175063(var_c9ebb6fec968f847, var_beb6c75cc70254c5);

    if(!isDefined(startpos) || !isDefined(endpos)) {
      continue;
    }

    id = function_dc2e211727d1d124(startpos) + "_to_" + function_dc2e211727d1d124(endpos);
    pair = spawnStruct();
    pair.startpos = startpos;
    pair.endpos = endpos;
    lookup[id] = pair;
  }

  return lookup;
}

function private function_678c93e9fb175063(var_c9ebb6fec968f847, var_beb6c75cc70254c5) {
  if(var_c9ebb6fec968f847 && var_beb6c75cc70254c5) {
    x = randomfloatrange(var_c9ebb6fec968f847[0], var_beb6c75cc70254c5[0]);
    y = randomfloatrange(var_c9ebb6fec968f847[1], var_beb6c75cc70254c5[1]);
    z = level.var_c9730d48ae5087bf ?? 0;
    return getclosestpointonnavmesh((x, y, z));
  }

  return namespace_c54aa8935cdfac9f::function_478281ff275ed942();
}