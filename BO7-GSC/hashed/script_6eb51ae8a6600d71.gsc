/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6eb51ae8a6600d71.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4c1c79908638037;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_dfad1329c1734063;

function private autoexec __init__system__() {
  system::register(#"hash_68ff308b2de42ab3", undefined, undefined, &init);
}

function init() {
  level utility::flag_wait_all("zm_sat_scarab_ee_piano_cs_completed", "zm_quest_initialized", "scriptables_ready", "doorbuy_init_complete");
  level.piano_ee = zm_quest::get_quest(#"hash_554f77aa201de5e8");
  zm_quest::register_quest_step(#"hash_554f77aa201de5e8", #"hash_79708d13ad566b50", &function_2bf824783762f67, &function_eff2618961fcc718);
  zm_quest::register_quest_step(#"hash_554f77aa201de5e8", #"hash_79708e13ad566d03", &function_2bf814783762d34, &function_eff2628961fcc94b);
  zm_quest::register_quest_step(#"hash_554f77aa201de5e8", #"hash_79708f13ad566eb6", &function_2bf8447837633cd, &function_eff2638961fccb7e);
  zm_quest::register_quest_step(#"hash_554f77aa201de5e8", #"hash_79709013ad567069", &function_2bf83478376319a, &function_eff2648961fccdb1);
  zm_quest::register_quest_step(#"hash_554f77aa201de5e8", #"hash_79709113ad56721c", &function_2bf7e478376269b, &function_eff2658961fccfe4);
  zm_quest::register_quest_step(#"hash_554f77aa201de5e8", #"hash_79709213ad5673cf", &function_2bf7d4783762468, &function_eff2668961fcd217);
  zm_quest::register_quest_step(#"hash_554f77aa201de5e8", #"hash_79709313ad567582", &function_2bf804783762b01, &function_eff2678961fcd44a);
  zm_quest::register_quest_step(#"hash_554f77aa201de5e8", #"hash_a5e84ee63db6a04", &function_cc207a346b169109, &function_22b960405b91a58c);
  level function_8c7e30336c66a488();

  if(zm_save::function_1dda3554974a999e()) {
    level thread function_e490c96bf4d0032d();
  }

  level function_50a509cb14802a31();

  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  level thread zm_quest::start_quest(#"hash_554f77aa201de5e8");
}

function private function_e490c96bf4d0032d() {
  level zm_save::function_1f44a48caae2acbf();

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_554f77aa201de5e8", #"hash_d39039c8ef113a5c")) {
    level.piano_ee.var_c8a3f04218f7f813 = 1;
  }

  var_c9f5ad5a6df55cdd = zm_quest::function_73720cdf21c3cfd7(#"hash_554f77aa201de5e8", #"hash_c581d634c18263a3");

  if(isDefined(var_c9f5ad5a6df55cdd)) {
    level.piano_ee.var_81c31c50d2d616cd = var_c9f5ad5a6df55cdd;
  }
}

function private function_8c7e30336c66a488() {
  level.piano_ee.var_24d0686e57d5f5c5 = utility::getStruct("ee_piano_pos", "targetname");
  level.piano_ee.var_24d0686e57d5f5c5.interaction = zm_quest::function_91f9590e98d57ff6(level.piano_ee.var_24d0686e57d5f5c5.origin, &function_a1763a5d7111f913, &function_fd27bf142cb3baf, "extrasmall");
  var_af5efbfb575597e9 = utility::getStruct("piano_sbl_pos", "targetname");
  level.piano_ee.var_af5efbfb575597e9 = spawnscriptable(var_af5efbfb575597e9.script_noteworthy, var_af5efbfb575597e9.origin, var_af5efbfb575597e9.angles, undefined, function_67b78af3c33ac9a8(1.2));
  level.piano_ee.var_ed44fde0f94be33f = 0;
  level.piano_ee.var_e8542ae002fe8f40 = [[8, 4, 1, 8, 4, 1, 8, 4, 8, 4, 1, 8, 4, 1, 8, 4], [5, 5, 5, 8, 5, 5, 4, 4, 4, 8, 5, 5, 5, 5, 5, 6, 7, 6, 5], [1, 1, 3, 5, 6, 5, 4, 3, 5, 5, 6, 5, 3, 5, 5, 6, 5], [4, 5, 6, 5, 5, 4, 5, 6, 5, 3, 7, 3, 7, 3, 4, 4, 5, 6, 5], [8, 6, 7, 5, 6, 5, 3, 5, 4], [5, 3, 6, 5, 3, 5, 5, 3, 6, 5, 3, 4, 3, 2, 3, 1, 2, 2, 3, 2, 3, 1], [1, 1, 1, 1, 1, 1, 1, 2, 3, 2, 2, 1, 2, 2, 2, 3, 4]];
  level.piano_ee.var_f9332a938fe46877 = ["piano_ee_song_0_complete", "piano_ee_song_1_complete", "piano_ee_song_2_complete", "piano_ee_song_3_complete", "piano_ee_song_4_complete", "piano_ee_song_5_complete", "piano_ee_song_6_complete"];
  level.piano_ee.var_3ec362be765f243b = [300, 400, 500, 600, 700, 800, 1000];
  level.piano_ee.var_32a093fd92b7b686 = [];
  level.piano_ee.var_81c31c50d2d616cd = 0;
  level.piano_ee.var_c8a3f04218f7f813 = 0;
  level.piano_ee.var_89cbcc0445218286 = zm_utility::get_round_number();
  level callback::add("on_round_start", &function_ee8fa78761130c04);
}

function private function_ee8fa78761130c04(params) {
  if(zm_save::function_1dda3554974a999e()) {
    return;
  }

  if(level.var_dc81f03d76612023) {
    return;
  }

  if(level.piano_ee.var_89cbcc0445218286 == zm_utility::get_round_number()) {
    return;
  }

  level.piano_ee.var_89cbcc0445218286 = zm_utility::get_round_number();

  if(level.piano_ee.var_81c31c50d2d616cd >= 3) {
    level.piano_ee.var_24d0686e57d5f5c5.interaction utility::function_7c10ea82c1e305b8("base", "small");
  }

  level.piano_ee.var_81c31c50d2d616cd = 0;
  zm_quest::function_4eefe6de31f5ddab(#"hash_554f77aa201de5e8", #"hash_c581d634c18263a3", 0);
  level.piano_ee.var_c8a3f04218f7f813 = 0;
  zm_quest::function_4eefe6de31f5ddab(#"hash_554f77aa201de5e8", #"hash_d39039c8ef113a5c", 0);
}

function private function_fd27bf142cb3baf(interact, player) {
  if(player && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_a1763a5d7111f913(player) {
  if(level utility::flag("piano_ee_in_progress") || player.var_9ba469c390e7eb5) {
    return;
  }

  if(level.piano_ee.var_81c31c50d2d616cd >= 3) {
    return;
  }

  level.piano_ee.var_24d0686e57d5f5c5.interaction utility::function_7c10ea82c1e305b8("base", "off");
  level thread function_dfbe90682de06e0d(player);
}

function private function_2bf824783762f67(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("piano_ee_song_0_complete");
}

function private function_eff2618961fcc718(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("piano_ee_song_0_complete");
    level.piano_ee.var_ed44fde0f94be33f++;
  }
}

function private function_2bf814783762d34(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("piano_ee_song_1_complete");
}

function private function_eff2628961fcc94b(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("piano_ee_song_1_complete");
    level.piano_ee.var_ed44fde0f94be33f++;
  }
}

function private function_2bf8447837633cd(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("piano_ee_song_2_complete");
}

function private function_eff2638961fccb7e(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("piano_ee_song_2_complete");
    level.piano_ee.var_ed44fde0f94be33f++;
  }
}

function private function_2bf83478376319a(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("piano_ee_song_3_complete");
}

function private function_eff2648961fccdb1(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("piano_ee_song_3_complete");
    level.piano_ee.var_ed44fde0f94be33f++;
  }
}

function private function_2bf7e478376269b(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("piano_ee_song_4_complete");
}

function private function_eff2658961fccfe4(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("piano_ee_song_4_complete");
    level.piano_ee.var_ed44fde0f94be33f++;
  }
}

function private function_2bf7d4783762468(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("piano_ee_song_5_complete");
}

function private function_eff2668961fcd217(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("piano_ee_song_5_complete");
    level.piano_ee.var_ed44fde0f94be33f++;
  }
}

function private function_2bf804783762b01(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("piano_ee_song_6_complete");
}

function private function_eff2678961fcd44a(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("piano_ee_song_6_complete");
    level.piano_ee.var_ed44fde0f94be33f++;
  }
}

function private function_cc207a346b169109(b_skipped, var_97787b06ac7d7c0f) {}

function private function_22b960405b91a58c(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("piano_ee_complete");
}

function private function_dfbe90682de06e0d(player) {
  level endon(#"game_ended");
  level.piano_ee.var_81c31c50d2d616cd++;
  zm_quest::function_4eefe6de31f5ddab(#"hash_554f77aa201de5e8", #"hash_c581d634c18263a3", level.piano_ee.var_81c31c50d2d616cd);
  level utility::flag_set("piano_ee_in_progress");

  if(level.piano_ee.var_af5efbfb575597e9) {
    level.piano_ee.var_af5efbfb575597e9 utility::function_7c10ea82c1e305b8("anim", "open");
  }

  level.piano_ee.var_32a093fd92b7b686 = [];
  player function_5d899d6a38796aac();
  player zm_utility::function_814e28ebc00f977d("piano_ee");
  player thread function_aaf9ff3521dbffeb();
  player thread function_761ea4580b05ad46();
  player thread function_70f93c3473ac5c4d();
  level waittill(#"hash_f75fdf0aa933399a", var_6b7ddb30cb82d43);

  if(isalive(player)) {
    player zm_utility::function_426e6f86e4a9fbac("piano_ee");
    player val::reset("scarab_piano_ee", "allow_movement");
    player utility::delaythread(3, &function_ff2f5f1b74c6a83);

    if(var_6b7ddb30cb82d43) {
      level function_4503e79d988711c5(player);
    } else {
      player function_88abc6fa7872ca9d();
    }
  }

  if(level.piano_ee.var_af5efbfb575597e9) {
    level.piano_ee.var_af5efbfb575597e9 utility::function_7c10ea82c1e305b8("anim", "close");
  }

  if(level.piano_ee.var_81c31c50d2d616cd < 3) {
    level.piano_ee.var_24d0686e57d5f5c5.interaction utility::delaythread(2, &utility::function_7c10ea82c1e305b8, "base", "extrasmall");
  }

  level utility::flag_clear("piano_ee_in_progress");
}

function private function_5d899d6a38796aac() {
  val::set("scarab_piano_ee", "ignoreme", 1);
  val::set("scarab_piano_ee", "damage", 0);
  val::set("scarab_piano_ee", "allow_movement", 0);
  val::set("scarab_piano_ee", "allow_scripted_bgb_use", 0);
  self.var_9ba469c390e7eb5 = 1;
}

function private function_ff2f5f1b74c6a83() {
  val::reset_all("scarab_piano_ee");
  self.var_9ba469c390e7eb5 = undefined;
}

function private function_4503e79d988711c5(player) {
  player function_88abc6fa7872ca9d();
  var_520f33a2c1d63d0b = level.piano_ee.var_3894b950b92ac20a;
  level utility::flag_set(level.piano_ee.var_f9332a938fe46877[var_520f33a2c1d63d0b]);
  var_2ba94133e51f8658 = level.piano_ee.var_ed44fde0f94be33f;
  level.piano_ee.var_ed44fde0f94be33f++;
  var_72efa215fb005207 = level.piano_ee.var_ed44fde0f94be33f >= 7;
  level.piano_ee.var_c8a3f04218f7f813 = 1;
  zm_quest::function_4eefe6de31f5ddab(#"hash_554f77aa201de5e8", #"hash_d39039c8ef113a5c", 1);

  if(var_72efa215fb005207) {
    player utility::delaycall(0.5, &playlocalsound, "evt_ee_complete_success_stinger");
  } else {
    player utility::delaycall(0.5, &playlocalsound, "evt_success_stinger");
  }

  level utility::delaythread(0.5, &function_5870e91176ed1da5, var_2ba94133e51f8658);
}

function private function_aaf9ff3521dbffeb() {
  if(self.var_fdb89173b52f6163) {
    return;
  }

  position = {
    #vertical_anchor: 1, #horizontal_anchor: 1, #top: 0, #left: 0
  };
  widget_struct = {
    #position: position
  };
  ui::lui_registercallback("zm_piano_puzzle_pressed", &function_aa473facc30fe6f0);
  ui::lui_registercallback("zm_piano_puzzle_close", &function_5ce6097898b0d5d8);
  scripted_widgets::create("piano_puzzle", "scripted_widget_piano_puzzle_zm", widget_struct);
  self.var_fdb89173b52f6163 = 1;
}

function private function_aa473facc30fe6f0(value) {
  if(isPlayer(self)) {
    self playRumbleOnEntity("damage_heavy");
  }

  switch (value) {
    case 1:
      self playSound("evt_scarab_piano_a_low");
      break;
    case 2:
      self playSound("evt_scarab_piano_b");
      break;
    case 3:
      self playSound("evt_scarab_piano_c");
      break;
    case 4:
      self playSound("evt_scarab_piano_d");
      break;
    case 5:
      self playSound("evt_scarab_piano_e");
      break;
    case 6:
      self playSound("evt_scarab_piano_f");
      break;
    case 7:
      self playSound("evt_scarab_piano_g");
      break;
    case 8:
      self playSound("evt_scarab_piano_a_high");
      break;
    default:
      break;
  }

  if(!getdvarint(@ "hash_1339f37dad46cdfd", 0)) {
    return;
  }

  if(level utility::flag("piano_ee_complete")) {
    return;
  }

  if(level.piano_ee.var_c8a3f04218f7f813) {
    return;
  }

  level.piano_ee.var_32a093fd92b7b686[level.piano_ee.var_32a093fd92b7b686.size] = value;

  for(i = 0; i < 7; i++) {
    if(level utility::flag(level.piano_ee.var_f9332a938fe46877[i])) {
      continue;
    }

    if(function_a8f3f639742e8960(level.piano_ee.var_32a093fd92b7b686, level.piano_ee.var_e8542ae002fe8f40[i])) {
      level.piano_ee.var_3894b950b92ac20a = i;
      level notify(#"hash_f75fdf0aa933399a", 1);
      return;
    }
  }
}

function private function_5ce6097898b0d5d8(value) {
  level notify(#"hash_f75fdf0aa933399a", 0);
}

function private function_88abc6fa7872ca9d() {
  ui::function_c2505ff7b7fc55a4("zm_piano_puzzle_pressed", &function_aa473facc30fe6f0);
  ui::function_c2505ff7b7fc55a4("zm_piano_puzzle_close", &function_5ce6097898b0d5d8);
  scripted_widgets::destroy("piano_puzzle");
  self.var_fdb89173b52f6163 = undefined;
  self notify(#"hash_475f514df06784ec");
}

function private function_a8f3f639742e8960(var_2bee6be960830600, var_a71f9070b44b0bb) {
  if(var_2bee6be960830600.size < var_a71f9070b44b0bb.size) {
    return false;
  }

  var_aac99a248c8ff45e = var_2bee6be960830600.size - var_a71f9070b44b0bb.size;

  for(i = 0; i <= var_aac99a248c8ff45e; i++) {
    b_match = 1;

    for(j = 0; j < var_a71f9070b44b0bb.size; j++) {
      if(var_2bee6be960830600[i + j] != var_a71f9070b44b0bb[j]) {
        b_match = 0;
        break;
      }
    }

    if(b_match) {
      return true;
    }
  }

  return false;
}

function private function_5870e91176ed1da5(var_2ba94133e51f8658, var_c72c5be8af5724c2 = 0) {
  level endon(#"game_ended");
  v_origin = level.piano_ee.var_24d0686e57d5f5c5.origin;
  var_46fb31e3d4ed5b74 = utility::getStruct("ee_piano_rewards", "targetname").origin;
  var_a2cabb8772034c91 = level.piano_ee.var_3ec362be765f243b[var_2ba94133e51f8658];
  var_43b972fc76cfe001 = int(var_a2cabb8772034c91 / 100);
  var_2d3d26b9893dab96 = var_c72c5be8af5724c2 || var_2ba94133e51f8658 == 6;
  spawnoptions = common_item::function_f5dfaa3bbdf99a33(var_46fb31e3d4ed5b74, v_origin);
  spawnoptions.var_9161cf0784b6951d = 0;
  spawnoptions.var_2321e933cbdf46d8 = 10;
  spawnoptions.var_34444f0dda11f0d5 = 10;
  spawnoptions.var_18608bd8660b3a19 = 2;
  spawnoptions.var_789c456dda9c8572 = v_origin;
  spawnoptions.var_44d5025c8cfbd48e = var_43b972fc76cfe001 + (var_2d3d26b9893dab96 ? 1 : 0);

  if(var_2d3d26b9893dab96) {
    level musicbank_utility::function_5aca66c390aa347d(level.players, hashcat(#"hash_fd71a17de0ed110e", var_2ba94133e51f8658));
    var_495e70f0fc4e451a = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_piano", #"default", v_origin);

    foreach(item_name in var_495e70f0fc4e451a) {
      itembundle = common_item::function_90c3e0c1fd55d6b6(item_name);

      if(common_item::function_16e8c106491eeaca(itembundle) == "weapon") {
        item_weapon::function_b960bc85ea91de14(itembundle, spawnoptions);
      } else {
        common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);
      }

      wait 0.1;
    }
  }

  if(var_2ba94133e51f8658 == 0) {
    var_7b5e0a965fd4ca6 = utility::getStruct("scarab_doc_5");
    intel::function_b5b0f2028390608c(undefined, undefined, var_7b5e0a965fd4ca6.origin, var_7b5e0a965fd4ca6.angles, "zmintel_sat_scarab_document_5");
  }

  for(i = 0; i < var_43b972fc76cfe001; i++) {
    common_item::function_61c2c0251e742ffd(%"itemspawnentry:zm_t10_item_essence_small", undefined, spawnoptions);
    wait 0.1;
  }
}

function private function_761ea4580b05ad46() {
  level endon(#"game_ended");
  level endon(#"hash_f75fdf0aa933399a");
  self endon(#"hash_475f514df06784ec");
  self endon(#"death_or_disconnect");
  wait 30;
  level notify(#"hash_f75fdf0aa933399a", 0);
}

function private function_70f93c3473ac5c4d() {
  level endon(#"game_ended");
  level endon(#"hash_f75fdf0aa933399a");
  self endon(#"hash_475f514df06784ec");
  self waittill(#"death_or_disconnect");
  level notify(#"hash_f75fdf0aa933399a", 0);
}

function private function_50a509cb14802a31() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x5b>", &function_1e07afc305485bb3);
  devgui::function_77df7fe7dd273e10();
}

function private function_1e07afc305485bb3() {
  level thread function_5870e91176ed1da5(6, 1);
}

# /