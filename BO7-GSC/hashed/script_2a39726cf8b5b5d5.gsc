/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a39726cf8b5b5d5.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace specialty_one_shot_protection;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_a9880b06c12488e);
}

function function_a9880b06c12488e(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_one_shot_protection", &function_6ce37c33262c0eae, undefined, []);
  }

  utility::registersharedfunc(getxhash("specialty_one_shot_protection"), #"activate", &activateperk);
}

function function_6ce37c33262c0eae() {
  if(!isDefined(self.var_773b81cf576594e5)) {
    self.var_773b81cf576594e5 = [];
  }

  self.var_773b81cf576594e5["specialty_one_shot_protection"] = self.var_9842326056fd7207.ref;
}

function activateperk() {
  if(self.var_773b81cf576594e5["specialty_one_shot_protection"]) {
    if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"right") {
      utility::callsharedfunc(#"perk", #"notifyperkbuffactive", self.var_773b81cf576594e5["specialty_one_shot_protection"]);
      return;
    }

    utility::callsharedfunc(#"perk", #"activateperk", self.var_773b81cf576594e5["specialty_one_shot_protection"]);
  }
}