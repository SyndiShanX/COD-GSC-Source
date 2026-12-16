/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_596dac6b401ae4ec.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\mp\agents\agent_utils.gsc;
#using script_5bcddb9b3157c08c;
#using script_69b551629233b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_9b99ce7cf559c351;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"lone_wolf", &init);
}

function init() {
  utility::registersharedfunc(#"lone_wolf", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"lone_wolf", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"on_ai_killed", &function_9238338f068b6568);
  level zombie_utils::function_dfae6a5bd222c586(&function_943d8dd3946c8611);
  level agent_utils::function_168d65b5587f8d40(&function_943d8dd3946c8611);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_44b9014bf76c3a34, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_c3386215339b6162, "<dev string:x56>");
  assert(var_337abaf6a67108d0.var_93dc68778f6fa2e, "<dev string:x84>");
  assert(var_337abaf6a67108d0.var_469601ab47a23e44, "<dev string:xa9>");
  assert(var_337abaf6a67108d0.var_5fa1fc748e0a02cc, "<dev string:xd7>");
  self.var_6891f012f9ad4cab = {
    #var_4356f51e0cd854e9: 0, #var_1cd4c082a7787ec3: {
      #var_37f1fa4d722ed0f3: "lone_wolf_kill_chain", #var_b2a793a44db51748: var_337abaf6a67108d0.var_5fa1fc748e0a02cc, #var_b56563f040bb2ae0: var_337abaf6a67108d0.var_93dc68778f6fa2e, #var_d7e948beccc7bf2a: var_337abaf6a67108d0.var_c3386215339b6162, #var_1fbcd7f03d9a866c: var_337abaf6a67108d0.var_44b9014bf76c3a34
    }, #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  namespace_9bde28f6fb0d35d1::function_4d56ceca482a18bb(#"lone_wolf");
  self notify(#"skill_lone_wolf_end");
  self.var_6891f012f9ad4cab = undefined;
}

function private function_9238338f068b6568(params) {
  attacker = params.eattacker;

  if(!attacker.var_6891f012f9ad4cab) {
    return;
  }

  var_879bdcbc7ff8eb8f = attacker;
  var_da55798eb12048a0 = var_879bdcbc7ff8eb8f.var_6891f012f9ad4cab;
  debug_enabled = getdvarint(@ "hash_23b4e6ec8f70e96a", 0);
  result = var_879bdcbc7ff8eb8f namespace_f38c32a1da95aa5e::function_9f90663225cff18c(var_da55798eb12048a0.var_1cd4c082a7787ec3, debug_enabled);

  if(result.var_cb880b6019a11a8e) {
    var_879bdcbc7ff8eb8f thread function_8798acf31b0f227e(var_da55798eb12048a0, result.var_2ca1cd018ecc2b85);
  }
}

function private function_8798acf31b0f227e(var_da55798eb12048a0, var_39cb857719e8f3ce) {
  self notify(#"hash_a883d4fe5bf8ea79");
  self endon(#"hash_a883d4fe5bf8ea79");
  self endon(#"skill_lone_wolf_end");
  self endon(#"death_or_disconnect");

  if(getdvarint(@ "hash_23b4e6ec8f70e96a", 0)) {
    self iprintlnbold("<dev string:x10a>" + var_39cb857719e8f3ce + "<dev string:x131>");
  }

  var_8114f7a539248a1 = var_da55798eb12048a0.bundle.var_5fa1fc748e0a02cc;
  var_da55798eb12048a0.var_4356f51e0cd854e9 = 1;
  namespace_9bde28f6fb0d35d1::function_faf7ed88035696ef(#"lone_wolf", var_39cb857719e8f3ce, var_8114f7a539248a1, "skill_lone_wolf_end");
  wait var_39cb857719e8f3ce;
  var_da55798eb12048a0.var_4356f51e0cd854e9 = 0;

  if(getdvarint(@ "hash_23b4e6ec8f70e96a", 0)) {
    self iprintlnbold("<dev string:x133>");
  }
}

function private function_943d8dd3946c8611(params) {
  attacker = function_9ddabb09d291363f(params.eattacker, params.objweapon);

  if(!attacker) {
    return params.idamage;
  }

  var_da55798eb12048a0 = attacker.var_6891f012f9ad4cab;

  if(!var_da55798eb12048a0 || !var_da55798eb12048a0.var_4356f51e0cd854e9) {
    return params.idamage;
  }

  new_damage = params.idamage * var_da55798eb12048a0.bundle.var_469601ab47a23e44;
  return new_damage;
}

function private function_9ddabb09d291363f(original_attacker, weapon) {
  if(isPlayer(original_attacker)) {
    return original_attacker;
  }

  if(weapon::iskillstreakweapon(weapon) && original_attacker.owner) {
    return original_attacker.owner;
  }
}