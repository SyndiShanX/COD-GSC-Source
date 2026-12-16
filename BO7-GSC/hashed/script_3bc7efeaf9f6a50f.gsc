/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3bc7efeaf9f6a50f.gsc
**********************************************/

#using script_326e44f18084416a;
#using scripts\common\callbacks;

#namespace perk_tps_high_gain_antenna;

function private autoexec main() {
  level callback::add(#"register_perk", &function_7cce4f5207876740);
  level callback::add(#"register_perk", &function_794513c08263d74f);
}

function function_7cce4f5207876740(params) {
  perkbundle = level.perkbundles["specialty_tps_high_gain_antenna"];
  var_c08e832913e1c60f = level.perkbundles["specialty_tps_buff_high_gain_antenna"];

  if(!(isDefined(perkbundle) && isDefined(var_c08e832913e1c60f))) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tps_high_gain_antenna", &function_58993cfa9d59afaf, &function_5ae63dffa4806f84, ["specialty_tps_buff_high_gain_antenna"]);

    if(!isDefined(level.var_e8baaf9a6a5a10e0["specialty_tps_high_gain_antenna"])) {
      level.var_e8baaf9a6a5a10e0["specialty_tps_high_gain_antenna"] = "specialty_tps_buff_high_gain_antenna";
    }
  }

  if(!isDefined(var_c08e832913e1c60f.var_fd9b39439920c808)) {
    var_c08e832913e1c60f.var_fd9b39439920c808 = "uin_cer_dlgl_greenlight";
  }

  level.var_c267f3cfc720a3be["specialty_tps_high_gain_antenna"] = &"sat_perks/tps_high_gain_antenna";
}

function function_58993cfa9d59afaf() {
  namespace_6db61cded148a258::set_team_perk("specialty_tps_high_gain_antenna");
}

function function_5ae63dffa4806f84() {
  namespace_6db61cded148a258::function_13d095e25c63ffc6("specialty_tps_high_gain_antenna");
}

function function_794513c08263d74f(params) {
  perkbundle = level.perkbundles["specialty_tps_high_gain_antenna"];
  var_c08e832913e1c60f = level.perkbundles["specialty_tps_buff_high_gain_antenna"];

  if(!(isDefined(perkbundle) && isDefined(var_c08e832913e1c60f))) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tps_buff_high_gain_antenna", undefined, undefined, ["specialty_expanded_minimap"]);

    if(!isDefined(level.var_e8baaf9a6a5a10e0["specialty_tps_high_gain_antenna"])) {
      level.var_e8baaf9a6a5a10e0["specialty_tps_high_gain_antenna"] = "specialty_tps_buff_high_gain_antenna";
    }
  }
}