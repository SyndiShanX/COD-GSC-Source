/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ce92b48e17e079d.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace namespace_ed2c61cdd309b1ff;

function autoexec main() {
  level callback::add(#"register_perk", &perk_register);
}

function perk_register(params) {
  bundle = level.perkbundles["specialty_deadshot"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_deadshot", &perk_set, &perk_unset, ["specialty_bulletaccuracy", "specialty_quickdraw"]);
  }
}

function perk_set() {
  self.var_5ebb751ddafea9f7 = 2;

  if(!callback::exists(#"hash_2346898712859996", &function_a31bf077b88f64ce)) {
    callback::add(#"hash_2346898712859996", &function_a31bf077b88f64ce);
  }
}

function perk_unset() {
  self.var_5ebb751ddafea9f7 = undefined;

  if(callback::exists(#"hash_2346898712859996", &function_a31bf077b88f64ce)) {
    callback::remove(#"hash_2346898712859996", &function_a31bf077b88f64ce);
  }
}

function private function_a31bf077b88f64ce(params) {
  if(!isDefined(params.eattacker.var_5ebb751ddafea9f7)) {
    return;
  }

  if(params.objweapon.ismelee || params.smeansofdeath == "MOD_MELEE") {
    return;
  }

  if(params.shitloc == "head" || params.shitloc == "neck" || params.shitloc == "helmet") {
    params.idamage *= params.eattacker.var_5ebb751ddafea9f7;
  }
}