/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\unittest\util.gsc
**************************************/

#namespace util;

function test_print(msg) {
  msg = "SCR_TEST: " + msg;
  sysprint(msg);

  if(!isDefined(level.var_49a2bb622d327d98)) {
    level.var_49a2bb622d327d98 = getdvarint(@ "hash_afbf853954f73b57", 0) != 0;
  }

  if(level.var_49a2bb622d327d98) {
    println(msg);
  }
}

function test_begin(tag) {
  test_print(tag + "_begin");
}

function test_end(tag) {
  test_print(tag + "_end");
}