/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\autotests.gsc
*******************************************/

#using scripts\common\devgui;
#using scripts\common\ui;
#using scripts\common\utility;

#namespace autotests;

function event_handler[testautomation] main() {
  println("<dev string:x24>");
  function_8eef0641957edb3b();
  setDvar(@ "hash_5f4c2159a38c9afb", 0);
  var_6c554ac07503ce35 = function_3b2b53df838586b2();

  foreach(var_c9013fcec75e9584 in var_6c554ac07503ce35) {
    function_22b087cdfaf629d5(var_c9013fcec75e9584);
  }

  level thread function_66fcf46bff9a88e0();
  level thread function_4184173ae2c14c85();
  function_1f47093b7ecb3481();
  ui::lui_registercallback("autotest_restart", &function_7f52319be4466f1e);
  ui::lui_registercallback("autotest_cancel", &function_b641f563c80b54b9);
}

function function_1f47093b7ecb3481() {
  spawns = [];
  var_3aa6d656910f3df7 = utility::getStructArray("gsc_autotest", "script_noteworthy");

  foreach(structspawn in var_3aa6d656910f3df7) {
    spawns[structspawn.targetname] = structspawn.origin;
  }

  if(spawns.size) {
    level.autotests.spawns = spawns;
  }
}

function function_3b2b53df838586b2() {
  if(!isDefined(level.var_6c554ac07503ce35)) {
    level.var_6c554ac07503ce35 = getscriptbundlenames(#"autotestlist");
  }

  return level.var_6c554ac07503ce35;
}

function function_671ab1f2a35d9f3a() {
  if(!isDefined(level.var_dbcfef40078ce311)) {
    level.var_dbcfef40078ce311 = getscriptbundlenames(#"autotest");
  }

  return level.var_dbcfef40078ce311;
}

function function_1539d7ad95693374(targetname) {
  location = level.autotests.spawns[targetname];
  assert(location, "<dev string:x39>" + targetname);
  return location;
}

function event_handler[event_e0c934358b8232d2] function_558f734db23970d8(data) {
  guid = data.guid;

  if(level.var_9627f0f5044283a5[guid]) {
    if(level.var_9627f0f5044283a5[guid].var_d9d64308180f8589) {
      [[level.var_9627f0f5044283a5[guid].var_d9d64308180f8589]](data);
    }

    level.var_9627f0f5044283a5[guid] = undefined;
  }
}

function function_de1badd2671d993d(url, data, callback) {
  thread function_9856c555ae47611b(url, data, callback);
}

function function_9856c555ae47611b(url, data, callback) {
  if(!isDefined(level.var_9627f0f5044283a5)) {
    level.var_9627f0f5044283a5 = [];
  }

  if(!isDefined(level.var_b294132cc89197ee)) {
    level.var_b294132cc89197ee = 0;
  }

  level.var_b294132cc89197ee++;

  while(level.var_9627f0f5044283a5.size >= 32) {
    wait 0.5;
  }

  guid = level.var_b294132cc89197ee;
  request = spawnStruct();
  request.guid = guid;
  request.var_d9d64308180f8589 = callback;
  level.var_9627f0f5044283a5[guid] = request;
  function_51bb4adf849d1242(guid, url, data);
}

function function_f39f8d3fe8cbe912() {
  if(getdvarint(@ "hash_28dfd17294380da3", 1) == 1) {
    return function_515278b2a3cdfb58();
  }

  return 0;
}

function function_b26bb8d4484e1426() {
  var_786aae16f2ad9825 = function_f39f8d3fe8cbe912();

  if(var_786aae16f2ad9825 > level.autotests.var_299b18fe7755901b) {
    level.autotests.var_299b18fe7755901b = var_786aae16f2ad9825;
    return true;
  }

  return false;
}

function function_22b087cdfaf629d5(autotestlist) {
  list = getscriptbundle(autotestlist);
  var_bb4f85830e62412e = function_676f527a957a9500(autotestlist);

  foreach(entry in list.autotest_list) {
    test_ref = getscriptbundlefieldvalue(entry.bundle, #"testref");
    var_b7e05896f5147704 = test_ref;
    test = level.autotests.tests[var_b7e05896f5147704];

    if(isDefined(test)) {
      var_bb4f85830e62412e.autotest_list[var_b7e05896f5147704] = test;
    }
  }
}

function function_af110396fd3e2290(var_b7e05896f5147704, var_24eb0575c80a273f, var_969f89e533b9b62b, var_e04dcc5811a25d64, var_405f27cdbdf53983, var_b22fbfe3f5d8a1be, var_646db331430d11c9, var_fa6302d97c314ff6) {
  function_8eef0641957edb3b();
  assert(isxhash(var_b7e05896f5147704), "<dev string:x56>");
  assert(isxhash(var_24eb0575c80a273f), "<dev string:x8c>");

  if(!isDefined(var_fa6302d97c314ff6)) {
    var_fa6302d97c314ff6 = 0;
  }

  test = spawnStruct();
  test.name = getxhashhexname(var_b7e05896f5147704);

  test.name = getxhashsourcename(var_b7e05896f5147704);

  test.var_24eb0575c80a273f = var_24eb0575c80a273f;
  test.var_b7e05896f5147704 = var_b7e05896f5147704;
  test.trigger_func = var_969f89e533b9b62b;
  test.var_e04dcc5811a25d64 = var_e04dcc5811a25d64;
  test.var_405f27cdbdf53983 = var_405f27cdbdf53983;
  test.var_b22fbfe3f5d8a1be = var_b22fbfe3f5d8a1be;
  test.var_646db331430d11c9 = var_646db331430d11c9;
  test.var_fa6302d97c314ff6 = var_fa6302d97c314ff6;
  level.autotests.tests[var_b7e05896f5147704] = test;
  var_6c554ac07503ce35 = function_3b2b53df838586b2();

  foreach(var_c9013fcec75e9584 in var_6c554ac07503ce35) {
    var_bb4f85830e62412e = level.autotests.var_dc5c2d60123d0b4f[var_c9013fcec75e9584];

    if(isDefined(var_bb4f85830e62412e)) {
      list = getscriptbundle(var_c9013fcec75e9584);

      foreach(entry in list.autotest_list) {
        test_ref = getscriptbundlefieldvalue(entry.bundle, #"testref");

        if(test_ref == var_b7e05896f5147704) {
          if(!isDefined(var_bb4f85830e62412e.autotest_list[var_b7e05896f5147704])) {
            var_bb4f85830e62412e.autotest_list[var_b7e05896f5147704] = test;
          }
        }
      }
    }
  }

  var_dbcfef40078ce311 = function_671ab1f2a35d9f3a();

  foreach(var_b86a5b100749e9d8 in var_dbcfef40078ce311) {
    var_90c3058df61e49ab = getscriptbundlefieldvalues(var_b86a5b100749e9d8, [#"testref", #"hash_2040eec188988745", #"devguicat"]);

    if(var_90c3058df61e49ab.testref == var_b7e05896f5147704) {
      level.autotests.var_c6bf0f71e88fe202.var_1d8d80170c7591b[var_b7e05896f5147704] = var_b86a5b100749e9d8;

      if(var_90c3058df61e49ab.var_2b2d5b7c209f1772 == 1) {
        var_fb2441f3e04ff1cc = undefined;

        if(var_90c3058df61e49ab.devguicat == "<dev string:xc3>") {
          var_fb2441f3e04ff1cc = 2;
          devgui::function_9082edeb5db93280("<dev string:xc8>");
        } else {
          var_9c46d6ca6b555e74 = strtok(var_90c3058df61e49ab.devguicat, "<dev string:xd1>");
          var_151fd3ca1c6d848f = "<dev string:xc8>";

          foreach(split in var_9c46d6ca6b555e74) {
            var_151fd3ca1c6d848f += split + "<dev string:xd3>";
            var_fb2441f3e04ff1cc = 2;
          }

          devgui::function_9082edeb5db93280(var_151fd3ca1c6d848f);
        }

        devgui::function_cd4e263c1f3018ae(test.name, "<dev string:xd7>" + getxhashsourcename(var_90c3058df61e49ab.testref), &function_e6567dd848ec73ae, 1, var_fb2441f3e04ff1cc);
        devgui::function_77df7fe7dd273e10();
      }
    }
  }

  return test;
}

function function_2b1669f460673b34(var_e59cabf6164b2f93, test_name, category, trigger_func, var_e04dcc5811a25d64, var_405f27cdbdf53983, var_fa6302d97c314ff6) {
  test = function_af110396fd3e2290(test_name, category, trigger_func, var_e04dcc5811a25d64, var_405f27cdbdf53983, var_fa6302d97c314ff6);

  if(!isDefined(test)) {
    return;
  }

  function_8eef0641957edb3b();
  var_bb4f85830e62412e = function_676f527a957a9500(var_e59cabf6164b2f93);
  var_bb4f85830e62412e.autotest_list[test.var_b7e05896f5147704] = test;
}

function function_b6d1ca589de535a4(var_226234d9282b67f1, var_b22fbfe3f5d8a1be, var_a1bbdb043be1f7b0, var_898ecb8b97918a17) {
  var_b1b414cb0861bf91 = function_e8ac7fa1b7e36705(var_226234d9282b67f1);

  foreach(bundle_ref in var_b1b414cb0861bf91) {
    function_c8696c8580a36a8a(bundle_ref, var_b22fbfe3f5d8a1be, var_a1bbdb043be1f7b0, var_898ecb8b97918a17);
  }
}

function function_8037d0283ed66d77(var_226234d9282b67f1, var_e64e8709107d3e9c) {
  var_b1b414cb0861bf91 = function_e8ac7fa1b7e36705(var_226234d9282b67f1);

  foreach(bundle_ref in var_b1b414cb0861bf91) {
    function_e4c8599adaf3a98(bundle_ref, var_e64e8709107d3e9c);
  }
}

function function_c8696c8580a36a8a(var_b7e05896f5147704, var_b22fbfe3f5d8a1be, var_a1bbdb043be1f7b0, var_898ecb8b97918a17) {
  test = level.autotests.tests[var_b7e05896f5147704];

  if(!isDefined(test)) {
    assertmsg("<dev string:xdd>" + var_b7e05896f5147704);
    return;
  }

  test.var_b22fbfe3f5d8a1be = var_b22fbfe3f5d8a1be;
  test.var_a1bbdb043be1f7b0 = var_a1bbdb043be1f7b0;
  test.var_898ecb8b97918a17 = var_898ecb8b97918a17;
}

function function_a8e1372b038cc18b(var_b7e05896f5147704, var_842c74925f253023) {
  test = level.autotests.tests[var_b7e05896f5147704];

  if(!isDefined(test)) {
    assertmsg("<dev string:x117>" + var_b7e05896f5147704);
    return;
  }

  test.var_842c74925f253023 = var_842c74925f253023;
}

function function_e4c8599adaf3a98(var_b7e05896f5147704, var_e71386333bb4c227) {
  test = level.autotests.tests[var_b7e05896f5147704];

  if(!isDefined(test)) {
    assertmsg("<dev string:x150>" + var_b7e05896f5147704);
    return;
  }

  test.var_e64e8709107d3e9c = var_e71386333bb4c227;
}

function function_6aa62ac8ca7fface(var_e025d9102f941eb4) {
  newstr = "";

  for(i = 0; i < var_e025d9102f941eb4.size; i++) {
    if(var_e025d9102f941eb4[i] == "\\") {
      newstr += "/";
      continue;
    }

    newstr += var_e025d9102f941eb4[i];
  }

  return newstr;
}

function function_408dc80eefa6b939(var_226234d9282b67f1, var_24eb0575c80a273f, var_969f89e533b9b62b, var_e04dcc5811a25d64, var_405f27cdbdf53983, var_b22fbfe3f5d8a1be, var_864acd96a11bfce3, var_fa6302d97c314ff6) {
  var_b1b414cb0861bf91 = function_e8ac7fa1b7e36705(var_226234d9282b67f1);

  foreach(bundle_ref in var_b1b414cb0861bf91) {
    function_af110396fd3e2290(bundle_ref, var_24eb0575c80a273f, var_969f89e533b9b62b, var_e04dcc5811a25d64, var_405f27cdbdf53983, var_b22fbfe3f5d8a1be, var_864acd96a11bfce3, var_fa6302d97c314ff6);
  }
}

function function_e8ac7fa1b7e36705(var_226234d9282b67f1) {
  var_b1b414cb0861bf91 = [];
  var_dbcfef40078ce311 = function_671ab1f2a35d9f3a();
  var_172bb4215919b20d = function_6aa62ac8ca7fface(var_226234d9282b67f1);

  foreach(bundle_name in var_dbcfef40078ce311) {
    var_83443779332bd50e = getscriptbundlefieldvalue(bundle_name, #"scriptfilename");

    if(var_83443779332bd50e && function_6aa62ac8ca7fface(var_83443779332bd50e) == var_172bb4215919b20d) {
      test_ref = getscriptbundlefieldvalue(bundle_name, #"testref");
      var_b1b414cb0861bf91[var_b1b414cb0861bf91.size] = test_ref;
    }
  }

  return var_b1b414cb0861bf91;
}

function function_7e5880a960bfb79c(var_b7e05896f5147704) {
  assert(isxhash(var_b7e05896f5147704), "<dev string:x18a>");
  return getscriptbundle(level.autotests.var_c6bf0f71e88fe202.var_1d8d80170c7591b[var_b7e05896f5147704]);
}

function function_41b85fc97bb5520(var_b7e05896f5147704, fields) {
  assert(isxhash(var_b7e05896f5147704), "<dev string:x18a>");
  return getscriptbundlefieldvalues(level.autotests.var_c6bf0f71e88fe202.var_1d8d80170c7591b[var_b7e05896f5147704], fields);
}

function devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:xc8>");
  devgui::function_cd4e263c1f3018ae("<dev string:x1b8>", "<dev string:x1d1>", &function_9b36302e7032ffa0, 1, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x1e4>", "<dev string:x1f1>", &function_7f52319be4466f1e, 1, 0);
  devgui::function_77df7fe7dd273e10();
}

function function_e2b70e08c303f07d(var_165c2e9d4daac38e, autotestlist) {
  foreach(index, var_4912987fbf96ec8e in autotestlist.autotest_list) {
    test_name = getxhashsourcename(index);
    devgui::function_cd4e263c1f3018ae(var_165c2e9d4daac38e + test_name, "<dev string:xd7>" + test_name, &function_e6567dd848ec73ae, 1);
  }
}

function function_9b36302e7032ffa0(params) {
  setDvar(@ "hash_e6a6a24d8a119b67", "<dev string:x1fe>");
}

function function_e6567dd848ec73ae(params) {
  test_ref = params[0];

  if(isDefined(test_ref)) {
    if(isDefined(level.autotests.var_2d8db9854390eecd) && !utility::flag("<dev string:x200>")) {
      function_503a7ffab62dbe89("<dev string:x20e>" + function_efe8f0d6046639b5() + "<dev string:x21d>");
      return;
    }

    setDvar(@ "hash_4d688a56aca36cec", test_ref);
  }
}

function function_b641f563c80b54b9(params) {
  setDvar(@ "hash_e6a6a24d8a119b67", "1");
}

function function_7f52319be4466f1e(params) {
  thread function_c5f687df1afb4c22();
}

function function_c5f687df1afb4c22() {
  test = level.autotests.var_2d8db9854390eecd.test;

  if(!test || !test.name) {
    return;
  }

  if(!level.autotests.var_2d8db9854390eecd.cleaned_up || !utility::flag("test_finished")) {
    setDvar(@ "hash_e6a6a24d8a119b67", "1");

    while(!level.autotests.var_2d8db9854390eecd.cleaned_up || !utility::flag("test_finished")) {
      waitframe();
    }
  }

  setDvar(@ "hash_4d688a56aca36cec", test.name);
}

function function_375124f1db824f72() {
  utility::flag_wait("shared_functions_initialized");

  if(utility::ismp()) {
    while(!isDefined(level.mapname)) {
      waitframe();
    }

    return;
  }

  if(utility::issp()) {
    while(!isDefined(level.start_functions)) {
      waitframe();
    }
  }
}

function function_d3af680806999308(parameters) {
  if(getdvarint(@ "hash_ff4f994aaf503b96", 0) == 1) {
    parameters = arrayrandomize(parameters);
  }

  var_dc0e22b8415c9745 = getdvarint(@ "hash_490bdbbd3907ce3", 0);

  if(var_dc0e22b8415c9745 > 0 && var_dc0e22b8415c9745 < parameters.size) {
    var_691de2a265b9a8e2 = [];

    foreach(parameter in parameters) {
      if(var_691de2a265b9a8e2.size >= var_dc0e22b8415c9745) {
        break;
      }

      var_691de2a265b9a8e2[var_691de2a265b9a8e2.size] = parameter;
    }

    return var_691de2a265b9a8e2;
  }

  return parameters;
}

function private function_66fcf46bff9a88e0() {
  self notify(#"hash_e9fd047651efb34c");
  self endon(#"hash_e9fd047651efb34c");
  function_375124f1db824f72();

  devgui_init();

  setDvar(@ "hash_5f4c2159a38c9afb", 1);

  while(true) {
    var_63f467530e83a943 = getDvar(@ "hash_4d688a56aca36cec", "");

    if(var_63f467530e83a943 != "") {
      setDvar(@ "hash_c83d6301d877708f", -1);
      function_ee47060132a48e();
      tests = strtok(var_63f467530e83a943, ",");

      foreach(test_name in tests) {
        var_4fb54378fe1a33fd = function_2c1ef9ead730c506(test_name);

        if(!var_4fb54378fe1a33fd) {
          function_503a7ffab62dbe89("[TEST]Test not found name " + test_name);
          function_b51e65cb99e65929(test_name);
          function_1818d16bc79dc454(test_name, 4);
        }
      }

      setDvar(@ "hash_c83d6301d877708f", function_6f677e2957cdc018().var_7db5fcd2474f8bcd);
      setDvar(@ "hash_4d688a56aca36cec", "");
    }

    wait 1;
  }
}

function private function_4184173ae2c14c85() {
  self notify(#"hash_666f4584ffa98b9a");
  self endon(#"hash_666f4584ffa98b9a");

  while(true) {
    var_63f467530e83a943 = getDvar(@ "hash_e6a6a24d8a119b67", "");

    if(var_63f467530e83a943 != "") {
      if(!isDefined(level.autotests.var_2d8db9854390eecd.var_7db5fcd2474f8bcd)) {
        level.autotests.var_2d8db9854390eecd.ignore_cleanup = 0;
        utility::flag_set("test_canceled");
        utility::flag_set("test_finished");
      }

      setDvar(@ "hash_e6a6a24d8a119b67", "");
    }

    wait 1;
  }
}

function private function_c8e7ab8960e3e0ef() {
  if(level.autotests.var_2d8db9854390eecd) {
    if(!isDefined(level.autotests.var_2d8db9854390eecd.var_7db5fcd2474f8bcd)) {
      level.autotests.var_2d8db9854390eecd.ignore_cleanup = 0;
      utility::flag_set("test_finished");
      return;
    }

    if(!level.autotests.var_2d8db9854390eecd.cleaned_up) {
      function_4e98faed58c69131();
    }
  }
}

function function_b189f3c3d4ebcbfb(var_69231c3b36769e5c) {
  var_6819e2afcb698421 = [];

  for(i = 0; i < var_69231c3b36769e5c.size; i++) {
    var_6819e2afcb698421[var_6819e2afcb698421.size] = var_69231c3b36769e5c[i].var_7db5fcd2474f8bcd;
  }

  return function_1476fcd649055db(var_6819e2afcb698421);
}

function function_1476fcd649055db(var_6819e2afcb698421) {
  var_8c96196dc713d98b = var_6819e2afcb698421.size;

  if(var_8c96196dc713d98b == 0) {
    return 4;
  }

  var_d23f10e6f3bf9a8e = 1;

  for(i = 1; i < var_8c96196dc713d98b; i++) {
    if(var_6819e2afcb698421[i - 1] != var_6819e2afcb698421[i]) {
      var_d23f10e6f3bf9a8e = 0;
      break;
    }
  }

  if(var_d23f10e6f3bf9a8e) {
    return var_6819e2afcb698421[0];
  }

  var_ba85d1ded790208d = var_6819e2afcb698421[0];

  for(i = 1; i < var_8c96196dc713d98b; i++) {
    var_ba85d1ded790208d = function_eece3a7159ddef6e(var_6819e2afcb698421[i], var_ba85d1ded790208d);
  }

  return var_ba85d1ded790208d;
}

function function_eece3a7159ddef6e(result, var_30acfa4790bb45a8) {
  var_baaeeda3d1162a1c = function_ef5dd510736080b3(result);
  var_bc6aa478978f10f9 = function_ef5dd510736080b3(var_30acfa4790bb45a8);
  return var_baaeeda3d1162a1c >= var_bc6aa478978f10f9 ? result : var_30acfa4790bb45a8;
}

function function_ef5dd510736080b3(var_e0643153a905428) {
  switch (var_e0643153a905428) {
    case 10:
    case -1:
      return 0;
    case 0:
    case 5:
      return 1;
    case 1:
      return 2;
    case 2:
    case 3:
    case 6:
    case 8:
      return 3;
    case 4:
    case 7:
      return 4;
    default:
      return 0;
  }
}

function function_da7389a0e24bd0cc(var_e0643153a905428) {
  switch (var_e0643153a905428) {
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
    case 7:
    case 8:
    case -2:
      return 1;
    default:
      return 0;
  }
}

function function_a783724da973fa04(var_e04dcc5811a25d64, var_a1bbdb043be1f7b0) {
  level endon(#"hash_929025182db8b090");
  utility::flag_clear("setup_finished");

  if(!level.autotests.var_2d8db9854390eecd.var_a013a9f134fe764a) {
    level.autotests.var_beb62c0d6c43d463 = level.autotests.var_2d8db9854390eecd[[var_e04dcc5811a25d64]]();
  }

  if(utility::flag("test_assert") || utility::flag("test_finished")) {
    level.autotests.var_beb62c0d6c43d463 = 0;
  }

  if(level.autotests.var_beb62c0d6c43d463 && var_a1bbdb043be1f7b0) {
    level.autotests.var_beb62c0d6c43d463 = level.autotests.var_2d8db9854390eecd[[var_a1bbdb043be1f7b0]]();
  }

  utility::flag_set("setup_finished");
}

function function_5c8c87763724c132() {
  if(level.players.size > 0) {
    return true;
  } else {
    level waittill(#"player_spawned");
  }

  return true;
}

function private function_3313b86577fd7249() {
  self notify(#"hash_fecf2d755182fa22");
  self endon(#"hash_fecf2d755182fa22");
  enabled = getdvarint(@ "hash_9b96770c4ca977d9", 0);

  while(enabled) {
    if(level.autotests.var_c6bf0f71e88fe202.results.size > 0) {
      var_475869f390e8f7f9 = level.autotests.var_2d8db9854390eecd.var_475869f390e8f7f9;

      if(var_475869f390e8f7f9) {
        wait 2;
        continue;
      }

      xpos = getdvarint(@ "hash_aa14ea8c850eb271", 400);
      ypos = 160;
      var_841b55e6a5ef2559 = 35;
      size = 2;
      printtoscreen2d(xpos, ypos, "<dev string:x235>" + level.autotests.var_c6bf0f71e88fe202.results.size + "<dev string:x237>" + function_efe8f0d6046639b5(), (1, 1, 1), 2);
      ypos += var_841b55e6a5ef2559;
      var_69231c3b36769e5c = function_47d83c11a21b624e();
      end_index = var_69231c3b36769e5c.size - 1;
      var_ca99c6e6aa700719 = 6;
      current_index = end_index - var_ca99c6e6aa700719;

      if(current_index < 0) {}

      for(current_index = 0; current_index <= end_index; current_index++) {
        var_d0d759f5e4d9396e = var_69231c3b36769e5c[current_index];
        var_152e5021b01d7bbc = function_332c11e6bdc96288(var_d0d759f5e4d9396e) + var_d0d759f5e4d9396e.var_6709691282a42b2b + (var_d0d759f5e4d9396e.asset.size > 0 ? "<dev string:x235>" + var_d0d759f5e4d9396e.asset + "<dev string:x237>" : "<dev string:x239>");
        printtoscreen2d(xpos, ypos, var_152e5021b01d7bbc, function_8997883e52c2736e(var_d0d759f5e4d9396e), size);
        ypos += var_841b55e6a5ef2559;
      }

      if(level.autotests.var_c6bf0f71e88fe202.var_cd168e2e3fc27659.size > 0) {
        foreach(function_name in level.autotests.var_c6bf0f71e88fe202.var_cd168e2e3fc27659) {
          printtoscreen2d(xpos, ypos, "<dev string:x23a>" + function_name, (0.5, 0.5, 0.5), size);
          ypos += var_841b55e6a5ef2559;
        }
      }

      waitframe();
    }
  }
}

function function_b51e65cb99e65929(test_name, test_index, var_30020a68a56337da) {
  level notify(#"hash_b8bcec59357ac1e1", test_name);
  function_503a7ffab62dbe89("[TEST]Started test: " + test_name);
  sendautotestmsg("event|start|name|" + test_name);
  var_3c5c8f0f5ee85b66 = "";

  if(var_30020a68a56337da && test_index >= 0) {
    var_6244414a781ad689 = test_index + 1;
    var_3c5c8f0f5ee85b66 = "[" + var_6244414a781ad689 + "/" + var_30020a68a56337da + "]";
  } else {
    var_3c5c8f0f5ee85b66 = "[" + level.autotests.var_c6bf0f71e88fe202.results.size + "]";
  }

  function_3d4fed8635235eb3(var_3c5c8f0f5ee85b66 + test_name, "[TEST]");
  level.autotests.var_c6bf0f71e88fe202.var_9f7ebd899c36269d = gettime();
  utility::flag_clear("test_canceled");
  utility::flag_clear("test_assert");
  utility::flag_clear("test_finished");
  dlog_recordevent("dlog_event_automation_gsctest_start", ["test_name", test_name, "test_additional_info", function_f72bf92c2c5952cc()]);
  function_b26bb8d4484e1426();
  level.autotests.var_c6bf0f71e88fe202.results[level.autotests.var_c6bf0f71e88fe202.results.size] = [];
  level.autotests.var_c6bf0f71e88fe202.var_93e9a00151504cd2[level.autotests.var_c6bf0f71e88fe202.var_93e9a00151504cd2.size] = test_name;

  thread function_3313b86577fd7249();

  if(getdvarint(@ "hash_736ada3bc2c6d246", 0) == 1) {
    function_503a7ffab62dbe89("<dev string:x249>");
    adddebugcommand("<dev string:x288>");
  }
}

function function_9c128dad47ab53ab(var_82a5f7ca7d359490, var_e0643153a905428) {
  return function_e496a326e5d58a25(var_82a5f7ca7d359490, var_e0643153a905428);
}

function function_1818d16bc79dc454(var_82a5f7ca7d359490, var_e0643153a905428, test) {
  if(!isDefined(var_e0643153a905428)) {
    assertmsg("<dev string:x298>" + (var_82a5f7ca7d359490 ?? "<dev string:x239>") + "<dev string:x2a9>");
    var_e0643153a905428 = 1;
  } else if(!isDefined(test)) {
    if(var_e0643153a905428 == 0) {
      var_e0643153a905428 = -2;
    }
  } else {
    var_3fa19d8f971b2fac = function_47d83c11a21b624e();
    var_6602498607c739aa = istrue(test.var_fa6302d97c314ff6);

    if((var_6602498607c739aa || var_3fa19d8f971b2fac.size > 0) && !function_da7389a0e24bd0cc(var_e0643153a905428)) {
      var_2a06201d70dbf36a = function_b189f3c3d4ebcbfb(var_3fa19d8f971b2fac);
      var_e0643153a905428 = function_eece3a7159ddef6e(var_2a06201d70dbf36a, var_e0643153a905428);
    }
  }

  var_e0643153a905428 = function_9c128dad47ab53ab(var_82a5f7ca7d359490, var_e0643153a905428);
  utility::flag_set("test_finished");
  test_duration_seconds = (gettime() - level.autotests.var_c6bf0f71e88fe202.var_9f7ebd899c36269d) / 1000;
  var_fef04bc695325fb5 = function_73132072e5b57de2(var_e0643153a905428);
  function_503a7ffab62dbe89("[TEST]Finished test: " + var_82a5f7ca7d359490 + " result " + var_fef04bc695325fb5 + " in " + test_duration_seconds + " seconds");
  sendautotestmsg("event|end|name|" + var_82a5f7ca7d359490 + "|test_case_result|" + var_e0643153a905428);
  dlog_recordevent("dlog_event_automation_gsctest_end", ["test_name", var_82a5f7ca7d359490, "test_duration_seconds", test_duration_seconds, "test_result", var_fef04bc695325fb5, "test_additional_info", function_f72bf92c2c5952cc()]);
}

function function_526731d23b8f63b0(text) {
  return isxhash(text) ? text : getxhash(text);
}

function function_2c1ef9ead730c506(test_name) {
  var_51f2fb6bd8a20fdc = function_418560fba4a02363(test_name);

  if(isDefined(var_51f2fb6bd8a20fdc.test) && isDefined(var_51f2fb6bd8a20fdc.test.trigger_func)) {
    function_f37f1566a230a941(var_51f2fb6bd8a20fdc);
    return true;
  } else {
    var_572c35e46f3ed081 = isxhash(test_name) ? test_name : hashcat(%"hash_4ccbd4c240f98b31", test_name);
    var_214ef3eb8b975222 = getscriptbundle(var_572c35e46f3ed081);

    if(isDefined(var_214ef3eb8b975222)) {
      foreach(test in var_214ef3eb8b975222.autotest_list) {
        test_ref = getscriptbundlefieldvalue(test.bundle, #"testref");
        var_51f2fb6bd8a20fdc.var_aa4e05006d1efe15 = test_ref;
        var_51f2fb6bd8a20fdc.test = level.autotests.tests[test_ref];
        function_f37f1566a230a941(var_51f2fb6bd8a20fdc);
        wait 1;
      }

      return true;
    }
  }

  return false;
}

function function_9d33f5ee14d8c65d() {
  level endon(#"hash_25d3074aa8a80d9b");
  println("<dev string:x2db>");
  test = level.autotests.var_2d8db9854390eecd.test;
  level.autotests.var_2d8db9854390eecd.var_7db5fcd2474f8bcd = undefined;
  level.autotests.var_2d8db9854390eecd.var_7db5fcd2474f8bcd = level.autotests.var_2d8db9854390eecd[[test.trigger_func]]();
  utility::flag_set("test_finished");
}

function private function_297c63dd38a10bbb(test, var_dc2a42c52e7ea1d6) {
  if(!isDefined(test.var_e64e8709107d3e9c)) {
    return false;
  }

  var_6fedd65efbb9043f = test[[test.var_e64e8709107d3e9c]](var_dc2a42c52e7ea1d6);

  if(var_6fedd65efbb9043f) {
    function_503a7ffab62dbe89("[TEST] Startup parameters triggered map restart for " + test.name);
    adddebugcommand("map_restart");
    wait 5;
    return true;
  }

  return false;
}

function function_418560fba4a02363(parameter) {
  var_51f2fb6bd8a20fdc = spawnStruct();
  parameters = function_4c9832f972f3a1aa(parameter);
  var_4ffd9546de61bc2b = strtok(parameters[0], "&");
  var_51f2fb6bd8a20fdc.test_name = var_4ffd9546de61bc2b[0];
  var_51f2fb6bd8a20fdc.var_aa4e05006d1efe15 = function_526731d23b8f63b0(var_51f2fb6bd8a20fdc.test_name);
  var_51f2fb6bd8a20fdc.test = level.autotests.tests[var_51f2fb6bd8a20fdc.var_aa4e05006d1efe15];
  parameters[0] = undefined;

  if(isint(0)) {
    function_cdc669dbc8ea2101(parameters);
  }

  var_51f2fb6bd8a20fdc.parameters = parameters;
  var_51f2fb6bd8a20fdc.var_dc2a42c52e7ea1d6 = function_43a155ce6b5cbd7d(parameters);
  var_4ffd9546de61bc2b[0] = undefined;

  if(isint(0)) {
    function_cdc669dbc8ea2101(var_4ffd9546de61bc2b);
  }

  var_51f2fb6bd8a20fdc.datasets = var_4ffd9546de61bc2b;

  if(var_51f2fb6bd8a20fdc.datasets.size == 0) {
    var_aa4e05006d1efe15 = function_526731d23b8f63b0(var_51f2fb6bd8a20fdc.test_name);
    bundle = function_7e5880a960bfb79c(var_aa4e05006d1efe15);

    if(bundle) {
      foreach(dataset in bundle.datasets) {
        var_51f2fb6bd8a20fdc.datasets[var_51f2fb6bd8a20fdc.datasets.size] = dataset.ref;
      }
    }
  }

  var_51f2fb6bd8a20fdc.var_875fc462a0bca171 = function_32c5b799e250baf0(var_51f2fb6bd8a20fdc.datasets);
  return var_51f2fb6bd8a20fdc;
}

function function_4c9832f972f3a1aa(parameter) {
  return strtok(parameter, "+" + "$");
}

function function_32c5b799e250baf0(entries) {
  result = spawnStruct();
  result.var_3a0bd05c14101c3c = [];
  result.named = [];
  result.var_88974562b3d003ba = "";

  if(!isDefined(entries)) {
    return result;
  }

  foreach(entry in entries) {
    var_9fb8a2f8fcc2893b = strtok(entry, "=");

    if(var_9fb8a2f8fcc2893b.size >= 2) {
      result.named[var_9fb8a2f8fcc2893b[0]] = var_9fb8a2f8fcc2893b[1];
      result.var_88974562b3d003ba += "$" + var_9fb8a2f8fcc2893b[0] + "=" + var_9fb8a2f8fcc2893b[1];
      continue;
    }

    result.var_3a0bd05c14101c3c[result.var_3a0bd05c14101c3c.size] = entry;
  }

  return result;
}

function function_43a155ce6b5cbd7d(parameters) {
  result = function_32c5b799e250baf0(parameters);
  return result;
}

function function_f37f1566a230a941(var_51f2fb6bd8a20fdc) {
  test = var_51f2fb6bd8a20fdc.test;

  if(function_39ea215b37d43eea()) {
    function_b51e65cb99e65929(test.name);
    function_1818d16bc79dc454(function_efe8f0d6046639b5(), 5, test);
    return;
  }

  if(function_297c63dd38a10bbb(test, var_51f2fb6bd8a20fdc.var_dc2a42c52e7ea1d6)) {
    return 1;
  }

  if(level.autotests.var_2d8db9854390eecd && function_21f7684714a50f7c(test) && !level.autotests.var_2d8db9854390eecd.cleaned_up) {
    function_4e98faed58c69131();
  }

  if(var_51f2fb6bd8a20fdc.parameters.size > 0) {
    skip_setup = level.autotests.var_2d8db9854390eecd && !function_21f7684714a50f7c(test) && !level.autotests.var_2d8db9854390eecd.cleaned_up;
    var_e42dd8881c260dae = getdvarint(@ "hash_1071f3d5b9959481", 0);
    var_6215722f17bd40e9 = function_c6d65df7856c5af(test, var_51f2fb6bd8a20fdc.parameters, var_51f2fb6bd8a20fdc.var_dc2a42c52e7ea1d6, var_51f2fb6bd8a20fdc.datasets, skip_setup, var_e42dd8881c260dae, undefined, undefined);
    function_120552b5537bff8c(var_6215722f17bd40e9);
    return;
  }

  parameters = function_acf2e4dae00bfaa0(test, var_51f2fb6bd8a20fdc);

  if(isDefined(parameters)) {
    if(parameters.size == 0) {
      function_b51e65cb99e65929(test.name);
      function_1818d16bc79dc454(function_efe8f0d6046639b5(), 5, test);
      return;
    }

    for(index = 0; index < parameters.size; index++) {
      parameter = parameters[index];
      skip_setup = index != 0;
      var_e42dd8881c260dae = index != parameters.size - 1;
      var_7de83557893008e3 = function_4c9832f972f3a1aa(parameter);
      var_f42131b306f25ae9 = function_43a155ce6b5cbd7d(var_7de83557893008e3);
      var_6215722f17bd40e9 = function_c6d65df7856c5af(test, var_7de83557893008e3, var_f42131b306f25ae9, var_51f2fb6bd8a20fdc.datasets, skip_setup, var_e42dd8881c260dae, index, parameters.size);
      function_120552b5537bff8c(var_6215722f17bd40e9);

      if(utility::flag("test_canceled")) {
        function_4e98faed58c69131();
        break;
      }
    }

    return;
  }

  var_6215722f17bd40e9 = function_c6d65df7856c5af(test, undefined, function_43a155ce6b5cbd7d(undefined), undefined, undefined, undefined, undefined, undefined);
  function_120552b5537bff8c(var_6215722f17bd40e9);
}

function private function_c6d65df7856c5af(test, parameters, var_dc2a42c52e7ea1d6, datasets, var_a013a9f134fe764a, ignore_cleanup, test_index, var_30020a68a56337da) {
  var_6215722f17bd40e9 = spawnStruct();
  var_6215722f17bd40e9.test = test;
  var_6215722f17bd40e9.parameters = parameters;
  var_6215722f17bd40e9.var_dc2a42c52e7ea1d6 = var_dc2a42c52e7ea1d6;
  var_6215722f17bd40e9.datasets = datasets;
  var_6215722f17bd40e9.var_a013a9f134fe764a = var_a013a9f134fe764a;
  var_6215722f17bd40e9.ignore_cleanup = ignore_cleanup;
  var_6215722f17bd40e9.test_index = test_index;
  var_6215722f17bd40e9.var_30020a68a56337da = var_30020a68a56337da;
  return var_6215722f17bd40e9;
}

function private function_5fcd1d9b14295549(var_6215722f17bd40e9) {
  testname = var_6215722f17bd40e9.test.name;

  if(var_6215722f17bd40e9.datasets || var_6215722f17bd40e9.parameters) {
    testname += "[";

    if(isDefined(var_6215722f17bd40e9.datasets) && var_6215722f17bd40e9.datasets.size > 0) {
      testname += "&" + var_6215722f17bd40e9.datasets[0];
    }

    if(isDefined(var_6215722f17bd40e9.parameters) && var_6215722f17bd40e9.parameters.size > 0) {
      testname += "$" + function_587c2ec1cb79fa6e(var_6215722f17bd40e9.parameters[0]);

      for(i = 1; i < var_6215722f17bd40e9.parameters.size; i++) {
        testname += "$" + function_587c2ec1cb79fa6e(var_6215722f17bd40e9.parameters[i]);
      }
    }

    testname += "]";
  }

  return testname;
}

function private function_120552b5537bff8c(var_6215722f17bd40e9) {
  test = var_6215722f17bd40e9.test;
  parameters = var_6215722f17bd40e9.parameters;
  var_dc2a42c52e7ea1d6 = var_6215722f17bd40e9.var_dc2a42c52e7ea1d6;
  datasets = var_6215722f17bd40e9.datasets;
  var_a013a9f134fe764a = var_6215722f17bd40e9.var_a013a9f134fe764a;
  ignore_cleanup = var_6215722f17bd40e9.ignore_cleanup;
  test_index = var_6215722f17bd40e9.test_index;
  var_30020a68a56337da = var_6215722f17bd40e9.var_30020a68a56337da;
  testname = function_5fcd1d9b14295549(var_6215722f17bd40e9);
  function_b51e65cb99e65929(testname, test_index, var_30020a68a56337da);
  function_2aed5ef1cab442f2(test);
  InvalidOpCode(0x44);
}

function private function_a79f786388e257d8(test) {
  if(!isDefined(test.var_842c74925f253023)) {
    return;
  }

  var_89634dced85d4ec1 = level.onmaprestart;
  level.autotests.var_2d8db9854390eecd.var_422d1257ba7b7a66 = var_89634dced85d4ec1;
  level.autotests.var_2d8db9854390eecd.var_1d93cbeafcb731e4 = test.var_842c74925f253023;
  level.onmaprestart = &onmaprestart;
  function_503a7ffab62dbe89("[TEST] onMapRestart hook installed for " + test.name);
}

function private onmaprestart() {
  InvalidOpCode(0x44, 1);
}

function private function_857c95e0166e27d3() {
  var_89634dced85d4ec1 = level.autotests.var_2d8db9854390eecd.var_422d1257ba7b7a66;

  if(isDefined(var_89634dced85d4ec1)) {
    level.onmaprestart = var_89634dced85d4ec1;
  } else {
    level.onmaprestart = undefined;
  }

  function_503a7ffab62dbe89("[TEST] onMapRestart hook restored/cleared");
}

function private function_4e98faed58c69131() {
  function_857c95e0166e27d3();
  var_405f27cdbdf53983 = level.autotests.var_2d8db9854390eecd.test.var_405f27cdbdf53983;

  if(var_405f27cdbdf53983) {
    println("<dev string:x2fc>");
    function_4ddb63d6ba60493b("Cleaning up");
    var_e0643153a905428 = level.autotests.var_2d8db9854390eecd[[var_405f27cdbdf53983]]() ?? 0;
    var_e0643153a905428 = function_e496a326e5d58a25("Cleaning up", var_e0643153a905428, undefined, undefined, "scripts/autotests/autotests.gsc", 1304);
    function_6bea76bb2060a98a("Cleaning up");
    function_fd908a9139754710(var_e0643153a905428);
  }

  level.autotests.var_2d8db9854390eecd.cleaned_up = 1;
  function_70d0ef3d99591257();
}

function function_1363944e71b914cd(var_e04dcc5811a25d64, var_a1bbdb043be1f7b0) {
  level thread function_a783724da973fa04(var_e04dcc5811a25d64, var_a1bbdb043be1f7b0);
  var_52f3847499357436 = getdvarint(@ "hash_2bb0e3f2696dfe42", 240);
  utility::flag_wait_or_timeout("setup_finished", var_52f3847499357436);

  if(!utility::flag("setup_finished")) {
    level notify(#"hash_929025182db8b090");
    level.autotests.var_beb62c0d6c43d463 = 0;
    function_1818d16bc79dc454(function_efe8f0d6046639b5(), 2);
    return;
  }

  if(!level.autotests.var_beb62c0d6c43d463) {
    function_1818d16bc79dc454(function_efe8f0d6046639b5(), 3);
  }
}

function function_39ea215b37d43eea() {
  var_bb021a31d0e3a2a8 = getdvarint(@ "hash_cbaf3c8bc5a0dca5", -1);

  if(var_bb021a31d0e3a2a8 >= 0) {
    var_aab5cdb9b82b01de = 0;

    foreach(var_69231c3b36769e5c in level.autotests.var_c6bf0f71e88fe202.results) {
      var_3d79a896e0dcbfef = function_b189f3c3d4ebcbfb(var_69231c3b36769e5c);

      if(var_3d79a896e0dcbfef == 1 || var_3d79a896e0dcbfef == 6) {
        var_aab5cdb9b82b01de++;
      }
    }

    if(var_aab5cdb9b82b01de > var_bb021a31d0e3a2a8) {
      function_503a7ffab62dbe89("[TEST]failcount (" + var_aab5cdb9b82b01de + ") > scr_autotest_maxfail(" + var_bb021a31d0e3a2a8 + "), skipping test");
      return true;
    }
  }

  return false;
}

function function_503a7ffab62dbe89(text) {
  var_15c4474b7d6eea3b = getdvarint(@ "hash_15399c6e73cea7e0", 1);

  if(var_15c4474b7d6eea3b == 1) {
    println(text);
    iprintln(text);
  }
}

function function_332c11e6bdc96288(var_5b14b63ab9876cf1) {
  var_fef04bc695325fb5 = function_73132072e5b57de2(var_5b14b63ab9876cf1.var_7db5fcd2474f8bcd);
  return "[" + getsubstr(var_fef04bc695325fb5, 12) + "]";
}

function function_8997883e52c2736e(var_5b14b63ab9876cf1) {
  if(var_5b14b63ab9876cf1.var_7db5fcd2474f8bcd == 6) {
    return (1, 0, 0);
  }

  if(var_5b14b63ab9876cf1.var_7db5fcd2474f8bcd == 5) {
    return (1, 1, 0);
  }

  return var_5b14b63ab9876cf1.var_7db5fcd2474f8bcd == 0 ? (1, 1, 1) : (0.86, 0.26, 0.15);
}

function function_503a4695669059ba(var_5b14b63ab9876cf1) {
  text = "[TEST]" + function_332c11e6bdc96288(var_5b14b63ab9876cf1);
  text += "[" + vartostring(var_5b14b63ab9876cf1.lhs) + "][" + vartostring(var_5b14b63ab9876cf1.rhs) + "]";

  if(var_5b14b63ab9876cf1.asset.size > 0) {
    text += "[" + var_5b14b63ab9876cf1.asset + "]";
  }

  text += var_5b14b63ab9876cf1.var_6709691282a42b2b;

  if(!function_5a030dd4450c1448(var_5b14b63ab9876cf1.var_7db5fcd2474f8bcd)) {
    if(var_5b14b63ab9876cf1.file.size > 0) {
      text += "[" + var_5b14b63ab9876cf1.file + ":" + var_5b14b63ab9876cf1.line + "]";
    }
  }

  logstring(text);
}

function function_32a72ac8d0486823(var_5b14b63ab9876cf1) {
  test_name = var_5b14b63ab9876cf1.var_6709691282a42b2b;
  var_edce4594a55c83f3 = "event|result" + "|name|" + test_name + "|test_case_result|" + var_5b14b63ab9876cf1.var_7db5fcd2474f8bcd + "|mapname|" + var_5b14b63ab9876cf1.mapname + "|mode|" + var_5b14b63ab9876cf1.mode;

  if(var_5b14b63ab9876cf1.file) {
    var_edce4594a55c83f3 += "|file|" + var_5b14b63ab9876cf1.file;
  }

  if(var_5b14b63ab9876cf1.line) {
    var_edce4594a55c83f3 += "|line|" + var_5b14b63ab9876cf1.line;
  }

  if(var_5b14b63ab9876cf1.asset) {
    var_edce4594a55c83f3 += "|asset|" + var_5b14b63ab9876cf1.asset;
  }

  sendautotestmsg(var_edce4594a55c83f3);
}

function function_8829c20450ba3a5(var_5b14b63ab9876cf1) {
  function_503a4695669059ba(var_5b14b63ab9876cf1);
  function_3d4fed8635235eb3(var_5b14b63ab9876cf1.var_6709691282a42b2b, function_332c11e6bdc96288(var_5b14b63ab9876cf1));
}

function function_c0b1b9071103a81c(var_5b14b63ab9876cf1) {
  function_f35fc169331592f1(var_5b14b63ab9876cf1);
  function_32a72ac8d0486823(var_5b14b63ab9876cf1);
  function_8829c20450ba3a5(var_5b14b63ab9876cf1);
}

function function_9b1a7c6c9511053d(text) {
  var_5b14b63ab9876cf1 = function_64c028c8b8c772de(text, 10);
  function_c0b1b9071103a81c(var_5b14b63ab9876cf1);
}

function take_screenshot(name = "gsctest_screenshot") {
  function_3abe1f9532a7887b("screenshotJpeg " + name);
}

function function_64c028c8b8c772de(var_6709691282a42b2b, var_e0643153a905428, lhs, rhs, file, line) {
  var_5b14b63ab9876cf1 = spawnStruct();
  var_5b14b63ab9876cf1.var_6709691282a42b2b = var_6709691282a42b2b;
  var_5b14b63ab9876cf1.var_7db5fcd2474f8bcd = var_e0643153a905428;
  var_5b14b63ab9876cf1.lhs = lhs;
  var_5b14b63ab9876cf1.rhs = rhs;
  var_5b14b63ab9876cf1.asset = function_3a9474f36bbd95bf();
  var_5b14b63ab9876cf1.mapname = function_f72bf92c2c5952cc();
  var_5b14b63ab9876cf1.mode = getsubstr(var_5b14b63ab9876cf1.mapname, 0, 2);
  var_5b14b63ab9876cf1.file = file;
  var_5b14b63ab9876cf1.line = line;
  return var_5b14b63ab9876cf1;
}

function function_f35fc169331592f1(var_5b14b63ab9876cf1) {
  level.autotests.var_c6bf0f71e88fe202.results[level.autotests.var_c6bf0f71e88fe202.results.size - 1][level.autotests.var_c6bf0f71e88fe202.results[level.autotests.var_c6bf0f71e88fe202.results.size - 1].size] = var_5b14b63ab9876cf1;
}

function function_47d83c11a21b624e() {
  return level.autotests.var_c6bf0f71e88fe202.results[level.autotests.var_c6bf0f71e88fe202.results.size - 1];
}

function function_6f677e2957cdc018() {
  var_69231c3b36769e5c = function_47d83c11a21b624e();
  return var_69231c3b36769e5c[var_69231c3b36769e5c.size - 1];
}

function function_75c5666e6825d387() {
  var_69231c3b36769e5c = function_47d83c11a21b624e();

  for(i = var_69231c3b36769e5c.size - 1; i >= 0; i--) {
    var_781eeb0a903d2447 = var_69231c3b36769e5c[i];

    if(!function_5a030dd4450c1448(var_781eeb0a903d2447.var_7db5fcd2474f8bcd)) {
      return var_781eeb0a903d2447;
    }
  }
}

function function_fa8a8f2a8961ec0b(var_6709691282a42b2b, var_dbf715e4de056ad3, lhs, rhs, file, line) {
  return function_e496a326e5d58a25(var_6709691282a42b2b, var_dbf715e4de056ad3 ? 0 : 1, lhs, rhs, file, line);
}

function function_e496a326e5d58a25(var_6709691282a42b2b, var_e0643153a905428, lhs, rhs, file, line) {
  if(!isDefined(var_e0643153a905428)) {
    assertmsg("<dev string:x31c>");
    var_e0643153a905428 = 1;
  }

  if(function_b26bb8d4484e1426()) {
    var_e0643153a905428 = function_eece3a7159ddef6e(var_e0643153a905428, 6);
  }

  var_5b14b63ab9876cf1 = function_64c028c8b8c772de(var_6709691282a42b2b, var_e0643153a905428, lhs, rhs, file, line);

  if(self.var_8b1ba281d4d11a1f) {
    [[self.var_8b1ba281d4d11a1f]](var_5b14b63ab9876cf1);
  } else {
    function_c0b1b9071103a81c(var_5b14b63ab9876cf1);
  }

  return var_e0643153a905428;
}

function function_2b442ec81c1058d2() {
  path = function_efe8f0d6046639b5();

  if(isDefined(level.autotests.var_c6bf0f71e88fe202.var_cd168e2e3fc27659)) {
    foreach(name in level.autotests.var_c6bf0f71e88fe202.var_cd168e2e3fc27659) {
      path += "/";
      path += name;
    }
  }

  return path;
}

function function_4ddb63d6ba60493b(test_name) {
  level.autotests.var_c6bf0f71e88fe202.var_cd168e2e3fc27659[level.autotests.var_c6bf0f71e88fe202.var_cd168e2e3fc27659.size] = test_name;
  var_5b14b63ab9876cf1 = {
    #var_7db5fcd2474f8bcd: 9
  };
  function_3d4fed8635235eb3(test_name, function_332c11e6bdc96288(var_5b14b63ab9876cf1));
}

function function_6bea76bb2060a98a(test_name) {
  level.autotests.var_c6bf0f71e88fe202.var_cd168e2e3fc27659[level.autotests.var_c6bf0f71e88fe202.var_cd168e2e3fc27659.size - 1] = undefined;
}

function function_ee47060132a48e() {
  function_6b67f05524b791ef();
  level.autotests.var_299b18fe7755901b = function_f39f8d3fe8cbe912();
}

function function_6b67f05524b791ef() {
  level.autotests.var_c6bf0f71e88fe202.var_cd168e2e3fc27659 = [];
}

function function_efe8f0d6046639b5() {
  return level.autotests.var_c6bf0f71e88fe202.var_93e9a00151504cd2[level.autotests.var_c6bf0f71e88fe202.var_93e9a00151504cd2.size - 1];
}

function function_8eef0641957edb3b() {
  if(isDefined(level.autotests)) {
    return;
  }

  level.autotests = spawnStruct();
  level.autotests.tests = [];
  level.autotests.var_c6bf0f71e88fe202 = spawnStruct();
  level.autotests.var_c6bf0f71e88fe202.results = [];
  level.autotests.var_c6bf0f71e88fe202.var_93e9a00151504cd2 = [];
  function_ee47060132a48e();
  level.autotests.var_c6bf0f71e88fe202.var_1d8d80170c7591b = [];
  level.autotests.var_fc25b047e401d99 = [];
  level.autotests.var_dc5c2d60123d0b4f = [];
}

function function_2aed5ef1cab442f2(test) {
  if(!level.autotests.var_2d8db9854390eecd || function_21f7684714a50f7c(test)) {
    level.autotests.var_2d8db9854390eecd = spawnStruct();
    level.autotests.var_2d8db9854390eecd.test = test;
  }

  return level.autotests.var_2d8db9854390eecd;
}

function function_21f7684714a50f7c(test) {
  return level.autotests.var_2d8db9854390eecd.test != test;
}

function function_3a9474f36bbd95bf() {
  if(isDefined(level.autotests.var_2d8db9854390eecd.asset_name)) {
    return level.autotests.var_2d8db9854390eecd.asset_name;
  }

  return "";
}

function function_587c2ec1cb79fa6e(var_4148de87fbe2618c) {
  if(!isDefined(var_4148de87fbe2618c)) {
    return "(undefined)";
  }

  if(isstring(var_4148de87fbe2618c)) {
    return var_4148de87fbe2618c;
  }

  hashstring = getxhashhexname(var_4148de87fbe2618c);

  hashstring = getxhashsourcename(var_4148de87fbe2618c);

  return hashstring;
}

function function_6e935ecca01c86b3(asset_name) {
  level.autotests.var_2d8db9854390eecd.asset_name = function_587c2ec1cb79fa6e(asset_name);
  setDvar(@ "hash_f2d539359f1603d0", function_587c2ec1cb79fa6e(asset_name));
}

function function_676f527a957a9500(var_44b25c22d82e1585) {
  var_bb4f85830e62412e = level.autotests.var_dc5c2d60123d0b4f[var_44b25c22d82e1585];

  if(!isDefined(var_bb4f85830e62412e)) {
    var_bb4f85830e62412e = spawnStruct();
    var_bb4f85830e62412e.autotest_list = [];
    level.autotests.var_dc5c2d60123d0b4f[var_44b25c22d82e1585] = var_bb4f85830e62412e;
  }

  return var_bb4f85830e62412e;
}

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function function_fd908a9139754710(var_e0643153a905428) {
  if(getdvarint(@ "hash_aa5c2e28a06af46", 1) != 1) {
    return;
  }

  if(!function_5a030dd4450c1448(var_e0643153a905428)) {
    utility::flag_set("test_assert");
    utility::flag_set("test_finished");
    waitframe();
    assertmsg("<dev string:x384>");
  }
}

function function_561cb32cd7469145() {
  var_1381b470ee239c75 = level.autotests.var_2d8db9854390eecd.var_43d1fac2c2f36efa;

  if(isDefined(var_1381b470ee239c75)) {
    return (var_1381b470ee239c75 == 2);
  }

  return getdvarint(@ "hash_aa5c2e28a06af46", 1) == 2;
}

function function_e50d1006e5d65c04(test_name, lhs, rhs, file, line) {
  return function_fa8a8f2a8961ec0b(test_name, lhs == rhs, lhs, rhs, file, line);
}

function function_e4dbfc06e59fa0cb(test_name, lhs, rhs, file, line) {
  return function_fa8a8f2a8961ec0b(test_name, lhs != rhs, lhs, rhs, file, line);
}

function function_e5040106e5cc1c59(test_name, lhs, rhs, file, line) {
  return function_fa8a8f2a8961ec0b(test_name, lhs > rhs, lhs, rhs, file, line);
}

function function_e5041006e5cc3d56(test_name, lhs, rhs, file, line) {
  return function_fa8a8f2a8961ec0b(test_name, lhs >= rhs, lhs, rhs, file, line);
}

function function_e4e4ff06e5a9c612(test_name, lhs, rhs, file, line) {
  return function_fa8a8f2a8961ec0b(test_name, lhs < rhs, lhs, rhs, file, line);
}

function function_e4e51006e5a9eb75(test_name, lhs, rhs, file, line) {
  return function_fa8a8f2a8961ec0b(test_name, lhs <= rhs, lhs, rhs, file, line);
}

function function_36ed835262a19e53(test_name, rhs, file, line) {
  return function_fa8a8f2a8961ec0b(test_name, isDefined(rhs), rhs, rhs, file, line);
}

function function_dbbd10e009ede41e(test_name, rhs, file, line) {
  return function_fa8a8f2a8961ec0b(test_name, !isDefined(rhs), rhs, rhs, file, line);
}

function function_d84657f448aaeef6(test_name, rhs, file, line) {
  return function_fa8a8f2a8961ec0b(test_name, rhs, rhs, rhs, file, line);
}

function function_ae5837f8e14d9b71(test_name, rhs, file, line) {
  return function_fa8a8f2a8961ec0b(test_name, !rhs, rhs, rhs, file, line);
}

function function_5a83667c07051e27(test_name, ent, events, timeout, file, line) {
  result = ent utility::waittill_any_in_array_or_timeout(events, timeout);
  var_5d0e1768db9cd54e = result != "timeout";
  return function_fa8a8f2a8961ec0b(test_name, var_5d0e1768db9cd54e, undefined, undefined, file, line);
}

function function_5a8c557c070f1772(test_name, ent, events, timeout, file, line) {
  result = ent utility::function_f87fb88f9c5add54(events, undefined, timeout);
  var_114ba97b1c2ad30b = result != "timeout";
  return function_fa8a8f2a8961ec0b(test_name, var_114ba97b1c2ad30b, undefined, undefined, file, line);
}

function vartostring(var, var_dfca1c7bcb387e6f = 1) {
  type = getvartype(var);

  switch (type) {
    case #"hash_b61583709daf623":
      return "";
    case #"hash_b38a5d117ade0306":
      return _arraytostring(var, var_dfca1c7bcb387e6f);
    case #"hash_a08ace5b3c23c762":
      return ("(" + var [0] + "," + var [1] + "," + var [2] + ")");
    case #"hash_3e4a6f464c850b65":
    case #"hash_4730906c2f53f03e":
      return string(var);
    case #"hash_2ac140ce3b5ea398":
      return var;
    case #"hash_83e3a4585099313a":
      return ("$e" + var getentitynumber());
    default:
      return ("<" + type + ">");
  }
}

function getvartype(var) {
  if(!isDefined(var)) {
    return "undefined";
  } else if(isfunction(var)) {
    return "function";
  } else if(isbuiltinfunction(var)) {
    return "builtin function";
  } else if(isbuiltinmethod(var)) {
    return "builtin method";
  } else if(isanimation(var)) {
    return "animation";
  } else if(isarray(var)) {
    return "array";
  } else if(isstruct(var)) {
    str = "struct";
  } else if(isvector(var)) {
    str = "vector";
  } else if(isent(var)) {
    str = "entity";
  } else if(isnode(var)) {
    str = "node";
  } else if(isint(var)) {
    str = "int";
  } else if(isfloat(var)) {
    str = "float";
  } else if(isstring(var)) {
    str = "string";
  } else if(isistring(var)) {
    str = "istring";
  } else {
    str = "unknown";
  }

  return str;
}

function _arraytostring(var, var_dfca1c7bcb387e6f) {
  str = "[ ";

  if(var_dfca1c7bcb387e6f) {
    first = 1;

    foreach(value in
      var) {
      if(!first) {
        str += ",";
      } else {
        first = 0;
      }

      str += vartostring(value, 0);
    }
  } else {
    str += "<not expanded>";
  }

  str += " ]";
  return str;
}

function function_dedcdbc878ec820c(var_b7376919b97f5115) {
  level endon(#"hash_8d82b52fe82258e5");
  level endon(#"game_ended");
  time_elapsed = 0;

  while(true) {
    wait var_b7376919b97f5115;
    time_elapsed += var_b7376919b97f5115;

    if(function_b26bb8d4484e1426()) {
      level.autotests.var_2d8db9854390eecd.var_7db5fcd2474f8bcd = 6;
      utility::flag_set("test_finished");
      break;
    }

    var_63a718d91714219d = function_d84657f448aaeef6("Keep-alive (minutes) " + time_elapsed / 60, 1, "scripts/autotests/autotests.gsc", 1867);

    if(!function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(function_561cb32cd7469145()) {
        return;
      }

      function_fd908a9139754710(var_63a718d91714219d);
    }

    setDvar(@ "hash_1b284a13484a8bef", 1);
  }
}

function function_73132072e5b57de2(var_e0643153a905428) {
  switch (var_e0643153a905428) {
    case -1:
      return "TEST_RESULT_NONE";
    case 0:
      return "TEST_RESULT_SUCCESS";
    case 1:
      return "TEST_RESULT_FAILED";
    case 2:
      return "TEST_RESULT_SETUP_TIMEOUT";
    case 3:
      return "TEST_RESULT_SETUP_FAILED";
    case 4:
      return "TEST_RESULT_TEST_NOT_FOUND";
    case 5:
      return "TEST_RESULT_SKIPPED";
    case 6:
      return "TEST_RESULT_ERROR";
    case 7:
      return "TEST_RESULT_CANCELED";
    case 8:
      return "TEST_RESULT_TIMEOUT";
    case 9:
      return "TEST_RESULT_START_FUNCTION";
    case 10:
      return "TEST_RESULT_INFO";
    default:
      return "TEST_RESULT_UNKNOWN";
  }
}

function function_236bde2f214dc486(dvar, value) {
  var_de0278ed804bd748 = level.autotests.var_2d8db9854390eecd.var_de0278ed804bd748 ?? [];
  var_38c7b45ff3e3f34b = getDvar(dvar);
  level.autotests.var_2d8db9854390eecd.var_de0278ed804bd748[dvar] = var_38c7b45ff3e3f34b;
  setDvar(dvar, value);
}

function function_70d0ef3d99591257() {
  var_de0278ed804bd748 = level.autotests.var_2d8db9854390eecd.var_de0278ed804bd748;

  foreach(dvar, value in var_de0278ed804bd748) {
    if(value == "") {
      deregisterdvar(dvar);
      continue;
    }

    setDvar(dvar, value);
  }

  level.autotests.var_2d8db9854390eecd.var_de0278ed804bd748 = undefined;
}

function function_1f841b1eb655a0c3(dvar) {
  var_de0278ed804bd748 = level.autotests.var_2d8db9854390eecd.var_de0278ed804bd748;

  if(!isDefined(var_de0278ed804bd748) || !isDefined(var_de0278ed804bd748[dvar])) {
    return;
  }

  var_38c7b45ff3e3f34b = var_de0278ed804bd748[dvar];

  if(var_38c7b45ff3e3f34b == "") {
    deregisterdvar(dvar);
  } else {
    setDvar(dvar, var_38c7b45ff3e3f34b);
  }

  var_de0278ed804bd748[dvar] = undefined;
  level.autotests.var_2d8db9854390eecd.var_de0278ed804bd748 = var_de0278ed804bd748;
}

function function_5b8cb4c1e1344b52(asset, action) {
  sendautotestmsg("timeit|start|" + asset + "|" + action + "|" + gettime());
}

function function_d2beb5130405ff37(asset, action) {
  sendautotestmsg("timeit|end|" + asset + "|" + action + "|" + gettime());
}

function function_e04d63554f76916() {
  return getDvar(@ "hash_9adc8d5f877452cc", "0");
}

function function_1676d5bbfb60ce82(testname) {
  var_51f2fb6bd8a20fdc = function_418560fba4a02363(testname);
  return function_acf2e4dae00bfaa0(var_51f2fb6bd8a20fdc.test, var_51f2fb6bd8a20fdc);
}

function private function_acf2e4dae00bfaa0(test, var_51f2fb6bd8a20fdc) {
  if(isDefined(test.var_b22fbfe3f5d8a1be)) {
    parameters = test[[test.var_b22fbfe3f5d8a1be]](var_51f2fb6bd8a20fdc);
    return function_d3af680806999308(parameters);
  }
}

function function_3b4985eec125f0ae(test) {
  test = level.autotests.tests[function_526731d23b8f63b0(test)];

  if(isDefined(test.var_646db331430d11c9)) {
    var_b0bfee9cf7345bd8 = [[test.var_646db331430d11c9]]();
    return var_b0bfee9cf7345bd8;
  }
}

function function_61a59ea25ae0943(test) {
  test = level.autotests.tests[function_526731d23b8f63b0(test)];

  if(isDefined(test.var_65bea03503209832)) {
    var_129f806b98977b95 = [[test.var_65bea03503209832]]();
    return var_129f806b98977b95;
  }

  return ["featuretarget_cer_tu_season3", "featuretarget_cer_tu_season3_5"];
}

function function_88ba1bc61faf56d9(assets) {
  level.autotests.assets = assets;
  return level.autotests.assets.size;
}

function get_player() {
  player = level.player;

  if(!isDefined(player)) {
    player = level.players[0];
  }

  return player;
}

function function_f72bf92c2c5952cc() {
  var_7237854e3be197ca = level.mapname;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return getDvar(@ "g_mapname", "None");
}

function function_1b7efe739b5a076d() {
  var_7237854e3be197ca = level.gametype;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return getgametypenamekey() ?? "None";
}

function function_aee7e0cd19f78c44() {
  player = get_player();

  if(player) {
    unoid = player utility::callsharedfunc(#"test", #"getplayerunoid");
  }

  return unoid ?? "None";
}