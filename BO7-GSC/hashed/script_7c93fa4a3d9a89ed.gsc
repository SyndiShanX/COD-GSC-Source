/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c93fa4a3d9a89ed.gsc
**********************************************/

#using scripts\mp\currency.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_130bb805cbf39611;

function autoexec main() {
  if(getdvarint(@ "hash_5f4c8ff726eb8e87", 0) && !getdvarint(@ "hash_6a3719fb3017314", 0)) {
    init();
  }
}

function init() {
  if(getdvarint(@ "hash_f7312ea7e2b40e54", 1)) {
    utility::registersharedfunc(#"powerup_double_points", #"hash_14419fea4b7064d5", &function_b2c725b9edb8d712);
    utility::registersharedfunc(#"powerup_double_points", #"hash_19683ecd41c4e13b", &function_9b5df2a46cf7e016);
  }
}

function function_b2c725b9edb8d712() {
  if(!callback::exists("currency_add", &function_8ca212d685e81a04)) {
    callback::add("currency_add", &function_8ca212d685e81a04);
  }
}

function function_9b5df2a46cf7e016() {
  callback::remove("currency_add", &function_8ca212d685e81a04);
}

function function_8ca212d685e81a04(params) {
  if(params.var_86e1dfe484f8411a) {
    return;
  }

  currency::function_9f4bd7c92079e530(params.amount, params.currencytype);
  var_4c48fad50fa1fc28 = [];
  var_ab8113a916444768 = spawnStruct();
  var_ab8113a916444768.count = params.amount;
  var_ab8113a916444768.ref = params.ref ?? "wz_consumable_plunder_legendary_1";
  var_4c48fad50fa1fc28[var_4c48fad50fa1fc28.size] = var_ab8113a916444768;

  if(utility::issharedfuncdefined(#"game", #"showstocklootfeed") && var_4c48fad50fa1fc28.size > 0) {
    level thread[[utility::getsharedfunc(#"game", #"showstocklootfeed")]](self, var_4c48fad50fa1fc28);
  }
}