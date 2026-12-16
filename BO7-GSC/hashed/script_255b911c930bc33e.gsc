/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_255b911c930bc33e.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;

#namespace namespace_c44e23635614e163;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"damage_reflection", &init);
}

function init() {
  utility::registersharedfunc(#"damage_reflection", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"damage_reflection", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"damage_reflection", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  var_2de9d8066f1d7982 = var_337abaf6a67108d0.var_98521c7c5ba7d431;
  var_214218594812673f = var_337abaf6a67108d0.var_371ed2a24cd1a074;
  multipliers = [];
  multipliers[1] = var_2de9d8066f1d7982;
  multipliers[2] = var_2de9d8066f1d7982;
  multipliers[3] = var_2de9d8066f1d7982;
  multipliers[4] = var_214218594812673f;
  var_337abaf6a67108d0.var_f14709285cb663ce = multipliers;
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(!callback::exists(#"player_damaged", &on_player_damaged, undefined, 1));
  callback::add(#"player_damaged", &on_player_damaged, var_337abaf6a67108d0);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  assert(callback::exists(#"player_damaged", &on_player_damaged, undefined, 1));
  callback::remove(#"player_damaged", &on_player_damaged);
}

function private on_player_damaged(params, bundle) {
  if(self.inlaststand) {
    return;
  }

  attacker = params.eattacker;

  if(!isalive(attacker)) {
    return;
  }

  total_damage = params.idamage + (params.lightarmordamage ?? 0);
  var_ecd86d73031ef23 = function_9fecfa6fcba3ea42(attacker, params.objweapon, bundle);

  if(!var_ecd86d73031ef23) {
    return;
  }

  var_d3168341b38d74f2 = int(total_damage * var_ecd86d73031ef23);
  attacker val::set(#"damage_reflection", "pain", 0);
  attacker.var_77e3d8b60993d1fa = 1;
  attacker dodamage(var_d3168341b38d74f2, self.origin, self, self, "MOD_RIFLE_BULLET", "<explicitweaponnone>", "torso_upper");
  attacker.var_77e3d8b60993d1fa = undefined;
  attacker val::reset(#"damage_reflection", "pain");
}

function private function_9fecfa6fcba3ea42(attacker, objweapon, bundle) {
  if(attacker.isequipment || attacker.turrettype || objweapon.classname == "turret" || weapon::isweaponequipment(objweapon) || weapon::iskillstreakweapon(objweapon)) {
    return bundle.var_f26ce23b6c2ec69d;
  }

  if(!isagent(attacker)) {
    return;
  }

  ai_tier = attacker namespace_56c17948148b183f::function_93ea8042dfa88681();
  return bundle.var_f14709285cb663ce[ai_tier];
}