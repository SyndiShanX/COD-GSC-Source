/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7a4449de12f6946e.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\weapons;

#namespace namespace_af447a118653718b;

function private autoexec __init__system__() {
  system::register("all_hallows_eve", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("all_hallows_eve", "time", 180, &enable, &disable, undefined);
  callback::add("on_zombie_ai_spawned", &function_77688a5e67bd527f);
  callback::add("on_zombie_ai_killed", &on_ai_killed);
  callback::add("on_zombie_ai_damaged", &function_5e3e0df18122335a);
  level._effect["bgb_ahe_eye"] = loadfxasset("vfx_t10_gameplay_zm_gobblegum_halloween_eye_glow");
  level._effect["bgb_ahe_chunk"] = loadfxasset("vfx_t10_gameplay_zm_gobblegum_halloween_chunk");
}

function enable() {}

function disable() {}

function private function_77688a5e67bd527f(params) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(self.subclass === "zombie_base") {
    var_8ac1f467353c2a1f = 0;

    foreach(player in level.players) {
      if(player bgb::is_enabled("all_hallows_eve")) {
        var_8ac1f467353c2a1f = 1;
      }
    }

    if(var_8ac1f467353c2a1f) {
      if(isDefined(self.hatmodel)) {
        self detach(self.hatmodel);
        self.hatmodel = undefined;
      }

      waitframe();
      self attach("c_t10_zmb_zombie_jack_o_lantern_head", "j_head");
      utility::function_7c10ea82c1e305b8("bgb_all_hallows_eve", "jacko_eye_glow_on");
      self.var_8ac1f467353c2a1f = 1;
    }
  }
}

function private on_ai_killed(params) {
  if(self.var_8ac1f467353c2a1f) {
    function_9c1b24e494c823b0();
  }
}

function private function_5e3e0df18122335a(params) {
  if(self.var_8ac1f467353c2a1f && (params.shitloc == "head" || params.shitloc == "neck" || params.shitloc == "helmet")) {
    thread function_9c1b24e494c823b0();
  }
}

function function_9c1b24e494c823b0() {
  self notify(#"hash_1acd716b5a57f6ac");
  self endon(#"hash_1acd716b5a57f6ac");

  if(self.var_8ac1f467353c2a1f) {
    self.var_8ac1f467353c2a1f = undefined;
    var_5b5783a1169629f1 = self.origin;

    if(isDefined(self)) {
      var_5b5783a1169629f1 = self gettagorigin("j_head");
      var_58f2978ef7e187f = self gettagangles("j_head");
      utility::function_7c10ea82c1e305b8("bgb_all_hallows_eve", "jacko_eye_glow_off");
    }

    playFX(level._effect["bgb_ahe_chunk"], var_5b5783a1169629f1, anglesToForward(var_58f2978ef7e187f), anglestoup(var_58f2978ef7e187f));

    if(isDefined(self)) {
      self playSound(#"hash_b226085ccd008067");
      weapons::detachifattached("c_t10_zmb_zombie_jack_o_lantern_head", "j_head");
    }
  }
}