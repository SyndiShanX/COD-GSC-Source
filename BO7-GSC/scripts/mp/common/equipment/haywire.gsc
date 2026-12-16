/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\haywire.gsc
***************************************************/

#using script_70843a09189799b6;
#using scripts\common\vehicle;

#namespace haywire;

function function_7f69a1eb3d590f76(applycallback) {
  self.var_3166aa89082d16f4 = applycallback;
}

function function_8238cd34bd133b52(entity) {
  var_7237854e3be197ca = entity.var_3166aa89082d16f4;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(entity && entity vehicle::is_vehicle() && !entity vehicle::is_husk()) {
    return &namespace_7482da0ef97c9b6::haywire_applied;
  }
}

function function_d7496c23fe4085d4(var_daaf54b453aef55c) {
  self.var_daaf54b453aef55c = var_daaf54b453aef55c;
}

function function_57b88bc7394677d8(entity) {
  var_7237854e3be197ca = entity.var_daaf54b453aef55c;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(entity && entity vehicle::is_vehicle() && !entity vehicle::is_husk()) {
    return &namespace_7482da0ef97c9b6::haywire_cleared;
  }
}