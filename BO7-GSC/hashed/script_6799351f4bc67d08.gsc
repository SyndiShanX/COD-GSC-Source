/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6799351f4bc67d08.gsc
**********************************************/

#using script_4ca4a30b15eb95bb;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace specialty_gas_trap_resist;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_gas_trap_resist", &function_5c165238a5d70d1d, &function_fc93281e133d0aa2, []);
  }

  utility::registersharedfunc(#"specialty_gas_trap_resist", #"activate", &activate);
}

function activate() {
  var_155f10385466f377 = self.var_773b81cf576594e5 && self.var_773b81cf576594e5["specialty_gas_trap_resist"] ? self.var_773b81cf576594e5["specialty_gas_trap_resist"] : "specialty_veteran";
  utility::callsharedfunc(#"perk", #"activateperk", var_155f10385466f377);
}

function function_5c165238a5d70d1d() {
  perks::function_70e4256c5fb41ada("specialty_gas_trap_resist");
  self.var_9a1a934ae5b99d2 = self.var_9842326056fd7207.var_55c958a38f72be63 ?? 0.8;
}

function function_fc93281e133d0aa2() {
  self.var_9a1a934ae5b99d2 = undefined;
}