/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_689b4e6de3cb80e2.gsc
**********************************************/

#using script_e92a9717969a5cd;

#namespace namespace_4306fdf641484f1f;

function function_5f7c21d0e76269df() {
  if(!namespace_a68527531b15d998::is_playing()) {
    return false;
  }

  currentstate = namespace_a68527531b15d998::function_61ef70c09bb251e6();
  return currentstate == "loop";
}

function exit_loop() {
  namespace_a68527531b15d998::function_6bcab73c78e9c7f9("exit_loop");
}

function play(var_427b2d8d9c418ebc) {
  if(namespace_a68527531b15d998::is_playing()) {
    namespace_a68527531b15d998::function_8139c689ec307f5d();
  }

  return namespace_a68527531b15d998::function_2bc66fee84f67ab3("europa_simple_loop", var_427b2d8d9c418ebc);
}