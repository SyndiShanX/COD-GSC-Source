/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_441ca2f1410fd990.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace namespace_3cb023ff5a0259a5;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"reload_and_run", &init);
}

function init() {
  utility::registersharedfunc(#"reload_and_run", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"reload_and_run", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"reload_and_run"][rarity];
  var_3c6e807ed3e7d6cd = var_337abaf6a67108d0.var_28680a4a03ee084f;
  var_39cb857719e8f3ce = var_337abaf6a67108d0.var_384f582e7158a75c;

  if(!var_3c6e807ed3e7d6cd || !var_39cb857719e8f3ce) {
    assertmsg("<dev string:x24>");
    return false;
  }

  self.var_873a97bbfecee68d = var_3c6e807ed3e7d6cd;
  self.var_6f41d67758cfd09a = var_39cb857719e8f3ce;

  if(!callback::exists(#"reload", &function_5b7192f527dc0a6d)) {
    callback::add(#"reload", &function_5b7192f527dc0a6d);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_c84b4e9130192124");
  function_fbd2dea11644ab9b();
  self.var_873a97bbfecee68d = undefined;
  self.var_6f41d67758cfd09a = undefined;
  callback::remove(#"reload", &function_5b7192f527dc0a6d);
}

function private function_5b7192f527dc0a6d(params) {
  self notify("f77dc849d6db09b3");
  self endon("f77dc849d6db09b3");
  self endon(#"death");
  self endon(#"hash_c84b4e9130192124");

  if(!common::function_8ff835bf23198a0("skill_reload_and_run_reload_end")) {
    common::function_ac4bf3256b2545e3("skill_reload_and_run_reload_end", self.var_873a97bbfecee68d);
  }

  if(!weapons::function_67041fa03f87323c("skill_reload_and_run_reload_end")) {
    weapons::addextramovespeed("skill_reload_and_run_reload_end", self.var_873a97bbfecee68d);
  }

  weapons::updatemovespeedscale();
  wait self.var_6f41d67758cfd09a;
  function_fbd2dea11644ab9b();
}

function private function_fbd2dea11644ab9b() {
  if(common::function_8ff835bf23198a0("skill_reload_and_run_reload_end")) {
    common::function_d85a92c557ea5a52("skill_reload_and_run_reload_end");
  }

  if(weapons::function_67041fa03f87323c("skill_reload_and_run_reload_end")) {
    weapons::removeextramovespeed("skill_reload_and_run_reload_end");
  }

  weapons::updatemovespeedscale();
}