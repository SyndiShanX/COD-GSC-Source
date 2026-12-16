/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_e63b80d41b999c8.gsc
*********************************************/

#using script_27f04264fa1bb0cd;
#using script_451a85c4240fcc59;
#using script_46a67238111daff0;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_69e425310f27a5;

function private autoexec __init__system__() {
  system::register(#"hash_8173723ae45cbc64", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"teddy_bear", #"use", &function_8cd6e3630422b537);
  utility::add_fx("stunbear", "vfx_sat_zm_powerup_stun_bear_shield_ztron");
  utility::add_fx("stunbear_fade", "vfx_sat_zm_bio_butterfly_top_ztron");
  utility::add_fx("stunbear_affected", "vfx_sat_zm_powerup_stun_bear_fear_ztron");
  utility::add_fx("stunbear_contact", "vfx_sat_zm_powerup_stun_bear_shield_impact_ztron");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_teddybear_active_lp", "evt_ztron_pickup_teddybear_active_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_teddybear_repulse", "evt_ztron_pickup_teddybear_repulse");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_teddybear_active_end", "evt_ztron_pickup_teddybear_active_end");
}

function function_8cd6e3630422b537(params) {
  player = params.player;
  function_2a83da4220c51669(player);
}

function function_2a83da4220c51669(player) {
  profilestart();

  if(!isDefined(player.ztron.var_698cd3107e46218f)) {
    player.ztron.var_698cd3107e46218f = spawn("trigger_radius", player.origin, 9, 130, 50);

    if(isDefined(player.ztron.var_698cd3107e46218f)) {
      player.ztron.var_698cd3107e46218f.targetname = "stunBear";
      player.ztron.var_698cd3107e46218f enablelinkTo();
      player.ztron.var_698cd3107e46218f linkTo(player);
      player.ztron.var_698cd3107e46218f thread function_9500c32e4a86485d(player);
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_teddybear_active_lp", undefined, player);
      playFXOnTag(utility::getfx("stunbear"), player, "tag_origin");
      player thread function_889993db4b9b43e1();
      player thread function_c3416dce95b1ed46(player.ztron.var_698cd3107e46218f);
    }
  }

  profilestop();
}

function private function_9500c32e4a86485d(player) {
  self notify(#"hash_ff65c4289a3e3af0");
  self endon(#"hash_ff65c4289a3e3af0");
  player endon(#"end_teddybear_stun");

  if(isPlayer(player)) {
    player endon(#"disconnect");
  }

  self endon(#"death");

  thread function_13e9edeeb7f11e3(player);

  while(true) {
    self waittill(#"trigger", guy);

    if(!isDefined(guy) || !isDefined(guy.ztron)) {
      continue;
    }

    if(guy.var_237aa371dbe99155 || guy.ztron.boss) {
      continue;
    }

    if(guy.ztron.stunned == 0) {
      if(getdvarint(@ "hash_275913aa25d52f25", 0)) {
        debugstar(guy.origin, (1, 1, 0), 60, "<dev string:x24>");
      }

      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_teddybear_repulse", undefined, guy);
      playFXOnTag(utility::getfx("stunbear_contact"), guy, "tag_origin");
      player thread namespace_5dacfe5e65973b06::function_9dbd11353321b474("teddybear", guy.var_945ef487faad2413);
      player playRumbleOnEntity("damage_heavy");
      guy thread function_702e4e62b24b808c();

      if(player.ztron.var_2588c7465d7536b2 & 4194304 && guy.ztron.Basic) {
        guy.forceannihilate = 1;
        guy thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(8);
      }
    }
  }
}

function private function_889993db4b9b43e1() {
  self notify(#"hash_2819a75aa61a9044");
  self endon(#"hash_2819a75aa61a9044");
  self endon(#"end_teddybear_stun");

  if(isPlayer(self)) {
    self endon(#"disconnect");
  }

  timeout = namespace_5dacfe5e65973b06::function_10777122eee28fa8(20);
  utility::waittill_any_timeout(timeout, "ztron_exit_taken", "kill_shield", "ztron_teleporter_taken", "disconnect", "clone_shutdown", "death");
  self notify(#"end_teddybear_stun");
}

function private function_c3416dce95b1ed46(trigger) {
  self notify(#"hash_567ac7805774c142");
  self endon(#"hash_567ac7805774c142");

  if(isPlayer(self)) {
    self endon(#"disconnect");
  }

  utility::waittill_any("end_teddybear_stun");

  if(isDefined(self)) {
    stopFXOnTag(utility::getfx("stunbear"), self, "tag_origin");
    playFXOnTag(utility::getfx("stunbear_fade"), self, "tag_origin");
  }

  wait 0.5;

  if(isDefined(self)) {
    namespace_c6844df2197438db::function_7f6675ec960961b3(self);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_teddybear_active_end", undefined, self);
    stopFXOnTag(utility::getfx("stunbear_fade"), self, "tag_origin");
  }

  if(isDefined(trigger)) {
    trigger delete();
  }
}

function private function_702e4e62b24b808c() {
  self notify(#"hash_71b34f6f419b57af");
  self endon(#"hash_71b34f6f419b57af");
  self endon(#"death");
  self.ztron.stunned = 1;
  val::set("flee", "collide_with_ai_allies", 0);
  val::set("flee", "script_pushable_by_ai", 0);
  val::set("flee", "script_pushable", 0);
  val::set("flee", "ignore_ai_collision", 1);
  namespace_b477ed59276103f8::function_a2884eba34f8ea6b(utility::getfx("stunbear_affected"), self, "tag_origin");

  if(!self.ztron.var_e537e768b24c992f) {
    spawnpos = self.spawnloc.origin ?? self.ztron.original_origin;
    self.ztron.var_6eea70bb852776bb = spawnpos;
    navpoint = self getclosestreachablepointonnavmesh(spawnpos);

    if(isDefined(navpoint) && distance(navpoint, spawnpos) > 20) {
      self.ztron.var_6eea70bb852776bb = navpoint;
    }

    self.ztron.var_50692f1490def9f9 = 1;
  } else {
    self.ztron.var_6eea70bb852776bb = self.origin;
    self.ztron.var_50692f1490def9f9 = 2;
  }

  meleerange = self._blackboard.var_cedd501bdb70cc3f;
  self._blackboard.var_cedd501bdb70cc3f = 0;
  namespace_716664f8e46a5c3f::function_83baeab9d0850baa(self.ztron.var_6eea70bb852776bb, 1, self.ztron.var_50692f1490def9f9, 20);
  wait 20;
  self._blackboard.var_cedd501bdb70cc3f = meleerange;

  if(self.var_361a087ab08adc1c == "walk") {
    self.var_361a087ab08adc1c = "run";
  }

  self.ztron.stunned = 0;
  val::reset_all("flee");
  namespace_b477ed59276103f8::function_e27a6bea74e7c33d(utility::getfx("stunbear_affected"), self, "tag_origin");
  self.ignoreall = 0;
  self clearenemy();
  self.favoriteenemy = undefined;
  namespace_716664f8e46a5c3f::function_29bbc6846013b71b();

  if(isDefined(self.favoriteenemy)) {
    self getenemyinfo(self.favoriteenemy);
    return;
  }

  if(!self.marked_for_death) {
    thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(1);
  }
}

function function_13e9edeeb7f11e3(player) {
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_275913aa25d52f25", 0)) {
      drawtrigger(self, (0, 1, 0), 0, 0, 0, (0, 1, 0));
    }

    waitframe();
  }
}

# /