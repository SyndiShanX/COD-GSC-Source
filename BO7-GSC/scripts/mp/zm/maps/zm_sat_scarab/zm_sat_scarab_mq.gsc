/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_mq.gsc
*****************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\player_banter.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\zm_ncfdpedestal.gsc;
#using scripts\mp\dragonsbreath.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_boss_fight.gsc;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_pap_quest.gsc;
#using script_38234c6dc0321d2a;
#using script_38839cc29075d9db;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_mq_cs.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_rb.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_ww_quest.gsc;
#using script_5ad24b30e5045cbe;
#using script_5cda26b07ee216bf;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\common\weapons\weap_scarabww.gsc;
#using scripts\mp\common\weapons\ww_shared.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_phone.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_6dcf9f54cbf3594f;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\mp\zm\systems\zm_exfil_sat.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7ebf3468c1644f46;
#using scripts\common\ai\aitypes\zombie_loom\zombie_loom_cocoon.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\asm\shared\mp\utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\scriptable_group;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\weapons;

#namespace namespace_b3e3db2c7e23bdfe;

function private autoexec __init__system__() {
  system::register(#"hash_3757a1a15a487f02", #"zm_quest", &function_930973cdd22cf413, &function_a2f64003f0457e92);
}

function private function_930973cdd22cf413() {
  namespace_399210aaaa4ebff9::main();

  if(!getdvarint(@ "hash_1389eb7dad9f9d83", 0)) {
    return;
  }

  zm_quest::register_quest_step(#"hash_3757a1a15a487f02", #"hash_b6fc86ad6da775a5", &function_8586084426299c8e, &function_e5efd2ffa9efe12b);
  zm_quest::register_quest_step(#"hash_3757a1a15a487f02", #"hash_5f85c06caec5cfae", &function_ccc8fb34b24d570d, &function_e81e49bf20f8f740);
  zm_quest::register_quest_step(#"hash_3757a1a15a487f02", #"hash_a209138ead70a855", &function_6f2a1957e766ffea, &function_f2ca61ca9764938b);
  zm_quest::register_quest_step(#"hash_3757a1a15a487f02", #"hash_9d869980e8fbb26d", &function_609ed56842cbaafc, &function_d92f3a5417f72b8f);
  zm_quest::register_quest_step(#"hash_3757a1a15a487f02", #"hash_78987cae5ae8057e", &function_e287873976b84063, &function_149d0a536393d264);
  zm_quest::register_quest_step(#"hash_3757a1a15a487f02", #"hash_82d65ed7af2de5f1", &function_c3c8a5b2ecf37862, &function_5f4eb1eedb46dd93);
  zm_quest::register_quest_step(#"hash_3757a1a15a487f02", #"hash_bc8e1569f0e7e4d7", &function_2fae724e328c98ca, &function_4a4bda67aef2cb11);
  zm_quest::register_quest_step(#"hash_3757a1a15a487f02", #"hash_2a48f82dfd5083c3", &function_f094d1200e309814, &function_68d48b23c1e3b131);
  zm_quest::register_quest_step(#"hash_3757a1a15a487f02", #"enter_boss_fight", &function_ee5f9f2d1a420abb, &function_f91b16a6d31b509c);
  level.var_26112dbbdc1ccb65 = zm_quest::get_quest(#"hash_3757a1a15a487f02");
  namespace_7d52c88182a8ee9b::function_7a9c287e9751109("caltheris");
  namespace_7d52c88182a8ee9b::function_7a9c287e9751109("dravakar");
  namespace_7d52c88182a8ee9b::function_7a9c287e9751109("nyxara");
  namespace_7d52c88182a8ee9b::function_7a9c287e9751109("veytharion");
  namespace_7d52c88182a8ee9b::function_2fa9a01d86a5d30();
  zm_quest::get_quest(#"hash_f6b10d1f1c4575a").var_8af4bb0185feb88 = 4;
  zm_quest::get_quest(#"hash_a9ed33fe4d2ef275").var_8af4bb0185feb88 = 3;
  zm_quest::get_quest(#"hash_2d753cdc71ad3528").var_8af4bb0185feb88 = 1;
  zm_quest::get_quest(#"hash_8f67bf8336da87a4").var_8af4bb0185feb88 = 2;
  level._effect["tw_scene_spawn"] = loadfxasset("vfx_sat_zm_two_sisters_spawn");
  level._effect["tw_reward_spawn"] = loadfxasset("vfx_t10_levels_zm_opal_ritual_bowl_transition");
  level._effect[#"hash_33df832c950ebf73"] = loadfxasset("vfx_sat_levels_zm_scarab_forge_mana_obelisk_to_temple_beam");
  level._effect[#"hash_d4a1fe7e4b6f48f8"] = loadfxasset("vfx_sat_levels_zm_scarab_forge_mana_obelisk_to_temple_beam_origin");
  level._effect[#"hash_5a739e4db08befc9"] = loadfxasset("vfx_sat_levels_zm_scarab_forge_mana_obelisk_to_temple_beam_impact");
  level._effect["exfil_hvt_spawn_portal_vfx_custom"] = loadfxasset("vfx_sat_levels_zm_scarab_phone_booth_spawn_blue");
  level._effect["dark_energy_beam_custom"] = loadfxasset("vfx_sat_levels_zm_scarab_phone_booth_active_beam_blue");
  level._effect["dark_energy_fly_vfx_custom"] = loadfxasset("vfx_sat_levels_zm_scarab_phone_booth_trail_blue");
  level._effect["hvt_energy_beam_custom"] = loadfxasset("vfx_sat_levels_zm_scarab_phone_booth_active_beam_blue");
}

function private function_a2f64003f0457e92() {
  level utility::flag_wait("zm_quest_initialized");
  level thread function_724db442b4f911c9();
  level thread function_38724f179692538d();
  level callback::add("special_round_start", &function_1907bf6712f60078);
  level callback::add(#"hash_38e04a6ab5e82438", &function_95b86968754aa670);
  level zombie_utils::function_dfae6a5bd222c586(&function_d3db8c47e794100);
  level callback::add(#"hash_db23ebf23acc8885", &function_95b86968754aa670);

  if(!getdvarint(@ "hash_1389eb7dad9f9d83", 0)) {
    return;
  }

  level callback::add(#"player_weapon_change", &function_fc03729ecb12b199);
  scene::add_scene_func("sat_cin_zm_vig_fly_sisters_standing", &function_bdfe82a43bd1c0f9, "callback_play");
  scene::add_scene_func("sat_cin_zm_vig_fly_sisters_dance", &function_bdfe82a43bd1c0f9, "callback_play");
  level zm_save::function_1f44a48caae2acbf();
  level thread function_1850ae44e883ca7();
  level thread function_f73ae285d87499cd();
  level thread namespace_7d52c88182a8ee9b::function_db234cd93079c3c1();
  level thread zm_quest::start_quest(#"hash_3757a1a15a487f02");

  level thread function_eb36343e2ada67bc();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread function_51445825201dd469();

    if(zm_save::function_1dda3554974a999e()) {
      level utility::delaythread(5, &function_e0d5285bfbad4e41);
    }
  }

  var_524edcab1d059ca3 = getnoentvolumearray("scarab_life_brush", #targetname);

  foreach(vol in var_524edcab1d059ca3) {
    namespace_af5a2e4a7277c1d::function_ff714b8751ab0002(vol);
  }
}

function private function_51445825201dd469() {
  level endon(#"chicky_bicky_bambam");
  level utility::flag_wait("w_s_12_c_rivet");
  wait 5;
  function_e0d5285bfbad4e41();
}

function private function_1850ae44e883ca7() {
  level utility::flag_wait("scriptables_ready");

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_8f67bf8336da87a4", #"hash_d888c12599fcc82f") == 1) {
    var_ffdeb2a49c9210c2 = getentitylessscriptablearray("forge_arch_mayhem", #script_noteworthy);

    foreach(scriptable in var_ffdeb2a49c9210c2) {
      scriptable setscriptablepartstate("base", "remove");
    }

    level utility::flag_set("gimbals_first_up");
  }
}

function private function_1907bf6712f60078(params) {
  level callback::callback(#"hash_fdb7c9b3f46244da", params);
}

function private function_f73ae285d87499cd() {
  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  var_1764324234cd7401 = zm_quest::function_73720cdf21c3cfd7(#"hash_a9ed33fe4d2ef275", #"hash_695a675170319820");

  if(isDefined(var_1764324234cd7401)) {
    level.var_26112dbbdc1ccb65.var_765f74df80347a3c = var_1764324234cd7401;
    return;
  }

  str_result = level utility::flag_wait_any_return("nyxara_secret_room_opened", "hr_c_opened", "hr_v_opened", "WW_STEP_6_COMPLETE");

  switch (str_result) {
    case #"hash_332145aec0673491":
      level.var_26112dbbdc1ccb65.var_765f74df80347a3c = 2;
      break;
    case #"hash_8d794293240ba24b":
      level.var_26112dbbdc1ccb65.var_765f74df80347a3c = 4;
      break;
    case #"hash_28c1bbb630b5f1ea":
      level.var_26112dbbdc1ccb65.var_765f74df80347a3c = 1;
      break;
    case #"hash_d05c0ba7bde7ea4f":
      level.var_26112dbbdc1ccb65.var_765f74df80347a3c = 5;
      break;
  }

  level thread zm_quest::start_quest(#"hash_a9ed33fe4d2ef275");
  zm_quest::function_4eefe6de31f5ddab(#"hash_a9ed33fe4d2ef275", #"hash_695a675170319820", level.var_26112dbbdc1ccb65.var_765f74df80347a3c);
}

function private function_724db442b4f911c9() {
  level utility::flag_wait("scriptables_ready");

  if(!level.var_26112dbbdc1ccb65) {
    level.var_26112dbbdc1ccb65 = spawnStruct();
  }

  var_125e18437f144d3 = utility::getStruct("safehouse_ambi_3");
  level.var_26112dbbdc1ccb65.var_d05c101ef52472fa = spawnscriptable(%"hash_2d3f3ce161c1fa1f", var_125e18437f144d3.origin, var_125e18437f144d3.angles);
  level.var_26112dbbdc1ccb65.var_d05c101ef52472fa setscriptablepartstate("base", "reveal");
  level.var_26112dbbdc1ccb65.var_d05c101ef52472fa.var_18d4007b123c953a = 1;
  level.var_26112dbbdc1ccb65.var_d05c101ef52472fa.var_436fc13baa7377d8 = 1;
  level.var_26112dbbdc1ccb65.var_d05c101ef52472fa.var_674f590d538943ad = 1;
  var_9413dc3c98686381 = getEntArray("forge_sealed_panel", #targetname);

  foreach(var_1af8bf945e6e471c in var_9413dc3c98686381) {
    function_c1e9dfea56215227(var_1af8bf945e6e471c, 0);
  }

  var_a4b4c22347038daf = getEnt("nexus_ring_1", #targetname);
  var_a4b4c32347038fe2 = getEnt("nexus_ring_2", #targetname);
  var_a4b4c42347039215 = getEnt("nexus_ring_3", #targetname);
  level.var_26112dbbdc1ccb65.var_9ed29246bdf95ab3 = [];
  var_5b9a68906ed98b40 = getEnt("nexus_ring_1_link", #targetname);
  var_5b9a68906ed98b40.unresolved_collision_func = &function_81ac9d12a89fa2f;
  var_5b9a68906ed98b40.origin += (0, 0, 3);
  var_5b9a68906ed98b40 linkTo(var_a4b4c22347038daf);
  level.var_26112dbbdc1ccb65.var_9ed29246bdf95ab3 = arraycombine(level.var_26112dbbdc1ccb65.var_9ed29246bdf95ab3, [var_5b9a68906ed98b40]);
  var_586e9c520a3db1b = getEnt("nexus_ring_2_link", #targetname);
  var_586e9c520a3db1b.unresolved_collision_func = &function_81ac9d12a89fa2f;
  var_586e9c520a3db1b linkTo(var_a4b4c32347038fe2);
  level.var_26112dbbdc1ccb65.var_9ed29246bdf95ab3 = arraycombine(level.var_26112dbbdc1ccb65.var_9ed29246bdf95ab3, [var_586e9c520a3db1b]);
  var_5652cdd31625f3d6 = getEnt("nexus_ring_3_link", #targetname);
  var_5652cdd31625f3d6.unresolved_collision_func = &function_81ac9d12a89fa2f;
  var_5652cdd31625f3d6 linkTo(var_a4b4c42347039215);
  level.var_26112dbbdc1ccb65.var_9ed29246bdf95ab3 = arraycombine(level.var_26112dbbdc1ccb65.var_9ed29246bdf95ab3, [var_5652cdd31625f3d6]);
  level.var_26112dbbdc1ccb65.var_fb76b1c01e976601 = [0, 45, 122, 180, 252, 317];
  level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9 = [var_a4b4c22347038daf, var_a4b4c32347038fe2, var_a4b4c42347039215];
  level.var_26112dbbdc1ccb65.var_a62a3d1842569ece = [];
  level.var_26112dbbdc1ccb65.var_d0c61fca7a739091 = [];

  foreach(var_29aa1f4b1eaa2a4 in level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9) {
    var_81d8430d88523877 = getEntArray("drop_channeler_" + var_29aa1f4b1eaa2a4.targetname, #script_noteworthy);

    foreach(var_a82badb20a6b1fb2 in var_81d8430d88523877) {
      var_a82badb20a6b1fb2.origin -= (0, 0, 256);
      var_a82badb20a6b1fb2 linkTo(var_29aa1f4b1eaa2a4);
      var_a82badb20a6b1fb2.unresolved_collision_func = &function_81ac9d12a89fa2f;
    }

    a_triggers = getEntArray("block_trigger_" + var_29aa1f4b1eaa2a4.targetname, #targetname);

    foreach(trigger in a_triggers) {
      level.var_26112dbbdc1ccb65.var_d0c61fca7a739091[level.var_26112dbbdc1ccb65.var_d0c61fca7a739091.size] = trigger;
      trigger enablelinkTo();
      trigger linkTo(var_29aa1f4b1eaa2a4);
      trigger.var_29aa1f4b1eaa2a4 = var_29aa1f4b1eaa2a4;
    }
  }

  level zm_save::function_1f44a48caae2acbf();
  var_a4b4c22347038daf.var_5fbbaf519aa948e7 = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", #"hash_f3b21cd1f5b8e84") ?? 2;
  var_a4b4c32347038fe2.var_5fbbaf519aa948e7 = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", #"hash_83e631fdd4b97ba3") ?? 0;
  var_a4b4c42347039215.var_5fbbaf519aa948e7 = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", #"hash_89f03fdf6d577e22") ?? 4;

  for(i = 0; i < level.var_26112dbbdc1ccb65.var_fb76b1c01e976601.size; i++) {
    function_339b830137e4badc(0, i);
  }

  function_136351ae2c66058f();
  function_8b4797f558d2183();

  foreach(trigger in level.var_26112dbbdc1ccb65.var_d0c61fca7a739091) {
    if(trigger.script_label == "channel") {
      trigger.var_988b524502b2d45e = (56, 132, 130);
    } else {
      trigger.var_988b524502b2d45e = (96, 116, 60);
    }

    trigger.var_5ea0f98dc8a9f1f4 = float(trigger.script_noteworthy);
    var_12aadf5d8bbfdafd = createnavobstaclebybounds(trigger.origin, trigger.var_988b524502b2d45e / 2, (0, float(trigger.script_noteworthy), 0));
    level.var_26112dbbdc1ccb65.var_a62a3d1842569ece[level.var_26112dbbdc1ccb65.var_a62a3d1842569ece.size] = var_12aadf5d8bbfdafd;
  }

  function_9ba9bbf66328372c(1, 0.1, 0);
  level utility::flag_set("forgeo_reverseo");

  if(function_d32e94a4b84c30a5(4, #"hash_87c25a640efbd1c9")) {
    level utility::flag_clear("forgeo_reverseo");
    level.var_26112dbbdc1ccb65.var_df4a9f862b20305f setscriptablepartstate("lever_position_sfx", "on");
    level.var_26112dbbdc1ccb65.var_df4a9f862b20305f.var_961af44f6619c00e rotateby((0, 0, 90), 0.3);
  }

  level.var_26112dbbdc1ccb65 utility::ent_flag_set("mq_quest_init_done");
}

function private function_81ac9d12a89fa2f(hitent, var_7b20e9fcdb3b3082) {
  if(isPlayer(hitent) && isalive(hitent)) {
    v_move = anglestoup(self.angles) * 32;
    hitent setOrigin(hitent.origin + v_move);

    iprintln("<dev string:x24>");
  }
}

function private function_339b830137e4badc(var_e12f26713e8411c0, var_e97a4f4962bc3f25) {
  var_7c00f823b7c297d4 = function_4e4d76129e962776(var_e97a4f4962bc3f25);
  var_b2f8e5c576d3e25f = getnodearray(string("forge_dynamic_traversal_" + var_7c00f823b7c297d4), #script_noteworthy);

  foreach(node in var_b2f8e5c576d3e25f) {
    function_30dc1efdafe7681e(node, var_e12f26713e8411c0);
  }
}

function private function_136351ae2c66058f() {
  if(!isDefined(zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", #"hash_87c25a640efbd1c9"))) {
    bitmask = 0;

    for(i = 0; i <= 4; i++) {
      bitmask |= 1 << i;
    }

    zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", #"hash_87c25a640efbd1c9", bitmask);
  }

  level.var_26112dbbdc1ccb65.var_2a106eed0f98b74b = [];

  foreach(var_1ab6460234da45a1 in utility::getStructArray("nexus_platform_seal")) {
    var_1d2c1d334e7c710e = spawnscriptable(%"hash_146a132d3a999c6d", var_1ab6460234da45a1.origin, var_1ab6460234da45a1.angles);
    var_1d2c1d334e7c710e.var_8ff12f2d202531c5 = var_1ab6460234da45a1.script_noteworthy;
    var_1d2c1d334e7c710e.var_8293dcbfaa9d666e = level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9[int(var_1ab6460234da45a1.script_noteworthy) - 1];
    var_1d2c1d334e7c710e scriptablesetparententity(var_1d2c1d334e7c710e.var_8293dcbfaa9d666e, var_1ab6460234da45a1.origin - var_1d2c1d334e7c710e.var_8293dcbfaa9d666e.origin, var_1ab6460234da45a1.angles - var_1d2c1d334e7c710e.var_8293dcbfaa9d666e.angles);

    if(function_d32e94a4b84c30a5(var_1d2c1d334e7c710e.var_8ff12f2d202531c5, #"hash_87c25a640efbd1c9")) {
      var_1d2c1d334e7c710e setscriptablepartstate("health", "ignore_damage");
      var_1d2c1d334e7c710e setscriptablepartstate("base", "off");
    } else {
      level.var_26112dbbdc1ccb65.var_2a106eed0f98b74b[level.var_26112dbbdc1ccb65.var_2a106eed0f98b74b.size] = var_1d2c1d334e7c710e;
    }

    if(zm_quest::function_b0a5181ebe7bb905()) {
      var_1d2c1d334e7c710e.var_673b245c49014a1a = utility::spawn_model("tag_origin", var_1d2c1d334e7c710e.origin);
      var_1d2c1d334e7c710e.var_673b245c49014a1a linkTo(var_1d2c1d334e7c710e.var_8293dcbfaa9d666e);
      var_1d2c1d334e7c710e.var_673b245c49014a1a.var_8ff12f2d202531c5 = var_1d2c1d334e7c710e.var_8ff12f2d202531c5;

      if(!isDefined(level.var_26112dbbdc1ccb65.var_bd0720171f444fbe)) {
        level.var_26112dbbdc1ccb65.var_bd0720171f444fbe = [];
      }

      level.var_26112dbbdc1ccb65.var_bd0720171f444fbe[level.var_26112dbbdc1ccb65.var_bd0720171f444fbe.size] = var_1d2c1d334e7c710e.var_673b245c49014a1a;
    }
  }
}

function private function_8b4797f558d2183() {
  level.var_26112dbbdc1ccb65.var_d38c1e11055bbed4 = [];

  foreach(var_cf5995e444971adc in utility::getStructArray("nexus_platform_lever")) {
    var_841dac5640eb3f41 = function_a597a0864179971d(var_cf5995e444971adc);
    var_8293dcbfaa9d666e = level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9[int(var_cf5995e444971adc.script_noteworthy) - 1];
    var_841dac5640eb3f41 scriptablesetparententity(var_8293dcbfaa9d666e, var_841dac5640eb3f41.origin - var_8293dcbfaa9d666e.origin, var_841dac5640eb3f41.angles - var_8293dcbfaa9d666e.angles);
    var_841dac5640eb3f41.var_961af44f6619c00e linkTo(var_8293dcbfaa9d666e);
    var_841dac5640eb3f41.var_961af44f6619c00e.var_e9a91b4c8f592a35 = var_8293dcbfaa9d666e;
    var_841dac5640eb3f41.var_8ff12f2d202531c5 = var_cf5995e444971adc.script_noteworthy;
    level.var_26112dbbdc1ccb65.var_d38c1e11055bbed4[level.var_26112dbbdc1ccb65.var_d38c1e11055bbed4.size] = var_841dac5640eb3f41;

    if(function_d32e94a4b84c30a5(var_841dac5640eb3f41.var_8ff12f2d202531c5, #"hash_87c25a640efbd1c9")) {
      var_841dac5640eb3f41 setscriptablepartstate("forge_usable_lever", "on");
      var_841dac5640eb3f41 setscriptablepartstate("ping", "on");
      level utility::flag_set("unsealed_lever" + var_841dac5640eb3f41.var_8ff12f2d202531c5);
    }

    if(getdvarint(@ "hash_d62ffa0adc14adc7", 0) >= 2) {
      var_841dac5640eb3f41 setscriptablepartstate("<dev string:x4d>", "<dev string:x60>");
      var_841dac5640eb3f41 setscriptablepartstate("<dev string:x63>", "<dev string:x60>");
    }
  }

  var_cf5995e444971adc = utility::getStruct("forgeo_reo_lever");
  level.var_26112dbbdc1ccb65.var_df4a9f862b20305f = function_a597a0864179971d(var_cf5995e444971adc, 1);
  level.var_26112dbbdc1ccb65.var_df4a9f862b20305f.var_4542fcb18602429b = "forgeo_reo_lever";
  scriptable::scriptable_addusedcallbackbypart("forge_usable_lever", &function_b73a7a66b64dd480);
}

function private function_a597a0864179971d(var_cf5995e444971adc, var_50eb5fee4315cf79 = 0) {
  var_961af44f6619c00e = utility::spawn_model(%"hash_226174984f70b8ea", var_cf5995e444971adc.origin, var_cf5995e444971adc.angles);
  v_offset = anglesToForward(var_961af44f6619c00e.angles) * 12;
  var_841dac5640eb3f41 = spawnscriptable(%"hash_5c199b5a575f874d", var_cf5995e444971adc.origin + v_offset, var_cf5995e444971adc.angles);
  var_841dac5640eb3f41.var_961af44f6619c00e = var_961af44f6619c00e;
  var_841dac5640eb3f41.var_8ff12f2d202531c5 = var_cf5995e444971adc.script_noteworthy;

  if(var_50eb5fee4315cf79) {
    var_841dac5640eb3f41 setscriptablepartstate("forge_usable_lever", "on");
    var_841dac5640eb3f41 setscriptablepartstate("ping", "on");
  }

  return var_841dac5640eb3f41;
}

function private function_8586084426299c8e(b_skipped, var_9aa8051c29247bff) {
  level thread function_45c243607a8be9cb();
  level utility::flag_wait("sh_symbols_start");
}

function private function_45c243607a8be9cb() {
  level endon(#"sh_symbols_start");
  level utility::flag_wait("scriptables_ready");
  var_6fdd2f80be44e1bf = getEnt("zm_scarab_roof_debris", #targetname);

  if(var_6fdd2f80be44e1bf) {
    var_6fdd2f80be44e1bf forcenetfieldhighlod(1);
    var_6fdd2f80be44e1bf setCanDamage(1);
  }

  while(var_6fdd2f80be44e1bf) {
    var_6fdd2f80be44e1bf waittill(#"damage", idamage, eattacker);

    if(isPlayer(eattacker)) {
      break;
    }
  }

  foreach(player in level.players) {
    player playsoundtoplayer("evt_zm_scarab_mq_twins_success_stinger", player);
  }

  iprintlnbold("<dev string:x68>");

  level utility::flag_set("sh_symbols_start");
}

function private function_56909fcbf4dda6be(vpoint, vdir) {
  level utility::flag_wait("scriptables_ready");
  var_6fdd2f80be44e1bf = getEnt("zm_scarab_roof_debris", #targetname);
  var_6fdd2f80be44e1bf setscriptablepartstate("fx", "glow");

  if(!isDefined(vpoint)) {
    vpoint = var_6fdd2f80be44e1bf.origin;
  }

  if(!isDefined(vdir)) {
    vdir = anglesToForward(var_6fdd2f80be44e1bf.angles);
  }

  var_6fdd2f80be44e1bf physicslaunchserver(vpoint, vdir * 10);
}

function private function_e5efd2ffa9efe12b(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("sh_symbols_start");
  level thread function_56909fcbf4dda6be();
}

function private function_ccc8fb34b24d570d(b_skipped, var_9aa8051c29247bff) {
  level thread function_ae1871cef2cc9607();
  level utility::flag_wait("sh_symbols_solved");
}

function private function_66daaab5047dbcd6() {
  zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("power_on");

  if(level utility::flag("symbols_data_restored")) {
    return;
  }

  var_a6e34b8329a36652 = 0;

  for(i = 1; i <= 4; i++) {
    var_29c208b3e77aa7c0 = hashcat(#"hash_d9d74e223909d38a", i);
    var_69ef8081866461f4 = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", var_29c208b3e77aa7c0);
    var_a793ddb7210696b4 = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", hashcat(var_29c208b3e77aa7c0, "_success"));

    if(var_69ef8081866461f4 || var_a793ddb7210696b4) {
      foreach(scriptable in level.var_26112dbbdc1ccb65.var_6d83b7d652191fbb) {
        if(scriptable.script_noteworthy == string(var_69ef8081866461f4)) {
          function_28d923d8767aa2f5(scriptable, i);
          break;
        }

        if(scriptable.script_noteworthy == string(var_a793ddb7210696b4)) {
          var_a6e34b8329a36652++;
          function_28d923d8767aa2f5(scriptable, i, 1);
          break;
        }
      }
    }
  }

  if(var_a6e34b8329a36652 == 4) {
    level utility::flag_set("sh_symbols_solved");
    level thread function_50b4f6548ab7c3b4();
  }

  level thread function_e0d5285bfbad4e41();
  level utility::flag_set("symbols_data_restored");
}

function private function_ae1871cef2cc9607() {
  level endon(#"hash_e9164b5b9263e652");

  if(!isDefined(level.var_26112dbbdc1ccb65.var_6d83b7d652191fbb)) {
    level.var_26112dbbdc1ccb65.var_6d83b7d652191fbb = getentitylessscriptablearray("scriptable_zm_sat_scarab_safehouse_symbols", #classname);
  }

  if(!isDefined(level.var_26112dbbdc1ccb65.var_de54a609d267d14a)) {
    level.var_26112dbbdc1ccb65.var_de54a609d267d14a = [];
  }

  if(!isDefined(level.var_26112dbbdc1ccb65.var_6ad7ad9449083487)) {
    level.var_26112dbbdc1ccb65.var_6ad7ad9449083487 = [1, 2, 3, 4];
  }

  function_66daaab5047dbcd6();
  var_3320b864e80b817d = zm_utility::get_round_number();

  for(var_18a5d44986a5b1ae = undefined; true; var_18a5d44986a5b1ae = undefined) {
    level utility::flag_waitopen("sh_symbols_maxed");

    if(getdvarint(@ "hash_c4bf10548bb81070", 0)) {
      waitframe();

      if(level.var_26112dbbdc1ccb65.var_de54a609d267d14a.size == 4) {
        level waittill(#"on_round_end");
      }
    } else {
      if(!var_18a5d44986a5b1ae) {
        var_3320b864e80b817d = zm_utility::get_round_number();
        level waittill(#"on_round_end");
      }

      var_49f7091014d2c59 = zm_utility::get_round_number();
      var_458068b0124d7d97 = var_49f7091014d2c59 - var_3320b864e80b817d;

      if(var_458068b0124d7d97 > 1) {
        var_18a5d44986a5b1ae = 1;
        var_3320b864e80b817d++;
      } else {
        var_18a5d44986a5b1ae = undefined;
      }
    }

    if(function_41160421ad0382b().size > 0) {
      continue;
    }

    if(level.var_26112dbbdc1ccb65.var_de54a609d267d14a.size < 4) {
      if(!level.var_26112dbbdc1ccb65.var_6d83b7d652191fbb.size) {
        level.var_26112dbbdc1ccb65.var_6d83b7d652191fbb = getentitylessscriptablearray("scriptable_zm_sat_scarab_safehouse_symbols", #classname);
      }

      var_c5b849be74c5a817 = utility::array_random(level.var_26112dbbdc1ccb65.var_6d83b7d652191fbb);
      function_28d923d8767aa2f5(var_c5b849be74c5a817);
      var_29c208b3e77aa7c0 = hashcat(#"hash_d9d74e223909d38a", var_c5b849be74c5a817.var_7e2f5dd7a65a6e53);
      zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", var_29c208b3e77aa7c0, int(var_c5b849be74c5a817.script_noteworthy));

      if(zm_save::function_7f95062d1bfe23b5()) {
        zm_save::function_e6b32a2e8af96e38(0);

        if(zm_save::function_18a588678157c46b()) {
          zm_save::function_93735ceb4a181e08(1);
        }
      }

      level thread function_e0d5285bfbad4e41();

      if(level utility::flag("sh_symbols_maxed")) {}
    }
  }
}

function private function_28d923d8767aa2f5(var_c5b849be74c5a817, var_7e2f5dd7a65a6e53, var_929a3ff666a99dac) {
  level.var_26112dbbdc1ccb65.var_6d83b7d652191fbb = arrayremove(level.var_26112dbbdc1ccb65.var_6d83b7d652191fbb, var_c5b849be74c5a817);

  if(!var_929a3ff666a99dac) {
    level.var_26112dbbdc1ccb65.var_de54a609d267d14a = arraycombineunique(level.var_26112dbbdc1ccb65.var_de54a609d267d14a, [var_c5b849be74c5a817]);
  }

  if(var_7e2f5dd7a65a6e53) {
    var_c5b849be74c5a817.var_7e2f5dd7a65a6e53 = var_7e2f5dd7a65a6e53;
  } else {
    var_c5b849be74c5a817.var_7e2f5dd7a65a6e53 = level.var_26112dbbdc1ccb65.var_de54a609d267d14a.size;
  }

  if(var_c5b849be74c5a817.var_7e2f5dd7a65a6e53 == 4 || level.var_26112dbbdc1ccb65.var_de54a609d267d14a.size == 4) {
    if(!level utility::flag("sh_symbols_maxed")) {
      level utility::flag_set("sh_symbols_maxed");
      level thread function_84d70739aabab4a4();
    }
  }

  var_93bbb4f088ef57b7 = hashcat(#"hash_4558a111d24c54a", var_c5b849be74c5a817.var_7e2f5dd7a65a6e53);
  var_eb6150540e618d9 = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", var_93bbb4f088ef57b7);

  if(!isDefined(var_eb6150540e618d9)) {
    function_788a3937abf269f();
    var_eb6150540e618d9 = utility::array_random(level.var_26112dbbdc1ccb65.var_6ad7ad9449083487);
    zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", var_93bbb4f088ef57b7, var_eb6150540e618d9);
  } else {
    iprintln("<dev string:x74>" + var_c5b849be74c5a817.var_7e2f5dd7a65a6e53 + "<dev string:x94>" + var_eb6150540e618d9);
  }

  assert(isint(var_eb6150540e618d9));
  level.var_26112dbbdc1ccb65.var_6ad7ad9449083487 = arrayremove(level.var_26112dbbdc1ccb65.var_6ad7ad9449083487, var_eb6150540e618d9);
  var_c5b849be74c5a817.var_eb6150540e618d9 = var_eb6150540e618d9;
  var_c5b849be74c5a817.var_436fc13baa7377d8 = 1;
  str_state = "note" + var_eb6150540e618d9;
  var_c5b849be74c5a817 setscriptablepartstate("vfx", str_state);

  if(!var_929a3ff666a99dac) {
    var_c5b849be74c5a817 namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_b285f4204aaea77a, 1);
    var_c5b849be74c5a817 setscriptablepartstate("base", "on");
    return;
  }

  var_c5b849be74c5a817 setscriptablepartstate("base", "success");
  var_f1874aa7f305ed6e = hashcat(#"hash_d9d74e223909d38a", var_c5b849be74c5a817.var_7e2f5dd7a65a6e53, "_success");
  zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", var_f1874aa7f305ed6e, int(var_c5b849be74c5a817.script_noteworthy));

  if(!isDefined(level.var_26112dbbdc1ccb65.var_e294dddfbc492de7)) {
    level.var_26112dbbdc1ccb65.var_e294dddfbc492de7 = [];
  }

  level.var_26112dbbdc1ccb65.var_e294dddfbc492de7[level.var_26112dbbdc1ccb65.var_e294dddfbc492de7.size] = var_c5b849be74c5a817;
}

function private function_788a3937abf269f() {
  level.var_26112dbbdc1ccb65.var_6ad7ad9449083487 = function_5713d46873b29625(level.var_26112dbbdc1ccb65.var_6ad7ad9449083487);

  if(!level.var_26112dbbdc1ccb65.var_6ad7ad9449083487.size) {
    var_d996f95b3c98aa91 = [];

    foreach(SYMBOL in level.var_26112dbbdc1ccb65.var_de54a609d267d14a) {
      if(isDefined(SYMBOL.var_eb6150540e618d9)) {
        var_d996f95b3c98aa91[var_d996f95b3c98aa91.size] = SYMBOL.var_eb6150540e618d9;
      }
    }

    for(i = 1; i <= 4; i++) {
      if(!arraycontains(var_d996f95b3c98aa91, i)) {
        level.var_26112dbbdc1ccb65.var_6ad7ad9449083487[level.var_26112dbbdc1ccb65.var_6ad7ad9449083487.size] = i;
      }
    }
  }
}

function private function_b285f4204aaea77a(params) {
  profilestart();

  if(!isPlayer(params.eattacker)) {
    profilestop();
    return -1;
  }

  if(!level utility::flag("sh_symbols_maxed") && zm_quest::function_b0a5181ebe7bb905()) {
    profilestop();
    return -1;
  }

  namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_b285f4204aaea77a, 0);
  self setscriptablepartstate("debug", "off");

  if(!level utility::flag("sh_symbols_maxed") || self.var_7e2f5dd7a65a6e53 != 1 || !(namespace_6538eb3d75c4239b::function_fc7d35392371aadd() || zm_quest::function_b0a5181ebe7bb905())) {
    self setscriptablepartstate("base", "fail");
    function_9e6b451ddb57365e();
    level utility::flag_clear("sh_symbols_maxed");
    level utility::flag_set("sh_end_twins_scene");
    function_2385483d11cbe05();
    level thread function_f6d966d009619667(#"hash_c228069309962203", "sym_dis_vo", [params.eattacker], #"bc_flavor_player_negative", 1);
  } else {
    self setscriptablepartstate("base", "success");

    if(!isDefined(level.var_26112dbbdc1ccb65.var_e294dddfbc492de7)) {
      level.var_26112dbbdc1ccb65.var_e294dddfbc492de7 = [];
    }

    level.var_26112dbbdc1ccb65.var_e294dddfbc492de7[level.var_26112dbbdc1ccb65.var_e294dddfbc492de7.size] = self;
  }

  level.var_26112dbbdc1ccb65.var_de54a609d267d14a = arrayremove(level.var_26112dbbdc1ccb65.var_de54a609d267d14a, self);
  var_29c208b3e77aa7c0 = hashcat(#"hash_d9d74e223909d38a", self.var_7e2f5dd7a65a6e53);
  zm_quest::function_6265be8d0549e1b1(#"hash_3757a1a15a487f02", var_29c208b3e77aa7c0);

  if(level utility::flag("sh_symbols_maxed") && level.var_26112dbbdc1ccb65.var_de54a609d267d14a.size == 0) {
    level utility::flag_set("sh_symbols_solved");
    level thread function_e0d5285bfbad4e41();
    level thread function_7038fcc5de4df138(hashcat(#"hash_c03d6d79c3a59784", randomintrange(1, 5)), "tw_sfh_vo", undefined, 1);
    level thread function_50b4f6548ab7c3b4();
    function_305ebaed7ee9b820();
  } else {
    function_81df0569d267ce4e();

    foreach(SYMBOL in level.var_26112dbbdc1ccb65.var_de54a609d267d14a) {
      if(SYMBOL.var_7e2f5dd7a65a6e53 > self.var_7e2f5dd7a65a6e53) {
        SYMBOL.var_7e2f5dd7a65a6e53--;
      }
    }

    function_dcb4801c31481aea();
  }

  function_a3ff094fededb8c6();

  if(!level utility::flag("sh_symbols_solved")) {
    level thread function_e0d5285bfbad4e41();
  }

  self.var_7e2f5dd7a65a6e53 = undefined;
  profilestop();
  return params.idamage;
}

function private function_a3ff094fededb8c6() {
  for(i = 1; i <= 4; i++) {
    var_e2b26d5a13635ef6 = hashcat(#"hash_4558a111d24c54a", i);
    zm_quest::function_6265be8d0549e1b1(#"hash_3757a1a15a487f02", var_e2b26d5a13635ef6);
  }

  var_9a2273e29261d44f = [];

  foreach(SYMBOL in level.var_26112dbbdc1ccb65.var_de54a609d267d14a) {
    var_e2b26d5a13635ef6 = hashcat(#"hash_4558a111d24c54a", SYMBOL.var_7e2f5dd7a65a6e53);
    zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", var_e2b26d5a13635ef6, SYMBOL.var_eb6150540e618d9);
    level.var_26112dbbdc1ccb65.var_6ad7ad9449083487 = arrayremove(level.var_26112dbbdc1ccb65.var_6ad7ad9449083487, SYMBOL.var_eb6150540e618d9);
    var_9a2273e29261d44f[var_9a2273e29261d44f.size] = SYMBOL.var_7e2f5dd7a65a6e53;
  }

  foreach(SYMBOL in level.var_26112dbbdc1ccb65.var_e294dddfbc492de7) {
    for(i = 1; i <= 4; i++) {
      if(arraycontains(var_9a2273e29261d44f, i)) {
        continue;
      }

      var_76d7992070af76ae = i;
      break;
    }

    zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", hashcat(#"hash_d9d74e223909d38a", var_76d7992070af76ae, "_success"), int(SYMBOL.script_noteworthy));
    zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", hashcat(#"hash_4558a111d24c54a", var_76d7992070af76ae), SYMBOL.var_eb6150540e618d9);
  }
}

function private function_2385483d11cbe05() {
  level.var_26112dbbdc1ccb65.var_e294dddfbc492de7 = [];
  var_13b5a6f5c0727db7 = [];

  foreach(SYMBOL in getentitylessscriptablearray("scriptable_zm_sat_scarab_safehouse_symbols", #classname)) {
    if(SYMBOL != self && SYMBOL getscriptablepartstate("base") == "success") {
      SYMBOL setscriptablepartstate("base", "fail");
      level.var_26112dbbdc1ccb65.var_6ad7ad9449083487 = arraycombineunique(level.var_26112dbbdc1ccb65.var_6ad7ad9449083487, [SYMBOL.var_eb6150540e618d9]);
      var_13b5a6f5c0727db7[var_13b5a6f5c0727db7.size] = SYMBOL;
    }
  }

  for(i = 1; i <= 4; i++) {
    zm_quest::function_6265be8d0549e1b1(#"hash_3757a1a15a487f02", hashcat(#"hash_d9d74e223909d38a", i, "_success"));

    foreach(SYMBOL in var_13b5a6f5c0727db7) {
      if(SYMBOL.var_eb6150540e618d9 && zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", hashcat(#"hash_4558a111d24c54a", i)) == SYMBOL.var_eb6150540e618d9) {
        zm_quest::function_6265be8d0549e1b1(#"hash_3757a1a15a487f02", hashcat(#"hash_4558a111d24c54a", i));
        SYMBOL.var_eb6150540e618d9 = undefined;
      }
    }
  }
}

function private function_9e6b451ddb57365e() {
  level.var_26112dbbdc1ccb65.var_6ad7ad9449083487 = arraycombineunique(level.var_26112dbbdc1ccb65.var_6ad7ad9449083487, [self.var_eb6150540e618d9]);
  var_e2b26d5a13635ef6 = hashcat(#"hash_4558a111d24c54a", self.var_7e2f5dd7a65a6e53);
  zm_quest::function_6265be8d0549e1b1(#"hash_3757a1a15a487f02", var_e2b26d5a13635ef6);
  self.var_eb6150540e618d9 = undefined;
}

function private function_81df0569d267ce4e() {
  foreach(SYMBOL in level.var_26112dbbdc1ccb65.var_de54a609d267d14a) {
    var_29c208b3e77aa7c0 = hashcat(#"hash_d9d74e223909d38a", SYMBOL.var_7e2f5dd7a65a6e53);
    zm_quest::function_6265be8d0549e1b1(#"hash_3757a1a15a487f02", var_29c208b3e77aa7c0);
  }
}

function private function_dcb4801c31481aea() {
  foreach(SYMBOL in level.var_26112dbbdc1ccb65.var_de54a609d267d14a) {
    var_29c208b3e77aa7c0 = hashcat(#"hash_d9d74e223909d38a", SYMBOL.var_7e2f5dd7a65a6e53);
    zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", var_29c208b3e77aa7c0, int(SYMBOL.script_noteworthy));
  }
}

function private function_84d70739aabab4a4() {
  level thread function_7038fcc5de4df138(hashcat(#"hash_139cdc534b66016c", randomintrange(1, 4)), "tw_app_vo", undefined, 5);
  level utility::flag_clear("sh_end_twins_scene");
  s_scene = utility::getStruct("tw_scene_inside");
  playFX(level._effect["tw_scene_spawn"], s_scene.origin);
  level.var_2a41d34c821d2467 = utility::play_loopsound_in_space(#"hash_a456bccbb571f6e3", s_scene.origin);
  s_scene.script_scenescriptbundle = "sat_cin_zm_vig_fly_sisters_standing";
  s_scene thread scene::play(undefined, "idle_holding_hands");
}

function private function_bdfe82a43bd1c0f9() {
  self notify(#"hash_4a1f579b17bcba30");
  self endon(#"hash_4a1f579b17bcba30");
  a_ents = scene::get_entities();

  foreach(ent in a_ents) {
    ent.var_2fc3a5fb762afb6e = 1;
    ent setscriptablepartstate("reveal", "reveal_in");
  }

  if(self.script_scenescriptbundle == "sat_cin_zm_vig_fly_sisters_standing") {
    level utility::flag_wait_any("sh_symbols_solved", "sh_end_twins_scene");
    var_92feb2a5c5e183b8 = 1;
  } else {
    level utility::flag_wait_any("tommy_want_wingy", "sh_end_twins_scene");
  }

  foreach(ent in a_ents) {
    ent setscriptablepartstate("reveal", "reveal_out");
  }

  playFX(level._effect["tw_scene_spawn"], self.origin);

  if(level.var_2a41d34c821d2467) {
    level.var_2a41d34c821d2467 delete();
  }

  wait 3;
  scene::stop();

  if(!var_92feb2a5c5e183b8 || level utility::flag("sh_end_twins_scene")) {
    return;
  }

  s_scene = utility::getStruct("tw_scene_outside");
  playFX(level._effect["tw_scene_spawn"], s_scene.origin);
  level.var_2a41d34c821d2467 = utility::play_loopsound_in_space(#"hash_992414e558bf007d", s_scene.origin);
  s_scene.script_scenescriptbundle = "sat_cin_zm_vig_fly_sisters_dance";
  s_scene thread scene::play(undefined, "dance_idle");
}

function private function_e81e49bf20f8f740(b_skipped, var_9aa8051c29247bff) {}

function private function_6f2a1957e766ffea(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_clear("bad_mama_jamma");
  level utility::flag_wait("chicky_bicky_bambam");
}

function private function_6f53095e3dd6ddc1(params) {
  if(level utility::flag("sh_symbols_solved")) {
    level utility::flag_set("pickle_takes_tomato");
    level utility::flag_set("poppa_bop_boopy");
    level.var_519fe94beba8d651 = &function_af2100bd9d9f70b3;
    level callback::remove("zm_exfil_started", &function_6f53095e3dd6ddc1);
  }
}

function function_305ebaed7ee9b820() {
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["available"].description = &"SHARED_HINTSTRINGS/EXFIL_START_USE_SAT_ALT";
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["exit"].description = &"SHARED_HINTSTRINGS/EXFIL_START_ENTER_PORTAL_ALT";
  namespace_6538eb3d75c4239b::function_24b07fa711a26fa9(#"hash_ab7aac7a31e5b4ae");
}

function function_d23fa1633710dbb9() {
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["available"].description = &"shared_hintstrings/exfil_start_use_sat";
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["exit"].description = &"shared_hintstrings/exfil_start_enter_portal";
  namespace_6538eb3d75c4239b::function_24b07fa711a26fa9();
}

function private function_50b4f6548ab7c3b4() {
  level utility::flag_clear("tommy_want_wingy");
  level utility::flag_set("use_custom_exfil_vfx");
  level callback::add("zm_exfil_started", &function_6f53095e3dd6ddc1);
  level utility::flag_wait("exfil_active");
  level thread function_4feedb2729840388();
  function_1610a3edf83ac662();
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"exfil");
  level callback::remove("zm_exfil_started", &function_6f53095e3dd6ddc1);
  level utility::flag_clear("sh_symbols_solved");
  level utility::flag_clear("sh_symbols_maxed");
  level utility::flag_clear("pickle_takes_tomato");
  level utility::flag_clear("use_custom_exfil_vfx");
  function_2385483d11cbe05();
  function_a3ff094fededb8c6();
  waitframe();

  if(level utility::flag("tommy_want_wingy")) {
    level thread function_e0d5285bfbad4e41();
    level thread function_e9e1eaf652f006b1();
    level utility::flag_wait("bad_mama_jamma");
    level thread function_88183d17cd1118b9();

    do {
      wait 1;
    }
    while(function_41160421ad0382b().size);

    foreach(player in level.players) {
      player utility::ent_flag_clear("player_sh_etp_done");
      player val::reset("sh_com_ev", "round_spawning_ignore_player");
    }
  }
}

function private function_1610a3edf83ac662() {
  while(!level utility::flag("tommy_want_wingy") && level utility::flag("exfil_active")) {
    level utility::waittill_any("tommy_want_wingy", "exfil_active");
  }
}

function private function_4feedb2729840388() {
  level utility::flag_waitopen("exfil_active");
  level.var_519fe94beba8d651 = undefined;
  level utility::flag_clear("use_custom_exfil_vfx");
  function_d23fa1633710dbb9();
}

function private function_af2100bd9d9f70b3(player) {
  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  if(player.sessionstate == "spectator" || player.sessionstate == "intermission") {
    return;
  }

  if(player utility::ent_flag("sat_exfil_completed") || player utility::ent_flag("player_sh_etp_done")) {
    return;
  }

  level utility::flag_set("tommy_want_wingy");
  player namespace_6538eb3d75c4239b::function_9515b3c2d065c86b();
  player utility::ent_flag_clear("showed_exfil_hud_splash");
  player utility::ent_flag_clear("show_exfil_hud");
  player utility::ent_flag_clear("showed_reach_exfil_hud");
  player utility::ent_flag_clear("showed_kill_hvt_hud");
  player val::set("sh_com_ev", "round_spawning_ignore_player", 1);

  if(player.var_819dfee5ff9a56d6) {
    player thread namespace_baeab8c4ae88f2f::function_24702cb9e8d5e4ff();
  }

  if(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466) {
    objidpoolmanager::objective_playermask_hidefrom(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466, player);
  }

  var_6364321927afb964 = utility::getStructArray("sh_tp_spec");
  index = player getentitynumber();
  var_99064b9592368173 = var_6364321927afb964[index];

  if(player utility::ent_flag("consume_fruit_scene_in_prog") || player utility::ent_flag("WW_PLAYER_IN_A_P_SPACE")) {
    player utility::function_adae3a467e19ce3("consume_fruit_scene_in_prog");
    level namespace_8f94bbbfcba5eeaf::function_d5ddbca43097a0ff(var_99064b9592368173);
  } else {
    player.var_c6d48777fc700ed8 = 1;
    player utility::function_32b24db3127bff40("playerTeleport", "scarabOn");
    player playlocalsound(#"hash_651dd2ec6e75b7bd");
    playworldsound(player.origin + (0, 0, 75), #"hash_1084c5d54855b552");
    player setOrigin(var_99064b9592368173.origin);
    player setplayerangles(var_99064b9592368173.angles);
    playworldsound(var_99064b9592368173.origin + (0, 0, 75), #"hash_1084c5d54855b552");
  }

  player utility::ent_flag_set("player_sh_etp_done");
  level utility::flag_set("chicky_bicky_bambam");
  level utility::flag_set("bad_mama_jamma");
  player thread function_182d6cf58ba9ceac();
}

function private function_182d6cf58ba9ceac() {
  self endon(#"death");
  wait 3;
  self.var_c6d48777fc700ed8 = undefined;
}

function private function_41160421ad0382b() {
  a_players = [];

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    foreach(var_4cdafb4532dd9de4 in ["zone_safehouse_interior_upper_bedroom_1", "zone_safehouse_interior_upper_bedroom_2", "zone_safehouse_interior_lower", "zone_safehouse_interior_upper", "zone_safehouse_exterior"]) {
      if(player zone_manager::function_9058d1a09243c6d1(var_4cdafb4532dd9de4)) {
        a_players[a_players.size] = player;
      }
    }
  }

  return a_players;
}

function private function_88183d17cd1118b9() {
  level utility::waittill_any_timeout(15, "sh_combat_go");
  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("safehouse_combat", ["zone_safehouse_interior_upper_bedroom_1", "zone_safehouse_interior_upper_bedroom_2", "zone_safehouse_interior_lower", "zone_safehouse_interior_upper", "zone_safehouse_exterior"], #"safehouse_combat");
  level utility::flag_clear("redo_safehouse_guidance");
  function_59fde114b514c6b5(["zone_safehouse_interior_upper_bedroom_1", "zone_safehouse_interior_upper_bedroom_2", "zone_safehouse_interior_lower", "zone_safehouse_interior_upper", "zone_safehouse_exterior"]);
  level utility::flag_set("sh_combat_done");
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("safehouse_combat");
  level thread function_e0d5285bfbad4e41();
  level thread function_2e41f5dfd839ae29();

  if(level utility::flag("exfil_window_active")) {
    level utility::flag_clear("exfil_window_active");
  }

  wait 1;
  level thread function_32d920119d2d9e06();
  wait 20;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    wait 10;
  }

  foreach(player in level.players) {
    player val::reset("sh_com_ev", "round_spawning_ignore_player");
  }
}

function private function_2e41f5dfd839ae29() {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    if(function_bb944bb3079c8286()) {
      level utility::flag_wait("wanna_wingo_eh");
    } else {
      level utility::flag_wait("sh_combat_done");
      level utility::flag_clear("redo_phone_answered");
      level utility::flag_set("redo_safehouse_guidance");
    }
  }

  level thread namespace_86025c0372db1eb0::function_8d579bd589a6afea();
  level thread function_e0d5285bfbad4e41();
  level waittill(#"hash_e0f5a7e7b88d658b");
  level utility::flag_set("redo_phone_answered");
  level thread function_e0d5285bfbad4e41();
}

function private function_e9e1eaf652f006b1() {
  level thread function_7038fcc5de4df138(hashcat(#"hash_cef2383be0f63695", randomintrange(1, 4)), "tw_sys_vo", undefined, 1);
  s_scene = utility::getStruct("tw_scene_success");
  s_scene.script_scenescriptbundle = "sat_cin_zm_vig_fly_sisters_chalk_both";
  scene::add_scene_func(s_scene, &function_568002bbf54dabbd, "callback_play");
  s_scene scene::play();
}

function private function_568002bbf54dabbd() {
  playFX(level._effect["tw_scene_spawn"], self.origin);
  a_ents = scene::get_entities();

  foreach(ent in a_ents) {
    ent.var_2fc3a5fb762afb6e = 1;
    ent setscriptablepartstate("reveal", "reveal_in");
  }

  trigger = spawn("trigger_radius", self.origin, 0, 256, 64);

  while(!level utility::flag("sh_combat_go")) {
    trigger waittill(#"trigger", player);

    if(isPlayer(player)) {
      break;
    }
  }

  trigger delete();

  foreach(ent in a_ents) {
    ent setscriptablepartstate("reveal", "reveal_out");
  }

  wait 2.5;
  playFX(level._effect["tw_scene_spawn"], self.origin);
  scene::stop();

  if(level.var_2a41d34c821d2467) {
    level.var_2a41d34c821d2467 delete();
  }

  foreach(ent in a_ents) {
    ent delete();
  }

  if(!isDefined(level.var_26112dbbdc1ccb65.var_10f4671cb3ccf1be)) {
    level.var_26112dbbdc1ccb65.var_10f4671cb3ccf1be = 0;
  } else if(level.var_26112dbbdc1ccb65.var_10f4671cb3ccf1be >= level.players.size) {
    wait 5;
    level utility::flag_set("sh_combat_go");
    return;
  }

  level.var_26112dbbdc1ccb65.var_10f4671cb3ccf1be++;
  playFX(level._effect["tw_reward_spawn"], self.origin);
  spawnoptions = common_item::function_bc5ff2958b71a708(self.origin);
  item = common_item::function_61c2c0251e742ffd(%"itemspawnentry:zm_t10_item_aether_crystal", 1, spawnoptions);
  level endon(#"sh_combat_go");
  item waittill(#"death");
  level thread function_f6d966d009619667(#"hash_a165995a5194e1fa", "sym_dis_vo", [player], #"hash_5212ed7ec42f115a");
  level utility::flag_set("sh_combat_go");
}

function private function_59fde114b514c6b5(var_42497e720336895b) {
  level utility::flag_set("sh_combat_go");
  level utility::flag_clear("sh_drop_max_ammo");
  level thread function_e0d5285bfbad4e41();
  level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08 = [];
  var_3046be002fd6398 = zone_spawner::function_20c574a6ba7cc5c6(var_42497e720336895b, "zombie_shade");
  var_d70d76bf718d7f50 = zone_spawner::function_20c574a6ba7cc5c6(var_42497e720336895b, "zombie_ghoul");
  var_c4ecd4c412a50081 = 3;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_c4ecd4c412a50081 = 2;
  }

  var_c4ecd4c412a50081 = getdvarint(@ "hash_c087c0659cc5e64d", var_c4ecd4c412a50081);

  var_bc037a366edd1d10 = 1;
  var_222f3f29a3370712 = 8;

  for(Waves = 1; Waves <= var_c4ecd4c412a50081; Waves++) {
    var_3046be002fd6398 = arrayrandomize(var_3046be002fd6398);

    for(i = 0; i < var_222f3f29a3370712; i++) {
      spawner = var_3046be002fd6398[i];

      if(!spawner) {
        spawner = utility::array_random(var_3046be002fd6398);
      }

      level thread function_b2f8e4e6b4fbeebe(spawner, "zombie_shade");
      wait 0.25;
    }

    wait 5;
    var_d70d76bf718d7f50 = arrayrandomize(var_d70d76bf718d7f50);

    for(i = 0; i < var_bc037a366edd1d10; i++) {
      spawner = var_d70d76bf718d7f50[i];

      if(!spawner) {
        spawner = utility::array_random(var_d70d76bf718d7f50);
      }

      level thread function_b2f8e4e6b4fbeebe(spawner, "zombie_ghoul", Waves);
      wait 1;
    }

    var_222f3f29a3370712 += function_41160421ad0382b().size;
    var_bc037a366edd1d10++;
    wait 10;
  }

  var_95f5892a1a357d07 = gettime() + utility::function_4b74c15943231980(30);

  do {
    wait 1;
    level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08 = function_5713d46873b29625(level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08);
    level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08 = function_46f9072493651dc9(level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08);
  }
  while(level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08.size > 0 && gettime() < var_95f5892a1a357d07);

  level utility::flag_clear("sh_combat_go");
}

function private function_b2f8e4e6b4fbeebe(spawner, var_ff75798b22968d50, var_909487a97fce4608) {
  ai = agent_manager::spawn_agent(var_ff75798b22968d50, spawner.origin, spawner.angles);

  if(!ai) {
    return;
  }

  ai zm_utility::function_3954de7ad69d2e6d();

  if(var_ff75798b22968d50 == "zombie_shade") {
    ai.var_d26d1e568f55c0e4 = 1;
  }

  level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08 = arraycombineunique(level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08, [ai]);

  if(var_ff75798b22968d50 == "zombie_ghoul" && var_909487a97fce4608 == 3) {
    ai callback::add("on_zombie_ai_killed", &function_32d920119d2d9e06);
  }

  ai agent_spawner::function_ce10e453e7f7bb8e(spawner);
}

function private function_32d920119d2d9e06(params) {
  if(level utility::flag("sh_drop_max_ammo")) {
    return;
  }

  level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08 = function_5713d46873b29625(level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08);
  level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08 = function_46f9072493651dc9(level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08);

  if(level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08.size < 1 || level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08.size == 1 && level.var_26112dbbdc1ccb65.var_a36bb529ae3e5a08[0] == self) {
    level utility::flag_set("sh_drop_max_ammo");

    if(!isai(self) || self.var_66f3cbed3259b86f) {
      v_drop = utility::getStruct("tw_scene_success").origin;
    } else {
      v_drop = self.origin;
    }

    level thread powerups::function_7275e99e3c9ca9a2("full_ammo", v_drop, "quest");
  }
}

function private function_3915abc11dddc885() {
  level utility::flag_wait("begin_round_logic");
  level utility::flag_wait("initial_player_spawned");

  if(function_41160421ad0382b().size) {
    level thread function_2e41f5dfd839ae29();
  }
}

function private function_f2ca61ca9764938b(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("chicky_bicky_bambam");
  level utility::flag_set("poppa_bop_boopy");
  level thread function_52708afcf151d781();
  level callback::add("on_agent_spawned", &function_76fe1eedc502b68c);
  level callback::add(#"on_ai_killed", &function_c2d1b5c595b03786, {
    #trigger: getnoentvolumearray("trig_forge_main", #targetname)[0]
  });
  namespace_86025c0372db1eb0::function_e31fd04f8a18de90();

  if(level.var_2a41d34c821d2467) {
    level.var_2a41d34c821d2467 delete();
  }

  if(var_9aa8051c29247bff || b_skipped) {
    level thread function_3915abc11dddc885();
  }
}

function private function_609ed56842cbaafc(b_skipped, var_9aa8051c29247bff) {
  level.var_26112dbbdc1ccb65.var_d05c101ef52472fa namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_f9499f4a1111e405, 1);
  level utility::flag_wait("wanna_wingo_eh");
}

function private function_f9499f4a1111e405(params) {
  if(namespace_fb063fc109fff64c::function_3a1514a781375202(params)) {
    level thread function_9871046f81bebaa1(self, params);
  }

  return params.idamage;
}

function private function_9871046f81bebaa1(var_6eeca2ab32c01c10, var_4d638cfb856af7b6) {
  level endon(#"game_ended");
  var_9af36599142ce77f = var_4d638cfb856af7b6.einflictor;
  e_player = var_4d638cfb856af7b6.eattacker;
  var_264a09acc59facf0 = e_player.origin;
  var_6eeca2ab32c01c10 setscriptablepartstate("health", "ignore_damage");
  var_6eeca2ab32c01c10 namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_f9499f4a1111e405, 0);
  var_60958ee5b2d8f407 = utility::getStruct("safehouse_ambi_t");
  level utility::flag_set("hueh_ho_hiya");

  if(!var_9af36599142ce77f) {
    level thread function_3a848e0b5b120023(var_264a09acc59facf0, var_60958ee5b2d8f407.origin + (0, 0, 72));
    level thread function_e0d5285bfbad4e41();
    return;
  }

  var_9af36599142ce77f.var_cfb11de0d6c22510 = 1;
  waitframe();
  var_8a8aa5cafc8f73be = 1.5;
  var_a186d6448bd89507 = 1;
  var_739dfdc119196047 = 1.75;
  var_9af36599142ce77f moveTo(var_6eeca2ab32c01c10.origin, var_8a8aa5cafc8f73be);
  wait var_8a8aa5cafc8f73be;
  var_6eeca2ab32c01c10.e_mover = utility::spawn_model("tag_origin", var_6eeca2ab32c01c10.origin, var_6eeca2ab32c01c10.angles);
  var_6eeca2ab32c01c10 scriptablesetparententity(var_6eeca2ab32c01c10.e_mover, (0, 0, 0), (0, 0, 0));
  var_6eeca2ab32c01c10.e_mover thread utility::follow_spiral(3, 12, (0, 0, 1), 64, var_a186d6448bd89507 + var_739dfdc119196047, var_9af36599142ce77f, 3);
  var_6eeca2ab32c01c10.e_mover rotateby((720, 150, 360), var_a186d6448bd89507 + var_739dfdc119196047);
  wait var_a186d6448bd89507;
  var_9af36599142ce77f moveTo(var_60958ee5b2d8f407.origin, var_739dfdc119196047);
  wait var_739dfdc119196047;

  if(var_9af36599142ce77f) {
    playworldsound(var_9af36599142ce77f.origin + (0, 0, 75), #"hash_f59d17e393281a03");
    var_9af36599142ce77f utility::function_7c10ea82c1e305b8("cyclone", "out_pap");
    var_9af36599142ce77f utility::delaycall(2, &delete);
  }

  function_3a848e0b5b120023(var_264a09acc59facf0, var_6eeca2ab32c01c10.origin);

  if(var_6eeca2ab32c01c10.e_mover) {
    var_6eeca2ab32c01c10.e_mover delete();
  }

  if(var_6eeca2ab32c01c10) {
    var_6eeca2ab32c01c10 freescriptable();
  }

  wait 1;
  level thread function_e0d5285bfbad4e41();
}

function private function_3a848e0b5b120023(var_efed17415279c75a, var_c319499aa3853093) {
  v_ground = getgroundposition(var_efed17415279c75a, 1);
  var_a6c472c7f8fa4121 = v_ground + (0, 0, 5);
  spawnoptions = common_item::function_f5dfaa3bbdf99a33(var_a6c472c7f8fa4121, var_c319499aa3853093);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.var_9161cf0784b6951d = 1;
  level.var_26112dbbdc1ccb65.var_1b004718c0efb9be = common_item::function_61c2c0251e742ffd(%"hash_1f703d826612b19", undefined, spawnoptions);
  info = {
    #item: level.var_26112dbbdc1ccb65.var_1b004718c0efb9be
  };
  info.info = info;
  level callback::add(#"player_item_pickup", &function_c86e5fd5e1ce400f, info);
}

function private function_c86e5fd5e1ce400f(params, info) {
  if(params.item == info.item || params.itembundlename == % "hash_1f703d826612b19") {
    level utility::flag_set("wanna_wingo_eh");
    level zm_quest::function_55fa563df88a2834(#"hash_eddef57694149fc8", #"hash_d13841b22911b204", 1, self);
    level callback::remove(#"player_item_pickup", &function_c86e5fd5e1ce400f, info.info);
    level thread function_f6d966d009619667(#"hash_34b8dbfc84a4cfd0", "fin_aye_vo", [self], #"hash_5212ed7ec42f115a");
  }
}

function private function_d92f3a5417f72b8f(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("hueh_ho_hiya");
  level utility::flag_set("wanna_wingo_eh");
  level utility::flag_set("sat_ww_scarab_papd");

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("sh_combat_done");
  }

  level.var_3c874d3f031f6c50 = 1;
  level notify(#"hash_e9164b5b9263e652");
  level zm_quest::function_98432f89334662d5(#"hash_eddef57694149fc8", 1);
  level zm_quest::function_b57dfe9625966b0b(#"hash_eddef57694149fc8", 0, #"hash_d13841b22911b204", 1, 1);
  level zm_quest::function_44fe3dcaa8005357();
  level callback::add(#"hash_234602ce81ae619b", &function_660c7a8837bf677d);
  level callback::add(#"hash_db23ebf23acc8885", &function_84d4d612ebe5b7f7);
}

function private function_e287873976b84063(b_skipped, var_9aa8051c29247bff) {
  level thread function_e0d5285bfbad4e41();
  level utility::flag_wait("party_pants_pico");
}

function private function_c29ef060264b0a64(final_origin, player) {
  self endon(#"death");
  player_origin = player.origin ?? final_origin;
  eye_origin = self.origin;
  eye_angles = self.angles;

  if(!isDefined(level.var_851d59fc0145cbf0)) {
    level.var_851d59fc0145cbf0 = spawn("script_model", final_origin);
    level.var_851d59fc0145cbf0 setModel("tag_origin");
    level.var_851d59fc0145cbf0 moveTo(final_origin, 0.5, 0.5);
  } else {
    level.var_851d59fc0145cbf0 moveTo(final_origin, 0.5, 0.5);
  }

  wait 1;
  self setscriptablepartstate("base", "upgraded");
  var_b23ed0a561be8302 = vectortoangles(player_origin - eye_origin);
  var_45ad5b627b21e31 = (eye_angles[0], var_b23ed0a561be8302[1], eye_angles[2]);
  level.var_851d59fc0145cbf0 rotateTo(var_45ad5b627b21e31, 0.5, 0, 0);
  wait 0.5;

  if(self) {
    thread namespace_baeab8c4ae88f2f::function_a67361ffee16b320();
  }
}

function private function_660c7a8837bf677d(params) {
  level.var_3c874d3f031f6c50 = undefined;
  var_f9f1b9f7be63069f = params.scriptable;

  if(!var_f9f1b9f7be63069f) {
    level utility::flag_wait("ncfds_spawned");
    var_7c00f823b7c297d4 = params.var_872cda73afffcfb8;

    foreach(scriptable in level.var_373ac71123cfade7) {
      if(int(scriptable.interact.var_4542fcb18602429b) == var_7c00f823b7c297d4) {
        if(!isDefined(level.var_cb500ca89b62b266)) {
          var_6eeca2ab32c01c10 = spawnscriptable(%"hash_1b0e4bdaf4d184c9", scriptable.interact.origin, scriptable.angles);
          level.var_cb500ca89b62b266 = var_6eeca2ab32c01c10;
        }

        scriptable.interact.var_c62a3e81dd2e88bd = 1;
        scriptable.var_c62a3e81dd2e88bd = 1;
        scriptable.vfx_off.var_c62a3e81dd2e88bd = 1;
        scriptable.vfx.var_c62a3e81dd2e88bd = 1;
        var_f9f1b9f7be63069f = scriptable.interact;
        break;
      }
    }

    foreach(player in level.players) {
      foreach(vfx in level.var_2c4ae363d9399fc4) {
        vfx function_d6a7b7ef13a57f38(player);
      }
    }

    level.var_cb500ca89b62b266 setscriptablepartstate("base", "upgraded");
  }

  if(!isDefined(level.var_cb500ca89b62b266)) {
    var_6eeca2ab32c01c10 = spawnscriptable(%"hash_1b0e4bdaf4d184c9", var_f9f1b9f7be63069f.origin, var_f9f1b9f7be63069f.angles);
    level.var_cb500ca89b62b266 = var_6eeca2ab32c01c10;
  }

  final_origin = var_f9f1b9f7be63069f.origin + (0, 0, 0);
  level.var_cb500ca89b62b266.var_f9f1b9f7be63069f = var_f9f1b9f7be63069f;
  playworldsound(var_f9f1b9f7be63069f.origin + (0, 0, 25), #"hash_e057382250705d90");
  level.var_cb500ca89b62b266.var_f9f1b9f7be63069f.PEDESTAL.vfx setscriptablepartstate("icon", "active_upgrade");
  level.var_cb500ca89b62b266 function_c29ef060264b0a64(final_origin, params.player);
  zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", #"hash_be8c8ce0f6aea2c4", int(var_f9f1b9f7be63069f.var_4542fcb18602429b));
  level zm_quest::function_b57dfe9625966b0b(#"hash_eddef57694149fc8", 0, #"hash_d13841b22911b204", 0, 1);
  wait 1;
  playrumbleonposition("artillery_rumble_light", var_f9f1b9f7be63069f.origin);
  earthquake(0.2, 1.5, var_f9f1b9f7be63069f.origin, 1200);
  level utility::flag_set("party_pants_pico");
  level thread function_f6d966d009619667(#"hash_78987cae5ae8057e", "up_ped_vo", [params.player], #"hash_5212ed7ec42f115a");
}

function private function_84d4d612ebe5b7f7(params) {
  if(params.scriptable.type != % "hash_1b0e4bdaf4d184c9") {
    return;
  }

  if(zm_quest::function_b0a5181ebe7bb905() && !level utility::flag("mq_tmp_guidance_go")) {
    return;
  }

  if(level.var_cb500ca89b62b266.var_f9f1b9f7be63069f.PEDESTAL.vfx) {
    level.var_cb500ca89b62b266.var_f9f1b9f7be63069f.PEDESTAL.vfx setscriptablepartstate("icon", "active");
  }

  v_move = self getcentroid();
  zm_quest::function_6265be8d0549e1b1(#"hash_3757a1a15a487f02", #"hash_be8c8ce0f6aea2c4");
  var_6eeca2ab32c01c10 = params.scriptable;
  var_6eeca2ab32c01c10 utility::scriptable_clearparententity();
  level.var_851d59fc0145cbf0 notify(#"hash_ebc9907d9d1f23c2");
  var_6eeca2ab32c01c10.var_f9f1b9f7be63069f.var_c62a3e81dd2e88bd = undefined;
  var_6eeca2ab32c01c10.var_f9f1b9f7be63069f.PEDESTAL.vfx.var_c62a3e81dd2e88bd = undefined;
  var_6eeca2ab32c01c10.var_f9f1b9f7be63069f.PEDESTAL.vfx_off.var_c62a3e81dd2e88bd = undefined;
  var_6eeca2ab32c01c10.var_f9f1b9f7be63069f = undefined;
  var_6eeca2ab32c01c10 setscriptablepartstate("grapple", "off");

  if(!var_6eeca2ab32c01c10.e_mover) {
    var_6eeca2ab32c01c10.e_mover = utility::spawn_model("tag_origin", var_6eeca2ab32c01c10.origin, var_6eeca2ab32c01c10.angles);
  }

  var_6eeca2ab32c01c10 scriptablesetparententity(var_6eeca2ab32c01c10.e_mover);
  n_move_time = distance(var_6eeca2ab32c01c10.e_mover.origin, v_move) / 500;
  var_6eeca2ab32c01c10.e_mover moveTo(v_move, n_move_time);
  wait n_move_time;

  if(var_6eeca2ab32c01c10.e_mover) {
    var_6eeca2ab32c01c10.e_mover delete();
  }

  if(var_6eeca2ab32c01c10) {
    var_6eeca2ab32c01c10 freescriptable();
  }

  level.var_cb500ca89b62b266 = undefined;
  level zm_quest::function_55fa563df88a2834(#"hash_eddef57694149fc8", #"hash_d13841b22911b204", 1, self);
  level zm_quest::function_b57dfe9625966b0b(#"hash_eddef57694149fc8", 0, #"hash_d13841b22911b204", 1, 1);
  level.var_3c874d3f031f6c50 = 1;
}

function private function_149d0a536393d264(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("party_pants_pico");
  level thread function_242ddf91d627422e(var_9aa8051c29247bff);
  scriptable::scriptable_adddamagedcallback(&function_d5eff97086e41da5);

  if(var_9aa8051c29247bff) {
    var_872cda73afffcfb8 = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", #"hash_be8c8ce0f6aea2c4");

    if(isDefined(var_872cda73afffcfb8)) {
      level thread function_660c7a8837bf677d({
        #var_872cda73afffcfb8: var_872cda73afffcfb8
      });
    }

    return;
  }

  if(b_skipped) {
    level thread function_660c7a8837bf677d({
      #var_872cda73afffcfb8: 1
    });
  }
}

function private function_c3c8a5b2ecf37862(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_wait("tiki_taco_time");
}

function private function_242ddf91d627422e(var_97787b06ac7d7c0f) {
  level.var_26112dbbdc1ccb65 utility::ent_flag_wait("mq_quest_init_done");

  foreach(SEAL in level.var_26112dbbdc1ccb65.var_2a106eed0f98b74b) {
    SEAL setscriptablepartstate("grapple", "on");
  }

  level.var_26112dbbdc1ccb65.var_7bf25d8a4bb1407d = [];
  level.var_26112dbbdc1ccb65.var_e31bdef865187d99 = [];
  var_e8901bd0397d83d0 = getscriptbundle("zombieaisettings:settings_zombie_loom");
  aisettings = getscriptbundle(var_e8901bd0397d83d0.var_394d3c5e6fa40c50);
  var_b76961745b0afeec = {
    #var_117ffe14504a5d0d: aisettings.var_117ffe14504a5d0d / 100, #var_d520bd594ad1bf27: 5, #var_7e3f71d4e5078658: 1, #var_ce84e974506d2c50: aisettings.var_ce84e974506d2c50, #var_659578f5e8d63be4: "loom_cocoon_activate", #var_4016a2314b839e98: aisettings.var_4016a2314b839e98, #var_21ad7d10138bed0a: aisettings.var_21ad7d10138bed0a, #var_10ff74dbc3145263: aisettings.var_10ff74dbc3145263
  };
  currentround = zm_utility::get_round_number();
  var_633489ee645e852b = int(namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", currentround));
  var_9413dc3c98686381 = getEntArray("forge_sealed_panel", #targetname);

  foreach(var_1af8bf945e6e471c in var_9413dc3c98686381) {
    var_de6c93d7f32ef644 = utility::getStructArray(var_1af8bf945e6e471c.target);

    foreach(var_842fa13b8b6589c5 in var_de6c93d7f32ef644) {
      var_b76961745b0afeec.var_d520bd594ad1bf27 = 5 + randomfloat(4);
      var_a32bb206cd76393 = namespace_d8b2e96388216f48::function_a840d492e2d85efb(var_842fa13b8b6589c5.origin, var_842fa13b8b6589c5.angles, var_b76961745b0afeec, var_633489ee645e852b);

      if(!isDefined(var_1af8bf945e6e471c.var_7bf25d8a4bb1407d)) {
        var_1af8bf945e6e471c.var_7bf25d8a4bb1407d = [];
      }

      var_1af8bf945e6e471c.var_7bf25d8a4bb1407d[var_1af8bf945e6e471c.var_7bf25d8a4bb1407d.size] = var_a32bb206cd76393;
      level.var_26112dbbdc1ccb65.var_7bf25d8a4bb1407d[level.var_26112dbbdc1ccb65.var_7bf25d8a4bb1407d.size] = var_a32bb206cd76393;
    }

    a_targets = getentitylessscriptablearray(var_1af8bf945e6e471c.target, #targetname);

    foreach(target in a_targets) {
      if(target.type == % "hash_146a132d3a999c6d") {
        if(var_97787b06ac7d7c0f) {
          var_c603fefd86005802 = function_d32e94a4b84c30a5(target.script_noteworthy, #"hash_e95eb8492b771f78");
        }

        if(!istrue(var_c603fefd86005802)) {
          target setscriptablepartstate("grapple", "on");
          target.var_1af8bf945e6e471c = var_1af8bf945e6e471c;

          if(!isDefined(var_1af8bf945e6e471c.var_1d452ca67233f1c)) {
            var_1af8bf945e6e471c.var_1d452ca67233f1c = [];
          }

          var_1af8bf945e6e471c.var_1d452ca67233f1c[var_1af8bf945e6e471c.var_1d452ca67233f1c.size] = target;
        } else {
          target setscriptablepartstate("base", "off");
          target setscriptablepartstate("health", "ignore_damage");
        }

        level.var_26112dbbdc1ccb65.var_e31bdef865187d99[int(target.script_noteworthy)] = target;
        continue;
      }

      if(var_97787b06ac7d7c0f) {
        var_1e07bcf1649aef77 = function_d32e94a4b84c30a5(target.script_noteworthy, #"hash_8030592f25657848");
      }

      if(!istrue(var_1e07bcf1649aef77)) {
        if(!isDefined(var_1af8bf945e6e471c.var_7bf25d8a4bb1407d)) {
          var_1af8bf945e6e471c.var_7bf25d8a4bb1407d = [];
        }

        var_1af8bf945e6e471c.var_7bf25d8a4bb1407d[var_1af8bf945e6e471c.var_7bf25d8a4bb1407d.size] = target;
        level.var_26112dbbdc1ccb65.var_7bf25d8a4bb1407d[level.var_26112dbbdc1ccb65.var_7bf25d8a4bb1407d.size] = target;
        target.var_1af8bf945e6e471c = var_1af8bf945e6e471c;
        target.var_5915d79babb480d6 = 0;
        target.var_436fc13baa7377d8 = 1;
        target.elementalweakness["fire"] = 1;
        target setscriptablepartstate("base", "on");
        target namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_e631a80fffe959a3, 1);
        continue;
      }

      target setscriptablepartstate("base", "off");
      target setscriptablepartstate("health", "ignore_damage");
    }

    if(!var_1af8bf945e6e471c.var_1d452ca67233f1c) {
      var_1af8bf945e6e471c thread function_26521cf5c5dfe949(var_97787b06ac7d7c0f);
    }
  }

  if(!isDefined(zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", #"hash_e95eb8492b771f78"))) {
    bitmask = 0;

    for(i = 0; i < level.var_26112dbbdc1ccb65.var_e31bdef865187d99.size; i++) {
      bitmask |= 1 << i;
    }

    zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", #"hash_e95eb8492b771f78", bitmask);
  }

  if(!isDefined(zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", #"hash_8030592f25657848"))) {
    bitmask = 0;

    for(i = 0; i < level.var_26112dbbdc1ccb65.var_7bf25d8a4bb1407d.size; i++) {
      bitmask |= 1 << i;
    }

    zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", #"hash_8030592f25657848", bitmask);
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level thread function_f1f181895831d365(var_9413dc3c98686381);
  }
}

function private function_c1e9dfea56215227(var_1af8bf945e6e471c, var_e12f26713e8411c0) {
  var_7c00f823b7c297d4 = strtok(var_1af8bf945e6e471c.target, "fspt_")[0];
  s_loc = utility::getStruct("forge_eng_tr_block_" + var_7c00f823b7c297d4);
  var_b2f8e5c576d3e25f = getnodesinradius(s_loc.origin, 72, 0);

  foreach(node in var_b2f8e5c576d3e25f) {
    function_30dc1efdafe7681e(node, var_e12f26713e8411c0);
  }
}

function private function_d32e94a4b84c30a5(n_index, str_key) {
  bitmask = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", str_key);
  return (bitmask & 1 << int(n_index)) == 0;
}

function private function_cafc24dfffbfc7fa(n_index, str_key) {
  bitmask = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", str_key);
  bitmask &= ~(1 << int(n_index));
  zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", str_key, bitmask);
}

function private function_f1f181895831d365(var_9413dc3c98686381) {
  wait 0.1;
  level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87 = [];
  level.var_26112dbbdc1ccb65.var_b156e78e204b43 = [];
  var_6481a266d2017be3 = [];
  var_7c00f823b7c297d4 = 1;

  for(i = 0; i < var_9413dc3c98686381.size; i++) {
    foreach(var_1af8bf945e6e471c in var_9413dc3c98686381) {
      str_id = strtok(var_1af8bf945e6e471c.target, "fspt_")[0];

      if(int(str_id) == var_7c00f823b7c297d4) {
        var_6481a266d2017be3[var_6481a266d2017be3.size] = var_1af8bf945e6e471c;
        var_7c00f823b7c297d4++;
        break;
      }
    }
  }

  foreach(var_1af8bf945e6e471c in var_6481a266d2017be3) {
    level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87 = var_1af8bf945e6e471c.var_1d452ca67233f1c;

    foreach(SEAL in level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87) {
      if(SEAL getscriptablepartstate("base") != "on") {
        level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87 = arrayremove(level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87, SEAL);
      }
    }

    level thread function_e0d5285bfbad4e41();
    utility::array_wait(level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87, "seal_removed");
  }

  waitframe();
  var_3282e3242b42e98a = arrayreverse(var_6481a266d2017be3);

  foreach(var_1af8bf945e6e471c in var_3282e3242b42e98a) {
    foreach(web in var_1af8bf945e6e471c.var_7bf25d8a4bb1407d) {
      if(isDefined(web) && !isent(web) && web getscriptablepartstate("base") == "on") {
        level.var_26112dbbdc1ccb65.var_b156e78e204b43[level.var_26112dbbdc1ccb65.var_b156e78e204b43.size] = web;
      }
    }
  }

  level thread function_e0d5285bfbad4e41();
  level utility::flag_wait("tiki_taco_time");
  level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87 = undefined;
  level.var_26112dbbdc1ccb65.var_b156e78e204b43 = undefined;
}

function private function_d5eff97086e41da5(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!eattacker.var_32e68c63905a0787) {
    return;
  }

  if(instance.type == % "hash_146a132d3a999c6d" && einflictor.equipmentref && einflictor.equipmentref == "equip_grappling_hook_upgraded") {
    eattacker damagefeedback::updatehitmarker("standard", undefined, undefined, 0, undefined);
    instance setscriptablepartstate("base", "hit");
    instance setscriptablepartstate("health", "ignore_damage");
    instance thread function_1f996d374ae162ca(vdir, vpoint);
    instance notify(#"seal_removed");
    var_dc762df2d8e50fe7 = eattacker getplayerclientnum();
    level thread function_f6d966d009619667("str_play_bc_generic_vo_instead", "rem_sel_vo_" + var_dc762df2d8e50fe7, [eattacker], #"bc_flavor_player_positive");

    if(instance.var_1af8bf945e6e471c) {
      instance.var_1af8bf945e6e471c.var_1d452ca67233f1c = arrayremove(instance.var_1af8bf945e6e471c.var_1d452ca67233f1c, instance);

      if(level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87) {
        level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87 = arrayremove(level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87, instance);
      }

      level thread function_e0d5285bfbad4e41();
      function_cafc24dfffbfc7fa(instance.script_noteworthy, #"hash_e95eb8492b771f78");

      if(instance.var_1af8bf945e6e471c.var_1d452ca67233f1c.size == 0) {
        instance.var_1af8bf945e6e471c thread function_26521cf5c5dfe949();
        level thread function_f6d966d009619667(#"hash_5b28032badbd54f4", "rem_pan_vo", [eattacker], undefined, 1);
      }

      return;
    }

    level utility::flag_set("unsealed_lever" + instance.var_8ff12f2d202531c5);
    function_cafc24dfffbfc7fa(instance.var_8ff12f2d202531c5, #"hash_87c25a640efbd1c9");
    level.var_26112dbbdc1ccb65.var_2a106eed0f98b74b = arrayremove(level.var_26112dbbdc1ccb65.var_2a106eed0f98b74b, instance);
    level thread function_e0d5285bfbad4e41();

    foreach(var_841dac5640eb3f41 in level.var_26112dbbdc1ccb65.var_d38c1e11055bbed4) {
      if(var_841dac5640eb3f41.var_8ff12f2d202531c5 == instance.var_8ff12f2d202531c5) {
        var_841dac5640eb3f41 setscriptablepartstate("ping", "on");
        break;
      }
    }

    if(instance.var_673b245c49014a1a) {
      instance.var_673b245c49014a1a.var_8ff12f2d202531c5 = instance.var_8ff12f2d202531c5;
    }
  }
}

function private function_1f996d374ae162ca(vdir, vpoint) {
  var_ef97a4c343d57f38 = 1310;

  if(self.var_1af8bf945e6e471c) {
    var_ef97a4c343d57f38 = 960;
  }

  var_5bb3110d4203b0b = utility::spawn_model("sat_zm_forge_seal", self.origin, self.angles);
  var_5bb3110d4203b0b thread function_b2362b54d7211226();
  vforward = anglesToForward(var_5bb3110d4203b0b.angles);
  var_5bb3110d4203b0b moveTo(var_5bb3110d4203b0b.origin + vforward * 4, level.framedurationseconds);
  wait level.framedurationseconds;
  var_5bb3110d4203b0b physicslaunchserver(vpoint, vdir * -420);
  var_52bb832d79c4ff38 = var_5bb3110d4203b0b.origin;

  do {
    wait 0.1;

    if(var_5bb3110d4203b0b) {
      var_52bb832d79c4ff38 = var_5bb3110d4203b0b.origin;
      continue;
    }

    break;
  }
  while(var_5bb3110d4203b0b.origin[2] > var_ef97a4c343d57f38);

  playworldsound(var_5bb3110d4203b0b.origin ?? var_52bb832d79c4ff38, #"hash_b0db9950dffd9196");

  if(!var_5bb3110d4203b0b) {
    return;
  }

  do {
    v_start = var_5bb3110d4203b0b.origin;
    wait 0.2;
    var_c1e6801b73610565 = var_5bb3110d4203b0b.origin;
  }
  while(var_5bb3110d4203b0b && distancesquared(v_start, var_c1e6801b73610565) > 0.1);

  if(var_5bb3110d4203b0b && self.var_8293dcbfaa9d666e) {
    var_5bb3110d4203b0b linkTo(self.var_8293dcbfaa9d666e);

    if(self.var_8293dcbfaa9d666e.targetname != "nexus_ring_1") {
      var_5bb3110d4203b0b.var_689ef52e5650ffbf = 1;
    }
  }
}

function private function_b2362b54d7211226() {
  self endon(#"death");
  wait 5;

  if(!self.var_689ef52e5650ffbf) {
    self delete();
  }
}

function private function_26521cf5c5dfe949(var_97787b06ac7d7c0f) {
  wait 0.2;
  self moveTo(self.origin - (0, 0, 166), 1.2, 0.5);
  self playSound(#"hash_7ad2c1d0fe7fa6da");
  playrumbleonposition("artillery_rumble_light", self.origin);
  thread function_1967a71ba82f1950();

  foreach(var_a32bb206cd76393 in self.var_7bf25d8a4bb1407d) {
    if(isent(var_a32bb206cd76393)) {
      if(var_97787b06ac7d7c0f) {
        var_a32bb206cd76393 delete();
        continue;
      }

      var_a32bb206cd76393 utility::ent_flag_set("loom_cocoon_activate");
    }
  }

  wait 1.2;
  function_c1e9dfea56215227(self, 1);
}

function private function_1967a71ba82f1950() {
  self endon(#"death");
  wait 1.2;
  earthquake(0.3, 0.75, self.origin, 1800);
  playrumbleonposition("artillery_rumble", self.origin);
}

function private function_e631a80fffe959a3(params) {
  if(!isPlayer(params.eattacker)) {
    return false;
  }

  var_16680fe0ae17804c = utility::isexplosivedamage(params.smeansofdeath);
  var_16d9e23a1f2bd68a = namespace_fb063fc109fff64c::function_3a1514a781375202(params.einflictor);
  var_6533c6f51a3333dd = damage::function_17032bfefd0f2bff(params.objweapon, params.smeansofdeath, params.eattacker) || dragonsbreath::isdragonsbreathweapon(params.objweapon);

  if(params.var_5e5a2456deacd236 != "fire" && !utility::isfiredamage(params.smeansofdeath) && !utility::ismeleedamage(params.smeansofdeath) && !var_16680fe0ae17804c && !var_16d9e23a1f2bd68a && !var_6533c6f51a3333dd) {
    return false;
  }

  if(var_16680fe0ae17804c) {
    var_84e7571b2e2630d4 = 1;
  } else {
    self.var_5915d79babb480d6 += 1;

    if(var_16d9e23a1f2bd68a) {
      self.var_5915d79babb480d6 += 3;
    }

    if(self.type == "zm_sat_scarab_forge_web_engine_1" || self.type == % "zm_sat_scarab_forge_web_engine_1") {
      var_6b34ba6abc983fd1 = 16;
    } else {
      var_6b34ba6abc983fd1 = 8;
    }

    if(self.var_5915d79babb480d6 < var_6b34ba6abc983fd1) {
      var_84e7571b2e2630d4 = 0;
    }
  }

  if(var_6533c6f51a3333dd) {
    element = "fire";
  }

  if(!isDefined(params.objweapon)) {
    params.objweapon = level.weaponnone;
  }

  if(!isDefined(element)) {
    element = zombie_damage::get_element(params.objweapon, params.eattacker, params.smeansofdeath);
  }

  namespace_9d8e359c3b1041e5::displaydamagenumber_sharedfunc(params.eattacker, self, "none", params.smeansofdeath, params.objweapon, int(params.idamage), params.vpoint, 0, element, 0, 0);

  if(var_84e7571b2e2630d4 == 0) {
    return true;
  }

  self setscriptablepartstate("base", "hit");
  self setscriptablepartstate("health", "ignore_damage");
  self.var_4adbbc9bc3b00a42 = 1;
  function_cafc24dfffbfc7fa(self.script_noteworthy, #"hash_8030592f25657848");
  namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_e631a80fffe959a3, 0);

  if(level.var_26112dbbdc1ccb65.var_b156e78e204b43) {
    level.var_26112dbbdc1ccb65.var_b156e78e204b43 = arrayremove(level.var_26112dbbdc1ccb65.var_b156e78e204b43, self);
  }

  function_9b9c325cb8501fb0(self);
  function_7e3f9a68cc71bd7b(params.eattacker);
  level thread function_e0d5285bfbad4e41();
  return true;
}

function private function_9b9c325cb8501fb0(scriptable) {
  foreach(web in scriptable.var_1af8bf945e6e471c.var_7bf25d8a4bb1407d) {
    if(!web.var_4adbbc9bc3b00a42) {
      return;
    }
  }

  activateworldevent("we_sat_zm_scarab_webs_" + scriptable.script_noteworthy);
}

function private function_7e3f9a68cc71bd7b(player) {
  foreach(web in level.var_26112dbbdc1ccb65.var_7bf25d8a4bb1407d) {
    if(isent(web)) {
      function_55622a7e4f1d271d(web);
      continue;
    }

    if(!web) {
      function_55622a7e4f1d271d(web);
      continue;
    }

    if(web getscriptablepartstate("base") == "on") {
      return;
    }

    function_55622a7e4f1d271d(web);
  }

  level utility::flag_set("tiki_taco_time");
  level thread function_f6d966d009619667(#"hash_929c5f4cbda79a6c", "cl_we_vo", [player], #"bc_flavor_player_positive");
}

function private function_55622a7e4f1d271d(web) {
  if(level.var_26112dbbdc1ccb65.var_b156e78e204b43) {
    level.var_26112dbbdc1ccb65.var_b156e78e204b43 = arrayremove(level.var_26112dbbdc1ccb65.var_b156e78e204b43, web);
  }
}

function private function_5f4eb1eedb46dd93(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("tiki_taco_time");

  if(b_skipped && !var_9aa8051c29247bff) {
    level thread function_59ea1a623a1278cb([1]);
  }
}

function private function_2fae724e328c98ca(b_skipped, var_9aa8051c29247bff) {
  level thread function_e0d5285bfbad4e41();
  level thread function_97c04dbfdf26fc8c();
  level utility::flag_wait("topo_loco_bogo");
}

function private function_97c04dbfdf26fc8c() {
  level endon(#"topo_loco_bogo");

  while(!level utility::flag("topo_loco_bogo")) {
    level waittill(#"forgeo_reverseo");

    if(level utility::flag("power_surge_active") && !level utility::flag("forgeo_reverseo")) {
      break;
    }
  }

  level utility::flag_set("topo_loco_bogo");
}

function private function_37b095b3381db574(var_9aa8051c29247bff) {
  level utility::flag_set("forge_rest_in_prog");
  playworldsound((3, -936, 1043), #"hash_957dab0f3cfa3409");

  if(level.var_790317d5e6e353b3.var_9d15330b141fe52f) {
    level.var_790317d5e6e353b3.var_9d15330b141fe52f setscriptablepartstate("audio_mq", "forge_power_surge");
  }

  earthquake(0.25, 0.75, level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9[1].origin, 4000);
  playrumbleonposition("artillery_rumble_heavy", level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9[1].origin);
  var_e627d1619f1cfa8c = getEntArray("forge_engine_part", #targetname);

  foreach(model in var_e627d1619f1cfa8c) {
    model setscriptablepartstate("base", "on_" + model.script_noteworthy);
    model setscriptablepartstate("vfx", "activate");
  }

  if(!var_9aa8051c29247bff) {
    wait 12;
  }

  level utility::flag_set("forge_rest_big_shot");
  earthquake(0.4, 1.5, level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9[1].origin, 4000);
  playrumbleonposition("artillery_rumble_heavy", level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9[1].origin);
  level utility::flag_clear("forge_rest_in_prog");

  if(!var_9aa8051c29247bff) {
    a_players = getplayersinradius(level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin, 1000);
    a_players = a_players.size ? a_players : level.players;
    level thread function_f6d966d009619667(#"hash_4fede71140bc44e7", "frg_st_vo", a_players, #"bc_flavor_player_positive", 3);
  }

  level thread function_ca8db7d0047a4756(var_9aa8051c29247bff);
}

function private function_887165da3498ab79(LEVER) {
  level utility::flag_set("forge_lever_" + LEVER.var_8ff12f2d202531c5 + "_unparented");
  LEVER.var_28629f78bb163456 = 1;
  LEVER.var_961af44f6619c00e unlink();
  LEVER setscriptablepartstate("forge_usable_lever", "on");
  LEVER setscriptablepartstate("lever_position_sfx", "off");
  var_57275164a7cdb115 = anglesToForward(LEVER.var_961af44f6619c00e.angles) * 7;
  v_move = LEVER.var_961af44f6619c00e.origin + var_57275164a7cdb115;
  LEVER.var_961af44f6619c00e moveTo(v_move, 0.5);
  LEVER.var_961af44f6619c00e waittill(#"movedone");
  LEVER.var_961af44f6619c00e linkTo(LEVER.var_961af44f6619c00e.var_e9a91b4c8f592a35);
  LEVER.var_28629f78bb163456 = undefined;
  level utility::flag_clear("forge_lever_" + LEVER.var_8ff12f2d202531c5 + "_unparented");
  LEVER notify(#"extension_complete");
}

function private function_615bd35849c5cb04() {
  level utility::flag_wait("forge_rest_big_shot");
  wait 0.25;
  var_6ea52032b2855b88 = level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9[0].origin;
  var_847d084dec62c9ef = function_955f614470e71cb2(var_6ea52032b2855b88, 1024);

  foreach(corpse in var_847d084dec62c9ef) {
    if(corpse.origin[2] >= 1300) {
      corpse setscriptablepartstate("reveal_death_red_glow", "reveal_death_red_glow");
      corpse thread utility::function_439f7faeb95d2028(2);
    }
  }
}

function private function_c2d1b5c595b03786(params, s_info) {
  if(self.subclass != "dawg") {
    return;
  }

  do {
    corpse = self getcorpseentity();
    waitframe();
  }
  while(self && !corpse);

  if(corpse) {
    corpse delete();
  }
}

function private function_de773f4ffa8c224d(params, s_info) {
  if(!issubstr(self.subclass, "zombie_base") && !issubstr(self.subclass, "zombie_loom")) {
    return;
  }

  if(!self.Annihilated && !self.var_c906438bb56dd18e && ispointinvolume(self.origin, s_info.trigger)) {
    namespace_b76ff2659823e89d::annihilate(1);
  }
}

function private function_bc9677f9e7a5c45f(params, s_info) {
  if(issubstr(self.subclass, "dawg") && ispointinvolume(self.origin, s_info.trigger)) {
    self.forceannihilate = 1;
  }
}

function private function_4a4bda67aef2cb11(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("topo_loco_bogo");
  level callback::add("on_zombie_ai_killed", &function_de773f4ffa8c224d, {
    #trigger: getnoentvolumearray("trig_forge_main", #targetname)[0]
  });
  level callback::add("pre_killed_body_cloned", &function_bc9677f9e7a5c45f, {
    #trigger: getnoentvolumearray("trig_forge_main", #targetname)[0]
  });

  if(!var_9aa8051c29247bff) {
    level.var_790317d5e6e353b3.var_9d15330b141fe52f setscriptablepartstate("fx_mq", "restart");
    level thread function_615bd35849c5cb04();

    if(b_skipped) {
      level utility::flag_clear("forgeo_reverseo");
      level.var_26112dbbdc1ccb65.var_df4a9f862b20305f setscriptablepartstate("lever_position_sfx", "on");
      level.var_26112dbbdc1ccb65.var_df4a9f862b20305f.var_961af44f6619c00e rotateby((0, 0, 90), 0.3);
      function_cafc24dfffbfc7fa(4, #"hash_87c25a640efbd1c9");
    }
  }

  level thread function_37b095b3381db574(var_9aa8051c29247bff);

  if(zm_quest::function_b0a5181ebe7bb905() && !var_9aa8051c29247bff) {
    level.var_26112dbbdc1ccb65.var_dc7db1610a4d9251 = 0;

    if(zm_save::function_7f95062d1bfe23b5()) {
      function_314be45bcef2ff6e(0, {
        #slot3: 4, #slot2: 3, #slot1: 2
      });
      zm_save::function_e6b32a2e8af96e38(0);

      if(zm_save::function_18a588678157c46b()) {
        zm_save::function_93735ceb4a181e08(1);
      }
    }
  }
}

function private function_f094d1200e309814(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || var_9aa8051c29247bff) {
    level thread function_e0d5285bfbad4e41();
  }

  level thread namespace_5d17a4414aff63f6::function_716ebb0b24af874a();
  level utility::flag_wait_all("sst_made_nice" + 4, "sst_made_nice" + 3, "sst_made_nice" + 1, "sst_made_nice" + 2);
}

function private function_a6a33eab4fa1fb06() {
  var_7ef1391f06292117 = getEntArray("bf_lift_tile", #targetname);

  foreach(var_e6a927cd3b8a86ca in var_7ef1391f06292117) {
    var_e6a927cd3b8a86ca thread function_9f3aaae885eec057();
  }

  while(true) {
    level waittill(#"hash_a842878295492243");
    var_762f5d19a53f7c0 = 1;

    foreach(player in utility::get_alive_players(0)) {
      if(!player.var_6af5ae2769824a38) {
        var_762f5d19a53f7c0 = undefined;
        break;
      }
    }

    if(var_762f5d19a53f7c0) {
      return;
    }
  }
}

function private function_9f3aaae885eec057() {
  level endon(#"enter_boss_fight_go");
  self hide();
  var_2fb361e60af77be9 = self.origin;
  v_up = self.origin + (0, 0, 2);
  self moveTo(v_up, 0.5);
  self waittill(#"movedone");
  thread function_9b597091ca9d6dcd();

  while(self) {
    wait 0.1;

    foreach(player in utility::get_alive_players(0)) {
      if(player && player istouching(self)) {
        self moveTo(var_2fb361e60af77be9, 0.5);
        self waittill(#"movedone");

        if(player) {
          player.var_6af5ae2769824a38 = self;
        }

        level notify(#"hash_a842878295492243");

        if(player) {
          player playrumblelooponentity("low_highfreq");
        }

        while(player && player istouching(self)) {
          waitframe();
        }

        if(player) {
          player stoprumble("low_highfreq");
        }

        if(player) {
          player.var_6af5ae2769824a38 = undefined;
        }

        self moveTo(v_up, 0.5);
        self waittill(#"movedone");
        break;
      }
    }
  }
}

function function_9b597091ca9d6dcd() {
  self.var_2f4ad7ffbcedb52b = spawnscriptable("zm_sat_scarab_mq_shadowsmith_spawn", self.origin, (0, 0, 0));
  self.var_2f4ad7ffbcedb52b setscriptablepartstate("visual", "elevator_tile_spawn");
  wait 1;
  self.var_2f4ad7ffbcedb52b freescriptable();
  self.var_2f4ad7ffbcedb52b = spawnscriptable("zm_sat_scarab_mq_shadowsmith_spawn", self.origin, (0, 0, 0));
  self.var_2f4ad7ffbcedb52b setscriptablepartstate("visual", "elevator_tile");
}

function private function_44251e5ad234c338(b_skipped) {
  zm_round_spawning::function_b1aacaee86092345(1, "forge_eruption");
  level thread function_abff053a2d0c7cf4();

  if(b_skipped && !level utility::flag("fo_ar_smas")) {
    function_2c992d8bbeb5344b();
  }

  level utility::flag_wait("initial_player_spawned");
  level utility::flag_wait("papq_final_state_set");
  function_ae4e63665a224e18();
  function_2e13329220d4ddf5(0);
  function_6d64d53cb450e847();
  level utility::flag_set("disallow_power_surge");
  level utility::flag_set("gimbals_moving");
  wait 7;
  function_2c23da40490c84f7();
  level notify(#"hash_f994f452e3e7498f");
  zm_round_spawning::function_b1aacaee86092345(1, "forge_eruption");

  if(!level utility::flag("enter_boss_fight_go")) {
    level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_a5359d9621eb4ef5");
  }

  playworldsound((3, -936, 1043), #"hash_397cdbc431805e24");
  level thread function_d351da6394d1206a();
  level.var_790317d5e6e353b3.var_9d15330b141fe52f setscriptablepartstate("fx_mq", "erupt");
  var_bf5a8c170261c4b5 = utility::getStruct("forge_rings_up");
  level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b moveTo(var_bf5a8c170261c4b5.origin, 9.5, 0.1);
  level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e moveTo(var_bf5a8c170261c4b5.origin, 9.5, 0.1);
  wait 9.5;

  if(!b_skipped) {
    level thread function_8b7e907b65e651fd();
  }

  level utility::flag_set("eruption_peaked");
  level utility::flag_set("gimbals_are_up");
  level utility::flag_clear("disallow_power_surge");
  level utility::flag_clear("gimbals_moving");
  wait 40;
  zm_round_spawning::function_b1aacaee86092345(0, "forge_eruption");
}

function private function_2c23da40490c84f7() {
  level endon(#"enter_boss_fight_go");
  trigger = getnoentvolumearray("trig_forge_main", #targetname)[0];

  while(trigger) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      break;
    }
  }
}

function private function_abff053a2d0c7cf4() {
  level endon(#"hash_f994f452e3e7498f");
  wait 35;
  zm_round_spawning::function_b1aacaee86092345(0, "forge_eruption");
}

function private function_d351da6394d1206a() {
  var_4cd6c026f7c8318a = level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9[0].origin;
  earthquake(0.15, 9.5, var_4cd6c026f7c8318a, 4000);

  foreach(player in level.players) {
    player playrumblelooponentity("damage_light");
  }

  level utility::flag_wait("eruption_peaked");

  foreach(player in level.players) {
    player stoprumble("damage_light");
  }

  earthquake(0.35, 1.75, var_4cd6c026f7c8318a, 5000);
  playrumbleonposition("artillery_rumble_heavy", var_4cd6c026f7c8318a);
  wait 1.5;
  earthquake(0.45, 3.5, var_4cd6c026f7c8318a, 6000);
  playrumbleonposition("artillery_rumble_heavy", var_4cd6c026f7c8318a);
  wait 1;
  level function_fc6ae894b579d37();
}

function private function_fc6ae894b579d37() {
  foreach(player in level.players) {
    if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_efe074ec11372361")) {
      player utility::callsharedfunc(#"scarab_rain", #"hash_efe074ec11372361");
    }
  }

  level utility::flag_set("pretty_rain_active");
  level namespace_b390d82c7dc91370::function_2a311bb411c253bc();
  level callback::add(#"player_spawned", &function_6ee529c6185fa736);
}

function function_8b7e907b65e651fd() {
  level utility::flag_wait("sst_made_nice_all_vo_done");
  wait 2;
  level utility::flag_waitopen("scarab_mq_vo_playing");
  level utility::flag_set("scarab_mq_vo_playing");
  level dialogue::say("dx_zm_scmn_6trf_ssuh_sm6ssinv", 99, 0, 1);
  level utility::flag_clear("scarab_mq_vo_playing");
  level thread function_a0aceb694000af8e();
}

function private function_6ee529c6185fa736(params) {
  if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_bd3ce90cea3f86b5")) {
    utility::callsharedfunc(#"scarab_rain", #"hash_bd3ce90cea3f86b5");
  }
}

function private function_68d48b23c1e3b131(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {
    var_ffdeb2a49c9210c2 = getentitylessscriptablearray("forge_arch_mayhem", #script_noteworthy);

    foreach(scriptable in var_ffdeb2a49c9210c2) {
      scriptable setscriptablepartstate("base", "remove");
    }

    level utility::flag_set("gimbals_first_up");
  }

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("sst_made_nice_all_vo_done");
  }

  level utility::flag_set("sst_made_nice" + 4);
  level utility::flag_set("sst_made_nice" + 3);
  level utility::flag_set("sst_made_nice" + 1);
  level utility::flag_set("sst_made_nice" + 2);
  level utility::flag_set("sst_made_nice_all");
  level thread function_44251e5ad234c338(b_skipped);
}

function private function_ee5f9f2d1a420abb(b_skipped, var_9aa8051c29247bff) {
  if(var_9aa8051c29247bff) {
    return;
  }

  if(!level utility::flag("gimbals_are_up")) {
    level thread function_6d64d53cb450e847();
  }

  level thread function_e0d5285bfbad4e41();
  level thread function_8fa61abe2e0a38fb();
  level utility::flag_wait("enter_boss_fight_go");
  level musicbank_utility::function_683e33ddcb824d18(#"round_start");
  level musicbank_utility::function_683e33ddcb824d18(#"round_end");
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"hash_a5359d9621eb4ef5");

  foreach(player in level.players) {
    player playlocalsound(#"hash_c763903b970912d0");
  }

  if(level callback::exists(#"player_spawned", &function_6ee529c6185fa736)) {
    level callback::remove(#"player_spawned", &function_6ee529c6185fa736);
  }

  level callback::add(#"player_spawned", &function_59cad469f9f9fb05);
  zm_round_spawning::function_b1aacaee86092345(1, "scarab_elevator_pause_spawning");
  function_582f076a7ebc859a();
  level thread function_e4640d67837d8faa();
  level thread function_72477e4a4aa23682();
  level thread function_ac0c6e4829650289();
  level thread function_bcbe2f10c51a29bb();
  level thread function_841ed819420c43e6();
  level utility::flag_wait("enter_boss_fight_done");
  level callback::remove(#"player_spawned", &function_59cad469f9f9fb05);
  zm_round_spawning::function_b1aacaee86092345(0, "scarab_elevator_pause_spawning");
  level thread namespace_50046896a05321c0::start_boss_fight();
  level utility::flag_wait("scarab_boss_fight_complete");
}

function private function_8fa61abe2e0a38fb() {
  function_a6a33eab4fa1fb06();
  var_ead6d071aa89ede3 = utility::getStruct("bf_lift_center");
  var_ead6d071aa89ede3.interact = zm_quest::function_91f9590e98d57ff6(var_ead6d071aa89ede3.origin + (0, 0, 32), &function_f5a496910d586e6d, &function_b42ba519524acf47, "extralarge");
  level thread function_e0d5285bfbad4e41();
}

function private function_b42ba519524acf47(interact, player) {
  if(interact.var_127b6f020192431e || level utility::flag("enter_boss_fight_go") || !zm_quest::function_f98968f17772726c(1)) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  foreach(e_player in utility::get_alive_players(0)) {
    if(!e_player.var_6af5ae2769824a38) {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    }
  }

  return {
    #buttoncallout: &"ZM_SAT_SCARAB/MQ_BOSSFIGHT_TITLE", #icon: "sat_ui_icon_zm_ai_boss", #description: &"ZM_SAT_SCARAB/MQ_BOSSFIGHT_INTERACT", #string: &"ZM_SAT_SCARAB/MQ_BOSSFIGHT_INTERACT", #title: &"ZM_SAT_SCARAB/MQ_BOSSFIGHT_TITLE", #type: "HINT_BUTTON"};
}

function private function_f5a496910d586e6d(player) {
  if(!zm_quest::function_f98968f17772726c(1)) {
    return;
  }

  foreach(e_player in utility::get_alive_players(0)) {
    if(!e_player.var_6af5ae2769824a38) {
      return;
    }
  }

  var_3faf858e79cd17bb = spawnStruct();
  var_3faf858e79cd17bb.var_13b821efe9485acc = &"hash_368ffead421750f5";
  var_3faf858e79cd17bb.description = &"zm_hud/start_final_encounter";
  self.var_127b6f020192431e = 1;
  level thread function_25ce8c61c919061a();
  thread function_adf1f912b6d45500(1);
  b_passed = zm_quest::vote_think(player, var_3faf858e79cd17bb);

  if(b_passed) {
    level utility::flag_set("enter_boss_fight_go");
    zm_quest::function_317ab028e5aff982();
  } else {
    foreach(e_player in utility::get_alive_players(0)) {
      e_player val::reset_all("scarab_lift");
    }
  }

  thread function_adf1f912b6d45500(0);
  self.var_127b6f020192431e = undefined;
}

function function_adf1f912b6d45500(var_595fbecbce3dc77e) {
  self endon(#"death");

  if(var_595fbecbce3dc77e && !callback::exists("on_zombie_ai_spawned", &function_4324b8acbf7c2614)) {
    callback::add("on_zombie_ai_spawned", &function_4324b8acbf7c2614);
  } else if(callback::exists("on_zombie_ai_spawned", &function_4324b8acbf7c2614)) {
    callback::remove("on_zombie_ai_spawned", &function_4324b8acbf7c2614);
  }

  if(isDefined(self)) {
    var_d0bf10f61a87b364 = getaiarrayinradius(self.origin, 800, "team_two_hundred");

    foreach(zombie in var_d0bf10f61a87b364) {
      zombie thread function_6c717dfb99b62352(var_595fbecbce3dc77e);
    }
  }
}

function function_4324b8acbf7c2614(params) {
  self endon(#"death");

  while(self.var_66f3cbed3259b86f) {
    waitframe();
  }

  thread function_6c717dfb99b62352(1);
}

function function_6c717dfb99b62352(var_595fbecbce3dc77e) {
  self endon(#"death");

  while(self.var_66f3cbed3259b86f) {
    waitframe();
  }

  if(var_595fbecbce3dc77e && !isDefined(self.var_ca55c2ada04b3e23)) {
    var_8ed7a8f36baa0b59 = {
      #angles: self.angles, #origin: self.origin
    };
    self.var_ca55c2ada04b3e23 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_8ed7a8f36baa0b59, 4);
    return;
  }

  if(isDefined(self.var_ca55c2ada04b3e23)) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_ca55c2ada04b3e23);
    self.var_ca55c2ada04b3e23 = undefined;
  }
}

function function_a0aceb694000af8e() {
  wait 1;
  player = utility::array_random(level.players);

  if(isalive(player)) {
    player thread zm_vo::function_8c1a12974bd11f01("begin_descent");
  }
}

function function_38724f179692538d() {
  var_f92156f72fab2a25 = utility::getStructArray("cage_zombie");

  foreach(var_df64b38670adf090 in var_f92156f72fab2a25) {
    var_df64b38670adf090 thread scene::init(undefined, undefined, "sat_cin_zm_scarab_living_world_caged_zmb_01");
    var_f7ff4a844edc1488 = var_df64b38670adf090 scene::get_entities();
    var_df64b38670adf090 thread function_11087ab11a52bd8(var_f7ff4a844edc1488);
  }
}

function function_11087ab11a52bd8(var_f7ff4a844edc1488) {
  foreach(entity in var_f7ff4a844edc1488) {
    entity.var_2fc3a5fb762afb6e = 1;
  }

  wait randomfloatrange(0.1, 1);
  thread scene::play();
  level utility::flag_wait("enter_boss_fight_done");
  scene::stop();
}

function function_e4640d67837d8faa() {
  foreach(var_23c2913362468818 in level.var_1fcdd8ed8f961e97.var_eb6dbf01211e0351) {
    if(isDefined(var_23c2913362468818.script_scenescriptbundle)) {
      level notify(var_23c2913362468818.script_scenescriptbundle + "_cancel_living_world_encounter_" + var_23c2913362468818.origin);
      continue;
    }

    level notify(var_23c2913362468818.encounterstruct.stringid + "_cancel_living_world_encounter_" + var_23c2913362468818.origin);
  }
}

function function_582f076a7ebc859a(var_6779a2f075a575a3) {
  wait var_6779a2f075a575a3 ? 0 : 2;

  if(!var_6779a2f075a575a3) {
    foreach(player in level.players) {
      if(isDefined(player)) {
        player thread zm_utility::function_9cf333522f114129(1.5, undefined, undefined, undefined, 1);
      }
    }
  }

  removeallcorpses();
  level.var_26112dbbdc1ccb65.var_c78c46ff13772c7d = throttle::throttle_initialize("elevator_kill");
  var_d0bf10f61a87b364 = getaiarray("team_two_hundred");

  for(i = 0; i < var_d0bf10f61a87b364.size; i++) {
    if(isalive(var_d0bf10f61a87b364[i])) {
      throttle::throttle_wait_in_queue(level.var_26112dbbdc1ccb65.var_c78c46ff13772c7d, var_d0bf10f61a87b364[i]);
      var_d0bf10f61a87b364[i].forceannihilate = 1;
      var_d0bf10f61a87b364[i] thread zm_utility::function_5bbd540197e3fd(100, 0.5, 1);
    }

    waitframe();
  }

  if(!var_6779a2f075a575a3) {
    level utility::flag_set("elevator_cleared");
  }
}

function private function_6d904a7e37f8dc1f(origin, radius) {
  var_5c9532a0379ab36a = [];
  root = powerups::function_8ee77fc699f9d8c3();
  active_powerups = root.active_powerups;

  if(!isarray(active_powerups) || active_powerups.size <= 0) {
    return var_5c9532a0379ab36a;
  }

  radius_sq = radius * radius;

  foreach(powerup in active_powerups) {
    if(!isDefined(powerup)) {
      continue;
    }

    if(distancesquared(powerup.origin, origin) <= radius_sq) {
      var_5c9532a0379ab36a[var_5c9532a0379ab36a.size] = powerup;
    }
  }

  return var_5c9532a0379ab36a;
}

function private function_72477e4a4aa23682() {
  var_ead6d071aa89ede3 = utility::getStruct("bf_lift_center");
  var_ce607c804a2b8215 = function_6d904a7e37f8dc1f(var_ead6d071aa89ede3.origin, 1000);

  foreach(powerup in var_ce607c804a2b8215) {
    if(isDefined(powerup)) {
      powerup powerups::powerup_delete();
    }
  }
}

function private function_ac0c6e4829650289() {
  var_ead6d071aa89ede3 = utility::getStruct("bf_lift_center");
  items = scriptable_group::function_dbae202082772159("common_items");
  items = function_5713d46873b29625(items);

  foreach(item in items) {
    if(isDefined(item)) {
      if(distancesquared(var_ead6d071aa89ede3.origin, item.origin) <= 40000) {
        level thread common_item::function_869d7676e359a627(item);
      }
    }

    zm_quest::quest_throttle_wait();
  }
}

function private function_bcbe2f10c51a29bb() {
  foreach(player in level.players) {
    if(player.var_4fd5ac47a9bd8c18) {
      player.var_4fd5ac47a9bd8c18 utility::callsharedfunc(#"w_mod", #"hash_a187578a9a957570", player);
    }

    allequip = player weapons::getallequip();

    foreach(equip in allequip) {
      if(equip && equip.equipmentref == "equip_blackhole_bomb") {
        equip weapons::deleteexplosive();
      }
    }
  }
}

function private function_841ed819420c43e6() {
  var_ead6d071aa89ede3 = utility::getStruct("bf_lift_center");

  if(var_ead6d071aa89ede3.interact) {
    var_ead6d071aa89ede3.interact freescriptable();
  }

  var_863fd30dd9bd51d5 = utility::getStruct("tag_align_nexus_lift");
  var_f8d442d6449835a6 = utility::spawn_model("tag_origin", var_863fd30dd9bd51d5.origin, var_863fd30dd9bd51d5.angles);
  var_f8d442d6449835a6.targetname = "tag_align_nexus_lift";
  var_f8d442d6449835a6 scene::init(undefined, undefined, "sat_cin_zm_vig_scarab_mq_platform_shdsmth");
  var_f7ff4a844edc1488 = var_f8d442d6449835a6 scene::get_entities();
  level.var_b52c8f742ebf349e = [];

  foreach(entity in var_f7ff4a844edc1488) {
    level.var_b52c8f742ebf349e[entity.animname] = entity;
  }

  level utility::flag_set("scarab_mq_vo_playing");
  wait 1;
  var_a6e5905583be59d = getEnt("scarab_lift", #targetname);
  var_a6e5905583be59d.var_f69849d5a547cb4a = var_a6e5905583be59d.origin;
  var_ba8441d28ea9ae91 = utility::spawn_model("tag_origin", var_ead6d071aa89ede3.origin, var_ead6d071aa89ede3.angles);
  var_a6e5905583be59d linkTo(var_ba8441d28ea9ae91);
  var_7ef1391f06292117 = getEntArray("bf_lift_tile", #targetname);

  foreach(var_e6a927cd3b8a86ca in var_7ef1391f06292117) {
    var_e6a927cd3b8a86ca linkTo(var_ba8441d28ea9ae91);
  }

  mdl_clip = getEnt("elevator_clip", "targetname");

  if(isDefined(mdl_clip)) {
    mdl_clip linkTo(var_a6e5905583be59d);
  }

  function_8bf6c5fe849106c4(var_a6e5905583be59d.origin, (0, 0, 0), 10, 222, 64);
  level utility::flag_wait("elevator_cleared");
  var_a6e5905583be59d thread function_5a9534f56e8c5a67();
  function_6ba6b0d5cd6d940a();

  foreach(player in utility::get_alive_players(1)) {
    if(isDefined(player.var_33d0b84743f8c1c7)) {
      player setOrigin(player.var_33d0b84743f8c1c7.origin);
      continue;
    }

    player thread function_71b8d8d7101f214c();
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_c2ef3010af21f72e");
  wait 0.5;
  var_f8d442d6449835a6 thread function_b8f1949c7b8684fa(var_f7ff4a844edc1488);
  var_f8d442d6449835a6 linkTo(var_ba8441d28ea9ae91);
  var_ba8441d28ea9ae91 moveTo(var_ba8441d28ea9ae91.origin - (0, 0, 2600), 30, 10, 10);
  wait 6;
  var_ba8441d28ea9ae91 rotateby((0, -118, 0), 28, 10, 5);
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_f72f05d8d6d715a7"], undefined, 9);
  level thread function_d65ec157ea604b53();
  wait 23;
  var_1e8dcea37965c118 = utility::getStruct("bf_lift_door");
  var_ba8441d28ea9ae91 moveTo(var_1e8dcea37965c118.origin, 12, 2);
  wait 2;
  var_99064b9592368173 = utility::getStructArray("zone_boss_arena", "script_noteworthy")[0];
  var_2125de1c6295318a = utility::getStructArray(var_99064b9592368173.target);

  foreach(player in level.players) {
    level thread utility::fadetoblackforplayer(player, 1, 5);
    num = player getentitynumber();
    player predictstreamposuntilcleared(var_2125de1c6295318a[num].origin);
  }

  wait 6;

  foreach(player in utility::get_alive_players(1)) {
    num = player getentitynumber();
    player dontinterpolate();
    player setOrigin(var_2125de1c6295318a[num].origin);
    player setplayerangles(var_2125de1c6295318a[num].angles);
    player stoprumble("steady_rumble");
    player utility::delaythread(4, &val::reset_all, "scarab_lift");
    player utility::delaycallendon(3, "death_or_disconnect", &playrumbleonentity, "damage_heavy");
    player.var_b591aaffe204ef9b = undefined;
  }

  var_ba8441d28ea9ae91 delete();
  var_a6e5905583be59d hide();
  level utility::flag_set("enter_boss_fight_done");
  wait 1;

  foreach(player in level.players) {
    player clearpredictedstreampos();
  }

  foreach(entity in var_f7ff4a844edc1488) {
    entity delete();
  }

  level utility::flag_clear("scarab_mq_vo_playing");
}

function function_d65ec157ea604b53() {
  wait 24;
  var_a6e5905583be59d = getEnt("scarab_lift", #targetname);
  earthquakeadvanced(0.4, 0.3, 0.2, 6, var_a6e5905583be59d.origin, 1000, 2000, 3000);

  foreach(player in level.players) {
    player playrumblelooponentity("artillery_rumble_heavy");
  }

  wait 7;

  foreach(player in level.players) {
    player stoprumble("artillery_rumble_heavy");
  }
}

function function_5a9534f56e8c5a67() {
  var_2f4ad7ffbcedb52b = spawnscriptable("zm_sat_scarab_mq_shadowsmith_spawn", self.origin, (0, 0, 0));
  var_2f4ad7ffbcedb52b setscriptablepartstate("visual", "elevator_activate");
  var_2f4ad7ffbcedb52b scriptablesetparententity(self);
  level utility::flag_wait("shadowsmith_vo_done");

  foreach(player in level.players) {
    player playlocalsound(#"hash_4b0687ed09c664f4");
  }

  earthquakeadvanced(0.4, 0.3, 0.2, 1, self.origin, 1000, 2000, 3000);
  var_2f4ad7ffbcedb52b setscriptablepartstate("visual", "elevator_move");
  var_2f4ad7ffbcedb52b thread function_6df176a8d6547229("enter_boss_fight_done");
  wait 0.5;
  level thread function_72477e4a4aa23682();
  level thread function_ac0c6e4829650289();
  level thread function_bcbe2f10c51a29bb();
  var_7ef1391f06292117 = getEntArray("bf_lift_tile", #targetname);

  foreach(var_e6a927cd3b8a86ca in var_7ef1391f06292117) {
    if(isDefined(var_e6a927cd3b8a86ca.var_2f4ad7ffbcedb52b)) {
      var_e6a927cd3b8a86ca.var_2f4ad7ffbcedb52b freescriptable();
    }
  }
}

function function_6df176a8d6547229(var_803fcb74a2c19d5f) {
  level waittill(var_803fcb74a2c19d5f);
  self freescriptable();
}

function function_6ba6b0d5cd6d940a() {
  if(!isDefined(level.var_b52c8f742ebf349e) || !level.var_b52c8f742ebf349e.size) {
    return;
  }

  level.var_b52c8f742ebf349e["shadowsmith_firefly"] zm_vo::function_e8e3ebe31c2c48bb("dx_zm_scwp_wprg_ssfh_wpmn6eldeln1");
  level.var_b52c8f742ebf349e["shadowsmith_ruby"] zm_vo::function_e8e3ebe31c2c48bb("dx_zm_scwp_wprg_ssrh_wpmn6eldeln2");
  level.var_b52c8f742ebf349e["shadowsmith_locust"] zm_vo::function_e8e3ebe31c2c48bb("dx_zm_scwp_wprg_sslh_wpmn6eldeln3");
  level.var_b52c8f742ebf349e["shadowsmith_hornet"] zm_vo::function_e8e3ebe31c2c48bb("dx_zm_scwp_wprg_sshh_wpmn6eldeln4");
  level utility::flag_set("shadowsmith_vo_done");
}

function function_b8f1949c7b8684fa(var_f7ff4a844edc1488) {
  foreach(entity in var_f7ff4a844edc1488) {
    entity.team = level.players[0].team;
  }

  wait 7.5;
  level notify(#"hash_323ddea58a826636", level.players[0].team, var_f7ff4a844edc1488);
  thread scene::play(var_f7ff4a844edc1488, undefined, "sat_cin_zm_vig_scarab_mq_platform_shdsmth");

  foreach(entity in var_f7ff4a844edc1488) {
    if(entity.model == "zm_elevator::c_sat_zmb_npc_diana_humanoid_body") {
      entity setscriptablepartstate("diana_wings", "diana_unfolded_wings");
    }

    entity setscriptablepartstate("reveal", "reveal_in_1_sec");
    entity playsoundonmovingent(#"hash_8e77ad02046698fa");
  }
}

function private function_ed6f5204aa5548b8(s_loc) {
  if(!isalive(self) || self.sessionstate == "spectator") {
    return;
  }

  s_loc.var_e26932b14b792eb3 = 1;
  self dontinterpolate();
  self setOrigin(s_loc.origin);
  self setplayerangles(s_loc.angles);
  self.var_33d0b84743f8c1c7 = s_loc;
  self earthquakeforplayer(0.4, 1.35, self.origin, 512);
  self playrumblelooponentity("steady_rumble");
  self.var_b591aaffe204ef9b = 1;
  val::set("scarab_lift", "damage", 0);
  val::set("scarab_lift", "death", 0);
  val::function_b8033e083072d1d6("scarab_lift", 1);
  val::set("scarab_lift", "ignore_playable_area_check", 1);
  val::set("scarab_lift", "ignoreme", 1);
  val::set("scarab_lift", "show_hud", 0);
}

function function_59cad469f9f9fb05(params) {
  if(level utility::flag("enter_boss_fight_go") && !level utility::flag("enter_boss_fight_done")) {
    thread function_71b8d8d7101f214c();
  }
}

function function_71b8d8d7101f214c() {
  self endon(#"death");
  var_2125de1c6295318a = utility::getStructArray("bf_lift_tp");

  foreach(var_d6603d02be124c70 in var_2125de1c6295318a) {
    if(!isDefined(var_d6603d02be124c70.var_e26932b14b792eb3)) {
      thread zm_utility::function_9cf333522f114129(1, undefined, undefined, undefined, 1);
      thread function_ed6f5204aa5548b8(var_d6603d02be124c70);
      break;
    }
  }
}

function function_25ce8c61c919061a() {
  var_4dcae802c552cd5a = [];
  var_2125de1c6295318a = utility::getStructArray("bf_lift_tp");

  foreach(player in utility::get_alive_players(0)) {
    if(player.var_6af5ae2769824a38) {
      var_ed100f9a07836d02 = utility::getStruct("bf_lift_tp" + player.var_6af5ae2769824a38.script_noteworthy, "script_noteworthy");
      var_2125de1c6295318a = arrayremove(var_2125de1c6295318a, var_ed100f9a07836d02);
      player function_ed6f5204aa5548b8(var_ed100f9a07836d02);
      continue;
    }

    var_4dcae802c552cd5a[var_4dcae802c552cd5a.size] = player;
  }

  foreach(player in var_4dcae802c552cd5a) {
    s_loc = var_2125de1c6295318a[0];
    var_2125de1c6295318a = arrayremove(var_2125de1c6295318a, s_loc);
    player function_ed6f5204aa5548b8(s_loc);
  }
}

function private function_f91b16a6d31b509c(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("enter_boss_fight_go");
  level utility::flag_set("scarab_boss_fight_complete");

  if(var_9aa8051c29247bff) {
    var_a6e5905583be59d = getEnt("scarab_lift", #targetname);
    function_8bf6c5fe849106c4(var_a6e5905583be59d.origin, (0, 0, 0), 10, 222, 64);
    var_a6e5905583be59d.origin += (0, 0, -2600);
    var_a6e5905583be59d hide();
    mdl_clip = getEnt("elevator_clip", "targetname");

    if(isDefined(mdl_clip)) {
      mdl_clip notsolid();
    }
  }
}

function private function_ca8db7d0047a4756(var_97787b06ac7d7c0f) {
  level.var_26112dbbdc1ccb65 utility::ent_flag_wait("mq_quest_init_done");

  if(!var_97787b06ac7d7c0f) {
    function_9ba9bbf66328372c();
  } else {
    level utility::flag_set("nexus_platforms_begin");
  }

  var_a4b4c22347038daf = getEnt("nexus_ring_1", #targetname);
  var_a4b4c32347038fe2 = getEnt("nexus_ring_2", #targetname);
  var_a4b4c42347039215 = getEnt("nexus_ring_3", #targetname);

  if(var_97787b06ac7d7c0f && var_a4b4c22347038daf.var_5fbbaf519aa948e7 == var_a4b4c32347038fe2.var_5fbbaf519aa948e7 && var_a4b4c22347038daf.var_5fbbaf519aa948e7 == var_a4b4c42347039215.var_5fbbaf519aa948e7) {
    var_20ee61ef917aaafe = var_a4b4c22347038daf.var_5fbbaf519aa948e7;
    var_d262521be8963583 = function_33008a6d7a4ca2bb(var_20ee61ef917aaafe, 1);
    function_339b830137e4badc(1, var_20ee61ef917aaafe);
    var_53ccab9c6e36d10f = 1;
  } else {
    level utility::flag_set("tmp_align_id_ready");
    var_53ccab9c6e36d10f = undefined;
    var_d262521be8963583 = undefined;
    var_20ee61ef917aaafe = undefined;
  }

  foreach(LEVER in level.var_26112dbbdc1ccb65.var_d38c1e11055bbed4) {
    level thread function_887165da3498ab79(LEVER);
  }

  level utility::array_wait(level.var_26112dbbdc1ccb65.var_d38c1e11055bbed4, "extension_complete");

  while(true) {
    level.var_26112dbbdc1ccb65.var_b2e14bf59e9c9d31 = undefined;
    var_51c4267c3161d0c2 = level utility::flag_wait_any_return("forge_lever_1", "forge_lever_2", "forge_lever_3");

    if(!level utility::flag("sst_made_nice_all")) {
      level thread function_2e13329220d4ddf5();
    }

    level utility::flag_clear("nexus_platforms_aligned");
    level utility::flag_set("nexus_platforms_moving");
    level thread function_d51cdd1fe6efad4f();

    if(var_d262521be8963583 && level utility::flag("temple_channeling_" + var_d262521be8963583)) {
      function_ae4e63665a224e18(var_d262521be8963583);
    }

    if(var_53ccab9c6e36d10f && isDefined(var_20ee61ef917aaafe)) {
      function_339b830137e4badc(0, var_20ee61ef917aaafe);
    }

    level utility::flag_waitopen(var_51c4267c3161d0c2 + "_unparented");

    switch (var_51c4267c3161d0c2) {
      case #"hash_733a4aedcf3c1bc7":
        var_909e30d7b4f29aa8 = var_a4b4c22347038daf;
        break;
      case #"hash_733a4bedcf3c1d5a":
        var_909e30d7b4f29aa8 = var_a4b4c32347038fe2;
        break;
      case #"hash_733a4cedcf3c1eed":
        var_909e30d7b4f29aa8 = var_a4b4c42347039215;
        break;
    }

    var_53ccab9c6e36d10f = 1;
    var_20ee61ef917aaafe = undefined;

    foreach(var_29aa1f4b1eaa2a4 in level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9) {
      if(var_29aa1f4b1eaa2a4 == var_909e30d7b4f29aa8) {
        if(level utility::flag("forgeo_reverseo")) {
          var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7--;
        } else {
          var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7++;
        }
      } else if(level utility::flag("forgeo_reverseo")) {
        var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7 -= 2;
      } else {
        var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7 += 2;
      }

      function_f44812ac19e28d3(var_29aa1f4b1eaa2a4);

      if(!isDefined(var_20ee61ef917aaafe)) {
        var_20ee61ef917aaafe = var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7;
      } else if(var_20ee61ef917aaafe != var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7) {
        var_53ccab9c6e36d10f = 0;
        var_d262521be8963583 = undefined;
      }

      var_29aa1f4b1eaa2a4 rotateby((0, var_29aa1f4b1eaa2a4.var_4db322faae077dcf, 0), 16);
    }

    level thread function_39d3115218c6f53();

    foreach(var_12aadf5d8bbfdafd in level.var_26112dbbdc1ccb65.var_a62a3d1842569ece) {
      destroynavobstacle(var_12aadf5d8bbfdafd);
    }

    foreach(trigger in level.var_26112dbbdc1ccb65.var_d0c61fca7a739091) {
      trigger thread function_b662efcdad565fb();
    }

    var_a4b4c32347038fe2 setscriptablepartstate("visual", "forge_on");
    wait 16;
    level notify(#"hash_b5b1f3df1fb56105");
    function_314be45bcef2ff6e(1);
    var_a4b4c32347038fe2 setscriptablepartstate("visual", "hidden");
    level.var_26112dbbdc1ccb65.var_a62a3d1842569ece = [];

    foreach(trigger in level.var_26112dbbdc1ccb65.var_d0c61fca7a739091) {
      trigger.var_5ea0f98dc8a9f1f4 += trigger.var_29aa1f4b1eaa2a4.var_4db322faae077dcf;

      if(trigger.var_5ea0f98dc8a9f1f4 > 360) {
        trigger.var_5ea0f98dc8a9f1f4 -= 360;
      } else if(trigger.var_5ea0f98dc8a9f1f4 < 0) {
        trigger.var_5ea0f98dc8a9f1f4 += 360;
      }

      var_12aadf5d8bbfdafd = createnavobstaclebybounds(trigger.origin, trigger.var_988b524502b2d45e / 2, (0, trigger.var_5ea0f98dc8a9f1f4, 0));
      level.var_26112dbbdc1ccb65.var_a62a3d1842569ece[level.var_26112dbbdc1ccb65.var_a62a3d1842569ece.size] = var_12aadf5d8bbfdafd;
    }

    if(var_53ccab9c6e36d10f) {
      function_339b830137e4badc(1, var_20ee61ef917aaafe);
      var_d262521be8963583 = function_33008a6d7a4ca2bb(var_20ee61ef917aaafe);
    }

    wait 0.25;
    level utility::flag_clear("nexus_platforms_moving");
    level utility::flag_clear(var_51c4267c3161d0c2);
  }
}

function private function_d51cdd1fe6efad4f(var_8c735ff7ce792152 = 16) {
  self notify(#"hash_81e347ca94b93288");
  self endon(#"hash_81e347ca94b93288");
  earthquake(0.15, var_8c735ff7ce792152, level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9[1].origin, 3600);
  interval = 0.1;

  while(var_8c735ff7ce792152 > 0) {
    foreach(player in level.players) {
      groundent = player getgroundentity();

      if(groundent && level.var_26112dbbdc1ccb65.var_9ed29246bdf95ab3 && arraycontains(level.var_26112dbbdc1ccb65.var_9ed29246bdf95ab3, groundent)) {
        player playrumblelooponentity("low_highfreq");
        player.var_f511323a3f360091 = 1;
        continue;
      }

      if(player.var_f511323a3f360091) {
        player stoprumble("low_highfreq");
        player.var_f511323a3f360091 = undefined;
      }
    }

    wait interval;
    var_8c735ff7ce792152 -= interval;
  }

  foreach(player in level.players) {
    if(player.var_f511323a3f360091) {
      player stoprumble("low_highfreq");
      player.var_f511323a3f360091 = undefined;
    }
  }
}

function private function_f44812ac19e28d3(var_29aa1f4b1eaa2a4) {
  var_a7e249dbc52cbe30 = 0;

  if(var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7 >= level.var_26112dbbdc1ccb65.var_fb76b1c01e976601.size) {
    var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7 -= level.var_26112dbbdc1ccb65.var_fb76b1c01e976601.size;
    var_a7e249dbc52cbe30 = 1;
  } else if(var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7 < 0) {
    var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7 += level.var_26112dbbdc1ccb65.var_fb76b1c01e976601.size;
  }

  var_a2f11af490c03477 = level.var_26112dbbdc1ccb65.var_fb76b1c01e976601[var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7];

  if(var_a7e249dbc52cbe30) {
    var_29aa1f4b1eaa2a4.var_4db322faae077dcf = 360 + var_a2f11af490c03477 - var_29aa1f4b1eaa2a4.angles[1];
  } else {
    var_29aa1f4b1eaa2a4.var_4db322faae077dcf = var_a2f11af490c03477 - var_29aa1f4b1eaa2a4.angles[1];
  }

  if(level utility::flag("forgeo_reverseo")) {
    var_29aa1f4b1eaa2a4.var_4db322faae077dcf -= 360;

    if(var_29aa1f4b1eaa2a4.var_4db322faae077dcf < -360) {
      var_29aa1f4b1eaa2a4.var_4db322faae077dcf += 360;
    } else if(var_29aa1f4b1eaa2a4.var_4db322faae077dcf == 0) {
      var_29aa1f4b1eaa2a4.var_4db322faae077dcf = -360;
    }
  } else if(var_29aa1f4b1eaa2a4.var_4db322faae077dcf < 0) {
    var_29aa1f4b1eaa2a4.var_4db322faae077dcf += 360;
  } else if(var_29aa1f4b1eaa2a4.var_4db322faae077dcf == 0) {
    var_29aa1f4b1eaa2a4.var_4db322faae077dcf = 360;
  }

  var_29aa1f4b1eaa2a4.var_4db322faae077dcf = int(var_29aa1f4b1eaa2a4.var_4db322faae077dcf);

  if(var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7 == 5) {
    iprintln(var_29aa1f4b1eaa2a4.targetname + "<dev string:x9e>" + var_a2f11af490c03477 + "<dev string:xac>" + var_29aa1f4b1eaa2a4.angles[1] + "<dev string:xb3>" + var_29aa1f4b1eaa2a4.var_4db322faae077dcf);
  }
}

function private function_314be45bcef2ff6e(var_93f3ef9a1698479, var_4c85b5c057749614) {
  if(var_93f3ef9a1698479 && !level utility::flag("sst_made_nice_all") && zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  foreach(var_29aa1f4b1eaa2a4 in level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9) {
    if(var_29aa1f4b1eaa2a4.targetname == "nexus_ring_1") {
      zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", #"hash_f3b21cd1f5b8e84", var_4c85b5c057749614.slot1 ?? var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7);
      continue;
    }

    if(var_29aa1f4b1eaa2a4.targetname == "nexus_ring_2") {
      zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", #"hash_83e631fdd4b97ba3", var_4c85b5c057749614.slot2 ?? var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7);
      continue;
    }

    if(var_29aa1f4b1eaa2a4.targetname == "nexus_ring_3") {
      zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", #"hash_89f03fdf6d577e22", var_4c85b5c057749614.slot3 ?? var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7);
    }
  }
}

function private function_9ba9bbf66328372c(var_6feb9faca1fcf243, var_87a558a43aae9787, var_e700317bf82f1f9b = 1) {
  level utility::flag_clear("nexus_platforms_aligned");
  level utility::flag_set("nexus_platforms_moving");
  var_a4b4c32347038fe2 = getEnt("nexus_ring_2", #targetname);

  if(var_e700317bf82f1f9b) {
    var_a4b4c32347038fe2 setscriptablepartstate("visual", "forge_on");
  }

  if(!var_6feb9faca1fcf243) {
    level utility::flag_set("nexus_platforms_begin");

    if(level zm_quest::function_b0a5181ebe7bb905()) {
      var_fcdf8fd9782a74e6 = 2;
    } else {
      var_fcdf8fd9782a74e6 = level.var_26112dbbdc1ccb65.var_765f74df80347a3c ?? utility::array_random([1, 2, 4, 5]);
    }
  }

  var_b941626ca928b5fb = level.var_26112dbbdc1ccb65.var_fb76b1c01e976601.size;
  var_c294de0d89d6891a = 0;

  foreach(var_29aa1f4b1eaa2a4 in level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9) {
    if(var_fcdf8fd9782a74e6) {
      if(var_fcdf8fd9782a74e6 >= var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7) {
        var_30e0d887cf8aa168 = var_fcdf8fd9782a74e6 - var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7;
      } else {
        var_30e0d887cf8aa168 = var_fcdf8fd9782a74e6 - var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7 + var_b941626ca928b5fb;
      }

      for(i = 0; i < var_30e0d887cf8aa168; i++) {
        var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7++;
      }
    }

    if(var_30e0d887cf8aa168 == 0) {
      var_c294de0d89d6891a = var_b941626ca928b5fb;
    } else if(var_30e0d887cf8aa168 > var_c294de0d89d6891a) {
      var_c294de0d89d6891a = var_30e0d887cf8aa168;
    }

    function_f44812ac19e28d3(var_29aa1f4b1eaa2a4);
    var_29aa1f4b1eaa2a4.var_57547023bc8b4c5f = var_29aa1f4b1eaa2a4.angles[1] + var_29aa1f4b1eaa2a4.var_4db322faae077dcf;

    if(var_29aa1f4b1eaa2a4.var_57547023bc8b4c5f >= 360) {
      var_29aa1f4b1eaa2a4.var_57547023bc8b4c5f -= 360;
    }

    if(var_fcdf8fd9782a74e6) {
      var_fcdf8fd9782a74e6++;
    }
  }

  var_8c735ff7ce792152 = (var_87a558a43aae9787 ?? var_c294de0d89d6891a) * 8;
  level thread function_d51cdd1fe6efad4f(var_8c735ff7ce792152);

  foreach(var_29aa1f4b1eaa2a4 in level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9) {
    var_29aa1f4b1eaa2a4.var_8c735ff7ce792152 = var_8c735ff7ce792152;
    var_29aa1f4b1eaa2a4 rotateby((0, var_29aa1f4b1eaa2a4.var_4db322faae077dcf, 0), var_29aa1f4b1eaa2a4.var_8c735ff7ce792152);
  }

  level thread function_39d3115218c6f53();

  foreach(var_12aadf5d8bbfdafd in level.var_26112dbbdc1ccb65.var_a62a3d1842569ece) {
    destroynavobstacle(var_12aadf5d8bbfdafd);
  }

  level.var_26112dbbdc1ccb65.var_a62a3d1842569ece = [];

  foreach(trigger in level.var_26112dbbdc1ccb65.var_d0c61fca7a739091) {
    trigger thread function_b662efcdad565fb();
    trigger thread function_39191d9a0419b0f8();
  }

  if(!var_6feb9faca1fcf243 && zm_save::function_7f95062d1bfe23b5()) {
    function_314be45bcef2ff6e();
    zm_save::function_e6b32a2e8af96e38(0);

    if(zm_save::function_18a588678157c46b()) {
      zm_save::function_93735ceb4a181e08(1);
    }
  }

  utility::array_wait(level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9, "rotatedone");

  foreach(var_29aa1f4b1eaa2a4 in level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9) {
    var_29aa1f4b1eaa2a4.angles = (0, var_29aa1f4b1eaa2a4.var_57547023bc8b4c5f, 0);
  }

  level notify(#"hash_b5b1f3df1fb56105");
  function_314be45bcef2ff6e();
  var_a4b4c32347038fe2 setscriptablepartstate("visual", "hidden");
  level utility::flag_clear("nexus_platforms_moving");
}

function private function_39191d9a0419b0f8() {
  self.var_29aa1f4b1eaa2a4 waittill(#"rotatedone");
  self.var_5ea0f98dc8a9f1f4 += self.var_29aa1f4b1eaa2a4.var_4db322faae077dcf;

  if(self.var_5ea0f98dc8a9f1f4 > 360) {
    self.var_5ea0f98dc8a9f1f4 -= 360;
  }

  var_12aadf5d8bbfdafd = createnavobstaclebybounds(self.origin, self.var_988b524502b2d45e / 2, (0, self.var_5ea0f98dc8a9f1f4, 0));
  level.var_26112dbbdc1ccb65.var_a62a3d1842569ece[level.var_26112dbbdc1ccb65.var_a62a3d1842569ece.size] = var_12aadf5d8bbfdafd;
}

function private function_33008a6d7a4ca2bb(var_20ee61ef917aaafe, var_97787b06ac7d7c0f) {
  level utility::flag_set("nexus_platforms_aligned");

  if(level utility::flag("sst_made_nice_all")) {
    level utility::flag_set("tmp_align_id_ready");
    return;
  }

  var_e97a4f4962bc3f25 = function_4e4d76129e962776(var_20ee61ef917aaafe);

  switch (var_e97a4f4962bc3f25) {
    case 1:
      var_8af4bb0185feb88 = 4;
      var_2aee665bcee5655d = "caltheris";
      break;
    case 2:
      var_8af4bb0185feb88 = 3;
      var_2aee665bcee5655d = "dravakar";
      break;
    case 4:
      var_8af4bb0185feb88 = 2;
      var_2aee665bcee5655d = "veytharion";
      break;
    case 5:
      var_8af4bb0185feb88 = 1;
      var_2aee665bcee5655d = "nyxara";
      break;
  }

  if(!isDefined(var_8af4bb0185feb88)) {
    level utility::flag_set("tmp_align_id_ready");
    return;
  }

  function_314be45bcef2ff6e();

  if(level utility::flag("sst_made_nice" + var_8af4bb0185feb88)) {
    level utility::flag_set("tmp_align_id_ready");
    return;
  }

  level.var_26112dbbdc1ccb65.var_d262521be8963583 = var_8af4bb0185feb88;
  level utility::flag_set("tmp_align_id_ready");
  var_2df34eabd6dc5e74 = hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d);
  var_af2c5380593e3cfa = zm_quest::get_quest(var_2df34eabd6dc5e74);

  iprintlnbold("<dev string:xc1>" + var_8af4bb0185feb88);

  level utility::flag_wait("papq_final_state_set");
  function_6d64d53cb450e847();
  wait 1;
  activateworldevent("we_sat_zm_mana_chan_base");

  if(level.var_790317d5e6e353b3.var_9d15330b141fe52f) {
    level.var_790317d5e6e353b3.var_9d15330b141fe52f setscriptablepartstate("audio_mq", "temple_alignment_mana");
  }

  var_bf5a8c170261c4b5 = utility::getStruct("forge_rings_up");

  if(var_97787b06ac7d7c0f) {
    level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b.origin = var_bf5a8c170261c4b5.origin;
    level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e.origin = var_bf5a8c170261c4b5.origin;
    level utility::flag_set("gimbals_first_up");
  } else {
    earthquake(0.3, 0.75, level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b.origin, 1000);
    playrumbleonposition("zm_scarab_ruins_channel", level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b.origin);
    level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b moveTo(var_bf5a8c170261c4b5.origin, 1.75, 0.25);
    level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e moveTo(var_bf5a8c170261c4b5.origin, 1.75, 0.25);

    if(!level utility::flag("gimbals_first_up")) {
      level utility::flag_set("gimbals_first_up");
      function_2c992d8bbeb5344b();
    } else {
      wait 1.75;
    }

    if(!var_af2c5380593e3cfa.started && !var_af2c5380593e3cfa.completed) {
      level thread zm_quest::start_quest(var_2df34eabd6dc5e74);
    }
  }

  level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b setscriptablepartstate("ambient_fx", "off");
  level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e setscriptablepartstate("ambient_fx", "off");
  level utility::flag_set("gimbals_are_up");
  level utility::flag_set("temple_channeling_" + var_8af4bb0185feb88);
  level utility::flag_set("temple_channeling_id_flag_set");
  wait 2.5;
  activateworldevent("we_sat_zm_manach_t" + var_8af4bb0185feb88);
  var_c810c698cea03d98 = getEnt("sat_zm_temple_head_0" + var_8af4bb0185feb88, #targetname);
  var_c810c698cea03d98 setscriptablepartstate("anim", "open");
  var_b9605c371b1783b2 = getEnt("blocker_nexus_ring_2", #targetname);
  playworldsound(var_b9605c371b1783b2.origin + (0, 0, 25), #"hash_e6cbb9cfc82f3ae5");
  wait 0.5;
  playFXOnTag(level._effect[#"hash_d4a1fe7e4b6f48f8"], var_b9605c371b1783b2, "tag_fx");
  wait 1.1;
  playworldsound(var_b9605c371b1783b2.origin + (0, 0, 25), #"hash_9af28d0b68d7d4c9");
  var_5990ce3727e634d1 = utility::getStruct("sst_mouth" + var_8af4bb0185feb88);

  if(!isDefined(level.var_26112dbbdc1ccb65.var_e6380a1b95bd817e)) {
    level.var_26112dbbdc1ccb65.var_e6380a1b95bd817e = utility::spawn_model("tag_origin", var_5990ce3727e634d1.origin, var_5990ce3727e634d1.angles);
  }

  level.var_26112dbbdc1ccb65.var_e6380a1b95bd817e dontinterpolate();
  level.var_26112dbbdc1ccb65.var_e6380a1b95bd817e.origin = var_5990ce3727e634d1.origin;
  level.var_26112dbbdc1ccb65.var_e6380a1b95bd817e.angles = var_5990ce3727e634d1.angles;
  waitframe();
  level.var_26112dbbdc1ccb65.var_d128e0d1cb82b144 = playfxontagsbetweenclients(level._effect[#"hash_33df832c950ebf73"], var_b9605c371b1783b2, "tag_fx", level.var_26112dbbdc1ccb65.var_e6380a1b95bd817e, "tag_origin");
  waitframe();
  playFXOnTag(level._effect[#"hash_5a739e4db08befc9"], level.var_26112dbbdc1ccb65.var_e6380a1b95bd817e, "tag_origin");
  var_c0e8f83465571e1c = var_b9605c371b1783b2 gettagorigin("tag_fx");
  playrumbleonposition("zm_scarab_ruins_channel", var_c0e8f83465571e1c);
  earthquake(0.2, 2, var_5990ce3727e634d1.origin, 2500);

  if(isalive(level.var_26112dbbdc1ccb65.var_b2e14bf59e9c9d31)) {
    level thread function_60b7f0ff81737e08();
  }

  return var_8af4bb0185feb88;
}

function function_60b7f0ff81737e08() {
  b_success = function_f6d966d009619667(#"hash_38913590cf76c78e", "rng_al_vo", [level.var_26112dbbdc1ccb65.var_b2e14bf59e9c9d31], #"bc_flavor_player_positive", 1);

  if(b_success) {
    utility::flag_set("skip_powerup_vo");
    zm_quest::function_d5ef98341fd6a057([#"hash_afc4778a066aafef"]);
    utility::flag_clear("skip_powerup_vo");
  }
}

function private function_39d3115218c6f53() {
  playworldsound((3, -976, 1561), #"hash_562abb0f14627fb0");
  soundorg = utility::play_loopsound_in_space(#"hash_8f97450f2fd9beab", (3, -976, 1561));
  level waittill(#"hash_b5b1f3df1fb56105");
  soundorg delete();
  playworldsound((3, -976, 1561), #"hash_7b40f5dc22b41d74");
}

function private function_6d64d53cb450e847() {
  level utility::flag_set("disallow_power_surge");
  wait_for_gimbal_flags_open_timeout();
  level utility::flag_set("gimbals_moving");
  level.var_c57f2e874f4ba092 setscriptablepartstate("ring_audio", "off");
  level.var_c57f2e874f4ba092 setscriptablepartstate("mq_gimbal_up", "on");
  function_a34ff7bd39fa717b();
  level utility::flag_clear("gimbals_moving");
  level utility::flag_clear("disallow_power_surge");
}

function private wait_for_gimbal_flags_open_timeout() {
  level endon(#"wait_for_gimbal_flags_open_timeout");
  level thread utility::delay_notify(12, "wait_for_gimbal_flags_open_timeout", "wait_for_gimbal_flags_open_timeout_end");
  level utility::flag_waitopen_all_array(["power_surge_active", "gimbals_moving"]);
  level notify(#"wait_for_gimbal_flags_open_timeout_end");
}

function private function_a34ff7bd39fa717b() {
  level endon(#"spin_gimbals_flat_timeout");
  level thread utility::delay_notify(5, "spin_gimbals_flat_timeout", "spin_gimbals_flat_timeout_end");
  namespace_1eb5f9e2f2c67288::function_45d093f55c15da8c(2, 1.75);
  level notify(#"spin_gimbals_flat_timeout_end");
}

function private function_2c992d8bbeb5344b() {
  level thread zm_quest::start_quest(#"hash_8f67bf8336da87a4");
  zm_quest::function_4eefe6de31f5ddab(#"hash_8f67bf8336da87a4", #"hash_d888c12599fcc82f", 1);
  level utility::flag_set("fo_ar_smas");
  wait 1.4;
  var_ffdeb2a49c9210c2 = getentitylessscriptablearray("forge_arch_mayhem", #script_noteworthy);

  foreach(scriptable in var_ffdeb2a49c9210c2) {
    scriptable setscriptablepartstate("base", "explode");
  }

  if(var_ffdeb2a49c9210c2.size) {
    earthquake(0.5, 3, var_ffdeb2a49c9210c2[0].origin, 4000);
    playrumbleonposition("zm_scarab_ruins_channel", var_ffdeb2a49c9210c2[0].origin);
  }

  var_bb9cbca5b5bb314c = getEntArray("forge_arch_clip", #targetname);

  foreach(brush in var_bb9cbca5b5bb314c) {
    brush delete();
  }

  wait 0.4;
}

function private function_4e4d76129e962776(var_e97a4f4962bc3f25) {
  var_a8f971edb5c0be92 = var_e97a4f4962bc3f25 + 3;

  if(var_a8f971edb5c0be92 > 5) {
    var_a8f971edb5c0be92 -= 6;
  }

  return var_a8f971edb5c0be92;
}

function function_ae4e63665a224e18(var_8af4bb0185feb88 = level.var_26112dbbdc1ccb65.var_d262521be8963583 ?? 1) {
  level utility::flag_clear("temple_channeling_" + var_8af4bb0185feb88);
  deactivateworldevent("we_sat_zm_manach_t" + var_8af4bb0185feb88);
  deactivateworldevent("we_sat_zm_mana_chan_base");

  if(level.var_790317d5e6e353b3.var_9d15330b141fe52f) {
    level.var_790317d5e6e353b3.var_9d15330b141fe52f setscriptablepartstate("audio_mq", "off");
  }

  var_b9605c371b1783b2 = getEnt("blocker_nexus_ring_2", #targetname);
  stopFXOnTag(level._effect[#"hash_d4a1fe7e4b6f48f8"], var_b9605c371b1783b2, "tag_fx");
  playworldsound(var_b9605c371b1783b2.origin + (0, 0, 25), #"hash_d1b69214449f493d");

  if(level.var_26112dbbdc1ccb65.var_e6380a1b95bd817e) {
    stopFXOnTag(level._effect[#"hash_5a739e4db08befc9"], level.var_26112dbbdc1ccb65.var_e6380a1b95bd817e, "tag_origin");
  }

  if(level.var_26112dbbdc1ccb65.var_d128e0d1cb82b144) {
    level.var_26112dbbdc1ccb65.var_d128e0d1cb82b144 delete();
  }

  var_c810c698cea03d98 = getEnt("sat_zm_temple_head_0" + var_8af4bb0185feb88, #targetname);
  var_c810c698cea03d98 setscriptablepartstate("anim", "close");
}

function function_2e13329220d4ddf5(var_c7fedc10dad45c1) {
  level utility::flag_waitopen_or_timeout("gimbals_moving", 5);
  level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b setscriptablepartstate("ambient_fx", "ring1_on");
  level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e setscriptablepartstate("ambient_fx", "ring2_on");

  if(level utility::flag("gimbals_are_up")) {
    level utility::flag_clear("gimbals_are_up");
    level utility::flag_set("disallow_power_surge");
    level utility::flag_set("gimbals_moving");
    level.var_c57f2e874f4ba092 setscriptablepartstate("mq_gimbal_up", "reset");
    stop_rotating_rings_timeout();
    level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b moveTo(level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b.var_f69849d5a547cb4a, 1.25, 0.25, 0.5);
    level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e moveTo(level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e.var_f69849d5a547cb4a, 1.25, 0.25, 0.5);
    level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e utility::waittill_notify_or_timeout("movedone", 2.25);
    earthquake(0.33, 0.75, level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b.origin, 1000);
    playrumbleonposition("zm_scarab_ruins_channel", level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b.origin);
    wait 1;

    if(var_c7fedc10dad45c1 ?? 1) {
      level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b thread namespace_1eb5f9e2f2c67288::function_33cf59821e8c556c((0, 0, 360), 12, 1, 1, 2, 0, 1);
      level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e thread namespace_1eb5f9e2f2c67288::function_33cf59821e8c556c((0, 0, 360), 6, 1, 1, 2, 0, 1);
      level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e utility::waittill_notify_or_timeout("rotateToDefaultStart_complete", 5);
    }

    level utility::flag_clear("disallow_power_surge");
    level utility::flag_clear("gimbals_moving");
  }
}

function private stop_rotating_rings_timeout() {
  level endon(#"stop_rotating_rings_timeout");
  level thread utility::delay_notify(5, "stop_rotating_rings_timeout", "stop_rotating_rings_timeout_end");
  namespace_1eb5f9e2f2c67288::function_3dcd857bd322e457(0, (0, 0, 0), 2);
  level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b utility::function_adae3a467e19ce3("is_ring_rotating");
  level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e utility::function_adae3a467e19ce3("is_ring_rotating");
  level notify(#"stop_rotating_rings_timeout_end");
}

function private function_b73a7a66b64dd480(instance, part, state, player, bautouse, usestring) {
  if(instance.var_28629f78bb163456) {
    return;
  }

  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 0)) {
    return;
  }

  if(instance.var_4542fcb18602429b == "forgeo_reo_lever") {
    if(!function_a4d68977edc1a9a6()) {
      return;
    }

    instance setscriptablepartstate("forge_usable_lever", "off");

    if(!level utility::flag("forgeo_reverseo")) {
      level utility::flag_set("forgeo_reverseo");
      instance setscriptablepartstate("lever_position_sfx", "off");
      instance.var_961af44f6619c00e rotateby((0, 0, -90), 0.3);
      bitmask = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", #"hash_87c25a640efbd1c9");
      bitmask |= 1 << int(4);
      zm_quest::function_4eefe6de31f5ddab(#"hash_3757a1a15a487f02", #"hash_87c25a640efbd1c9", bitmask);
    } else {
      level utility::flag_clear("forgeo_reverseo");
      instance setscriptablepartstate("lever_position_sfx", "on");
      instance.var_961af44f6619c00e rotateby((0, 0, 90), 0.3);
      function_cafc24dfffbfc7fa(4, #"hash_87c25a640efbd1c9");
    }

    wait 0.4;
    level utility::flag_waitopen("forge_rest_in_prog");
    instance setscriptablepartstate("forge_usable_lever", "on");
    return;
  }

  if(instance.var_8ff12f2d202531c5 && !level utility::flag("unsealed_lever" + instance.var_8ff12f2d202531c5)) {
    return;
  }

  if(!level utility::flag("topo_loco_bogo")) {
    return;
  }

  if(level utility::flag("nexus_platforms_moving") || level utility::flag("forge_lever_" + instance.var_8ff12f2d202531c5) || level utility::flag("forge_lever_" + instance.var_8ff12f2d202531c5 + "_unparented")) {
    return;
  }

  if(isDefined(level.var_26112dbbdc1ccb65.var_dc7db1610a4d9251) && level.var_26112dbbdc1ccb65.var_dc7db1610a4d9251 != int(instance.var_8ff12f2d202531c5)) {
    return;
  }

  level.var_26112dbbdc1ccb65.var_b2e14bf59e9c9d31 = player;

  foreach(LEVER in level.var_26112dbbdc1ccb65.var_d38c1e11055bbed4) {
    level thread function_2faf4214c2ee053a(LEVER, instance);
  }
}

function private function_a4d68977edc1a9a6() {
  if(level zm_quest::function_b0a5181ebe7bb905()) {
    if(level utility::flag("topo_loco_bogo")) {
      return false;
    }

    if(!level utility::flag("tiki_taco_time")) {
      return false;
    }

    if(!level utility::flag("power_surge_active")) {
      return false;
    }
  }

  return true;
}

function private function_2faf4214c2ee053a(LEVER, var_eab08c6264536860) {
  level utility::flag_set("forge_lever_" + LEVER.var_8ff12f2d202531c5 + "_unparented");
  level utility::flag_set("forge_lever_" + var_eab08c6264536860.var_8ff12f2d202531c5);
  LEVER.var_28629f78bb163456 = 1;
  LEVER setscriptablepartstate("forge_usable_lever", "off");
  LEVER setscriptablepartstate("lever_position_sfx", "on");
  LEVER.var_961af44f6619c00e unlink();
  LEVER.var_961af44f6619c00e rotateby((0, 0, -90), 0.3);
  LEVER.var_961af44f6619c00e waittill(#"rotatedone");
  var_39c44f357952b69a = anglesToForward(LEVER.var_961af44f6619c00e.angles) * -7;
  v_move = LEVER.var_961af44f6619c00e.origin + var_39c44f357952b69a;
  LEVER.var_961af44f6619c00e moveTo(v_move, 0.5);
  LEVER.var_961af44f6619c00e waittill(#"movedone");
  LEVER.var_961af44f6619c00e linkTo(LEVER.var_961af44f6619c00e.var_e9a91b4c8f592a35);
  LEVER.var_28629f78bb163456 = undefined;
  level utility::flag_clear("forge_lever_" + LEVER.var_8ff12f2d202531c5 + "_unparented");
  level utility::flag_waitopen("forge_lever_" + var_eab08c6264536860.var_8ff12f2d202531c5);
  level utility::flag_set("forge_lever_" + LEVER.var_8ff12f2d202531c5 + "_unparented");
  LEVER.var_28629f78bb163456 = 1;
  LEVER.var_961af44f6619c00e unlink();
  LEVER setscriptablepartstate("lever_position_sfx", "off");
  var_57275164a7cdb115 = anglesToForward(LEVER.var_961af44f6619c00e.angles) * 7;
  v_move = LEVER.var_961af44f6619c00e.origin + var_57275164a7cdb115;
  LEVER.var_961af44f6619c00e moveTo(v_move, 0.5);
  LEVER.var_961af44f6619c00e waittill(#"movedone");
  LEVER.var_961af44f6619c00e rotateby((0, 0, 90), 0.3);
  LEVER.var_961af44f6619c00e waittill(#"rotatedone");
  LEVER.var_961af44f6619c00e linkTo(LEVER.var_961af44f6619c00e.var_e9a91b4c8f592a35);
  LEVER.var_28629f78bb163456 = undefined;
  LEVER setscriptablepartstate("forge_usable_lever", "on");
  level utility::flag_clear("forge_lever_" + LEVER.var_8ff12f2d202531c5 + "_unparented");
}

function private function_76fe1eedc502b68c(params) {
  if(self.subclass != "dawg") {
    return;
  }

  self endon(#"death");
  self waittill(#"hash_3b24999c66a02ed5");
  level utility::flag_wait("nexus_platforms_moving");

  if(self.owner) {
    self.owner notify(#"hash_339f837e27f2a6d5");
  }

  self.owner = undefined;
  thread dawg_mp::function_5c121dce096cc8f0(self.origin);
}

function private function_b662efcdad565fb() {
  level endon(#"hash_b5b1f3df1fb56105");
  self.var_29aa1f4b1eaa2a4 endon(#"rotatedone");

  for(var_19fefec8f1c7ae39 = undefined; true; var_19fefec8f1c7ae39 = ai) {
    self waittill(#"trigger", ai);

    if(!isai(ai) || ai.do_immediate_ragdoll || ai == var_19fefec8f1c7ae39) {
      var_19fefec8f1c7ae39 = undefined;
      continue;
    }

    var_19fefec8f1c7ae39 = undefined;

    if(ai.subclass == "dawg") {
      foreach(var_29aa1f4b1eaa2a4 in level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9) {
        if(ai istouching(var_29aa1f4b1eaa2a4)) {
          ai kill();
          break;
        }
      }

      continue;
    }

    if(!ai zombie_knockdown::function_605c20f278a1b5a8() && ai istouching(self)) {
      ai thread function_24e4ca44c79e65d2();
      continue;
    }

    var_599e467f5903ed2c = ai getcentroid();
    var_b773e0df1cdd96a = vectorNormalize(self.origin - var_599e467f5903ed2c) * 5;
    ai thread zombie_knockdown::function_6fc167d4a3590991(var_599e467f5903ed2c + var_b773e0df1cdd96a, 99, 10);
  }
}

function private function_24e4ca44c79e65d2() {
  self endon(#"death");
  self.var_a13bed1ac47e1b2c = 1;
  self.var_c906438bb56dd18e = 1;
  waitframe();

  if(self.magic_bullet_shield) {
    ai::stop_magic_bullet_shield();
  }

  if(!self.ignore_enemy_count) {
    zm_cleanup_manager::function_dd62e2042418b7e5();
  }

  namespace_b76ff2659823e89d::annihilate(1);
  self kill();
}

function private function_8941ca1c9a9cc429() {
  var_be11906a78eca8d3 = self.var_29aa1f4b1eaa2a4.var_8c735ff7ce792152 / 0.1;
  var_3f97cff66053f3c1 = self.var_29aa1f4b1eaa2a4.var_4db322faae077dcf / var_be11906a78eca8d3;
  var_54f97564a39beb7f = self.var_5ea0f98dc8a9f1f4;

  while(true) {
    level thread debug::function_76204bee46fa39fd(self.origin, self.var_988b524502b2d45e / 2, (0, var_54f97564a39beb7f, 0), 0.1, (1, 0, 0));
    wait 0.1;
    var_54f97564a39beb7f += var_3f97cff66053f3c1;

    if(var_54f97564a39beb7f > 360) {
      var_54f97564a39beb7f -= 360;
    }
  }
}

function private function_e0d5285bfbad4e41() {
  self notify(#"hash_da860a58e43a7fd");
  self endon(#"hash_da860a58e43a7fd");
  zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("initial_player_spawned");

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  if(level.var_26112dbbdc1ccb65.completed) {
    return;
  }

  if(!level.var_b23ac8fd1c2b70e6.completed) {
    return;
  }

  if(level utility::flag("enter_boss_fight_go")) {
    return;
  }

  if(!level.var_26112dbbdc1ccb65.var_e2193dda96bcfff9) {
    foreach(struct in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
      if(struct.script_noteworthy == "zone_nexus_exterior_ring") {
        level.var_26112dbbdc1ccb65.var_e2193dda96bcfff9 = struct;
        break;
      }
    }
  }

  if(level.var_26112dbbdc1ccb65.var_e2193dda96bcfff9) {
    level.var_d59cf14644e9665e.var_c7cfc464905e7bcd = [level.var_26112dbbdc1ccb65.var_e2193dda96bcfff9];
  }

  level.var_26112dbbdc1ccb65 utility::ent_flag_wait("mq_quest_init_done");
  var_f1fda4194b5323db = level.var_26112dbbdc1ccb65.steps[level.var_26112dbbdc1ccb65.var_7be076c9078045aa];

  if(var_f1fda4194b5323db.ref == #"hash_2a48f82dfd5083c3") {
    if(!level utility::flag("mq_tmp_guidance_go") && level.var_26112dbbdc1ccb65.var_2a106eed0f98b74b.size && getdvarint(@ "hash_3f250537cd05c93e", 0) != 3) {
      var_75b54f17ed0deb59 = [];

      foreach(SEAL in level.var_26112dbbdc1ccb65.var_2a106eed0f98b74b) {
        if(!SEAL.var_673b245c49014a1a) {
          SEAL.var_673b245c49014a1a = utility::spawn_model("tag_origin", SEAL.origin);
          SEAL.var_673b245c49014a1a linkTo(SEAL.var_8293dcbfaa9d666e);
        }

        var_75b54f17ed0deb59[var_75b54f17ed0deb59.size] = SEAL.var_673b245c49014a1a;
      }

      if(level.var_cb500ca89b62b266.var_f9f1b9f7be63069f) {
        var_75b54f17ed0deb59[var_75b54f17ed0deb59.size] = level.var_cb500ca89b62b266.var_f9f1b9f7be63069f;
      }

      var_5b26823cf1b5c5fc = function_a62f2cff18ee8a9b(var_75b54f17ed0deb59, 12);
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_7f6a6c67a41ce20d", 1);
    } else if(!level utility::flag("mq_tmp_guidance_go")) {
      if(!level utility::flag("nexus_platforms_begin")) {
        level thread zm_quest::update_guidance(undefined, #"hash_f7e08be41d80e326", #"hash_48cced3e02723650", 1);
        level utility::flag_wait("nexus_platforms_begin");
        level utility::flag_waitopen("nexus_platforms_moving");
      }

      level thread zm_quest::function_317ab028e5aff982();
      level utility::flag_set("mq_tmp_guidance_go");
    }

    return;
  }

  if(!level utility::flag("sh_symbols_start")) {
    var_6fdd2f80be44e1bf = getEnt("zm_scarab_roof_debris", #targetname);
    var_6fdd2f80be44e1bf setscriptablepartstate("fx", "scarab_directed");
    var_5b26823cf1b5c5fc = [[var_6fdd2f80be44e1bf, 64]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_3b2839e933839abc", 1);
    return;
  }

  if(!level utility::flag("sh_symbols_maxed") && function_1da27cef7cea7ac9()) {
    if(level utility::flag("redo_safehouse_guidance")) {
      if(function_41160421ad0382b().size && !level utility::flag("redo_phone_answered")) {
        level utility::flag_clear("sh_combat_done");
        var_5b26823cf1b5c5fc = [[level.var_f20e30393c1c5f9f.origin, 10]];
        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_854491f178c5fafc", 1);
        return;
      } else if(!function_3f9d6a2be6697770()) {
        level utility::flag_clear("sat_ww_scarab_papd");
        var_5b26823cf1b5c5fc = [[level.var_db52bcfd04d45a7a[0].var_370acb837a3a86c3, 64]];

        if(level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08) {
          var_5b26823cf1b5c5fc = [[level.var_db52bcfd04d45a7a[0].var_370acb837a3a86c3, 64], [level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08, 32]];
        }

        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_9f88f06f99456374", 1);
        return;
      }
    }

    var_6d83b7d652191fbb = level.var_26112dbbdc1ccb65.var_de54a609d267d14a;
    var_3471316e3ec32d4a = var_6d83b7d652191fbb.size;

    if(var_6d83b7d652191fbb.size < 4) {
      var_5b26823cf1b5c5fc = undefined;
    } else {
      var_5b26823cf1b5c5fc = function_a62f2cff18ee8a9b(var_6d83b7d652191fbb, 64);
    }

    zm_quest::function_cd1f2fee4749fb0a(1, #"hash_3becabb2f9cd7c65", #"hash_cde791fa2aed136");
    zm_quest::function_9f49b2a045ece8ae(var_3471316e3ec32d4a, 1, #"hash_3becabb2f9cd7c65", #"hash_cde791fa2aed136");
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_cde791fa2aed136", 1);
    return;
  }

  if(!level utility::flag("sat_ww_scarab_papd") || !level utility::flag("wanna_wingo_eh") && !function_3f9d6a2be6697770() && !function_41160421ad0382b().size) {
    level utility::flag_clear("sat_ww_scarab_papd");
    var_a4e04bd0db57432a = function_3f9d6a2be6697770();

    if(var_a4e04bd0db57432a) {
      level utility::flag_set("sat_ww_scarab_papd");
      level thread function_e0d5285bfbad4e41();
      return;
    }

    var_5b26823cf1b5c5fc = [[level.var_db52bcfd04d45a7a[0].var_370acb837a3a86c3, 64]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_9f88f06f99456374", 1);

    if(!level utility::flag("wanna_wingo_eh") && level utility::flag("chicky_bicky_bambam")) {
      level utility::flag_set("redo_safehouse_guidance");
    }

    return;
  }

  if(!level utility::flag("sh_symbols_solved") && function_1da27cef7cea7ac9() && !function_41160421ad0382b().size) {
    var_5b26823cf1b5c5fc = [[level.var_26112dbbdc1ccb65.var_de54a609d267d14a[0], 64]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_838f5e1a4ef0c6ef", 1);
    return;
  }

  if(!level.var_f78688c167b4bb9d && function_1da27cef7cea7ac9() && !function_41160421ad0382b().size) {
    level thread function_c2cde602dc65b1ed();
    return;
  }

  if(!level utility::flag("pickle_takes_tomato") && !function_41160421ad0382b().size && (!level utility::flag("poppa_bop_boopy") || level utility::flag("redo_safehouse_guidance"))) {
    var_5b26823cf1b5c5fc = [[level.var_26112dbbdc1ccb65.var_e2193dda96bcfff9, 184]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"activate_exfil", 1);
    return;
  }

  if(level utility::flag("chicky_bicky_bambam") && !level utility::flag("sh_combat_done") && !level utility::flag("sh_combat_go")) {
    level thread zm_quest::function_317ab028e5aff982();
    return;
  }

  if(!level utility::flag("hueh_ho_hiya") && level utility::flag("sh_combat_go")) {
    var_e4429d9a3902de8b = utility::getStruct("tw_scene_success");
    var_5b26823cf1b5c5fc = [[var_e4429d9a3902de8b, 0, 666]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_577d0ab0bf9f9b36", 1);
    return;
  }

  if(!level utility::flag("hueh_ho_hiya")) {
    var_5b26823cf1b5c5fc = [[level.var_26112dbbdc1ccb65.var_d05c101ef52472fa]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_ebcb913c90a58db5", 1);
    wait 5;

    foreach(player in level.players) {
      if(player function_856e69a265ae940c()) {
        player thread ww_shared::show_hud_tutorial_message(&"ZM_SAT_SCARAB/ZM_WW_SCARAB_TUTORIAL_MESSAGE_PACK");
      }
    }

    return;
  }

  if(!level utility::flag("wanna_wingo_eh")) {
    var_5b26823cf1b5c5fc = [[level.var_26112dbbdc1ccb65.var_1b004718c0efb9be, 16]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_6aa3170ef0d65d85", 1);
    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_78987cae5ae8057e") {
    if(level utility::flag("sh_combat_go")) {
      var_e4429d9a3902de8b = utility::getStruct("tw_scene_success");
      var_5b26823cf1b5c5fc = [[var_e4429d9a3902de8b, 0, 666]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_577d0ab0bf9f9b36", 1);
    } else if(istrue(level.var_255753bd26bf0bdd)) {
      var_5b26823cf1b5c5fc = [[level.var_f20e30393c1c5f9f.origin, 10]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_854491f178c5fafc", 1);
    } else {
      var_df60c7228cf5a2dd = utility::getStructArray("np_loc");

      foreach(struct in var_df60c7228cf5a2dd) {
        if(struct.script_noteworthy == "1") {
          var_16d134d4f25a2a2 = struct;
          break;
        }
      }

      var_5b26823cf1b5c5fc = [[var_16d134d4f25a2a2, 72]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_fdb83675fec3e90e", 1);
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_82d65ed7af2de5f1") {
    if(level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87.size) {
      var_5b26823cf1b5c5fc = function_a62f2cff18ee8a9b(level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87, 5);

      if(level.var_cb500ca89b62b266.var_f9f1b9f7be63069f) {
        var_f8270170d75c491f = [level.var_cb500ca89b62b266.var_f9f1b9f7be63069f, 12];
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_f8270170d75c491f;
      }

      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_233d63fe013b9e20", 1);
    } else {
      if(level.var_26112dbbdc1ccb65.var_b156e78e204b43.size >= 4) {
        var_77334e918f2b1b78 = utility::array_slice(level.var_26112dbbdc1ccb65.var_b156e78e204b43, 0, 4);
      }

      var_5b26823cf1b5c5fc = function_a62f2cff18ee8a9b(var_77334e918f2b1b78 ?? level.var_26112dbbdc1ccb65.var_b156e78e204b43);
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_929c5f4cbda79a6c", 1);
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_bc8e1569f0e7e4d7") {
    var_5b26823cf1b5c5fc = [[level.var_db52bcfd04d45a7a[0].var_370acb837a3a86c3, 64], [level.var_26112dbbdc1ccb65.var_df4a9f862b20305f, 12]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_d6a7bc88810da0e4", 1);
    level utility::flag_wait("power_surge_active");
    var_5b26823cf1b5c5fc = [[level.var_26112dbbdc1ccb65.var_df4a9f862b20305f, 12]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_cbf305887a6931ef", 1);
    level.var_26112dbbdc1ccb65.var_df4a9f862b20305f.interact_hint_callback = &function_62f7d623ba1c37ad;
    level utility::flag_waitopen_any("power_surge_active", "forgeo_reverseo");
    level.var_26112dbbdc1ccb65.var_df4a9f862b20305f.interact_hint_callback = undefined;

    if(level utility::flag("power_surge_active")) {
      level thread zm_quest::update_guidance(undefined, #"hash_3becabb2f9cd7c65", #"hash_cbf304887a69303c", 1);
      wait 2;
    }

    level thread function_e0d5285bfbad4e41();
    return;
  }

  if(var_f1fda4194b5323db.ref == #"enter_boss_fight") {
    var_ead6d071aa89ede3 = utility::getStruct("bf_lift_center");

    if(!var_ead6d071aa89ede3.interact) {
      var_7ef1391f06292117 = getEntArray("bf_lift_tile", #targetname);
      var_f144346027c675dd = [];

      foreach(tile in var_7ef1391f06292117) {
        var_f144346027c675dd[var_f144346027c675dd.size] = tile.origin;

        if(var_f144346027c675dd.size == level.players.size) {
          break;
        }
      }

      var_5b26823cf1b5c5fc = function_a62f2cff18ee8a9b(var_f144346027c675dd, 32);
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"hash_cf5a9c70dd8e5142", 1);
      return;
    }

    var_5b26823cf1b5c5fc = [[var_ead6d071aa89ede3, 48]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_3becabb2f9cd7c65", #"start_boss_fight", 1);
  }
}

function private function_a62f2cff18ee8a9b(array, offset) {
  var_5b26823cf1b5c5fc = [];

  if(!isDefined(offset)) {
    offset = 0;
  }

  for(i = 0; i < array.size; i++) {
    marker = [array[i], offset];
    var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = marker;
  }

  return var_5b26823cf1b5c5fc;
}

function function_62f7d623ba1c37ad(interact, player) {
  if(player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"shared_hintstrings/use", #type: "HINT_BUTTON"};
}

function private function_c2cde602dc65b1ed() {
  self notify(#"hash_a297ea7d781a1cf4");
  self endon(#"hash_a297ea7d781a1cf4");
  level endon(#"chicky_bicky_bambam");

  if(level utility::flag("wanna_wingo_eh")) {
    return;
  }

  level utility::flag_clear("exfil_window_active");
  level.var_f78688c167b4bb9d = 1;
  level.var_4d146d09c3834279 = 1;
  level.var_ae6ec3d5ec830a1 = undefined;
  level utility::flag_set("rbz_allow_exfil");
  level namespace_6538eb3d75c4239b::on_round_end();
  level utility::flag_wait("exfil_window_active");
  level thread function_e0d5285bfbad4e41();
}

function private function_52708afcf151d781() {
  if(!zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level.var_f78688c167b4bb9d = undefined;
  level.var_4d146d09c3834279 = undefined;
  level.var_ae6ec3d5ec830a1 = 1;
  level utility::flag_waitopen("exfil_window_active");
  level utility::flag_clear("rbz_allow_exfil");
}

function private function_2c13d4c261153217() {
  self notify(#"hash_55a0e64027b152a9");
  self endon(#"hash_55a0e64027b152a9");
  level utility::flag_wait("exfil_window_active");
  level thread function_e0d5285bfbad4e41();
  level utility::flag_wait("exfil_active");
  level thread function_e0d5285bfbad4e41();
}

function private function_1da27cef7cea7ac9() {
  return !level utility::flag("chicky_bicky_bambam") || level utility::flag("redo_safehouse_guidance");
}

function private function_3f9d6a2be6697770() {
  foreach(player in level.players) {
    if(player function_856e69a265ae940c()) {
      return true;
    }
  }

  return false;
}

function private function_bb944bb3079c8286() {
  a_players = function_41160421ad0382b();

  foreach(player in a_players) {
    if(player function_856e69a265ae940c()) {
      return true;
    }
  }

  return false;
}

function private function_856e69a265ae940c() {
  var_3df86f0b126863ab = self getweaponslistall();

  foreach(weapon in var_3df86f0b126863ab) {
    if(weapon.basename == level.var_78bdb114a72d9a2d) {
      paplevel = namespace_9d8e359c3b1041e5::function_1d4087075103b248(weapon);

      if(paplevel > 0) {
        return true;
      }
    }
  }

  return false;
}

function private function_fc03729ecb12b199(params) {
  if(params.weapon.basename == level.var_78bdb114a72d9a2d && !level utility::flag("sat_ww_scarab_papd")) {
    paplevel = namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.weapon);

    if(paplevel > 0 && !level utility::flag("sat_ww_scarab_papd")) {
      level utility::flag_set("sat_ww_scarab_papd");
      level thread function_e0d5285bfbad4e41();
    }
  }
}

function function_7038fcc5de4df138(var_80ce893c79d1d533, str_flag, a_players, n_delay, var_6af76aa759851988 = 1) {
  if(level utility::flag(str_flag)) {
    return;
  }

  level utility::flag_set(str_flag);

  if(n_delay) {
    wait n_delay;
  }

  if(!isDefined(a_players)) {
    a_players = level.players;
  }

  zm_quest::function_8934bb2a9028bdc5();
  utility::flag_set("scarab_mq_vo_playing");

  if(var_6af76aa759851988) {
    b_success = level overlord::playconversation(var_80ce893c79d1d533, a_players);
  } else {
    b_success = level overlord::playevent(var_80ce893c79d1d533, a_players);
  }

  utility::flag_clear("scarab_mq_vo_playing");

  if(!b_success) {
    level utility::flag_clear(str_flag);
  }

  return b_success;
}

function function_f6d966d009619667(var_80ce893c79d1d533, str_flag, a_players, var_f1772df0e5a2f445, n_delay) {
  if(level utility::flag(str_flag)) {
    return;
  }

  level utility::flag_set(str_flag);

  if(n_delay) {
    wait n_delay;
  }

  if(!isDefined(a_players)) {
    a_players = level.players;
  }

  foreach(player in a_players) {
    if(player player_banter::function_4e1aff6241ebea8()) {
      player_banter::function_850de641659a4090();
    }
  }

  utility::flag_set("scarab_mq_vo_playing");
  b_success = var_80ce893c79d1d533 == "str_play_bc_generic_vo_instead" ? 0 : level player_banter::function_3b5ae9db63bad39(var_80ce893c79d1d533, a_players);

  if(!b_success && var_f1772df0e5a2f445) {
    foreach(player in a_players) {
      b_success = level battlechatter_mp::trysaylocalsound(player, var_f1772df0e5a2f445);

      if(b_success) {
        break;
      }
    }
  }

  utility::flag_clear("scarab_mq_vo_playing");

  if(!b_success) {
    level utility::flag_clear(str_flag);
  }

  return b_success;
}

function function_95b86968754aa670(params) {
  if(isDefined(params.entity)) {
    target_ent = params.entity;
  } else {
    target_ent = self getgrappletargetentity();
  }

  if(isalive(target_ent)) {
    target_ent thread function_eb527d201f190972(self);
  }
}

function private function_eb527d201f190972(var_86979cae5bd0d9cf) {
  self notify(#"hash_2b2f52418a16c21a");
  self endon(#"hash_2b2f52418a16c21a");
  self endon(#"death");

  if(!isDefined(self.subclass)) {
    return;
  }

  switch (self.subclass) {
    case #"hash_9de4699c88b66354":
      var_4a130743b2f3b4a4 = var_86979cae5bd0d9cf.origin + anglesToForward(var_86979cae5bd0d9cf.angles) * 75;

      if(!isDefined(self.var_f39da9b7dff0e580)) {
        self.var_f39da9b7dff0e580 = {};
      }

      if(!isDefined(self.var_2a28dc6cba206399)) {
        self.var_2a28dc6cba206399 = self.origin;
      }

      self.var_f39da9b7dff0e580 thread namespace_16f48c3a2853bf83::function_53cb0174251a4270(self, var_4a130743b2f3b4a4, 1500);
      utility::function_7c10ea82c1e305b8("shadow_soul_fx", "grapple_vulnerable");
      function_b25bf10a6b6d5dfc(3, 0.25, var_86979cae5bd0d9cf);
      utility::function_7c10ea82c1e305b8("shadow_soul_fx", "ambient");
      self.var_f39da9b7dff0e580 thread namespace_16f48c3a2853bf83::function_53cb0174251a4270(self, self.var_2a28dc6cba206399);
      break;
    case #"hash_a38a8f1e60b2e94":
      self.var_ac12d458518518e6 = var_86979cae5bd0d9cf.origin + (0, 0, 25) + anglesToForward(var_86979cae5bd0d9cf.angles) * 75;
      function_b25bf10a6b6d5dfc(3, 0.25, var_86979cae5bd0d9cf);
      self.var_175f2edcb822a477 = 1;
      self.var_ac12d458518518e6 = undefined;
      wait 1;
      self.var_175f2edcb822a477 = undefined;
      break;
  }
}

function private function_b25bf10a6b6d5dfc(var_25a202f50163a470, var_6e17851fda2e0314, var_86979cae5bd0d9cf) {
  self notify(#"hash_d8b47b7c0adcd19c");
  self endon(#"hash_d8b47b7c0adcd19c");
  self endon(#"death");
  var_86979cae5bd0d9cf setvelocity((0, 0, 0));
  var_86979cae5bd0d9cf function_5c764e554642cf04();
  self dodamage(self.maxhealth * var_6e17851fda2e0314, self.origin, var_86979cae5bd0d9cf, undefined, "MOD_CRUSH", makeweapon("sat_grappling_hook_zm"));
  self.var_70e2cd76631d2140 = 1;
  utility::function_7c10ea82c1e305b8("grapple_vulnerable", "on");

  if(utility::function_4c656524ecb504d6("grappled")) {
    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("grappled", "grappled");
  }

  thread function_411684bfcaf8fa03(var_86979cae5bd0d9cf);
  wait var_25a202f50163a470;
  self.var_70e2cd76631d2140 = undefined;
  utility::function_7c10ea82c1e305b8("grapple_vulnerable", "off");

  if(utility::function_4c656524ecb504d6("grappled")) {
    thread utility::animscripted_clear();
  }
}

function private function_411684bfcaf8fa03(player, n_time = 0.5) {
  self notify(#"hash_cdc850e0d4d67164");
  self endon(#"hash_cdc850e0d4d67164");
  e_mover = self.var_5cbd68ae26bbcf9a ?? self.var_627f5127c574a750 ?? self.e_mover;

  if(isDefined(e_mover)) {
    vdir = player.origin - e_mover.origin;
    yaw = vectortoyaw(vdir);
    var_9ec144b68b3408e3 = (e_mover.angles[0], yaw, e_mover.angles[2]);
    e_mover rotateTo(var_9ec144b68b3408e3, n_time);
    wait n_time;
  }
}

function function_d3db8c47e794100(params) {
  if(self.var_70e2cd76631d2140 && params.smeansofdeath == "MOD_MELEE" && isPlayer(params.eattacker)) {
    return self.health;
  }

  return -1;
}

function private function_d89451e7bb37d2d7() {
  while(true) {
    if(getdvarint(@ "hash_5e3748fde52ad219", 0) || getdvarint(@ "hash_c4bf10548bb81070", 0)) {
      foreach(SYMBOL in level.var_26112dbbdc1ccb65.var_de54a609d267d14a) {
        if(SYMBOL.var_7e2f5dd7a65a6e53 == 1) {
          SYMBOL setscriptablepartstate("<dev string:xe0>", "<dev string:x60>");
        }
      }
    }

    waitframe();
  }
}

function private function_fd8d1c802cb9cd39() {
  devgui::function_9082edeb5db93280("<dev string:xe6>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x100>", "<dev string:x115>", &function_a9f17b4e5985ae06);
  devgui::function_cd4e263c1f3018ae("<dev string:x11b>", "<dev string:x133>", &function_59ea1a623a1278cb);
  devgui::function_cd4e263c1f3018ae("<dev string:x13f>", "<dev string:x166>", &function_59ea1a623a1278cb);
  devgui::function_cd4e263c1f3018ae("<dev string:x183>", "<dev string:x199>", &function_c203480139ea58ba);
  devgui::function_cd4e263c1f3018ae("<dev string:x1a5>", "<dev string:x1ba>", &function_c203480139ea58ba);
  devgui::function_cd4e263c1f3018ae("<dev string:x1c5>", "<dev string:x1d8>", &function_c203480139ea58ba);
  devgui::function_cd4e263c1f3018ae("<dev string:x1e1>", "<dev string:x1f8>", &function_c203480139ea58ba);
  devgui::function_cd4e263c1f3018ae("<dev string:x205>", "<dev string:x21b>", &function_c203480139ea58ba);
  devgui::function_cd4e263c1f3018ae("<dev string:x227>", "<dev string:x239>", &function_c203480139ea58ba);
  devgui::function_cd4e263c1f3018ae("<dev string:x241>", "<dev string:x25c>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x268>", "<dev string:x288>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x299>", "<dev string:x2b5>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x2c3>", "<dev string:x2e4>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x2fc>", "<dev string:x316>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x322>", "<dev string:x341>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x352>", "<dev string:x36d>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x37b>", "<dev string:x39b>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x3b3>", "<dev string:x3cb>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x3d7>", "<dev string:x3f4>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x405>", "<dev string:x41e>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x42c>", "<dev string:x44a>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x462>", "<dev string:x47e>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x48a>", "<dev string:x4ab>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x4bc>", "<dev string:x4d9>", &function_579f294f553c20df);
  devgui::function_cd4e263c1f3018ae("<dev string:x4e7>", "<dev string:x509>", &function_579f294f553c20df);
  devgui::function_77df7fe7dd273e10();
}

function private function_579f294f553c20df(a_params) {
  var_8af4bb0185feb88 = a_params[0];
  str_state = a_params[1];
  var_c810c698cea03d98 = getEnt("<dev string:x521>" + var_8af4bb0185feb88, #targetname);
  var_c810c698cea03d98 setscriptablepartstate("<dev string:x536>", str_state);
}

function private function_59ea1a623a1278cb(params) {
  if(!level.var_26112dbbdc1ccb65.var_e31bdef865187d99) {
    function_242ddf91d627422e();
  }

  foreach(instance in level.var_26112dbbdc1ccb65.var_e31bdef865187d99) {
    instance setscriptablepartstate("<dev string:x53b>", "<dev string:x540>");
    instance setscriptablepartstate("<dev string:x544>", "<dev string:x54b>");
    instance notify(#"seal_removed");

    if(instance.var_1af8bf945e6e471c) {
      instance.var_1af8bf945e6e471c.var_1d452ca67233f1c = arrayremove(instance.var_1af8bf945e6e471c.var_1d452ca67233f1c, instance);

      if(level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87) {
        level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87 = arrayremove(level.var_26112dbbdc1ccb65.var_ef91e1aff94caf87, instance);
      }

      level thread function_e0d5285bfbad4e41();
      function_cafc24dfffbfc7fa(instance.script_noteworthy, #"hash_e95eb8492b771f78");

      if(instance.var_1af8bf945e6e471c.var_1d452ca67233f1c.size == 0) {
        instance.var_1af8bf945e6e471c thread function_26521cf5c5dfe949();
      }
    }

    waitframe();
  }

  if(params[0] == 1 || params[0] == "<dev string:x559>") {
    foreach(web in level.var_26112dbbdc1ccb65.var_7bf25d8a4bb1407d) {
      if(isent(web)) {
        web delete();
      } else if(web getscriptablepartstate("<dev string:x53b>") != "<dev string:x55b>") {
        web setscriptablepartstate("<dev string:x53b>", "<dev string:x540>");
      }

      waitframe();
    }

    level utility::flag_set("<dev string:x55f>");
  }
}

function private function_c203480139ea58ba(a_params) {
  deactivateworldevent("<dev string:x56e>");
  deactivateworldevent("<dev string:x582>");
  deactivateworldevent("<dev string:x596>");
  deactivateworldevent("<dev string:x5aa>");
  deactivateworldevent("<dev string:x5be>");
  level utility::flag_clear("<dev string:x5d7>");
  level utility::flag_clear("<dev string:x5eb>");
  level utility::flag_clear("<dev string:x5ff>");
  level utility::flag_clear("<dev string:x613>");
  getEnt("<dev string:x627>", #targetname) setscriptablepartstate("<dev string:x536>", "<dev string:x63d>");
  getEnt("<dev string:x643>", #targetname) setscriptablepartstate("<dev string:x536>", "<dev string:x63d>");
  getEnt("<dev string:x659>", #targetname) setscriptablepartstate("<dev string:x536>", "<dev string:x63d>");
  getEnt("<dev string:x66f>", #targetname) setscriptablepartstate("<dev string:x536>", "<dev string:x63d>");
  var_b9605c371b1783b2 = getEnt("<dev string:x685>", #targetname);
  stopFXOnTag(level._effect[#"hash_d4a1fe7e4b6f48f8"], var_b9605c371b1783b2, "<dev string:x69a>");
  playworldsound(var_b9605c371b1783b2.origin + (0, 0, 25), #"hash_d1b69214449f493d");

  if(level.var_790317d5e6e353b3.var_9d15330b141fe52f) {
    level.var_790317d5e6e353b3.var_9d15330b141fe52f setscriptablepartstate("<dev string:x6a1>", "<dev string:x55b>");
  }

  if(level.var_26112dbbdc1ccb65.var_e6380a1b95bd817e) {
    stopFXOnTag(level._effect[#"hash_5a739e4db08befc9"], level.var_26112dbbdc1ccb65.var_e6380a1b95bd817e, "<dev string:x6aa>");
  }

  if(level.var_26112dbbdc1ccb65.var_d128e0d1cb82b144) {
    level.var_26112dbbdc1ccb65.var_d128e0d1cb82b144 delete();
  }

  function_2e13329220d4ddf5();
  var_89b8fe7ede93d5b3 = int(a_params[0]);

  foreach(var_29aa1f4b1eaa2a4 in level.var_26112dbbdc1ccb65.var_7fe8acbf649410d9) {
    var_29aa1f4b1eaa2a4.var_5fbbaf519aa948e7 = var_89b8fe7ede93d5b3;
  }

  for(i = 0; i < 6; i++) {
    if(i != var_89b8fe7ede93d5b3) {
      function_339b830137e4badc(0, i);
    }
  }

  function_9ba9bbf66328372c(1, 1);
  function_339b830137e4badc(1, var_89b8fe7ede93d5b3);
  level thread function_33008a6d7a4ca2bb(var_89b8fe7ede93d5b3);
}

function private function_a9f17b4e5985ae06() {
  namespace_86025c0372db1eb0::function_e31fd04f8a18de90();
  function_af2100bd9d9f70b3(level.players[0]);
  level thread function_88183d17cd1118b9();
}

function private function_eb36343e2ada67bc() {
  level thread function_d89451e7bb37d2d7();
  function_fd8d1c802cb9cd39();
  level utility::flag_wait("<dev string:x6b5>");
  level utility::flag_wait("<dev string:x6c7>");
  level.var_26112dbbdc1ccb65 utility::ent_flag_wait("<dev string:x6d0>");
  var_6473fcc8bf5c22f1 = getdvarint(@ "hash_3f250537cd05c93e", 0);

  if(var_6473fcc8bf5c22f1 && var_6473fcc8bf5c22f1 < 3) {
    level thread zm_quest::start_quest(#"hash_f6b10d1f1c4575a");
    level thread zm_quest::start_quest(#"hash_a9ed33fe4d2ef275");
    level thread zm_quest::start_quest(#"hash_2d753cdc71ad3528");
    level thread zm_quest::start_quest(#"hash_8f67bf8336da87a4");

    if(var_6473fcc8bf5c22f1 == 2) {
      wait 1;
      level thread zm_quest::function_11b75e2232ce3d4([#"hash_f3d8ef36d9a2b47b", 0, #"hash_f6b10d1f1c4575a"]);
      level thread zm_quest::function_11b75e2232ce3d4([#"hash_f3d8ef36d9a2b47b", 0, #"hash_a9ed33fe4d2ef275"]);
      level thread zm_quest::function_11b75e2232ce3d4([#"hash_f3d8ef36d9a2b47b", 0, #"hash_2d753cdc71ad3528"]);
      level thread zm_quest::function_11b75e2232ce3d4([#"hash_f3d8ef36d9a2b47b", 0, #"hash_8f67bf8336da87a4"]);
    } else if(var_6473fcc8bf5c22f1 == 1) {
      wait 1;
      level thread zm_quest::function_11b75e2232ce3d4([#"hash_2a52fc76d7af7324", 0, #"hash_f6b10d1f1c4575a"]);
      level thread zm_quest::function_11b75e2232ce3d4([#"hash_2a52fc76d7af7324", 0, #"hash_a9ed33fe4d2ef275"]);
      level thread zm_quest::function_11b75e2232ce3d4([#"hash_2a52fc76d7af7324", 0, #"hash_2d753cdc71ad3528"]);
      level thread zm_quest::function_11b75e2232ce3d4([#"hash_2a52fc76d7af7324", 0, #"hash_8f67bf8336da87a4"]);
    }
  }

  var_ef456ea546c3082c = getdvarint(@ "hash_d62ffa0adc14adc7", 0);

  if(var_ef456ea546c3082c == 1) {
    level thread zm_quest::function_f4862fe4218197b2([#"hash_76889bf443d125bb", #"hash_b8398774d01d2afb"]);
  } else if(var_ef456ea546c3082c == 2) {
    level thread zm_quest::function_11b75e2232ce3d4([#"hash_bc8e1569f0e7e4d7"]);
  } else if(var_ef456ea546c3082c == 3) {
    level thread zm_quest::function_11b75e2232ce3d4([#"hash_2a48f82dfd5083c3"]);
  } else if(var_ef456ea546c3082c == 4) {
    level thread zm_quest::function_11b75e2232ce3d4([#"hash_82d65ed7af2de5f1"]);
    wait 1;
    function_59ea1a623a1278cb();
  }

  var_89b8fe7ede93d5b3 = getdvarint(@ "hash_185f80864f951492", 0);

  if(var_89b8fe7ede93d5b3) {
    level utility::flag_wait("<dev string:x6e3>");
    wait 1;
    function_c203480139ea58ba([var_89b8fe7ede93d5b3]);
  }
}

# /