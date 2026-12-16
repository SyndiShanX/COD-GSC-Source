/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_18598d308b17b882.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_footstep_audio_focus;

function private autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function private registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_footstep_audio_focus", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {
  bundle = self.var_9842326056fd7207;

  if(!bundle || !bundle.var_c433b959bd9af1c9) {
    return;
  }

  fadeintime = bundle.var_b9e8c6f9ad10eca6 ?? -1;
  scale = bundle.var_ab41474055b39b8c ?? 1;
  self setsoundsubmix(bundle.var_c433b959bd9af1c9, fadeintime, scale);

  if(!isDefined(self.var_bb73d2455014e3c)) {
    self.var_bb73d2455014e3c = [];
  }

  self.var_bb73d2455014e3c["specialty_footstep_audio_focus"] = {
    #bundle: bundle
  };
}

function private function_eff5d9a49fdbc5cd() {
  bundle = self.var_bb73d2455014e3c["specialty_footstep_audio_focus"].bundle;

  if(!bundle || !bundle.var_c433b959bd9af1c9) {
    return;
  }

  fadeouttime = bundle.var_962e298a5e87c29d ?? -1;
  self clearsoundsubmix(bundle.var_c433b959bd9af1c9, fadeouttime);
  self.var_bb73d2455014e3c["specialty_footstep_audio_focus"] = undefined;
}