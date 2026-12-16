/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_20c120b1e408a3ae.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_405c764b198631d8;

function private autoexec __init__system__() {
  system::register(#"hash_6613cc629cc0296b", undefined, &init, undefined);
}

function private init() {
  var_8d73b02173c92675 = utility::function_d0cb6b33aff40a94(#"hash_8e693a7df3ed3c04");
  assert(isDefined(var_8d73b02173c92675));

  if(!isDefined(level.var_44cdf5fee6853ac5)) {
    level.var_44cdf5fee6853ac5 = [];
  }

  level.var_44cdf5fee6853ac5[level.var_44cdf5fee6853ac5.size] = var_8d73b02173c92675;

  if(!isDefined(level.var_35e19e0af705d62e)) {
    level.var_35e19e0af705d62e = [];
  }

  level.var_35e19e0af705d62e[level.var_35e19e0af705d62e.size] = var_8d73b02173c92675;

  if(!isDefined(level.var_ef6fc50ff40f47a8)) {
    level.var_ef6fc50ff40f47a8 = [];
  }

  level.var_ef6fc50ff40f47a8[level.var_ef6fc50ff40f47a8.size] = var_8d73b02173c92675;
  level.var_f7d8c385fccc43b4[var_8d73b02173c92675] = &function_4a85aee53ee7389a;
  callback::add(#"hash_47152191e641a442", &function_8311147f6bbc8a77);
  level callback::add("on_add_pap_attachments", &function_6c5eb3576be0351e, var_8d73b02173c92675);
}

function function_4a85aee53ee7389a(dmg_struct) {
  if(self.aicategory == "boss") {
    dmg_struct.idamage *= 0.3;
  }

  return dmg_struct.idamage;
}

function private function_8311147f6bbc8a77(params) {
  if(issubstr(params.newweapon.basename, "raygun") && issubstr(params.oldweapon.basename, "raygun")) {
    return true;
  }

  return false;
}

function private function_6c5eb3576be0351e(params, weapon_name) {
  if(!isweapon(params.weapon) || params.weapon.basename != weapon_name) {
    return;
  }

  if(params.weapon canuseattachment("sat_rec_raygunmark2_pap")) {
    index = attachment_exist(params.attachments, "sat_rec_raygunmark2");
    pap_lvl = utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", params.weapon);

    if(pap_lvl >= 3) {
      papindex = attachment_exist(params.attachments, "sat_rec_raygunmark2_pap");
    } else {
      papindex = undefined;
    }

    if(isDefined(index)) {
      var_fd98dfe6f63a2c95 = params.var_f1614eef81f0bdd2["sat_rec_raygunmark2"];
      params.attachments[index] = undefined;
      params.attachments = function_5713d46873b29625(params.attachments);
      params.attachments[params.attachments.size] = "sat_rec_raygunmark2_pap";
      params.var_f1614eef81f0bdd2["sat_rec_raygunmark2_pap"] = var_fd98dfe6f63a2c95;
      params.var_f1614eef81f0bdd2["sat_rec_raygunmark2"] = undefined;
      return;
    }

    if(isDefined(papindex)) {
      var_fd98dfe6f63a2c95 = params.var_f1614eef81f0bdd2["sat_rec_raygunmark2_pap"];
      params.attachments[papindex] = undefined;
      params.attachments = function_5713d46873b29625(params.attachments);
      params.attachments[params.attachments.size] = "sat_rec_raygunmark2_pap4";
      params.var_f1614eef81f0bdd2["sat_rec_raygunmark2_pap4"] = var_fd98dfe6f63a2c95;
      params.var_f1614eef81f0bdd2["sat_rec_raygunmark2_pap"] = undefined;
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