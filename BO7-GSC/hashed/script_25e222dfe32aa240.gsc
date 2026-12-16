/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_25e222dfe32aa240.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_2b82f367dd10d7fd;

function private autoexec __init__system__() {
  system::register("profit_sharing", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("profit_sharing", "time", 120, &enable, &disable, &validation);
  bgb::function_8561b97a3490a603("profit_sharing", &function_ed911cdbb38c6719, 1);
  bgb::function_ecc4426f6a3d4e88("profit_sharing");
}

function enable() {
  self endon(#"disconnect", #"bled_out");
  thread bgb::function_64fa2014af44a6ca("profit_sharing", 720, &function_11fc429eedb2ba20, &function_887280782ad26ac1);
}

function disable() {
  self notify(#"disable_profit_sharing");
  self notify("kill_" + "profit_sharing" + "_player_proximity_watcher");
}

function validation() {
  if(level.players.size > 1) {
    return true;
  }

  return false;
}

function function_ed911cdbb38c6719(var_eb8fc40490886d0a, var_18484ecb85b885be, var_f73031792a7a61f4) {
  return utility::callsharedfunc("profit_sharing", #"add_to_player_score_override", var_eb8fc40490886d0a, var_18484ecb85b885be, var_f73031792a7a61f4);
}

function function_11fc429eedb2ba20(e_player) {
  function_3b4d521a08f972c6();
  e_player function_3b4d521a08f972c6();
  str_notify = "profit_sharing_fx_stop_" + self getentitynumber();
  level utility::waittill_any_ents(e_player, "disconnect", e_player, str_notify, self, "disconnect", self, "disable_profit_sharing");

  if(isDefined(self)) {
    function_7cdbdda705485ed2();
  }

  if(isDefined(e_player)) {
    e_player function_7cdbdda705485ed2();
  }
}

function function_887280782ad26ac1(e_player) {
  str_notify = "profit_sharing_fx_stop_" + self getentitynumber();
  e_player notify(str_notify);
}

function function_3b4d521a08f972c6() {
  if(!isDefined(self.var_df10054d91588ec3) || self.var_df10054d91588ec3 == 0) {
    self.var_df10054d91588ec3 = 1;
    self setscriptablepartstate("bgb_profit_sharing", "bgb_fx_on", 0);
    return;
  }

  self.var_df10054d91588ec3++;
}

function function_7cdbdda705485ed2() {
  self.var_df10054d91588ec3--;

  if(self.var_df10054d91588ec3 == 0) {
    self setscriptablepartstate("bgb_profit_sharing", "bgb_fx_off", 0);
    self playlocalsound(#"hash_e89f34871bde6238");
  }
}