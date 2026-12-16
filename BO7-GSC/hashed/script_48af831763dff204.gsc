/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_48af831763dff204.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_revived_ally_sound;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_revived_ally_sound", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {
  bundle = self.var_9842326056fd7207;

  if(bundle.var_f53a434099ef6d86) {
    self.var_4a593d6aa991b3e2 = {
      #isoverride: bundle.var_8f92c78ff64bc02f, #alias: bundle.var_f53a434099ef6d86
    };
  }
}

function function_eff5d9a49fdbc5cd() {
  self.var_4a593d6aa991b3e2 = undefined;
}