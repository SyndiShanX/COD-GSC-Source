/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3ad325bda1b20084.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace namespace_ec18c5e41de12957;

function private autoexec __init__system__() {
  system::register(#"hash_7656991fd3b05654", undefined, &function_f63e82d8d268d98c, &function_8b28390583b77ba9);
}

function function_f63e82d8d268d98c() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  callback::add("zm_perk_obtained", &function_288f120db5b6defb);
  callback::add("zm_perk_lost", &function_9e09844df6bf44c7);
  callback::add("on_m_mod_punch", &on_m_mod_punch);
  callback::add(#"on_ai_killed", &function_130d94f631c12aa6);
  callback::add(#"player_weapon_change", &function_37e477f7860343b4);
  level.m_mod_backdepal_check_throttle = throttle::throttle_initialize("m_mod_backdepal_check_throttle", 1, level.framedurationseconds);
  var_89416b56bf7116f = utility::function_d0cb6b33aff40a94(#"necrofluid_gauntlet");
  level.var_37cff8154b47b497 = [1: "sat_ww_hornet_zm", 0: var_89416b56bf7116f];
}

function function_37e477f7860343b4(params) {
  var_37b7231b77171a34 = 0;

  foreach(weapon_name in level.var_37cff8154b47b497) {
    if(params.weapon.basename == weapon_name) {
      var_37b7231b77171a34 = 1;
      break;
    }
  }

  if(!var_37b7231b77171a34 && function_dc2626f05ee229f9(params.weapon)) {
    var_37b7231b77171a34 = 1;
  }

  if(var_37b7231b77171a34) {
    if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_panic_knife")) {
      if(self hasperk("specialty_melee_without_swap")) {
        perk::removeperk("specialty_melee_without_swap");
      }
    }
  } else if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_panic_knife")) {
    if(!self hasperk("specialty_melee_without_swap")) {
      perk::giveperk("specialty_melee_without_swap");
    }
  }

  self.last_weapon = params.lastweapon;
}

function function_dc2626f05ee229f9(weapon) {
  return weapon.basename == "sat_ar_falcon_mp" && weapon hasattachmenthash(%"sat_bar_spear_ar_falcon") || weapon.basename == "sat_sm_serval_mp" && weapon hasattachmenthash(%"sat_bar_spike_sm_serval");
}

function function_8b28390583b77ba9() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }
}

function function_73390820bc67afd8(augmentname) {
  var_a2ab908534c8859c = #"zombie";
  funcname = #"hash_3930894d8d2f0ee6";

  if(utility::issharedfuncdefined(var_a2ab908534c8859c, funcname)) {
    return utility::callsharedfunc(var_a2ab908534c8859c, funcname, "specialty_m_mod", augmentname);
  }

  return 0;
}

