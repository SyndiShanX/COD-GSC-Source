/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\status_effects\effect_charm.gsc
**********************************************************/

#using scripts\common\status_effects\status_effects;

#namespace effect_charm;

function charm(durations, attacker, var_ec9eab1b0cf732fb, var_749345f344f55b77, var_f558bf1f9fce8cbe = 1) {
  if(!isDefined(self) || isPlayer(self) || !self.aisettings.var_abb7ad1e6db7fa37 || status_effects::function_98e705c3c729bbbc("charm")) {
    return 0;
  }

  assert(isDefined(attacker.team));
  var_6bee30cd741982fb = status_effects::function_93edde8d0fe48bb6("charm", durations, undefined, &function_43a5a5c1b915f002, &function_9785f95cae31ecc3, var_749345f344f55b77);
  var_6bee30cd741982fb.var_ee6f6b2cdf5ddbd7 = self.team;
  var_6bee30cd741982fb.attacker = attacker;
  var_6bee30cd741982fb.new_team = attacker.team;
  var_6bee30cd741982fb.var_ec9eab1b0cf732fb = var_ec9eab1b0cf732fb;
  var_6bee30cd741982fb.var_f558bf1f9fce8cbe = var_f558bf1f9fce8cbe;
  return status_effects::function_3747671c47b03216(var_6bee30cd741982fb);
}

function private function_43a5a5c1b915f002(effect) {
  if(isDefined(self) && isDefined(effect)) {
    if(effect.var_f558bf1f9fce8cbe) {
      self.health = self.maxhealth;
    }

    self.allowpain = 0;
    self.team = effect.new_team;
    self clearpath();
  }
}

function private function_9785f95cae31ecc3(effect) {
  if(isDefined(self) && isDefined(effect)) {
    self.allowpain = 1;
    self.team = effect.var_ee6f6b2cdf5ddbd7;
    self clearpath();

    if(isDefined(effect.var_ec9eab1b0cf732fb)) {
      self[[effect.var_ec9eab1b0cf732fb]]();
    }
  }
}