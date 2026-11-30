/***********************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: zm_common\zm_bgb_pack.gsc
***********************************************/

#using scripts\core_common\animation_shared;
#using scripts\core_common\array_shared;
#using scripts\core_common\callbacks_shared;
#using scripts\core_common\clientfield_shared;
#using scripts\core_common\flag_shared;
#using scripts\core_common\laststand_shared;
#using scripts\core_common\math_shared;
#using scripts\core_common\scene_shared;
#using scripts\core_common\spawner_shared;
#using scripts\core_common\struct;
#using scripts\core_common\system_shared;
#using scripts\core_common\util_shared;
#using scripts\core_common\values_shared;
#using scripts\zm_common\trials\zm_trial_disable_bgbs;
#using scripts\zm_common\zm;
#using scripts\zm_common\zm_audio;
#using scripts\zm_common\zm_bgb;
#using scripts\zm_common\zm_customgame;
#using scripts\zm_common\zm_devgui;
#using scripts\zm_common\zm_equipment;
#using scripts\zm_common\zm_laststand;
#using scripts\zm_common\zm_perks;
#using scripts\zm_common\zm_powerups;
#using scripts\zm_common\zm_round_logic;
#using scripts\zm_common\zm_score;
#using scripts\zm_common\zm_stats;
#using scripts\zm_common\zm_trial_util;
#using scripts\zm_common\zm_unitrigger;
#using scripts\zm_common\zm_utility;
#using scripts\zm_common\zm_weapons;

#namespace bgb_pack;

