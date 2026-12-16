/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6c80f65b83c08ca1.gsc
**********************************************/

#using script_2498b7c75f1dee2d;
#using script_70fa7df687b2e3bf;
#using scripts\common\callbacks;

#namespace namespace_2164e9330c48a5e7;

function autoexec init() {
  level.var_2c037101e01c3dfb = &function_64cba68afbfea8e4;
}

function function_64cba68afbfea8e4() {
  callback::add(#"game_ended", &ongameended);
  namespace_3047dff6a502386b::function_96e8ad309c3d5340(&function_94675a95f6622579);
  namespace_3047dff6a502386b::function_6c0fdc0c23f23397();
  namespace_775af9b7afedb6d1::function_af704fa5835178c9();
  thread function_9464570ccdf080fd();
}

function ongameended(winner) {
  level thread function_b58379410a8707a7();
}

function function_b58379410a8707a7() {
  var_9adb6a37040489e9 = level.gametypebundle.var_fe48865e3fe54690;

  if(!var_9adb6a37040489e9) {
    return;
  }

  types = [];

  foreach(zombie in var_9adb6a37040489e9) {
    types[types.size] = zombie.zombietype;
  }

  namespace_3047dff6a502386b::function_95f8261172e0fceb(types);
}

function function_9464570ccdf080fd() {
  level endon(#"game_ended");

  while(level.var_c0691512e6403dce.size == 0) {
    waitframe();
  }

  var_9adb6a37040489e9 = level.gametypebundle.var_fe48865e3fe54690;
  assert(var_9adb6a37040489e9, "<dev string:x24>");

  for(i = 0; i < var_9adb6a37040489e9.size; i++) {
    var_9adb6a37040489e9[i].zombietype = getscriptbundle(var_9adb6a37040489e9[i].zombietype).name;
  }

  respawndelay = level.gametypebundle.var_39853aa5f80c2cb3 ?? 10;
  maxagents = getmatchrulesdata("commonOption", "maxAgents");
  var_daab050691cbe4d7 = level.gametypebundle.var_4d979a301974e907 ?? 10;

  if(var_daab050691cbe4d7 > maxagents) {
    var_daab050691cbe4d7 = maxagents;
  }

  var_be481f0ba2377730 = {
    #var_583144a97cdaecf6: 1, #awarenessradius: 5000, #var_ac2159d6951e3dbe: 1, #var_510a8220987501e7: "horde_spawn", #movespeed: level.gametypebundle.var_c9b3c8586414b258 ?? "sprint", #var_2031d87f28676f26: 0
  };

  foreach(zombie in var_9adb6a37040489e9) {
    if(zombie.density > 0) {
      targetcount = int(zombie.density * var_daab050691cbe4d7);
      level thread namespace_3047dff6a502386b::function_6d5b2d2dd94015f6(zombie.zombietype, targetcount, "axis", var_be481f0ba2377730, respawndelay);
    }
  }
}

function function_94675a95f6622579(params) {
  attacker = params.eattacker;
  victim = self;
  damage = params.idamage;
  meansofdeath = params.smeansofdeath;

  if(!attacker || !victim) {
    return;
  }

  if(victim.owner && victim.owner.team == attacker.team) {
    params.idamage = 0;
    return;
  }

  if(meansofdeath == "MOD_MELEE") {
    if(attacker.var_4a17c312a3e4a9f9 || attacker.var_4c85e0abc60e914a) {
      damage = victim.maxhealth;
    }
  }

  params.idamage = damage;
}