/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e72d867158a3d3a.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_33624f85d78f33f0;

function private autoexec __init__system__() {
  system::register(#"hash_66e8096c12ffc9c5", undefined, &init, undefined);
}

function private init() {
  weapon_name = utility::function_d0cb6b33aff40a94(#"hash_66e8096c12ffc9c5");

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

  if(params.weapon canuseattachment("sat_reflex04_dmr")) {
    index = attachment_exist(params.attachments, "sat_zm_dm_tasman_pack");
    index2 = attachment_exist(params.attachments, "sat_zm_dm_corrupted_tasman_pack");

    if(isDefined(index) || isDefined(index2)) {
      params.attachments[params.attachments.size] = "sat_reflex04_dmr";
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