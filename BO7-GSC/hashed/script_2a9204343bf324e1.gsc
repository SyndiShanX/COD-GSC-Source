/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a9204343bf324e1.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_zero_waste;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_f3df392eff5e2870);
}

function function_f3df392eff5e2870(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_zero_waste", &function_c93538ad26e2ebec, &function_936f41b7a52e03f3);
  }
}

function function_c93538ad26e2ebec() {
  callback::add(#"hash_474490f7ce8b74d0", &function_35b2898e1a1259c4);
}

function function_936f41b7a52e03f3() {
  callback::remove(#"hash_474490f7ce8b74d0", &function_35b2898e1a1259c4);
}

function private function_35b2898e1a1259c4(params) {
  var_ddf24b010015c8af = randomintrange(0, 2);

  if(var_ddf24b010015c8af == 1) {
    self function_b6cee937ad0428d1(params.objweapon, 1);
  }
}