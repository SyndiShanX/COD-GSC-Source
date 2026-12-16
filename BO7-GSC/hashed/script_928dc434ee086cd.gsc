/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_928dc434ee086cd.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\currency.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;

#namespace namespace_9d293be0a697ec76;

function private autoexec __init__system__() {
  system::register("specialty_d_mod", undefined, &__init__, undefined);
}

function autoexec preinit() {
  level callback::add(#"register_perk", &function_11681b7dc353705e);
}

function __init__() {
  level thread function_e62b441f0b9bca75();
}

function function_11681b7dc353705e(params) {
  bundle = level.perkbundles["specialty_d_mod"];

  if(!bundle) {
    return;
  }

  if(isfunction(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_d_mod", &function_9660c879e02b41dc, &function_6ff25ae5e2efe0d6);
  }
}

function function_e62b441f0b9bca75() {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_init("specialty_d_mod" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_d_mod");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_d_mod");
  var_7c0c0569bf2695fb = var_fcb7626c79b3c98f ?? 2000;
  level thread zombie_perks::function_a01321e09bcca843("specialty_d_mod", str_currency, var_7c0c0569bf2695fb, &function_9660c879e02b41dc, &function_6ff25ae5e2efe0d6, 1);
  level utility::flag_set("specialty_d_mod" + "init_complete");
  scriptable::scriptable_addnotifycallback("d_mod_shot", &function_df14e396cb4103e3);
}

function function_9660c879e02b41dc() {
  utility::ent_flag_set("perk_d_mod_active");
  zombie_perks::function_5d65c3d58cc084ec("specialty_d_mod");
}

function function_6ff25ae5e2efe0d6(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  utility::ent_flag_clear("perk_d_mod_active");
  zombie_perks::function_25539251d02082("specialty_d_mod");
}

function function_b606df5a456e349e() {
  return utility::ent_flag("perk_d_mod_active");
}

function function_df14e396cb4103e3(eattacker, note, param, var_64ffacba090c91be) {
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

  if(!isDefined(level.d_mod_machine_shoot_throttle)) {
    level.d_mod_machine_shoot_throttle = throttle::throttle_initialize("d_mod_machine_shoot_throttle", 1, level.framedurationseconds);
  }

  var_da240dd623954f38 = getaiarrayinradius(eattacker.origin, 256);
  var_a134472124fa2713 = spawnStruct();
  var_7b4244895f612c91 = vectorNormalize(anglesToForward(eattacker.angles));

  foreach(zombie in var_da240dd623954f38) {
    if(zombie_base_health >= zombie.health) {
      zombie namespace_9d8e359c3b1041e5::function_fd2dd8546ecc345e();
    }

    var_ee6433c31961982d = vectorNormalize((zombie.origin[0], zombie.origin[1], 0) - (eattacker.origin[0], eattacker.origin[1], 0));
    dot = vectordot(var_7b4244895f612c91, var_ee6433c31961982d);

    if(dot > 0.5) {
      zombie dodamage(zombie_base_health, self.origin, eattacker, eattacker, "MOD_RIFLE_BULLET", "<explicitweaponnone>", "none", undefined, 1073807360);
    }

    throttle::throttle_wait_in_queue(level.d_mod_machine_shoot_throttle, var_a134472124fa2713);
  }
}