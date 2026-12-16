/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\scuba_gasmask.gsc
*********************************************************/

#using scripts\mp\br\gametypes\br_pickups.gsc;
#using scripts\common\gasmask;
#using scripts\common\swim_common;
#using scripts\common\utility;

#namespace scuba_gasmask;

function init() {
  utility::registersharedfunc(#"scubagasmask", #"hash_850fcb1897ad4146", &hasscubagasmask);
  utility::registersharedfunc(#"scubagasmask", #"isscubagasmaskequipped", &isscubagasmaskequipped);
  utility::registersharedfunc(#"scubagasmask", #"removescubagasmaskfromplayer", &removescubagasmaskfromplayer);
  utility::registersharedfunc(#"scubagasmask", #"updatescubagasmask", &updatescubagasmask);
  utility::registersharedfunc(#"scubagasmask", #"monitorscubagasmaskdamage", &function_7f005ffe7b976cb4);
  utility::registersharedfunc(#"scubagasmask", #"hash_cc84cf24b6d2c5b2", &isusingscubagasmask);
}

function private isusingscubagasmask(player) {
  return istrue(self.usingscubagasmask);
}

function hasscubagasmask(player) {
  return isusingscubagasmask(player) && gasmask::hasgasmask(player);
}

function isscubagasmaskequipped(player) {
  return hasscubagasmask(player) && gasmask::function_799e5d7cad9440ce(player);
}

function removescubagasmaskfromplayer(player) {
  if(hasscubagasmask(player)) {
    player.usingscubagasmask = undefined;
  }
}

function updatescubagasmask(player, isunderwater) {
  if(isDefined(player) && isDefined(player.origin)) {
    level thread function_c78ef04c701bb8d3(player, isunderwater);
  }
}

function function_c78ef04c701bb8d3(player, isunderwater) {
  player endon(#"death_or_disconnect");
  player notify(#"hash_9096a566755c2a3");
  player endon(#"hash_9096a566755c2a3");
  level endon(#"game_ended");

  while(true) {
    if(!player.gasmaskswapinprogress) {
      break;
    }

    waitframe();
  }

  if(isunderwater) {
    player br_pickups::function_e85faee5881233be("underwater");
    return;
  }

  player br_pickups::function_1c7e4aca3fe152c0("underwater");
}

function function_7f005ffe7b976cb4() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_e581298a90e2b03");
  level endon(#"game_ended");
  var_47ec9e26280ec273 = getdvarfloat(@ "hash_4a852245a5077873", 1);
  var_cd3c16cf48d2d22f = getdvarfloat(@ "hash_8d16d3f760df5419", 0.857);

  while(true) {
    if(!swim_common::isplayerunderwater()) {
      break;
    }

    if(!hasscubagasmask(self)) {
      break;
    }

    if(isDefined(self.origin) && !self.plotarmor) {
      gasmask::processdamage(var_cd3c16cf48d2d22f);
    }

    wait var_47ec9e26280ec273;
  }
}