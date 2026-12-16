/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10565ccf5e259f17.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_c7e678ad1cc5e25;

function private autoexec __init__system__() {
  system::register(#"sat_pi_alcor_pap", undefined, &init, undefined);
}

function private init() {
  weapon_name = utility::function_d0cb6b33aff40a94(#"sat_pi_alcor_pap");

  if(!isDefined(level.var_44cdf5fee6853ac5)) {
    level.var_44cdf5fee6853ac5 = [];
  }

  level.var_44cdf5fee6853ac5[level.var_44cdf5fee6853ac5.size] = weapon_name;

  if(!isDefined(level.var_35e19e0af705d62e)) {
    level.var_35e19e0af705d62e = [];
  }

  level.var_35e19e0af705d62e[level.var_35e19e0af705d62e.size] = weapon_name;

  if(!isDefined(level.var_ef6fc50ff40f47a8)) {
    level.var_ef6fc50ff40f47a8 = [];
  }

  level.var_ef6fc50ff40f47a8[level.var_ef6fc50ff40f47a8.size] = weapon_name;
  level callback::add("on_add_pap_attachments", &on_add_pap_attachment, weapon_name);
}

function private on_add_pap_attachment(params, weapon_name) {
  if(!isweapon(params.weapon) || params.weapon.basename != weapon_name) {
    return;
  }

  if(game_utility::function_d68874417f3eea5c()) {
    index = attachment_exist(params.attachments, "sat_stock_akimbo_pi_alcor");

    if(!isDefined(index)) {
      params.attachments[params.attachments.size] = "sat_stock_akimbo_pi_alcor";
    }
  }

  if(params.weapon canuseattachment("sat_rec_pi_alcor_pap")) {
    index = attachment_exist(params.attachments, "sat_rec_pi_alcor");

    if(isDefined(index)) {
      var_fd98dfe6f63a2c95 = params.var_f1614eef81f0bdd2["sat_rec_pi_alcor"];
      params.attachments[index] = undefined;
      params.attachments = function_5713d46873b29625(params.attachments);
      params.attachments[params.attachments.size] = "sat_rec_pi_alcor_pap";
      params.var_f1614eef81f0bdd2["sat_rec_pi_alcor_pap"] = var_fd98dfe6f63a2c95;
      params.var_f1614eef81f0bdd2["sat_rec_pi_alcor"] = undefined;
    }
  }
}

function private attachment_exist(attachments, target) {
  foreach(index, name in attachments) {
    if(name == target) {
      return index;
    }
  }
}