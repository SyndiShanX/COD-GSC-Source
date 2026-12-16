/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5607e84827a261c7.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\operator;

#namespace namespace_4dfd1c36e11a55bb;

function private autoexec __init__system__() {
  system::register(#"hash_1b4d1c130c4a144f", undefined, &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_1389eb7dad9f9d83", 0)) {
    return;
  }

  utility::flag_init("black_room_in_use");
  level.var_bcd469cc9ef9d94e = spawnStruct();
  level.var_bcd469cc9ef9d94e.var_e4d5f0bc6a97190c = [];
  level.var_bcd469cc9ef9d94e.var_f8d7e9390eaa60c8 = [];
  level.var_bcd469cc9ef9d94e.var_5ea508fc69d06a0a = [];
  zm_quest::register_quest_step(#"black_room", #"black_room", &function_bf43904fc41e3064, &function_45d45a164bc0111e);
}

function private post_main() {
  level endon(#"game_ended");

  if(!getdvarint(@ "hash_1389eb7dad9f9d83", 0)) {
    return;
  }

  level._effect["black_room_cage_beam"] = loadfxasset("vfx_sat_levels_zm_scarab_black_room_light_beam");
  level._effect["black_room_teleport_fx"] = loadfxasset("vfx_sat_zm_scarab_world_tear_portal_screen_fx_teleport_out_warning");
  level._effect["black_room_teleport_in_fx"] = loadfxasset("vfx_sat_zm_scarab_world_tear_portal_screen_fx_teleport_in");
  level._effect["black_room_teleport_3p_fx"] = loadfxasset("vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_zmb_3p");
  zm_save::function_1f44a48caae2acbf();
  level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179 = utility::getStructArray("black_room_portal", "targetname");

  foreach(index, item in level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179) {
    if(zm_quest::function_73720cdf21c3cfd7(#"black_room", hashcat(#"hash_bee73c1c927d1b", string(index)))) {
      level.var_bcd469cc9ef9d94e.var_5ea508fc69d06a0a[level.var_bcd469cc9ef9d94e.var_5ea508fc69d06a0a.size] = item;
      level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179 = function_a5c1175d3ea3c25a(level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179, item);
    }
  }

  level thread function_d934451631276e39();

  if(zm_quest::function_73720cdf21c3cfd7(#"black_room", #"hash_d876264d0573271c") || zm_quest::function_99235977fdf12feb(#"hash_3757a1a15a487f02")) {
    return;
  }

  zm_quest::start_quest(#"black_room");
  level callback::add("on_round_start", &on_round_start);
  level callback::add("special_round_start", &function_6a557739a5670f03);
  level callback::add("special_round_end", &function_67676c5dcf086796);
  level callback::add(#"player_disconnect", &on_player_disconnect);
  level thread function_b95d06ef6f50e995();
  level thread function_d646b56c63903f96();

  level thread function_ec6d4c9d857773f();
}

function function_d934451631276e39() {
  level endon(#"game_ended");
  level utility::flag_wait("begin_round_logic");

  foreach(player in level.players) {
    if(zm_quest::function_73720cdf21c3cfd7(#"black_room", hashcat(#"hash_c234a216b0215a6b", string(player getentitynumber())))) {
      function_9219de36bbc9e7ee(player);
    }
  }
}

function on_player_disconnect(params) {
  if(utility::ent_flag("black_room_visited")) {
    level utility::flag_clear("black_room_in_use");
  }
}

function on_round_start(params) {
  if(!zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number() + 1)) {
    return;
  }

  if(!isDefined(level.var_bcd469cc9ef9d94e)) {
    level.var_bcd469cc9ef9d94e = spawnStruct();
  }

  var_1d86ad65792c32c2 = utility::array_random(level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179);

  foreach(index, var_16af6624858ffa21 in level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179) {
    if(var_1d86ad65792c32c2 == var_16af6624858ffa21) {
      zm_quest::function_4eefe6de31f5ddab(#"black_room", #"hash_d870c05042cc960e", index);
      break;
    }
  }
}

function function_b95d06ef6f50e995() {
  level endon(#"game_ended");
  level utility::flag_wait("enter_boss_fight_go");
  level callback::remove("special_round_start", &function_6a557739a5670f03);
  level callback::remove("special_round_end", &function_67676c5dcf086796);
  level notify(#"hash_f0998bc9e9c2219e");
  level thread function_eb048c6e5df5a613();
}

function function_bf43904fc41e3064(b_skipped, var_97787b06ac7d7c0f) {}

function function_45d45a164bc0111e(b_skipped, var_97787b06ac7d7c0f) {}

function private function_d646b56c63903f96() {
  level endon(#"game_ended");

  while(true) {
    var_adccdd912b8626a7 = getdvarint(@ "hash_aef129cb7673f8bd", 0);

    if(var_adccdd912b8626a7 != 0) {
      setDvar(@ "hash_aef129cb7673f8bd", 0);
      level thread function_f63c60e3ae54013d(var_adccdd912b8626a7);
    }

    wait 0.1;
  }
}

function private function_3dd6b2a8c750ecbb(var_adccdd912b8626a7) {
  switch (var_adccdd912b8626a7) {
    case 1:
      return "full_ammo";
    case 2:
      return "double_points";
    case 3:
      return "insta_kill";
    case 4:
      return "nuke";
    case 5:
      return "fire_sale";
    case 6:
      return "full_armor";
    case 7:
      return "full_power";
  }
}

function private function_f63c60e3ae54013d(var_adccdd912b8626a7) {
  level endon(#"game_ended");
  str_powerup = function_3dd6b2a8c750ecbb(var_adccdd912b8626a7);

  if(!isDefined(str_powerup)) {
    iprintlnbold("Black Room debug powerup id is invalid");
    return;
  }

  player = undefined;

  foreach(candidate in level.players) {
    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(candidate, 0, 0)) {
      player = candidate;
      break;
    }
  }

  if(!isDefined(player)) {
    iprintlnbold("Black Room debug powerup spawn failed: no valid player");
    return;
  }

  v_dir = anglesToForward(player getplayerangles());
  v_pos = player.origin + v_dir * 80 + (0, 0, 30);
  level powerups::powerup_drop(str_powerup, v_pos, undefined, undefined, "quest");
  iprintlnbold("Black Room debug spawned powerup: " + str_powerup);
}

function private function_ec6d4c9d857773f() {
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x3a>", "<dev string:x52>", &function_fb7fc7dd9497b2a3);
  devgui::function_cd4e263c1f3018ae("<dev string:x6d>", "<dev string:x89>", &function_fb7fc7dd9497b2a3);
  devgui::function_cd4e263c1f3018ae("<dev string:xa4>", "<dev string:xbd>", &function_fb7fc7dd9497b2a3);
  devgui::function_cd4e263c1f3018ae("<dev string:xd8>", "<dev string:xeb>", &function_fb7fc7dd9497b2a3);
  devgui::function_cd4e263c1f3018ae("<dev string:x106>", "<dev string:x11e>", &function_fb7fc7dd9497b2a3);
  devgui::function_cd4e263c1f3018ae("<dev string:x139>", "<dev string:x152>", &function_fb7fc7dd9497b2a3);
  devgui::function_cd4e263c1f3018ae("<dev string:x16d>", "<dev string:x186>", &function_fb7fc7dd9497b2a3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a1>", "<dev string:x1a1>", &function_d88cf445ea4aebfc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1b3>", "<dev string:x1b3>", &function_d478d6ebee646acf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ca>", "<dev string:x1ca>", &spawn_rewards);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d8>", "<dev string:x1d8>", &function_c20271f32c1a6035);
  devgui::function_77df7fe7dd273e10();
}

function function_c20271f32c1a6035() {
  function_3264af4e7a8e907a(level.players[0], 1);
  wait 10;
  function_3264af4e7a8e907a(level.players[0], undefined);
}

function spawn_rewards() {
  level.players[0] function_8bcb7582e3d498d7(level.players[0].origin);
}

function function_d88cf445ea4aebfc() {
  a_structs = utility::getStructArray("<dev string:x1ee>", "<dev string:x200>");

  foreach(s_portal in a_structs) {
    var_7c170ceae0649b57 = [#"teamselect", level.players[0] getentitynumber()];
    portal = spawnscriptable(%"hash_5d65fbfa99c802c7", s_portal.origin, s_portal.angles, undefined, var_7c170ceae0649b57);
    portal.angles = s_portal.angles;
    portal thread function_822a5f648dece918();
  }
}

function function_d478d6ebee646acf() {
  zone_manager::function_b59ce32b3b1a7b17("<dev string:x20b>", 1);
  function_f57a6b92aa9b46e2(level.players[0]);
  level.players[0] thread function_f69a813c808d65c1();
}

function private function_fb7fc7dd9497b2a3(params) {
  level thread function_f63c60e3ae54013d(int(params[0]));
}

function private function_6a557739a5670f03(params) {
  if(utility::flag("enter_boss_fight_go")) {
    return;
  }

  level thread function_ce13b4ea0c43d575();
}

function private function_67676c5dcf086796(params) {
  level notify(#"hash_f0998bc9e9c2219e");
  level thread function_eb048c6e5df5a613();
}

function private function_ce13b4ea0c43d575() {
  level endon(#"game_ended");
  level endon(#"hash_f0998bc9e9c2219e");
  a_structs = utility::getStructArray("black_room_portal", "targetname");

  if(a_structs.size < 3) {
    return;
  }

  foreach(s in a_structs) {
    if(arraycontains(level.var_bcd469cc9ef9d94e.var_5ea508fc69d06a0a, s)) {
      level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179 = function_a5c1175d3ea3c25a(level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179, s);
    }
  }

  if(level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179.size == 0) {
    zm_quest::function_4eefe6de31f5ddab(#"black_room", #"hash_d876264d0573271c", 1);
    level callback::remove("special_round_start", &function_6a557739a5670f03);
    level callback::remove("special_round_end", &function_67676c5dcf086796);
    return;
  }

  var_c4ae55f82e4886ca = zm_quest::function_73720cdf21c3cfd7(#"black_room", #"hash_d870c05042cc960e");
  s_portal = level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179[var_c4ae55f82e4886ca];

  if(!isDefined(s_portal)) {
    s_portal = utility::array_random(level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179);
  }

  foreach(player in level.players) {
    if(function_a08c948ba0d80686(player)) {
      var_7c170ceae0649b57 = [#"teamselect", player getentitynumber()];
      portal = spawnscriptable(%"hash_5d65fbfa99c802c7", s_portal.origin, s_portal.angles, undefined, var_7c170ceae0649b57);
      level.var_bcd469cc9ef9d94e.var_e4d5f0bc6a97190c[level.var_bcd469cc9ef9d94e.var_e4d5f0bc6a97190c.size] = portal;
    }
  }

  wait 1;
  level.var_bcd469cc9ef9d94e.var_5489a0edbdfeebfc = s_portal;
  level.var_bcd469cc9ef9d94e.var_2ffc7561d3215cc7 = zm_quest::function_91f9590e98d57ff6(level.var_bcd469cc9ef9d94e.var_5489a0edbdfeebfc.origin, &function_830cff58f390d2f9, &function_140dd3355f68a2a5);
  level.var_bcd469cc9ef9d94e.var_a4d50939c4b3ab38 = utility::getStruct(s_portal.target, "targetname");
  level.var_bcd469cc9ef9d94e.var_fa2e5a0ae52718f4 = utility::getStruct(level.var_bcd469cc9ef9d94e.var_a4d50939c4b3ab38.target, "targetname");

  level.var_bcd469cc9ef9d94e.var_5489a0edbdfeebfc thread function_822a5f648dece918();
  debug::function_9d6fee9cf5908ddc("<dev string:x21a>" + portal.origin, (1, 0, 0), 5);
}

function function_822a5f648dece918() {
  self notify(#"hash_fe98da1d99eb2f9c");
  self endon(#"hash_fe98da1d99eb2f9c");
  level endon(#"game_ended");
  level endon(#"hash_20bd483ea451a96c");

  while(true) {
    sphere(self.origin, 30, (1, 1, 0), 0, 1);

    waitframe();
  }
}

function function_140dd3355f68a2a5(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: "", #type: "HINT_NOBUTTON"};
}

function private function_eb048c6e5df5a613() {
  level endon(#"game_ended");
  wait 2;
  level notify(#"hash_20bd483ea451a96c");

  if(isDefined(level.var_bcd469cc9ef9d94e.var_e4d5f0bc6a97190c)) {
    foreach(s_portal in level.var_bcd469cc9ef9d94e.var_e4d5f0bc6a97190c) {
      s_portal utility::function_7c10ea82c1e305b8("icon", "hide");
      s_portal utility::function_7c10ea82c1e305b8("effects", "close");
      s_portal utility::delaycall(5, &freescriptable);
    }
  }

  level.var_bcd469cc9ef9d94e.var_e4d5f0bc6a97190c = [];

  if(isDefined(level.var_bcd469cc9ef9d94e.var_2ffc7561d3215cc7)) {
    level.var_bcd469cc9ef9d94e.var_2ffc7561d3215cc7 zm_quest::function_9170db4686f796e2();
  }
}

function private function_830cff58f390d2f9(player) {
  if(!function_a08c948ba0d80686(player)) {
    return;
  }

  level utility::flag_set("black_room_in_use");
  function_9219de36bbc9e7ee(player);
  zm_quest::function_4eefe6de31f5ddab(#"black_room", hashcat(#"hash_c234a216b0215a6b", string(player getentitynumber())), 1);
  level.var_bcd469cc9ef9d94e.var_5ea508fc69d06a0a[level.var_bcd469cc9ef9d94e.var_5ea508fc69d06a0a.size] = level.var_bcd469cc9ef9d94e.var_5489a0edbdfeebfc;

  foreach(index, var_16af6624858ffa21 in level.var_bcd469cc9ef9d94e.var_f4d1c4fd11cd4179) {
    if(level.var_bcd469cc9ef9d94e.var_5489a0edbdfeebfc == var_16af6624858ffa21) {
      zm_quest::function_4eefe6de31f5ddab(#"black_room", hashcat(#"hash_bee73c1c927d1b", string(index)), 1);
      break;
    }
  }

  level thread function_eb048c6e5df5a613();
  player thread function_9cac3e4899a0ff20();
}

function private function_a08c948ba0d80686(player) {
  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 0)) {
    return false;
  }

  if(level utility::flag("black_room_in_use")) {
    return false;
  }

  if(level utility::flag("start_br_vote")) {
    return false;
  }

  if(function_c56d28d8a53e813f(player)) {
    return false;
  }

  if(utility::flag("enter_boss_fight_go")) {
    return false;
  }

  if(!function_c3ed7131c1228797(player)) {
    return false;
  }

  if(player && player.interactions_disabled) {
    return false;
  }

  return true;
}

function private function_c3ed7131c1228797(player) {
  var_9ac5efd2e27cc3e1 = ["sat_rus_pl_weaver", "sat_gbr_pl_grey", "sat_usa_pl_carver", "sat_phl_pl_maya", "sat_ger_pl_purple", "sat_usa_pl_amber", "sat_jpn_pl_scarlet", "sat_rus_pl_magenta"];
  playerref = player operator::getoperatorref();
  return arraycontains(var_9ac5efd2e27cc3e1, playerref);
}

function private function_c56d28d8a53e813f(player) {
  if(arraycontains(level.var_bcd469cc9ef9d94e.var_f8d7e9390eaa60c8, player)) {
    return true;
  }

  return false;
}

function private function_9219de36bbc9e7ee(player) {
  player utility::ent_flag_set("black_room_visited");
  level.var_bcd469cc9ef9d94e.var_f8d7e9390eaa60c8[level.var_bcd469cc9ef9d94e.var_f8d7e9390eaa60c8.size] = player;
}

function private function_9cac3e4899a0ff20() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  var_782fa2a2e40002da = level.players.size == 1;
  thread function_230bb3ab0db75d8e();
  function_3264af4e7a8e907a(self, 1);
  zone_manager::function_b59ce32b3b1a7b17("zone_blackroom", 1);
  function_f57a6b92aa9b46e2(self);
  level utility::flag_clear("black_room_vo_finished");
  thread function_f69a813c808d65c1();

  if(var_782fa2a2e40002da) {
    zm_round_spawning::function_b1aacaee86092345(1, "black_room_solo_pause");
  }

  thread function_b369a691be1c77ff();
  level utility::flag_wait("black_room_vo_finished");
  wait 1;
  function_116348f02aa238a9(self, var_782fa2a2e40002da);
  function_3264af4e7a8e907a(self, undefined);
  wait 1;
  self notify(#"black_room_exit");
  utility::ent_flag_clear("black_room_visited");
  zone_manager::function_b59ce32b3b1a7b17("zone_blackroom", 0);
}

function function_3264af4e7a8e907a(var_18bbd2e3b973658c, var_94d1ab5da995e573) {
  var_18bbd2e3b973658c.var_b9a43612c09a3d01 = var_94d1ab5da995e573;
}

function function_f69a813c808d65c1() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_df64b38670adf090 = utility::getStruct("cage_fx_origin", "targetname");
  var_ecb48aa0210e4312 = utility::spawn_model("tag_origin", var_df64b38670adf090.origin);
  wait 2.5;

  if(level.players.size > 1) {
    if(zm_vo::function_7ed0a81efeb7904c() || zm_vo::function_630da3147425980f() || zm_vo::function_8d8f944f384d6c84() || zm_vo::function_d3785c098ea1f74b()) {
      var_8931d107102d0ef3 = utility::array_random(["1", "2"]);
      var_ada7a86ef7b67094 = #"hash_95f8673ca2336957";
      var_9d9013c78b233e5e = var_8931d107102d0ef3 == "1" ? [#"hash_d49e282d2932408c", #"hash_d49e2b2d293245a5", #"hash_d49e2a2d293243f2"] : [#"hash_43af5f48661a0915", #"hash_43af5c48661a03fc", #"hash_43af5d48661a05af", #"hash_43af5a48661a0096", #"hash_43af5b48661a0249"];
      function_d334d02370add563(var_ecb48aa0210e4312, var_9d9013c78b233e5e);
      zm_vo::function_8c1a12974bd11f01(hashcat(var_ada7a86ef7b67094, var_8931d107102d0ef3));
    } else if(zm_vo::function_ffbc5f3a740d86ad() || zm_vo::function_eecd287e5dbc7e44() || zm_vo::function_91b0f0914eff4e9d() || zm_vo::function_c95e49b138c4dbe6()) {
      var_8931d107102d0ef3 = utility::array_random(["1", "2"]);
      var_ada7a86ef7b67094 = #"hash_fcc54043b0b4f7f7";
      var_9d9013c78b233e5e = var_8931d107102d0ef3 == "1" ? [#"hash_9144a08dbff2fb83", #"hash_9144a18dbff2fd36", #"hash_9144a28dbff2fee9"] : [#"hash_e29edee3f8830351", #"hash_e29edbe3f882fe38", #"hash_e29edce3f882ffeb"];
      function_d334d02370add563(var_ecb48aa0210e4312, var_9d9013c78b233e5e);
      zm_vo::function_8c1a12974bd11f01(hashcat(var_ada7a86ef7b67094, var_8931d107102d0ef3));
    }

    level utility::flag_set("black_room_vo_finished");
  } else {
    var_1242a66ae6dd5bcf = utility::array_random(["1", "2"]);
    base_name = function_6a1778cac7f264d0(var_1242a66ae6dd5bcf);
    var_cc06ac1a85368d6a = hashcat(base_name, "_line_");

    if(isDefined(var_cc06ac1a85368d6a)) {
      level function_7d8f3e7c1f648343(var_cc06ac1a85368d6a, self, var_ecb48aa0210e4312);
    }
  }

  var_ecb48aa0210e4312 utility::delaycall(1, &delete);
}

function private function_d334d02370add563(var_ecb48aa0210e4312, aliases) {
  level endon(#"game_ended");

  if(!isDefined(aliases) || aliases.size == 0) {
    return;
  }

  foreach(alias in aliases) {
    self playsoundtoplayer(alias, self, var_ecb48aa0210e4312);
    wait_time = utility::function_6f5d2e1f1ff70482(lookupsoundlength(alias));

    if(wait_time > 0) {
      wait wait_time;
    }
  }
}

function private function_6a1778cac7f264d0(var_1242a66ae6dd5bcf) {
  if(zm_vo::function_8d8f944f384d6c84()) {
    return hashcat(#"hash_8ba6322eaaf150eb", var_1242a66ae6dd5bcf);
  }

  if(zm_vo::function_7ed0a81efeb7904c()) {
    return hashcat(#"hash_788d3d6b0605698b", var_1242a66ae6dd5bcf);
  }

  if(zm_vo::function_d3785c098ea1f74b()) {
    return hashcat(#"hash_a8b83cdafdffebbe", var_1242a66ae6dd5bcf);
  }

  if(zm_vo::function_630da3147425980f()) {
    return hashcat(#"hash_231b2b0c3848a1d6", var_1242a66ae6dd5bcf);
  }

  if(zm_vo::function_eecd287e5dbc7e44()) {
    return hashcat(#"hash_393cdb8a6856d927", var_1242a66ae6dd5bcf);
  }

  if(zm_vo::function_c95e49b138c4dbe6()) {
    return hashcat(#"hash_f47b269c1c6850d9", var_1242a66ae6dd5bcf);
  }

  if(zm_vo::function_ffbc5f3a740d86ad()) {
    return hashcat(#"hash_8382445486871d54", var_1242a66ae6dd5bcf);
  }

  if(zm_vo::function_91b0f0914eff4e9d()) {
    return hashcat(#"hash_99ddb3d1740a67f0", var_1242a66ae6dd5bcf);
  }
}

function private function_7d8f3e7c1f648343(base_name, player, var_ecb48aa0210e4312) {
  level endon(#"game_ended");

  if(!isDefined(player)) {
    return;
  }

  for(i = 1; i < 15; i++) {
    var_b8d4245ed6ec7f7f = hashcat(base_name, string(i));
    var_69cbc0ed1d864f8b = 0;
    var_4f05c713178aed7f = 0;
    event = level.overlord.events[var_b8d4245ed6ec7f7f];

    if(isDefined(event)) {
      alias = event.alias;
      timeout = event.timeout;
      player playsoundtoplayer(alias, player, var_ecb48aa0210e4312);

      if(isDefined(timeout) && timeout > 0) {
        wait timeout;
      }

      var_69cbc0ed1d864f8b = 1;
    }

    if(player_banter::function_59ab3c2fe1424d34(var_b8d4245ed6ec7f7f)) {
      var_4f05c713178aed7f = player zm_vo::function_8c1a12974bd11f01(var_b8d4245ed6ec7f7f);
    }

    if(!var_69cbc0ed1d864f8b && !var_4f05c713178aed7f) {
      break;
    }
  }

  level utility::flag_set("black_room_vo_finished");
}

function private function_f57a6b92aa9b46e2(player) {
  s_spawn = utility::getStruct("black_room_player_transport", "targetname");

  if(isDefined(s_spawn)) {
    v_origin = s_spawn.origin;
    v_angles = s_spawn.angles;
  } else {
    v_origin = (0, 0, 0);
    v_angles = (0, 0, 0);
  }

  player setadditionalstreamposuntilcleared(v_origin);

  if(isDefined(level.var_a009ab14ee0d3223) && isDefined(level.var_a009ab14ee0d3223.specialroundspawns[zm_utility::get_round_number()])) {
    player setsoundsubmix("mute_music", 0);
    musicbank_utility::function_4f253fd35ec68cbc([player], #"specialround_loop");
  }

  playsoundatpos(player.origin, #"evt_player_teleport_in");
  playfxontagforclients(level._effect["black_room_teleport_in_fx"], player, "j_head", player);
  wait 0.6;
  utility::fadetoblackforplayer(player, 1, 0.3);
  playFX(level._effect["black_room_teleport_3p_fx"], player.origin);
  playworldsound(player.origin + (0, 0, 75), #"hash_1084c5d54855b552");

  if(level.var_bcd469cc9ef9d94e) {
    level.var_bcd469cc9ef9d94e.var_79a994f71634121e = player.origin;
    level.var_bcd469cc9ef9d94e.var_6eea71706e2126b4 = player.angles;
  }

  player utility::ent_flag_wait("black_room_ready_to_teleport");
  wait 0.1;
  namespace_af5a2e4a7277c1d::teleport_player(player, v_origin, v_angles, 0, 0);
  wait 0.6;
  stopfxontagforclients(level._effect["black_room_teleport_in_fx"], player, "j_head", player);
  level thread utility::fadetoblackforplayer(player, 0, 0.3);
  player clearadditionalstreampos();
}

function private function_230bb3ab0db75d8e() {
  self endon(#"disconnect");
  player = self;
  self.var_ecdde94b952193a8 = 1;

  if(self getcamerathirdperson()) {
    self setcamerathirdperson(0);
  }

  val::set("black_room", "sprint", 0);
  val::set("black_room", "supersprint", 0);
  val::set("black_room", "jog", 0);
  val::set("black_room", "allow_jump", 0);
  val::set("black_room", "allow_double_jump", 0);
  val::set("black_room", "doublejump", 0);
  val::set("black_room", "slide", 0);
  val::set("black_room", "mantle", 0);
  val::set("black_room", "crouch", 0);
  val::set("black_room", "prone", 0);
  val::set("black_room", "allow_toggle_third_person", 0);
  val::set("black_room", "weapon", 0);
  val::set("black_room", "fire", 0);
  val::set("black_room", "equipment_primary", 0);
  val::set("black_room", "equipment_secondary", 0);
  val::set("black_room", "supers", 0);
  val::set("black_room", "super_switching", 0);
  val::set("black_room", "action_slot_weapon", 0);

  if(hasomnvar("ui_block_fu_not_ready_error")) {
    self setclientomnvar("ui_block_fu_not_ready_error", 1);
  }

  val::set("black_room", "allow_teleport", 0);
  val::set("black_room", "damage", 0);
  val::set("black_room", "allow_ping", 0);
  val::set("black_room", "show_hud", 0);
  val::set("black_room", "show_compass", 0);
  val::set("black_room", "allow_battlechatter_vo", 0);
  var_a9097ba58fc22ff4 = self.var_e1e23a6d9f1887af;
  self.var_e1e23a6d9f1887af = 1;
  player::hideminimap(1);
  self setclientomnvar("ui_scoreboard_enabled", 0);
  self sethidenameplate(1);
  self function_66dc8b6ae969f66d(1);
  self filteroutplayermarks(self.team);
  self notify(#"hash_8110d3ca12ff29a8");
  self notify(#"hash_bf9ea5d8176ff2ec");
  utility::function_32b24db3127bff40("tesla_storm_static_discharge_fx", "super_fx_off");
  utility::function_32b24db3127bff40("tesla_storm_shockwave_fx", "super_fx_off");
  utility::function_32b24db3127bff40("tesla_storm_teammate_fx", "super_fx_off");
  utility::function_32b24db3127bff40("tesla_storm_source_fx", "super_fx_off");
  utility::function_32b24db3127bff40("tesla_storm_transformer_fx", "super_fx_off");

  if(isDefined(self.var_fba2acdd44267d9f)) {
    self.var_fba2acdd44267d9f delete();
    self.var_fba2acdd44267d9f = undefined;
  }

  thread function_8c87470debd8e333();

  if(isDefined(self.var_8276a20b2d5e847e)) {
    self.var_8276a20b2d5e847e.active = undefined;
  }

  utility::function_7c10ea82c1e305b8("wiley_fox_fx", "super_fx_off");
  thread function_1872a6887659bbe8();
  self.var_14237761a6491554 = "super_fx_off";
  self setscriptablepartstate("healing_aura_fx", "super_fx_off", 0);

  if(self getscriptablehaspart("ncfd_pedestal_charge") && self.var_819dfee5ff9a56d6) {
    self setscriptablepartstate("ncfd_pedestal_charge", "off");
  }

  if(level utility::flag("its_raining")) {
    if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_efe074ec11372361")) {
      utility::callsharedfunc(#"scarab_rain", #"hash_efe074ec11372361");
    }
  }

  zm_round_spawning::function_4ac257955c0b5c16(0);

  if(zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number())) {
    thread zm_round_spawning::function_4ac257955c0b5c16(0);
    function_ad915db840c90fb3(384, 1, 0, undefined, self);
  }

  if(!level callback::exists("special_round_start", &function_3a4e0577256672fb)) {
    level callback::add("special_round_start", &function_3a4e0577256672fb);
  }

  utility::ent_flag_set("black_room_ready_to_teleport");
  self waittill(#"black_room_exit");
  val::reset("black_room", "sprint");
  val::reset("black_room", "supersprint");
  val::reset("black_room", "jog");
  val::reset("black_room", "allow_jump");
  val::reset("black_room", "allow_double_jump");
  val::reset("black_room", "doublejump");
  val::reset("black_room", "slide");
  val::reset("black_room", "mantle");
  val::reset("black_room", "crouch");
  val::reset("black_room", "prone");
  val::reset("black_room", "equipment_primary");
  val::reset("black_room", "equipment_secondary");
  val::reset("black_room", "supers");
  val::reset("black_room", "super_switching");
  val::reset("black_room", "action_slot_weapon");
  val::reset("black_room", "allow_teleport");
  val::reset("black_room", "allow_ping");
  val::reset("black_room", "damage");
  val::reset("black_room", "show_hud");
  val::reset("black_room", "show_compass");
  val::reset("black_room", "allow_battlechatter_vo");
  val::reset("black_room", "tacmap_scoreboard");
  val::reset("black_room", "allow_toggle_third_person");

  if(hasomnvar("ui_block_fu_not_ready_error")) {
    self setclientomnvar("ui_block_fu_not_ready_error", 0);
  }

  self.var_e1e23a6d9f1887af = var_a9097ba58fc22ff4;
  self.var_ecdde94b952193a8 = 0;
  self setclientomnvar("ui_scoreboard_enabled", 1);
  player::showminimap();
  self.var_14237761a6491554 = undefined;
  val::reset("black_room", "weapon");
  val::reset("black_room", "fire");
  self sethidenameplate(0);
  self function_66dc8b6ae969f66d(0);
  self filteroutplayermarks(undefined);
  self clearsoundsubmix("mute_music", 0);

  if(level callback::exists("special_round_start", &function_3a4e0577256672fb)) {
    level callback::remove("special_round_start", &function_3a4e0577256672fb);
  }

  if(isalive(self)) {
    if(level.players.size == 1) {
      level thread function_d7b9e2c3bad5273b();

      if(level utility::flag("its_raining")) {
        if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_bd3ce90cea3f86b5")) {
          utility::callsharedfunc(#"scarab_rain", #"hash_bd3ce90cea3f86b5");
        }
      }
    } else {
      if(zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number())) {
        thread zm_round_spawning::function_4ac257955c0b5c16(1);
        var_3d56c20afd849383 = function_46d860b15a4a1ecd();
        function_ad915db840c90fb3(384, var_3d56c20afd849383, 0, undefined, self);
      }

      if(level utility::flag("its_raining")) {
        if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_bd3ce90cea3f86b5")) {
          utility::callsharedfunc(#"scarab_rain", #"hash_bd3ce90cea3f86b5");
        }
      }
    }
  }

  utility::ent_flag_clear("black_room_ready_to_teleport");
}

function private function_3a4e0577256672fb(params) {
  waitframe();

  foreach(player in level.players) {
    if(player.var_ecdde94b952193a8) {
      if(level utility::flag("its_raining")) {
        if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_efe074ec11372361")) {
          player utility::callsharedfunc(#"scarab_rain", #"hash_efe074ec11372361");
        }
      }

      player zm_round_spawning::function_4ac257955c0b5c16(0);
    }
  }
}

function private function_8c87470debd8e333() {
  self endon(#"disconnect");
  self endon(#"black_room_exit");
  level endon(#"game_ended");

  while(true) {
    self notify(#"hash_8110d3ca12ff29a8");
    utility::function_32b24db3127bff40("tesla_storm_static_discharge_fx", "super_fx_off");
    utility::function_32b24db3127bff40("tesla_storm_shockwave_fx", "super_fx_off");
    utility::function_32b24db3127bff40("tesla_storm_teammate_fx", "super_fx_off");
    utility::function_32b24db3127bff40("tesla_storm_source_fx", "super_fx_off");
    utility::function_32b24db3127bff40("tesla_storm_transformer_fx", "super_fx_off");

    if(isDefined(self.var_fba2acdd44267d9f)) {
      self.var_fba2acdd44267d9f delete();
      self.var_fba2acdd44267d9f = undefined;
    }

    waitframe();
  }
}

function private function_1872a6887659bbe8() {
  self endon(#"disconnect");
  self endon(#"black_room_exit");
  level endon(#"game_ended");

  while(true) {
    utility::function_7c10ea82c1e305b8("wiley_fox_fx", "super_fx_off");
    waitframe();
  }
}

function private function_d7b9e2c3bad5273b() {
  var_c06a497974aaca99 = level.var_d387a7914df3c24a.var_a56fc07f056a7549;
  level.var_d387a7914df3c24a.var_a56fc07f056a7549 = 1;
  zm_utility::function_d65026d5f7ec85db();
  zm_round_logic::function_895fdc21ab019efe();
  level.var_d387a7914df3c24a.var_a56fc07f056a7549 = var_c06a497974aaca99;
}

function private function_46d860b15a4a1ecd() {
  if(isDefined(level.var_f4b0f4a7bf91aa9f) && isDefined(level.var_f4b0f4a7bf91aa9f.var_2f782dd2cca16291)) {
    foreach(info in level.var_f4b0f4a7bf91aa9f.var_2f782dd2cca16291) {
      if(info.var_7e4e710386ab5934 && isDefined(info.var_756ca0d63c9bc9df)) {
        return info.var_756ca0d63c9bc9df;
      }
    }
  }

  return 1;
}

function private function_b369a691be1c77ff() {
  self endon(#"disconnect");
  s_center = utility::getStruct("black_room_center", "targetname");
  var_dac75f4116c98678 = s_center.origin;

  for(var_abcd3eff7c097ffc = 0; true; var_abcd3eff7c097ffc = 0) {
    if(utility::waittill_any_timeout(0.1, "black_room_exit") == "black_room_exit") {
      break;
    }

    var_b6081b1b6ba5e8b5 = distance2d(self.origin, var_dac75f4116c98678);

    if(var_b6081b1b6ba5e8b5 >= 300) {
      if(!var_abcd3eff7c097ffc) {
        val::set("black_room_edge", "move_speed_scale", 0.3);
        var_abcd3eff7c097ffc = 1;
      }

      continue;
    }

    if(var_abcd3eff7c097ffc) {
      val::reset("black_room_edge", "move_speed_scale");
    }
  }

  if(var_abcd3eff7c097ffc) {
    val::reset("black_room_edge", "move_speed_scale");
  }
}

function private function_116348f02aa238a9(player, var_782fa2a2e40002da) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!isDefined(player)) {
    level utility::flag_clear("black_room_in_use");
    return;
  }

  teleport_back_pos = level.var_bcd469cc9ef9d94e.var_a4d50939c4b3ab38;
  v_origin = teleport_back_pos.origin;
  v_angles = teleport_back_pos.angles ?? (0, 0, 0);
  player setadditionalstreamposuntilcleared(teleport_back_pos.origin);
  var_df64b38670adf090 = utility::getStruct("cage_fx_origin", "targetname");
  playFX(level._effect["black_room_cage_beam"], var_df64b38670adf090.origin);
  playfxontagforclients(level._effect["black_room_teleport_fx"], player, "j_head", player);
  player playlocalsound(#"hash_f9bad78273f71678");
  wait 5;

  if(!isDefined(player)) {
    return;
  }

  utility::fadetoblackforplayer(player, 1, 0.3);
  stopfxontagforclients(level._effect["black_room_teleport_fx"], player, "j_head", player);
  player playsoundtoplayer(#"evt_player_teleport_out", player);
  wait 0.6;
  namespace_af5a2e4a7277c1d::teleport_player(player, v_origin, v_angles, 0, 20);
  playFX(level._effect["black_room_teleport_3p_fx"], player.origin);
  playworldsound(player.origin + (0, 0, 75), #"hash_1084c5d54855b552");
  wait 0.6;
  level thread utility::fadetoblackforplayer(player, 0, 0.3);
  player clearadditionalstreampos();
  player playsoundtoplayer("evt_success_stinger", player);

  if(var_782fa2a2e40002da) {
    zm_round_spawning::function_b1aacaee86092345(0, "black_room_solo_pause");
    player thread function_3fdb70252177e625();
  }

  player thread function_8bcb7582e3d498d7();
  level utility::flag_clear("black_room_in_use");
}

function private function_3fdb70252177e625() {
  self endon(#"disconnect");
  wait 1;

  if(!isDefined(v_pos)) {
    v_pos = self.origin;
  }

  level powerups::powerup_drop("full_ammo", v_pos, undefined, undefined, "quest");
}

function private function_8bcb7582e3d498d7(var_db23a6b321c02e16 = undefined) {
  self endon(#"disconnect");

  if(isDefined(var_db23a6b321c02e16)) {
    v_pos = var_db23a6b321c02e16;
  }

  if(!isDefined(v_pos)) {
    v_pos = level.var_bcd469cc9ef9d94e.var_fa2e5a0ae52718f4.origin;
  }

  n_round = zm_round_logic::function_c00961f92fc28240();

  if(n_round <= 10) {
    var_d9906d678f78a3fa = % "hash_177df22075e8c456";
  } else if(n_round <= 20) {
    var_d9906d678f78a3fa = % "hash_177df12075e8c2a3";
  } else if(n_round <= 30) {
    var_d9906d678f78a3fa = % "hash_177df02075e8c0f0";
  } else {
    var_d9906d678f78a3fa = % "hash_177df72075e8ccd5";
  }

  if(!isDefined(var_d9906d678f78a3fa)) {
    return;
  }

  spawnoptions = common_item::function_65c7b093a7001815(v_pos);
  level common_item::function_38cde6a6acb68ea6(var_d9906d678f78a3fa, 9, spawnoptions);
}