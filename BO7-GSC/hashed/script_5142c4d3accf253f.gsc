/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5142c4d3accf253f.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;

#namespace namespace_8b82f25ce50262b7;

function private autoexec __init__system__() {
  system::register(#"hash_650a5dd517e73c60", undefined, &function_375c1690859ce598, undefined);
}

function function_375c1690859ce598() {
  level callback::add(#"on_ai_killed", &on_ai_killed);
  utility::registersharedfunc(#"sound", #"hash_4892dcefc1105c7c", &function_c654d3836163f8bf);
}

function private on_ai_killed(params) {
  if(!isPlayer(params.eattacker)) {
    return;
  }

  squadid = params.eattacker.sessionsquadid ?? 0;
  var_284dd4a2d8657560 = self.subclass;
  var_902111f313d946b2 = self.var_e29cf96ffe5ad58e ?? 0.7;

  if(!(isDefined(var_284dd4a2d8657560) && isDefined(self.firstkillbattlechatter))) {
    return;
  }

  if(!isDefined(level.var_660ad9b7bb75126)) {
    level.var_660ad9b7bb75126 = [];
  }

  if(!isDefined(level.var_660ad9b7bb75126[squadid])) {
    level.var_660ad9b7bb75126[squadid] = [];
  }

  if(isDefined(level.var_f47ecf60e4790ad6) && ![[level.var_f47ecf60e4790ad6]](params.eattacker, self.firstkillbattlechatter)) {
    return;
  }

  if(isDefined(level.var_660ad9b7bb75126[squadid][var_284dd4a2d8657560])) {
    return;
  }

  level.var_660ad9b7bb75126[squadid][var_284dd4a2d8657560] = 1;
  b_success = battlechatter_mp::trysaylocalsound(params.eattacker, self.firstkillbattlechatter, var_902111f313d946b2);

  if(!b_success) {
    level.var_660ad9b7bb75126[squadid][var_284dd4a2d8657560] = undefined;
  }
}

function private function_c654d3836163f8bf(player, var_2a186b6138a4c9bf) {
  level thread battlechatter_mp::trysaylocalsound(player, var_2a186b6138a4c9bf, 0.7);
}