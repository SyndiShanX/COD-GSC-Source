/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\selftest\test_selftest_result_priority.gsc
************************************************************************/

#using scripts\autotests\autotests;

#namespace test_selftest_result_priority;

function event_handler[testautomation] main() {
  autotests::function_af110396fd3e2290(#"test_selftest_result_priority", #"test", &function_749fab9fb8e11de7, &setup);
  autotests::function_c8696c8580a36a8a(#"test_selftest_result_priority", &parameterize, &function_6684582b261ce0e7, &function_6a27fe87cdb8a2f2);
}

function parameterize(datasets) {
  return ["setupReturnFail", "setupReturnSuccess", "setupReturnUndefined", "setupAssert", "setupTestFail", "setupTestSuccess", "setupTimeout", "returnFail", "returnSuccess", "returnUndefined", "returnSkip", "assert", "assertAndFail", "fail", "success", "info", "functionAssert", "functionFail", "functionSuccess", "functionUndefined", "functionReturnFail", "functionReturnSuccess", "functionReturnUndefined", "functionReturnSkip", "timeout", "analysis"];
}

function function_6684582b261ce0e7() {
  var_da16debf9d60db94 = level.autotests.var_2d8db9854390eecd.var_da16debf9d60db94;

  if(var_da16debf9d60db94) {
    function_7d261c49b0e6abe2(var_da16debf9d60db94);
  }

  testname = self.parameters[0];
  testcase = function_d121ec926c2348ba(testname);
  level.autotests.var_2d8db9854390eecd.var_3ab8824abbb2737b = testcase;
  level.autotests.var_2d8db9854390eecd.var_da16debf9d60db94 = testname;

  if(testcase.var_ad0dbc3c0a443a66) {
    return function_a9c588d68f8e0881(testcase);
  }

  return 1;
}

function function_6a27fe87cdb8a2f2() {}

function setup() {
  testcases = function_b17829fca304a049();
  level.autotests.var_2d8db9854390eecd.testcases = testcases;
  autotests::function_236bde2f214dc486(@ "hash_2bb0e3f2696dfe42", 1);
  autotests::function_236bde2f214dc486(@ "hash_9e49766c62b3af0d", 1);
  autotests::function_236bde2f214dc486(@ "hash_aa5c2e28a06af46", 0);
  return true;
}

function function_3dd46d8881f50320(var_ad0dbc3c0a443a66, var_ea22b0d3de926e55, timeout, ReturnSuccess, ReturnFailure, var_bb614fc3d40986e1, var_6f6179abff8a9dbc, cancel, var_4c189a4522d99bf) {
  return {
    #var_4c189a4522d99bf: var_4c189a4522d99bf, #cancel: cancel, #var_6f6179abff8a9dbc: var_6f6179abff8a9dbc, #var_bb614fc3d40986e1: var_bb614fc3d40986e1, #ReturnFailure: ReturnFailure, #ReturnSuccess: ReturnSuccess, #timeout: timeout, #var_ea22b0d3de926e55: var_ea22b0d3de926e55, #var_ad0dbc3c0a443a66: var_ad0dbc3c0a443a66
  };
}

function function_749fab9fb8e11de7() {
  testname = self.parameters[0];

  if(testname == "analysis") {
    autotests::function_4ddb63d6ba60493b("All test results were as expected?");
    var_e0643153a905428 = function_c421621c4bb5557d() ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("All test results were as expected?", var_e0643153a905428, undefined, undefined, "scripts/autotests/selftest/test_selftest_result_priority.gsc", 133);
    autotests::function_6bea76bb2060a98a("All test results were as expected?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  testcase = function_d121ec926c2348ba(testname);

  if(!testcase.var_ad0dbc3c0a443a66) {
    return function_a9c588d68f8e0881(testcase);
  }
}

function function_d121ec926c2348ba(ref) {
  return level.autotests.var_2d8db9854390eecd.testcases[ref];
}

function function_a9c588d68f8e0881(testcase) {
  if(testcase.testfunction) {
    function_c1d2c298f003cd19(testcase);
    return;
  }

  if(testcase.var_ea22b0d3de926e55) {
    assertmsg("<dev string:x24>");
  }

  if(testcase.timeout) {
    wait 1;
  }

  if(testcase.var_bb614fc3d40986e1) {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Success!", 1, "scripts/autotests/selftest/test_selftest_result_priority.gsc", 169);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  } else if(isDefined(testcase.var_bb614fc3d40986e1) && !testcase.var_bb614fc3d40986e1) {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Fail!", 0, "scripts/autotests/selftest/test_selftest_result_priority.gsc", 173);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  if(testcase.var_b0311e606076c506) {
    autotests::function_9b1a7c6c9511053d("Info!");
  }

  if(testcase.var_ad0dbc3c0a443a66) {
    if(testcase.var_f985d5b947f37f4d == 0) {
      return 1;
    } else if(testcase.var_f985d5b947f37f4d == 1) {
      return 0;
    } else {
      return;
    }

    return;
  }

  return testcase.var_f985d5b947f37f4d;
}

function function_c1d2c298f003cd19(testcase) {
  var_dcf52b1fd46102d4 = structcopy(testcase);
  var_dcf52b1fd46102d4.testfunction = 0;
  autotests::function_4ddb63d6ba60493b("Running test case");
  var_e0643153a905428 = function_a9c588d68f8e0881(var_dcf52b1fd46102d4) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Running test case", var_e0643153a905428, undefined, undefined, "scripts/autotests/selftest/test_selftest_result_priority.gsc", 207);
  autotests::function_6bea76bb2060a98a("Running test case");
  autotests::function_fd908a9139754710(var_e0643153a905428);
}

function function_e49b8162c2a65726(testname, testresult) {
  var_ab35c73bb4ee4d48 = level.autotests.var_2d8db9854390eecd.var_ab35c73bb4ee4d48 ?? [];
  level.autotests.var_2d8db9854390eecd.var_ab35c73bb4ee4d48[testname] = testresult;
}

function function_7d261c49b0e6abe2(testname) {
  if(level.autotests.var_c6bf0f71e88fe202.results.size - 2 < 0) {
    return;
  }

  var_5d2e52daf5d5e127 = level.autotests.var_c6bf0f71e88fe202.results[level.autotests.var_c6bf0f71e88fe202.results.size - 2];
  var_bdc0f0b4d48394e = var_5d2e52daf5d5e127[var_5d2e52daf5d5e127.size - 1].var_7db5fcd2474f8bcd;
  function_e49b8162c2a65726(testname, var_bdc0f0b4d48394e);
}

function function_c421621c4bb5557d() {
  var_c35ef3632796f83a = 1;
  var_ab35c73bb4ee4d48 = level.autotests.var_2d8db9854390eecd.var_ab35c73bb4ee4d48;

  foreach(testname, testcase in level.autotests.var_2d8db9854390eecd.testcases) {
    testresult = var_ab35c73bb4ee4d48[testname];

    if(!isDefined(testresult)) {
      continue;
    }

    var_26558b5fb1489cac = testname + " result " + autotests::function_73132072e5b57de2(testresult) + " matches expected " + autotests::function_73132072e5b57de2(testcase.var_4c189a4522d99bf) + "?";
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04(var_26558b5fb1489cac, testresult, testcase.var_4c189a4522d99bf, "scripts/autotests/selftest/test_selftest_result_priority.gsc", 244);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    if(testresult != testcase.var_4c189a4522d99bf) {
      var_c35ef3632796f83a = 0;
    }
  }

  autotests::function_1f841b1eb655a0c3(@ "hash_aa5c2e28a06af46");
  autotests::function_236bde2f214dc486(@ "hash_aa5c2e28a06af46", 1);
  return var_c35ef3632796f83a ? 0 : 1;
}

function function_4f9e7586b4506672() {
  var_145ab44c442f72ba = {
    #var_ea22b0d3de926e55: 0, #var_b0311e606076c506: 0, #timeout: 0, #testfunction: 1, #var_ad0dbc3c0a443a66: 0
  };
  return ["functionReturnSkip": structcombine({
    #var_4c189a4522d99bf: 5, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: 5
  }, var_145ab44c442f72ba), "functionReturnUndefined": structcombine({
    #var_4c189a4522d99bf: 0, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: undefined
  }, var_145ab44c442f72ba), "functionReturnSuccess": structcombine({
    #var_4c189a4522d99bf: 0, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: 0
  }, var_145ab44c442f72ba), "functionReturnFail": structcombine({
    #var_4c189a4522d99bf: 1, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: 1
  }, var_145ab44c442f72ba), "functionUndefined": structcombine({
    #var_4c189a4522d99bf: 0, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: undefined
  }, var_145ab44c442f72ba), "functionSuccess": structcombine({
    #var_4c189a4522d99bf: 0, #var_bb614fc3d40986e1: 1, #var_f985d5b947f37f4d: undefined
  }, var_145ab44c442f72ba), "functionFail": structcombine({
    #var_4c189a4522d99bf: 1, #var_bb614fc3d40986e1: 0, #var_f985d5b947f37f4d: undefined
  }, var_145ab44c442f72ba), "functionAssert": structcombine({
    #var_4c189a4522d99bf: 6, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: undefined, #var_ea22b0d3de926e55: 1
  }, var_145ab44c442f72ba)];
}

function function_ff042b07434f7e3c() {
  var_145ab44c442f72ba = {
    #var_ea22b0d3de926e55: 0, #var_b0311e606076c506: 0, #timeout: 0, #testfunction: 0, #var_ad0dbc3c0a443a66: 0
  };
  return ["timeout": structcombine({
    #var_4c189a4522d99bf: 8, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: undefined, #timeout: 1
  }, var_145ab44c442f72ba), "info": structcombine({
    #var_4c189a4522d99bf: 0, #var_b0311e606076c506: 1, #var_bb614fc3d40986e1: 1, #var_f985d5b947f37f4d: undefined
  }, var_145ab44c442f72ba), "success": structcombine({
    #var_4c189a4522d99bf: 0, #var_bb614fc3d40986e1: 1, #var_f985d5b947f37f4d: undefined
  }, var_145ab44c442f72ba), "fail": structcombine({
    #var_4c189a4522d99bf: 1, #var_bb614fc3d40986e1: 0, #var_f985d5b947f37f4d: undefined
  }, var_145ab44c442f72ba), "assertAndFail": structcombine({
    #var_4c189a4522d99bf: 6, #var_bb614fc3d40986e1: 0, #var_f985d5b947f37f4d: undefined, #var_ea22b0d3de926e55: 1
  }, var_145ab44c442f72ba), "assert": structcombine({
    #var_4c189a4522d99bf: 6, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: undefined, #var_ea22b0d3de926e55: 1
  }, var_145ab44c442f72ba), "returnSkip": structcombine({
    #var_4c189a4522d99bf: 5, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: 5
  }, var_145ab44c442f72ba), "returnUndefined": structcombine({
    #var_4c189a4522d99bf: 0, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: undefined
  }, var_145ab44c442f72ba), "returnSuccess": structcombine({
    #var_4c189a4522d99bf: 0, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: 0
  }, var_145ab44c442f72ba), "returnFail": structcombine({
    #var_4c189a4522d99bf: 1, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: 1
  }, var_145ab44c442f72ba)];
}

function function_1ba516e4bbdac3fb() {
  var_145ab44c442f72ba = {
    #var_ea22b0d3de926e55: 0, #var_b0311e606076c506: 0, #timeout: 0, #testfunction: 0, #var_ad0dbc3c0a443a66: 1
  };
  return ["setupTimeout": structcombine({
    #var_4c189a4522d99bf: 2, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: 0, #timeout: 1
  }, var_145ab44c442f72ba), "setupTestSuccess": structcombine({
    #var_4c189a4522d99bf: 0, #var_bb614fc3d40986e1: 1, #var_f985d5b947f37f4d: 0
  }, var_145ab44c442f72ba), "setupTestFail": structcombine({
    #var_4c189a4522d99bf: 3, #var_bb614fc3d40986e1: 0, #var_f985d5b947f37f4d: undefined
  }, var_145ab44c442f72ba), "setupAssert": structcombine({
    #var_4c189a4522d99bf: 3, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: undefined, #var_ea22b0d3de926e55: 1
  }, var_145ab44c442f72ba), "setupReturnUndefined": structcombine({
    #var_4c189a4522d99bf: 3, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: undefined
  }, var_145ab44c442f72ba), "setupReturnSuccess": structcombine({
    #var_4c189a4522d99bf: 0, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: 0
  }, var_145ab44c442f72ba), "setupReturnFail": structcombine({
    #var_4c189a4522d99bf: 3, #var_bb614fc3d40986e1: undefined, #var_f985d5b947f37f4d: 1
  }, var_145ab44c442f72ba)];
}

function function_b17829fca304a049() {
  return function_c6c06162c8e6ae75(function_1ba516e4bbdac3fb(), function_ff042b07434f7e3c(), function_4f9e7586b4506672());
}