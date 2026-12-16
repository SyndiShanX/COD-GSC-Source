/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5bdaa01dd1405ccb.gsc
**********************************************/

#using script_4ca4a30b15eb95bb;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace specialty_emp_immunity;

function autoexec preinit() {
  level.var_60698a0462b4bdcc = 1;
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_emp_immunity", &function_6ce37c33262c0eae, undefined, []);
  }

  utility::registersharedfunc(getxhash("specialty_emp_immunity"), #"activate", &activateperk);
}

function function_6ce37c33262c0eae() {
  if(!isDefined(self.var_773b81cf576594e5)) {
    self.var_773b81cf576594e5 = [];
  }

  self.var_773b81cf576594e5["specialty_emp_immunity"] = self.var_9842326056fd7207.ref;
}

function activateperk() {
  if(self.var_773b81cf576594e5["specialty_emp_immunity"]) {
    if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"right") {
      perks::function_142df1226093bce0(self.var_773b81cf576594e5["specialty_emp_immunity"]);
      return;
    }

    perks::activateperk(self.var_773b81cf576594e5["specialty_emp_immunity"]);
  }
}