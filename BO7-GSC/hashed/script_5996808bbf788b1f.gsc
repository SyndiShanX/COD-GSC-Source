/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5996808bbf788b1f.gsc
**********************************************/

#using script_326e44f18084416a;
#using script_3c8ea7f78632414c;
#using scripts\common\callbacks;

#namespace perk_tps_damage_radar;

function private autoexec main() {
  level callback::add(#"register_perk", &function_8dea510ea7246159);
  level callback::add(#"register_perk", &function_1e82f6e6b1878986);
}

function function_8dea510ea7246159(params) {
  perkbundle = level.perkbundles["specialty_tps_damage_radar"];
  var_c08e832913e1c60f = level.perkbundles["specialty_tps_buff_damage_radar"];

  if(!(isDefined(perkbundle) && isDefined(var_c08e832913e1c60f))) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tps_damage_radar", &function_cf316c2d135e9ee6, &function_ff9d3dea5862a055, ["specialty_damage_radar"]);

    if(!isDefined(level.var_e8baaf9a6a5a10e0["specialty_tps_damage_radar"])) {
      level.var_e8baaf9a6a5a10e0["specialty_tps_damage_radar"] = "specialty_tps_buff_damage_radar";
    }
  }

  if(perkbundle.var_140291717160affc) {
    level.var_140291717160affc = perkbundle.var_140291717160affc * perkbundle.var_140291717160affc;
  } else {
    level.var_140291717160affc = 640000;
  }

  level.var_c267f3cfc720a3be["specialty_tps_damage_radar"] = &"hash_3f612526caa700f9";
}

function function_cf316c2d135e9ee6() {
  namespace_6db61cded148a258::set_team_perk("specialty_tps_damage_radar");
}

function function_ff9d3dea5862a055() {
  namespace_6db61cded148a258::function_13d095e25c63ffc6("specialty_tps_damage_radar");
}

function function_fd875cc00e1579f3() {
  callback::add(#"hash_bdda5c524eb0eb00", &function_20ef42964ba8bc11);
}

function function_bb9c91cc08bbefdc() {
  callback::remove(#"hash_bdda5c524eb0eb00", &function_20ef42964ba8bc11);
}

function function_1e82f6e6b1878986(params) {
  perkbundle = level.perkbundles["specialty_tps_damage_radar"];
  var_c08e832913e1c60f = level.perkbundles["specialty_tps_buff_damage_radar"];

  if(!(isDefined(perkbundle) && isDefined(var_c08e832913e1c60f))) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tps_buff_damage_radar", &function_fd875cc00e1579f3, &function_bb9c91cc08bbefdc, ["specialty_damage_radar"]);

    if(!isDefined(level.var_e8baaf9a6a5a10e0["specialty_tps_damage_radar"])) {
      level.var_e8baaf9a6a5a10e0["specialty_tps_damage_radar"] = "specialty_tps_buff_damage_radar";
    }
  }
}

function function_20ef42964ba8bc11(params) {
  var_9aea4c13eca1ef55 = self.var_c4b4f21cb358d87c["specialty_tps_buff_damage_radar"];

  foreach(playersource in var_9aea4c13eca1ef55) {
    if(distancesquared(self.origin, playersource.origin) <= level.var_ef60871979b5dce1) {
      playersource points::doscoreevent(#"hash_d2f3704db358507c");
    }
  }
}