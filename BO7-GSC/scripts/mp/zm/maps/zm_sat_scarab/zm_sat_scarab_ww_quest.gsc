/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_ww_quest.gsc
***********************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\zm_ncfdpedestal.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_usurped_power.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using script_c9364426f358755;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;

#namespace namespace_8f94bbbfcba5eeaf;

function private autoexec __init__system__() {
  system::register(#"hash_7b06b7f854694568", undefined, undefined, &init);
}

function init() {
  level endon(#"game_ended");
  level utility::flag_wait_all("zm_sat_scarab_script_quest_ww_cs_completed", "zm_quest_initialized", "scriptables_ready", "doorbuy_init_complete");

  if(isusingmatchrulesdata() && !getmatchrulesdata("zmData", "wwQuest")) {
    return;
  }

  if(!getdvarint(@ "hash_1389eb7dad9f9d83", 0)) {
    return;
  }

  var_70af7689bfa388a = getEnt("DELETE_ME_wwq_wall_cover", #targetname);

  if(var_70af7689bfa388a) {
    var_70af7689bfa388a delete();
  }

  utility::add_fx("ww_plant_life_drain_beam", "vfx_sat_levels_zm_scarab_vine_energy_beam");
  utility::add_fx("ww_warp_astral_plane_3p", "vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_zmb_3p");
  level magicbox::function_2e49cd8681e36211(1);
  level.var_b23ac8fd1c2b70e6 = zm_quest::get_quest(#"hash_76889bf443d125bb");
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_f3a77b73b34d83f1", &function_bbb2e33ada22dda0, &function_540b700231a8d9bf);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_eeeaf2d198999923", &function_bbb2e63ada22e439, &function_540b710231a8dbf2);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_cd6b90bd78df30d5", &function_bbb2e53ada22e206, &function_540b720231a8de25);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_8c2aadf3a579e321", &function_bbb2e83ada22e89f, &function_540b6b0231a8cec0);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_72fce2c00f911a88", &function_bbb2e73ada22e66c, &function_540b6c0231a8d0f3);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_8f84615ebd6df36d", &function_87a59f9ae151af34, &function_24646aabe49ddfd1);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_f97fd6235be10e93", &function_87a5a29ae151b5cd, &function_246467abe49dd938);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_35331de6580ad19f", &function_f4d4eb4e212a6fb, &function_e69d4cd33de6ff30);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_90cb42c3585aefad", &function_bbb2ea3ada22ed05, &function_540b6d0231a8d326);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_5d6c870c26685308", &function_cdcabca54057c398, &function_91218db8dcfb3953);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_52556aa14108f0b6", &function_b462a3ce6472f572, &function_d920e5eb1bb28351);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_f06b84695414d391", &function_54a2292b4c4c49df, &function_d7410a937702b5be);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_af2ced65bcdf8be7", &function_a6d5a3acd93970bb, &function_6d50cebffd0fba32);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"craft_ww", &function_bbb2e93ada22ead2, &function_540b6e0231a8d559);
  zm_quest::register_quest_step(#"hash_76889bf443d125bb", #"hash_b8398774d01d2afb", &function_bbb2ec3ada22f16b, &function_540b770231a8e924);
  level function_1337ab70317abbe2();
  level function_4653caeb29695dbd();
  level function_a06aeda4705c91c9();

  level function_bf2adfe1889f12bb();

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_a917b99b260ce874", &function_e3883d62f9f901fa);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_fdc4eda0d777b701", &function_cbdaf3c08c739ebb);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_844bfdc392b8e4bf", &function_c201b94930a53581);
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  level thread zm_quest::start_quest(#"hash_76889bf443d125bb");
  level thread function_bcfca4012641b2d1();
  level.var_16044f6f91277648 = &function_4abf1501d245467d;
}

function private function_a06aeda4705c91c9() {
  var_69177fd80add24d0 = [];
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_4ba1d1cd1bb1c2b2";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_6ae66c5c83397699";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_32d2373e1b41752c";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_67657baae403f0ee";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_231fa322262e59a8";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_6f7e1fa445c8377b";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_293af3f2d1d2aed8";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_bef8a63d95a4f6c";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_c91dccf33f096c8";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_67d2b1f066cc817a";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_5a7e09ddc2580867";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_4f0f71ac8d96f5e4";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_78c0b2feed797e35";
  var_69177fd80add24d0[var_69177fd80add24d0.size] = &"hash_7b0fa0f0212f910a";
}

function private function_4abf1501d245467d() {
  if(level utility::flag("scarab_boss_fight_start")) {
    level thread function_307d9e51207cd55();
    return true;
  }

  return false;
}

