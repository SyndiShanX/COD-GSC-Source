/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77cc00eef7fc7115.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_explosive_regen_delay;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_explosive_regen_delay", &function_1c25b53ceb39d98d, &function_377915185d430a1e, []);
  }
}

function function_1c25b53ceb39d98d() {
  bundle = self.var_9842326056fd7207;
  self.var_b06fceab0526c3b1 = bundle.var_5b59012c3fc0e141 ?? getdvarfloat(@ "hash_dcefbf9575257226", 5);
}

function function_377915185d430a1e() {
  self.var_b06fceab0526c3b1 = undefined;
  self.var_937517417ea57909 = undefined;
}