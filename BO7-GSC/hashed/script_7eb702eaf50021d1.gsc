/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7eb702eaf50021d1.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_3b65f38f4a1fc039;

function private autoexec __init__system__() {
  system::register(#"hash_54e3db39e73d9fc0", undefined, &init, undefined);
}

function private init() {
  weapon_name = utility::function_d0cb6b33aff40a94(#"hash_54e3db39e73d9fc0");
  level callback::add("on_add_pap_attachments", &on_add_pap_attachment, weapon_name);
}

function private on_add_pap_attachment(params, weapon_name) {
  if(!isweapon(params.weapon) || params.weapon.basename != weapon_name) {
    return;
  }

  if(params.weapon canuseattachment("sat_underbarrel_dual_fire_ar_vulture_pap")) {
    index = attachment_exist(params.attachments, "sat_underbarrel_dual_fire_ar_vulture");
    pap_lvl = utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", params.weapon);

    if(pap_lvl >= 3) {
      papindex = attachment_exist(params.attachments, "sat_underbarrel_dual_fire_ar_vulture_pap");
    } else {
      papindex = undefined;
    }

    if(isDefined(index)) {
      var_fd98dfe6f63a2c95 = params.var_f1614eef81f0bdd2["sat_underbarrel_dual_fire_ar_vulture"];
      params.attachments[index] = undefined;
      params.attachments = function_5713d46873b29625(params.attachments);
      params.attachments[params.attachments.size] = "sat_underbarrel_dual_fire_ar_vulture_pap";
      params.var_f1614eef81f0bdd2["sat_underbarrel_dual_fire_ar_vulture_pap"] = var_fd98dfe6f63a2c95;
      params.var_f1614eef81f0bdd2["sat_underbarrel_dual_fire_ar_vulture"] = undefined;
      return;
    }

    if(isDefined(papindex)) {
      var_fd98dfe6f63a2c95 = params.var_f1614eef81f0bdd2["sat_underbarrel_dual_fire_ar_vulture_pap"];
      params.attachments[papindex] = undefined;
      params.attachments = function_5713d46873b29625(params.attachments);
      params.attachments[params.attachments.size] = "sat_underbarrel_dual_fire_ar_vulture_pap4";
      params.var_f1614eef81f0bdd2["sat_underbarrel_dual_fire_ar_vulture_pap4"] = var_fd98dfe6f63a2c95;
      params.var_f1614eef81f0bdd2["sat_underbarrel_dual_fire_ar_vulture_pap"] = undefined;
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