/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d57c26dd1487f0e.gsc
**********************************************/

#using scripts\unittest\util;

#namespace namespace_a85bcb05dca0db6;

function error_print(msg, var) {
  if(isDefined(var)) {
    util::test_print(msg + ": defined");
    return;
  }

  util::test_print(msg + ": not defined");
}

function func(a, b, c) {}

function cond_func() {
  util::test_print("cond func");
  return true;
}

function params() {
  s = spawnStruct();
  util::test_print("func param");
  func(1, "x", s);
  util::test_print("meth param");
  s func(1, "x", s);
  util::test_print("func thread param");
  thread func(1, "x", s);
  util::test_print("meth thread param");
  s thread func(1, "x", s);
  f = &func;
  util::test_print("func pointer param");
  thread[[f]](1, "x", s);
  util::test_print("meth pointer param");
  s thread[[f]](1, "x", s);
}

function types() {
  x = 1;
  s = spawnStruct();
  a = [1, 2, 3, 4, 5, 6];
  v = (1, 2, 3);
  p = level.players[0];
  str = "foo";
  y = x + s;
  error_print("+", y);
  y = x < str;
  error_print("lt", y);
  y = x >= str;
  error_print("ge", y);
  y = 1;
  y++;
  error_print("inc float", y);
  s++;
  error_print("inc struct", s);
  y = s && cond_func();
  error_print("and struct", y);
  y = s || cond_func();
  error_print("or struct", y);
  y = x < str || cond_func();
  error_print("or expr", y);
  util::test_print("array field");
  x = a.foo;
  util::test_print("array field ref");
  a.foo = 0;
  util::test_print("vector field");
  x = v.foo;
  util::test_print("vector field ref");
  v.foo = 0;
  s.a[0] = 1;
  y = s.a[1];
  error_print("unknown array int", y);
  y = s.a["hi"];
  error_print("unknown array string", y);
  util::test_print("vec ref");
  v[0] = 0;
  util::test_print("str ref");
  str[0] = "x";
  s[0] = 0;
  util::test_print("array ref bad int index");
  a[16777216] = 0;
  util::test_print("array ref bad struct index");
  a[s] = 0;
  util::test_print("ent field array ref");
  p.team[0] = 0;
  util::test_print("ent array ref");
  p[0] = 0;
  y = v[3];
  error_print("vec bad int index", y);
  y = v["hi"];
  error_print("vec str index", y);
  y = str[3];
  error_print("str bad int index", y);
  y = str["hi"];
  error_print("str str index", y);
  y = a[16777216];
  error_print("array bad int index", y);
  y = a[s];
  error_print("array struct index", y);
  y = p[0];
  error_print("ent array index", y);
  util::test_print("str clear");
  s[0] = undefined;
  util::test_print("array clear bad int index");
  a[16777216] = undefined;
  util::test_print("array clear struct index");
  a[s] = undefined;
  util::test_print("array clear player");
  p[0] = undefined;
  util::test_print("array clear vector");
  v[0] = undefined;
  y = v.size;
  error_print("vector size", y);
  y = s.size;
  error_print("struct size", y);
  y = p.size;
  error_print("player size", y);
  y = x.size;
  error_print("int size", y);
  util::test_print("bad vector");
}

