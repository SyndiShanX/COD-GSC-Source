/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_310a48b53b420263.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\equipment;

#namespace specialty_extra_lethal;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_extra_lethal", &function_997a78ae40f108cb, &function_716d794586ab2746, ["specialty_extra_deadly"]);
  }
}

function function_716d794586ab2746() {
  self.var_e2083398840cb40c = undefined;
}

function function_997a78ae40f108cb() {
  ref = equipment_mp::getcurrentequipment("primary");

  if(!isDefined(ref) || ref == "none") {
    return;
  }

  var_a20d1be65947a7cf = self.var_9842326056fd7207.var_b5c047a5c112af64;

  if(isDefined(var_a20d1be65947a7cf) && arraycontains(var_a20d1be65947a7cf, ref)) {
    self.var_e2083398840cb40c = self.var_9842326056fd7207.var_81c4fd1f362c9abc ?? 1;
  }
}