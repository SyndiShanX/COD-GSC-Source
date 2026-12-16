/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66f322ebddc9485b.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using script_60cc31ea91d0ad55;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;

#namespace namespace_4de6ef4948d8552c;

function function_8bc82ab7848e6db() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_826d4d7d3ddd05a3);
  callback::get_template(self.animsetname) callback::add("on_is_moving_melee_changed", &function_f66695cdf2c14061);
  callback::get_template(self.animsetname) callback::add("on_is_crawling_changed", &function_8dc033062fdcc65d);
}

function function_b2e725b07a9f19e3() {
  namespace_56081b33e0a40eac::function_d9c6262c2bdb331c();
  thread namespace_a50d654301397324::wander_listener();
  thread function_10435f60f28074e6();
  thread function_8496c725cdf8859e();
  thread function_59ec190a2810fbe3();
}

function private function_826d4d7d3ddd05a3(params) {
  var_4dd9c210b998e030 = function_565827781d82d7c1();

  record3dtext("<dev string:x24>" + var_4dd9c210b998e030, self.origin + (0, 0, 48), (1, 0, 0), "<dev string:x39>", self);
}

function private function_f66695cdf2c14061(params) {
  function_565827781d82d7c1();
}

function private function_8dc033062fdcc65d(params) {
  if(asm::asm_currentstatehasflag(self.asmname, "move")) {
    namespace_56081b33e0a40eac::function_ad9fd4f4fff4cdcd();
  }
}

function private function_565827781d82d7c1() {
  animset = self.animsetname;

  if(!(isDefined(level.var_f03703868f9e8a4d[self.animsetname]) && isDefined(level.var_f03703868f9e8a4d[self.animsetname]))) {
    animset = self findoverridearchetype("default");
  }

  featurearray = [];
  alias = self function_805ca5e408d630c0(animset, "move_loop", featurearray, 1);
  self function_695b8e1b655c2796("move", alias);

  if(asm::asm_currentstatehasflag(self.asmname, "move")) {
    asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
  }

  return alias;
}

function private function_10435f60f28074e6() {
  self endon(#"death");

  while(true) {
    self waittill(#"investigate_start");

    if(zombie_utils::function_4bf8f8029470b1a() <= 20) {
      move_speed = "investigate";
      zombie_utils::function_a8ce00e0448cb6f0(move_speed, "investigate", 23);
      self waittill(#"hash_10f55bc20e3ff036");
      zombie_utils::function_a8ce00e0448cb6f0(undefined, "investigate");
    }
  }
}

function private function_8496c725cdf8859e() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_65b20bec77a97f2a");
    function_565827781d82d7c1();

    if(asm::asm_currentstatehasflag(self.asmname, "move")) {
      self animmode("normal");
      self motionwarpcancel();
      self orientmode("face motion");
    }
  }
}

function private function_59ec190a2810fbe3() {
  self endon(#"death", #"hash_380b82d19d8f6233");

  while(true) {
    self waittill(#"hash_df8719ff4ed91a8c");
    function_565827781d82d7c1();

    if(asm::asm_currentstatehasflag(self.asmname, "move")) {
      self animmode("normal");
      self motionwarpcancel();
      self orientmode("face motion");
    }
  }
}