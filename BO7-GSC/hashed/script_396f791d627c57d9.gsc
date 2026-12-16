/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_396f791d627c57d9.gsc
**********************************************/

#using script_326e44f18084416a;
#using script_3c8ea7f78632414c;
#using scripts\common\callbacks;
#using scripts\common\values;

#namespace namespace_e0882d4e658d105b;

function private autoexec main() {
  level callback::add(#"register_perk", &function_f55cd1da8fed735e);
  level callback::add(#"register_perk", &function_b0398411a1676bdd);
}

function function_f55cd1da8fed735e(params) {
  perkbundle = level.perkbundles["specialty_tps_overclock"];
  var_c08e832913e1c60f = level.perkbundles["specialty_tps_buff_overclock"];

  if(!(isDefined(perkbundle) && isDefined(var_c08e832913e1c60f))) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tps_overclock", &setteamoverclock, &function_fa4e1e644e1dc7fa, ["specialty_faster_field_upgrade"]);

    if(!isDefined(level.var_e8baaf9a6a5a10e0["specialty_tps_overclock"])) {
      level.var_e8baaf9a6a5a10e0["specialty_tps_overclock"] = "specialty_tps_buff_overclock";
    }
  }

  if(!isDefined(var_c08e832913e1c60f.var_fd9b39439920c808)) {
    var_c08e832913e1c60f.var_fd9b39439920c808 = "uin_friend_request_alert";
  }

  if(perkbundle.var_2d567850979cfd1d) {
    level.var_ef60871979b5dce1 = perkbundle.var_2d567850979cfd1d * perkbundle.var_2d567850979cfd1d;
  } else {
    level.var_ef60871979b5dce1 = 640000;
  }

  level.var_c267f3cfc720a3be["specialty_tps_overclock"] = &"hash_2626bd20008aa101";
}

function setteamoverclock() {
  perkbundle = level.perkbundles["specialty_tps_overclock"];
  val::set("specialty_tps_overclock", "field_upgrade_recharge_mult", perkbundle.var_36874ca2672346b ?? 1.4);
  namespace_6db61cded148a258::set_team_perk("specialty_tps_overclock");
}

function function_fa4e1e644e1dc7fa() {
  val::reset("specialty_tps_overclock", "field_upgrade_recharge_mult");
  namespace_6db61cded148a258::function_13d095e25c63ffc6("specialty_tps_overclock");
}

function function_d8be14e83c4df924() {
  perkbundle = level.perkbundles["specialty_tps_overclock"];
  val::set("specialty_tps_overclock", "field_upgrade_recharge_mult", perkbundle.var_36874ca2672346b ?? 1.4);
  callback::add(#"on_used_super", &function_9e4e05d4a0277348);
}

function function_dc17fe0378aed8af() {
  val::reset("specialty_tps_overclock", "field_upgrade_recharge_mult");
  callback::remove(#"on_used_super", &function_9e4e05d4a0277348);
}

function function_b0398411a1676bdd(params) {
  perkbundle = level.perkbundles["specialty_tps_overclock"];
  var_c08e832913e1c60f = level.perkbundles["specialty_tps_buff_overclock"];

  if(!(isDefined(perkbundle) && isDefined(var_c08e832913e1c60f))) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tps_buff_overclock", &function_d8be14e83c4df924, &function_dc17fe0378aed8af, ["specialty_faster_field_upgrade"]);

    if(!isDefined(level.var_e8baaf9a6a5a10e0["specialty_tps_overclock"])) {
      level.var_e8baaf9a6a5a10e0["specialty_tps_overclock"] = "specialty_tps_buff_overclock";
    }
  }
}

function function_9e4e05d4a0277348(params) {
  var_9aea4c13eca1ef55 = self.var_c4b4f21cb358d87c["specialty_tps_buff_overclock"];

  if(params.superinfo.staticdata.ref == "super_select") {
    return;
  }

  if(getdvarint(@ "hash_2fbba320fe582661", 0)) {
    return;
  }

  foreach(playersource in var_9aea4c13eca1ef55) {
    if(distancesquared(self.origin, playersource.origin) <= level.var_ef60871979b5dce1) {
      playersource points::doscoreevent(#"hash_9af51e22b4237a27");
    }
  }
}