/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a52709702eabc67.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace namespace_ad515cc075693db2;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"move_speed_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"move_speed_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"move_speed_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0) {
    self.var_bd5baee8b8ebbbf3 = {
      #bundle: var_337abaf6a67108d0
    };

    if(!common::function_8ff835bf23198a0("hasMoveSpeedUpgrade")) {
      common::function_983eeeeb432f3d8("hasMoveSpeedUpgrade", var_337abaf6a67108d0.var_6e52e79e24fa0b98, var_337abaf6a67108d0.var_93a88696825346fa, var_337abaf6a67108d0.var_6e52e79e24fa0b98, var_337abaf6a67108d0.var_2d1fd44c5a89d950);
    }

    thread function_4468adc9c9c6b9a7(var_337abaf6a67108d0);
    return true;
  }

  return false;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_6e804f24324074b9");
  self.var_bd5baee8b8ebbbf3 = undefined;

  if(common::function_8ff835bf23198a0("hasMoveSpeedUpgrade")) {
    common::function_d85a92c557ea5a52("hasMoveSpeedUpgrade");
  }

  weapons::updatemovespeedscale();
}

function private function_4468adc9c9c6b9a7(bundle) {
  self notify(#"hash_f4f1484a59baf6a7");
  self endon(#"hash_f4f1484a59baf6a7");
  self endon(#"hash_6e804f24324074b9");
  self endon(#"death_or_disconnect");

  while(self && self.var_bd5baee8b8ebbbf3) {
    var_b7f9f22a12246a25 = self.var_a6f935b5718a3b36;

    if(self crouchbuttonPressed()) {
      self.var_a6f935b5718a3b36 = bundle.var_93a88696825346fa;
    } else if(self issupersprinting()) {
      self.var_a6f935b5718a3b36 = bundle.var_2d1fd44c5a89d950;
    } else if(self issprinting()) {
      self.var_a6f935b5718a3b36 = bundle.var_a26e96c22ff139cc;
    } else {
      self.var_a6f935b5718a3b36 = bundle.var_6e52e79e24fa0b98;
    }

    if(var_b7f9f22a12246a25 == self.var_a6f935b5718a3b36) {
      waitframe();
      continue;
    }

    if(common::function_8ff835bf23198a0("hasMoveSpeedUpgrade")) {
      if(self issupersprinting()) {
        common::function_a0f5c85d465c5f0a("hasMoveSpeedUpgrade", bundle.var_2d1fd44c5a89d950);
      } else {
        common::function_a0f5c85d465c5f0a("hasMoveSpeedUpgrade", bundle.var_a26e96c22ff139cc);
      }
    }

    weapons::updatemovespeedscale();
    waitframe();
  }
}