function wait_notify() {
  s = spawnStruct();
  x = 1;
  wait - 1;
  wait - 1;
  wait 16777216;
  wait s;
  level waittill(1);
  x waittill(#"foo");
  level endon(1);
  x endon(#"foo");
  level notify(1);
  x notify(#"foo");
}

function switch_func(msg, var) {
  util::test_print(msg);

  switch (var) {
    case 0:
      util::test_print("0");
      break;
    case #"":
      util::test_print("empty");
      break;
    default:
      util::test_print("default");
      break;
  }

  util::test_print(msg + " end");
}

function switch_test() {
  switch_func("switch float", 1);
  switch_func("switch bad int", 16777216);
  switch_func("switch struct", spawnStruct());
  switch_func("switch vec", [1, 2, 3]);
}

function cond() {
  s = spawnStruct();

  if(s) {
    util::test_print("struct if");
  } else {
    util::test_print("struct else");
  }

  if(!s) {
    util::test_print("struct not if");
  } else {
    util::test_print("struct not else");
  }

  x = 1;
  y = "hi";

  if(x < y) {
    util::test_print("lt if");
  } else {
    util::test_print("lt else");
  }

  if(s && cond_func()) {
    util::test_print("and if");
  } else {
    util::test_print("and else");
  }

  if(s || cond_func()) {
    util::test_print("or if");
  } else {
    util::test_print("or else");
  }

  if(!(s < 1) && cond_func()) {
    util::test_print("!bool and if");
  } else {
    util::test_print("!bool and else");
  }

  if(!(s < 1) || cond_func()) {
    util::test_print("!bool or if");
  } else {
    util::test_print("!bool or else");
  }

  if(!s && cond_func()) {
    util::test_print("!struct and if");
  } else {
    util::test_print("!struct and else");
  }

  if(!s || cond_func()) {
    util::test_print("!struct or if");
  } else {
    util::test_print("!struct or else");
  }

  if(!(s && cond_func())) {
    util::test_print("!(and) if");
  } else {
    util::test_print("!(and) else");
  }

  if(!(s || cond_func())) {
    util::test_print("!(or) if");
  } else {
    util::test_print("!(or) else");
  }

  c = 0;

  while(x < y) {
    util::test_print("lt while: " + c);
    c++;

    if(c > 2) {
      break;
    }
  }

  c = 0;

  while(!(x < y)) {
    util::test_print("!lt while: " + c);
    c++;

    if(c > 2) {
      break;
    }
  }

  c = 0;

  while(c < 2 && x < y) {
    util::test_print("lt for: " + c);
    c++;

    if(c > 2) {
      break;
    }

    s++;
  }

  c = 0;

  while(c < 2 && !(x < y)) {
    util::test_print("!lt for: " + c);
    c++;

    if(c > 2) {
      break;
    }

    s++;
  }

  b = s ? 1 : 0;

  if(b) {
    util::test_print("struct ternary if");
  } else {
    util::test_print("struct ternary else");
  }

  b = !s ? 1 : 0;

  if(b) {
    util::test_print("struct ternary not if");
    return;
  }

  util::test_print("struct ternary not else");
}

function is_true_print(val, name) {
  b = istrue(val);

  if(!isDefined(b)) {
    b = "undefined";
  }

  d = isDefined(val);
  util::test_print("is_true: " + name + ": " + b + " isdefined: " + d);
}

function is_true() {
  a = [];
  is_true_print(a, "array");
  s = spawnStruct();
  is_true_print(s, "struct");
}

function builtin() {
  key = getarraykey(undefined, -1);
  util::test_print("builtin");
  p = &getarraykey;
  key = builtin[[p]](undefined, -1);
  util::test_print("builtin pointer");
  p = undefined;
  builtin[[p]](1, 2, 3);
  util::test_print("builtin pointer invalid");
  m = undefined;
  m moveTo(1, 2, 3);
  util::test_print("builtin method");
  p = &moveto;
  m builtin[[p]](1, 2, 3);
  util::test_print("builtin method pointer");
  p = undefined;
  m builtin[[p]](1, 2, 3);
  util::test_print("builtin method pointer invalid");
}

function n3() {
  return 1 + spawnStruct();
}

function n2() {
  n3();
}

function n1(index) {
  if(index <= 0) {
    n2();
    return;
  }

  n1(index - 1);
}

function nested() {
  n1(3);
  util::test_print("nested");
}

function function_1f0b676f7bbb7b13(count) {
  level endon(#"vm_execute_error_context");
  new_count = count - 1;
  util::test_print("vm_execute_error_context: " + count);

  if(count <= 0) {
    x = new_count + spawnStruct();
    util::test_print("vm_execute_error_context: done");
    return;
  }
}

function function_1f0b686f7bbb7d46(count) {
  function_1f0b676f7bbb7b13(count);
}

function function_5e852b27595bd97e(count) {
  function_1f0b686f7bbb7d46(count);
}

function function_8156fc615aa39e50(count) {
  new_count = count - 1;
  util::test_print("vm_execute_error_stack: " + count);

  if(count <= 0) {
    x = new_count + spawnStruct();
    util::test_print("vm_execute_error_stack: done");
    return;
  }
}

function function_8156ff615aa3a4e9(count) {
  function_8156fc615aa39e50(count);
}

function function_b8e7e5466cca38e9(count) {
  function_8156ff615aa3a4e9(count);
}

function function_5455b14e60f68eae() {
  function_5e852b27595bd97e(3);
  function_b8e7e5466cca38e9(3);
}

function main() {
  util::test_begin("Error");
  params();
  types();
  wait_notify();
  switch_test();
  cond();
  is_true();
  builtin();
  nested();
  function_5455b14e60f68eae();
  util::test_end("Error");
}