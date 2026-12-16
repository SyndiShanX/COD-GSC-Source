/*************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_aetheric_energy.gsc
*************************************************************************************/

#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_summon.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_move.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_metabones.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;

#namespace namespace_899cc3c11244cf86;

function function_bb4e848c26927853() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_fb927249bfe03afa);
}

function function_1b71a5e6f3fa076b() {
  self.var_f4589db1c6743e1b = self.health - getdvarfloat(@ "hash_72997148725f4060", 4800);
  self.var_79c7447d5aa221fa = [];

  if(!isDefined(self.var_3fb70b08726a5da0)) {
    self.var_3fb70b08726a5da0 = [0.82, 0.39, 0.07];
  }

  if(!isDefined(self.var_1a69b6b0a7582d0c)) {
    self.var_1a69b6b0a7582d0c = [1, 0.75, 0.32];
  }

  self.var_3196011060b46013 = 1;
  self.var_ad5f87eec21ab881 = 0;
  self.var_2ce10a01582b08b0 = 0;

  thread function_8884cd5195725316();
}

function function_1421ccc41884851d(var_cdca89bc3ffd7e2c) {
  return var_cdca89bc3ffd7e2c.var_3196011060b46013;
}

function function_58fb92182c983551(var_cdca89bc3ffd7e2c, phase) {
  assert(phase >= 1 && phase <= 3);
  var_cdca89bc3ffd7e2c.var_3196011060b46013 = phase;
  var_cdca89bc3ffd7e2c.var_b565835a1ee91398 = 0;
  var_cdca89bc3ffd7e2c.var_db071f31fd6a254c = 0;
  var_cdca89bc3ffd7e2c notify(#"hermes_phase_start");
  level callback::callback("phase_heal_tessie");
  level callback::callback("spawn_boss_death_urchins", {
    #var_f7585bfe318bec1: 0
  });
  level callback::callback("spawn_boss_barnacles", {
    #var_f7585bfe318bec1: 0
  });
  var_cdca89bc3ffd7e2c callback::callback("new_hermes_phase", {
    #phase: phase
  });
  var_cdca89bc3ffd7e2c utility::ent_flag_set("hermes_new_phase_set_recently");
  var_cdca89bc3ffd7e2c thread utility::ent_flag_clear_delayed("hermes_new_phase_set_recently", 14);
  var_cdca89bc3ffd7e2c.var_2ce10a01582b08b0 = 0;
  var_28755b2381cf7597 = int(var_cdca89bc3ffd7e2c.var_1a69b6b0a7582d0c[phase - 1] * var_cdca89bc3ffd7e2c.maxhealth);

  if(var_cdca89bc3ffd7e2c.health > var_28755b2381cf7597) {
    var_cdca89bc3ffd7e2c.health = var_28755b2381cf7597 - 1;
  }

  var_d3764b234441f433 = int(var_cdca89bc3ffd7e2c.var_3fb70b08726a5da0[phase - 1] * var_cdca89bc3ffd7e2c.maxhealth);

  if(var_cdca89bc3ffd7e2c.health < var_d3764b234441f433) {
    var_cdca89bc3ffd7e2c.health = var_d3764b234441f433 + 1;
  }

  if(function_62764a1703413053()) {
    iprintlnbold("<dev string:x24>" + var_cdca89bc3ffd7e2c.var_3196011060b46013);
  }
}

function function_84e20c26b0bfba86(var_cdca89bc3ffd7e2c) {
  var_1e562e6847201882 = var_cdca89bc3ffd7e2c.var_3196011060b46013 - 1;
  assert(var_1e562e6847201882 >= 0 && var_1e562e6847201882 <= 2);
  threshold = var_cdca89bc3ffd7e2c.var_3fb70b08726a5da0[var_1e562e6847201882];
  return threshold * var_cdca89bc3ffd7e2c.maxhealth;
}

function function_98915705b8e6f7f5(var_cdca89bc3ffd7e2c) {
  return function_84e20c26b0bfba86(var_cdca89bc3ffd7e2c) + 0.03 * var_cdca89bc3ffd7e2c.maxhealth;
}

function function_8f74d1df92413c95(var_cdca89bc3ffd7e2c, damage) {
  assert(function_798e83d6bf762949(var_cdca89bc3ffd7e2c) || var_cdca89bc3ffd7e2c utility::ent_flag("<dev string:x37>"));
  var_cdca89bc3ffd7e2c.var_ad5f87eec21ab881 += damage;
  var_cdca89bc3ffd7e2c.var_79c7447d5aa221fa = function_5713d46873b29625(var_cdca89bc3ffd7e2c.var_79c7447d5aa221fa);

  if(function_4fd93d1d3fcae3e6(var_cdca89bc3ffd7e2c)) {
    var_cdca89bc3ffd7e2c.var_ad5f87eec21ab881 = 0;

    if(randomfloat(1) < getdvarfloat(@ "hash_3a7da2a34923370", 1)) {
      thread function_7b56caf601e2da24();
    }
  }
}

function function_4fd93d1d3fcae3e6(var_cdca89bc3ffd7e2c) {
  if(function_798e83d6bf762949(var_cdca89bc3ffd7e2c) || var_cdca89bc3ffd7e2c utility::ent_flag("hermes_gamera_spin_immune")) {
    if(var_cdca89bc3ffd7e2c.var_ad5f87eec21ab881 > getdvarfloat(@ "hash_72997148725f4060", 4800) && var_cdca89bc3ffd7e2c.var_79c7447d5aa221fa.size <= 0) {
      return true;
    }
  }

  return false;
}

function private function_fb927249bfe03afa(dmg_struct) {
  if(self.health / self.maxhealth < (self.var_1a69b6b0a7582d0c[self.var_3196011060b46013] ?? 0)) {
    function_58fb92182c983551(self, self.var_3196011060b46013 + 1);
  }

  if(arraycontains(["MOD_CRUSH", "MOD_MELEE_ALIEN"], dmg_struct.smeansofdeath) && dmg_struct.eattacker.var_b6a3f46ec4332fd8 && dmg_struct.idamage >= 100) {
    dmg_struct.eattacker notify(#"vehicle_collide_hermes");
  }
}

function function_798e83d6bf762949(var_cdca89bc3ffd7e2c) {
  phase = var_cdca89bc3ffd7e2c.var_3196011060b46013;
  var_35069c22d08b1f24 = var_cdca89bc3ffd7e2c.health / var_cdca89bc3ffd7e2c.maxhealth;
  var_4aa6aee2bc862485 = var_cdca89bc3ffd7e2c.var_3fb70b08726a5da0[phase - 1];
  var_4ac9b8e2bcac823b = var_cdca89bc3ffd7e2c.var_1a69b6b0a7582d0c[phase] ?? 0;

  if(var_35069c22d08b1f24 <= var_4aa6aee2bc862485 && var_35069c22d08b1f24 >= var_4ac9b8e2bcac823b) {
    return true;
  }

  return false;
}

function function_c11303ef88c3dd(var_cdca89bc3ffd7e2c) {
  phase = var_cdca89bc3ffd7e2c.var_3196011060b46013;
  var_35069c22d08b1f24 = var_cdca89bc3ffd7e2c.health / var_cdca89bc3ffd7e2c.maxhealth;
  var_4ac9b8e2bcac823b = var_cdca89bc3ffd7e2c.var_1a69b6b0a7582d0c[phase] ?? 0;
  return var_cdca89bc3ffd7e2c.maxhealth * var_4ac9b8e2bcac823b;
}

function private function_241c8d37369574e6(veh) {
  veh endon(#"death");
  var_65f8be6f30d4b3fa = 10;
  var_8b6b1e531818c4ff = veh vehicle_gettopspeedforward();
  var_433b39112f3e7d60 = int(var_8b6b1e531818c4ff + var_65f8be6f30d4b3fa);
  veh vehicle_settopspeedforward(var_433b39112f3e7d60);
  veh utility::function_adae3a467e19ce3("aetheric_energy_imbued");
  var_8b6b1e531818c4ff = veh vehicle_gettopspeedforward();
  veh vehicle_settopspeedforward(int(var_8b6b1e531818c4ff - var_65f8be6f30d4b3fa));
}

function private function_7b56caf601e2da24() {
  Energy = utility::spawn_model(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_32b49049ed833a64, self.origin);
  Energy endon(#"death");

  if(isDefined(Energy)) {
    self.var_79c7447d5aa221fa[self.var_79c7447d5aa221fa.size] = Energy;
    level callback::callback("hermes_aetheric_energy_spawned", {
      #var_e3b7316c4c6ad3f9: 0, #var_6c4133ecc3596450: Energy
    });
    point1 = self getcentroid();
    var_9c4f598d397698f8 = 50;
    target_pos = undefined;

    if(self.var_59318df1b0262376) {
      var_5d51aba2f200e7b3 = function_1e4eb55a53d11e6e(Energy.origin, 2000);

      if(!isDefined(var_5d51aba2f200e7b3)) {
        var_5d51aba2f200e7b3 = self;
      }

      var_2dccb89a9888ab5 = self.var_59318df1b0262376 + vectornormalize2(self.var_59318df1b0262376 - var_5d51aba2f200e7b3.origin) * 500;
      var_1a5716dc464c0bf5 = utility::getStructArray("boss_aetheric_loc", "script_noteworthy");

      if(isarray(var_1a5716dc464c0bf5)) {
        var_ed92d3edd3eded9 = function_b21056d585c710d(var_1a5716dc464c0bf5, var_2dccb89a9888ab5);
        target_pos = var_ed92d3edd3eded9.origin;
      } else {
        target_pos = var_2dccb89a9888ab5;
      }
    } else {
      var_863c862ef62492bd = self.angles;
      var_863c862ef62492bd += (0, randomintrange(-45, 45), 0) + (0, utility::array_random([-90, 90]), 0);
      random_dir = anglesToForward(var_863c862ef62492bd);
      target_pos = point1 - (0, 0, 100) + random_dir * 500;
    }

    target_pos = getgroundposition(target_pos, 10, 1000) - (0, 0, var_9c4f598d397698f8);
    assert(isDefined(target_pos));
    var_3292d7458c3fce28 = vectorNormalize(target_pos - point1);
    var_78c1cff37056d75d = length(target_pos - point1);
    point2 = point1 + (0, 0, 500) + var_3292d7458c3fce28 * var_78c1cff37056d75d * 0.33;
    var_c40c3bec6c505149 = point2 + (0, 0, -200) + var_3292d7458c3fce28 * var_78c1cff37056d75d * 0.33;
    time_s = getdvarfloat(@ "hash_137431233d88d8c5", 3);
    Energy utility::function_2159dd4196ff4b81([point1, point2, var_c40c3bec6c505149, target_pos], time_s, 0, 1, 0, 0.5, 0.5, 0);
    Energy.origin = target_pos + (0, 0, var_9c4f598d397698f8);
    Energy utility::function_32b24db3127bff40("target", "ground");
    Energy utility::function_32b24db3127bff40("objective", "on");
    var_1281c381733f5f67 = gettime() + getdvarfloat(@ "hash_9b4e93afe7be7fcb", 10000);
    var_2cddaad17a8fd5e9 = undefined;

    while(true) {
      if(gettime() > var_1281c381733f5f67) {
        Energy thread function_d3e828ccb0f4f35();
        return;
      }

      var_2cddaad17a8fd5e9 = function_1e4eb55a53d11e6e(Energy.origin, 200);

      if(isDefined(var_2cddaad17a8fd5e9) && !var_2cddaad17a8fd5e9 utility::ent_flag("aetheric_energy_imbued")) {
        break;
      }

      waitframe();
    }

    var_2cddaad17a8fd5e9 utility::ent_flag_set("aetheric_energy_imbued");
    level callback::callback("vo_boss_aetheric_energy_pickup");
    var_2cddaad17a8fd5e9 utility::function_32b24db3127bff40("aetheric_energy", "on");
    var_2cddaad17a8fd5e9 thread function_241c8d37369574e6(var_2cddaad17a8fd5e9);
    var_2cddaad17a8fd5e9 vehicle_damage::set_health(var_2cddaad17a8fd5e9.health + 0.05 * var_2cddaad17a8fd5e9.maxhealth);
    level callback::callback("vehicle_aetheric_energy_imbued", {
      #vehicle: var_2cddaad17a8fd5e9
    });
    occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(var_2cddaad17a8fd5e9, 0);

    foreach(occupant in occupants) {
      occupant.health = occupant.maxhealth;
      occupant damage_effects::onexitdeathsdoor(1);
    }

    Energy linkTo(var_2cddaad17a8fd5e9, "tag_canister_2", (0, 0, 0), (0, 0, 0));
    Energy utility::function_32b24db3127bff40("target", "off");
    msg = var_2cddaad17a8fd5e9 utility::waittill_notify_or_timeout_return("vehicle_collide_hermes", 15);

    if(msg == "timeout") {
      if(isDefined(var_2cddaad17a8fd5e9)) {
        var_2cddaad17a8fd5e9 utility::ent_flag_clear("aetheric_energy_imbued");
        var_2cddaad17a8fd5e9 utility::function_32b24db3127bff40("aetheric_energy", "transition_to_off");
      }

      Energy delete();
      self.var_2ce10a01582b08b0++;
      return;
    }

    Energy utility::function_32b24db3127bff40("target", "off");
    radiusdamage(var_2cddaad17a8fd5e9.origin, 200, 100, 100);
    var_ec34467129127d5e = 0;
    var_aae09de6d87df308 = zombie_utils::function_ea00cf9d531b61bd(var_2cddaad17a8fd5e9.origin, undefined, "zombie_hermes");

    if(isDefined(var_aae09de6d87df308) && distance(var_aae09de6d87df308.origin, var_2cddaad17a8fd5e9.origin) < 1000) {
      if(function_798e83d6bf762949(var_aae09de6d87df308) || var_aae09de6d87df308 utility::ent_flag("hermes_gamera_spin_immune")) {
        thread namespace_d1e0088068405af1::function_5308069777f513f1(var_aae09de6d87df308, 1);
      }

      function_ad07507926961aa9(var_aae09de6d87df308);
      var_ec34467129127d5e = 1;
      var_aae09de6d87df308 dodamage(var_aae09de6d87df308.maxhealth * 0.01, var_2cddaad17a8fd5e9.origin, var_2cddaad17a8fd5e9, var_2cddaad17a8fd5e9, "MOD_EXPLOSIVE", "<explicitweaponnone>", "torso_upper");
      level callback::callback("vo_boss_aetheric_energy_attack");
    }

    if(isDefined(var_2cddaad17a8fd5e9)) {
      var_2cddaad17a8fd5e9 utility::ent_flag_clear("aetheric_energy_imbued");
      var_2cddaad17a8fd5e9 utility::function_32b24db3127bff40("aetheric_energy", "off");
    }

    if(var_ec34467129127d5e) {
      foreach(var_e032bbc96af90e2d in self.var_79c7447d5aa221fa) {
        if(var_e032bbc96af90e2d) {
          var_e032bbc96af90e2d delete();
        }
      }
    }

    wait 3;
    Energy delete();
  }
}

function is_stunned(var_cdca89bc3ffd7e2c) {
  return (var_cdca89bc3ffd7e2c getaiblackboarddynamic("hermes_stunned") ?? 0) > 0;
}

function function_b28a26005b660b6b(var_cdca89bc3ffd7e2c) {
  return var_cdca89bc3ffd7e2c utility::ent_flag("hermes_stunned_recently");
}

function private function_ad07507926961aa9(var_cdca89bc3ffd7e2c) {
  var_cdca89bc3ffd7e2c function_786bb6aa1b76c7ee("hermes_stunned", 1);
  var_cdca89bc3ffd7e2c utility::ent_flag_set("hermes_stunned_recently");
  var_cdca89bc3ffd7e2c thread function_d4b93c6a0c5b8bc1(var_cdca89bc3ffd7e2c);
  namespace_1f09b8ce1a35ed60::function_5ae8f1abadd9aea6(var_cdca89bc3ffd7e2c, 1);
  var_cdca89bc3ffd7e2c notify(#"hash_ce9a5bbc5b4c6bd");
  var_cdca89bc3ffd7e2c callback::callback("on_hermes_stunned");
  var_cdca89bc3ffd7e2c thread function_8358515db98dbaf3(var_cdca89bc3ffd7e2c);
}

function private function_d4b93c6a0c5b8bc1(var_cdca89bc3ffd7e2c) {
  wait 2;

  if(!isalive(var_cdca89bc3ffd7e2c) || !is_stunned(var_cdca89bc3ffd7e2c)) {
    return;
  }

  var_cdca89bc3ffd7e2c utility::ent_flag_clear("hermes_stunned_recently");
  var_cdca89bc3ffd7e2c utility::function_32b24db3127bff40("belly", "exposed");
  var_cdca89bc3ffd7e2c metabone::function_169ab69956ed127("belly", 1);
}

function private function_8358515db98dbaf3(var_cdca89bc3ffd7e2c) {
  var_cdca89bc3ffd7e2c endon(#"death");
  var_5b4eff275b24247d = var_cdca89bc3ffd7e2c utility::waittill_any_in_array_or_timeout_no_endon_death(["hermes_phase_start", "fake_death"], getdvarfloat(@ "hash_66e92c75581e24f4", 10));
  var_fec65cf8721f810b = var_5b4eff275b24247d == "fake_death";

  if(var_5b4eff275b24247d == "timeout") {
    var_cdca89bc3ffd7e2c utility::function_32b24db3127bff40("belly", "off");
    var_cdca89bc3ffd7e2c function_695b8e1b655c2796("stun_outro", "stun_timeout");
  } else {
    var_cdca89bc3ffd7e2c utility::function_32b24db3127bff40("belly", "explode");
    var_cdca89bc3ffd7e2c namespace_546589ffe99e2ae7::function_4862cc542f273305(self, "head_middle_le", 1);
    var_cdca89bc3ffd7e2c namespace_546589ffe99e2ae7::function_4862cc542f273305(self, "head_middle_ri", 1);

    if(!var_fec65cf8721f810b) {
      var_cdca89bc3ffd7e2c function_695b8e1b655c2796("stun_outro", "stun_phase_transition");
      var_cdca89bc3ffd7e2c function_786bb6aa1b76c7ee("hermes_animation_movement", 1);
      var_cdca89bc3ffd7e2c thread function_a21cfc17f6e6bc1a();
      var_cdca89bc3ffd7e2c thread function_6a0f7f3ef5141f02();
    }
  }

  var_cdca89bc3ffd7e2c function_f2df0257c63f229("hermes_stunned");
  var_cdca89bc3ffd7e2c utility::ent_flag_clear("hermes_stunned_recently");
  namespace_1f09b8ce1a35ed60::function_5ae8f1abadd9aea6(var_cdca89bc3ffd7e2c, 0);
  var_cdca89bc3ffd7e2c metabone::function_169ab69956ed127("belly", 0);

  if(var_5b4eff275b24247d == "fake_death") {
    return;
  }

  if(function_798e83d6bf762949(var_cdca89bc3ffd7e2c)) {
    namespace_d1e0088068405af1::function_7115fba9ef789d9(var_cdca89bc3ffd7e2c);
  }
}

function private function_a21cfc17f6e6bc1a() {
  self endon(#"death");
  utility::waittill_notify_or_timeout("stun_outro_end", 20);
  self function_f2df0257c63f229("hermes_animation_movement");
  namespace_546589ffe99e2ae7::function_4862cc542f273305(self, "head_middle_le", 0);
  namespace_546589ffe99e2ae7::function_4862cc542f273305(self, "head_middle_ri", 0);
}

function private function_6a0f7f3ef5141f02() {
  self endon(#"death");
  msg = utility::waittill_notify_or_timeout_return("hermes_phase_transition_roar", 6);

  if(msg == "timeout") {
    return;
  }

  nearby_players = getplayersinradius(self.origin, 5000);

  foreach(player in nearby_players) {
    player earthquakeforplayer(0.25, 6, self.origin, 5000);
    player playRumbleOnEntity(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_831d78df774c04df);
  }
}

function private function_1e4eb55a53d11e6e(origin, radius) {
  vehiclelist = getentarrayinradius("script_vehicle", #classname, origin, radius);

  foreach(veh in vehiclelist) {
    if(!isalive(veh)) {
      continue;
    }

    if(veh.var_b6a3f46ec4332fd8) {
      return veh;
    }
  }
}

function private function_d3e828ccb0f4f35() {
  self endon(#"delete");
  level callback::callback("hermes_aetheric_energy_spawned", {
    #var_e3b7316c4c6ad3f9: 1
  });
  utility::function_32b24db3127bff40("objective", "off");
  wait 5;
  self delete();
}

function private function_62764a1703413053() {
  return getdvarint(@ "hash_448e1a9b2bc3e358", 0) > 0;
}

function private function_8884cd5195725316() {
  devgui::function_9082edeb5db93280("<dev string:x51>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x69>", "<dev string:x7f>", &function_719296a4e977a94e, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x95>", "<dev string:xa1>", &function_9966ae1c6149a31c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xad>", "<dev string:xc3>", &function_7b1c0ea73b736c58);
  devgui::function_cd4e263c1f3018ae("<dev string:xe0>", "<dev string:xef>", &function_9ded70dac91167b4);
  devgui::function_cd4e263c1f3018ae("<dev string:x102>", "<dev string:x111>", &function_9ded70dac91167b4);
  devgui::function_cd4e263c1f3018ae("<dev string:x124>", "<dev string:x133>", &function_9ded70dac91167b4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x146>", "<dev string:x15d>", &function_bab1995cc1bb8c11);
  devgui::function_77df7fe7dd273e10();

  if(function_62764a1703413053()) {
    level thread function_29801c122c6c95f9();
  }
}

function private function_719296a4e977a94e(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x17b>", @ "hash_448e1a9b2bc3e358");

  if(function_62764a1703413053()) {
    level thread function_29801c122c6c95f9();
    return;
  }

  level notify(#"hash_6da59deedb19e38");
}

function private function_7b1c0ea73b736c58() {
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x191>");

  if(!isDefined(var_cdca89bc3ffd7e2c)) {
    return;
  }

  var_cdca89bc3ffd7e2c thread function_7b56caf601e2da24();
}

function private function_9966ae1c6149a31c() {
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x191>");

  if(!isDefined(var_cdca89bc3ffd7e2c)) {
    return;
  }

  function_ad07507926961aa9(var_cdca89bc3ffd7e2c);
}

function private function_9ded70dac91167b4(params) {
  phase = int(params[0]);
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x191>");

  if(!isDefined(var_cdca89bc3ffd7e2c)) {
    return;
  }

  function_58fb92182c983551(var_cdca89bc3ffd7e2c, phase);
}

function private function_bab1995cc1bb8c11(params) {
  phase = params ? int(params[0]) : undefined;
  var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x191>");

  if(!isDefined(var_cdca89bc3ffd7e2c)) {
    return;
  }

  var_cdca89bc3ffd7e2c.health = var_cdca89bc3ffd7e2c.maxhealth;
  function_58fb92182c983551(var_cdca89bc3ffd7e2c, 3);
  wait 1;
  function_ad07507926961aa9(var_cdca89bc3ffd7e2c);
  wait 5;
  var_cdca89bc3ffd7e2c.health = int(var_cdca89bc3ffd7e2c.maxhealth * 0.5);
  function_58fb92182c983551(var_cdca89bc3ffd7e2c, 2);
}

function private function_29801c122c6c95f9() {
  level endon(#"hash_6da59deedb19e38");

  while(true) {
    var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x191>");

    if(!isDefined(var_cdca89bc3ffd7e2c)) {
      waitframe();
      continue;
    }

    waitframe();
  }
}

# /