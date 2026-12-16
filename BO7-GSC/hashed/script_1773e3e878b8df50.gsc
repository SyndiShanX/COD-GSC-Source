/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1773e3e878b8df50.gsc
**********************************************/

#using script_326e44f18084416a;
#using scripts\common\callbacks;

#namespace perk_tps_high_alert;

function private autoexec main() {
  level callback::add(#"register_perk", &function_de888dc68fbc4240);
  level callback::add(#"register_perk", &function_1bc13548af6f30f7);
}

function function_de888dc68fbc4240(params) {
  perkbundle = level.perkbundles["specialty_tps_high_alert"];
  var_c08e832913e1c60f = level.perkbundles["specialty_tps_buff_high_alert"];

  if(!(isDefined(perkbundle) && isDefined(var_c08e832913e1c60f))) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tps_high_alert", &setteamhighalert, &function_95a3bdfca8afd144, ["specialty_tps_buff_high_alert"]);

    if(!isDefined(level.var_e8baaf9a6a5a10e0["specialty_tps_high_alert"])) {
      level.var_e8baaf9a6a5a10e0["specialty_tps_high_alert"] = "specialty_tps_buff_high_alert";
    }
  }

  if(!isDefined(var_c08e832913e1c60f.var_fd9b39439920c808)) {
    var_c08e832913e1c60f.var_fd9b39439920c808 = "uin_friend_request_alert";
  }

  level.var_c267f3cfc720a3be["specialty_tps_high_alert"] = &"sat_perks/tps_high_alert";
}

function setteamhighalert() {
  namespace_6db61cded148a258::set_team_perk("specialty_tps_high_alert");
}

function function_95a3bdfca8afd144() {
  namespace_6db61cded148a258::function_13d095e25c63ffc6("specialty_tps_high_alert");
}

function function_1bc13548af6f30f7(params) {
  perkbundle = level.perkbundles["specialty_tps_high_alert"];
  var_c08e832913e1c60f = level.perkbundles["specialty_tps_buff_high_alert"];

  if(!(isDefined(perkbundle) && isDefined(var_c08e832913e1c60f))) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tps_buff_high_alert", undefined, undefined, ["specialty_sixth_sense"]);

    if(!isDefined(level.var_e8baaf9a6a5a10e0["specialty_tps_high_alert"])) {
      level.var_e8baaf9a6a5a10e0["specialty_tps_high_alert"] = "specialty_tps_buff_high_alert";
    }
  }
}