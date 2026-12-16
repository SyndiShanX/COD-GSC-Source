/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3c94a05ec4ed3691.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\armor;

#namespace specialty_plate_time_mod;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_plate_time_mod", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd);
  }
}

function function_6ce37c33262c0eae() {
  bundle = self.var_9842326056fd7207;
  var_ff47a872f7017f85 = bundle.var_469fd9bbe24843bd;

  if(!isDefined(var_ff47a872f7017f85)) {
    return;
  }

  var_6a4205176d058a89 = armor::function_2e65f2dc03880e80();
  var_6a4205176d058a89.var_ec446a384416b7d5 *= var_ff47a872f7017f85;
  var_6a4205176d058a89.var_64946b5e94b2b140 *= var_ff47a872f7017f85;
  var_6a4205176d058a89.var_c775bc9662041279 *= var_ff47a872f7017f85;
  var_6a4205176d058a89.var_123322b62e9e145c *= var_ff47a872f7017f85;
  var_6a4205176d058a89.var_f2e3f7eb442cc197 *= var_ff47a872f7017f85;
  var_6a4205176d058a89.var_7e97fa2c45400bde *= var_ff47a872f7017f85;
  armor::function_d5a70920ade0262e("specialty_plate_time_mod", var_6a4205176d058a89);
}

function function_eff5d9a49fdbc5cd() {
  armor::function_521cde7757e75f0b("specialty_plate_time_mod");
}