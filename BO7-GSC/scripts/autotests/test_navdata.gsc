/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_navdata.gsc
**********************************************/

#using scripts\autotests\autotests;

#namespace test_navdata;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_navdata.gsc", #"ai", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests::function_5c8c87763724c132();
  return true;
}

function function_749fab9fb8e11de7() {
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  autotests::function_d84657f448aaeef6("Map has navmesh?", isnavmeshloaded(), "scripts/autotests/test_navdata.gsc", 24);
  var_1fda954562ddb26d = getnavbounds();
  autotests::function_d84657f448aaeef6("Map has nav bounds?", isDefined(var_1fda954562ddb26d), "scripts/autotests/test_navdata.gsc", 27);
  autotests::function_d84657f448aaeef6("Map has tacgraph?", hastacgraph(), "scripts/autotests/test_navdata.gsc", 29);
  autotests::function_e5040106e5cc1c59("Map has nav zones?", getzonecount(), 0, "scripts/autotests/test_navdata.gsc", 31);
  autotests::function_e5040106e5cc1c59("Map has fixed path nodes?", getpathfixednodecount(), 0, "scripts/autotests/test_navdata.gsc", 33);
  return false;
}