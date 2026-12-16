/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6452c708dfd9cdbb.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\armor;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace specialty_revived_buff;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_b940917f26d0dc15);
  level callback::add(#"hash_399a5fbd0e29ab64", &function_7d8d7c570661edb3);
  level callback::add(#"hash_1d25b1f60ee0c1b5", &function_aeaa342538fa6445);
}

function private function_b940917f26d0dc15(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_revived_buff", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {
  player = self;
  player.var_d016fd47f928a556 = player.var_9842326056fd7207.var_a3d7b9068455976e;
  player.var_7c05dcd7771a720e = player.var_9842326056fd7207.var_7c05dcd7771a720e;
}

function private function_eff5d9a49fdbc5cd() {
  player = self;
  player.var_d016fd47f928a556 = undefined;
  player.var_7c05dcd7771a720e = undefined;
}

function private function_7d8d7c570661edb3(params) {
  reviver = self;
  revivee = params.revivee;

  if(!isPlayer(revivee)) {
    return;
  }

  if(isDefined(reviver.perks["specialty_revived_buff"])) {
    revivee thread function_5fcae05754d7b02d(reviver);
    revivee function_e43582e4fd932430(reviver);
  }
}

function private function_aeaa342538fa6445(params) {
  revivee = self;
  reason = params.reason;
  reviver = revivee;

  if(!isPlayer(revivee) || reason != "last_stand_self_revive") {
    return;
  }

  if(isDefined(revivee.perks["specialty_revived_buff"])) {
    revivee thread function_5fcae05754d7b02d(reviver);
    revivee function_e43582e4fd932430(reviver);
  }
}

function private function_e43582e4fd932430(reviver) {
  revivee = self;

  if(!(reviver.var_7c05dcd7771a720e ?? 0)) {
    if(revivee armor::function_22290101992e4874() > 0 && revivee armor::function_7cab715322b410f3() < 50) {
      revivee armor::function_164c824617d7e8d7(-1);
      revivee armor::setarmorhealth(50);
      return;
    }

    return;
  }

  if(revivee armor::function_7cab715322b410f3() < 50) {
    revivee armor::setarmorhealth(50);
  }
}

function private function_5fcae05754d7b02d(reviver) {
  revivee = self;

  if(!isDefined(reviver.var_d016fd47f928a556)) {
    return;
  }

  revivee common::function_ac4bf3256b2545e3("revivedBuffSpeedScalar", reviver.var_d016fd47f928a556);
  revivee weapons::updatemovespeedscale();
  wait 3;

  if(!isDefined(revivee)) {
    return;
  }

  if(revivee common::function_8ff835bf23198a0("revivedBuffSpeedScalar")) {
    revivee common::function_d85a92c557ea5a52("revivedBuffSpeedScalar");
    revivee weapons::updatemovespeedscale();
  }
}