function private autoexec __init__system__() {
  system::register(#"bgb_pack", &preinit, &postinit, undefined, undefined);
}

function private preinit() {
  function_72ffe91();

  callback::on_connect(&on_player_connect);
  callback::on_spawned(&on_player_spawned);

  if(!is_true(level.bgb_in_use)) {
    return;
  }

  if(!sessionmodeisonlinegame()) {
    level.var_4af38aa3 = 1;
  }
}

function private postinit() {
  if(!is_true(level.bgb_in_use)) {
    return;
  }

  level thread setup_devgui();
}

function private on_player_connect() {
  self.var_2d8082a0 = [];

  for(x = 0; x < 4; x++) {
    self.var_2d8082a0[x] = 0;
  }
}

function private on_player_spawned() {
  self endon(#"disconnect");

  if(!is_true(level.bgb_in_use)) {
    return;
  }

  if(isbot(self)) {
    return;
  }

  level flag::wait_till("start_zombie_round_logic");
  waitframe(1);
  self thread function_efe33e13();
  self thread function_40849636();
  self function_4650bb90(1);
  self function_2ca4f95b(1);
  self function_b18274fd();
}

function function_9d4db403(name, var_81f8ab0f, var_f1d1c3e6) {
  assert(isDefined(level.bgb[name]), "<dev string:x38>" + name + "<dev string:x64>");
  assert(isDefined(var_81f8ab0f), "<dev string:x7e>");
  level.bgb[name].var_81f8ab0f = var_81f8ab0f;
  level.bgb[name].var_f1d1c3e6 = var_f1d1c3e6;
}

function function_430d063b(name) {
  assert(isDefined(level.bgb[name]), "<dev string:x38>" + name + "<dev string:x64>");
  level.bgb[name].var_58860b3 = 1;
}

function function_a1194b9a(name) {
  assert(isDefined(level.bgb[name]), "<dev string:x38>" + name + "<dev string:x64>");
  level.bgb[name].var_8fd0fb47 = 1;
}

function function_4de6c08a(name) {
  assert(isDefined(level.bgb[name]), "<dev string:x38>" + name + "<dev string:x64>");
  level.bgb[name].var_8b1ba43c = 1;
}

function private function_ed1b1a8e(n_index) {
  if(self scene::is_igc_active()) {
    return;
  }

  if(function_2ee076a7()) {
    if(self meleeButtonPressed() || self sprintbuttonPressed() || self isinmovemode("ufo", "noclip") || level flag::get(#"menu_open")) {
      return;
    }
  }

  if(zm_trial_disable_bgbs::is_active()) {
    self zm_trial_util::function_97444b02();
  }

  if(!self function_6f7d5230(n_index)) {
    self function_ea17bc2a(n_index);
  }
}

function event_handler[button_bit_actionslot_1_pressed] dpad_up_pressed() {}

function event_handler[button_bit_actionslot_2_pressed] dpad_down_pressed() {}

function event_handler[button_bit_actionslot_3_pressed] dpad_left_pressed() {}

function event_handler[button_bit_actionslot_4_pressed] dpad_right_pressed() {}

function function_40849636() {
  self.var_bd0d5874 = 0;
  self.var_8ef176f3 = 0;
  self.var_9302665 = 0;
}

function function_a1cb16a2() {
  self notify(#"hash_67100af32a422470");
  self endon(#"hash_67100af32a422470", #"disconnect");
  self.var_bd0d5874 = 0;
  self.var_8ef176f3 = 0;
  self.var_9302665 = 0;

  while(isDefined(self)) {
    if(function_2ee076a7()) {
      if(self meleeButtonPressed() || self sprintbuttonPressed() || self isinmovemode("ufo", "noclip") || level flag::get(#"menu_open")) {
        self.var_7c6f53f9 = 1;
        waitframe(1);
        continue;
      } else if(is_true(self.var_7c6f53f9)) {
        self.var_7c6f53f9 = undefined;
        waitframe(1);
      }
    }

    if(self scene::is_igc_active()) {
      waitframe(1);
      continue;
    }

    if(zm_trial_disable_bgbs::is_active() && (self actionslotonebuttonPressed() || self actionslotfourbuttonPressed() || self actionslottwobuttonPressed() || self actionslotthreebuttonPressed())) {
      self zm_trial_util::function_97444b02();

      do {
        waitframe(1);
      }
      while(self actionslotonebuttonPressed() || self actionslotfourbuttonPressed() || self actionslottwobuttonPressed() || self actionslotthreebuttonPressed());

      continue;
    }

    n_index = 0;

    if(self actionslotonebuttonPressed() && !self function_6f7d5230(n_index)) {
      self function_ea17bc2a(n_index);
    }

    n_index = 1;

    if(self actionslotfourbuttonPressed() && !self function_6f7d5230(n_index)) {
      self function_ea17bc2a(n_index);
    }

    n_index = 2;

    if(self actionslottwobuttonPressed() && !self function_6f7d5230(n_index)) {
      self function_ea17bc2a(n_index);
    }

    n_index = 3;

    if(self actionslotthreebuttonPressed() && !self function_6f7d5230(n_index)) {
      self function_ea17bc2a(n_index);
    }

    waitframe(1);
  }
}

function function_ea17bc2a(n_index) {
  if(self bgb::get_bgb_available(self.bgb_pack[n_index])) {
    self function_763a8a50(n_index);
    return;
  }

  self function_23b7cdd8(n_index);
}

function function_763a8a50(n_index) {
  if(self function_4f8aa77a(n_index)) {
    self thread function_23b7cdd8(n_index);
    return;
  }

  self activate_elixir(n_index);
}

function activate_elixir(n_index) {
  self endon(#"disconnect");
  level endon(#"end_game");
  has_succeeded = 0;

  if(isDefined(level.var_3c8ad64b) && level.var_3c8ad64b != n_index) {
    return has_succeeded;
  }

  if((self function_834d35e(n_index) == 0 || is_true(level.var_4af38aa3) && self function_834d35e(n_index) == 3) && !self zm_utility::is_drinking() && !self laststand::player_is_in_laststand()) {
    has_succeeded = 0;
    str_bgb = self.bgb_pack[n_index];

    if(!isDefined(str_bgb) || str_bgb == "") {
      self thread function_23b7cdd8(n_index);
      return 0;
    }

    if(!self bgb::function_e98aa964(0, str_bgb)) {
      self thread function_23b7cdd8(n_index);
      return 0;
    }

    self function_91586d27();

    if(level.bgb[str_bgb].limit_type == "activated") {
      if(is_true(level.bgb[str_bgb].var_4a9b0cdc) || self bgb::function_e98aa964(1, str_bgb)) {
        has_succeeded = self function_5d618bb4(str_bgb, n_index);

        if(has_succeeded) {
          self notify(#"bgb_gumball_anim_activate", str_bgb);
          self bgb::activation_start();
          self thread bgb::run_activation_func(str_bgb);
        }
      } else {
        self thread function_23b7cdd8(n_index);
        has_succeeded = 0;
      }
    } else {
      self function_5d618bb4(str_bgb, n_index);
    }

    self.var_8ef176f3 = 0;

    if(has_succeeded) {
      self notify(#"bgb_activation", str_bgb);
    }
  } else {
    self thread function_23b7cdd8(n_index);
  }

  return has_succeeded;
}

function function_5d618bb4(str_bgb, n_index) {
  b_succeed = self bgb::bgb_gumball_anim(str_bgb);
  b_succeed = is_true(b_succeed);

  if(b_succeed) {
    if(isDefined(self.bgb_pack[n_index]) && isDefined(level.bgb[self.bgb_pack[n_index]]) && !is_true(level.bgb[self.bgb_pack[n_index]].var_8fd0fb47)) {
      self.n_round_counter++;
    }

    self function_b2308cd(n_index, 1);
    self bgb::sub_consumable_bgb(str_bgb);
    self thread function_fba5f0e1(n_index);
  }

  return b_succeed;
}

function function_23b7cdd8(n_index) {
  self endon(#"death");

  if(!is_true(self.var_7148f2c)) {
    self.var_7148f2c = 1;
    self playlocalsound(#"zmb_elixir_common_deny");

    switch (n_index) {
      case 0:
        while(self actionslotonebuttonPressed()) {
          waitframe(1);
        }

        break;
      case 1:
        while(self actionslotfourbuttonPressed()) {
          waitframe(1);
        }

        break;
      case 2:
        while(self actionslottwobuttonPressed()) {
          waitframe(1);
        }

        break;
      case 3:
        while(self actionslotthreebuttonPressed()) {
          waitframe(1);
        }

        break;
    }

    self.var_7148f2c = 0;
  }
}

function function_579411ff() {
  self disableweaponcycling();
  self allowjump(0);
  str_stance = self getstance();

  switch (str_stance) {
    case #"crouch":
      self allowstand(0);
      self allowprone(0);
      break;
    case #"prone":
      self allowstand(0);
      self allowcrouch(0);
      break;
    default:
      self allowcrouch(0);
      self allowprone(0);
      break;
  }

  self.var_9302665 = 1;
}

function function_91586d27() {
  self enableweaponcycling();
  self allowjump(1);
  self allowstand(1);
  self allowcrouch(1);
  self allowprone(1);
  self.var_9302665 = 0;
}

function function_c47c57e8() {
  self notify(#"hash_25f0b773a3164732");
  self endon(#"hash_25f0b773a3164732", #"disconnect");

  for(;;) {
    if(!self secondaryoffhandbuttonPressed()) {
      wait 0.05;
      continue;
    }

    self.var_8ef176f3 = 1;

    for(;;) {
      wait 0.05;

      if(!self secondaryoffhandbuttonPressed()) {
        break;
      }
    }

    self.var_8ef176f3 = 0;
  }
}

function function_619ee0f4() {
  self notify(#"hash_2ee12d1cd927db0c");
  self endon(#"hash_2ee12d1cd927db0c", #"disconnect");
  self.zmb_weapons_mastery_lmg = 0;

  for(;;) {
    if(!self secondaryoffhandbuttonPressed()) {
      wait 0.05;
      continue;
    }

    self.zmb_weapons_mastery_lmg = 1;

    for(;;) {
      wait 0.05;

      if(!self secondaryoffhandbuttonPressed()) {
        break;
      }
    }

    self.zmb_weapons_mastery_lmg = 0;
  }
}

function function_261a46f4() {
  self notify(#"hash_5f9bde10649db4f9");
  self endon(#"hash_5f9bde10649db4f9", #"disconnect");
  self.var_6e1ea617 = 0;

  for(;;) {
    if(!self actionslotfourbuttonPressed()) {
      wait 0.05;
      continue;
    }

    self.var_6e1ea617 = 1;

    for(;;) {
      wait 0.05;

      if(!self actionslotfourbuttonPressed()) {
        break;
      }
    }

    self.var_6e1ea617 = 0;
  }
}

function function_efe33e13() {
  self notify(#"hash_5d9f5eee2722843a");
  self endon(#"hash_5d9f5eee2722843a", #"disconnect");
  self.n_round_counter = 0;

  for(;;) {
    level waittill(#"end_of_round");
    self.n_round_counter = 0;

    if(!zm_trial_disable_bgbs::is_active()) {
      self function_f2173c97(0);
    }
  }
}

function function_fba5f0e1(n_index) {
  self thread global_cooldown(n_index);
  self thread slot_cooldown(n_index);
}

function global_cooldown(n_index) {
  self notify("5d39cd8389b804f8");
  self endon("5d39cd8389b804f8");
  self endon(#"disconnect");
  self.var_bd0d5874 = 1;
  self function_a1f97e79(1, n_index);
  n_cooldown = 30;

  if(self hasperk(#"specialty_mod_cooldown")) {
    n_cooldown *= 0.9;
  }

  switch (zm_custom::function_901b751c(#"zmelixirscooldown")) {
    case 1:
    default:
      break;
    case 2:
      n_cooldown = floor(n_cooldown / 2);
      break;
    case 0:
      n_cooldown *= 2;
      break;
  }

  if(is_true(level.var_7c3d4959)) {
    n_cooldown = function_b29fc421();
  }

  result = self waittilltimeout(n_cooldown, #"hash_738988561a113fac");

  if(result._notify === "<dev string:xc6>") {
    var_10b7b97a = 1;
  }

  self function_a1f97e79(0, undefined, var_10b7b97a);

  if(self.n_round_counter >= 4) {
    self function_f2173c97(1);
  } else {
    self playlocalsound(#"zmb_elixir_common_cooldown_all_end");
  }

  self.var_bd0d5874 = 0;
}

function function_6f7d5230(n_index) {
  if(self.var_bd0d5874 && isDefined(self.bgb_pack[n_index]) && isDefined(level.bgb[self.bgb_pack[n_index]]) && !is_true(level.bgb[self.bgb_pack[n_index]].var_8b1ba43c)) {
    self thread function_23b7cdd8(n_index);
    return true;
  }

  return false;
}

function slot_cooldown(n_index) {
  self endon(#"disconnect");
  str_elixir = self.bgb_pack[n_index];
  self waittill("bgb_update_take_" + str_elixir);

  if(!self bgb::get_bgb_available(self.bgb_pack[n_index])) {
    if(!isDefined(self.var_82971641) || self.var_82971641.size == 0 || !isDefined(self.var_2b74c8fe) || self.var_2b74c8fe.size == 0) {
      self function_b2308cd(n_index, 3);
      return;
    } else {
      self function_b2308cd(n_index, 2);
    }
  } else {
    self function_b2308cd(n_index, 2);
  }

  self function_69b5ca2a(n_index, 1);
  function_1d5d39b0(n_index, 0);

  if(zm_utility::is_standard()) {
    n_cooldown = 180;
  } else {
    n_rarity = level.bgb[str_elixir].rarity;

    switch (n_rarity) {
      case 2:
        n_cooldown = 30;
        break;
      case 3:
        n_cooldown = 30;
        break;
      case 5:
        n_cooldown = 30;
        break;
      case 4:
        n_cooldown = 30;
        break;
      case 6:
        n_cooldown = 30;
        break;
      default:
        n_round = zm_round_logic::get_round_number();

        if(n_round >= 21) {
          n_cooldown = 1200;
        } else if(n_round >= 11) {
          n_cooldown = 900;
        } else if(n_round >= 6) {
          n_cooldown = 600;
        } else {
          n_cooldown = 300;
        }

        break;
    }
  }

  switch (zm_custom::function_901b751c(#"zmelixirscooldown")) {
    case 1:
    default:
      break;
    case 2:
      n_cooldown = floor(n_cooldown / 2);
      break;
    case 0:
      n_cooldown *= 2;
      break;
  }

  if(self hasperk(#"specialty_mod_cooldown")) {
    n_cooldown *= 0.9;
  }

  if(isDefined(level.bgb[str_elixir].var_81f8ab0f)) {
    n_cooldown = level.bgb[str_elixir].var_81f8ab0f;
  }

  if(is_true(level.var_7c3d4959)) {
    n_cooldown = 10;
  }

  self thread function_7dd2a9c9(n_index, n_cooldown);
  wait 0.05;
  result = self waittilltimeout(n_cooldown, #"hash_738988561a113fac");

  if(result._notify === "<dev string:xc6>") {
    var_10b7b97a = 1;
  }

  if(self.var_2d8082a0[n_index] <= 0 || is_true(var_10b7b97a)) {
    self playsoundtoplayer(#"zmb_elixir_common_cooldown_solo_end", self);
    self notify("end_slot_cooldown" + n_index);
    self function_1d5d39b0(n_index, 1);
    self function_b2308cd(n_index, 0);

    if(!self bgb::get_bgb_available(self.bgb_pack[n_index]) && isDefined(self.var_82971641) && self.var_82971641.size && isDefined(self.var_2b74c8fe) && self.var_2b74c8fe.size) {
      zm_stats::function_ea5b4947();
      var_b8c2f693 = self function_be89decb();
      self.bgb_pack[n_index] = var_b8c2f693;
      self function_7b91e81c(n_index, level.bgb[var_b8c2f693].item_index);
    }
  }
}

function function_7dd2a9c9(n_index, n_cooldown) {
  self notify("end_slot_cooldown" + n_index);
  self endon("end_slot_cooldown" + n_index, #"disconnect", #"hash_738988561a113fac");

  if(n_cooldown > 0) {
    n_percentage = 0.01 * n_cooldown / 20;
    n_step = 1 / n_cooldown * 20;
    var_729b3c2f = 0;
    n_count = 0;

    while(var_729b3c2f <= 1) {
      wait 0.05;
      n_count++;
      var_729b3c2f += n_step;
      var_729b3c2f = math::clamp(var_729b3c2f, 0, 1);
      self.var_2d8082a0[n_index] = n_cooldown - n_cooldown * var_729b3c2f;

      if(!self.var_bd0d5874) {
        self function_1d5d39b0(n_index, var_729b3c2f);
      }
    }
  }

  self.var_2d8082a0[n_index] = 0;
}

function private function_d84ec5ee(var_707fd977) {
  self endon(#"disconnect", #"hash_738988561a113fac");
  n_cooldown = 30;

  if(self hasperk(#"specialty_mod_cooldown")) {
    n_cooldown *= 0.9;
  }

  if(is_true(level.var_7c3d4959)) {
    n_cooldown = function_b29fc421();
  }

  if(n_cooldown > 0 && var_707fd977) {
    n_percentage = 0.01 * n_cooldown / 20;
    n_step = 1 / n_cooldown * 20;
    var_729b3c2f = 0;
    n_count = 0;

    while(var_729b3c2f < 1) {
      wait 0.05;
      n_count++;
      var_729b3c2f += n_step;
      var_729b3c2f = math::clamp(var_729b3c2f, 0, 1);
      self function_4650bb90(var_729b3c2f);
    }

    self function_4650bb90(1);
  }
}

function function_b29fc421() {
  if(is_true(level.var_7c3d4959)) {
    return 10;
  }

  return 30;
}

function function_b18274fd() {
  if(!sessionmodeisonlinegame()) {
    return;
  }

  for(x = 0; x < 4; x++) {
    if(!self bgb::get_bgb_available(self.bgb_pack[x])) {
      if(isDefined(self.var_82971641) && self.var_82971641.size && isDefined(self.var_2b74c8fe) && self.var_2b74c8fe.size) {
        var_b8c2f693 = self function_be89decb();
        self.bgb_pack[x] = var_b8c2f693;
        self function_7b91e81c(x, level.bgb[var_b8c2f693].item_index);
        continue;
      }

      self function_b2308cd(x, 3);
    }
  }
}

function function_2ca4f95b(visible) {}

function function_7b91e81c(slot_index, item_index) {}

function function_1d5d39b0(slot_index, cooldown_perc) {}

function function_4650bb90(cooldown_perc) {}

function function_69b5ca2a(slot_index, var_b23960a) {
  if(isDefined(self.bgb_pack[var_b23960a]) && isDefined(level.bgb[self.bgb_pack[var_b23960a]]) && !is_true(level.bgb[self.bgb_pack[var_b23960a]].var_58860b3)) {}
}

function function_4f8aa77a(slot_index) {}

function function_da912bff(slot_index, var_b23960a) {
  if(isDefined(self.bgb_pack[var_b23960a]) && isDefined(level.bgb[self.bgb_pack[var_b23960a]])) {}
}

function function_a9ecc0a0(slot_index) {}

function function_b2308cd(slot_index, state) {}

function function_834d35e(slot_index) {}

function function_a1f97e79(var_707fd977, n_index, var_10b7b97a) {
  for(x = 0; x < 4; x++) {
    if(!self bgb::get_bgb_available(self.bgb_pack[x])) {
      continue;
    }

    if(var_707fd977) {
      if(self.var_2d8082a0[x] < function_b29fc421() && x != n_index && isDefined(self.bgb_pack[x]) && isDefined(level.bgb[self.bgb_pack[x]]) && !is_true(level.bgb[self.bgb_pack[x]].var_8b1ba43c)) {
        self function_b2308cd(x, 2);
        self function_1d5d39b0(x, 0);
      }

      continue;
    }

    if((self.var_2d8082a0[x] <= 0 || is_true(var_10b7b97a)) && self function_834d35e(x) == 2) {
      self notify("end_slot_cooldown" + x);
      self function_1d5d39b0(x, 1);
      self function_b2308cd(x, 0);
    }
  }

  self thread function_d84ec5ee(var_707fd977);
}

function private function_f2173c97(var_607319eb) {
  if(var_607319eb) {
    self playsoundtoplayer(#"zmb_elixir_common_lockdown", self);
  } else {
    self playsoundtoplayer(#"zmb_elixir_common_lockdown_end", self);
  }

  for(x = 0; x < 4; x++) {
    if(isDefined(self.bgb_pack[x]) && isDefined(level.bgb[self.bgb_pack[x]]) && !is_true(level.bgb[self.bgb_pack[x]].var_58860b3) && self function_834d35e(x) != 3) {}
  }
}

function function_73d4ab82(slot_index) {}

function function_7a00e117() {
  return false;
}

function function_be89decb() {
  if(getPlayers().size == 1) {
    var_b8c2f693 = array::random(self.var_2b74c8fe);
  } else {
    var_b8c2f693 = array::random(self.var_82971641);
  }

  arrayremovevalue(self.var_82971641, var_b8c2f693);
  arrayremovevalue(self.var_2b74c8fe, var_b8c2f693);
  return var_b8c2f693;
}

function function_ac9cb612(b_disable = 1) {
  self function_da912bff(0, b_disable);
  self function_da912bff(1, b_disable);
  self function_da912bff(2, b_disable);
  self function_da912bff(3, b_disable);
}

function function_59004002(str_bgb, b_disable = 1) {
  if(isarray(self.bgb_pack)) {
    foreach(n_slot, var_8024f0e5 in self.bgb_pack) {
      if(str_bgb === var_8024f0e5) {
        self function_da912bff(n_slot, b_disable);
      }
    }
  }
}

function function_72ffe91() {
  level.var_d03d9cf3 = [];
  level.var_d03d9cf3[0] = array("<dev string:xd9>", "<dev string:xf6>", "<dev string:x10f>", "<dev string:x124>", "<dev string:x13b>");
  level.var_d03d9cf3[1] = array("<dev string:x150>", "<dev string:x168>", "<dev string:x17d>", "<dev string:x192>", "<dev string:x1a8>");
  level.var_d03d9cf3[2] = array("<dev string:x1c4>", "<dev string:x1d9>", "<dev string:x1fa>", "<dev string:x210>", "<dev string:x22c>");
  level.var_d03d9cf3[3] = array("<dev string:x243>", "<dev string:x257>", "<dev string:x270>", "<dev string:x285>", "<dev string:x2a2>");
}

function private setup_devgui() {
  level flag::wait_till("<dev string:x2b9>");
  wait 1;
  bgb_devgui_base = "<dev string:x2d5>";
  keys = getarraykeys(level.bgb);
  zm_devgui::add_custom_devgui_callback(&function_c1091a8f);
  adddebugcommand(bgb_devgui_base + "<dev string:x2ec>");
  adddebugcommand(bgb_devgui_base + "<dev string:x335>");
  adddebugcommand(bgb_devgui_base + "<dev string:x380>");
  adddebugcommand(bgb_devgui_base + "<dev string:x3c1>");
  adddebugcommand(bgb_devgui_base + "<dev string:x404>" + "<dev string:x420>");
  adddebugcommand(bgb_devgui_base + "<dev string:x42c>" + "<dev string:x44b>");
  adddebugcommand(bgb_devgui_base + "<dev string:x457>" + "<dev string:x475>");
  adddebugcommand(bgb_devgui_base + "<dev string:x481>" + "<dev string:x49f>");

  foreach(key in keys) {
    name = hashtostring(level.bgb[key].name);
    adddebugcommand(bgb_devgui_base + name + "<dev string:x4ab>" + name + "<dev string:x4cb>");
  }
}

function private function_c1091a8f(str_cmd, key) {
  var_8327ff7c = getdvarint(#"hash_7877ee182ba11433", 0);
  a_players = getPlayers();
  keys = getarraykeys(level.bgb);
  var_6c522f60 = 0;

  switch (str_cmd) {
    case #"hash_2f68979bf97ad43a":
      level.var_4af38aa3 = 1;
      break;
    case #"hash_972ca08eb9fbf0c":
      level.var_4af38aa3 = 0;
      break;
    case #"dev_cooldowns_on":
      level.var_7c3d4959 = 1;
      break;
    case #"default_cooldowns":
      level.var_7c3d4959 = 0;
      break;
    case #"slot0":
      level.var_c20342bc = 0;
      break;
    case #"slot1":
      level.var_c20342bc = 1;
      break;
    case #"slot2":
      level.var_c20342bc = 2;
      break;
    case #"slot3":
      level.var_c20342bc = 3;
      break;
  }

  if(!isDefined(level.var_c20342bc)) {
    level.var_c20342bc = 0;
  }

  a_keys = getarraykeys(level.bgb);
  b_found = 0;

  foreach(key in a_keys) {
    if(key == str_cmd) {
      b_found = 1;
    }
  }

  if(b_found) {
    for(i = 0; i < a_players.size; i++) {
      if(var_8327ff7c != -1 && var_8327ff7c != i) {
        continue;
      }

      a_players[i].bgb_pack[level.var_c20342bc] = hash(str_cmd);
      a_players[i] function_7b91e81c(level.var_c20342bc, level.bgb[str_cmd].item_index);
    }

    var_6c522f60 = 1;
  }

  return var_6c522f60;
}