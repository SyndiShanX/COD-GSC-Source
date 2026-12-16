/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_180a3d9c63ac0435.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_27f04264fa1bb0cd;
#using script_2913428424697f6c;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using script_38390664ae794177;
#using scripts\mp\zm\zm_utility.gsc;
#using script_407972ed40797fe5;
#using script_4270f9a42eb76d6f;
#using script_451a85c4240fcc59;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_4ce55cfc81c444ad;
#using script_5151aa1c43d055dc;
#using script_5441a11286579ddc;
#using script_678806a161fee2b3;
#using script_6d87e612fb874e64;
#using script_7351e559bd3fb92e;
#using script_7390fc30ef0c4bdc;
#using script_764cab28b23ab290;
#using script_76f5f1eaf33e3f1b;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_40afcffdf53684a6;

function private autoexec __init__system__() {
  system::register(#"silverback_arena", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  thread init_devgui();

  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("silverback_arena", &function_d1a6ade6fb57b1a7, &silverback_arena_shutdown);
  namespace_e1711960173e16b5::registerchallenge("silverback_arena", "silverback_arena", &function_320ea8e672f0ef7a, &function_27a69e93d3e28662, 1, &function_c3fc9c1e76e63323);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_cart_moving_loop", "evt_ztron_minecart_move_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_platform_rotation_loop", "evt_ztron_minecart_platform_rotate_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_platform_trigger_activated_oneshot", "evt_ztron_minecart_platform_rotate_activate");
}

function private function_8b13948ff4f05aa5() {
  self notify(#"hash_239c3b238895b1e2");
  self endon(#"hash_239c3b238895b1e2");
  level endon(#"silverback_arena_shutdown", #"ztron_game_is_over");

  if(!level.ztron.var_371903e5801e0e08) {
    while(true) {
      level waittill(#"round_about_to_start");
      namespace_a9612201fa22447e::function_f5177e090dadd8f4(2);
    }
  }
}

function function_d1a6ade6fb57b1a7() {
  if(level.ztron.var_371903e5801e0e08) {
    level.ztron.var_e733dbd4ae561ad5 = "casual_silverback_arena_complete";
  }

  thread function_8b13948ff4f05aa5();
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("silverback_arena", "Wetness", 15, "round_about_to_start");
  thread function_c1f5ec028690cd9f();
  self.var_8c50a50b0635cb23 = &function_12c72a5908908c49;
  level thread function_53a5bb1262e3c0db();
  self.papaback_defeated = 0;
  level.ztron.var_9b6f9b0f3846ad94.var_7b32fe236a1111ab = &function_732a771cea5f8730;

  if(level.ztron.var_821569a51a0437ae) {
    level.ztron.var_9b6f9b0f3846ad94.var_99a3ec7b171ae8b1 = &function_89309da58cd456d7;
  }

  level notify(#"hash_2a13415cc7580ee3");
}

function private function_36239518d8da65f0(ent, note) {
  thread namespace_52aba2f352ef9408::function_36239518d8da65f0(ent, note);
  thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "ztron_game_is_over");
  thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "game_reset");
}

function private function_c1f5ec028690cd9f() {
  if(level.ztron.var_821569a51a0437ae) {
    return;
  }

  self.var_50b776fa1a9b22e2 = utility::getStruct("g_spawn_fire", "script_noteworthy");
  self.var_50b776fa1a9b22e2 function_b9a2910a049c5d11();
  self.var_9cac20d45c392c34 = utility::getStruct("g_spawn_bomb_device", "script_noteworthy");
  self.var_3f5f6ae3e1c65020 = utility::getStruct("fuse_begin_spot", "script_noteworthy");
  self.var_9c7bedc6374fb288 = utility::getStruct("rotation_device", "script_noteworthy");
  self.var_9c7bedc6374fb288 function_8810ac0683bd0982(&function_6868b02c376c0013);
  self.var_fb6e02d4a97fd296 = utility::getStruct(self.var_3f5f6ae3e1c65020.target, "targetname");
  self.var_fb6e02d4a97fd296 function_8810ac0683bd0982(&function_c762c4192a2c1345);
  self.var_d9fcc75d053c2bd9 = utility::getStructArray("g_spawn_tv", "script_noteworthy");
  function_62396f21369e40e5(self.var_d9fcc75d053c2bd9, &function_3d0cadfcc4ab3e7);
  self.var_528b6c08413c7b25 = utility::getStructArray("g_spawn_cutscene_zombie_spot", "script_noteworthy");
  self.var_5658840e3555464c = utility::getStruct("g_spawn_machine_power", "script_noteworthy");

  if(!isDefined(self.var_5658840e3555464c.scriptable)) {
    self.var_5658840e3555464c.scriptable = spawnscriptable("ztron_props_machine_power", self.var_5658840e3555464c.origin, self.var_5658840e3555464c.angles ?? (0, 0, 0));
  }

  self.var_5658840e3555464c.scriptable setscriptablepartstate("base", "base");
  self.var_b6f637fd12c5c686 = utility::getStructArray("g_spawn_explode_vfx", "script_noteworthy");
  self.var_c9c2ae1c68f4109d = utility::getStruct("silverback_arena_big_egg_begin_position", "targetname");
  self.var_7238d11376a2df89 = utility::getStruct("silverback_arena_big_egg_end_position", "targetname");
  thread function_b9ebf8998c5a3c00();
  thread function_b324ed4953be1371();
  thread function_d711e07650ddbcda();
  thread function_77f5d0b04d36bf65();
}

function function_53a5bb1262e3c0db() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 1) {
      level.ztron.var_4064026979f81a0c = &function_2d5f2aa6f4af9ccc;
    }
  }
}

function function_2d5f2aa6f4af9ccc(player) {
  level utility::waittill_any_timeout(6, "silverback_boss_fight_begin");
  namespace_e8cf454f51a4286b::function_cbcc1fc81c57144(player);
  level.ztron.var_4064026979f81a0c = undefined;
}

function silverback_arena_shutdown() {
  if(level.ztron.var_371903e5801e0e08) {
    level.ztron.var_e733dbd4ae561ad5 = undefined;
  }

  namespace_a9612201fa22447e::function_f5177e090dadd8f4(0);
  self notify(#"hash_9f9bc110e3ce69f2");
  level notify(#"silverback_intro_done");
  level notify(#"silverback_arena_shutdown");
  level notify(#"hash_3da687f7d8abd648");
  function_9ed92fa87a55881a();
  var_adde8d26347e76cc = self.intro.var_fd45c6efcce41ed9 && !self.intro.var_5992604331644eed;
  var_adde8d26347e76cc |= self.intro.var_41010d03f1dc5419 && !self.intro.var_141ffcbbc55fb82d;

  if(var_adde8d26347e76cc) {
    foreach(player in level.players) {
      player namespace_5dacfe5e65973b06::function_a9dd68a6d53566b0(0);
    }

    namespace_50e888b3bf11cfc3::function_b75a71ef33e0e6cc();
  }

  foreach(var_aaa45c50319285b0 in self.var_d9fcc75d053c2bd9) {
    if(isDefined(var_aaa45c50319285b0.scriptable)) {
      var_aaa45c50319285b0.scriptable freescriptable();
      var_aaa45c50319285b0.scriptable = undefined;
    }
  }

  if(isDefined(self.var_5658840e3555464c.scriptable)) {
    self.var_5658840e3555464c.scriptable freescriptable();
    self.var_5658840e3555464c.scriptable = undefined;
  }
}

function function_320ea8e672f0ef7a() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("mangler_hvt");
  level.ztron.var_37084fa69046d3b4 = 2;
  level.ztron.var_8c9b3f1f76d70867 = gettime() + 15000;
  level.ztron.var_cd3b78b45db638d8.var_e95772ef2aa376a0 = 1;
}

function function_27a69e93d3e28662() {
  level.ztron.var_cd3b78b45db638d8.var_e95772ef2aa376a0 = undefined;
  level.ztron.var_cd3b78b45db638d8 = undefined;
  level.ztron.var_37084fa69046d3b4 = undefined;
}

function function_c3fc9c1e76e63323() {
  time = gettime();

  if(level.ztron.var_37084fa69046d3b4 > 0 && time > level.ztron.var_8c9b3f1f76d70867) {
    level.ztron.var_8c9b3f1f76d70867 = time + 20000;
    level.ztron.var_37084fa69046d3b4--;
    return level.ztron.var_cd3b78b45db638d8;
  }
}

function private function_9d5f2d44e3d83103() {
  self notify(#"hash_5261992ef48788c1");
  self endon(#"hash_5261992ef48788c1");
  level thread namespace_e8cf454f51a4286b::function_9ee2b02a6c783a7e();
  level thread namespace_e8cf454f51a4286b::function_c9560777fa9a0b3();
  level thread namespace_e8cf454f51a4286b::function_731f8db476a347a0();
  level utility::waittill_any("silverback_arena_shutdown", "papaback_defeated", "ztron_game_is_over");
  level notify(#"hash_1cf1c429bb1c9a07");
}

function private function_39e32d39a03fdb9e() {
  self notify(#"hash_b69cc5009e390936");
  self endon(#"hash_b69cc5009e390936");

  if(getdvarint(@ "hash_3b47529494ea1388", 1) == 1) {
    level thread namespace_e8cf454f51a4286b::function_8948506f3660f658();
  }

  level utility::waittill_any("silverback_arena_shutdown", "papaback_defeated", "ztron_game_is_over");
  level utility::flag_clear("ztron_round_spawning");
  level utility::flag_set("ztron_round_over");
  wait 0.1;
  level thread namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
}

function private function_dd9c7d5ce4f852cc() {
  level endon(#"silverback_arena_shutdown");
  arena = level.ztron.var_9b6f9b0f3846ad94;
  intro = spawnStruct();
  intro.playerslots = utility::getStructArray("g_spawn_intro_player", "script_noteworthy");
  intro.camera = utility::getStruct("g_spawn_intro_camera", "script_noteworthy");
  intro.papaback = utility::getStruct("g_spawn_intro_papaback", "script_noteworthy");
  arena.intro = intro;
  level notify(#"hash_6e10644aced80b4d");
  function_62396f21369e40e5(arena.var_d9fcc75d053c2bd9, &function_d3c9a89fc947224e);
  namespace_50e888b3bf11cfc3::function_90951f3fca05e46a(intro.camera.origin, intro.camera.angles ?? (0, 0, 0));
  idx = 0;

  foreach(player in level.players) {
    if(!isalive(player) || player.ztron.respawning) {
      player namespace_5dacfe5e65973b06::function_5c03f61d421cb3ef(0, undefined, 0, 0);
    }

    playerspot = intro.playerslots[idx];
    player namespace_5dacfe5e65973b06::function_a9dd68a6d53566b0(1, playerspot.origin, playerspot.angles, 1);
    player.ignoreme = 1;
    idx++;
  }

  level thread namespace_8917829bec39bfe7::function_ad84e488fb9e61d4();
  org = utility::spawn_model("tag_origin", intro.papaback.origin + (0, 0, 1200), intro.papaback.angles);
  org thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "silverback_intro_done");
  org forcenetfieldhighlod(1);
  org setmoverantilagged(1);
  intro.org = org;
  var_e84a82609fb08eb1 = utility::spawn_model("tag_origin", intro.camera.origin, intro.camera.angles);
  var_e84a82609fb08eb1 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "silverback_intro_done");
  var_e84a82609fb08eb1 forcenetfieldhighlod(1);
  var_e84a82609fb08eb1 setmoverantilagged(1);
  intro.var_e84a82609fb08eb1 = var_e84a82609fb08eb1;

  foreach(player in level.players) {
    if(player.ztron.var_a98fd395d6cb8233) {
      player.ztron.var_a98fd395d6cb8233.origin = var_e84a82609fb08eb1.origin;
      player.ztron.var_a98fd395d6cb8233 linkTo(var_e84a82609fb08eb1);
      player.ztron.var_a98fd395d6cb8233 forcenetfieldhighlod(1);
    }
  }

  papaback = namespace_652a29c8f9370278::function_acee91c445fafd29(namespace_652a29c8f9370278::function_96eea0d09d5640d1("papaback"), org.origin, undefined, undefined, 1, 1);
  papaback notify(#"kill_think");
  papaback forceteleport(papaback.origin, org.angles);
  papaback thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "silverback_intro_done");
  papaback setCanDamage(0);
  papaback.var_9f4fae59ff4e962a = 1;
  papaback linkTo(org);
  papaback.var_132a6dac48ce006a = org;
  papaback.var_a522a6157753d0f8 = 1;
  papaback.ignoreme = 1;
  arena.intro.var_fd45c6efcce41ed9 = 1;
  arena.intro.var_5992604331644eed = 0;
  params = spawnStruct();
  params.var_d3159f3b100d13d1 = 1;
  params.var_8d30c9983768991 = 1;
  arena.var_a8a72dc4cc4696a9 = level namespace_bf36a39c10a995db::spawnitem(%"hash_6d23b44af54b9df0", arena.var_c9c2ae1c68f4109d.origin, 0, undefined, params);
  arena.var_a8a72dc4cc4696a9.angles = arena.var_c9c2ae1c68f4109d.angles;
  arena.var_a8a72dc4cc4696a9 notsolid();
  playFX(utility::getfx("lightning_b"), papaback.origin);
  wait 1;
  playFX(utility::getfx("lightning_strike"), papaback.origin);
  org moveTo(intro.papaback.origin, 0.5);
  org waittill(#"movedone");
  playFXOnTag(utility::getfx("lightning_ground"), papaback, "tag_origin");
  playFX(utility::getfx("papaback_intro"), org.origin + (0, 0, 12));
  wait 1;
  papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_625d688753f434fa", 1);
  wait 4;
  papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_482ac3a2a505924c", 1);
  wait 1;
  var_6e3e6d73096f5bd4 = 2;
  intro.papaback = utility::getStruct(intro.papaback.target, "targetname");
  org thread utility::function_8001268940441423(org.origin, intro.papaback.origin, (org.origin + intro.papaback.origin) / 2 + (0, 0, 1500), var_6e3e6d73096f5bd4, 1);
  org waittill(#"off_bezier_curve");
  wait 1;
  var_6e3e6d73096f5bd4 = 1.5;
  intro.papaback = utility::getStruct(intro.papaback.target, "targetname");
  org thread utility::function_8001268940441423(org.origin, intro.papaback.origin, (org.origin + intro.papaback.origin) / 2 + (0, 0, 1000), var_6e3e6d73096f5bd4, 1);
  org waittill(#"off_bezier_curve");
  wait 1;
  var_6e3e6d73096f5bd4 = 2;
  intro.camera = utility::getStruct(intro.camera.target, "targetname");
  intro.papaback = utility::getStruct(intro.papaback.target, "targetname");
  papaback unlink();
  papaback clearbtgoal(1);
  papaback namespace_716664f8e46a5c3f::function_83baeab9d0850baa(intro.papaback.origin, 1, 1, -1);
  papaback thread function_8c2954a80592e46c(intro.papaback.origin, squared(10));
  org moveTo(intro.papaback.origin, var_6e3e6d73096f5bd4);
  org rotateTo(intro.papaback.angles, var_6e3e6d73096f5bd4);
  var_e84a82609fb08eb1 moveTo(intro.camera.origin, var_6e3e6d73096f5bd4);
  var_e84a82609fb08eb1 rotateTo(intro.camera.angles, var_6e3e6d73096f5bd4);
  org waittill(#"movedone");
  wait 1;
  papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_482ac6a2a5059765", 1);
  wait 4;
  var_6e3e6d73096f5bd4 = 1;
  intro.camera = utility::getStruct(intro.camera.target, "targetname");
  intro.papaback = utility::getStruct(intro.papaback.target, "targetname");
  papaback clearbtgoal(1);
  waitframe();
  papaback namespace_716664f8e46a5c3f::function_83baeab9d0850baa(intro.papaback.origin, 1, 1, -1);
  papaback thread function_8c2954a80592e46c(intro.papaback.origin, squared(10));
  org moveTo(intro.papaback.origin, var_6e3e6d73096f5bd4);
  org rotateTo(intro.papaback.angles, var_6e3e6d73096f5bd4);
  var_e84a82609fb08eb1 moveTo(intro.camera.origin, var_6e3e6d73096f5bd4);
  var_e84a82609fb08eb1 rotateTo(intro.camera.angles, var_6e3e6d73096f5bd4);
  org waittill(#"movedone");
  arena.var_50b776fa1a9b22e2 notify(#"hash_19a50a87736dd9e6");
  wait 1;
  papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_482ac5a2a50595b2", 1);
  wait 4;
  arena.var_50b776fa1a9b22e2 notify(#"hash_19a50a87736dd9e6");
  intro.camera = utility::getStruct(intro.camera.target, "targetname");
  intro.papaback = utility::getStruct(intro.papaback.target, "targetname");
  papaback linkTo(org);
  org moveTo(intro.papaback.origin, var_6e3e6d73096f5bd4);
  org rotateTo(intro.papaback.angles, var_6e3e6d73096f5bd4);
  var_e84a82609fb08eb1 moveTo(intro.camera.origin, var_6e3e6d73096f5bd4);
  var_e84a82609fb08eb1 rotateTo(intro.camera.angles, var_6e3e6d73096f5bd4);
  org waittill(#"movedone");
  wait 1;
  papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_482ac0a2a5058d33", 1);
  wait 6;
  org moveTo(org.origin + (0, 0, 1000), var_6e3e6d73096f5bd4);
  namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(1);
  level notify(#"silverback_intro_done");

  foreach(player in level.players) {
    player namespace_5dacfe5e65973b06::function_a9dd68a6d53566b0(0);
    player.ignoreme = 0;
  }

  namespace_50e888b3bf11cfc3::function_b75a71ef33e0e6cc();
  level thread namespace_8fc6e0acc4895634::function_ed33fea23f0d8109(#"elec_pole", #"hash_8cebbcca8d2f6a77");
  level namespace_50e888b3bf11cfc3::function_517f03fc102b896d(1);
  wait 1;
  level namespace_50e888b3bf11cfc3::function_517f03fc102b896d(0);
  namespace_52aba2f352ef9408::function_52cbd62de5b033c9();
  arena.intro.var_5992604331644eed = 1;
}

function private function_8c2954a80592e46c(var_e1fffd959391cd79, distsq) {
  self notify(#"hash_a1442eda710d6a7d");
  self endon(#"hash_a1442eda710d6a7d");
  self endon(#"death", #"kill_think");
  self endon(#"near_goal_done");

  while(true) {
    if(isDefined(var_e1fffd959391cd79) && distancesquared(self.origin, var_e1fffd959391cd79) <= distsq) {
      self setbtgoalstationary(1);
      break;
    }

    wait 0.1;
  }
}

function private function_6cd2ca59c7eb4488() {
  wait 1;
  self notify(#"hash_653b80249d1a4aa");
}

function private function_12c72a5908908c49() {
  level endon(#"ztron_game_is_over", #"silverback_arena_shutdown");

  if(!isDefined(level.ztron.var_b275489e2025310b)) {
    level.ztron.var_b275489e2025310b = [];
  }

  level.ztron.var_b275489e2025310b[level.ztron.var_34443329fc6f108f] = gettime();
  level.ztron.var_9b6f9b0f3846ad94.papaback_defeated = 0;
  level.ztron.var_313fbf434fa126e9 = 1;

  foreach(player in level.players) {
    player.ztron.var_727e2da6b1dd717e = 0;
  }

  var_1a8d92d6ef268644 = 1 + level.ztron.var_34443329fc6f108f;

  overridecount = getdvarint(@ "hash_f96f700e95fc183f", 0);

  if(overridecount > 0) {
    var_1a8d92d6ef268644 = overridecount;
  }

  thread function_41f2257209115985();
  namespace_c6844df2197438db::function_ac1e49175da7897d("arenaEvent", "papabackSpawn", "silverback_arena");

  if(level.ztron.var_821569a51a0437ae) {
    level.ztron.var_5d66e2173c3de46f = 1;
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("papaback_coming");
    namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(level.ztron.dialogues["DOA_Boss_Fight"]);
    wait 6;
  } else {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("papaback_coming");
    namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(level.ztron.dialogues["DOA_Boss_Fight"]);
    wait 6;

    if(!level.ztron.var_9b6f9b0f3846ad94.var_9fc9518ce94ee645) {
      function_dd9c7d5ce4f852cc();
    } else {
      level.ztron.var_9b6f9b0f3846ad94.var_9fc9518ce94ee645 = undefined;
      level.ztron.var_9b6f9b0f3846ad94 thread function_6cd2ca59c7eb4488();
    }
  }

  level notify(#"silverback_boss_fight_begin");
  thread function_39e32d39a03fdb9e();
  thread function_9d5f2d44e3d83103();
  org = utility::spawn_model("tag_origin", (0, 0, 0), (0, 0, 0));
  org thread function_36239518d8da65f0(level, "silverback_arena_shutdown");
  var_455c9ca2d6de30ca = level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09;

  if(level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09.size > var_1a8d92d6ef268644) {
    var_455c9ca2d6de30ca = utility::array_random_slice(level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09, var_1a8d92d6ef268644);
  }

  var_92a94975fa69c75c = namespace_652a29c8f9370278::function_96eea0d09d5640d1("papaback");
  offsetz = (0, 0, 2000);

  for(index = 0; index < var_1a8d92d6ef268644; index++) {
    if(index != 0) {
      wait 10;
    }

    spot = var_455c9ca2d6de30ca[index % var_455c9ca2d6de30ca.size];
    enemy = function_47c86977a18df38b(level.players, spot.origin);
    papaback = namespace_652a29c8f9370278::function_77e1bf43b991b4a(var_92a94975fa69c75c, 1, spot.origin + offsetz, 0, undefined, enemy, undefined, level.ztron.var_9b6f9b0f3846ad94, undefined, -1, 1, 1);
    direction = enemy.origin - spot.origin;
    org.angles = vectortoangles(enemy.origin - spot.origin);
    org.origin = spot.origin + offsetz;

    if(isDefined(papaback)) {
      papaback notify(#"kill_think");
      papaback.var_9f4fae59ff4e962a = 1;
      papaback.ignoreme = 1;
      papaback.var_a522a6157753d0f8 = 1;
      papaback.favoriteenemy = undefined;
      papaback clearenemy();
      papaback setCanDamage(0);
      waitframe();
      papaback linkTo(org);
    }

    org moveTo(spot.origin, 1);
    org waittill(#"movedone");

    if(papaback) {
      papaback unlink();
      papaback.var_9f4fae59ff4e962a = 0;
      papaback.ignoreme = 0;
      papaback.var_a522a6157753d0f8 = 0;
      papaback.favoriteenemy = enemy;
      papaback setCanDamage(1);
      papaback thread namespace_4f6b9f859d8abc98::function_45a5c0855d20494b();
      papaback.var_63c94fe1b2260b34 = 1;
      papaback.var_818c06f9a89fb0ba = 1;
      papaback callback::add(#"on_ai_killed", &function_d36ca5233bad0ed4);
    }

    if(isDefined(org)) {
      playFXOnTag(utility::getfx("lightningStrike"), org, "tag_origin");
      earthquake(0.5, 0.75, org.origin, 1000);
      wait 1;
      playFXOnTag(utility::getfx("lightningStrike"), org, "tag_origin");
      earthquake(0.5, 0.75, org.origin, 1000);
    }
  }

  org delete();
  level.ztron.var_9b6f9b0f3846ad94 thread function_60db5829bbfcc564();

  while(level.ztron.var_d413a701800b94d2.size > 0) {
    wait 1;
  }

  level.ztron.var_313fbf434fa126e9 = 0;
  level notify(#"papaback_defeated");
  level.ztron.var_9b6f9b0f3846ad94.papaback_defeated = 1;
  level notify(#"round_over");

  if(level.ztron.var_821569a51a0437ae) {
    namespace_a9612201fa22447e::function_ce37a481d70a78ed();
  }

  foreach(player in level.players) {
    player namespace_267e59850acfe020::function_db28e178f81942b2();
  }

  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("papaback_defeated");

  if(level.ztron.var_821569a51a0437ae) {
    wait 2;
    room = level.ztron.var_9b6f9b0f3846ad94;

    foreach(spot in room.var_874d3c7a88b07857) {
      spot notify(#"destroy_hazard");
    }

    level notify(#"hash_6e10644aced80b4d");
    level.ztron.var_ff5202686403351d = function_5713d46873b29625(level.ztron.var_ff5202686403351d);
    room function_9ed92fa87a55881a();

    foreach(player in level.players) {
      player namespace_5dacfe5e65973b06::function_9aa1bbdc9d266832(1);
    }

    level notify(#"hash_525cad6890266ebd");
    function_1b866de0c5185f5a();

    for(round = 0; round < 2; round++) {
      for(i = 0; i <= 3; i++) {
        level thread function_13cf08b0ac9e70da();
        wait 1;
      }

      wait 10;
    }

    return;
  }

  namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(level.ztron.dialogues["DOA_Slayer_Victory"]);
  wait 6.5;
  level.ztron.var_9b6f9b0f3846ad94.var_a8a72dc4cc4696a9 thread function_fd6f81e71bf70a88();
  level namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(1);
  wait 0.5;
  room = level.ztron.var_9b6f9b0f3846ad94;

  foreach(spot in room.var_874d3c7a88b07857) {
    spot notify(#"destroy_hazard");
  }

  level notify(#"hash_6e10644aced80b4d");
  level.ztron.var_ff5202686403351d = function_5713d46873b29625(level.ztron.var_ff5202686403351d);
  namespace_fc6a66b92e03bbb8::function_9704785874515afe("Sunny");
  namespace_fc6a66b92e03bbb8::function_65f469a70e3d9a68();
  level thread function_1cb476dccdba4292();
  room function_9ed92fa87a55881a();
  level namespace_52aba2f352ef9408::function_52cbd62de5b033c9();

  if(level.ztron.var_371903e5801e0e08) {
    foreach(player in level.players) {
      player namespace_5dacfe5e65973b06::function_9aa1bbdc9d266832(1);
    }
  } else if(!level.ztron.var_95d8c7a469393957) {
    var_eeec243ecd6e48a4 = utility::getStruct("silverback_arena_slayerMart", "targetname");

    if(isDefined(var_eeec243ecd6e48a4)) {
      level thread namespace_ddd5a5669abed3a6::function_148cea3ddc1d8653(var_eeec243ecd6e48a4, (0, 0, 0), 0, 0, 300);
    }

    foreach(player in level.players) {
      player namespace_a9612201fa22447e::function_f7e6c4641e827bf8(1);
    }
  }

  for(round = 0; round < 2; round++) {
    for(i = 0; i <= 3; i++) {
      level thread function_13cf08b0ac9e70da();
      wait 1;
    }

    wait 10;
  }

  level notify(#"hash_525cad6890266ebd");
  function_1b866de0c5185f5a();
}

function function_1cb476dccdba4292() {
  self notify(#"hash_747c8439c6d70d44");
  self endon(#"hash_747c8439c6d70d44");
  level endon(#"ztron_game_is_over", #"silverback_arena_shutdown");
  level.ztron.var_1729f8d362aa04bf = 1;
  level waittill(#"teleporter_being_opened");
  wait 6;

  if(!level.ztron.var_371903e5801e0e08) {
    level.ztron.var_1729f8d362aa04bf = undefined;
    level thread namespace_e8cf454f51a4286b::function_9dab0d1667a2eadc(level.ztron.currentarena, 0);
  }
}

function private function_fd6f81e71bf70a88() {
  level endon(#"ztron_game_is_over", #"silverback_arena_shutdown");
  wait 1;
  self moveTo(level.ztron.var_9b6f9b0f3846ad94.var_7238d11376a2df89.origin + (0, 0, 20), 0.5);
  self rotateTo(self.angles + (0, 50, 50), 0.5);
  wait 0.5;
  self physicslaunchserver(self.origin, (0, 0, 5));
  var_5063d9be8b49fffd = randomfloatrange(10, 12);
  thread namespace_4e36c859ad6a5d59::function_11b925d295f56c6(var_5063d9be8b49fffd);
  self solid();
  wait var_5063d9be8b49fffd;
  level thread function_f359782b8832e77a(self.origin);
  params = spawnStruct();
  params.overridelifetime = 9999;
  params.scale = 1.5;

  if(!isDefined(params.launchforce)) {
    params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 100);
  }

  gems = randomintrange(12, 15);
  namespace_bf36a39c10a995db::function_d0a061baefd87906(self.origin, gems, 30, undefined, params);
}

function private function_f359782b8832e77a(origin) {
  level endon(#"ztron_game_is_over", #"silverback_arena_shutdown");

  if(!isDefined(origin)) {
    origin = level.ztron.var_9b6f9b0f3846ad94.var_7238d11376a2df89.origin + (0, 0, 20);
  }

  var_d55124f6e49046b3 = origin + (randomintrange(-10, 10), randomintrange(-10, 10), 0);
  playFX(utility::getfx("ztron_egg_hatching_fireworks"), var_d55124f6e49046b3);
  wait 0.5;
  var_d55124f6e49046b3 = origin + (randomintrange(-10, 10), randomintrange(-10, 10), 0);
  playFX(utility::getfx("ztron_egg_hatching_fireworks"), var_d55124f6e49046b3);
  wait 0.5;
  var_d55124f6e49046b3 = origin + (randomintrange(-10, 10), randomintrange(-10, 10), 0);
  playFX(utility::getfx("ztron_egg_hatching_fireworks"), var_d55124f6e49046b3);
  wait 0.5;
  var_d55124f6e49046b3 = origin + (randomintrange(-10, 10), randomintrange(-10, 10), 0);
  playFX(utility::getfx("ztron_egg_hatching_fireworks"), var_d55124f6e49046b3);
}

function private function_41f2257209115985() {
  level.ztron.var_9b6f9b0f3846ad94.var_f3d2bdcb7cafb15b = 22 + level.players.size * 4;
  namespace_652a29c8f9370278::function_c432c192a10985ad("mimic");
  namespace_652a29c8f9370278::function_c432c192a10985ad("disciple");
  namespace_652a29c8f9370278::function_c432c192a10985ad("amalgam");
  namespace_652a29c8f9370278::function_c432c192a10985ad("mangler");
  namespace_652a29c8f9370278::function_c432c192a10985ad("ghoul");
  namespace_652a29c8f9370278::function_c432c192a10985ad("elder_disciple");
  namespace_652a29c8f9370278::function_c432c192a10985ad("mangler_hvt");
  namespace_652a29c8f9370278::function_c432c192a10985ad("mannequin");
}

function private function_1b866de0c5185f5a() {
  namespace_652a29c8f9370278::function_103f4348c83c32ce("mimic");
  namespace_652a29c8f9370278::function_103f4348c83c32ce("disciple");
  namespace_652a29c8f9370278::function_103f4348c83c32ce("amalgam");
  namespace_652a29c8f9370278::function_103f4348c83c32ce("mangler");
  namespace_652a29c8f9370278::function_103f4348c83c32ce("ghoul");
  namespace_652a29c8f9370278::function_103f4348c83c32ce("elder_disciple");
  namespace_652a29c8f9370278::function_103f4348c83c32ce("mangler_hvt");
  namespace_652a29c8f9370278::function_103f4348c83c32ce("mannequin");
}

function function_863b1ea6b2c7cb07(var_1b2f4c181924da43) {
  self endon(#"stop_sound");
  self.var_5adad74c3e93469f = [];

  while(true) {
    level waittill(var_1b2f4c181924da43, item);
    self.var_5adad74c3e93469f[self.var_5adad74c3e93469f.size] = item.entity;
    item thread function_ea1ed9f7ac69333(self);
  }
}

function function_13cf08b0ac9e70da() {
  spot = level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09[randomint(level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09.size)];
  params = spawnStruct();
  params.playloopsound = 0;
  var_d37c6b2d31ac0b43 = "spotEnt" + namespace_bf36a39c10a995db::function_455e0473ac09c74f();
  spotEnt = utility::spawn_model("tag_origin", spot.origin, spot.angles);
  spotEnt thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "silverback_arena_shutdown");
  spotEnt thread function_863b1ea6b2c7cb07(var_d37c6b2d31ac0b43);

  if(level.ztron.var_371903e5801e0e08 || level.ztron.var_95d8c7a469393957 || level.ztron.var_821569a51a0437ae) {
    function_3f033ee11f9747fc(spot.origin, 50, 128, undefined, params, var_d37c6b2d31ac0b43, level.ztron.var_821569a51a0437ae ? % "hash_503dd11fa661e43a" : undefined);
  } else {
    namespace_bf36a39c10a995db::function_d3d82aa8c393b166(spot.origin, 50, 196, undefined, params, var_d37c6b2d31ac0b43);
  }

  spotEnt thread function_95d52686c6241b86();
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_money_lp", undefined, spotEnt);
}

function private function_3f033ee11f9747fc(origin, numitems, offset = 256, spawnoptions = undefined, params = undefined, var_1b2f4c181924da43, spawnlist = % "hash_3d72707d65e0f392") {
  spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(origin);
  itemnames = common_item::function_e36125b8d87d8baf(spawnlist, numitems);

  foreach(itemname in itemnames) {
    namespace_bf36a39c10a995db::function_af944a15bb37bdc9(itemname, origin, offset, spawnoptions, params, var_1b2f4c181924da43);
  }
}

function function_95d52686c6241b86() {
  self waittill(#"stop_sound");
  self delete();
}

function function_ea1ed9f7ac69333(spotEnt) {
  spotEnt endon(#"stop_sound", #"death");
  utility::waittill_any("picked_up", "death");
  spotEnt.var_5adad74c3e93469f = arrayremove(spotEnt.var_5adad74c3e93469f, self);
  spotEnt.var_5adad74c3e93469f = function_5713d46873b29625(spotEnt.var_5adad74c3e93469f);

  if(isDefined(spotEnt) && spotEnt.var_5adad74c3e93469f.size == 0) {
    namespace_c6844df2197438db::function_7f6675ec960961b3(spotEnt);
    spotEnt notify(#"stop_sound");
  }
}

function function_d36ca5233bad0ed4(params) {
  origin = self.origin;
  level thread namespace_bf36a39c10a995db::function_d0a061baefd87906(origin, 20);
}

function function_1e2909fbd10e3457(var_e1acf5dd2f719b25) {
  ents = [];

  foreach(ent in var_e1acf5dd2f719b25) {
    if(isDefined(ent.var_b75583eb2226ad95)) {
      ents[ents.size] = ent;
    }
  }

  return ents;
}

function function_b324ed4953be1371() {
  self endon(#"hash_9f9bc110e3ce69f2");

  while(true) {
    platform = self.var_fb6e02d4a97fd296;
    Device = self.var_9c7bedc6374fb288;
    fire = self.var_50b776fa1a9b22e2;

    if(!(isDefined(platform) && isDefined(Device)) || platform.var_9b0b711498d8d1bf || Device.ismoving) {
      wait 0.1;
      continue;
    }

    if(platform.var_b8bfcbd68a9116d0) {
      if(!isDefined(platform.var_7a34b56aab7fde9c)) {
        platform.var_7a34b56aab7fde9c = platform.var_56e09312cc38730e;
      }

      platform.var_56e09312cc38730e = platform.var_7a34b56aab7fde9c * 20;
    } else {
      platform.var_56e09312cc38730e = platform.var_7a34b56aab7fde9c ?? platform.var_56e09312cc38730e;
    }

    if(platform.var_3549aec585a41b8a) {
      var_204e55563508bfe9 = platform.model.angles;
      fireangles = fire.model.angles;
      var_5efcc96e60235f5f = var_204e55563508bfe9[1];
      maxyaw = platform.maxyaw;
      var_113d0c7872b8f260 = platform.var_56e09312cc38730e * level.framedurationseconds;
      var_a1bbc977985bfee9 = maxyaw - var_5efcc96e60235f5f;
      var_9b0b711498d8d1bf = 0;

      if(abs(var_113d0c7872b8f260) > abs(var_a1bbc977985bfee9)) {
        var_9b0b711498d8d1bf = 1;
        var_113d0c7872b8f260 = var_a1bbc977985bfee9;
        var_1bc08029af429f4c = maxyaw;
      } else {
        var_1bc08029af429f4c = var_5efcc96e60235f5f + var_113d0c7872b8f260;
      }

      platform.model rotateTo((var_204e55563508bfe9[0], var_1bc08029af429f4c, var_204e55563508bfe9[2]), level.framedurationseconds);
      fire.model rotateTo((fireangles[0], fireangles[1] + var_113d0c7872b8f260, fireangles[2]), level.framedurationseconds);
      platform.model waittill(#"rotatedone");

      if(var_9b0b711498d8d1bf) {
        platform.var_9b0b711498d8d1bf = 1;
        platform.var_3549aec585a41b8a = 0;
        self notify(#"hash_da5720c4cbf8509");
      }

      continue;
    }

    waitframe();
  }
}

function private function_60db5829bbfcc564() {
  level endon(#"papaback_defeated", #"ztron_game_is_over", #"silverback_arena_shutdown");
  self endon(#"hash_9f9bc110e3ce69f2", #"hash_653b80249d1a4aa");
  var_ba2284343363a180 = 0;

  while(level.ztron.var_d413a701800b94d2.size > 0 && var_ba2284343363a180 < 2) {
    self waittill(#"hash_da5720c4cbf8509");
    var_ba2284343363a180++;

    foreach(papaback in level.ztron.var_d413a701800b94d2) {
      if(var_ba2284343363a180 == 1) {
        papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("papaback_g_spawn_1"));
        continue;
      }

      if(var_ba2284343363a180 == 2) {
        papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("papaback_g_spawn_2"));
        continue;
      }

      break;
    }
  }
}

function function_d711e07650ddbcda() {
  self endon(#"hash_9f9bc110e3ce69f2");

  while(true) {
    platform = self.var_fb6e02d4a97fd296;
    Device = self.var_9c7bedc6374fb288;

    if(!(isDefined(Device) && isDefined(platform)) || platform.var_9b0b711498d8d1bf || Device.ismoving) {
      wait 0.1;
      continue;
    }

    var_e1acf5dd2f719b25 = getentarrayinradius(undefined, undefined, Device.origin, Device.radius);
    var_e1acf5dd2f719b25 = function_1e2909fbd10e3457(var_e1acf5dd2f719b25);

    if(var_e1acf5dd2f719b25.size > 0) {
      self.var_fb6e02d4a97fd296.var_3549aec585a41b8a = 1;
    } else {
      self.var_fb6e02d4a97fd296.var_3549aec585a41b8a = 0;
    }

    if(platform.var_b8bfcbd68a9116d0) {
      self.var_fb6e02d4a97fd296.var_3549aec585a41b8a = 1;
    }

    waitframe();
  }
}

function private function_b131706f90346baf(var_6e3d5d1154b83f93, speed = undefined) {
  dist = distance(self.model.origin, var_6e3d5d1154b83f93);
  speed = speed ?? self.speed;
  movetime = dist / speed;
  assert(movetime >= 0);

  if(movetime > level.framedurationseconds) {
    self.model moveTo(var_6e3d5d1154b83f93, movetime);
    self.ismoving = 1;
    self.model waittill(#"movedone");
    self.ismoving = 0;
  }
}

function private function_42740e2637c63c52() {
  platform = self.var_fb6e02d4a97fd296;
  Device = self.var_9c7bedc6374fb288;

  if(isDefined(platform.target)) {
    var_ce354c2547ad43c7 = utility::getStruct(platform.target, "targetname");
  }

  if(isDefined(Device.target)) {
    var_b5140ad95613bf4d = utility::getStruct(Device.target, "targetname");
  }

  self.var_fb6e02d4a97fd296 = var_ce354c2547ad43c7;
  self.var_9c7bedc6374fb288 = var_b5140ad95613bf4d;

  if(!(isDefined(var_ce354c2547ad43c7) && isDefined(var_b5140ad95613bf4d))) {
    return false;
  }

  self.var_fb6e02d4a97fd296 function_c762c4192a2c1345();
  self.var_9c7bedc6374fb288 function_6868b02c376c0013();
  return true;
}

function private function_62396f21369e40e5(spots, var_cf9b677c5171ea1a) {
  foreach(spot in spots) {
    spot thread[[var_cf9b677c5171ea1a]]();
  }
}

function private function_8810ac0683bd0982(var_2a01456b6c2e488f) {
  for(spot = self; isDefined(spot); spot = var_66cf7c936b46767) {
    spot[[var_2a01456b6c2e488f]]();
    var_66cf7c936b46767 = undefined;

    if(isDefined(spot.target)) {
      var_66cf7c936b46767 = utility::getStruct(spot.target, "targetname");
    }
  }
}

function private function_d3c9a89fc947224e() {
  if(isDefined(self.scriptable)) {
    self.scriptable setscriptablepartstate("screen", "on");
  }
}

function private function_6b2ca628507ec638() {
  if(isDefined(self.scriptable)) {
    self.scriptable setscriptablepartstate("screen", "g_spawn");
  }
}

function private function_bd0889d3cfc3c604() {
  if(isDefined(self.scriptable)) {
    self.scriptable setscriptablepartstate("screen", "dmg");
  }
}

function private function_3d0cadfcc4ab3e7() {
  if(!isDefined(self.scriptable)) {
    self.scriptable = spawnscriptable("ztron_props_tv_01", self.origin, self.angles);
  }

  self.scriptable setscriptablepartstate("screen", "off");
}

function private function_dc633df4ff5ffb08() {
  return self.ismoving;
}

function private function_86b2f8d35fe798c5() {
  return self.var_3549aec585a41b8a;
}

function private function_42c7c2bbc85ce94e(statefunc, var_7ac7f33d2107a785) {
  self notify(#"hash_98cb9aad23309c6f");
  self endon(#"hash_98cb9aad23309c6f");

  if(!isDefined(self.model)) {
    return;
  }

  self.model endon(#"death");
  state = undefined;

  while(true) {
    newstate = self[[statefunc]]();

    if(isDefined(newstate) && newstate != state) {
      state = newstate;

      if(state) {
        namespace_c6844df2197438db::function_877f67a87f79e14d(var_7ac7f33d2107a785, undefined, self.model);
      } else {
        namespace_c6844df2197438db::function_7f6675ec960961b3(self.model);
      }
    }

    waitframe();
  }
}

function private function_b9a2910a049c5d11() {
  self.speed = 100;
  self.radius = 5;
  self.ismoving = 0;

  if(!self.model) {
    self.model = utility::spawn_model("sat_zm_train_gear_tnt", self.origin, self.angles ?? (0, 0, 0));
    thread function_42c7c2bbc85ce94e(&function_dc633df4ff5ffb08, "ztron_cart_moving_loop");
    self.model function_36239518d8da65f0(level, "silverback_arena_shutdown");
    self.model hide();
    return;
  }

  self.model.origin = self.origin;
  self.model.angles = self.angles ?? (0, 0, 0);
  self.model hide();
}

function private function_c762c4192a2c1345() {
  self.var_9b0b711498d8d1bf = 0;
  self.var_3549aec585a41b8a = 0;
  self.var_56e09312cc38730e = 17;
  self.radius = 64;

  self.var_b8bfcbd68a9116d0 = 0;

  args = strtok(self.script_noteworthy, ";");
  self.maxyaw = int(args[0]);
  self.duration = float(args[1] ?? 10);
  var_113d0c7872b8f260 = self.maxyaw - self.angles[1];

  if(self.duration != 0) {
    self.var_56e09312cc38730e = var_113d0c7872b8f260 / self.duration;
  }

  if(!self.model) {
    self.model = utility::spawn_model("sat_zm_train_gear", self.origin, self.angles ?? (0, 0, 0));
    thread function_42c7c2bbc85ce94e(&function_86b2f8d35fe798c5, "ztron_platform_rotation_loop");
    self.model function_36239518d8da65f0(level, "silverback_arena_shutdown");
    return;
  }

  self.model.angles = self.angles ?? (0, 0, 0);
}

function private function_74607a4025ee0755() {
  if(!isDefined(self.objectiveindex)) {
    objectiveindex = objidpoolmanager::requestobjectiveid();
    objectiveicon = "ui_icon_ztron_question_mark";

    if(objectiveindex != -1) {
      origin = self.var_fb6e02d4a97fd296.origin + (0, 0, 64);
      objidpoolmanager::objective_add_objective(objectiveindex, "current", origin, objectiveicon);
      objidpoolmanager::update_objective_setbackground(objectiveindex, 1);
      objidpoolmanager::objective_set_play_intro(objectiveindex, 0);
      objidpoolmanager::objective_set_play_outro(objectiveindex, 0);
      objidpoolmanager::objective_playermask_showtoall(objectiveindex);
      objidpoolmanager::objective_showdistance(objectiveindex, 0);
    }

    self.objectiveindex = objectiveindex;
  }
}

function private function_9ed92fa87a55881a() {
  if(isDefined(self.objectiveindex)) {
    objidpoolmanager::returnobjectiveid(self.objectiveindex);
    self.objectiveindex = undefined;
  }
}

function private function_6868b02c376c0013() {
  self.radius = 32;
  self.speed = 10;
  self.var_2e1e0190c3902e49 = self.origin + (0, 0, -20);
  self.ismoving = 0;

  if(!self.model) {
    self.model = utility::spawn_model("sat_zm_ztron_props_treasure_chest_small_02_base", self.var_2e1e0190c3902e49, self.angles ?? (0, 0, 0));
    self.model function_36239518d8da65f0(level, "silverback_arena_shutdown");
    return;
  }

  self.model.origin = self.var_2e1e0190c3902e49;
}

function private function_b9ebf8998c5a3c00() {
  self endon(#"hash_9f9bc110e3ce69f2");
  fire = self.var_50b776fa1a9b22e2;
  fire waittill(#"hash_19a50a87736dd9e6");
  fire.model show();
  fire function_b131706f90346baf(self.var_3f5f6ae3e1c65020.origin, 200);
  fire waittill(#"hash_19a50a87736dd9e6");

  while(true) {
    fire function_b131706f90346baf(self.var_fb6e02d4a97fd296.origin, self.speed);
    self.var_9c7bedc6374fb288 function_b131706f90346baf(self.var_9c7bedc6374fb288.origin);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_platform_trigger_activated_oneshot", self.var_9c7bedc6374fb288.origin);
    function_74607a4025ee0755();

    while(!self.var_fb6e02d4a97fd296.var_9b0b711498d8d1bf) {
      waitframe();
    }

    function_9ed92fa87a55881a();
    self.var_9c7bedc6374fb288 thread function_b131706f90346baf(self.var_9c7bedc6374fb288.var_2e1e0190c3902e49);
    success = function_42740e2637c63c52();

    if(!success) {
      self.var_fb6e02d4a97fd296 = undefined;
      break;
    }
  }

  fire function_b131706f90346baf(self.var_9cac20d45c392c34.origin);
  self notify(#"hash_653b80249d1a4aa");
}

function private function_7a6191e5570c68f2() {
  self endon(#"hash_9f9bc110e3ce69f2");

  while(true) {
    if(level.ztron.var_d413a701800b94d2.size > 0) {
      foreach(papaback in level.ztron.var_d413a701800b94d2) {
        if(!papaback.var_9f4fae59ff4e962a) {
          self notify(#"hash_19a50a87736dd9e6");
        }
      }
    }

    waitframe();
  }

  self waittill(#"movedone");
  wait 5;
  self notify(#"hash_19a50a87736dd9e6");
}

function private function_4dfe5e6ed63ab168(room) {
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_a3a559eacfbd1c61", 1);
  var_a64236026c1a3b96 = [];

  foreach(spot in room.var_528b6c08413c7b25) {
    if(isDefined(spot.zombie)) {
      var_a64236026c1a3b96[var_a64236026c1a3b96.size] = spot.zombie;
    }
  }

  var_7a3ad8d868e10599 = utility::array_random(var_a64236026c1a3b96);

  if(isDefined(var_7a3ad8d868e10599)) {
    var_7a3ad8d868e10599 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_afea4ffb1fd12db8", 1);
  }

  if(randomint(100) == 0) {
    namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_a91805b5ce7bcbee");
  }
}

function private function_77f5d0b04d36bf65() {
  self notify(#"hash_aa790e405c8ea623");
  self endon(#"hash_aa790e405c8ea623");
  self endon(#"hash_9f9bc110e3ce69f2");
  self waittill(#"hash_653b80249d1a4aa");

  if(getdvarint(@ "hash_152669ad017e3da5", 0)) {
    return;
  }

  foreach(papaback in level.ztron.var_d413a701800b94d2) {
    papaback.var_9f4fae59ff4e962a = 1;
  }

  var_582f00ab9ff2409c = 1;

  while(var_582f00ab9ff2409c) {
    var_582f00ab9ff2409c = 0;

    foreach(papaback in level.ztron.var_d413a701800b94d2) {
      if(isDefined(papaback.var_8f4989d3019a0ab5)) {
        var_582f00ab9ff2409c = 1;
        break;
      }
    }

    waitframe();
  }

  if(level.ztron.var_d413a701800b94d2.size == 0) {
    return;
  }

  level utility::flag_set("ztron_round_paused");
  level notify(#"hash_1cf1c429bb1c9a07");

  if(!isDefined(self.intro)) {
    self.intro = spawnStruct();
  }

  intro = self.intro;
  intro.var_41010d03f1dc5419 = 1;
  intro.var_141ffcbbc55fb82d = 0;
  intro.var_7f900a4af1c4a075 = utility::getStruct("g_spawn_cutscene_camera", "script_noteworthy");
  intro.var_1e061abeaeb0c42d = utility::getStruct("g_spawn_cutscene_papaback", "script_noteworthy");
  namespace_50e888b3bf11cfc3::function_90951f3fca05e46a(intro.var_7f900a4af1c4a075.origin, intro.var_7f900a4af1c4a075.angles ?? (0, 0, 0));
  idx = 0;

  foreach(player in level.players) {
    if(!isalive(player) || player.ztron.respawning) {
      player namespace_5dacfe5e65973b06::function_5c03f61d421cb3ef(0, undefined, 0, 0);
    }

    player namespace_5dacfe5e65973b06::function_a9dd68a6d53566b0(1, player.origin, player.angles, 1);
    player.ignoreme = 1;
    idx++;
  }

  level notify(#"hash_6e10644aced80b4d");
  level thread namespace_8917829bec39bfe7::function_c172adbbf64d3c04();

  foreach(papaback in level.ztron.var_d413a701800b94d2) {
    papaback notify(#"kill_think");
    papaback.var_d55c1ff8b9d0c2a5 = 1;
    papaback setCanDamage(0);
    papaback.var_a522a6157753d0f8 = 1;
    papaback.ignoreme = 1;
    papaback clearenemy();
    papaback.favoriteenemy = undefined;
  }

  foreach(spot in self.var_528b6c08413c7b25) {
    thread function_70f81072e01ba4f0(spot);
  }

  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    zombie setbtgoalstationary(1);
  }

  waitframe();
  var_92402436b95fa8aa = level.ztron.var_d413a701800b94d2[0];
  var_478181635bdc6484 = level.players[0];
  org = utility::spawn_model("tag_origin", intro.var_1e061abeaeb0c42d.origin + (0, 0, 2000), intro.var_1e061abeaeb0c42d.angles);
  org.var_b998acfa4226415f = var_92402436b95fa8aa.origin;
  org thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "silverback_cutscene_done");
  org forcenetfieldhighlod(1);
  org setmoverantilagged(1);
  var_92402436b95fa8aa linkTo(org);
  var_6e3e6d73096f5bd4 = 2;
  org moveTo(intro.var_1e061abeaeb0c42d.origin, var_6e3e6d73096f5bd4);
  org rotateTo(intro.var_1e061abeaeb0c42d.angles, var_6e3e6d73096f5bd4);
  org waittill(#"movedone");
  var_92402436b95fa8aa unlink();
  var_92402436b95fa8aa forceteleport(org.origin, (0, 0, 0));
  function_62396f21369e40e5(self.var_d9fcc75d053c2bd9, &function_6b2ca628507ec638);
  wait 1;
  var_92402436b95fa8aa function_4dfe5e6ed63ab168(self);
  wait 4;
  function_62396f21369e40e5(self.var_d9fcc75d053c2bd9, &function_bd0889d3cfc3c604);

  if(self.var_b6f637fd12c5c686.size > 0) {
    namespace_c6844df2197438db::function_877f67a87f79e14d("nuke_explo_OS", self.var_9cac20d45c392c34.origin);

    foreach(vfx in self.var_b6f637fd12c5c686) {
      playFX(utility::getfx("ztron_nuke"), vfx.origin);
    }
  }

  if(isDefined(self.var_5658840e3555464c.scriptable)) {
    self.var_5658840e3555464c.scriptable setscriptablepartstate("base", "dmg");
  }

  waitframe();
  var_478181635bdc6484 thread namespace_a6a7fe92789f4ad9::function_d7254a2808777058(var_92402436b95fa8aa.origin, 0);
  wait 2;
  namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(1);
  level utility::flag_clear("ztron_round_paused");
  thread function_9d5f2d44e3d83103();

  foreach(papaback in level.ztron.var_d413a701800b94d2) {
    var_2383d913cfed906d = int(papaback.maxhealth / 2);

    if(papaback.health < var_2383d913cfed906d) {
      papaback.health = var_2383d913cfed906d;
    }

    papaback clearbtgoal(1);
    papaback setCanDamage(1);
    papaback.var_9f4fae59ff4e962a = 0;
    papaback.var_a522a6157753d0f8 = 0;
    papaback.ignoreme = 0;
    papaback thread namespace_4f6b9f859d8abc98::function_45a5c0855d20494b();
  }

  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    zombie clearbtgoal(1);
  }

  waitframe();

  foreach(papaback in level.ztron.var_d413a701800b94d2) {
    papaback notify(#"hash_99ea6cbcbe16f61d");
  }

  foreach(player in level.players) {
    player namespace_5dacfe5e65973b06::function_a9dd68a6d53566b0(0);
    player.ignoreme = 0;
  }

  namespace_50e888b3bf11cfc3::function_b75a71ef33e0e6cc();
  level thread namespace_8fc6e0acc4895634::function_ed33fea23f0d8109(#"elec_pole", #"hash_8cebbcca8d2f6a77");
  level namespace_50e888b3bf11cfc3::function_517f03fc102b896d(1);
  wait 1;
  level namespace_50e888b3bf11cfc3::function_517f03fc102b896d(0);
  namespace_52aba2f352ef9408::function_52cbd62de5b033c9();
  level notify(#"silverback_cutscene_done");
  self.intro.var_141ffcbbc55fb82d = 1;
}

function private function_70f81072e01ba4f0(spot) {
  zombie = namespace_652a29c8f9370278::function_acee91c445fafd29(namespace_652a29c8f9370278::function_96eea0d09d5640d1("basic_zombie"), spot.origin, undefined, undefined, 1, 1);

  if(isDefined(zombie)) {
    spot.zombie = zombie;
    zombie thread function_36239518d8da65f0(level, "silverback_cutscene_done");
    waitframe();
    zombie forceteleport(spot.origin, spot.angles);
  }
}

function function_a1d99739234e0c42() {
  return level.ztron.var_9b6f9b0f3846ad94.var_9c7bedc6374fb288;
}

function function_2ced03c47701383() {
  return level.ztron.var_9b6f9b0f3846ad94.var_fb6e02d4a97fd296;
}

function function_4f00ab44ee2270b8() {
  return level.ztron.var_9b6f9b0f3846ad94.var_50b776fa1a9b22e2;
}

function private function_732a771cea5f8730() {
  level endon(#"ztron_game_is_over");
  level waittill(#"waiting_on_arena_completed");

  if(level.ztron.var_9b6f9b0f3846ad94.papaback_defeated && !level.ztron.var_371903e5801e0e08 && !(getdvarint(@ "hash_3da4a2c69a4d44d1", 0) == 1)) {
    level notify(#"kill_bgb_machine");
    namespace_a9612201fa22447e::function_e871c2190f0db007("sat_ztron_outro", 0, undefined, 1);
    level utility::waittill_notify_or_timeout("bink_complete", 30);
    namespace_a9612201fa22447e::function_bddb5fe817c432f1();
  }

  if(level.ztron.var_371903e5801e0e08) {
    thread namespace_609fd939f61b7ae1::endgame(namespace_52aba2f352ef9408::function_aff0434b226c0f6d(), game["end_reason"]["mp_faction_success"]);
    return;
  }

  level notify(#"hash_18198cb75d8aea2e");
}

function function_89309da58cd456d7(arenaid) {
  level.ztron.var_7bccdb18d1ded9f2 = 1;

  foreach(player in level.players) {
    player.ztron.var_821569a51a0437ae.var_f46ce1edc06a1312++;
  }

  wait 8;

  if(level.ztron.var_3ec5e0368fd535e4 && level.ztron.var_7bccdb18d1ded9f2) {
    if(isDefined(level.ztron.var_65e2da2977d085ff)) {
      level.ztron.var_65e2da2977d085ff.var_241754ec74436d4f = 1;
    }

    level namespace_4f98d1d7dc3196d::function_f7216127c5e1d966(1);
  }

  wait 7;

  foreach(player in level.players) {
    player namespace_a9612201fa22447e::function_787d89891b886acf("META_SCOREBOARD_HINT", 60, 1);
  }

  wait 15;
  level.ztron.var_d0972e445894306d = 300;
  level namespace_e8cf454f51a4286b::function_f6b0233f60da3e6e();
  level thread namespace_e8cf454f51a4286b::function_c8a59cea321563aa(arenaid);
  namespace_a9612201fa22447e::function_2a3f45a4f0ab93b6(300);
  msg = level utility::waittill_any_timeout(300, "ztron_teleporter_taken");
  namespace_a9612201fa22447e::function_f6f4dd304ac8569b();

  if(msg == "timeout") {
    level notify(#"ztron_teleporter_taken");
  }

  foreach(player in level.players) {
    player namespace_5dacfe5e65973b06::function_7f458cb3544acb6b();
  }

  setomnvar("ui_ztron_blitz_victory", 1);

  foreach(player in level.players) {
    breakdown = player namespace_a9612201fa22447e::function_3579c3e1cfd9f4ba(1);
    player namespace_a9612201fa22447e::function_7716b71d0d232366();
  }

  wait 25;

  foreach(player in level.players) {
    player namespace_a9612201fa22447e::function_ccc4f097446d1043();
  }

  namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(1);
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  thread namespace_609fd939f61b7ae1::endgame("tie", game["end_reason"]["mp_faction_success"]);
}

function private init_devgui() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x44>", "<dev string:x52>", &function_99a76bb95b5d36d3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x66>", "<dev string:x77>", &function_15f7228aaf0603a0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8e>", "<dev string:xa3>", &function_cf4559eea199ed8c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb7>", "<dev string:xcb>", &function_55e20a64d6920ad0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xde>", "<dev string:xfd>", &function_13bfebe0217d1597);
  devgui::function_77df7fe7dd273e10();
}

function private function_99a76bb95b5d36d3() {
  arena = level.ztron.var_9b6f9b0f3846ad94;

  if(isDefined(arena.var_50b776fa1a9b22e2)) {
    function_55e20a64d6920ad0();
    arena notify(#"hash_9f9bc110e3ce69f2");
    arena thread function_c1f5ec028690cd9f();
  }
}

function private function_15f7228aaf0603a0() {
  arena = level.ztron.var_9b6f9b0f3846ad94;

  if(isDefined(arena.var_50b776fa1a9b22e2)) {
    arena.var_50b776fa1a9b22e2 notify(#"hash_19a50a87736dd9e6");
  }
}

function private function_cf4559eea199ed8c() {
  arena = level.ztron.var_9b6f9b0f3846ad94;
  platform = arena.var_fb6e02d4a97fd296;
  fire = arena.var_50b776fa1a9b22e2;

  if(isDefined(platform)) {
    platform.var_b8bfcbd68a9116d0 = !platform.var_b8bfcbd68a9116d0;
  }
}

function private function_55e20a64d6920ad0() {
  arena = level.ztron.var_9b6f9b0f3846ad94;
  arena.var_fb6e02d4a97fd296 = utility::getStruct(arena.var_3f5f6ae3e1c65020.target, "<dev string:x11b>");
  platform = arena.var_fb6e02d4a97fd296;
  platform function_8810ac0683bd0982(&function_c762c4192a2c1345);
}

function private function_13bfebe0217d1597() {
  for(round = 0; round < 2; round++) {
    for(i = 0; i <= 3; i++) {
      level thread function_13cf08b0ac9e70da();
      wait 1;
    }

    wait 10;
  }
}

# /