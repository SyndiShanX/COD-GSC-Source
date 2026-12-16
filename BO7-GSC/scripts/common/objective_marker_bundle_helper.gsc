/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\objective_marker_bundle_helper.gsc
*************************************************************/

#using scripts\common\utility;

#namespace objective_marker_bundle_helper;

function function_aded78d14325f551() {
  if(function_276df282305685bb()) {
    return;
  }

  level.var_fdb512e0da2d2fc7 = function_9cb17c0e99d13db8();
}

function function_d98e9d627f2d8c28(bundlename, cache) {
  bundlexhash = bundlename;

  if(!isxhashasset(bundlename)) {
    bundlexhash = hashcat(%"hash_334a4b8da1c7fd3f", bundlename);
  }

  return utility::callsharedfunc(#"objective_marker_bundle_helper", #"createobjectivemarkerfrombundlexhash", bundlexhash, cache);
}

function function_276df282305685bb() {
  return isDefined(level.var_fdb512e0da2d2fc7);
}

function private function_9cb17c0e99d13db8() {
  var_fdb512e0da2d2fc7 = spawnStruct();
  var_fdb512e0da2d2fc7.backgroundoptions = [];
  var_fdb512e0da2d2fc7.backgroundoptions["default"] = 0;
  var_fdb512e0da2d2fc7.backgroundoptions["no_background"] = 1;
  var_fdb512e0da2d2fc7.backgroundoptions["carry_object"] = 2;
  var_fdb512e0da2d2fc7.backgroundoptions["mission"] = 3;
  var_fdb512e0da2d2fc7.backgroundoptions["mission_tracked"] = 4;
  var_fdb512e0da2d2fc7.backgroundoptions["poi"] = 5;
  var_fdb512e0da2d2fc7.backgroundoptions["circle"] = 6;
  var_fdb512e0da2d2fc7.backgroundoptions["diamond"] = 7;
  var_fdb512e0da2d2fc7.backgroundoptions["stronghold"] = 8;
  var_fdb512e0da2d2fc7.backgroundoptions["side_relative"] = 9;
  return var_fdb512e0da2d2fc7;
}