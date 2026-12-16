/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_317c090a476d9f0c.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_432ad3b943d7c6c;
#using script_459d37d348a75c7f;
#using script_7edf952f8921aa6b;
#using script_7f66f07e6c7f10d3;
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

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"lone_wolf"][rarity];
  var_1fbcd7f03d9a866c = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_44b9014bf76c3a34, "No Kills Streak Required is defined for Lone Wolf");
  var_d7e948beccc7bf2a = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_c3386215339b6162, "No Chain Time Window is defined for Lone Wolf");
  var_39cb857719e8f3ce = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_93dc68778f6fa2e, "No Duration is defined for Lone Wolf");
  damage_multiplier = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_469601ab47a23e44, "No Damage Multiplier is defined for Lone Wolf");
  var_b2a793a44db51748 = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_5fa1fc748e0a02cc, "No Max Stackable Duration is defined for Lone Wolf");
  data = namespace_f38c32a1da95aa5e::function_b1bc7585877a1c3b(var_1fbcd7f03d9a866c, var_d7e948beccc7bf2a, var_39cb857719e8f3ce, var_b2a793a44db51748, "lone_wolf_kill_chain");
  data.damage_multiplier = damage_multiplier;
  data.var_b2a793a44db51748 = var_b2a793a44db51748;
  self.var_ca66c7160b3bd87a = data;
  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_ca66c7160b3bd87a = undefined;
  namespace_9bde28f6fb0d35d1::function_4d56ceca482a18bb(#"lone_wolf");
  self notify(#"skill_lone_wolf_end");
}

function private function_9238338f068b6568(params) {
  attacker = params.eattacker;

  if(!attacker.var_ca66c7160b3bd87a) {
    return;
  }

  var_879bdcbc7ff8eb8f = attacker;
  data = var_879bdcbc7ff8eb8f.var_ca66c7160b3bd87a;
  debug_enabled = getdvarint(@ "hash_23b4e6ec8f70e96a", 0);
  result = var_879bdcbc7ff8eb8f namespace_f38c32a1da95aa5e::function_9f90663225cff18c(data, debug_enabled);

  if(result.var_cb880b6019a11a8e) {
    var_879bdcbc7ff8eb8f thread function_8798acf31b0f227e(data, result.var_2ca1cd018ecc2b85);
  }
}

function private function_8798acf31b0f227e(data, var_39cb857719e8f3ce) {
  self notify("78be35e7b0ed9008");
  self endon("78be35e7b0ed9008");
  self endon(#"skill_lone_wolf_end");
  self endon(#"death_or_disconnect");

  if(getdvarint(@ "hash_23b4e6ec8f70e96a", 0)) {
    self iprintlnbold("<dev string:x24>" + var_39cb857719e8f3ce + "<dev string:x4b>");
  }

  var_8114f7a539248a1 = data.var_b2a793a44db51748;
  data.var_434cec704a602352 = 1;
  namespace_9bde28f6fb0d35d1::function_faf7ed88035696ef(#"lone_wolf", var_39cb857719e8f3ce, var_8114f7a539248a1, "skill_lone_wolf_end");
  data.var_434cec704a602352 = 0;

  if(getdvarint(@ "hash_23b4e6ec8f70e96a", 0)) {
    self iprintlnbold("<dev string:x4d>");
  }
}

function private function_943d8dd3946c8611(params) {
  attacker = function_9ddabb09d291363f(params.eattacker, params.objweapon);

  if(!attacker) {
    return params.idamage;
  }

  var_da55798eb12048a0 = attacker.var_ca66c7160b3bd87a;

  if(!var_da55798eb12048a0 || !var_da55798eb12048a0.var_434cec704a602352) {
    return params.idamage;
  }

  new_damage = params.idamage * var_da55798eb12048a0.damage_multiplier;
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