/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5643163170722629.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\killstreaks\killstreaks;

#namespace specialty_hardline;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_hardline", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {
  self.var_1c0d67e0aa4bb8fb = self.var_9842326056fd7207.var_1c0d67e0aa4bb8fb ?? 1;
  self.var_90f68a970fd3963f = self.var_9842326056fd7207.var_90f68a970fd3963f ?? 125;
  self.var_c81ed234731dd25a = ["nuke"];
  self.var_a336e68c123b86b2 = [];
  self.var_897084b42d897956 = [];

  if(isDefined(self.var_9842326056fd7207.var_c81ed234731dd25a)) {
    foreach(index, entry in self.var_9842326056fd7207.var_c81ed234731dd25a) {
      self.var_c81ed234731dd25a[entry.streakref] = 1;
    }
  }

  self.var_a336e68c123b86b2 = [];

  if(isDefined(self.var_9842326056fd7207.var_a336e68c123b86b2)) {
    foreach(index, entry in self.var_9842326056fd7207.var_a336e68c123b86b2) {
      self.var_a336e68c123b86b2[entry.streakname] = entry.cost;
    }
  }

  self.var_897084b42d897956 = [];

  if(isDefined(self.var_9842326056fd7207.var_897084b42d897956)) {
    foreach(index, entry in self.var_9842326056fd7207.var_897084b42d897956) {
      self.var_897084b42d897956[entry.streakname] = entry.cost;
    }
  }

  killstreaks::updatestreakcosts();
  thread killstreaks::function_f1923f85651597e9(self.streakpoints);
}

function function_eff5d9a49fdbc5cd() {
  self.var_1c0d67e0aa4bb8fb = undefined;
  self.var_90f68a970fd3963f = undefined;
  self.var_c81ed234731dd25a = undefined;
  self.var_a336e68c123b86b2 = undefined;
  self.var_897084b42d897956 = undefined;
  self.hardlineactive = undefined;
  self notify(#"perk_end_hardline");
}