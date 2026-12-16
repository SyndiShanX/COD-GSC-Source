/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_edb2a97abd8faad.gsc
*********************************************/

#using scripts\asm\asm;
#using scripts\common\ai\aitypes\aries_boss\aries_boss;

#namespace namespace_40dda327b346f378;

function function_3ee8405e0d6b0de8(asmname, statename, params) {
  profilestart();

  if(level.var_1ca811e79d967712.var_8bb36c1a11c81188) {
    self function_786bb6aa1b76c7ee("dragons_breath_high", 1);
    self function_786bb6aa1b76c7ee("in_dragons_breath", 1);
    thread aries_boss::function_8138594e895d03ae(1);
  }

  profilestop();
}

function function_dba3917d50a06c58(asmname, statename, params) {
  alias = self getaiblackboarddynamic("dragons_breath_left") ? "left_" : "right_";

  if(self getaiblackboarddynamic("dragons_breath_high")) {
    alias += "up";
    alias += self.var_a758339b4e0a1e70 ? "_tall" : "";
  } else {
    alias += "down";
  }

  var_1236f1964234c747 = asm::asm_chooseanim(asmname, statename, alias);
  return var_1236f1964234c747;
}

function function_f0a6ddf81962185d(asmname, statename, params) {
  alias = self getaiblackboarddynamic("projectile_up") ? "up" : "down";
  var_2083c61c8827000f = asm::asm_chooseanim(asmname, statename, alias);
  return var_2083c61c8827000f;
}