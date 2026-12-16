/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1d0b2a33720f7268.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_7727490011376d;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"recharger", &init);
}

function init() {
  utility::registersharedfunc(#"recharger", #"hash_8b7b39470f2518c2", &function_f6f956f52c9797d5);
  utility::registersharedfunc(#"recharger", #"hash_4aa03f4559ac50a5", &function_e815b79c730d6282);
}

function function_f6f956f52c9797d5(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_a52da47d4465c227) {
    perk::giveperk("specialty_faster_field_upgrade");
    val::set(#"recharger", "field_upgrade_recharge_mult", var_337abaf6a67108d0.var_a52da47d4465c227);
  }

  self.var_5b4b541c397a369c = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function function_e815b79c730d6282(var_337abaf6a67108d0) {
  val::reset(#"recharger", "field_upgrade_recharge_mult");
  var_6347c473d1ed8376 = val::get("field_upgrade_recharge_mult");

  if(!var_6347c473d1ed8376 && isDefined(self.perks["specialty_faster_field_upgrade"])) {
    perk::removeperk("specialty_faster_field_upgrade");
  }

  self.var_5b4b541c397a369c = undefined;
}