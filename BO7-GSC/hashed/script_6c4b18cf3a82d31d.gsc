/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6c4b18cf3a82d31d.gsc
**********************************************/

#using scripts\autotests\autotests;

#namespace namespace_72d6e7b10fd15b09;

function thread_wait() {
  level.autotests.var_2d8db9854390eecd.var_41b781359a9b9863 = gettime();
  autotests::function_d84657f448aaeef6("thread_wait: 0", 1, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 10);
  wait 0.1;
  var_63a718d91714219d = autotests::function_e5041006e5cc3d56("thread_wait: 1", gettime(), level.autotests.var_2d8db9854390eecd.var_41b781359a9b9863 + 96, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 13);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 0.1;
  var_63a718d91714219d = autotests::function_e5041006e5cc3d56("thread_wait: 2", gettime(), level.autotests.var_2d8db9854390eecd.var_41b781359a9b9863 + 192, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 15);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function f_resume(i) {
  wait 0.1;
  count = level.autotests.var_2d8db9854390eecd.var_e4bbf4780507d691;
  count--;
  level.autotests.var_2d8db9854390eecd.var_e4bbf4780507d691 = count;
  autotests::function_d84657f448aaeef6("f_resume: 1: " + i, 1, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 27);
}

function thread_resume() {
  level.autotests.var_2d8db9854390eecd.var_e4bbf4780507d691 = 10;

  for(i = 0; i < 10; i++) {
    thread f_resume(i);
  }

  wait 0.2;
  count = level.autotests.var_2d8db9854390eecd.var_e4bbf4780507d691;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("f_resume: count: ", count, 0, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 40);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function f_notify(i) {
  level waittill(#"f", x, y);
  count = level.autotests.var_2d8db9854390eecd.var_e4bbf4780507d691;
  count--;
  level.autotests.var_2d8db9854390eecd.var_e4bbf4780507d691 = count;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("f_notify: " + i + " x:", x, 1, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 52);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("f_notify: " + i + " y:", y, "a", "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 53);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function thread_wait_notify() {
  level.autotests.var_2d8db9854390eecd.var_e4bbf4780507d691 = 10;

  for(i = 0; i < 10; i++) {
    thread f_notify(i);
  }

  level notify(#"f", 1, "a");
  count = level.autotests.var_2d8db9854390eecd.var_e4bbf4780507d691;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("f_notify: count before:", count, 10, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 67);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  waittillframeend();
  count = level.autotests.var_2d8db9854390eecd.var_e4bbf4780507d691;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("f_notify: count after: ", count, 0, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 71);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function thread_terminate_child() {
  level notify(#"hash_7b2c5fa1149fbbe");
  return 2;
}

function thread_terminate_wrapper() {
  level endon(#"hash_7b2c5fa1149fbbe");
  level thread thread_terminate_child();
  return true;
}

function thread_terminate_notify() {
  x = thread_terminate_wrapper();
  var_63a718d91714219d = autotests::function_dbbd10e009ede41e("thread_terminate_notify: ", x, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 90);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function f_match(notifystr, i) {
  level waittillmatch(notifystr, #"yes");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("f_match: " + i + " f:", notifystr, "f", "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 96);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  tomatch = level.autotests.var_2d8db9854390eecd.tomatch;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("f_match: " + i + " yes:", tomatch, "yes", "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 98);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function waittillmatch_wait(index) {
  wait 1;
  autotests::function_d84657f448aaeef6("waittillmatch_wait end: " + index, 1, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 106);
}

function waittillmatch_loop(index) {
  level endon(#"hash_6b485f21de5ccd0a");

  while(true) {
    level waittillmatch(#"hash_908a1e6fcd36b578", #"loop");
    tomatch = level.autotests.var_2d8db9854390eecd.tomatch;
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("wtm_loop: " + index + " loop:", tomatch, "loop", "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 118);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    level thread waittillmatch_wait(index);
  }
}

function thread_waittill_match() {
  notifystr = "f";

  for(i = 0; i < 10; i++) {
    thread f_match(notifystr, i);
  }

  level.autotests.var_2d8db9854390eecd.tomatch = "no";
  level notify(notifystr, "no");
  level.autotests.var_2d8db9854390eecd.tomatch = "yes";
  level notify(notifystr, "yes");

  for(i = 0; i < 4; i++) {
    level thread waittillmatch_loop(i);
  }

  waittillframeend();
  level.autotests.var_2d8db9854390eecd.tomatch = "nope";
  level notify(#"hash_908a1e6fcd36b578", "nope");
  level.autotests.var_2d8db9854390eecd.tomatch = "loop";
  level notify(#"hash_908a1e6fcd36b578", "loop");
  waittillframeend();
  level.autotests.var_2d8db9854390eecd.tomatch = "loop";
  level notify(#"hash_908a1e6fcd36b578", "loop");
  level notify(#"hash_6b485f21de5ccd0a");
  wait 1;
}

function f_endon(i) {
  level endon(#"f_endon");

  for(;;) {
    level.autotests.var_2d8db9854390eecd.f_endon[i] = 1;
    wait 10;
    level.autotests.var_2d8db9854390eecd.f_endon[i] = 0;
  }
}

function stack_endon_recurse(i) {
  level.autotests.var_2d8db9854390eecd.stack_endon[i] = 1;

  if(i < 0) {
    level notify(#"stack_endon");
    level.autotests.var_2d8db9854390eecd.stack_endon[i] = 2;
  }

  stack_endon_recurse(i - 1);
  level.autotests.var_2d8db9854390eecd.stack_endon[i] = 3;
}

function stack_endon() {
  level endon(#"stack_endon");
  stack_endon_recurse(3);
}

function thread_endon() {
  for(i = 0; i < 10; i++) {
    thread f_endon(i);
  }

  wait 0.1;
  level notify(#"f_endon");

  for(i = 0; i < 10; i++) {
    x = level.autotests.var_2d8db9854390eecd.f_endon[i];
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("f_endon:" + i, x, 1, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 199);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  stack_endon();

  for(i = 0; i < 3; i++) {
    x = level.autotests.var_2d8db9854390eecd.stack_endon[i];
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_endon:" + i, x, 1, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 207);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function f_churn(i) {
  level.autotests.var_2d8db9854390eecd.f_churn[i] = 0;
  level waittill(#"churn", x);
  level.autotests.var_2d8db9854390eecd.f_churn[i] = x;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("churn: " + i, x, 4, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 222);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function thread_churn() {
  for(i = 0; i < 10; i++) {
    thread f_churn(i);
  }
}

function thread_churn_notify() {
  level notify(#"churn", 4);
  waittillframeend();

  for(i = 0; i < 10; i++) {
    x = level.autotests.var_2d8db9854390eecd.f_churn[i];
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("f_churn: " + i, x, 4, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 242);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function f_waitframe(i) {
  level.autotests.var_2d8db9854390eecd.f_waitframe[i] = 0;
  waitframe();
  level.autotests.var_2d8db9854390eecd.f_waitframe[i] = 1;
  var_63a718d91714219d = autotests::function_e5041006e5cc3d56("f_waitframe wait: " + i, gettime(), level.autotests.var_2d8db9854390eecd.var_41b781359a9b9863 + 16, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 254);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function thread_waitframe() {
  level.autotests.var_2d8db9854390eecd.var_41b781359a9b9863 = gettime();

  for(i = 0; i < 10; i++) {
    thread f_waitframe(i);
  }

  wait 0.1;

  for(i = 0; i < 10; i++) {
    x = level.autotests.var_2d8db9854390eecd.f_waitframe[i];
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("f_waitframe:" + i, x, 1, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 272);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function f_waitframeend(i) {
  level.autotests.var_2d8db9854390eecd.f_waitframeend[i] = 0;
  waittillframeend();
  level.autotests.var_2d8db9854390eecd.f_waitframeend[i] = 1;
}

function thread_waitframeend() {
  for(i = 0; i < 10; i++) {
    thread f_waitframeend(i);
  }

  wait 0.1;

  for(i = 0; i < 10; i++) {
    x = level.autotests.var_2d8db9854390eecd.f_waitframeend[i];
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("f_waitframeend:" + i, x, 1, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 297);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function f_running_func() {
  for(i = 0; true; i++) {
    if(i == 3) {
      level notify(#"hash_14b5a188be82ddb1");
    }
  }

  return i;
}

function f_running_func_call() {
  level endon(#"hash_14b5a188be82ddb1");
  return f_running_func();
}

function f_running_thread_call() {
  level endon(#"hash_14b5a188be82ddb1");
  return childthread f_running_func();
}

function f_running_nested_1() {
  f_running_nested_2();
  autotests::function_d84657f448aaeef6("f_nested_1", 1, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 334);
}

function f_running_nested_2() {
  level endon(#"hash_14b5a188be82ddb1");
  f_running_nested_3();
  autotests::function_d84657f448aaeef6("f_nested_2", 0, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 342);
}

function f_running_nested_3() {
  f_running_nested_4();
  autotests::function_d84657f448aaeef6("f_nested_3", 0, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 348);
}

function f_running_nested_4() {
  f_running_nested_5();
  level notify(#"hash_14b5a188be82ddb1");
  autotests::function_d84657f448aaeef6("f_nested_4", 0, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 355);
}

function f_running_nested_5() {
  autotests::function_d84657f448aaeef6("f_nested_5", 1, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 360);
}

function f_running_nested_call() {
  thread f_running_nested_1();
  return true;
}

function thread_running_notify() {
  i = f_running_func_call();
  var_63a718d91714219d = autotests::function_dbbd10e009ede41e("thread_running_func_call:", i, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 373);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  i = f_running_thread_call();
  var_63a718d91714219d = autotests::function_dbbd10e009ede41e("thread_running_thread_call:", i, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 376);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  i = f_running_nested_call();
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("thread_running_nested_call:", i, 1, "scripts/autotests/gscunittest/test_gscunittest_threads.gsc", 379);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function main() {
  thread_churn();
  thread_wait();
  wait 0.1;
  thread_resume();
  wait 0.1;
  thread_wait_notify();
  wait 0.1;
  thread_terminate_notify();
  wait 0.1;
  thread_waittill_match();
  wait 0.1;
  thread_endon();
  wait 0.1;
  thread_waitframe();
  wait 0.1;
  thread_waitframeend();
  wait 0.1;
  thread_running_notify();
  thread_churn_notify();
  waittillframeend();
}