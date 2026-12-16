/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\perks\zombie\perk_y_mod.gsc
*********************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vehicle_attack.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\currency.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\equipment;

#namespace namespace_ca83577203a8205d;

function private autoexec __init__system__() {
  system::register("specialty_y_mod", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_f5d6427ae533dcfc();
}

function function_f5d6427ae533dcfc() {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_init("specialty_y_mod" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_y_mod");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_y_mod");
  var_7c0c0569bf2695fb = var_fcb7626c79b3c98f ?? 2000;
  level thread zombie_perks::function_a01321e09bcca843("specialty_y_mod", str_currency, var_7c0c0569bf2695fb, &function_e23a7b88ddfddfe5, &function_8ab469d19ea882d7, 1);
  callback::add(#"player_damaged", &function_8cf9dfbde1074c55);
  callback::add(#"grenade_fire", &function_a958ede42012db3c);
  utility::registersharedfunc(#"zombie", #"hash_c9b2cf177257916b", &function_ead7ea558e43455e);
  scriptable::scriptable_addnotifycallback("y_mod_shot", &function_dcbcf17b7d587b30);
  level utility::flag_set("specialty_y_mod" + "init_complete");
  level._effect["y_mod_proc"] = loadfxasset("vfx_sat_gameplay_zm_y_mod_explo");
}

function function_e23a7b88ddfddfe5() {
  zombie_perks::function_5d65c3d58cc084ec("specialty_y_mod");
  bundle = level.perkbundles["specialty_y_mod"];
  self.var_2c3dba6bb298556 = bundle.var_2c3dba6bb298556;
  self.var_8704cc35a218223e = bundle.var_8704cc35a218223e;
  self.var_b81774ac446ce81c = bundle.var_b81774ac446ce81c;
  self.var_a95ef1bcd0dee7c7 = bundle.var_a95ef1bcd0dee7c7;
  self.var_8970e031954e80db = bundle.var_8970e031954e80db;
  self.var_3082ee7c33419e7 = bundle.var_3082ee7c33419e7;
  self.var_af2b43ed0e80e403 = bundle.var_af2b43ed0e80e403;
}

function function_8ab469d19ea882d7(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  zombie_perks::function_25539251d02082("specialty_y_mod");
  self.var_2c3dba6bb298556 = undefined;
  self.var_8704cc35a218223e = undefined;
  self.var_b81774ac446ce81c = undefined;
  self.var_a95ef1bcd0dee7c7 = undefined;
  self.var_8970e031954e80db = undefined;
  self.var_3082ee7c33419e7 = undefined;
  self.var_af2b43ed0e80e403 = undefined;
  self.var_aac6a355ba29b499 = undefined;
}

function function_2a57219bf798191f(var_f71a840c150b4709, var_4ea6656ece1b9eaf) {
  if(self.var_e39ecdb6e8092826) {
    return;
  }

  if(isDefined(var_f71a840c150b4709) && isDefined(var_4ea6656ece1b9eaf)) {
    var_4ea6656ece1b9eaf -= 1;

    if(var_4ea6656ece1b9eaf < 0) {
      var_4ea6656ece1b9eaf = 0;
    }

    equipment_mp::setequipmentammo(var_f71a840c150b4709, var_4ea6656ece1b9eaf);

    if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_free_throw")) {
      percentchance = level.zombie_augments[#"z_mod_free_throw"].var_bdac387423954252 ?? 0.25;
      percentchance *= 100;

      if(utility::percent_chance(percentchance)) {
        equipment_mp::incrementequipmentammo(var_f71a840c150b4709);
      }
    }
  }
}

function function_a958ede42012db3c(sparams) {
  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_y_mod", #"hash_e4d96d8d913d6331")) {
    thread function_d8955a322addaa20(sparams);
  }
}

function function_bfc1a39aaa968e04(equipment_ref) {
  if(!isDefined(equipment_ref) || equipment_ref == "" || equipment_ref == "none") {
    return false;
  }

  is_lethal = equipment_mp::isequipmentlethal(equipment_ref);

  if(is_lethal) {
    if(equipment_ref == "equip_combataxe" || equipment_ref == "equip_mini_sentry" || equipment_ref == "equip_molotov") {
      return false;
    } else {
      return true;
    }
  } else if(equipment_ref == "equip_monkey_bomb") {
    return true;
  }

  return false;
}

function function_d8955a322addaa20(sparams) {
  self endon(#"death_or_disconnect");
  var_40c3d80be615fd2c = function_bfc1a39aaa968e04(sparams.grenade.equipmentref);

  if(var_40c3d80be615fd2c) {
    var_b3b85efe7043767a = sparams.grenade.origin;

    if(sparams.grenade.equipmentref == "equip_c4") {
      sparams.grenade waittill(#"pre_detonate");
      var_b3b85efe7043767a = sparams.grenade.origin;
    } else {
      sparams.grenade waittill(#"explode", origin);
      var_b3b85efe7043767a = origin;
    }

    wait 0.25;

    if(isPlayer(self) && isalive(self) && utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_y_mod", #"hash_e4d96d8d913d6331")) {
      thread function_bc2f9e6df47d0692(1, var_b3b85efe7043767a);
    }
  }
}

function function_8cf9dfbde1074c55(sparams) {
  var_888364eb6510ab1b = isDefined(sparams.eattacker) && sparams.eattacker != self && (issentient(sparams.eattacker) || isagent(sparams.eattacker) || isPlayer(sparams.eattacker));
  var_1fbd78cb601edd0f = sparams.smeansofdeath == "MOD_MELEE";

  if(isPlayer(self) && isalive(self) && var_888364eb6510ab1b && zombie_perks::has_perk("specialty_y_mod") && var_1fbd78cb601edd0f) {
    var_2686e2c925a0a3 = self.var_2c3dba6bb298556 ?? 0.5;
    var_1b427daee5caa57c = self.maxhealth * var_2686e2c925a0a3;

    if(self.health <= var_1b427daee5caa57c) {
      var_f71a840c150b4709 = equipment_mp::getcurrentequipment("primary");
      var_4ea6656ece1b9eaf = equipment_mp::getequipmentammo(var_f71a840c150b4709) ?? 0;

      if(!isDefined(self.var_aac6a355ba29b499) && var_4ea6656ece1b9eaf >= 1) {
        self canceloffhands();
        function_2a57219bf798191f(var_f71a840c150b4709, var_4ea6656ece1b9eaf);
        thread function_bc2f9e6df47d0692();
        return;
      }

      var_a9ca4cb1063906a6 = self.var_aac6a355ba29b499 ?? gettime();
      cooldown_time = self.var_af2b43ed0e80e403 * 1000;
      var_470d2c54a3a13111 = 0;

      if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_y_mod", #"hash_bb2fae4f9b121e13")) {
        var_470d2c54a3a13111 = level.zombie_augments[#"hash_bb2fae4f9b121e13"].var_fbc7d2a7afe49740 ?? 5;
        var_470d2c54a3a13111 *= 1000;
        cooldown_time -= var_470d2c54a3a13111;
        cooldown_time = clamp(cooldown_time, 1, self.var_af2b43ed0e80e403 * 1000);
      }

      if(gettime() - var_a9ca4cb1063906a6 >= cooldown_time && var_4ea6656ece1b9eaf >= 1) {
        function_2a57219bf798191f(var_f71a840c150b4709, var_4ea6656ece1b9eaf);
        thread function_bc2f9e6df47d0692();
      }
    }
  }
}

function function_ead7ea558e43455e() {
  if(self.var_b564eceeb50012af || self.var_7653110396b4298f) {
    return true;
  }

  return false;
}

function function_61c08bd1732a6a9d(player, var_46bacae84aeca1e5) {
  if(self.type == "zombie" && self.team != player.team && !zombie_utils::function_bf1464d09f4e4b40() && !status_effects::function_fa35fc2723e956eb("slow", "y_mod_cocoon")) {
    effect_slow::slow("y_mod_cocoon", 0.0001, var_46bacae84aeca1e5, player, &function_357289756bf7ffb5);

    if(namespace_b76ff2659823e89d::is_crawling()) {
      utility::function_32b24db3127bff40("y_mod", "cocoon_on_crawler");
    } else {
      utility::function_32b24db3127bff40("y_mod", "cocoon_on");
    }

    if(namespace_20f61628c2a5aebc::function_80e29e81af8dfa24()) {
      namespace_20f61628c2a5aebc::function_b6b04d95c27e889b(0);
      namespace_20f61628c2a5aebc::function_22391ae9d7a28a94(1);
    } else {
      val::set("y_mod_cocoon", "ignoreall", 1);
    }

    self.var_b564eceeb50012af = 1;
    self.var_99ae508ac039ff18 = 1;
  }
}

function function_56c6dff04506a52e(player, var_3a8611c5875e8704, var_13552415056c9dda) {
  if(self.type == "zombie" && self.team != player.team && !zombie_utils::function_bf1464d09f4e4b40() && !status_effects::function_fa35fc2723e956eb("slow", "y_mod_cocoon")) {
    effect_slow::slow("y_mod_web", var_13552415056c9dda, var_3a8611c5875e8704, player, &function_3eb7d5dbc29131f0);
    utility::function_32b24db3127bff40("y_mod", "web_on");
    self.var_7653110396b4298f = 1;
  }
}

function function_bc2f9e6df47d0692(var_f20bc8da9ed5d6a7 = 0, var_254dabfbc6cc758d, var_69fd3f047db51992 = 0) {
  callback::callback("y_mod_proc");
  var_11131651347cd1f5 = self.origin;
  fx_origin = self gettagorigin("j_spine4");

  if(var_254dabfbc6cc758d) {
    fx_origin = var_254dabfbc6cc758d;
    var_11131651347cd1f5 = var_254dabfbc6cc758d;
  }

  if(!var_69fd3f047db51992) {
    playFX(utility::getfx("y_mod_proc"), fx_origin);
    self playsoundonmovingent(#"hash_55f674931a380207");
  }

  if(!var_f20bc8da9ed5d6a7) {
    self.var_aac6a355ba29b499 = gettime();
  }

  var_b29294b28c9ce489 = 0;

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_y_mod", #"hash_b61cae07ff0b8ec6")) {
    var_b29294b28c9ce489 = level.zombie_augments[#"hash_b61cae07ff0b8ec6"].var_98f09be19178dd0f ?? 0.75;
  }

  var_2e947f91a2401d7 = 0;

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_y_mod", #"hash_18a7813e613476d")) {
    var_2e947f91a2401d7 = level.zombie_augments[#"hash_18a7813e613476d"].var_3ed0fcaca236592e ?? 0.5;
  }

  var_f705d81f91cd669 = self.var_8970e031954e80db ?? 50;
  var_59340984395d6e23 = var_f705d81f91cd669 * var_b29294b28c9ce489;
  var_f705d81f91cd669 += var_59340984395d6e23;
  var_46bacae84aeca1e5 = self.var_3082ee7c33419e7 ?? 10;
  var_46bacae84aeca1e5 += var_46bacae84aeca1e5 * var_2e947f91a2401d7;
  var_b3ce87827cfa8267 = getaiarrayinradius(var_11131651347cd1f5, var_f705d81f91cd669);

  foreach(zombie in var_b3ce87827cfa8267) {
    if(!isalive(zombie) || zombie.health <= 0) {
      continue;
    }

    if(zombie getaiblackboarddynamic("in_grab_attack")) {
      continue;
    }

    var_92132e0dfea650e3 = zombie.aicategory == "normal";

    if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_y_mod", #"hash_36b4c021f21444c4")) {
      var_92132e0dfea650e3 = zombie.aicategory == "normal" || zombie.aicategory == "special";
    }

    if(var_92132e0dfea650e3) {
      zombie function_61c08bd1732a6a9d(self, var_46bacae84aeca1e5);
    }
  }

  var_5351937d28c38732 = self.var_b81774ac446ce81c ?? 164;
  var_59340984395d6e23 = var_5351937d28c38732 * var_b29294b28c9ce489;
  var_5351937d28c38732 += var_59340984395d6e23;
  var_3a8611c5875e8704 = self.var_a95ef1bcd0dee7c7 ?? 1;
  var_3a8611c5875e8704 += var_3a8611c5875e8704 * var_2e947f91a2401d7;
  var_13552415056c9dda = self.var_8704cc35a218223e ?? 0.5;
  var_a0e1b94d41fc0924 = getaiarrayinradius(var_11131651347cd1f5, var_5351937d28c38732);

  foreach(zombie in var_a0e1b94d41fc0924) {
    if(!isalive(zombie) || zombie.health <= 0) {
      continue;
    }

    if(zombie getaiblackboarddynamic("in_grab_attack")) {
      continue;
    }

    var_d1cd12466649b5e7 = zombie.aicategory == "normal" || zombie.aicategory == "special";
    var_92132e0dfea650e3 = 0;

    if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_y_mod", #"hash_36b4c021f21444c4")) {
      var_92132e0dfea650e3 = zombie.aicategory == "normal" || zombie.aicategory == "special";
      var_d1cd12466649b5e7 = zombie.aicategory == "normal" || zombie.aicategory == "special" || zombie.aicategory == "elite";
    }

    if(var_92132e0dfea650e3) {
      zombie function_61c08bd1732a6a9d(self, var_46bacae84aeca1e5);
    }

    if(var_d1cd12466649b5e7) {
      zombie function_56c6dff04506a52e(self, var_3a8611c5875e8704, var_13552415056c9dda);
    }
  }
}

function function_357289756bf7ffb5(...) {
  utility::function_32b24db3127bff40("y_mod", "breakout");
  self.var_99ae508ac039ff18 = 0;
  self.var_b564eceeb50012af = undefined;

  if(namespace_20f61628c2a5aebc::function_80e29e81af8dfa24()) {
    namespace_20f61628c2a5aebc::function_b6b04d95c27e889b(1);
    namespace_20f61628c2a5aebc::function_22391ae9d7a28a94(0);
    return;
  }

  val::reset("y_mod_cocoon", "ignoreall");
}

function function_3eb7d5dbc29131f0(...) {
  utility::function_32b24db3127bff40("y_mod", "off");
  self.var_7653110396b4298f = undefined;
}

function function_dcbcf17b7d587b30(eattacker, note, param, var_64ffacba090c91be) {
  closest_player = getclosestplayer(eattacker.origin);

  if(isPlayer(closest_player)) {
    closest_player function_bc2f9e6df47d0692(0, closest_player.origin, 1);
  }
}

function getclosestplayer(origin) {
  if(!isDefined(level.players)) {
    return level.player;
  } else if(level.players.size == 0) {
    return;
  }

  return sortbydistance(level.players, origin)[0];
}