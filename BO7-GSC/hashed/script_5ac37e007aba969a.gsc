/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5ac37e007aba969a.gsc
**********************************************/

#using script_21307da6b7fcd97c;
#using scripts\autotests\autotests;
#using scripts\unittest\util;

#namespace namespace_51e6bfb4f7757ee;

function add() {
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("add: ", self, level.autotests.var_2d8db9854390eecd, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 15);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function patch_self_check() {
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("patch_self_check: ", self.var_73e70c4023aab64c, "yes", "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 20);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function meth_patch() {
  self.value = 1;
}

function meth() {
  s = spawnStruct();
  s meth_patch();
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("meth: ", s.value, 1, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 33);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  patch_self_check();
}

function func_patch() {
  return false;
}

function func() {
  x = func_patch();
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("func: ", x, 0, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 46);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function function_e64981ca21a30fba(s) {
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("s.active: 1:", s.active, 1, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 51);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("s.notcanon: 1:", s.notcanon, "hi", "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 52);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function function_5efc96e119d0e55(s) {
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("s.active: 2:", s.active, 2, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 57);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("s.notcanon: 2:", s.notcanon, "bye", "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 58);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function vars_update(s) {
  s.active = 2;
  s.notcanon = "bye";
}

function vars() {
  s = spawnStruct();
  s.active = 1;
  s.notcanon = "hi";
  function_e64981ca21a30fba(s);
  vars_update(s);
  function_5efc96e119d0e55(s);
}

function func_thread() {
  autotests::function_d84657f448aaeef6("func_thread", 1, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 84);
}

function thread_wait_patch(deep) {
  x = 0;

  if(deep == 0) {
    level.autotests.var_2d8db9854390eecd.thread_wait_patch = 0;
    level waittill(#"thread_wait");
    level.autotests.var_2d8db9854390eecd.thread_wait_patch = 111;
    return;
  }

  if(deep > 0) {
    level.autotests.var_2d8db9854390eecd.thread_wait_patch = deep;
    thread_wait_native(deep - 1);
    return;
  }

  level.autotests.var_2d8db9854390eecd.thread_wait_patch = deep;
  thread thread_wait_native(deep + 1);
}

function thread_wait_native(deep) {
  thread_wait_patch(deep);
}

function thread_wait_local() {
  x = 0;
  thread_wait(1);
}

function thread_wait(ignorelocal) {
  local = ignorelocal ? "2:" : "1:";
  level.autotests.var_2d8db9854390eecd.thread_wait_patch = -10;
  thread thread_wait_native(0);
  level notify(#"thread_wait");
  waittillframeend();
  x = level.autotests.var_2d8db9854390eecd.thread_wait_patch;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("thread_wait_native: 0:" + local, x, 111, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 128);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.thread_wait_patch = -10;
  thread thread_wait_native(1);
  level notify(#"thread_wait");
  waittillframeend();
  x = level.autotests.var_2d8db9854390eecd.thread_wait_patch;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("thread_wait_native: 0:" + local, x, 111, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 135);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.thread_wait_patch = -10;
  thread thread_wait_native(-1);
  level notify(#"thread_wait");
  waittillframeend();
  x = level.autotests.var_2d8db9854390eecd.thread_wait_patch;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("thread_wait_native: 0:" + local, x, 111, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 142);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  if(!ignorelocal) {
    thread_wait_local();
    waittillframeend();
  }
}

function native_wait() {
  waittillframeend();
}

function patch_wait_frameend() {
  level.autotests.var_2d8db9854390eecd.patch_wait = 2;
  waittillframeend();
  level.autotests.var_2d8db9854390eecd.patch_wait = 3;
}

function patch_wait() {
  level.autotests.var_2d8db9854390eecd.patch_wait = 1;
  patch_wait_frameend();
  x = level.autotests.var_2d8db9854390eecd.patch_wait;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("patch_wait:", x, 3, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 170);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.patch_wait = 4;
  waittillframeend();
  x = level.autotests.var_2d8db9854390eecd.patch_wait;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("patch_wait: end", x, 4, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 174);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function define() {
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("define: int: ", 1, 1, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 179);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("define: float: ", 2.2, 2.2, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 180);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function f1() {
  autotests::function_d84657f448aaeef6("fp1", 1, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 185);
}

function f2(tp) {
  [[tp]]("fp2");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("fp2: tp:", isfunction(tp), 1, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 191);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function func_pointer() {
  fp1 = &f1;
  [[fp1]]();
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("fp1", isfunction(fp1), 1, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 198);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  fp2 = &util::test_print;
  f2(fp2);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("fp2", isfunction(fp2), 1, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 202);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function far() {
  namespace_e216742f88f964f7::patch_far();
}

function e5(t, n) {
  f = 6;
}

function e4(t, n) {
  e = 5;
  e5(t, n);
}

function e3(t, n) {
  d = 4;
  e4(t, n);
}

function e2(t, n) {
  c = 3;
  e3(t, n);
}

function e1(t, n) {
  b = 2;
  e2(t, n);
}

function endontest_endon(t, n) {
  test = "endontest_" + t;
  level endon(test);
  e1(t, n);
}

function stack_patch_waittill_leaf() {
  function_d37edf5a4a08a77a("stack_patch_waittill_leaf");
}

function stack_patch_waittill_node() {
  function_d37edf5a4a08a77a("stack_patch_waittill_node");
  stack_patch_waittill_leaf();
}

function stack_patch_waittill_stack() {
  function_d37edf5a4a08a77a("stack_patch_waittill_stack");
  stack_patch_waittill_leaf();
}

function stack_patch_waittill_root() {
  function_d37edf5a4a08a77a("stack_patch_waittill_root");
  stack_patch_waittill_node();
  stack_patch_waittill_stack();
}

function stack_patch_waittill_context_patch() {}

function stack_patch_waittill_context(s) {
  function_6b7a9f3b658487fb(s.value);
  s.value++;
  stack_patch_waittill_context_patch();
  waittillframeend();
  function_6b7a9f3b658487fb(s.value);
}

function stack_patch_waittill_context_far_patch() {}

function stack_patch_waittill_context_far(s) {
  function_6b7a9f3b658487fb(s.value);
  s.value++;
  stack_patch_waittill_context_far_patch();
  waittillframeend();
  function_6b7a9f3b658487fb(s.value);
}

function stack_patch_thread() {
  level waittill(#"stack_patch");
}

function stack_patch_thread_leaf() {
  stack_patch_thread();
}

function stack_patch_thread_node() {}

function stack_patch_thread_root() {
  stack_patch_thread_node();
}

function function_d37edf5a4a08a77a(str) {
  x = level.autotests.var_2d8db9854390eecd.stack_patch;

  if(!isDefined(x)) {
    x = [];
  }

  x[x.size] = str;
  level.autotests.var_2d8db9854390eecd.stack_patch = x;
}

function function_6b7a9f3b658487fb(val) {
  x = level.autotests.var_2d8db9854390eecd.var_4ac801ffb8541ae1;

  if(!isDefined(x)) {
    x = [];
  }

  x[x.size] = val;
  level.autotests.var_2d8db9854390eecd.var_4ac801ffb8541ae1 = x;
}

function stack_patch() {
  function_d37edf5a4a08a77a("stack_patch");
  thread stack_patch_waittill_root();
  x = level.autotests.var_2d8db9854390eecd.stack_patch;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch: 0:", x[0], "stack_patch", "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 341);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch: 1:", x[1], "stack_patch_waittill_root", "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 342);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch: 2:", x[2], "stack_patch_waittill_node", "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 343);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch: 3:", x[3], "stack_patch_waittill_leaf", "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 344);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch: 4:", x[4], "stack_patch_waittill_stack", "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 345);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch: 5:", x[5], "stack_patch_waittill_leaf", "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 346);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  s = spawnStruct();
  s.value = 0;
  thread stack_patch_waittill_context(s);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch_waittill_context:", s.value, 1, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 351);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  x = level.autotests.var_2d8db9854390eecd.var_4ac801ffb8541ae1;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch_s: 0:", x[0], 0, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 353);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  thread stack_patch_waittill_context_far(s);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch_waittill_context:", s.value, 2, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 356);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  x = level.autotests.var_2d8db9854390eecd.var_4ac801ffb8541ae1;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch_s: 1:", x[1], 1, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 358);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  waittillframeend();
  x = level.autotests.var_2d8db9854390eecd.var_4ac801ffb8541ae1;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch_s: 3:", x[2], 2, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 362);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("stack_patch_s: 3:", x[3], 2, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 363);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  waitframe();
  stack_patch_thread_root();
  level notify(#"stack_patch");
  waittillframeend();
}

function builtin_patch() {
  x = getdvarint(@ "builtin_patch", 1);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("builtin_patch:", x, 1, "scripts/autotests/gscunittest/test_gscunittest_patch.gsc", 376);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function main() {
  s = spawnStruct();
  s.var_73e70c4023aab64c = "yes";
  func();
  s meth();
  add();
  vars();
  thread func_thread();
  thread_wait();
  patch_wait();
  define();
  func_pointer();
  far();
  stack_patch();
  builtin_patch();
}