/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4f55974db94a6d79.gsc
**********************************************/

#using scripts\zm\zm_player.gsc;
#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\utility\player;

#namespace zm_bgb_near_death_experience;

function private autoexec __init__system__() {
  system::register("near_death_experience", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("near_death_experience", "time", 180, &enable, &disable, &validation);
  bgb::function_c9046bccce2a4ac8("near_death_experience", &function_e4c9e826f4da942, 1);
  bgb::function_ecc4426f6a3d4e88("near_death_experience");
}

function enable() {
  var_e97a4f4962bc3f25 = bgb::function_ad853cdb036bfd57("near_death_experience");

  if(!isDefined(var_e97a4f4962bc3f25)) {
    return;
  }

  self endon(#"disconnect", #"death", "bgb_update" + var_e97a4f4962bc3f25);

  if(!isDefined(level.var_4f2e4a8fe6c6ff0f)) {
    level.var_4f2e4a8fe6c6ff0f = 0;
  }

  self.var_78cf2184f0cd0301 = 0;
  val::set("bgb_nde_revive", "toggle_remote_revive", 1);
  val::set("bgb_nde_revive", "toggle_remote_self_revive", 1);
  thread bgb::function_64fa2014af44a6ca("near_death_experience", 240, &function_11fc429eedb2ba20, &function_887280782ad26ac1);
  thread function_678886a525535e22();
  thread function_bdbab48c4a5f2df8();
}

function disable() {
  val::reset_all("bgb_nde_revive");
  self.var_78cf2184f0cd0301 = undefined;
  self notify("kill_" + "near_death_experience" + "_player_proximity_watcher");
}

function validation() {
  if(level.players.size > 1) {
    return true;
  }

  return false;
}

function function_678886a525535e22() {
  self endon(#"disconnect");
  var_e97a4f4962bc3f25 = bgb::function_ad853cdb036bfd57("near_death_experience");
  utility::waittill_any("death", "bgb_update" + var_e97a4f4962bc3f25);
  self notify(#"zm_bgb_near_death_experience_complete");
}

function function_bdbab48c4a5f2df8() {
  level.var_4f2e4a8fe6c6ff0f++;
  utility::waittill_any("disconnect", "death");
  level.var_4f2e4a8fe6c6ff0f--;
}

function function_1c077eb1ecd1777e() {
  function_509ec7733278bcf8();
}

function function_509ec7733278bcf8() {
  if(!isDefined(self.var_dd2184ec0baf968e)) {
    self.var_dd2184ec0baf968e = [];
  }
}

function function_8048057ef99adb46(var_8d52cd2dc48eabda) {
  if(!var_8d52cd2dc48eabda.inlaststand) {
    return false;
  }

  if(!isalive(self)) {
    return false;
  }

  if(player::isinlaststand(self)) {
    return false;
  }

  if(self.team != var_8d52cd2dc48eabda.team) {
    return false;
  }

  if(self.var_af1feabe896eff01) {
    return false;
  }

  if(isDefined(level.var_9d4c98c8e1cd476c) && ![[level.var_9d4c98c8e1cd476c]](var_8d52cd2dc48eabda)) {
    return false;
  }

  if(isDefined(level.var_67d44552dd55517c) && ![[level.var_67d44552dd55517c]](var_8d52cd2dc48eabda)) {
    return false;
  }

  if(var_8d52cd2dc48eabda namespace_af5a2e4a7277c1d::function_cb6f435613626945() || !var_8d52cd2dc48eabda namespace_af5a2e4a7277c1d::function_eebc26d3ebcc3852()) {
    return false;
  }

  if(bgb::is_enabled("near_death_experience") && isDefined(self.var_d2d61a0b77c6612) && arraycontains(self.var_d2d61a0b77c6612, var_8d52cd2dc48eabda)) {
    return true;
  }

  if(bgb::is_enabled("near_death_experience") && self.revivingteammate) {
    return true;
  }

  if(var_8d52cd2dc48eabda bgb::is_enabled("near_death_experience") && isDefined(var_8d52cd2dc48eabda.var_d2d61a0b77c6612) && arraycontains(var_8d52cd2dc48eabda.var_d2d61a0b77c6612, self)) {
    return true;
  }

  return false;
}

function function_11fc429eedb2ba20(e_player) {
  var_5828f88668a107b3 = "zm_bgb_near_death_experience_proximity_end_" + self getentitynumber();
  e_player endon(var_5828f88668a107b3, #"disconnect");
  self endon(#"disconnect", #"zm_bgb_near_death_experience_complete");

  while(true) {
    if(!player::isinlaststand(e_player) && !player::isinlaststand(self)) {
      utility::waittill_any_ents(e_player, "last_stand_enter", self, "last_stand_enter");
      wait 1;
    }

    thread function_d19c7a6ba64a5e30(e_player, var_5828f88668a107b3);
    var_44e3857e40b17f10 = "zm_bgb_near_death_experience_1p_fx_stop_" + self getentitynumber();

    if(player::isinlaststand(e_player) && isDefined(e_player.laststandreviveent) && isalive(self)) {
      e_player playSound(#"hash_c11511f54f4ff2c8");
      reviveent = e_player.laststandreviveent;
      reviveent.var_fc2c12f6a236b9db = "last_stand_bgb";
      reviveent notify(#"trigger", self);
    } else if(player::isinlaststand(self) && isDefined(self.laststandreviveent) && isalive(e_player)) {
      self playSound(#"hash_c11511f54f4ff2c8");
      reviveent = self.laststandreviveent;
      reviveent.var_fc2c12f6a236b9db = "last_stand_bgb";
      reviveent notify(#"trigger", e_player);
    }

    e_player waittill(var_44e3857e40b17f10);
    wait 1;
  }
}

function function_d19c7a6ba64a5e30(e_player, str_notify) {
  level endon(#"game_ended");
  var_a072d641e95274b6 = function_f8f931dbe5bc846f(e_player, str_notify);

  if(!var_a072d641e95274b6) {
    return;
  }

  var_f1033ce2434148fa = self getentitynumber();
  function_3b4d521a08f972c6();
  e_player function_3b4d521a08f972c6();
  function_e2df444ac335f258(e_player, str_notify);

  if(isDefined(self)) {
    function_7cdbdda705485ed2();
  }

  if(isDefined(e_player)) {
    e_player function_7cdbdda705485ed2();
    e_player notify("zm_bgb_near_death_experience_1p_fx_stop_" + var_f1033ce2434148fa);

    if(!player::isinlaststand(e_player) && isDefined(self)) {
      thread function_ebbeaae8913087c9();
    }
  }
}

function function_f8f931dbe5bc846f(e_player, str_notify) {
  e_player endon(str_notify, #"disconnect");
  self endon(#"disconnect", #"zm_bgb_near_death_experience_complete");

  while(!function_8048057ef99adb46(e_player) && !e_player function_8048057ef99adb46(self)) {
    wait 0.1;
  }

  return true;
}

function function_e2df444ac335f258(e_player, str_notify) {
  e_player endon(#"disconnect");
  self endon(#"disconnect", #"zm_bgb_near_death_experience_complete");

  while(function_8048057ef99adb46(e_player) || e_player function_8048057ef99adb46(self)) {
    wait 0.1;
  }
}

function function_887280782ad26ac1(e_player) {
  str_notify = "zm_bgb_near_death_experience_proximity_end_" + self getentitynumber();
  e_player notify(str_notify);
}

function function_3b4d521a08f972c6() {
  if(!isDefined(self.var_75ca480fa1357586) || self.var_75ca480fa1357586 == 0) {
    self.var_75ca480fa1357586 = 1;
    self setscriptablepartstate("bgb_near_death_experience", "bgb_fx_on", 0);
    return;
  }

  self.var_75ca480fa1357586++;
}

function function_7cdbdda705485ed2() {
  self.var_75ca480fa1357586--;

  if(self.var_75ca480fa1357586 == 0) {
    self setscriptablepartstate("bgb_near_death_experience", "bgb_fx_off", 0);
  }
}

function function_ebbeaae8913087c9() {
  self.var_78cf2184f0cd0301 = self.var_78cf2184f0cd0301 ?? 0;
  self.var_78cf2184f0cd0301++;
  var_e97a4f4962bc3f25 = bgb::function_ad853cdb036bfd57("near_death_experience");

  if(!isDefined(var_e97a4f4962bc3f25)) {
    return;
  }

  var_d1e1920ac64d4d1a = bgb::function_bc8c83873f4039ba(var_e97a4f4962bc3f25);

  if(self.var_78cf2184f0cd0301 >= 5) {
    self notify("bgb_end_type_time_limit" + var_d1e1920ac64d4d1a);
  }
}

function function_e4c9e826f4da942(params) {
  if(params.reason === "last_stand_bgb") {
    return true;
  }

  return false;
}