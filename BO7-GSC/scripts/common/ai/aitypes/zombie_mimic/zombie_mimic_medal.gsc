/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_mimic\zombie_mimic_medal.gsc
*************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;

#namespace namespace_99e0ce5d6ab94216;

function function_57b2d1bc4e78117f() {}

function function_cb6aaffca1a53fd8() {
  callback::add("on_entity_revealed", &function_13122efd6e20aabc);
}

function function_eebb37610fa6d82f() {
  callback::remove("on_entity_revealed", &function_13122efd6e20aabc);
}

function private function_13122efd6e20aabc(params) {
  var_d43828c0548aa2ee = params.var_ea8a8c50c7c7f096[0];
  var_e67b929c9afaae3b = params.var_e67b929c9afaae3b;

  if(isPlayer(var_d43828c0548aa2ee) && var_e67b929c9afaae3b === "damaged") {
    var_d43828c0548aa2ee namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_prophunt");
    function_eebb37610fa6d82f();
  }
}