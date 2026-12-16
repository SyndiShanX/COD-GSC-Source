/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_49e164ff7bb8d45e.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_faster_health_regen;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_faster_health_regen", &function_40d55b3e64d607f2, &function_df8f226c2740219, []);
  }
}

function function_40d55b3e64d607f2() {
  self.var_dd77805de9dcde7d = self.var_9842326056fd7207.var_7e353976914c489f ?? getdvarfloat(@ "hash_9c6401e541da3ee", 4);
}

function function_df8f226c2740219() {
  self.var_dd77805de9dcde7d = undefined;
}