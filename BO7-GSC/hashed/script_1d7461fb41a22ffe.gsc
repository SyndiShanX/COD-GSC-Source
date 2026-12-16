/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1d7461fb41a22ffe.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\values;

#namespace namespace_d14993169470a6e6;

function autoexec main() {
  level callback::add(#"register_perk", &perk_register);
}

function perk_register(params) {
  bundle = level.perkbundles["specialty_d_mod"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_d_mod", &perk_set, &perk_unset, ["specialty_bulletpenetration"]);
  }
}

function perk_set() {
  val::set("specialty_d_mod_mp", "fire_time_scale", 80);
  self.var_199a32a103256add = 1.5;

  if(!callback::exists(#"hash_2346898712859996", &function_a31bf077b88f64ce)) {
    callback::add(#"hash_2346898712859996", &function_a31bf077b88f64ce);
  }
}

function perk_unset() {
  val::reset("specialty_d_mod_mp", "fire_time_scale");
  self.var_199a32a103256add = undefined;

  if(callback::exists(#"hash_2346898712859996", &function_a31bf077b88f64ce)) {
    callback::remove(#"hash_2346898712859996", &function_a31bf077b88f64ce);
  }
}

function private function_a31bf077b88f64ce(params) {
  if(!isDefined(params.eattacker.var_199a32a103256add)) {
    return;
  }

  params.idamage *= params.eattacker.var_199a32a103256add;
}