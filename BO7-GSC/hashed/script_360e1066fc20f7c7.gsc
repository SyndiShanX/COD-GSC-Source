/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_360e1066fc20f7c7.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace namespace_ad515cc075693db2;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"move_speed_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"move_speed_upgrade", #"hash_8b7b39470f2518c2", &function_7b26d4b81f6af8a);
  utility::registersharedfunc(#"move_speed_upgrade", #"hash_4aa03f4559ac50a5", &function_e8f0ae49cbc622bd);
}

function function_7b26d4b81f6af8a(rarity) {
  skillbundle = level.var_5ff959d4abc65644[#"move_speed_upgrade"][rarity];

  if(skillbundle) {
    self.hasMoveSpeedUpgrade = 1;
    self.var_6e52e79e24fa0b98 = skillbundle.var_6e52e79e24fa0b98;
    self.var_a26e96c22ff139cc = skillbundle.var_a26e96c22ff139cc;
    self.var_2d1fd44c5a89d950 = skillbundle.var_2d1fd44c5a89d950;
    self.var_93a88696825346fa = skillbundle.var_93a88696825346fa;

    if(!common::function_8ff835bf23198a0("hasMoveSpeedUpgrade")) {
      common::function_983eeeeb432f3d8("hasMoveSpeedUpgrade", self.var_6e52e79e24fa0b98, self.var_93a88696825346fa, self.var_6e52e79e24fa0b98, self.var_2d1fd44c5a89d950);
    }

    thread function_2168023562abc206();
    self.var_cb31536c75322929 = #"move_speed_upgrade";
    return true;
  }

  return false;
}

function function_e8f0ae49cbc622bd() {
  self notify(#"hash_6e804f24324074b9");
  self.hasMoveSpeedUpgrade = undefined;
  self.var_6e52e79e24fa0b98 = undefined;
  self.var_a26e96c22ff139cc = undefined;
  self.var_2d1fd44c5a89d950 = undefined;
  self.var_93a88696825346fa = undefined;
  self.var_a6f935b5718a3b36 = undefined;

  if(common::function_8ff835bf23198a0("hasMoveSpeedUpgrade")) {
    common::function_d85a92c557ea5a52("hasMoveSpeedUpgrade");
  }

  weapons::updatemovespeedscale();
}

function function_2168023562abc206() {
  self notify("dcd2952253aa657b");
  self endon("dcd2952253aa657b");
  self endon(#"hash_6e804f24324074b9");
  self endon(#"death_or_disconnect");

  while(self && self.hasMoveSpeedUpgrade) {
    var_b7f9f22a12246a25 = self.var_a6f935b5718a3b36;

    if(self crouchbuttonPressed()) {
      self.var_a6f935b5718a3b36 = self.var_93a88696825346fa;
    } else if(self issupersprinting()) {
      self.var_a6f935b5718a3b36 = self.var_2d1fd44c5a89d950;
    } else if(self issprinting()) {
      self.var_a6f935b5718a3b36 = self.var_a26e96c22ff139cc;
    } else {
      self.var_a6f935b5718a3b36 = self.var_6e52e79e24fa0b98;
    }

    if(var_b7f9f22a12246a25 == self.var_a6f935b5718a3b36) {
      waitframe();
      continue;
    }

    if(common::function_8ff835bf23198a0("hasMoveSpeedUpgrade")) {
      if(self issupersprinting()) {
        common::function_a0f5c85d465c5f0a("hasMoveSpeedUpgrade", self.var_2d1fd44c5a89d950);
      } else {
        common::function_a0f5c85d465c5f0a("hasMoveSpeedUpgrade", self.var_a26e96c22ff139cc);
      }
    }

    weapons::updatemovespeedscale();
    waitframe();
  }
}