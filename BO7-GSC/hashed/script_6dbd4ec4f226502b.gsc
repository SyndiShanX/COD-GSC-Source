/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6dbd4ec4f226502b.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_revived_faster;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_revived_faster", &function_23c550dc2fdc0b64, &function_99e0f5b7fdc22743, []);
  }
}

function function_23c550dc2fdc0b64() {
  self.var_400070c824a25410 = self.var_9842326056fd7207.var_b5a4d6f683d2387e ?? getdvarfloat(@ "hash_62f5a23e338fbc5c", 3.5);
}

function function_99e0f5b7fdc22743() {
  self.var_400070c824a25410 = undefined;
}