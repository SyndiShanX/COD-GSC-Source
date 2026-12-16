/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_242cf49dd9ae59e0.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_37fc6eb0d4ca3c9d;

function private autoexec __init__system__() {
  system::register(#"hash_fb9c0ea22107a708", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"boxing_glove", #"use", &function_6aa5a21ab2722dc7);
  namespace_c6844df2197438db::function_4ac735395b173fe("boxing_intro_OS", "null");
  namespace_c6844df2197438db::function_4ac735395b173fe("boxing_outro_OS", "evt_ztron_pickup_boxers_outro");
  namespace_c6844df2197438db::function_4ac735395b173fe("boxing_impact_OS", "evt_ztron_pickup_boxers_active_impact");
}

function function_6aa5a21ab2722dc7(params) {
  self notify(#"hash_9973b49a679ffd13");
  self endon(#"hash_9973b49a679ffd13");
  player = params.player;
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  function_39f806f311a52dfd(player, itemdata.duration);
}

function function_39f806f311a52dfd(player, duration) {
  player notify(#"kill_duplicate_shields");
  player endon(#"disconnect");
  player endon(#"kill_duplicate_shields");
  waitframe();
  spot = utility::spawn_model("tag_origin", player.origin);
  spot linkTo(player);
  var_40e68a43b7b48856 = anglestoleft(player.angles) * 60 + (0, 0, 32);
  var_b9a3ced91f6bf9d = anglestoright(player.angles) * 60 + (0, 0, 32);
  spot.var_c880884e5dc4d314 = function_255ee8d99035963f(spot, "sat_zm_ztron_props_gloves_lt", var_40e68a43b7b48856, (90, player.angles[1] + 90, 90));
  spot.var_13dbe6e60a606c69 = function_255ee8d99035963f(spot, "sat_zm_ztron_props_gloves_rt", var_b9a3ced91f6bf9d, (90, player.angles[1] + 90, 90));
  player thread function_58192dc19bafc4de(spot, duration);
  player thread function_3e5f55dbc2250825(spot);
  player thread function_480092cfa9af35f6();
}

function private function_255ee8d99035963f(spot, model, originoffset, angle) {
  var_79f4eccf53519fb7 = utility::spawn_model(model, self.origin + originoffset, angle);
  var_79f4eccf53519fb7 linkTo(spot, "tag_origin", originoffset, angle);
  var_79f4eccf53519fb7 notsolid();
  trigger = spawn("trigger_radius", var_79f4eccf53519fb7.origin, 0, 30, 40);
  trigger enablelinkTo();
  trigger linkTo(var_79f4eccf53519fb7);
  trigger thread function_d028e20a424815a2(self);

  thread function_e616dff8e24fc8df(trigger);

  var_79f4eccf53519fb7.trigger = trigger;
  return var_79f4eccf53519fb7;
}

function private function_d028e20a424815a2(player) {
  level endon(#"ztron_game_is_over");
  player endon(#"boxing_done");
  player endon(#"disconnect");
  player endon(#"kill_duplicate_shields");

  while(true) {
    self waittill(#"trigger", guy);

    if(!isPlayer(guy) && !guy.ztron.boss && guy.team != player.team) {
      player playRumbleOnEntity("damage_heavy");

      if(utility::percent_chance(70)) {
        playFX(utility::getfx("ztron_boxing_stars"), self.origin);
      } else {
        playFX(utility::getfx("ztron_boxing_pow"), self.origin);
      }

      namespace_c6844df2197438db::function_877f67a87f79e14d("boxing_impact_OS", self.origin);
      dir = guy.origin - self.origin;
      player thread namespace_5dacfe5e65973b06::function_9dbd11353321b474("kapow", guy.var_945ef487faad2413);
      guy thread namespace_52aba2f352ef9408::function_afa1f6a404783c8a(dir, 100000, player, 0);
    }
  }
}

function private function_58192dc19bafc4de(spot, duration) {
  level endon(#"ztron_game_is_over");
  self endon(#"boxing_done");
  self endon(#"disconnect");
  self endon(#"kill_duplicate_shields");

  if(self.ztron.var_2588c7465d7536b2 & 4096) {
    duration *= 1.6;
  }

  duration = namespace_5dacfe5e65973b06::function_10777122eee28fa8(duration, 1);

  while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
    waitframe();
  }

  var_798c0da379cf5462 = 3;
  wait duration - var_798c0da379cf5462;

  if(isDefined(spot.var_c880884e5dc4d314)) {
    spot.var_c880884e5dc4d314 setModel("sat_zm_ztron_props_gloves_lt_expiring");
  }

  if(isDefined(spot.var_13dbe6e60a606c69)) {
    spot.var_13dbe6e60a606c69 setModel("sat_zm_ztron_props_gloves_rt_expiring");
  }

  wait var_798c0da379cf5462;
  namespace_c6844df2197438db::function_877f67a87f79e14d("boxing_outro_OS", self.origin);
  self notify(#"boxing_done");
}

function private function_3e5f55dbc2250825(spot) {
  level endon(#"ztron_game_is_over");
  utility::waittill_any("boxing_done", "kill_duplicate_shields", "kill_shield", "disconnect", "death");
  self notify(#"boxing_done");

  if(isDefined(spot.var_c880884e5dc4d314.trigger)) {
    spot.var_c880884e5dc4d314.trigger delete();
  }

  if(isDefined(spot.var_13dbe6e60a606c69.trigger)) {
    spot.var_13dbe6e60a606c69.trigger delete();
  }

  spot.var_c880884e5dc4d314 unlink();
  spot.var_c880884e5dc4d314 solid();
  spot.var_13dbe6e60a606c69 unlink();
  spot.var_13dbe6e60a606c69 solid();
  waitframe();
  delay = 0.1;

  if(isDefined(spot.var_c880884e5dc4d314) && isDefined(self)) {
    vel = spot.var_c880884e5dc4d314.origin - self.origin;
    vel *= 10;
    spot.var_c880884e5dc4d314 physics_takecontrol(1, spot.var_c880884e5dc4d314.origin, vel);
    delay = 5;
  }

  if(isDefined(spot.var_13dbe6e60a606c69) && isDefined(self)) {
    vel = spot.var_13dbe6e60a606c69.origin - self.origin;
    vel *= 10;
    spot.var_13dbe6e60a606c69 physics_takecontrol(1, spot.var_13dbe6e60a606c69.origin, vel);
    delay = 5;
  }

  wait delay;

  if(isDefined(spot.var_c880884e5dc4d314)) {
    spot.var_c880884e5dc4d314 delete();
  }

  if(isDefined(spot.var_13dbe6e60a606c69)) {
    spot.var_13dbe6e60a606c69 delete();
  }

  if(isDefined(spot)) {
    spot delete();
  }
}

function private function_480092cfa9af35f6() {
  level endon(#"ztron_game_is_over");
  self endon(#"boxing_done");
  self endon(#"kill_duplicate_shields");
  self waittill(#"enter_vehicle");

  if(isDefined(self)) {
    self notify(#"boxing_done");
  }
}

function function_e616dff8e24fc8df(trigger) {
  level endon(#"ztron_game_is_over");
  self endon(#"boxing_done");
  self endon(#"kill_duplicate_shields");
  setdvarifuninitialized(@ "hash_2635babbcc8b5ae9", 0);

  while(isDefined(trigger)) {
    if(getdvarint(@ "hash_2635babbcc8b5ae9")) {
      drawtrigger(trigger, (0, 1, 0), 0, 0, 0, (0, 1, 0));
    }

    waitframe();
  }
}

# /