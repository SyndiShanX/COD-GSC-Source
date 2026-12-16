/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d0ac11c9dcaa863.gsc
**********************************************/

#using scripts\autotests\autotests;

#namespace namespace_224143cb18c5cca9;

function empty() {
  profilestart();
  profilestop();
  autotests::function_d84657f448aaeef6("empty", 1, "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 13);
}

function function_4c30887760688bda() {
  return 7;
}

function function_call() {
  profilestart();
  number = function_4c30887760688bda();
  profilestop();
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("function_call", number, 7, "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 28);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function function_75f82d53501ec7cc() {
  wait 1;
}

function unaccessed_wait() {
  profilestart();

  if(false) {
    function_75f82d53501ec7cc();
  }

  profilestop();
  waitframe();
  autotests::function_d84657f448aaeef6("unaccessed_wait", 1, "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 48);
}

function threaded_wait() {
  profilestart();
  thread function_75f82d53501ec7cc();
  profilestop();
  waitframe();
  autotests::function_d84657f448aaeef6("threaded_wait", 1, "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 60);
}

function childthreaded_wait() {
  profilestart();
  childthread function_75f82d53501ec7cc();
  profilestop();
  waitframe();
  autotests::function_d84657f448aaeef6("childthreaded_wait", 1, "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 72);
}

function wait_after_before() {
  wait 0.1;
  profilestart();
  profilestop();
  wait 0.1;
  autotests::function_d84657f448aaeef6("wait_after_before", 1, "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 84);
}

function function_b82c87f08289fcb3() {
  profilestart();
  profilestop();
}

function early_return() {
  function_b82c87f08289fcb3();
  wait 0.1;
  autotests::function_d84657f448aaeef6("early_return", 1, "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 101);
}

function early_loop_break() {
  while(true) {
    profilestart();
    profilestop();
    break;
  }

  wait 0.1;
  autotests::function_d84657f448aaeef6("early_loop_break", 1, "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 116);
}

function loop_continue() {
  for(i = 0; i < 5; i++) {
    waitframe();
    profilestart();
    profilestop();
    continue;
  }

  autotests::function_d84657f448aaeef6("loop_continue", 1, "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 131);
}

function modify_variable() {
  a = 1;
  profilestart();
  b = "test string";
  a++;
  profilestop();
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("modify_variable", a, 2, "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 143);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("modify_variable", b, "test string", "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 144);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function nested_atomic() {
  profilestart();
  profilestart();
  profilestop();
  profilestop();
  autotests::function_d84657f448aaeef6("nested_atomic", 1, "scripts/autotests/gscunittest/test_gscunittest_atomic.gsc", 156);
}

function main() {
  empty();
  function_call();
  unaccessed_wait();
  threaded_wait();
  childthreaded_wait();
  wait_after_before();
  early_return();
  early_loop_break();
  loop_continue();
  modify_variable();
  nested_atomic();
}