function private function_ee0f96950424c5e4(sparams) {
  assert(isPlayer(sparams.eattacker));
  assert(sparams.eattacker function_73390820bc67afd8(#"m_mod_vampirism"));

  if(sparams.smeansofdeath == "MOD_MELEE") {
    var_8c264c27a289206 = sparams.idflags == 1;

    if(!var_8c264c27a289206) {
      sparams.eattacker function_a751792209728af9();
    }
  }

  return sparams.idamage;
}

function private function_1249da73c8d839bd(sparams) {
  if(!isPlayer(sparams.eattacker) || !sparams.eattacker function_73390820bc67afd8(#"m_mod_backpedal")) {
    return sparams.idamage;
  }

  if(sparams.smeansofdeath == "MOD_MELEE") {
    sparams.eattacker thread m_mod_backpedal_speed_up();
  }

  return sparams.idamage;
}

function private function_a8d693f6f022aafb(sparams) {
  assert(isPlayer(sparams.eattacker));
  assert(sparams.eattacker function_73390820bc67afd8(#"hash_eec1bbf388eb13fd"));
  damage = sparams.idamage ?? 0;

  if(sparams.objweapon === sparams.eattacker.var_cc1262e66dbb1c79 && self.aicategory == "normal") {
    damage = self.maxhealth;
  }

  return damage;
}

function on_m_mod_punch(sparams) {
  if(!isDefined(level.var_c97c7a39a88c295a)) {
    level.var_c97c7a39a88c295a = throttle::throttle_initialize("m_mod_punch_aoe", 1, level.framedurationseconds);
  }
}

function function_130d94f631c12aa6(sparams) {
  if(isPlayer(sparams.eattacker)) {
    player = sparams.eattacker;

    if(sparams.smeansofdeath === "MOD_MELEE") {
      if(player utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_hidden_impact")) {
        currentweapon = player getcurrentweapon();

        if(currentweapon.ismelee || currentweapon == player.var_cc1262e66dbb1c79) {
          if(isDefined(player.last_weapon) && player hasweapon(player.last_weapon)) {
            player function_656f60f8b36ee206(player.last_weapon);
          } else {
            player function_656f60f8b36ee206(currentweapon);
          }
        } else {
          player function_656f60f8b36ee206(currentweapon);
        }
      }

      if(player utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_overwhelming_force")) {
        if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
          player utility::callsharedfunc(#"medal", #"track_rapid_kill", "m_mod_augment_o");
        }
      }

      if(player zombie_perks::has_perk("specialty_m_mod")) {
        if(self.aicategory == "special" || self.aicategory == "elite" || self.aicategory == "hvt") {
          player playsoundtoplayer("evt_m_mod_augment_bell", player);
        }
      }
    }
  }
}

function function_db9bff24cf45b955(postfxbundlename) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_64cc3f937cac4c95");

  while(true) {
    currentweapon = self getcurrentweapon();

    if(self ismeleeing() && currentweapon === self.var_cc1262e66dbb1c79) {
      if(!self.var_5e772a319f7bd0c0) {
        pbgpostfxbundlestart(self, postfxbundlename);
        self.var_5e772a319f7bd0c0 = 1;
      }
    } else if(self.var_5e772a319f7bd0c0) {
      self.var_5e772a319f7bd0c0 = undefined;
      pbgpostfxbundleend(self, postfxbundlename);
    }

    waitframe();
  }
}

function function_288f120db5b6defb(sparams) {
  if(sparams.var_ffc1674def575bfa == "specialty_m_mod") {
    if(function_1041fb1a5bdc72f1(#"hash_eec1bbf388eb13fd")) {
      postfxbundlename = level.zombie_augments[#"hash_eec1bbf388eb13fd"].var_b71ce5b94d3be9e4;
      thread function_db9bff24cf45b955(postfxbundlename);
    }

    if(function_1041fb1a5bdc72f1(#"m_mod_faster_melee")) {
      perk::giveperk("specialty_fastermelee");
    }

    var_b4c39bb72da6f7c7 = #"m_mod_vampirism";
    var_502c1ea831ff9152 = #"m_mod_backpedal";
    var_bcd8ae92213f45d0 = #"hash_eec1bbf388eb13fd";
    var_d79fe1637c2c4cc6 = function_73390820bc67afd8(var_b4c39bb72da6f7c7);
    var_a50db56b751d4541 = function_73390820bc67afd8(var_502c1ea831ff9152);
    var_10e9592603df8db5 = function_73390820bc67afd8(var_bcd8ae92213f45d0);

    if(var_d79fe1637c2c4cc6) {
      zombie_utils::function_dfae6a5bd222c586(&function_ee0f96950424c5e4);
    }

    if(var_a50db56b751d4541) {
      zombie_utils::function_dfae6a5bd222c586(&function_1249da73c8d839bd);
    }

    if(var_10e9592603df8db5) {
      zombie_utils::function_dfae6a5bd222c586(&function_a8d693f6f022aafb);
    }
  }
}

function function_9e09844df6bf44c7(sparams) {
  if(sparams.var_ffc1674def575bfa == "specialty_m_mod") {
    self notify(#"hash_64cc3f937cac4c95");

    if(self.var_5e772a319f7bd0c0) {
      postfxbundlename = level.zombie_augments[#"hash_eec1bbf388eb13fd"].var_b71ce5b94d3be9e4;
      pbgpostfxbundleend(self, postfxbundlename);
      self.var_5e772a319f7bd0c0 = undefined;
    }

    if(function_1041fb1a5bdc72f1(#"m_mod_faster_melee")) {
      perk::removeperk("specialty_fastermelee");
    }

    zombie_utils::function_10c0c35c21e3ed9d(&function_ee0f96950424c5e4);
    zombie_utils::function_10c0c35c21e3ed9d(&function_1249da73c8d839bd);
    zombie_utils::function_10c0c35c21e3ed9d(&function_a8d693f6f022aafb);
  }
}

function function_1041fb1a5bdc72f1(augmentname) {
  return utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", augmentname);
}

function private function_a751792209728af9() {
  if(utility::ent_flag("disable_player_heal_items")) {
    return;
  }

  var_7306b73201c61041 = level.zombie_augments[#"m_mod_vampirism"].var_fe5ffdb3ae1b8b69 ?? 10;
  new_health = self.health + var_7306b73201c61041;
  self.health = int(clamp(float(new_health), 0, float(self.maxhealth)));
}

function private m_mod_backpedal_speed_up() {
  self notify(#"hash_172310b6360c985c");
  self endon(#"hash_172310b6360c985c");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  start_time = gettime();
  var_bf5bf1fc88fa4cc8 = level.zombie_augments[#"m_mod_backpedal"].var_5b5a21532e206156 ?? 1;
  var_a8cf68b3dc8b21a1 = level.zombie_augments[#"m_mod_backpedal"].var_2b6550f2d44d6f2f ?? 1;

  while(true) {
    if(utility::function_6f5d2e1f1ff70482(gettime() - start_time) >= var_a8cf68b3dc8b21a1) {
      break;
    }

    movement = self getnormalizedmovement();

    if(movement[0] < 0) {
      iprintlnbold("<dev string:x24>");

      if(!function_38a96272ca6a7e9b("m_mod_backpedal_speed_up")) {
        weapons::function_4512b7715789e4cf("m_mod_backpedal_speed_up", var_bf5bf1fc88fa4cc8);

        if(!common::function_8ff835bf23198a0("m_mod_backpedal_speed_up")) {
          common::function_6f182a842ea5e2f1("m_mod_backpedal_speed_up", var_bf5bf1fc88fa4cc8);
        }

        weapons::updatemovespeedscale();
      }
    } else if(function_38a96272ca6a7e9b("m_mod_backpedal_speed_up")) {
      weapons::function_986fc44dada307f4("m_mod_backpedal_speed_up");

      if(common::function_8ff835bf23198a0("m_mod_backpedal_speed_up")) {
        common::function_d85a92c557ea5a52("m_mod_backpedal_speed_up");
      }

      weapons::updatemovespeedscale();
    }

    throttle::throttle_wait_in_queue(level.m_mod_backdepal_check_throttle, self);
  }

  if(function_38a96272ca6a7e9b("m_mod_backpedal_speed_up")) {
    weapons::function_986fc44dada307f4("m_mod_backpedal_speed_up");

    if(common::function_8ff835bf23198a0("m_mod_backpedal_speed_up")) {
      common::function_d85a92c557ea5a52("m_mod_backpedal_speed_up");
    }

    weapons::updatemovespeedscale();
  }
}

function function_38a96272ca6a7e9b(str_id) {
  if(!isDefined(self.var_e5996377e9a13e32)) {
    return false;
  }

  return isDefined(self.var_e5996377e9a13e32[str_id]);
}

function private function_656f60f8b36ee206(weapon) {
  if(weapon.ismelee || weapon::iskillstreakweapon(weapon)) {
    return;
  }

  var_ff658c90f301209a = level.zombie_augments[#"m_mod_hidden_impact"].var_5595db4beeba2428 ?? 0.1;
  var_b11feea92c35d08e = weaponclipsize(weapon);
  var_e682469cfc660b81 = int(var_ff658c90f301209a * var_b11feea92c35d08e);

  if(weapon.isdualwield) {
    var_2ff8bc69e51dd380 = self getweaponammoclip(weapon, "left");
    var_ebf003e5260e315 = self getweaponammoclip(weapon, "right");

    if(var_e682469cfc660b81 <= 0) {
      var_e682469cfc660b81 = 1;
    }

    var_8827394d7702b374 = 0;

    if(var_2ff8bc69e51dd380 < var_b11feea92c35d08e) {
      var_ac63e3ae2739754f = var_2ff8bc69e51dd380 + var_e682469cfc660b81;
      var_ac63e3ae2739754f = int(clamp(var_ac63e3ae2739754f, var_2ff8bc69e51dd380, var_b11feea92c35d08e));
      self setweaponammoclip(weapon, var_ac63e3ae2739754f, "left");
    }

    if(var_ebf003e5260e315 < var_b11feea92c35d08e) {
      var_43952bae6d47e8c0 = var_ebf003e5260e315 + var_e682469cfc660b81;
      var_43952bae6d47e8c0 = int(clamp(var_43952bae6d47e8c0, var_ebf003e5260e315, var_b11feea92c35d08e));
      self setweaponammoclip(weapon, var_43952bae6d47e8c0, "right");
    }

    if(var_8827394d7702b374) {
      self playlocalsound(#"hash_d58572e6d21da758");
    }

    return;
  }

  var_dc9208c79009908 = self getweaponammoclip(weapon);

  if(var_e682469cfc660b81 <= 0) {
    var_e682469cfc660b81 = 1;
  }

  if(var_dc9208c79009908 < var_b11feea92c35d08e) {
    var_48a8f7224c85ab09 = var_dc9208c79009908 + var_e682469cfc660b81;
    var_48a8f7224c85ab09 = int(clamp(var_48a8f7224c85ab09, var_dc9208c79009908, var_b11feea92c35d08e));
    self setweaponammoclip(weapon, var_48a8f7224c85ab09);
    self playlocalsound(#"hash_d58572e6d21da758");
  }
}