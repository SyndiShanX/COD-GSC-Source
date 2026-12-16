/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_312438f62e2b9021.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\supers;

#namespace namespace_796a67b798686005;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"bubble_shield_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"bubble_shield_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"bubble_shield_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"bubble_shield_upgrade"][rarity];
  var_1bd6750cdd6fa932 = var_337abaf6a67108d0.var_a7bfe70587b90cbf;

  if(var_1bd6750cdd6fa932) {
    thread function_6a70b1970dd7c01c(var_1bd6750cdd6fa932);
  }

  if(var_337abaf6a67108d0.var_cae1d202b3f179c5) {
    if(!self.var_f83910a571829e83) {
      self.var_f83910a571829e83 = {};
    }

    self.var_f83910a571829e83.var_135e34021a3776b7 = var_337abaf6a67108d0.var_cae1d202b3f179c5;
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_fff514b83f9aa71b");

  if(self.var_f83910a571829e83.var_135e34021a3776b7) {
    self.var_f83910a571829e83.var_135e34021a3776b7 = undefined;
  }
}

function private function_6a70b1970dd7c01c(var_1bd6750cdd6fa932) {
  self endon(#"death_or_disconnect", #"hash_fff514b83f9aa71b");

  while(true) {
    self waittill(#"hash_7d3ff51786c6bca0", var_3abd04785e5f60fc);
    var_3abd04785e5f60fc callback::add(#"hash_4dad37a52569e8b0", &function_23af970fba5b276);
    var_3abd04785e5f60fc callback::add(#"player_exit_bubble_shield", &function_17018ecc167a3fa);
    var_3abd04785e5f60fc.var_1bd6750cdd6fa932 = var_1bd6750cdd6fa932;
  }
}

function private function_23af970fba5b276(params) {
  if(!params.player callback::exists(#"hash_6d4c447a77cf9501", &function_b22b80c56a8d8e86)) {
    params.player callback::add(#"hash_6d4c447a77cf9501", &function_b22b80c56a8d8e86);
  }
}

function private function_17018ecc167a3fa(params) {
  if(!params.player callback::exists(#"hash_6d4c447a77cf9501", &function_b22b80c56a8d8e86)) {
    return;
  }

  var_44a7fcca42c09022 = params.player.var_ae2956efdf721fbe;

  foreach(var_3abd04785e5f60fc in var_44a7fcca42c09022) {
    if(var_3abd04785e5f60fc.var_1bd6750cdd6fa932) {
      return;
    }
  }

  params.player callback::remove(#"hash_6d4c447a77cf9501", &function_b22b80c56a8d8e86);
}

function private function_b22b80c56a8d8e86(params) {
  if(utility::getdamagetype(params.smeansofdeath) != #"bullet") {
    return false;
  }

  if(supers_mp::getsuperrefforsuperweapon(params.objweapon)) {
    return false;
  }

  if(self != params.einflictor) {
    return false;
  }

  var_44a7fcca42c09022 = self.var_ae2956efdf721fbe;
  var_86b1f649ce31c5ec = 0;

  foreach(var_3abd04785e5f60fc in var_44a7fcca42c09022) {
    if(self.sessionsquadid == var_3abd04785e5f60fc.connectedplayer.sessionsquadid && var_3abd04785e5f60fc.var_1bd6750cdd6fa932 > var_86b1f649ce31c5ec) {
      var_86b1f649ce31c5ec = var_3abd04785e5f60fc.var_1bd6750cdd6fa932;
    }
  }

  return var_86b1f649ce31c5ec > randomfloat(1);
}