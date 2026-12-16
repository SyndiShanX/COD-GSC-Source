/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_fasttravel_aether_elevator.gsc
*******************************************************************/

#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using script_636b34758a0fb434;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_3e1960d2c9fc04c5;

function function_18ffcac46b7e0e68() {
  level._effect["aether_orb"] = loadfxasset("vfx_t10_levels_zm_jade_aether_elevator_fast_travel");
  level._effect["aether_orb_cam"] = loadfxasset("vfx_t10_levels_zm_jade_aether_elevator_fast_travel_screen_fx");
  level._effect["aether_orb_spawn"] = loadfxasset("vfx_t10_levels_zm_jade_aether_elevator_fast_travel_spawn");
  level._effect["aether_orb_despawn"] = loadfxasset("vfx_t10_levels_zm_jade_aether_elevator_fast_travel_explo");
  level._effect["scrnfx_aether_elevator_use"] = loadfxasset("vfx_t10_levels_zm_jade_aether_elevator_fast_travel_cam");
}

function function_4f144a5822f6c586(player, s_destination) {
  level endon(#"game_ended");

  if(player) {
    player endon(#"death_or_disconnect");
  }

  if(isDefined(self.var_7899dd4d8ac31d1a.var_575e169ccbb207f8)) {
    return;
  }

  player utility::ent_flag_set("fasttravel_start");
  self.var_7899dd4d8ac31d1a.var_7627c2f13d3345b4 = 30;
  player thread zm_fasttravel::function_3ad68ae46b7b9bce(self);
  player zm_fasttravel::function_12b11b69ea8587b8(1);
  player zm_fasttravel::function_4f89a22055949335(1);
  player val::set("fasttravel", "weapon", 0);
  player val::set("fasttravel", "crouch", 0);
  player val::set("fasttravel", "prone", 0);
  player val::set("fasttravel", "melee", 0);
  player val::set("aether_elevator_tp", "allow_toggle_third_person", 0);
  player zm_fasttravel::function_6a3e4d2f90c0e427(s_destination);

  if(!isDefined(self.var_7899dd4d8ac31d1a.angles)) {
    self.var_7899dd4d8ac31d1a.angles = (0, 0, 0);
  }

  var_fac7325bf61d7a86 = player gettagorigin("j_spine4");
  var_9b0535a434f74a2c = player getplayerangles();
  player playrumblelooponentity("damage_heavy");
  playFX(level._effect["aether_orb_spawn"], var_fac7325bf61d7a86, anglesToForward(var_9b0535a434f74a2c));
  var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", player.origin, player.angles);
  var_f5ebaff9b20f26ea = spawnscriptable("aether_elevator_audio", (0, 0, 0), (0, 0, 0), var_2b0c20cebe23ba0b);
  player setscriptablepartstate("aether_shroud_fx", "super_fx_on", 0);
  playFXOnTag(level._effect["aether_orb"], player, "j_spine4");
  playfxontagforclients(level._effect["aether_orb_cam"], player, "tag_eye", player);
  player playerlinkTo(var_2b0c20cebe23ba0b, "tag_origin", 1, 0, 0, 0, 0);
  var_c430e398f22f2648 = 64 * vectorNormalize(self.var_7899dd4d8ac31d1a.origin - s_destination.origin)[2];
  var_4e12d98d02028ed0 = 1;

  if(var_c430e398f22f2648 < 0) {
    var_4e12d98d02028ed0 = -1;
  }

  var_59d2cbb102282176 = (self.var_7899dd4d8ac31d1a.angles[0] + var_c430e398f22f2648, self.var_7899dd4d8ac31d1a.angles[1] + 180, 0);
  var_b2c9720e09f44e38 = self.var_7899dd4d8ac31d1a.origin + (0, 0, 32 * var_4e12d98d02028ed0 * -1);
  var_2b0c20cebe23ba0b moveTo(var_b2c9720e09f44e38, 0.4);
  var_2b0c20cebe23ba0b rotateTo(var_59d2cbb102282176, 0.4);
  wait 0.4;
  player playerhide();
  v_destination = s_destination.origin + (0, 0, 24 * var_4e12d98d02028ed0);
  var_95800b6502e7d66b = abs(v_destination[2] - var_b2c9720e09f44e38[2]);
  n_move_time = var_95800b6502e7d66b / 1400;
  var_8c735ff7ce792152 = n_move_time * 0.85;
  var_5b5e0a0a98fb702e = angleclamp(var_2b0c20cebe23ba0b.angles[1]);
  var_726007568e783dfa = angleclamp(s_destination.angles[1]);
  var_d952b3943da97ae5 = 180 - abs(abs(var_726007568e783dfa - var_5b5e0a0a98fb702e) - 180);
  var_4700e2ba65fbe042 = mod(var_59d2cbb102282176[1] - var_9b0535a434f74a2c[1] + 180, 360) - 180;

  if(var_4700e2ba65fbe042 <= 0) {
    var_d952b3943da97ae5 *= -1;
  }

  var_2b0c20cebe23ba0b moveTo(v_destination, n_move_time);
  var_2b0c20cebe23ba0b rotateby((0, var_d952b3943da97ae5, 0), var_8c735ff7ce792152 + 0.5);
  var_919ccbfcfa4b4c4e = n_move_time - var_8c735ff7ce792152 + 0.125;
  s_landing = player zm_fasttravel::function_2723774980bb17c4(s_destination);
  var_2b0c20cebe23ba0b utility::delaycall(var_8c735ff7ce792152, &rotateto, s_landing.angles, var_919ccbfcfa4b4c4e, var_919ccbfcfa4b4c4e - 0.1);
  wait n_move_time;
  var_2b0c20cebe23ba0b moveTo(s_landing.origin, 0.5, 0.49, 0.01);
  var_f5ebaff9b20f26ea setscriptablepartstate("audio", "finish_lift");
  player val::reset("fasttravel", "weapon");
  player playershow();
  wait 0.5;
  player stoprumble("damage_heavy");
  waitframe();
  player playRumbleOnEntity("damage_heavy");
  player setscriptablepartstate("aether_shroud_fx", "super_fx_deactivate", 0);
  killfxontag(level._effect["aether_orb"], player, "j_spine4");
  killfxontag(level._effect["aether_orb_cam"], player, "tag_eye");
  var_f5ebaff9b20f26ea setscriptablepartstate("audio", "complete");
  playFX(level._effect["aether_orb_despawn"], player gettagorigin("j_spine4"), anglesToForward(var_2b0c20cebe23ba0b.angles));
  var_f5ebaff9b20f26ea freescriptable();
  var_2b0c20cebe23ba0b delete();
  playfxontagforclients(level._effect["scrnfx_aether_elevator_use"], player, "tag_origin", player);
  params = {
    #delay: 1, #player: player
  };
  callback::callback("callback_play_ae_vo", params);
  player thread function_ba4ce85983a03719(0.5);
  player zm_fasttravel::function_4f89a22055949335(0);
  player zm_fasttravel::function_12b11b69ea8587b8(0);
  player val::reset("aether_elevator_tp", "allow_toggle_third_person");
  player.var_d1c4c78b9fb7d153 = 0;
  player thread function_502febb2303a3d2f(2);
  player utility::ent_flag_clear("fasttravel_start");
}

function private function_502febb2303a3d2f(n_delay) {
  self endon(#"death_or_disconnect");
  self.var_c51fe993f3dc78d9 = 1;
  wait n_delay;
  self.var_c51fe993f3dc78d9 = undefined;
}

function private function_ba4ce85983a03719(n_dur) {
  self endon(#"death");
  vision_utility::function_89d3efe42060754c("zm_t10_garnet_vfx_cam_church", level.framedurationseconds);
  wait n_dur;
  vision_utility::function_6cb9d8e0202ee81("zm_t10_garnet_vfx_cam_church");
}