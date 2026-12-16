/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_262824aef921ad87.gsc
**********************************************/

#using scripts\mp\loot\common_cache.gsc;
#using scripts\common\callbacks;

#namespace specialty_looter;

function autoexec preinit() {
  level callback::add(#"lootcacheaddadditionalloot", &function_5669a350dc2f0e2);
}

function private function_5669a350dc2f0e2(params) {
  if(isPlayer(self) && self hasperk("specialty_looter")) {
    chance = level.perkbundles["specialty_looter"].var_7896382cf547845c;

    if(randomfloat(100) < chance) {
      var_cab6559204c0e0d6 = common_cache::function_73fc13f2febd3a2("specialty_looter");
      common_cache::function_a136b84fc5c0dfab(params.cache, var_cab6559204c0e0d6.spawnlist, var_cab6559204c0e0d6.spawncount, 1);
    }
  }
}