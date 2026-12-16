/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_13131f7e98f45305.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_6107ae6ec81b3c5c;

function init() {
  if(!isDefined(level.var_b46020f508530c15)) {
    level.var_b46020f508530c15 = [];
  }

  level thread function_c55f66d48e128bb4();
}

function function_c55f66d48e128bb4() {
  for(;;) {
    level waittill(#"connected", player);
    player thread function_282245e2743f09e6();
    player thread function_7e73ef4f5b87017f();
  }
}

function function_f13d6a76e92aeee1(callback) {
  if(!isDefined(level.var_b46020f508530c15)) {
    level.var_b46020f508530c15 = [];
  }

  level.var_b46020f508530c15[level.var_b46020f508530c15.size] = callback;
}

function function_9dd73e8bda2a8f56(removecallback) {
  temparray = [];

  foreach(callback in level.var_b46020f508530c15) {
    if(removecallback != callback) {
      temparray[temparray.size] = callback;
    }
  }

  level.var_b46020f508530c15 = temparray;
}

function function_282245e2743f09e6() {
  self endon(#"disconnect");

  for(;;) {
    self waittill(#"reload_start");
    callback::callback(#"reload_start", {
      #player: self
    });

    foreach(callback in level.var_b46020f508530c15) {
      self[[callback]]();
    }
  }
}

function function_7e73ef4f5b87017f() {
  self endon(#"disconnect");

  for(;;) {
    self waittill(#"hash_ef47b53296157ce6");
    callback::callback(#"reload", {
      #player: self
    });
  }
}