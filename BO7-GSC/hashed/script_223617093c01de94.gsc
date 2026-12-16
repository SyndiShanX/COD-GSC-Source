/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_223617093c01de94.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\equipment;

#namespace specialty_extra_tactical;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_extra_tactical", &function_997a78ae40f108cb, &function_716d794586ab2746, []);
  }
}

function function_716d794586ab2746() {
  self.var_298c5ef409ca127 = undefined;
}

function function_997a78ae40f108cb() {
  ref = equipment_mp::getcurrentequipment("secondary");

  if(!isDefined(ref) || ref == "none") {
    return;
  }

  var_a20d1be65947a7cf = self.var_9842326056fd7207.var_f4496f23a43c6c9f;

  if(isDefined(var_a20d1be65947a7cf) && arraycontains(var_a20d1be65947a7cf, ref)) {
    self.var_298c5ef409ca127 = self.var_9842326056fd7207.var_24bd8e6fe855b8b ?? 1;
  }
}