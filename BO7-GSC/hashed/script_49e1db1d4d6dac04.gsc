/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_49e1db1d4d6dac04.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\utility\player;

#namespace namespace_ec2880ac17ea1f19;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"armor_regen", &init);
}

function init() {
  utility::registersharedfunc(#"armor_regen", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"armor_regen", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"armor_regen"][rarity];

  if(!var_337abaf6a67108d0.var_62973389be558bde || !var_337abaf6a67108d0.var_6b40174437922dc || !var_337abaf6a67108d0.var_7a759e7e8914e782) {
    assertmsg("<dev string:x24>");
    return false;
  }

  thread function_252e4dba5b10a841(var_337abaf6a67108d0.var_62973389be558bde, var_337abaf6a67108d0.var_6b40174437922dc, var_337abaf6a67108d0.var_7a759e7e8914e782);
  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_efb1d116ffa01ee4");
}

function private function_252e4dba5b10a841(var_6ea9ec7bad812d5b, var_939810ab0de78cdb, var_d44754a332142a37) {
  self endon(#"disconnect");
  self endon(#"hash_efb1d116ffa01ee4");

  while(true) {
    childthread function_256a9bbbabae1127(var_6ea9ec7bad812d5b, var_939810ab0de78cdb, var_d44754a332142a37);
    utility::waittill_any("damage", "damage_armor");
  }
}

function private function_256a9bbbabae1127(var_6ea9ec7bad812d5b, var_939810ab0de78cdb, var_d44754a332142a37) {
  self endon(#"damage");
  self endon(#"damage_armor");
  self endon(#"hash_8f8206a1b5bfc45c");
  wait var_d44754a332142a37;
  var_196627b4acfeb73f = level.var_1bfbe247e8d32b1b;
  var_f7432caf015a3a2a = var_196627b4acfeb73f * var_939810ab0de78cdb;
  var_7dd4f6e3729d2fbd = armor::function_7cab715322b410f3();
  var_9a3ef44735f8452b = max(int(ceil(var_7dd4f6e3729d2fbd / var_196627b4acfeb73f)), 1);
  var_4e245f24cb5a750e = var_9a3ef44735f8452b * var_196627b4acfeb73f;

  while(var_7dd4f6e3729d2fbd < var_4e245f24cb5a750e) {
    if(!player::isinlaststand(self)) {
      if(var_7dd4f6e3729d2fbd + var_f7432caf015a3a2a >= var_4e245f24cb5a750e) {
        var_f7432caf015a3a2a = var_4e245f24cb5a750e - var_7dd4f6e3729d2fbd;
      }

      armor::repair_armor(var_f7432caf015a3a2a);
    }

    wait var_6ea9ec7bad812d5b;
    var_7dd4f6e3729d2fbd = armor::function_7cab715322b410f3();
  }
}