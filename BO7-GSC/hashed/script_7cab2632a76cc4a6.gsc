/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7cab2632a76cc4a6.gsc
**********************************************/

#using scripts\autotests\autotests;

#namespace namespace_82ad781700b0d2d0;

function noargs() {
  autotests::function_d84657f448aaeef6("noargs", 1, "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 9);
}

function onearg(a) {
  if(!isDefined(a)) {
    var_63a718d91714219d = autotests::function_dbbd10e009ede41e("onearg: undefined", a, "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 17);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    return;
  }

  if(isnumber(a)) {
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("onearg: 1: " + a, a, 1, "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 21);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    return;
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("onearg: 2: " + a, a, "hi", "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 25);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function multiarg(a, b, c) {
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("multiarg: a:", a, 1, "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 32);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  if(isnumber(b)) {
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("multiarg: 1: b:", b, 2, "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 35);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("multiarg: 1: c:", c, 3, "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 36);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    return;
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("multiarg: 2: b:", b, "hi", "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 40);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("multiarg: 2: c:", c, 2, "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 41);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function recurse_internal(n) {
  if(n > 0) {
    return recurse_internal(n - 1);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("recurse_internal: end:", n, 0, "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 54);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return n;
}

function recurse(n) {
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("recurse_internal: start:", n, 10, "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 62);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  recurse_internal(n);
}

function function_71721577dab8a1ee(count) {
  level endon(#"hash_c65c9c7dbcc2ecb0");

  if(count <= 0) {
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("vm_execute_context: done", count, 0, "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 76);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    return;
  }
}

function function_71721477dab89fbb(count) {
  function_71721577dab8a1ee(count);
}

function function_43f2afea4be21a7(count) {
  function_71721477dab89fbb(count);
}

function function_2d8c9baee2b14141(count) {
  if(count <= 0) {
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("vm_execute_stack: done", count, 0, "scripts/autotests/gscunittest/test_gscunittest_call.gsc", 100);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    return;
  }
}

function function_2d8c98aee2b13aa8(count) {
  function_2d8c9baee2b14141(count);
}

function vm_execute_stack(count) {
  function_2d8c98aee2b13aa8(count);
}

function function_54c8deb2856c8347() {
  function_43f2afea4be21a7(3);
  vm_execute_stack(3);
}

function main() {
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Call";
  noargs();
  onearg(1);
  onearg("hi");
  onearg();
  multiarg(1, 2, 3);
  multiarg(1, "hi", 2);
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Method";
  s = spawnStruct();
  s noargs();
  s onearg(1);
  s onearg("hi");
  s onearg();
  s multiarg(1, 2, 3);
  s multiarg(1, "hi", 2);
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Thread";
  thread noargs();
  thread onearg(1);
  thread onearg("hi");
  thread onearg();
  thread multiarg(1, 2, 3);
  thread multiarg(1, "hi", 2);
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Method Thread";
  s thread noargs();
  s thread onearg(1);
  s thread onearg("hi");
  s thread onearg();
  s thread multiarg(1, 2, 3);
  s thread multiarg(1, "hi", 2);
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Child Thread";
  childthread noargs();
  childthread onearg(1);
  childthread onearg("hi");
  childthread onearg();
  childthread multiarg(1, 2, 3);
  childthread multiarg(1, "hi", 2);
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Method Child Thread";
  s childthread noargs();
  s childthread onearg(1);
  s childthread onearg("hi");
  s childthread onearg();
  s childthread multiarg(1, 2, 3);
  s childthread multiarg(1, "hi", 2);
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Function Pointer";
  var_d765ade5b13fa459 = &noargs;
  var_f616c8a9f2016b5f = &onearg;
  var_ade8a6c294ffd344 = &multiarg;
  [[var_d765ade5b13fa459]]();
  [[var_f616c8a9f2016b5f]](1);
  [[var_f616c8a9f2016b5f]]("hi");
  [[var_f616c8a9f2016b5f]]();
  [[var_ade8a6c294ffd344]](1, 2, 3);
  [[var_ade8a6c294ffd344]](1, "hi", 2);
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Method Pointer";
  s[[var_d765ade5b13fa459]]();
  s[[var_f616c8a9f2016b5f]](1);
  s[[var_f616c8a9f2016b5f]]("hi");
  s[[var_f616c8a9f2016b5f]]();
  s[[var_ade8a6c294ffd344]](1, 2, 3);
  s[[var_ade8a6c294ffd344]](1, "hi", 2);
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Thread Pointer";
  thread[[var_d765ade5b13fa459]]();
  thread[[var_f616c8a9f2016b5f]](1);
  thread[[var_f616c8a9f2016b5f]]("hi");
  thread[[var_f616c8a9f2016b5f]]();
  thread[[var_ade8a6c294ffd344]](1, 2, 3);
  thread[[var_ade8a6c294ffd344]](1, "hi", 2);
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Method Thread Pointer";
  s thread[[var_d765ade5b13fa459]]();
  s thread[[var_f616c8a9f2016b5f]](1);
  s thread[[var_f616c8a9f2016b5f]]("hi");
  s thread[[var_f616c8a9f2016b5f]]();
  s thread[[var_ade8a6c294ffd344]](1, 2, 3);
  s thread[[var_ade8a6c294ffd344]](1, "hi", 2);
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Child Thread Pointer";
  childthread[[var_d765ade5b13fa459]]();
  childthread[[var_f616c8a9f2016b5f]](1);
  childthread[[var_f616c8a9f2016b5f]]("hi");
  childthread[[var_f616c8a9f2016b5f]]();
  childthread[[var_ade8a6c294ffd344]](1, 2, 3);
  childthread[[var_ade8a6c294ffd344]](1, "hi", 2);
  level.autotests.var_2d8db9854390eecd.var_2c743f9a0c491419 = "Method Child Thread Pointer";
  s childthread[[var_d765ade5b13fa459]]();
  s childthread[[var_f616c8a9f2016b5f]](1);
  s childthread[[var_f616c8a9f2016b5f]]("hi");
  s childthread[[var_f616c8a9f2016b5f]]();
  s childthread[[var_ade8a6c294ffd344]](1, 2, 3);
  s childthread[[var_ade8a6c294ffd344]](1, "hi", 2);
  recurse(10);
}