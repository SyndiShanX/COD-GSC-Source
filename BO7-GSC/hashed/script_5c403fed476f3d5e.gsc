/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5c403fed476f3d5e.gsc
**********************************************/

#using script_326e44f18084416a;
#using scripts\common\callbacks;

#namespace perk_tps_health_on_kill;

function private autoexec main() {
  level callback::add(#"register_perk", &function_4c52fc048b2a533d);
  level callback::add(#"register_perk", &registerteambuffhealthonkill);
}

function function_4c52fc048b2a533d(params) {
  perkbundle = level.perkbundles["specialty_tps_health_on_kill"];
  var_c08e832913e1c60f = level.perkbundles["specialty_tps_buff_health_on_kill"];

  if(!(isDefined(perkbundle) && isDefined(var_c08e832913e1c60f))) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tps_health_on_kill", &function_c72513f5353b3e54, &function_968e39152ae98171, ["specialty_tps_buff_health_on_kill"]);

    if(!isDefined(level.var_e8baaf9a6a5a10e0["specialty_tps_health_on_kill"])) {
      level.var_e8baaf9a6a5a10e0["specialty_tps_health_on_kill"] = "specialty_tps_buff_health_on_kill";
    }
  }

  if(!isDefined(var_c08e832913e1c60f.var_fd9b39439920c808)) {
    var_c08e832913e1c60f.var_fd9b39439920c808 = "uin_cer_splash_medal_small";
  }

  level.var_c267f3cfc720a3be["specialty_tps_health_on_kill"] = &"sat_perks/tps_health_on_kill";
}

function function_c72513f5353b3e54() {
  namespace_6db61cded148a258::set_team_perk("specialty_tps_health_on_kill");
}

function function_968e39152ae98171() {
  namespace_6db61cded148a258::function_13d095e25c63ffc6("specialty_tps_health_on_kill");
}

function registerteambuffhealthonkill(params) {
  perkbundle = level.perkbundles["specialty_tps_health_on_kill"];
  var_c08e832913e1c60f = level.perkbundles["specialty_tps_buff_health_on_kill"];

  if(!(isDefined(perkbundle) && isDefined(var_c08e832913e1c60f))) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tps_buff_health_on_kill", &setteambuffhealthonkill, &unsetteambuffhealthonkill);

    if(!isDefined(level.var_e8baaf9a6a5a10e0["specialty_tps_health_on_kill"])) {
      level.var_e8baaf9a6a5a10e0["specialty_tps_health_on_kill"] = "specialty_tps_buff_health_on_kill";
    }
  }

  if(isDefined(params.var_5109b530c69d18a1)) {
    level[[params.var_5109b530c69d18a1]]("specialty_tps_buff_health_on_kill", &function_eefb6c9f97f6e78);
  }

  callback::add(#"hash_6a8a551945faab9", &function_84857b5be08cb7b3);
}

function setteambuffhealthonkill() {
  self.var_c5daf17dab506187 = 0;
}

function unsetteambuffhealthonkill() {
  function_c8a2e9a86aca9fa8(0);
}

function function_eefb6c9f97f6e78(params) {
  smeansofdeath = params.smeansofdeath ?? "";

  if(smeansofdeath == "MOD_MELEE" || smeansofdeath == "MOD_EXECUTION") {
    return;
  }

  self notify(#"teambuffhealthonkill_applybuff");
  teambuffhealthonkill_applybuff();
}

function teambuffhealthonkill_applybuff() {
  if(!isDefined(self.cranked)) {
    self.var_c5daf17dab506187 = 1;
    var_5222dcea1434af75 = level.perkbundles["specialty_tps_health_on_kill"].var_7b39691c9f15ba3 ?? 3;
    thread function_c8a2e9a86aca9fa8(var_5222dcea1434af75);
    var_f427dd18ac2fe135 = level.sharedfuncs[#"playerhealth"][#"hash_edc16c12ca11400"];

    if(isDefined(var_f427dd18ac2fe135)) {
      var_e532634220155578 = level.perkbundles["specialty_tps_health_on_kill"].var_73e1e9ac7f4fc693 ?? 0.5;
      self[[var_f427dd18ac2fe135]](#"hash_c4b233e642a6a1d2", var_e532634220155578);
    }
  }
}

function function_c8a2e9a86aca9fa8(buffduration) {
  if(buffduration) {
    self endon(#"teambuffhealthonkill_applybuff");
    self endon(#"death_or_disconnect");
    wait buffduration;
  }

  self.var_c5daf17dab506187 = 0;
  var_1c2fdadc1c73aca8 = level.sharedfuncs[#"playerhealth"][#"hash_325a50f0cddc1ff"];

  if(isDefined(var_1c2fdadc1c73aca8)) {
    self[[var_1c2fdadc1c73aca8]](#"hash_c4b233e642a6a1d2");
  }
}

function function_84857b5be08cb7b3(params) {
  if(self.var_c5daf17dab506187) {
    var_45e18ebe6e47c2b5 = level.perkbundles["specialty_tps_health_on_kill"].var_8ee970329e41f084 ?? 5;
    params.var_2b32a8de075bfd54 *= var_45e18ebe6e47c2b5;
  }
}