function private function_307d9e51207cd55() {
  level endon(#"game_ended");
  waitframe();

  if(level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08) {
    common_item::function_869d7676e359a627(level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08);

    if(level.var_b23ac8fd1c2b70e6.var_fcfa76ff6800ca09) {
      level.var_b23ac8fd1c2b70e6.var_fcfa76ff6800ca09 freescriptable();
    }

    if(level.var_b23ac8fd1c2b70e6.var_85acab423ceb4b1c) {
      level.var_b23ac8fd1c2b70e6.var_85acab423ceb4b1c delete();
    }
  }
}

function private function_4653caeb29695dbd() {
  var_9906360c72d1403b = [["fireflyww_first_obtain", #"hash_b10d4f27a7606b5d", 100, -1, 0.5], ["fireflyww_pap", #"hash_c708e299baa56205", 100, -1, 0.5], ["fireflyww_life_steal", #"hash_905ffd2d1f502b49", 15, 60, 0], ["fireflyww_spike_shot", #"hash_30023e7f505d844f", 15, 60, 0], ["fireflyww_spike_recall", #"hash_ab298c512cb55a0a", 15, 60, 0], ["fireflyww_melee_kill", #"hash_7f63b2b6f6de3071", 15, 60, 0.1], ["fireflyww_overload", #"hash_42fc53e825abf4a1", 15, 60, 0]];

  foreach(event in var_9906360c72d1403b) {
    utility::callsharedfunc(#"hash_499289341b1856d4", #"hash_846682393a1508ed", event[0], event[1], event[2], event[3], event[4]);
  }
}

function private function_c99b85fe440b3386(var_352217bac4d6211a, var_8984c1f1eeea88ec, var_1c360473c4174a43) {
  if(!isalive(self)) {
    return;
  }

  if(utility::ent_flag(var_352217bac4d6211a)) {
    return;
  }

  utility::ent_flag_set(var_352217bac4d6211a);
  function_e7337c56375cb30e(var_8984c1f1eeea88ec, var_1c360473c4174a43);

  if(var_8984c1f1eeea88ec == "scarab_scw2_pick_up_ww") {
    level utility::flag_set("scarab_mq_vo_playing");
    zm_quest::function_d5ef98341fd6a057([#"hash_8ee6241d5996181f"]);
    level utility::flag_clear("scarab_mq_vo_playing");
  }
}

function private function_e7337c56375cb30e(var_8984c1f1eeea88ec, var_1c360473c4174a43) {
  if(overlord::function_dce0a14273dfa0a8([self])) {
    zm_quest::function_8934bb2a9028bdc5();
  }

  level utility::flag_set("scarab_mq_vo_playing");
  zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec, var_1c360473c4174a43);
  level utility::flag_clear("scarab_mq_vo_playing");
}

function private function_bfe16b53d76d31ef(var_fa06f9236efc5d1b) {
  if(!isalive(self)) {
    return;
  }

  level utility::flag_set("skip_powerup_vo");
  level utility::flag_set("scarab_mq_vo_playing");
  overlord::function_e155a19c69aed191([self]);
  overlord::playconversation(var_fa06f9236efc5d1b, [self], undefined, 0);
  level utility::flag_clear("scarab_mq_vo_playing");
  level utility::flag_clear("skip_powerup_vo");
}

function private function_a8bd48519db5348f(var_fa06f9236efc5d1b) {
  var_f3c2cb9bfb0d23f8 = overlord::function_e4b6b75b01ea6bc9(var_fa06f9236efc5d1b);
  return var_f3c2cb9bfb0d23f8;
}

function private function_7a13add61dfda98c(var_a887a53f7d5dfdd5) {
  switch (var_a887a53f7d5dfdd5) {
    case 1:
      return #"hash_283ecf77f76e8c1";
    case 2:
      return #"hash_283e9f77f76e3a8";
    case 3:
      return #"hash_283eaf77f76e55b";
    case 4:
      return #"hash_283eff77f76edda";
  }
}

function private function_9bffb7317fa4df73(v_origin, var_e7869ff3123c28bc) {
  var_f43eb6e734c44585 = [];

  foreach(player in level.players) {
    if(!isalive(player) || !player zm_vo::function_c8eac744bb525580()) {
      continue;
    }

    zone = player zone_manager::get_current_zone();

    if(!zone.zone_name || !issubstr(zone.zone_name, var_e7869ff3123c28bc)) {
      continue;
    }

    var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
  }

  if(var_f43eb6e734c44585.size <= 0) {
    return;
  }

  return function_47c86977a18df38b(var_f43eb6e734c44585, v_origin);
}

function private function_8676888e7913c7a(var_e7869ff3123c28bc) {
  var_f43eb6e734c44585 = [];

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    zone = player zone_manager::get_current_zone();

    if(!zone.zone_name || !issubstr(zone.zone_name, var_e7869ff3123c28bc)) {
      continue;
    }

    var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
  }

  return var_f43eb6e734c44585;
}

function private function_1ee83ba3397514ac(v_origin, n_radius, var_efad73166eceaea8 = 0, var_38d2e6cd6f6138a5 = undefined) {
  a_players = getplayersinradius(v_origin, n_radius);
  var_f43eb6e734c44585 = [];

  if(var_efad73166eceaea8) {
    foreach(player in a_players) {
      if(!isalive(player) || !player zm_vo::function_c8eac744bb525580()) {
        continue;
      }

      if(var_38d2e6cd6f6138a5 && player utility::ent_flag(var_38d2e6cd6f6138a5)) {
        continue;
      }

      var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
    }

    if(var_f43eb6e734c44585.size > 0) {
      return function_47c86977a18df38b(var_f43eb6e734c44585, v_origin);
    }
  }

  foreach(player in a_players) {
    if(!isalive(player)) {
      continue;
    }

    if(var_38d2e6cd6f6138a5 && player utility::ent_flag(var_38d2e6cd6f6138a5)) {
      continue;
    }

    var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
  }

  if(var_f43eb6e734c44585.size <= 0) {
    return;
  }

  return function_47c86977a18df38b(var_f43eb6e734c44585, v_origin);
}

function private function_bcfca4012641b2d1() {
  self notify(#"hash_27869f40e0e70096");
  self endon(#"hash_27869f40e0e70096");
  pap_quest = zm_quest::get_quest(#"hash_fbb52a4fe83b2f5c");

  if(!pap_quest.completed) {
    pap_quest utility::ent_flag_wait("zm_quest_completed");
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level thread function_51f12524c830dd09();
    level thread function_40345848c048faea();
    level thread function_dc3081884c688758();
    level thread function_2dea72aa54f2ffad();
    level callback::add(#"hash_78694f61c22b5057", &function_24dddce9e88daecd);
    level callback::add(#"hash_9595b4413b1af76a", &function_1b7607d1b0d72e20);
    level callback::add("on_round_end", &function_ca976a8ff3827f9);
    level callback::add(#"player_connect", &function_c759ffc24bf0e3f5);
    level callback::add(#"player_spawned", &function_f2fb98e01bba2de7);
    level.var_b23ac8fd1c2b70e6.Anvil setscriptablepartstate("ping", "on");

    if(level zm_save::function_1dda3554974a999e()) {
      level utility::delaythread(5, &function_51f12524c830dd09);
    }
  }
}

function private function_1337ab70317abbe2() {
  namespace_ed38d631807ab6b0::function_8b6ed56c2aa29c10(["zone_ee_ashwoods"]);
  level function_5eac1fb1b94607b2();
  level function_75d35f53ad0d3b1b();
  level function_41510d7f5e96b4ec();
  level function_e0669bacafa0d1e2();
  level function_996ef86e58d4c416();
  level function_57491b97a051f563();
  level callback::add("quest_item_used", &function_f710905c8115ad02);
  level callback::add(#"player_item_pickup", &function_e7058ea1476170a);
  level utility::flag_set("WWQ_ASSET_INIT_COMPLETE");
}

function private function_5eac1fb1b94607b2() {
  var_aefb99c44c841847 = utility::getStruct("za_c", "targetname");
  level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf = spawnscriptable(%"hash_7913bfcaf7cfe5e6", var_aefb99c44c841847.origin, var_aefb99c44c841847.angles);
  scriptable::scriptable_adddamagedcallback(&function_3b22980b58479a55);
}

function private function_75d35f53ad0d3b1b() {
  level.var_b23ac8fd1c2b70e6.var_52b66e82f17fb84b = getEnt("se_temple_1_eye", #targetname);
  level callback::add("usurped_power_land", &function_173ee6a5e79f6d13);
  level.var_b23ac8fd1c2b70e6.var_cbf76ab35c7fe9cc = utility::getStruct("uf_l_start", "targetname");
  level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece = [];
  level.var_b23ac8fd1c2b70e6.var_78eb700b3b1389dd = [];
  level.var_b23ac8fd1c2b70e6.var_81bf0f82e9711035 = [];
  level.var_b23ac8fd1c2b70e6.var_1ca5d39930b4e717 = [];
  level callback::add(#"hash_db23ebf23acc8885", &function_e877a930391f3498);
  var_799ddcb6e880925d = utility::getStruct("nm_p", "targetname");
  var_cabb499065275012 = spawnscriptable(%"hash_1afbc4eea83ff1e1", var_799ddcb6e880925d.origin, var_799ddcb6e880925d.angles, undefined, function_67b78af3c33ac9a8(1.25));
  var_cabb499065275012.HOLDER = utility::spawn_model(%"hash_1c5bcc5b65c82ced", var_799ddcb6e880925d.origin, var_799ddcb6e880925d.angles, undefined, 1.25);
  var_cabb499065275012.HOLDER.Prism = var_cabb499065275012;
  function_fc1d21400c23e656(var_cabb499065275012);
  var_cabb499065275012.base = spawnscriptable(%"hash_5a8be7c27edb65ca", var_799ddcb6e880925d.origin, var_799ddcb6e880925d.angles, undefined, function_67b78af3c33ac9a8(1.25));
  var_cabb499065275012.n_index = 0;
  var_cabb499065275012.var_15f69f103ace73b8 = 0;
  var_cabb499065275012.var_1b190e8b7a9cf15e = var_799ddcb6e880925d.angles;
  var_cabb499065275012.var_b0c37265004d7765 = var_cabb499065275012.base.origin + anglesToForward(var_cabb499065275012.base.angles) * 17;
  clip = utility::spawn_model(%"player32x32x256", var_cabb499065275012.HOLDER.origin + anglesToForward(var_cabb499065275012.HOLDER.angles) * 15 + (0, 0, -10));

  if(var_799ddcb6e880925d.script_noteworthy) {
    var_cabb499065275012.var_9023b89b428ee699 = int(var_799ddcb6e880925d.script_noteworthy);
  }

  level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece[level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece.size] = var_cabb499065275012;
  level.var_b23ac8fd1c2b70e6.var_81bf0f82e9711035[level.var_b23ac8fd1c2b70e6.var_81bf0f82e9711035.size] = var_cabb499065275012;
  n_index = 1;

  while(var_799ddcb6e880925d.target) {
    if(var_799ddcb6e880925d.target == "l_p_1") {
      Prism = function_2791d963ed975d90(var_799ddcb6e880925d.target, 1);
      Prism setscriptablepartstate("body", "hide");
      Prism.base.var_8098fcc8bbc03090 = 1;
      Prism.var_8098fcc8bbc03090 = 1;
      Prism.var_6db487922ef2b46b = 1;
      level.var_b23ac8fd1c2b70e6.var_1ca5d39930b4e717[1] = Prism;
      level.var_b23ac8fd1c2b70e6.var_6f55c13e5e9e6f05 = Prism;
    } else {
      Prism = function_2791d963ed975d90(var_799ddcb6e880925d.target);
    }

    if(n_index == 6) {
      clip = utility::spawn_model(%"player32x32x256", Prism.HOLDER.origin + anglesToForward(Prism.HOLDER.angles) * 15 + (0, 0, 220));
    }

    level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece[level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece.size] = Prism;
    Prism.n_index = n_index;
    n_index++;
    var_799ddcb6e880925d = utility::getStruct(var_799ddcb6e880925d.target, "targetname");
  }

  function_2b1c3b51647f266f("l_p_2", 1, 2);
  function_2b1c3b51647f266f("l_p_3", 1, 3);
  var_db8d0ce5e5e68b48 = utility::getStruct("jr_l_r", "targetname");
  level.var_b23ac8fd1c2b70e6.var_cb14f2d5f5de60dc = var_db8d0ce5e5e68b48;
  level.var_b23ac8fd1c2b70e6.var_493139418f5e8ea3 = [1, -1, 0, 1, 0, 0, -1];

  if(!isDefined(level.var_b23ac8fd1c2b70e6.var_c868582099fef2aa)) {
    level.var_b23ac8fd1c2b70e6.var_c868582099fef2aa = throttle::throttle_initialize("wwq_light_prism_puzzle", 1);
  }

  level function_b74ce1f5c7231e91();

  if(level zm_save::function_1dda3554974a999e()) {
    level thread function_2ebe3ed6161d628c();
  }
}

function private function_2b1c3b51647f266f(struct_targetname, var_b337561768f5f187 = 0, var_6db487922ef2b46b = 0) {
  var_bc61ddc41d259631 = utility::getStruct(struct_targetname, "targetname");
  Prism = function_2791d963ed975d90(struct_targetname, var_b337561768f5f187);
  Prism setscriptablepartstate("body", "hide");
  Prism.var_6db487922ef2b46b = var_6db487922ef2b46b;
  Prism.var_c2df640d7f1fb7d2 = 1;
  Prism.var_358a306b533efabd = utility::getStruct(var_bc61ddc41d259631.target, "targetname");
  level.var_b23ac8fd1c2b70e6.var_1ca5d39930b4e717[var_6db487922ef2b46b] = Prism;
}

function private function_fc1d21400c23e656(Prism) {
  tag_origin = Prism.HOLDER gettagorigin("j_paw");
  tag_angles = Prism.HOLDER gettagangles("j_paw");
  var_31ce0e5f4372e7b8 = rotatevectorinverted(tag_origin - Prism.HOLDER.origin, Prism.HOLDER.angles);
  var_53f9b12fa8ce1fd2 = combineanglesinverted(Prism.HOLDER.angles, tag_angles);
  Prism utility::scriptable_setparententity(Prism.HOLDER, var_31ce0e5f4372e7b8, var_53f9b12fa8ce1fd2);
  Prism.HOLDER scriptmodelplayanim("sat_fxanim_zm_prism_closed");
}

function private function_2791d963ed975d90(targetname, var_b337561768f5f187 = 0) {
  var_799ddcb6e880925d = utility::getStruct(targetname, "targetname");
  Prism = spawnscriptable(%"hash_1afbc4eea83ff1e1", var_799ddcb6e880925d.origin, var_799ddcb6e880925d.angles, undefined, function_67b78af3c33ac9a8(1.25));
  Prism.HOLDER = utility::spawn_model(%"hash_1c5bcc5b65c82ced", var_799ddcb6e880925d.origin, var_799ddcb6e880925d.angles, undefined, 1.25);
  Prism.HOLDER.Prism = Prism;
  clip = utility::spawn_model(%"player32x32x256", Prism.HOLDER.origin + anglesToForward(Prism.HOLDER.angles) * 15 + (0, 0, -10));
  function_fc1d21400c23e656(Prism);
  base = spawnscriptable(%"hash_5a8be7c27edb65ca", var_799ddcb6e880925d.origin, var_799ddcb6e880925d.angles, undefined, function_67b78af3c33ac9a8(1.25));
  base.Prism = Prism;
  Prism.base = base;
  Prism.var_b0c37265004d7765 = Prism.base.origin + anglesToForward(Prism.base.angles) * 17;
  Prism.var_15f69f103ace73b8 = 0;
  Prism.var_1b190e8b7a9cf15e = var_799ddcb6e880925d.angles;

  if(var_799ddcb6e880925d.target2) {
    Prism.var_ae1ce70a6b469c3d = utility::getStruct(var_799ddcb6e880925d.target2, "targetname").origin;
  }

  if(var_799ddcb6e880925d.script_noteworthy) {
    Prism.var_9023b89b428ee699 = int(var_799ddcb6e880925d.script_noteworthy);
  }

  if(var_b337561768f5f187) {
    base.interaction = interaction::function_2558ae94964fd952(base, &function_d8ed6b2eabd4a4c1, undefined, undefined, &function_631358516a5bce28);
    base.interaction.parent = base;
    level.var_b23ac8fd1c2b70e6.var_78eb700b3b1389dd[level.var_b23ac8fd1c2b70e6.var_78eb700b3b1389dd.size] = base;
    Prism.HOLDER scriptmodelplayanim("sat_fxanim_zm_prism_open");
  }

  level.var_b23ac8fd1c2b70e6.var_81bf0f82e9711035[level.var_b23ac8fd1c2b70e6.var_81bf0f82e9711035.size] = Prism;
  return Prism;
}

function private function_2ebe3ed6161d628c() {
  level zm_save::function_1f44a48caae2acbf();

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_a01291f4885b13cd")) {
    level function_3daea56851c5d51(1, 1);
  }

  var_128e007e28d8b8a5 = zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_a629154ffa415ea1");

  if(var_128e007e28d8b8a5) {
    switch (var_128e007e28d8b8a5) {
      case 1:
        base = level.var_b23ac8fd1c2b70e6.var_1ca5d39930b4e717[1].base;
        base function_496aae1ac602fdeb();
        break;
      case 2:
        base = level.var_b23ac8fd1c2b70e6.var_1ca5d39930b4e717[2].base;
        base function_496aae1ac602fdeb();
        break;
      case 3:
        base = level.var_b23ac8fd1c2b70e6.var_1ca5d39930b4e717[3].base;
        base function_496aae1ac602fdeb();
        break;
    }
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_ce2ffcbee30d6f60")) {
    var_7717e66319263994 = getEntArray("doorbuy_door_sw_temple_underground_exit", #targetname);

    foreach(door in var_7717e66319263994) {
      door thread doorbuy::doorbuy_used(undefined, undefined, 1);
    }
  }
}

function private function_41510d7f5e96b4ec() {
  var_befce8ecff3940ea = utility::getStruct("n_c_v", "targetname");
  level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24 = spawnscriptable(%"hash_1533a771a453d6bb", var_befce8ecff3940ea.origin, var_befce8ecff3940ea.angles);
  level.var_b23ac8fd1c2b70e6.var_fa1360bbeab603e7 = spawnscriptable(%"hash_29cdbd46e2992da7", var_befce8ecff3940ea.origin, var_befce8ecff3940ea.angles);
  level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.var_12aadf5d8bbfdafd = createnavobstaclebybounds(var_befce8ecff3940ea.origin, (25, 25, 100), var_befce8ecff3940ea.angles);
  var_a0df217c67f2f31e = utility::spawn_model(%"hash_cfb603b4d934b33", var_befce8ecff3940ea.origin, var_befce8ecff3940ea.angles);
  level.var_b23ac8fd1c2b70e6.var_6d57c1009c61870f = var_a0df217c67f2f31e gettagorigin("tag_fruit");
  level.var_b23ac8fd1c2b70e6.var_8d5e42ce247650b1 = var_a0df217c67f2f31e gettagangles("tag_fruit");
  level.var_b23ac8fd1c2b70e6.var_984371cb6e3b8853 = spawnscriptable(%"hash_7e492987e52d3c55", level.var_b23ac8fd1c2b70e6.var_6d57c1009c61870f, level.var_b23ac8fd1c2b70e6.var_8d5e42ce247650b1);
  var_a0df217c67f2f31e delete();
}

function private function_6a333f1c6b2bab2() {
  level zm_save::function_1f44a48caae2acbf();

  if(!zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_4bcd57abae316a12")) {
    level function_918691752e8470dd();
  }
}

function private function_71d4540241921869(var_6fb860f7c9723d4e) {
  level utility::flag_wait("ammo_caches_initialized");
  level utility::flag_wait("zone_setup_finished");
  var_b663fc67159f514d = var_6fb860f7c9723d4e ? "active" : "disable";

  foreach(var_c1431bb87d1ae18f in level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578) {
    ammo_cache = var_c1431bb87d1ae18f.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3;

    if(zone_manager::function_427ae6b3bc10b5ac(ammo_cache.origin, "zone_ne_temple_sideroom")) {
      ammo_cache utility::ent_flag_wait("minimap_floor_setup_complete");
      ammo_cache utility::function_7c10ea82c1e305b8("icon", var_b663fc67159f514d);
    }
  }
}

function private function_e0669bacafa0d1e2() {
  level thread function_71d4540241921869(0);
  level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf = [];
  var_29c017a8d2bb94d4 = utility::getStructArray("vn_r_s", "targetname");

  foreach(var_931d66662968d1a3 in var_29c017a8d2bb94d4) {
    if(int(var_931d66662968d1a3.script_noteworthy) == 4) {
      SCONCE = spawnscriptable(%"hash_4e5646fa83248a1a", var_931d66662968d1a3.origin, var_931d66662968d1a3.angles);
      SCONCE.handle = spawnscriptable(%"hash_bb577fe849ca21a", var_931d66662968d1a3.origin, var_931d66662968d1a3.angles);
      SCONCE.handle setscriptablepartstate("body", "retract");
      SCONCE.n_index = int(var_931d66662968d1a3.script_noteworthy);
      level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f = SCONCE;
      continue;
    }

    SCONCE = spawnscriptable(%"hash_4e5646fa83248a1a", var_931d66662968d1a3.origin, var_931d66662968d1a3.angles);
    level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[int(var_931d66662968d1a3.script_noteworthy)] = SCONCE;
    SCONCE.handle = spawnscriptable(%"hash_bb577fe849ca21a", var_931d66662968d1a3.origin, var_931d66662968d1a3.angles);
    SCONCE.n_index = int(var_931d66662968d1a3.script_noteworthy);
    SCONCE.handle setscriptablepartstate("body", "retract");
  }

  level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6 = [];
  var_c26362df2b588bdb = getEntArray("me_pillar", #targetname);

  foreach(pillar in var_c26362df2b588bdb) {
    if(int(pillar.script_noteworthy) == 5) {
      pillar.n_index = int(pillar.script_noteworthy);
      pillar.original_angles = pillar.angles;
      pillar.var_e7b31a4632ae4788 = spawnscriptable(%"hash_1e4de21471b0e433", pillar.origin + (0, 0, 464), pillar.angles);
      var_92a48741aa2c2efa = pillar.var_e7b31a4632ae4788.origin - pillar.origin;
      var_6c094a3ff81efdba = pillar.var_e7b31a4632ae4788.angles - pillar.angles;
      pillar.var_e7b31a4632ae4788 utility::scriptable_setparententity(pillar, var_92a48741aa2c2efa, var_6c094a3ff81efdba);
      pillar.var_277212551612eb16 = spawnscriptable(%"hash_1e4de21471b0e433", pillar.origin + (0, 0, 12), pillar.angles);
      level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c = pillar;
      level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.var_12aadf5d8bbfdafd = createnavobstaclebybounds(pillar.origin, (40, 40, 120), pillar.angles);
      level.var_b23ac8fd1c2b70e6.var_cf7bec2424e2cfc5 = getEnt("qo_pillar_platform_clip", #targetname);
      level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.var_79e17c7d9b7ed858 = getEntArray("ri_pillar_cylinder", #targetname);
      level.var_b23ac8fd1c2b70e6.var_7b389f31830c6fae = getEnt("sv_pillar_platform", #targetname);
      level.var_b23ac8fd1c2b70e6.var_13e0e7b9a12e6637 = getEnt("script_brushmodel_pillar_clip", #targetname);
      level.var_b23ac8fd1c2b70e6.var_13e0e7b9a12e6637 linkTo(pillar);
      continue;
    }

    pillar.n_index = int(pillar.script_noteworthy);
    pillar.original_angles = pillar.angles;
    pillar.var_e7b31a4632ae4788 = spawnscriptable(%"hash_1e4de21471b0e433", pillar.origin + (0, 0, 128), pillar.angles);
    pillar.var_277212551612eb16 = spawnscriptable(%"hash_1e4de21471b0e433", pillar.origin, pillar.angles);
    level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6[pillar.n_index] = pillar;

    switch (pillar.n_index) {
      case 1:
        pillar.var_da2421e332e781c4 = "south";
        pillar.var_5a1c348306d6ea19 = "south";
        break;
      case 2:
        pillar.var_da2421e332e781c4 = "west";
        pillar.var_5a1c348306d6ea19 = "west";
        break;
      case 3:
        pillar.var_da2421e332e781c4 = "east";
        pillar.var_5a1c348306d6ea19 = "east";
        break;
      case 4:
        pillar.var_da2421e332e781c4 = "north";
        pillar.var_5a1c348306d6ea19 = "north";
        break;
      default:
        break;
    }
  }

  level.var_b23ac8fd1c2b70e6.var_54c01efdbeed8e49 = [];
  var_b807d24463881d7f = utility::getStructArray("w_t_s", "targetname");

  foreach(var_dd72607ca07c871c in var_b807d24463881d7f) {
    SYMBOL = spawnscriptable(%"hash_15c473487130d53e", var_dd72607ca07c871c.origin, var_dd72607ca07c871c.angles, undefined, function_67b78af3c33ac9a8(function_fbdb53076873304e(int(var_dd72607ca07c871c.script_noteworthy))));
    SYMBOL setscriptablepartstate("body", var_dd72607ca07c871c.script_noteworthy);
    SYMBOL.var_9f1e0f1b4a81472a = int(var_dd72607ca07c871c.script_noteworthy) == 4 ? 425 : 225;
    level.var_b23ac8fd1c2b70e6.var_54c01efdbeed8e49[level.var_b23ac8fd1c2b70e6.var_54c01efdbeed8e49.size] = SYMBOL;

    switch (int(var_dd72607ca07c871c.script_noteworthy)) {
      case 1:
        SYMBOL.debug_text = "<dev string:x24>";
        break;
      case 2:
        SYMBOL.debug_text = "<dev string:x33>";
        break;
      case 3:
        SYMBOL.debug_text = "<dev string:x40>";
        break;
      case 4:
        SYMBOL.debug_text = "<dev string:x4d>";
        break;
      default:
        break;
    }

    level thread debug_print_text(SYMBOL.origin + (0, 0, 10), SYMBOL.debug_text);
  }

  level thread function_1fa0eaac09be7b86();

  if(level zm_save::function_1dda3554974a999e()) {
    level thread function_7913b6c6f6b96ab1();
  }
}

function private function_fbdb53076873304e(var_9237be8dce424762) {
  switch (var_9237be8dce424762) {
    case 1:
      return 3.5;
    case 2:
      return 4;
    case 3:
      return 4;
    case 4:
      return 2.8;
    default:
      return 3.5;
  }
}

function private function_1fa0eaac09be7b86() {
  level utility::flag_wait("power_on");
  level function_d1cd9bbbd97e2455();
}

function private function_7913b6c6f6b96ab1() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("w_r_e_hollow");

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_92420839b6d1ee5")) {
    level function_5809d36b4d695bb3(1);
    return;
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_9e7168e698578945")) {
    level function_b575ed6a4a924834(undefined, 1);
  }
}

function private function_3884f55eec09766f() {
  level.var_b23ac8fd1c2b70e6.var_3be0b45c14e1e745 = [];
  var_e02c11d225752ef9 = utility::getStructArray("a_p_c", "targetname");

  foreach(var_9a9b4db57cc54afc in var_e02c11d225752ef9) {
    corpse = spawnscriptable(%"hash_5b9daca962addae6", var_9a9b4db57cc54afc.origin, var_9a9b4db57cc54afc.angles);
    level.var_b23ac8fd1c2b70e6.var_3be0b45c14e1e745[level.var_b23ac8fd1c2b70e6.var_3be0b45c14e1e745.size] = corpse;

    if(var_9a9b4db57cc54afc.script_noteworthy == "corpse_rifle") {
      level.var_b23ac8fd1c2b70e6.var_4525e9fdc86bc875 = corpse;
    }

    corpse setscriptablepartstate("body", var_9a9b4db57cc54afc.script_noteworthy);
  }

  var_ea1a44c41aae3cde = utility::getStruct("wk_part_r", "targetname");
  level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa = function_790454e66cc6d12c(%"hash_54ad35f2b304126c", var_ea1a44c41aae3cde.origin, var_ea1a44c41aae3cde.angles);
  level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa setscriptablepartstate("zmloot_scarab_ry_part_r", "unusable_with_fx");
  level.var_b23ac8fd1c2b70e6.var_da38a0ffb865d46a = createnavobstaclebybounds(level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa.origin, (30, 30, 75), level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa.angles);
  var_64f8410c1e2fd3a9 = utility::getStruct("kr_a_p_f_b", "targetname");
  level.var_b23ac8fd1c2b70e6.floor_board = spawnscriptable(%"hash_3ddda2b979eeff2e", var_64f8410c1e2fd3a9.origin, var_64f8410c1e2fd3a9.angles);
  level.var_b23ac8fd1c2b70e6.var_77500ecd839e52e4 = getEnt("jm_a_p_f_trig", #targetname);
  var_209ecd99712981bc = utility::getStruct("ty_part_b", "targetname");
  level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec = function_790454e66cc6d12c(%"hash_6842c9ae8635ff95", var_209ecd99712981bc.origin, var_209ecd99712981bc.angles);
  level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec setscriptablepartstate("zmloot_scarab_bx_part_b", "unusable_with_fx");
  level.var_b23ac8fd1c2b70e6.var_e8f614f7c916c2d0 = createnavobstaclebybounds(level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec.origin + (0, 25, 0), (30, 35, 75), level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec.angles);
  var_d414a19647759d21 = utility::getStruct("az_part_s", "targetname");
  level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef = function_790454e66cc6d12c(%"hash_2c474f8228e87f25", var_d414a19647759d21.origin, var_d414a19647759d21.angles);
  level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef setscriptablepartstate("zmloot_scarab_st_part_s", "unusable_with_fx");
  level.var_b23ac8fd1c2b70e6.var_e4ce6880b057e26f = createnavobstaclebybounds(level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef.origin, (45, 45, 75), level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef.angles);
}

function private function_996ef86e58d4c416() {
  var_c62661ddd89d3f7e = utility::getStruct("bx_d_a", "targetname");
  level.var_b23ac8fd1c2b70e6.Anvil = spawnscriptable(%"hash_7337169b493df71f", var_c62661ddd89d3f7e.origin, var_c62661ddd89d3f7e.angles);
  level.var_b23ac8fd1c2b70e6.Anvil.var_12aadf5d8bbfdafd = createnavobstaclebybounds(level.var_b23ac8fd1c2b70e6.Anvil.origin, (20, 35, 75), level.var_b23ac8fd1c2b70e6.Anvil.angles);
  level.var_b23ac8fd1c2b70e6.Anvil.interaction = interaction::function_2558ae94964fd952(level.var_b23ac8fd1c2b70e6.Anvil, &function_f95bf06f1fd45e89, undefined, undefined, &function_70f894f14fecf53c);
  level.var_b23ac8fd1c2b70e6.var_9bcd82f47753e4c5 = [];
  activateworldevent("we_lgt_ww_d_a");
}

function private function_bbb2e33ada22dda0(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("w_s_1_c_quarry");
}

function private function_540b700231a8d9bf(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !level.var_b23ac8fd1c2b70e6.var_3d3007c934f2a34) {
    level function_e825fa636fbea5c3(b_skipped);
  }
}

function private function_bbb2e63ada22e439(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("w_s_2_c_harbor");
}

function private function_540b710231a8dbf2(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !level.var_b23ac8fd1c2b70e6.var_3d3007c934f2a34) {
    level function_bd259c94667fcfa6();
  }
}

function private function_bbb2e53ada22e206(b_skipped, var_97787b06ac7d7c0f) {
  if(level zm_quest::function_b0a5181ebe7bb905() && !level.var_b23ac8fd1c2b70e6.var_3d3007c934f2a34) {
    level callback::add("usurped_power_deploying", &function_7f0a3e0bdc5ff576);
    level callback::add("usurped_power_removed", &function_3da47cc8a6f377a0);
    level callback::add("power_surge_happened", &function_313b94b67cf87ea9);
    level callback::add("usurped_power_land", &function_b80bbbe5b9fffb14);
    level callback::add(#"hash_cafd4d00f2edf8b6", &function_54826b2c015d5766);
    level callback::add(#"hash_6d92532e6d7f196d", &function_8de1852634135677);
    level callback::add(#"hash_f6fe6e9f66f0e5f4", &function_4e05cbe30aa6bd7e);
    level callback::add(#"hash_94cf26f78221f00c", &function_f9648ac90c0e5c6e);
    level callback::add(#"hash_5c9ab8f9aa9fa81b", &function_86270d53ee610cf8);
  }

  level utility::flag_wait("southwest_nyxara_sideroom_door_opened");
}

function private function_540b720231a8de25(b_skipped, var_97787b06ac7d7c0f) {
  if(level zm_quest::function_b0a5181ebe7bb905()) {
    if(level callback::exists("usurped_power_deploying", &function_7f0a3e0bdc5ff576)) {
      level callback::remove("usurped_power_deploying", &function_7f0a3e0bdc5ff576);
    }

    if(level callback::exists("usurped_power_removed", &function_3da47cc8a6f377a0)) {
      level callback::remove("usurped_power_removed", &function_3da47cc8a6f377a0);
    }

    if(level callback::exists("power_surge_happened", &function_313b94b67cf87ea9)) {
      level callback::remove("power_surge_happened", &function_313b94b67cf87ea9);
    }

    if(level callback::exists("usurped_power_land", &function_b80bbbe5b9fffb14)) {
      level callback::remove("usurped_power_land", &function_b80bbbe5b9fffb14);
    }

    if(level callback::exists(#"hash_cafd4d00f2edf8b6", &function_54826b2c015d5766)) {
      level callback::remove(#"hash_cafd4d00f2edf8b6", &function_54826b2c015d5766);
    }

    if(level callback::exists(#"hash_6d92532e6d7f196d", &function_8de1852634135677)) {
      level callback::remove(#"hash_6d92532e6d7f196d", &function_8de1852634135677);
    }

    if(level callback::exists(#"hash_f6fe6e9f66f0e5f4", &function_4e05cbe30aa6bd7e)) {
      level callback::remove(#"hash_f6fe6e9f66f0e5f4", &function_4e05cbe30aa6bd7e);
    }

    if(level callback::exists(#"hash_94cf26f78221f00c", &function_f9648ac90c0e5c6e)) {
      level callback::remove(#"hash_94cf26f78221f00c", &function_f9648ac90c0e5c6e);
    }

    if(level callback::exists(#"hash_5c9ab8f9aa9fa81b", &function_86270d53ee610cf8)) {
      level callback::remove(#"hash_5c9ab8f9aa9fa81b", &function_86270d53ee610cf8);
    }
  }

  if(b_skipped && !level.var_b23ac8fd1c2b70e6.var_3d3007c934f2a34) {
    level function_3daea56851c5d51(b_skipped, var_97787b06ac7d7c0f);
  }
}

function private function_bbb2e83ada22e89f(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("doorbuy_door_19_opened");
}

function private function_540b6b0231a8cec0(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !level.var_b23ac8fd1c2b70e6.var_3d3007c934f2a34) {
    level function_927310642be72efd(b_skipped);

    if(level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a) {
      level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a freescriptable();
    }
  }
}

function private function_a6d5a3acd93970bb(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("WW_STEP_6_COMPLETE");
}

function private function_6d50cebffd0fba32(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !level.var_b23ac8fd1c2b70e6.var_3d3007c934f2a34) {
    level function_5809d36b4d695bb3(b_skipped);
  }
}

function private function_bbb2e73ada22e66c(b_skipped, var_97787b06ac7d7c0f) {
  if(level zm_quest::function_b0a5181ebe7bb905() && !level.var_b23ac8fd1c2b70e6.var_3d3007c934f2a34) {
    level callback::add(#"hash_cafd4d00f2edf8b6", &function_54826b2c015d5766);
    level callback::add(#"hash_6d92532e6d7f196d", &function_8de1852634135677);
    level callback::add(#"hash_f6fe6e9f66f0e5f4", &function_4e05cbe30aa6bd7e);
  }
}

function private function_540b6c0231a8d0f3(b_skipped, var_97787b06ac7d7c0f) {
  if(level zm_quest::function_b0a5181ebe7bb905()) {
    if(level callback::exists("usurped_power_deploying", &function_7f0a3e0bdc5ff576)) {
      level callback::remove("usurped_power_deploying", &function_7f0a3e0bdc5ff576);
    }

    if(level callback::exists("usurped_power_removed", &function_3da47cc8a6f377a0)) {
      level callback::remove("usurped_power_removed", &function_3da47cc8a6f377a0);
    }

    if(level callback::exists("power_surge_happened", &function_313b94b67cf87ea9)) {
      level callback::remove("power_surge_happened", &function_313b94b67cf87ea9);
    }

    if(level callback::exists(#"hash_94cf26f78221f00c", &function_f9648ac90c0e5c6e)) {
      level callback::remove(#"hash_94cf26f78221f00c", &function_f9648ac90c0e5c6e);
    }

    if(level callback::exists(#"hash_5c9ab8f9aa9fa81b", &function_86270d53ee610cf8)) {
      level callback::remove(#"hash_5c9ab8f9aa9fa81b", &function_86270d53ee610cf8);
    }

    if(level callback::exists(#"hash_cafd4d00f2edf8b6", &function_54826b2c015d5766)) {
      level callback::remove(#"hash_cafd4d00f2edf8b6", &function_54826b2c015d5766);
    }

    if(level callback::exists(#"hash_6d92532e6d7f196d", &function_8de1852634135677)) {
      level callback::remove(#"hash_6d92532e6d7f196d", &function_8de1852634135677);
    }

    if(level callback::exists(#"hash_f6fe6e9f66f0e5f4", &function_4e05cbe30aa6bd7e)) {
      level callback::remove(#"hash_f6fe6e9f66f0e5f4", &function_4e05cbe30aa6bd7e);
    }

    if(level callback::exists("usurped_power_land", &function_b80bbbe5b9fffb14)) {
      level callback::remove("usurped_power_land", &function_b80bbbe5b9fffb14);
    }
  }
}

function private function_87a59f9ae151af34(b_skipped, var_97787b06ac7d7c0f) {
  if(level zm_quest::function_b0a5181ebe7bb905() && !level.var_b23ac8fd1c2b70e6.var_3d3007c934f2a34) {
    level callback::add(#"hash_94cf26f78221f00c", &function_f9648ac90c0e5c6e);
    level callback::add(#"hash_5c9ab8f9aa9fa81b", &function_86270d53ee610cf8);
  }

  level utility::flag_wait("w_p_d_a_orchid");
}

function private function_24646aabe49ddfd1(b_skipped, var_97787b06ac7d7c0f) {}

function private function_87a5a29ae151b5cd(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("w_s_9_c_spruce");
}

function private function_246467abe49dd938(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level function_fbed4d5a0a9b7cfe(b_skipped, var_97787b06ac7d7c0f);
  }
}

function private function_f4d4eb4e212a6fb(b_skipped, var_97787b06ac7d7c0f) {
  if(!var_97787b06ac7d7c0f && zm_save::function_1dda3554974a999e()) {
    var_3c35d5bd581440d9 = level zm_quest::function_b0a5181ebe7bb905() ? 7 : 8;
    var_9356fe7339093a8d = zm_utility::get_round_number();

    if(var_9356fe7339093a8d >= var_3c35d5bd581440d9) {
      level thread function_6a333f1c6b2bab2();
    }
  }

  level utility::flag_wait("w_f_s_f_t_zephyr");
}

function private function_e69d4cd33de6ff30(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !var_97787b06ac7d7c0f) {
    level function_918691752e8470dd();
  }

  if(var_97787b06ac7d7c0f) {
    level thread function_6a333f1c6b2bab2();
  }
}

function private function_bbb2ea3ada22ed05(b_skipped, var_97787b06ac7d7c0f) {}

function private function_540b6d0231a8d326(b_skipped, var_97787b06ac7d7c0f) {
  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level thread zm_quest::function_ad7936cf139a7fd7(10);

  foreach(player in level.players) {
    player zm_quest::function_fb3af5600f6a9441(0, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f8bc493a69be44cb");
    player zm_quest::function_fba942a1cfd85f5d(0, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f8bc493a69be44cb");
  }
}

function private function_cdcabca54057c398(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("w_s_10_p_1_c_comet");
}

function private function_91218db8dcfb3953(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level function_d331253ff802b0eb(undefined, b_skipped);
  }
}

function private function_b462a3ce6472f572(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("w_s_10_p_2_c_marble");
}

function private function_d920e5eb1bb28351(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level function_c4220f02160f9859(undefined, b_skipped);
  }
}

function private function_54a2292b4c4c49df(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("w_s_10_p_3_c_cinder");
}

function private function_d7410a937702b5be(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level function_64e56807b3040e46(undefined, b_skipped);

    if(level.var_b23ac8fd1c2b70e6.var_77500ecd839e52e4) {
      level.var_b23ac8fd1c2b70e6.var_77500ecd839e52e4 delete();
    }
  }
}

function private function_bbb2e93ada22ead2(b_skipped, var_97787b06ac7d7c0f) {
  level.var_b23ac8fd1c2b70e6.Anvil setscriptablepartstate("usable", "on");

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    if(!level callback::exists("zone_changed", &function_8367e8eaabd0aa6d)) {
      level callback::add("zone_changed", &function_8367e8eaabd0aa6d);
    }
  }

  level utility::flag_wait("w_s_11_c_aurora");
}

function private function_540b6e0231a8d559(b_skipped, var_97787b06ac7d7c0f) {
  level.var_b23ac8fd1c2b70e6.Anvil setscriptablepartstate("usable", "off");

  if(level callback::exists("zone_changed", &function_8367e8eaabd0aa6d)) {
    level callback::remove("zone_changed", &function_8367e8eaabd0aa6d);
  }

  if(b_skipped) {
    level function_d318c1b7df5c49b5();
    level function_65db3e962e1a65b1();
  }
}

function private function_bbb2ec3ada22f16b(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("w_s_12_c_rivet");
}

function private function_540b770231a8e924(b_skipped, var_97787b06ac7d7c0f) {
  level callback::add(#"player_disconnect", &function_8e9c97cfcd10ea15);
  level callback::add(#"player_death", &function_8e9c97cfcd10ea15);
  level callback::add(#"player_item_drop", &function_56178e12960b566c);
  level magicbox::function_2e49cd8681e36211(0);

  if(b_skipped) {
    level function_b58aeb51fa24dc15(undefined, b_skipped);
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level thread zm_quest::function_ad7936cf139a7fd7(12);

    if(level callback::exists(#"hash_78694f61c22b5057", &function_24dddce9e88daecd)) {
      level callback::remove(#"hash_78694f61c22b5057", &function_24dddce9e88daecd);
    }

    if(level callback::exists(#"hash_9595b4413b1af76a", &function_1b7607d1b0d72e20)) {
      level callback::remove(#"hash_9595b4413b1af76a", &function_1b7607d1b0d72e20);
    }

    if(level callback::exists("on_round_end", &function_ca976a8ff3827f9)) {
      level callback::remove("on_round_end", &function_ca976a8ff3827f9);
    }

    if(level callback::exists(#"player_connect", &function_c759ffc24bf0e3f5)) {
      level callback::remove(#"player_connect", &function_c759ffc24bf0e3f5);
    }

    if(level callback::exists(#"player_spawned", &function_f2fb98e01bba2de7)) {
      level callback::remove(#"player_spawned", &function_f2fb98e01bba2de7);
    }

    level zm_quest::function_fba942a1cfd85f5d(1, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"wwq_complete");
    level zm_quest::function_fb3af5600f6a9441(4, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"wwq_complete");
    level utility::delaythread(0.05, &function_c01363ed17a6efa2);
  }

  if(var_97787b06ac7d7c0f) {
    level thread function_5bd0613e78e85d04();
  }
}

function private function_5bd0613e78e85d04() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");

  if(!function_a111c6fcbfd3a928() && !level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08) {
    while(isDefined(level.var_fede8490da1c3ed3.GAUNTLET)) {
      waitframe();
    }

    level function_65db3e962e1a65b1();
  }
}

function function_c01363ed17a6efa2() {
  level zm_quest::function_b5d75b34f712db9a();
  level function_b066116afb073734();
}

function private function_790454e66cc6d12c(item_bundle, origin, angles, var_7bc5c94777b35f7e = 0, var_41bffba24e9a7cb9) {
  itembundle = getscriptbundle(item_bundle);
  spawnoptions = common_item::function_bc5ff2958b71a708(origin, angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;

  if(var_7bc5c94777b35f7e) {
    return item_weapon::function_b960bc85ea91de14(itembundle, spawnoptions);
  }

  if(var_41bffba24e9a7cb9) {
    spawnoptions.payload = [#"scale", var_41bffba24e9a7cb9];
  }

  return common_item::function_61c2c0251e742ffd(itembundle, 1, spawnoptions);
}

function private function_f710905c8115ad02(params) {
  itembundle = params.bundle;

  if(!itembundle.ref) {
    return;
  }

  switch (itembundle.ref) {
    case #"hash_5e08039f9e8c7acd":
      level function_bd259c94667fcfa6(self);
      break;
    case #"hash_e6440615a7d978a7":
      level function_5763786d82e3c364(self);
      break;
    case #"hash_716f4401e49f4be8":
      level function_c4220f02160f9859(self);
      break;
    case #"hash_9e43a54d417a2fc1":
      level function_d331253ff802b0eb(self);
      break;
    case #"hash_a54b27fcc6ea8e88":
      level function_64e56807b3040e46(self);
      break;
    default:
      break;
  }
}

function private function_e7058ea1476170a(params) {
  itembundle = params.itembundle;

  switch (itembundle.ref) {
    case #"hash_dafdccd14b0fc0d":
      level function_b58aeb51fa24dc15(self, undefined, params);
      utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_scarab_artifact_6");
      break;
    default:
      break;
  }
}

function private function_54d1adbb85f0d5ca(zombie_type, spawner, round_number, var_29a775fd82798509) {
  zombie = agent_manager::spawn_agent(zombie_type, spawner.origin, spawner.angles, "team_two_hundred");

  if(isDefined(zombie)) {
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    zombie namespace_659599414270bd0a::function_80623a2279a4d888();
    zombie val::set(#"hash_76889bf443d125bb", "ignore_cleanup", 1);
    zombie.ignore_enemy_count = 1;
    zombie.no_powerups = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie.var_4ba4d2d97fbec4d4 = 1;

    if(round_number) {
      zombie zombie_utils::function_b9f07a39b299f9d6(round_number);
    }

    zombie.kiastring = #"zombie_kia_mission_kill";
    zombie thread agent_spawner::function_ce10e453e7f7bb8e(spawner);
    var_29a775fd82798509[var_29a775fd82798509.size] = zombie;
    return zombie;
  }
}

function private function_a48053dd962a908e(var_26e7d4a1eb7193b1 = 1) {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.aicategory == "hvt" || self.aicategory == "boss") {
    return;
  }

  if(!zm_utility::function_b93288512cab9b8c(self)) {
    return;
  }

  if(val::get("damageshield")) {
    return;
  }

  if(!self.var_4ba4d2d97fbec4d4 && self.aicategory != "normal") {
    zm_cleanup_manager::function_44f5bec4abb163f1(undefined, 1);
    return;
  }

  if(var_26e7d4a1eb7193b1) {
    zombie_stun::stun_ai(100);
    wait randomfloatrange(0.25, 0.5);
  }

  if(isalive(self)) {
    if(!self.var_4ba4d2d97fbec4d4 && self.aicategory == "normal") {
      zm_cleanup_manager::function_dd62e2042418b7e5();
    }

    self.nuked = 1;
    self.full_gib = 1;
    self.forceannihilate = 1;
    self.no_powerups = 1;
    self.var_a13bed1ac47e1b2c = 1;
    self.var_66504c8a8a5ed6dd = 1;
    self kill();
  }
}

function private function_f0c96d513f9cdc67(a_zombies) {
  a_zombies = utility::function_8391781ea0784541(a_zombies);

  foreach(zombie in a_zombies) {
    if(isalive(zombie)) {
      zombie thread function_a48053dd962a908e();
      waitframe();
    }
  }
}

function private function_3b22980b58479a55(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "hash_7913bfcaf7cfe5e6" || level utility::flag("w_s_1_c_quarry")) {
    return;
  }

  if(isPlayer(eattacker) && (smeansofdeath == "MOD_EXPLOSIVE" || smeansofdeath == "MOD_GRENADE" || smeansofdeath == "MOD_GRENADE_SPLASH" || smeansofdeath == "MOD_PROJECTILE_SPLASH")) {
    if(objweapon && objweapon.basename != "sat_molotov_zm") {
      eattacker damagefeedback::updatehitmarker("standard", undefined, undefined, 0, undefined);
      waitframe();
      level function_e825fa636fbea5c3();
    }
  }
}

function private function_e825fa636fbea5c3(b_skipped = 0) {
  if(level utility::flag("w_s_1_c_quarry")) {
    return;
  }

  level scriptable::function_dc174fecebb79952(&function_3b22980b58479a55);
  level utility::flag_set("w_s_1_c_quarry");
  level utility::flag_set("w_o_c_i_w_monsoon");
  level utility::delaythread(0.5, &function_51f12524c830dd09);

  if(b_skipped) {
    level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf freescriptable();
  } else if(level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf) {
    level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf setscriptablepartstate("body", "broken");
    level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf utility::delaycall(1, &freescriptable);
  }

  var_799ddcb6e880925d = utility::getStruct("gb_l_p_item", "targetname");
  level.var_b23ac8fd1c2b70e6.var_d5b8135b0cc12b16 = function_790454e66cc6d12c(%"hash_46010eefffe85ca6", var_799ddcb6e880925d.origin, var_799ddcb6e880925d.angles, undefined, 1.25);
}

function private function_bd259c94667fcfa6(player) {
  if(level utility::flag("w_s_2_c_harbor")) {
    return;
  }

  if(level.var_b23ac8fd1c2b70e6.var_d5b8135b0cc12b16) {
    playsoundatpos(level.var_b23ac8fd1c2b70e6.var_d5b8135b0cc12b16.origin + (0, 0, 10), #"evt_zm_scarab_wwq_crystal_pickup");
  }

  level zm_quest::function_b57dfe9625966b0b(#"hash_eddef57694149fc8", 0, #"prism", 1);

  if(player) {
    level zm_quest::function_55fa563df88a2834(#"hash_eddef57694149fc8", #"prism", 1, player);
  }

  if(level.var_b23ac8fd1c2b70e6.var_d5b8135b0cc12b16) {
    common_item::function_869d7676e359a627(level.var_b23ac8fd1c2b70e6.var_d5b8135b0cc12b16);
  }

  level utility::flag_set("w_s_2_c_harbor");

  foreach(base in level.var_b23ac8fd1c2b70e6.var_78eb700b3b1389dd) {
    base setscriptablepartstate("usable", "on");
  }

  level utility::delaythread(0.5, &function_51f12524c830dd09);
}

function private function_d8ed6b2eabd4a4c1(player) {
  if(player && player.interactions_disabled) {
    return;
  }

  base = self.parent;

  if(level zm_quest::function_b0a5181ebe7bb905() && !base.Prism.var_8098fcc8bbc03090) {
    return;
  }

  base setscriptablepartstate("usable", "off");

  if(base utility::ent_flag("p_p_ion")) {
    base function_4af641195571294f();
  } else {
    if(level utility::flag("p_i_p_lumen") || !level utility::flag("w_s_2_c_harbor")) {
      base utility::delaycall(1, &setscriptablepartstate, "usable", "on");
      return;
    }

    base function_496aae1ac602fdeb();

    if(player) {
      player utility::delaythread(1.5, &function_c99b85fe440b3386, "wwq_vo_prism_slot_first_time", "scarab_scw1_prism_slot_first_time");
    }
  }

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    base utility::delaycall(1, &setscriptablepartstate, "usable", "on");
  }
}

function private function_631358516a5bce28(interact, player) {
  if(player && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level zm_quest::function_b0a5181ebe7bb905() && level utility::flag("w_s_2_c_harbor") && interact.parent.var_8098fcc8bbc03090 && !interact.parent utility::ent_flag("p_p_ion")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_SCARAB_POST/WWQ_PLACE_CRYSTAL_HINT", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_496aae1ac602fdeb() {
  base = self;
  zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_a629154ffa415ea1", base.Prism.var_6db487922ef2b46b);
  base.Prism setscriptablepartstate("body", "show_no_light");
  base utility::ent_flag_set("p_p_ion");
  level utility::flag_set("p_i_p_lumen");
  base.Prism.HOLDER scriptmodelplayanim("sat_fxanim_zm_prism_close");
  level thread function_51f12524c830dd09();

  if(base.Prism utility::ent_flag("w_l_b_o_p_cascade")) {
    base.Prism utility::delaythread(0.5, &function_3812fd5cf38a008e);
  }

  playsoundatpos(base.origin, "evt_zm_scarab_wwq_crystal_insert");
  level zm_quest::function_b57dfe9625966b0b(#"hash_eddef57694149fc8", 0, #"prism", 0, 0);
}

function private function_4af641195571294f() {
  base = self;
  zm_quest::function_6265be8d0549e1b1(#"hash_76889bf443d125bb", #"hash_a629154ffa415ea1");
  base.Prism setscriptablepartstate("body", "hide");
  base utility::ent_flag_clear("p_p_ion");
  base.Prism.HOLDER scriptmodelplayanim("sat_fxanim_zm_prism_open");
  level utility::flag_clear("p_i_p_lumen");
  level thread function_51f12524c830dd09();
  playsoundatpos(base.Prism.origin, "evt_zm_scarab_wwq_crystal_pickup");
  level zm_quest::function_b57dfe9625966b0b(#"hash_eddef57694149fc8", 0, #"prism", 1, 1);

  if(base.Prism utility::ent_flag("w_l_b_o_p_cascade")) {
    if(base.Prism.var_8098fcc8bbc03090) {
      foreach(var_bcb7548bc9ce1e06 in level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece) {
        if(var_bcb7548bc9ce1e06.n_index > base.Prism.n_index && var_bcb7548bc9ce1e06 utility::ent_flag("w_l_b_o_p_cascade")) {
          var_bcb7548bc9ce1e06 utility::ent_flag_clear("w_l_b_o_p_cascade");
        }
      }
    }

    base.Prism utility::delaythread(0.5, &function_3812fd5cf38a008e);
  }
}

function private function_173ee6a5e79f6d13(params) {
  if(params.stuckto.targetname && params.stuckto.targetname == "se_temple_1_eye") {
    if(!params.equipinfo.var_997d4b6005a845d1) {
      return;
    }

    level thread function_51f12524c830dd09();

    if(level utility::flag("w_e_b_a_reef")) {
      return;
    }

    params.equipinfo.var_8734182cd0379cd7 = 1;

    if(isPlayer(params.player)) {
      params.player damagefeedback::updatehitmarker("standard", undefined, undefined, 0, undefined);
    }

    level function_fab1326dee9905e(params.player);
    level utility::delaythread(0.05, &function_24b3d440708b288, params);
  }
}

function private function_24b3d440708b288(params) {
  if(params.equipinfo) {
    params.equipinfo.var_8734182cd0379cd7 = 0;
  }
}

function private function_fab1326dee9905e(var_2ba7107091826d5e) {
  if(level utility::flag("w_e_b_a_reef")) {
    return;
  }

  level utility::flag_set("w_e_b_a_reef");
  level utility::flag_set("w_o_n_e_drift");
  level thread function_51f12524c830dd09();
  level.var_b23ac8fd1c2b70e6.var_68d407f27468455a = spawnscriptable(%"hash_3d11c615060ac436", level.var_b23ac8fd1c2b70e6.var_52b66e82f17fb84b.origin, level.var_b23ac8fd1c2b70e6.var_52b66e82f17fb84b.angles);
  level.var_b23ac8fd1c2b70e6.var_68d407f27468455a setscriptablepartstate("fx", "eye_on");

  if(!level utility::flag("w_e_b_a_reef_music")) {
    level utility::flag_set("w_e_b_a_reef_music");
    level namespace_3a4065374e79757b::function_446e6e39d7feeb7c(["zone_sw_temple_entrance", "zone_sw_temple_mainhall", "zone_sw_temple_sideroom_landing", "zone_sw_temple_finalroom", "zone_sw_temple_sideroom_upper", "zone_sw_temple_sideroom", "zone_sw_temple_secret_space"], #"hash_3f50ff7a19982b42");
  }

  a_players = getplayersinradius(level.var_b23ac8fd1c2b70e6.var_52b66e82f17fb84b.origin, 2000);

  foreach(player in a_players) {
    player playRumbleOnEntity("damage_heavy");
    player earthquakeforplayer(0.3, 1, level.var_b23ac8fd1c2b70e6.var_52b66e82f17fb84b.origin, 2000);
  }

  if(var_2ba7107091826d5e) {
    var_2ba7107091826d5e utility::delaythread(1, &function_c99b85fe440b3386, "wwq_vo_energy_pulse_reveal", "scarab_scw1_energy_pulse_reveal", #"bc_flavor_player_positive");
  }

  level utility::delaythread(1, &function_a1b59bbc3cf0d64c);
  level thread function_1bb6f1044c217be8();
}

function private function_1bb6f1044c217be8() {
  level endon(#"w_s_5_c_ember");

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  for(time_elapsed = 0; true; time_elapsed++) {
    if(time_elapsed >= 120) {
      playworldsound(level.var_b23ac8fd1c2b70e6.var_52b66e82f17fb84b.origin, #"hash_6faa2c529171b340");
      level function_d466074beef00a26();
      return;
    } else if(time_elapsed > 105) {
      playworldsound(level.var_b23ac8fd1c2b70e6.var_52b66e82f17fb84b.origin, #"hash_1b4b825dc389bf75");
    }

    wait 1;

    iprintlnbold("<dev string:x59>" + 120 - time_elapsed);
  }
}

function private function_d466074beef00a26() {
  level utility::flag_clear("w_e_b_a_reef");
  level notify(#"hash_1b7bb5fb86e09819");

  foreach(var_9048286722687b9f in level.var_b23ac8fd1c2b70e6.var_46fd404b0867d867) {
    function_db4bc0dcd3aba60c(var_9048286722687b9f);
  }

  foreach(Prism in level.var_b23ac8fd1c2b70e6.var_81bf0f82e9711035) {
    Prism utility::ent_flag_clear("w_l_b_o_p_cascade");
  }

  level.var_b23ac8fd1c2b70e6.var_68d407f27468455a setscriptablepartstate("fx", "eye_off");
  level.var_b23ac8fd1c2b70e6.var_68d407f27468455a utility::delaycall(1, &freescriptable);
  level thread function_51f12524c830dd09();
}

function private function_a1b59bbc3cf0d64c() {
  if(level utility::flag("w_s_5_c_ember")) {
    return;
  }

  var_cabb499065275012 = level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece[0];
  var_cabb499065275012 utility::ent_flag_set("w_l_b_o_p_cascade");
  var_cabb499065275012.var_228d7df181f58de4 = utility::spawn_model("tag_origin", level.var_b23ac8fd1c2b70e6.var_cbf76ab35c7fe9cc.origin);
  level thread function_369d97dad514545a();
  var_cabb499065275012 thread function_3812fd5cf38a008e();
}

function private function_3812fd5cf38a008e() {
  level endon(#"game_ended");
  level endon(#"w_s_5_c_ember");

  if(level utility::flag("w_s_5_c_ember")) {
    return;
  }

  if(!utility::ent_flag("w_l_b_o_p_cascade")) {
    return;
  }

  if(self.var_c2df640d7f1fb7d2) {
    function_ceb8ffea339aec07();
    level thread function_51f12524c830dd09();
    return;
  }

  if(self.n_index >= level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece.size - 1) {
    var_b90e0997d7a98bab = 1;
    var_5b05142da4e3befc = vectorNormalize(level.var_b23ac8fd1c2b70e6.var_cb14f2d5f5de60dc.origin - self.var_b0c37265004d7765);
  } else {
    var_e5c1a6ec276b15c5 = level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece[self.n_index + 1];
    var_5b05142da4e3befc = vectorNormalize(var_e5c1a6ec276b15c5.var_b0c37265004d7765 - self.var_b0c37265004d7765);
  }

  var_1607b99e6557e03 = self.var_15f69f103ace73b8 - level.var_b23ac8fd1c2b70e6.var_493139418f5e8ea3[self.n_index];

  if(self.var_1295db083488b625) {
    self.var_1295db083488b625 utility::ent_flag_clear("w_l_b_o_p_cascade");
    self.var_1295db083488b625 = undefined;
  }

  if(var_1607b99e6557e03 != 0) {
    if(self.n_index == 3 && self.var_15f69f103ace73b8 == -1 && self.var_ae1ce70a6b469c3d) {
      goal_origin = self.var_ae1ce70a6b469c3d;
    } else {
      v_angles = vectortoangles(var_5b05142da4e3befc);
      angle_offset = self.var_9023b89b428ee699;

      if(!isDefined(angle_offset)) {
        angle_offset = 10;
      }

      var_2b9c45b77c958450 = var_1607b99e6557e03 * angle_offset;
      v_angles = (v_angles[0], v_angles[1] - var_2b9c45b77c958450, v_angles[2]);
      v_dir = anglesToForward(v_angles);
      goal_origin = self.var_b0c37265004d7765 + v_dir * 1500;
      contentoverride = trace::create_contents(0, 1, 0, 1, 1, 0, 1, 1, 0, 0);
      trace = trace::ray_trace(self.var_b0c37265004d7765 + var_5b05142da4e3befc * 50, goal_origin, undefined, contentoverride, 0, 0, 1);

      if(trace["position"]) {
        goal_origin = trace["position"];
      }
    }

    throttle::throttle_wait_in_queue(level.var_b23ac8fd1c2b70e6.var_c868582099fef2aa, level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece[0].var_228d7df181f58de4);

    foreach(var_bc1425d242ce85cb in level.var_b23ac8fd1c2b70e6.var_1ca5d39930b4e717) {
      if(var_bc1425d242ce85cb.var_8098fcc8bbc03090) {
        continue;
      }

      if(distancesquared(var_bc1425d242ce85cb.var_b0c37265004d7765, goal_origin) <= squared(128)) {
        self.var_1295db083488b625 = var_bc1425d242ce85cb;
        var_bc1425d242ce85cb utility::ent_flag_set("w_l_b_o_p_cascade");

        if(var_bc1425d242ce85cb getscriptablepartstate("body") != "hide") {
          var_bc1425d242ce85cb utility::delaythread(0.5, &function_3812fd5cf38a008e);
        }

        goal_origin = var_bc1425d242ce85cb.var_b0c37265004d7765;
      }
    }

    foreach(Prism in level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece) {
      if(Prism.n_index > self.n_index && Prism utility::ent_flag("w_l_b_o_p_cascade")) {
        Prism utility::ent_flag_clear("w_l_b_o_p_cascade");
      }
    }
  } else if(var_b90e0997d7a98bab) {
    goal_origin = level.var_b23ac8fd1c2b70e6.var_cb14f2d5f5de60dc.origin;
  } else if(var_e5c1a6ec276b15c5.var_8098fcc8bbc03090) {
    var_e5c1a6ec276b15c5 utility::ent_flag_set("w_l_b_o_p_cascade");

    if(var_e5c1a6ec276b15c5.base utility::ent_flag("p_p_ion")) {
      var_e5c1a6ec276b15c5 utility::delaythread(0.5, &function_3812fd5cf38a008e);
      goal_origin = var_e5c1a6ec276b15c5.var_b0c37265004d7765;
    }
  } else if(!self.var_8098fcc8bbc03090 || self.var_8098fcc8bbc03090 && self.base utility::ent_flag("p_p_ion")) {
    var_e5c1a6ec276b15c5 utility::ent_flag_set("w_l_b_o_p_cascade");
    var_e5c1a6ec276b15c5 utility::delaythread(0.5, &function_3812fd5cf38a008e);
    goal_origin = var_e5c1a6ec276b15c5.var_b0c37265004d7765;
  }

  self.var_711df2db14265b = goal_origin;
  level thread function_51f12524c830dd09();
}

function private function_ceb8ffea339aec07() {
  if(!self.base utility::ent_flag("p_p_ion")) {
    self.var_711df2db14265b = self.var_b0c37265004d7765;
    return;
  }

  var_1607b99e6557e03 = self.var_15f69f103ace73b8 - 0;
  var_358a306b533efabd = self.var_358a306b533efabd;
  var_5b05142da4e3befc = vectorNormalize(var_358a306b533efabd.origin - self.var_b0c37265004d7765);
  v_angles = vectortoangles(var_5b05142da4e3befc);
  angle_offset = self.var_9023b89b428ee699;

  if(!isDefined(angle_offset)) {
    angle_offset = 10;
  }

  var_2b9c45b77c958450 = var_1607b99e6557e03 * angle_offset;
  v_angles = (v_angles[0], v_angles[1] - var_2b9c45b77c958450, v_angles[2]);
  v_dir = anglesToForward(v_angles);
  goal_origin = self.var_b0c37265004d7765 + v_dir * 1500;
  contentoverride = trace::create_contents(0, 1, 0, 1, 1, 0, 1, 1, 0, 0);
  trace = trace::ray_trace(self.var_b0c37265004d7765 + var_5b05142da4e3befc * 50, goal_origin, undefined, contentoverride, 0, 0, 1);

  if(trace["position"]) {
    goal_origin = trace["position"];
  }

  throttle::throttle_wait_in_queue(level.var_b23ac8fd1c2b70e6.var_c868582099fef2aa, level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece[0].var_228d7df181f58de4);
  self.var_711df2db14265b = goal_origin;
}

function private function_369d97dad514545a() {
  level endon(#"w_s_5_c_ember");
  level endon(#"hash_1b7bb5fb86e09819");
  level.var_b23ac8fd1c2b70e6.var_46fd404b0867d867 = [];

  while(true) {
    level thread function_99fba40656669d57();
    wait 2.5;
  }
}

function private function_c61cd21e8e51b402(e_mover, var_ded4e8183160df51, var_40a0117d8c10e208, var_20d8e460bcf79efa) {
  var_b6081b1b6ba5e8b5 = distance(var_ded4e8183160df51, var_40a0117d8c10e208);

  if(var_b6081b1b6ba5e8b5 < 1) {
    return var_ded4e8183160df51;
  }

  n_speed = 2000 * (1 + var_20d8e460bcf79efa * 0.1);
  e_mover moveTo(var_40a0117d8c10e208, var_b6081b1b6ba5e8b5 / n_speed);
  e_mover waittill(#"movedone");
  return var_40a0117d8c10e208;
}

function private function_99fba40656669d57() {
  level endon(#"hash_1b7bb5fb86e09819");
  level endon(#"w_s_5_c_ember");

  if(!level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece[0] utility::ent_flag("w_l_b_o_p_cascade")) {
    return;
  }

  v_start = level.var_b23ac8fd1c2b70e6.var_cbf76ab35c7fe9cc.origin;
  e_mover = utility::spawn_model(%"tag_origin", v_start);
  var_9048286722687b9f = spawnscriptable(%"hash_5e6ec99607287fab", v_start, (0, 0, 0));
  waitframe();
  var_9048286722687b9f utility::scriptable_setparententity(e_mover);
  var_9048286722687b9f.e_mover = e_mover;
  level.var_b23ac8fd1c2b70e6.var_46fd404b0867d867[level.var_b23ac8fd1c2b70e6.var_46fd404b0867d867.size] = var_9048286722687b9f;
  var_fa6db312b90a92e4 = v_start;
  var_20d8e460bcf79efa = 0;
  var_4d41bf26c23e8f8e = undefined;

  foreach(Prism in level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece) {
    if(!Prism utility::ent_flag("w_l_b_o_p_cascade")) {
      break;
    }

    var_fa6db312b90a92e4 = function_c61cd21e8e51b402(e_mover, var_fa6db312b90a92e4, Prism.var_b0c37265004d7765, var_20d8e460bcf79efa);
    Prism setscriptablepartstate("fx", "light_impact");
    var_20d8e460bcf79efa++;
    var_4d41bf26c23e8f8e = Prism;
  }

  if(!var_4d41bf26c23e8f8e) {
    var_9048286722687b9f freescriptable();
    e_mover delete();
    return;
  }

  b_success = 0;

  if(var_4d41bf26c23e8f8e.var_1295db083488b625) {
    var_bc1425d242ce85cb = var_4d41bf26c23e8f8e.var_1295db083488b625;
    var_fa6db312b90a92e4 = function_c61cd21e8e51b402(e_mover, var_fa6db312b90a92e4, var_bc1425d242ce85cb.var_b0c37265004d7765, var_20d8e460bcf79efa);
    var_bc1425d242ce85cb setscriptablepartstate("fx", "light_impact");
    var_20d8e460bcf79efa++;

    if(var_bc1425d242ce85cb.var_711df2db14265b) {
      function_c61cd21e8e51b402(e_mover, var_fa6db312b90a92e4, var_bc1425d242ce85cb.var_711df2db14265b, var_20d8e460bcf79efa);
    }

    var_9048286722687b9f setscriptablepartstate("impact", "impact_strong");
  } else if(var_4d41bf26c23e8f8e.var_711df2db14265b) {
    var_b60a9e11870d2863 = var_4d41bf26c23e8f8e.var_711df2db14265b;
    function_c61cd21e8e51b402(e_mover, var_fa6db312b90a92e4, var_4d41bf26c23e8f8e.var_711df2db14265b, var_20d8e460bcf79efa);
    var_278a753ccfffa3c8 = var_4d41bf26c23e8f8e.n_index >= level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece.size - 1;

    if(var_278a753ccfffa3c8 && var_b60a9e11870d2863 == level.var_b23ac8fd1c2b70e6.var_cb14f2d5f5de60dc.origin) {
      var_9048286722687b9f setscriptablepartstate("visual", "invisible");
      var_9048286722687b9f setscriptablepartstate("impact", "impact_strong");
      level thread function_3daea56851c5d51();
      b_success = 1;
    }
  }

  if(!b_success) {
    var_9048286722687b9f setscriptablepartstate("visual", "invisible");
    var_9048286722687b9f setscriptablepartstate("impact", "impact_strong");
  }

  wait 0.5;
  var_9048286722687b9f freescriptable();
  e_mover delete();
}

function private function_db4bc0dcd3aba60c(var_9048286722687b9f) {
  if(!var_9048286722687b9f) {
    return;
  }

  e_mover = var_9048286722687b9f.e_mover;
  var_9048286722687b9f freescriptable();

  if(e_mover) {
    e_mover delete();
  }
}

function private function_e877a930391f3498(params) {
  var_3f7afde4091f440 = params.entity;
  var_2854b8eb37b8a008 = params.scriptable;

  if(var_3f7afde4091f440.model != % "hash_1c5bcc5b65c82ced" && var_2854b8eb37b8a008.type != % "hash_1afbc4eea83ff1e1") {
    return;
  }

  if(var_2854b8eb37b8a008.type == % "hash_1afbc4eea83ff1e1") {
    Prism = var_2854b8eb37b8a008;
    HOLDER = var_2854b8eb37b8a008.HOLDER;
  } else {
    Prism = var_3f7afde4091f440.Prism;
    HOLDER = var_3f7afde4091f440;
  }

  if(level zm_quest::function_b0a5181ebe7bb905() && !level function_891ce73ab5b1601a(Prism)) {
    return;
  }

  HOLDER setscriptablepartstate("grapple", "off");
  var_c2914619b3afef50 = vectorNormalize(self.origin - HOLDER.origin);
  var_22d513e22377cf35 = anglestoleft(Prism.var_1b190e8b7a9cf15e);
  var_503192e8cdf95142 = vectordot(var_c2914619b3afef50, var_22d513e22377cf35);
  var_3579f5e02afa4a6b = var_503192e8cdf95142 < 0;
  var_a9a5f546b4c9e8c0 = Prism thread function_5c4ec8de2249fa55(var_3579f5e02afa4a6b);

  if(var_a9a5f546b4c9e8c0) {
    if(isPlayer(self)) {
      damagefeedback::updatehitmarker("standard", undefined, undefined, 0, undefined);
    }

    if(!Prism.var_8098fcc8bbc03090 || Prism.var_8098fcc8bbc03090 && Prism.base utility::ent_flag("p_p_ion")) {
      Prism utility::delaythread(1, &function_3812fd5cf38a008e);
    }
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level utility::delaythread(1.2, &function_b74ce1f5c7231e91);
    return;
  }

  HOLDER utility::delaycall(1.2, &setscriptablepartstate, "grapple", "on");
}

function private function_5c4ec8de2249fa55(var_32f8419558277cb5 = 0) {
  if(utility::ent_flag("p_r_mercury")) {
    return false;
  }

  var_15f69f103ace73b8 = self.var_15f69f103ace73b8;
  var_b8c49afd45e7185c = var_15f69f103ace73b8;

  if(var_32f8419558277cb5) {
    if(var_15f69f103ace73b8 >= 1) {
      var_b8c49afd45e7185c = -1;
    } else {
      var_b8c49afd45e7185c = var_15f69f103ace73b8 + 1;
    }
  } else if(var_15f69f103ace73b8 <= -1) {
    var_b8c49afd45e7185c = 1;
  } else {
    var_b8c49afd45e7185c = var_15f69f103ace73b8 - 1;
  }

  self.var_15f69f103ace73b8 = var_b8c49afd45e7185c;
  thread function_1a27a710e1c94151(var_b8c49afd45e7185c);
  return true;
}

function private function_1a27a710e1c94151(var_faf1f9787c32ffc5) {
  utility::ent_flag_set("p_r_mercury");
  var_4e23b184284e1b8c = self.var_1b190e8b7a9cf15e + (0, 0, var_faf1f9787c32ffc5 * 45);
  var_852f23f78e83c457 = self.origin;
  var_852f23f78e83c457 += anglesToForward(self.HOLDER.angles) * 20;
  playworldsound(var_852f23f78e83c457, #"hash_4a270fe9ba0f8c17");
  self.HOLDER rotateTo(var_4e23b184284e1b8c, 1);
  self.HOLDER waittill(#"rotatedone");
  self.HOLDER.angles = var_4e23b184284e1b8c;
  utility::ent_flag_clear("p_r_mercury");
}

function private function_3daea56851c5d51(b_skipped = 0, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(level utility::flag("w_s_5_c_ember")) {
    return;
  }

  level utility::flag_set("w_s_5_c_ember");
  level zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_a01291f4885b13cd", 1);

  iprintlnbold("<dev string:x70>");

  if(level callback::exists("usurped_power_land", &function_173ee6a5e79f6d13)) {
    level callback::remove("usurped_power_land", &function_173ee6a5e79f6d13);
  }

  level function_aab0bd8fb93dc605();

  if(!b_skipped) {
    a_players = getplayersinradius(level.var_b23ac8fd1c2b70e6.var_cb14f2d5f5de60dc.origin, 1500);

    foreach(player in a_players) {
      player playRumbleOnEntity("damage_heavy");
      player earthquakeforplayer(0.3, 2.5, level.var_b23ac8fd1c2b70e6.var_cb14f2d5f5de60dc.origin, 1500);
    }
  }

  level notify(#"hash_1b7bb5fb86e09819");

  foreach(var_9048286722687b9f in level.var_b23ac8fd1c2b70e6.var_46fd404b0867d867) {
    function_db4bc0dcd3aba60c(var_9048286722687b9f);
  }

  var_41604c028f54cbea = getEntArray("doorbuy_door_nyxara_sideroom_1", #targetname);
  var_41604c028f54cbea[0].var_fc824b622a52db8d[0] thread doorbuy::doorbuy_used(undefined, undefined, 1);
  playsoundatpos((-4029, -3562, 1616), #"hash_3855469ecca32cab");

  if(!b_skipped) {
    var_8230c6b15bf19eac = level function_9bffb7317fa4df73(var_41604c028f54cbea[0].origin, "zone_sw_temple");

    if(var_8230c6b15bf19eac) {
      var_8230c6b15bf19eac utility::delaythread(2, &function_c99b85fe440b3386, "wwq_vo_door_blast", "scarab_scw1_door_blast");
    }
  }

  if(level.var_b23ac8fd1c2b70e6.var_68d407f27468455a) {
    level.var_b23ac8fd1c2b70e6.var_68d407f27468455a freescriptable();
  }

  var_cf60f590e212851 = utility::getStruct("w_a_v", "targetname");
  level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a = spawnscriptable(%"hash_7647f4595739caf6", var_cf60f590e212851.origin, var_cf60f590e212851.angles);
  level thread function_459091222c60463a();
  level utility::delaythread(0.5, &function_51f12524c830dd09);
}

function private function_aab0bd8fb93dc605() {
  foreach(Prism in level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece) {
    goal_pos = level.var_b23ac8fd1c2b70e6.var_493139418f5e8ea3[Prism.n_index];
    var_5e27faa4dc5fcb95 = goal_pos - Prism.var_15f69f103ace73b8;
    Prism.var_15f69f103ace73b8 = goal_pos;

    if(var_5e27faa4dc5fcb95 != 0) {
      while(Prism utility::ent_flag("p_r_mercury")) {
        waitframe();
      }

      Prism thread function_1a27a710e1c94151(goal_pos);
    }
  }
}

function function_57491b97a051f563() {
  if(!level utility::flag("n_s_r_o_l_anvil")) {
    level function_bbc3d0bde2bc174d(0);
  }
}

function function_bbc3d0bde2bc174d(bool) {
  if(!isDefined(level.var_b23ac8fd1c2b70e6.var_b3bc1696ddacab8a)) {
    level.var_b23ac8fd1c2b70e6.var_b3bc1696ddacab8a = getnodearray("traversal_pinky_tomato", #script_noteworthy);
  }

  foreach(var_533decbd75b1af7e in level.var_b23ac8fd1c2b70e6.var_b3bc1696ddacab8a) {
    function_30dc1efdafe7681e(var_533decbd75b1af7e, bool);
  }
}

function private function_459091222c60463a() {
  level endon(#"n_s_r_o_l_anvil");

  while(true) {
    foreach(player in level.players) {
      if(distancesquared(player.origin, level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.origin) <= squared(75)) {
        level thread function_927310642be72efd(undefined, player);
        return;
      }
    }

    waitframe();
  }
}

function private function_927310642be72efd(b_skipped, var_2ba7107091826d5e) {
  if(utility::flag("n_s_r_o_l_anvil")) {
    return;
  }

  level utility::flag_set("n_s_r_o_l_anvil");
  level thread function_51f12524c830dd09();

  if(!b_skipped) {
    var_846692675f7015c5 = utility::getStruct("rv_n_s_r_fx", "targetname");
    var_6c99815cc189324b = spawnscriptable(%"hash_3d11c615060ac436", var_846692675f7015c5.origin, var_846692675f7015c5.angles);
    var_6536bb06307c5d8f = getplayersinradius(level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.origin, 125);

    foreach(player in var_6536bb06307c5d8f) {
      if(isalive(player)) {
        player thread zm_utility::function_81b8d5704842d1ea(1.5);
        player val::set("scarab_wwq", "allow_movement", 0);
        player val::set("scarab_wwq", "damage", 0);
        player val::set("scarab_wwq", "ignoreme", 1);
      }
    }

    playsoundatpos(level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.origin, #"hash_aaa16ff2d8595d0c");
    level thread function_9a2dc21edaaa9395();
    level thread zm_utility::function_1d82e63812f9640a(level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.origin, 400, 5, "damage_heavy", 0.2, 800, "damage_light", 0.15);
    wait 0.5;
    level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a setscriptablepartstate("fx", "room_opening");
    var_c8b052adbf4cc2cc = getaiarrayinradius(level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.origin, 225, zm_utility::function_bd2c15d9f0354e97());
    level thread function_f0c96d513f9cdc67(var_c8b052adbf4cc2cc);
    wait 1;
    var_6536bb06307c5d8f = utility::function_8391781ea0784541(var_6536bb06307c5d8f);

    foreach(player in var_6536bb06307c5d8f) {
      player val::reset_all("scarab_wwq");
    }

    if(isalive(var_2ba7107091826d5e)) {
      var_2ba7107091826d5e utility::delaythread(3, &function_c99b85fe440b3386, "wwq_vo_dreadspinner_attack", "scarab_scw1_dreadspinner_attack");
    }

    if(level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a) {
      level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a thread function_dde51bca6cc6b91();
    }
  } else {
    if(level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a) {
      level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a freescriptable();
    }

    if(level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.e_mover) {
      level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.e_mover delete();
    }
  }

  if(var_6c99815cc189324b) {
    var_6c99815cc189324b setscriptablepartstate("fx", "secret_room_open_dust");
    var_6c99815cc189324b utility::delaycall(63, &freescriptable);
  }

  var_41604c028f54cbea = getEntArray("doorbuy_door_19", #targetname);

  foreach(door in var_41604c028f54cbea) {
    door thread doorbuy::doorbuy_used(undefined, undefined, 1);
  }

  var_4a2fdfbdd4c6ea17 = getEnt("sideroom_navmesh_plug", #targetname);

  if(var_4a2fdfbdd4c6ea17) {
    var_4a2fdfbdd4c6ea17.origin += (0, 0, -256);
    var_4a2fdfbdd4c6ea17 disconnectPaths();
  }

  level function_bbc3d0bde2bc174d(1);
  level thread function_db61de2c497058ad();

  if(!level utility::flag("w_s_9_c_spruce")) {
    level thread function_7bfc46e051d4fc57();
  }

  if(!level utility::flag("doorbuy_door_sw_temple_underground_exit_opened")) {
    level thread function_61d90fee079babed();
  }

  level thread function_51f12524c830dd09();
}

function private function_db61de2c497058ad() {
  self notify(#"hash_ce1901ef95ec5443");
  self endon(#"hash_ce1901ef95ec5443");
  level endon(#"game_ended");

  while(true) {
    if(!(isDefined(level.activekillstreaks) && isDefined(level.var_b23ac8fd1c2b70e6.var_6d57c1009c61870f))) {
      waitframe();
      continue;
    }

    foreach(equipment in level.activekillstreaks) {
      if(!equipment || equipment.var_cb33721325447eae) {
        continue;
      }

      if(!equipment.origin || distancesquared(equipment.origin, level.var_b23ac8fd1c2b70e6.var_6d57c1009c61870f) > squared(100)) {
        continue;
      }

      if(equipment.streakname == "remote_turret" || equipment.streakname == "sentry_gun") {
        equipment.var_cb33721325447eae = 1;

        if(isDefined(equipment.owner)) {
          equipment.owner notify(#"killstreak_cancel");
        }

        equipment notify(#"kill_turret", 1, 1, 0, 1);
      }
    }

    waitframe();
  }
}

function private function_dde51bca6cc6b91() {
  path_array = [];
  var_91924ab1040d73db = utility::getStruct("w_a_v", "targetname");
  path_array[path_array.size] = var_91924ab1040d73db.origin;

  while(var_91924ab1040d73db.target) {
    var_91924ab1040d73db = utility::getStruct(var_91924ab1040d73db.target, "targetname");
    path_array[path_array.size] = var_91924ab1040d73db.origin;
  }

  e_mover = utility::spawn_model("tag_origin", self.origin, self.angles);
  utility::scriptable_setparententity(e_mover);
  e_mover utility::function_2159dd4196ff4b81(path_array, 2, 1, 0, 1, 1, 0.5);
  e_mover delete();
  self setscriptablepartstate("body", "despawn");
  utility::delaycall(0.5, &freescriptable);
}

function private function_61d90fee079babed() {
  level endon(#"doorbuy_door_sw_temple_underground_exit_opened");
  level zm_save::function_1f44a48caae2acbf();
  var_48503b46405e1a9e = getnoentvolumearray("s_n_s_e_t", #targetname);
  var_7717e66319263994 = getEntArray("doorbuy_door_sw_temple_underground_exit", #targetname);

  if(var_48503b46405e1a9e.size <= 0 || var_7717e66319263994.size <= 0) {
    return;
  }

  exit_trigger = var_48503b46405e1a9e[0];
  var_c85ce640ddf98f27 = var_7717e66319263994[0];

  while(true) {
    foreach(player in level.players) {
      if(!isalive(player)) {
        continue;
      }

      if(ispointinvolume(player.origin, exit_trigger, 1) && utility::within_fov(player getEye(), player getplayerangles(), var_c85ce640ddf98f27.origin, cos(45))) {
        level zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_ce2ffcbee30d6f60", 1);
        var_c85ce640ddf98f27.s_doorbuy thread doorbuy::doorbuy_used(undefined, undefined, 1);
        return;
      }
    }

    waitframe();
  }
}

function private function_71913779818bc8d4(player) {
  player endon(#"death_or_disconnect");
  level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.e_mover = utility::spawn_model("tag_origin", self.origin, self.angles);
  level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a utility::scriptable_setparententity(level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.e_mover);
  level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.e_mover endon(#"death");
  level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.e_mover endon(#"hash_c2c444bee1d27060");

  while(true) {
    waitframe();

    if(!level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a || !isalive(player)) {
      return;
    }

    var_b23ed0a561be8302 = vectortoangles(vectorNormalize(player.origin - level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.origin));
    var_b23ed0a561be8302 = (0, var_b23ed0a561be8302[1], 0);
    level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.e_mover.angles = var_b23ed0a561be8302;
  }
}

function private function_7bfc46e051d4fc57() {
  self notify(#"hash_83aed6fab421f234");
  self endon(#"hash_83aed6fab421f234");
  level endon(#"w_s_9_c_spruce");

  while(true) {
    if(level utility::flag("w_p_d_a_orchid")) {
      wait 0.1;
      continue;
    }

    if(level.var_b23ac8fd1c2b70e6.var_fe5620e942a1ed76 && !utility::time_has_passed(level.var_b23ac8fd1c2b70e6.var_fe5620e942a1ed76, 3)) {
      wait 0.1;
      continue;
    }

    a_players = function_685fa266d30f547c();

    if(a_players.size > 0) {
      level function_c3ac50469bfbc1aa();
    }

    wait 0.1;
  }
}

function private function_685fa266d30f547c(radius = 400) {
  var_3c36ab1749484279 = [];
  a_players = getplayersinradius(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin, radius);

  foreach(player in a_players) {
    if(isalive(player) && !player.inlaststand) {
      var_3c36ab1749484279[var_3c36ab1749484279.size] = player;
    }
  }

  return var_3c36ab1749484279;
}

function private function_cdd675c225c4327d(var_3471316e3ec32d4a) {
  if(var_3471316e3ec32d4a < 0) {
    var_3471316e3ec32d4a = 0;
  } else if(var_3471316e3ec32d4a > 100) {
    var_3471316e3ec32d4a = 100;
  }

  level.var_b23ac8fd1c2b70e6.var_26e8aa9db02e7109 = var_3471316e3ec32d4a;
  level zm_quest::function_9f49b2a045ece8ae(level.var_b23ac8fd1c2b70e6.var_26e8aa9db02e7109, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f97fd6235be10e93");
}

function private function_d1cd9bbbd97e2455() {
  if(level utility::flag("WW_STEP_6_COMPLETE")) {
    return;
  }

  if(!level zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_35846a501c1ef16c")) {
    var_a887a53f7d5dfdd5 = randomintrange(1, 5);

    if(getdvarint(@ "hash_521b12bbf659d744", 0)) {
      var_a887a53f7d5dfdd5 = getdvarint(@ "hash_521b12bbf659d744", 0);
    }

    level zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_35846a501c1ef16c", var_a887a53f7d5dfdd5);
  }

  level function_a25883084fb4b473();
  level.var_b23ac8fd1c2b70e6.var_1734d730480a06e = level function_7a13add61dfda98c(level zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_35846a501c1ef16c"));
  var_41bd521590d2d55a = utility::getStruct("fd_r", "targetname");
  level.var_b23ac8fd1c2b70e6.var_87f5f6d1b57915b5 = spawnscriptable(%"hash_6bb83b247cc577ae", var_41bd521590d2d55a.origin, var_41bd521590d2d55a.angles);
  level.var_b23ac8fd1c2b70e6.var_87f5f6d1b57915b5 setscriptablepartstate("body", string(zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_35846a501c1ef16c")));
  level thread function_9cb57a61ba8faab9();

  if(level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6.size <= 0) {
    return;
  }

  level.var_b23ac8fd1c2b70e6.var_7ff98157a8f9afb9 = [];
  var_e3de28e3700b2fd3 = utility::getStructArray("kl_r_i", "targetname");

  foreach(var_4b1bef9c6f285819 in var_e3de28e3700b2fd3) {
    icon = {
      #angles: var_4b1bef9c6f285819.angles, #origin: var_4b1bef9c6f285819.origin
    };
    level.var_b23ac8fd1c2b70e6.var_7ff98157a8f9afb9[int(var_4b1bef9c6f285819.script_noteworthy)] = icon;
    pillar = level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6[int(var_4b1bef9c6f285819.script_noteworthy)];
    pillar.icon = icon;

    switch (int(var_4b1bef9c6f285819.script_noteworthy)) {
      case 1:
        icon.var_1cd16196cfee59ea = "<dev string:x8d>";
        icon.debug_text = "<dev string:x24>";
        break;
      case 2:
        icon.var_1cd16196cfee59ea = "<dev string:x94>";
        icon.debug_text = "<dev string:x33>";
        break;
      case 3:
        icon.var_1cd16196cfee59ea = "<dev string:x99>";
        icon.debug_text = "<dev string:x40>";
        break;
      case 4:
        icon.var_1cd16196cfee59ea = "<dev string:x9f>";
        icon.debug_text = "<dev string:x4d>";
        break;
      default:
        break;
    }

    pillar thread debug_print_text(icon.origin + (0, 0, 10), icon.debug_text, "<dev string:xa4>");
  }

  foreach(SCONCE in level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf) {
    SCONCE.handle setscriptablepartstate("body", "available");
    SCONCE.handle.interaction = interaction::function_2558ae94964fd952(SCONCE.handle, &function_72e7be655296a695, undefined, undefined, &function_ef20a04716fe79d8);
    SCONCE.handle.interaction.var_a1695c3414fb3280 = SCONCE;
  }

  level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle setscriptablepartstate("body", "retract");
  level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle.interaction = interaction::function_2558ae94964fd952(level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle, &function_c35e70c2364d665d, undefined, undefined, &function_295505f0b51d83f0);
  level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle.interaction.var_a1695c3414fb3280 = level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f;

  if(level utility::flag("w_e_p_tundra")) {
    level function_119b591f0edba006();
  }

  level utility::flag_set("w_r_e_hollow");
}

function private function_a25883084fb4b473() {
  n_index = level zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_35846a501c1ef16c");
  level.var_b23ac8fd1c2b70e6.var_a2be214d8c2fa691 = [];

  switch (n_index) {
    case 1:
      level.var_b23ac8fd1c2b70e6.var_a2be214d8c2fa691 = ["east", "south", "north", "west"];
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[1].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_3";
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[2].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_1";
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[3].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_2";
      break;
    case 2:
      level.var_b23ac8fd1c2b70e6.var_a2be214d8c2fa691 = ["south", "north", "west", "east"];
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[1].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_0";
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[2].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_3";
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[3].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_2";
      break;
    case 3:
      level.var_b23ac8fd1c2b70e6.var_a2be214d8c2fa691 = ["west", "east", "south", "north"];
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[1].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_1";
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[2].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_2";
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[3].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_2";
      break;
    case 4:
      level.var_b23ac8fd1c2b70e6.var_a2be214d8c2fa691 = ["north", "east", "west", "south"];
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[1].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_2";
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[2].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_2";
      level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[3].var_84c9ca9810613496 = &"ZM_SAT_SCARAB/WW_R_S_SOLUTION_0";
      break;
    default:
      assertmsg("<dev string:xbc>");
      break;
  }
}

function private function_9cb57a61ba8faab9() {
  level endon(#"WW_STEP_6_COMPLETE");

  if(!isDefined(level.var_b23ac8fd1c2b70e6.var_73a983fef1f73e5f)) {
    level.var_b23ac8fd1c2b70e6.var_73a983fef1f73e5f = throttle::throttle_initialize("wwq_riddle_vo", 1);
  }

  while(true) {
    foreach(player in level.players) {
      wait 0.2;
      level throttle::throttle_wait_in_queue(level.var_b23ac8fd1c2b70e6.var_73a983fef1f73e5f);

      if(!level.var_b23ac8fd1c2b70e6.var_87f5f6d1b57915b5) {
        level utility::flag_set("w_r_o_bravo");
        return;
      }

      if(!isalive(player) || level utility::flag("vo_d_r_c_keystone")) {
        continue;
      }

      if(distancesquared(player.origin, level.var_b23ac8fd1c2b70e6.var_87f5f6d1b57915b5.origin) > squared(180)) {
        continue;
      }

      trace_start = player getEye();
      trace_end = trace_start + anglesToForward(player getplayerangles()) * 180;
      trace_result = trace::ray_trace_detail(trace_start, trace_end, [player]);

      if(distancesquared(trace_result["position"], level.var_b23ac8fd1c2b70e6.var_87f5f6d1b57915b5.origin) > squared(25)) {
        continue;
      }

      var_6f43b419e7002b4e = level function_8676888e7913c7a("zone_ne_temple");

      if(var_6f43b419e7002b4e.size <= 0) {
        continue;
      }

      if(!level utility::flag("w_r_o_bravo") && level function_4d8dcc44436b3e5a()) {
        level utility::flag_set("w_r_o_bravo");
        level thread function_51f12524c830dd09();
      }

      level utility::flag_set("vo_d_r_c_keystone");
      level utility::delaythread(45, &utility::flag_clear, "vo_d_r_c_keystone");

      if(overlord::function_dce0a14273dfa0a8(var_6f43b419e7002b4e)) {
        zm_quest::function_8934bb2a9028bdc5();
      }

      overlord::playevent(level.var_b23ac8fd1c2b70e6.var_1734d730480a06e, var_6f43b419e7002b4e, undefined, undefined, 1);
      break;
    }

    waitframe();
  }
}

function private function_4d8dcc44436b3e5a() {
  var_f1fda4194b5323db = level.var_b23ac8fd1c2b70e6.steps[level.var_b23ac8fd1c2b70e6.var_7be076c9078045aa];
  return var_f1fda4194b5323db && var_f1fda4194b5323db.ref == #"hash_af2ced65bcdf8be7";
}

function private function_119b591f0edba006() {
  if(!level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle) {
    return;
  }

  level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle setscriptablepartstate("body", "available");
}

function private function_c35e70c2364d665d(player) {
  if(player && player.interactions_disabled) {
    return;
  }

  if(self.b_in_use || level utility::flag("WW_STEP_6_COMPLETE") || level utility::flag("b_p_f_m_onyx") || !level utility::flag("w_e_p_tundra")) {
    return;
  }

  self.b_in_use = 1;

  if(function_28b4c383f06f8181()) {
    level function_5809d36b4d695bb3(0, player);
  } else {
    level function_b575ed6a4a924834(player);
  }

  if(self) {
    self.b_in_use = 0;
  }
}

function private function_295505f0b51d83f0(interact, player) {
  if(player && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level zm_quest::function_b0a5181ebe7bb905() && level function_28b4c383f06f8181()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_SCARAB_POST/WWQ_R_S_I", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_ef20a04716fe79d8(interact, player) {
  if(player && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level utility::flag("WW_STEP_6_COMPLETE") || level utility::flag("b_p_f_m_onyx")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    var_f1fda4194b5323db = level.var_b23ac8fd1c2b70e6.steps[level.var_b23ac8fd1c2b70e6.var_7be076c9078045aa];

    if(!var_f1fda4194b5323db || var_f1fda4194b5323db.ref != #"hash_af2ced65bcdf8be7" || function_28b4c383f06f8181()) {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    }

    var_edf5c0dd317d0d99 = level function_c3262176052b9bb8();

    if(var_edf5c0dd317d0d99 && interact.var_a1695c3414fb3280 && interact.var_a1695c3414fb3280.handle == var_edf5c0dd317d0d99.var_11a1b4fdfcff7bb8) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_SCARAB_POST/PULL_SWITCH", #type: "HINT_BUTTON"};
    }
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_72e7be655296a695(player) {
  if(player && player.interactions_disabled) {
    return;
  }

  if(level utility::flag("WW_STEP_6_COMPLETE") || level utility::flag("b_p_f_m_onyx")) {
    return;
  }

  var_a1695c3414fb3280 = self.var_a1695c3414fb3280;
  level function_7d505e68878e19a0(var_a1695c3414fb3280);
}

function private function_7d505e68878e19a0(SCONCE) {
  level endon(#"game_ended");
  level endon(#"WW_STEP_6_COMPLETE");

  if(!level utility::flag("w_e_p_tundra")) {
    level utility::flag_set("w_e_p_tundra");
    level function_119b591f0edba006();
    level thread function_51f12524c830dd09();
  }

  level utility::flag_set("b_p_f_m_onyx");
  SCONCE.handle setscriptablepartstate("body", "used");
  level function_c93373833caa3a2b(SCONCE);
  level utility::flag_clear("b_p_f_m_onyx");
}

function private function_c93373833caa3a2b(SCONCE) {
  level endon(#"game_ended");
  var_c26362df2b588bdb = function_61df5b1f2e3a25da(SCONCE);
  var_c26362df2b588bdb[0] thread function_d1b6c06897b60b72();
  var_c26362df2b588bdb[1] thread function_d1b6c06897b60b72(1, undefined, 1);
  level utility::array_wait(var_c26362df2b588bdb, "rotatedone");
}

function private function_d1b6c06897b60b72(var_fdc3783425579202 = 0, var_af2051f0bc799da2 = 0, var_8409db4242733d6 = 0) {
  rotate_angle = var_fdc3783425579202 ? 90 : -90;

  if(var_af2051f0bc799da2) {
    self.angles += (0, rotate_angle, 0);
    function_c4a5b66e03fdbbbf(var_fdc3783425579202);
    return;
  }

  level endon(#"game_ended");
  self.var_e7b31a4632ae4788 setscriptablepartstate("fx", "dust_falling");
  self.var_277212551612eb16 setscriptablepartstate("fx", "dust_falling");
  thread function_f57f597d4877cf61();
  self rotateby((0, rotate_angle, 0), 5, 0.5, 1);
  function_c4a5b66e03fdbbbf(var_fdc3783425579202);

  if(var_8409db4242733d6) {
    level thread function_51f12524c830dd09();
  }

  self waittill(#"rotatedone");
  level thread function_51f12524c830dd09();
}

function private function_f57f597d4877cf61() {
  self endon(#"rotatedone");
  utility::delaythread(4.7, &function_4838fcbb50870a4b);
  timer = 0;

  while(true) {
    if(timer >= 4.6) {
      return;
    }

    a_players = getplayersinradius(self.origin, 700);

    foreach(player in a_players) {
      player playRumbleOnEntity("low_highfreq");
      player earthquakeforplayer(0.15, 0.2, self.origin, 700);
    }

    wait 0.1;
    timer += 0.1;
  }
}

function private function_4838fcbb50870a4b() {
  a_players = getplayersinradius(self.origin, 500);

  foreach(player in a_players) {
    player playRumbleOnEntity("damage_light");
    player earthquakeforplayer(0.15, 0.7, self.origin, 500);
  }
}

function private function_c4a5b66e03fdbbbf(var_fdc3783425579202) {
  switch (self.var_5a1c348306d6ea19) {
    case #"hash_b9ff0a9f617355e4":
      var_a10c08e1b9cf9ce = var_fdc3783425579202 ? "west" : "east";
      break;
    case #"hash_22ce3b03c1e51a9c":
      var_a10c08e1b9cf9ce = var_fdc3783425579202 ? "north" : "south";
      break;
    case #"hash_fbd39e4f5634905a":
      var_a10c08e1b9cf9ce = var_fdc3783425579202 ? "east" : "west";
      break;
    case #"hash_a1e9b77432f55b0e":
      var_a10c08e1b9cf9ce = var_fdc3783425579202 ? "south" : "north";
      break;
    default:
      break;
  }

  self.var_5a1c348306d6ea19 = var_a10c08e1b9cf9ce;

  self notify(#"hash_31035f061d750027");

  if(self.icon.debug_text) {
    self.icon.debug_text = self.icon.var_1cd16196cfee59ea + "<dev string:xd1>" + var_a10c08e1b9cf9ce;
    thread debug_print_text(self.icon.origin + (0, 0, 10), self.icon.debug_text, "<dev string:xa4>");
  }
}

function private function_61df5b1f2e3a25da(SCONCE) {
  var_c26362df2b588bdb = [];

  switch (SCONCE.n_index) {
    case 1:
      var_e523db2b8f6c6366 = level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6[1];
      break;
    case 2:
      var_e523db2b8f6c6366 = level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6[4];
      break;
    case 3:
      var_e523db2b8f6c6366 = level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6[3];
      break;
  }

  var_c26362df2b588bdb[0] = var_e523db2b8f6c6366;

  switch (SCONCE.n_index) {
    case 1:
      var_e523da2b8f6c6133 = level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6[3];
      break;
    case 2:
      var_e523da2b8f6c6133 = level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6[2];
      break;
    case 3:
      var_e523da2b8f6c6133 = level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6[4];
      break;
  }

  var_c26362df2b588bdb[1] = var_e523da2b8f6c6133;
  return var_c26362df2b588bdb;
}

function private function_28b4c383f06f8181() {
  foreach(pillar in level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6) {
    var_6a70906e400c5223 = level.var_b23ac8fd1c2b70e6.var_a2be214d8c2fa691[pillar.n_index - 1];

    if(pillar.var_5a1c348306d6ea19 != var_6a70906e400c5223) {
      return false;
    }
  }

  return true;
}

function private function_c9481c5b9aae24f0(direction) {
  switch (direction) {
    case #"hash_b9ff0a9f617355e4":
      return 0;
    case #"hash_22ce3b03c1e51a9c":
      return 1;
    case #"hash_fbd39e4f5634905a":
      return 2;
    case #"hash_a1e9b77432f55b0e":
      return 3;
    default:
      return 0;
  }
}

function private function_e09520908dad62b7(pillar, var_fdc3783425579202 = 0) {
  var_6a70906e400c5223 = level.var_b23ac8fd1c2b70e6.var_a2be214d8c2fa691[pillar.n_index - 1];
  current_index = level function_c9481c5b9aae24f0(pillar.var_5a1c348306d6ea19);
  var_9ad5e7cc86d757c2 = level function_c9481c5b9aae24f0(var_6a70906e400c5223);

  if(var_fdc3783425579202) {
    return ((current_index - var_9ad5e7cc86d757c2 + 4) % 4);
  }

  return (var_9ad5e7cc86d757c2 - current_index + 4) % 4;
}

function private function_b4363bff6c49ec8a(var_f1695ecdb67e83b2, var_7b2e1833410d4273) {
  if(var_7b2e1833410d4273 <= 0) {
    return;
  }

  switch (var_f1695ecdb67e83b2) {
    case 1:
      switch (var_7b2e1833410d4273) {
        case 1:
          return #"hash_bc9ea5a8446143f0";
        case 2:
          return #"hash_bc9ea8a844614909";
        default:
          return #"hash_bc9ea7a844614756";
      }
    case 2:
      switch (var_7b2e1833410d4273) {
        case 1:
          return #"hash_2140bd1b357364c1";
        case 2:
          return #"hash_2140ba1b35735fa8";
        default:
          return #"hash_2140bb1b3573615b";
      }
    case 3:
      switch (var_7b2e1833410d4273) {
        case 1:
          return #"hash_a7a4c908b2f22490";
        case 2:
          return #"hash_a7a4cc08b2f229a9";
        default:
          return #"hash_a7a4cb08b2f227f6";
      }

      break;
  }
}

function private function_c3262176052b9bb8() {
  var_2ea0ec748fda81c7 = level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6[1];
  var_d412d62a458bdcd9 = level function_e09520908dad62b7(var_2ea0ec748fda81c7, 0);

  if(var_d412d62a458bdcd9 > 0) {
    SCONCE = level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[1];

    if(SCONCE && SCONCE.handle) {
      return {
        #var_8402507524dd858a: level function_b4363bff6c49ec8a(1, var_d412d62a458bdcd9), #var_11a1b4fdfcff7bb8: SCONCE.handle
      };
    }
  }

  var_27d0a33e0235d1f4 = level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6[2];
  var_6fb08d0fabd1ec4 = level function_e09520908dad62b7(var_27d0a33e0235d1f4, 1);

  if(var_6fb08d0fabd1ec4 > 0) {
    SCONCE = level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[2];

    if(SCONCE && SCONCE.handle) {
      return {
        #var_8402507524dd858a: level function_b4363bff6c49ec8a(2, var_6fb08d0fabd1ec4), #var_11a1b4fdfcff7bb8: SCONCE.handle
      };
    }
  }

  var_2c1491cc5ddfd9eb = level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6[3];
  var_2c063274a5b6db6d = level function_e09520908dad62b7(var_2c1491cc5ddfd9eb, 0);

  if(var_2c063274a5b6db6d > 0) {
    SCONCE = level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf[3];

    if(SCONCE && SCONCE.handle) {
      return {
        #var_8402507524dd858a: level function_b4363bff6c49ec8a(3, var_2c063274a5b6db6d), #var_11a1b4fdfcff7bb8: SCONCE.handle
      };
    }
  }
}

function private function_b575ed6a4a924834(var_2ba7107091826d5e, b_skipped = 0) {
  if(!b_skipped) {
    playsoundatpos(level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.origin, "evt_fail_stinger");
  }

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    level zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_9e7168e698578945", 1);
  }

  level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle setscriptablepartstate("body", "retract");
  level utility::flag_clear("w_e_p_tundra");

  foreach(SCONCE in level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf) {
    SCONCE.handle setscriptablepartstate("body", "retract");
  }

  if(var_2ba7107091826d5e) {
    var_2ba7107091826d5e utility::delaythread(0.5, &function_c99b85fe440b3386, "wwq_vo_riddle_puzzle_fail_first_time", "scarab_scw2_riddle_puzzle_fail_first_time");
  }

  level thread function_f431baac117aaaea();

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level utility::delaythread(0.1, &function_303136443788ced7);
  } else {
    level callback::add("on_round_start", &function_47811134e8bf6ea6);
  }

  level utility::delaythread(0.5, &function_51f12524c830dd09);
}

function private function_303136443788ced7() {
  level utility::flag_waitopen("b_p_f_m_onyx");
  level function_e30dc30b52613962();
}

function private function_47811134e8bf6ea6(params) {
  if(level zm_save::function_1dda3554974a999e()) {
    return;
  }

  level callback::remove("on_round_start", &function_47811134e8bf6ea6);
  level function_e30dc30b52613962();
}

function private function_e30dc30b52613962() {
  level zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_9e7168e698578945", 0);
  level thread function_51f12524c830dd09();

  foreach(SCONCE in level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf) {
    SCONCE.handle setscriptablepartstate("body", "available");
  }
}

function private function_f431baac117aaaea() {
  level utility::flag_set("b_p_f_m_onyx");

  foreach(pillar in level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6) {
    pillar thread function_1002e5a6dbaf7175();
  }

  wait 5;
  level utility::flag_clear("b_p_f_m_onyx");
}

function private function_1002e5a6dbaf7175() {
  if(self.var_5a1c348306d6ea19 != self.var_da2421e332e781c4) {
    thread function_f57f597d4877cf61();
    self.var_e7b31a4632ae4788 setscriptablepartstate("fx", "dust_falling");
    self.var_277212551612eb16 setscriptablepartstate("fx", "dust_falling");
    self.var_5a1c348306d6ea19 = self.var_da2421e332e781c4;
    self rotateTo(self.original_angles, 5, 0.2);
    self waittill(#"rotatedone");
  }
}

function private function_5809d36b4d695bb3(b_skipped = 0, var_2ba7107091826d5e = undefined) {
  if(level utility::flag("WW_STEP_6_COMPLETE")) {
    return;
  }

  level utility::flag_set("WW_STEP_6_COMPLETE");
  level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle setscriptablepartstate("body", "used_to_off");

  foreach(SCONCE in level.var_b23ac8fd1c2b70e6.var_53d2453af4d1d4bf) {
    SCONCE.handle setscriptablepartstate("body", "retract");
  }

  iprintlnbold("<dev string:xd5>");

  level function_43643ed1b151a972();
  level zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_92420839b6d1ee5", 1);

  foreach(pillar in level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6) {
    if(pillar.var_e7b31a4632ae4788) {
      pillar.var_e7b31a4632ae4788 freescriptable();
    }

    if(pillar.var_277212551612eb16) {
      pillar.var_277212551612eb16 freescriptable();
    }
  }

  if(b_skipped) {
    level thread function_5cc6c228350c4da9();
    var_41604c028f54cbea = getEntArray("doorbuy_door_17", #targetname);

    foreach(door in var_41604c028f54cbea) {
      door thread doorbuy::doorbuy_used(undefined, undefined, 1);
    }

    level thread function_86cdfad3b0402c85(b_skipped);
    level thread function_51f12524c830dd09();
  } else {
    level endon(#"game_ended");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      level function_c01363ed17a6efa2();
      level zm_quest::function_fba942a1cfd85f5d(1, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_571f27482dab434c");
      level zm_quest::function_fb3af5600f6a9441(4, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_571f27482dab434c");
      level utility::delaythread(16, &function_27a278d02a1a6973);
    }

    earthquake(0.5, 3, level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.origin, 700);
    playrumbleonposition("heavy_2s", level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.origin);
    playworldsound(level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.origin, #"hash_a2b013f4cad82bb1");
    level namespace_3a4065374e79757b::function_446e6e39d7feeb7c(["zone_ne_temple_finalroom", "zone_ne_temple_westwing", "zone_ne_temple_eastwing", "zone_ne_temple_mainhall"], #"hash_a88b095ff0ad97dd");
    wait 2;

    foreach(player in level.players) {
      zone = player zone_manager::get_current_zone();

      if(!zone.zone_name || !arraycontains(["zone_ne_temple_finalroom", "zone_ne_temple_westwing", "zone_ne_temple_eastwing", "zone_ne_temple_mainhall"], zone.zone_name)) {
        continue;
      }

      player val::set("scarab_wwq_riddle", "round_spawning_ignore_player", 1);
      player utility::delaythread(10, &val::reset_all, "scarab_wwq_riddle");
    }

    zm_quest::function_97dffdc4f7e787fe(undefined, ["zone_ne_temple_finalroom", "zone_ne_temple_westwing", "zone_ne_temple_eastwing", "zone_ne_temple_mainhall"], undefined, undefined, 0, 0, undefined, 1, undefined, undefined, 1);
    wait 1;
    var_41604c028f54cbea = getEntArray("doorbuy_door_17", #targetname);

    foreach(door in var_41604c028f54cbea) {
      door thread doorbuy::doorbuy_used(undefined, undefined, 1);
    }

    var_1d85038f83a4a385 = spawnscriptable(%"hash_1e4de21471b0e433", level.var_b23ac8fd1c2b70e6.var_7b389f31830c6fae.origin, level.var_b23ac8fd1c2b70e6.var_7b389f31830c6fae.angles);
    var_1d85038f83a4a385 utility::scriptable_setparententity(level.var_b23ac8fd1c2b70e6.var_7b389f31830c6fae);

    if(var_1d85038f83a4a385) {
      var_1d85038f83a4a385 setscriptablepartstate("fx", "secret_room_open_dust");
      var_1d85038f83a4a385 utility::delaythread(8, &function_73d48da3244c80bd);
    }

    if(isalive(var_2ba7107091826d5e)) {
      var_2ba7107091826d5e thread function_c99b85fe440b3386("wwq_vo_riddle_puzzle_success", "scarab_scw2_riddle_puzzle_success");
    }

    level function_86cdfad3b0402c85();
  }

  level thread function_71d4540241921869(1);

  if(level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.var_e7b31a4632ae4788) {
    level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.var_e7b31a4632ae4788 freescriptable();
  }

  if(level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.var_277212551612eb16) {
    level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.var_277212551612eb16 freescriptable();
  }

  level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle freescriptable();
  level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f freescriptable();
}

function private function_27a278d02a1a6973() {
  level zm_quest::function_fba942a1cfd85f5d(0, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_571f27482dab434c");
  level zm_quest::function_fb3af5600f6a9441(0, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_571f27482dab434c");
  level thread function_51f12524c830dd09();
}

function private function_43643ed1b151a972() {
  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  foreach(SYMBOL in level.var_b23ac8fd1c2b70e6.var_54c01efdbeed8e49) {
    if(!SYMBOL utility::ent_flag("wwq_observed_temple_symbol")) {
      SYMBOL utility::ent_flag_set("wwq_observed_temple_symbol");
    }

    SYMBOL notify(#"hash_9d20391ac1bb8072");
  }

  foreach(pillar in level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6) {
    if(!pillar utility::ent_flag("wwq_observed_riddle_pillar")) {
      pillar utility::ent_flag_set("wwq_observed_riddle_pillar");
    }

    pillar notify(#"hash_9d20391ac1bb8072");
  }
}

function private function_73d48da3244c80bd() {
  self setscriptablepartstate("fx", "central_pillar_dust_ground");
  utility::delaycall(1, &freescriptable);
}

function private function_86cdfad3b0402c85(b_skipped = 0) {
  pillar = level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c;
  var_3d12dd80b129b1cc = level.var_b23ac8fd1c2b70e6.var_7b389f31830c6fae;
  pillar.e_mover = utility::spawn_model("tag_origin", var_3d12dd80b129b1cc.origin, var_3d12dd80b129b1cc.angles);
  var_3d12dd80b129b1cc linkTo(pillar.e_mover, "tag_origin");
  origin_offset = pillar.origin - var_3d12dd80b129b1cc.origin;
  angles_offset = pillar.angles - var_3d12dd80b129b1cc.angles;
  pillar linkTo(pillar.e_mover, "tag_origin", origin_offset, angles_offset);

  foreach(cylinder in level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.var_79e17c7d9b7ed858) {
    origin_offset = cylinder.origin - var_3d12dd80b129b1cc.origin;
    angles_offset = cylinder.angles - var_3d12dd80b129b1cc.angles;
    cylinder linkTo(pillar.e_mover, "tag_origin", origin_offset, angles_offset);
  }

  var_8b0c1d8a8ff1a6a0 = (level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.origin[0], level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.origin[1], 1212);

  if(!b_skipped) {
    level thread function_f30328a74a105f1c();
    pillar thread function_7e56c82bffe2cb9b();
    pillar.var_e7b31a4632ae4788 setscriptablepartstate("fx", "dust_falling_one_shot");
    pillar.var_277212551612eb16 setscriptablepartstate("fx", "snow_dust");
    pillar.var_277212551612eb16 utility::delaycall(6, &setscriptablepartstate, "fx", "off");
    pillar.e_mover moveTo(var_8b0c1d8a8ff1a6a0, 8);
    playsoundatpos(pillar.e_mover.origin, #"hash_cf57e23a80eec366");
    wait 4;
    level.var_b23ac8fd1c2b70e6.var_cf7bec2424e2cfc5.origin = var_8b0c1d8a8ff1a6a0;
    wait 4;
    pillar.e_mover.origin = var_8b0c1d8a8ff1a6a0;
    a_players = getplayersinradius(pillar.e_mover.origin, 800);

    foreach(player in a_players) {
      player playRumbleOnEntity("damage_heavy");
      player earthquakeforplayer(0.8, 1.2, pillar.e_mover.origin, 800);
    }

    pillar.var_e7b31a4632ae4788 setscriptablepartstate("fx", "off");
    pillar.var_277212551612eb16 setscriptablepartstate("fx", "off");
  } else {
    pillar.e_mover.origin = var_8b0c1d8a8ff1a6a0;
    waitframe();
  }

  destroynavobstacle(level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.var_12aadf5d8bbfdafd);
  level.var_b23ac8fd1c2b70e6.var_cf7bec2424e2cfc5 delete();
  level.var_b23ac8fd1c2b70e6.var_13e0e7b9a12e6637 delete();
  level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c delete();
  pillar.e_mover delete();
}

function private function_7e56c82bffe2cb9b() {
  self.e_mover endon(#"death");
  self.e_mover endon(#"movedone");
  timer = 0;

  while(true) {
    if(timer >= 7.7) {
      return;
    }

    a_players = getplayersinradius(self.origin, 800);

    foreach(player in a_players) {
      player playRumbleOnEntity("low_highfreq");
      player earthquakeforplayer(0.15, 0.2, self.origin, 800);
    }

    wait 0.1;
    timer += 0.1;
  }
}

function private function_f30328a74a105f1c() {
  e_mover = utility::spawn_model("tag_origin", level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.origin, level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.angles);
  e_mover linkTo(level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c.e_mover);
  var_9975ab1d075d76d3 = level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f;
  var_9685371e5bf5c143 = var_9975ab1d075d76d3.origin - e_mover.origin;
  var_c101d0c597f924b8 = (vectordot(var_9685371e5bf5c143, anglesToForward(e_mover.angles)), vectordot(var_9685371e5bf5c143, anglestoright(e_mover.angles)), vectordot(var_9685371e5bf5c143, anglestoup(e_mover.angles)));
  var_5d692dcd860dbfb0 = var_9975ab1d075d76d3.angles - e_mover.angles;
  var_9975ab1d075d76d3 utility::scriptable_setparententity(e_mover, var_c101d0c597f924b8, var_5d692dcd860dbfb0);
  var_9975ab1d075d76d3.handle utility::scriptable_setparententity(e_mover, var_c101d0c597f924b8, var_5d692dcd860dbfb0);
  level.var_b23ac8fd1c2b70e6.var_3c87b72a30e2689c linkTo(e_mover);
  e_mover function_f137e973856d34d9((0, 540, 0), 8);
  e_mover waittill(#"rotatedone");
  e_mover delete();
}

function private function_9a2dc21edaaa9395() {
  spawners = utility::getStructArray("eq_s_a_s", "targetname");
  level.var_b23ac8fd1c2b70e6.var_1d9844be4c815ef7 = [];

  foreach(spawner in spawners) {
    var_d7b3a1f33b95bf77 = 0;

    while(!var_d7b3a1f33b95bf77) {
      var_eef41c87cb0f84b1 = zm_utility::function_cf67225ad7a03071();

      if(var_eef41c87cb0f84b1 >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
        var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"], level.var_b23ac8fd1c2b70e6.var_1d9844be4c815ef7);
      } else {
        var_d7b3a1f33b95bf77 = 1;
      }

      if(!var_d7b3a1f33b95bf77) {
        waitframe();
        continue;
      }
    }

    level thread function_82df5d41f1b83b7a(spawner);
    wait 0.1;
  }
}

function private function_82df5d41f1b83b7a(spawner) {
  zombie = agent_manager::spawn_agent("zombie_loom_minion", spawner.origin, spawner.angles, "team_two_hundred");

  if(isDefined(zombie)) {
    zombie.ignore_enemy_count = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie zombie_utils::function_a8ce00e0448cb6f0("sprint", "terminus_wwq_bc_ambush", 9998);
    zombie thread zone_spawner::function_ce10e453e7f7bb8e(spawner);
    level.var_b23ac8fd1c2b70e6.var_1d9844be4c815ef7[level.var_b23ac8fd1c2b70e6.var_1d9844be4c815ef7.size] = zombie;
  }

  return zombie;
}

function private function_5cc6c228350c4da9() {
  level utility::flag_wait("w_r_e_hollow");

  foreach(pillar in level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6) {
    var_6a70906e400c5223 = level.var_b23ac8fd1c2b70e6.var_a2be214d8c2fa691[pillar.n_index - 1];

    while(pillar.var_5a1c348306d6ea19 != var_6a70906e400c5223) {
      pillar function_d1b6c06897b60b72(0, 1);
      waitframe();
    }
  }
}

function private function_c3ac50469bfbc1aa() {
  if(level utility::flag("w_p_d_a_orchid") || level utility::flag("w_s_9_c_spruce")) {
    return;
  }

  level utility::flag_set("w_p_d_a_orchid");
  level.var_b23ac8fd1c2b70e6.var_8c3e8c1e5569746 = 20;
  level.var_b23ac8fd1c2b70e6.var_fe5620e942a1ed76 = 0;
  level.var_b23ac8fd1c2b70e6.var_d66b98d2d523210f = gettime();
  level.var_b23ac8fd1c2b70e6.var_e00b1b38507a027 = 0;
  level.var_b23ac8fd1c2b70e6.var_8e03328a39e60e6c = gettime();
  level.var_b23ac8fd1c2b70e6.var_a2e6932bb574a4b0 = randomfloatrange(7, 8);
  level namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("vine_defend", ["zone_sw_temple_sideroom"], #"vine_defend");
  level thread function_51f12524c830dd09();
  plant = level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24;
  plant.var_485fff205aa23008 = utility::spawn_model("tag_origin", level.var_b23ac8fd1c2b70e6.var_fa1360bbeab603e7.origin + (0, 0, 256), level.var_b23ac8fd1c2b70e6.var_fa1360bbeab603e7.angles);
  plant.var_485fff205aa23008.team = "team_hundred_ninety";
  level.var_b23ac8fd1c2b70e6.var_fa1360bbeab603e7 setscriptablepartstate("fx", "growing");
  level zm_quest::function_fba942a1cfd85f5d(1, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f97fd6235be10e93");
  level zm_quest::function_fb3af5600f6a9441(2, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f97fd6235be10e93");
  level function_cdd675c225c4327d(0);
  level thread function_13d1602e3fe7c57();
  level thread function_450248fe87d0aa6c();
}

function private function_13d1602e3fe7c57() {
  level endon(#"game_ended");
  level endon(#"hash_98ba81d2960f222f");
  round_number = zm_round_logic::function_c00961f92fc28240();
  var_cfdcb332178e0755 = ["zone_sw_temple_sideroom"];
  a_alive_players = utility::get_alive_players();
  var_55b4820aa585b4f0 = a_alive_players.size * 4 + 2;
  var_17701b6cda5a0d3a = "zombie_base";
  level.var_b23ac8fd1c2b70e6.var_f55d5d2d3244f47d = [];

  while(true) {
    var_eef41c87cb0f84b1 = zm_utility::function_cf67225ad7a03071();
    var_62b73c35531aa69e = getaiarrayinradius(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin, 750, zm_utility::function_bd2c15d9f0354e97());

    if(var_eef41c87cb0f84b1 >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
      var_29155e0ed4821acf = arraycombineunique(var_62b73c35531aa69e, level.var_b23ac8fd1c2b70e6.var_f55d5d2d3244f47d);
      var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"], var_29155e0ed4821acf);

      if(!var_d7b3a1f33b95bf77) {
        waitframe();
        continue;
      }
    }

    if(var_62b73c35531aa69e.size >= var_55b4820aa585b4f0) {
      waitframe();
      continue;
    }

    spawners = zone_spawner::function_20c574a6ba7cc5c6(var_cfdcb332178e0755, var_17701b6cda5a0d3a);

    if(!isDefined(spawners) || spawners.size <= 0) {
      waitframe();
      continue;
    }

    var_de48a45b1c40e0e4 = utility::array_random(spawners);
    var_aa7147cdf545a162 = distancesquared(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin, var_de48a45b1c40e0e4.origin);

    if(var_aa7147cdf545a162 > squared(650)) {
      waitframe();
      continue;
    }

    level thread function_54d1adbb85f0d5ca(var_17701b6cda5a0d3a, var_de48a45b1c40e0e4, round_number, level.var_b23ac8fd1c2b70e6.var_f55d5d2d3244f47d);
    wait 2;
  }
}

function private function_450248fe87d0aa6c() {
  level endon(#"game_ended");
  level endon(#"hash_98ba81d2960f222f");
  var_eb05479b90fc2476 = 0;
  level function_cdd675c225c4327d(level.var_b23ac8fd1c2b70e6.var_26e8aa9db02e7109);

  while(true) {
    if(level.var_b23ac8fd1c2b70e6.var_e00b1b38507a027) {
      var_eb05479b90fc2476 = 0;
      wait 0.1;
      continue;
    }

    a_players = function_685fa266d30f547c(550);
    var_2c568e2791a115b1 = function_adc498d8f217e1bf(a_players);

    if(var_2c568e2791a115b1) {
      var_eb05479b90fc2476 = 0;

      if(utility::time_has_passed(level.var_b23ac8fd1c2b70e6.var_8e03328a39e60e6c, level.var_b23ac8fd1c2b70e6.var_a2e6932bb574a4b0)) {
        level.var_b23ac8fd1c2b70e6.var_e00b1b38507a027 = 1;
        level.var_b23ac8fd1c2b70e6.var_8e03328a39e60e6c = gettime();
        level.var_b23ac8fd1c2b70e6.var_a2e6932bb574a4b0 = randomfloatrange(7, 8);
        level thread function_5b4a4714a6b77289(var_2c568e2791a115b1);
      }

      wait 0.1;
      continue;
    }

    if(level.var_b23ac8fd1c2b70e6.var_26e8aa9db02e7109 <= 0 && utility::time_has_passed(level.var_b23ac8fd1c2b70e6.var_d66b98d2d523210f, 5)) {
      level thread function_abec93ff93cd59ff();
      return;
    }

    if(!var_eb05479b90fc2476) {
      var_eb05479b90fc2476 = gettime();
    }

    var_6b21105ac7f30d32 = utility::function_6f5d2e1f1ff70482(gettime() - var_eb05479b90fc2476);
    var_74944d2cdc5af616 = (1.5 + var_6b21105ac7f30d32 * 1) * 0.1;

    if(a_players.size > 0) {
      var_74944d2cdc5af616 *= 0.25;
    }

    level function_cdd675c225c4327d(level.var_b23ac8fd1c2b70e6.var_26e8aa9db02e7109 - var_74944d2cdc5af616);

    if(level.var_b23ac8fd1c2b70e6.var_26e8aa9db02e7109 <= 0 && utility::time_has_passed(level.var_b23ac8fd1c2b70e6.var_d66b98d2d523210f, 5)) {
      level thread function_abec93ff93cd59ff();
      return;
    }

    wait 0.1;
  }
}

function private function_adc498d8f217e1bf(a_players) {
  var_af19f3f09208be90 = undefined;
  var_5cd1dfe8f01931f = 0;

  foreach(player in a_players) {
    if(isalive(player) && !player.inlaststand && player.health >= 30 && player.health > var_5cd1dfe8f01931f) {
      var_af19f3f09208be90 = player;
      var_5cd1dfe8f01931f = player.health;
    }
  }

  return var_af19f3f09208be90;
}

function private function_c8615c29b189b961(player, var_485fff205aa23008, var_d675baf40c406574, var_f267475281d5704f = 1) {
  if(var_d675baf40c406574) {
    var_d675baf40c406574 delete();
  }

  if(isalive(player)) {
    player setscriptablepartstate("scarab_wwq_fx", "life_drain_off", 0);
  }

  level.var_b23ac8fd1c2b70e6.var_fa1360bbeab603e7 setscriptablepartstate("life_drain", "off");
  level.var_b23ac8fd1c2b70e6.var_e00b1b38507a027 = 0;

  if(var_f267475281d5704f) {
    level notify(#"hash_9a7d49152761071f");
  }
}

function private function_5b4a4714a6b77289(player, var_dc58879cfee40e71) {
  self notify(#"hash_4a844955a3904109");
  self endon(#"hash_4a844955a3904109");
  player.var_20a4a655261f6172 = 0;
  n_damage = 5;
  var_bd11f1adca7f178d = 0;
  var_1fd065c9c2fbe679 = 0;

  if(!isDefined(var_dc58879cfee40e71)) {
    var_dc58879cfee40e71 = 5;
  }

  start_time = gettime();

  if(isalive(player) && player isscriptable()) {
    player setscriptablepartstate("scarab_wwq_fx", "life_drain", 0);
  }

  level.var_b23ac8fd1c2b70e6.var_fa1360bbeab603e7 setscriptablepartstate("life_drain", "on");
  var_485fff205aa23008 = level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.var_485fff205aa23008;
  var_d675baf40c406574 = playfxontagsbetweenclients(utility::getfx("ww_plant_life_drain_beam"), var_485fff205aa23008, "tag_origin", player, "j_spine4");
  var_44268d0bd95ace85 = level.var_b23ac8fd1c2b70e6.var_26e8aa9db02e7109;
  var_485fff205aa23008 playSound(#"hash_4f00a88630a31687");

  while(isalive(player) && !player.inlaststand && level utility::flag("w_p_d_a_orchid")) {
    curr_time = gettime();

    if(utility::time_has_passed(start_time, var_dc58879cfee40e71)) {
      break;
    }

    time_elapsed = curr_time - start_time;
    level function_cdd675c225c4327d(var_44268d0bd95ace85 + time_elapsed / utility::function_4b74c15943231980(5) * 30);

    if(level.var_b23ac8fd1c2b70e6.var_26e8aa9db02e7109 >= 100) {
      level function_c8615c29b189b961(player, var_485fff205aa23008, var_d675baf40c406574, 0);
      level thread function_fbed4d5a0a9b7cfe();
      return;
    }

    dist_sq = distancesquared(player.origin, var_485fff205aa23008.origin);

    if(dist_sq > squared(550)) {
      level function_c8615c29b189b961(player, var_485fff205aa23008, var_d675baf40c406574);
      return;
    }

    if(curr_time - var_bd11f1adca7f178d >= utility::function_4b74c15943231980(0.5)) {
      if(player.health <= n_damage) {
        level function_c8615c29b189b961(player, var_485fff205aa23008, var_d675baf40c406574);
        return;
      }

      player dodamage(n_damage, player.origin, var_485fff205aa23008, var_485fff205aa23008, "MOD_PROJECTILE", undefined, "torso_upper");
      var_bd11f1adca7f178d = curr_time;
      var_1fd065c9c2fbe679++;
    }

    wait 0.05;
  }

  level function_c8615c29b189b961(player, var_485fff205aa23008, var_d675baf40c406574);
}

function private function_7c95b410b6bcc3f1() {
  level endon(#"game_ended");
  self endon(#"zm_quest_step_tracker_showing");
  wait 10;
  self notify(#"splash_before_tracker_timeout");
}

function private function_abec93ff93cd59ff() {
  level endon(#"game_ended");

  iprintlnbold("<dev string:xeb>");

  level namespace_3a4065374e79757b::function_e9fd14ede793ef0d("vine_defend");
  level.var_b23ac8fd1c2b70e6.var_fe5620e942a1ed76 = gettime();
  level function_cdd675c225c4327d(0);
  level function_4f15ee9c0696c9db();
  level.var_b23ac8fd1c2b70e6.var_fa1360bbeab603e7 setscriptablepartstate("fx", "fail");
  level zm_quest::function_fb3af5600f6a9441(3, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f97fd6235be10e93");
  waitframe();
  level thread zm_quest::function_80abdea0cd4c89a7(#"hash_76889bf443d125bb", #"hash_8f84615ebd6df36d");
  utility::delaythread(1, &function_51f12524c830dd09);
}

function private function_fbed4d5a0a9b7cfe(b_skipped, var_97787b06ac7d7c0f) {
  iprintlnbold("<dev string:x100>");

  level namespace_3a4065374e79757b::function_446e6e39d7feeb7c(["zone_sw_temple_sideroom"], #"hash_5c8b4d0052e964ca");
  level namespace_3a4065374e79757b::function_e9fd14ede793ef0d("vine_defend");

  if(!b_skipped) {
    player = level function_1ee83ba3397514ac(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin, 700, 1);

    if(player) {
      player utility::delaythread(4, &function_e7337c56375cb30e, "scarab_scw1_restore_vines_success", #"bc_flavor_player_positive");
    }
  }

  level utility::flag_set("w_s_9_c_spruce");
  level function_4f15ee9c0696c9db(b_skipped);
  level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24 setscriptablepartstate("body", "cleansed");
  level.var_b23ac8fd1c2b70e6.var_fa1360bbeab603e7 setscriptablepartstate("fx", "cleansed");

  foreach(var_d0447f80700893fa in level.var_b23ac8fd1c2b70e6.var_ce709afc89da3cb7) {
    state_name = var_d0447f80700893fa getscriptablepartstate("body");
    var_d0447f80700893fa setscriptablepartstate("body", state_name + "_charged");
  }

  current_round = zm_round_logic::function_c00961f92fc28240();
  var_3c35d5bd581440d9 = level zm_quest::function_b0a5181ebe7bb905() ? 7 : 8;
  var_39962c36b9c1a4e4 = current_round >= var_3c35d5bd581440d9 && !level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05;
  var_3308f73418c43ad2 = zm_quest::function_878e500f7d327f32(#"hash_76889bf443d125bb", #"hash_35331de6580ad19f");

  if((!b_skipped || b_skipped && !var_3308f73418c43ad2.completed) && !var_39962c36b9c1a4e4) {
    level.var_b23ac8fd1c2b70e6.var_984371cb6e3b8853 setscriptablepartstate("fx", "growing");
    level.var_b23ac8fd1c2b70e6.var_984371cb6e3b8853 setscriptablepartstate("audio", "growing");
  }

  level callback::add("on_round_start", &function_f1b761703feb2572);
  level function_3884f55eec09766f();

  if(var_39962c36b9c1a4e4 && !var_97787b06ac7d7c0f) {
    level utility::delaythread(0.5, &function_918691752e8470dd);
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level thread function_ebe81e9a0ad36841();
    return;
  }

  level zm_quest::function_fba942a1cfd85f5d(0, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f97fd6235be10e93");
  level zm_quest::function_fb3af5600f6a9441(0, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f97fd6235be10e93");
}

function private function_ebe81e9a0ad36841() {
  wait 0.6;
  level zm_quest::function_fb3af5600f6a9441(4, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f97fd6235be10e93");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f97fd6235be10e93");
  level zm_quest::function_fb3af5600f6a9441(0, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f97fd6235be10e93");
  level thread function_51f12524c830dd09();
}

function private function_918691752e8470dd() {
  level.var_b23ac8fd1c2b70e6.var_984371cb6e3b8853 setscriptablepartstate("fx", "off");
  level.var_b23ac8fd1c2b70e6.var_984371cb6e3b8853 setscriptablepartstate("audio", "grown");
  level utility::flag_clear("w_c_f_c_i_p_ember");

  if(level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05) {
    level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05 delete();
  }

  level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05 = utility::spawn_model(%"hash_5ab34868ff8ffed5", level.var_b23ac8fd1c2b70e6.var_6d57c1009c61870f, level.var_b23ac8fd1c2b70e6.var_8d5e42ce247650b1);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_4bcd57abae316a12", 0);
  level utility::flag_set("w_f_s_f_t_zephyr");
  level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05 setscriptablepartstate("fx", "on");

  if(level.var_b23ac8fd1c2b70e6.var_a5e2219f0ab8e410) {
    level.var_b23ac8fd1c2b70e6.var_a5e2219f0ab8e410 zm_quest::function_9170db4686f796e2();
  }

  level.var_b23ac8fd1c2b70e6.var_a5e2219f0ab8e410 = zm_quest::function_91f9590e98d57ff6(level.var_b23ac8fd1c2b70e6.var_6d57c1009c61870f, &function_7d3a4c029d37e71a, &function_dd02da8c8d9b628b, "small");
  level notify(#"hash_757e941c21c076e5");
  level utility::delaythread(0.5, &function_51f12524c830dd09);
}

function private function_87b03f10b7d1f37c(var_30e32e2bbba38619 = 1) {
  if(var_30e32e2bbba38619) {
    level.var_b23ac8fd1c2b70e6.var_984371cb6e3b8853 setscriptablepartstate("fx", "despawn");
    level.var_b23ac8fd1c2b70e6.var_984371cb6e3b8853 setscriptablepartstate("audio", "off");
  }

  if(level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05) {
    level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05 setscriptablepartstate("ping", "off");
    level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05 delete();
  }

  if(level.var_b23ac8fd1c2b70e6.var_a5e2219f0ab8e410) {
    level.var_b23ac8fd1c2b70e6.var_a5e2219f0ab8e410 zm_quest::function_9170db4686f796e2();
  }

  level utility::flag_clear("w_c_f_c_i_p_ember");
}

function private function_4f15ee9c0696c9db(b_skipped) {
  level notify(#"hash_98ba81d2960f222f");
  level utility::flag_clear("w_p_d_a_orchid");
  level.var_b23ac8fd1c2b70e6.var_e00b1b38507a027 = 0;

  if(!b_skipped) {
    foreach(player in level.players) {
      if(isalive(player)) {
        player setscriptablepartstate("scarab_wwq_fx", "life_drain_off", 0);
      }
    }
  }

  if(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.var_485fff205aa23008) {
    level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.var_485fff205aa23008 delete();
  }

  if(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.var_485fff205aa23008) {
    level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.var_485fff205aa23008 delete();
  }

  level thread function_fd4347a1e32f3dd1(b_skipped);
}

function private function_fd4347a1e32f3dd1(b_skipped) {
  level endon(#"game_ended");

  if(b_skipped) {
    var_98f467d1c9b0e5d = level.var_b23ac8fd1c2b70e6.var_f55d5d2d3244f47d;
  } else {
    var_98f467d1c9b0e5d = getaiarrayinradius(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin, 650, zm_utility::function_bd2c15d9f0354e97());
    var_98f467d1c9b0e5d = arraycombineunique(var_98f467d1c9b0e5d, level.var_b23ac8fd1c2b70e6.var_f55d5d2d3244f47d);
  }

  foreach(zombie in var_98f467d1c9b0e5d) {
    if(isalive(zombie)) {
      zombie thread function_a48053dd962a908e();
      waitframe();
    }
  }
}

function private function_f1b761703feb2572(params) {
  if(level zm_save::function_1dda3554974a999e()) {
    return;
  }

  current_round = zm_round_logic::function_c00961f92fc28240();
  var_3c35d5bd581440d9 = level zm_quest::function_b0a5181ebe7bb905() ? 7 : 8;

  if(current_round >= var_3c35d5bd581440d9 && !level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05 && !level utility::flag("WW_A_P_IN_USE")) {
    level function_918691752e8470dd();
  }
}

function private function_5763786d82e3c364(player, var_6ca9c18a86eefcf5 = 0) {
  if(level utility::flag("w_c_f_c_i_p_ember")) {
    return;
  }

  if(level utility::flag("WW_A_P_IN_USE")) {
    return;
  }

  if(!level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05) {
    return;
  }

  level utility::flag_set("w_c_f_c_i_p_ember");
  level zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_4bcd57abae316a12", 1);
  player utility::delaythread(4.5, &function_c99b85fe440b3386, "wwq_vo_consume_cosmic_dragonfruit_first_time", "scarab_scw1_consume_cosmic_dragonfruit_first_time");
  level thread function_80ea67ae1394c952(player, var_6ca9c18a86eefcf5);
  level notify(#"hash_e81b3802874b3c03", player);
}

function private function_7d3a4c029d37e71a(player) {
  if(player && player.interactions_disabled) {
    return;
  }

  if(level utility::flag("w_c_f_c_i_p_ember")) {
    return;
  }

  if(!level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05) {
    return;
  }

  if(level utility::flag("WW_A_P_IN_USE")) {
    return;
  }

  level thread function_5763786d82e3c364(player);
}

function private function_dd02da8c8d9b628b(interact, player) {
  if(player && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level utility::flag("w_c_f_c_i_p_ember") || !level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05 || level utility::flag("WW_A_P_IN_USE")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_SCARAB/C_F_E", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_80ea67ae1394c952(player, var_6ca9c18a86eefcf5 = 0) {
  player endon(#"death_or_disconnect");

  if(player.isinlaststand) {
    return;
  }

  if(!var_6ca9c18a86eefcf5) {
    player function_8d1a8002535ac6de();
  }

  level function_bd1c9b9c1bf4e6c9();
  level thread function_bc683f19a6b8fa00(player);

  if(level.var_b23ac8fd1c2b70e6.var_77500ecd839e52e4) {
    level.var_b23ac8fd1c2b70e6.var_77500ecd839e52e4 thread function_241fc123b396130e();
  }

  var_5bfe886b67c1dcf5 = zm_quest::function_878e500f7d327f32(#"hash_76889bf443d125bb", #"hash_90cb42c3585aefad");

  if(!var_5bfe886b67c1dcf5.completed) {
    level thread function_d776625064a36243(player);
  } else {
    level utility::delaythread(3, &function_b7cefc26724c15de);
  }

  if(utility::issharedfuncdefined(#"hash_70e41b7371422b33", #"hash_7471e910ef93eae8")) {
    utility::callsharedfunc(#"hash_70e41b7371422b33", #"hash_7471e910ef93eae8", player);
  }

  if(!var_6ca9c18a86eefcf5) {
    level function_7923fab6efb88aed(player);
    function_a62e9fb7be9ff0a6(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin, 200);
    var_bafbe5848d83214b = utility::spawn_model(%"hash_5ab34868ff8ffed5", level.var_b23ac8fd1c2b70e6.var_6d57c1009c61870f, level.var_b23ac8fd1c2b70e6.var_8d5e42ce247650b1);
    var_bafbe5848d83214b setscriptablepartstate("ping", "off");
    player thread utility::delete_on_death(var_bafbe5848d83214b);
    level utility::delaythread(1.4, &function_87b03f10b7d1f37c, 1);
    waitframe();
    var_f7bf378135491da8 = utility::getStruct("lc_a_p_spawn_parent", "targetname");
    var_6b09216e9456eac9 = function_febc6fe97fa53a90(var_f7bf378135491da8);
    player predictstreamposuntilcleared(var_6b09216e9456eac9.origin);
    var_ce30af25aa59de8b = utility::getStructArray("va_fruit_scene", "targetname");
    var_2d08dd083ea31527 = function_47c86977a18df38b(var_ce30af25aa59de8b, player.origin);
    player function_fd64e7e1aa9e5c71(var_2d08dd083ea31527, 0.25);

    if(var_2d08dd083ea31527.target) {
      player.var_c0539489de2c62bc = utility::getStruct(var_2d08dd083ea31527.target, "targetname");
    } else {
      player.var_c0539489de2c62bc = undefined;
    }

    var_f57c8f1cdfc44be4 = {
      #angles: player.angles, #origin: player.origin
    };

    if(var_2d08dd083ea31527) {
      var_f57c8f1cdfc44be4.origin = var_2d08dd083ea31527.origin;
      var_f57c8f1cdfc44be4.angles = var_2d08dd083ea31527.angles;
    }

    var_f57c8f1cdfc44be4 scene::init([player, var_bafbe5848d83214b], undefined, "sat_cin_zm_vig_scarab_wwq_eat_cosmic_fruit");
    var_78dc209cc5bd82bb = var_f57c8f1cdfc44be4 scene::function_b3c7b792a7a154fa("eat_fruit");
    var_360a7cae396ff42e = 2.5;
    var_2311dfd38c5e93ab = max(var_78dc209cc5bd82bb - 1.5 + 0.1, 0);
    var_edc9d884c076eb9a = max(var_78dc209cc5bd82bb - var_2311dfd38c5e93ab, 0);
    var_4773a5878e3c3af6 = max(var_360a7cae396ff42e - var_edc9d884c076eb9a, 0);
    player playsoundonmovingent(#"hash_6d8636093f93254f");
    player val::set("ww_quest_consume_fruit_warp", "weapon", 0);
    var_f57c8f1cdfc44be4 thread scene::play([player, var_bafbe5848d83214b], "eat_fruit");
    wait var_2311dfd38c5e93ab;
    player val::set("ww_quest_a_p", "round_spawning_ignore_player", 1);
  } else {
    level function_87b03f10b7d1f37c(1);
  }

  level thread function_90a12e7d5e3d7217(player, var_6b09216e9456eac9);

  if(!var_6ca9c18a86eefcf5) {
    wait var_edc9d884c076eb9a;

    if(var_bafbe5848d83214b) {
      var_bafbe5848d83214b delete();
    }
  }

  player utility::delaythread(1, &function_c99b85fe440b3386, "wwq_vo_astral_plane_arrival_first_time", "scarab_scw1_astral_plane_arrival_first_time", #"hash_5212ed7ec42f115a");
  player function_6e2b606f6af78075();

  if(!var_6ca9c18a86eefcf5) {
    wait var_4773a5878e3c3af6;
    player val::reset_all("ww_quest_consume_fruit_warp");
    player utility::delaythread(0.2, &utility::ent_flag_clear, "consume_fruit_scene_in_prog");
  }

  var_26589e418fb5aa0c = utility::getStructArray("nu_a_p_e", "targetname");
  var_8af124eaec5e62b = function_47c86977a18df38b(var_26589e418fb5aa0c, player.origin);
  level.var_b23ac8fd1c2b70e6.var_7ba53ebdc38a4c73 = spawnscriptable(%"hash_a3b29c93f049045", var_8af124eaec5e62b.origin, var_8af124eaec5e62b.angles);
  level.var_b23ac8fd1c2b70e6.var_7ba53ebdc38a4c73 setscriptablepartstate("base", "idle");
  var_b5047dffd83b2ae4 = (20, 60, 100) / 2;
  level.var_b23ac8fd1c2b70e6.var_ea16e7bd7c8a01e8 = spawn("trigger_box", var_8af124eaec5e62b.origin, 0, var_b5047dffd83b2ae4, var_b5047dffd83b2ae4 + (1, 1, 1));
  level.var_b23ac8fd1c2b70e6.var_ea16e7bd7c8a01e8.angles = var_8af124eaec5e62b.angles;
  level thread function_fffbb4206132844f();
  waitframe();
  level function_b20f75e74697d6ea();

  if(!var_5bfe886b67c1dcf5.completed) {
    player thread function_263163501668201e();
  }

  player thread function_62f9b072b7bf8ef1();
  level thread function_f3a8ddd7369998fc(player);
  level thread function_51f12524c830dd09();
}

function private function_62f9b072b7bf8ef1() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_75ff751c366da41a");

  while(true) {
    self clearpredictedstreampos();
    self clearadditionalstreampos();
    self predictstreamposuntilcleared(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin);
    self setadditionalstreamposuntilcleared(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin);
    wait 18;
  }
}

function private function_8d1a8002535ac6de() {
  player = self;
  player setstance("stand", undefined, 1);
  player val::set("ww_quest_consume_fruit_warp", "ignoreme", 1);
  player val::set("ww_quest_consume_fruit_warp", "freezecontrols_allowlook", 1);
  player val::set("ww_quest_consume_fruit_warp", "allow_movement", 0);
  player val::set("ww_quest_consume_fruit_warp", "stance_change", 0);
  player val::set("ww_quest_consume_fruit_warp", "killstreaks", 0);
  player val::set("ww_quest_consume_fruit_warp", "allow_scripted_bgb_use", 0);
  player val::set("ww_quest_consume_fruit_warp", "supers", 0);
  player val::set("ww_quest_consume_fruit_warp", "show_hud", 0);
  player val::set("ww_quest_consume_fruit_warp", "damage", 0);
  player utility::ent_flag_set("consume_fruit_scene_in_prog");
}

function private function_7923fab6efb88aed(var_ef02e316f82dc0b9) {
  a_players = getplayersinradius(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin, 120);

  foreach(player in a_players) {
    if(!isalive(player) || player == var_ef02e316f82dc0b9) {
      continue;
    }

    v_dir = vectorNormalize(player.origin - level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin + (1, 0, 0));
    player knockback(v_dir, 350);
  }
}

function private function_fd64e7e1aa9e5c71(var_5990ce3727e634d1, n_time = 0.25) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_75ff751c366da41a");
  var_3c5fff64000e5ee9 = var_5990ce3727e634d1.origin;
  var_5388156e0227b377 = var_5990ce3727e634d1.angles ?? self getplayerangles();

  if(n_time <= 0) {
    self setOrigin(var_3c5fff64000e5ee9);
    self setplayerangles(var_5388156e0227b377);
    return;
  }

  anchor = spawn("script_origin", var_3c5fff64000e5ee9);
  anchor.angles = var_5388156e0227b377;
  self playerlinktoblend(anchor, undefined, n_time);
  wait n_time;
  self unlink();
  self setOrigin(anchor.origin);
  self setplayerangles(var_5388156e0227b377);
  anchor delete();
}

function private function_bc683f19a6b8fa00(player) {
  level endon(#"game_ended");
  level endon(#"ww_a_p_cleanup_in_progress");
  player utility::waittill_any("last_stand_enter", "death_or_disconnect");
  player utility::function_7c10ea82c1e305b8("scarab_wwq_fx", "off");
  level thread function_d5ddbca43097a0ff();
}

function private function_bd1c9b9c1bf4e6c9() {
  level utility::flag_set("WW_A_P_IN_USE");
  level zone_manager::function_b59ce32b3b1a7b17("zone_ee_ashwoods", 1);

  if(!level callback::exists("special_round_start", &function_ab6df1e4ee184409)) {
    level callback::add("special_round_start", &function_ab6df1e4ee184409);
  }

  if(!isDefined(level.var_b23ac8fd1c2b70e6.var_7dd7c30ebc237df4)) {
    level.var_b23ac8fd1c2b70e6.var_7dd7c30ebc237df4 = throttle::throttle_initialize("ww_astral_projection_throttle", 1);
  }

  level.var_b23ac8fd1c2b70e6.var_ba94d7dcbaa92bfb = level.var_a52fc6524d39e8e9;
  level.var_a52fc6524d39e8e9 = &function_cdb04089157cc0e9;
}

function private function_cdb04089157cc0e9() {
  var_62d8d6b7a834f3c4 = 0;

  foreach(player in level.players) {
    if(isalive(player) && !player utility::ent_flag("WW_PLAYER_IN_A_P_SPACE")) {
      var_62d8d6b7a834f3c4 = 1;
      break;
    }
  }

  if(!var_62d8d6b7a834f3c4) {
    return namespace_af5a2e4a7277c1d::function_c107082b3aabba7d("zone_ee_ashwoods");
  }
}

function private function_d776625064a36243(player) {
  player endon(#"exit_astral_projection");
  player endon(#"death_or_disconnect");
  level.var_b23ac8fd1c2b70e6.var_c2740b15b8d89540 = [];
  level.var_b23ac8fd1c2b70e6.var_d4c029c55e977dc7 = [];
  level.var_b23ac8fd1c2b70e6.var_2525db782c51cf5e = [];
  level.var_b23ac8fd1c2b70e6.var_858df476a878f27e = [];
  var_a65a556e144e8c0b = utility::getStructArray("to_a_p_zombie_spawn", "targetname");

  foreach(spawner in var_a65a556e144e8c0b) {
    var_4ee9a0987287d10f = 0;

    while(!var_4ee9a0987287d10f) {
      var_50e48382a36fbea8 = zm_utility::function_2453a16ad4a092f8(1);

      if(var_50e48382a36fbea8 > 0) {
        var_4ee9a0987287d10f = zm_utility::function_922d522db5f1ceda(var_50e48382a36fbea8, ["normal"]);
      } else {
        break;
      }

      waitframe();
    }

    switch (spawner.script_noteworthy) {
      case #"hash_8cdaf2e4ecfe5b51":
        var_29a775fd82798509 = level.var_b23ac8fd1c2b70e6.var_c2740b15b8d89540;
        break;
      case #"hash_2ac140ce3b5ea398":
        var_29a775fd82798509 = level.var_b23ac8fd1c2b70e6.var_d4c029c55e977dc7;
        break;
      case #"hash_2138826c1b3287cb":
        var_29a775fd82798509 = level.var_b23ac8fd1c2b70e6.var_2525db782c51cf5e;
        break;
      default:
        assertmsg("<dev string:x116>");
        break;
    }

    zombie = function_54d1adbb85f0d5ca("sat_spawner_zombie_base_zm_firefly_sunken", spawner, zm_utility::get_round_number() + 3, var_29a775fd82798509);

    if(zombie) {
      zombie function_379568c470a98fe3();
    }
  }

  level thread function_5dadcbaf52771ce2(player);
  level function_20b87bfa1e8b6121(player);
}

function private function_5dadcbaf52771ce2(player) {
  level endon(#"game_ended");
  level endon(#"ww_a_p_cleanup_in_progress");
  level endon(#"hash_e556220fb37faf9b");
  player endon(#"exit_astral_projection");
  player endon(#"death_or_disconnect");

  while(true) {
    if(level utility::flag("w_a_p_r_s_vault")) {
      return;
    }

    if(function_966d71532f7249ec() <= 0) {
      level thread function_41efc24a257f3c3d();
      return;
    }

    wait 1;
  }
}

function private function_966d71532f7249ec() {
  level.var_b23ac8fd1c2b70e6.var_c2740b15b8d89540 = utility::function_8391781ea0784541(level.var_b23ac8fd1c2b70e6.var_c2740b15b8d89540);
  level.var_b23ac8fd1c2b70e6.var_d4c029c55e977dc7 = utility::function_8391781ea0784541(level.var_b23ac8fd1c2b70e6.var_d4c029c55e977dc7);
  level.var_b23ac8fd1c2b70e6.var_2525db782c51cf5e = utility::function_8391781ea0784541(level.var_b23ac8fd1c2b70e6.var_2525db782c51cf5e);
  level.var_b23ac8fd1c2b70e6.var_858df476a878f27e = utility::function_8391781ea0784541(level.var_b23ac8fd1c2b70e6.var_858df476a878f27e);
  return level.var_b23ac8fd1c2b70e6.var_c2740b15b8d89540.size + level.var_b23ac8fd1c2b70e6.var_d4c029c55e977dc7.size + level.var_b23ac8fd1c2b70e6.var_2525db782c51cf5e.size + level.var_b23ac8fd1c2b70e6.var_858df476a878f27e.size;
}

function private function_20b87bfa1e8b6121(player) {
  player endon(#"death_or_disconnect");
  player endon(#"exit_astral_projection");
  var_f3ffbcf817464228 = [];

  if(level utility::flag("w_a_p_b_s_h_meadow")) {
    var_f3ffbcf817464228 = arraycombine(var_f3ffbcf817464228, level.var_b23ac8fd1c2b70e6.var_2525db782c51cf5e);
  }

  if(level utility::flag("w_a_p_str_s_h_summit")) {
    var_f3ffbcf817464228 = arraycombine(var_f3ffbcf817464228, level.var_b23ac8fd1c2b70e6.var_d4c029c55e977dc7);
  }

  if(level utility::flag("w_a_p_s_s_h_lagoon")) {
    var_f3ffbcf817464228 = arraycombine(var_f3ffbcf817464228, level.var_b23ac8fd1c2b70e6.var_c2740b15b8d89540);
  }

  if(var_f3ffbcf817464228.size <= 0) {
    return;
  }

  foreach(zombie in var_f3ffbcf817464228) {
    zombie function_72443dc748c4ac15();
    zombie val::set("ww_quest_a_p", "ignoreall", 1);
  }

  level.var_b23ac8fd1c2b70e6.var_29f7f959f6d0023e = var_f3ffbcf817464228;

  if(!isDefined(level.var_b23ac8fd1c2b70e6.var_6de1434eff82d34d)) {
    level.var_b23ac8fd1c2b70e6.var_6de1434eff82d34d = throttle::throttle_initialize("ww_astral_projection_zombie_attack", 1);
  }

  while(true) {
    foreach(zombie in level.var_b23ac8fd1c2b70e6.var_29f7f959f6d0023e) {
      if(isalive(zombie) && distancesquared(player.origin, zombie.origin) <= squared(200)) {
        level function_aff3e95738ad05e0(zombie);
        break;
      }
    }

    utility::array_removedead_or_dying(level.var_b23ac8fd1c2b70e6.var_29f7f959f6d0023e);

    if(level.var_b23ac8fd1c2b70e6.var_29f7f959f6d0023e.size <= 0) {
      return;
    }

    level throttle::throttle_wait_in_queue(level.var_b23ac8fd1c2b70e6.var_6de1434eff82d34d);
    waitframe();
  }
}

function private function_aff3e95738ad05e0(zombie) {
  var_995c5b99dafcaf0c = function_13d04d50da223079(zombie);

  foreach(var_57c067c06ecb4ec8 in var_995c5b99dafcaf0c) {
    var_57c067c06ecb4ec8 val::reset_all("ww_quest_a_p");
    level.var_b23ac8fd1c2b70e6.var_29f7f959f6d0023e = arrayremove(level.var_b23ac8fd1c2b70e6.var_29f7f959f6d0023e, var_57c067c06ecb4ec8);
  }
}

function private function_13d04d50da223079(zombie) {
  if(arraycontains(level.var_b23ac8fd1c2b70e6.var_2525db782c51cf5e, zombie)) {
    return level.var_b23ac8fd1c2b70e6.var_2525db782c51cf5e;
  }

  if(arraycontains(level.var_b23ac8fd1c2b70e6.var_d4c029c55e977dc7, zombie)) {
    return level.var_b23ac8fd1c2b70e6.var_d4c029c55e977dc7;
  }

  if(arraycontains(level.var_b23ac8fd1c2b70e6.var_c2740b15b8d89540, zombie)) {
    return level.var_b23ac8fd1c2b70e6.var_c2740b15b8d89540;
  }
}

function private function_379568c470a98fe3() {
  zombie = self;
  zombie.var_65de3f7c461c1611 = 1;
  zombie._blackboard.var_dd1cb4e12c4c12d2 = -1;
  zombie._blackboard.var_8d34ab856208146f = 200;
  zombie.var_7ee152b43c7188e1 = 1;
  zombie setscriptablepartstate("scarab_wwq", "idle");
  zombie val::set("ww_quest_a_p", "ignoreall", 1);
  zombie val::set("ww_quest_a_p", "damage", 0);
  zombie val::set("ww_quest_a_p", "show_healthbar", 0);
  zombie val::set("ww_quest_a_p", "ignoreme", 1);
  zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("sprint" == "super_sprint" || "sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "sprint" == "sprint" ? "run" : "sprint", "wwq_spawn", 6);
  zombie zombie_utils::function_dfae6a5bd222c586(&function_359d86998a043710);
}

function private function_e094dc6f02704e8c(player, var_284dd4a2d8657560) {
  player endon(#"exit_astral_projection");
  player endon(#"death_or_disconnect");

  if(!isalive(player)) {
    return;
  }

  var_dd2f44338c0d54dc = utility::array_removedead_or_dying(level.var_b23ac8fd1c2b70e6.var_858df476a878f27e);
  var_6c8cc65363a0b920 = 5 - var_dd2f44338c0d54dc.size;

  for(i = 0; i < var_6c8cc65363a0b920; i++) {
    var_4ee9a0987287d10f = 0;

    while(true) {
      var_50e48382a36fbea8 = zm_utility::function_2453a16ad4a092f8(1);

      if(var_50e48382a36fbea8 > 0) {
        var_4ee9a0987287d10f = zm_utility::function_922d522db5f1ceda(var_50e48382a36fbea8, ["normal"]);
      }

      if(var_50e48382a36fbea8 > 0 && !var_4ee9a0987287d10f) {
        waitframe();
        continue;
      }

      spawners = zone_spawner::function_20c574a6ba7cc5c6(["zone_ee_ashwoods"], "zombie_base");

      if(!isDefined(spawners) || spawners.size <= 0) {
        waitframe();
        continue;
      }

      spawner = utility::array_random(spawners);
      var_aa7147cdf545a162 = distancesquared(player.origin, spawner.origin);

      if(var_aa7147cdf545a162 > squared(800)) {
        waitframe();
        continue;
      }

      if(spawner) {
        break;
      }

      waitframe();
    }

    zombie = function_54d1adbb85f0d5ca(var_284dd4a2d8657560, spawner, zm_utility::get_round_number() + 3, level.var_b23ac8fd1c2b70e6.var_858df476a878f27e);

    if(zombie) {
      zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("sprint" == "super_sprint" || "sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "sprint" == "sprint" ? "run" : "sprint", "wwq_spawn", 6);
      zombie function_c0b1d35bc1be7a69();
    }

    wait 0.5;
  }
}

function function_c0b1d35bc1be7a69() {
  zombie = self;
  zombie.var_65de3f7c461c1611 = 1;
  zombie.var_7ee152b43c7188e1 = 1;
  zombie setscriptablepartstate("scarab_wwq", "attacking");
  zombie zombie_utils::function_dfae6a5bd222c586(&function_359d86998a043710);
  zombie val::set("ww_quest_a_p", "show_healthbar", 0);
}

function private function_359d86998a043710(params) {
  damage = params.idamage;

  if(isPlayer(params.eattacker) && level.var_b23ac8fd1c2b70e6.var_29f7f959f6d0023e && arraycontains(level.var_b23ac8fd1c2b70e6.var_29f7f959f6d0023e, self)) {
    level function_aff3e95738ad05e0(self);
  }

  if(self.var_65de3f7c461c1611 && val::get("damage") && self.aicategory != "elite") {
    if(damage >= self.health && (params.smeansofdeath == "MOD_RIFLE_BULLET" || params.smeansofdeath == "MOD_PISTOL_BULLET")) {
      thread function_e42c1de3165e461f(params);
    }
  }

  return damage;
}

function private function_e42c1de3165e461f(params) {
  if(!self.var_4e2cae13b6ec94fc) {
    self.var_4e2cae13b6ec94fc = 1;
    val::set("ap_zombie_shield", "damageshield", 1);
    val::set("ap_zombie_shield", "allow_brot", 0);
    val::set("ap_zombie_shield", "ignoreall", 1);
    self function_e8726d980fa12944();
    utility::function_7c10ea82c1e305b8("base", "base_off");
    utility::function_7c10ea82c1e305b8("simple_dissolve", "fade_out");
    utility::function_7c10ea82c1e305b8("scarab_wwq", "despawn");
    thread function_a92715d9ef8eeb80();
    effect_slow::slow("fog", 0.01, 100);
    callback::callback(#"hash_31a3aff6c85c746a", params);
    wait 0.4;

    if(isalive(self)) {
      self.nocorpse = 1;
      self.var_b6fba264632f0984 = "scarab_fade";
    }

    waitframe();

    if(isalive(self)) {
      val::reset("ap_zombie_shield", "damageshield");
      self kill(params.vpoint, params.eattacker, params.einflictor, params.smeansofdeath, params.objweapon);
    }

    utility::array_removedead_or_dying(level.var_b23ac8fd1c2b70e6.var_c2740b15b8d89540);
    utility::array_removedead_or_dying(level.var_b23ac8fd1c2b70e6.var_d4c029c55e977dc7);
    utility::array_removedead_or_dying(level.var_b23ac8fd1c2b70e6.var_2525db782c51cf5e);
  }
}

function function_a92715d9ef8eeb80() {
  self endon(#"death");
  var_1dadec86cf0cbb73 = utility::ent_flag("cryofreeze_active") || status_effects::function_98e705c3c729bbbc("frost_blast") || status_effects::function_98e705c3c729bbbc("frost_blast_frozen");
  var_929e7931e2e757a8 = status_effects::function_98e705c3c729bbbc("burn");

  if(var_1dadec86cf0cbb73) {
    wait 0.1;
    utility::function_7c10ea82c1e305b8("frozen", "frozen_off");
    utility::function_7c10ea82c1e305b8("cryofreeze", "cryofreeze_shatter");
  }

  if(var_929e7931e2e757a8) {
    wait 0.1;
    utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
    utility::function_7c10ea82c1e305b8("burned", "burned_off");
  }
}

function private function_b41dedcc915732d1(player, var_37e319e8f847aa98, var_284dd4a2d8657560 = "sat_spawner_zombie_base_zm_firefly_sunken") {
  foreach(zombie in var_37e319e8f847aa98) {
    if(isalive(zombie)) {
      zombie function_72443dc748c4ac15();
    }
  }

  level thread function_e094dc6f02704e8c(player, var_284dd4a2d8657560);
}

function private function_72443dc748c4ac15() {
  val::reset_all("ww_quest_a_p");
  self setscriptablepartstate("scarab_wwq", "attacking");
  val::set("ww_quest_a_p", "show_healthbar", 0);
}

function private function_6e2b606f6af78075() {
  utility::ent_flag_set("WW_PLAYER_IN_A_P_SPACE");
  self.var_896ba90a1f08dc45 = 1;
  self.var_3edb080f749fcb9c = 1;

  if(self.var_819dfee5ff9a56d6) {
    namespace_baeab8c4ae88f2f::function_24702cb9e8d5e4ff();
  }

  self setscriptablepartstate("scarab_wwq_fx", "astral_projection_on", 0);
  player::hideminimap(1);
  pbgpostfxbundlestart(self, %"cer_zm_ruby_echoes_cave");
  val::set("ww_quest_a_p", "show_hud", 0);
  val::set("ww_quest_a_p", "killstreaks", 0);
  val::set("ww_quest_a_p", "round_spawning_ignore_player", 1);
  val::set("ww_quest_a_p", "show_compass", 0);
  val::set("ww_quest_a_p", "enable_nuke_flash_and_sound", 0);
  self.var_421f03224b430b6e = self.var_6b5c16c263b6b7ac;
  self.var_6b5c16c263b6b7ac = 1;
  function_7f332a44b75c254d(1);
  level musicbank_utility::function_5aca66c390aa347d(self, #"hash_70e41b7371422b33");

  if(!level.var_b23ac8fd1c2b70e6.completed) {
    self setclientomnvar("ui_show_quest_ui_nohud", 1);
  }

  if(level utility::flag("show_hud_for_t1")) {
    self setclientomnvar("ui_show_quest_ui_nohud", 1);
  }

  self sethidenameplate(1);
  self function_66dc8b6ae969f66d(1);

  if(level utility::flag("its_raining")) {
    if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_efe074ec11372361")) {
      utility::callsharedfunc(#"scarab_rain", #"hash_efe074ec11372361");
    }
  }

  zm_round_spawning::function_4ac257955c0b5c16(0);

  if(utility::ent_flag("is_usurped_power_grabbed")) {
    self notify(#"equip_finished_with_deploy_weapon");
  }

  self.var_18b16b62bdc6de6c = ["zone_ee_ashwoods"];
}

function private function_e69097e7d69abde0() {
  utility::ent_flag_clear("WW_PLAYER_IN_A_P_SPACE");
  self.var_896ba90a1f08dc45 = undefined;
  self.var_3edb080f749fcb9c = undefined;
  utility::ent_flag_clear("w_a_p_v_i_p_garnet");
  self setscriptablepartstate("scarab_wwq_fx", "off", 0);
  val::reset_all("ww_quest_a_p");
  val::reset_all("ww_quest_a_p_vision");
  val::reset_all("ww_quest_a_p_vision_exit_grace");
  val::reset_all("ww_quest_consume_fruit_warp");
  val::reset_all("ww_astral_projection_weapons");

  if(!isDefined(self.defaultbasefov)) {
    self.defaultbasefov = getdvarfloat(@ "cg_targetbasefov", 65);
  }

  self modifybasefov(self.defaultbasefov, 0.2);
  self lerpfovscalefactor(1, 0);
  player::showminimap();
  self.var_6b5c16c263b6b7ac = self.var_421f03224b430b6e;
  self setclientomnvar("ui_show_quest_ui_nohud", 0);
  function_7f332a44b75c254d(0);
  level musicbank_utility::function_4f253fd35ec68cbc(self, #"hash_70e41b7371422b33");
  pbgpostfxbundleend(self, %"cer_zm_ruby_echoes_cave");
  pbgpostfxbundleend(self, %"cer_zm_ruby_echoes_cave_intense");

  foreach(zombie in level.var_89dcfbd19d153b27) {
    zombie visiblesolid();
  }

  level.var_89dcfbd19d153b27 = undefined;
  self sethidenameplate(0);
  self function_66dc8b6ae969f66d(0);
  self.var_18b16b62bdc6de6c = undefined;
  utility::delaythread(2, &function_d5ae644cf3d561ed);

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466)) {
    objidpoolmanager::objective_playermask_addshowplayer(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466, self);
  }
}

function private function_7f332a44b75c254d(var_f1fbc291f2430b1e) {
  self setclientomnvar("ui_zm_is_bear_attack_quest", var_f1fbc291f2430b1e);
}

function private function_d5ae644cf3d561ed() {
  if(zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number())) {
    thread zm_round_spawning::function_4ac257955c0b5c16(1);
  }

  if(level utility::flag("its_raining")) {
    if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_bd3ce90cea3f86b5")) {
      utility::callsharedfunc(#"scarab_rain", #"hash_bd3ce90cea3f86b5");
    }
  }
}

function private function_ab6df1e4ee184409(params) {
  waitframe();

  foreach(player in level.players) {
    if(player utility::ent_flag("WW_PLAYER_IN_A_P_SPACE")) {
      if(level utility::flag("its_raining")) {
        if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_efe074ec11372361")) {
          player utility::callsharedfunc(#"scarab_rain", #"hash_efe074ec11372361");
        }
      }

      player zm_round_spawning::function_4ac257955c0b5c16(0);
    }
  }
}

function private function_febc6fe97fa53a90(var_7d0b87ba8e54a0cd) {
  var_cf0222aa09755780 = utility::getStructArray(var_7d0b87ba8e54a0cd.target, "targetname");
  return utility::array_random(var_cf0222aa09755780);
}

function private function_83378f709aa6acc2(s_destination, var_8fe1f7ea2a48784f = 0) {
  var_38ac55b4754e4d1c = function_febc6fe97fa53a90(s_destination);
  function_67663890f9cd3e20(var_38ac55b4754e4d1c.origin, var_38ac55b4754e4d1c.angles, var_8fe1f7ea2a48784f);
}

function private function_90a12e7d5e3d7217(player, var_36f05171f3c6350f = undefined) {
  player endon(#"death_or_disconnect");

  if(!var_36f05171f3c6350f) {
    var_f7bf378135491da8 = utility::getStruct("lc_a_p_spawn_parent", "targetname");
    var_36f05171f3c6350f = function_febc6fe97fa53a90(var_f7bf378135491da8);
  }

  player function_67663890f9cd3e20(var_36f05171f3c6350f.origin, var_36f05171f3c6350f.angles, 1, 1);
}

function private function_c3cb4a0aef80c167(player, var_cebe4ce3dd95d4ba, var_6f8e3abf6f6573b8) {
  if(!isalive(player)) {
    return;
  }

  origin = var_cebe4ce3dd95d4ba;
  angles = var_6f8e3abf6f6573b8;
  clone = spawn("script_model", origin);
  clone.angles = angles;
  player_collision = spawnscriptable(%"hash_29cdbd46e2992da7", origin, angles);
  player_collision setscriptablepartstate("body", "player_collision");
  clone function_ce21f4102d5d17f6(player.operatorcustomization.skinref, %"super_combat_hologram_aether_shadow_clone");
  clone setscriptablepartstate("fx", "on");
  player thread utility::delete_on_death(clone);
  clone hide();
  clone.var_12aadf5d8bbfdafd = createnavobstaclebybounds(clone.origin, (25, 25, 100), clone.angles);
  level.var_b23ac8fd1c2b70e6.var_9ec936076b99c433 = {
    #var_809ddb0fb4031d86: player_collision, #angles: clone.angles, #origin: clone.origin, #ent: clone
  };
  player thread function_30d7480a42f00cd3();
}

function private function_30d7480a42f00cd3() {
  player = self;
  player endon(#"death_or_disconnect");
  clone = level.var_b23ac8fd1c2b70e6.var_9ec936076b99c433.ent;
  clone endon(#"death");
  var_c78ffcdb53abd5a5 = {
    #script_scenescriptbundle: "sat_cin_zm_vig_scarab_wwq_eat_cosmic_fruit"};
  var_4c9ed21222befad0 = var_c78ffcdb53abd5a5 scene::function_b3c7b792a7a154fa("hallucination_loop");
  player utility::ent_flag_wait("WW_PLAYER_IN_A_P_SPACE");
  clone show();

  while(player utility::ent_flag("WW_PLAYER_IN_A_P_SPACE") && clone) {
    clone scriptmodelplayanim("ch_cin_zm_vig_scarab_wwq_eat_cosmic_fruit_hallucinate_plyr");
    wait var_4c9ed21222befad0 > 0 ? var_4c9ed21222befad0 : 1;
  }
}

function private function_c53246740ce88066() {
  if(!level.var_b23ac8fd1c2b70e6.var_9ec936076b99c433) {
    return;
  }

  var_96397e25a97b5e0e = level.var_b23ac8fd1c2b70e6.var_9ec936076b99c433;
  clone = var_96397e25a97b5e0e.ent;

  if(clone.var_12aadf5d8bbfdafd) {
    destroynavobstacle(clone.var_12aadf5d8bbfdafd);
  }

  if(clone) {
    clone delete();
  }

  if(level.var_b23ac8fd1c2b70e6.var_9ec936076b99c433.var_809ddb0fb4031d86) {
    level.var_b23ac8fd1c2b70e6.var_9ec936076b99c433.var_809ddb0fb4031d86 freescriptable();
    level.var_b23ac8fd1c2b70e6.var_9ec936076b99c433 = undefined;
  }
}

function private function_67663890f9cd3e20(v_origin, v_angles, var_8fe1f7ea2a48784f = 0, var_78cd17a97664a701 = 0) {
  self endon(#"death_or_disconnect");
  self notify(#"hash_75ff751c366da41a");
  val::set("ww_quest_a_p_teleport", "mantle", 0);

  if(var_78cd17a97664a701) {
    level.var_b23ac8fd1c2b70e6.var_f9e1c104c8edb0bf = {
      #angles: v_angles, #origin: v_origin
    };
    self setadditionalstreamposuntilcleared(v_origin);
  }

  if(!isDefined(self.defaultbasefov)) {
    self.defaultbasefov = getdvarfloat(@ "cg_targetbasefov", 65);
  }

  utility::function_32b24db3127bff40("scarab_ap_teleport_fx", "warm_up");
  self modifybasefov(self.defaultbasefov * 1.3, 0.75);
  wait 0.75;
  self modifybasefov(self.defaultbasefov * 0.7, 0.75);
  wait 0.75;
  utility::function_32b24db3127bff40("scarab_ap_teleport_fx", "warp");
  var_cebe4ce3dd95d4ba = self.origin;
  var_6f8e3abf6f6573b8 = self getplayerangles();
  playFX(utility::getfx("ww_warp_astral_plane_3p"), self.origin);
  playworldsound(self.origin + (0, 0, 75), #"evt_player_teleport_out");
  self setOrigin(v_origin);

  if(isDefined(v_angles)) {
    self setplayerangles(v_angles);
  }

  self modifybasefov(self.defaultbasefov, 1);
  playFX(utility::getfx("ww_warp_astral_plane_3p"), v_origin);
  playworldsound(v_origin + (0, 0, 75), #"evt_player_teleport_out");

  if(var_8fe1f7ea2a48784f) {
    level utility::delaythread(0.05, &function_c3cb4a0aef80c167, self, var_cebe4ce3dd95d4ba, var_6f8e3abf6f6573b8);
  }

  level utility::delaythread(0.1, &function_c2bde7c7cd0b3ee1, v_origin);
  wait 1;
  utility::function_32b24db3127bff40("scarab_ap_teleport_fx", "off");
  self clearadditionalstreampos();
  val::reset_all("ww_quest_a_p_teleport");
}

function private function_c2bde7c7cd0b3ee1(v_origin) {
  if(isalive(self) && distancesquared(self.origin, v_origin) > squared(5)) {
    self setOrigin(v_origin);
  }
}

function private function_f3a8ddd7369998fc(player) {
  level endon(#"ww_a_p_cleanup_in_progress");
  player endon(#"death_or_disconnect");
  player endon(#"exit_astral_projection");
  level endon(#"hash_e556220fb37faf9b");
  level.var_b23ac8fd1c2b70e6.var_b8e06220e1014427 = 120;
  start_time = gettime();
  var_ce74fa86b4e1ada3 = 0;

  while(true) {
    wait 1;
    time_elapsed = gettime() - start_time;
    timeout_ms = utility::function_4b74c15943231980(getdvarint(@ "hash_1ecec00fec3c4467", int(level.var_b23ac8fd1c2b70e6.var_b8e06220e1014427)));

    if(player utility::ent_flag("WW_PLAYER_IN_A_P_SPACE") && level.var_b23ac8fd1c2b70e6.var_f9e1c104c8edb0bf) {
      zone = player zone_manager::get_current_zone();

      if(zone.zone_name != "zone_ee_ashwoods") {
        player setOrigin(level.var_b23ac8fd1c2b70e6.var_f9e1c104c8edb0bf.origin);
      }
    }

    if(getdvarint(@ "hash_e389d84cc8b09cf4", 0)) {
      iprintlnbold("<dev string:x145>");

      continue;
    }

    if(!var_ce74fa86b4e1ada3 && time_elapsed >= timeout_ms - utility::function_4b74c15943231980(5) && !player utility::ent_flag("w_a_p_v_i_p_garnet") && !player utility::ent_flag("twins_ee_game_active")) {
      player utility::function_32b24db3127bff40("scarab_ap_teleport_fx", "warning");
      var_ce74fa86b4e1ada3 = 1;
    }

    if(time_elapsed >= timeout_ms && !player utility::ent_flag("w_a_p_v_i_p_garnet") && !player utility::ent_flag("twins_ee_game_active")) {
      iprintlnbold("<dev string:x174>");

      level thread function_d5ddbca43097a0ff();
      return;
    }

    if(player utility::ent_flag("w_a_p_v_i_p_garnet")) {
      player utility::function_adae3a467e19ce3("w_a_p_v_i_p_garnet");
      wait 5;
    }
  }
}

function private function_fffbb4206132844f() {
  level endon(#"ww_a_p_cleanup_in_progress");
  level.var_b23ac8fd1c2b70e6.var_ea16e7bd7c8a01e8 endon(#"death");

  while(true) {
    level.var_b23ac8fd1c2b70e6.var_ea16e7bd7c8a01e8 waittill(#"trigger", player);

    if(!isPlayer(player) || !isalive(player)) {
      continue;
    }

    if(!player utility::ent_flag("WW_PLAYER_IN_A_P_SPACE")) {
      continue;
    }

    if(player utility::ent_flag("w_a_p_v_i_p_garnet")) {
      continue;
    }

    level thread function_d5ddbca43097a0ff();
    return;
  }
}

function function_d5ddbca43097a0ff(var_99064b9592368173) {
  level endon(#"game_ended");

  if(level utility::flag("ww_a_p_cleanup_in_progress") || !level utility::flag("WW_A_P_IN_USE")) {
    return;
  }

  level utility::flag_set("ww_a_p_cleanup_in_progress");

  if(utility::issharedfuncdefined(#"hash_70e41b7371422b33", #"hash_398ed0d3c1d71a38")) {
    utility::callsharedfunc(#"hash_70e41b7371422b33", #"hash_398ed0d3c1d71a38");
  }

  foreach(player in level.players) {
    if(isalive(player) && player utility::ent_flag("WW_PLAYER_IN_A_P_SPACE")) {
      level thread function_69cd274b8fcf956f(player, var_99064b9592368173);
    }
  }

  wait 1.5;
  level function_c7b3cc5d4daf663();
  level function_aedf6546d4a7a2();
  wait 1;

  if(level.var_b23ac8fd1c2b70e6.var_7ba53ebdc38a4c73) {
    level.var_b23ac8fd1c2b70e6.var_7ba53ebdc38a4c73 freescriptable();
  }

  if(level.var_b23ac8fd1c2b70e6.var_ea16e7bd7c8a01e8) {
    level.var_b23ac8fd1c2b70e6.var_ea16e7bd7c8a01e8 delete();
  }

  level.var_a52fc6524d39e8e9 = level.var_b23ac8fd1c2b70e6.var_ba94d7dcbaa92bfb;
  level function_c53246740ce88066();
  level utility::flag_clear("ww_a_p_cleanup_in_progress");
  level notify(#"hash_a4cefdbdb8534cf0");
  level thread function_51f12524c830dd09();
}

function private function_aedf6546d4a7a2() {
  level utility::flag_clear("WW_A_P_IN_USE");
  level utility::flag_clear("w_a_p_r_s_vault");
  level.var_b23ac8fd1c2b70e6.var_f9e1c104c8edb0bf = undefined;
  level zone_manager::function_b59ce32b3b1a7b17("zone_ee_ashwoods", 0);

  if(level callback::exists("special_round_start", &function_ab6df1e4ee184409)) {
    level callback::remove("special_round_start", &function_ab6df1e4ee184409);
  }
}

function private function_69cd274b8fcf956f(player, var_99064b9592368173) {
  player endon(#"death_or_disconnect");
  player notify(#"exit_astral_projection");

  if(var_99064b9592368173) {
    var_eca0c6c4c27015f = var_99064b9592368173;
  } else if(player.var_c0539489de2c62bc) {
    var_eca0c6c4c27015f = player.var_c0539489de2c62bc;
  } else if(level.var_b23ac8fd1c2b70e6.var_9ec936076b99c433) {
    var_eca0c6c4c27015f = {
      #angles: level.var_b23ac8fd1c2b70e6.var_9ec936076b99c433.angles, #origin: level.var_b23ac8fd1c2b70e6.var_9ec936076b99c433.origin
    };
  }

  if(var_eca0c6c4c27015f) {
    player thread function_67663890f9cd3e20(var_eca0c6c4c27015f.origin, var_eca0c6c4c27015f.angles);
  } else {
    var_26462c020d370d71 = utility::getStruct("vt_a_p_end_spawn_parent", "targetname");
    player thread function_83378f709aa6acc2(var_26462c020d370d71);
  }

  player playlocalsound(#"hash_4e14ee5c47d5c772");
  wait 1.5;
  player function_e69097e7d69abde0();
  level function_bc0bd512e7665b79(player);
  level function_c53246740ce88066();
  player val::set("ap_warped_out_grace_period", "ignoreme", 1);
  wait 1;

  if(isalive(player)) {
    player clearpredictedstreampos();
    player notify(#"finished_exit_astral_projection");
  }

  player utility::delaythread(6, &val::reset_all, "ap_warped_out_grace_period");
}

function function_c7b3cc5d4daf663() {
  var_dc802d68a24bc4ff = function_43497cf318c703b5();

  foreach(zombie in var_dc802d68a24bc4ff) {
    if(isalive(zombie)) {
      zombie.nocorpse = 1;
      zombie thread function_a48053dd962a908e(0);
      waitframe();
    }
  }
}

function function_43497cf318c703b5() {
  a_zombies = level.var_b23ac8fd1c2b70e6.var_c2740b15b8d89540;
  a_zombies = arraycombineunique(a_zombies, level.var_b23ac8fd1c2b70e6.var_d4c029c55e977dc7);
  a_zombies = arraycombineunique(a_zombies, level.var_b23ac8fd1c2b70e6.var_2525db782c51cf5e);
  a_zombies = arraycombineunique(a_zombies, level.var_b23ac8fd1c2b70e6.var_858df476a878f27e);
  a_zombies = arraycombineunique(a_zombies, level.var_b23ac8fd1c2b70e6.var_a65c4a1c47029a88);
  return a_zombies;
}

function private function_da2567008371ded8(player) {
  if(level utility::flag("w_s_10_p_1_c_comet") && level utility::flag("w_s_10_p_3_c_cinder") && level utility::flag("w_s_10_p_2_c_marble")) {
    if(level zm_quest::function_b0a5181ebe7bb905()) {
      player setclientomnvar("ui_show_quest_ui_nohud", 0);
    }

    level utility::delaythread(3, &function_63e5f8dcb995ab33, player);
  }
}

function private function_63e5f8dcb995ab33(player) {
  if(isalive(player)) {
    player utility::function_32b24db3127bff40("scarab_ap_teleport_fx", "warning");
  }

  level utility::delaythread(5, &function_d5ddbca43097a0ff);
}

function private function_808f3f47c71c0799(player) {
  return player getscriptablepartstate("scarab_ap_teleport_fx") == "warning";
}

function private function_263163501668201e() {
  self endon(#"death_or_disconnect");
  self endon(#"exit_astral_projection");
  level endon(#"hash_e556220fb37faf9b");
  level endon(#"ww_a_p_cleanup_in_progress");

  if(level utility::flag("w_a_p_s_s_h_lagoon") && level utility::flag("w_a_p_b_s_h_meadow")) {
    return;
  }

  var_8edd216e7f09987d = utility::getStruct("s_p_v_t", "targetname");

  while(true) {
    if(!level utility::flag("w_a_p_s_s_h_lagoon") && !function_808f3f47c71c0799(self)) {
      if(distancesquared(self.origin, level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa.origin) <= squared(90)) {
        var_83fc378ec1663686 = anglesToForward(var_8edd216e7f09987d.angles);
        var_83fc378ec1663686 = (var_83fc378ec1663686[0], var_83fc378ec1663686[1], 0);
        vec_to_player = vectornormalize2(self.origin - var_8edd216e7f09987d.origin);

        if(vectordot(var_83fc378ec1663686, vec_to_player) >= cos(180)) {
          thread function_fe66c989eabff107();
        }
      }
    }

    level throttle::throttle_wait_in_queue(level.var_b23ac8fd1c2b70e6.var_7dd7c30ebc237df4);

    if(!level utility::flag("w_a_p_b_s_h_meadow") && !function_808f3f47c71c0799(self)) {
      if(distancesquared(self.origin, level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec.origin) <= squared(90)) {
        thread function_a52d7069db87a605();
      }
    }

    level throttle::throttle_wait_in_queue(level.var_b23ac8fd1c2b70e6.var_7dd7c30ebc237df4);
    waitframe();
  }
}

function private function_b7a530ac452e465b() {
  utility::ent_flag_set("w_a_p_v_i_p_garnet");
  self.var_a70cdb59a2258435 = gettime();
  self.var_14d65c46d17b2fe = undefined;
  function_6f9665bed72876b(1);
  self setscriptablepartstate("scarab_wwq_fx", "astral_projection_vision", 0);
  val::set("ww_quest_a_p_vision", "ignoreme", 1);
  val::set("ww_quest_a_p_vision", "allow_movement", 0);
  val::set("ww_quest_a_p_vision", "damage", 0);
  val::set("ww_quest_a_p_vision", "stance_change", 0);
  val::set("ww_quest_a_p_vision", "allow_jump", 0);
  val::set("ww_quest_a_p_vision", "freezecontrols_allowlook", 1);
  val::set("ww_quest_a_p_vision", "ignore_afk", 1);
  val::set("ww_quest_a_p_vision", "fire", 0);
  val::set("ww_quest_a_p_vision", "allow_toggle_third_person", 0);
  val::set("ww_quest_a_p_vision", "slide", 0);

  if(!isDefined(self.defaultbasefov)) {
    self.defaultbasefov = getdvarfloat(@ "cg_targetbasefov", 65);
  }

  self lerpfovscalefactor(0, 0);
  pbgpostfxbundleend(self, %"cer_zm_ruby_echoes_cave");
  pbgpostfxbundlestart(self, %"cer_zm_ruby_echoes_cave_intense");
  self setclientomnvar("ui_show_quest_ui_nohud", 0);
  self.var_62b898b055222a68 = self getcamerathirdperson();

  if(self.var_62b898b055222a68) {
    self setcamerathirdperson(0);
  }

  function_7f332a44b75c254d(0);
  level.var_89dcfbd19d153b27 = getaiarrayinradius(self.origin, 850);

  foreach(zombie in level.var_89dcfbd19d153b27) {
    zombie invisiblenotsolid();
  }
}

function private function_aef3c1db7cfe5e94() {
  utility::ent_flag_clear("w_a_p_v_i_p_garnet");
  self.var_a70cdb59a2258435 = undefined;
  self.var_14d65c46d17b2fe = undefined;
  function_6f9665bed72876b(0);
  self setscriptablepartstate("scarab_wwq_fx", "astral_projection_on", 0);
  val::reset_all("ww_quest_a_p_vision");
  self modifybasefov(self.defaultbasefov, 1);
  self lerpfovscalefactor(1, 0);
  pbgpostfxbundleend(self, %"cer_zm_ruby_echoes_cave_intense");
  pbgpostfxbundlestart(self, %"cer_zm_ruby_echoes_cave");
  self setclientomnvar("ui_show_quest_ui_nohud", 1);

  if(self.var_62b898b055222a68) {
    self setcamerathirdperson(1);
  }

  function_7f332a44b75c254d(1);

  foreach(zombie in level.var_89dcfbd19d153b27) {
    zombie visiblesolid();
  }

  thread function_2d76a73eaf76a983();
}

function private function_2d76a73eaf76a983() {
  self endon(#"death_or_disconnect");
  val::set("ww_quest_a_p_vision_exit_grace", "ignoreme", 1);
  wait 2;
  val::reset_all("ww_quest_a_p_vision_exit_grace");
}

function private function_6f9665bed72876b(var_c8adbe9ba6cac90f = 1) {
  if(var_c8adbe9ba6cac90f) {
    val::set("ww_astral_projection_weapons", "weapon", 0);
    val::set("ww_astral_projection_weapons", "reload", 0);
    return;
  }

  val::set("ww_astral_projection_weapons", "weapon", 1);
  val::set("ww_astral_projection_weapons", "reload", 1);
}

function private function_bc7e225fa70b66a2(var_3c5fff64000e5ee9, n_time = 1, var_899b9bbe505cba96) {
  self endon(#"death_or_disconnect");
  var_9b0535a434f74a2c = self getplayerangles();
  lerpfraction = 0;
  starttime = gettime();
  lerpduration = n_time * 1000;
  var_4e2cdc48200e1634 = (0, 0, 0);

  if(!var_899b9bbe505cba96) {
    var_4e2cdc48200e1634 = (0, 0, randomintrange(-33, 33));
  }

  while(true) {
    if(function_bd02908bf7416ec()) {
      return true;
    }

    timepassed = gettime() - starttime;
    lerpfraction = timepassed / lerpduration;
    var_5388156e0227b377 = vectortoangles(var_3c5fff64000e5ee9 - utility::function_cb612570614b3()) + var_4e2cdc48200e1634;

    if(lerpfraction < 1) {
      v_angles = anglelerpquatfrac(var_9b0535a434f74a2c, var_5388156e0227b377, lerpfraction);
      self setplayerangles(v_angles);
    } else {
      self setplayerangles(var_5388156e0227b377);
      return false;
    }

    waitframe();
  }

  return false;
}

function private function_bd02908bf7416ec() {
  if(!self.var_a70cdb59a2258435) {
    self.var_a70cdb59a2258435 = gettime();
  }

  if(!utility::time_has_passed(self.var_a70cdb59a2258435, 2)) {
    self.var_14d65c46d17b2fe = undefined;
    return false;
  }

  v_movement = self getnormalizedmovement(0.8, 0.8);
  var_cc5c316fede9f9e2 = length2d(v_movement) >= 0.8;

  if(!var_cc5c316fede9f9e2) {
    self.var_14d65c46d17b2fe = undefined;
    return false;
  }

  if(!self.var_14d65c46d17b2fe) {
    self.var_14d65c46d17b2fe = gettime();
    return false;
  }

  var_71dc664261dcf16a = gettime() - self.var_14d65c46d17b2fe;
  return var_71dc664261dcf16a > utility::function_4b74c15943231980(0.8);
}

function private function_533618d10f0bb077() {
  overlord::function_e155a19c69aed191([self]);
}

function private function_553d4eb674b9d3e0(v_origin) {
  var_aca464fa1d30bf62 = function_47c86977a18df38b(level.var_b23ac8fd1c2b70e6.var_3be0b45c14e1e745, v_origin);
  return var_aca464fa1d30bf62.origin;
}

function private function_e5042e52eb214a53(var_f97bb796bebbac76, var_50143896b3dba792 = 0.6, var_899b9bbe505cba96 = 1, var_7a76bc5d842b86c7) {
  self endon(#"death_or_disconnect");
  defaultbasefov = self.defaultbasefov;
  val::set("ww_quest_a_p_vision", "move_speed_scale", 0.01);
  var_77aa2a7c23d641d9 = 0;

  for(i = 0; i < var_f97bb796bebbac76.size; i++) {
    step = var_f97bb796bebbac76[i];
    var_cbb512a239813764 = step.var_f1a76338c93070df ?? var_50143896b3dba792;
    var_a9214b1fa75844b9 = step.var_9949d5697f5c0c42 ?? 0;
    var_cefec5a26ac8db2a = step.var_4e9a7c6ecf3bc7c3 ?? var_cbb512a239813764;
    var_56612eb0430df7f9 = step.var_7dea85c0bb66ce3e ?? var_cbb512a239813764;
    var_f24dfa77cbe424c0 = i == var_f97bb796bebbac76.size - 1;

    if(var_f24dfa77cbe424c0) {
      var_4803fd8a862df900 = max(0, var_7a76bc5d842b86c7 - var_77aa2a7c23d641d9 + var_cbb512a239813764);
      var_a9214b1fa75844b9 = var_4803fd8a862df900;

      if(step.var_af25c214afcc1fc3) {
        var_56612eb0430df7f9 = var_4803fd8a862df900;
      }
    }

    if(step.var_72a89b2e08c4be82 || step.var_af25c214afcc1fc3) {
      thread function_55b8d736a3d40682(defaultbasefov, step.var_72a89b2e08c4be82, var_cefec5a26ac8db2a, step.var_af25c214afcc1fc3, var_56612eb0430df7f9);
    }

    var_63aaeee8f3b236ea = function_bc7e225fa70b66a2(step.origin, var_cbb512a239813764, var_899b9bbe505cba96);

    if(var_63aaeee8f3b236ea) {
      return true;
    }

    var_77aa2a7c23d641d9 += var_cbb512a239813764;

    if(var_a9214b1fa75844b9 > 0) {
      var_d1f4f7248bd17670 = gettime();

      while(gettime() - var_d1f4f7248bd17670 < utility::function_4b74c15943231980(var_a9214b1fa75844b9)) {
        if(function_bd02908bf7416ec()) {
          return true;
        }

        waitframe();
      }

      var_77aa2a7c23d641d9 += var_a9214b1fa75844b9;
    }
  }

  val::set("ww_quest_a_p_vision", "move_speed_scale", 0.65);
  return false;
}

function private function_55b8d736a3d40682(var_ebaa37b9c3ec7c0e, var_8a916af414adfd9f, var_cefec5a26ac8db2a, var_81a059de7a03d6c, var_56612eb0430df7f9) {
  self endon(#"death_or_disconnect");

  if(isDefined(var_8a916af414adfd9f)) {
    self modifybasefov(int(var_ebaa37b9c3ec7c0e * var_8a916af414adfd9f), var_cefec5a26ac8db2a, 0.3);
  }

  if(isDefined(var_81a059de7a03d6c)) {
    if(var_cefec5a26ac8db2a > 0) {
      wait var_cefec5a26ac8db2a;
    }

    self modifybasefov(int(var_ebaa37b9c3ec7c0e * var_81a059de7a03d6c), var_56612eb0430df7f9, 0.3);
  }
}

function private function_fe66c989eabff107() {
  level utility::flag_set("w_a_p_s_s_h_lagoon");
  level thread function_51f12524c830dd09();
  function_b7a530ac452e465b();
  var_65ef33a2caa1d188 = 0.5;
  var_6339deb0dd4a30b4 = utility::getStruct("r_p_s_l", "targetname");

  if(distancesquared(self.origin, level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa.origin) <= squared(60)) {
    level.var_b23ac8fd1c2b70e6.var_b8e06220e1014427 += var_65ef33a2caa1d188;
    function_fd64e7e1aa9e5c71(var_6339deb0dd4a30b4, var_65ef33a2caa1d188);
  }

  var_f3c2cb9bfb0d23f8 = function_a8bd48519db5348f("scarab_scw2_astral_scene_rifle_boy");
  level.var_b23ac8fd1c2b70e6.var_b8e06220e1014427 += var_f3c2cb9bfb0d23f8;
  thread function_bfe16b53d76d31ef("scarab_scw2_astral_scene_rifle_boy");
  var_c62bcc5525b133c = level function_553d4eb674b9d3e0(level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa.origin);
  var_f97bb796bebbac76 = function_41710b7c5e4d7f90(var_c62bcc5525b133c);
  var_63aaeee8f3b236ea = function_e5042e52eb214a53(var_f97bb796bebbac76, 0.6, 1, var_f3c2cb9bfb0d23f8);

  if(isalive(self)) {
    if(var_63aaeee8f3b236ea) {
      function_533618d10f0bb077();
    }

    function_aef3c1db7cfe5e94();
    utility::delaythread(1.5, &function_b41dedcc915732d1, self, level.var_b23ac8fd1c2b70e6.var_c2740b15b8d89540, "sat_spawner_zombie_base_zm_firefly_sunken");
  }

  level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa setscriptablepartstate("zmloot_scarab_ry_part_r", "visible");
}

function private function_41710b7c5e4d7f90(var_c62bcc5525b133c) {
  var_f97bb796bebbac76 = [];
  var_dc2879e7a32534b3 = var_c62bcc5525b133c + (0, 0, 60);
  var_f97bb796bebbac76[var_f97bb796bebbac76.size] = {
    #var_7dea85c0bb66ce3e: 11, #var_af25c214afcc1fc3: 1, #var_4e9a7c6ecf3bc7c3: 1, #var_72a89b2e08c4be82: 0.7, #var_f1a76338c93070df: 1, #var_9949d5697f5c0c42: 12, #origin: var_dc2879e7a32534b3
  };
  var_f97bb796bebbac76[var_f97bb796bebbac76.size] = {
    #var_4e9a7c6ecf3bc7c3: 13, #var_72a89b2e08c4be82: 0.8, #var_f1a76338c93070df: 4, #var_9949d5697f5c0c42: 10, #origin: level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa.origin
  };
  var_32c27bc4d92e2aa4 = (var_dc2879e7a32534b3 + level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa.origin + (0, 0, 16)) * 0.5;
  var_f97bb796bebbac76[var_f97bb796bebbac76.size] = {
    #var_af25c214afcc1fc3: 1.4, #var_4e9a7c6ecf3bc7c3: 4, #var_72a89b2e08c4be82: 1, #var_f1a76338c93070df: 4, #origin: var_32c27bc4d92e2aa4
  };
  return var_f97bb796bebbac76;
}

function private function_d331253ff802b0eb(player, b_skipped) {
  level zm_quest::function_b57dfe9625966b0b(#"wwq", 0, #"rifle", 1);

  if(player) {
    level zm_quest::function_55fa563df88a2834(#"wwq", #"rifle", 1, player);
  }

  if(b_skipped) {
    if(level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa) {
      common_item::function_869d7676e359a627(level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa);
    }

    level utility::flag_set("w_a_p_s_s_h_lagoon");
  }

  level function_64e0a04939df996d("sn_d_a_part_r", %"hash_54ad35f2b304126c", "zmloot_scarab_ry_part_r");

  if(!b_skipped && player) {
    player utility::delaythread(0.5, &function_e7337c56375cb30e, "scarab_scw2_pick_up_rifle");
  }

  level utility::flag_set("w_s_10_p_1_c_comet");

  if(!b_skipped) {
    level function_da2567008371ded8(player);
  }

  level function_b20f75e74697d6ea();
  level utility::delaythread(0.5, &function_51f12524c830dd09);
}

function private function_241fc123b396130e() {
  self endon(#"death");
  level endon(#"ww_a_p_cleanup_in_progress");
  level endon(#"hash_e556220fb37faf9b");

  while(true) {
    self waittill(#"damage", amount, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isPlayer(attacker) && meansofdeath == "MOD_MELEE" && !player::isinlaststand(attacker) && !attacker.var_e39ecdb6e8092826 && !function_808f3f47c71c0799(attacker)) {
      attacker damagefeedback::updatehitmarker("standard", undefined, undefined, 0, undefined);
      level thread function_fedbb692e1ca52ea(attacker);
      return;
    }
  }
}

function private function_fedbb692e1ca52ea(player) {
  if(level.var_b23ac8fd1c2b70e6.var_77500ecd839e52e4) {
    level.var_b23ac8fd1c2b70e6.var_77500ecd839e52e4 delete();
  }

  level.var_b23ac8fd1c2b70e6.floor_board setscriptablepartstate("body", "moved");
  level utility::flag_set("w_f_b_b_talon");
  level thread function_51f12524c830dd09();
  player thread function_bd1e5602ff4a40c9();
}

function private function_bd1e5602ff4a40c9() {
  level utility::flag_set("w_a_p_str_s_h_summit");

  iprintlnbold("<dev string:x18f>");

  function_b7a530ac452e465b();
  var_f3c2cb9bfb0d23f8 = function_a8bd48519db5348f("scarab_scw2_astral_scene_string_man");
  level.var_b23ac8fd1c2b70e6.var_b8e06220e1014427 += var_f3c2cb9bfb0d23f8;
  var_46b3ea356a15ad95 = level function_553d4eb674b9d3e0(level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef.origin);
  var_f97bb796bebbac76 = function_d8076e17c821fd09(var_46b3ea356a15ad95);
  thread function_bfe16b53d76d31ef("scarab_scw2_astral_scene_string_man");
  var_63aaeee8f3b236ea = function_e5042e52eb214a53(var_f97bb796bebbac76, 0.6, 1, var_f3c2cb9bfb0d23f8);

  if(isalive(self)) {
    if(var_63aaeee8f3b236ea) {
      function_533618d10f0bb077();
    }

    function_aef3c1db7cfe5e94();
    utility::delaythread(1.5, &function_b41dedcc915732d1, self, level.var_b23ac8fd1c2b70e6.var_d4c029c55e977dc7, "zombie_loom_minion");
  }

  level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef setscriptablepartstate("zmloot_scarab_st_part_s", "visible");
}

function private function_d8076e17c821fd09(var_46b3ea356a15ad95) {
  var_f97bb796bebbac76 = [{
    #var_7dea85c0bb66ce3e: 21, #var_af25c214afcc1fc3: 1, #var_4e9a7c6ecf3bc7c3: 1, #var_72a89b2e08c4be82: 0.6, #var_f1a76338c93070df: 1, #var_9949d5697f5c0c42: 21, #origin: level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef.origin
  }];
  var_f97bb796bebbac76[var_f97bb796bebbac76.size] = {
    #var_7dea85c0bb66ce3e: 10, #var_af25c214afcc1fc3: 1, #var_4e9a7c6ecf3bc7c3: 7, #var_72a89b2e08c4be82: 0.8, #var_f1a76338c93070df: 7, #var_9949d5697f5c0c42: 9, #origin: var_46b3ea356a15ad95
  };
  var_f97bb796bebbac76[var_f97bb796bebbac76.size] = {
    #var_4e9a7c6ecf3bc7c3: 2, #var_72a89b2e08c4be82: 1, #var_f1a76338c93070df: 2, #origin: level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef.origin
  };
  return var_f97bb796bebbac76;
}

function private function_64e56807b3040e46(player, b_skipped) {
  level zm_quest::function_b57dfe9625966b0b(#"wwq", 0, #"string", 1);

  if(player) {
    level zm_quest::function_55fa563df88a2834(#"wwq", #"string", 1, player);
  }

  if(b_skipped) {
    if(level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef) {
      common_item::function_869d7676e359a627(level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef);
    }

    level.var_b23ac8fd1c2b70e6.floor_board utility::function_32b24db3127bff40("body", "moved");
    level utility::flag_set("w_a_p_str_s_h_summit");
  }

  level function_64e0a04939df996d("tr_d_a_part_s", %"hash_2c474f8228e87f25", "zmloot_scarab_st_part_s");

  if(!b_skipped && player) {
    player utility::delaythread(0.5, &function_e7337c56375cb30e, "scarab_scw2_pick_up_whip");
  }

  level utility::flag_set("w_s_10_p_3_c_cinder");

  if(!b_skipped) {
    level function_da2567008371ded8(player);
  }

  level function_b20f75e74697d6ea();
  level utility::delaythread(0.5, &function_51f12524c830dd09);
}

function private function_a52d7069db87a605() {
  level utility::flag_set("w_a_p_b_s_h_meadow");
  function_b7a530ac452e465b();
  var_65ef33a2caa1d188 = 0.5;
  var_942b1d5349935b0a = utility::getStruct("b_p_l_s", "targetname");

  if(distancesquared(self.origin, level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec.origin) <= squared(60)) {
    level.var_b23ac8fd1c2b70e6.var_b8e06220e1014427 += var_65ef33a2caa1d188;
    function_fd64e7e1aa9e5c71(var_942b1d5349935b0a, var_65ef33a2caa1d188);
  }

  var_f3c2cb9bfb0d23f8 = function_a8bd48519db5348f("scarab_scw2_astral_scene_bow_woman");
  level.var_b23ac8fd1c2b70e6.var_b8e06220e1014427 += var_f3c2cb9bfb0d23f8;
  var_435b888ee48535ba = level function_553d4eb674b9d3e0(level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec.origin);
  var_f97bb796bebbac76 = function_6f21b0c48f74094e(var_435b888ee48535ba);
  thread function_bfe16b53d76d31ef("scarab_scw2_astral_scene_bow_woman");
  var_63aaeee8f3b236ea = function_e5042e52eb214a53(var_f97bb796bebbac76, 0.6, 1, var_f3c2cb9bfb0d23f8);

  if(isalive(self)) {
    if(var_63aaeee8f3b236ea) {
      function_533618d10f0bb077();
    }

    function_aef3c1db7cfe5e94();
    utility::delaythread(1.5, &function_b41dedcc915732d1, self, level.var_b23ac8fd1c2b70e6.var_2525db782c51cf5e, "sat_spawner_zombie_base_zm_firefly_sunken");
  }

  level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec setscriptablepartstate("zmloot_scarab_bx_part_b", "visible");
  level thread function_51f12524c830dd09();
}

function private function_6f21b0c48f74094e(var_f7fc1f923cfeb939) {
  var_f97bb796bebbac76 = [];
  var_f97bb796bebbac76[var_f97bb796bebbac76.size] = {
    #var_7dea85c0bb66ce3e: 14, #var_af25c214afcc1fc3: 1, #var_4e9a7c6ecf3bc7c3: 1, #var_72a89b2e08c4be82: 0.7, #var_f1a76338c93070df: 1, #var_9949d5697f5c0c42: 14, #origin: var_f7fc1f923cfeb939
  };
  var_f97bb796bebbac76[var_f97bb796bebbac76.size] = {
    #var_4e9a7c6ecf3bc7c3: 10, #var_72a89b2e08c4be82: 0.7, #var_f1a76338c93070df: 5, #var_9949d5697f5c0c42: 6, #origin: level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec.origin
  };

  if(var_f7fc1f923cfeb939) {
    var_d5c50c3b12ec7142 = (var_f7fc1f923cfeb939 + level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec.origin + (0, 0, 50)) * 0.5;
    var_f97bb796bebbac76[var_f97bb796bebbac76.size] = {
      #var_af25c214afcc1fc3: 1.4, #var_4e9a7c6ecf3bc7c3: 4, #var_72a89b2e08c4be82: 1.3, #var_f1a76338c93070df: 4, #origin: var_d5c50c3b12ec7142
    };
  }

  return var_f97bb796bebbac76;
}

function private function_c4220f02160f9859(player, b_skipped) {
  level zm_quest::function_b57dfe9625966b0b(#"wwq", 0, #"Bow", 1);

  if(player) {
    level zm_quest::function_55fa563df88a2834(#"wwq", #"Bow", 1, player);
  }

  if(level.var_b23ac8fd1c2b70e6.var_e8f614f7c916c2d0) {
    destroynavobstacle(level.var_b23ac8fd1c2b70e6.var_e8f614f7c916c2d0);
    level.var_b23ac8fd1c2b70e6.var_e8f614f7c916c2d0 = undefined;
  }

  if(b_skipped) {
    if(level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec) {
      common_item::function_869d7676e359a627(level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec);
    }

    level utility::flag_set("w_a_p_b_s_h_meadow");
  }

  level function_64e0a04939df996d("pk_d_a_part_b", %"hash_6842c9ae8635ff95", "zmloot_scarab_bx_part_b");

  if(!b_skipped && player) {
    player utility::delaythread(0.5, &function_e7337c56375cb30e, "scarab_scw2_pick_up_bow");
  }

  level utility::flag_set("w_s_10_p_2_c_marble");

  if(!b_skipped) {
    level function_da2567008371ded8(player);
  }

  level function_b20f75e74697d6ea();
  level utility::delaythread(0.5, &function_51f12524c830dd09);
}

function private function_b7cefc26724c15de() {
  level thread function_d682c0049acd2643();
}

function private function_41efc24a257f3c3d() {
  if(level utility::flag("w_a_p_r_s_vault")) {
    return;
  }

  level utility::flag_set("w_a_p_r_s_vault");
  level thread function_d682c0049acd2643();
}

function private function_d682c0049acd2643() {
  self notify(#"hash_268315e542b2f85e");
  self endon(#"hash_268315e542b2f85e");
  level endon(#"game_ended");
  level endon(#"ww_a_p_cleanup_in_progress");
  level endon(#"hash_e556220fb37faf9b");
  round_number = zm_round_logic::function_c00961f92fc28240();
  var_cfdcb332178e0755 = ["zone_ee_ashwoods"];
  var_e5999964340b378b = ["sat_spawner_zombie_base_zm_firefly_sunken", "zombie_loom_minion"];
  level.var_b23ac8fd1c2b70e6.var_a65c4a1c47029a88 = [];

  while(true) {
    level.var_b23ac8fd1c2b70e6.var_a65c4a1c47029a88 = utility::function_8391781ea0784541(level.var_b23ac8fd1c2b70e6.var_a65c4a1c47029a88);

    if(level.var_b23ac8fd1c2b70e6.var_a65c4a1c47029a88.size >= 8) {
      waitframe();
      continue;
    }

    var_eef41c87cb0f84b1 = zm_utility::function_cf67225ad7a03071();

    if(var_eef41c87cb0f84b1 >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
      var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"]);

      if(!var_d7b3a1f33b95bf77) {
        waitframe();
        continue;
      }
    }

    zombie_type = utility::random_weighted(var_e5999964340b378b, [80, 20]);
    spawners = zone_spawner::function_20c574a6ba7cc5c6(var_cfdcb332178e0755, zombie_type);

    if(!isDefined(spawners) || spawners.size <= 0) {
      waitframe();
      continue;
    }

    var_de48a45b1c40e0e4 = utility::array_random(spawners);
    zombie = function_54d1adbb85f0d5ca(zombie_type, var_de48a45b1c40e0e4, round_number, level.var_b23ac8fd1c2b70e6.var_a65c4a1c47029a88);

    if(zombie) {
      zombie function_c0b1d35bc1be7a69();
    }

    wait 2;
  }
}

function private function_64e0a04939df996d(var_dc6a4b4b351da087, item_bundle, var_da37258286b4ad17) {
  var_c5fb7b9c0ca383b7 = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  item = function_790454e66cc6d12c(item_bundle, var_c5fb7b9c0ca383b7.origin, var_c5fb7b9c0ca383b7.angles);
  item setscriptablepartstate(var_da37258286b4ad17, "unusable");
  level.var_b23ac8fd1c2b70e6.var_9bcd82f47753e4c5[var_da37258286b4ad17] = item;
}

function private function_f95bf06f1fd45e89(player) {
  if(player && player.interactions_disabled) {
    return;
  }

  level utility::flag_set("w_o_d_a_pioneer");
  level.var_b23ac8fd1c2b70e6.Anvil setscriptablepartstate("usable", "off");
  playworldsound(level.var_b23ac8fd1c2b70e6.Anvil.origin, #"hash_a2b013f4cad82bb1");
  level thread function_b37e069604536bfb();
}

function private function_70f894f14fecf53c(interact, player) {
  if(player && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  hintstring_obj = {
    #icon: "sat_ui_icon_zm_dravakar_anvil", #buttoncallout: &"ZM_SAT_SCARAB/CALL", #description: &"ZM_SAT_SCARAB/D_A_WW_CAPTION_1", #title: &"ZM_SAT_SCARAB/D_A_TITLE", #type: "HINT_BUTTON"};
  return hintstring_obj;
}

function function_b37e069604536bfb() {
  level thread function_ce0d45429c151a4a();
  wait 3;
  level function_3f203864ea2e36bc();
  level function_d318c1b7df5c49b5();
  level function_65db3e962e1a65b1();
}

function function_ce0d45429c151a4a() {
  var_6f43b419e7002b4e = level function_8676888e7913c7a("zone_ne_temple_sideroom");

  if(var_6f43b419e7002b4e.size > 0) {
    if(overlord::function_dce0a14273dfa0a8(var_6f43b419e7002b4e)) {
      zm_quest::function_8934bb2a9028bdc5();
    }

    overlord::playevent(#"hash_612f1d965d110939", var_6f43b419e7002b4e, undefined, undefined, 1);
  }
}

function function_3f203864ea2e36bc() {
  var_cd52b3c7a7087b9f = utility::getStruct("dx_m_start", "targetname");
  var_766411fb0f82ccf7 = utility::getStruct("tn_m_end", "targetname");
  var_93436b5d97cfd76c = vectortoangles(var_766411fb0f82ccf7.origin - var_cd52b3c7a7087b9f.origin);
  mover = utility::spawn_model("tag_origin", var_cd52b3c7a7087b9f.origin, var_93436b5d97cfd76c);
  meteor = spawnscriptable(%"hash_79232c6f577bf67c", var_cd52b3c7a7087b9f.origin, var_93436b5d97cfd76c);
  meteor scriptablesetparententity(mover);
  mover moveTo(var_766411fb0f82ccf7.origin, 1, 0.6);
  mover waittill(#"movedone");
  var_5045f22a69c15ba8 = spawnscriptable(%"hash_2eed8391eee358e", var_766411fb0f82ccf7.origin, (0, 0, 1));
  var_e40c0277b43bf4eb = getaiarrayinradius(var_766411fb0f82ccf7.origin, 500);

  foreach(zmb in var_e40c0277b43bf4eb) {
    if(zmb) {
      zmb zombie_knockdown::function_6fc167d4a3590991(var_766411fb0f82ccf7.origin, 300, 45);
    }
  }

  earthquake(0.7, 1, var_766411fb0f82ccf7.origin, 500);
  playrumbleonposition("heavy_1s", var_766411fb0f82ccf7.origin);
  var_484ed23f896479f = getplayersinradius(var_766411fb0f82ccf7.origin, 300);

  foreach(player in var_484ed23f896479f) {
    player shellshock("sat_flashbang_zm_scarab", 2);
  }

  mover delete();
  meteor freescriptable();
  var_5045f22a69c15ba8 utility::delaycall(5, &freescriptable);
}

function private function_65db3e962e1a65b1() {
  level utility::flag_set("w_s_11_c_aurora");
  level namespace_3a4065374e79757b::function_446e6e39d7feeb7c(["zone_ne_temple_sideroom"], #"hash_a3035f0b6d09870b");
  var_fe68cd50dcda7fdc = utility::getStruct("wt_spawn", "targetname");
  var_f71472696b6c8c08 = function_790454e66cc6d12c(%"hash_4844829b9d56a021", var_fe68cd50dcda7fdc.origin, var_fe68cd50dcda7fdc.angle, 1);
  level function_c576532512aeeae3(var_f71472696b6c8c08);
  level utility::delaythread(0.5, &function_51f12524c830dd09);
}

function private function_c576532512aeeae3(var_f71472696b6c8c08) {
  level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08 = var_f71472696b6c8c08;
  var_fe68cd50dcda7fdc = utility::getStruct("wt_spawn", "targetname");
  level.var_b23ac8fd1c2b70e6.var_fcfa76ff6800ca09 = spawnscriptable(%"hash_175bf8a4f700ba40", var_fe68cd50dcda7fdc.origin, var_fe68cd50dcda7fdc.angles);
  level.var_b23ac8fd1c2b70e6.var_85acab423ceb4b1c = utility::spawn_model("tag_origin", var_fe68cd50dcda7fdc.origin, var_fe68cd50dcda7fdc.angles);
  var_f71472696b6c8c08 utility::scriptable_setparententity(level.var_b23ac8fd1c2b70e6.var_85acab423ceb4b1c);
  level.var_b23ac8fd1c2b70e6.var_85acab423ceb4b1c bobbing((0, 0, 1), 2, 2);
  var_f71472696b6c8c08 thread utility::delete_on_death(level.var_b23ac8fd1c2b70e6.var_85acab423ceb4b1c);
}

function private function_d318c1b7df5c49b5() {
  foreach(part in level.var_b23ac8fd1c2b70e6.var_9bcd82f47753e4c5) {
    common_item::function_869d7676e359a627(part);
  }
}

function private function_b58aeb51fa24dc15(player, b_skipped, params) {
  if(!b_skipped && params.item != level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08) {
    return;
  }

  if(b_skipped) {
    if(level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08) {
      common_item::function_869d7676e359a627(level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08);
    }
  }

  if(level.var_b23ac8fd1c2b70e6.var_fcfa76ff6800ca09) {
    level.var_b23ac8fd1c2b70e6.var_fcfa76ff6800ca09 freescriptable();
  }

  if(level.var_b23ac8fd1c2b70e6.var_85acab423ceb4b1c) {
    level.var_b23ac8fd1c2b70e6.var_85acab423ceb4b1c delete();
  }

  if(!level utility::flag("w_s_12_c_rivet") && !b_skipped && player) {
    player utility::delaythread(1, &function_c99b85fe440b3386, "wwq_vo_pick_up_ww", "scarab_scw2_pick_up_ww", #"bc_flavor_player_positive");
    player utility::delaythread(0.1, &function_e45a1c6a7cd5d5db);
  }

  level utility::flag_set("w_s_12_c_rivet");
}

function private function_e45a1c6a7cd5d5db() {
  if(isalive(self)) {
    var_97fba1c5c18b108f = self getcurrentweapon();

    if(var_97fba1c5c18b108f.basename == "sat_ww_scarab_zm") {
      self forceweaponinspect();
    }
  }
}

function private function_8e9c97cfcd10ea15(params) {
  if(level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08) {
    return;
  }

  if(self.var_f5ee28e51c394b99.weaponobj && self.var_f5ee28e51c394b99.weaponobj.basename == "sat_ww_scarab_zm") {
    var_4dd0af5579fd7831 = item_weapon::function_8daff85dacc00ff4(self, self.var_f5ee28e51c394b99.weaponobj, self.var_f5ee28e51c394b99.weaponobj.ammomod);
    level thread function_e77fa1e434d179e2(var_4dd0af5579fd7831, self.var_f5ee28e51c394b99.weaponobj);
    common_item::function_869d7676e359a627(self.var_f5ee28e51c394b99);
    return;
  }

  primary_weapons = self getweaponslistprimaries();

  foreach(weapon in primary_weapons) {
    if(weapon.basename == "sat_ww_scarab_zm") {
      var_4dd0af5579fd7831 = item_weapon::function_8daff85dacc00ff4(self, weapon, weapon.ammomod);
      level thread function_e77fa1e434d179e2(var_4dd0af5579fd7831, weapon);
      return;
    }
  }
}

function private function_56178e12960b566c(params) {
  level endon(#"game_ended");
  waitframe();

  if(!params.item || !params.item.weaponobj || params.item.weaponobj.basename != "sat_ww_scarab_zm") {
    return;
  }

  var_8a61d4195b4b6e64 = params.item;
  weapon_obj = var_8a61d4195b4b6e64.weaponobj;
  count = var_8a61d4195b4b6e64.count;
  var_a2fe9577859cb00e = var_8a61d4195b4b6e64.weaponstockammo;
  pap_level = var_8a61d4195b4b6e64.var_951c89546ec50477;
  var_d5009c748c570641 = var_8a61d4195b4b6e64.var_6828becb300b1c44;
  var_4dd0af5579fd7831 = item_weapon::function_8daff85dacc00ff4(self, weapon_obj);
  var_8a61d4195b4b6e64 waittill(#"death");

  if(function_a111c6fcbfd3a928()) {
    return;
  }

  if(!weapon_obj) {
    return;
  }

  var_4dd0af5579fd7831.ammoclipright = common_item::function_44eacd480abb5b94(count);
  var_4dd0af5579fd7831.ammoclipleft = common_item::function_5c3ce1ec7db94488(count);
  var_4dd0af5579fd7831.ammoclipalt = common_item::function_3b2613fcafd07797(count);
  var_4dd0af5579fd7831.ammostock = var_a2fe9577859cb00e ?? var_4dd0af5579fd7831.ammostock;
  var_4dd0af5579fd7831.paplv = pap_level ?? var_4dd0af5579fd7831.paplv;

  if(var_d5009c748c570641) {
    var_4dd0af5579fd7831.var_6828becb300b1c44 = var_d5009c748c570641;
  }

  level thread function_e77fa1e434d179e2(var_4dd0af5579fd7831, weapon_obj);
}

function private function_e77fa1e434d179e2(var_4dd0af5579fd7831, weapon) {
  self notify(#"hash_42c9aeb6f28cdfe5");
  self endon(#"hash_42c9aeb6f28cdfe5");
  var_fe68cd50dcda7fdc = utility::getStruct("wt_spawn", "targetname");
  spawn_options = common_item::function_bc5ff2958b71a708(var_fe68cd50dcda7fdc.origin, var_fe68cd50dcda7fdc.angles);
  spawn_options.weapon = weapon;
  spawn_options.weaponinfostruct = var_4dd0af5579fd7831;
  spawn_options.var_8d4f327170228364 = 1;
  spawn_options.var_fd47e835523b473f = 1;
  spawn_options.var_9161cf0784b6951d = 1;
  spawn_options.var_f35b5b18b029c493 = 0;
  spawn_options.critical = 1;
  spawn_options.var_545526f5ef64607 = var_4dd0af5579fd7831.paplv;
  spawn_options.var_36e2ab22ba37416c = var_4dd0af5579fd7831.ammomod;
  level utility::flag_waitopen("ee_anvil_wp_on_anvil");

  if(level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08) {
    return;
  }

  while(isDefined(level.var_fede8490da1c3ed3.GAUNTLET)) {
    waitframe();
  }

  if(function_a111c6fcbfd3a928()) {
    return;
  }

  waitframe();
  level function_3f203864ea2e36bc();
  var_8a61d4195b4b6e64 = item_weapon::function_b960bc85ea91de14(getscriptbundle(%"hash_4844829b9d56a021"), spawn_options);

  if(var_8a61d4195b4b6e64.linkedparent) {
    var_8a61d4195b4b6e64 utility::scriptable_clearparententity();
  }

  level function_c576532512aeeae3(var_8a61d4195b4b6e64);
}

function private function_a111c6fcbfd3a928() {
  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    weapons = player getweaponslistprimaries();

    foreach(weapon in weapons) {
      if(weapon.basename == "sat_ww_scarab_zm") {
        return true;
      }
    }
  }

  return false;
}

function private function_7f0a3e0bdc5ff576(sparams) {
  utility::delaythread(1, &function_51f12524c830dd09);
}

function private function_3da47cc8a6f377a0(params) {
  level thread function_51f12524c830dd09();
}

function private function_313b94b67cf87ea9(params) {
  level thread function_51f12524c830dd09();
}

function private function_f9648ac90c0e5c6e(params) {
  level thread function_51f12524c830dd09();
}

function private function_86270d53ee610cf8(params) {
  level thread function_51f12524c830dd09();
}

function private function_8de1852634135677(params) {
  level thread function_51f12524c830dd09();
}

function private function_54826b2c015d5766(params) {
  level thread function_51f12524c830dd09();
}

function private function_4e05cbe30aa6bd7e(params) {
  level thread function_51f12524c830dd09();
}

function private function_b80bbbe5b9fffb14(params) {
  level thread function_51f12524c830dd09();
}

function private function_d498aa8fc72246cb() {
  self notify(#"hash_9514d88e6ffcd9aa");
  self endon(#"hash_9514d88e6ffcd9aa");
  var_331fbaa3a72359c9 = -1;

  foreach(player in level.players) {
    if(!player utility::ent_flag("holding_cosmic_usurped_power") || !player.var_499637249aa97555) {
      continue;
    }

    var_10c6718de207d43a = max(0, player.var_499637249aa97555 - gettime());

    if(var_10c6718de207d43a > var_331fbaa3a72359c9) {
      var_253b431817cf862c = player;
      var_331fbaa3a72359c9 = var_10c6718de207d43a;
    }
  }

  if(!isDefined(var_253b431817cf862c)) {
    level utility::flag_clear("wwq_sync_shoot_cosmic_eye_guidance_timer_active");
    level thread function_51f12524c830dd09();
    return;
  }

  while(!level utility::flag("w_e_b_a_reef")) {
    if(!isalive(var_253b431817cf862c) || !var_253b431817cf862c utility::ent_flag("holding_cosmic_usurped_power") || !var_253b431817cf862c.var_499637249aa97555) {
      level utility::flag_clear("wwq_sync_shoot_cosmic_eye_guidance_timer_active");
      level thread function_51f12524c830dd09();
      return;
    }

    var_10c6718de207d43a = max(0, var_253b431817cf862c.var_499637249aa97555 - gettime());

    if(var_10c6718de207d43a <= 0) {
      level utility::flag_clear("wwq_sync_shoot_cosmic_eye_guidance_timer_active");
      level thread function_51f12524c830dd09();
      return;
    }

    level zm_quest::function_612a9ad0db22c29c(var_10c6718de207d43a, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f6a9fdb2540ecd54");
    wait 1;
  }

  level utility::flag_clear("wwq_sync_shoot_cosmic_eye_guidance_timer_active");
  level thread function_51f12524c830dd09();
}

function private function_24dddce9e88daecd(params) {
  level thread function_51f12524c830dd09();
}

function private function_1b7607d1b0d72e20(params) {
  level thread function_51f12524c830dd09();
}

function private function_ca976a8ff3827f9(params) {
  level utility::delaythread(0.5, &function_51f12524c830dd09);
}

function private function_c759ffc24bf0e3f5(params) {
  level thread function_51f12524c830dd09();
}

function private function_f2fb98e01bba2de7(params) {
  level thread function_51f12524c830dd09();
}

function private function_8367e8eaabd0aa6d(params) {
  if(!params.zone_struct.script_zone_name || params.zone_struct.script_zone_name != "zone_ne_temple_sideroom") {
    return;
  }

  level utility::flag_set("w_o_d_a_pioneer");
  level thread function_51f12524c830dd09();

  if(level callback::exists("zone_changed", &function_8367e8eaabd0aa6d)) {
    level callback::remove("zone_changed", &function_8367e8eaabd0aa6d);
  }
}

function private function_2dea72aa54f2ffad() {
  self notify(#"hash_6f545b360e381a55");
  self endon(#"hash_6f545b360e381a55");

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level utility::flag_wait("southwest_temple_finalroom_door_bought");
  level thread function_51f12524c830dd09();
}

function private function_40345848c048faea() {
  self notify(#"hash_6d558c9cb76d04fb");
  self endon(#"hash_6d558c9cb76d04fb");
  level endon(#"w_s_1_c_quarry");

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  var_5a8637cd564cdb48 = 0;

  while(true) {
    if(level utility::flag("w_s_1_c_quarry") || !level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf) {
      return;
    }

    var_cee40df2c342ca7e = function_c37ba2f04a71f3d9();

    if(var_cee40df2c342ca7e != var_5a8637cd564cdb48) {
      var_5a8637cd564cdb48 = var_cee40df2c342ca7e;
      level thread function_51f12524c830dd09();
    }

    wait 0.2;
  }
}

function private function_def4c1e8715980a0(flag_name, target, distance, var_937f02187aa11f9d, var_3a83820f18fd056e) {
  level endon(#"game_ended");

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  var_e2d8d059f0a30085 = isDefined(var_3a83820f18fd056e);

  if(var_e2d8d059f0a30085) {
    var_3a83820f18fd056e endon(#"hash_9d20391ac1bb8072");
  }

  if(isvector(target)) {
    target_origin = target;
  } else {
    target_origin = target.origin;
  }

  while(true) {
    if(var_e2d8d059f0a30085) {
      if(!var_3a83820f18fd056e || var_3a83820f18fd056e utility::ent_flag(flag_name)) {
        return;
      }
    } else if(level utility::flag(flag_name)) {
      return;
    }

    if(!target) {
      return;
    }

    foreach(player in level.players) {
      if(distance2dsquared(player.origin, target_origin) <= squared(distance)) {
        if(var_937f02187aa11f9d > 0) {
          if(!utility::within_fov(player.origin, player getplayerangles(), target_origin, cos(var_937f02187aa11f9d))) {
            continue;
          }
        }

        if(var_e2d8d059f0a30085) {
          var_3a83820f18fd056e utility::ent_flag_set(flag_name);
        } else {
          level utility::flag_set(flag_name);
        }

        level thread function_51f12524c830dd09();
        return;
      }
    }

    waitframe();
  }
}

function private function_5c6978dc12cd0a8f() {
  self notify(#"hash_e0783e1abfa3a8d1");
  self endon(#"hash_e0783e1abfa3a8d1");
  level utility::flag_wait("w_s_10_p_1_c_comet");
  level utility::flag_wait("w_s_10_p_2_c_marble");
  level utility::flag_wait("w_s_10_p_3_c_cinder");

  foreach(SYMBOL in level.var_b23ac8fd1c2b70e6.var_54c01efdbeed8e49) {
    if(!SYMBOL utility::ent_flag("wwq_observed_temple_symbol")) {
      level thread function_def4c1e8715980a0("wwq_observed_temple_symbol", SYMBOL, SYMBOL.var_9f1e0f1b4a81472a, 45, SYMBOL);
    }
  }
}

function private function_dc3081884c688758() {
  self notify(#"hash_e4259ade12d5d640");
  self endon(#"hash_e4259ade12d5d640");
  level utility::flag_wait("w_r_o_bravo");

  foreach(pillar in level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6) {
    if(!pillar utility::ent_flag("wwq_observed_riddle_pillar")) {
      level thread function_def4c1e8715980a0("wwq_observed_riddle_pillar", pillar, 275, 45, pillar);
    }
  }
}

function private function_b96f350d7ce0bd96() {
  foreach(SYMBOL in level.var_b23ac8fd1c2b70e6.var_54c01efdbeed8e49) {
    if(!SYMBOL utility::ent_flag("wwq_observed_temple_symbol")) {
      return false;
    }
  }

  return true;
}

function private function_1c09266e1831c289() {
  foreach(pillar in level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6) {
    if(!pillar utility::ent_flag("wwq_observed_riddle_pillar")) {
      return false;
    }
  }

  return true;
}

function private function_62298debe1eff7e() {
  var_5b26823cf1b5c5fc = [];

  foreach(SYMBOL in level.var_b23ac8fd1c2b70e6.var_54c01efdbeed8e49) {
    if(!SYMBOL utility::ent_flag("wwq_observed_temple_symbol")) {
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [SYMBOL, 30, undefined, undefined, undefined, SYMBOL];
      var_ec9f7866b833b77 = [SYMBOL, undefined, SYMBOL.var_9f1e0f1b4a81472a];
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_ec9f7866b833b77;
    }
  }

  return var_5b26823cf1b5c5fc;
}

function private function_a0fef6d08103ac25() {
  var_5b26823cf1b5c5fc = [];

  foreach(pillar in level.var_b23ac8fd1c2b70e6.var_daae8a1d00edada6) {
    if(!pillar utility::ent_flag("wwq_observed_riddle_pillar")) {
      var_69385dcfd71caa3f = pillar.origin + anglesToForward(pillar.angles) * -35;
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_69385dcfd71caa3f, 100, undefined, undefined, undefined, pillar];
      var_ec9f7866b833b77 = [var_69385dcfd71caa3f, undefined, 225];
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_ec9f7866b833b77;
    }
  }

  return var_5b26823cf1b5c5fc;
}

function private function_51f12524c830dd09() {
  self notify(#"hash_a2053981eef92329");
  self endon(#"hash_a2053981eef92329");

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  if(level.var_b23ac8fd1c2b70e6.completed) {
    return;
  }

  level endon(#"game_ended");
  pap_quest = zm_quest::get_quest(#"hash_fbb52a4fe83b2f5c");

  if(!pap_quest.completed) {
    pap_quest utility::ent_flag_wait("zm_quest_completed");
  }

  level utility::flag_wait("WWQ_ASSET_INIT_COMPLETE");
  level utility::flag_wait("ncfds_spawned");
  level utility::flag_wait("papq_final_state_set");
  var_f1fda4194b5323db = level.var_b23ac8fd1c2b70e6.steps[level.var_b23ac8fd1c2b70e6.var_7be076c9078045aa];

  if(var_f1fda4194b5323db.ref == #"hash_f3a77b73b34d83f1") {
    if(!function_c37ba2f04a71f3d9() && !level utility::flag("step_1_ledge_guidance_shown")) {
      var_cc7d385215da9379 = !isDefined(level.var_b23ac8fd1c2b70e6.var_4bbd2b915d82d648) ? #"hash_14a82292745097e8" : #"hash_d317f85aacdfa3be";
      level.var_b23ac8fd1c2b70e6.var_4bbd2b915d82d648 = 1;

      if(!function_83be1c87382f0d()) {
        var_8402507524dd858a = var_cc7d385215da9379;
        var_5b26823cf1b5c5fc = function_8f95ba5a5923ab89(level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin + (0, 900, 100));

        if(function_ebf05edbd73f2f6c()) {
          var_8402507524dd858a = #"hash_741539e72c10f856";
        } else {
          data = [level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf.origin + (165, -300, 0), 55, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf];
          var_ec9f7866b833b77 = [level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf.origin + (165, -300, 0), undefined, 300];
          var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = data;
          var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_ec9f7866b833b77;
        }

        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", var_8402507524dd858a);
        return;
      }

      if(level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf) {
        var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf.origin + (165, -300, 0), 55, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf]];
        var_ec9f7866b833b77 = [level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf.origin + (165, -300, 0), undefined, 300];
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_ec9f7866b833b77;
      }

      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", var_cc7d385215da9379);
      return;
    }

    if(level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf) {
      var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf.origin + (-75, -78, 25), 25, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf]];
    }

    level utility::flag_set("step_1_ledge_guidance_shown");
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f710a386d500e8bf");
    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_eeeaf2d198999923") {
    if(!level utility::flag("w_s_2_c_harbor")) {
      if(level.var_b23ac8fd1c2b70e6.var_d5b8135b0cc12b16) {
        var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_d5b8135b0cc12b16.origin + (-6, -6, 0), 15]];
      }

      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_bba9f5a0336cdda");
      return;
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_cd6b90bd78df30d5") {
    level function_b74ce1f5c7231e91();

    if(!level.var_b23ac8fd1c2b70e6.var_6f55c13e5e9e6f05.base utility::ent_flag("p_p_ion")) {
      if(!function_83be1c87382f0d()) {
        var_5b26823cf1b5c5fc = function_8f95ba5a5923ab89(level.var_b23ac8fd1c2b70e6.var_6f55c13e5e9e6f05.base.origin);
        var_8402507524dd858a = #"hash_c1eafef1b0f40b9f";

        if(function_ebf05edbd73f2f6c()) {
          var_8402507524dd858a = #"hash_741539e72c10f856";
        }

        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", var_8402507524dd858a);
        return;
      }

      var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_6f55c13e5e9e6f05.base, 30]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_9043af1ba1ab447f");
      return;
    } else if(!level utility::flag("southwest_temple_finalroom_door_bought")) {
      var_5b26823cf1b5c5fc = [];
      var_4f65b38bbcd2bd86 = getEntArray("doorbuy_door_8", #targetname);

      foreach(trig in var_4f65b38bbcd2bd86) {
        if(trig.model) {
          continue;
        }

        var_20cc3b466c2e2435 = [trig, -100];
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_20cc3b466c2e2435;
      }

      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_b47d90efa577f65d");
      return;
    } else if(!level utility::flag("w_e_b_a_reef")) {
      if(level namespace_e9c7b42a427c6c3a::function_fa42c671f89f2b5()) {
        var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_52b66e82f17fb84b, 25, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_52b66e82f17fb84b]];

        if(!level utility::flag("wwq_sync_shoot_cosmic_eye_guidance_timer_active")) {
          level utility::flag_set("wwq_sync_shoot_cosmic_eye_guidance_timer_active");
          level thread function_d498aa8fc72246cb();
          level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f6a9fdb2540ecd54");
        }

        return;
      } else if(level namespace_e9c7b42a427c6c3a::function_c9d7a7dadf1c7b4e()) {
        var_5b26823cf1b5c5fc = [];

        foreach(Brazier in level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0) {
          if(Brazier utility::ent_flag("is_lit") && Brazier utility::ent_flag("has_cosmic_power")) {
            data = [Brazier, 35, undefined, undefined, undefined, Brazier];
            var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = data;
          }
        }

        if(var_5b26823cf1b5c5fc.size <= 0) {
          var_5b26823cf1b5c5fc = [[level.var_790317d5e6e353b3.var_9d15330b141fe52f, 50, undefined, undefined, undefined, level.var_790317d5e6e353b3.var_9d15330b141fe52f]];
        }

        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f2b0db72b39cf15e");
        return;
      } else if(level utility::flag("astral_mote_in_forge_area")) {
        var_5b26823cf1b5c5fc = [[level.var_790317d5e6e353b3.var_9d15330b141fe52f, 50, undefined, undefined, undefined, level.var_790317d5e6e353b3.var_9d15330b141fe52f]];
        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_a72532ff777d2e16");
        return;
      } else if(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6.size <= 0) {
        level thread zm_quest::update_guidance(undefined, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_4a672453c726a415");
        return;
      } else {
        if(!function_83be1c87382f0d()) {
          if(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6.size > 0) {
            var_92219e1f001b958d = function_47c86977a18df38b(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6, level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin);
          }

          if(!var_92219e1f001b958d) {
            var_5b26823cf1b5c5fc = function_8f95ba5a5923ab89(level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin + (0, -900, 100));
          } else {
            var_5b26823cf1b5c5fc = function_8f95ba5a5923ab89(var_92219e1f001b958d.origin);
          }

          var_8402507524dd858a = #"hash_fd0822654892a253";

          if(function_ebf05edbd73f2f6c()) {
            var_8402507524dd858a = #"hash_9346f8142c0cfb04";
          }

          level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", var_8402507524dd858a);
          return;
        }

        var_5b26823cf1b5c5fc = [];
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [level.var_790317d5e6e353b3.var_9d15330b141fe52f, 200, undefined, undefined, undefined, level.var_790317d5e6e353b3.var_9d15330b141fe52f];
        var_ec9f7866b833b77 = [level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin, undefined, 350];
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_ec9f7866b833b77;

        if(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6.size > 0) {
          var_92219e1f001b958d = function_47c86977a18df38b(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6, level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin);

          if(var_92219e1f001b958d) {
            data = [var_92219e1f001b958d.e_mover, 30, undefined, undefined, undefined, var_92219e1f001b958d];
            var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = data;
          }
        }

        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_fd0822654892a253");
        return;
      }
    } else {
      if(!function_83be1c87382f0d()) {
        var_8402507524dd858a = #"hash_cd6b90bd78df30d5";

        if(function_ebf05edbd73f2f6c()) {
          var_8402507524dd858a = #"hash_9346f8142c0cfb04";
        }

        var_5b26823cf1b5c5fc = function_8f95ba5a5923ab89(level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece[0].origin);
        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", var_8402507524dd858a);
        return;
      }

      var_5b26823cf1b5c5fc = function_1c52d71139cb66a6();
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_cd6b90bd78df30d5");
      return;
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_8c2aadf3a579e321") {
    if(!level utility::flag("doorbuy_door_19_opened")) {
      if(level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a) {
        var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a, 45, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a]];
        var_ec9f7866b833b77 = [level.var_b23ac8fd1c2b70e6.var_79fc0cd2f8572e6a.origin, undefined, 200];
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_ec9f7866b833b77;
      }

      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_781d01329fb55f99");
      return;
    } else {
      var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24, 175, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24]];
      var_ec9f7866b833b77 = [level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin, undefined, 300];
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_ec9f7866b833b77;
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_342813bb373007b2");
      return;
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_72fce2c00f911a88" || var_f1fda4194b5323db.ref == #"hash_8f84615ebd6df36d" || var_f1fda4194b5323db.ref == #"hash_f97fd6235be10e93") {
    if(level utility::flag("w_p_d_a_orchid")) {
      return;
    }

    if(level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24) {
      var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24, 175, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24]];
      var_ec9f7866b833b77 = [level.var_b23ac8fd1c2b70e6.var_ac215b2610c6fd24.origin, undefined, 385];
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_ec9f7866b833b77;
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_342813bb373007b2");
      return;
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_35331de6580ad19f") {
    level thread zm_quest::update_guidance(undefined, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_23fa664b7e5916ab");
    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_90cb42c3585aefad") {
    if(!level utility::flag("WW_A_P_IN_USE")) {
      foreach(player in level.players) {
        player zm_quest::function_fb3af5600f6a9441(0, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f8bc493a69be44cb");
        player zm_quest::function_fba942a1cfd85f5d(0, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f8bc493a69be44cb");
      }

      if(!level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05) {
        level thread zm_quest::update_guidance(undefined, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_23fa664b7e5916ab");
        return;
      } else {
        var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05, 25]];
        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_5dd5de27ba387d70");
        return;
      }
    } else {
      var_fe0e62bba060478e = undefined;

      if(!level utility::flag("w_s_10_p_3_c_cinder")) {
        if(!level utility::flag("w_f_b_b_talon")) {
          if(level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef) {
            var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef, 25, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef]];
          }

          var_fe0e62bba060478e = #"hash_90615258647742a";
        } else {
          if(level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef) {
            var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef, 15, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_aa805dd37f65e2ef]];
          }

          var_fe0e62bba060478e = #"hash_f454d792afd3fa3";
        }
      } else if(!level utility::flag("w_s_10_p_1_c_comet")) {
        if(!level utility::flag("w_a_p_s_s_h_lagoon")) {
          if(level.var_b23ac8fd1c2b70e6.var_4525e9fdc86bc875) {
            var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_4525e9fdc86bc875, 75, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_4525e9fdc86bc875]];
          }

          var_fe0e62bba060478e = #"hash_b783ba09040053a2";
        } else {
          if(level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa) {
            var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa, 20, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_994464a9f1260efa]];
          }

          var_fe0e62bba060478e = #"hash_491f7aeb7a89249";
        }
      } else if(!level utility::flag("w_s_10_p_2_c_marble")) {
        if(!level utility::flag("w_a_p_b_s_h_meadow")) {
          var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec.origin + (5, 20, 40), 0, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec]];
          var_fe0e62bba060478e = #"hash_92a31c2c383c02b4";
        } else {
          var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec, 20, undefined, undefined, undefined, level.var_b23ac8fd1c2b70e6.var_de802b8f9da043ec]];
          var_fe0e62bba060478e = #"hash_c90be47d6cc9cc13";
        }
      }

      if(var_fe0e62bba060478e) {
        level thread function_a446e2f865dc4ffa(var_5b26823cf1b5c5fc, var_fe0e62bba060478e);
        return;
      }
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_af2ced65bcdf8be7") {
    if(!level utility::flag("w_r_o_bravo")) {
      if(level.var_b23ac8fd1c2b70e6.var_87f5f6d1b57915b5) {
        var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_87f5f6d1b57915b5, 25]];
        var_ec9f7866b833b77 = [level.var_b23ac8fd1c2b70e6.var_87f5f6d1b57915b5, undefined, 200];
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_ec9f7866b833b77;
      }

      level thread function_f6e32bbfb848f529(var_5b26823cf1b5c5fc, #"hash_cfaef163ff4e3eb2");
      return;
    } else if(!function_1c09266e1831c289()) {
      var_5b26823cf1b5c5fc = function_a0fef6d08103ac25();
      level thread function_f6e32bbfb848f529(var_5b26823cf1b5c5fc, #"hash_cf43b8bbcda4de14");
      return;
    } else if(level zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_9e7168e698578945") == 1) {
      level thread function_f6e32bbfb848f529(undefined, #"hash_83156b6f94f8b901");
      return;
    } else if(!function_28b4c383f06f8181()) {
      var_edf5c0dd317d0d99 = level function_c3262176052b9bb8();
      var_8b70d8aedcddc58c = var_edf5c0dd317d0d99.var_11a1b4fdfcff7bb8.origin + anglesToForward(var_edf5c0dd317d0d99.var_11a1b4fdfcff7bb8.angles) * 15;
      var_5b26823cf1b5c5fc = [[var_8b70d8aedcddc58c, 15]];
      level thread function_f6e32bbfb848f529(var_5b26823cf1b5c5fc, var_edf5c0dd317d0d99.var_8402507524dd858a);
      return;
    } else {
      if(level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle) {
        var_8b70d8aedcddc58c = level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle.origin + anglesToForward(level.var_b23ac8fd1c2b70e6.var_1ea0b28c0ef8cc7f.handle.angles) * 15;
        var_5b26823cf1b5c5fc = [[var_8b70d8aedcddc58c, 15]];
      }

      level thread function_f6e32bbfb848f529(var_5b26823cf1b5c5fc, #"hash_571f27482dab434c");
      return;
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"craft_ww") {
    if(!level utility::flag("w_o_d_a_pioneer")) {
      if(!function_83be1c87382f0d()) {
        var_8402507524dd858a = #"hash_c861ac190f946cdf";
        var_5b26823cf1b5c5fc = function_8f95ba5a5923ab89(level.var_b23ac8fd1c2b70e6.Anvil.origin);

        if(function_ebf05edbd73f2f6c()) {
          var_8402507524dd858a = #"hash_c37522f1f41fa5b9";
        }

        level thread function_f6e32bbfb848f529(var_5b26823cf1b5c5fc, var_8402507524dd858a);
        return;
      }

      var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.Anvil.origin + (100, 100, 100), 50]];
      var_ec9f7866b833b77 = [level.var_b23ac8fd1c2b70e6.Anvil.origin + (100, 100, 100), undefined, 300];
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_ec9f7866b833b77;
      level thread function_f6e32bbfb848f529(var_5b26823cf1b5c5fc, #"hash_c861ac190f946cdf");
      return;
    } else {
      var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.Anvil, 60]];
      level thread function_f6e32bbfb848f529(var_5b26823cf1b5c5fc, #"craft_ww");
      return;
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_b8398774d01d2afb") {
    if(!zm_quest::function_625cc874b6861487(level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_b8398774d01d2afb")) {
      if(level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08) {
        var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08, 15]];
      }

      level thread function_f6e32bbfb848f529(var_5b26823cf1b5c5fc, #"hash_b8398774d01d2afb");
    }

    return;
  }

  return;
}

function private function_a446e2f865dc4ffa(var_5b26823cf1b5c5fc, var_fe0e62bba060478e) {
  level zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", var_fe0e62bba060478e);

  foreach(player in level.players) {
    if(!player utility::ent_flag("WW_PLAYER_IN_A_P_SPACE")) {
      level zm_quest::function_38cacc34ddb8431c(player);
      player zm_quest::function_fba942a1cfd85f5d(1, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f8bc493a69be44cb");
      player zm_quest::function_fb3af5600f6a9441(2, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f8bc493a69be44cb");
      continue;
    }

    level zm_quest::function_1a1a1e0bd84ac45e(player);
    player zm_quest::function_fb3af5600f6a9441(0, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f8bc493a69be44cb");
    player zm_quest::function_fba942a1cfd85f5d(0, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_f8bc493a69be44cb");
  }
}

function private function_f6e32bbfb848f529(var_5b26823cf1b5c5fc, var_fe0e62bba060478e) {
  level zm_quest::update_guidance(var_5b26823cf1b5c5fc, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", var_fe0e62bba060478e);
  level function_b20f75e74697d6ea();
}

function private function_b20f75e74697d6ea() {
  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  foreach(player in level.players) {
    level function_bc0bd512e7665b79(player);
  }
}

function private function_bc0bd512e7665b79(player) {
  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  if(level function_d58969903c25908d(player)) {
    level function_20ad5497bf00acb0(player);
    return;
  }

  level function_110ad7630542da97(player);
}

function private function_d58969903c25908d(player) {
  if(!isalive(player)) {
    return false;
  }

  if(!player utility::ent_flag("WW_PLAYER_IN_A_P_SPACE")) {
    return false;
  }

  if(!level.var_b23ac8fd1c2b70e6.var_7ba53ebdc38a4c73) {
    return false;
  }

  if(level.var_b23ac8fd1c2b70e6.completed) {
    return false;
  }

  var_f1fda4194b5323db = level.var_b23ac8fd1c2b70e6.steps[level.var_b23ac8fd1c2b70e6.var_7be076c9078045aa];
  return var_f1fda4194b5323db.ref != #"hash_90cb42c3585aefad";
}

function private function_20ad5497bf00acb0(player) {
  level zm_quest::function_38cacc34ddb8431c(player);

  if(!player.var_eb32cd3ef0f9a8b0) {
    player zm_quest::function_fba942a1cfd85f5d(1, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_50a71d9f124bc87b");
    player zm_quest::function_fb3af5600f6a9441(2, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_50a71d9f124bc87b");
    player.var_eb32cd3ef0f9a8b0 = 1;
  }

  if(!player.var_44d3167de9585c69) {
    objective_name = "scarab_wwq_astral_exit_" + player getentitynumber();
    player.var_44d3167de9585c69 = zm_quest::function_b98d4144845ffc13(objective_name, 1, "ui_icon_zm_objective", "icon_small_medium", "current", level.var_b23ac8fd1c2b70e6.var_7ba53ebdc38a4c73.origin + (0, 0, 35), undefined, undefined, undefined, 0, 0);

    foreach(other_player in level.players) {
      if(other_player == player) {
        objidpoolmanager::objective_playermask_addshowplayer(player.var_44d3167de9585c69, other_player);
        continue;
      }

      objidpoolmanager::objective_playermask_hidefrom(player.var_44d3167de9585c69, other_player);
    }
  }
}

function private function_110ad7630542da97(player) {
  if(!isalive(player)) {
    return;
  }

  if(player.var_eb32cd3ef0f9a8b0) {
    player zm_quest::function_fb3af5600f6a9441(0, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_50a71d9f124bc87b");
    player zm_quest::function_fba942a1cfd85f5d(0, 0, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", #"hash_50a71d9f124bc87b");
    level zm_quest::function_1a1a1e0bd84ac45e(player);
    player.var_eb32cd3ef0f9a8b0 = 0;
  }

  if(player.var_44d3167de9585c69) {
    zm_quest::function_935902a323ff8f4a(player.var_44d3167de9585c69);
    player.var_44d3167de9585c69 = undefined;
  }
}

function private function_83be1c87382f0d() {
  foreach(player in level.players) {
    if(player.var_819dfee5ff9a56d6) {
      return true;
    }
  }

  return false;
}

function private function_ebf05edbd73f2f6c() {
  if(level.players.size != 1) {
    return false;
  }

  player = level.players[0];

  if(!player.var_3e0f7f960c2c8974 || !level.var_b6a4b93f9f863428) {
    return false;
  }

  return player.var_3e0f7f960c2c8974 >= level.var_b6a4b93f9f863428 && !level utility::flag("ncfd_infinite_grapple_enabled");
}

function private function_c37ba2f04a71f3d9() {
  if(!level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf) {
    return;
  }

  foreach(player in level.players) {
    if(player.origin[2] > 1990 && distancesquared(player.origin, level.var_b23ac8fd1c2b70e6.var_8df3ff996389aaf.origin) <= squared(850)) {
      return 1;
    }
  }

  return 0;
}

function private function_8f95ba5a5923ab89(origin) {
  if(!isDefined(level.var_373ac71123cfade7) || !level.var_373ac71123cfade7.size) {
    return;
  }

  PEDESTAL = function_47c86977a18df38b(level.var_373ac71123cfade7, origin);

  if(!isDefined(PEDESTAL)) {
    return;
  }

  return [[PEDESTAL, 65, undefined, undefined, undefined, PEDESTAL]];
}

function private function_1c52d71139cb66a6() {
  var_5b26823cf1b5c5fc = [];
  var_9a5d6d384546f1e5 = level function_7856aa011394dbd8();

  if(!var_9a5d6d384546f1e5) {
    return var_5b26823cf1b5c5fc;
  }

  icon_offset = 40;

  if(var_9a5d6d384546f1e5.n_index >= level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece.size - 1) {
    icon_offset = 15;
  }

  var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_9a5d6d384546f1e5, icon_offset];
  return var_5b26823cf1b5c5fc;
}

function private function_81c161b5e09ff273(Prism) {
  if(!Prism.n_index) {
    return false;
  }

  if(Prism.n_index < 0 || Prism.n_index >= level.var_b23ac8fd1c2b70e6.var_493139418f5e8ea3.size) {
    return false;
  }

  return Prism.var_15f69f103ace73b8 == level.var_b23ac8fd1c2b70e6.var_493139418f5e8ea3[Prism.n_index];
}

function private function_7856aa011394dbd8() {
  foreach(Prism in level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece) {
    if(!Prism utility::ent_flag("w_l_b_o_p_cascade")) {
      var_d02a633298956d19 = level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece[Prism.n_index - 1];

      if(!var_d02a633298956d19 || level function_81c161b5e09ff273(var_d02a633298956d19)) {
        return;
      }

      return var_d02a633298956d19;
    }
  }

  var_3ebcc8f5cf8692d8 = level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece[level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece.size - 1];

  if(!var_3ebcc8f5cf8692d8 || level function_81c161b5e09ff273(var_3ebcc8f5cf8692d8)) {
    return;
  }

  return var_3ebcc8f5cf8692d8;
}

function private function_891ce73ab5b1601a(Prism) {
  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return true;
  }

  if(!level.var_b23ac8fd1c2b70e6.var_6f55c13e5e9e6f05 || !level.var_b23ac8fd1c2b70e6.var_6f55c13e5e9e6f05.base utility::ent_flag("p_p_ion")) {
    return false;
  }

  if(level function_81c161b5e09ff273(Prism)) {
    return false;
  }

  var_9a5d6d384546f1e5 = level function_7856aa011394dbd8();
  return isDefined(var_9a5d6d384546f1e5) && var_9a5d6d384546f1e5 == Prism;
}

function private function_b74ce1f5c7231e91() {
  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  foreach(Prism in level.var_b23ac8fd1c2b70e6.var_53fe245e95326ece) {
    if(level function_891ce73ab5b1601a(Prism)) {
      Prism.HOLDER setscriptablepartstate("grapple", "on");
      continue;
    }

    Prism.HOLDER setscriptablepartstate("grapple", "off");
  }
}

function private function_b066116afb073734() {
  var_82eb04176f761348 = [#"hash_14a82292745097e8", #"hash_d317f85aacdfa3be", #"hash_ed19d0ee322625a4", #"hash_f710a386d500e8bf", #"hash_bba9f5a0336cdda", #"hash_c1eafef1b0f40b9f", #"hash_9043af1ba1ab447f", #"hash_b47d90efa577f65d", #"hash_88e1696f329a5587", #"hash_cd6b90bd78df30d5", #"hash_781d01329fb55f99", #"hash_342813bb373007b2", #"hash_fd0822654892a253", #"hash_4a672453c726a415", #"hash_a72532ff777d2e16", #"hash_f2b0db72b39cf15e", #"hash_f6a9fdb2540ecd54", #"hash_23fa664b7e5916ab", #"hash_5dd5de27ba387d70", #"hash_90615258647742a", #"hash_f454d792afd3fa3", #"hash_b783ba09040053a2", #"hash_92a31c2c383c02b4", #"hash_491f7aeb7a89249", #"hash_c90be47d6cc9cc13", #"hash_cfaef163ff4e3eb2", #"hash_26f232caee2d1e8b", #"hash_cf43b8bbcda4de14", #"hash_bc9ea5a8446143f0", #"hash_bc9ea8a844614909", #"hash_bc9ea7a844614756", #"hash_2140bd1b357364c1", #"hash_2140ba1b35735fa8", #"hash_2140bb1b3573615b", #"hash_a7a4c908b2f22490", #"hash_a7a4cc08b2f229a9", #"hash_a7a4cb08b2f227f6", #"hash_571f27482dab434c", #"hash_83156b6f94f8b901", #"hash_50a71d9f124bc87b", #"hash_c37522f1f41fa5b9", #"hash_f8bc493a69be44cb", #"hash_c861ac190f946cdf", #"craft_ww", #"hash_b8398774d01d2afb", #"hash_741539e72c10f856", #"hash_9346f8142c0cfb04", #"wwq_complete"];

  foreach(step in var_82eb04176f761348) {
    level zm_quest::function_fb3af5600f6a9441(0, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", step);
    level zm_quest::function_fba942a1cfd85f5d(0, 1, level zm_quest::function_b0a5181ebe7bb905() ? #"hash_e01621c22e6f07ca" : #"hash_76889bf443d125bb", step);
  }
}

function private function_e3883d62f9f901fa(params) {
  function_ecf3aaf13fa4221();
}

function private function_cbdaf3c08c739ebb(params) {
  function_900fb8603ba46be8();
}

function private function_c201b94930a53581(params) {
  var_4c79214a12fe3081 = level.var_b23ac8fd1c2b70e6.var_a2be214d8c2fa691;
  var_5715fa204db7f041 = "RIDDLE SOLUTION: Galaxy -> " + level function_1ae065b26e8d5607(var_4c79214a12fe3081[0]);
  var_5715fa204db7f041 += ", Moon -> " + level function_1ae065b26e8d5607(var_4c79214a12fe3081[1]);
  var_5715fa204db7f041 += ", Star -> " + level function_1ae065b26e8d5607(var_4c79214a12fe3081[3]);
  var_5715fa204db7f041 += ", Comet -> " + level function_1ae065b26e8d5607(var_4c79214a12fe3081[2]);
  iprintlnbold(var_5715fa204db7f041);
}

function private function_1ae065b26e8d5607(str_direction) {
  switch (str_direction) {
    case #"hash_b9ff0a9f617355e4":
      return "North";
    case #"hash_fbd39e4f5634905a":
      return "South";
    case #"hash_22ce3b03c1e51a9c":
      return "East";
    case #"hash_a1e9b77432f55b0e":
      return "West";
    default:
      return str_direction;
  }
}

function private function_ecf3aaf13fa4221() {
  player = level.players[0];

  if(!player) {
    return;
  }

  var_f7bf378135491da8 = utility::getStruct("lc_a_p_spawn_parent", "targetname");
  [dest] = utility::getStructArray(var_f7bf378135491da8.target, "targetname");
  player setOrigin(dest.origin);

  if(dest.angles) {
    player setplayerangles(dest.angles);
  }

  iprintlnbold("<dev string:x1b1>");
}

function private function_900fb8603ba46be8() {
  player = level.players[0];

  if(!player) {
    return;
  }

  if(!level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05) {
    function_cdb86f0d1ce0e3a9();
  }

  if(!level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05) {
    iprintlnbold("<dev string:x1c8>");

    return;
  }

  level function_5763786d82e3c364(player, 1);

  iprintlnbold("<dev string:x1e5>");
}

function private function_bf2adfe1889f12bb() {
  devgui::function_9082edeb5db93280("<dev string:x201>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x21b>", "<dev string:x235>", &function_d888497493329c11);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x249>", "<dev string:x268>", &function_cdb86f0d1ce0e3a9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x281>", "<dev string:x296>", &function_8d4879bb6584df23);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2a5>", "<dev string:x2c0>", &function_cc84d3374ef86dcf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2d5>", "<dev string:x2f6>", &function_8ec5b556e8d7dd7e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x311>", "<dev string:x334>", &function_e4d64fe2d05c77c5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x357>", "<dev string:x36b>", &function_5a890d3e0adbdbf1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x379>", "<dev string:x398>", &function_6483b632d134d216);
  devgui::function_77df7fe7dd273e10();
}

function private debug_print_text(origin, text, var_699de15e0d3bf95d) {
  level endon(#"game_ended");

  if(var_699de15e0d3bf95d) {
    self endon(var_699de15e0d3bf95d);
  }

  while(true) {
    print3d(origin, text, undefined, undefined, undefined, undefined, 1);
    waitframe();
  }
}

function private function_d888497493329c11() {
  level utility::flag_set("<dev string:x3b1>");
  level function_119b591f0edba006();
  level thread function_5cc6c228350c4da9();
}

function private function_cdb86f0d1ce0e3a9() {
  var_62952a5ed9327eaf = zm_quest::function_878e500f7d327f32(#"hash_76889bf443d125bb", #"hash_f97fd6235be10e93");

  if(!var_62952a5ed9327eaf.completed) {
    foreach(step in level.var_b23ac8fd1c2b70e6.steps) {
      if(step.ref == #"hash_90cb42c3585aefad") {
        break;
      }

      zm_quest::function_e65609834444650c(step);
    }
  }

  level function_918691752e8470dd();
}

function private function_8d4879bb6584df23() {
  level function_fab1326dee9905e(undefined);
}

function private function_cc84d3374ef86dcf() {
  function_ecf3aaf13fa4221();
}

function private function_8ec5b556e8d7dd7e() {
  function_900fb8603ba46be8();
}

function private function_e4d64fe2d05c77c5() {
  player = level.players[0];
  var_3530c91bc79c1c9e = anglesToForward(player getplayerangles());
  result = trace::ray_trace(player getEye(), player getEye() + var_3530c91bc79c1c9e * 10000, undefined, undefined, undefined, undefined, 1);

  if(isDefined(result["<dev string:x3be>"])) {
    spawner = {
      #origin: result["<dev string:x3be>"]
    };

    if(!isDefined(level.var_b23ac8fd1c2b70e6.var_858df476a878f27e)) {
      level.var_b23ac8fd1c2b70e6.var_858df476a878f27e = [];
    }

    zombie = function_54d1adbb85f0d5ca("<dev string:x3c7>", spawner, zm_utility::get_round_number() + 3, level.var_b23ac8fd1c2b70e6.var_858df476a878f27e);

    if(zombie) {
      zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("<dev string:x3f1>" == "<dev string:x3f8>" || "<dev string:x3f1>" == "<dev string:x3f1>") ? "<dev string:x405>" : level.gametypebundle.var_25934546ad2751f3 && "<dev string:x3f1>" == "<dev string:x3f8>" ? "<dev string:x3f1>" : level.gametypebundle.var_ed84de94958fe6c0 && "<dev string:x3f1>" == "<dev string:x3f1>" ? "<dev string:x405>" : "<dev string:x3f1>", "<dev string:x409>", 6);
      zombie function_c0b1d35bc1be7a69();
    }
  }
}

function private function_5a890d3e0adbdbf1() {
  if(level.var_b23ac8fd1c2b70e6.Anvil) {
    pos = level.var_b23ac8fd1c2b70e6.Anvil.origin + (100, 100, 100);
    command = "<dev string:x413>" + pos;
    adddebugcommand(command);
    iprintlnbold("<dev string:x41f>");
  }
}

function private function_6483b632d134d216() {
  if(!isDefined(level.var_b23ac8fd1c2b70e6.var_ab92bfe9265466e8)) {
    level.var_b23ac8fd1c2b70e6.var_ab92bfe9265466e8 = 1;
  }

  level.var_b23ac8fd1c2b70e6.var_ab92bfe9265466e8 = !level.var_b23ac8fd1c2b70e6.var_ab92bfe9265466e8;

  if(level.var_b23ac8fd1c2b70e6.var_ab92bfe9265466e8) {
    level.players[0] val::set(#"hash_76889bf443d125bb", "<dev string:x42f>", 1);
    iprintlnbold("<dev string:x44b>");
    return;
  }

  level.players[0] val::set(#"hash_76889bf443d125bb", "<dev string:x42f>", 0);
  iprintlnbold("<dev string:x46f>");
}

# /