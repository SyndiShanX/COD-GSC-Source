/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_mq_quest.gsc
***********************************************************************/

#using scripts\mp\zm\systems\zm_livingworld.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\common\intel.gsc;
#using scripts\common\interactive_notes.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ninja_kite.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_murder_holes.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_weather_ash.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4c1c79908638037;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_assault_rounds.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_boss_fight.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\systems\zm_music.gsc;
#using script_5a0c375c28690264;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_weather_sakura.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\easing;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\weapons;

#namespace namespace_349d4fd47e0f84fd;

function private autoexec __init__system__() {
  system::register(#"hash_bdb609e170f7f8b1", #"zm_quest", &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function function_7cf8dacb278a2665() {
  if(!getdvarint(@ "hash_a825ba42709ae0a9", 0)) {
    return;
  }

  scene::add_scene_func("sat_cin_zm_vig_pap_smash_grab", &function_b534f739af4f3c49, "callback_play");
  scene::add_scene_func("sat_cin_zm_vig_pap_smash_grab", &function_26600a0de797bdbf, "callback_done");
  zm_vo::function_65f03bd58b4aa("sat_zm_quest_hornet_purse", 1);
  level utility::flag_wait("zm_quest_initialized");
  level.hornet_mq = zm_quest::get_quest(#"hash_bdb609e170f7f8b1");
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_3ff360288af44021", &function_800e934efeb3fe9d, &function_5ca9dbf851e48b0a);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_f5cff9217f4e4674", &function_800e904efeb3f804, &function_5ca9daf851e488d7);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_f51b57687d36216a", &function_800e914efeb3fa37, &function_5ca9d9f851e486a4);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_c865abef877aecdb", &function_800e8e4efeb3f39e, &function_5ca9d8f851e48471);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_e4040d7209af1d17", &function_800e8f4efeb3f5d1, &function_5ca9d7f851e4823e);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_7f12f627b62cc20e", &function_800e8c4efeb3ef38, &function_5ca9d6f851e4800b);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_e29d8253603c9b5f", &function_800e8d4efeb3f16b, &function_5ca9d5f851e47dd8);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_466b7049ee9ee8ab", &function_800e8a4efeb3ead2, &function_5ca9d4f851e47ba5);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_9bb08f6254a92708", &function_800e8b4efeb3ed05, &function_5ca9d3f851e47972);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_49905238f50ff829", &function_540ca3ba25d91677, &function_ae19fd1c199e308e);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_df33888db858b0b", &function_540ca2ba25d91444, &function_ae19fe1c199e32c1);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_8fb3ce66355ef2a6", &function_540ca5ba25d91add, &function_ae19fb1c199e2c28);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_e13f3a4a4601bbff", &function_540ca4ba25d918aa, &function_ae19fc1c199e2e5b);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_3c6009c2d3960e29", &function_540c9fba25d90dab, &function_ae1a011c199e395a);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_65606753e026db1b", &function_540c9eba25d90b78, &function_ae1a021c199e3b8d);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_28e1b06a314650f", &function_540ca1ba25d91211, &function_ae19ff1c199e34f4);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_d557a3f6944aa9e5", &function_540ca0ba25d90fde, &function_ae1a001c199e3727);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_3a088bfdf160e3e3", &function_540c9bba25d904df, &function_ae19f51c199e1ef6);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_c6b9bdd390523ca3", &function_540c9aba25d902ac, &function_ae19f61c199e2129);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_a75ca3a6f6c75897", &function_53ff91ba25cada5c, &function_ae15771c19991405);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_8ba36abc2818e4fb", &function_53ff92ba25cadc8f, &function_ae15761c199911d2);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_a79bdc3b4712faa3", &function_53ff93ba25cadec2, &function_ae15751c19990f9f);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_9e3843889c7c2988", &function_53ff94ba25cae0f5, &function_ae15741c19990d6c);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_1bea83a30287b264", &function_53ff8dba25cad190, &function_ae15731c19990b39);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_5027dfdfd6254fc7", &function_53ff8eba25cad3c3, &function_ae15721c19990906);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_c677c4d75f4818dc", &function_53ff8fba25cad5f6, &function_ae15711c199906d3);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_b6128d4a2d97e51c", &function_53ff90ba25cad829, &function_ae15701c199904a0);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_1614fe8d46a8e55a", &function_53ff99ba25caebf4, &function_ae157f1c1999259d);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_9f78cf3a9c5d4201", &function_53ff9aba25caee27, &function_ae157e1c1999236a);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_e42bbd92f05f883c", &function_540397ba25cedd65, &function_ae10f11c1993f77c);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_2d5ad53c458d8ec5", &function_540396ba25cedb32, &function_ae10f21c1993f9af);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_c133b34a34982f8e", &function_540395ba25ced8ff, &function_ae10f31c1993fbe2);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_7b20f7547fcc986e", &function_540394ba25ced6cc, &function_ae10f41c1993fe15);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_9a1fed7d53840437", &function_540393ba25ced499, &function_ae10ed1c1993eeb0);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"hash_918dfd4051177f33", &function_540392ba25ced266, &function_ae10ee1c1993f0e3);
  zm_quest::register_quest_step(#"hash_bdb609e170f7f8b1", #"release_pearl", &function_540391ba25ced033, &function_ae10ef1c1993f316);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_fdceacd4a723e647", &function_a4f35c61acb88b1);
  equipment_mp::function_2e4e9b7492b36578("equip_frag_hsg");
  level callback::add("special_round_scheduled", &function_9606e29bd262152e);

  function_ec607680b6966673();
}

function function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_a825ba42709ae0a9", 0)) {
    return;
  }

  level.hornet_mq.throttle = throttle::throttle_initialize("hornet_mq", 1);
  level callback::add(#"player_connect", &on_player_connect);
  level callback::add("quest_item_used", &quest_item_used);
  level callback::add(#"hash_c677129e3ed530bc", &function_1dff160fff0074b9);
  level scriptable::scriptable_addusedcallback(&function_44da2a208ba2b248);
  level callback::add(#"hash_192d68b28556705b", &function_68e05ff94a2c5cd1);
  level scriptable::scriptable_adddamagedcallback(&function_9a415159d7ab174);
  level scriptable::scriptable_adddamagedcallback(&function_1d34aa3d950d5995);
  level scriptable::scriptable_adddamagedcallback(&function_ace528f06f6036e8);

  if(!getdvarint(@ "hash_fc73cc5cdf1c91a4", 0)) {
    level thread zm_quest::start_quest(#"hash_bdb609e170f7f8b1");
  }

  level thread function_d715f0ecb5971f8b();
  level function_6b244e1917bc8dfa();
  level function_5487c8248254da36();
  level function_55bd8fda463a5a25();
  level thread function_5681c7358cb91632();
  level function_fa0b214b7ee1dda7();
  level function_e8db64716aefd75d();
  level thread function_fb612c5b8894d299();
  level thread function_c1ff532f5da769fe();
  level thread function_eaecbd445c6db062();
  level thread function_cef208d60878faf();
  level thread function_336649340b59f84e();
  level thread function_af35f969e0690f29();
  level thread function_3b0435cdfefa8a5f();
  level thread function_a82b58868927f4ae();
  level thread function_ce7b9e55c10eef1f();
  level function_5d274e338622e7b7();
  level thread function_4b1fb87387d01647();
  level thread function_56733592b8210253();
  level function_f8d98378233b0d78();
  level thread function_ea169a9c73ed10ba();
  level thread function_b73404d10feb09eb();
  level thread function_eff0f78aa264032a();
  level thread function_ef0036fdd770b14d();
  level thread function_fb4e8f531e1e476b();
  level thread function_b8dfbdb19fb7f856();
  level thread function_2609ec2fda6e6a5e();
  level thread function_441e4fbb58069b06();
  level thread function_c1827b18275d55d7();
  level utility::flag_set("mq_setup_complete");
}

function function_51445825201dd469() {
  level endon(#"game_ended");
  level utility::flag_wait("");
  level thread zm_quest::start_quest(#"hash_bdb609e170f7f8b1");
}

function function_d715f0ecb5971f8b() {
  level zm_save::function_1f44a48caae2acbf();
  solution = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_31a970df2e88b6ab");

  if(!isDefined(solution)) {
    solution = 0;
    solution = utility::function_5362640c80ccf9c5(solution, 0);
    var_a8a5b45b54e68519 = utility::array_random([6, 7, 8]);
    solution = utility::function_5362640c80ccf9c5(solution, var_a8a5b45b54e68519);

    if(var_a8a5b45b54e68519 == 6) {
      var_45826a2c03d171c9 = utility::array_random([3, 4]);
    } else if(var_a8a5b45b54e68519 == 7) {
      var_45826a2c03d171c9 = utility::array_random([4, 5]);
    } else if(var_a8a5b45b54e68519 == 8) {
      var_45826a2c03d171c9 = utility::array_random([3, 5]);
    }

    solution = utility::function_5362640c80ccf9c5(solution, var_45826a2c03d171c9);
    var_17011eaaeed2dd22 = utility::array_random([9, 10, 11]);
    solution = utility::function_5362640c80ccf9c5(solution, var_17011eaaeed2dd22);
    solution = utility::function_5362640c80ccf9c5(solution, 14);
    var_7561d869389158cf = utility::array_random([22, 23, 24, 25, 26, 27]);
    solution = utility::function_5362640c80ccf9c5(solution, var_7561d869389158cf);
  } else {
    var_a8a5b45b54e68519 = function_24ae2266c03ce254(solution, [6, 7, 8]);
    var_45826a2c03d171c9 = function_24ae2266c03ce254(solution, [3, 4, 5]);
    var_7561d869389158cf = function_24ae2266c03ce254(solution, [22, 23, 24, 25, 26, 27]);
  }

  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_31a970df2e88b6ab", solution);
  level.hornet_mq.var_ae406a1876805d9e = {
    #var_a8a5b45b54e68519: var_a8a5b45b54e68519, #var_45826a2c03d171c9: var_45826a2c03d171c9, #var_7561d869389158cf: var_7561d869389158cf
  };
  level.hornet_mq.var_6d782833c5091fad = {};
  level.hornet_mq.var_6d782833c5091fad function_becae23a8214b916(level.hornet_mq.var_ae406a1876805d9e);
  level.hornet_mq.var_ae406a1876805d9e.var_27f7bdd4ae02e1c6 = function_497d9478ac63940c(level.hornet_mq.var_ae406a1876805d9e);
  level utility::flag_set("mq_mss_init_complete");
}

function function_24ae2266c03ce254(solution, range) {
  foreach(index in range) {
    if(utility::function_e98a690ce7443031(solution, index)) {
      return index;
    }
  }
}

function function_becae23a8214b916(data) {
  var_a8a5b45b54e68519 = data.var_a8a5b45b54e68519;
  var_45826a2c03d171c9 = data.var_45826a2c03d171c9;
  var_7561d869389158cf = data.var_7561d869389158cf;

  if(var_a8a5b45b54e68519 == 6) {
    if(var_45826a2c03d171c9 == 3) {
      var_f4603954af61874 = "_paralysis";
    } else if(var_45826a2c03d171c9 == 4) {
      var_f4603954af61874 = "_plant";
    }
  } else if(var_a8a5b45b54e68519 == 7) {
    if(var_45826a2c03d171c9 == 4) {
      var_f4603954af61874 = "_food";
    } else if(var_45826a2c03d171c9 == 5) {
      var_f4603954af61874 = "_paralysis";
    }
  } else if(var_a8a5b45b54e68519 == 8) {
    if(var_45826a2c03d171c9 == 3) {
      var_f4603954af61874 = "_food";
    } else if(var_45826a2c03d171c9 == 5) {
      var_f4603954af61874 = "_plant";
    }
  }

  self.var_f4603954af61874 = var_f4603954af61874;
  self.var_3caa7b068d2f476b = var_7561d869389158cf;
  var_2c4dacaf2ddd9629 = [13, 14, 15];
  self.var_80e2d83e1c46eea0 = randomintrange(1, var_2c4dacaf2ddd9629.size + 1);
}

function function_1182df919f8e4d3f() {}

function function_497d9478ac63940c(data) {
  var_a8a5b45b54e68519 = data.var_a8a5b45b54e68519;
  var_7561d869389158cf = data.var_7561d869389158cf;
  var_92a1ffd152ee9e6d = level.hornet_mq.var_6d782833c5091fad.var_80e2d83e1c46eea0;

  switch (var_92a1ffd152ee9e6d) {
    case 1:
      var_3985cc0dc5074578 = 1;
      var_24063c09aff898b4 = 2;
      var_3efa72f0d6603be3 = 1;
      break;
    case 2:
      var_3985cc0dc5074578 = 2;
      var_24063c09aff898b4 = 3;
      var_3efa72f0d6603be3 = 2;
      break;
    case 3:
      var_3985cc0dc5074578 = 3;
      var_24063c09aff898b4 = 4;
      var_3efa72f0d6603be3 = 2;
      break;
  }

  if(var_a8a5b45b54e68519 == 6) {
    var_25f000309262da5c = var_3efa72f0d6603be3;
  } else if(var_a8a5b45b54e68519 == 7) {
    var_25f000309262da5c = var_3985cc0dc5074578;
  } else if(var_a8a5b45b54e68519 == 8) {
    var_25f000309262da5c = var_24063c09aff898b4;
  }

  switch (var_7561d869389158cf) {
    case 22:
      var_b4477182dd3c7a21 = 4;
      break;
    case 23:
      var_b4477182dd3c7a21 = 5;
      break;
    case 24:
      var_b4477182dd3c7a21 = 6;
      break;
    case 25:
      var_b4477182dd3c7a21 = 7;
      break;
    case 26:
      var_b4477182dd3c7a21 = 8;
      break;
    case 27:
      var_b4477182dd3c7a21 = 9;
      break;
  }

  if(var_b4477182dd3c7a21 - var_25f000309262da5c < 0) {
    var_b4477182dd3c7a21 += 12;
  }

  return var_b4477182dd3c7a21 - var_25f000309262da5c;
}

function function_a1eae3cc9a535084() {
  solution = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_31a970df2e88b6ab");

  if(!isDefined(level.hornet_mq.var_f6000573cce0112c)) {
    level.hornet_mq.var_f6000573cce0112c = 0;
  }

  level.hornet_mq.var_f6000573cce0112c += 1;

  foreach(table in level.hornet_mq.var_5dc688149749b1d1.tables) {
    var_e396dfde09e63718 = function_993f78bfb5b651e4(table.script_noteworthy);

    if(table.var_b5c1cde075286c75 != var_e396dfde09e63718) {
      return false;
    }
  }

  if(level.hornet_mq.var_a363886796acf98d.var_548e52a1f4fd7c99 != level.hornet_mq.var_ae406a1876805d9e.var_27f7bdd4ae02e1c6) {
    return false;
  }

  return true;
}

function function_993f78bfb5b651e4(var_aac00441414b1a) {
  solution = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_31a970df2e88b6ab");

  switch (var_aac00441414b1a) {
    case #"hash_90259d6c553fba32":
      var_94a83d6470bc99fa = 0;
      break;
    case #"hash_c775b6c10b66b7a":
      var_94a83d6470bc99fa = [3, 4, 5];
      break;
    case #"hash_890e226c519dc6ab":
      var_94a83d6470bc99fa = [6, 7, 8];
      break;
    case #"hash_2f27486c2242f37d":
      var_94a83d6470bc99fa = [9, 10, 11];
      break;
    case #"hash_2894da6c1f0a5e33":
      var_94a83d6470bc99fa = 14;
      break;
  }

  if(!isarray(var_94a83d6470bc99fa)) {
    var_94a83d6470bc99fa = [var_94a83d6470bc99fa];
  }

  foreach(var_30ba83ff8bc20cc0 in var_94a83d6470bc99fa) {
    if(utility::function_e98a690ce7443031(solution, var_30ba83ff8bc20cc0)) {
      var_66600a1be51efa02 = function_11889a50be16a152(var_30ba83ff8bc20cc0);
    }
  }

  return var_66600a1be51efa02;
}

function function_961f851ce570e9cb(var_aac00441414b1a) {
  if(var_aac00441414b1a != "acc") {
    return;
  }

  switch (function_993f78bfb5b651e4(var_aac00441414b1a)) {
    case #"hash_4e89e96c332989a2":
      var_13f984a7795b62dc = "zm_hornet_mq_acc_n";
      break;
    case #"hash_15519c6352de1cbf":
      var_13f984a7795b62dc = "zm_hornet_mq_acc_g";
      break;
    case #"hash_705898d5f7d98ffe":
      var_13f984a7795b62dc = "zm_hornet_mq_acc_m";
      break;
  }

  return var_13f984a7795b62dc;
}

function function_6e29e1bbb80eff60(var_85d6c71e334f1a13, var_b80830934ea8167a) {
  if(var_85d6c71e334f1a13) {
    foreach(zone in var_b80830934ea8167a) {
      level namespace_c885ed79305d37ad::function_a0ca938f7360747e(zone);
    }

    if(!level namespace_132acff499720d13::function_fa4f80c66cbb8d79()) {
      level namespace_132acff499720d13::function_447994b36acdda3d(1);
    }

    return;
  }

  foreach(zone in var_b80830934ea8167a) {
    level namespace_c885ed79305d37ad::function_35ed61636451860f(zone);
  }

  if(level namespace_132acff499720d13::function_fa4f80c66cbb8d79()) {
    level namespace_132acff499720d13::function_447994b36acdda3d(0);
  }
}

function private function_9947038abd0d1056(var_abb4f41617828d2b, player = undefined, var_4468da2c811ea3bf = 1) {
  if(var_abb4f41617828d2b == #"pip" || var_abb4f41617828d2b == #"case" || var_abb4f41617828d2b == #"hash_f60bfd190d07973d") {
    var_61875634df6beb8e = #"mq";
    var_adf950527690eb80 = #"hash_d8708b7b89741508";
    var_4468da2c811ea3bf = function_4f27d2823783c907(2, 1, 0);
  } else if(var_abb4f41617828d2b == #"hash_46cb6318e27fb955" || var_abb4f41617828d2b == #"hat" || var_abb4f41617828d2b == #"hash_e71fa2190541574b") {
    var_61875634df6beb8e = #"mq";
    var_adf950527690eb80 = #"hash_611c2d7b466a06a0";
    var_4468da2c811ea3bf = function_4f27d2823783c907(3, 4, 5);
  } else if(var_abb4f41617828d2b == #"hash_dc906d18febce179" || var_abb4f41617828d2b == #"hash_353d73dcd4cf7d1" || var_abb4f41617828d2b == #"hash_97c4dd0e3fe0fad8") {
    var_61875634df6beb8e = #"mq";
    var_adf950527690eb80 = #"hash_f1e4f87b97b870a5";
    var_4468da2c811ea3bf = function_4f27d2823783c907(8, 6, 7);
  } else if(var_abb4f41617828d2b == #"hrs" || var_abb4f41617828d2b == #"hash_74ec3def5fa94222" || var_abb4f41617828d2b == #"hash_dda83a9864de255f") {
    var_61875634df6beb8e = #"mq";
    var_adf950527690eb80 = #"hash_8c9b2a7b5f1a6f9b";
    var_4468da2c811ea3bf = function_4f27d2823783c907(10, 9, 11);
  } else if(var_abb4f41617828d2b == #"hank" || var_abb4f41617828d2b == #"med" || var_abb4f41617828d2b == #"carv") {
    var_61875634df6beb8e = #"mq";
    var_adf950527690eb80 = #"hash_81e5e87b58751475";
    var_4468da2c811ea3bf = function_4f27d2823783c907(12, 13, 14);
  } else {
    var_61875634df6beb8e = #"key_items";
    var_adf950527690eb80 = var_abb4f41617828d2b;
  }

  var_1717f2f0352ec3d5 = zm_quest::function_23669314446ef229(var_61875634df6beb8e);
  level zm_quest::function_b57dfe9625966b0b(var_61875634df6beb8e, var_1717f2f0352ec3d5, var_adf950527690eb80, var_4468da2c811ea3bf);

  if(var_adf950527690eb80 == #"hash_81e5e87b58751475" && var_4468da2c811ea3bf == 3) {
    return;
  }

  if(player) {
    level zm_quest::function_55fa563df88a2834(var_61875634df6beb8e, var_adf950527690eb80, var_4468da2c811ea3bf, player);
  }
}

function function_4f27d2823783c907(var_99647b7805fd76e5, var_9964787805fd704c, var_9964797805fd727f) {
  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a");

  if(!isDefined(var_bf79654b8635e648)) {
    var_bf79654b8635e648 = 0;
  }

  var_9905c935fb02de76 = 0;

  if(utility::function_e98a690ce7443031(var_bf79654b8635e648, var_99647b7805fd76e5)) {
    if(utility::function_e98a690ce7443031(var_bf79654b8635e648, var_9964787805fd704c)) {
      if(utility::function_e98a690ce7443031(var_bf79654b8635e648, var_9964797805fd727f)) {
        var_9905c935fb02de76 = 8;
      } else {
        var_9905c935fb02de76 = 5;
      }
    } else if(utility::function_e98a690ce7443031(var_bf79654b8635e648, var_9964797805fd727f)) {
      var_9905c935fb02de76 = 7;
    } else {
      var_9905c935fb02de76 = 2;
    }
  } else if(utility::function_e98a690ce7443031(var_bf79654b8635e648, var_9964787805fd704c)) {
    if(utility::function_e98a690ce7443031(var_bf79654b8635e648, var_9964797805fd727f)) {
      var_9905c935fb02de76 = 6;
    } else {
      var_9905c935fb02de76 = 3;
    }
  } else {
    var_9905c935fb02de76 = 4;
  }

  return var_9905c935fb02de76;
}

function function_cdc9ba0c3e381dfb(var_30ba83ff8bc20cc0) {
  switch (var_30ba83ff8bc20cc0) {
    case 0:
      item_ref = #"hash_f60bfd190d07973d";
      break;
    case 1:
      item_ref = #"case";
      break;
    case 2:
      item_ref = #"pip";
      break;
    case 3:
      item_ref = #"hash_46cb6318e27fb955";
      break;
    case 4:
      item_ref = #"hat";
      break;
    case 5:
      item_ref = #"hash_e71fa2190541574b";
      break;
    case 6:
      item_ref = #"hash_353d73dcd4cf7d1";
      break;
    case 7:
      item_ref = #"hash_dc906d18febce179";
      break;
    case 8:
      item_ref = #"hash_97c4dd0e3fe0fad8";
      break;
    case 9:
      item_ref = #"hash_74ec3def5fa94222";
      break;
    case 10:
      item_ref = #"hash_dda83a9864de255f";
      break;
    case 11:
      item_ref = #"hrs";
      break;
    case 12:
      item_ref = #"carv";
      break;
    case 13:
      item_ref = #"hank";
      break;
    case 14:
      item_ref = #"med";
      break;
    default:
      item_ref = undefined;
      break;
  }

  return item_ref;
}

function function_fb4e8f531e1e476b() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a") ?? 0;

  for(i = 0; i < 15; i++) {
    if(utility::function_e98a690ce7443031(var_bf79654b8635e648, i)) {
      item_ref = function_cdc9ba0c3e381dfb(i);

      if(isDefined(item_ref)) {
        function_9947038abd0d1056(item_ref);
      }
    }
  }
}

function private function_c1827b18275d55d7() {
  level utility::flag_wait("completed_ww_step_6");
  wait 1;
  level function_ecc91637c2a6fbb1();
}

function function_3582825f5c626855() {
  if(!level.var_1e1564f4cf6aa674) {
    return;
  }

  if(level utility::flag("ar_active")) {
    return;
  }

  zm_quest::function_317ab028e5aff982();
}

function function_ecc91637c2a6fbb1() {
  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  if(!utility::flag("completed_ww_step_6")) {
    return;
  }

  if(level utility::flag("ar_active")) {
    return;
  }

  if(level utility::flag("hornet_mq_mem_playing")) {
    return;
  }

  if(!level utility::flag("mq_step_1_complete")) {
    level thread function_9307e26fc6b1ac5b();
    return;
  }

  if(!level utility::flag("mq_step_3_complete")) {
    if(!level utility::flag("mq_step_3_mem_complete")) {
      memory_loc = utility::getStruct("memory_sus", "targetname");
      level thread zm_quest::update_guidance([[memory_loc.origin, 40]], #"hash_74ee170c00e5fa63", #"hash_70bbef9962d38614");
    } else {
      var_ad7d5b97217db5e2 = 0;

      foreach(player in level.players) {
        if(player utility::ent_flag("hornet_mq_guided_taking_high_path")) {
          var_ad7d5b97217db5e2 = 1;
        }
      }

      if(var_ad7d5b97217db5e2) {
        var_a14497753a66a0c5 = utility::getStruct("f_mask_spawn_loc", "targetname");
      } else {
        var_a14497753a66a0c5 = utility::getStruct("koinobori_high_model", "targetname");
      }

      level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_3753e3527897282");
    }

    return;
  }

  if(!level utility::flag("mq_step_4_complete")) {
    var_a14497753a66a0c5 = utility::getStruct("f_mask_place_loc", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_608ee2813cf035d1");
    return;
  }

  if(!level utility::flag("mq_step_5_complete")) {
    level thread function_b1a3e47b82db53();
    return;
  }

  if(!level utility::flag("mq_step_6_complete")) {
    var_a14497753a66a0c5 = utility::getStruct("f_mask_place_loc", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_7f12f627b62cc20e");
    return;
  }

  if(!level utility::flag("mq_step_7_complete")) {
    level thread function_f2a12bb986799e7a();
    return;
  }

  if(!level utility::flag("mq_step_8_complete")) {
    var_a14497753a66a0c5 = utility::getStruct("dir_es_loc", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_466b7049ee9ee8ab");
    return;
  }

  if(!level utility::flag("mq_step_9_complete")) {
    if(!level utility::flag("mq_directed_revealed_screen_sus")) {
      foreach(screen in level.hornet_mq.var_7b1c1ba1c42a2b20.var_9498424596754b4f) {
        if(screen.script_noteworthy == "sus") {
          var_a071c0075f72be64 = screen;
          break;
        }
      }

      level thread zm_quest::update_guidance([[var_a071c0075f72be64.origin]], #"hash_74ee170c00e5fa63", #"hash_502d6f82e2122239");
    } else {
      level thread function_eebef3bed7218046();
    }

    return;
  }

  if(!level utility::flag("mq_step_10_complete")) {
    var_a14497753a66a0c5 = utility::getStruct("cnp_coalesce_loc", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin], [var_a14497753a66a0c5.origin, 0, 500]], #"hash_74ee170c00e5fa63", #"hash_df33888db858b0b");
    return;
  }

  if(!level utility::flag("mq_step_11_complete")) {
    level thread zm_quest::update_guidance([[level.hornet_mq.var_60281651d2986943]], #"hash_74ee170c00e5fa63", #"hash_df33888db858b0b");
    return;
  }

  if(!level utility::flag("mq_step_12_complete")) {
    if(!callback::exists(#"player_connect", &function_9ae1fa35c0497979)) {
      level callback::add(#"player_connect", &function_9ae1fa35c0497979);
    }

    level thread function_638cef3204d15db7();
    return;
  }

  if(!level utility::flag("mq_step_13_complete")) {
    if(callback::exists(#"player_connect", &function_9ae1fa35c0497979)) {
      level callback::remove(#"player_connect", &function_9ae1fa35c0497979);
    }

    var_a14497753a66a0c5 = utility::getStruct("dir_es_loc", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_e13f3a4a4601bbff");
    return;
  }

  if(!level utility::flag("mq_step_14_complete")) {
    if(!level utility::flag("mq_directed_revealed_screen_acc")) {
      foreach(screen in level.hornet_mq.var_7b1c1ba1c42a2b20.var_9498424596754b4f) {
        if(screen.script_noteworthy == "acc") {
          var_a071c0075f72be64 = screen;
          break;
        }
      }

      level thread zm_quest::update_guidance([[var_a071c0075f72be64.origin]], #"hash_74ee170c00e5fa63", #"hash_502d6f82e2122239");
    } else {
      var_a14497753a66a0c5 = level.hornet_mq.var_281e6e15b7648d14[1][1];
      level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin, 32]], #"hash_74ee170c00e5fa63", #"hash_3c6009c2d3960e29");
    }

    return;
  }

  if(!level utility::flag("mq_step_15_complete") || isDefined(level.hornet_mq.var_870342c57e88eff7.var_d4bfa5414bc57134) || isDefined(level.hornet_mq.var_870342c57e88eff7.Pestle)) {
    if(isDefined(level.hornet_mq.var_870342c57e88eff7.var_d4bfa5414bc57134) && isDefined(level.hornet_mq.var_870342c57e88eff7.Pestle)) {
      var_a14497753a66a0c5 = (level.hornet_mq.var_870342c57e88eff7.var_d4bfa5414bc57134.origin + level.hornet_mq.var_870342c57e88eff7.Pestle.origin) / 2;
    } else if(isDefined(level.hornet_mq.var_870342c57e88eff7.var_d4bfa5414bc57134)) {
      var_a14497753a66a0c5 = level.hornet_mq.var_870342c57e88eff7.var_d4bfa5414bc57134.origin;
    } else if(isDefined(level.hornet_mq.var_870342c57e88eff7.Pestle)) {
      var_a14497753a66a0c5 = level.hornet_mq.var_870342c57e88eff7.Pestle.origin;
    }

    level thread zm_quest::update_guidance([[var_a14497753a66a0c5, 16]], #"hash_74ee170c00e5fa63", #"hash_65606753e026db1b");
    return;
  }

  if(!level utility::flag("mq_step_16_complete")) {
    var_a14497753a66a0c5 = utility::getStruct("ppl_txchr_0", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin, 16]], #"hash_74ee170c00e5fa63", #"hash_5ed5909e267fbe93");
    return;
  }

  if(!level utility::flag("mq_step_17_complete")) {
    var_a14497753a66a0c5 = utility::getStruct("ppl_txchr_0", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin, 16], [var_a14497753a66a0c5.origin, 0, 350]], #"hash_74ee170c00e5fa63", #"hash_d557a3f6944aa9e5");
    return;
  }

  if(!level utility::flag("mq_step_18_complete")) {
    var_a14497753a66a0c5 = utility::getStruct("ppl_txchr_0", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin, 16]], #"hash_74ee170c00e5fa63", #"hash_79c3a18887529d62");
    return;
  }

  if(!level utility::flag("mq_step_19_complete")) {
    level thread function_a4b3c6a115752f13();
    return;
  }

  if(!level utility::flag("mq_step_20_complete")) {
    var_a14497753a66a0c5 = utility::getStruct("dir_es_loc", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_4dce8349f27173fe");
    return;
  }

  if(!level utility::flag("mq_step_21_complete")) {
    if(!level utility::flag("mq_directed_revealed_screen_poi")) {
      foreach(screen in level.hornet_mq.var_7b1c1ba1c42a2b20.var_9498424596754b4f) {
        if(screen.script_noteworthy == "poi") {
          var_a071c0075f72be64 = screen;
          break;
        }
      }

      level thread zm_quest::update_guidance([[var_a071c0075f72be64.origin]], #"hash_74ee170c00e5fa63", #"hash_502d6f82e2122239");
    } else {
      var_dd4f64c5a98cbcce = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_e8d0ebab9c9c69e6") ?? 0;

      if(!utility::function_e98a690ce7443031(var_dd4f64c5a98cbcce, 0)) {
        var_a14497753a66a0c5 = utility::getStruct("knts_shard_spawn", "targetname");
        level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_532dda045fee7884");
      } else if(!utility::function_e98a690ce7443031(var_dd4f64c5a98cbcce, 1)) {
        var_a14497753a66a0c5 = utility::getStruct("knts_shard_spawn_2", "targetname");
        level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_532ddd045fee7d9d");
      }
    }

    return;
  }

  if(!level utility::flag("mq_step_22_complete")) {
    if(level.hornet_mq.var_c44feadec8f65180) {
      level thread zm_quest::update_guidance([[level.hornet_mq.var_c44feadec8f65180.origin]], #"hash_74ee170c00e5fa63", #"hash_532dda045fee7884");
    } else if(!level.hornet_mq.var_2cee07997960da74.sbl) {
      level thread zm_quest::update_guidance([[level.hornet_mq.var_4f641d5d0ca98ee7.interact.origin]], #"hash_74ee170c00e5fa63", #"hash_14d3993d57e50dae");
    } else {
      level thread zm_quest::update_guidance([[level.hornet_mq.var_2cee07997960da74.sbl.origin]], #"hash_74ee170c00e5fa63", #"hash_14d3983d57e50bfb");
    }

    return;
  }

  if(!level utility::flag("mq_step_23_complete")) {
    level thread zm_quest::update_guidance([[level.hornet_mq.var_2cee07997960da74.sbl.origin]], #"hash_74ee170c00e5fa63", #"hash_9e3843889c7c2988");
    return;
  }

  if(!level utility::flag("mq_step_24_complete")) {
    level thread zm_quest::update_guidance([[level.hornet_mq.var_2cee07997960da74.sbl.origin]], #"hash_74ee170c00e5fa63", #"hash_c612ef6ad1afe08e");
    return;
  }

  if(!level utility::flag("mq_step_25_complete")) {
    level thread function_c4417382baec757e();
    return;
  }

  if(!level utility::flag("mq_step_26_complete")) {
    if(isalive(level.hornet_mq.var_2e12c4ae0b8318e4)) {
      level thread zm_quest::update_guidance([[level.hornet_mq.var_2e12c4ae0b8318e4, 64]], #"hash_74ee170c00e5fa63", #"hash_c612f36ad1afe75a");
    } else {
      level thread zm_quest::update_guidance([[level.hornet_mq.var_14e2b5af3f8ececf.origin]], #"hash_74ee170c00e5fa63", #"hash_c612f26ad1afe5a7");
    }

    return;
  }

  if(!level utility::flag("mq_step_27_complete")) {
    var_a14497753a66a0c5 = utility::getStruct("dir_es_loc", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_b6128d4a2d97e51c");
    return;
  }

  if(!level utility::flag("mq_step_29_complete")) {
    if(!(level utility::flag("mq_directed_revealed_screen_loc_a") || level utility::flag("mq_directed_revealed_screen_loc_b") || level utility::flag("mq_directed_revealed_screen_loc_c") || level utility::flag("mq_directed_revealed_screen_loc"))) {
      foreach(screen in level.hornet_mq.var_7b1c1ba1c42a2b20.var_9498424596754b4f) {
        if(screen.script_noteworthy == "loc") {
          var_a071c0075f72be64 = screen;
          break;
        }
      }

      level thread zm_quest::update_guidance([[var_a071c0075f72be64.origin]], #"hash_74ee170c00e5fa63", #"hash_502d6f82e2122239");
    } else {
      var_a14497753a66a0c5 = level.hornet_mq.clock.var_7795c7cfcbc7c492;
      level thread zm_quest::update_guidance([[var_a14497753a66a0c5]], #"hash_74ee170c00e5fa63", #"hash_c764c081e4c2ac23");
    }

    return;
  }

  if(!level utility::flag("mq_step_30_complete")) {
    level function_27407a0f6f588b45();
    return;
  }

  if(!level utility::flag("mq_step_31_complete")) {
    var_a14497753a66a0c5 = level.hornet_mq.var_6bd2d17a77cf002b;
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_2d5ad53c458d8ec5");
    return;
  }

  if(!level utility::flag("mq_all_ev_delivered")) {
    if(!level utility::flag("mq_player_got_ev_mot_take")) {
      level function_dd1fff69d05a7ba3();
    } else {
      var_a14497753a66a0c5 = utility::getStruct("dir_es_loc", "targetname");
      level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_c133b34a34982f8e");
    }

    return;
  }

  if(!level utility::flag("mq_step_33_complete")) {
    if(!level utility::flag("mq_directed_revealed_screen_mot")) {
      foreach(screen in level.hornet_mq.var_7b1c1ba1c42a2b20.var_9498424596754b4f) {
        if(screen.script_noteworthy == "mot") {
          var_a071c0075f72be64 = screen;
          break;
        }
      }

      level thread zm_quest::update_guidance([[var_a071c0075f72be64.origin]], #"hash_74ee170c00e5fa63", #"hash_502d6f82e2122239");
    } else {
      level function_6b7a2fa43d516d9e();
    }

    return;
  }

  if(!level utility::flag("mq_step_34_complete")) {
    var_a14497753a66a0c5 = level.hornet_mq.var_28c45c5d375ce1a1;
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_ca05980c3e51ea19");
    return;
  }

  if(!level utility::flag("mq_step_35_complete")) {
    if(isalive(level.hornet_mq.Onryo)) {
      if(!level utility::flag("onryo_multi_mask_active")) {
        var_5b26823cf1b5c5fc = [[level.hornet_mq.Onryo, 80]];
        Guidance = #"hash_918dfd4051177f33";
      } else {
        var_a14497753a66a0c5 = utility::getStruct("ev_circ_struct", "targetname");
        var_5b26823cf1b5c5fc = [[var_a14497753a66a0c5.origin, 0, 650]];
        Guidance = #"hash_43d1787b00ad68b7";
      }
    } else {
      var_5b26823cf1b5c5fc = undefined;
      Guidance = #"hash_918dfd4051177f33";
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", Guidance);
    return;
  }

  if(!level utility::flag("mq_step_36_complete")) {
    var_a14497753a66a0c5 = level.hornet_mq.var_50e36264d8e1128a;
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_64b5418648dc5b");
    return;
  }

  level function_3582825f5c626855();
}

function function_9307e26fc6b1ac5b() {
  self notify(#"hash_6b612051f4a6d0da");
  self endon(#"hash_6b612051f4a6d0da");

  if(level utility::flag("mq_lanterns_timed_out")) {
    level zm_quest::update_guidance(undefined, #"hash_74ee170c00e5fa63", #"hash_376b382f7c71fb00");
    return;
  }

  var_2a659e91c71f7ad8 = undefined;

  foreach(Lantern in level.hornet_mq.var_b64e8f55a23e30cb) {
    if(!Lantern.var_8be48bacaa8fcd16) {
      var_2a659e91c71f7ad8 = Lantern;
      break;
    }
  }

  Guidance = level utility::flag("mq_step_1_fll") ? #"hash_81aec5964d66b6b" : #"hash_3ff360288af44021";
  var_65fe0b750e7e97c1 = var_2a659e91c71f7ad8.origin + anglestoup(var_2a659e91c71f7ad8.angles) * 42;
  level zm_quest::update_guidance([[var_65fe0b750e7e97c1]], #"hash_74ee170c00e5fa63", Guidance);
}

function function_b1a3e47b82db53() {
  self notify(#"hash_31eb81d56f701c0d");
  self endon(#"hash_31eb81d56f701c0d");
  var_c17ccb672e5821bf = utility::getStruct("f_mask_place_loc", "targetname");

  if(level utility::flag("n_mask_puzzle_reenabled")) {
    Guidance = #"hash_965886e8e00e98bb";
    var_a14497753a66a0c5 = utility::getStruct("f_mask_place_loc", "targetname");
    var_5b26823cf1b5c5fc = [[var_a14497753a66a0c5.origin]];
  } else if(level utility::flag("n_mask_puzzle_active") && !level utility::flag("n_mask_puzzle_round_active")) {
    if(level utility::flag("n_mask_puzzle_waiting_to_progress")) {
      Guidance = #"hash_965886e8e00e98bb";
      var_a14497753a66a0c5 = utility::getStruct("f_mask_place_loc", "targetname");
      var_5b26823cf1b5c5fc = [[var_a14497753a66a0c5.origin]];
    } else {
      Guidance = #"hash_8cc788a7acf6b8ee";
      var_5b26823cf1b5c5fc = [[var_c17ccb672e5821bf.origin, 0, 330]];
    }
  } else if(!level utility::flag("n_mask_puzzle_active") && !level utility::flag("n_mask_puzzle_round_active")) {
    Guidance = #"hash_37c1ecd6badd5dbf";
    var_5b26823cf1b5c5fc = undefined;
  } else {
    Guidance = #"hash_8cc788a7acf6b8ee";
    var_a14497753a66a0c5 = level.hornet_mq.var_7c838de9fea5d5c8.var_49b4540de5addbec[level.hornet_mq.var_7c838de9fea5d5c8.var_d4cee9ef8c97d5f6].origin;
    var_5b26823cf1b5c5fc = [[var_a14497753a66a0c5]];
  }

  level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", Guidance);
}

function function_f2a12bb986799e7a() {
  if(!level utility::flag("fmask_hiding") && !(level.hornet_mq.var_4c38ce011c4cedf6 || level.hornet_mq.var_eec22f5f951d0cfe || level.hornet_mq.var_7fafc45fff4c35eb)) {
    level thread zm_quest::update_guidance([[level.hornet_mq.f_mask.linkedparent]], #"hash_74ee170c00e5fa63", #"hash_b73cd7dd67e143f6");
    return;
  }

  if(!(level.hornet_mq.var_4c38ce011c4cedf6 || level.hornet_mq.var_eec22f5f951d0cfe || level.hornet_mq.var_7fafc45fff4c35eb)) {
    if(!level utility::flag("hornet_mq_players_near_hidden_mask")) {
      level thread zm_quest::update_guidance([[level.hornet_mq.f_mask.var_c57f814a0826ba92.origin]], #"hash_74ee170c00e5fa63", #"hash_e003b704d0555ba8");
    } else {
      level thread zm_quest::update_guidance([[level.hornet_mq.f_mask.var_c57f814a0826ba92.origin, 0, level.hornet_mq.f_mask.var_c57f814a0826ba92.radius]], #"hash_74ee170c00e5fa63", #"hash_e003b704d0555ba8");
    }

    return;
  }

  if(!level utility::flag("mq_player_got_ev_sus_p")) {
    level thread zm_quest::update_guidance([[level.hornet_mq.var_4c38ce011c4cedf6]], #"hash_74ee170c00e5fa63", #"hash_f89af80ae7d02787");
    return;
  }

  if(!level utility::flag("mq_player_got_ev_sus_ca")) {
    level thread zm_quest::update_guidance([[level.hornet_mq.var_eec22f5f951d0cfe]], #"hash_74ee170c00e5fa63", #"hash_f89af80ae7d02787");
    return;
  }

  if(!level utility::flag("mq_player_got_ev_sus_co")) {
    level thread zm_quest::update_guidance([[level.hornet_mq.var_7fafc45fff4c35eb]], #"hash_74ee170c00e5fa63", #"hash_f89af80ae7d02787");
  }
}

function function_eebef3bed7218046() {
  self notify(#"hash_706f8fb9341bb027");
  self endon(#"hash_706f8fb9341bb027");
  var_2d3ca5735ec11867 = 0;

  foreach(player in level.players) {
    var_a5bb088a18198b97 = player.var_e6d8cfcc28a79324["secondary"].basename == "sat_maneki_neko_zm" ? player.var_e6d8cfcc28a79324["secondary"] : undefined;

    if(!var_a5bb088a18198b97) {
      continue;
    }

    var_8f659956fd3c4579 = player getammocount(var_a5bb088a18198b97);

    if(var_8f659956fd3c4579 > 0) {
      var_2d3ca5735ec11867 = 1;
      break;
    }
  }

  var_693e19bf9d182dc8 = 0;

  if(level utility::flag("powerup_fire_sale_active")) {
    var_693e19bf9d182dc8 = 1;
  } else {
    foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
      if(var_349a0723ed9ac19c.var_f14b2b4820b635e7 || var_349a0723ed9ac19c.var_9870f882980ab31b) {
        if(var_349a0723ed9ac19c == level.hornet_mq.var_dabcb42472a01d21) {
          var_693e19bf9d182dc8 = 1;
          continue;
        }

        var_b9b36e9a8b5231fc = var_349a0723ed9ac19c;
      }
    }
  }

  if(!var_693e19bf9d182dc8) {
    var_5b26823cf1b5c5fc = [[var_b9b36e9a8b5231fc.origin]];
    Guidance = #"hash_bec26e3541234237";
  } else if(!var_2d3ca5735ec11867 && !level utility::flag("mq_mnk_set")) {
    var_5b26823cf1b5c5fc = [[level.var_3e5ca5a028ad7ad2.var_13e1a61500d2e202.interact, 16]];
    Guidance = #"hash_9b37a9987e86aa4f";
  } else if(level utility::flag("mq_mnk_set")) {
    var_5b26823cf1b5c5fc = [[level.hornet_mq.var_dabcb42472a01d21, 32]];
    Guidance = #"hash_3320fe4935be9cf8";
  } else {
    var_5b26823cf1b5c5fc = [[level.hornet_mq.var_dabcb42472a01d21, 32]];
    Guidance = #"hash_90f1e718ac91c646";
  }

  level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", Guidance);
}

function function_9ae1fa35c0497979(params) {
  level thread function_638cef3204d15db7();
}

function function_638cef3204d15db7() {
  self notify(#"hash_fb707141c97f53fb");
  self endon(#"hash_fb707141c97f53fb");

  if(!level utility::flag("mq_player_got_ev_acc_n") || !level utility::flag("solve_mq_read_note_zm_hornet_mq_acc_n")) {
    level function_aa3603f619e66aef();
    return;
  }

  if(!level utility::flag("mq_player_got_ev_acc_g") || !level utility::flag("solve_mq_read_note_zm_hornet_mq_acc_g")) {
    level function_b7321236dc0ee761();
    return;
  }

  level function_92a9c283804a148b();
}

function function_aa3603f619e66aef() {
  if(!level utility::flag("mq_acc_n_summoned")) {
    var_5b26823cf1b5c5fc = [];

    foreach(var_effaca74e5f07d67 in level.hornet_mq.var_7261a69b7d3f75cf) {
      if(!var_effaca74e5f07d67.var_6bdcd5c2fa9836f1) {
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_effaca74e5f07d67.origin];
      }
    }

    var_9572786461dd9316 = level.hornet_mq.var_7261a69b7d3f75cf.size;

    if(!isDefined(var_9572786461dd9316)) {
      var_9572786461dd9316 = 3;
    }

    progress = var_9572786461dd9316 - var_5b26823cf1b5c5fc.size;
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_667a2d36114f2877");
    level zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_74ee170c00e5fa63", #"hash_667a2d36114f2877");

    if(!level callback::exists("on_round_start", &function_d19695bcd9b54d7c)) {
      level callback::add("on_round_start", &function_d19695bcd9b54d7c);
    }

    if(!level utility::flag("ar_active")) {
      namespace_132acff499720d13::function_40eb772f9085ef92(1, 1);
    }

    return;
  }

  if(!level utility::flag("mq_acc_n_killed")) {
    level thread zm_quest::update_guidance([[level.hornet_mq.var_c482b83260c7db71, 84]], #"hash_74ee170c00e5fa63", #"hash_f607c851ff8df93f");

    if(level callback::exists("on_round_start", &function_d19695bcd9b54d7c)) {
      level callback::remove("on_round_start", &function_d19695bcd9b54d7c);
    }

    if(!level utility::flag("ar_active")) {
      namespace_132acff499720d13::function_40eb772f9085ef92(0);
    }

    return;
  }

  var_5b26823cf1b5c5fc = [];

  if(isDefined(level.hornet_mq.var_da95bf2359181d00) && !level utility::flag("mq_player_got_ev_acc_n")) {
    hud_elem = [level.hornet_mq.var_da95bf2359181d00.origin, 16];
    var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = hud_elem;
  }

  if(isDefined(level.hornet_mq.var_7170dedf1eee0ac2) && !level utility::flag("solve_mq_read_note_zm_hornet_mq_acc_n")) {
    hud_elem = [level.hornet_mq.var_7170dedf1eee0ac2.origin, 16];
    var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = hud_elem;
  }

  level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_5918296afc19f33");
}

function function_d19695bcd9b54d7c(params) {
  if(level utility::flag("mq_acc_n_summoned")) {
    if(level callback::exists("on_round_start", &function_d19695bcd9b54d7c)) {
      level callback::remove("on_round_start", &function_d19695bcd9b54d7c);
    }
  }

  if(!level utility::flag("ar_active")) {
    namespace_132acff499720d13::function_40eb772f9085ef92(1, 1);
  }
}

function function_b7321236dc0ee761() {
  if(!level utility::flag("mq_acc_g_summoned")) {
    var_5b26823cf1b5c5fc = [];

    foreach(var_6f6307156e6f3edd in level.hornet_mq.var_66074221dea6d8aa) {
      if(!var_6f6307156e6f3edd.var_3855fdbc4fb87bcc) {
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_6f6307156e6f3edd.center_origin + (0, 0, 20)];
      }
    }

    var_76f07d52c9e0e108 = level.hornet_mq.var_66074221dea6d8aa.size;

    if(!isDefined(var_76f07d52c9e0e108)) {
      var_76f07d52c9e0e108 = 3;
    }

    progress = var_76f07d52c9e0e108 - var_5b26823cf1b5c5fc.size;

    foreach(player in level.players) {
      player function_d385bd2c55eb7da9();
    }

    waitframe();
    level zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_5570161f86bccd74");
    level zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_74ee170c00e5fa63", #"hash_5570161f86bccd74");
    waitframe();

    foreach(player in level.players) {
      zm_quest::function_1a1a1e0bd84ac45e(player);
    }

    foreach(player in level.players) {
      if(!player.var_ce3e987a55fb9239) {
        var_285980de81dcec90 = undefined;

        foreach(var_ed960eb0bf8faa16 in level.hornet_mq.var_8d695c4a2be21565) {
          if(!var_285980de81dcec90) {
            var_285980de81dcec90 = var_ed960eb0bf8faa16.bucket;
            var_7f97bb28affb1cbf = distance2dsquared(var_285980de81dcec90.origin, player.origin);
            continue;
          }

          if(distance2dsquared(var_ed960eb0bf8faa16.bucket.origin, player.origin) < var_7f97bb28affb1cbf) {
            var_285980de81dcec90 = var_ed960eb0bf8faa16.bucket;
            var_7f97bb28affb1cbf = distance2dsquared(var_ed960eb0bf8faa16.bucket.origin, player.origin);
          }
        }

        if(var_285980de81dcec90) {
          level zm_quest::function_38cacc34ddb8431c(player);
          player thread function_dc0ce077cc93cb0c(var_285980de81dcec90, "hornet_mq_pp_guidance_wp_bucket_" + player.name, 0, #"hash_5570181f86bcd0da");
        }

        continue;
      }

      if(!player.var_976664409e016652) {
        var_a14497753a66a0c5 = utility::getStruct("dir_bathhouse_loc", "targetname");

        if(var_a14497753a66a0c5) {
          level zm_quest::function_38cacc34ddb8431c(player);
          player thread function_dc0ce077cc93cb0c(var_a14497753a66a0c5, "hornet_mq_pp_guidance_wp_bucket_" + player.name, 200, #"hash_5570171f86bccf27");
        }
      }
    }

    return;
  }

  if(!level utility::flag("mq_acc_g_killed")) {
    foreach(player in level.players) {
      player function_d385bd2c55eb7da9();
      player zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_74ee170c00e5fa63", #"hash_5570181f86bcd0da");
      player zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_74ee170c00e5fa63", #"hash_5570171f86bccf27");
      player zm_quest::function_fb3af5600f6a9441(0, 0, #"hash_74ee170c00e5fa63", #"hash_5570181f86bcd0da");
      player zm_quest::function_fb3af5600f6a9441(0, 0, #"hash_74ee170c00e5fa63", #"hash_5570171f86bccf27");
      zm_quest::function_1a1a1e0bd84ac45e(player);
    }

    var_5b26823cf1b5c5fc = [];
    var_dc9e30ef0d417936 = 0;

    foreach(var_bb16701fbb5314d5 in level.hornet_mq.var_461b24469a828cd4) {
      if(var_bb16701fbb5314d5.var_f6115109f5cdd47c) {
        var_dc9e30ef0d417936 = 1;
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_bb16701fbb5314d5.var_fa1fee6616659e9f.origin + (0, 0, 80)];
      }
    }

    if(var_dc9e30ef0d417936) {
      Guidance = #"hash_d3796a111a6e5e8e";
    } else {
      var_f53cfe31072d495c = [level.hornet_mq.var_66076ff48579b337, 64];
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_f53cfe31072d495c;
      Guidance = #"hash_71db9009d76263e3";
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", Guidance);
    return;
  }

  var_5b26823cf1b5c5fc = [];

  if(isDefined(level.hornet_mq.var_4064357a5936b62a) && !level utility::flag("mq_player_got_ev_acc_g")) {
    hud_elem = [level.hornet_mq.var_4064357a5936b62a.origin, 16];
    var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = hud_elem;
  }

  if(isDefined(level.hornet_mq.var_3ee868880e6db754) && !level utility::flag("solve_mq_read_note_zm_hornet_mq_acc_g")) {
    hud_elem = [level.hornet_mq.var_3ee868880e6db754.origin, 16];
    var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = hud_elem;
  }

  level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_b4541b9611db8dba");
}

function function_92a9c283804a148b() {
  if(!level utility::flag("mq_acc_m_f_a_pickup_active") && !level utility::flag("mq_acc_m_fr_drop_success")) {
    if(level utility::flag("mq_basket_empty_a")) {
      level thread zm_quest::update_guidance(undefined, #"hash_74ee170c00e5fa63", #"hash_5fae516e1851e299");
    } else {
      var_a14497753a66a0c5 = utility::function_30dbabe3200518b("fruit_basket_persimmon", #targetname);
      level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_9e9c5e650229e480");
    }

    return;
  }

  if(!isalive(level.hornet_mq.var_922126972819507f) && !level utility::flag("mq_acc_m_fr_drop_success")) {
    level thread zm_quest::update_guidance([[level.hornet_mq.var_de8b6fbc713ebcf3], [level.hornet_mq.var_de8b6fbc713ebcf3.origin, 0, 1680]], #"hash_74ee170c00e5fa63", #"hash_9e9c61650229e999");
    return;
  }

  if(!level utility::flag("mq_acc_m_fr_drop_success")) {
    if(level utility::flag("directed_mode_persimmon_zombie_near_merchant_shack")) {
      Guidance = #"hash_ad9f4fa2ad34654c";
    } else {
      Guidance = #"hash_9e9c60650229e7e6";
    }

    var_5b26823cf1b5c5fc = [[level.hornet_mq.var_922126972819507f, 88], [level.hornet_mq.var_8f7b505130b3e299.origin, 48], [level.hornet_mq.var_8f7b505130b3e299.origin, 0, 128]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", Guidance);
    return;
  }

  if(!level utility::flag("mq_acc_m_killed")) {
    if(isalive(level.hornet_mq.var_391fcf42761e5c11)) {
      var_5b26823cf1b5c5fc = [[level.hornet_mq.var_391fcf42761e5c11, 64]];
    } else {
      var_5b26823cf1b5c5fc = undefined;
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_211d25e07378fcc0");
    return;
  }

  var_5b26823cf1b5c5fc = [];

  if(isDefined(level.hornet_mq.var_db3547b19ab47ec) && !level utility::flag("mq_player_got_ev_acc_m")) {
    hud_elem = [level.hornet_mq.var_db3547b19ab47ec.origin, 16];
    var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = hud_elem;
  }

  if(isDefined(level.hornet_mq.var_785464c716d43c5e) && !level utility::flag("solve_mq_read_note_zm_hornet_mq_acc_m")) {
    hud_elem = [level.hornet_mq.var_785464c716d43c5e.origin, 16];
    var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = hud_elem;
  }

  level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_b35d1c58595fd638");
}

function function_a4b3c6a115752f13() {
  self notify(#"hash_193df08f2004d252");
  self endon(#"hash_193df08f2004d252");

  if(!level utility::flag("mq_player_got_f_poi")) {
    var_4963eb748ea4cd51 = utility::getStruct("mq_f_poi_spawn_loc", "targetname");
    level thread zm_quest::update_guidance([[var_4963eb748ea4cd51.origin]], #"hash_74ee170c00e5fa63", #"hash_413ed3dea2ecbad5");
    return;
  }

  if(!level utility::flag("mq_player_got_p_poi")) {
    level function_51d17d0cd087b559();
    return;
  }

  level function_d97dbc65c1a1e32();
}

function function_51d17d0cd087b559() {
  if(!level utility::flag("mq_acc_m_p_sqsh_active")) {
    if(level utility::flag("mq_basket_empty_u")) {
      level thread zm_quest::update_guidance(undefined, #"hash_74ee170c00e5fa63", #"hash_4cc2fe372fc00c9e");
    } else {
      var_a14497753a66a0c5 = utility::function_30dbabe3200518b("fruit_basket_plum", #targetname);
      level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_9419d1f90a823b4f");
    }

    return;
  }

  if(!level utility::flag("mq_acc_m_p_sqsh_success")) {
    level thread zm_quest::update_guidance([[level.hornet_mq.var_9a45e179e100f0c2.origin]], #"hash_74ee170c00e5fa63", #"hash_9419d2f90a823d02");
    return;
  }

  level thread zm_quest::update_guidance([[level.hornet_mq.var_dc3bf0bcc59bdabc.origin]], #"hash_74ee170c00e5fa63", #"hash_9419d3f90a823eb5");
}

function function_d97dbc65c1a1e32() {
  if(!level utility::flag("mq_player_got_fbud")) {
    var_a14497753a66a0c5 = utility::getStruct("mq_m_poi_appear_loc", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_5c4f8be5155867e7");
    return;
  }

  if(!level utility::flag("mq_pch_dislodged")) {
    var_a14497753a66a0c5 = utility::getStruct("mq_pouch_loc", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_5c4f8ce51558699a");
    return;
  }

  if(!level utility::flag("mq_player_got_pch")) {
    var_a14497753a66a0c5 = utility::getStruct("mq_pouch_fall_loc", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_5c4f8de515586b4d");
    return;
  }

  if(!level utility::flag("mq_gathered_apch")) {
    if(!namespace_c885ed79305d37ad::function_989fd2b3918fb9da()) {
      level.hornet_mq.var_62a2941168be1a18 = undefined;
      level thread zm_quest::update_guidance(undefined, #"hash_74ee170c00e5fa63", #"hash_5c4f86e515585f68");
    } else if(!level.hornet_mq.var_62a2941168be1a18) {
      var_b80830934ea8167a = namespace_c885ed79305d37ad::function_8928ea3a422bbcaf();
      var_86b832c9eb3baf34 = utility::array_random(var_b80830934ea8167a);
      var_a14497753a66a0c5 = function_be6ad4ecaa95fe7e(var_86b832c9eb3baf34);
      level.hornet_mq.var_62a2941168be1a18 = var_a14497753a66a0c5;
      level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin], [var_a14497753a66a0c5.origin, 0, 700]], #"hash_74ee170c00e5fa63", #"hash_5c4f87e51558611b");
    }

    return;
  }

  if(!level utility::flag("mq_apch_emptied")) {
    var_a14497753a66a0c5 = utility::getStruct("mq_m_poi_place_loc", "targetname");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_5c4f88e5155862ce");
    return;
  }

  if(!level utility::flag("mq_poi_fl_grown")) {
    var_8047c5019ffae070 = [];

    foreach(player in level.players) {
      if(player utility::ent_flag("skr_buff")) {
        var_8047c5019ffae070[var_8047c5019ffae070.size] = player;
      }
    }

    if(var_8047c5019ffae070.size == 0 && !level utility::flag("mq_sakura_storm_in_flower_range")) {
      if(level.var_e713f539f4109aec.var_c7cc42d5608bad9d.size == 0) {
        var_5b26823cf1b5c5fc = undefined;
        Guidance = #"hash_338c3043453368a0";
      } else {
        if(level.hornet_mq.var_4f2a806134a15d78) {
          tree = level.hornet_mq.var_4f2a806134a15d78;
        } else {
          tree = namespace_f286a3f58e7dcb12::function_a7698a9cf7222287();
          level.hornet_mq.var_4f2a806134a15d78 = tree;
        }

        if(isDefined(tree)) {
          var_5b26823cf1b5c5fc = [[tree.origin]];
          Guidance = #"hash_338c334345336db9";
        } else {
          var_5b26823cf1b5c5fc = undefined;
          Guidance = #"hash_338c3043453368a0";
          level.hornet_mq.var_4f2a806134a15d78 = undefined;
        }
      }
    } else if(var_8047c5019ffae070.size >= 0 && !level utility::flag("mq_sakura_storm_in_flower_range")) {
      var_a14497753a66a0c5 = utility::getStruct("mq_m_poi_place_loc", "targetname");
      var_5b26823cf1b5c5fc = [[var_a14497753a66a0c5.origin], [var_a14497753a66a0c5.origin, 0, 350]];
      Guidance = #"hash_5c4f89e515586481";
    } else {
      var_5b26823cf1b5c5fc = [[var_a14497753a66a0c5.origin]];
      Guidance = #"hash_338c324345336c06";
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", Guidance);
    return;
  }

  var_a14497753a66a0c5 = utility::getStruct("mq_m_poi_place_loc", "targetname");
  level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_5c4f82e51558589c");
}

function function_be6ad4ecaa95fe7e(var_90df5ec476d7d7f5) {
  var_a6ef7c3b0f3824a4 = zm_utility::function_fbb7d4c98261e273(var_90df5ec476d7d7f5);
  s_waypoint = utility::getStruct("ash_wp_" + var_a6ef7c3b0f3824a4, "targetname");
  return s_waypoint;
}

function function_c4417382baec757e() {
  if(!isDefined(level.hornet_mq.var_77d7699f5e479e45)) {
    level.hornet_mq.var_77d7699f5e479e45 = [];
  }

  level.hornet_mq.var_77d7699f5e479e45 = function_5713d46873b29625(level.hornet_mq.var_77d7699f5e479e45);

  if(!level utility::flag("mq_got_scup") && !(level utility::flag("mq_inv_loc_succeeded") || level utility::flag("mq_inv_loc_active"))) {
    level thread zm_quest::update_guidance([[level.hornet_mq.var_2cee07997960da74.sbl.origin]], #"hash_74ee170c00e5fa63", #"hash_c612ef6ad1afe08e");
    return;
  }

  if(!level utility::flag("mq_inv_loc_active") && !level.hornet_mq.var_77d7699f5e479e45.size > 0) {
    var_5b26823cf1b5c5fc = [];

    foreach(loc in level.hornet_mq.var_19ecd127e457b4cd) {
      if(!loc.var_2389aa3c5f35b020) {
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [loc.origin];
      }
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_c612ee6ad1afdedb");
    return;
  }

  if(!level.hornet_mq.var_77d7699f5e479e45.size > 0) {
    level thread zm_quest::update_guidance([[level.hornet_mq.var_a63e6a47e5784ca9.origin]], #"hash_74ee170c00e5fa63", #"hash_c612ed6ad1afdd28");
    return;
  }

  var_5b26823cf1b5c5fc = [];

  foreach(item in level.hornet_mq.var_77d7699f5e479e45) {
    if(item) {
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [item];
    }
  }

  level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_c612f46ad1afe90d");
}

function function_27407a0f6f588b45() {
  if(level.hornet_mq.var_4098063bf2feb2c5.var_83935dd65ab04f37 < level.hornet_mq.var_4098063bf2feb2c5.var_746c0f5976b6c4b7.size) {
    if(!level utility::flag("ar_active")) {
      level thread zm_quest::update_guidance(undefined, #"hash_74ee170c00e5fa63", #"hash_78c0c96c46024d98");
    }

    return;
  }

  if(!function_6d2b9cfdd36913a()) {
    var_99f358e34ec106fd = level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e.size - 1;

    for(i = 0; i < level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e.size; i++) {
      if(level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e[i].sum != level.hornet_mq.clock.sequence[i]) {
        var_99f358e34ec106fd = i;
        break;
      }
    }

    var_99f358e34ec106fd = min(var_99f358e34ec106fd, level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e.size - 1);

    switch (var_99f358e34ec106fd) {
      case 0:
        ref = #"hash_fe3f7154d4275859";
        break;
      case 1:
        ref = #"hash_fe3f6e54d4275340";
        break;
      case 2:
        ref = #"hash_fe3f6f54d42754f3";
        break;
      case 3:
      default:
        ref = #"hash_fe3f7454d4275d72";
        break;
    }

    var_d588204be9b7ce49 = (level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e[var_99f358e34ec106fd].var_23ffbad2266a6cd[0].origin + level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e[var_99f358e34ec106fd].var_23ffbad2266a6cd[1].origin) / 2;
    var_74e5ff44bcadcf72 = (-249.158, -22473, 198.37);
    var_5b26823cf1b5c5fc = [[var_d588204be9b7ce49], [var_74e5ff44bcadcf72], [var_74e5ff44bcadcf72, 0, 400]];
    level zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", ref);
    level zm_quest::function_9f49b2a045ece8ae(level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e[var_99f358e34ec106fd].sum, 1, #"hash_74ee170c00e5fa63", ref);
    level zm_quest::function_c2af37f835cd840b(level.hornet_mq.clock.sequence[var_99f358e34ec106fd], 1, #"hash_74ee170c00e5fa63", ref);
    return;
  }

  var_a14497753a66a0c5 = level.hornet_mq.clock.var_7795c7cfcbc7c492;
  level thread zm_quest::update_guidance([[var_a14497753a66a0c5]], #"hash_74ee170c00e5fa63", #"hash_b392948b2506aaa4");
}

function function_dd1fff69d05a7ba3() {
  var_d9662461fbddd8e6 = utility::getStructArray("lf_parent", "targetname");

  foreach(var_3883ecd477324df0 in var_d9662461fbddd8e6) {
    if(var_3883ecd477324df0.script_noteworthy == "westbailey") {
      var_6e59fbf8ca575ba8 = var_3883ecd477324df0;
      break;
    }
  }

  if(!var_6e59fbf8ca575ba8.var_720d76073251b89a) {
    var_5b26823cf1b5c5fc = undefined;
    ref = #"hash_c00e561ab0f2d2ec";
  } else if(!level utility::flag("mq_br_mot_ev_launched")) {
    var_5b26823cf1b5c5fc = [[level.hornet_mq.var_df2d71e21c6c3974.linkedparent], [level.hornet_mq.var_df2d71e21c6c3974.linkedparent, 0, 32]];
    ref = #"hash_c00e591ab0f2d805";
  } else {
    var_5b26823cf1b5c5fc = [[level.hornet_mq.var_54ecbb8f70471080.origin]];
    ref = #"hash_c00e581ab0f2d652";
  }

  level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", ref);
}

function function_6b7a2fa43d516d9e() {
  if(level.hornet_mq.var_b13513a678ed761) {
    var_a14497753a66a0c5 = level.hornet_mq.var_b13513a678ed761;
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_72927120be6bf741");
    return;
  }

  if(!level utility::flag("mq_guided_correct_acc_test_received")) {
    level function_51cadb8d6154468e();
    return;
  }

  if(level utility::flag("hornet_mq_wrng_sol_entered")) {
    level thread zm_quest::update_guidance(undefined, #"hash_74ee170c00e5fa63", #"hash_98e5557a6c937420");
    return;
  }

  if(!level utility::flag("solve_mq_lit_burner_1") && !level utility::flag("mq_solve_process_started")) {
    var_c4a1c8e3495b1ed1 = getentitylessscriptablearray("mq_in_bn_loc", #targetname);

    foreach(var_8fd7769b2a2a45d3 in var_c4a1c8e3495b1ed1) {
      if(var_8fd7769b2a2a45d3.script_noteworthy == "dis") {
        var_a14497753a66a0c5 = var_8fd7769b2a2a45d3;
      }
    }

    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_ccfc4d02cd012c6b");
    return;
  }

  if(!level utility::flag("solve_mq_player_has_ev_sus") && !level utility::flag("solve_mq_correct_ev_placed_sus")) {
    var_a14497753a66a0c5 = function_1cc936c807d90a4("sus");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin, 5]], #"hash_74ee170c00e5fa63", #"hash_d704808dda7f6217");
    return;
  }

  if(!level utility::flag("solve_mq_correct_ev_placed_sus")) {
    foreach(var_8c6af4441aab050c in level.hornet_mq.var_5dc688149749b1d1.tables) {
      if(var_8c6af4441aab050c.script_noteworthy == "sus") {
        var_a14497753a66a0c5 = var_8c6af4441aab050c;
        break;
      }
    }

    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_4503240130ff021f");
    return;
  }

  if(!level utility::flag("solve_mq_player_has_ev_acc") && !level utility::flag("solve_mq_correct_ev_placed_acc")) {
    var_a14497753a66a0c5 = function_1cc936c807d90a4("acc");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin, 5]], #"hash_74ee170c00e5fa63", #"hash_11a2f0985cc44ef6");
    return;
  }

  if(!level utility::flag("solve_mq_correct_ev_placed_acc")) {
    foreach(var_8c6af4441aab050c in level.hornet_mq.var_5dc688149749b1d1.tables) {
      if(var_8c6af4441aab050c.script_noteworthy == "acc") {
        var_a14497753a66a0c5 = var_8c6af4441aab050c;
        break;
      }
    }

    level utility::flag_clear("solve_mq_read_note_zm_hornet_mq_acc_n");
    level utility::flag_clear("solve_mq_read_note_zm_hornet_mq_acc_m");
    level utility::flag_clear("solve_mq_read_note_zm_hornet_mq_acc_g");
    level utility::flag_clear("solve_mq_read_note_zm_hornet_mq_dr_plant");
    level utility::flag_clear("solve_mq_read_note_zm_hornet_mq_dr_paralysis");
    level utility::flag_clear("solve_mq_read_note_zm_hornet_mq_dr_food");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_4503240130ff021f");
    return;
  }

  if(!level utility::flag("solve_mq_has_cr_ex_poi")) {
    var_5b26823cf1b5c5fc = [];
    var_6ca39bdfbe732823 = function_961f851ce570e9cb("acc");

    if(!level utility::flag("solve_mq_read_note_" + var_6ca39bdfbe732823)) {
      var_af0320832880550a = utility::getStruct(var_6ca39bdfbe732823, "targetname");
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_af0320832880550a.origin];
    }

    if(!level utility::flag("solve_mq_read_note_zm_hornet_mq_pc")) {
      var_af0320832880550a = utility::getStruct("zm_hornet_mq_pc", "targetname");
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_af0320832880550a.origin];
    }

    if(!(level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_plant") || level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_paralysis") || level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_food"))) {
      var_af0320832880550a = utility::getStruct("zm_hornet_mq_dr", "targetname");
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_af0320832880550a.origin];
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_1fbc7f8e80aebebf");
    return;
  }

  if(!level utility::flag("solve_mq_player_has_ev_poi") && !level utility::flag("solve_mq_correct_ev_placed_poi")) {
    var_a14497753a66a0c5 = function_1cc936c807d90a4("poi");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin, 5]], #"hash_74ee170c00e5fa63", #"hash_667c82f3325894bc");
    return;
  }

  if(!level utility::flag("solve_mq_correct_ev_placed_poi")) {
    foreach(var_8c6af4441aab050c in level.hornet_mq.var_5dc688149749b1d1.tables) {
      if(var_8c6af4441aab050c.script_noteworthy == "poi") {
        var_a14497753a66a0c5 = var_8c6af4441aab050c;
        break;
      }
    }

    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_4503240130ff021f");
    return;
  }

  if(!level utility::flag("solve_mq_appr_graphic")) {
    var_a14497753a66a0c5 = utility::function_30dbabe3200518b("loc", #script_noteworthy);
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_1aedbebe16b5227c");
    level thread function_9be1f973613c4cc(var_a14497753a66a0c5);
    return;
  }

  if(!level utility::flag("solve_mq_player_has_ev_loc") && !level utility::flag("solve_mq_correct_ev_placed_loc")) {
    var_a14497753a66a0c5 = function_1cc936c807d90a4("loc");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin, 5]], #"hash_74ee170c00e5fa63", #"hash_383bea8f20becfda");
    return;
  }

  if(!level utility::flag("solve_mq_correct_ev_placed_loc")) {
    foreach(var_8c6af4441aab050c in level.hornet_mq.var_5dc688149749b1d1.tables) {
      if(var_8c6af4441aab050c.script_noteworthy == "loc") {
        var_a14497753a66a0c5 = var_8c6af4441aab050c;
        break;
      }
    }

    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_4503240130ff021f");
    return;
  }

  if(!level utility::flag("solve_mq_player_has_ev_mot") && !level utility::flag("solve_mq_correct_ev_placed_mot")) {
    var_a14497753a66a0c5 = function_1cc936c807d90a4("mot");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin, 5]], #"hash_74ee170c00e5fa63", #"hash_3ff7ec8f24dd6720");
    return;
  }

  if(!level utility::flag("solve_mq_correct_ev_placed_mot")) {
    foreach(var_8c6af4441aab050c in level.hornet_mq.var_5dc688149749b1d1.tables) {
      if(var_8c6af4441aab050c.script_noteworthy == "mot") {
        var_a14497753a66a0c5 = var_8c6af4441aab050c;
        break;
      }
    }

    level utility::flag_clear("solve_mq_read_note_zm_hornet_mq_dr_plant");
    level utility::flag_clear("solve_mq_read_note_zm_hornet_mq_dr_paralysis");
    level utility::flag_clear("solve_mq_read_note_zm_hornet_mq_dr_food");
    level utility::flag_clear("solve_mq_read_note_zm_hornet_mq_pc");
    level utility::flag_clear("solve_mq_has_cr_ex_tme");
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_4503240130ff021f");
    return;
  }

  if(!level utility::flag("solve_mq_has_cr_ex_tme")) {
    var_5b26823cf1b5c5fc = [];

    if(!level utility::flag("solve_mq_read_note_zm_hornet_mq_pc")) {
      var_af0320832880550a = utility::getStruct("zm_hornet_mq_pc", "targetname");
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_af0320832880550a.origin];
    }

    if(!(level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_plant") || level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_paralysis") || level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_food"))) {
      var_af0320832880550a = utility::getStruct("zm_hornet_mq_dr", "targetname");
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [var_af0320832880550a.origin];
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_68ee3bec67e3f5b");
    return;
  }

  if(!level utility::flag("solve_mq_zd_d_set_correct")) {
    var_a14497753a66a0c5 = getEnt("zd_mdl_hand", #targetname);
    level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_2b71824b496d13e9");
    return;
  }

  var_c4a1c8e3495b1ed1 = getentitylessscriptablearray("mq_in_bn_loc", #targetname);

  foreach(var_8fd7769b2a2a45d3 in var_c4a1c8e3495b1ed1) {
    if(var_8fd7769b2a2a45d3.script_noteworthy == "sol") {
      var_a14497753a66a0c5 = var_8fd7769b2a2a45d3;
    }
  }

  level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_ccfc4e02cd012e1e");
}

function function_51cadb8d6154468e() {
  if(!level.hornet_mq.var_a3569cd04eed51b) {
    var_5b26823cf1b5c5fc = [];

    foreach(var_1014c76f413906db in level.hornet_mq.var_a83fe95ced8fdb4) {
      if(var_1014c76f413906db.var_bf0a22dcb2f3138d) {
        continue;
      }

      var_f0f009b9bea451c = [var_1014c76f413906db.var_fd1c4fa8e9a59da2, 90];
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_f0f009b9bea451c;
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_58db116e919a12d1");
    return;
  }

  if(level.hornet_mq.var_a3569cd04eed51b.num_kills < 20) {
    var_5b26823cf1b5c5fc = [[level.hornet_mq.var_a3569cd04eed51b.var_fd1c4fa8e9a59da2.origin, 90], [level.hornet_mq.var_a3569cd04eed51b.var_fd1c4fa8e9a59da2.origin, 0, 500]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_74ee170c00e5fa63", #"hash_58db0e6e919a0db8");
    return;
  }

  var_a14497753a66a0c5 = level.hornet_mq.var_a3569cd04eed51b;
  level thread zm_quest::update_guidance([[var_a14497753a66a0c5.origin]], #"hash_74ee170c00e5fa63", #"hash_58db0f6e919a0f6b");
}

function function_1cc936c807d90a4(var_aac00441414b1a) {
  var_358364eb088b150e = function_993f78bfb5b651e4(var_aac00441414b1a);

  foreach(var_8c6af4441aab050c in level.hornet_mq.var_5dc688149749b1d1.tables) {
    if(var_8c6af4441aab050c.var_b5c1cde075286c75 == var_358364eb088b150e) {
      var_a14497753a66a0c5 = var_8c6af4441aab050c;
      break;
    }
  }

  if(var_a14497753a66a0c5) {
    return var_a14497753a66a0c5;
  }

  foreach(struct in level.hornet_mq.var_9217760112171f08.var_3edf15e2b5992ef2) {
    if(struct.script_noteworthy == var_358364eb088b150e) {
      var_a14497753a66a0c5 = struct;
      break;
    }
  }

  return var_a14497753a66a0c5;
}

function function_9be1f973613c4cc(var_18fe01e3ebe3e943) {
  var_311d7081bb3ba3d7 = 150;
  var_a25bfa7f9b09a62c = 2;
  step = 0.1;
  time_elapsed = 0;

  while(true) {
    if(time_elapsed >= var_a25bfa7f9b09a62c) {
      break;
    }

    near_players = getplayersinradius(var_18fe01e3ebe3e943.origin, var_311d7081bb3ba3d7);

    sphere(var_18fe01e3ebe3e943.origin, var_311d7081bb3ba3d7, (1, 1, 1), 0, int(step / level.framedurationseconds));

    var_490b28fb5c703838 = 0;

    foreach(player in near_players) {
      if(utility::function_af749a6c1f8241f0(player, var_18fe01e3ebe3e943.origin)) {
        var_490b28fb5c703838 = 1;
        break;
      }
    }

    if(var_490b28fb5c703838) {
      time_elapsed += step;
    } else {
      time_elapsed = 0;
    }

    wait step;
  }

  level utility::flag_set("solve_mq_appr_graphic");
  level function_ecc91637c2a6fbb1();
}

function function_dc0ce077cc93cb0c(var_a14497753a66a0c5, objective_name, circle_radius = 0, var_8402507524dd858a) {
  function_d385bd2c55eb7da9();
  origin = var_a14497753a66a0c5.origin;
  waitframe();
  self.var_4e6d456b37bda90c = var_8402507524dd858a;
  zm_quest::function_fba942a1cfd85f5d(1, 0, #"hash_74ee170c00e5fa63", var_8402507524dd858a);
  zm_quest::function_fb3af5600f6a9441(2, 0, #"hash_74ee170c00e5fa63", var_8402507524dd858a);
  self.var_c4801e1b22df8773 = zm_quest::function_b98d4144845ffc13(objective_name, 1, "ui_icon_zm_objective", "icon_small_medium", "current", origin, undefined, undefined, undefined, 0, 1);

  if(circle_radius > 0) {
    var_22b49e580e7fd151 = spawnStruct();
    var_22b49e580e7fd151.index = 0;
    var_22b49e580e7fd151.radius = circle_radius;
    var_22b49e580e7fd151.origin = origin;
    var_22b49e580e7fd151 game_utility::questcircle_create("testCircle_Orange", var_22b49e580e7fd151.origin, var_22b49e580e7fd151.radius);
    var_22b49e580e7fd151 game_utility::questcircle_showtoplayer(self);
    self.var_8e3478d1b43b5b1b = var_22b49e580e7fd151;
  }

  foreach(player in level.players) {
    if(player == self) {
      objidpoolmanager::objective_playermask_addshowplayer(self.var_c4801e1b22df8773, player);
      continue;
    }

    objidpoolmanager::objective_playermask_hidefrom(self.var_c4801e1b22df8773, player);
  }
}

function function_d385bd2c55eb7da9() {
  if(self.var_4e6d456b37bda90c) {
    zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_74ee170c00e5fa63", self.var_4e6d456b37bda90c);
    zm_quest::function_fb3af5600f6a9441(0, 0, #"hash_74ee170c00e5fa63", self.var_4e6d456b37bda90c);
  }

  if(isDefined(self.var_c4801e1b22df8773)) {
    zm_quest::function_935902a323ff8f4a(self.var_c4801e1b22df8773);
  }

  if(isDefined(self.var_8e3478d1b43b5b1b)) {
    self.var_8e3478d1b43b5b1b game_utility::questcircle_delete();
  }
}

function private function_800e934efeb3fe9d(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("mq_setup_complete");
  level function_c04278a79d481af4();
  level utility::flag_wait("mq_step_1_complete");
}

function private function_5ca9dbf851e48b0a(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_1_complete");
    level thread function_661528427ae66e80();
    return;
  }

  level scriptable::function_65c9f35ffd4310f8("lantern_damaged_notify", &function_9a415159d7ab174);
}

function private function_800e904efeb3f804(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_57c3735267969937();
  level utility::flag_wait("mq_step_2_complete");
}

function private function_5ca9daf851e488d7(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }
}

function private function_800e914efeb3fa37(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_3_complete");
    level function_9947038abd0d1056(#"f_mask");
    return;
  }

  level thread function_d8e9a758971850eb();
  level utility::flag_wait("mq_step_3_complete");
}

function private function_5ca9d9f851e486a4(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_3_complete");
    return;
  }

  if(level.hornet_mq.var_2651e150a298e878) {
    level.hornet_mq.var_2651e150a298e878 utility::delaycall(level.framedurationseconds, &freescriptable);
  }

  if(callback::exists(#"hash_285de7f1c47ba90d", &function_e155348135692fa6)) {
    level callback::remove(#"hash_285de7f1c47ba90d", &function_e155348135692fa6);
  }
}

function private function_800e8e4efeb3f39e(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    var_42fd1145e0afb28c = utility::getStruct("f_mask_place_loc", "targetname");
    level.hornet_mq.f_mask = spawnscriptable(%"zm_sat_hornet_mq_f_mask", var_42fd1145e0afb28c.origin, (0, 10, 90));
    level.hornet_mq.var_f4e0221d4a93cad0 = interaction::register_interact(var_42fd1145e0afb28c.origin, 80, &function_680eaba440fa62ce, &function_b298b61b50a32644);
    level utility::flag_set("mq_step_4_complete");
    return;
  }

  var_42fd1145e0afb28c = utility::getStruct("f_mask_place_loc", "targetname");
  level.hornet_mq.var_f4e0221d4a93cad0 = interaction::register_interact(var_42fd1145e0afb28c.origin, 80, &function_680eaba440fa62ce, &function_b298b61b50a32644);
  level function_ecc91637c2a6fbb1();
  level utility::flag_wait("mq_step_4_complete");
}

function private function_5ca9d8f851e48471(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }
}

function private function_800e8f4efeb3f5d1(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_5_complete");
    return;
  }

  level thread function_9b32453437b6c5cf();
  level utility::flag_wait("mq_step_5_complete");
}

function private function_5ca9d7f851e4823e(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_5_complete");
    return;
  }
}

function private function_800e8c4efeb3ef38(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level function_bafeaf3a28b49b48();
  level utility::flag_wait("mq_step_6_complete");
}

function private function_5ca9d6f851e4800b(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_6_complete");
    return;
  }
}

function private function_800e8d4efeb3f16b(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_d503cd35783a2003();
  level utility::flag_wait("mq_step_7_complete");
}

function private function_5ca9d5f851e47dd8(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_7_complete");
    return;
  }
}

function private function_800e8a4efeb3ead2(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    var_4b3dca338605aff3 = [1, 0, 2];

    foreach(Evidence in var_4b3dca338605aff3) {
      level function_fd1996af0db6a8ca(Evidence);
    }

    level function_a96111f16aa67199(1);
    return;
  }

  level function_ecc91637c2a6fbb1();
  level utility::flag_wait("mq_step_8_complete");
}

function private function_5ca9d4f851e47ba5(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_8_complete");
    return;
  }
}

function private function_800e8b4efeb3ed05(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level function_792c7fa14bdc067("sus");
    level function_9947038abd0d1056(#"pur");
    return;
  }

  level thread function_792c7fa14bdc067("sus", 1);
  level thread function_10c9ef343431801b();
  level utility::flag_wait("mq_step_9_complete");
}

function private function_5ca9d3f851e47972(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_9_complete");
    return;
  }

  level.hornet_mq.var_2fcc157edc12dbf1 = undefined;

  if(level.hornet_mq.var_723d6ef1a0f8b9e7) {
    level.hornet_mq.var_723d6ef1a0f8b9e7 freescriptable();
  }

  if(level callback::exists("zm_perk_obtained", &function_911786ae927a429f)) {
    level callback::remove("zm_perk_obtained", &function_911786ae927a429f);
  }

  if(level callback::exists("zm_perk_lost", &function_911786ae927a429f)) {
    level callback::remove("zm_perk_lost", &function_911786ae927a429f);
  }

  if(level.var_1e1564f4cf6aa674) {
    if(!level callback::exists(#"hash_c4b3f6231bd9326d", &function_d4ba804bf48616b9)) {
      level callback::remove(#"hash_c4b3f6231bd9326d", &function_d4ba804bf48616b9);
    }

    if(!level callback::exists(#"hash_61ac6131f52f7319", &function_d4ba804bf48616b9)) {
      level callback::remove(#"hash_61ac6131f52f7319", &function_d4ba804bf48616b9);
    }

    if(!level callback::exists(#"firesale_start", &function_3cdbb0151e28d162)) {
      level callback::remove(#"firesale_start", &function_3cdbb0151e28d162);
    }

    if(!level callback::exists(#"firesale_end", &function_fea81c3cdaf819f4)) {
      level callback::remove(#"firesale_end", &function_fea81c3cdaf819f4);
    }

    if(!level callback::exists("field_upgrade_used", &function_e20e87f531206b19)) {
      level callback::remove("field_upgrade_used", &function_e20e87f531206b19);
    }
  }
}

function private function_540ca3ba25d91677(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_ee3368c6e69f3ca1();
  level utility::flag_wait("mq_step_10_complete");
}

function private function_ae19fd1c199e308e(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_10_complete");
    return;
  }
}

function private function_540ca2ba25d91444(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level function_15168f0e9fd3075d();
  level utility::flag_wait("mq_step_11_complete");
}

function private function_ae19fe1c199e32c1(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_11_complete");
    return;
  }

  if(isDefined(level.hornet_mq.var_60281651d2986943)) {
    level.hornet_mq.var_60281651d2986943.linkedparent delete();
    level.hornet_mq.var_60281651d2986943 freescriptable();
  }
}

function private function_540ca5ba25d91add(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_83042e7cc7eb92c4();
  level utility::flag_wait("mq_step_12_complete");
}

function private function_ae19fb1c199e2c28(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_12_complete");
    return;
  }
}

function private function_540ca4ba25d918aa(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    var_4b3dca338605aff3 = [4, 3, 5];

    foreach(Evidence in var_4b3dca338605aff3) {
      level function_fd1996af0db6a8ca(Evidence);
    }

    level function_a96111f16aa67199(1);
    return;
  }

  level utility::flag_wait("mq_step_13_complete");
}

function private function_ae19fc1c199e2e5b(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_13_complete");
    return;
  }
}

function private function_540c9fba25d90dab(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level function_792c7fa14bdc067("acc");
    level thread function_3a17f3a04d485be3();
    return;
  }

  level thread function_792c7fa14bdc067("acc", 1);
  level thread function_d890706f97462680();
  level utility::flag_wait("mq_step_14_complete");
}

function private function_ae1a011c199e395a(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_14_complete");
    return;
  }
}

function private function_540c9eba25d90b78(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(isDefined(level.hornet_mq.var_870342c57e88eff7.Pestle)) {
      level.hornet_mq.var_870342c57e88eff7.Pestle freescriptable();
    }

    level utility::flag_set("mq_step_15_complete");
    level function_9947038abd0d1056(#"hash_fa274a1e26028ff3");
    return;
  }

  level function_ecc91637c2a6fbb1();
  level utility::flag_wait("mq_step_15_complete");
}

function private function_ae1a021c199e3b8d(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_15_complete");
    return;
  }
}

function private function_540ca1ba25d91211(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level function_297a84f230774531();
    return;
  }

  var_42fd1145e0afb28c = utility::getStruct("ppl_txchr_0", "targetname");
  interaction::register_interact(var_42fd1145e0afb28c.origin, 80, &function_190b4200fef18909, &function_f81dfc52ae4ad547);
  level function_ecc91637c2a6fbb1();
  level utility::flag_wait("mq_step_16_complete");
}

function private function_ae19ff1c199e34f4(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_16_complete");
    return;
  }
}

function private function_540ca0ba25d90fde(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level function_19e341ff8108fe97();
  level utility::flag_wait("mq_step_17_complete");
}

function private function_ae1a001c199e3727(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_17_complete");
    return;
  }

  if(level callback::exists("on_zombie_ai_damaged", &function_73b2aa6f186eda)) {
    level callback::remove("on_zombie_ai_damaged", &function_73b2aa6f186eda);
  }

  if(level callback::exists("on_turned", &function_cf5db315f92f725c)) {
    level callback::remove("on_turned", &function_cf5db315f92f725c);
  }
}

function private function_540c9bba25d904df(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level function_cf04b68f35829d22();
  level utility::flag_wait("mq_step_18_complete");
}

function private function_ae19f51c199e1ef6(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_18_complete");
    return;
  }
}

function private function_540c9aba25d902ac(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_81d22f5d5db2f48();
  level utility::flag_wait("mq_step_19_complete");
}

function private function_ae19f61c199e2129(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_19_complete");
    return;
  }
}

function private function_53ff91ba25cada5c(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    var_4b3dca338605aff3 = [7, 8, 6];

    foreach(Evidence in var_4b3dca338605aff3) {
      level function_fd1996af0db6a8ca(Evidence);
    }

    level function_a96111f16aa67199(1);
    return;
  }

  level utility::flag_wait("mq_step_20_complete");
}

function private function_ae15771c19991405(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_20_complete");
    return;
  }
}

function private function_53ff92ba25cadc8f(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level function_792c7fa14bdc067("poi");
    level function_9947038abd0d1056(#"hash_46cb4c18e27f9240");
    level utility::flag_set("mq_step_21_complete");
    return;
  }

  level thread function_792c7fa14bdc067("poi", 1);
  level function_ecc91637c2a6fbb1();
  level utility::flag_wait("mq_step_21_complete");
}

function private function_ae15761c199911d2(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_21_complete");
    return;
  }
}

function private function_53ff93ba25cadec2(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_22_complete");
    return;
  }

  level function_ecc91637c2a6fbb1();
  level utility::flag_wait("mq_step_22_complete");
}

function private function_ae15751c19990f9f(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(isDefined(level.hornet_mq.var_4f641d5d0ca98ee7.interact)) {
      level.hornet_mq.var_4f641d5d0ca98ee7.interact makeunusable();
    }

    if(isDefined(level.hornet_mq.var_4f641d5d0ca98ee7.var_2514d627a6b535a1)) {
      foreach(Shard in level.hornet_mq.var_4f641d5d0ca98ee7.var_2514d627a6b535a1) {
        Shard freescriptable();
      }
    }

    level utility::flag_set("mq_step_22_complete");
    return;
  }
}

function private function_53ff94ba25cae0f5(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_b67318f1da4b5b8f();
  level utility::flag_wait("mq_step_23_complete");
}

function private function_ae15741c19990d6c(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_23_complete");
    return;
  }
}

function private function_53ff8dba25cad190(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_got_scup");
    return;
  }

  if(!isDefined(level.hornet_mq.var_2cee07997960da74.sbl)) {
    var_67056ae2fc00b2fb = utility::getStruct("knts_puzzle_interact", "targetname");
    level.hornet_mq.var_2cee07997960da74 = {};
    level.hornet_mq.var_2cee07997960da74.sbl = spawnscriptable(%"hash_5749a765462049d6", var_67056ae2fc00b2fb.origin, var_67056ae2fc00b2fb.angles);
    level thread function_c06753a78b2f3984();
  }

  level utility::flag_wait("mq_step_24_complete");
}

function private function_ae15731c19990b39(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_24_complete");
    return;
  }
}

function private function_53ff8eba25cad3c3(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level thread function_bba786df8f95e013();
    return;
  }

  level utility::flag_wait("mq_step_25_complete");
}

function private function_ae15721c19990906(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_25_complete");
    return;
  }
}

function private function_53ff8fba25cad5f6(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_1f6368d1ce37b0a2(level.hornet_mq.var_30278ba7270a73e2);
  level utility::flag_wait("mq_step_26_complete");
}

function private function_ae15711c199906d3(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_clear("hornet_mq_blocking_horse_ee");
    level utility::flag_set("mq_step_26_complete");
    return;
  }

  level utility::flag_clear("hornet_mq_blocking_horse_ee");
}

function private function_53ff90ba25cad829(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    var_4b3dca338605aff3 = [9, 10, 11];

    foreach(Evidence in var_4b3dca338605aff3) {
      level function_fd1996af0db6a8ca(Evidence);
    }

    level function_a96111f16aa67199(1);
    return;
  }

  level utility::flag_wait("mq_step_27_complete");
}

function private function_ae15701c199904a0(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_27_complete");
    return;
  }
}

function private function_53ff99ba25caebf4(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level function_792c7fa14bdc067("loc");
    level function_b5fcf3a36fd29070(1);
    return;
  }

  level thread function_792c7fa14bdc067("loc", 1);
  level thread function_c09fe1a868d0af4f();
  level utility::flag_wait("mq_step_28_complete");
}

function private function_ae157f1c1999259d(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(var_97787b06ac7d7c0f) {
      level function_df8931e58abea5dd();
    }

    level utility::flag_set("mq_step_28_complete");
    return;
  }
}

function private function_53ff9aba25caee27(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level function_ecc91637c2a6fbb1();
  level utility::flag_wait("mq_step_29_complete");
}

function private function_ae157e1c1999236a(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_29_complete");
    return;
  }
}

function private function_540397ba25cedd65(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level thread function_fc8781d91a9a4387();
    return;
  }

  level callback::add(#"player_disconnect", &function_a0e27eba7315e6ad);
  level callback::add(#"player_death", &function_a0e27eba7315e6ad);
  level utility::flag_wait("mq_step_30_complete");
}

function private function_ae10f11c1993f77c(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_30_complete");
    return;
  }

  for(i = 0; i < level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e.size; i++) {
    level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e[i].var_f9a9bc85e9ee6c26 utility::function_7c10ea82c1e305b8("visual", "off");
  }

  if(callback::exists(#"player_disconnect", &function_a0e27eba7315e6ad)) {
    callback::remove(#"player_disconnect", &function_a0e27eba7315e6ad);
  }

  if(callback::exists(#"player_death", &function_a0e27eba7315e6ad)) {
    callback::remove(#"player_death", &function_a0e27eba7315e6ad);
  }
}

function private function_540396ba25cedb32(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("mq_step_31_complete");
}

function private function_ae10f21c1993f9af(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_31_complete");
    return;
  }
}

function private function_540395ba25ced8ff(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    var_4b3dca338605aff3 = [13, 12, 14];

    foreach(Evidence in var_4b3dca338605aff3) {
      level function_fd1996af0db6a8ca(Evidence);
    }

    level function_a96111f16aa67199(1);
    return;
  }

  level utility::flag_wait("mq_all_ev_delivered");
}

function private function_ae10f31c1993fbe2(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_32_complete");
    level utility::flag_set("mq_all_ev_delivered");
    return;
  }
}

function private function_540394ba25ced6cc(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level function_792c7fa14bdc067("mot");
    return;
  }

  level thread function_792c7fa14bdc067("mot", 1);
  level thread function_220bd50c7f2a1b6e();
  level utility::flag_wait("mq_step_33_complete");
}

function private function_ae10f41c1993fe15(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level thread function_213723ab5a2d0467();
    level utility::flag_set("mq_step_33_complete");
    return;
  }

  foreach(table in level.hornet_mq.var_5dc688149749b1d1.tables) {
    if(isDefined(table.interact)) {
      table.interact delete();
    }
  }
}

function private function_540393ba25ced499(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level.var_7e6171d8827ba694 = "zm_t10_teleport_vortex_red";
  level function_cad8bd257a48fc87();
  level utility::flag_wait("mq_step_34_complete");
}

function private function_ae10ed1c1993eeb0(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_34_complete");
    return;
  }

  if(level.hornet_mq.var_28c45c5d375ce1a1) {
    level.hornet_mq.var_28c45c5d375ce1a1 delete();
  }
}

function private function_540392ba25ced266(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_e8f4ecd2397bc342();
  level utility::flag_wait("mq_step_35_complete");
}

function private function_ae10ee1c1993f0e3(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_35_complete");
    return;
  }

  if(isDefined(level.hornet_mq.Onryo)) {
    level.hornet_mq.Onryo kill();
  }
}

function private function_540391ba25ced033(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level thread function_c2a23cf83940cadf();
    return;
  }

  level thread function_90c72c6cab29cb72();
  level thread function_af6027f41da042e3();
  level utility::flag_wait("mq_step_36_complete");
}

function private function_ae10ef1c1993f316(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("mq_step_36_complete");
    return;
  }
}

function function_c2a23cf83940cadf() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;

  if(!utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 21)) {
    level function_af6027f41da042e3(1);
  }
}

function function_213723ab5a2d0467() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  waitframe();

  if(!level utility::flag("mq_step_35_complete")) {
    activateworldevent("we_katana_react_mq");
  }
}

function function_bba786df8f95e013() {
  level endon(#"game_ended");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
}

function function_55bd8fda463a5a25() {
  var_36c874a259d7deed = [];
  var_b64e8f55a23e30cb = getentitylessscriptablearray("guided_lantern_start", #targetname);
  Lantern = var_b64e8f55a23e30cb[0];
  var_36c874a259d7deed[var_36c874a259d7deed.size] = Lantern;

  while(true) {
    var_b64e8f55a23e30cb = getentitylessscriptablearray(Lantern.target, #targetname);

    if(var_b64e8f55a23e30cb.size < 1) {
      break;
    }

    Lantern = var_b64e8f55a23e30cb[0];
    var_36c874a259d7deed[var_36c874a259d7deed.size] = Lantern;
  }

  level.hornet_mq.var_b64e8f55a23e30cb = var_36c874a259d7deed;

  for(i = 0; i < level.hornet_mq.var_b64e8f55a23e30cb.size; i++) {
    if(i + 1 < 10) {
      var_55c7580859294826 = "0" + string(i + 1);
    } else {
      var_55c7580859294826 = string(i + 1);
    }

    level.hornet_mq.var_b64e8f55a23e30cb[i].world_event = "we_lgt_MQ_lantern" + "_" + var_55c7580859294826;
    level.hornet_mq.var_b64e8f55a23e30cb[i].var_8be48bacaa8fcd16 = 0;
  }

  level.hornet_mq.var_b64e8f55a23e30cb = arrayreverse(level.hornet_mq.var_b64e8f55a23e30cb);
  level.hornet_mq.var_b64e8f55a23e30cb[0].var_6fa1648087968921 = 1;
  level utility::flag_set("mq_lantern_setup_complete");
}

function function_661528427ae66e80() {
  level utility::flag_wait("mq_lantern_setup_complete");

  if(!level utility::flag("mq_step_33_complete")) {
    foreach(Lantern in level.hornet_mq.var_b64e8f55a23e30cb) {
      Lantern function_8a75a1cba62c8533();
    }
  }
}

function function_ef0871e1b6e54ad4() {
  self notify(#"hash_8618aa2f8a13af17");
  self endon(#"hash_8618aa2f8a13af17");
  level endon(#"game_ended");
  level endon(#"mq_step_1_complete");
  time_max = isDefined(level.var_1e1564f4cf6aa674) ? 13500 : 10000;
  duration = gettime() + time_max;

  while(true) {
    time_left = duration - gettime();

    if(level zm_quest::function_b0a5181ebe7bb905()) {
      var_5a19669177babcc7 = clamp(time_left / time_max, 0, 99) * 100;
      level zm_quest::function_9f49b2a045ece8ae(var_5a19669177babcc7, 1, #"hash_74ee170c00e5fa63", #"hash_81aec5964d66b6b");
    }

    if(time_left <= 0) {
      break;
    }

    waitframe();
  }

  level utility::flag_clear("mq_step_1_fll");
  level utility::flag_clear("mq_lantern_music_playing");
  level utility::flag_set("mq_lanterns_timed_out");
  musicbank_utility::function_4f253fd35ec68cbc(level.players, #"hash_c55390f46a81c59e");

  if(level.var_1e1564f4cf6aa674) {
    level thread function_490cc449b7de9830([#"hash_294f661b345eb4ce", #"hash_294f651b345eb31b"], level.players, 0.5, 1);
  }

  foreach(Lantern in level.hornet_mq.var_b64e8f55a23e30cb) {
    Lantern function_fbbfdd8e4e2de336(0);
  }

  level function_ecc91637c2a6fbb1();
  level waittill(#"on_round_start");
  level utility::flag_clear("mq_lanterns_timed_out");
  level function_c04278a79d481af4();
}

function function_c04278a79d481af4() {
  foreach(Lantern in level.hornet_mq.var_b64e8f55a23e30cb) {
    Lantern function_fbbfdd8e4e2de336(1);
  }

  level function_ecc91637c2a6fbb1();
}

function function_9a415159d7ab174(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(level utility::flag("mq_step_1_complete")) {
    return;
  }

  if(instance.type != "zm_sat_hornet_mq_lantern") {
    return;
  }

  if(isDefined(objweapon) && objweapon.basename != "sat_ww_hornet_zm") {
    return;
  }

  if(instance.var_8be48bacaa8fcd16) {
    return;
  }

  instance function_8a75a1cba62c8533();

  if(isPlayer(eattacker)) {
    eattacker thread function_68a1e7f6b5555b2c();
    eattacker thread function_69f8ccd581947698();
  }

  if(!level utility::flag("mq_step_1_fll")) {
    var_efe087da86c69c0 = 0;

    foreach(Lantern in level.hornet_mq.var_b64e8f55a23e30cb) {
      if(Lantern.var_8be48bacaa8fcd16) {
        var_efe087da86c69c0 += 1;
      }
    }

    if(var_efe087da86c69c0 == 1) {
      level utility::flag_set("mq_step_1_fll");
    }
  }

  if(!level utility::flag("mq_lantern_music_playing")) {
    level utility::flag_set("mq_lantern_music_playing");
    musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_c55390f46a81c59e");
  }

  level thread function_ef0871e1b6e54ad4();

  foreach(Lantern in level.hornet_mq.var_b64e8f55a23e30cb) {
    if(!Lantern.var_8be48bacaa8fcd16) {
      level function_ecc91637c2a6fbb1();
      return;
    }
  }

  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"hash_c55390f46a81c59e");

  if(isPlayer(eattacker)) {
    eattacker thread function_2a6deff157d1165a(#"hash_91642b58abf58a0c", #"bc_flavor_player_positive", 2);
  }

  level utility::flag_set("mq_step_1_complete");
}

function private function_68a1e7f6b5555b2c() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(level utility::flag("hornet_mq_first_lantern_vo_sequence_played")) {
    return;
  }

  level utility::flag_set("hornet_mq_first_lantern_vo_sequence_played");
  level thread function_e3a03fbfe3e8424b([#"hash_92345f22f5b14a64"], [self]);
  wait 4;
  function_2a6deff157d1165a(#"hash_8f7142c324d6cfca", undefined);
}

function function_8a75a1cba62c8533() {
  utility::function_7c10ea82c1e305b8("fx", "on");
  utility::function_7c10ea82c1e305b8("health", "idle");
  self.var_8be48bacaa8fcd16 = 1;
  activateworldevent(self.world_event);
}

function function_fbbfdd8e4e2de336(var_b0152d95472a1d9f) {
  utility::function_7c10ea82c1e305b8("fx", "off");
  self.var_8be48bacaa8fcd16 = 0;

  if(var_b0152d95472a1d9f) {
    utility::function_7c10ea82c1e305b8("health", "lantern_damageable");
  } else {
    utility::function_7c10ea82c1e305b8("health", "idle");
  }

  deactivateworldevent(self.world_event);
}

function private function_69f8ccd581947698() {
  self notify(#"hash_a5ab8e9e7edbb138");
  self endon(#"hash_a5ab8e9e7edbb138");
  self endon(#"death_or_disconnect");
  self playrumblelooponentity("low_highfreq");
  weapons::addextramovespeed("mq_step_1_sb_st", 0.45);
  weapons::updatemovespeedscale();
  wait 5;
  self stoprumble("low_highfreq");

  if(isDefined(self.var_2d0e74f429afe5a0["mq_step_1_sb_st"])) {
    weapons::removeextramovespeed("mq_step_1_sb_st");
    weapons::updatemovespeedscale();
  }
}

function function_57c3735267969937() {
  level endon(#"game_ended");
  level utility::flag_set("mq_step_2_complete");
}

function function_37c3c8a292fc2aae() {
  level endon(#"game_ended");
  level waittill(#"on_round_start");
  level utility::flag_clear("mq_step_1_complete");
  level thread zm_quest::function_80abdea0cd4c89a7(#"hash_bdb609e170f7f8b1", #"hash_3ff360288af44021");
}

function function_f1032a4ef2fbd616(var_41a291ed441ee2ba, var_7af983ebe6f1e54a = 0, trig) {
  level endon(#"game_ended");
  level utility::flag_set("hornet_mq_mem_playing");
  level utility::flag_set("hornet_skip_round_vo");
  level function_3582825f5c626855();

  switch (var_41a291ed441ee2ba) {
    case #"hash_5c2f7b9a1cffb124":
      bit_index = 0;
      var_a46ed4bd986c88f3 = &function_2e24f585dcaf4911;
      var_b3cba93ca4e38d36 = #"hash_63f9ba8d35b6c16b";
      var_76c038314f68629f = #"hash_f707660cac63b0e0";
      break;
    case #"hash_1eb1e2908750f457":
      bit_index = 1;
      var_a46ed4bd986c88f3 = &function_cdd5c4bfe3462fea;
      var_b3cba93ca4e38d36 = #"hash_31a1fcd899d25a89";
      var_76c038314f68629f = #"dx_zm_hovg_hvg2_scar_vgnln06";
      break;
    case #"hash_f439cd99e67ac454":
      bit_index = 2;
      var_b3cba93ca4e38d36 = #"hash_e66a8cb8b2833e3";
      var_76c038314f68629f = #"dx_zm_hovg_hvg3_scar_vgnln04";
      break;
    case #"hash_7429b89a2a0563a1":
      bit_index = 3;
      var_b3cba93ca4e38d36 = #"hash_af398c11410e034f";
      var_76c038314f68629f = #"hash_be981803064ba2d5";
      break;
    case #"hash_558a129a19b8192f":
      bit_index = 4;
      var_a46ed4bd986c88f3 = &function_97db136027f87806;
      var_b3cba93ca4e38d36 = #"hash_96b99ca2ab208baf";
      var_76c038314f68629f = #"dx_zm_hovg_hvg5_scar_vgnln07";
      break;
  }

  while(level utility::flag("hornet_mq_vo_playing")) {
    wait 0.1;
  }

  s_scenedef = utility::getStruct(var_41a291ed441ee2ba, "targetname");
  zone_struct = zone_manager::function_14488b22d0abde53(s_scenedef.script_noteworthy);
  var_aa6a7d050293c5f2 = zone_struct zone_manager::function_9be530aafa9bf229(zone_struct) ?? [];
  var_aa6a7d050293c5f2[var_aa6a7d050293c5f2.size] = zone_struct;

  foreach(zone_struct in var_aa6a7d050293c5f2) {
    level thread zm_quest::function_97dffdc4f7e787fe(0, zone_struct.zone_name);
  }

  fade_time = 2;

  if(var_7af983ebe6f1e54a) {
    nearby_players = getplayersinradius(s_scenedef.origin, 750);

    foreach(player in level.players) {
      if(zone_manager::function_90e5c3e2272b0130(s_scenedef.origin) == zone_manager::function_90e5c3e2272b0130(player.origin)) {
        nearby_players = arraycombineunique(nearby_players, [player]);
      }
    }

    playsoundatpos(s_scenedef.origin, #"hash_e19c7622866b19a2");

    foreach(player in nearby_players) {
      player thread zm_utility::function_9cf333522f114129(fade_time, 0.1);
    }
  }

  var_2931d0f488b0878b = 0.18;
  wait var_2931d0f488b0878b;
  zone_struct = zone_manager::function_14488b22d0abde53(s_scenedef.script_noteworthy);
  var_aa6a7d050293c5f2 = zone_struct zone_manager::function_9be530aafa9bf229(zone_struct) ?? [];
  var_aa6a7d050293c5f2[var_aa6a7d050293c5f2.size] = zone_struct;

  foreach(zone_struct in var_aa6a7d050293c5f2) {
    zone_spawner::function_2ce7db1d59b307d8(zone_struct.zone_name);
  }

  level namespace_c885ed79305d37ad::function_209997c5345ab152(s_scenedef.script_noteworthy);
  level namespace_c885ed79305d37ad::function_a0ca938f7360747e(s_scenedef.script_noteworthy);

  if(!isDefined(trig)) {
    trig = getEnt(var_41a291ed441ee2ba + "_trig", #targetname);
  }

  if(!isDefined(trig)) {
    trig = spawn("trigger_radius", s_scenedef.origin, 0, 500, 80);
  }

  level thread function_e40ef213c02b6164(var_41a291ed441ee2ba, trig);
  var_5a349ab68e4b2fdf = 0.45;
  wait var_5a349ab68e4b2fdf;

  if(isDefined(var_b3cba93ca4e38d36)) {
    nearby_players = getplayersinradius(s_scenedef.origin, 3000);
    level musicbank_utility::function_5aca66c390aa347d(nearby_players, var_b3cba93ca4e38d36);
  }

  nearby_players = getplayersinradius(s_scenedef.origin, s_scenedef.radius);
  var_a792b2e67c9cd7f4 = utility::getStructArray(s_scenedef.target, "targetname");

  for(i = 0; i < nearby_players.size; i++) {
    nearby_players[i] setOrigin(var_a792b2e67c9cd7f4[i].origin);
    nearby_players[i] setplayerangles(var_a792b2e67c9cd7f4[i].angles);
  }

  wait fade_time - var_5a349ab68e4b2fdf - var_2931d0f488b0878b;

  while(level utility::flag("hornet_mq_vo_playing")) {
    wait 0.1;
  }

  if(isDefined(var_a46ed4bd986c88f3)) {
    level thread[[var_a46ed4bd986c88f3]](s_scenedef);
  }

  s_scenedef scene::play(s_scenedef.var_56ad8ddbf4049379);
  nearby_players = function_5713d46873b29625(nearby_players);

  if(isDefined(var_b3cba93ca4e38d36)) {
    level musicbank_utility::function_4f253fd35ec68cbc(nearby_players, var_b3cba93ca4e38d36);
  }

  level utility::flag_clear("hornet_mq_mem_playing");
  level utility::flag_set(var_41a291ed441ee2ba + "_ended");
  level.hornet_mq.var_38360b849d3033d = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_36715aa8ae539973") ?? 0;
  level.hornet_mq.var_38360b849d3033d = level utility::function_5362640c80ccf9c5(level.hornet_mq.var_38360b849d3033d, bit_index);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_36715aa8ae539973", level.hornet_mq.var_38360b849d3033d);

  foreach(s_object in s_scenedef.scenedata.sceneobjectdata) {
    s_object.entity delete();
  }

  level function_45ad7aa946240db5(var_76c038314f68629f, s_scenedef);
  wait 1.5;
  level utility::flag_clear("hornet_skip_round_vo");

  foreach(zone_struct in var_aa6a7d050293c5f2) {
    zone_spawner::function_8a020f24a3b73c79(zone_struct.zone_name);
  }

  level namespace_c885ed79305d37ad::function_35ed61636451860f(s_scenedef.script_noteworthy);
}

function function_45ad7aa946240db5(var_76c038314f68629f, s_scenedef) {
  var_3dc01cb9198cf143 = utility::spawn_model("tag_origin", s_scenedef.origin + (0, 0, 40), s_scenedef.angles);
  var_3dc01cb9198cf143 dialogue::say(var_76c038314f68629f, 151, undefined, undefined, 2);
  waitframe();

  if(var_3dc01cb9198cf143) {
    var_3dc01cb9198cf143 delete();
  }
}

function function_e40ef213c02b6164(var_dc8ff5ce9ed5e4ce, trig) {
  level endon(#"game_ended");

  if(!trig) {
    return;
  }

  foreach(player in level.players) {
    var_6f88a6bfefadea5e = {
      #var_dc8ff5ce9ed5e4ce: var_dc8ff5ce9ed5e4ce, #player: player
    };
    level callback::add(#"on_ai_damaged", &function_b3cbb1b091ce4c06, var_6f88a6bfefadea5e);
  }

  while(!level utility::flag(var_dc8ff5ce9ed5e4ce + "_ended")) {
    foreach(player in level.players) {
      if(player istouching(trig) && !player utility::ent_flag(var_dc8ff5ce9ed5e4ce + "_early_reset_notarget")) {
        if(!player.var_7fecb7d41c82df14) {
          player function_ed6d4d857114e051(1, var_dc8ff5ce9ed5e4ce);
        }

        continue;
      }

      if(player.var_7fecb7d41c82df14) {
        player function_ed6d4d857114e051(0, var_dc8ff5ce9ed5e4ce);
      }
    }

    wait 1;
  }

  wait 1.5;

  foreach(player in level.players) {
    player function_ed6d4d857114e051(0, var_dc8ff5ce9ed5e4ce);
    var_6f88a6bfefadea5e = {
      #var_dc8ff5ce9ed5e4ce: var_dc8ff5ce9ed5e4ce, #player: player
    };

    if(level callback::exists(#"on_ai_damaged", &function_b3cbb1b091ce4c06, var_6f88a6bfefadea5e)) {
      level callback::remove(#"on_ai_damaged", &function_b3cbb1b091ce4c06, var_6f88a6bfefadea5e);
    }
  }
}

function function_b3cbb1b091ce4c06(params, var_6f88a6bfefadea5e) {
  if(!isDefined(var_6f88a6bfefadea5e.player)) {
    level callback::remove(#"on_ai_damaged", &function_b3cbb1b091ce4c06, var_6f88a6bfefadea5e);
  }

  if(params.eattacker == var_6f88a6bfefadea5e.player) {
    var_6f88a6bfefadea5e.player utility::ent_flag_set(var_6f88a6bfefadea5e.var_dc8ff5ce9ed5e4ce + "_early_reset_notarget");
    level callback::remove(#"on_ai_damaged", &function_b3cbb1b091ce4c06, var_6f88a6bfefadea5e);
  }
}

function function_ed6d4d857114e051(state, var_41a291ed441ee2ba) {
  self.var_7fecb7d41c82df14 = state;

  if(state) {
    val::set(var_41a291ed441ee2ba, "ignoreme", 1);
    val::set(var_41a291ed441ee2ba, "ignore_afk", 1);

    if(isDefined(self.var_4fd5ac47a9bd8c18)) {
      self.var_4fd5ac47a9bd8c18.var_4e15bbb6dd63e954 = 0;
    }

    return;
  }

  val::reset_all(var_41a291ed441ee2ba);

  if(isDefined(self.var_4fd5ac47a9bd8c18) && !utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_pretty_mask")) {
    self.var_4fd5ac47a9bd8c18.var_4e15bbb6dd63e954 = 1;
  }
}

function function_eb43cde3fcef04ef(usable, player) {
  if(level.var_1e1564f4cf6aa674) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_MEMORY_PROMPT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_cdd5c4bfe3462fea(s_scenedef) {
  if(!isDefined(level.hornet_mq.f_mask)) {
    var_42fd1145e0afb28c = utility::getStruct("f_mask_place_loc", "targetname");
    level.hornet_mq.f_mask = spawnscriptable(%"zm_sat_hornet_mq_f_mask", var_42fd1145e0afb28c.origin, (0, 10, 90));
    level.hornet_mq.var_f4e0221d4a93cad0 = interaction::register_interact(var_42fd1145e0afb28c.origin, 80, &function_680eaba440fa62ce, &function_b298b61b50a32644);
  }

  level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("fx", "none");
  level waittill(#"hash_d1b0271028f29e20");
  waitframe();
  level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("fx", "mask_grabbed");
  level.hornet_mq.f_mask.origin -= (0, 0, 200);
  level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("model", "mask_simple");
  level waittill(#"hash_607ce1f637a923e3");
  level utility::flag_set("mq_step_6_complete");
}

function function_97db136027f87806(s_scenedef) {
  level waittill(#"hash_34a656e7bcf2342c");
  level.hornet_mq.var_731aaa30dd94fe2a.origin -= (0, 0, 200);
  level waittill(#"hash_c460ed02debb2dc9");

  foreach(object in s_scenedef.scenedata.sceneobjectdata) {
    if(isDefined(object.entity) && isDefined(object.entity.model) && object.entity.model == "sat_zm_sake_cup_ghost") {
      object.entity hide();
    }
  }

  if(isDefined(level.hornet_mq.var_731aaa30dd94fe2a.origin)) {
    level.hornet_mq.var_731aaa30dd94fe2a.origin += (0, 0, 200);
  }
}

function function_2e24f585dcaf4911(s_scenedef) {
  wait 38.5;

  if(level.hornet_mq.var_316daf7e97b214d7) {
    level.hornet_mq.var_316daf7e97b214d7 function_e203bba36cfb19d0();
  }
}

function function_bafeaf3a28b49b48() {
  if(!isDefined(level.hornet_mq.f_mask)) {
    var_42fd1145e0afb28c = utility::getStruct("vig_mask_loc", "targetname");
    level.hornet_mq.f_mask = spawnscriptable(%"zm_sat_hornet_mq_f_mask", var_42fd1145e0afb28c.origin, var_42fd1145e0afb28c.angles);
  } else {
    var_42fd1145e0afb28c = utility::getStruct("vig_mask_loc", "targetname");
    level.hornet_mq.f_mask.angles = var_42fd1145e0afb28c.angles;
    level.hornet_mq.f_mask.origin = var_42fd1145e0afb28c.origin;
  }

  level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("fx", "memory");

  if(isDefined(level.hornet_mq.var_f4e0221d4a93cad0)) {
    level.hornet_mq.var_f4e0221d4a93cad0 delete();
  }

  level function_ecc91637c2a6fbb1();
  level.hornet_mq.f_mask.attract_audio = spawnscriptable(%"hash_3aa775b999a83c5e", level.hornet_mq.f_mask.origin, (0, 0, 0));
  interaction::register_interact(level.hornet_mq.f_mask.origin, 80, &function_f56f4e7ac241da43, &function_eb43cde3fcef04ef);
}

function function_f56f4e7ac241da43(player) {
  self makeunusable();
  trig = getEnt("n_mask_trig", #targetname);

  if(level.hornet_mq.f_mask.attract_audio) {
    level.hornet_mq.f_mask.attract_audio freescriptable();
  }

  level function_f1032a4ef2fbd616("memory_mask", 1, trig);
  var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_12";
  spawn_loc = utility::getStruct("spawn_" + var_40ba9f188fd90de4, "targetname");
  level function_20fe0186d4bb0dbc(var_40ba9f188fd90de4, spawn_loc.origin, spawn_loc.angles);
  level thread function_8408a524375103f1(trig);
  level utility::flag_set("mq_step_6_complete");
  self delete();
}

function function_8408a524375103f1(trig) {
  var_836bf0dbdd5b1693 = [];

  foreach(player in level.players) {
    if(player istouching(trig)) {
      var_836bf0dbdd5b1693[var_836bf0dbdd5b1693.size] = player;
    }
  }

  if(var_836bf0dbdd5b1693.size <= 0) {
    return;
  }

  selected_player = utility::array_random(var_836bf0dbdd5b1693);
  selected_player function_2a6deff157d1165a(#"hash_f6cd26d237f8c16e", undefined, 0.5);
  waitframe();

  if(var_836bf0dbdd5b1693.size == 1) {
    return;
  }

  other_player = utility::function_879489791c3d805(var_836bf0dbdd5b1693, [selected_player]);

  if(other_player) {
    other_player function_2a6deff157d1165a(#"hash_584f443c1d1caf7d", undefined, 0.5);
  }
}

function function_15168f0e9fd3075d() {
  if(!isDefined(level.hornet_mq.var_60281651d2986943)) {
    loc = utility::getStruct("cnp_coalesce_loc", "targetname");
    level.hornet_mq.var_60281651d2986943 = spawnscriptable(%"hash_6b38dbcac2d1dbc", loc.origin, loc.angles);
    level.hornet_mq.var_60281651d2986943 utility::function_7c10ea82c1e305b8("visual", "purse");
  }

  level.hornet_mq.var_60281651d2986943 thread function_113be2163cc65126(2, 3);
  level.hornet_mq.var_60281651d2986943.attract_audio = spawnscriptable(%"hash_3aa775b999a83c5e", level.hornet_mq.var_60281651d2986943.origin, (0, 0, 0));
  interaction::register_interact(level.hornet_mq.var_60281651d2986943.origin, 80, &function_4ab3a68f48286b98, &function_eb43cde3fcef04ef);
  level function_ecc91637c2a6fbb1();
}

function function_4ab3a68f48286b98(player) {
  self makeunusable();
  target_loc = utility::getStruct("cnp_moveto_loc", "targetname");
  level.hornet_mq.var_60281651d2986943.linkedparent moveTo(target_loc.origin, 0.85, 0.4);
  level.hornet_mq.var_60281651d2986943.linkedparent rotateTo(target_loc.angles, 0.85, 0.4);
  level.hornet_mq.var_60281651d2986943.linkedparent waittill(#"movedone");

  if(level.hornet_mq.var_60281651d2986943.attract_audio) {
    level.hornet_mq.var_60281651d2986943.attract_audio freescriptable();
  }

  if(level.hornet_mq.var_60281651d2986943.linkedparent) {
    level.hornet_mq.var_60281651d2986943.linkedparent delete();
  }

  if(level.hornet_mq.var_60281651d2986943) {
    level.hornet_mq.var_60281651d2986943 freescriptable();
  }

  trig = getEnt("mq_mem_acc_trig", #targetname);
  level function_f1032a4ef2fbd616("memory_acc", 1, trig);
  var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_3";
  spawn_loc = utility::getStruct("spawn_" + var_40ba9f188fd90de4, "targetname");
  level function_20fe0186d4bb0dbc(var_40ba9f188fd90de4, spawn_loc.origin, spawn_loc.angles);
  level thread function_d7715e6a59d31f6a(trig);
  level utility::flag_set("mq_step_11_complete");
  self delete();
}

function function_d7715e6a59d31f6a(trig) {
  var_836bf0dbdd5b1693 = [];

  foreach(player in level.players) {
    if(player istouching(trig)) {
      var_836bf0dbdd5b1693[var_836bf0dbdd5b1693.size] = player;
    }
  }

  if(var_836bf0dbdd5b1693.size <= 0) {
    return;
  }

  selected_player = utility::array_random(var_836bf0dbdd5b1693);
  selected_player thread function_2a6deff157d1165a(#"hash_3a9deb0519519abc", #"hash_5212ed7ec42f115a", 0.5);
}

function function_cf04b68f35829d22() {
  var_72f9399560925fc8 = utility::getStruct("ppl_txchr_0", "targetname");
  spawn_loc = var_72f9399560925fc8.origin;
  spawn_angles = var_72f9399560925fc8.angles;

  if(level.hornet_mq.Pestle) {
    spawn_loc = level.hornet_mq.Pestle.origin;
    spawn_angles = level.hornet_mq.Pestle.angles;
    level.hornet_mq.Pestle delete();
  }

  level.hornet_mq.Pestle = utility::spawn_model("ghost::sat_zm_pestle", spawn_loc, spawn_angles);
  memory_loc = {};
  memory_loc.attract_audio = spawnscriptable(%"hash_3aa775b999a83c5e", level.hornet_mq.Pestle.origin, (0, 0, 0));
  memory_loc.interact = interaction::register_interact(level.hornet_mq.Pestle.origin, 80, &function_22343ff2203e59b, &function_eb43cde3fcef04ef);
  memory_loc.interact.root = memory_loc;
  level function_ecc91637c2a6fbb1();
}

function function_22343ff2203e59b(player) {
  self makeunusable();

  if(self.root.attract_audio) {
    self.root.attract_audio freescriptable();
  }

  if(level.hornet_mq.Pestle) {
    level.hornet_mq.Pestle delete();
  }

  trig = getEnt("tcharge_trig", #targetname);
  level function_f1032a4ef2fbd616("memory_poi", 1, trig);
  var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_2";
  spawn_loc = utility::getStruct("spawn_" + var_40ba9f188fd90de4, "targetname");
  level function_20fe0186d4bb0dbc(var_40ba9f188fd90de4, spawn_loc.origin, spawn_loc.angles);
  level thread function_2982b98429643919(trig);
  level utility::flag_set("mq_step_18_complete");
  self delete();
}

function function_2982b98429643919(trig) {
  var_836bf0dbdd5b1693 = [];

  foreach(player in level.players) {
    if(player istouching(trig)) {
      var_836bf0dbdd5b1693[var_836bf0dbdd5b1693.size] = player;
    }
  }

  if(var_836bf0dbdd5b1693.size <= 0) {
    return;
  }

  selected_player = utility::array_random(var_836bf0dbdd5b1693);
  selected_player thread function_2a6deff157d1165a(#"hash_7126f3371eb1ca5d", #"hash_5212ed7ec42f115a", 0.5);
}

function function_d8e9a758971850eb() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  var_38360b849d3033d = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_36715aa8ae539973") ?? 0;

  if(!utility::function_e98a690ce7443031(var_38360b849d3033d, 0)) {
    level thread function_619e26314b229b79();
    return;
  }

  level utility::flag_set("mq_step_3_mem_complete");
  level function_e416c151cb24af31();
}

function function_619e26314b229b79() {
  level endon(#"mq_step_3_complete");
  level function_ecc91637c2a6fbb1();
  var_4bd35165da765f1f = utility::getStruct("sh_bd_loc", "targetname");

  if(!isDefined(var_4bd35165da765f1f.angles)) {
    var_4bd35165da765f1f.angles = (0, 0, 0);
  }

  level.hornet_mq.var_942e078a8a9fb0d9 = spawnscriptable(%"hash_3aa775b999a83c5e", var_4bd35165da765f1f.origin, var_4bd35165da765f1f.angles);
  level.hornet_mq.var_942e078a8a9fb0d9 utility::function_7c10ea82c1e305b8("visual", "shogun");
  var_c3b26aaa4eb77e0a = utility::getStruct("sh_bd_loc_elnath_loc", "targetname");
  level.hornet_mq.var_af4853258a3a9142 = spawnscriptable(%"hash_531f9e32c953ec23", var_c3b26aaa4eb77e0a.origin, var_c3b26aaa4eb77e0a.angles);
  var_5aee6f8fc7be1ab9 = utility::getStruct(var_4bd35165da765f1f.target, "targetname");
  var_1d75a311530a6e49 = interaction::register_interact(var_5aee6f8fc7be1ab9.origin, 80, &function_8355d59cdb75671a, &function_eb43cde3fcef04ef);
  level waittill(#"hash_172050b35c9a7a86");

  if(var_1d75a311530a6e49) {
    var_1d75a311530a6e49 delete();
  }

  if(level.hornet_mq.var_316daf7e97b214d7) {
    level.hornet_mq.var_316daf7e97b214d7 function_7653c765b6c7b815();
  }

  trig = getEnt("memory_sus_trig", #targetname);
  level function_f1032a4ef2fbd616("memory_sus", 1, trig);
  var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_1";
  spawn_loc = utility::getStruct("spawn_" + var_40ba9f188fd90de4, "targetname");
  level function_20fe0186d4bb0dbc(var_40ba9f188fd90de4, spawn_loc.origin, spawn_loc.angles);
  level thread function_1a064f5d568f2f9d(trig);
  level utility::flag_set("mq_step_3_mem_complete");
  level function_ecc91637c2a6fbb1();
  level function_e416c151cb24af31();
}

function function_e416c151cb24af31() {
  spawn_loc = utility::getStruct("f_mask_spawn_loc", "targetname");
  level.hornet_mq.var_2651e150a298e878 = spawnscriptable(%"zm_sat_hornet_mq_f_mask", spawn_loc.origin, spawn_loc.angles);

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level.hornet_mq.var_2651e150a298e878 utility::function_7c10ea82c1e305b8("model", "mask_outline");
  }

  trig = getEnt("nk_fmask_interact_trig", #targetname);
  trig thread function_e80b58dda62ed272();

  if(level.var_1e1564f4cf6aa674) {
    if(!callback::exists(#"hash_285de7f1c47ba90d", &function_e155348135692fa6)) {
      level callback::add(#"hash_285de7f1c47ba90d", &function_e155348135692fa6);
    }
  }
}

function function_e155348135692fa6(params) {
  if(isDefined(params) && isDefined(params.var_bce93d4f2ae719c0) && isPlayer(self)) {
    utility::ent_flag_set("hornet_mq_guided_taking_high_path");
    thread function_5d0e8cd48aca06ef();
    level function_ecc91637c2a6fbb1();
  }
}

function function_5d0e8cd48aca06ef() {
  self endon(#"death_or_disconnect");
  self waittill(#"fasttravel_over");
  utility::ent_flag_clear("hornet_mq_guided_taking_high_path");
  level function_ecc91637c2a6fbb1();
}

function private function_1a064f5d568f2f9d(var_edcd82d422726d57) {
  level endon(#"game_ended");
  var_6edc253bde2124dc = [];

  foreach(player in level.players) {
    if(isalive(player) && (!isDefined(var_edcd82d422726d57) || player istouching(var_edcd82d422726d57))) {
      var_6edc253bde2124dc[var_6edc253bde2124dc.size] = player;
    }
  }

  if(var_6edc253bde2124dc.size <= 0) {
    return;
  }

  selected_player = utility::array_random(var_6edc253bde2124dc);
  selected_player thread function_2a6deff157d1165a(#"hash_cdfc7eee36456ed", #"hash_5212ed7ec42f115a", 0.5);
}

function function_8355d59cdb75671a(player) {
  self makeunusable();
  level notify(#"hash_172050b35c9a7a86");
  level thread function_d32a2f3d0ec90366();
}

function function_d32a2f3d0ec90366() {
  wait 1;

  if(level.hornet_mq.var_942e078a8a9fb0d9) {
    level.hornet_mq.var_942e078a8a9fb0d9 freescriptable();
  }

  if(level.hornet_mq.var_af4853258a3a9142) {
    level.hornet_mq.var_af4853258a3a9142 freescriptable();
  }
}

function function_e80b58dda62ed272() {
  level endon(#"game_ended");
  level endon(#"mq_step_3_complete");

  while(true) {
    foreach(player in level.players) {
      if(!player.var_7bfccbdf294cddb3) {
        if(ispointinvolume(player.origin, self)) {
          player thread function_9f4334d155c2f495(self);
        }
      }
    }

    waitframe();
  }
}

function function_9f4334d155c2f495(trig) {
  self notify(#"hash_d7bb2ffcb8c4e36d");
  self endon(#"hash_d7bb2ffcb8c4e36d");
  self endon(#"death_or_disconnect");
  level endon(#"mq_step_3_complete");
  level endon(#"game_ended");
  self.var_7bfccbdf294cddb3 = 1;

  if(self usinggamepad()) {
    var_1b343687d7962f92 = 1;
    self notifyonplayercommand("interacted", "+usereload");
  } else {
    var_1b343687d7962f92 = 0;
    self notifyonplayercommand("interacted", "+activate");
  }

  thread function_be191a4d3d7db4c3(trig);
  msg = utility::waittill_any_return("interacted", "left_trigger");
  self.var_7bfccbdf294cddb3 = 0;

  if(var_1b343687d7962f92) {
    self notifyonplayercommandremove("interacted", "+usereload");
  } else {
    self notifyonplayercommandremove("interacted", "+activate");
  }

  if(msg == "interacted") {
    self setclientomnvar("ui_show_playersplash_no_hud", 1);
    utility::delaycallendon(5, "death_or_disconnect", &setclientomnvar, "ui_show_playersplash_no_hud", 0);

    foreach(player in level.players) {
      player utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_hornet_artifact_4");
    }

    thread function_2a6deff157d1165a(#"hash_57a2367e31f56121", #"bc_flavor_player_positive");
    level.hornet_mq.var_2651e150a298e878 utility::function_7c10ea82c1e305b8("fx", "pickup");
    level function_9947038abd0d1056(#"f_mask", self);
    level utility::flag_set("mq_step_3_complete");
  }
}

function function_be191a4d3d7db4c3(trig) {
  self notify(#"hash_70a83974234caee8");
  self endon(#"hash_70a83974234caee8");
  self endon(#"death_or_disconnect");
  level endon(#"mq_step_3_complete");
  level endon(#"game_ended");

  while(ispointinvolume(self.origin, trig)) {
    waitframe();
  }

  self notify(#"left_trigger");
}

function function_680eaba440fa62ce(player) {
  if(!isDefined(level.hornet_mq.f_mask)) {
    level.hornet_mq.f_mask = spawnscriptable(%"zm_sat_hornet_mq_f_mask", self.origin, (0, 10, 90));
    level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("audio", "place");
    player thread function_2a6deff157d1165a(#"hash_59cc264ba79d2b4d", #"hash_5212ed7ec42f115a", 0.5);
    level utility::flag_set("mq_step_4_complete");
    return;
  }

  if(level utility::flag("n_mask_puzzle_active")) {
    level notify(#"hash_7dff93af04a5423f");
    return;
  }

  if(level utility::flag("n_mask_puzzle_reenabled")) {
    level utility::flag_clear("n_mask_puzzle_reenabled");
    level thread function_9b32453437b6c5cf();
  }
}

function function_b298b61b50a32644(usable, player) {
  if(level.var_1e1564f4cf6aa674) {
    if(!isDefined(level.hornet_mq.f_mask)) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_PLACE_MASK_PROMPT", #type: "HINT_BUTTON"};
    } else if(level utility::flag("n_mask_puzzle_waiting_to_progress") || level utility::flag("n_mask_puzzle_reenabled")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_INTERACT_MASK_PROMPT", #type: "HINT_BUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_fa0b214b7ee1dda7() {
  level utility::flag_wait("scriptables_ready");
  var_49b4540de5addbec = utility::getStructArray("n_mask", "targetname");
  var_49b4540de5addbec = arraysort(var_49b4540de5addbec, undefined, &function_85c7d448fa2801b7);

  foreach(struct in var_49b4540de5addbec) {
    struct.sbl = spawnscriptable(%"hash_15e2a2951b5d4542", struct.origin, struct.angles);
    struct.sbl utility::function_7c10ea82c1e305b8("model", string(struct.script_int));
  }

  level.hornet_mq.var_7c838de9fea5d5c8 = {};
  level.hornet_mq.var_7c838de9fea5d5c8.var_49b4540de5addbec = var_49b4540de5addbec;
}

function function_bffc448792f681e2(var_5359a5365cc63c27, spawner, var_74729ba05d4968f5 = 0) {
  switch (var_5359a5365cc63c27) {
    case 0:
      subclass = "sat_spawner_zombie_base_zm_hornet_mq_simon_h";
      break;
    case 1:
      subclass = "sat_spawner_zombie_base_zm_hornet_mq_simon_t";
      break;
    case 3:
      subclass = "sat_spawner_zombie_base_zm_hornet_mq_simon_s";
      break;
    case 4:
      subclass = "sat_spawner_zombie_base_zm_hornet_mq_simon_k";
      break;
    case 2:
    default:
      subclass = "sat_spawner_zombie_base_zm_hornet_mq_simon_o";
      break;
  }

  zombie = function_89266a24d0006d65(subclass, spawner);

  if(!isDefined(zombie)) {
    return;
  }

  if(!isDefined(level.hornet_mq.var_443f9790b3051c1c)) {
    level.hornet_mq.var_443f9790b3051c1c = [];
  }

  level.hornet_mq.var_443f9790b3051c1c[level.hornet_mq.var_443f9790b3051c1c.size] = zombie;
  zombie.var_5359a5365cc63c27 = var_5359a5365cc63c27;
  zombie.var_825b17c932865df = 1;
  zombie.var_3807d4363cfee498 = 1;
  zombie.var_be5ccf6d16f6b59e = 1;
  zombie val::set("hornet_mq_n_mask_puzzle", "ammomod_immune", 1);
  zombie val::set("hornet_mq_n_mask_puzzle", "ignore_cleanup", 1);
  zombie.var_a13bed1ac47e1b2c = 1;

  if(!var_74729ba05d4968f5) {
    zombie callback::add("on_zombie_ai_killed", &function_93a90a9c8bd98929);
    wait 0.5;
    zombie zone_spawner::function_ce10e453e7f7bb8e(spawner);
  }
}

function function_93a90a9c8bd98929(params) {
  if(!level utility::flag("n_mask_puzzle_round_active")) {
    return;
  }

  if(!self.var_45806768a9c23a8b) {
    var_a65a556e144e8c0b = utility::getStructArray("n_mask_p_spawn", "targetname");
    spawner = utility::array_random(var_a65a556e144e8c0b);
    level thread function_bffc448792f681e2(self.var_5359a5365cc63c27, spawner);
    return;
  }

  var_b6ba392d5416922b = 32;
  level thread function_fdb1e772ec02e727(self.origin + (0, 0, var_b6ba392d5416922b), self.var_5359a5365cc63c27);
}

function function_fdb1e772ec02e727(var_9357a8136499cba4, var_5359a5365cc63c27) {
  level endon(#"game_ended");
  goal_pos = utility::getStruct("f_mask_place_loc", "targetname");
  level function_8f370c37e2e751f2(var_9357a8136499cba4, goal_pos.origin, 0, 0.75, "noh");
  level notify(#"hash_9b90f8852ca8709c", var_5359a5365cc63c27);
}

function function_9b32453437b6c5cf() {
  level endon(#"game_ended");
  level endon(#"hash_27fbe7096c1a60cc");
  level utility::flag_set("n_mask_puzzle_active");
  level utility::flag_set("hornet_mq_blocking_horse_ee");

  if(isDefined(level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_1f22bbf5eb7b1253"))) {
    level utility::flag_set("n_mask_puzzle_waiting_to_progress");
    level waittill(#"hash_7dff93af04a5423f");
  }

  level.hornet_mq.var_2c5788c0eb038232 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_1f22bbf5eb7b1253") ?? 0;
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_1f22bbf5eb7b1253", level.hornet_mq.var_2c5788c0eb038232);
  trig = getEnt("n_mask_trig", #targetname);
  level namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("mq_noh_mask_music", ["zone_main_keep_west_path_a", "zone_main_keep_west_path_b"], #"hash_e6ad328865ee83ac");
  var_bc298a7c1ddc466c = utility::getStructArray("nh_barrier_loc", "targetname");

  foreach(var_dff548c3090b7c3b in var_bc298a7c1ddc466c) {
    var_dff548c3090b7c3b.sbl = spawnscriptable(%"hash_c5980df7b8a3480", var_dff548c3090b7c3b.origin, var_dff548c3090b7c3b.angles);
  }

  level function_6e29e1bbb80eff60(1, ["zone_main_keep_west_path_a"]);
  wait 1;
  var_2339625ecafd2945 = level.hornet_mq.var_2c5788c0eb038232;

  for(i = var_2339625ecafd2945; i < 3; i++) {
    level utility::flag_clear("n_mask_puzzle_waiting_to_progress");
    level.hornet_mq.var_7c838de9fea5d5c8.var_d4cee9ef8c97d5f6 = undefined;
    level function_ecc91637c2a6fbb1();
    level thread function_abf8d431a8614c42(trig);
    var_f326c3d7e158dc28 = 3 + 1 * i;
    var_81356de851c8f173 = function_93cec4cbfd91ec9e(var_f326c3d7e158dc28);
    level function_d37250ba7b3e39eb(var_81356de851c8f173);
    level utility::flag_set("n_mask_puzzle_round_active");
    level thread function_8076bfeac8ae20fe(var_81356de851c8f173);
    level thread function_bded3d1a185ff1e4();
    var_32465f1a4a0ed48e = 1;
    var_606ef4d641f17d91 = 0;
    var_f36e0fd5d908f821 = 0;
    level.hornet_mq.var_7c838de9fea5d5c8.var_d4cee9ef8c97d5f6 = var_81356de851c8f173[var_f36e0fd5d908f821];
    level function_ecc91637c2a6fbb1();

    while(var_32465f1a4a0ed48e) {
      level waittill(#"hash_9b90f8852ca8709c", var_5359a5365cc63c27);

      if(var_5359a5365cc63c27 != var_81356de851c8f173[var_f36e0fd5d908f821]) {
        var_32465f1a4a0ed48e = 0;
      } else if(var_f36e0fd5d908f821 == var_81356de851c8f173.size - 1) {
        var_606ef4d641f17d91 = 1;
        var_32465f1a4a0ed48e = 0;
      }

      var_f36e0fd5d908f821++;
      level.hornet_mq.var_7c838de9fea5d5c8.var_d4cee9ef8c97d5f6 = var_81356de851c8f173[var_f36e0fd5d908f821];

      if(var_32465f1a4a0ed48e) {
        level function_ecc91637c2a6fbb1();
      }
    }

    level utility::flag_clear("n_mask_puzzle_round_active");
    level notify(#"hash_e93909d7e120b25b");

    if(!var_606ef4d641f17d91) {
      level.hornet_mq.var_2c5788c0eb038232 = 0;
      zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_1f22bbf5eb7b1253", level.hornet_mq.var_2c5788c0eb038232);
      var_db1c3ee0c05f509c = utility::getStruct("f_mask_place_loc", "targetname");
      playsoundatpos(var_db1c3ee0c05f509c.origin, "evt_mq_mask_event_fail");
      level namespace_3a4065374e79757b::function_e9fd14ede793ef0d("mq_noh_mask_music");
      level utility::flag_clear("hornet_mq_blocking_horse_ee");

      iprintlnbold("<dev string:x24>");

      logstring("************mq_nmask_fail reason: wrong mask shot");
      level thread function_490cc449b7de9830([#"hash_fa9aef91f34403ed", #"hash_fa9aec91f343fed4"], level.players, 0.5, 1);
      break;
    }

    foreach(var_beab3a46691ab87e in level.hornet_mq.var_7c838de9fea5d5c8.var_49b4540de5addbec) {
      var_6365983c50c101f0 = var_beab3a46691ab87e.sbl getscriptablepartstate("model");
      var_beab3a46691ab87e.sbl utility::function_7c10ea82c1e305b8("fx", var_6365983c50c101f0);
    }

    level thread function_db840c891e326576();
    level.hornet_mq.var_2c5788c0eb038232 += 1;
    zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_1f22bbf5eb7b1253", level.hornet_mq.var_2c5788c0eb038232);

    if(i != 2) {
      var_db1c3ee0c05f509c = utility::getStruct("f_mask_place_loc", "targetname");
      playsoundatpos(var_db1c3ee0c05f509c.origin, "evt_mq_mask_round_success");
      level utility::flag_set("n_mask_puzzle_waiting_to_progress");
      level function_ecc91637c2a6fbb1();
      level waittill(#"hash_7dff93af04a5423f");
      level utility::flag_clear("n_mask_puzzle_waiting_to_progress");
    }
  }

  level utility::flag_clear("n_mask_puzzle_active");
  level function_9bd5cafcd7b0a736();

  if(var_606ef4d641f17d91) {
    var_db1c3ee0c05f509c = utility::getStruct("f_mask_place_loc", "targetname");
    playsoundatpos(var_db1c3ee0c05f509c.origin, "evt_mq_mask_event_success");
    level namespace_3a4065374e79757b::function_e9fd14ede793ef0d("mq_noh_mask_music");
    level thread function_490cc449b7de9830([#"hash_5184180cee83d9ca", #"hash_5184170cee83d817"], level.players, 0.5, 1);
    level utility::flag_set("mq_step_5_complete");
  } else {
    level thread function_eda64e9d9102473f();
  }

  level notify(#"hash_27fbe7096c1a60cc");
}

function function_eda64e9d9102473f() {
  level endon(#"game_ended");
  level function_ecc91637c2a6fbb1();

  if(level.hornet_mq.f_mask) {
    level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("fx", "noh_failed");
  }

  level waittill(#"on_round_start");
  level utility::flag_set("n_mask_puzzle_reenabled");
  level function_ecc91637c2a6fbb1();

  if(level.hornet_mq.f_mask) {
    level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("fx", "none");
  }
}

function function_d37250ba7b3e39eb(var_81356de851c8f173) {
  level endon(#"game_ended");
  level endon(#"hash_27fbe7096c1a60cc");
  level thread function_5fa91076a3b825b5();

  while(true) {
    var_4347b70d1a2af5ff = 1;

    foreach(var_beab3a46691ab87e in level.hornet_mq.var_7c838de9fea5d5c8.var_49b4540de5addbec) {
      var_6365983c50c101f0 = var_beab3a46691ab87e.sbl getscriptablepartstate("fx");

      if(var_6365983c50c101f0 != "off") {
        var_4347b70d1a2af5ff = 0;
      }
    }

    if(var_4347b70d1a2af5ff) {
      break;
    }

    wait 0.1;
  }

  for(i = 0; i < var_81356de851c8f173.size; i++) {
    var_2ad2dc790afac990 = var_81356de851c8f173[i];
    level.hornet_mq.var_7c838de9fea5d5c8.var_49b4540de5addbec[var_2ad2dc790afac990].sbl utility::function_7c10ea82c1e305b8("fx", string(var_2ad2dc790afac990));
    wait 2;
  }

  wait 1;
}

function function_5fa91076a3b825b5() {
  level endon(#"game_ended");

  if(!level callback::exists(#"on_ai_damaged", &function_c2bee78b4ae8254f)) {
    level callback::add(#"on_ai_damaged", &function_c2bee78b4ae8254f);
  }

  trig = getEnt("n_mask_trig", #targetname);

  while(!level utility::flag("n_mask_puzzle_round_active")) {
    foreach(player in level.players) {
      if(player istouching(trig) && !player utility::ent_flag("hornet_mq_mask_demo_early_reset_notarget")) {
        if(!player.var_bfbb61330ab94ce9) {
          player.var_bfbb61330ab94ce9 = 1;
          player val::set("hornet_mq_n_mask_demonstration", "ignoreme", 1);
        }

        continue;
      }

      if(player.var_bfbb61330ab94ce9) {
        player.var_bfbb61330ab94ce9 = 0;
        player val::reset_all("hornet_mq_n_mask_demonstration");
      }
    }

    wait 0.2;
  }

  foreach(player in level.players) {
    player.var_bfbb61330ab94ce9 = undefined;
    player val::reset_all("hornet_mq_n_mask_demonstration");
    player utility::ent_flag_clear("hornet_mq_mask_demo_early_reset_notarget");
  }

  if(level callback::exists(#"on_ai_damaged", &function_c2bee78b4ae8254f)) {
    level callback::remove(#"on_ai_damaged", &function_c2bee78b4ae8254f);
  }
}

function function_c2bee78b4ae8254f(params) {
  if(isPlayer(params.eattacker)) {
    params.eattacker utility::ent_flag_set("hornet_mq_mask_demo_early_reset_notarget");
  }
}

function function_8076bfeac8ae20fe(var_81356de851c8f173) {
  level endon(#"game_ended");
  level endon(#"hash_27fbe7096c1a60cc");
  level endon(#"hash_e93909d7e120b25b");
  var_a65a556e144e8c0b = utility::getStructArray("n_mask_p_spawn", "targetname");
  var_a65a556e144e8c0b = arrayrandomize(var_a65a556e144e8c0b);
  var_9471fcea5599a5cd = utility::array_slice(var_a65a556e144e8c0b, 0, var_81356de851c8f173.size);

  for(i = 0; i < var_9471fcea5599a5cd.size; i++) {
    var_5359a5365cc63c27 = var_81356de851c8f173[i];
    level thread function_bffc448792f681e2(var_5359a5365cc63c27, var_9471fcea5599a5cd[i]);
  }

  for(i = 0; i < function_b25817cae82671d3(var_81356de851c8f173.size / 2); i++) {
    var_5359a5365cc63c27 = utility::array_random(var_81356de851c8f173);
    level thread function_bffc448792f681e2(var_5359a5365cc63c27, utility::array_random(var_a65a556e144e8c0b));
  }

  var_a0a27536579257e4 = arrayrandomize(level.players);

  foreach(player in var_a0a27536579257e4) {
    if(player.var_45806768a9c23a8b) {
      player thread function_2a6deff157d1165a(#"hash_a9e02a294abd5e5", undefined, 4.5);
      break;
    }
  }

  level function_3c8259fffcdb2b13();
}

function function_3c8259fffcdb2b13() {
  level endon(#"hash_27fbe7096c1a60cc");
  var_99d40f3880840018 = 0.33;
  var_a65a556e144e8c0b = utility::getStructArray("n_mask_p_spawn", "targetname");
  var_a65a556e144e8c0b = arrayrandomize(var_a65a556e144e8c0b);
  var_65fe938ca22b9c53 = [0, 1, 2, 3, 4];

  while(true) {
    wait var_99d40f3880840018;
    var_5c8d0c81bb743918 = level.players.size == 1 ? 6 : level.players.size > 3 ? 9 : 8;
    level.hornet_mq.var_443f9790b3051c1c = utility::array_removedead_or_dying(level.hornet_mq.var_443f9790b3051c1c);

    if(level.hornet_mq.var_443f9790b3051c1c.size >= var_5c8d0c81bb743918) {
      continue;
    }

    var_28a556ac654c4ae7 = var_5c8d0c81bb743918 - level.hornet_mq.var_443f9790b3051c1c.size;

    for(i = 0; i < var_28a556ac654c4ae7; i++) {
      var_5359a5365cc63c27 = utility::array_random(var_65fe938ca22b9c53);
      level function_bffc448792f681e2(var_5359a5365cc63c27, utility::array_random(var_a65a556e144e8c0b));
      wait var_99d40f3880840018;
    }
  }
}

function private function_85c7d448fa2801b7(item1, item2) {
  return item1.script_int < item2.script_int;
}

function function_9bd5cafcd7b0a736() {
  level thread function_db840c891e326576();
  level utility::flag_clear("n_mask_puzzle_active");
  level function_6e29e1bbb80eff60(0, ["zone_main_keep_west_path_a"]);
  var_bc298a7c1ddc466c = utility::getStructArray("nh_barrier_loc", "targetname");

  foreach(var_dff548c3090b7c3b in var_bc298a7c1ddc466c) {
    if(var_dff548c3090b7c3b.sbl) {
      var_dff548c3090b7c3b.sbl freescriptable();
    }
  }

  level function_ecc91637c2a6fbb1();
}

function function_db840c891e326576() {
  level endon(#"game_ended");
  var_8edbf31a1a56ff6 = utility::getStruct("f_mask_place_loc", "targetname");
  var_4db281afd81246b9 = getaiarrayinradius(var_8edbf31a1a56ff6.origin, 1500);
  var_892ba4c542dfcb2f = [];

  foreach(zom in var_4db281afd81246b9) {
    if(isDefined(zom.var_5359a5365cc63c27)) {
      var_892ba4c542dfcb2f[var_892ba4c542dfcb2f.size] = zom;
    }
  }

  foreach(zom in var_892ba4c542dfcb2f) {
    throttle::throttle_wait_in_queue(level.hornet_mq.throttle, zom);
    zom.forceannihilate = 1;
    zom kill();
  }
}

function function_abf8d431a8614c42(trig) {
  self notify(#"hash_b78acb1a9fb0bcd1");
  self endon(#"hash_b78acb1a9fb0bcd1");
  level endon(#"game_ended");
  level endon(#"hash_27fbe7096c1a60cc");
  level.hornet_mq.var_443f9790b3051c1c = [];

  while(true) {
    trig waittill(#"trigger", ent);

    if(ent.var_45806768a9c23a8b) {
      continue;
    }

    if(isPlayer(ent) && (player::isinlaststand(ent) || !isalive(ent))) {
      continue;
    }

    if(isai(ent) && !utility::is_dead_or_dying(ent) && !arraycontains(level.hornet_mq.var_443f9790b3051c1c, ent)) {
      if(!val::get("ammomod_immune")) {
        ent val::set("hornet_mq_n_mask_puzzle", "ammomod_immune", 1);
      }

      level.hornet_mq.var_443f9790b3051c1c[level.hornet_mq.var_443f9790b3051c1c.size] = ent;
    }

    ent.var_45806768a9c23a8b = 1;
    ent thread function_24e4e30154c4b6ab(trig);
  }
}

function function_24e4e30154c4b6ab(trig) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level endon(#"hash_27fbe7096c1a60cc");

  if(isPlayer(self)) {
    var_edec0774c4b3db20 = 1;
    callback::add(#"player_disconnect", &function_38c343104fa1141b);
  }

  while(self istouching(trig)) {
    if(var_edec0774c4b3db20) {
      if(player::isinlaststand(self)) {
        break;
      }
    }

    wait 0.1;
  }

  self.var_45806768a9c23a8b = 0;

  if(isai(self) && !utility::is_dead_or_dying(self)) {
    if(val::get("ammomod_immune")) {
      val::reset_all("hornet_mq_n_mask_puzzle");
    }

    if(isDefined(self.var_5359a5365cc63c27)) {
      level.hornet_mq.var_2c5788c0eb038232 = 0;
      zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_1f22bbf5eb7b1253", level.hornet_mq.var_2c5788c0eb038232);
      var_db1c3ee0c05f509c = utility::getStruct("f_mask_place_loc", "targetname");
      playsoundatpos(var_db1c3ee0c05f509c.origin, "evt_mq_mask_event_fail");
      level namespace_3a4065374e79757b::function_e9fd14ede793ef0d("mq_noh_mask_music");
      level utility::flag_clear("hornet_mq_blocking_horse_ee");
      logstring("************mq_nmask_fail reason: masked left zone");

      iprintlnbold("<dev string:x46>");

      level thread function_4fdf34138bcf43d0();
      return;
    }
  }

  if(var_edec0774c4b3db20) {
    callback::remove(#"player_disconnect", &function_38c343104fa1141b);
    level function_38c343104fa1141b();
  }
}

function function_4fdf34138bcf43d0() {
  level thread function_490cc449b7de9830([#"hash_fa9aef91f34403ed", #"hash_fa9aec91f343fed4"], level.players, 0.5, 1);
  level notify(#"hash_27fbe7096c1a60cc");
  level utility::flag_clear("n_mask_puzzle_round_active");

  if(!level utility::flag("mq_step_5_complete")) {
    level thread function_eda64e9d9102473f();
  }

  level function_9bd5cafcd7b0a736();
}

function function_3e2edad798996d83(params) {
  if(isDefined(self)) {
    self.var_45806768a9c23a8b = 0;
  }

  level function_38c343104fa1141b();
}

function function_38c343104fa1141b(params) {
  foreach(player in level.players) {
    if(player.var_45806768a9c23a8b) {
      return;
    }
  }

  level.hornet_mq.var_2c5788c0eb038232 = 0;
  zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_1f22bbf5eb7b1253", level.hornet_mq.var_2c5788c0eb038232);
  var_db1c3ee0c05f509c = utility::getStruct("f_mask_place_loc", "targetname");
  playsoundatpos(var_db1c3ee0c05f509c.origin, "evt_mq_mask_event_fail");
  level namespace_3a4065374e79757b::function_e9fd14ede793ef0d("mq_noh_mask_music");
  level utility::flag_clear("hornet_mq_blocking_horse_ee");
  logstring("************mq_nmask_fail reason: players left zone");
  level thread function_4fdf34138bcf43d0();
}

function function_bded3d1a185ff1e4() {
  self notify(#"hash_cccef443e661a62c");
  self endon(#"hash_cccef443e661a62c");
  level endon(#"game_ended");
  level endon(#"hash_27fbe7096c1a60cc");
  level endon(#"hash_e93909d7e120b25b");
  step = 0.1;

  while(true) {
    var_4431504627a295f4 = [];

    foreach(zom in level.hornet_mq.var_443f9790b3051c1c) {
      if(isalive(zom) && isDefined(zom.var_5359a5365cc63c27)) {
        if(isalive(zom.enemy) && !zom.enemy.var_45806768a9c23a8b) {
          var_4431504627a295f4[var_4431504627a295f4.size] = zom;
        }
      }
    }

    if(var_4431504627a295f4.size == 0) {
      wait step;
      continue;
    }

    var_153319e852ccf0f6 = [];

    foreach(player in level.players) {
      if(player.var_45806768a9c23a8b) {
        var_153319e852ccf0f6[var_153319e852ccf0f6.size] = player;
      }
    }

    if(var_153319e852ccf0f6.size == 0) {
      wait step;
      continue;
    }

    foreach(zom in var_4431504627a295f4) {
      if(var_153319e852ccf0f6.size > 1) {
        var_c82f6d4112eb89bd = function_47c86977a18df38b(var_153319e852ccf0f6, zom.origin, 4500);
      } else {
        var_c82f6d4112eb89bd = var_153319e852ccf0f6[0];
      }

      if(isDefined(var_c82f6d4112eb89bd)) {
        zom thread function_e28a1426e1d22a0d(var_c82f6d4112eb89bd);
      }
    }

    wait step;
  }
}

function function_e28a1426e1d22a0d(var_c82f6d4112eb89bd) {
  self notify(#"hash_192626f0dd5f829a");
  self endon(#"hash_192626f0dd5f829a");
  self endon(#"death");

  if(!isDefined(var_c82f6d4112eb89bd)) {
    return;
  }

  var_3d065c4e99e3d90f = "hornet_mq_noh_mask_targeting";
  zombie_utils::function_943c4490a2b966c8(var_c82f6d4112eb89bd, var_3d065c4e99e3d90f, 6);
  time_elapsed = 0;
  step = 0.1;
  var_e0a6725d56aaf029 = 3;

  while(time_elapsed < var_e0a6725d56aaf029) {
    if(!isDefined(var_c82f6d4112eb89bd) || !var_c82f6d4112eb89bd.var_45806768a9c23a8b) {
      break;
    }

    time_elapsed += step;
    wait step;
  }

  zombie_utils::function_943c4490a2b966c8(undefined, var_3d065c4e99e3d90f, 0);
}

function private function_93cec4cbfd91ec9e(var_f326c3d7e158dc28) {
  var_65fe938ca22b9c53 = [0, 1, 2, 3, 4];
  sequence = [];

  for(i = 0; i < var_f326c3d7e158dc28; i++) {
    mask = utility::array_random(var_65fe938ca22b9c53);

    if(i - 2 >= 0 && sequence[i - 2] == mask && sequence[i - 1] == mask) {
      if(mask > 0 && mask < var_65fe938ca22b9c53.size - 1) {
        var_a5f3b900d7c941e2 = utility::array_random([-1, 1]);
        mask += var_a5f3b900d7c941e2;
      } else if(mask > 0 && !mask < var_65fe938ca22b9c53.size - 1) {
        mask -= 1;
      } else if(!mask > 0 && mask < var_65fe938ca22b9c53.size - 1) {
        mask += 1;
      }
    }

    sequence[sequence.size] = mask;
  }

  return sequence;
}

function function_d503cd35783a2003() {
  level endon(#"game_ended");

  if(!isDefined(level.hornet_mq.f_mask)) {
    var_42fd1145e0afb28c = utility::getStruct("f_mask_place_loc", "targetname");
    level.hornet_mq.f_mask = spawnscriptable(%"zm_sat_hornet_mq_f_mask", var_42fd1145e0afb28c.origin, (0, 10, 90));
  }

  level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("model", "mask_simple");
  level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("collision", "on");
  level scriptable::scriptable_adddamagedcallback(&function_c1c2015ffc8b70b2);
  level.hornet_mq.f_mask.trail_fx = spawnscriptable(%"hash_4e68e6007d1b74b3", level.hornet_mq.f_mask.origin, level.hornet_mq.f_mask.angles);
  level.hornet_mq.f_mask.trail_fx utility::function_7c10ea82c1e305b8("visual", "f_mask");
  mover = utility::spawn_model("tag_origin", level.hornet_mq.f_mask.origin, level.hornet_mq.f_mask.angles);
  waitframe();
  level.hornet_mq.f_mask utility::scriptable_setparententity(mover, (0, 0, 0), (0, 90, 90));
  level.hornet_mq.f_mask.trail_fx utility::scriptable_setparententity(mover);
  last_node = undefined;
  var_30ba83ff8bc20cc0 = 0;
  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a");

  if(isDefined(var_bf79654b8635e648) && utility::function_e98a690ce7443031(var_bf79654b8635e648, 2)) {
    level utility::flag_set("mq_player_got_ev_sus_p");

    if(utility::function_e98a690ce7443031(var_bf79654b8635e648, 1)) {
      last_node = utility::getStruct("fmask_rloc_3", "targetname");
      mover.origin = last_node.origin;
      mover.angles = last_node.angles;
      var_30ba83ff8bc20cc0 = 2;
      var_f1051a28c9d51b0e = 1;
      level utility::flag_set("mq_player_got_ev_sus_ca");
    } else {
      last_node = utility::getStruct("fmask_rloc_2", "targetname");
      mover.origin = last_node.origin;
      mover.angles = last_node.angles;
      var_30ba83ff8bc20cc0 = 1;
      var_f1051a28c9d51b0e = 1;
    }
  }

  while(true) {
    if(!var_f1051a28c9d51b0e) {
      level function_ecc91637c2a6fbb1();

      if(last_node) {
        var_60a1b0acaf35a981 = utility::getStruct(last_node.target, "targetname");
        time = last_node.script_float;
      } else {
        var_60a1b0acaf35a981 = utility::getStruct("f_mask_path_start", "targetname");
        time = var_60a1b0acaf35a981.script_float;
      }

      path = [var_60a1b0acaf35a981.origin];
      node = var_60a1b0acaf35a981;

      while(node.target) {
        var_c27efcf4d873bd51 = utility::getStruct(node.target, "targetname");
        path[path.size] = var_c27efcf4d873bd51.origin;
        node = var_c27efcf4d873bd51;

        if(issubstr(node.targetname, "fmask_rloc")) {
          last_node = node;
          break;
        }

        if(node.script_noteworthy == "mq_kt_loc") {
          var_fdca78020ed347bf = 1;
          break;
        }
      }

      level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("audio", "chase");

      if(!var_fdca78020ed347bf) {
        level.hornet_mq.f_mask thread function_5e0a645de9fffe22(time / 5 * 4);
      }

      mover utility::function_2159dd4196ff4b81(path, time, 1, 1, 0, 0.85, 0.5);
    }

    var_f1051a28c9d51b0e = 0;

    if(var_fdca78020ed347bf) {
      level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("projectile_fx", "ev_release");
      level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("model", "invisible");
      level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("audio", "dissipate");
      wait 2;
      break;
    }

    level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("model", "mask_simple");
    level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("audio", "off");
    level utility::flag_set("fmask_hiding");
    mover.angles = last_node.angles + (180, 90, 90);
    level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("health", "fmask_damageable");

    if(level.var_1e1564f4cf6aa674) {
      s_waypoint = utility::getStruct("fmloc_gd_" + string(var_30ba83ff8bc20cc0 + 1), "targetname");
      s_waypoint.radius = var_30ba83ff8bc20cc0 + 1 == 3 ? 400 : s_waypoint.radius;
      level.hornet_mq.f_mask.var_c57f814a0826ba92 = {
        #radius: s_waypoint.radius, #origin: s_waypoint.origin
      };
      level thread function_ab99e7279e25d332(s_waypoint);
    }

    if(var_30ba83ff8bc20cc0 == 1 && isDefined(var_bf79654b8635e648) && utility::function_e98a690ce7443031(var_bf79654b8635e648, 1)) {
      level utility::flag_set("mq_player_got_ev_sus_ca");
      var_b00fc037e0e1ae00 = 1;
    } else if(var_30ba83ff8bc20cc0 == 2 && isDefined(var_bf79654b8635e648) && utility::function_e98a690ce7443031(var_bf79654b8635e648, 0)) {
      level utility::flag_set("mq_player_got_ev_sus_co");
      var_b00fc037e0e1ae00 = 1;
    }

    if(!var_b00fc037e0e1ae00) {
      level function_ecc91637c2a6fbb1();
      level waittill(#"hash_de2c2f4b324653eb", eattacker);
      level utility::flag_clear("fmask_hiding");
      level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("health", "idle");
      level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("audio", "evidence");
      level thread function_1a78f8a4bc01f983(var_30ba83ff8bc20cc0, level.hornet_mq.f_mask.origin, (0, 0, 0), eattacker);
    }

    var_b00fc037e0e1ae00 = 0;
    var_30ba83ff8bc20cc0 += 1;
    level.hornet_mq.f_mask utility::function_7c10ea82c1e305b8("model", "mask_simple");
    level.hornet_mq.f_mask.trail_fx utility::function_7c10ea82c1e305b8("visual", "f_mask");
  }

  if(level.hornet_mq.f_mask.trail_fx) {
    level.hornet_mq.f_mask.trail_fx freescriptable();
  }

  if(level.hornet_mq.f_mask) {
    level.hornet_mq.f_mask freescriptable();
    level.hornet_mq.f_mask = undefined;
  }

  mover delete();
}

function function_5e0a645de9fffe22(time_sec) {
  wait time_sec;
  utility::function_7c10ea82c1e305b8("fx", "none");
  utility::function_7c10ea82c1e305b8("model", "invisible");
  self.trail_fx utility::function_7c10ea82c1e305b8("visual", "invisible");
  level function_3582825f5c626855();
}

function function_ab99e7279e25d332(waypoint) {
  self notify(#"hash_f45658bf7f4b44e1");
  self endon(#"hash_f45658bf7f4b44e1");

  while(level utility::flag("fmask_hiding")) {
    var_c64e8f469f310e39 = 0;

    foreach(player in level.players) {
      if(distance2dsquared(player.origin, waypoint.origin) < waypoint.radius * waypoint.radius && abs(player.origin[2] - waypoint.origin[2]) < 64) {
        var_c64e8f469f310e39 = 1;
        break;
      }
    }

    if(var_c64e8f469f310e39) {
      if(!level utility::flag("hornet_mq_players_near_hidden_mask")) {
        level utility::flag_set("hornet_mq_players_near_hidden_mask");
        level function_ecc91637c2a6fbb1();
      }
    } else if(level utility::flag("hornet_mq_players_near_hidden_mask")) {
      level utility::flag_clear("hornet_mq_players_near_hidden_mask");
      level function_ecc91637c2a6fbb1();
    }

    wait 0.1;
  }
}

function function_c1c2015ffc8b70b2(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "zm_sat_hornet_mq_f_mask") {
    return;
  }

  instance utility::function_7c10ea82c1e305b8("projectile_fx", "ev_release");
  level notify(#"hash_de2c2f4b324653eb", eattacker);
}

function function_1a78f8a4bc01f983(var_30ba83ff8bc20cc0, origin, angles, player) {
  level endon(#"game_ended");
  var_9734ee8502ef0d3d = [%"hash_27269d4a6428ec8c", %"hash_47d05eb0cc0b8fc", %"hash_72a9aaeb0284481d"];
  itembundle = var_9734ee8502ef0d3d[var_30ba83ff8bc20cc0];
  item = level function_31ef760692440b42(itembundle, origin, angles);

  if(!isDefined(item)) {
    return;
  }

  var_cdbaf2feb0ddfce0 = utility::getStruct("ev_sus_fall_idx_" + string(var_30ba83ff8bc20cc0), "targetname");
  end_pos = var_cdbaf2feb0ddfce0.origin + (var_cdbaf2feb0ddfce0.script_int, var_cdbaf2feb0ddfce0.script_int, 0);
  trail_fx = spawnscriptable(%"hash_4e68e6007d1b74b3", item.origin, angles);
  trail_fx utility::function_7c10ea82c1e305b8("visual", "gold");
  mover = utility::spawn_model("tag_origin", item.origin, angles);
  waitframe();
  item utility::scriptable_setparententity(mover);
  trail_fx utility::scriptable_setparententity(mover);
  distance = distancesquared(mover.origin, end_pos);
  var_ef4c488861c69885 = 280;
  travel_time = clamp(distance / var_ef4c488861c69885 * var_ef4c488861c69885, 0.85, 1);
  control_pos = ((origin[0] + end_pos[0]) / 2, (origin[1] + end_pos[1]) / 2, origin[2] + 50);
  mover thread function_cad0bf3e8e891213();
  mover utility::function_8001268940441423(mover.origin, end_pos, control_pos, travel_time);
  waitframe();

  if(isDefined(item)) {
    item utility::scriptable_clearparententity();
    item.angles = var_cdbaf2feb0ddfce0.angles;
  }

  if(isDefined(mover)) {
    mover delete();
  }

  if(isDefined(trail_fx)) {
    trail_fx freescriptable();
  }

  switch (var_30ba83ff8bc20cc0) {
    case 0:
      level.hornet_mq.var_4c38ce011c4cedf6 = item;
      break;
    case 1:
      level.hornet_mq.var_eec22f5f951d0cfe = item;
      break;
    case 2:
      level.hornet_mq.var_7fafc45fff4c35eb = item;
      break;
  }

  level function_ecc91637c2a6fbb1();
}

function function_ce7b9e55c10eef1f() {
  level utility::flag_wait_all("scriptables_ready", "magicbox_ready");
  var_d342a1f3ae747c7e = [];
  var_536181860e9dea27 = [(-1421, -22179, 137), (1910.37, -22397.9, 227)];

  foreach(var_209ed49971299121 in level.var_1bbb5557537e2c0c) {
    var_1dfe9780535a42fe = 0;

    foreach(var_17b015f5644f617c in var_536181860e9dea27) {
      if(distance2dsquared(var_209ed49971299121.origin, var_17b015f5644f617c) <= 2500) {
        var_1dfe9780535a42fe = 1;
      }
    }

    if(!var_1dfe9780535a42fe) {
      var_d342a1f3ae747c7e[var_d342a1f3ae747c7e.size] = var_209ed49971299121;
    }
  }

  var_d45e03bb266f2109 = utility::array_random(var_d342a1f3ae747c7e);
  level.hornet_mq.var_dabcb42472a01d21 = var_d45e03bb266f2109;
  [var_84d8d3243416e46e] = utility::function_b7f3d374aa10aa51("mq_gc_loc", "targetname", var_d45e03bb266f2109.origin, 200);
  assert(isDefined(var_84d8d3243416e46e), "<dev string:x62>");
  level.hornet_mq.var_723d6ef1a0f8b9e7 = spawnscriptable(%"hash_6b38dbcac2d1dbc", var_84d8d3243416e46e.origin, var_84d8d3243416e46e.angles);
}

function function_10c9ef343431801b() {
  if(level.var_1e1564f4cf6aa674) {
    level utility::flag_wait("mq_directed_revealed_screen_sus");
  }

  if(level.hornet_mq.var_723d6ef1a0f8b9e7) {
    level.hornet_mq.var_723d6ef1a0f8b9e7 utility::function_7c10ea82c1e305b8("fx", "coin_glow");
  }

  level callback::add("magicbox_used", &function_5ce1e36558535c3c);
  level thread function_7ea5c00d03806ed5();

  if(level.var_1e1564f4cf6aa674) {
    if(!level callback::exists(#"hash_c4b3f6231bd9326d", &function_d4ba804bf48616b9)) {
      level callback::add(#"hash_c4b3f6231bd9326d", &function_d4ba804bf48616b9);
    }

    if(!level callback::exists(#"hash_61ac6131f52f7319", &function_d4ba804bf48616b9)) {
      level callback::add(#"hash_61ac6131f52f7319", &function_d4ba804bf48616b9);
    }

    if(!level callback::exists(#"firesale_start", &function_3cdbb0151e28d162)) {
      level callback::add(#"firesale_start", &function_3cdbb0151e28d162);
    }

    if(!level callback::exists(#"firesale_end", &function_fea81c3cdaf819f4)) {
      level callback::add(#"firesale_end", &function_fea81c3cdaf819f4);
    }

    if(!level callback::exists("field_upgrade_used", &function_e20e87f531206b19)) {
      level callback::add("field_upgrade_used", &function_e20e87f531206b19);
    }
  }

  level function_ecc91637c2a6fbb1();
}

function private function_5ce1e36558535c3c(params) {
  if(level utility::flag("mq_step_9_complete")) {
    return;
  }

  if(level.var_1e1564f4cf6aa674) {
    params.var_349a0723ed9ac19c thread function_9754b3a6d190d07b();
  }

  if(params.var_349a0723ed9ac19c != level.hornet_mq.var_dabcb42472a01d21) {
    return;
  }

  if(utility::callsharedfunc(#"bgb", #"is_enabled", "wonderbar")) {
    return;
  }

  var_12a73521aea9531a = level function_124ba5d7960ae3d5(params.var_349a0723ed9ac19c);

  if(!isDefined(var_12a73521aea9531a)) {
    return;
  }

  params.var_349a0723ed9ac19c.var_1d277c93fff5ec4d = "zm_sat_hornet_item_quest_mq_purse";
  level utility::flag_set("mq_mnk_set");

  if(isDefined(var_12a73521aea9531a)) {
    fx = spawnscriptable(%"hash_646825aa6b00139", var_12a73521aea9531a.origin, var_12a73521aea9531a.angles);
    fx thread function_74f4695662cf0986(var_12a73521aea9531a);
  }

  level function_ecc91637c2a6fbb1();
  params.var_349a0723ed9ac19c thread function_bad6cf8a8f85852c();
}

function function_124ba5d7960ae3d5(var_dabcb42472a01d21) {
  var_fb7b0eefb7d521a8 = [];

  foreach(player in level.players) {
    if(isDefined(player.maneki_neko)) {
      var_fb7b0eefb7d521a8[var_fb7b0eefb7d521a8.size] = player.maneki_neko;
    }
  }

  if(var_fb7b0eefb7d521a8.size <= 0) {
    return;
  }

  corner_a = var_dabcb42472a01d21.origin + vectorNormalize(anglesToForward(var_dabcb42472a01d21.angles)) * 125 + vectorNormalize(anglestoright(var_dabcb42472a01d21.angles)) * 89;
  corner_b = var_dabcb42472a01d21.origin + vectorNormalize(anglesToForward(var_dabcb42472a01d21.angles)) * 125 - vectorNormalize(anglestoright(var_dabcb42472a01d21.angles)) * 89;
  corner_c = var_dabcb42472a01d21.origin - vectorNormalize(anglesToForward(var_dabcb42472a01d21.angles)) * 125 - vectorNormalize(anglestoright(var_dabcb42472a01d21.angles)) * 89;
  corner_d = var_dabcb42472a01d21.origin - vectorNormalize(anglesToForward(var_dabcb42472a01d21.angles)) * 125 + vectorNormalize(anglestoright(var_dabcb42472a01d21.angles)) * 89;

  foreach(maneki_neko in var_fb7b0eefb7d521a8) {
    var_ad44ca48877804b0 = utility::function_3fa3de7c5aef7907(maneki_neko.origin, corner_a, corner_b, corner_c, corner_d);

    debugstar(corner_a, (1, 0, 0), 900);
    debugstar(corner_b, (1, 0, 0), 900);
    debugstar(corner_c, (1, 0, 0), 900);
    debugstar(corner_d, (1, 0, 0), 900);

    if(var_ad44ca48877804b0) {
      var_12a73521aea9531a = maneki_neko;
      var_3b5bd788782ba9ff = 1;
      break;
    }
  }

  if(!var_3b5bd788782ba9ff) {
    return;
  }

  return var_12a73521aea9531a;
}

function function_9754b3a6d190d07b() {
  self notify(#"hash_c2a17367080a9b9f");
  self endon(#"hash_c2a17367080a9b9f");
  var_e20546326b466a6f = utility::waittill_any_return("magicbox_closed", "magicbox_left");

  if(var_e20546326b466a6f == "magicbox_left") {
    wait 8;
  } else {
    wait 0.1;
  }

  level function_ecc91637c2a6fbb1();
}

function function_74f4695662cf0986(var_3ffe59c48d44a313) {
  level endon(#"game_ended");
  wait 3;

  if(!isDefined(var_3ffe59c48d44a313)) {
    self freescriptable();
    return;
  }

  utility::function_7c10ea82c1e305b8("fx", "appear");
  wait 4;

  if(!isDefined(var_3ffe59c48d44a313)) {
    self freescriptable();
    return;
  }

  self freescriptable();
}

function function_bad6cf8a8f85852c() {
  self waittill(#"magicbox_closed");
  self.var_1d277c93fff5ec4d = undefined;
  level utility::flag_clear("mq_mnk_set");
}

function function_7ea5c00d03806ed5() {
  level endon(#"game_ended");
  level endon(#"hash_bc1b7ff017a8cd87");
  level endon(#"mq_step_9_complete");

  foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
    var_349a0723ed9ac19c childthread function_6801b3faa66a8441();
  }

  level waittill(#"hash_521db4bb6803fe8c");
  level.var_8734476d4fee1150 = level.hornet_mq.var_dabcb42472a01d21;
}

function function_6801b3faa66a8441() {
  utility::flag_wait("magicbox_moving");
  level notify(#"hash_521db4bb6803fe8c");
}

function function_d4ba804bf48616b9(params) {
  level function_ecc91637c2a6fbb1();
}

function function_1dff160fff0074b9(params) {
  if(!isDefined(function_124ba5d7960ae3d5(level.hornet_mq.var_dabcb42472a01d21))) {
    level function_ecc91637c2a6fbb1();
  }
}

function function_3cdbb0151e28d162(params) {
  wait 2;
  level function_ecc91637c2a6fbb1();
}

function function_fea81c3cdaf819f4(params) {
  wait 1;
  level function_ecc91637c2a6fbb1();
}

function function_e20e87f531206b19(params) {
  if(params.ref == "super_mary_paris") {
    wait 4;
    level function_ecc91637c2a6fbb1();
  }
}

function function_911786ae927a429f(params) {
  if(zombie_perks::has_perk("specialty_death_perception")) {
    self setclientomnvar("ui_zm_hornet_mq_glints_enabled", 1);
    return;
  }

  self setclientomnvar("ui_zm_hornet_mq_glints_enabled", 0);
}

function function_ee3368c6e69f3ca1() {
  level endon(#"game_ended");
  level endon(#"MQ_STEP_10_COMPLETE");
  level function_ecc91637c2a6fbb1();
  trig = getEnt("mq_mem_acc_trig", #targetname);

  while(true) {
    foreach(player in level.players) {
      if(player istouching(trig)) {
        var_579b27cf7f6c0df1 = player;
        var_5edc72701d83bced = 1;
        break;
      }
    }

    if(var_5edc72701d83bced) {
      break;
    }

    wait 0.1;
  }

  spawn_loc = var_579b27cf7f6c0df1 getcentroid();
  var_3530c91bc79c1c9e = anglesToForward(var_579b27cf7f6c0df1.angles);
  spawn_loc += vectorNormalize(var_3530c91bc79c1c9e) * 10;
  level.hornet_mq.var_60281651d2986943 = spawnscriptable(%"hash_6b38dbcac2d1dbc", spawn_loc, var_579b27cf7f6c0df1.angles);
  level.hornet_mq.var_60281651d2986943 utility::function_7c10ea82c1e305b8("visual", "purse");
  mover = utility::spawn_model("tag_origin", spawn_loc);
  waitframe();
  level.hornet_mq.var_60281651d2986943 utility::scriptable_setparententity(mover);
  destination = utility::getStruct("cnp_coalesce_loc", "targetname");
  mover moveTo(destination.origin, 3);
  mover waittill(#"movedone");
  waitframe();
  level.hornet_mq.var_60281651d2986943 thread function_113be2163cc65126(2, 3);
  level utility::flag_set("mq_step_10_complete");
}

function function_55acfd3cd98b6c2f() {
  foreach(player in level.players) {
    player currency::add_currency_amount(#"essence", 9);
  }
}

function function_e8db64716aefd75d() {
  var_c56d3bc8f7b66912 = utility::getStructArray("mq_acc_g_pl_loc", "script_noteworthy");
  var_461b24469a828cd4 = [];

  foreach(struct in var_c56d3bc8f7b66912) {
    plant = {};
    plant.var_f6115109f5cdd47c = 0;
    plant.var_fa1fee6616659e9f = struct;
    plant.var_dd71b7e02b2ed80b = {
      #angles: struct.angles - (0, 720, 0), #origin: struct.origin - (0, 0, struct.script_int)
    };
    plant.mdl = spawnscriptable(%"zm_sat_hornet_mq_acc_g_plant", plant.var_fa1fee6616659e9f.origin, plant.var_fa1fee6616659e9f.angles);
    plant.mdl.root = plant;
    [plant.trig] = getnoentvolumearray(struct.target, #targetname);
    var_461b24469a828cd4[var_461b24469a828cd4.size] = plant;
  }

  level.hornet_mq.var_461b24469a828cd4 = var_461b24469a828cd4;
}

function function_83042e7cc7eb92c4(var_b3da033d8e155f46) {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("init_level_living_world_bundles");
  var_3495db260d95d87b = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a");
  var_2df6322257f2133e = ["g", "m", "n"];

  foreach(ref in var_2df6322257f2133e) {
    switch (ref) {
      case #"hash_31103dbc01bd80e6":
        var_3e9b7e152bd13752 = 3;
        var_f05ecc33838367ff = 17;
        break;
      case #"hash_311046bc01bd8f11":
        var_3e9b7e152bd13752 = 4;
        var_f05ecc33838367ff = 19;
        break;
      case #"hash_311043bc01bd8a58":
        var_3e9b7e152bd13752 = 5;
        var_f05ecc33838367ff = 21;
        break;
    }

    if(isDefined(var_bf79654b8635e648) && utility::function_e98a690ce7443031(var_bf79654b8635e648, var_3e9b7e152bd13752)) {
      level utility::flag_set("mq_player_got_ev_acc_" + ref);
      continue;
    }

    if(ref == "g") {
      var_d5a1361d5ec4dcab = utility::getStructArray("mq_acc_g_wd_loc", "targetname");
      var_2fb3ee833efc4586 = [];

      foreach(loc in var_d5a1361d5ec4dcab) {
        var_6f6307156e6f3edd = function_d955c68ca49f5d83(loc.origin);
        var_2fb3ee833efc4586[var_2fb3ee833efc4586.size] = var_6f6307156e6f3edd;
      }

      level.hornet_mq.var_66074221dea6d8aa = var_2fb3ee833efc4586;

      if(utility::function_e98a690ce7443031(var_3495db260d95d87b, 2)) {
        var_2fb3ee833efc4586[0] thread function_7b7a0c665750c277();
        var_2fb3ee833efc4586[1] thread function_7b7a0c665750c277();
      }
    }

    if(ref == "n") {
      if(!level.hornet_mq.var_7261a69b7d3f75cf) {
        var_4fffdb1d110bcfb = getEnt("mq_acc_n_de_trig_1", #targetname);
        var_4fffeb1d110bf2e = getEnt("mq_acc_n_de_trig_2", #targetname);
        var_4ffffb1d110c161 = getEnt("mq_acc_n_de_trig_3", #targetname);
        level.hornet_mq.var_7261a69b7d3f75cf = [var_4fffdb1d110bcfb, var_4fffeb1d110bf2e, var_4ffffb1d110c161];
      }

      if(utility::function_e98a690ce7443031(var_3495db260d95d87b, 0)) {
        level thread function_97c525b5f90bd575();
      } else {
        level callback::add(#"grenade_fire", &function_673bc738bc57c8ed);
      }
    }

    if(ref == "m") {
      if(!level.hornet_mq.var_8f7b505130b3e299) {
        [level.hornet_mq.var_8f7b505130b3e299] = getnoentvolumearray("mq_acc_m_es_trig", #targetname);
        level thread function_ede8bc238620d26();
      }

      if(utility::function_e98a690ce7443031(var_3495db260d95d87b, 1)) {
        var_51bc0779ee40d7a7 = utility::getStruct("sat_cin_zm_living_world_solo_eating_zmb_01", "script_noteworthy");
        var_51bc0779ee40d7a7 namespace_2304945b2f8bccb::function_1c202629fc51a01b();
        zombie = var_51bc0779ee40d7a7.scene_ents["actors"][0];

        if(zombie) {
          zombie thread function_722fa62e943f9d10(undefined);
        }
      }
    }
  }

  level function_ecc91637c2a6fbb1();
}

function function_2ff429eb92e72314() {
  val::set("hornet_mq_acc_val", "ignore_cleanup", 1);
  val::set("hornet_mq_acc_val", "allow_dismember", 0);
  val::set("hornet_mq_acc_val", "ignore_blackhole_bomb", 1);
  val::set("hornet_mq_acc_val", "allow_brot", 0);
  self.var_a13bed1ac47e1b2c = 1;
  self.script_animation = "spawn_hop";
  self.var_42bcd6b0342bca17 = 1;
  utility::function_7c10ea82c1e305b8("hornet_mq_icon", "active");
}

function function_b2488a168322aad1() {
  level utility::flag_set("mq_acc_g_summoned");
  var_3495db260d95d87b = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
  var_3495db260d95d87b = utility::function_5362640c80ccf9c5(var_3495db260d95d87b, 2);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_3495db260d95d87b);
  spawners = utility::getStructArray("acc_s_l_g", "targetname");
  spawner = utility::array_random(spawners);
  level namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("mq_gardener_music", ["zone_lava_garden_a", "zone_lava_garden_b", "zone_lava_garden_c", "zone_third_bailey_east_b", "zone_second_bailey_d"], #"hash_f561e541194c5e96");
  params = {};
  params.var_93fec5f95fe6e89f = 15;
  zombie = function_89266a24d0006d65("sat_spawner_zombie_base_zm_hornet_mq_acc_g", spawner, params);

  if(!isDefined(zombie)) {
    return;
  }

  zombie function_2ff429eb92e72314();
  zombie.var_2b43e87f8273ae93 = 1;
  zombie val::set("hornet_mq_acc_val", "damage", 0);
  zombie zone_spawner::function_ce10e453e7f7bb8e(zombie);

  if(isDefined(zombie)) {
    zombie zombie_utils::function_a8ce00e0448cb6f0("sprint", "mq_acc_g", 6);
  }

  zombie callback::add("on_zombie_ai_killed", &function_edfd86b33e11a345, "g");
  zombie zombie_utils::function_dfae6a5bd222c586(&function_d7440fdd6864899d);
  zombie val::reset("hornet_mq_acc_val", "damage");
  level.hornet_mq.var_66076ff48579b337 = zombie;
  level scriptable::scriptable_adddamagedcallback(&function_f2eaffae45a30ee5);

  foreach(plant in level.hornet_mq.var_461b24469a828cd4) {
    plant.mdl utility::function_7c10ea82c1e305b8("health", "plant_damageable");
    plant.mdl thread function_915f4cb9f8b26005();
  }

  zombie thread function_529a6447339d169b();
  zombie val::set("gardener", "ignore_cleanup", 1);
  zombie.var_772c1d46c61305f8 = 1;
  zombie.ignore_enemy_count = 1;
  zombie.var_15598d8e493afe88 = 1;
  zombie.var_825b17c932865df = 1;
  level function_ecc91637c2a6fbb1();
}

function function_fb612c5b8894d299() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");

  while(!isDefined(level.players) || level.players.size <= 0) {
    waitframe();
  }

  level.hornet_mq.var_c919f860368d9200 = getEntArray("water_physics_trigger", #targetname);
  var_a7432983aec71fe0 = utility::getStructArray("trig_water_center", "targetname");

  foreach(var_56b8ea273c4539e7 in var_a7432983aec71fe0) {
    var_56b8ea273c4539e7.interact = interaction::register_interact(var_56b8ea273c4539e7.origin, 300, &function_c54d343a240f66ef, &function_e8fbf7001cf3c82b);
    var_56b8ea273c4539e7 thread function_281539d414d55a9a();
  }

  level.hornet_mq.var_8d695c4a2be21565 = [];
  var_3672da7c69779a3d = utility::getStructArray("jpn_barrel_wood_01_open", "targetname");

  for(i = 0; i < var_3672da7c69779a3d.size; i++) {
    var_3672da7c69779a3d[i].var_951d0896b5e2c567 = i;
    var_3672da7c69779a3d[i] function_afb709bfaccf5bc8();
  }

  var_fe766e46bbd5032d = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_4eb382909b2ae877") ?? 676767;

  if(isDefined(var_fe766e46bbd5032d)) {
    if(var_fe766e46bbd5032d == 676767) {
      return;
    }

    switch (var_fe766e46bbd5032d) {
      case 0:
        var_3672da7c69779a3d[0].water_level = 0;
        break;
      case 1:
        var_3672da7c69779a3d[0].water_level = 1;
        break;
      case 2:
        var_3672da7c69779a3d[0].water_level = 2;
        break;
      case 3:
        var_3672da7c69779a3d[0].water_level = 3;
        break;
    }

    var_3672da7c69779a3d[0].interact function_4cc11a08315d7661(level.players[0]);
  }
}

function function_afb709bfaccf5bc8() {
  self.bucket = utility::spawn_model("jpn_barrel_wood_01_open", self.origin, self.angles, 0, 0.3);
  self.interact = zm_quest::function_91f9590e98d57ff6(self.origin, &function_4cc11a08315d7661, &function_e6dc5cc047f94a92);
  self.interact.var_c0c940b175bdf3ca = self;

  if(self.script_noteworthy == "tea_garden") {
    self.interact utility::function_7c10ea82c1e305b8("base", "extrasmall");
  }

  self.water_level = self.water_level;
  level.hornet_mq.var_8d695c4a2be21565[level.hornet_mq.var_8d695c4a2be21565.size] = self;
}

function function_4cc11a08315d7661(player) {
  if(player.var_ce3e987a55fb9239) {
    return;
  }

  if(isDefined(player) && !level utility::flag("hornet_mq_first_bucket_picked_up")) {
    level utility::flag_set("hornet_mq_first_bucket_picked_up");
    player thread function_2a6deff157d1165a(undefined, #"bc_flavor_player_positive", 0.5);
  }

  player playSound("evt_mq_bucket_pickup", undefined, player);
  var_fe766e46bbd5032d = 0;
  zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_4eb382909b2ae877", var_fe766e46bbd5032d);
  var_ec07d515ce03f5f = undefined;

  for(i = 0; i < level.hornet_mq.var_8d695c4a2be21565.size; i++) {
    if(level.hornet_mq.var_8d695c4a2be21565[i].bucket == self.var_c0c940b175bdf3ca.bucket) {
      var_ec07d515ce03f5f = i;
      break;
    }
  }

  level.hornet_mq.var_8d695c4a2be21565[var_ec07d515ce03f5f] = undefined;

  if(isint(var_ec07d515ce03f5f)) {
    function_cdc669dbc8ea2101(level.hornet_mq.var_8d695c4a2be21565);
  }

  self.var_c0c940b175bdf3ca.bucket delete();
  player.var_ce3e987a55fb9239 = 1;
  self.var_c0c940b175bdf3ca notify(#"hash_c199654a5a8223c7");
  player.var_f6d8c1de028436b0 = self.var_c0c940b175bdf3ca.var_951d0896b5e2c567;

  if(self.var_c0c940b175bdf3ca.water_level) {
    player.water_level = self.var_c0c940b175bdf3ca.water_level;
    player thread function_2047a2138ce27819();
  }

  player thread function_84a5738060291ca2();
  player callback::add(#"player_disconnect", &function_9645bc9f8d336e1);
  player callback::add(#"player_death", &function_9645bc9f8d336e1);
  level function_ecc91637c2a6fbb1();
  player function_ab65ed8c1d75e438(1);
  self freescriptable();
}

function function_ab65ed8c1d75e438(b_show) {
  if(b_show) {
    if(!isDefined(self.water_level)) {
      self setclientomnvar("ui_hud_carried_item_index", 9);
      self setclientomnvar("ui_hud_carried_item_count", 1);
      return;
    }

    switch (self.water_level) {
      case 0:
        self setclientomnvar("ui_hud_carried_item_index", 9);
        break;
      case 1:
        self setclientomnvar("ui_hud_carried_item_index", 13);
        break;
      case 2:
        self setclientomnvar("ui_hud_carried_item_index", 14);
        break;
      case 3:
        self setclientomnvar("ui_hud_carried_item_index", 15);
        break;
      default:
        return;
    }

    self setclientomnvar("ui_hud_carried_item_count", 1);
    return;
  }

  self setclientomnvar("ui_hud_carried_item_count", 0);
}

function function_e6dc5cc047f94a92(usable, player) {
  if(level zm_quest::function_b0a5181ebe7bb905() && !player.var_ce3e987a55fb9239) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_BUCKET_PROMPT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_9645bc9f8d336e1(params) {
  var_1df3fb4d168db8af = self.origin;
  var_aec84052d285d8fc = self.var_f6d8c1de028436b0;
  level function_21a3193a6ae67c4a(var_1df3fb4d168db8af, var_aec84052d285d8fc);
}

function function_84a5738060291ca2() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_6de8fa57f6b8efeb");
  self notifyonplayercommand("mq_drop_bucket_notify", "+stance");
  self notifyonplayercommand("mq_drop_bucket_notify", "+prone");
  self notifyonplayercommand("mq_drop_bucket_notify", "+movedown");
  self setstance("stand");
  val::set("mq_bucket_carry", "crouch", 0);
  val::set("mq_bucket_carry", "stance_change", 0);

  while(true) {
    utility::waittill_any("mq_drop_bucket_notify", "fasttravel_start");
    zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_4eb382909b2ae877", 676767);
    level thread function_21a3193a6ae67c4a(self, self.var_f6d8c1de028436b0);
    return;
  }
}

function function_21a3193a6ae67c4a(var_94fbf8f3bff2a601, var_f6d8c1de028436b0) {
  if(isPlayer(var_94fbf8f3bff2a601) || isbot(var_94fbf8f3bff2a601)) {
    water_level = var_94fbf8f3bff2a601.water_level;
    var_94fbf8f3bff2a601 notifyonplayercommandremove("mq_drop_bucket_notify", "+stance");
    var_94fbf8f3bff2a601 notifyonplayercommandremove("mq_drop_bucket_notify", "+prone");
    var_94fbf8f3bff2a601 notifyonplayercommandremove("mq_drop_bucket_notify", "+movedown");
    var_94fbf8f3bff2a601 thread function_31a9b22b4d75cce9();
    start_origin = vectorNormalize(anglesToForward(var_94fbf8f3bff2a601.angles)) * 48 + var_94fbf8f3bff2a601.origin;
  } else {
    start_origin = var_94fbf8f3bff2a601;
  }

  ground_pos = utility::drop_to_ground(start_origin, 200, -200);

  if(ground_pos[2] > start_origin[2] + 50) {
    ground_pos = utility::drop_to_ground(start_origin, 50, -200);
  }

  ground_angles = (0, randomfloatrange(0, 360), 0);
  var_df30e948f95de1bc = {
    #water_level: water_level, #var_951d0896b5e2c567: var_f6d8c1de028436b0, #angles: ground_angles, #origin: ground_pos
  };
  var_df30e948f95de1bc function_afb709bfaccf5bc8();
  playsoundatpos(ground_pos + (0, 0, 25), #"hash_dd79768344198997");
  var_df30e948f95de1bc thread function_1ade5240a6c16f88(var_f6d8c1de028436b0);

  if(!isPlayer(var_94fbf8f3bff2a601) || isbot(var_94fbf8f3bff2a601)) {
    return;
  }

  var_94fbf8f3bff2a601 notify(#"hash_6de8fa57f6b8efeb");
  var_94fbf8f3bff2a601 callback::remove(#"player_disconnect", &function_9645bc9f8d336e1);
  var_94fbf8f3bff2a601 callback::remove(#"player_death", &function_9645bc9f8d336e1);
  var_94fbf8f3bff2a601 function_ab65ed8c1d75e438(0);
  var_94fbf8f3bff2a601.var_ce3e987a55fb9239 = 0;

  if(var_94fbf8f3bff2a601.var_976664409e016652) {
    var_94fbf8f3bff2a601.var_976664409e016652 = 0;
    var_94fbf8f3bff2a601.water_level = undefined;
    var_94fbf8f3bff2a601 callback::remove(#"player_damaged", &on_player_damaged);
  }

  var_df30e948f95de1bc.bucket hudoutlineenable("shimmer_default");
  level function_ecc91637c2a6fbb1();

  if(var_df30e948f95de1bc.water_level > 0) {
    spawn_loc = var_df30e948f95de1bc.bucket.origin;
    water_fx = spawnscriptable(%"hash_76b4219d50d020ab", spawn_loc, self.angles);
    water_fx utility::delaycall(1, &freescriptable);
  }
}

function function_31a9b22b4d75cce9() {
  self endon(#"death_or_disconnect");

  while(self stancebuttonPressed()) {
    waitframe();
  }

  waitframe();
  self setstance("stand");
  val::reset_all("mq_bucket_carry");
}

function function_1ade5240a6c16f88(var_951d0896b5e2c567) {
  self notify(#"hash_4d50a3a5b47993b9");
  self endon(#"hash_4d50a3a5b47993b9");
  self endon(#"hash_c199654a5a8223c7");
  wait 60;
  var_ec07d515ce03f5f = undefined;

  for(i = 0; i < level.hornet_mq.var_8d695c4a2be21565.size; i++) {
    if(level.hornet_mq.var_8d695c4a2be21565[i].bucket == self.bucket) {
      var_ec07d515ce03f5f = i;
      break;
    }
  }

  level.hornet_mq.var_8d695c4a2be21565[var_ec07d515ce03f5f] = undefined;

  if(isint(var_ec07d515ce03f5f)) {
    function_cdc669dbc8ea2101(level.hornet_mq.var_8d695c4a2be21565);
  }

  self.bucket delete();
  self.interact freescriptable();
  var_e5025e02bb65659d = utility::getStructArray("jpn_barrel_wood_01_open", "targetname");
  var_31455fe02bb7f9c5 = var_e5025e02bb65659d[var_951d0896b5e2c567];
  var_31455fe02bb7f9c5 function_afb709bfaccf5bc8();
}

function function_ae4dcee979ca9ec(var_c919f860368d9200) {
  var_3530c91bc79c1c9e = anglesToForward(self getplayerangles());
  result = trace::ray_trace(self getEye(), self getEye() + var_3530c91bc79c1c9e * 100, undefined, undefined, 1, 0);

  foreach(var_96190e984495aa04 in var_c919f860368d9200) {
    if(isDefined(result["position"])) {
      projected_pos = result["position"] + var_3530c91bc79c1c9e * 15;

      if(ispointinvolume(projected_pos, var_96190e984495aa04, 1)) {
        return result["position"];
      }
    }
  }
}

function function_281539d414d55a9a() {
  level endon(#"game_ended");

  while(true) {
    near_players = getplayersinradius(self.origin, self.radius);

    if(!near_players.size > 0) {
      wait 0.2;
      continue;
    }

    for(i = 0; i < near_players.size; i++) {
      if(!near_players[i].var_ce3e987a55fb9239) {
        near_players[i].var_b94012466b9d3a0e = 0;
        continue;
      }

      var_3f4c71ebbbc34648 = near_players[i] function_ae4dcee979ca9ec(level.hornet_mq.var_c919f860368d9200);

      if(var_3f4c71ebbbc34648) {
        near_players[i].var_b94012466b9d3a0e = 1;
        near_players[i].var_bb09f7cd47f47cae = var_3f4c71ebbbc34648;
        continue;
      }

      near_players[i].var_b94012466b9d3a0e = 0;
      near_players[i].var_bb09f7cd47f47cae = undefined;
    }

    wait 0.2;
  }
}

function function_c54d343a240f66ef(player) {
  if(!player.var_ce3e987a55fb9239) {
    return;
  }

  if(!player.var_b94012466b9d3a0e) {
    return;
  }

  if(!isDefined(player.water_level) || player.water_level != 3) {
    water_fx = spawnscriptable(%"hash_76b4219d50d020ab", player.var_bb09f7cd47f47cae, (0, 0, 0));
    water_fx utility::function_7c10ea82c1e305b8("fx", "pickup_splash");
    water_fx utility::delaycall(1, &freescriptable);
  }

  player.water_level = 3;
  player thread function_2047a2138ce27819();
  nearby_players = getplayersinradius(player.origin, 360);
  level thread function_490cc449b7de9830([#"hash_2372d9ddf4e710c1", #"hash_2372d6ddf4e70ba8"], nearby_players, 0.33, 1);
}

function function_e8fbf7001cf3c82b(usable, player) {
  if(level.var_1e1564f4cf6aa674 && player.var_ce3e987a55fb9239 && player.var_b94012466b9d3a0e) {
    if(player.water_level == 3) {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_FILL_BUCKET_PROMPT", #type: "HINT_BUTTON"};
    }

    return;
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_2047a2138ce27819() {
  self notify(#"hash_5cdadb5fc70773ed");
  self endon(#"hash_5cdadb5fc70773ed");
  self endon(#"death_or_disconnect");
  self endon(#"hash_6de8fa57f6b8efeb");
  self.var_976664409e016652 = 1;

  if(!isDefined(self.water_level)) {
    self.water_level = 3;
  }

  var_fe766e46bbd5032d = self.water_level;
  zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_4eb382909b2ae877", var_fe766e46bbd5032d);
  waitframe();
  function_ab65ed8c1d75e438(1);
  childthread function_a6a09f2871a9468e();

  if(!callback::exists(#"player_damaged", &on_player_damaged)) {
    callback::add(#"player_damaged", &on_player_damaged);
  }

  level function_ecc91637c2a6fbb1();

  while(true) {
    self waittill(#"hash_a1f7aa511e90d581", var_939b92c32c0cfff6);
    self.water_level -= 1;
    self.water_level = max(self.water_level, 0);
    var_fe766e46bbd5032d = self.water_level;
    zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_4eb382909b2ae877", var_fe766e46bbd5032d);
    function_ab65ed8c1d75e438(1);
    spawn_loc = self getcentroid();
    spawn_loc += anglesToForward(self getplayerangles()) * 5;
    water_fx = spawnscriptable(%"hash_76b4219d50d020ab", spawn_loc, self.angles);
    water_fx utility::delaycall(1, &freescriptable);

    if(self.water_level == 0) {
      if(isDefined(self) && !level utility::flag("hornet_mq_first_bucket_water_lost")) {
        level utility::flag_set("hornet_mq_first_bucket_water_lost");
        thread function_2a6deff157d1165a(undefined, #"bc_flavor_player_negative", 0.5);
      }

      break;
    }

    level function_ecc91637c2a6fbb1();

    if(var_939b92c32c0cfff6 != "grown") {
      wait 2;
    }
  }

  self.var_976664409e016652 = 0;
  self.water_level = undefined;

  if(callback::exists(#"player_damaged", &on_player_damaged)) {
    callback::remove(#"player_damaged", &on_player_damaged);
  }

  level function_ecc91637c2a6fbb1();
}

function function_a6a09f2871a9468e() {
  while(true) {
    if(self isjumping() || self issprinting() || self issprintsliding()) {
      self notify(#"hash_a1f7aa511e90d581", "movement");
    }

    wait 0.1;
  }
}

function on_player_damaged(params) {
  self notify(#"hash_a1f7aa511e90d581", "damage");
}

function function_d955c68ca49f5d83(center_origin) {
  var_d730daa4dbff6a82 = [];
  var_847d2860fb7e917b = spawnscriptable(%"hash_dcb8d15ab3e7f10", center_origin, (0, randomfloatrange(0, 360), 0));
  var_d730daa4dbff6a82[var_d730daa4dbff6a82.size] = var_847d2860fb7e917b;
  var_3bbda77b8db2acdc = 3 - var_d730daa4dbff6a82.size;

  for(i = 0; i < var_3bbda77b8db2acdc; i++) {
    new_origin = center_origin + (utility::array_random([-4, -3, 3, 4]), utility::array_random([-4, -3, 3, 4]), randomfloatrange(1, 8));
    var_847d2860fb7e917b = spawnscriptable(%"hash_dcb8d15ab3e7f10", new_origin, (0, randomfloatrange(0, 360), 0));
    var_d730daa4dbff6a82[var_d730daa4dbff6a82.size] = var_847d2860fb7e917b;
  }

  interact = zm_quest::function_91f9590e98d57ff6(center_origin + (0, 0, 10), &function_e61d19fffad407f5, &function_dd5abd63a4f7e641);
  var_6f6307156e6f3edd = {
    #center_origin: center_origin, #var_3855fdbc4fb87bcc: 0, #interact: interact, #var_d730daa4dbff6a82: var_d730daa4dbff6a82
  };
  interact.var_c0c940b175bdf3ca = var_6f6307156e6f3edd;
  return var_6f6307156e6f3edd;
}

function function_e61d19fffad407f5(player) {
  if(!player.var_976664409e016652 || !player.var_ce3e987a55fb9239) {
    return;
  }

  if(self.var_c0c940b175bdf3ca.var_3855fdbc4fb87bcc) {
    return;
  }

  if(self.var_c0c940b175bdf3ca.is_destroyed) {
    return;
  }

  self.var_c0c940b175bdf3ca function_7b7a0c665750c277(player);

  foreach(var_6f6307156e6f3edd in level.hornet_mq.var_66074221dea6d8aa) {
    if(!var_6f6307156e6f3edd.var_3855fdbc4fb87bcc) {
      player notify(#"hash_a1f7aa511e90d581", "grown");
      return;
    }
  }

  level utility::flag_set("mq_acc_g_all_w_gr");
  player notify(#"hash_a1f7aa511e90d581", "grown");
  wait 0.5;
  player thread function_2a6deff157d1165a(#"hash_f4c911d8673fdd24", undefined, 3);
  level function_b2488a168322aad1();
}

function function_dd5abd63a4f7e641(usable, player) {
  if(level zm_quest::function_b0a5181ebe7bb905() && player.var_ce3e987a55fb9239 && player.var_976664409e016652 && !usable.var_c0c940b175bdf3ca.var_3855fdbc4fb87bcc) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_WATER_PROMPT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_7b7a0c665750c277(var_2d27f5d261022af5 = undefined) {
  self.var_3855fdbc4fb87bcc = 1;

  foreach(model in self.var_d730daa4dbff6a82) {
    delay = randomfloatrange(0.1, 0.3);
    model utility::delaycall(delay, &utility::function_7c10ea82c1e305b8, "anim", "grow");
  }

  if(var_2d27f5d261022af5) {
    nearby_players = getplayersinradius(var_2d27f5d261022af5.origin, 360);
    level thread function_490cc449b7de9830([#"hash_9bb22f77d83f2027", #"hash_9bb23077d83f21da"], nearby_players, 5.5, 1);
  }
}

function function_6a140042490baeb8() {
  self.var_3855fdbc4fb87bcc = 0;
  self.is_destroyed = 1;

  foreach(model in self.var_d730daa4dbff6a82) {
    delay = randomfloatrange(0.1, 0.3);
    model utility::delaycall(delay, &utility::function_7c10ea82c1e305b8, "anim", "destroy");
  }

  wait 0.5;

  foreach(model in self.var_d730daa4dbff6a82) {
    model freescriptable();
  }
}

function function_f2eaffae45a30ee5(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "zm_sat_hornet_mq_acc_g_plant") {
    return;
  }

  if(!instance.root.var_f6115109f5cdd47c) {
    return;
  }

  var_6f88a6bfefadea5e = {
    #eattacker: eattacker, #idamage: idamage
  };
  instance.root notify(#"hash_2b93fe630eac2481", var_6f88a6bfefadea5e);
}

function function_915f4cb9f8b26005() {
  level endon(#"game_ended");
  level endon(#"mq_acc_g_killed");

  while(true) {
    self.root.var_f6115109f5cdd47c = 1;
    level function_ecc91637c2a6fbb1();
    var_9356fe7339093a8d = zm_utility::get_round_number();
    self.health = int(namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", var_9356fe7339093a8d));
    utility::function_7c10ea82c1e305b8("visual", "open");
    level function_33b21997c764990c();

    while(true) {
      self.root waittill(#"hash_2b93fe630eac2481", var_6f88a6bfefadea5e);
      player_attacker = isPlayer(var_6f88a6bfefadea5e.eattacker) ? var_6f88a6bfefadea5e.eattacker : var_6f88a6bfefadea5e.eattacker.owner;

      if(self.root.var_a67b77717f8f77d9.size > 0) {
        continue;
      }

      self.health -= var_6f88a6bfefadea5e.idamage;

      if(self.health <= 0) {
        if(isPlayer(player_attacker)) {
          player_attacker damagefeedback::updatehitmarker("standard", 1, 0, 0, undefined);
        }

        break;
      }

      if(isPlayer(player_attacker)) {
        player_attacker damagefeedback::updatehitmarker("standard", 0, 0, 0, undefined);
      }
    }

    self.root.var_f6115109f5cdd47c = 0;

    if(isPlayer(player_attacker) && !level utility::flag("hornet_mq_first_gardener_plant_shot")) {
      level utility::flag_set("hornet_mq_first_gardener_plant_shot");
      player_attacker thread function_2a6deff157d1165a(undefined, #"bc_flavor_player_positive", 0.5);
    }

    level function_ecc91637c2a6fbb1();
    utility::function_7c10ea82c1e305b8("visual", "closed");
    level function_33b21997c764990c();
    var_66bb3b1bb79c4a52 = randomfloatrange(8, 14);
    wait var_66bb3b1bb79c4a52;
  }
}

function function_33b21997c764990c() {
  if(!isalive(level.hornet_mq.var_66076ff48579b337)) {
    return;
  }

  var_7244160bcf272fdb = 1;

  foreach(plant in level.hornet_mq.var_461b24469a828cd4) {
    if(plant.var_f6115109f5cdd47c) {
      var_7244160bcf272fdb = 0;
      break;
    }
  }

  state = var_7244160bcf272fdb ? "off" : "acc_g_pet";
  level.hornet_mq.var_66076ff48579b337 utility::function_7c10ea82c1e305b8("hornet_mq_fx", state);
}

function function_6b245bb1a20ab024() {
  level endon(#"game_ended");

  foreach(plant in level.hornet_mq.var_461b24469a828cd4) {
    plant.mdl utility::function_7c10ea82c1e305b8("visual", "closed");
    plant.mdl utility::function_7c10ea82c1e305b8("health", "idle");
  }
}

function function_d7440fdd6864899d(params) {
  var_b7b3f9fdfed71344 = 0;

  foreach(plant in level.hornet_mq.var_461b24469a828cd4) {
    if(plant.var_f6115109f5cdd47c) {
      var_b7b3f9fdfed71344 += 1;
    }
  }

  if(var_b7b3f9fdfed71344 > 1 && var_b7b3f9fdfed71344 <= 2) {
    modified_damage = 0;
  } else if(var_b7b3f9fdfed71344 > 0 && var_b7b3f9fdfed71344 <= 1) {
    modified_damage = params.idamage / 2;
  } else {
    return params.idamage;
  }

  return modified_damage;
}

function function_529a6447339d169b() {
  level endon(#"game_ended");
  self endon(#"death");
  var_ea039400c48cfba8 = [];

  while(true) {
    if(var_ea039400c48cfba8.size < level.hornet_mq.var_66074221dea6d8aa.size) {
      var_feba2c203cd4c7f9 = utility::function_879489791c3d805(level.hornet_mq.var_66074221dea6d8aa, var_ea039400c48cfba8);
      function_5f126bdd63cf9633(var_feba2c203cd4c7f9);
      var_ea039400c48cfba8[var_ea039400c48cfba8.size] = var_feba2c203cd4c7f9;
    }

    wait 0.1;
  }
}

function function_5f126bdd63cf9633(var_6f6307156e6f3edd) {
  self notify(#"hash_da74d754da4232c7");
  self endon(#"hash_da74d754da4232c7");
  level endon(#"game_ended");
  self endon(#"death");

  if(isDefined(self.var_27472e4f60f340a6)) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_27472e4f60f340a6);
  }

  var_3725dcbcc1014a96 = var_6f6307156e6f3edd.center_origin;
  var_5f4d19ee2f1cae92 = {
    #origin: var_3725dcbcc1014a96
  };
  self.var_27472e4f60f340a6 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_5f4d19ee2f1cae92, 3, undefined, 0);

  while(true) {
    if(!var_6f6307156e6f3edd.var_3855fdbc4fb87bcc) {
      break;
    }

    if(distance2dsquared(self.origin, var_5f4d19ee2f1cae92.origin) <= 900) {
      wait 0.5;
      var_6f6307156e6f3edd thread function_6a140042490baeb8();
      break;
    }

    wait 0.1;
  }

  if(isDefined(self.var_27472e4f60f340a6)) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_27472e4f60f340a6);
  }

  level notify(#"hash_f95bed1ea4a9a949");
}

function function_faac2ba2b7b50897(spawner) {
  params = {};
  params.var_93fec5f95fe6e89f = 15;
  zombie = function_89266a24d0006d65("sat_spawner_zombie_base_zm_hornet_mq_acc_n", spawner, params);
  zombie function_2ff429eb92e72314();
  zombie.var_a8fa61d92872fc74 = 1;
  zombie callback::add("on_zombie_ai_killed", &function_edfd86b33e11a345, "n");
  zombie zombie_utils::function_dfae6a5bd222c586(&function_58b3056cf6d6eb43);

  if(isDefined(zombie)) {
    zombie zombie_utils::function_a8ce00e0448cb6f0("sprint", "mq_acc_n", 6);
  }

  var_e144771f7a7f556b = getEnt("mq_acc_n_gren_trig", #targetname);
  var_e144771f7a7f556b thread function_3f344c27560aed50();
  zombie thread function_2dda099af3fe23d5();
  level.hornet_mq.var_c482b83260c7db71 = zombie;
}

function private function_673bc738bc57c8ed(var_e87bc051025990f6) {
  if(!level.hornet_mq.var_7261a69b7d3f75cf) {
    return;
  }

  if(var_e87bc051025990f6.grenade.weapon_name != "sat_decoy_grenade_zm") {
    return;
  }

  var_e87bc051025990f6.grenade endon(#"death", #"explode");
  var_e87bc051025990f6.grenade waittill(#"missile_stuck");

  foreach(var_effaca74e5f07d67 in level.hornet_mq.var_7261a69b7d3f75cf) {
    if(var_effaca74e5f07d67 function_d228e4c8ca4098a2(var_e87bc051025990f6.grenade)) {
      var_effaca74e5f07d67 notify(#"hash_cefd657a6b20f6d");
      var_effaca74e5f07d67 thread function_3cc848c23485ddac();
      var_effaca74e5f07d67.var_6bdcd5c2fa9836f1 = 1;
      level thread function_70344b9928288e9f(var_effaca74e5f07d67);
    }
  }

  level function_ecc91637c2a6fbb1();

  foreach(var_effaca74e5f07d67 in level.hornet_mq.var_7261a69b7d3f75cf) {
    if(!var_effaca74e5f07d67.var_6bdcd5c2fa9836f1) {
      return;
    }
  }

  thread function_2a6deff157d1165a(#"hash_45eca7c5bf3098ae", undefined, 0.5);
  level thread function_97c525b5f90bd575();
}

function function_d228e4c8ca4098a2(grenade) {
  if(ispointinvolume(grenade.origin, self)) {
    iprintlnbold("<dev string:xa8>");

    return true;
  }

  return false;
}

function function_3cc848c23485ddac() {
  self notify(#"hash_13c9de1870495471");
  self endon(#"hash_13c9de1870495471");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_cefd657a6b20f6d");
  wait 15;
  self.var_6bdcd5c2fa9836f1 = 0;
  level function_ecc91637c2a6fbb1();
}

function function_70344b9928288e9f(var_effaca74e5f07d67) {
  if(level.hornet_mq.var_c3761f5f79c6ffd8) {
    return;
  }

  level.hornet_mq.var_c3761f5f79c6ffd8 = 1;
  wait 1.5;
  var_fce37ae194a526b0 = var_effaca74e5f07d67.origin;
  playsoundatpos(var_fce37ae194a526b0, "evt_mq_noble_grumble");
  wait 30;
  level.hornet_mq.var_c3761f5f79c6ffd8 = 0;
}

function function_97c525b5f90bd575() {
  level endon(#"game_ended");
  level utility::flag_set("mq_acc_n_summoned");
  var_3495db260d95d87b = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
  var_3495db260d95d87b = utility::function_5362640c80ccf9c5(var_3495db260d95d87b, 0);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_3495db260d95d87b);

  if(level.hornet_mq.var_e9a783da058d0030) {
    return;
  }

  level.hornet_mq.var_e9a783da058d0030 = 1;

  if(level callback::exists(#"grenade_fire", &function_673bc738bc57c8ed)) {
    level callback::remove(#"grenade_fire", &function_673bc738bc57c8ed);
  }

  level function_ecc91637c2a6fbb1();
  level zm_quest::function_9f49b2a045ece8ae(100, 1, #"hash_74ee170c00e5fa63", #"hash_f607c851ff8df93f");
  var_fce37ae194a526b0 = getEnt("n_shutt_2", #targetname);
  playsoundatpos(var_fce37ae194a526b0.origin, "evt_mq_noble_commotion");
  playsoundatpos(var_fce37ae194a526b0.origin, "evt_mq_noble_grumble");
  wait 0.5;

  for(i = 3; i > 0; i--) {
    var_effaca74e5f07d67 = getEnt("n_shutt_" + string(i), #targetname);
    dest = var_effaca74e5f07d67.origin - (0, 80, 0);
    playsoundatpos(var_effaca74e5f07d67.origin, "evt_mq_noble_window_open");
    var_effaca74e5f07d67 moveTo(dest, 0.5, 0.2);
    wait 0.3;
    var_effaca74e5f07d67 utility::delaycall(1, &delete);
  }

  level namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("mq_noble_music", ["zone_broken_turrets_a", "zone_broken_turrets_b", "zone_broken_turrets_c"], #"hash_b81054f9f0662310");
  spawn_struct = utility::getStruct("mq_acc_spawn_loc_n", "targetname");
  level thread function_faac2ba2b7b50897(spawn_struct);
}

function function_2dda099af3fe23d5() {
  level endon(#"game_ended");
  self endon(#"death");
  var_d95b1c73d0080fec = utility::getStructArray("mq_acc_n_run_loc", "targetname");
  var_d95b1c73d0080fec = utility::array_sort_by_script_index(var_d95b1c73d0080fec);
  var_cf2c0bca8d1791f9 = 1;
  projectile_weapon = "sat_frag_hornet_spirit_grenade_zm";
  var_c8096fe101360f22 = utility::getStruct("mq_acc_n_gren_target_def", "targetname");
  var_efdaaa1a8ec49be7 = 0;
  step = 0.1;

  while(true) {
    if(isDefined(self.var_27472e4f60f340a6)) {
      if(distance2dsquared(self.origin, var_d95b1c73d0080fec[var_cf2c0bca8d1791f9].origin) <= 900) {
        zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_27472e4f60f340a6);
        self.var_27472e4f60f340a6 = undefined;
      }

      if(var_efdaaa1a8ec49be7 <= 0) {
        var_2d2567ca6d2d7280 = 0;

        while(level utility::flag("mq_acc_n_gren_zone_occupied")) {
          if(var_2d2567ca6d2d7280 >= 3) {
            var_efdaaa1a8ec49be7 = 5;
            break;
          }

          if(utility::percent_chance(75)) {
            [var_a2a95f1dd066f5f] = function_628bac9faa9d1e86(var_d95b1c73d0080fec, self.origin);
            thread function_9c96bd8ba7d7d124(var_a2a95f1dd066f5f, projectile_weapon, var_c8096fe101360f22);
            var_2d2567ca6d2d7280 += 1;
          } else {
            break;
          }

          wait 1.5;
        }
      }
    }

    if(!isDefined(self.var_27472e4f60f340a6)) {
      var_95589b00cad826c8 = utility::function_879489791c3d805(var_d95b1c73d0080fec, [var_d95b1c73d0080fec[var_cf2c0bca8d1791f9]]);
      var_5f4d19ee2f1cae92 = {
        #index: var_95589b00cad826c8.script_int, #target: var_95589b00cad826c8.target, #origin: var_95589b00cad826c8.origin
      };
      self.var_27472e4f60f340a6 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_5f4d19ee2f1cae92);
      var_cf2c0bca8d1791f9 = self.var_27472e4f60f340a6.source.index;
      self.var_cf2c0bca8d1791f9 = var_cf2c0bca8d1791f9;
    }

    wait step;
    var_efdaaa1a8ec49be7 -= step;
    var_efdaaa1a8ec49be7 = max(0, var_efdaaa1a8ec49be7);
  }
}

function function_58b3056cf6d6eb43(params) {
  if(isPlayer(params.eattacker) && params.objweapon.basename == "sat_frag_hornet_spirit_grenade_zm" && params.einflictor && isPlayer(params.einflictor.owner)) {
    damage = self.maxhealth * 0.34;

    if(level.var_1e1564f4cf6aa674) {
      progress = max(self.health - damage, 0) / self.maxhealth * 100;
      level zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_74ee170c00e5fa63", #"hash_f607c851ff8df93f");
    }

    params.eattacker thread function_2a6deff157d1165a(#"hash_2392eb618be5f142", #"bc_flavor_player_positive", 0.33);
    return damage;
  }

  return 0;
}

function function_9c96bd8ba7d7d124(var_31455fe02bb7f9c5, projectile_weapon, var_c8096fe101360f22) {
  if(!level utility::flag("mq_acc_n_gren_zone_occupied")) {
    return;
  }

  var_3a54eb574cf8bed3 = utility::array_random(utility::getStructArray(var_31455fe02bb7f9c5.target, "targetname"));
  target = var_c8096fe101360f22.origin + (randomfloatrange(-200, 200), randomfloatrange(-200, 200), 0);
  var_8790783a4a0245f1 = target - var_3a54eb574cf8bed3.origin;
  self playSound(#"evt_mq_noble_grumble");
  projectile = namespace_9d8e359c3b1041e5::launchgrenadesharedfunc(projectile_weapon, var_3a54eb574cf8bed3.origin, var_8790783a4a0245f1, undefined, 0);

  if(isDefined(projectile)) {
    projectile setentityowner(self);
    projectile.weapon_name = projectile_weapon;
    projectile.owner = self;
    projectile.team = self.team;
  }
}

function function_3f344c27560aed50() {
  level endon(#"game_ended");
  level endon(#"mq_acc_n_killed");

  while(true) {
    b_occupied = 0;

    foreach(player in level.players) {
      if(player istouching(self)) {
        b_occupied = 1;
        break;
      }
    }

    if(b_occupied && !level utility::flag("mq_acc_n_gren_zone_occupied")) {
      level utility::flag_set("mq_acc_n_gren_zone_occupied");
    } else if(!b_occupied && level utility::flag("mq_acc_n_gren_zone_occupied")) {
      level utility::flag_clear("mq_acc_n_gren_zone_occupied");
    }

    wait 0.1;
  }
}

function function_c1f40464f7f0b260(itembundle, var_13f984a7795b62dc, start_index) {
  level endon(#"game_ended");
  var_2601183c60345156 = utility::getStruct("mq_acc_n_gren_target_def", "targetname");
  var_d95b1c73d0080fec = utility::getStructArray("mq_acc_n_run_loc", "targetname");
  var_d95b1c73d0080fec = utility::array_sort_by_script_index(var_d95b1c73d0080fec);

  if(isDefined(var_d95b1c73d0080fec) && isDefined(start_index) && var_d95b1c73d0080fec.size > 0) {
    var_de36f83051d17edc = utility::getStructArray(var_d95b1c73d0080fec[start_index].target, "targetname");
    var_93c3e7bb3f019adf = utility::array_random(var_de36f83051d17edc);
  } else {
    var_93c3e7bb3f019adf = var_2601183c60345156;
    var_2d738106b08b94f = 1;
  }

  var_adea6b327a768b6 = utility::spawn_model("tag_origin", var_93c3e7bb3f019adf.origin, var_93c3e7bb3f019adf.angles);
  var_16a718c6ab53802 = utility::spawn_model("tag_origin", var_93c3e7bb3f019adf.origin, var_93c3e7bb3f019adf.angles);
  item = level function_31ef760692440b42(itembundle, var_93c3e7bb3f019adf.origin);
  page = level function_14b4d3cea7ed2a5d(var_13f984a7795b62dc, undefined, var_93c3e7bb3f019adf.origin, (0, 0, 0), 1);
  waitframe();
  item utility::scriptable_setparententity(var_adea6b327a768b6);
  page utility::scriptable_setparententity(var_16a718c6ab53802);
  page utility::function_7c10ea82c1e305b8("model", "outlined");
  var_26156990a527ca5 = [var_16a718c6ab53802, var_adea6b327a768b6];
  var_373b002c9b398dcc = ["nte", "ev"];

  if(!var_2d738106b08b94f) {
    for(i = 0; i < var_26156990a527ca5.size; i++) {
      target_loc = utility::getStruct("acc_m_ev_dest_" + var_373b002c9b398dcc[i], "targetname");
      var_c23a8cb334b43f16 = target_loc.origin + (0, 0, 1);
      midpoint = (var_93c3e7bb3f019adf.origin + var_c23a8cb334b43f16) / 2;
      midpoint = (midpoint[0], midpoint[1], var_93c3e7bb3f019adf.origin[2]);
      var_26156990a527ca5[i].angles = target_loc.angles;
      var_26156990a527ca5[i] thread utility::function_8001268940441423(var_93c3e7bb3f019adf.origin, var_c23a8cb334b43f16, midpoint, 1.5);
      wait 0.5;
    }
  }

  var_adea6b327a768b6 waittill(#"hash_e661f1eb81919568");
  level.hornet_mq.var_da95bf2359181d00 = item;
  level.hornet_mq.var_7170dedf1eee0ac2 = page;
  level function_ecc91637c2a6fbb1();
}

function function_ede8bc238620d26() {
  level endon(#"game_ended");
  level endon(#"mq_acc_m_killed");
  var_8b0e5ff951b620e8 = getdvarint(@ "zombie_cheat", 0) ? 5 : 25;
  wait var_8b0e5ff951b620e8;

  while(true) {
    level function_804a7a568e5ea8c6();
    wait randomfloatrange(25, 45);
  }
}

function function_804a7a568e5ea8c6() {
  level endon(#"game_ended");
  level endon(#"hash_d9189d954cd18688");

  if(isalive(level.hornet_mq.var_391fcf42761e5c11)) {
    return;
  }

  var_d72ad319a9df8533 = utility::getStruct("mq_acc_m_return_loc", "targetname");
  near_players = getplayersinradius(var_d72ad319a9df8533.origin, 500);

  foreach(player in near_players) {
    player playsoundtoplayer("evt_mq_merchant_grumble", player);
  }

  wait 15;
}

function function_abb9d7c076fba681(spawner) {
  level endon(#"game_ended");
  level function_ecc91637c2a6fbb1();
  var_3495db260d95d87b = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
  var_3495db260d95d87b = utility::function_5362640c80ccf9c5(var_3495db260d95d87b, 1);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_3495db260d95d87b);
  var_58f7dfca951b2094 = 0;
  earthquake(0.2, 1.2, spawner.origin, 700);
  playrumbleonposition("low_highfreq", spawner.origin);
  level.hornet_mq.var_a6b1c96cab3bf858 = getplayersinradius(spawner.origin, 2000);
  level musicbank_utility::function_5aca66c390aa347d(level.hornet_mq.var_a6b1c96cab3bf858, #"hash_127e25ce8dd129a4");
  level.hornet_mq.var_e46d3e7a2913bad0 = [];
  var_58f4b2110540aa60 = utility::getStructArray("mq_acc_m_fd_loc", "targetname");
  var_58f4b2110540aa60 = arrayrandomize(var_58f4b2110540aa60);
  var_bce1341751114bbc = level.players.size > 1 ? 5 : 7;

  for(i = 0; i < var_bce1341751114bbc; i++) {
    if(i >= var_bce1341751114bbc / 2 && !var_58f7dfca951b2094) {
      var_58f7dfca951b2094 = 1;
      level thread function_3a6b41581f7b2eaf(spawner);
    }

    level thread function_58115db92a24c246(spawner.origin, var_58f4b2110540aa60[i].origin);
  }
}

function function_3a6b41581f7b2eaf(spawner) {
  params = {};
  params.var_93fec5f95fe6e89f = 20;
  zombie = function_89266a24d0006d65("sat_spawner_zombie_base_zm_hornet_mq_acc_m", spawner, params);
  zombie function_2ff429eb92e72314();
  zombie thread function_28551b187f03befc();
  playsoundatpos(zombie.origin, "evt_mq_merchant_commotion");
  playsoundatpos(zombie.origin, "evt_mq_merchant_grumble");
  zombie val::set("hornet_mq_acc_val", "damage", 0);
  zombie.var_190f8e8daa83f8c = 1;
  zombie zone_spawner::function_ce10e453e7f7bb8e(zombie);
  zombie callback::add("on_zombie_ai_killed", &function_edfd86b33e11a345, "m");

  if(isDefined(zombie)) {
    zombie zombie_utils::function_a8ce00e0448cb6f0("sprint", "mq_acc_m", 6);
  }

  zombie val::reset("hornet_mq_acc_val", "damage");
  level notify(#"hash_d9189d954cd18688");
  wait 1.5;
  zombie thread function_ac096443b4d371d6();
  level.hornet_mq.var_391fcf42761e5c11 = zombie;
  level function_ecc91637c2a6fbb1();
  return zombie;
}

function function_28551b187f03befc() {
  self endon(#"death");
  utility::ent_flag_set("acc_m_in_spawn_closet");
  corner_a = (-577.75, -22241.3, 118.75);
  corner_b = (-262.75, -22242.8, 148.75);
  corner_c = (-266, -22028.6, 167.5);
  corner_d = (-576.25, -22028.6, 129);

  while(isalive(self)) {
    var_8f8778769affde5d = utility::function_3fa3de7c5aef7907(self.origin, corner_a, corner_b, corner_c, corner_d);

    if(var_8f8778769affde5d && !utility::ent_flag("acc_m_in_spawn_closet")) {
      utility::ent_flag_set("acc_m_in_spawn_closet");
    } else if(!var_8f8778769affde5d && utility::ent_flag("acc_m_in_spawn_closet")) {
      utility::ent_flag_clear("acc_m_in_spawn_closet");
    }

    waitframe();
  }
}

function function_ac096443b4d371d6() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(utility::ent_flag("acc_m_in_spawn_closet") || ai::function_4dfef669cb588e3f(self)) {
      wait 0.1;
      continue;
    }

    break;
  }

  self.var_5ca5dff8bc31d434 = level.hornet_mq.var_320c7d180e122329;
  var_5f4d19ee2f1cae92 = {
    #origin: self.var_5ca5dff8bc31d434.origin
  };

  if(self.var_5ca5dff8bc31d434.origin) {
    self.var_27472e4f60f340a6 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_5f4d19ee2f1cae92, 3, undefined, 0);
  }

  old_pos = self.origin;

  while(true) {
    level.hornet_mq.var_e46d3e7a2913bad0 = function_5713d46873b29625(level.hornet_mq.var_e46d3e7a2913bad0);

    if(level.hornet_mq.var_e46d3e7a2913bad0.size <= 0) {
      if(self.var_27472e4f60f340a6) {
        zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_27472e4f60f340a6);
      }

      self enabletraversals(1, "zombie", "custom");
      spawn_struct = utility::getStruct("mq_acc_m_return_loc", "targetname");
      var_5f4d19ee2f1cae92 = {
        #origin: spawn_struct.origin
      };
      self.var_27472e4f60f340a6 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_5f4d19ee2f1cae92, 3, undefined, 0);

      while(distance2dsquared(self.origin, var_5f4d19ee2f1cae92.origin) >= 900) {
        wait 0.1;
      }

      break;
    }

    if(self.origin == old_pos) {
      thread function_cb86d33dc9f14a72(old_pos);
    }

    if(!isDefined(self.var_5ca5dff8bc31d434)) {
      zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_27472e4f60f340a6);
      self.var_5ca5dff8bc31d434 = utility::array_random(level.hornet_mq.var_e46d3e7a2913bad0);
      var_5f4d19ee2f1cae92 = {
        #origin: self.var_5ca5dff8bc31d434.origin
      };
      self.var_27472e4f60f340a6 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_5f4d19ee2f1cae92, 3, undefined, 0);
    }

    if(distance2dsquared(self.origin, self.var_5ca5dff8bc31d434.origin) <= 1600) {
      if(self.var_5ca5dff8bc31d434.model == "sat_zm_fruit_peach") {
        mdl = % "sat_zm_fruit_peach";
      } else {
        mdl = % "sat_zm_fruit_kaki";
      }

      self.var_4798b31ff1782bb4 = utility::spawn_model(mdl, self.var_5ca5dff8bc31d434.origin, self.var_5ca5dff8bc31d434.angles);
      self.var_5ca5dff8bc31d434 freescriptable();
      var_43a5cb06ea27f68e = vectorNormalize(self.origin - self.var_4798b31ff1782bb4.origin);
      self.var_43980b0460eea736 = vectortoangles(var_43a5cb06ea27f68e)[1];
      var_2c9cb97dd7884fdb = getdvarfloat(@ "hash_fedf4be59f2995e7", 39);
      var_2c9cb87dd7884da8 = getdvarfloat(@ "hash_fedf4ae59f2993b4", 6.5);
      v_angles = (0, self.var_43980b0460eea736, 0);
      target_pos = self.var_4798b31ff1782bb4.origin + anglesToForward(v_angles) * var_2c9cb97dd7884fdb + anglestoright(v_angles) * var_2c9cb87dd7884da8;
      self setOrigin(target_pos);
      scene_root = spawnStruct();
      scene_root.origin = self.origin;
      scene_root.angles = (0, self.var_43980b0460eea736 + 180, 0);
      scene_root thread scene::play(self, "shot_2", "sat_cin_zm_vig_hornet_mq_food_merchant_eat");
      wait 1.95;
      var_e0169463fea459b3 = "j_wrist_ri";
      var_5540abcef6e4affe = self gettagorigin(var_e0169463fea459b3);
      var_9c0cd40445f1cf14 = self gettagangles(var_e0169463fea459b3);
      offset_x = getdvarfloat(@ "hash_b4e2cf37f4f7d38e", 4);
      offset_y = getdvarfloat(@ "hash_b4e2d037f4f7d5c1", 0);
      offset_z = getdvarfloat(@ "hash_b4e2cd37f4f7cf28", 0.2);
      var_d0dde686d32d1d4f = (offset_x, offset_y, offset_z);
      self.var_4798b31ff1782bb4 moveTo(var_5540abcef6e4affe, 0.1);
      self.var_4798b31ff1782bb4 rotateTo(var_9c0cd40445f1cf14, 0.1);
      self.var_4798b31ff1782bb4 waittill(#"movedone");
      self.var_4798b31ff1782bb4 linkTo(self, var_e0169463fea459b3, var_d0dde686d32d1d4f, (0, 0, 0));
      wait 1.3;
      var_abd0e9e671ff084a = self.maxhealth * 0.35;
      self.health = int(clamp(self.health + var_abd0e9e671ff084a, 0, self.maxhealth));
      utility::function_7c10ea82c1e305b8("hornet_mq_fx", "acc_m_eat");

      if(self.var_4798b31ff1782bb4) {
        self.var_4798b31ff1782bb4 delete();
      }

      continue;
    }

    old_pos = self.origin;
    waitframe();
  }

  if(!level utility::flag("hornet_mq_merchant_failed_first_time")) {
    var_8edbf31a1a56ff6 = utility::getStruct("mq_acc_m_return_loc", "targetname");
    nearby_players = getplayersinradius(var_8edbf31a1a56ff6.origin, 250);
    selected_player = utility::array_random(nearby_players);

    if(isDefined(selected_player)) {
      level utility::flag_set("hornet_mq_merchant_failed_first_time");
      selected_player thread function_2a6deff157d1165a(undefined, #"bc_flavor_player_negative", 0.5);
    }
  }

  utility::function_7c10ea82c1e305b8("fog", "despawn");
  wait 0.6;
  self.nocorpse = 1;
  self kill();
}

function function_cb86d33dc9f14a72(var_88b24477df8bad44) {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.var_318e1354ba2bb13c == var_88b24477df8bad44) {
    return;
  }

  self.var_318e1354ba2bb13c = var_88b24477df8bad44;
  var_98edcad5b8301f0b = 0.75;
  time_elapsed = 0;
  step = var_98edcad5b8301f0b / 10;

  while(self.origin == var_88b24477df8bad44) {
    if(time_elapsed >= var_98edcad5b8301f0b) {
      zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_27472e4f60f340a6);
      wait 1;
      self.var_5ca5dff8bc31d434 = undefined;
      self.var_318e1354ba2bb13c = undefined;
      return;
    }

    wait step;
    time_elapsed += step;
  }

  self.var_318e1354ba2bb13c = undefined;
}

function function_58115db92a24c246(var_93c3e7bb3f019adf, var_1b1a5e8683e0866b) {
  level endon(#"game_ended");
  food = spawnscriptable(%"zm_sat_hornet_mq_acc_m_food", var_93c3e7bb3f019adf, (0, 0, 0));
  linker = utility::spawn_model("tag_origin", var_93c3e7bb3f019adf, (0, 0, 0));
  waitframe();
  food utility::scriptable_setparententity(linker);
  food utility::function_7c10ea82c1e305b8("model", utility::array_random(["p", "a"]));
  midpoint = (var_93c3e7bb3f019adf + var_1b1a5e8683e0866b) / 2;
  offset_z = (0, 0, randomintrange(75, 200));
  var_49fec53d2403a992 = midpoint + offset_z;
  time = randomfloatrange(1, 1.33);
  linker utility::function_8001268940441423(var_93c3e7bb3f019adf, var_1b1a5e8683e0866b, var_49fec53d2403a992, time);

  if(isDefined(food) && isDefined(linker)) {
    food utility::scriptable_clearparententity();
  }

  if(isDefined(linker)) {
    linker delete();
  }

  if(isDefined(food)) {
    level.hornet_mq.var_e46d3e7a2913bad0[level.hornet_mq.var_e46d3e7a2913bad0.size] = food;
    food utility::function_7c10ea82c1e305b8("land_sfx", "on");
    food interaction::function_316e9b54139e4683(&function_2d989bddbb196d1);
    food utility::function_7c10ea82c1e305b8("usable", "enabled");
  }
}

function function_2d989bddbb196d1(usable, player) {
  if(level zm_quest::function_b0a5181ebe7bb905()) {
    if(isDefined(usable.model)) {
      if(usable.model == "sat_zm_fruit_plum") {
        title = &"ZM_SAT_HORNET_POST/MQ_FRUIT_NAME_U";
      } else if(usable.model == "sat_zm_fruit_kaki") {
        title = &"ZM_SAT_HORNET_POST/MQ_FRUIT_NAME_A";
      } else {
        title = &"ZM_SAT_HORNET_POST/MQ_FRUIT_NAME_P";
      }
    } else {
      title = &"ZM_SAT_HORNET_POST/MQ_TAKE_FOOD";
    }

    return {
      #rarity: 2, #icon: "sat_ui_icon_zm_augment_minor_health_increase", #var_26bbd300351fde34: 1, #description: &"ZM_SAT_HORNET_POST/MQ_TAKE_FOOD", #title: title, #string: undefined, #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_389ce5fca9aeb74b(instance, part, state, player, bautouse, usestring) {
  if(instance utility::function_9f2c41c1dcc8c94("model", "p")) {
    var_37215161c5a0e0f6 = 18;
  } else if(instance utility::function_9f2c41c1dcc8c94("model", "a")) {
    var_37215161c5a0e0f6 = 13;
    level utility::flag_clear("mq_acc_m_f_a_pickup_active");
    level function_ecc91637c2a6fbb1();
  } else if(instance utility::function_9f2c41c1dcc8c94("model", "u")) {
    var_37215161c5a0e0f6 = 7;
  } else {
    var_37215161c5a0e0f6 = 7;
  }

  player playsoundtoplayer("evt_mq_player_eat_food", player);
  utility::callsharedfunc(#"health", #"hash_291dc25cfb86af01", player, #"toxic_growth_plant_food", var_37215161c5a0e0f6);

  if(instance utility::function_9f2c41c1dcc8c94("model", "u")) {
    player thread function_2a6deff157d1165a(#"hash_2e85c2fba142b88a", #"bc_flavor_player_positive");
  }

  instance notify(#"mq_acc_m_fd_consumed");
  instance freescriptable();
}

function function_edfd86b33e11a345(params, var_c45a8674bc92296c) {
  origin = self.origin + (0, 0, 16);

  switch (var_c45a8674bc92296c) {
    case #"hash_31103dbc01bd80e6":
      itembundle = % "hash_8e37751e6198196";
      var_13f984a7795b62dc = "zm_hornet_mq_acc" + "_g";
      level notify(#"mq_acc_g_killed");
      level utility::flag_set("mq_acc_g_killed");
      level thread function_6b245bb1a20ab024();
      level namespace_3a4065374e79757b::function_e9fd14ede793ef0d("mq_gardener_music");
      var_5ae3f3c491a78ed8 = 0;

      foreach(var_5aefb2099cdb9cc5 in level.var_52412a9ae42a2461) {
        if(ispointinvolume(origin - (0, 0, 16), var_5aefb2099cdb9cc5)) {
          var_5ae3f3c491a78ed8 = 1;
          break;
        }
      }

      if(var_5ae3f3c491a78ed8) {
        var_43384144f7756681 = utility::getStructArray("acc_g_ev_safe_loc", "targetname");
        loc = function_b21056d585c710d(var_43384144f7756681, origin);
        origin = loc.origin + (0, 0, 16);
      }

      break;
    case #"hash_311043bc01bd8a58":
      if(self.var_4798b31ff1782bb4) {
        self.var_4798b31ff1782bb4 delete();
      }

      level.hornet_mq.var_a6b1c96cab3bf858 = function_5713d46873b29625(level.hornet_mq.var_a6b1c96cab3bf858);
      level musicbank_utility::function_4f253fd35ec68cbc(level.hornet_mq.var_a6b1c96cab3bf858, #"hash_127e25ce8dd129a4");

      if(isDefined(params.eattacker) && params.eattacker.classname == "worldspawn") {
        level utility::flag_clear("mq_acc_m_summoned");
        level utility::flag_clear("mq_acc_m_fr_drop_success");
        level.hornet_mq.var_391fcf42761e5c11 = undefined;
        level function_ecc91637c2a6fbb1();
        return;
      }

      if(utility::ent_flag("acc_m_in_spawn_closet")) {
        var_2f1c4019deb946b6 = utility::getStruct("acc_m_fallback_ev_fall_loc", "targetname");
        origin = var_2f1c4019deb946b6.origin;
      }

      itembundle = % "hash_1c8db823d9932e7";
      var_13f984a7795b62dc = "zm_hornet_mq_acc" + "_m";
      level notify(#"mq_acc_m_killed");
      level utility::flag_set("mq_acc_m_killed");
      break;
    case #"hash_311046bc01bd8f11":
      itembundle = % "hash_306517a56af8abad";
      var_13f984a7795b62dc = "zm_hornet_mq_acc" + "_n";
      level notify(#"mq_acc_n_killed");
      level utility::flag_set("mq_acc_n_killed");
      level thread function_c1f40464f7f0b260(itembundle, var_13f984a7795b62dc, self.var_cf2c0bca8d1791f9);
      level namespace_3a4065374e79757b::function_e9fd14ede793ef0d("mq_noble_music");
      return;
  }

  item = level function_3af0d41e96e34a46(itembundle, origin);
  page = level function_14b4d3cea7ed2a5d(var_13f984a7795b62dc, undefined, origin, (0, 0, 0), 1);

  if(level.var_1e1564f4cf6aa674) {
    if(var_c45a8674bc92296c == "m") {
      level.hornet_mq.var_db3547b19ab47ec = item;
      level.hornet_mq.var_785464c716d43c5e = page;
    } else if(var_c45a8674bc92296c == "g") {
      level.hornet_mq.var_4064357a5936b62a = item;
      level.hornet_mq.var_3ee868880e6db754 = page;
    }
  }

  page utility::function_7c10ea82c1e305b8("model", "outlined");
  level utility::delaycall(1, &function_ecc91637c2a6fbb1);
}

function function_5681c7358cb91632() {
  level utility::flag_wait("scriptables_ready");
  var_c15b2920a773fae2 = utility::getStructArray("mq_puzzle_scrl", "targetname");
  var_281e6e15b7648d14 = [];

  for(i = 0; i < 3; i++) {
    var_281e6e15b7648d14[i] = [];

    for(j = 0; j < 3; j++) {
      foreach(struct in var_c15b2920a773fae2) {
        if(struct.script_note_x == i && struct.script_note_y == j) {
          if(struct.script_noteworthy == "records") {
            struct.sbl = spawnscriptable(%"zm_sat_hornet_mq_puzzle_scroll", struct.origin, struct.angles);
            struct.sbl utility::function_7c10ea82c1e305b8("visual", "scroll");
          } else if(struct.script_noteworthy == "sml") {
            struct.sbl = spawnscriptable(%"zm_sat_hornet_mq_puzzle_scroll", struct.origin, struct.angles, undefined, function_67b78af3c33ac9a8(0.5));
          } else if(struct.script_noteworthy == "med") {
            struct.sbl = spawnscriptable(%"zm_sat_hornet_mq_puzzle_scroll", struct.origin, struct.angles, undefined, function_67b78af3c33ac9a8(0.6));
          } else {
            struct.sbl = spawnscriptable(%"zm_sat_hornet_mq_puzzle_scroll", struct.origin, struct.angles, undefined, function_67b78af3c33ac9a8(0.75));
          }

          struct.mover = utility::spawn_model("tag_origin", struct.origin, struct.angles);
          waitframe();
          struct.sbl utility::scriptable_setparententity(struct.mover);

          if(i == 0) {
            var_48753cef436f54a5 = 0.45;
          } else if(i == 1) {
            var_48753cef436f54a5 = 0.5;
          } else {
            var_48753cef436f54a5 = 0.3;
          }

          if(j == 0) {
            var_2ee5fde42d01ecf7 = (-862.75, -18125.5, 0);
          } else if(j == 1) {
            var_2ee5fde42d01ecf7 = (-868.75, -18126.5, 0);
          } else {
            var_2ee5fde42d01ecf7 = (-874.5, -18127.5, 0);
          }

          struct.var_d4f1d814580af084 = struct.origin + (0, 0, var_48753cef436f54a5);
          struct.var_2ee5fde42d01ecf7 = (var_2ee5fde42d01ecf7[0], var_2ee5fde42d01ecf7[1], struct.origin[2] + var_48753cef436f54a5);

          if(i == 1 && j == 1) {
            var_9634a9beba0e1823 = vectorNormalize(anglestoright(struct.angles)) * 3.7 * -1;
            z_offset = (0, 0, var_48753cef436f54a5);
            struct.var_2ee5fde42d01ecf7 = struct.origin + var_9634a9beba0e1823 + z_offset;
          }

          struct.var_16bb68f3614c1919 = 1;
          struct.sbl.root = struct;
          struct.row = struct.script_note_x;
          struct.column = struct.script_note_y;
          struct.var_2f40ad3537606e57 = utility::getStruct(struct.target, "targetname");
          struct.var_6f5250a0b1fb07d6 = utility::getStruct(struct.target2, "targetname");
          var_281e6e15b7648d14[i][j] = struct;
        }
      }
    }
  }

  level.hornet_mq.var_281e6e15b7648d14 = var_281e6e15b7648d14;
  level.hornet_mq.records = level.hornet_mq.var_281e6e15b7648d14[1][1].sbl;
  level.hornet_mq.var_281e6e15b7648d14[1][1].sbl.var_8d286506276efa4a = 1;
  spawn_loc = utility::getStruct("backup_col_loc", "targetname");
  level.hornet_mq.var_50662f65e2693f7f = spawnscriptable("zm_sat_hornet_mq_scroll_collision_backup", spawn_loc.origin, spawn_loc.angles);
  waitframe();

  for(i = 0; i < 3; i++) {
    for(j = 0; j < 3; j++) {
      if(i == 0) {
        var_48753cef436f54a5 = 0.45;
      } else if(i == 1) {
        var_48753cef436f54a5 = 0.5;
      } else {
        var_48753cef436f54a5 = 0.3;
      }

      level.hornet_mq.var_281e6e15b7648d14[i][j].mover.origin += (0, 0, var_48753cef436f54a5);
    }
  }

  level utility::flag_set("mq_scr_puz_setup");
}

function function_3224898b28533f45(var_a59e75415d847fb7, struct) {
  return rotatepointaroundvector(anglestoup(struct.angles), var_a59e75415d847fb7, struct.angles[0]);
}

function function_d890706f97462680() {
  level endon(#"game_ended");
  level utility::flag_wait("mq_scr_puz_setup");

  if(level.var_1e1564f4cf6aa674) {
    level utility::flag_wait("mq_directed_revealed_screen_acc");
  }

  level function_ecc91637c2a6fbb1();
  var_3c4eba65b3b4baa5 = [[[0, 0, 0], [1, 1, 0], [0, 0, 0]], [[0, 0, 0], [0, 1, 1], [0, 1, 0]], [[1, 0, 0], [0, 0, 1], [0, 0, 0]], [[1, 0, 1], [0, 0, 0], [0, 0, 0]], [[1, 0, 0], [1, 0, 0], [0, 1, 0]], [[1, 0, 1], [1, 1, 0], [0, 0, 0]], [[0, 0, 0], [0, 0, 1], [0, 0, 0]], [[0, 1, 0], [0, 1, 1], [0, 1, 0]], [[0, 0, 0], [0, 1, 0], [0, 0, 0]]];
  config = utility::array_random(var_3c4eba65b3b4baa5);

  for(i = 0; i < 3; i++) {
    for(j = 0; j < 3; j++) {
      level.hornet_mq.var_281e6e15b7648d14[i][j].var_16bb68f3614c1919 = config[i][j] ? 0 : 1;
      level.hornet_mq.var_281e6e15b7648d14[i][j].sbl function_bb833cea6b326f2();
      level.hornet_mq.var_281e6e15b7648d14[i][j].sbl utility::function_7c10ea82c1e305b8("health", "damageable");
    }
  }

  level scriptable::scriptable_adddamagedcallback(&function_5f8cda7768b77c6a);
  level.hornet_mq.var_50662f65e2693f7f utility::function_7c10ea82c1e305b8("health", "damageable");
  level scriptable::scriptable_adddamagedcallback(&function_51536c5eec552f47);
}

function function_51536c5eec552f47(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  waitframe();

  if(level.hornet_mq.var_290b60b89eab43ff) {
    return;
  }

  level.hornet_mq.var_290b60b89eab43ff = 1;

  if(!level utility::flag("hornet_mq_scroll_shot_first_time")) {
    level utility::flag_set("hornet_mq_scroll_shot_first_time");

    for(i = 0; i < 3; i++) {
      for(j = 0; j < 3; j++) {
        if(level.hornet_mq.var_281e6e15b7648d14[i][j].var_16bb68f3614c1919 && level.hornet_mq.var_281e6e15b7648d14[i][j].sbl.var_8d286506276efa4a) {
          level.hornet_mq.var_281e6e15b7648d14[i][j].sbl utility::function_7c10ea82c1e305b8("fx", "in");
          continue;
        }

        level.hornet_mq.var_281e6e15b7648d14[i][j].sbl utility::function_7c10ea82c1e305b8("fx", "out");
      }
    }
  }

  for(i = 0; i < 3; i++) {
    for(j = 0; j < 3; j++) {
      var_f4c2f4e6a70b4433 = level.hornet_mq.var_281e6e15b7648d14[i][j];

      if(vpoint[0] <= var_f4c2f4e6a70b4433.var_2f40ad3537606e57.origin[0] && vpoint[0] >= var_f4c2f4e6a70b4433.var_6f5250a0b1fb07d6.origin[0]) {
        if(vpoint[2] >= var_f4c2f4e6a70b4433.var_2f40ad3537606e57.origin[2] && vpoint[2] <= var_f4c2f4e6a70b4433.var_6f5250a0b1fb07d6.origin[2]) {
          var_309bc15606ff04c4 = var_f4c2f4e6a70b4433;

          debugstar(var_f4c2f4e6a70b4433.var_2f40ad3537606e57.origin, (1, 0, 0), 100);

          debugstar(var_f4c2f4e6a70b4433.var_6f5250a0b1fb07d6.origin, (0, 0, 1), 100);
        }
      }
    }
  }

  if(!var_309bc15606ff04c4) {
    level.hornet_mq.var_290b60b89eab43ff = 0;
    return;
  }

  var_309bc15606ff04c4 thread function_48b84c7a7fe76db7();

  if(isPlayer(eattacker)) {
    eattacker thread function_622561610fb2a062();
  }
}

function function_5f8cda7768b77c6a(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!isDefined(instance) || instance.type != "zm_sat_hornet_mq_puzzle_scroll") {
    return;
  }

  if(level.hornet_mq.var_290b60b89eab43ff) {
    return;
  }

  level.hornet_mq.var_290b60b89eab43ff = 1;

  if(!level utility::flag("hornet_mq_scroll_shot_first_time")) {
    level utility::flag_set("hornet_mq_scroll_shot_first_time");

    for(i = 0; i < 3; i++) {
      for(j = 0; j < 3; j++) {
        if(level.hornet_mq.var_281e6e15b7648d14[i][j].var_16bb68f3614c1919 && level.hornet_mq.var_281e6e15b7648d14[i][j].sbl.var_8d286506276efa4a) {
          level.hornet_mq.var_281e6e15b7648d14[i][j].sbl utility::function_7c10ea82c1e305b8("fx", "in");
          continue;
        }

        level.hornet_mq.var_281e6e15b7648d14[i][j].sbl utility::function_7c10ea82c1e305b8("fx", "out");
      }
    }

    eattacker thread function_2a6deff157d1165a(undefined, #"hash_5212ed7ec42f115a", 0.5);
  }

  instance.root thread function_48b84c7a7fe76db7();

  if(isPlayer(eattacker)) {
    eattacker thread function_622561610fb2a062();
  }
}

function function_48b84c7a7fe76db7() {
  level endon(#"game_ended");
  level endon(#"mq_step_14_complete");

  if(!level.hornet_mq.var_bf6b79b6721ec21e) {
    level thread function_55ad3e7f56d3caa3();
  }

  self.sbl function_bb833cea6b326f2();

  if(self.var_16bb68f3614c1919) {
    sound_alias = "evt_mq_scrolls_in";
  } else {
    sound_alias = "evt_mq_scrolls_out";
  }

  playsoundatpos(self.origin, sound_alias);

  if(isDefined(level.hornet_mq.var_281e6e15b7648d14[self.row][self.column + 1])) {
    level.hornet_mq.var_281e6e15b7648d14[self.row][self.column + 1].sbl function_bb833cea6b326f2();
  }

  if(isDefined(level.hornet_mq.var_281e6e15b7648d14[self.row][self.column - 1])) {
    level.hornet_mq.var_281e6e15b7648d14[self.row][self.column - 1].sbl function_bb833cea6b326f2();
  }

  if(isDefined(level.hornet_mq.var_281e6e15b7648d14[self.row - 1][self.column])) {
    level.hornet_mq.var_281e6e15b7648d14[self.row - 1][self.column].sbl function_bb833cea6b326f2();
  }

  if(isDefined(level.hornet_mq.var_281e6e15b7648d14[self.row + 1][self.column])) {
    level.hornet_mq.var_281e6e15b7648d14[self.row + 1][self.column].sbl function_bb833cea6b326f2();
  }

  wait 0.1;
  var_6aa9916868bf639f = function_be2ce462eaadc539();

  if(var_6aa9916868bf639f) {
    level thread function_9464d5c9aeb62f6e();
    return;
  }

  level.hornet_mq.var_290b60b89eab43ff = 0;
}

function function_bb833cea6b326f2(var_9729ad861ce301de = 1) {
  if(self.root.var_16bb68f3614c1919) {
    self.root.mover moveTo(self.root.var_2ee5fde42d01ecf7, 0.1);

    if(level utility::flag("hornet_mq_scroll_shot_first_time")) {
      utility::function_7c10ea82c1e305b8("fx", "out");
    }
  } else {
    self.root.mover moveTo(self.root.var_d4f1d814580af084, 0.1);

    if(var_9729ad861ce301de) {
      if(level utility::flag("hornet_mq_scroll_shot_first_time") && self.var_8d286506276efa4a) {
        utility::function_7c10ea82c1e305b8("fx", "in");
      }
    }
  }

  self.root.var_16bb68f3614c1919 = !self.root.var_16bb68f3614c1919;
}

function function_be2ce462eaadc539() {
  for(i = 0; i < 3; i++) {
    for(j = 0; j < 3; j++) {
      if(!level.hornet_mq.var_281e6e15b7648d14[i][j].var_16bb68f3614c1919) {
        return false;
      }
    }
  }

  return true;
}

function function_9464d5c9aeb62f6e() {
  level endon(#"game_ended");

  for(k = 0; k < 4; k++) {
    for(i = 0; i < 3; i++) {
      for(j = 0; j < 3; j++) {
        level.hornet_mq.var_281e6e15b7648d14[i][j].sbl function_bb833cea6b326f2(0);
        wait 0.075;
      }
    }
  }

  if(isDefined(level.hornet_mq.records) && isDefined(level.hornet_mq.records.linkedparent)) {
    level.hornet_mq.records utility::scriptable_clearparententity();
  }

  mover = utility::spawn_model("tag_origin", level.hornet_mq.records.origin, level.hornet_mq.records.angles);
  waitframe();
  level.hornet_mq.records utility::scriptable_setparententity(mover);
  level.hornet_mq.records utility::function_7c10ea82c1e305b8("fx", "idle");
  var_ff3f156fcd8fe422 = utility::getStruct("fall_loc_pestl", "targetname");
  mover thread utility::function_8001268940441423(mover.origin, var_ff3f156fcd8fe422.origin, var_ff3f156fcd8fe422.origin + (0, 0, 65), 0.65);
  mover waittill(#"hash_e661f1eb81919568");
  level.hornet_mq.records freescriptable();
  mover delete();
  level.hornet_mq.var_870342c57e88eff7 = {};
  var_d4bfa5414bc57134 = utility::getStruct("fall_loc_records", "targetname");
  var_55f6da0ef976e8f9 = spawnscriptable(%"hash_235c1bedac3721e8", var_d4bfa5414bc57134.origin, var_d4bfa5414bc57134.angles);
  var_55f6da0ef976e8f9 utility::function_7c10ea82c1e305b8("pestle", "hide");
  var_72f9399560925fc8 = utility::getStruct("fall_loc_pestl", "targetname");
  Pestle = utility::spawn_model(%"hash_2bdd0ebab0ece3fc", var_72f9399560925fc8.origin, var_72f9399560925fc8.angles);
  var_f6d9ad95c1b885db = utility::getStruct("pestl_end_loc", "targetname");
  Pestle moveTo(var_f6d9ad95c1b885db.origin, 3.2, 0.2, 1);
  Pestle rotatepitch(-720, 3.2, 0.2, 1);
  wait 2.2;
  Pestle rotateTo(var_f6d9ad95c1b885db.angles, 1, 0, 1);
  Pestle waittill(#"movedone");
  var_55f6da0ef976e8f9 freescriptable();
  var_13f984a7795b62dc = "zm_hornet_mq_dr" + level.hornet_mq.var_6d782833c5091fad.var_f4603954af61874;
  param = level.hornet_mq.var_6d782833c5091fad.var_3caa7b068d2f476b - 21;
  param = string(param);
  level.hornet_mq.var_870342c57e88eff7.var_d4bfa5414bc57134 = level function_14b4d3cea7ed2a5d(var_13f984a7795b62dc, param, var_d4bfa5414bc57134.origin, var_d4bfa5414bc57134.angles, 1);
  level.hornet_mq.var_870342c57e88eff7.var_d4bfa5414bc57134 utility::function_7c10ea82c1e305b8("model", "outlined");
  Pestle delete();
  level.hornet_mq.var_870342c57e88eff7.Pestle = level function_31ef760692440b42(%"hash_657a5c27d4c0c0a3", var_f6d9ad95c1b885db.origin, var_f6d9ad95c1b885db.angles);
  level utility::flag_set("mq_step_14_complete");
}

function function_622561610fb2a062() {
  self notify(#"hash_7767bf2b36ca2405");
  self endon(#"hash_7767bf2b36ca2405");
  self endon(#"hash_e34f6885ee95392c");

  if(!val::get("ignore_afk")) {
    val::set("hornet_mq_scrolls", "ignore_afk", 1);
  }

  wait 30;
  val::reset("hornet_mq_scrolls");
}

function function_55ad3e7f56d3caa3() {
  self notify(#"hash_c36760194f43d4ff");
  self endon(#"hash_c36760194f43d4ff");
  scroll_zone = getEnt("scroll_zone", #targetname);
  level.hornet_mq.var_bf6b79b6721ec21e = 1;
  spawn_loc = utility::getStruct("scroll_hint_loc", "targetname");
  var_57af14f514a18cb7 = spawnscriptable(%"hash_646825aa6b00139", spawn_loc.origin, spawn_loc.angles);

  if(!isDefined(level.hornet_mq.var_ec83776fc7442c8f)) {
    level.hornet_mq.var_ec83776fc7442c8f = utility::spawn_model("offhand_sat_wm_zm_beckoning_cat", spawn_loc.origin, spawn_loc.angles);
    var_57af14f514a18cb7 utility::function_7c10ea82c1e305b8("fx", "appear");
  }

  level.hornet_mq.var_ec83776fc7442c8f scriptmodelplayanim("sat_zm_beckoning_cat_wave_01");

  foreach(player in level.players) {
    player utility::ent_flag_clear("scroll_puzzle_early_reset_notarget");
    var_6f88a6bfefadea5e = {
      #player: player
    };
    level callback::add(#"on_ai_damaged", &function_265ed95a01523b41, var_6f88a6bfefadea5e);
  }

  time_elapsed = 0;
  step = 0.3;

  while(time_elapsed <= 120) {
    if(level utility::flag("mq_step_14_complete")) {
      wait 5;
      break;
    }

    var_275fa648b5778b99 = 1;

    foreach(player in level.players) {
      if(player istouching(scroll_zone)) {
        if(!player.var_ce990cc2ad04a67d && !player utility::ent_flag("scroll_puzzle_early_reset_notarget")) {
          player.var_ce990cc2ad04a67d = 1;
          player function_81e028aa2967b984(1);
        }
      } else if(player.var_ce990cc2ad04a67d || player utility::ent_flag("scroll_puzzle_early_reset_notarget")) {
        player.var_ce990cc2ad04a67d = 0;
        player function_81e028aa2967b984(0);
      }

      if(!player utility::ent_flag("scroll_puzzle_early_reset_notarget")) {
        var_275fa648b5778b99 = 0;
      }
    }

    if(var_275fa648b5778b99) {
      break;
    }

    wait step;
    time_elapsed += step;
  }

  foreach(player in level.players) {
    player function_81e028aa2967b984(0);
    player.var_ce990cc2ad04a67d = 0;
  }

  level.hornet_mq.var_ec83776fc7442c8f scriptmodelclearanim();

  if(var_57af14f514a18cb7) {
    var_57af14f514a18cb7 freescriptable();
  }

  level waittill(#"on_round_start");
  level.hornet_mq.var_bf6b79b6721ec21e = 0;
}

function function_81e028aa2967b984(state) {
  if(state) {
    val::set("hornet_mq_scrolls", "ignoreme", 1);
    return;
  }

  val::reset_all("hornet_mq_scrolls");
  var_6f88a6bfefadea5e = {
    #player: self
  };

  if(level callback::exists(#"on_ai_damaged", &function_265ed95a01523b41, var_6f88a6bfefadea5e)) {
    level callback::remove(#"on_ai_damaged", &function_265ed95a01523b41, var_6f88a6bfefadea5e);
  }
}

function function_265ed95a01523b41(params, var_6f88a6bfefadea5e) {
  if(!isDefined(var_6f88a6bfefadea5e.player)) {
    level callback::remove(#"on_ai_damaged", &function_265ed95a01523b41, var_6f88a6bfefadea5e);
  }

  if(params.eattacker == var_6f88a6bfefadea5e.player) {
    var_6f88a6bfefadea5e.player utility::ent_flag_set("scroll_puzzle_early_reset_notarget");
    level callback::remove(#"on_ai_damaged", &function_265ed95a01523b41, var_6f88a6bfefadea5e);
  }
}

function function_3a17f3a04d485be3() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  var_c546cdaaa8093c3a = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
  var_7ced37341c55f339 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_64236e264a7d47fb") ?? 0;
  var_d4bfa5414bc57134 = utility::getStruct("fall_loc_records", "targetname");

  if(!utility::function_e98a690ce7443031(var_c546cdaaa8093c3a, 3)) {
    var_72f9399560925fc8 = utility::getStruct("pestl_end_loc", "targetname");
    Pestle = level function_31ef760692440b42(%"hash_657a5c27d4c0c0a3", var_72f9399560925fc8.origin, var_72f9399560925fc8.angles);
  }

  level.hornet_mq.var_870342c57e88eff7 = {};
  level.hornet_mq.var_870342c57e88eff7.Pestle = Pestle;

  if(!utility::function_e98a690ce7443031(var_7ced37341c55f339, 0)) {
    var_13f984a7795b62dc = "zm_hornet_mq_dr" + level.hornet_mq.var_6d782833c5091fad.var_f4603954af61874;
    param = level.hornet_mq.var_6d782833c5091fad.var_3caa7b068d2f476b - 21;
    param = string(param);
    level.hornet_mq.var_870342c57e88eff7.var_d4bfa5414bc57134 = level function_14b4d3cea7ed2a5d(var_13f984a7795b62dc, param, var_d4bfa5414bc57134.origin, var_d4bfa5414bc57134.angles, 1);
  }
}

function function_297a84f230774531() {
  var_42fd1145e0afb28c = utility::getStruct("ppl_txchr_0", "targetname");
  level.hornet_mq.Pestle = utility::spawn_model(%"hash_2bdd0ebab0ece3fc", var_42fd1145e0afb28c.origin, var_42fd1145e0afb28c.angles);
  var_72b1e09e96a28cbb = utility::spawn_model("tag_origin", level.hornet_mq.var_14f3d8f8c3fabb8b.origin, level.hornet_mq.var_14f3d8f8c3fabb8b.angles);
  var_5b2e6ca610438ea9 = var_72b1e09e96a28cbb.origin - level.hornet_mq.Pestle.origin;
  level.hornet_mq.Pestle linkTo(var_72b1e09e96a28cbb, "tag_origin", var_5b2e6ca610438ea9, (0, 270, -55));
  level.hornet_mq.Pestle.var_72b1e09e96a28cbb = var_72b1e09e96a28cbb;
}

function function_190b4200fef18909(player) {
  level function_297a84f230774531();
  level.hornet_mq.Pestle function_87893dd47b0afe41();
  level utility::flag_set("mq_step_16_complete");
  player thread function_2a6deff157d1165a(#"hash_ca212b7a7d9fedcf", #"bc_flavor_player_positive", 0.25);
  self delete();
}

function function_f81dfc52ae4ad547(usable, player) {
  if(level.var_1e1564f4cf6aa674) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_PESTLE_PROMPT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_87893dd47b0afe41() {
  self notify(#"hash_b6cfb44e1093b1a0");
  self endon(#"hash_b6cfb44e1093b1a0");
  level endon(#"game_ended");
  self endon(#"death");

  if(isDefined(self) && isDefined(self.var_72b1e09e96a28cbb)) {
    self.var_72b1e09e96a28cbb rotateYaw(360, 1.2, 0.1, 0.5);
  }
}

function function_19e341ff8108fe97() {
  level endon(#"game_ended");
  level function_ecc91637c2a6fbb1();

  if(!isDefined(level.hornet_mq.var_ab2f7bb5c6de92ca)) {
    level.hornet_mq.var_ab2f7bb5c6de92ca = {};
  }

  level.hornet_mq.var_ab2f7bb5c6de92ca.trig = getEnt("tcharge_trig", #targetname);
  level callback::add("on_zombie_ai_damaged", &function_73b2aa6f186eda);
  level callback::add("on_turned", &function_cf5db315f92f725c);
  var_48048dbca64447a7 = level.hornet_mq.var_14f3d8f8c3fabb8b;
  level function_6e29e1bbb80eff60(1, ["zone_second_bailey_c"]);

  if(!level.hornet_mq.mortar) {
    level.hornet_mq.mortar = getEnt("sat_zm_mortar_1", #targetname);
  }

  level.hornet_mq.mortar utility::function_7c10ea82c1e305b8("border_fx", "on");
  level namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("mq_toxic_charge_music", ["zone_second_bailey_a", "zone_second_bailey_b", "zone_second_bailey_c"], #"hash_508ed6d0c38aab7");
  var_9f4d8a2b8ad220b3 = 0;
  var_f5bc14c834e7a9ad = level.players.size > 1 ? 60 : 40;

  while(true) {
    level waittill(#"hash_70ac38c0185ecfbc", var_6c540802773de637);
    var_adee19b9319d8b9f = var_6c540802773de637.var_3510eba0a7ae5dbd ? 5 : 1;
    var_9f4d8a2b8ad220b3 += var_adee19b9319d8b9f;
    level thread function_ce96252df904d0b4(var_6c540802773de637.loc + (0, 0, 40), var_48048dbca64447a7.origin, var_9f4d8a2b8ad220b3, var_f5bc14c834e7a9ad, var_6c540802773de637.var_3510eba0a7ae5dbd);

    if(var_9f4d8a2b8ad220b3 > var_f5bc14c834e7a9ad) {
      break;
    }
  }

  level function_6e29e1bbb80eff60(0, ["zone_second_bailey_c"]);
  level.hornet_mq.mortar utility::function_7c10ea82c1e305b8("border_fx", "off");
  level namespace_3a4065374e79757b::function_e9fd14ede793ef0d("mq_toxic_charge_music");
  level utility::flag_set("mq_step_17_complete");
  selected_player = utility::function_c8d94894e1fd8fc8(level.hornet_mq.var_14f3d8f8c3fabb8b.origin, level.players);
  selected_player thread function_2a6deff157d1165a(#"hash_63693e75e39ebca9", #"bc_flavor_player_positive", 0.5);
}

function function_73b2aa6f186eda(params) {
  if(!self istouching(level.hornet_mq.var_ab2f7bb5c6de92ca.trig)) {
    return;
  }

  if(params.var_5e5a2456deacd236 != "toxic") {
    return;
  }

  if(self.health - params.idamage > 0) {
    return;
  }

  self.var_a13bed1ac47e1b2c = 1;
  var_4346ca48d4b756d8 = params.idamage / self.maxhealth;
  var_4346ca48d4b756d8 *= 100;
  var_6c540802773de637 = {};
  var_6c540802773de637.damage = var_4346ca48d4b756d8;
  var_6c540802773de637.loc = self.origin;
  var_6c540802773de637.source = self;
  level notify(#"hash_70ac38c0185ecfbc", var_6c540802773de637);
}

function function_cf5db315f92f725c(var_75e7c1be4fd022be) {
  if(!self istouching(level.hornet_mq.var_ab2f7bb5c6de92ca.trig)) {
    return;
  }

  level thread function_14d896895726d1da(self);
}

function function_14d896895726d1da(zombie) {
  level endon(#"game_ended");
  wait 1;

  if(!isalive(zombie)) {
    return;
  }

  if(zombie.var_8784eb75b9be9390) {
    return;
  }

  var_a01a53d8105fe4a7 = level.hornet_mq.var_14f3d8f8c3fabb8b;
  var_dc0f3c5d3599f876 = {};
  var_dc0f3c5d3599f876.origin = var_a01a53d8105fe4a7.origin;

  if(isDefined(zombie.var_1d4e843913d68110)) {
    zombie_attractor_manager::remove_attractor(zombie.var_1d4e843913d68110);
  }

  zombie.attractor = zombie zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_dc0f3c5d3599f876, 3, undefined, 0, undefined, undefined, undefined, "axis");

  while(isalive(zombie) && distance2dsquared(zombie.origin, var_a01a53d8105fe4a7.origin) > 2500) {
    wait 0.1;
  }

  zombie.attractor = undefined;

  if(isalive(zombie)) {
    var_6c540802773de637 = {};
    var_6c540802773de637.loc = zombie.origin;
    var_6c540802773de637.damage = 500;
    var_6c540802773de637.source = zombie;
    var_6c540802773de637.var_3510eba0a7ae5dbd = 1;
    level notify(#"hash_70ac38c0185ecfbc", var_6c540802773de637);
    zombie kill();
  }
}

function function_ce96252df904d0b4(starting_pos, goal_pos, var_9f4d8a2b8ad220b3, var_f5bc14c834e7a9ad, var_6f52bdd3cc5f64d4 = 0) {
  if(!var_6f52bdd3cc5f64d4) {
    level function_8f370c37e2e751f2(starting_pos, goal_pos - (0, 0, 3.5), 1, 0.75, "green");
  }

  if(level.hornet_mq.mortar) {
    level.hornet_mq.mortar utility::function_7c10ea82c1e305b8("impact_fx", "on");
  }

  if(level.hornet_mq.Pestle) {
    level.hornet_mq.Pestle thread function_87893dd47b0afe41();
  }

  if(!level utility::flag("hornet_mq_first_toxic_charge_complete")) {
    if(level.hornet_mq.mortar) {
      nearby_players = getplayersinradius(level.hornet_mq.mortar.origin, 270);
      selected_player = utility::array_random(nearby_players);

      if(isDefined(selected_player)) {
        level utility::flag_set("hornet_mq_first_toxic_charge_complete");
        selected_player thread function_2a6deff157d1165a(undefined, #"bc_flavor_player_positive", 0.5);
      }
    }
  }

  progress = clamp(var_9f4d8a2b8ad220b3 / var_f5bc14c834e7a9ad, 0, 1) * 100;
  level zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_74ee170c00e5fa63", #"hash_d557a3f6944aa9e5");
}

function function_cef208d60878faf() {
  level endon(#"game_ended");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  var_d60e3da2f84fb39c = utility::getStruct("ppl_txchr_0", "targetname");
  level.hornet_mq.var_14f3d8f8c3fabb8b = utility::getStruct(var_d60e3da2f84fb39c.target, "targetname");
}

function function_eaecbd445c6db062() {
  level endon(#"game_ended");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("mq_mss_init_complete");
  var_7ced37341c55f339 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_64236e264a7d47fb");

  if(isDefined(var_7ced37341c55f339) && utility::function_e98a690ce7443031(var_7ced37341c55f339, 12)) {
    return;
  }

  spawn_loc = utility::getStruct("spawn_loc_pc", "targetname");
  variant = level.hornet_mq.var_6d782833c5091fad.var_80e2d83e1c46eea0;
  variant = string(variant);
  level.hornet_mq.var_b13513a678ed761 = level function_14b4d3cea7ed2a5d("zm_hornet_mq_pc", variant, spawn_loc.origin, spawn_loc.angles, 1);

  if(level.var_1e1564f4cf6aa674) {
    level.hornet_mq.var_b13513a678ed761 utility::function_7c10ea82c1e305b8("model", "outlined");
  }
}

function function_ef0036fdd770b14d() {
  level endon(#"game_ended");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("mq_mss_init_complete");
  var_7ced37341c55f339 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_64236e264a7d47fb") ?? 0;
  var_cf445190aa96d78d = [0, 12, 17, 19, 21];
  var_87b2d1dc0cfdaa71 = [[1, 2, 3], [13, 14, 15], undefined, undefined, undefined];

  for(i = 0; i < var_cf445190aa96d78d.size; i++) {
    var_dcc391fe6316139d = var_cf445190aa96d78d[i];
    var_870e4c540e3c5fec = var_87b2d1dc0cfdaa71[i];

    if(isDefined(var_7ced37341c55f339) && utility::function_e98a690ce7443031(var_7ced37341c55f339, var_dcc391fe6316139d)) {
      switch (var_dcc391fe6316139d) {
        case 0:
          var_13f984a7795b62dc = "zm_hornet_mq_dr" + level.hornet_mq.var_6d782833c5091fad.var_f4603954af61874;
          param = level.hornet_mq.var_6d782833c5091fad.var_3caa7b068d2f476b - 21;
          param = string(param);
          break;
        case 12:
          var_13f984a7795b62dc = "zm_hornet_mq_pc";
          param = level.hornet_mq.var_6d782833c5091fad.var_80e2d83e1c46eea0;
          param = string(param);
          break;
        case 17:
          var_13f984a7795b62dc = "zm_hornet_mq_acc" + "_g";
          param = undefined;
          level utility::flag_set("solve_mq_read_note_zm_hornet_mq_acc_g");
          break;
        case 21:
          var_13f984a7795b62dc = "zm_hornet_mq_acc" + "_m";
          level utility::flag_set("solve_mq_read_note_zm_hornet_mq_acc_m");
          param = undefined;
          break;
        case 19:
          var_13f984a7795b62dc = "zm_hornet_mq_acc" + "_n";
          level utility::flag_set("solve_mq_read_note_zm_hornet_mq_acc_n");
          param = undefined;
          break;
      }

      dest = function_5f89cd24480ebd1b(var_13f984a7795b62dc);
      note = level function_14b4d3cea7ed2a5d(var_13f984a7795b62dc, param, dest.origin, dest.angles, 0);
    }
  }

  var_3495db260d95d87b = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a") ?? 0;
  var_aa74d7e566bd6e49 = [2, 0, 1];
  var_e71dde5f6633f958 = [17, 19, 21];
  var_3d655b5f8f538a79 = ["zm_hornet_mq_acc" + "_g", "zm_hornet_mq_acc" + "_n", "zm_hornet_mq_acc" + "_m"];
  var_565f0c44a8324a4c = [3, 4, 5];

  for(i = 0; i < var_aa74d7e566bd6e49.size; i++) {
    if(utility::function_e98a690ce7443031(var_3495db260d95d87b, var_aa74d7e566bd6e49[i]) && utility::function_e98a690ce7443031(var_bf79654b8635e648, var_565f0c44a8324a4c[i]) && !utility::function_e98a690ce7443031(var_7ced37341c55f339, var_e71dde5f6633f958[i])) {
      if(i == 0) {
        var_5d66568410b7f01c = utility::getStructArray("acc_s_l_g", "targetname");
        spawn_loc = utility::array_random(var_5d66568410b7f01c);
      } else if(i == 1) {
        spawn_loc = utility::getStruct("acc_m_ev_dest_nte", "targetname");
      } else if(i == 2) {
        spawn_loc = utility::getStruct("acc_m_fallback_ev_fall_loc", "targetname");
      }

      var_13f984a7795b62dc = var_3d655b5f8f538a79[i];
      page = level function_14b4d3cea7ed2a5d(var_13f984a7795b62dc, undefined, spawn_loc.origin, spawn_loc.angles, 1);
      page utility::function_7c10ea82c1e305b8("model", "outlined");
    }
  }
}

function function_81d22f5d5db2f48() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  var_bf79654b8635e648 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a") ?? 0;

  if(!utility::function_e98a690ce7443031(var_bf79654b8635e648, 7)) {
    var_4963eb748ea4cd51 = utility::getStruct("mq_f_poi_spawn_loc", "targetname");
    level function_31ef760692440b42(%"hash_ef3510304fae44a", var_4963eb748ea4cd51.origin, var_4963eb748ea4cd51.angles);
  } else {
    level utility::flag_set("mq_player_got_f_poi");
    level function_9947038abd0d1056(#"hash_dc906d18febce179");
  }

  door = getEnt("kitchen_shelf_01_pantry_door", #targetname);
  door moveTo(door.origin + (-8, 1.46, 0), 0.45, 0.2, 0.2);
  level function_ecc91637c2a6fbb1();
}

function function_336649340b59f84e() {
  level endon(#"game_ended");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a");

  if(isDefined(var_bf79654b8635e648) && utility::function_e98a690ce7443031(var_bf79654b8635e648, 8)) {
    level utility::flag_set("mq_player_got_p_poi");
    level function_9947038abd0d1056(#"hash_97c4dd0e3fe0fad8");
  }
}

function function_ace528f06f6036e8(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "zm_sat_hornet_mq_acc_m_food") {
    return;
  }

  if(instance utility::function_9f2c41c1dcc8c94("model", "a")) {
    level utility::flag_clear("mq_acc_m_f_a_pickup_active");
    level utility::flag_clear("mq_acc_m_fr_drop_success");
    level function_ecc91637c2a6fbb1();
  }

  instance notify(#"mq_acc_m_f_destroyed");
  waitframe();

  if(instance) {
    instance utility::scriptable_clearparententity();
    instance freescriptable();
  }
}

function function_c1ff532f5da769fe() {
  level utility::flag_wait("scriptables_ready");
  var_a8edff07174136af = utility::function_30dbabe3200518b("fruit_basket_plum", #targetname);
  var_a8edff07174136af utility::function_7c10ea82c1e305b8("model", "model_u");
  var_a8edff07174136af = utility::function_30dbabe3200518b("fruit_basket_persimmon", #targetname);
  var_a8edff07174136af utility::function_7c10ea82c1e305b8("model", "model_a");
  var_a8edff07174136af = utility::function_30dbabe3200518b("fruit_basket_peach", #targetname);
  var_a8edff07174136af utility::function_7c10ea82c1e305b8("model", "model_p");
}

function function_1d34aa3d950d5995(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "zm_sat_hornet_mq_produce_bag" || smeansofdeath != "MOD_MELEE") {
    return;
  }

  if(instance.var_daaae86080cbbe57) {
    return;
  }

  instance.var_daaae86080cbbe57 = 1;
  instance thread function_c6fc6a2587dd23ad();

  if(isDefined(eattacker) && !level utility::flag("hornet_mq_first_fruit_released")) {
    level utility::flag_set("hornet_mq_first_fruit_released");
    eattacker thread function_2a6deff157d1165a(undefined, #"hash_5212ed7ec42f115a", 0.5);
  }

  instance utility::function_7c10ea82c1e305b8("anim", "meleed");
  var_175e0109a63f0a9b = vectorNormalize(vdir);
  startloc = vpoint + var_175e0109a63f0a9b * 10;
  startloc += (0, 0, 2);
  var_c4bcbef96b5a9322 = spawnscriptable(%"zm_sat_hornet_mq_acc_m_food", startloc, (randomfloatrange(-360, 360), randomfloatrange(-360, 360), randomfloatrange(-360, 360)));
  linker = utility::spawn_model("tag_origin", startloc, (0, 0, 0));
  waitframe();
  var_c4bcbef96b5a9322 utility::scriptable_setparententity(linker);
  var_c4bcbef96b5a9322 utility::function_7c10ea82c1e305b8("model", instance.script_noteworthy);
  endstruct = utility::getStruct(instance.targetname + "_land_loc", "targetname");
  var_c8e8df28b4949c43 = endstruct.origin;
  var_c8e8df28b4949c43 += (0, 0, 2);
  midpoint = (startloc + var_c8e8df28b4949c43) / 2;
  midpoint += (0, 0, 75);
  linker thread function_cad0bf3e8e891213();
  linker thread utility::function_8001268940441423(startloc, var_c8e8df28b4949c43, midpoint, 0.6, 0, 0, 0.995);
  linker waittill(#"hash_e661f1eb81919568");
  var_9524d5ea4c732e1b = utility::getStruct(instance.target, "targetname");
  var_2e72e7bd4bd7e398 = var_9524d5ea4c732e1b.origin + (randomfloatrange(var_9524d5ea4c732e1b.radius * -1 / 2, var_9524d5ea4c732e1b.radius / 2), randomfloatrange(var_9524d5ea4c732e1b.radius * -1 / 2, var_9524d5ea4c732e1b.radius / 2), 0);
  var_2e72e7bd4bd7e398 += (0, 0, 2);
  midpoint = (linker.origin + var_2e72e7bd4bd7e398) / 2;
  midpoint += (0, 0, 20);
  linker thread utility::function_8001268940441423(linker.origin, var_2e72e7bd4bd7e398, midpoint, 0.45);
  linker waittill(#"hash_e661f1eb81919568");

  if(isDefined(var_c4bcbef96b5a9322)) {
    var_c4bcbef96b5a9322 utility::scriptable_clearparententity();
    var_c4bcbef96b5a9322 interaction::function_316e9b54139e4683(&function_2d989bddbb196d1);
    var_c4bcbef96b5a9322 utility::function_7c10ea82c1e305b8("usable", "enabled");
    var_c4bcbef96b5a9322 thread function_c9880eed1e20cb60();
    var_c4bcbef96b5a9322.angles = (0, 0, 0);
  }

  if(instance.script_noteworthy == "a") {
    sound_alias = "evt_mq_persimmon_ground_impact";
  } else {
    sound_alias = "evt_mq_fruit_ground_impact";
  }

  playsoundatpos(var_c8e8df28b4949c43, sound_alias);

  if(instance.script_noteworthy == "u" && !level utility::flag("mq_player_got_p_poi")) {
    var_c4bcbef96b5a9322 thread function_c6e4a3747f005070();
  }

  if(instance.script_noteworthy == "a" && !level utility::flag("mq_acc_m_f_a_pickup_active") && !level utility::flag("mq_acc_m_killed")) {
    level.hornet_mq.var_de8b6fbc713ebcf3 = var_c4bcbef96b5a9322;
    var_c4bcbef96b5a9322 thread function_d213fb61409ae9c6();
  }

  linker delete();
}

function function_c6fc6a2587dd23ad() {
  self notify(#"hash_879620cb64fe35c5");
  self endon(#"hash_879620cb64fe35c5");
  level endon(#"game_ended");
  level utility::flag_set("mq_basket_empty_" + self.script_noteworthy);
  level waittill(#"on_round_start");
  level utility::flag_clear("mq_basket_empty_" + self.script_noteworthy);
  self.var_daaae86080cbbe57 = 0;
  level function_ecc91637c2a6fbb1();
}

function function_cad0bf3e8e891213() {
  level endon(#"game_ended");
  self endon(#"stop_curve");
  self endon(#"hash_e661f1eb81919568");
  var_eb5bcc49bc628b77 = (randomfloatrange(-360, 360), randomfloatrange(-360, 360), randomfloatrange(-360, 360));

  while(isDefined(self)) {
    self rotateby(var_eb5bcc49bc628b77, 0.25);
    self waittill(#"rotatedone");
  }
}

function function_c9880eed1e20cb60() {
  self endon(#"mq_acc_m_fd_consumed");

  if(utility::function_9f2c41c1dcc8c94("model", "a")) {
    var_3c3715f5d5ea6f3b = 1;
    level endon(#"mq_acc_m_f_a_pickup_active");
  }

  time_waited = 0;
  step = 0.5;

  while(true) {
    if(!self) {
      if(var_3c3715f5d5ea6f3b) {
        level utility::flag_clear("mq_acc_m_f_a_pickup_active");

        if(self == level.hornet_mq.var_320c7d180e122329) {
          level.hornet_mq.var_320c7d180e122329 = undefined;
        }

        level function_ecc91637c2a6fbb1();
        return;
      }
    }

    lifetime = var_3c3715f5d5ea6f3b ? 120 : 60;

    if(time_waited >= lifetime) {
      break;
    }

    wait step;
    time_waited += step;
  }

  self notify(#"mq_acc_m_f_destroyed");

  if(var_3c3715f5d5ea6f3b) {
    level utility::flag_clear("mq_acc_m_fr_drop_success");
  }

  level function_ecc91637c2a6fbb1();

  if(self) {
    self freescriptable();
  }
}

function function_d213fb61409ae9c6() {
  self endon(#"mq_acc_m_fd_consumed");
  self endon(#"mq_acc_m_f_destroyed");
  level endon(#"mq_acc_m_killed");

  if(!(isDefined(self) && isDefined(self.origin))) {
    return;
  }

  level utility::flag_set("mq_acc_m_f_a_pickup_active");
  level function_ecc91637c2a6fbb1();
  var_1c1644642b586a29 = self.origin;
  var_c2d00d7646d9b0cd = 0;
  step = 0.5;

  while(true) {
    near_players = getplayersinradius(var_1c1644642b586a29, 1680);

    if(near_players.size > 0) {
      var_c2d00d7646d9b0cd = 0;
      wait step;
      continue;
    }

    if(var_c2d00d7646d9b0cd >= 60) {
      break;
    }

    var_c2d00d7646d9b0cd += step;
    wait step;
  }

  var_51bc0779ee40d7a7 = utility::getStruct("sat_cin_zm_living_world_solo_eating_zmb_01", "script_noteworthy");
  var_51bc0779ee40d7a7 namespace_2304945b2f8bccb::function_1c202629fc51a01b();
  zombie = var_51bc0779ee40d7a7.scene_ents["actors"][0];

  if(zombie) {
    zombie thread function_722fa62e943f9d10(self);
  }
}

function function_722fa62e943f9d10(var_c4bcbef96b5a9322) {
  iprintlnbold("<dev string:xbe>");

  self endon(#"death");
  val::set("mq_acc_m_fruit_zom", "ignore_cleanup", 1);
  val::set("mq_acc_m_fruit_zom", "ignoreme", 1);

  if(!threatbiasgroupexists("mq_fruit_zombie")) {
    createthreatbiasgroup("mq_fruit_zombie");
    setthreatbiasignoreall("mq_fruit_zombie");
  }

  self setthreatbiasgroup("mq_fruit_zombie");
  level.hornet_mq.var_922126972819507f = self;
  self.var_3807d4363cfee498 = 1;
  level function_ecc91637c2a6fbb1();

  if(isDefined(var_c4bcbef96b5a9322)) {
    var_c4bcbef96b5a9322 freescriptable();
  }

  var_e0169463fea459b3 = "j_jaw";
  var_2f56d7b314ebf9fd = self gettagorigin(var_e0169463fea459b3);
  var_5b2a0e7ef0c11715 = self gettagangles(var_e0169463fea459b3);
  offset_x = getdvarfloat(@ "hash_47cd74911d8499fd", 0);
  offset_y = getdvarfloat(@ "hash_47cd73911d8497ca", -4.5);
  offset_z = getdvarfloat(@ "hash_47cd72911d849597", -2.85);
  var_fbf688e82cb3a085 = getdvarfloat(@ "hash_3350e8f6236fd5fa", 35);
  var_817e0889b87f20f6 = (offset_x, offset_y, offset_z);
  self.var_60e34863a2a37708 = utility::spawn_model(%"sat_zm_fruit_kaki", var_2f56d7b314ebf9fd, var_5b2a0e7ef0c11715);
  self.var_60e34863a2a37708 linkTo(self, var_e0169463fea459b3, var_817e0889b87f20f6, (0, var_fbf688e82cb3a085, 0));
  callback::add("on_zombie_ai_killed", &function_8de84c8d6b6ffe03);
  val::set("mq_acc_m_fruit_zom", "allow_brot", 0);
  thread function_8616c1446e92c34a();

  if(level.var_1e1564f4cf6aa674) {
    thread function_35ea685a0e0fa29c();
  }
}

function function_35ea685a0e0fa29c() {
  self endon(#"death");

  while(true) {
    if(isDefined(level.hornet_mq.var_8f7b505130b3e299) && self istouching(level.hornet_mq.var_8f7b505130b3e299) && !level utility::flag("directed_mode_persimmon_zombie_near_merchant_shack")) {
      level utility::flag_set("directed_mode_persimmon_zombie_near_merchant_shack");
      level function_ecc91637c2a6fbb1();
    } else if(isDefined(level.hornet_mq.var_8f7b505130b3e299) && !self istouching(level.hornet_mq.var_8f7b505130b3e299) && level utility::flag("directed_mode_persimmon_zombie_near_merchant_shack")) {
      level utility::flag_clear("directed_mode_persimmon_zombie_near_merchant_shack");
      level function_ecc91637c2a6fbb1();
    }

    waitframe();
  }
}

function function_8616c1446e92c34a() {
  while(isalive(self)) {
    utility::function_7c10ea82c1e305b8("hornet_mq_fx", "acc_m_eat");
    wait randomfloatrange(5, 8);
  }
}

function function_8de84c8d6b6ffe03(params) {
  if(self.var_27472e4f60f340a6) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_27472e4f60f340a6);
  }

  level utility::flag_clear("mq_acc_m_f_a_pickup_active");
  level.hornet_mq.var_922126972819507f = undefined;

  if(!isDefined(params.vdir)) {
    params.vdir = (0, 0, 1);
  }

  self.var_60e34863a2a37708 thread function_d68d2889f0db1904(params.vdir, params.eattacker);
}

function function_d68d2889f0db1904(var_657da2251099818f, var_683802b2050b229 = undefined) {
  zombie = self.linkedparent;
  self unlink();
  self.angles = (0, 0, 0);
  target_pos = self.origin + var_657da2251099818f * -5;

  debugstar(target_pos, (1, 0, 0), 900);

  ground_pos = getclosestpointonnavmesh(target_pos);

  if(!isDefined(ground_pos)) {
    ground_pos = zombie.origin;
  }

  ground_pos = utility::drop_to_ground(ground_pos, 50, -50);
  ground_pos += (0, 0, 1);

  debugstar(ground_pos, (0, 1, 0), 900);

  control_pos = (self.origin + ground_pos) / 2 + (0, 0, 20);
  utility::function_8001268940441423(self.origin, ground_pos, control_pos, 0.3, 1);
  var_c4bcbef96b5a9322 = spawnscriptable(%"zm_sat_hornet_mq_acc_m_food", ground_pos, self.angles);
  var_c4bcbef96b5a9322 utility::function_7c10ea82c1e305b8("model", "a");
  var_c4bcbef96b5a9322 interaction::function_316e9b54139e4683(&function_2d989bddbb196d1);
  var_c4bcbef96b5a9322 utility::function_7c10ea82c1e305b8("usable", "enabled");
  var_c4bcbef96b5a9322 utility::function_7c10ea82c1e305b8("land_sfx", "on");
  var_c4bcbef96b5a9322 thread function_c9880eed1e20cb60();

  if(!isDefined(level.hornet_mq.var_8f7b505130b3e299)) {
    iprintlnbold("<dev string:xd1>");
  }

  if(isDefined(level.hornet_mq.var_8f7b505130b3e299) && self istouching(level.hornet_mq.var_8f7b505130b3e299)) {
    level utility::flag_set("mq_acc_m_fr_drop_success");
    level.hornet_mq.var_320c7d180e122329 = var_c4bcbef96b5a9322;

    if(level utility::flag("mq_acc_m_summoned")) {
      return;
    }

    level utility::flag_set("mq_acc_m_summoned");
    wait 1;
    spawn_struct = utility::getStruct("mq_acc_spawn_loc_m", "targetname");
    level thread function_abb9d7c076fba681(spawn_struct);

    if(isalive(var_683802b2050b229)) {
      var_683802b2050b229 thread function_2a6deff157d1165a(#"hash_101651bbc6412d80", undefined, 1.3);
    }
  }

  level function_ecc91637c2a6fbb1();
  self delete();
}

function function_c6e4a3747f005070() {
  level endon(#"game_ended");
  level endon(#"mq_player_got_p_poi");
  level utility::flag_set("mq_acc_m_p_sqsh_active");
  level.hornet_mq.var_9a45e179e100f0c2 = self;
  level function_ecc91637c2a6fbb1();
  self.trig = spawn("trigger_radius", self.origin, 0, 15, 110);
  self.trig childthread function_3ec35c7f3205404f(self);
  msg = utility::waittill_any_return("mq_p_poi_unlocked", "mq_acc_m_f_destroyed", "mq_acc_m_fd_consumed");
  var_dd4d4fa2a3955923 = msg == "mq_p_poi_unlocked" ? 1 : 0;
  level function_565dda6d7be6f9e9(var_dd4d4fa2a3955923, self);
}

function function_565dda6d7be6f9e9(var_dd4d4fa2a3955923, var_cc9436df78116cdd) {
  level.hornet_mq.var_9a45e179e100f0c2 = undefined;

  if(var_dd4d4fa2a3955923) {
    var_2e1e62c8a712e49 = var_cc9436df78116cdd.origin;
    var_b34212bd480df33 = var_cc9436df78116cdd.angles;
    level utility::flag_set("mq_acc_m_p_sqsh_success");
  } else {
    level utility::flag_clear("mq_acc_m_p_sqsh_active");
    level utility::flag_clear("mq_acc_m_p_sqsh_success");
  }

  if(var_cc9436df78116cdd) {
    var_cc9436df78116cdd freescriptable();
  }

  if(var_dd4d4fa2a3955923) {
    level.hornet_mq.var_dc3bf0bcc59bdabc = level function_31ef760692440b42(%"hash_403f244a721f15aa", var_2e1e62c8a712e49, var_b34212bd480df33);
    level function_ecc91637c2a6fbb1();
    var_cc9436df78116cdd.trig waittill(#"hash_6305c6c3aee31a00");
    var_fce37ae194a526b0 = level.hornet_mq.var_dc3bf0bcc59bdabc.origin;
    playsoundatpos(var_fce37ae194a526b0, "evt_mq_plum_squish_destroyed");
    level.hornet_mq.var_dc3bf0bcc59bdabc freescriptable();
    level.hornet_mq.var_dc3bf0bcc59bdabc = undefined;
    level utility::flag_clear("mq_acc_m_p_sqsh_active");
    level utility::flag_clear("mq_acc_m_p_sqsh_success");
  }

  if(var_cc9436df78116cdd.trig) {
    var_cc9436df78116cdd.trig delete();
  }

  level function_ecc91637c2a6fbb1();
}

function function_3ec35c7f3205404f(Plum) {
  self notify(#"hash_239f6f295f648941");
  self endon(#"hash_239f6f295f648941");
  level notify(#"hash_ae5affb3a5dc3937");
  level endon(#"game_ended");
  level endon(#"hash_ae5affb3a5dc3937");
  self endon(#"death");
  var_c10e5a84fc849fe8 = 0;
  var_8d07723eb4dcd03d = randomintrange(3, 4);
  var_9386a7c05732f496 = 0.5;

  if(level.var_1e1564f4cf6aa674) {
    level zm_quest::function_9f49b2a045ece8ae(0, 1, #"hash_74ee170c00e5fa63", #"hash_9419d2f90a823d02");
  }

  while(true) {
    foreach(player in level.players) {
      if(player istouching(self) && player isjumping()) {
        wait var_9386a7c05732f496;

        if(player istouching(self) && player isonground()) {
          var_c10e5a84fc849fe8 += 1;
          self notify(#"hash_6305c6c3aee31a00");
          Plum utility::function_7c10ea82c1e305b8("fx", "u_squash");

          if(level.var_1e1564f4cf6aa674) {
            progress = clamp(var_c10e5a84fc849fe8 / var_8d07723eb4dcd03d, 0, 1) * 100;
            level zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_74ee170c00e5fa63", #"hash_9419d2f90a823d02");
          }

          if(var_c10e5a84fc849fe8 == var_8d07723eb4dcd03d) {
            Plum notify(#"mq_p_poi_unlocked");
          }

          if(var_c10e5a84fc849fe8 > var_8d07723eb4dcd03d) {
            if(!level utility::flag("hornet_mq_first_jump_fail_vo_played")) {
              if(isDefined(player)) {
                level utility::flag_set("hornet_mq_first_jump_fail_vo_played");
                player thread function_2a6deff157d1165a(undefined, #"bc_flavor_player_negative", 0.5);
              }
            }
          }
        }
      }
    }

    waitframe();
  }
}

function function_af35f969e0690f29() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");

  while(!isDefined(level.players) || level.players.size <= 0) {
    waitframe();
  }

  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a") ?? 0;
  var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;

  if(utility::function_e98a690ce7443031(var_bf79654b8635e648, 6)) {
    level function_9947038abd0d1056(#"hash_353d73dcd4cf7d1");
    return;
  }

  if(!utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 4)) {
    var_95d1e6f38676cec4 = utility::getStruct("mq_m_poi_appear_loc", "targetname");

    if(level.var_1e1564f4cf6aa674) {
      level function_31ef760692440b42(%"hash_4ad8fc4e1404f6c7", var_95d1e6f38676cec4.origin, var_95d1e6f38676cec4.angles);
    } else {
      var_6654020f345e1ff9 = spawnscriptable(%"hash_24be5c31873b2573", var_95d1e6f38676cec4.origin, var_95d1e6f38676cec4.angles);
      var_6654020f345e1ff9 utility::function_7c10ea82c1e305b8("usable", "enabled_standard");
    }
  } else {
    level utility::flag_set("mq_player_got_fbud");
    level function_9947038abd0d1056(#"hash_345ff3dcd40fe6d");

    if(!utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 5) || !utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 6)) {
      level function_998f295b67b2b615();
    }
  }

  if(utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 6)) {
    level utility::flag_set("mq_apch_emptied");
  }

  spawn_loc = utility::getStruct("mq_m_poi_place_loc", "targetname");

  if(utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 5) && !utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 7)) {
    level.hornet_mq.var_a81563937a7071d0 = spawnscriptable(%"hash_24be5c31873b2573", spawn_loc.origin, spawn_loc.angles);
    level thread function_b202271261e14de();
    return;
  }

  if(utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 7) && !utility::function_e98a690ce7443031(var_bf79654b8635e648, 6)) {
    level function_31ef760692440b42(%"hash_40941bf2a1d7f0cf", spawn_loc.origin, spawn_loc.angles);
    level utility::flag_set("mq_poi_fl_grown");
    level utility::flag_set("mq_sakura_storm_in_flower_range");
  }
}

function function_3b0435cdfefa8a5f() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  var_b44ec9eaad0f0ccb = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6f603c1ee13db4c5");

  if(var_b44ec9eaad0f0ccb == 2) {
    level utility::flag_set("mq_apch_emptied");
    level utility::flag_set("mq_gathered_apch");
    level utility::flag_set("mq_player_got_pch");
    level utility::flag_set("mq_pch_dislodged");
    level function_9947038abd0d1056(#"pch", undefined);
    return;
  }

  if(var_b44ec9eaad0f0ccb == 1) {
    level utility::flag_set("mq_gathered_apch");
    level utility::flag_set("mq_player_got_pch");
    level utility::flag_set("mq_pch_dislodged");
    level function_9947038abd0d1056(#"pch", undefined, 3);
    return;
  }

  if(var_b44ec9eaad0f0ccb == 0) {
    level utility::flag_set("mq_player_got_pch");
    level utility::flag_set("mq_pch_dislodged");
    level thread function_98352a2c73c286b4();
    level function_9947038abd0d1056(#"pch", undefined);
    return;
  }

  var_e38b22b6362fa5d0 = utility::getStruct("mq_pouch_loc", "targetname");
  level.hornet_mq.var_2726c457a4f977cd = utility::spawn_model(%"hash_1a29a4a50eac25c4", var_e38b22b6362fa5d0.origin, var_e38b22b6362fa5d0.angles);
  level thread function_1b4b122ecb7780ca();
}

function function_8378410e50e85615() {
  if(level utility::flag("mq_apch_emptied")) {
    var_b44ec9eaad0f0ccb = 2;
  } else if(level utility::flag("mq_gathered_apch")) {
    var_b44ec9eaad0f0ccb = 1;
  } else if(level utility::flag("mq_player_got_pch")) {
    var_b44ec9eaad0f0ccb = 0;
  }

  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6f603c1ee13db4c5", var_b44ec9eaad0f0ccb);
}

function function_7405f53addf7ae1e(instance, part, state, player, bautouse, usestring) {
  level utility::flag_set("mq_player_got_fbud");
  level function_9947038abd0d1056(#"hash_345ff3dcd40fe6d", player);
  level function_998f295b67b2b615();
  player playsoundtoplayer("evt_mq_monkshood_pickup", player);
  var_b6c2602c34edf875 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
  var_b6c2602c34edf875 = utility::function_5362640c80ccf9c5(var_b6c2602c34edf875, 4);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_b6c2602c34edf875);
  instance freescriptable();
}

function function_1b4b122ecb7780ca() {
  if(!isDefined(level.hornet_mq.var_2726c457a4f977cd)) {
    var_e38b22b6362fa5d0 = utility::getStruct("mq_pouch_loc", "targetname");
    level.hornet_mq.var_2726c457a4f977cd = utility::spawn_model(%"hash_1a29a4a50eac25c4", var_e38b22b6362fa5d0.origin, var_e38b22b6362fa5d0.angles);
  }

  trigger = getEnt("closet_shelf_trig_zone_broken_turrets", #targetname);

  while(true) {
    trigger waittill(#"damage", amount, attacker, direction_vec, damagelocation, meansofdeath, modelname, attachtagname, partname, dflags, objweapon, origin, angles, normal, inflictor, time);
    trigger.health = 99999;

    if(!(isDefined(objweapon) && isDefined(objweapon.basename) && isDefined(inflictor) && isDefined(inflictor.weapon_name))) {
      continue;
    }

    if(objweapon.basename != "sat_ww_hornet_zm") {
      continue;
    }

    if(inflictor.weapon_name != "sat_underbarrel_ww_hornet") {
      continue;
    }

    break;
  }

  var_93c3e7bb3f019adf = level.hornet_mq.var_2726c457a4f977cd;
  var_c23a8cb334b43f16 = utility::getStruct("mq_pouch_fall_loc", "targetname");
  control_point = utility::getStruct(var_c23a8cb334b43f16.target, "targetname");
  level.hornet_mq.var_2726c457a4f977cd thread function_cad0bf3e8e891213();
  level.hornet_mq.var_2726c457a4f977cd utility::function_8001268940441423(var_93c3e7bb3f019adf.origin, var_c23a8cb334b43f16.origin, control_point.origin, 0.5);
  function_31ef760692440b42(%"hash_2d8fa9845d2b9cb", level.hornet_mq.var_2726c457a4f977cd.origin, (0, 0, 0));
  level utility::flag_set("mq_pch_dislodged");
  level function_ecc91637c2a6fbb1();
  level.hornet_mq.var_2726c457a4f977cd delete();
}

function function_98352a2c73c286b4() {
  level endon(#"game_ended");
  level endon(#"mq_step_19_complete");
  level thread function_fea9a5cd9197e233();

  if(level.var_1e1564f4cf6aa674) {
    level callback::add("ash_start", &function_eff796e53737af16);
    level callback::add("ash_end", &function_f854ac2c90a90ce3);
    level function_ecc91637c2a6fbb1();
  }

  var_a9a6ebd7f7730321 = 50;
  step = 0.1;
  var_ca94181290d92efe = 0.025;
  var_71fc0e67f24be933 = step - var_ca94181290d92efe;
  level.hornet_mq.var_1797dd5daa377eae = 0;
  var_288d2cd88be6ca4c = undefined;

  while(true) {
    progress = clamp(level.hornet_mq.var_1797dd5daa377eae / var_a9a6ebd7f7730321, 0, 1) * 100;
    level zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_74ee170c00e5fa63", #"hash_5c4f87e51558611b");
    level.hornet_mq.var_a91b2d16f4fb9c9d = progress;
    function_398bc9ee922d91fd("snd_hornet_mq_ash_sndmodifier", progress);
    var_61973c47236dc234 = 0;

    foreach(player in level.players) {
      if(player.var_6f98ca792876bfa5) {
        var_288d2cd88be6ca4c = player;
        var_61973c47236dc234 += 1;

        if(!player.var_8723db3efefaa92b) {
          player.var_8723db3efefaa92b = 1;
          player thread utility::play_loop_sound_on_entity("evt_mq_pouch_filling_lp");
        }

        continue;
      }

      if(player.var_8723db3efefaa92b) {
        player.var_8723db3efefaa92b = 0;
        player utility::stop_loop_sound_on_entity("evt_mq_pouch_filling_lp");
      }
    }

    if(var_61973c47236dc234 > 0) {
      level.hornet_mq.var_1797dd5daa377eae += var_71fc0e67f24be933 + var_ca94181290d92efe * var_61973c47236dc234;
    }

    if(level.hornet_mq.var_1797dd5daa377eae >= var_a9a6ebd7f7730321) {
      if(isDefined(var_288d2cd88be6ca4c)) {
        var_288d2cd88be6ca4c thread function_2a6deff157d1165a(#"hash_5a9d9550dc765445", #"bc_flavor_player_positive", 0.25);
      }

      foreach(player in level.players) {
        if(player.var_8723db3efefaa92b) {
          player.var_8723db3efefaa92b = 0;
          player utility::stop_loop_sound_on_entity("evt_mq_pouch_filling_lp");
        }

        player playsoundtoplayer("evt_mq_pouch_filled_complete", player);
      }

      break;
    }

    wait step;
  }

  level utility::flag_set("mq_gathered_apch");
  level function_8378410e50e85615();
  level function_9947038abd0d1056(#"pch", var_288d2cd88be6ca4c, 3);

  if(level.var_1e1564f4cf6aa674) {
    level callback::remove("ash_start", &function_eff796e53737af16);
    level callback::remove("ash_end", &function_f854ac2c90a90ce3);
    level function_ecc91637c2a6fbb1();
  }
}

function function_fea9a5cd9197e233() {
  level endon(#"mq_step_19_complete");
  level endon(#"hash_3f85db96f8aacded");

  if(!level.var_1e1564f4cf6aa674) {
    return;
  }

  if(namespace_c885ed79305d37ad::function_989fd2b3918fb9da()) {
    level function_ecc91637c2a6fbb1();
    return;
  }

  level waittill(#"on_round_start");
  level thread function_2adfcf2f4ebf2421();
}

function function_2adfcf2f4ebf2421() {
  level endon(#"game_ended");
  var_2185cd23a0eac159 = ["zone_main_bailey", "zone_third_bailey_east", "zone_third_bailey_west", "zone_west_bailey", "zone_broken_turrets", "zone_second_bailey", "zone_lava_garden"];
  var_aa93f3353f73d48d = utility::array_random(var_2185cd23a0eac159);
  level namespace_c885ed79305d37ad::function_6f9a9c8f4f91f3a4(var_aa93f3353f73d48d);

  iprintlnbold("<dev string:x127>" + var_aa93f3353f73d48d);

  var_8f5edce8d3aedd2b = namespace_c885ed79305d37ad::function_9618619ab04e15f1();
  wait var_8f5edce8d3aedd2b * 60;
  level namespace_c885ed79305d37ad::function_209997c5345ab152(var_aa93f3353f73d48d);
}

function function_eff796e53737af16(params) {
  level notify(#"hash_3f85db96f8aacded");
  level function_ecc91637c2a6fbb1();
}

function function_f854ac2c90a90ce3(params) {
  if(level.var_1e1564f4cf6aa674 && !level utility::flag("mq_gathered_apch")) {
    if(level.hornet_mq.var_1797dd5daa377eae >= 47.5) {
      level.hornet_mq.var_1797dd5daa377eae = 50;
    }

    level.hornet_mq.var_62a2941168be1a18 = undefined;
    level function_ecc91637c2a6fbb1();
  }
}

function function_998f295b67b2b615() {
  var_5aee6f8fc7be1ab9 = utility::getStruct("mq_m_poi_place_loc", "targetname");
  interact = interaction::register_interact(var_5aee6f8fc7be1ab9.origin, 80, &function_a5bc5676052b3c36, &function_e09a4681c90b2a2b);
  interact sethintonobstruction("show");
  interact.root = var_5aee6f8fc7be1ab9;
  level function_ecc91637c2a6fbb1();
}

function function_a5bc5676052b3c36(player) {
  level endon(#"game_ended");

  if(!level utility::flag("mq_player_got_fbud")) {
    return;
  }

  self makeunusable();

  if(!isDefined(level.hornet_mq.var_a81563937a7071d0)) {
    var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
    var_181bfe57b6b9d727 = utility::function_5362640c80ccf9c5(var_181bfe57b6b9d727, 5);
    level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_181bfe57b6b9d727);
    level.hornet_mq.var_a81563937a7071d0 = spawnscriptable(%"hash_24be5c31873b2573", self.root.origin, self.root.angles);
    wait 1.5;
  }

  if(level utility::flag("mq_gathered_apch")) {
    var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
    var_181bfe57b6b9d727 = utility::function_5362640c80ccf9c5(var_181bfe57b6b9d727, 6);
    level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_181bfe57b6b9d727);
    level utility::flag_set("mq_apch_emptied");
    level function_8378410e50e85615();
    level function_9947038abd0d1056(#"pch", undefined);
    level.hornet_mq.var_a81563937a7071d0 utility::function_7c10ea82c1e305b8("fx", "ash");
    level function_ecc91637c2a6fbb1();
    player thread function_2a6deff157d1165a(#"hash_89f7f966c360294c", #"bc_flavor_player_positive", 0.25);
  } else {
    self makeusable();
    self sethintonobstruction("show");
    player thread function_2a6deff157d1165a(#"hash_23b719da1764954f", #"hash_5212ed7ec42f115a", 0.25);
    return;
  }

  level thread function_b202271261e14de();
  self delete();
}

function function_e09a4681c90b2a2b(usable, player) {
  if(level.var_1e1564f4cf6aa674) {
    if(!isDefined(level.hornet_mq.var_a81563937a7071d0)) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_PLANT_BUD_PROMPT", #type: "HINT_BUTTON"};
    } else if(level utility::flag("mq_gathered_apch") && !level utility::flag("mq_apch_emptied")) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_FERTILIZE_BUD_PROMPT", #type: "HINT_BUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_b202271261e14de() {
  level endon(#"game_ended");
  level endon(#"mq_step_19_complete");
  level function_ecc91637c2a6fbb1();

  if(level.var_1e1564f4cf6aa674) {
    childthread function_d597bb4abc2c1342();
  }

  while(true) {
    level waittill(#"hash_d418716213427ca5", params);

    iprintlnbold(distance2d(params.position, level.hornet_mq.var_a81563937a7071d0.origin));

    if(distance2dsquared(params.position, level.hornet_mq.var_a81563937a7071d0.origin) < 122500) {
      break;
    }
  }

  level utility::flag_set("mq_sakura_storm_in_flower_range");
  level function_ecc91637c2a6fbb1();
  level.hornet_mq.var_a81563937a7071d0 utility::function_7c10ea82c1e305b8("fx", "growing");
  wait 5;
  level function_31ef760692440b42(%"hash_40941bf2a1d7f0cf", level.hornet_mq.var_a81563937a7071d0.origin, level.hornet_mq.var_a81563937a7071d0.angles);
  level utility::flag_set("mq_poi_fl_grown");
  var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
  var_181bfe57b6b9d727 = utility::function_5362640c80ccf9c5(var_181bfe57b6b9d727, 7);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_181bfe57b6b9d727);

  if(isDefined(level.hornet_mq.var_a81563937a7071d0)) {
    level.hornet_mq.var_a81563937a7071d0 freescriptable();
  }

  level function_ecc91637c2a6fbb1();
}

function function_d597bb4abc2c1342() {
  var_ee583b17d60ffe56 = [];
  var_ee583b17d60ffe56["zone_broken_turrets_tree"] = {
    #var_c50f749e8cfd5137: 0
  };
  var_ee583b17d60ffe56["zone_main_keep_tree"] = {
    #var_c50f749e8cfd5137: 0
  };
  var_ee583b17d60ffe56["zone_second_bailey_tree"] = {
    #var_c50f749e8cfd5137: 0
  };
  var_ee583b17d60ffe56["zone_third_bailey_tree"] = {
    #var_c50f749e8cfd5137: 0
  };
  var_e87a2dfa872dd30f = ["zone_broken_turrets_tree", "zone_main_keep_tree", "zone_second_bailey_tree", "zone_third_bailey_tree"];
  var_99d33e2b7396290 = [];

  for(i = 0; i < level.players.size; i++) {
    var_99d33e2b7396290[i] = level.players[i] utility::ent_flag("skr_buff");
  }

  while(!level utility::flag("mq_poi_fl_grown")) {
    var_4c6deac1288288eb = 0;

    for(i = 0; i < var_e87a2dfa872dd30f.size; i++) {
      var_7621c9100ab5786c = var_e87a2dfa872dd30f[i];

      if(isDefined(level.var_e713f539f4109aec.var_e40bea69fbfbed9f[var_7621c9100ab5786c].var_c50f749e8cfd5137) && !var_ee583b17d60ffe56[var_7621c9100ab5786c].var_c50f749e8cfd5137 || !isDefined(level.var_e713f539f4109aec.var_e40bea69fbfbed9f[var_7621c9100ab5786c].var_c50f749e8cfd5137) && var_ee583b17d60ffe56[var_7621c9100ab5786c].var_c50f749e8cfd5137) {
        var_ee583b17d60ffe56[var_7621c9100ab5786c].var_c50f749e8cfd5137 = isDefined(level.var_e713f539f4109aec.var_e40bea69fbfbed9f[var_7621c9100ab5786c].var_c50f749e8cfd5137);
        var_4c6deac1288288eb = 1;
      }
    }

    for(i = 0; i < level.players.size; i++) {
      if(var_99d33e2b7396290[i] && !level.players[i] utility::ent_flag("skr_buff") || !var_99d33e2b7396290[i] && level.players[i] utility::ent_flag("skr_buff")) {
        var_99d33e2b7396290[i] = level.players[i] utility::ent_flag("skr_buff");
        var_4c6deac1288288eb = 1;
      }
    }

    if(var_4c6deac1288288eb) {
      level function_ecc91637c2a6fbb1();
    }

    wait 1;
  }
}

function function_f94649487d31572e(var_5dc2af706e5d7cff, var_3439e9b5b7cc87cd = undefined) {
  Shard = spawnscriptable(%"hash_14ca78785cc15d00", var_5dc2af706e5d7cff.origin, var_5dc2af706e5d7cff.angles);

  if(isDefined(var_3439e9b5b7cc87cd)) {
    Shard.var_3439e9b5b7cc87cd = var_3439e9b5b7cc87cd;
  }

  if(level.var_1e1564f4cf6aa674 || getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    Shard utility::function_7c10ea82c1e305b8("usable", "enabled_pickup_guided");
  } else {
    Shard utility::function_7c10ea82c1e305b8("usable", "enabled_pickup_standard");
  }

  return Shard;
}

function function_11b2073d4c4e8310(var_d0361b1d8c7f1ba3) {
  var_7ae3d9c853414295 = 4;
  var_5acf009035debd86 = % "hash_428a1c9c21a0d687";
  var_73dad4f976e77991 = 0.5;
  var_d0fc8dd989cf48f1 = 2;
  var_d11f9fd989f5b83f = 7;
  playsoundatpos(var_d0361b1d8c7f1ba3.origin, "evt_mq_ceramic_cup_break");
  var_f885ee1d07b8d4d7 = [];
  var_acf6e604c427e7b4 = spawnscriptable(%"hash_14ca78785cc15d00", var_d0361b1d8c7f1ba3.origin, var_d0361b1d8c7f1ba3.angles);
  var_acf6e604c427e7b4 utility::function_7c10ea82c1e305b8("model", "base_directed");
  var_7d2113d9b9d33446 = utility::spawn_model("tag_origin", var_d0361b1d8c7f1ba3.origin, var_d0361b1d8c7f1ba3.angles);
  var_f885ee1d07b8d4d7[var_f885ee1d07b8d4d7.size] = var_7d2113d9b9d33446;

  for(i = 0; i < var_7ae3d9c853414295; i++) {
    Shard = utility::spawn_model(var_5acf009035debd86, var_d0361b1d8c7f1ba3.origin, (randomfloatrange(-360, 360), randomfloatrange(-360, 360), randomfloatrange(-360, 360)));
    Shard hudoutlineenable("shimmer_default");
    var_f885ee1d07b8d4d7[var_f885ee1d07b8d4d7.size] = Shard;
  }

  waitframe();
  var_acf6e604c427e7b4 utility::scriptable_setparententity(var_7d2113d9b9d33446);

  foreach(Shard in var_f885ee1d07b8d4d7) {
    radius = randomfloatrange(var_d0fc8dd989cf48f1, var_d11f9fd989f5b83f);
    var_c23a8cb334b43f16 = utility::function_8ae0ea62537eafc5(var_d0361b1d8c7f1ba3.origin, radius, 0);
    control_pos = (var_d0361b1d8c7f1ba3.origin + var_c23a8cb334b43f16) / 2 + (0, 0, 10);
    Shard thread utility::function_8001268940441423(Shard.origin, var_c23a8cb334b43f16, control_pos, var_73dad4f976e77991);
  }

  wait var_73dad4f976e77991;
  var_b9cac5f1a122b15d = level zm_quest::function_b0a5181ebe7bb905() ? 1 : 0;

  if(var_b9cac5f1a122b15d) {
    var_acf6e604c427e7b4 utility::function_7c10ea82c1e305b8("usable", "enabled_pickup_guided");
  } else {
    var_acf6e604c427e7b4 utility::function_7c10ea82c1e305b8("usable", "enabled_pickup_standard");
  }

  var_acf6e604c427e7b4 utility::scriptable_clearparententity();
  var_7d2113d9b9d33446 delete();
  var_f885ee1d07b8d4d7 = function_5713d46873b29625(var_f885ee1d07b8d4d7);
  level.hornet_mq.var_91b0d39e821f536e = var_f885ee1d07b8d4d7;
  return var_acf6e604c427e7b4;
}

function function_4b1fb87387d01647() {
  level endon(#"game_ended");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  level.hornet_mq.var_4f641d5d0ca98ee7 = utility::getStruct("knts_puzzle_interact", "targetname");
  level.hornet_mq.var_4f641d5d0ca98ee7.var_e2badefa1e96aadd = [];
  var_dd4f64c5a98cbcce = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_e8d0ebab9c9c69e6") ?? 0;

  if(!utility::function_e98a690ce7443031(var_dd4f64c5a98cbcce, 0)) {
    var_6bcf4c90433f1f1b = utility::getStruct("knts_shard_spawn", "targetname");
    level.hornet_mq.var_316daf7e97b214d7 = level function_f94649487d31572e(var_6bcf4c90433f1f1b, 0);
  }

  if(var_dd4f64c5a98cbcce) {
    level function_9947038abd0d1056(#"hash_46cb4c18e27f9240");
    level utility::flag_set("mq_got_cer_shrd");
  }

  level.hornet_mq.var_4f641d5d0ca98ee7.var_cf5630c2607582f7 = getentitylessscriptablearray("kintsugi_shard_ambient", #targetname);

  foreach(var_11c13a4226468d66 in level.hornet_mq.var_4f641d5d0ca98ee7.var_cf5630c2607582f7) {
    var_204ea7f9ea2acbd1 = var_11c13a4226468d66.script_noteworthy;

    if(!var_204ea7f9ea2acbd1) {
      var_11c13a4226468d66 utility::function_7c10ea82c1e305b8("model", "off");
      level.hornet_mq.var_4f641d5d0ca98ee7.var_e2badefa1e96aadd[level.hornet_mq.var_4f641d5d0ca98ee7.var_e2badefa1e96aadd.size] = var_11c13a4226468d66;
      continue;
    }

    var_11c13a4226468d66 utility::function_7c10ea82c1e305b8("model", var_204ea7f9ea2acbd1);
  }

  if(utility::function_e98a690ce7443031(var_dd4f64c5a98cbcce, 0)) {
    level.hornet_mq.var_4f641d5d0ca98ee7.var_e2badefa1e96aadd[0] utility::function_7c10ea82c1e305b8("model", "base");
  }

  if(utility::function_e98a690ce7443031(var_dd4f64c5a98cbcce, 1)) {
    level.hornet_mq.var_4f641d5d0ca98ee7.var_e2badefa1e96aadd[1] utility::function_7c10ea82c1e305b8("model", "base");
  }

  level function_2c94bcdee510f3a0();
  level utility::flag_set("mq_kintsugi_setup_complete");
}

function function_2ed7c5fbeb746fd0() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  var_dd4f64c5a98cbcce = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_e8d0ebab9c9c69e6") ?? 0;

  if(!utility::function_e98a690ce7443031(var_dd4f64c5a98cbcce, 1)) {
    var_6bcf4c90433f1f1b = utility::getStruct("knts_shard_spawn_2", "targetname");
    Shard = level function_f94649487d31572e(var_6bcf4c90433f1f1b, 1);
  }
}

function function_2c94bcdee510f3a0() {
  level.hornet_mq.var_4f641d5d0ca98ee7.interact = interaction::register_interact(level.hornet_mq.var_4f641d5d0ca98ee7.origin, 80, &function_b190f8cb34e9a64e, &function_713376e8c220debb);
  level.hornet_mq.var_4f641d5d0ca98ee7.interact.root = level.hornet_mq.var_4f641d5d0ca98ee7;
}

function function_ba82c5ccc4f941d6(instance, part, state, player, bautouse, usestring) {
  instance utility::function_7c10ea82c1e305b8("usable", "disabled");
  var_dd4f64c5a98cbcce = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_e8d0ebab9c9c69e6") ?? 0;

  if(isDefined(instance.var_3439e9b5b7cc87cd) && !utility::function_e98a690ce7443031(var_dd4f64c5a98cbcce, instance.var_3439e9b5b7cc87cd)) {
    var_dd4f64c5a98cbcce = utility::function_5362640c80ccf9c5(var_dd4f64c5a98cbcce, instance.var_3439e9b5b7cc87cd);
    level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_e8d0ebab9c9c69e6", var_dd4f64c5a98cbcce);
    level utility::flag_set("mq_got_cer_shrd");
  }

  if(isDefined(instance.var_3439e9b5b7cc87cd)) {
    level.hornet_mq.var_4f641d5d0ca98ee7.var_e2badefa1e96aadd[instance.var_3439e9b5b7cc87cd] utility::function_7c10ea82c1e305b8("model", "base");
  }

  if(level.var_1e1564f4cf6aa674 && level utility::flag("mq_inv_locs_started")) {
    level.hornet_mq.var_c44feadec8f65180 = undefined;
    level function_ecc91637c2a6fbb1();
  }

  if(isDefined(level.hornet_mq.var_91b0d39e821f536e) && level.hornet_mq.var_91b0d39e821f536e.size > 0) {
    foreach(Shard in level.hornet_mq.var_91b0d39e821f536e) {
      Shard delete();
    }

    level.hornet_mq.var_91b0d39e821f536e = undefined;
  }

  level function_b838fb7a5ac512b9(player);
  instance utility::function_7c10ea82c1e305b8("audio", "pickup");
  instance utility::delaycall(level.framedurationseconds, &freescriptable);
}

function function_b838fb7a5ac512b9(var_42aa03faf2f93641) {
  var_dd4f64c5a98cbcce = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_e8d0ebab9c9c69e6") ?? 0;

  if(utility::function_e98a690ce7443031(var_dd4f64c5a98cbcce, 0) && utility::function_e98a690ce7443031(var_dd4f64c5a98cbcce, 1)) {
    var_42aa03faf2f93641 thread function_2a6deff157d1165a(#"hash_5a2d422e24cf11d3", #"bc_flavor_player_positive", 0.25);
    level function_9947038abd0d1056(#"hash_46cb4c18e27f9240", var_42aa03faf2f93641, 3);
    level utility::flag_set("mq_step_21_complete");
  } else {
    var_42aa03faf2f93641 thread function_2a6deff157d1165a(undefined, #"hash_5212ed7ec42f115a", 0.25);
    level function_9947038abd0d1056(#"hash_46cb4c18e27f9240", var_42aa03faf2f93641, 2);
  }

  level function_ecc91637c2a6fbb1();
}

function function_b190f8cb34e9a64e(player) {
  self makeunusable();

  if(!level utility::flag("mq_step_21_complete")) {
    self makeusable();
    return;
  }

  var_4519b2f8f8bb3ec2 = function_3bc6c7caaae12576(player);

  if(!var_4519b2f8f8bb3ec2) {
    self makeusable();
    return;
  }

  level function_f73b51666ff4888e(player);
}

function function_713376e8c220debb(usable, player) {
  if(level.var_1e1564f4cf6aa674 && level utility::flag("mq_step_21_complete") && !level utility::flag("knts_holding_interact")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_REPAIR_CUP_PROMPT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_f73b51666ff4888e(player = undefined) {
  var_67056ae2fc00b2fb = utility::getStruct("knts_puzzle_interact", "targetname");
  level.hornet_mq.var_2cee07997960da74 = {};
  level.hornet_mq.var_2cee07997960da74.sbl = spawnscriptable(%"hash_5749a765462049d6", var_67056ae2fc00b2fb.origin, var_67056ae2fc00b2fb.angles);
  level.hornet_mq.var_2cee07997960da74.sbl utility::function_7c10ea82c1e305b8("visual", "repaired");
  level.hornet_mq.var_2cee07997960da74.sbl utility::function_7c10ea82c1e305b8("fx", "repaired");

  foreach(var_11c13a4226468d66 in level.hornet_mq.var_4f641d5d0ca98ee7.var_cf5630c2607582f7) {
    var_11c13a4226468d66 utility::function_7c10ea82c1e305b8("model", "off");
  }

  if(player) {
    player thread function_2a6deff157d1165a(#"hash_1489e1ca1a4dcea9", #"hash_5212ed7ec42f115a", 0.5);
  }

  if(level utility::flag("mq_inv_locs_started")) {
    zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_873f70958c2da305", 14);
  }

  level thread function_fcbf31e6325f57f1();
}

function function_fcbf31e6325f57f1() {
  level function_ecc91637c2a6fbb1();
  level waittill(#"on_round_start");
  zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_873f70958c2da305", 1);

  if(level utility::flag("mq_inv_locs_started")) {
    if(level.hornet_mq.var_2cee07997960da74.sbl) {
      level.hornet_mq.var_2cee07997960da74.sbl freescriptable();
    }

    var_67056ae2fc00b2fb = utility::getStruct("knts_puzzle_interact", "targetname");
    level.hornet_mq.var_2cee07997960da74 = {};
    level.hornet_mq.var_2cee07997960da74.sbl = spawnscriptable(%"hash_5749a765462049d6", var_67056ae2fc00b2fb.origin, var_67056ae2fc00b2fb.angles);
    level thread function_c06753a78b2f3984();
  }

  level utility::flag_set("mq_step_22_complete");
  level function_ecc91637c2a6fbb1();
}

function function_3bc6c7caaae12576(player) {
  level utility::flag_set("knts_holding_interact");
  level.hornet_mq.var_4f641d5d0ca98ee7.var_cf5630c2607582f7 = getentitylessscriptablearray("kintsugi_shard_ambient", #targetname);

  foreach(var_11c13a4226468d66 in level.hornet_mq.var_4f641d5d0ca98ee7.var_cf5630c2607582f7) {
    var_204ea7f9ea2acbd1 = var_11c13a4226468d66.script_noteworthy;

    if(!isDefined(var_204ea7f9ea2acbd1)) {
      var_204ea7f9ea2acbd1 = "base";
    }

    var_11c13a4226468d66 utility::function_7c10ea82c1e305b8("model", var_204ea7f9ea2acbd1);
    var_11c13a4226468d66 utility::function_7c10ea82c1e305b8("anim", "start_jitter");
  }

  params = {
    #var_ab427d3665ee48f7: 0, #use_object: self, #hold_time: 4, #var_c606ae2ef145f67e: &"hash_62f32b6984697787", #var_d7c6a535c5ff30e1: #"hash_1a041bcd5ff1c742"};
  result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);

  foreach(var_11c13a4226468d66 in level.hornet_mq.var_4f641d5d0ca98ee7.var_cf5630c2607582f7) {
    var_11c13a4226468d66 utility::function_7c10ea82c1e305b8("anim", "return_to_start");
  }

  level utility::flag_clear("knts_holding_interact");
  return result;
}

function function_56733592b8210253() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("mq_kintsugi_setup_complete");
  level utility::flag_wait("scriptables_ready");
  var_3af700b7c0c1bea8 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_873f70958c2da305");
  var_ac2b716086a7d3fd = utility::getStructArray("mq_inves_loc", "targetname");

  if(!isDefined(var_3af700b7c0c1bea8)) {
    return;
  }

  level thread function_6e5fb74e5532d2e8(var_3af700b7c0c1bea8);

  if(var_3af700b7c0c1bea8 >= 20) {
    waitframe();
    level utility::flag_clear("mq_got_scup");
    level utility::flag_set("mq_inv_locs_started");
    level.hornet_mq.var_4f641d5d0ca98ee7.interact makeusable();

    if(var_3af700b7c0c1bea8 == 24) {} else {
      level utility::flag_clear("mq_step_22_complete");
      level utility::flag_clear("mq_inv_loc_succeeded");

      foreach(var_11c13a4226468d66 in level.hornet_mq.var_4f641d5d0ca98ee7.var_cf5630c2607582f7) {
        var_11c13a4226468d66 utility::function_7c10ea82c1e305b8("model", "off");
      }

      if(var_3af700b7c0c1bea8 == 21) {
        var_fa2f112f6c745733 = "zone_main_keep_wall_jump_zone_02";
      } else if(var_3af700b7c0c1bea8 == 22) {
        var_fa2f112f6c745733 = "zone_main_keep_2nd_floor_c";
      } else {
        var_fa2f112f6c745733 = "zone_broken_turrets_d";
      }

      foreach(loc in var_ac2b716086a7d3fd) {
        if(loc.script_noteworthy == var_fa2f112f6c745733) {
          target_loc = loc;
          break;
        }
      }

      s_spawner = {
        #origin: target_loc.origin + (0, 0, 30)
      };
      level function_11b2073d4c4e8310(s_spawner);
    }
  } else if(var_3af700b7c0c1bea8 >= 10) {
    waitframe();
    level utility::flag_clear("mq_got_scup");
    level utility::flag_set("mq_inv_locs_started");

    foreach(var_11c13a4226468d66 in level.hornet_mq.var_4f641d5d0ca98ee7.var_cf5630c2607582f7) {
      var_11c13a4226468d66 utility::function_7c10ea82c1e305b8("model", "off");
    }

    if(var_3af700b7c0c1bea8 == 14) {
      level function_f73b51666ff4888e();
    } else {
      level utility::flag_wait("mq_investigate_loc_setup_complete");

      if(var_3af700b7c0c1bea8 == 11) {
        var_fa2f112f6c745733 = "zone_main_keep_wall_jump_zone_02";
      } else if(var_3af700b7c0c1bea8 == 12) {
        var_fa2f112f6c745733 = "zone_main_keep_2nd_floor_c";
      } else {
        var_fa2f112f6c745733 = "zone_broken_turrets_d";
      }

      foreach(loc in var_ac2b716086a7d3fd) {
        if(loc.script_noteworthy == var_fa2f112f6c745733) {
          target_loc = loc;
          break;
        }
      }

      level.hornet_mq.var_a63e6a47e5784ca9 = spawnscriptable(%"hash_5749a765462049d6", target_loc.origin, target_loc.angles);
      level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("visual", "item");

      if(level zm_quest::function_b0a5181ebe7bb905()) {
        level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("usable", "enabled_pickup_guide");
      } else {
        level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("usable", "enabled_pickup_standard");
      }
    }
  } else if(var_3af700b7c0c1bea8 == 2) {
    level function_9947038abd0d1056(#"hash_46cb4c18e27f9240", undefined, 4);
    level utility::flag_set("mq_got_scup");
    level utility::flag_set("mq_step_24_complete");
    level utility::flag_set("mq_inv_locs_started");

    foreach(var_11c13a4226468d66 in level.hornet_mq.var_4f641d5d0ca98ee7.var_cf5630c2607582f7) {
      var_11c13a4226468d66 utility::function_7c10ea82c1e305b8("model", "off");
    }
  } else {
    foreach(var_11c13a4226468d66 in level.hornet_mq.var_4f641d5d0ca98ee7.var_cf5630c2607582f7) {
      var_11c13a4226468d66 utility::function_7c10ea82c1e305b8("model", "off");
    }

    waitframe();

    if(!level utility::flag("mq_step_23_complete")) {
      level function_b67318f1da4b5b8f();
    }
  }

  level function_ecc91637c2a6fbb1();
}

function function_6e5fb74e5532d2e8(var_3af700b7c0c1bea8) {
  level utility::flag_wait("mq_investigate_loc_setup_complete");
  var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a") ?? 0;

  foreach(var_6e14e9536f86c8c in level.hornet_mq.var_19ecd127e457b4cd) {
    item_ref = undefined;

    if(var_6e14e9536f86c8c.script_noteworthy == "zone_main_keep_wall_jump_zone_02") {
      var_46d396204d211489 = 8;

      if(!utility::function_e98a690ce7443031(var_bf79654b8635e648, 10)) {
        item_ref = % "hash_1e3143f8a7c1e6c8";
        target_loc = var_6e14e9536f86c8c;

        if(var_3af700b7c0c1bea8 == 11) {
          var_ff2f45c6e6205cb4 = item_ref;
        }
      }
    } else if(var_6e14e9536f86c8c.script_noteworthy == "zone_main_keep_2nd_floor_c") {
      var_46d396204d211489 = 9;

      if(!utility::function_e98a690ce7443031(var_bf79654b8635e648, 11)) {
        item_ref = % "hash_58ee983cf15bea95";
        target_loc = var_6e14e9536f86c8c;

        if(var_3af700b7c0c1bea8 == 12) {
          var_ff2f45c6e6205cb4 = item_ref;
        }
      }
    } else if(var_6e14e9536f86c8c.script_noteworthy == "zone_broken_turrets_d") {
      var_46d396204d211489 = 10;

      if(!utility::function_e98a690ce7443031(var_bf79654b8635e648, 9)) {
        item_ref = % "hash_6d90e79d6ed53dc0";
        target_loc = var_6e14e9536f86c8c;

        if(var_3af700b7c0c1bea8 == 13) {
          var_ff2f45c6e6205cb4 = item_ref;
        }
      }
    }

    if(utility::function_e98a690ce7443031(var_181bfe57b6b9d727, var_46d396204d211489)) {
      var_6e14e9536f86c8c.var_2389aa3c5f35b020 = 1;
      var_6e14e9536f86c8c.interact makeunusable();
      level.hornet_mq.var_f47b6e6966ed4cdf += 1;

      if(item_ref) {
        item = level function_31ef760692440b42(item_ref, target_loc.var_7e57d95a5d4373e2.origin, target_loc.var_7e57d95a5d4373e2.angles);
      }

      if(item && var_ff2f45c6e6205cb4 && var_ff2f45c6e6205cb4 == item_ref) {
        level utility::flag_set("mq_inv_loc_succeeded");
        level.hornet_mq.var_77d7699f5e479e45 = [level.hornet_mq.var_a63e6a47e5784ca9, item];
      }
    }
  }
}

function function_b67318f1da4b5b8f() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");

  if(level.var_1e1564f4cf6aa674) {
    level utility::flag_wait("mq_directed_revealed_screen_poi");
  }

  if(level.hornet_mq.var_2cee07997960da74.sbl) {
    level.hornet_mq.var_2cee07997960da74.sbl freescriptable();
  }

  var_67056ae2fc00b2fb = utility::getStruct("knts_puzzle_interact", "targetname");
  level.hornet_mq.var_2cee07997960da74 = {};
  level.hornet_mq.var_2cee07997960da74.sbl = spawnscriptable(%"hash_5749a765462049d6", var_67056ae2fc00b2fb.origin, var_67056ae2fc00b2fb.angles);
  level.hornet_mq.var_2cee07997960da74.attract_audio = spawnscriptable(%"hash_3aa775b999a83c5e", var_67056ae2fc00b2fb.origin, (0, 0, 0));

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level.hornet_mq.var_2cee07997960da74.sbl utility::function_7c10ea82c1e305b8("usable", "enabled_trigger_mem_guide");
  } else {
    level.hornet_mq.var_2cee07997960da74.sbl utility::function_7c10ea82c1e305b8("usable", "enabled_trigger_mem_standard");
  }

  level.hornet_mq.var_2cee07997960da74.sbl utility::function_7c10ea82c1e305b8("visual", "memory");
  level function_ecc91637c2a6fbb1();
}

function function_c06753a78b2f3984() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level.hornet_mq.var_2cee07997960da74.sbl utility::function_7c10ea82c1e305b8("usable", "enabled_pickup_guide");
  } else {
    level.hornet_mq.var_2cee07997960da74.sbl utility::function_7c10ea82c1e305b8("usable", "enabled_pickup_standard");
  }

  level.hornet_mq.var_2cee07997960da74.sbl utility::function_7c10ea82c1e305b8("visual", "item");
}

function function_778c2d8f2240c88a(instance, part, state, player, bautouse, usestring) {
  instance utility::function_7c10ea82c1e305b8("usable", "disabled");

  if(level.hornet_mq.var_2cee07997960da74.attract_audio) {
    level.hornet_mq.var_2cee07997960da74.attract_audio freescriptable();
  }

  if(issubstr(state, "enabled_trigger_mem")) {
    level.hornet_mq.var_731aaa30dd94fe2a = instance;
    trig = getEnt("mq_mem_loc_trig", #targetname);
    level function_f1032a4ef2fbd616("memory_loc", 1, trig);
    var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_4";
    spawn_loc = utility::getStruct("spawn_" + var_40ba9f188fd90de4, "targetname");
    level function_20fe0186d4bb0dbc(var_40ba9f188fd90de4, spawn_loc.origin, spawn_loc.angles);
    player thread function_2a6deff157d1165a(#"hash_c0aa455de8c5fb08", #"hash_5212ed7ec42f115a", 0.5);
    level utility::flag_set("mq_step_23_complete");
    level function_ecc91637c2a6fbb1();
    instance freescriptable();
    return;
  }

  level function_9947038abd0d1056(#"hash_46cb4c18e27f9240", player, 4);
  level utility::flag_set("mq_got_scup");
  zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_873f70958c2da305", 2);
  level utility::flag_set("mq_step_24_complete");
  var_db1c3ee0c05f509c = instance.origin;
  playsoundatpos(var_db1c3ee0c05f509c, "evt_mq_evidence_cup_pickup");
  instance freescriptable();
  level function_ecc91637c2a6fbb1();
}

function function_5d274e338622e7b7() {
  var_19ecd127e457b4cd = utility::getStructArray("mq_inves_loc", "targetname");

  foreach(loc in var_19ecd127e457b4cd) {
    loc.var_2389aa3c5f35b020 = 0;
    loc.var_7e57d95a5d4373e2 = utility::getStruct(loc.target, "targetname");
    loc.zone = loc.script_noteworthy;
    loc.var_8133ea3bbadb0bc9 = loc.var_7e57d95a5d4373e2.script_noteworthy;
    loc.interact = interaction::register_interact(loc.origin, 80, &function_838f2e0513559599, &function_d8055fe472859b3);
    loc.interact.root = loc;
  }

  level.hornet_mq.var_19ecd127e457b4cd = var_19ecd127e457b4cd;
  level.hornet_mq.var_f47b6e6966ed4cdf = 0;
  level utility::flag_set("mq_investigate_loc_setup_complete");
  level function_ecc91637c2a6fbb1();
}

function function_838f2e0513559599(player) {
  if(!level utility::flag("mq_got_scup")) {
    return;
  }

  if(self.root.var_2389aa3c5f35b020) {
    return;
  }

  if(isDefined(level.var_1e1564f4cf6aa674)) {
    if(isDefined(level.hornet_mq.var_77d7699f5e479e45)) {
      level.hornet_mq.var_77d7699f5e479e45 = function_5713d46873b29625(level.hornet_mq.var_77d7699f5e479e45);

      if(level.hornet_mq.var_77d7699f5e479e45 && level.hornet_mq.var_77d7699f5e479e45.size > 0) {
        return;
      }
    }
  }

  self makeunusable();
  level utility::flag_clear("mq_got_scup");
  player thread function_2a6deff157d1165a(#"hash_9e2204831d5c3620", undefined, 0.5);
  level thread function_a5cf84eddb61ecd4(self);
}

function function_d8055fe472859b3(usable, player) {
  if(level.var_1e1564f4cf6aa674 && level utility::flag("mq_got_scup")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_PLACE_CUP_PROMPT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_a5cf84eddb61ecd4(var_a9088049fb0e08a9) {
  var_2247e6478439d033 = var_a9088049fb0e08a9.root.origin;
  var_c409bd47fb98de51 = var_a9088049fb0e08a9.root.angles;

  switch (var_a9088049fb0e08a9.root.script_noteworthy) {
    case #"hash_c72c4d3743ed7daf":
      var_3e9b7e152bd13752 = 11;
      break;
    case #"hash_b1cf54afa7137f77":
      var_3e9b7e152bd13752 = 12;
      break;
    case #"hash_64c87649c671edc2":
      var_3e9b7e152bd13752 = 13;
      break;
    default:
      var_3e9b7e152bd13752 = 14;
      break;
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_873f70958c2da305", var_3e9b7e152bd13752);
  level utility::flag_set("hornet_mq_blocking_horse_ee");

  if(!utility::flag("mq_inv_locs_started")) {
    level utility::flag_set("mq_inv_locs_started");
  }

  level utility::flag_set("mq_inv_loc_active");
  level utility::flag_clear("hornet_mq_investigate_defend_ended");
  level.hornet_mq.var_a63e6a47e5784ca9 = spawnscriptable(%"hash_5749a765462049d6", var_2247e6478439d033, var_c409bd47fb98de51);
  level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("investigate", "on");
  level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("visual", "repaired");
  level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("audio", "investigate");
  level.hornet_mq.var_a63e6a47e5784ca9 thread function_363cad07761d477a(var_2247e6478439d033);
  var_7c9b4ed07446ab32 = utility::spawn_tag_origin(var_2247e6478439d033, (0, 0, 0));
  var_7c9b4ed07446ab32.health = 999999;
  var_7c9b4ed07446ab32.allowdeath = 0;
  var_7c9b4ed07446ab32 setCanDamage(1);
  var_7c9b4ed07446ab32 = zombie_attractor_manager::add_attractor(var_7c9b4ed07446ab32, 3, undefined, 1);
  zombie_attractor_manager::function_a2aab3762aaa055f(var_7c9b4ed07446ab32, var_2247e6478439d033 + (0, 0, 30), (32, 32, 32), var_c409bd47fb98de51);

  if(level.hornet_mq.var_f47b6e6966ed4cdf == 0) {
    level thread function_83c81d6af6932677(var_2247e6478439d033, [var_a9088049fb0e08a9.root.script_noteworthy], [["zombie_base", 4, 1], ["zombie_base_armored_light", 2, 1.5], ["zombie_base_armored_agni", 3, 3.5]], [["zombie_base", 7, 0.85], ["zombie_base_armored_light", 4, 1], ["zombie_base_armored_agni", 5, 2]]);
  } else if(level.hornet_mq.var_f47b6e6966ed4cdf == 1) {
    level thread function_83c81d6af6932677(var_2247e6478439d033, [var_a9088049fb0e08a9.root.script_noteworthy], [["zombie_base_armored_heavy", 2, 3], ["zombie_base_armored_light", 6, 1], ["zombie_hellhound", 1, 5]], [["zombie_base_armored_heavy", 4, 2], ["zombie_base_armored_light", 7, 1], ["zombie_hellhound", 2, 3]]);
  } else {
    level thread function_83c81d6af6932677(var_2247e6478439d033, [var_a9088049fb0e08a9.root.script_noteworthy], [["zombie_base", 6, 1], ["zombie_base_armored_light", 3, 1], ["zombie_base_armored_heavy", 2, 1]], [["zombie_base", 8, 0.5], ["zombie_base_armored_light", 4, 0.8], ["zombie_base_armored_heavy", 3, 1]]);
  }

  level function_ecc91637c2a6fbb1();
  time_elapsed = 0;
  step = 0.1;
  var_fb2f98f9e8f799fa = var_7c9b4ed07446ab32.source.health;
  num_hits = 0;

  while(time_elapsed <= 15) {
    if(level.hornet_mq.var_f47b6e6966ed4cdf + 1 >= 3 && time_elapsed > 5) {
      var_75247c60c985c835 = 1;
      break;
    }

    if(var_fb2f98f9e8f799fa != var_7c9b4ed07446ab32.source.health) {
      var_fb2f98f9e8f799fa = var_7c9b4ed07446ab32.source.health;
      level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("damage_audio", "hit");
      num_hits += 1;
    }

    if(var_7c9b4ed07446ab32.source.health <= 0 || num_hits >= 3) {
      var_3a7db1d265d18c10 = 1;
      break;
    }

    wait step;
    time_elapsed += step;
  }

  zombie_attractor_manager::remove_attractor(var_7c9b4ed07446ab32);

  if(!var_75247c60c985c835) {
    level utility::flag_set("hornet_mq_investigate_defend_ended");
  }

  level function_b8d00f1073273fa5(var_3a7db1d265d18c10, level.hornet_mq.var_a63e6a47e5784ca9, var_a9088049fb0e08a9);
}

function function_83c81d6af6932677(var_2247e6478439d033, var_1c8e72b84f32c5d5, var_54a5b18a6968f72, var_54032c0c91f8f352) {
  level endon(#"hornet_mq_investigate_defend_ended");
  search_radius = 950;
  var_586d08786c9e84f8 = level.players.size > 1 ? 1 : 0;
  var_c2232852fe3df305 = var_586d08786c9e84f8 ? 22 : 15;
  var_4db281afd81246b9 = getaiarrayinradius(var_2247e6478439d033, search_radius);

  if(var_4db281afd81246b9.size >= var_c2232852fe3df305) {
    return;
  }

  level.hornet_mq.var_2413fe7cedab8358 = [];
  var_289d532001cac3ee = var_586d08786c9e84f8 ? var_54032c0c91f8f352 : var_54a5b18a6968f72;

  foreach(var_5e422986322a015 in var_289d532001cac3ee) {
    childthread function_f41939f47420dd0a(var_1c8e72b84f32c5d5, var_5e422986322a015);
  }
}

function function_f41939f47420dd0a(var_1c8e72b84f32c5d5, var_5e422986322a015) {
  subclass = var_5e422986322a015[0];
  var_41c6343e425db0b = var_5e422986322a015[1];
  var_ca27f2becbe427c1 = var_5e422986322a015[2];
  var_16fef05b030f508c = {};
  var_16fef05b030f508c.var_93fec5f95fe6e89f = 20;
  var_16fef05b030f508c.var_241efc7b886a40e2 = "sprint";
  level.hornet_mq.var_2413fe7cedab8358[subclass] = 0;

  while(true) {
    if(level.hornet_mq.var_2413fe7cedab8358[subclass] >= var_41c6343e425db0b) {
      waitframe();
      continue;
    }

    for(var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"]); !var_d7b3a1f33b95bf77; var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"])) {
      waitframe();
    }

    zone = utility::array_random(var_1c8e72b84f32c5d5);
    zombie = function_89266a24d0006d65(subclass, zone, var_16fef05b030f508c);

    if(!isDefined(zombie)) {
      continue;
    }

    zombie.ignore_enemy_count = 1;
    level.hornet_mq.var_2413fe7cedab8358[subclass] += 1;
    zombie callback::add("on_zombie_ai_killed", &function_30249e89b49224ec);
    zombie.var_c990c4c145ba59b8 = 1;
    throttle::throttle_wait_in_queue(level.hornet_mq.throttle, zombie);
    wait var_ca27f2becbe427c1;
  }
}

function function_30249e89b49224ec(params) {
  if(!isDefined(level.hornet_mq.var_2413fe7cedab8358[self.subclass])) {
    return;
  }

  level.hornet_mq.var_2413fe7cedab8358[self.subclass] -= 1;
}

function function_abb896fecea8c018(origin) {
  wait 1;
  var_a3242f0633b3dd51 = getaiarrayinradius(origin, 1000);

  foreach(zom in var_a3242f0633b3dd51) {
    if(zom.var_c990c4c145ba59b8) {
      throttle::throttle_wait_in_queue(level.hornet_mq.throttle, zom);
      zom.forceannihilate = 1;
      zom.var_a13bed1ac47e1b2c = 1;
      zom zm_utility::function_5bbd540197e3fd(undefined, undefined, undefined, undefined, 0);
    }
  }
}

function function_b3fb3decd26dcf46(origin) {
  var_78ce88f2e7b25639 = getaiarrayinradius(origin, 800);
  var_78ce88f2e7b25639 = arrayremove(var_78ce88f2e7b25639, level.hornet_mq.var_2e12c4ae0b8318e4);

  foreach(zom in var_78ce88f2e7b25639) {
    throttle::throttle_wait_in_queue(level.hornet_mq.throttle, zom);

    if(!isalive(zom) || zom.magic_bullet_shield || zom.damageshield) {
      continue;
    }

    if(!zom.var_c990c4c145ba59b8) {
      zom zm_cleanup_manager::function_dd62e2042418b7e5();
    }

    zom.forceannihilate = 1;
    zom.var_a13bed1ac47e1b2c = 1;
    zom kill();
  }
}

function function_363cad07761d477a(var_c23a8cb334b43f16) {
  level endon(#"hash_190a8b66be92fff5");
  var_9fe0f1d6f77c7315 = 36;
  mover = utility::spawn_model("tag_origin", self.origin, self.angles);
  waitframe();

  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(mover)) {
    return;
  }

  if(isDefined(self.linkedparent)) {
    parent = self.linkedparent;
    utility::scriptable_clearparententity();
    parent delete();
  }

  level utility::flag_clear("hornet_mq_cup_movement_stopped");
  utility::scriptable_setparententity(mover);
  mover rotateYaw(2160, 3, 3);
  mover moveTo(self.origin + (0, 0, var_9fe0f1d6f77c7315), 3, 1, 0.5);
  mover waittill(#"movedone");
  move_dir = -1;

  while(true) {
    if(level utility::flag("hornet_mq_investigate_defend_ended")) {
      break;
    }

    mover movez(12 * move_dir, 2, 0.5, 0.5);
    mover rotateYaw(1440, 2);
    mover waittill(#"movedone");
    move_dir *= -1;
  }

  mover rotateYaw(2160, 3, 0, 3);
  mover moveTo(var_c23a8cb334b43f16, 3, 0.5, 1);
  mover waittill(#"movedone");
  level utility::flag_set("hornet_mq_cup_movement_stopped");
}

function function_b8d00f1073273fa5(var_3a7db1d265d18c10, var_1f64f52a3ddbc562, var_a9088049fb0e08a9) {
  level utility::flag_clear("mq_inv_loc_active");

  if(var_3a7db1d265d18c10) {
    level notify(#"hash_190a8b66be92fff5");
    level thread function_abb896fecea8c018(var_1f64f52a3ddbc562.origin);

    if(!level.hornet_mq.var_4f641d5d0ca98ee7.interact) {
      level function_2c94bcdee510f3a0();
    } else {
      level.hornet_mq.var_4f641d5d0ca98ee7.interact makeusable();
    }

    level.hornet_mq.var_c44feadec8f65180 = level function_11b2073d4c4e8310(var_1f64f52a3ddbc562);

    switch (var_a9088049fb0e08a9.root.script_noteworthy) {
      case #"hash_c72c4d3743ed7daf":
        var_3e9b7e152bd13752 = 21;
        break;
      case #"hash_b1cf54afa7137f77":
        var_3e9b7e152bd13752 = 22;
        break;
      case #"hash_64c87649c671edc2":
        var_3e9b7e152bd13752 = 23;
        break;
      default:
        var_3e9b7e152bd13752 = 24;
        break;
    }

    zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_873f70958c2da305", var_3e9b7e152bd13752);

    if(level.var_1e1564f4cf6aa674) {
      level utility::flag_clear("mq_step_22_complete");
      level utility::flag_clear("mq_inv_loc_succeeded");
      level function_ecc91637c2a6fbb1();
    }

    nearby_players = getplayersinradius(var_1f64f52a3ddbc562.origin, 600);
    level thread function_490cc449b7de9830([#"hash_ff07c5c74c393a8e", #"hash_ff07c4c74c3938db"], nearby_players, 0.5, 1);
    var_1f64f52a3ddbc562 utility::function_7c10ea82c1e305b8("fx", "break");
    waitframe();
    var_1f64f52a3ddbc562 freescriptable();
    var_a9088049fb0e08a9 makeusable();
    level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("investigate", "off");
    level utility::flag_clear("hornet_mq_blocking_horse_ee");
    return;
  }

  level utility::flag_set("mq_inv_loc_succeeded");
  level thread function_abb896fecea8c018(var_1f64f52a3ddbc562.origin);
  var_a9088049fb0e08a9.root.var_2389aa3c5f35b020 = 1;
  level.hornet_mq.var_f47b6e6966ed4cdf += 1;

  if(level.hornet_mq.var_f47b6e6966ed4cdf < 3) {
    switch (var_a9088049fb0e08a9.root.var_8133ea3bbadb0bc9) {
      case #"hash_4580372509891086":
        item = % "hash_58ee983cf15bea95";
        var_3e9b7e152bd13752 = 9;
        break;
      case #"hash_13894b2d73f9873f":
        item = % "hash_6d90e79d6ed53dc0";
        var_3e9b7e152bd13752 = 10;
        break;
      case #"hash_5b73f98f5259d72f":
        item = % "hash_1e3143f8a7c1e6c8";
        var_3e9b7e152bd13752 = 8;
        break;
    }

    var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
    var_181bfe57b6b9d727 = utility::function_5362640c80ccf9c5(var_181bfe57b6b9d727, var_3e9b7e152bd13752);
    level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_181bfe57b6b9d727);
    level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("investigate", "off");
    level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("visual", "item");
    end_pos = utility::drop_to_ground(var_a9088049fb0e08a9.root.var_7e57d95a5d4373e2.origin, 0);

    if(!isDefined(end_pos)) {
      end_pos = var_a9088049fb0e08a9.root.var_7e57d95a5d4373e2.origin - (0, 0, 48);
    }

    level function_8f370c37e2e751f2(var_1f64f52a3ddbc562.origin, end_pos, 0, 1, "sake_charge");
    item = level function_31ef760692440b42(item, var_a9088049fb0e08a9.root.var_7e57d95a5d4373e2.origin, var_a9088049fb0e08a9.root.var_7e57d95a5d4373e2.angles);
    var_6df218f21e8a57f9 = spawnscriptable(%"hash_4e68e6007d1b74b3", end_pos, (0, 0, 0));
    var_6df218f21e8a57f9 utility::function_7c10ea82c1e305b8("impact", "dust_impact");
    var_6df218f21e8a57f9 utility::delaycall(1, &freescriptable);
    level utility::flag_clear("hornet_mq_blocking_horse_ee");
  } else {
    level thread function_cb4ebbef4a10ab45(var_a9088049fb0e08a9, var_1f64f52a3ddbc562);
  }

  level function_3582825f5c626855();
  level utility::flag_wait("hornet_mq_cup_movement_stopped");

  if(!level utility::flag("mq_step_25_complete")) {
    if(level zm_quest::function_b0a5181ebe7bb905()) {
      var_1f64f52a3ddbc562 utility::function_7c10ea82c1e305b8("usable", "enabled_pickup_guide");
    } else {
      var_1f64f52a3ddbc562 utility::function_7c10ea82c1e305b8("usable", "enabled_pickup_standard");
    }
  }

  level.hornet_mq.var_77d7699f5e479e45 = [var_1f64f52a3ddbc562, item];
  level function_ecc91637c2a6fbb1();
}

function function_cb4ebbef4a10ab45(var_a9088049fb0e08a9, var_1f64f52a3ddbc562) {
  level endon(#"game_ended");
  level.hornet_mq.var_71ac555879808712 = {};
  level.hornet_mq.var_71ac555879808712.var_8133ea3bbadb0bc9 = var_a9088049fb0e08a9.root.var_8133ea3bbadb0bc9;
  var_8fc519a950fbad60 = {};
  var_8fc519a950fbad60.root = structcopy(var_a9088049fb0e08a9.root, 1);
  level.hornet_mq.var_30278ba7270a73e2 = var_8fc519a950fbad60;
  level utility::flag_set("mq_step_25_complete");
  var_5062251c0b2ec7bd = 30;
  time_elapsed = 0;
  var_b53c799cdd5f52a9 = 32400;
  var_2883e8a586d0f079 = 52900;

  while(true) {
    if(isDefined(level.hornet_mq.var_2e12c4ae0b8318e4)) {
      var_cb55529c0f61fa1c = distance2dsquared(level.hornet_mq.var_2e12c4ae0b8318e4.origin, var_a9088049fb0e08a9.root.var_7e57d95a5d4373e2.origin);

      if(var_cb55529c0f61fa1c <= var_2883e8a586d0f079 && !level utility::flag("hornet_mq_hellhound_chase_zoms_cleared")) {
        level utility::flag_set("hornet_mq_hellhound_chase_zoms_cleared");
        level thread function_b3fb3decd26dcf46(var_a9088049fb0e08a9.root.var_7e57d95a5d4373e2.origin);
      }

      if(var_cb55529c0f61fa1c <= var_b53c799cdd5f52a9) {
        break;
      }
    } else if(time_elapsed >= var_5062251c0b2ec7bd) {
      break;
    }

    waitframe();
    time_elapsed += level.framedurationseconds;
  }

  var_949e8d3f75cd709f = var_1f64f52a3ddbc562.origin;
  level utility::flag_set("hornet_mq_investigate_defend_ended");
  level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("investigate", "off");
  level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("visual", "repaired");
  end_pos = var_a9088049fb0e08a9.root.var_7e57d95a5d4373e2.origin;
  bolt = spawnscriptable(%"hash_4e68e6007d1b74b3", var_1f64f52a3ddbc562.origin, var_1f64f52a3ddbc562.angles);
  bolt utility::function_7c10ea82c1e305b8("visual", "sake_charge");
  var_cd93cfd943ef2243 = utility::spawn_model("tag_origin", var_1f64f52a3ddbc562.origin, var_1f64f52a3ddbc562.angles);
  bolt utility::scriptable_setparententity(var_cd93cfd943ef2243);
  step = level.framedurationseconds;
  speed = 10;

  while(true) {
    if(!isDefined(level.hornet_mq.var_2e12c4ae0b8318e4)) {
      switch (level.hornet_mq.var_71ac555879808712.var_8133ea3bbadb0bc9) {
        case #"hash_4580372509891086":
          item = % "hash_58ee983cf15bea95";
          var_46d396204d211489 = 11;
          break;
        case #"hash_13894b2d73f9873f":
          item = % "hash_6d90e79d6ed53dc0";
          var_46d396204d211489 = 9;
          break;
        case #"hash_5b73f98f5259d72f":
          item = % "hash_1e3143f8a7c1e6c8";
          var_46d396204d211489 = 10;
          break;
      }

      var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a") ?? 0;

      if(!utility::function_e98a690ce7443031(var_bf79654b8635e648, var_46d396204d211489)) {
        level.hornet_mq.var_14e2b5af3f8ececf = level function_31ef760692440b42(item, var_cd93cfd943ef2243.origin, (0, 0, 0));
      }

      break;
    }

    if(distance2dsquared(var_cd93cfd943ef2243.origin, end_pos) <= 400) {
      if(isalive(level.hornet_mq.var_2e12c4ae0b8318e4) && level.hornet_mq.var_2e12c4ae0b8318e4.subclass == "zombie_hellhound") {
        target_pos = level.hornet_mq.var_2e12c4ae0b8318e4 gettagorigin("tag_mouth_fx");
      }
    } else {
      target_pos = end_pos + (0, 0, 30);
    }

    var_ee31e5aa408faa2c = vectorNormalize(target_pos - var_cd93cfd943ef2243.origin);

    if(distance2dsquared(var_cd93cfd943ef2243.origin, target_pos) <= 225) {
      break;
    }

    if(level.hornet_mq.var_2e12c4ae0b8318e4.var_2306902cce331139) {
      break;
    }

    new_pos = var_cd93cfd943ef2243.origin + var_ee31e5aa408faa2c * speed;
    var_cd93cfd943ef2243 moveTo(new_pos, step);
    wait step;
  }

  bolt freescriptable();
  var_cd93cfd943ef2243 delete();
  level utility::flag_set("hornet_mq_hellhound_took_ev");
  nearby_players = getplayersinradius(var_949e8d3f75cd709f, 2000);
  level musicbank_utility::function_5aca66c390aa347d(nearby_players, #"hash_ca85e44b90264bbb");
  level thread function_abb896fecea8c018(var_949e8d3f75cd709f);
  level function_3582825f5c626855();
  level utility::flag_wait("hornet_mq_cup_movement_stopped");
  level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("investigate", "off");
}

function function_1f6368d1ce37b0a2(var_d68de419ef6cc2da) {
  level utility::flag_set("hornet_mq_blocking_horse_ee");

  if(!isDefined(var_d68de419ef6cc2da)) {
    var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;

    if(utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 11)) {
      var_fa2f112f6c745733 = "zone_main_keep_wall_jump_zone_02";
    } else if(utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 12)) {
      var_fa2f112f6c745733 = "zone_main_keep_2nd_floor_c";
    } else if(utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 13)) {
      var_fa2f112f6c745733 = "zone_broken_turrets_d";
    } else {
      var_fa2f112f6c745733 = "zone_main_keep_wall_jump_zone_02";
    }

    var_19ecd127e457b4cd = utility::getStructArray("mq_inves_loc", "targetname");

    foreach(loc in var_19ecd127e457b4cd) {
      if(loc.script_noteworthy == var_fa2f112f6c745733) {
        loc.var_2389aa3c5f35b020 = 1;
        loc.var_7e57d95a5d4373e2 = utility::getStruct(loc.target, "targetname");
        loc.zone = loc.script_noteworthy;
        loc.var_8133ea3bbadb0bc9 = loc.var_7e57d95a5d4373e2.script_noteworthy;
        target_loc = loc;
        break;
      }
    }

    var_d68de419ef6cc2da = {};
    var_d68de419ef6cc2da.root = target_loc;
  }

  if(!(isDefined(level.hornet_mq.var_71ac555879808712) && isDefined(level.hornet_mq.var_71ac555879808712.item) && isDefined(level.hornet_mq.var_71ac555879808712.item_ref))) {
    switch (var_d68de419ef6cc2da.root.var_8133ea3bbadb0bc9) {
      case #"hash_4580372509891086":
        item = % "hash_58ee983cf15bea95";
        var_b6c2602c34edf875 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
        var_b6c2602c34edf875 = utility::function_5362640c80ccf9c5(var_b6c2602c34edf875, 12);
        level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_b6c2602c34edf875);
        break;
      case #"hash_13894b2d73f9873f":
        item = % "hash_6d90e79d6ed53dc0";
        var_b6c2602c34edf875 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
        var_b6c2602c34edf875 = utility::function_5362640c80ccf9c5(var_b6c2602c34edf875, 13);
        level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_b6c2602c34edf875);
        break;
      case #"hash_5b73f98f5259d72f":
        item = % "hash_1e3143f8a7c1e6c8";
        var_b6c2602c34edf875 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
        var_b6c2602c34edf875 = utility::function_5362640c80ccf9c5(var_b6c2602c34edf875, 11);
        level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_b6c2602c34edf875);
        break;
    }

    level.hornet_mq.var_71ac555879808712 = {};
    level.hornet_mq.var_71ac555879808712.var_8133ea3bbadb0bc9 = var_d68de419ef6cc2da.root.var_8133ea3bbadb0bc9;
    level.hornet_mq.var_71ac555879808712.item_ref = item;
  }

  Hellhound = function_604997e8573b2e9c(var_d68de419ef6cc2da);

  if(isDefined(Hellhound.var_3b1538350890a758)) {
    Hellhound zombie_attractor_manager::function_dcfb4c31f1d97cd2(Hellhound.var_3b1538350890a758);
  }

  var_dc0f3c5d3599f876 = {};
  var_dc0f3c5d3599f876.origin = var_d68de419ef6cc2da.root.var_7e57d95a5d4373e2.origin;
  var_dc0f3c5d3599f876.target = utility::getStruct(var_d68de419ef6cc2da.root.var_7e57d95a5d4373e2.target, "targetname");
  Hellhound.var_27472e4f60f340a6 = Hellhound zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_dc0f3c5d3599f876, 3, undefined, 0);
  Hellhound.var_27472e4f60f340a6.target = var_dc0f3c5d3599f876.target;

  sphere(var_dc0f3c5d3599f876.origin, 15, (1, 1, 1), 0, 9999);

  Hellhound thread function_6fed6f2a9876146f();
}

function function_604997e8573b2e9c(var_d68de419ef6cc2da) {
  switch (var_d68de419ef6cc2da.root.var_8133ea3bbadb0bc9) {
    case #"hash_4580372509891086":
      var_b6c2602c34edf875 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
      var_b6c2602c34edf875 = utility::function_5362640c80ccf9c5(var_b6c2602c34edf875, 12);
      level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_b6c2602c34edf875);
      break;
    case #"hash_13894b2d73f9873f":
      var_b6c2602c34edf875 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
      var_b6c2602c34edf875 = utility::function_5362640c80ccf9c5(var_b6c2602c34edf875, 13);
      level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_b6c2602c34edf875);
      break;
    case #"hash_5b73f98f5259d72f":
      var_b6c2602c34edf875 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
      var_b6c2602c34edf875 = utility::function_5362640c80ccf9c5(var_b6c2602c34edf875, 11);
      level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_b6c2602c34edf875);
      break;
  }

  [spawner] = utility::function_b7f3d374aa10aa51("spawn_loc_hh", "script_noteworthy", var_d68de419ef6cc2da.root.origin, 600);
  var_81780e0ae227b9cf = spawnscriptable("scriptable_zombie_hellhound_spawn", spawner.origin + (0, 0, 48), spawner.angles);
  var_81780e0ae227b9cf utility::function_7c10ea82c1e305b8("spawn_fx", "spawn_loop");
  wait 1.5;

  if(isDefined(level.hornet_mq.var_a63e6a47e5784ca9)) {
    level.hornet_mq.var_a63e6a47e5784ca9 utility::function_7c10ea82c1e305b8("investigate", "off");
  }

  for(var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"]); !var_d7b3a1f33b95bf77; var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"])) {
    waitframe();
  }

  var_82a9e1b3da572654 = {
    #var_d52edc180edbc2fd: 1
  };
  level.hornet_mq.var_2e12c4ae0b8318e4 = function_89266a24d0006d65("sat_spawner_zombie_hellhound_zm_hornet_mq", spawner, var_82a9e1b3da572654);
  level.hornet_mq.var_2e12c4ae0b8318e4 thread function_8d94f35f67792b5e();
  playsoundatpos(spawner.origin, #"hash_eb9a64f1e34e8174");
  level thread function_126ac7d38df52177(var_d68de419ef6cc2da);
  var_81780e0ae227b9cf freescriptable();
  level.hornet_mq.var_2e12c4ae0b8318e4 function_afbc854c30f3e5fe("all_enabled");

  if(isDefined(level.hornet_mq.var_2e12c4ae0b8318e4)) {
    level.hornet_mq.var_2e12c4ae0b8318e4 zombie_utils::function_a8ce00e0448cb6f0("sprint", "mq_hh_chase_ref", 6);
  }

  level.hornet_mq.var_2e12c4ae0b8318e4 callback::add("on_zombie_ai_killed", &function_1bec6259b57d386d);
  return level.hornet_mq.var_2e12c4ae0b8318e4;
}

function function_8d94f35f67792b5e() {
  self endon(#"death");
  wait 5;

  while(true) {
    self playsoundonmovingent(#"hash_b46a80a93534203b");
    wait randomintrange(4, 8);
  }
}

function function_afbc854c30f3e5fe(var_a87354f3920a36ff) {
  if(var_a87354f3920a36ff == "all_enabled") {
    val::set("mq_hh_chase_ref", "ammomod_immune", 1);
    val::set("mq_hh_chase_ref", "damage", 0);
    val::set("mq_hh_chase_ref", "death", 0);
    val::set("mq_hh_chase_ref", "allow_secondary_attack_damage", 0);
    val::set("mq_hh_chase_ref", "show_healthbar", 0);
    self.var_190f8e8daa83f8c = 1;
    self.var_a8fa61d92872fc74 = 1;
    val::set("mq_hh_chase_ref", "ignore_cleanup", 1);
    val::set("mq_hh_chase_ref", "allow_brot", 0);
    val::set("mq_hh_chase_ref", "stunned", 0);
    val::set("mq_hh_chase_ref", "disallow_stun", 1);
    val::set("mq_hh_chase_ref", "allow_haywire", 0);
    return;
  }

  if(var_a87354f3920a36ff == "spawn_disabled") {
    val::reset("mq_hh_chase_ref", "ammomod_immune");
    val::reset("mq_hh_chase_ref", "damage");
    val::reset("mq_hh_chase_ref", "death");
    val::reset("mq_hh_chase_ref", "allow_secondary_attack_damage");
    val::reset("mq_hh_chase_ref", "show_healthbar");
    val::reset("mq_hh_chase_ref", "stunned");
    val::reset("mq_hh_chase_ref", "disallow_stun");
    val::reset("mq_hh_chase_ref", "allow_haywire");
    self.var_190f8e8daa83f8c = 0;
    return;
  }

  val::reset_all("mq_hh_chase_ref");
  self.var_190f8e8daa83f8c = 1;
  self.var_a8fa61d92872fc74 = 0;
}

function function_126ac7d38df52177(var_d68de419ef6cc2da) {
  level.hornet_mq.var_2e12c4ae0b8318e4 endon(#"death");
  level utility::waittill_any_timeout(15, "hornet_mq_hellhound_took_ev");
  level.hornet_mq.var_71ac555879808712.item = level function_31ef760692440b42(level.hornet_mq.var_71ac555879808712.item_ref, var_d68de419ef6cc2da.root.var_7e57d95a5d4373e2.origin - (0, 0, 30), var_d68de419ef6cc2da.root.var_7e57d95a5d4373e2.angles);
  level.hornet_mq.var_71ac555879808712.item function_7653c765b6c7b815();
  level.hornet_mq.var_2e12c4ae0b8318e4.trail = spawnscriptable(%"hash_4e68e6007d1b74b3", level.hornet_mq.var_71ac555879808712.item.origin, level.hornet_mq.var_71ac555879808712.item.angles);
  level.hornet_mq.var_2e12c4ae0b8318e4.trail utility::function_7c10ea82c1e305b8("visual", "hellhound_ev_trail");
  mover = utility::spawn_model("tag_origin", level.hornet_mq.var_71ac555879808712.item.origin, level.hornet_mq.var_71ac555879808712.item.angles);
  waitframe();
  level.hornet_mq.var_71ac555879808712.item utility::scriptable_setparententity(mover);
  level.hornet_mq.var_2e12c4ae0b8318e4.trail utility::scriptable_setparententity(mover);
  var_dace038808bd4c86 = getdvarfloat(@ "hash_a32ba081ab85fbb6", 12);
  var_dace048808bd4eb9 = getdvarfloat(@ "hash_a32ba181ab85fde9", -3);
  var_dace018808bd4820 = getdvarfloat(@ "hash_a32b9e81ab85f750", -3.5);
  var_670ab9850058f675 = 0;
  var_670ab8850058f442 = 90;
  var_670ab7850058f20f = 0;

  if(level.hornet_mq.var_71ac555879808712.item_ref == % "hash_1e3143f8a7c1e6c8") {
    var_670ab9850058f675 = 90;
    var_670ab8850058f442 = 0;
  }

  mover linkTo(level.hornet_mq.var_2e12c4ae0b8318e4, "j_head", (var_dace038808bd4c86, var_dace048808bd4eb9, var_dace018808bd4820), (var_670ab9850058f675, var_670ab8850058f442, var_670ab7850058f20f));
  level.hornet_mq.var_2e12c4ae0b8318e4 playsoundonmovingent(#"hash_ef2bcdd65d6acb3f");
  level.hornet_mq.var_2e12c4ae0b8318e4 utility::function_7c10ea82c1e305b8("hornet_mq_carrying_ev", "on");
  nearby_players = getplayersinradius(level.hornet_mq.var_2e12c4ae0b8318e4.origin, 600);

  if(nearby_players.size < 1) {
    return;
  }

  foreach(player in nearby_players) {
    if(player zm_vo::function_c8eac744bb525580()) {
      selected_player = player;
      break;
    }
  }

  if(!isDefined(selected_player)) {
    selected_player = nearby_players[0];
  }

  selected_player thread function_2a6deff157d1165a(#"hash_7436068fd46e90ea", #"bc_flavor_player_negative", 0.5);
}

function function_6fed6f2a9876146f() {
  self endon(#"death");
  level endon(#"game_ended");
  var_c7b8289e9b333354 = 0;
  var_a3e361b7d1abf729 = 0;

  while(true) {
    if(!(isDefined(self.origin) && isDefined(self.var_27472e4f60f340a6.source.origin))) {
      return;
    }

    if(var_a3e361b7d1abf729) {
      self.var_2306902cce331139 = 1;
      var_dc0f3c5d3599f876 = {};
      var_dc0f3c5d3599f876.var_fbfa9a9e1c0cb3ae = self.var_27472e4f60f340a6.target;
      var_dc0f3c5d3599f876.origin = var_dc0f3c5d3599f876.var_fbfa9a9e1c0cb3ae.origin;
      var_dc0f3c5d3599f876.target = utility::getStruct(var_dc0f3c5d3599f876.var_fbfa9a9e1c0cb3ae.target, "targetname");

      if(isDefined(self.var_27472e4f60f340a6)) {
        zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_27472e4f60f340a6);
      }

      self.var_27472e4f60f340a6 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_dc0f3c5d3599f876, 3, undefined, 0);
      self.var_27472e4f60f340a6.target = var_dc0f3c5d3599f876.target;
      var_a3e361b7d1abf729 = 0;

      sphere(var_dc0f3c5d3599f876.origin, 15, (1, 1, 1), 0, 9999);
    }

    if(distancesquared(self.origin, self.var_27472e4f60f340a6.source.origin) < 1225) {
      var_a3e361b7d1abf729 = 1;
      waitframe();
      continue;
    }

    if(!var_c7b8289e9b333354) {
      var_c7b8289e9b333354 = 1;
      level function_ecc91637c2a6fbb1();
      utility::delaythreadendon(7, "death", &function_afbc854c30f3e5fe, "spawn_disabled");
    }

    wait 0.1;
  }
}

function function_1bec6259b57d386d(params) {
  if(isDefined(level.hornet_mq.var_71ac555879808712.item.linkedparent)) {
    level.hornet_mq.var_71ac555879808712.item.linkedparent delete();
  }

  if(isDefined(level.hornet_mq.var_71ac555879808712.item)) {
    level.hornet_mq.var_71ac555879808712.item freescriptable();
  }

  if(isDefined(level.hornet_mq.var_2e12c4ae0b8318e4.trail)) {
    level.hornet_mq.var_2e12c4ae0b8318e4.trail freescriptable();
  }

  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"hash_ca85e44b90264bbb");

  switch (level.hornet_mq.var_71ac555879808712.var_8133ea3bbadb0bc9) {
    case #"hash_4580372509891086":
      item = % "hash_58ee983cf15bea95";
      var_46d396204d211489 = 11;
      break;
    case #"hash_13894b2d73f9873f":
      item = % "hash_6d90e79d6ed53dc0";
      var_46d396204d211489 = 9;
      break;
    case #"hash_5b73f98f5259d72f":
      item = % "hash_1e3143f8a7c1e6c8";
      var_46d396204d211489 = 10;
      break;
  }

  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a") ?? 0;

  if(!utility::function_e98a690ce7443031(var_bf79654b8635e648, var_46d396204d211489)) {
    level.hornet_mq.var_14e2b5af3f8ececf = level function_31ef760692440b42(item, self.origin + (0, 0, 16), (0, 0, 0));
  }

  level utility::flag_clear("hornet_mq_blocking_horse_ee");
  level function_ecc91637c2a6fbb1();
}

function function_c09fe1a868d0af4f() {
  level endon(#"game_ended");
  wait 2;
  earthquake_center = utility::getStruct("mq_oyo_trans_loc", "targetname");
  earthquake(0.3, 6, earthquake_center.origin, 5200);
  playsoundatpos(earthquake_center.origin, #"hash_300f0055eb4d4331");
  wait 2;
  level thread function_b5fcf3a36fd29070();
}

function function_b5fcf3a36fd29070(var_f4b855dc0b3f1d91 = 0) {
  level endon(#"game_ended");
  level function_d5d26bbe09d20721();
  debris = getEnt("mq_cl_debris", #targetname);
  var_5c0c252557a35c70 = getEnt("sat_zm_jap_broken_stones_col", #targetname);
  activateworldevent("we_rubble_settle");

  if(!var_f4b855dc0b3f1d91) {
    level.hornet_mq.clock.mdl thread utility::do_jitter(0.75, 1.5, 0, 0.5, 1);
    level.hornet_mq.clock.mdl.origin = (level.hornet_mq.clock.mdl.origin[0], level.hornet_mq.clock.mdl.origin[1], level.hornet_mq.clock.mdl.origin[2] - 15);
    level.hornet_mq.clock.hand.origin = (level.hornet_mq.clock.hand.origin[0], level.hornet_mq.clock.hand.origin[1], level.hornet_mq.clock.hand.origin[2] - 15);
    level.hornet_mq.clock.mdl movez(15, 0.75, 0, 0.5);
    level.hornet_mq.clock.hand movez(15, 0.75, 0.5);
    goal_pos = debris.origin - (0, 0, 108);
    playsoundatpos(debris.origin, "evt_mq_debris_settle");
    debris moveTo(goal_pos, 3, 3);
    debris waittill(#"movedone");
  }

  if(isDefined(debris)) {
    debris delete();
  }

  if(isDefined(var_5c0c252557a35c70)) {
    var_5c0c252557a35c70 delete();
  }

  if(level.var_1e1564f4cf6aa674) {
    level utility::flag_wait_any("mq_directed_revealed_screen_loc", "mq_directed_revealed_screen_loc_a", "mq_directed_revealed_screen_loc_b", "mq_directed_revealed_screen_loc_c");
    level function_ecc91637c2a6fbb1();
  }

  level.hornet_mq.clock.interact makeusable();
}

function function_a444c7e83d38b1a0(player) {
  level endon(#"game_ended");
  self makeunusable();
  level utility::flag_set("hornet_mq_clock_animating");

  if(level utility::flag("mq_step_30_complete")) {
    return;
  }

  if(level.var_1e1564f4cf6aa674) {
    level thread function_a0081e4637a77dc2();
  }

  if(!isDefined(level.hornet_mq.clock.var_b5414513c717c917)) {
    level.hornet_mq.clock.var_b5414513c717c917 = 1;
    player utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_hornet_artifact_5");
    namespace_132acff499720d13::function_d11710ad763796d7("ar_sec2");

    if(level.hornet_mq.var_f5ccb123516bb648) {
      currround = zm_round_logic::function_c00961f92fc28240();

      if(currround >= 997) {
        if(namespace_132acff499720d13::function_88712c1ecdd86a0f("ar_sec2")) {
          namespace_132acff499720d13::function_8c0bf06dd299f021();
          namespace_132acff499720d13::function_52f7e142e34bc386(999);
          level zm_round_spawning::function_9fd9e12523021d1d(level.hornet_mq.var_f5ccb123516bb648, 999);
        } else {
          level thread function_e78b04526b14e29d();
        }
      } else if(namespace_132acff499720d13::function_88712c1ecdd86a0f("ar_sec2")) {
        if(abs(level.hornet_mq.var_f5ccb123516bb648 - currround) <= 1) {
          var_8a85a2e511a669e2 = currround + 2;
        } else {
          var_8a85a2e511a669e2 = currround + 1;
        }

        namespace_132acff499720d13::function_8c0bf06dd299f021();
        namespace_132acff499720d13::function_52f7e142e34bc386(var_8a85a2e511a669e2);
        level zm_round_spawning::function_9fd9e12523021d1d(level.hornet_mq.var_f5ccb123516bb648, var_8a85a2e511a669e2);
      }

      if(zm_quest::function_b0a5181ebe7bb905()) {
        if(namespace_132acff499720d13::function_88712c1ecdd86a0f("ar_sec2")) {
          if(var_8a85a2e511a669e2 && var_8a85a2e511a669e2 > 15) {
            namespace_132acff499720d13::function_8c0bf06dd299f021();
            namespace_132acff499720d13::function_52f7e142e34bc386(15);
            level zm_round_spawning::function_9fd9e12523021d1d(var_8a85a2e511a669e2, 15);
          }
        } else {
          level thread function_e78b04526b14e29d(15);
        }
      }
    }

    level.hornet_mq.clock.mdl utility::function_7c10ea82c1e305b8("clock_fx", "clock_activate");
    earthquake(0.2, 1.5, level.hornet_mq.clock.mdl.origin, 150);
    playrumbleonposition("low_highfreq", level.hornet_mq.clock.mdl.origin);
    affected_players = function_d63fe6a4c08ba6f5(level.hornet_mq.clock.mdl.origin - (0, 0, 32), 85, 96);

    foreach(var_12715c4ca5eaa316 in affected_players) {
      var_a160ade2cb0107d4 = var_12715c4ca5eaa316.origin - level.hornet_mq.clock.mdl.origin - (0, 0, 32);
      var_12715c4ca5eaa316 knockback(var_a160ade2cb0107d4, 275, 1);
    }

    level thread function_fbc84be173293c74(player, self.origin);
    wait 3;
    level function_d40215239bfba47c();
    level utility::flag_set("mq_step_29_complete");
    wait 0.5;
    level function_ecc91637c2a6fbb1();
  }

  if(function_6d2b9cfdd36913a()) {
    level thread function_fc8781d91a9a4387();
    return;
  }

  level function_daab3ab588c846e7(level.hornet_mq.clock.sequence);
  level utility::flag_clear("hornet_mq_clock_animating");
  self makeusable();
}

function function_9e91760ae5c27eee(usable, player) {
  if(level.var_1e1564f4cf6aa674 && !level utility::flag("hornet_mq_clock_animating")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_CLOCK_PROMPT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_fbc84be173293c74(player, var_90c525dd8ce16b7) {
  player function_2a6deff157d1165a(#"hash_9fec461cb7bc938b", #"hash_5212ed7ec42f115a", 0.5);
  nearby_players = getplayersinradius(var_90c525dd8ce16b7, 600);
  level thread function_490cc449b7de9830([#"hash_98be93493c023b21", #"hash_98be90493c023608"], nearby_players, 1, 1);
}

function function_a0081e4637a77dc2() {
  self notify(#"hash_9410f8b913514823");
  self endon(#"hash_9410f8b913514823");
  level waittill(#"hash_4ec37258f8cf095d");
  wait 1;
  level function_ecc91637c2a6fbb1();
}

function function_df8931e58abea5dd() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");

  if(level utility::flag("mq_step_30_complete")) {
    return;
  }

  waitframe();
  namespace_132acff499720d13::function_d11710ad763796d7("ar_sec2");

  if(level.hornet_mq.var_f5ccb123516bb648) {
    currround = zm_round_logic::function_c00961f92fc28240();

    if(currround >= 997) {
      if(namespace_132acff499720d13::function_88712c1ecdd86a0f("ar_sec2")) {
        namespace_132acff499720d13::function_8c0bf06dd299f021();
        namespace_132acff499720d13::function_52f7e142e34bc386(999);
        level zm_round_spawning::function_9fd9e12523021d1d(level.hornet_mq.var_f5ccb123516bb648, 999);
      } else {
        level thread function_e78b04526b14e29d();
      }
    } else if(namespace_132acff499720d13::function_88712c1ecdd86a0f("ar_sec2")) {
      if(abs(level.hornet_mq.var_f5ccb123516bb648 - currround) <= 1) {
        var_8a85a2e511a669e2 = currround + 2;
      } else {
        var_8a85a2e511a669e2 = currround + 1;
      }

      namespace_132acff499720d13::function_8c0bf06dd299f021();
      namespace_132acff499720d13::function_52f7e142e34bc386(var_8a85a2e511a669e2);
      level zm_round_spawning::function_9fd9e12523021d1d(level.hornet_mq.var_f5ccb123516bb648, var_8a85a2e511a669e2);
    }

    if(zm_quest::function_b0a5181ebe7bb905()) {
      if(namespace_132acff499720d13::function_88712c1ecdd86a0f("ar_sec2")) {
        if(var_8a85a2e511a669e2 && var_8a85a2e511a669e2 > 15) {
          namespace_132acff499720d13::function_8c0bf06dd299f021();
          namespace_132acff499720d13::function_52f7e142e34bc386(15);
          level zm_round_spawning::function_9fd9e12523021d1d(var_8a85a2e511a669e2, 15);
        }
      } else {
        level thread function_e78b04526b14e29d(15);
      }
    }
  }

  level function_d40215239bfba47c();
}

function private function_e78b04526b14e29d(var_f5ccb123516bb648 = 999) {
  level endon(#"game_ended");

  while(!namespace_132acff499720d13::function_88712c1ecdd86a0f("ar_sec2")) {
    level waittill(#"on_round_start");
  }

  namespace_132acff499720d13::function_8c0bf06dd299f021();
  namespace_132acff499720d13::function_52f7e142e34bc386(var_f5ccb123516bb648);
  level zm_round_spawning::function_9fd9e12523021d1d(level.hornet_mq.var_f5ccb123516bb648, var_f5ccb123516bb648);
}

function function_d5d26bbe09d20721() {
  if(isDefined(level.hornet_mq.clock)) {
    return;
  }

  level.hornet_mq.clock = {};
  level.hornet_mq.clock.mdl = getEnt("sat_zm_lantern_clock", #targetname);
  level.hornet_mq.clock.var_7795c7cfcbc7c492 = level.hornet_mq.clock.mdl gettagorigin("tag_dial_1_fx");
  level.hornet_mq.clock.original_angles = level.hornet_mq.clock.mdl gettagangles("tag_dial_1_fx");
  level.hornet_mq.clock.var_7795c7cfcbc7c492 += vectorNormalize(anglesToForward(level.hornet_mq.clock.original_angles) * 0.2);
  level.hornet_mq.clock.var_bc853211dbc105d7 = 1;
  level.hornet_mq.clock.hand = utility::spawn_model(%"hash_764c5314506f9704", level.hornet_mq.clock.var_7795c7cfcbc7c492, level.hornet_mq.clock.original_angles);
  level utility::flag_set("mq_step_28_complete");
  var_5aee6f8fc7be1ab9 = utility::getStruct("mq_cl_interact_loc", "targetname");
  level.hornet_mq.clock.interact = interaction::register_interact(var_5aee6f8fc7be1ab9.origin, 80, &function_a444c7e83d38b1a0, &function_9e91760ae5c27eee);
  level.hornet_mq.clock.interact makeunusable();
  level utility::flag_set("hornet_mq_lantern_clock_setup_complete");
}

function function_d40215239bfba47c() {
  var_64ab63766f4992a9 = [1, 2, 3, 4, 5, 6];
  var_83a1fa93e2318d67 = [randomintrange(1, var_64ab63766f4992a9.size + 1), randomintrange(1, var_64ab63766f4992a9.size + 1)];

  for(i = 0; i < var_64ab63766f4992a9.size; i++) {
    if(arraycontains(var_83a1fa93e2318d67, i + 1)) {
      var_4572f0c3e9ef532 = [];
      var_4572f0c3e9ef532 = arraycopy(var_64ab63766f4992a9);
      var_4572f0c3e9ef532[var_64ab63766f4992a9[i]] = undefined;

      if(isint(var_64ab63766f4992a9[i])) {
        function_cdc669dbc8ea2101(var_4572f0c3e9ef532);
      }

      var_64ab63766f4992a9[i] = utility::array_random(var_4572f0c3e9ef532);
    }
  }

  var_ee2123f650d8ff8d = [0, 0, 0, 0, 0, 0, 0];
  var_64e6e13f5d1d66a2 = [];

  foreach(var_4482ce03794abbb2 in [1, 2, 3, 4, 5, 6]) {
    for(i = 0; i < var_64ab63766f4992a9.size; i++) {
      if(var_64ab63766f4992a9[i] == var_4482ce03794abbb2) {
        var_ee2123f650d8ff8d[var_4482ce03794abbb2] += 1;

        if(var_ee2123f650d8ff8d[var_4482ce03794abbb2] > 2) {
          var_64e6e13f5d1d66a2[var_64e6e13f5d1d66a2.size] = i;
        }
      }
    }
  }

  foreach(banner in var_64e6e13f5d1d66a2) {
    if(var_64ab63766f4992a9[banner] < 6) {
      var_64ab63766f4992a9[banner] += 1;
      continue;
    }

    var_64ab63766f4992a9[banner] -= 1;
  }

  level.hornet_mq.clock.var_33fb16a4e407766e = arraycopy(var_64ab63766f4992a9);
  var_1c62895b1fc3aceb = var_64ab63766f4992a9;
  var_cbfe765ba10b2b2b = [];
  var_cbfe765ba10b2b2b[0] = var_1c62895b1fc3aceb[0];
  var_1c62895b1fc3aceb[0] = undefined;

  if(isint(0)) {
    function_cdc669dbc8ea2101(var_1c62895b1fc3aceb);
  }

  for(i = var_cbfe765ba10b2b2b.size; i < 4; i++) {
    var_b75ba4623f92b759 = randomintrange(0, var_1c62895b1fc3aceb.size - 1);
    var_cbfe765ba10b2b2b[i] = var_1c62895b1fc3aceb[var_b75ba4623f92b759];
    var_1c62895b1fc3aceb[var_b75ba4623f92b759] = undefined;

    if(isint(var_b75ba4623f92b759)) {
      function_cdc669dbc8ea2101(var_1c62895b1fc3aceb);
    }
  }

  var_59bf2ad5753f0339 = [];
  i = 0;

  while(i < var_cbfe765ba10b2b2b.size) {
    sum = var_cbfe765ba10b2b2b[i] + var_cbfe765ba10b2b2b[i + 1];
    var_59bf2ad5753f0339[var_59bf2ad5753f0339.size] = sum;
    i += 2;
  }

  sequence = arraycombine(var_1c62895b1fc3aceb, var_59bf2ad5753f0339);
  sequence = arrayrandomize(sequence);
  level.hornet_mq.clock.sequence = sequence;
  level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e = arrayrandomize(level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e);

  for(i = 0; i < level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e.size; i++) {
    level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e[i].var_f9a9bc85e9ee6c26 utility::function_7c10ea82c1e305b8("visual", string(i + 1));
  }
}

function function_daab3ab588c846e7(var_81356de851c8f173) {
  level endon(#"game_ended");

  foreach(num in var_81356de851c8f173) {
    goal_angles = num * 30;
    goal_angles *= -1;
    angle_delta = goal_angles - level.hornet_mq.clock.hand.angles[2];
    target_angles = (0, 0, angle_delta - 1440);
    level.hornet_mq.clock.mdl utility::function_7c10ea82c1e305b8("audio", "hand_spin");
    level.hornet_mq.clock.hand rotateby(target_angles, 1, 0, 0.8);
    level.hornet_mq.clock.hand waittill(#"rotatedone");

    iprintlnbold(num);

    wait 1;
  }
}

function function_fc8781d91a9a4387() {
  level endon(#"game_ended");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("hornet_mq_lantern_clock_setup_complete");
  level utility::flag_set("mq_step_30_complete");
  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a") ?? 0;

  if(!utility::function_e98a690ce7443031(var_bf79654b8635e648, 14)) {
    spawn_loc = utility::getStruct("mq_ev_mdl_spawn_loc", "targetname");
    level.hornet_mq.var_6bd2d17a77cf002b = function_31ef760692440b42(%"hash_4fba957b8dde57df", spawn_loc.origin, spawn_loc.angles);
  }

  if(!isDefined(level.hornet_mq.clock.hand)) {
    level.hornet_mq.clock.var_7795c7cfcbc7c492 = utility::getStruct("mq_cl_hand", "targetname");
    level.hornet_mq.clock.hand = utility::spawn_model(%"hash_764c5314506f9704", level.hornet_mq.clock.var_7795c7cfcbc7c492, level.hornet_mq.clock.original_angles);
  }

  level.hornet_mq.clock.hand linkTo(level.hornet_mq.clock.mdl, "tag_dial_1_fx", (0, 0, 0), (0, 0, 0));
  level function_ecc91637c2a6fbb1();

  if(zm_save::function_1dda3554974a999e()) {
    wait 2;
  }

  level.hornet_mq.clock.mdl utility::function_7c10ea82c1e305b8("anim", "open");
  var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_5";
  spawn_loc = utility::getStruct("spawn_" + var_40ba9f188fd90de4, "targetname");
  level function_20fe0186d4bb0dbc(var_40ba9f188fd90de4, spawn_loc.origin, spawn_loc.angles);

  if(level.var_1e1564f4cf6aa674) {
    var_d9662461fbddd8e6 = utility::getStructArray("lf_parent", "targetname");

    foreach(var_b4c1c1d2a952db62 in var_d9662461fbddd8e6) {
      if(var_b4c1c1d2a952db62.script_noteworthy == "westbailey") {
        var_b4c1c1d2a952db62 thread namespace_923cf551235ca152::function_4dc6f22761d067b0(1, 3);
      }
    }
  }

  wait 5;

  for(i = 1; i < 13; i++) {
    level.hornet_mq.clock.mdl utility::function_7c10ea82c1e305b8("number_" + string(i), "off");
  }

  level function_ecc91637c2a6fbb1();
}

function private function_9606e29bd262152e(params) {
  level.hornet_mq.var_f5ccb123516bb648 = params.roundnumber;
}

function function_6d2b9cfdd36913a() {
  if(!(isDefined(level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e) && isDefined(level.hornet_mq.clock.sequence))) {
    return false;
  }

  for(i = 0; i < level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e.size; i++) {
    if(level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e[i].sum != level.hornet_mq.clock.sequence[i]) {
      return false;
    }
  }

  return true;
}

function function_452095b2748c51a3(var_4482ce03794abbb2, spawner) {
  zombies = getaiarray("team_two_hundred");

  if(zombies.size >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
    for(var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"]); !var_d7b3a1f33b95bf77; var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"])) {
      waitframe();
    }
  }

  zombie = function_89266a24d0006d65("zombie_base", spawner);
  bone = "j_spineLower";
  var_cd28516495b49f55 = zombie gettagorigin(bone);
  var_3cfa2d0e2a918359 = zombie gettagangles(bone);
  zombie.banner = function_a2733f0065f9fc1c(var_4482ce03794abbb2, var_cd28516495b49f55, var_3cfa2d0e2a918359);
  zombie.banner linkTo(zombie, bone, (getdvarfloat(@ "hash_a474fc92daba1156", -25), getdvarfloat(@ "hash_a474fd92daba1389", 4.2), 0), (90, 0, 0));
  zombie val::set("mq_cl_bn_zmb", "ignore_cleanup", 1);
  zombie callback::add("on_zombie_ai_killed", &function_2eff3448fa26dc17);
}

function function_a2733f0065f9fc1c(var_4482ce03794abbb2, var_cd28516495b49f55, var_3cfa2d0e2a918359, var_6fabf165c7ad639b = undefined) {
  var_951c36557cd4d6b5 = utility::spawn_model("tag_origin", var_cd28516495b49f55, var_3cfa2d0e2a918359);
  var_ae0f12ee4d76da21 = spawnscriptable(%"hash_731969e920013209", var_cd28516495b49f55, var_3cfa2d0e2a918359);
  var_ae0f12ee4d76da21 utility::function_7c10ea82c1e305b8("usable", "disabled");
  var_951c36557cd4d6b5.var_6fabf165c7ad639b = var_6fabf165c7ad639b ?? utility::array_random(["a", "b"]);
  var_ae0f12ee4d76da21 utility::function_7c10ea82c1e305b8("visual", string(var_4482ce03794abbb2) + var_951c36557cd4d6b5.var_6fabf165c7ad639b);
  var_ae0f12ee4d76da21 utility::function_7c10ea82c1e305b8("ambient_fx", "on");
  var_ae0f12ee4d76da21 utility::scriptable_setparententity(var_951c36557cd4d6b5);
  return var_951c36557cd4d6b5;
}

function function_56ff906c7a11d41(var_32a84182b4d8eaef = undefined) {
  if(self.linkedchildren) {
    if(isDefined(var_32a84182b4d8eaef) && !isPlayer(var_32a84182b4d8eaef)) {
      self.linkedchildren[0] utility::function_7c10ea82c1e305b8("fx", "despawn");
    }

    self.linkedchildren[0] utility::delaycall(level.framedurationseconds, &freescriptable);
  }

  self delete();
}

function function_2eff3448fa26dc17(params) {
  var_6fabf165c7ad639b = self.banner.var_6fabf165c7ad639b;
  self.banner function_56ff906c7a11d41(self);
  start = self.origin;
  goal_struct = level.hornet_mq.var_4098063bf2feb2c5.var_746c0f5976b6c4b7[level.hornet_mq.var_4098063bf2feb2c5.var_83935dd65ab04f37];
  var_4482ce03794abbb2 = level.hornet_mq.clock.var_33fb16a4e407766e[level.hornet_mq.var_4098063bf2feb2c5.var_83935dd65ab04f37];
  level.hornet_mq.var_4098063bf2feb2c5.var_83935dd65ab04f37 += 1;
  level thread function_be32a3491d7e21d6(start, goal_struct, 20, var_4482ce03794abbb2, var_6fabf165c7ad639b);
}

function function_be32a3491d7e21d6(start, goal_struct, time, var_4482ce03794abbb2, var_6fabf165c7ad639b) {
  level endon(#"game_ended");
  trail = utility::spawn_model(%"tag_origin", start, (0, 0, 0));
  trail.var_6d1f4eea7a61cb99 = spawnscriptable(%"hash_4e68e6007d1b74b3", trail.origin, trail.angles);
  waitframe();
  trail.var_6d1f4eea7a61cb99 utility::scriptable_setparententity(trail);
  trail.var_6d1f4eea7a61cb99 utility::function_7c10ea82c1e305b8("visual", "banner");

  if(goal_struct && goal_struct.origin) {
    path = findpathcustom(start, goal_struct.origin);
    var_b48673b2558991ae = [];

    foreach(point in path) {
      var_91a3f663c804e3d9 = point + (0, 0, randomfloatrange(30, 60));
      var_b48673b2558991ae[var_b48673b2558991ae.size] = var_91a3f663c804e3d9;
    }

    trail utility::function_2159dd4196ff4b81(var_b48673b2558991ae, time, 1, 0, 1, 0.5, 0.5, 1);
    goal_struct.sbl function_7c96f4bc5dabae70(var_4482ce03794abbb2, var_6fabf165c7ad639b, 1);
  }

  trail.var_6d1f4eea7a61cb99 freescriptable();
  trail delete();
}

function function_f8d98378233b0d78() {
  if(isDefined(level.hornet_mq.var_4098063bf2feb2c5)) {
    return;
  }

  level.hornet_mq.var_4098063bf2feb2c5 = {};
  var_9ee9b5a59b362e2e = utility::getStructArray("mq_cl_zn_root", "targetname");

  foreach(root in var_9ee9b5a59b362e2e) {
    root.sum = 0;
    root.var_f9a9bc85e9ee6c26 = spawnscriptable(%"hash_40409f748b65851e", root.origin, root.angles);
    root.var_861c1e24b587051c = undefined;
    root.var_23ffbad2266a6cd = utility::getStructArray(root.target, "targetname");

    foreach(var_42fd1145e0afb28c in root.var_23ffbad2266a6cd) {
      var_42fd1145e0afb28c.var_c8f2a03b6c9385f9 = root;
      var_42fd1145e0afb28c.var_4482ce03794abbb2 = 0;
      var_42fd1145e0afb28c.sbl = spawnscriptable(%"hash_731969e920013209", var_42fd1145e0afb28c.origin, var_42fd1145e0afb28c.angles);
      var_42fd1145e0afb28c.sbl interaction::function_316e9b54139e4683(&function_ef6f3b9a1f2f5ece);
      var_42fd1145e0afb28c.sbl.root = var_42fd1145e0afb28c;
    }
  }

  level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e = var_9ee9b5a59b362e2e;
  var_b03b56a78c865f38 = utility::getStructArray("mq_cl_bnr_start_loc", "targetname");

  foreach(var_93c3e7bb3f019adf in var_b03b56a78c865f38) {
    var_93c3e7bb3f019adf.var_4482ce03794abbb2 = 0;
    var_93c3e7bb3f019adf.sbl = spawnscriptable(%"hash_731969e920013209", var_93c3e7bb3f019adf.origin, var_93c3e7bb3f019adf.angles);
    var_93c3e7bb3f019adf.sbl interaction::function_316e9b54139e4683(&function_ef6f3b9a1f2f5ece);
    var_93c3e7bb3f019adf.sbl.root = var_93c3e7bb3f019adf;
  }

  var_b03b56a78c865f38 = arrayrandomize(var_b03b56a78c865f38);
  level.hornet_mq.var_4098063bf2feb2c5.var_746c0f5976b6c4b7 = var_b03b56a78c865f38;
  level thread function_8cd6c5f091b3bf5f();
  level.hornet_mq.var_4098063bf2feb2c5.var_83935dd65ab04f37 = 0;
}

function function_4f7a810805fa1c9f(instance, part, state, player, bautouse, usestring) {
  if(!isDefined(instance.root)) {
    return;
  }

  if(instance.root.var_4482ce03794abbb2 > 0) {
    if(player.var_4482ce03794abbb2 > 0) {
      var_bb73ca92b9ebefa8 = player.var_4482ce03794abbb2;
      var_f29a6c6925dac259 = player.var_6fabf165c7ad639b;
      var_b2278588fa84d7a0 = instance.root.var_4482ce03794abbb2;
      var_d2241f5e622c2521 = instance.root.var_6fabf165c7ad639b;
      instance function_686cb1695f11973c(player, var_b2278588fa84d7a0, var_d2241f5e622c2521);
      instance function_7c96f4bc5dabae70(var_bb73ca92b9ebefa8, var_f29a6c6925dac259);
    } else {
      instance function_686cb1695f11973c(player, instance.root.var_4482ce03794abbb2, instance.root.var_6fabf165c7ad639b);
    }

    return;
  }

  if(player.var_4482ce03794abbb2 > 0) {
    instance function_7c96f4bc5dabae70(player.var_4482ce03794abbb2, player.var_6fabf165c7ad639b);
    player function_90a648d8fddceb53();
    player thread function_2a6deff157d1165a(#"hash_33f42c378b434f7d", #"bc_flavor_player_positive", 0.5);
  }
}

function function_ef6f3b9a1f2f5ece(usable, player) {
  if(!isDefined(player)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    if(usable.root.var_4482ce03794abbb2 > 0 && player.var_4482ce03794abbb2 > 0) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_SWAP_BANNER", #type: "HINT_BUTTON"};
    } else if(usable.root.var_4482ce03794abbb2 == 0 &player.var_4482ce03794abbb2 > 0) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_PLACE_BANNER", #type: "HINT_BUTTON"};
    } else if(usable.root.var_4482ce03794abbb2 > 0 &player.var_4482ce03794abbb2 == 0) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_TAKE_BANNER", #type: "HINT_BUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_7c96f4bc5dabae70(var_4482ce03794abbb2, var_6fabf165c7ad639b, var_c0e852e92fd7bb4 = 0) {
  self.root.var_4482ce03794abbb2 = var_4482ce03794abbb2;
  self.root.var_6fabf165c7ad639b = var_6fabf165c7ad639b;
  utility::function_7c10ea82c1e305b8("visual", string(var_4482ce03794abbb2) + var_6fabf165c7ad639b);

  if(var_c0e852e92fd7bb4) {
    utility::function_7c10ea82c1e305b8("fx", "spawn");
  }

  utility::function_7c10ea82c1e305b8("audio", "placed");

  if(isDefined(self.root.var_c8f2a03b6c9385f9)) {
    self.root.var_c8f2a03b6c9385f9 function_dfc8f0595fb2523a(var_4482ce03794abbb2);
  }
}

function function_686cb1695f11973c(player, var_c95eb1265734dfe2 = 0, var_6020d2cf8da0eecb = "a") {
  if(isDefined(player)) {
    if(player.var_4482ce03794abbb2 > 0) {
      player.banner function_56ff906c7a11d41(player);
    }

    var_cd28516495b49f55 = player gettagorigin("J_SpineLower");
    player.banner = function_a2733f0065f9fc1c(var_c95eb1265734dfe2, var_cd28516495b49f55, player.angles, var_6020d2cf8da0eecb);
    player.banner linkTo(player, "J_SpineLower", (getdvarfloat(@ "hash_a474fc92daba1156", -25), 4.2, 0), (90, 0, 0));
    player.var_4482ce03794abbb2 = var_c95eb1265734dfe2;
    player.var_6fabf165c7ad639b = var_6020d2cf8da0eecb;

    if(player.banner.linkedchildren[0]) {
      player.banner.linkedchildren[0] utility::function_7c10ea82c1e305b8("audio", "pickup");
    }

    player thread function_2a6deff157d1165a(#"hash_49a5292c645ac199", #"bc_flavor_player_positive", 0.5);
    player setclientomnvar("ui_hud_carried_item_index", 10);
    player setclientomnvar("ui_hud_carried_item_count", 1);
  }

  utility::function_7c10ea82c1e305b8("visual", "empty");
  self.root.var_4482ce03794abbb2 = 0;
  self.root.var_6fabf165c7ad639b = undefined;

  if(isDefined(self.root.var_c8f2a03b6c9385f9)) {
    self.root.var_c8f2a03b6c9385f9 function_dfc8f0595fb2523a(var_c95eb1265734dfe2 * -1);
  }
}

function function_dfc8f0595fb2523a(value) {
  self.sum += value;

  if(level.var_1e1564f4cf6aa674) {
    level function_ecc91637c2a6fbb1();
  }

  level function_e1dba62dc4715e7a();
}

function function_e1dba62dc4715e7a() {
  var_c284de8a6167d0ff = [];

  for(i = 0; i < level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e.size; i++) {
    if(level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e[i].sum) {
      var_c284de8a6167d0ff[var_c284de8a6167d0ff.size] = level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e[i].sum;
    }
  }

  for(i = 1; i < 13; i++) {
    if(!arraycontains(var_c284de8a6167d0ff, i)) {
      level.hornet_mq.clock.mdl utility::function_7c10ea82c1e305b8("number_" + string(i), "off");
      continue;
    }

    level.hornet_mq.clock.mdl utility::function_7c10ea82c1e305b8("number_" + string(i), "on");
  }
}

function function_90a648d8fddceb53() {
  if(!isDefined(self.banner)) {
    return;
  }

  self.banner function_56ff906c7a11d41(self);
  self.var_4482ce03794abbb2 = 0;
  self.var_6fabf165c7ad639b = undefined;
  self setclientomnvar("ui_hud_carried_item_count", 0);
}

function function_8cd6c5f091b3bf5f() {
  level endon(#"game_ended");
  level endon(#"mq_step_30_complete");
  var_7c8e1a47b2d75c76 = 1;

  while(true) {
    level waittill(#"special_round_start");

    if(level.var_aa68f0927495c6f6.var_af25b3c79b1063ba != "ar_sec2") {
      continue;
    }

    if(!isDefined(level.hornet_mq.clock.hand)) {
      continue;
    }

    if(var_7c8e1a47b2d75c76) {
      var_7c8e1a47b2d75c76 = 0;
    } else {
      level function_d43934245ff33324();
    }

    level waittill(#"hash_205a22de093717f9");
    var_aaf412f3d49ebe9b = level.var_aa68f0927495c6f6.var_28e4ff3f60d19060[level.var_aa68f0927495c6f6.var_af25b3c79b1063ba];

    foreach(var_4482ce03794abbb2 in level.hornet_mq.clock.var_33fb16a4e407766e) {
      spawner = utility::array_random(var_aaf412f3d49ebe9b);
      function_452095b2748c51a3(var_4482ce03794abbb2, spawner);
      wait 1;
    }
  }
}

function function_d43934245ff33324() {
  if(level.var_1e1564f4cf6aa674) {
    level thread function_490cc449b7de9830([#"hash_68975099b833c0b5", #"hash_68974d99b833bb9c"], level.players, 1, 1);
  }

  foreach(var_c8f2a03b6c9385f9 in level.hornet_mq.var_4098063bf2feb2c5.var_811becafc86eae7e) {
    foreach(var_42fd1145e0afb28c in var_c8f2a03b6c9385f9.var_23ffbad2266a6cd) {
      var_4482ce03794abbb2 = var_42fd1145e0afb28c.var_4482ce03794abbb2;
      var_6fabf165c7ad639b = var_42fd1145e0afb28c.var_6fabf165c7ad639b;
      var_42fd1145e0afb28c.sbl function_686cb1695f11973c(undefined, var_4482ce03794abbb2, var_6fabf165c7ad639b);
    }

    var_c8f2a03b6c9385f9.sum = 0;
  }

  foreach(var_93c3e7bb3f019adf in level.hornet_mq.var_4098063bf2feb2c5.var_746c0f5976b6c4b7) {
    var_4482ce03794abbb2 = var_93c3e7bb3f019adf.var_4482ce03794abbb2;
    var_6fabf165c7ad639b = var_93c3e7bb3f019adf.var_6fabf165c7ad639b;
    var_93c3e7bb3f019adf.sbl function_686cb1695f11973c(undefined, var_4482ce03794abbb2, var_6fabf165c7ad639b);
  }

  foreach(player in level.players) {
    player function_90a648d8fddceb53();
  }

  level.hornet_mq.var_4098063bf2feb2c5.var_83935dd65ab04f37 = 0;
  level function_d40215239bfba47c();
}

function function_a0e27eba7315e6ad(params) {
  if(!self.var_4482ce03794abbb2) {
    return;
  }

  var_93c3e7bb3f019adf = self.origin;
  var_4482ce03794abbb2 = self.var_4482ce03794abbb2;
  var_6fabf165c7ad639b = self.var_6fabf165c7ad639b;

  foreach(var_cd28516495b49f55 in level.hornet_mq.var_4098063bf2feb2c5.var_746c0f5976b6c4b7) {
    if(var_cd28516495b49f55.var_4482ce03794abbb2 <= 0) {
      goal_struct = var_cd28516495b49f55;
      break;
    }
  }

  function_90a648d8fddceb53();
  level thread function_be32a3491d7e21d6(var_93c3e7bb3f019adf, goal_struct, 3, var_4482ce03794abbb2, var_6fabf165c7ad639b);
}

function function_ea169a9c73ed10ba() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a");

  if(isDefined(var_bf79654b8635e648) && utility::function_e98a690ce7443031(var_bf79654b8635e648, 12)) {
    return;
  }

  spawn_loc = utility::getStruct("mq_ev_brth_spawn_loc", "targetname");
  level.hornet_mq.var_df2d71e21c6c3974 = spawnscriptable(%"hash_2588312a6912b3b4", spawn_loc.origin, spawn_loc.angles);
  level.hornet_mq.var_df2d71e21c6c3974 utility::function_7c10ea82c1e305b8("visual", "brothers");
  var_fa1fee6616659e9f = utility::getStruct(spawn_loc.target, "targetname");
  level.hornet_mq.var_df2d71e21c6c3974.var_bb1c9bdf564bc377 = spawn_loc.origin;
  level.hornet_mq.var_df2d71e21c6c3974.var_60b07a64e9169963 = var_fa1fee6616659e9f.origin - (0, 0, 3.3);
  level thread function_e1c40b94508b061();
  level thread function_2a613c022e632175();
}

function function_e1c40b94508b061() {
  level endon(#"mq_player_got_ev_mot_take");
  level endon(#"mq_br_mot_ev_launched");
  mover = utility::spawn_model("tag_origin", level.hornet_mq.var_df2d71e21c6c3974.origin, level.hornet_mq.var_df2d71e21c6c3974.angles);
  waitframe();
  level.hornet_mq.var_df2d71e21c6c3974 utility::scriptable_setparententity(mover);
  wait 5.1;
  var_d9662461fbddd8e6 = utility::getStructArray("lf_parent", "targetname");

  foreach(var_b4c1c1d2a952db62 in var_d9662461fbddd8e6) {
    if(var_b4c1c1d2a952db62.script_noteworthy == "westbailey") {
      if(var_b4c1c1d2a952db62.var_720d76073251b89a) {
        mover.origin = level.hornet_mq.var_df2d71e21c6c3974.var_60b07a64e9169963;
      }
    }
  }

  while(true) {
    level waittill(#"lava_flow_started_cooling_westbailey");
    level.hornet_mq.var_df2d71e21c6c3974 utility::function_7c10ea82c1e305b8("specific_fx", "carving_melt");
    mover moveTo(level.hornet_mq.var_df2d71e21c6c3974.var_60b07a64e9169963, 4, 0, 0.1);
    level utility::delaycall(5, &function_ecc91637c2a6fbb1);
    level waittill(#"hash_8beaa9ecca4eafad");
    mover moveTo(level.hornet_mq.var_df2d71e21c6c3974.var_bb1c9bdf564bc377, 4, 0, 1);
    level utility::delaycall(5, &function_ecc91637c2a6fbb1);
  }
}

function function_2a613c022e632175() {
  level endon(#"mq_player_got_ev_mot_take");
  var_59264b9070bd7dfe = 32;
  var_e86e7270bf9eac1b = var_59264b9070bd7dfe * var_59264b9070bd7dfe;

  while(true) {
    level waittill(#"hash_5d12c982d0942ee5", spawn_loc);
    nearby_players = getplayersinradius(spawn_loc, 1600);
    level thread function_e3a03fbfe3e8424b([#"hash_a846579b0a871c19", #"hash_a846549b0a871700", #"hash_a846559b0a8718b3", #"hash_a8465a9b0a872132"], nearby_players, 1.2);

    if(distance2dsquared(spawn_loc, level.hornet_mq.var_df2d71e21c6c3974.origin) < var_e86e7270bf9eac1b) {
      level utility::flag_set("mq_br_mot_ev_launched");
      dest = utility::getStruct("mq_br_mot_launch_loc", "targetname");
      control_pos = utility::getStruct(dest.target, "targetname");
      var_d524330523e6df2d = 1;
      level.hornet_mq.var_df2d71e21c6c3974 utility::function_7c10ea82c1e305b8("specific_fx", "carving_melt");
      level.hornet_mq.var_df2d71e21c6c3974.linkedparent rotateTo(dest.angles, var_d524330523e6df2d);
      level.hornet_mq.var_df2d71e21c6c3974.linkedparent thread utility::function_8001268940441423(level.hornet_mq.var_df2d71e21c6c3974.origin, dest.origin, control_pos.origin, var_d524330523e6df2d);
      level.hornet_mq.var_df2d71e21c6c3974.linkedparent waittill(#"hash_e661f1eb81919568");
      break;
    }
  }

  level.hornet_mq.var_54ecbb8f70471080 = level function_31ef760692440b42(%"hash_7fbb0e19e6b879f7", level.hornet_mq.var_df2d71e21c6c3974.origin, level.hornet_mq.var_df2d71e21c6c3974.angles);
  level.hornet_mq.var_df2d71e21c6c3974.linkedparent delete();
  level.hornet_mq.var_df2d71e21c6c3974 freescriptable();
  level function_ecc91637c2a6fbb1();
}

function function_cad8bd257a48fc87() {
  if(level.hornet_mq.var_28c45c5d375ce1a1) {
    level.hornet_mq.var_28c45c5d375ce1a1 delete();
  }

  level.hornet_mq.var_9865205a186a2480 = 0;
  var_5aee6f8fc7be1ab9 = utility::getStruct("mq_oyo_interact_loc", "targetname");
  level.hornet_mq.var_28c45c5d375ce1a1 = interaction::register_interact(var_5aee6f8fc7be1ab9.origin, 80, &function_e408b8034669053a);
  level.hornet_mq.var_28c45c5d375ce1a1 interaction::function_316e9b54139e4683(&function_2faa59b5aa41afd3);
  level.hornet_mq.var_28c45c5d375ce1a1 sethintonobstruction("show");
  level function_ecc91637c2a6fbb1();
}

function function_e408b8034669053a(player) {
  if(!zm_quest::function_f98968f17772726c(1)) {
    return;
  }

  self makeunusable();
  var_3faf858e79cd17bb = spawnStruct();
  var_3faf858e79cd17bb.var_13b821efe9485acc = &"hash_368ffead421750f5";
  var_3faf858e79cd17bb.description = &"ZM_SAT_HORNET/MQ_ONRYO_ENCOUNTER_DESC";
  b_passed = zm_quest::vote_think(player, var_3faf858e79cd17bb);

  if(getdvarint(@ "zombie_cheat", 0)) {
    b_passed = 1;
  }

  if(b_passed) {
    self makeunusable();
    earthquake(0.25, 6.1, self.origin, 1050);
    playrumbleonposition("heavy_5s", self.origin);
    level utility::flag_set("hornet_mq_blocking_horse_ee");
    level thread function_e3a03fbfe3e8424b([#"hash_ac16321353239fa5"], level.players, 0.5);
    wait 6;
    deactivateworldevent("we_katana_react_mq");
    level notify(#"hash_d46949a9699a23a4");

    foreach(player in level.players) {
      player thread function_145366ae23bc1e63();
    }

    level utility::flag_set("mq_step_34_complete");
    return;
  }

  self makeusable();
}

function function_2faa59b5aa41afd3(usable, player) {
  if(player.interactions_disabled || utility::flag("exfil_window_active") || !zm_quest::function_f98968f17772726c(1)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_WARP_TO_ONRYO", #type: "HINT_BUTTON"};
}

function function_145366ae23bc1e63() {
  self endon(#"death_or_disconnect");
  var_e6305a8f3ccd40de = utility::getStructArray("mq_oyo_ptp_loc", "targetname");
  var_6787895101874fb4 = zm_fasttravel::function_c10a103f92f5a219(self);
  loc = var_e6305a8f3ccd40de[var_6787895101874fb4];
  self predictstreamposuntilcleared(loc.origin);
  utility::ent_flag_set("onryo_fight_fasttravel_active");
  var_f43b276ea954c4b0 = 5;
  zm_fasttravel::function_4f89a22055949335(1);
  thread zm_fasttravel::function_82590e8b31179537(loc, 1, undefined, 1, undefined, 0);
  utility::delaycall(var_f43b276ea954c4b0, &zm_fasttravel::function_4f89a22055949335, 0);
  utility::delaycall(var_f43b276ea954c4b0, &utility::ent_flag_clear, "onryo_fight_fasttravel_active");
  utility::delaycallendon(var_f43b276ea954c4b0 + 1, "death_or_disconnect", &clearpredictedstreampos);
}

function function_eff0f78aa264032a() {
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("doorbuy_init_complete");
  level.hornet_mq.var_93d89333481bedfb = [];

  foreach(door in level.a_s_doorbuys) {
    if(door.script_flag_set == "door_main_bailey_to_main_keep" || door.script_flag_set == "door_broken_turrets_to_main_bailey" || door.script_flag_set == "door_second_bailey_to_main_bailey") {
      door.s_doorbuy.var_870561c2bbbdb6b7 = 1;
      door.script_delete = 0;
      level.hornet_mq.var_93d89333481bedfb[level.hornet_mq.var_93d89333481bedfb.size] = door;
    }
  }
}

function function_e8f4ecd2397bc342() {
  level endon(#"game_ended");
  level callback::callback("disable_ninja_kite_vials");

  if(!level namespace_132acff499720d13::function_fa4f80c66cbb8d79()) {
    level namespace_132acff499720d13::function_447994b36acdda3d(1);
  }

  level function_6e29e1bbb80eff60(1, ["zone_main_bailey"]);

  foreach(var_ff879b2ba2ca991c in level.var_4997cc1b55c8102e.var_2747e0528b1f176) {
    if(var_ff879b2ba2ca991c.script_noteworthy == "mh_root_4") {
      var_8db7030994cd3dfe = ["red_ug_mh", "green_ug_mh", "yellow_ug_mh", "white_ug_mh"];

      foreach(flag in var_8db7030994cd3dfe) {
        if(var_ff879b2ba2ca991c utility::ent_flag(flag)) {
          var_4d70c60b4d0878f5 = 1;
          break;
        }
      }

      if(!var_4d70c60b4d0878f5) {
        var_faaa5df2b72b622d = var_ff879b2ba2ca991c;
        namespace_2a44b5ee81b1439d::function_9ceca8d29317aa92(var_faaa5df2b72b622d);
      }
    }
  }

  function_ad915db840c90fb3(1023, 3, 0);
  activateworldevent("we_vfx_onryo_arena");
  level callback::add("on_player_hotjoin_spawn", &function_145366ae23bc1e63);
  level.hornet_mq.var_dde019a70c51836b = ["zone_main_bailey_a", "zone_main_bailey_b", "zone_main_bailey_c", "zone_main_bailey_d"];
  zm_quest::function_fe2a9a31ab8fbcab(level.hornet_mq.var_dde019a70c51836b);
  utility::callsharedfunc(#"hash_10ca0141e2d6609b", #"hash_a036ff8b4156ec99", level.hornet_mq.var_dde019a70c51836b);

  if(level.var_1516cb7495d00783) {
    level.var_1516cb7495d00783 utility::function_7c10ea82c1e305b8("courtyard", "show");
  }

  foreach(door in level.hornet_mq.var_93d89333481bedfb) {
    foreach(var_b322cc09b2795856 in door.doors) {
      var_b322cc09b2795856.var_82e5b92a84918d29 = 0;

      if(var_b322cc09b2795856 isscriptable() && isent(var_b322cc09b2795856)) {
        var_b322cc09b2795856 setscriptablepartstate("base", "idle");
        continue;
      }

      if(var_b322cc09b2795856.var_f1be77dc9d0b94af) {
        var_b322cc09b2795856 moveTo(var_b322cc09b2795856.var_6e3d63e00067b9b2, 0.1);

        if(isDefined(var_b322cc09b2795856.var_65eb18e0b657e598)) {
          var_b322cc09b2795856 rotateTo(var_b322cc09b2795856.var_65eb18e0b657e598, 0.1);
        }

        var_b322cc09b2795856 waittill(#"movedone");

        if(isDefined(var_b322cc09b2795856.var_1d5250246632b2e5)) {
          var_b322cc09b2795856.var_1d5250246632b2e5 notsolid();
          var_b322cc09b2795856.var_1d5250246632b2e5 connectpaths();
        }

        var_b322cc09b2795856 solid();
        var_b322cc09b2795856 disconnectPaths();
        continue;
      }

      var_b322cc09b2795856 solid();
      var_b322cc09b2795856 show();
    }
  }

  door_col = getEnt("mq_oyo_arna_doors", #targetname);
  door_col.origin += (0, 0, 512);
  door_col show();
  door_col disconnectPaths();
  level.hornet_mq.onryo_fight_throttle = throttle::throttle_initialize("onryo_fight_throttle", 1, undefined, 1);
  level function_ecc91637c2a6fbb1();
  zm_round_spawning::function_b1aacaee86092345(1, "mq_onryo_fight_values_ref");
  wait 7;
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_990a193f49898955");
  var_db217d45603ba817 = utility::getStruct("mq_oyo_trans_loc", "targetname");
  fx = spawnscriptable("zm_sat_hornet_mq_oyo_fx", var_db217d45603ba817.origin, var_db217d45603ba817.angles);
  fx utility::function_7c10ea82c1e305b8("fx", "transition_to_oyo");
  wait 5;
  fx freescriptable();
  zombies = getaiarray("team_two_hundred");

  if(zombies.size >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
    for(var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"]); !var_d7b3a1f33b95bf77; var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"])) {
      waitframe();
    }
  }

  var_6f88a6bfefadea5e = {
    #var_42598999191bb358: 1, #var_93fec5f95fe6e89f: 30
  };
  level.hornet_mq.Onryo = function_89266a24d0006d65("zombie_orion_hvt_mq", var_db217d45603ba817, var_6f88a6bfefadea5e);
  level.hornet_mq.Onryo val::set("mq_oyo_vals", "ignore_cleanup", 1);
  level.hornet_mq.Onryo val::set("mq_oyo_vals", "ignore_blackhole_bomb", 1);
  level.hornet_mq.Onryo callback::add("on_zombie_ai_damaged", &function_26536f8132157ac5);
  level.hornet_mq.Onryo callback::add("on_zombie_ai_killed", &function_1ba9a9bc5c85bd1b);
  level scriptable::scriptable_adddamagedcallback(&function_85c2993ebeb16844);
  level function_ecc91637c2a6fbb1();
  waitframe();
  level.hornet_mq.Onryo thread function_8daceb55ebaeecd7();
  level thread function_886f2a5ba054ca92();
  wait 3;
  var_59262b01e7bfa115 = 0;
  step = 0.1;

  while(isalive(level.hornet_mq.Onryo)) {
    if(var_59262b01e7bfa115 >= 25) {
      if(utility::cointoss()) {
        level.hornet_mq.Onryo thread function_8daceb55ebaeecd7();
      } else {
        level thread function_bec07aed081d6e54(level.hornet_mq.Onryo);
      }

      var_59262b01e7bfa115 = 0;
    }

    if(level.hornet_mq.Onryo.health / level.hornet_mq.Onryo.maxhealth <= 0.15 && !level utility::flag("mq_oyo_v_three_comp")) {
      level utility::flag_set("mq_oyo_v_three_comp");
      level.hornet_mq.Onryo thread function_8daceb55ebaeecd7();
      var_59262b01e7bfa115 = 0;
    }

    if(level.hornet_mq.Onryo.health / level.hornet_mq.Onryo.maxhealth <= 0.45 && !(level utility::flag("mq_oyo_v_two_comp") || level utility::flag("mq_oyo_v_three_comp"))) {
      level utility::flag_set("mq_oyo_v_two_comp");
      level thread function_bec07aed081d6e54(level.hornet_mq.Onryo);
      var_59262b01e7bfa115 = 0;
    }

    if(level.hornet_mq.Onryo.health / level.hornet_mq.Onryo.maxhealth <= 0.75 && !(level utility::flag("mq_oyo_v_one_comp") || level utility::flag("mq_oyo_v_two_comp") || level utility::flag("mq_oyo_v_three_comp"))) {
      level utility::flag_set("mq_oyo_v_one_comp");
      level.hornet_mq.Onryo thread function_8daceb55ebaeecd7();
      var_59262b01e7bfa115 = 0;
    }

    wait step;
    var_59262b01e7bfa115 += step;
  }

  level utility::flag_set("hornet_mq_onryo_killed");
  level callback::remove("on_player_hotjoin_spawn", &function_145366ae23bc1e63);
  level function_a8b47b90b47172fe();
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"hash_990a193f49898955");

  foreach(zom in level.hornet_mq.var_f62d4df2791ba151.occupants) {
    throttle::throttle_wait_in_queue(level.hornet_mq.onryo_fight_throttle, zom);

    if(zom.var_6298584c895e2be0) {
      continue;
    }

    zom.forceannihilate = 1;
    zom.var_a13bed1ac47e1b2c = 1;
    zom kill();
  }

  level utility::flag_wait_or_timeout("hornet_mq_onryo_defeat_vo_played", 20);

  if(var_faaa5df2b72b622d) {
    namespace_2a44b5ee81b1439d::function_a5a77f6d33ed909(var_faaa5df2b72b622d);
  }

  var_e6305a8f3ccd40de = utility::getStructArray("mq_oyo_ptp_exit_loc", "targetname");
  var_e6305a8f3ccd40de = arrayrandomize(var_e6305a8f3ccd40de);
  var_f43b276ea954c4b0 = 5;

  for(i = 0; i < level.players.size; i++) {
    level.players[i] predictstreamposuntilcleared(var_e6305a8f3ccd40de[i].origin);
    level.players[i] zm_fasttravel::function_4f89a22055949335(1);
    level.players[i] thread zm_fasttravel::function_82590e8b31179537(var_e6305a8f3ccd40de[i], 1, undefined, 1, undefined, 0);
    level.players[i] utility::delaycallendon(var_f43b276ea954c4b0, "death_or_disconnect", &zm_fasttravel::function_4f89a22055949335, 0);
    level.players[i] utility::delaycallendon(var_f43b276ea954c4b0 + 1, "death_or_disconnect", &clearpredictedstreampos);
  }

  level utility::delaycall(var_f43b276ea954c4b0, &utility::flag_set, "mq_step_35_complete");
  level utility::flag_clear("hornet_mq_blocking_horse_ee");
  zm_quest::function_765655c7699f9fb7();
  utility::callsharedfunc(#"hash_10ca0141e2d6609b", #"hash_c75006e0ddcb3da4");

  if(level.var_1516cb7495d00783) {
    level.var_1516cb7495d00783 utility::function_7c10ea82c1e305b8("courtyard", "remove");
  }

  foreach(door in level.hornet_mq.var_93d89333481bedfb) {
    foreach(var_b322cc09b2795856 in door.doors) {
      var_b322cc09b2795856.var_c1c98a810b837560 = 0;
      var_b322cc09b2795856 doorbuy::function_f3160e450543b4f1();
    }
  }

  door_col connectpaths();
  door_col hide();
  function_ad915db840c90fb3(1023, 0, 0);
  deactivateworldevent("we_vfx_onryo_arena");
  level function_6e29e1bbb80eff60(0, ["zone_main_bailey"]);
  zm_round_spawning::function_b1aacaee86092345(0, "mq_onryo_fight_values_ref");
  level callback::callback("enable_ninja_kite_vials");
}

function function_8daceb55ebaeecd7() {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.var_e93bd4609ecde646) {
    return;
  }

  self.var_e93bd4609ecde646 = 1;
  level function_a8b47b90b47172fe();
  zombie_stun::stun_ai(3, "stunned_on");
  self playsoundonmovingent(#"hash_a82d4275f6df42aa");

  if(level.players.size > 1) {
    var_edcc7d242350e08e = [4, 5];
  } else {
    var_edcc7d242350e08e = [3, 4];
  }

  var_36fe873f9b79dd4f = utility::array_random(var_edcc7d242350e08e);
  var_431b035e59c04fd0 = var_36fe873f9b79dd4f * level.players.size;
  var_431b035e59c04fd0 = var_431b035e59c04fd0 > 0 ? var_431b035e59c04fd0 : 1;
  var_d4592650d8734f9b = self.origin + (0, 0, 30);
  a_spawn_locs = utility::function_950fed9c7e18b522(var_d4592650d8734f9b, 30, var_431b035e59c04fd0, 0);

  for(i = 0; i < a_spawn_locs.size; i++) {
    loc = a_spawn_locs[i];
    var_f8affa33d075e921 = vectortoangles(loc - var_d4592650d8734f9b);
    var_ecefb6159af316b1 = var_f8affa33d075e921[1];
    spawn_angle = var_f8affa33d075e921 + (0, 90, 90);
    var_aeb2dcf7e174c02 = int(floor(i / var_36fe873f9b79dd4f));
    target_player = level.players[var_aeb2dcf7e174c02];
    level thread function_327ff5cd89d75d8a(loc, spawn_angle, var_ecefb6159af316b1, target_player, 0.4);
  }

  wait 3;
  self.var_e93bd4609ecde646 = 0;
}

function function_327ff5cd89d75d8a(spawn_loc, spawn_angles, var_ecefb6159af316b1, target, var_5277b69d1a8c7666, var_43dce45c65e3abf3 = undefined) {
  level endon(#"game_ended");

  if(!isDefined(var_43dce45c65e3abf3) && (!isalive(target) || player::isinlaststand(target))) {
    return;
  }

  if(isDefined(var_43dce45c65e3abf3)) {
    var_20d0d91805a2e86 = var_43dce45c65e3abf3.var_20d0d91805a2e86;
    var_99324a496b20d8db = var_43dce45c65e3abf3.var_99324a496b20d8db;
    var_4920f16b2de6c6b9 = var_43dce45c65e3abf3.var_4920f16b2de6c6b9;
    var_775c5cb14f235491 = var_43dce45c65e3abf3.var_775c5cb14f235491;
    var_ff4fb4d0bfef4af9 = var_43dce45c65e3abf3.var_ff4fb4d0bfef4af9;
    var_68adf9e2e6f7547b = var_43dce45c65e3abf3.var_68adf9e2e6f7547b;
    var_7d6a2b058ab80ed6 = var_43dce45c65e3abf3.var_7d6a2b058ab80ed6;
  }

  mask = utility::spawn_model("tag_origin", spawn_loc, (0, 0, 0));
  mask.health = 50;
  mask.old_pos = mask.origin;

  if(isDefined(var_43dce45c65e3abf3)) {
    mask.health = var_43dce45c65e3abf3.var_ef1fdce2c3de9339;
  }

  var_99975e78a077581a = spawnscriptable(%"zm_sat_hornet_mq_f_mask", spawn_loc, spawn_angles);
  waitframe();
  var_99975e78a077581a utility::scriptable_setparententity(mask, (0, 0, 0), (0, 90, 90));
  var_99975e78a077581a utility::function_7c10ea82c1e305b8("projectile_fx", "missile_projectile");
  var_99975e78a077581a utility::function_7c10ea82c1e305b8("collision", "on");
  var_99975e78a077581a utility::function_7c10ea82c1e305b8("health", "fmask_damageable");

  if(!isDefined(level.hornet_mq.var_6407b410be8174bf)) {
    level.hornet_mq.var_6407b410be8174bf = [];
  }

  level.hornet_mq.var_6407b410be8174bf[level.hornet_mq.var_6407b410be8174bf.size] = mask;

  if(isDefined(var_43dce45c65e3abf3)) {
    var_99975e78a077581a utility::function_7c10ea82c1e305b8("model", "mask_hannya");
    var_99975e78a077581a utility::function_7c10ea82c1e305b8("projectile_fx", "mask_projectile");

    if(var_7d6a2b058ab80ed6) {
      mask.var_7d6a2b058ab80ed6 = 1;
    }
  }

  mask.var_abf5a57d341ff324 = 7.5 * randomfloatrange(0.75, 1);

  if(isDefined(var_20d0d91805a2e86)) {
    mask.var_abf5a57d341ff324 = var_20d0d91805a2e86;
  }

  if(!isDefined(var_99324a496b20d8db)) {
    var_99324a496b20d8db = 100;
  }

  if(!isDefined(var_4920f16b2de6c6b9)) {
    var_4920f16b2de6c6b9 = level.hornet_mq.Onryo;
  }

  if(!isDefined(var_68adf9e2e6f7547b)) {
    var_68adf9e2e6f7547b = 0.5;
  }

  if(!isDefined(var_ff4fb4d0bfef4af9)) {
    var_ff4fb4d0bfef4af9 = 1;
  }

  if(!isDefined(var_775c5cb14f235491)) {
    var_775c5cb14f235491 = 100;
  }

  mask utility::follow_spiral(0, var_775c5cb14f235491, (0, 0, 1), var_99324a496b20d8db, var_ff4fb4d0bfef4af9, var_4920f16b2de6c6b9, var_68adf9e2e6f7547b, 0, var_ecefb6159af316b1);
  mask thread function_76c8315e2eb68456(spawn_loc, spawn_angles, target, var_5277b69d1a8c7666, var_43dce45c65e3abf3);
}

function function_76c8315e2eb68456(spawn_loc, spawn_angles, target, var_5277b69d1a8c7666, var_43dce45c65e3abf3 = undefined) {
  self endon(#"death");
  mask = self;

  if(isDefined(var_43dce45c65e3abf3)) {
    var_20d0d91805a2e86 = var_43dce45c65e3abf3.var_20d0d91805a2e86;
  }

  var_3da7de2a38c36ae3 = [];
  var_cf4746117daa5dc3 = 0;
  var_3773e7e597c6618c = 1 + randomfloat(0.3);
  step = 0.1;

  for(speed = 25; mask.health > 0 && mask.var_abf5a57d341ff324 > 0; speed = 25 * max(mask.var_abf5a57d341ff324 / 1.25, 0.33)) {
    throttle::throttle_wait_in_queue(level.hornet_mq.onryo_fight_throttle, mask);

    if(!isDefined(var_43dce45c65e3abf3) && (!isalive(target) || player::isinlaststand(target))) {
      break;
    }

    if(!isDefined(mask)) {
      return;
    }

    if(isDefined(var_43dce45c65e3abf3) && !isDefined(target)) {
      target = function_c80123e7402eb296(mask.origin);
    }

    if(!isDefined(var_43dce45c65e3abf3) && !mask.var_b15b1bc47e459d78) {
      foreach(player in level.players) {
        var_f1b807e36f506e21 = distance2dsquared(player getcentroid(), mask.origin);

        if(var_f1b807e36f506e21 <= 625) {
          var_bc0e2be7e0b6e71c = player;
          break;
        }
      }

      if(var_bc0e2be7e0b6e71c) {
        break;
      }
    } else if(mask.var_b15b1bc47e459d78) {
      var_f1b807e36f506e21 = distance2dsquared(target getcentroid(), mask.origin);

      if(var_f1b807e36f506e21 <= 625) {
        break;
      }
    }

    forward = anglesToForward(mask.angles);
    result = trace::ray_trace(mask.origin, mask.origin + forward * 25, undefined, undefined, 1, 1);

    if(result["hittype"] == "hittype_world" && result["fraction"] >= 0.5) {
      break;
    }

    var_3773e7e597c6618c += step;

    if(var_5277b69d1a8c7666 > 0 && var_3773e7e597c6618c >= 1) {
      if(!isDefined(var_43dce45c65e3abf3)) {
        var_3773e7e597c6618c = 0;
        var_936762c4754e33d0 = getclosestpointonnavmesh(mask.origin) ?? undefined;

        if(isPlayer(target) || isbot(target) || isai(target)) {
          var_7e3983c4ec570831 = getclosestpointonnavmesh(target.origin) ?? undefined;
        } else {
          var_7e3983c4ec570831 = getclosestpointonnavmesh(target) ?? undefined;
        }

        if(isDefined(var_936762c4754e33d0) && isDefined(var_7e3983c4ec570831)) {
          var_3da7de2a38c36ae3 = findpathcustom(var_936762c4754e33d0, var_7e3983c4ec570831);
          var_cf4746117daa5dc3 = 0;
        } else {
          var_3da7de2a38c36ae3 = [];
        }
      } else if(distance2dsquared(mask.origin, target) < 10000) {
        target = function_c80123e7402eb296(target);

        if(isDefined(var_936762c4754e33d0) && isDefined(var_7e3983c4ec570831)) {
          var_3da7de2a38c36ae3 = findpathcustom(var_936762c4754e33d0, var_7e3983c4ec570831);
          var_cf4746117daa5dc3 = 0;
        } else {
          var_3da7de2a38c36ae3 = [];
        }
      }
    }

    if(var_3da7de2a38c36ae3.size > 0 && var_cf4746117daa5dc3 < var_3da7de2a38c36ae3.size - 1) {
      if(distance2dsquared(mask.origin, var_3da7de2a38c36ae3[var_cf4746117daa5dc3]) <= 10000) {
        var_cf4746117daa5dc3++;
      }
    }

    total_lifetime = var_20d0d91805a2e86 ?? 7.5;

    if(isPlayer(target) || isbot(target) || isai(target)) {
      var_a3da271baf6df721 = target getcentroid() + mask.var_abf5a57d341ff324 / total_lifetime * (randomfloatrange(-1, 1), randomfloatrange(-1, 1), randomfloatrange(-1, 1)) * 85 + (0, 0, 5);
    } else {
      var_a3da271baf6df721 = target + mask.var_abf5a57d341ff324 / total_lifetime * (randomfloatrange(-1, 1), randomfloatrange(-1, 1), randomfloatrange(-1, 1)) * 85 + (0, 0, 5);
    }

    if(var_3da7de2a38c36ae3.size > 0) {
      var_fc06f6db847e97f0 = var_3da7de2a38c36ae3[var_cf4746117daa5dc3];
      var_58ece150154635c = (var_fc06f6db847e97f0[0], var_fc06f6db847e97f0[1], var_fc06f6db847e97f0[2] + 85);
    } else {
      var_58ece150154635c = var_a3da271baf6df721;
    }

    target_pos = vectorlerp(var_a3da271baf6df721, var_58ece150154635c, var_5277b69d1a8c7666);
    var_da20088ae67ad678 = target_pos - mask.origin;
    var_95f9095c0eeae0a6 = vectortoangles(var_da20088ae67ad678);
    current_angles = mask.angles;
    var_81584257725f60b9 = abs(angleclamp180(var_95f9095c0eeae0a6[1] - current_angles[1]));
    var_2b895609436a1e3a = 1 - var_81584257725f60b9 / 180 * 0.85;
    new_pos = mask.origin + forward * speed * var_2b895609436a1e3a;
    mask moveTo(new_pos, step);
    total_lifetime = var_20d0d91805a2e86 ?? 7.5;
    var_19b19d4c19f1621a = mask.var_abf5a57d341ff324 / total_lifetime * randomfloatrange(-1, 1) * 85;
    var_95f9095c0eeae0a6 = (var_95f9095c0eeae0a6[0], var_95f9095c0eeae0a6[1], var_19b19d4c19f1621a);
    mask rotateTo(var_95f9095c0eeae0a6, step);
    mask.old_pos = mask.origin;
    wait step;
    mask.var_abf5a57d341ff324 -= step;
    total_lifetime = var_20d0d91805a2e86 ?? 7.5;

    if(mask.var_abf5a57d341ff324 < total_lifetime / 6) {}
  }

  if(!mask.var_19651229da0e72e9) {
    if(mask.var_b15b1bc47e459d78) {
      mask thread function_5782067a20f23027(0, 1, undefined);
      return;
    }

    if(!isDefined(var_43dce45c65e3abf3)) {
      mask thread function_5782067a20f23027(0, 1, var_bc0e2be7e0b6e71c);
      return;
    }

    mask thread function_5782067a20f23027(1, 0, var_bc0e2be7e0b6e71c);
  }
}

function function_c80123e7402eb296(var_ee7d95e51e1e54f2) {
  var_e4036970b3306a95 = utility::function_b7f3d374aa10aa51("oyo_m_move_struct", "targetname", var_ee7d95e51e1e54f2, 400);

  if(!var_e4036970b3306a95 || var_e4036970b3306a95.size <= 1) {
    var_e4036970b3306a95 = utility::getStructArray("oyo_m_move_struct", "targetname");
  }

  var_dfa493471c9ac822 = utility::function_b7f3d374aa10aa51("oyo_m_move_struct", "targetname", var_ee7d95e51e1e54f2, 110);
  var_812efba24055d1a9 = [];

  foreach(possible_target in var_e4036970b3306a95) {
    if(!arraycontains(var_dfa493471c9ac822, possible_target)) {
      var_812efba24055d1a9[var_812efba24055d1a9.size] = possible_target;
    }
  }

  if(var_812efba24055d1a9.size == 0) {
    var_812efba24055d1a9 = utility::getStructArray("oyo_m_move_struct", "targetname");
  }

  var_5990ce3727e634d1 = utility::array_random(var_812efba24055d1a9);
  return var_5990ce3727e634d1.origin;
}

function function_5782067a20f23027(var_7c5da28c24f117ca = 1, var_1d4134f1ece82db5 = 1, var_bc0e2be7e0b6e71c = undefined, var_b15b1bc47e459d78 = 0) {
  level endon(#"game_ended");
  var_99975e78a077581a = self.linkedchildren[0];
  mask = self;

  if(var_7c5da28c24f117ca) {
    forward = anglesToForward(mask.angles);
    var_344c8eb394a3f736 = mask.origin + forward * 45;
    dest = getclosestpointonnavmesh(var_344c8eb394a3f736);
    control_pos = dest + (0, 0, 60);
    mask utility::function_8001268940441423(mask.origin, dest, control_pos, 0.8);

    if(mask.var_7d6a2b058ab80ed6) {
      level notify(#"hash_b5b2753b53b16cd2", dest);
    } else if(!var_1d4134f1ece82db5 && !level utility::flag("hornet_mq_onryo_killed")) {
      var_5359a5365cc63c27 = randomintrange(0, 5);
      spawner = {
        #angles: (0, 0, 0), #origin: dest
      };
      level thread function_bffc448792f681e2(var_5359a5365cc63c27, spawner, 1);
    }
  }

  var_99975e78a077581a utility::scriptable_clearparententity();
  var_99975e78a077581a utility::function_7c10ea82c1e305b8("projectile_fx", "impact");

  if(var_1d4134f1ece82db5) {
    if(!var_b15b1bc47e459d78) {
      nearby_players = getplayersinradius(mask.origin, 150);

      foreach(player in nearby_players) {
        var_f1b807e36f506e21 = distance2dsquared(player.origin, mask.origin);

        if(var_f1b807e36f506e21 > 10000) {
          var_6b5b7ae1fe8e66dd = 1 - var_f1b807e36f506e21 / 2500;
        } else {
          var_6b5b7ae1fe8e66dd = 1;
        }

        dmg = 45 * var_6b5b7ae1fe8e66dd;
        dmg = clamp(dmg, 17, 45);
        player dodamage(dmg, mask.origin, mask, mask, "MOD_EXPLOSIVE", level.weaponnone, "none", undefined, 1073741824);
      }

      if(var_bc0e2be7e0b6e71c) {}
    } else {
      level.hornet_mq.Onryo dodamage(level.hornet_mq.Onryo.maxhealth * 1.5, mask.origin);
    }
  }

  if(mask) {
    mask delete();
  }

  if(var_99975e78a077581a) {
    var_99975e78a077581a utility::delaycall(0.5, &freescriptable);
  }
}

function function_a8b47b90b47172fe() {
  foreach(projectile in level.hornet_mq.var_6407b410be8174bf) {
    projectile thread function_5782067a20f23027(1, 0, undefined);
  }

  level.hornet_mq.var_6407b410be8174bf = [];
}

function function_4bd1adbc952a8d7(spawn_loc) {
  orb = spawnscriptable("zm_sat_hornet_mq_oyo_orb", spawn_loc + (0, 0, 5), (0, 0, 0));
  time_elapsed = 0;
  step = 0.1;
  var_98b8760b26046d90 = undefined;

  while(time_elapsed < 10) {
    foreach(player in level.players) {
      if(distance2dsquared(player.origin, orb.origin) < 1600) {
        var_98b8760b26046d90 = player;
        break;
      }
    }

    if(var_98b8760b26046d90) {
      break;
    }

    if(time_elapsed >= 5 && !orb.var_54edb4626ae63ba9) {
      orb.var_54edb4626ae63ba9 = 1;
      orb utility::function_7c10ea82c1e305b8("fx", "flicker");
    }

    time_elapsed += step;
    wait step;
  }

  if(var_98b8760b26046d90) {
    var_98b8760b26046d90.health = int(min(var_98b8760b26046d90.health + 20, var_98b8760b26046d90.maxhealth));
  }

  orb utility::function_7c10ea82c1e305b8("fx", "grabbed");
  orb utility::delaycall(0.5, &freescriptable);
}

function function_85c2993ebeb16844(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "zm_sat_hornet_mq_f_mask") {
    return;
  }

  if(!instance.linkedparent) {
    return;
  }

  if(!isPlayer(eattacker)) {
    return;
  }

  if(instance.linkedparent.health - idamage <= 0) {
    var_838caad217384a1b = 1;
    instance.var_19651229da0e72e9 = 1;
    eattacker damagefeedback::updatehitmarker("standard", 1, 0, 0, undefined);
  } else {
    eattacker damagefeedback::updatehitmarker("standard", 0, 0, 0, undefined);
  }

  instance.linkedparent.health -= idamage;

  if(var_838caad217384a1b && isDefined(objweapon) && objweapon.basename == "sat_ww_hornet_zm") {
    var_1df3fb4d168db8af = instance.linkedparent.origin;
    var_7046f3d29bbd4151 = instance.linkedparent.angles;
    level thread function_258d19d800cb47c3(var_1df3fb4d168db8af, var_7046f3d29bbd4151);
  }
}

function function_bec07aed081d6e54(Onryo) {
  level endon(#"game_ended");
  Onryo endon(#"death");

  if(Onryo.var_e93bd4609ecde646) {
    return;
  }

  Onryo.var_e93bd4609ecde646 = 1;
  level utility::flag_set("onryo_multi_mask_active");
  level function_ecc91637c2a6fbb1();
  Onryo.var_99ae508ac039ff18 = 1;
  level function_a8b47b90b47172fe();
  var_d4592650d8734f9b = Onryo.origin;
  Onryo val::set("mq_hvt_oyo_val_ref", "damage", 0);
  Onryo val::set("mq_hvt_oyo_val_ref", "death", 0);
  Onryo val::set("mq_hvt_oyo_val_ref", "show_healthbar", 0);
  fx = spawnscriptable("zm_sat_hornet_mq_oyo_fx", var_d4592650d8734f9b);
  fx utility::function_7c10ea82c1e305b8("fx", "multi_mask");
  fx utility::delaycall(2, &freescriptable);
  var_22b330f6c6d6bcc3 = utility::getStruct("oyo_mm_tp_loc", "targetname");
  Onryo setOrigin(var_22b330f6c6d6bcc3.origin);
  Onryo thread function_100f383be6d5cd50(var_22b330f6c6d6bcc3.origin);
  Onryo utility::function_7c10ea82c1e305b8("icon", "idle");
  Onryo.var_bfbdd882fff3fed0 = 1;
  Onryo.var_2fc3a5fb762afb6e = 1;
  var_5f4d19ee2f1cae92 = {
    #origin: Onryo.origin
  };
  var_90c780473cb73109 = Onryo zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_5f4d19ee2f1cae92, 3, undefined, 0);
  var_f326c3d7e158dc28 = level.players.size > 1 ? 9 : 6;
  var_5b6032ba97fa81f0 = randomintrange(0, var_f326c3d7e158dc28);
  a_spawn_locs = utility::function_950fed9c7e18b522(var_d4592650d8734f9b, 30, var_f326c3d7e158dc28, 0);

  for(i = 0; i < var_f326c3d7e158dc28; i++) {
    loc = a_spawn_locs[i];
    var_f8affa33d075e921 = vectortoangles(loc - var_d4592650d8734f9b);
    var_ecefb6159af316b1 = var_f8affa33d075e921[1];
    spawn_angle = var_f8affa33d075e921 + (0, 90, 90);
    var_43dce45c65e3abf3 = {};
    var_43dce45c65e3abf3.var_5d349e527d5606b0 = 50;
    var_43dce45c65e3abf3.var_68adf9e2e6f7547b = 1.5;
    var_43dce45c65e3abf3.var_ff4fb4d0bfef4af9 = 0.75;
    var_43dce45c65e3abf3.var_775c5cb14f235491 = 50;
    var_43dce45c65e3abf3.var_20d0d91805a2e86 = 9999;
    var_43dce45c65e3abf3.var_7d6a2b058ab80ed6 = i == var_5b6032ba97fa81f0 ? 1 : 0;
    var_43dce45c65e3abf3.var_4920f16b2de6c6b9 = var_d4592650d8734f9b;
    var_43dce45c65e3abf3.var_ef1fdce2c3de9339 = 5;
    level thread function_327ff5cd89d75d8a(loc, spawn_angle, var_ecefb6159af316b1, undefined, 0.95, var_43dce45c65e3abf3);
  }

  level waittill(#"hash_b5b2753b53b16cd2", var_c23a8cb334b43f16);
  level utility::flag_clear("onryo_multi_mask_active");
  level function_ecc91637c2a6fbb1();
  level function_a8b47b90b47172fe();
  Onryo zombie_attractor_manager::function_dcfb4c31f1d97cd2(var_90c780473cb73109);
  Onryo setOrigin(var_c23a8cb334b43f16);
  Onryo utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal_traverse_teleport");
  Onryo utility::function_7c10ea82c1e305b8("icon", "active");
  Onryo.var_bfbdd882fff3fed0 = 0;
  Onryo.var_2fc3a5fb762afb6e = 0;
  Onryo val::reset_all("mq_hvt_oyo_val_ref");
  Onryo.var_99ae508ac039ff18 = 0;
  var_772501ce9a0c24da = 0.85;
  Onryo zombie_stun::stun_ai(var_772501ce9a0c24da, "stunned_on");
  wait var_772501ce9a0c24da;
  Onryo.var_e93bd4609ecde646 = 0;
}

function function_100f383be6d5cd50(var_22b330f6c6d6bcc3) {
  self endon(#"death");
  level endon(#"hash_b5b2753b53b16cd2");

  while(self.var_e93bd4609ecde646) {
    wait 0.1;

    if(distance2dsquared(self.origin, var_22b330f6c6d6bcc3) >= 2500) {
      self setOrigin(var_22b330f6c6d6bcc3);
      continue;
    }

    break;
  }
}

function function_258d19d800cb47c3(spawn_loc, spawn_angles) {
  mask = utility::spawn_model("tag_origin", spawn_loc, (0, 0, 0));
  mask.health = 50;
  mask.var_abf5a57d341ff324 = 3.75;
  mask.old_pos = mask.origin;
  mask.var_b15b1bc47e459d78 = 1;
  var_99975e78a077581a = spawnscriptable(%"zm_sat_hornet_mq_f_mask", spawn_loc, spawn_angles);
  waitframe();
  var_99975e78a077581a utility::scriptable_setparententity(mask, (0, 0, 0), (0, 90, 90));
  var_99975e78a077581a utility::function_7c10ea82c1e305b8("projectile_fx", "missile_projectile");
  var_99975e78a077581a utility::function_7c10ea82c1e305b8("collision", "on");
  var_99975e78a077581a utility::function_7c10ea82c1e305b8("health", "fmask_damageable");
  mask thread function_76c8315e2eb68456(spawn_loc, spawn_angles, level.hornet_mq.Onryo, 0.6);
}

function function_886f2a5ba054ca92() {
  level endon(#"game_ended");
  level.hornet_mq.Onryo endon(#"death");
  level.hornet_mq.var_f62d4df2791ba151 = getEnt("mq_oyo_enct_trig", #targetname);
  level.hornet_mq.var_f62d4df2791ba151.occupants = [];
  level.hornet_mq.var_f62d4df2791ba151 childthread function_1f111599e0f24fc1();
  var_cfdcb332178e0755 = ["zone_main_bailey_a", "zone_main_bailey_b", "zone_main_bailey_c"];
  var_a65a556e144e8c0b = zone_spawner::function_20c574a6ba7cc5c6(var_cfdcb332178e0755, "zombie_base");

  while(true) {
    level.hornet_mq.var_f62d4df2791ba151.occupants = utility::array_removedead_or_dying(level.hornet_mq.var_f62d4df2791ba151.occupants);
    baseline = level.players.size > 1 ? 20 : 10;

    if(level.hornet_mq.var_f62d4df2791ba151.occupants.size < baseline) {
      spawner = utility::array_random(var_a65a556e144e8c0b);
      var_5359a5365cc63c27 = randomintrange(0, 5);
      level function_bffc448792f681e2(var_5359a5365cc63c27, spawner, 1);
    }

    wait 3;
  }
}

function function_1f111599e0f24fc1() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", ent);

    if(!isagent(ent)) {
      continue;
    }

    if(!arraycontains(self.occupants, ent)) {
      self.occupants[self.occupants.size] = ent;
    }
  }
}

function function_26536f8132157ac5(params) {
  if(self.health - params.idamage > 0) {
    return;
  }

  val::set("mq_hvt_oyo_val_ref", "damage", 0);
  val::set("mq_hvt_oyo_val_ref", "death", 0);
  val::set("mq_hvt_oyo_val_ref", "show_healthbar", 0);
  thread function_423bd68813cf1b66(params.eattacker);
}

function function_423bd68813cf1b66(attacker) {
  if(self.var_decdde16c256c29b) {
    return;
  }

  self.var_decdde16c256c29b = 1;
  fx = spawnscriptable("zm_sat_hornet_mq_oyo_fx", self.origin, self.angles);
  fx utility::function_7c10ea82c1e305b8("fx", "disappear");
  zombie_stun::stun_ai(2, "stunned_on");
  wait 2;
  var_e6305a8f3ccd40de = utility::getStructArray("mq_oyo_ptp_exit_loc", "targetname");
  var_e6305a8f3ccd40de = arrayrandomize(var_e6305a8f3ccd40de);
  val::reset_all("mq_hvt_oyo_val_ref");
  fx freescriptable();
  level thread function_91fc1a986ea964d4(attacker);
  self kill(self.origin, attacker);
}

function function_91fc1a986ea964d4(attacker) {
  var_8ca311279e3ced0e = gettime();
  var_582aac4888813da8 = 9;

  if(isPlayer(attacker)) {
    attacker function_2a6deff157d1165a(#"hash_40d0ca564af6f37a", #"bc_flavor_player_positive", 1);

    if(!attacker zm_vo::function_c8eac744bb525580()) {
      wait var_582aac4888813da8;
    }
  } else {
    selected_player = undefined;
    var_8efd04eacfd84f5e = 0;

    foreach(player in level.players) {
      if(player zm_vo::function_c8eac744bb525580()) {
        selected_player = player;
        var_8efd04eacfd84f5e = 1;
        break;
      }
    }

    if(!isDefined(selected_player)) {
      selected_player = utility::array_random(level.players);
    }

    selected_player function_2a6deff157d1165a(#"hash_40d0ca564af6f37a", #"bc_flavor_player_positive", 1);

    if(!var_8efd04eacfd84f5e) {
      wait var_582aac4888813da8;
    }
  }

  for(current_time = gettime(); utility::function_6f5d2e1f1ff70482(current_time) <= utility::function_6f5d2e1f1ff70482(var_8ca311279e3ced0e) + var_582aac4888813da8; current_time = gettime()) {
    wait 0.1;
  }

  level utility::flag_set("hornet_mq_onryo_defeat_vo_played");
}

function function_1ba9a9bc5c85bd1b(params) {}

function function_640a1d907536f197() {
  self endon(#"death_or_disconnect");
  weaponnone = makeweapon("none");
  curweap = self getcurrentweapon();
  self.var_90333b71551aeac0 = 1;
  wait 0.338;
  self.var_90333b71551aeac0 = 0;
  self.var_355d308d45478a62 = 1;
  function_f208aae54c373165(0, 0);
  self notify(#"hash_4d167bb254d68b3e");
}

function function_b002fc31a91d9363() {
  self endon(#"death_or_disconnect");

  if(!self.var_355d308d45478a62) {
    return;
  }

  weaponnone = makeweapon("none");
  curweap = self getcurrentweapon();

  if(!issameweapon(curweap, weaponnone)) {
    utility::callsharedfunc(#"gasmask", #"playequipgesture", 0);
  }

  self.var_90333b71551aeac0 = 1;
  wait 0.521;
  self.var_90333b71551aeac0 = 0;
  self.var_355d308d45478a62 = 0;
  function_a93bcdcd417490f7();
  self notify(#"hash_d0802e928dce8a31");
}

function function_f208aae54c373165(fadeintime, delaytime) {
  self.var_6edde9d3402c8d4d = newclienthudelem(self);
  self.var_6edde9d3402c8d4d.x = 0;
  self.var_6edde9d3402c8d4d.y = 0;
  self.var_6edde9d3402c8d4d.alignx = "left";
  self.var_6edde9d3402c8d4d.aligny = "top";
  self.var_6edde9d3402c8d4d.horzalign = "fullscreen";
  self.var_6edde9d3402c8d4d.vertalign = "fullscreen";
  self.var_6edde9d3402c8d4d setshader("foxmask_overlay_delta", 640, 480);
  self.var_6edde9d3402c8d4d.sort = -10;
  self.var_6edde9d3402c8d4d.archived = 1;

  if(isbrgamemode()) {
    self.var_6edde9d3402c8d4d.alpha = 0;

    if(isDefined(fadeintime)) {
      if(isDefined(delaytime)) {
        wait delaytime;
      }

      if(isDefined(self.var_6edde9d3402c8d4d)) {
        self.var_6edde9d3402c8d4d fadeovertime(fadeintime);
      }
    }
  }

  if(isDefined(self.var_6edde9d3402c8d4d)) {
    self.var_6edde9d3402c8d4d.alpha = 1;
    self.var_6edde9d3402c8d4d.lowresbackground = 1;
  }
}

function function_96250850bbe198df(fadeouttime) {
  self.var_6edde9d3402c8d4d.alpha = 1;
  self.var_6edde9d3402c8d4d fadeovertime(fadeouttime);
  self.var_6edde9d3402c8d4d.alpha = 0;
}

function function_a93bcdcd417490f7(fadeouttime, delaytime) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(self.var_6edde9d3402c8d4d)) {
    return;
  }

  if(isDefined(fadeouttime)) {
    if(isDefined(delaytime)) {
      wait delaytime;
    }

    if(isDefined(self.var_6edde9d3402c8d4d)) {
      function_96250850bbe198df(fadeouttime);
      wait fadeouttime;
    }
  }

  if(isDefined(self.var_6edde9d3402c8d4d)) {
    self.var_6edde9d3402c8d4d destroy();
    self.var_6edde9d3402c8d4d = undefined;
  }
}

function private function_89266a24d0006d65(subclass, var_84fd8ed7c7b06f95, additional_params) {
  if(isstring(var_84fd8ed7c7b06f95)) {
    zone = utility::getStruct(var_84fd8ed7c7b06f95, "targetname");
    zombie = agent_spawner::function_a55a10f85b2c3acf(subclass, "zone", {
      #zones: [zone]
    });
  } else if(isstruct(var_84fd8ed7c7b06f95)) {
    zombie = agent_manager::spawn_agent(subclass, var_84fd8ed7c7b06f95.origin, var_84fd8ed7c7b06f95.angles, "team_two_hundred");
  }

  if(!isDefined(zombie)) {
    return;
  }

  zombie endon(#"death");
  throttle::throttle_wait_in_queue(level.hornet_mq.throttle, zombie);

  if(!isDefined(zombie)) {
    return;
  }

  if(isDefined(additional_params)) {
    if(additional_params.var_d52edc180edbc2fd) {
      zombie.var_a8fa61d92872fc74 = 1;
    }

    if(additional_params.var_93fec5f95fe6e89f) {
      var_93fec5f95fe6e89f = additional_params.var_93fec5f95fe6e89f;
    }

    if(additional_params.var_241efc7b886a40e2) {
      var_241efc7b886a40e2 = additional_params.var_241efc7b886a40e2;
    }

    if(additional_params.var_42598999191bb358) {
      zombie.var_1c0e0c6ae48aa459 = 1;
    }
  }

  round_number = zm_round_logic::function_c00961f92fc28240();
  round_difficulty = round_number;

  if(var_93fec5f95fe6e89f) {
    if(var_93fec5f95fe6e89f > round_difficulty) {
      round_difficulty = var_93fec5f95fe6e89f;
    }
  }

  zombie zombie_utils::function_b9f07a39b299f9d6(round_difficulty);

  if(var_241efc7b886a40e2 && isDefined(zombie)) {
    zombie zombie_utils::function_a8ce00e0448cb6f0(var_241efc7b886a40e2, "mq_quest_generic_spawn_speed_override", 6);
  }

  zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
  zombie.ignore_enemy_count = 1;
  zombie.kiastring = #"zombie_kia_mission_kill";
  return zombie;
}

function private function_8b9daf36eb8b2e7e(spawn_origin, goal_position, var_5a349ab68e4b2fdf = 0, var_bca2986aebc261d0 = 1, var_5308a14af7d8f7b3 = "purple") {
  trail = utility::spawn_model(%"tag_origin", spawn_origin);
  trail.var_6d1f4eea7a61cb99 = spawnscriptable(%"hash_4e68e6007d1b74b3", trail.origin, trail.angles);
  waitframe();
  trail.var_6d1f4eea7a61cb99 utility::scriptable_setparententity(trail);
  trail.var_6d1f4eea7a61cb99 utility::function_7c10ea82c1e305b8("visual", var_5308a14af7d8f7b3);
  trail moveTo(goal_position, var_bca2986aebc261d0, var_bca2986aebc261d0 / 4);
  trail waittill(#"movedone");
  trail.var_6d1f4eea7a61cb99 utility::function_7c10ea82c1e305b8("impact", var_5308a14af7d8f7b3);
  waitframe();
  trail.var_6d1f4eea7a61cb99 freescriptable();
  trail delete();
}

function private function_8f370c37e2e751f2(spawn_origin, goal_position, var_5a349ab68e4b2fdf, var_bca2986aebc261d0, var_5308a14af7d8f7b3 = "purple", var_49d82b40197d0b6e = undefined) {
  control_pos = (spawn_origin + goal_position) / 2 + (0, 0, randomfloatrange(30, 55));

  if(!isDefined(var_5a349ab68e4b2fdf)) {
    var_5a349ab68e4b2fdf = 0;
  }

  if(!isDefined(var_bca2986aebc261d0)) {
    var_bca2986aebc261d0 = 1;
  }

  trail = utility::spawn_model(%"tag_origin", spawn_origin);
  trail.var_6d1f4eea7a61cb99 = spawnscriptable(%"hash_4e68e6007d1b74b3", trail.origin, trail.angles);
  waitframe();
  trail.var_6d1f4eea7a61cb99 utility::scriptable_setparententity(trail);
  trail.var_6d1f4eea7a61cb99 utility::function_7c10ea82c1e305b8("visual", var_5308a14af7d8f7b3);
  path_percent = var_49d82b40197d0b6e.path_percent ?? 1;
  trail utility::function_8001268940441423(spawn_origin, goal_position, control_pos, var_bca2986aebc261d0, 0, 0, path_percent);
  trail.var_6d1f4eea7a61cb99 utility::function_7c10ea82c1e305b8("impact", var_5308a14af7d8f7b3 + "_impact");
  trail.var_6d1f4eea7a61cb99 utility::delaycall(1, &freescriptable);
  trail utility::delaycall(1, &delete);
}

function private function_3af0d41e96e34a46(bundle, origin, angles = undefined) {
  if(!isDefined(angles)) {
    angles = (0, 0, 0);
  }

  itembundle = getscriptbundle(bundle);
  spawnoptions = common_item::function_65c7b093a7001815(origin, angles);
  spawnoptions.critical = 1;
  spawnoptions.var_fd47e835523b473f = 1;
  item = common_item::function_61c2c0251e742ffd(itembundle, 1, spawnoptions);
  return item;
}

function private function_31ef760692440b42(bundle, origin, angles = undefined) {
  if(!isDefined(angles)) {
    angles = (0, 0, 0);
  }

  itembundle = getscriptbundle(bundle);
  spawnoptions = common_item::function_bc5ff2958b71a708(origin, angles);
  spawnoptions.critical = 1;
  spawnoptions.var_fd47e835523b473f = 1;
  item = common_item::function_61c2c0251e742ffd(itembundle, 1, spawnoptions);
  return item;
}

function private quest_item_used(params) {
  itembundle = params.bundle;
  item = params.scriptable;
  player = params.player;

  switch (itembundle.ref) {
    case #"hash_f508beeca306a11d":
      level utility::flag_set("mq_step_15_complete");
      level function_9947038abd0d1056(#"hash_fa274a1e26028ff3", player);
      var_b6c2602c34edf875 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
      var_b6c2602c34edf875 = utility::function_5362640c80ccf9c5(var_b6c2602c34edf875, 3);
      level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_b6c2602c34edf875);
      player thread function_2a6deff157d1165a(#"hash_e21cbe3b3ef5b6eb", #"hash_5212ed7ec42f115a", 1.25);
      return;
    case #"hash_2031afad21bebf07":
      level function_fd1996af0db6a8ca(13);
      level function_9947038abd0d1056(#"hank", player);
      level thread function_a458e12004e428f1(item.origin);
      return;
    case #"hash_37d6402e2bfc3062":
      level utility::flag_set("mq_player_got_ev_sus_p");
      level function_fd1996af0db6a8ca(2);
      level function_9947038abd0d1056(#"pip", player);
      level utility::delaycall(level.framedurationseconds, &function_1805638627b4a07e, [0, 1, 2], "mq_step_7_complete");
      level thread function_a458e12004e428f1(item.origin);

      if(isDefined(player) && !level utility::flag("hornet_mq_first_ev_sus_picked_up")) {
        level utility::flag_set("hornet_mq_first_ev_sus_picked_up");
        player thread function_2a6deff157d1165a(undefined, #"bc_flavor_player_positive", 0.5);
      }

      return;
    case #"hash_ca0bdfc4a4594d6a":
      level utility::flag_set("mq_player_got_ev_sus_ca");
      level function_fd1996af0db6a8ca(1);
      level function_9947038abd0d1056(#"case", player);
      level utility::delaycall(level.framedurationseconds, &function_1805638627b4a07e, [0, 1, 2], "mq_step_7_complete");
      level thread function_a458e12004e428f1(item.origin);

      if(isDefined(player) && !level utility::flag("hornet_mq_first_ev_sus_picked_up")) {
        level utility::flag_set("hornet_mq_first_ev_sus_picked_up");
        player thread function_2a6deff157d1165a(undefined, #"bc_flavor_player_positive", 0.5);
      }

      return;
    case #"hash_625514c46e05cfbf":
      level utility::flag_set("mq_player_got_ev_sus_co");
      level function_fd1996af0db6a8ca(0);
      level function_9947038abd0d1056(#"hash_f60bfd190d07973d", player);
      level utility::delaycall(level.framedurationseconds, &function_1805638627b4a07e, [0, 1, 2], "mq_step_7_complete");
      level thread function_a458e12004e428f1(item.origin);

      if(isDefined(player) && !level utility::flag("hornet_mq_first_ev_sus_picked_up")) {
        level utility::flag_set("hornet_mq_first_ev_sus_picked_up");
        player thread function_2a6deff157d1165a(undefined, #"bc_flavor_player_positive", 0.5);
      }

      return;
    case #"hash_3bc1dce00de56fa0":
      level utility::flag_set("mq_player_got_ev_acc_g");
      level function_fd1996af0db6a8ca(3);
      level function_9947038abd0d1056(#"hash_46cb6318e27fb955", player);
      level function_1805638627b4a07e([3, 4, 5], "mq_step_12_complete");
      level thread function_a458e12004e428f1(item.origin);
      player thread function_2a6deff157d1165a(#"hash_7030515691c2e08c", #"bc_flavor_player_positive", 0.25);
      return;
    case #"hash_312be53c579757df":
      level utility::flag_set("mq_player_got_ev_acc_n");
      level function_fd1996af0db6a8ca(4);
      level function_9947038abd0d1056(#"hat", player);
      level function_1805638627b4a07e([3, 4, 5], "mq_step_12_complete");
      level thread function_a458e12004e428f1(item.origin);
      player thread function_2a6deff157d1165a(#"hash_27333e8fd5878f5c", #"bc_flavor_player_positive", 0.25);
      return;
    case #"hash_2eec3c363ac7bb31":
      level utility::flag_set("mq_player_got_ev_acc_m");
      level function_fd1996af0db6a8ca(5);
      level function_9947038abd0d1056(#"hash_e71fa2190541574b", player);
      level function_1805638627b4a07e([3, 4, 5], "mq_step_12_complete");
      level thread function_a458e12004e428f1(item.origin);
      player thread function_2a6deff157d1165a(#"hash_8d892dd16a7eaba5", #"bc_flavor_player_positive", 0.25);
      return;
    case #"hash_c4cb7aa808e62fc0":
      level utility::flag_set("mq_player_got_f_poi");
      level function_fd1996af0db6a8ca(7);
      level function_9947038abd0d1056(#"hash_dc906d18febce179", player);
      level function_1805638627b4a07e([6, 7, 8], "mq_step_19_complete");
      level thread function_a458e12004e428f1(item.origin);
      player thread function_2a6deff157d1165a(#"hash_28ee8576b55b50e6", #"bc_flavor_player_positive", 0.25);
      return;
    case #"hash_4d055f2e36ceadc0":
      level utility::flag_set("mq_player_got_p_poi");
      level function_fd1996af0db6a8ca(8);
      level function_9947038abd0d1056(#"hash_97c4dd0e3fe0fad8", player);
      level function_1805638627b4a07e([6, 7, 8], "mq_step_19_complete");
      level thread function_a458e12004e428f1(item.origin);
      player thread function_2a6deff157d1165a(#"hash_a98ae3af391c1d77", #"bc_flavor_player_positive", 0.25);
      return;
    case #"hash_edff6ae1cac7d4c5":
      level utility::flag_set("mq_player_got_fl_poi");
      level function_fd1996af0db6a8ca(6);
      level function_9947038abd0d1056(#"hash_353d73dcd4cf7d1", player);
      level function_1805638627b4a07e([6, 7, 8], "mq_step_19_complete");
      level thread function_a458e12004e428f1(item.origin);
      player thread function_2a6deff157d1165a(#"hash_c3d972e9c5772bb9", #"bc_flavor_player_positive", 0.25);
      return;
    case #"hash_eb880dbe57f08565":
      level utility::flag_set("mq_player_got_fbud");
      level function_9947038abd0d1056(#"hash_345ff3dcd40fe6d", player);
      level function_998f295b67b2b615();
      var_b6c2602c34edf875 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
      var_b6c2602c34edf875 = utility::function_5362640c80ccf9c5(var_b6c2602c34edf875, 4);
      level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_b6c2602c34edf875);
      player thread function_2a6deff157d1165a(undefined, #"bc_flavor_player_positive", 0.5);
      return;
    case #"hash_15771bba77e2f815":
      level utility::flag_set("mq_player_got_pch");
      level function_9947038abd0d1056(#"pch", player);
      level function_8378410e50e85615();
      level thread function_98352a2c73c286b4();
      player thread function_2a6deff157d1165a(#"hash_2bd4878806ab0471", #"hash_5212ed7ec42f115a");
      return;
    case #"hash_1261f9c8b7538a7e":
      level function_fd1996af0db6a8ca(9);
      level function_9947038abd0d1056(#"hash_74ec3def5fa94222", player);
      level function_1805638627b4a07e([9, 10, 11], "mq_step_26_complete");
      level utility::delaycall(level.framedurationseconds, &function_ecc91637c2a6fbb1);
      level thread function_a458e12004e428f1(item.origin);
      player thread function_2a6deff157d1165a(#"hash_f1d44c74ac39c5a0", #"hash_5212ed7ec42f115a", 0.25);
      return;
    case #"hash_9414996bb10d2292":
      level function_fd1996af0db6a8ca(10);
      level function_9947038abd0d1056(#"hash_dda83a9864de255f", player);
      level function_1805638627b4a07e([9, 10, 11], "mq_step_26_complete");
      level utility::delaycall(level.framedurationseconds, &function_ecc91637c2a6fbb1);
      level thread function_a458e12004e428f1(item.origin);
      player thread function_2a6deff157d1165a(#"hash_ae71fc6004fdd44b", #"hash_5212ed7ec42f115a", 0.25);
      return;
    case #"hash_908bf187cb226e0b":
      level function_fd1996af0db6a8ca(11);
      level function_9947038abd0d1056(#"hrs", player);
      level function_1805638627b4a07e([9, 10, 11], "mq_step_26_complete");
      level utility::delaycall(level.framedurationseconds, &function_ecc91637c2a6fbb1);
      level thread function_a458e12004e428f1(item.origin);
      player thread function_2a6deff157d1165a(#"hash_635c27e7fc559b45", #"hash_5212ed7ec42f115a", 0.25);
      return;
    case #"hash_608b8e5f66cbb247":
      level utility::flag_set("mq_step_28_complete");
      return;
    case #"hash_f82aab8b1d66f821":
      level function_fd1996af0db6a8ca(12);
      level function_9947038abd0d1056(#"carv", player);
      level utility::flag_set("mq_player_got_ev_mot_take");
      level function_ecc91637c2a6fbb1();
      level thread function_a458e12004e428f1(item.origin);
      player thread function_2a6deff157d1165a(#"hash_602bb77309fffe1b", #"bc_flavor_player_positive", 0.25);
      return;
    case #"hash_c85e8cac00eacd":
      level function_fd1996af0db6a8ca(14);
      level function_9947038abd0d1056(#"med", player);
      level utility::flag_set("mq_step_31_complete");
      level function_ecc91637c2a6fbb1();
      level thread function_a458e12004e428f1(item.origin);
      player thread function_2a6deff157d1165a(#"hash_b807d38f8f67a62c", #"bc_flavor_player_positive", 0.25);
      return;
    case #"hash_a07d29f60b9b2ee5":
      level function_9947038abd0d1056(#"pur", player);
      level utility::flag_set("mq_step_9_complete");
      player thread function_2a6deff157d1165a(#"hash_ef04c7e2e1e2527f", #"hash_5212ed7ec42f115a", 0.25);
      return;
    default:
      return;
  }
}

function private function_44da2a208ba2b248(instance, part, state, player, bautouse, usestring) {
  if(!isDefined(instance)) {
    return;
  }

  switch (instance.type) {
    case #"hash_dd5e00c056a94e7b":
      function_ba82c5ccc4f941d6(instance, part, state, player, bautouse, usestring);
      break;
    case #"hash_9072ea37fee00aff":
      function_778c2d8f2240c88a(instance, part, state, player, bautouse, usestring);
      break;
    case #"hash_77ace9135031b2da":
      function_4f7a810805fa1c9f(instance, part, state, player, bautouse, usestring);
      break;
    case #"hash_a4fc9047daa13c2a":
      function_82be991de4ef9308(instance, part, state, player, bautouse, usestring);
      break;
    case #"hash_d7b27617ab8682aa":
      function_389ce5fca9aeb74b(instance, part, state, player, bautouse, usestring);
      break;
    case #"hash_913fa536745ad4cc":
      function_7405f53addf7ae1e(instance, part, state, player, bautouse, usestring);
      break;
  }
}

function function_fd1996af0db6a8ca(var_30ba83ff8bc20cc0) {
  level.hornet_mq.var_bf79654b8635e648 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a") ?? 0;
  level.hornet_mq.var_bf79654b8635e648 = utility::function_5362640c80ccf9c5(level.hornet_mq.var_bf79654b8635e648, var_30ba83ff8bc20cc0);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a", level.hornet_mq.var_bf79654b8635e648);

  foreach(var_d7eabb0d1c802dc9 in [21, 26, 23, 22, 24, 25]) {
    if(var_30ba83ff8bc20cc0 == var_d7eabb0d1c802dc9) {
      level function_1e65c5f86f678780(var_30ba83ff8bc20cc0);
    }
  }
}

function function_220bd50c7f2a1b6e() {
  level endon(#"game_ended");
  wait 1;

  if(level.var_1e1564f4cf6aa674) {
    level utility::flag_wait("mq_directed_revealed_screen_mot");
    level function_ecc91637c2a6fbb1();
  }

  if(level utility::flag("hornet_mq_solve_enabled")) {
    return;
  }

  level utility::flag_set("hornet_mq_solve_enabled");
  level thread function_72e8aa5833dac385();
  trig = getEnt("mq_es_trigger", #targetname);
  trig thread function_a039811cedecf4b2();
  level function_954a359a16b58cf7();
  level function_f259d5be65c29d3d();
}

function function_a458e12004e428f1(loc, angles = (0, 0, 0)) {}

function function_6b244e1917bc8dfa() {
  if(!isDefined(level.hornet_mq.var_9217760112171f08)) {
    level.hornet_mq.var_9217760112171f08 = {};
  }

  var_8406266357b8af4b = utility::getStructArray("es_eloc", "targetname");

  foreach(struct in var_8406266357b8af4b) {
    struct.var_528309df984ec9f8 = 0;
    struct.var_ed42e41ee1346fd2 = 0;
    struct.scriptable = spawnscriptable(%"hash_2588312a6912b3b4", struct.origin, struct.angles);
    struct.scriptable.root = struct;
  }

  level.hornet_mq.var_9217760112171f08.var_3edf15e2b5992ef2 = var_8406266357b8af4b;
  trig = getEnt("mq_es_trigger", #targetname);
  trig thread function_956dafb7506d8f27();
  trig interaction::function_316e9b54139e4683(&function_77aadbcd5c30f376);
}

function function_a96111f16aa67199(var_3e70f5e0d4169591 = 0, player = undefined, var_af010a6b2dc148ca = 0) {
  level.hornet_mq.var_c63e3d8eeee7b4b2 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_a90576392145440") ?? 0;
  level.hornet_mq.var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a") ?? 0;
  var_9dbfc82a7874640b = [];

  for(i = 0; i < 15; i++) {
    var_15fee7718b93be2a = utility::function_e98a690ce7443031(level.hornet_mq.var_bf79654b8635e648, i);
    var_1647dac270584f38 = utility::function_e98a690ce7443031(level.hornet_mq.var_c63e3d8eeee7b4b2, i);

    if(var_15fee7718b93be2a != var_1647dac270584f38 || var_af010a6b2dc148ca && var_1647dac270584f38) {
      var_9dbfc82a7874640b[var_9dbfc82a7874640b.size] = i;
    }
  }

  if(var_9dbfc82a7874640b.size <= 0) {
    return;
  }

  if(isDefined(player) && !var_3e70f5e0d4169591 && var_9dbfc82a7874640b.size > 0 && var_9dbfc82a7874640b.size < 3) {
    player thread function_2a6deff157d1165a(#"hash_110643c43e15ed85", undefined, 1);
  }

  foreach(item in var_9dbfc82a7874640b) {
    ref = function_11889a50be16a152(item);

    if(isDefined(ref)) {
      level thread function_2449528487ed5cc8(ref, player);
    }

    level function_1e65c5f86f678780(item);

    if(!var_3e70f5e0d4169591) {
      wait 0.35;
    }
  }

  level function_51faa687c36f4b91([0, 1, 2], "mq_step_8_complete", #"hash_d8708b7b89741508", player);
  level function_51faa687c36f4b91([3, 4, 5], "mq_step_13_complete", #"hash_611c2d7b466a06a0", player);
  level function_51faa687c36f4b91([6, 7, 8], "mq_step_20_complete", #"hash_f1e4f87b97b870a5", player);
  level function_51faa687c36f4b91([9, 10, 11], "mq_step_27_complete", #"hash_8c9b2a7b5f1a6f9b", player);
  level function_51faa687c36f4b91([12, 13, 14], "mq_all_ev_delivered", #"hash_81e5e87b58751475", player);
}

function function_11889a50be16a152(item) {
  switch (item) {
    case 0:
      ref = "comb";
      break;
    case 1:
      ref = "case";
      break;
    case 2:
      ref = "pipe";
      break;
    case 3:
      ref = "shears";
      break;
    case 4:
      ref = "hat";
      break;
    case 5:
      ref = "abacus";
      break;
    case 6:
      ref = "flower";
      break;
    case 7:
      ref = "fish";
      break;
    case 8:
      ref = "plum";
      break;
    case 9:
      ref = "whisk";
      break;
    case 10:
      ref = "writing";
      break;
    case 11:
      ref = "horse";
      break;
    case 12:
      ref = "brothers";
      break;
    case 13:
      ref = "seal";
      break;
    case 14:
      ref = "mitsuhime";
      break;
    default:
      ref = undefined;
      break;
  }

  return ref;
}

function function_4d1964b43d62cd56(ref) {
  if(!isDefined(ref)) {
    return;
  }

  switch (ref) {
    case #"hash_ea093f29bbd46654":
      idx = 0;
      break;
    case #"hash_a170042996314a11":
      idx = 1;
      break;
    case #"hash_8c1d648493292b59":
      idx = 2;
      break;
    case #"hash_15519c6352de1cbf":
      idx = 3;
      break;
    case #"hash_4e89e96c332989a2":
      idx = 4;
      break;
    case #"hash_705898d5f7d98ffe":
      idx = 5;
      break;
    case #"hash_37143eaacab73366":
      idx = 6;
      break;
    case #"hash_ceb3b9150f04bcc3":
      idx = 7;
      break;
    case #"hash_776c2d8488b9c1cb":
      idx = 8;
      break;
    case #"hash_13894b2d73f9873f":
      idx = 9;
      break;
    case #"hash_5b73f98f5259d72f":
      idx = 10;
      break;
    case #"hash_4580372509891086":
      idx = 11;
      break;
    case #"hash_2e50beff48feda22":
      idx = 12;
      break;
    case #"hash_b4f27b89f5a78a00":
      idx = 13;
      break;
    case #"hash_4f9b103e1de2f3d0":
      idx = 14;
      break;
    default:
      idx = undefined;
      break;
  }

  return idx;
}

function function_13a33d950c2a41c0(var_b6a7a6778f5c65b8) {
  var_393495fa55f7089e = 1;

  foreach(index in var_b6a7a6778f5c65b8) {
    if(!utility::function_e98a690ce7443031(level.hornet_mq.var_c63e3d8eeee7b4b2, index)) {
      var_393495fa55f7089e = 0;
    }
  }

  if(var_393495fa55f7089e) {
    return true;
  }

  return false;
}

function function_51faa687c36f4b91(var_b6a7a6778f5c65b8, flag, var_61875634df6beb8e, var_44926b27c19b2097 = undefined) {
  if(level utility::flag(flag)) {
    return 1;
  }

  if(!function_13a33d950c2a41c0(var_b6a7a6778f5c65b8)) {
    return;
  }

  level utility::flag_set(flag);

  switch (flag) {
    case #"hash_9cc08a95afd55db1":
      alias = #"hash_8ffc057b32e90cf4";
      break;
    case #"hash_59d9a2a37db8f7b7":
      alias = #"hash_a662c759510e13a";
      break;
    case #"hash_ff5bd2dbda9bc89":
      alias = #"hash_122177f4dd9a6c05";
      break;
    case #"hash_49473125db528626":
      alias = #"hash_76bba1f58a5b1239";
      break;
    case #"hash_c597b6958d2209c":
      alias = #"hash_672b30990bc0daf";
      break;
    default:
      return;
  }

  if(isalive(var_44926b27c19b2097)) {
    var_44926b27c19b2097 thread function_2a6deff157d1165a(alias, undefined, 0.25);
  }

  level function_ecc91637c2a6fbb1();
}

function function_1805638627b4a07e(var_b6a7a6778f5c65b8, flag) {
  if(level utility::flag(flag)) {
    return 1;
  }

  var_3477ed2f2e1d5df0 = 1;

  foreach(index in var_b6a7a6778f5c65b8) {
    if(!utility::function_e98a690ce7443031(level.hornet_mq.var_bf79654b8635e648, index)) {
      var_3477ed2f2e1d5df0 = 0;
    }
  }

  if(var_3477ed2f2e1d5df0) {
    level utility::flag_set(flag);
  }

  level function_ecc91637c2a6fbb1();
  return var_3477ed2f2e1d5df0;
}

function function_1e65c5f86f678780(var_30ba83ff8bc20cc0) {
  level.hornet_mq.var_c63e3d8eeee7b4b2 = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_a90576392145440") ?? 0;
  level.hornet_mq.var_c63e3d8eeee7b4b2 = utility::function_5362640c80ccf9c5(level.hornet_mq.var_c63e3d8eeee7b4b2, var_30ba83ff8bc20cc0);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_a90576392145440", level.hornet_mq.var_c63e3d8eeee7b4b2);
}

function function_2449528487ed5cc8(var_8133ea3bbadb0bc9, player = undefined) {
  var_ed92d3edd3eded9 = undefined;

  foreach(struct in level.hornet_mq.var_9217760112171f08.var_3edf15e2b5992ef2) {
    if(struct.script_noteworthy == var_8133ea3bbadb0bc9) {
      var_ed92d3edd3eded9 = struct;
      break;
    }
  }

  if(!isDefined(var_ed92d3edd3eded9)) {
    assertmsg("<dev string:x139>" + var_8133ea3bbadb0bc9);
    return;
  }

  if(isDefined(player)) {
    if(level.var_1e1564f4cf6aa674) {
      var_267ae6135028442e = ["sus", "acc", "poi", "loc", "mot"];

      foreach(var_aac00441414b1a in var_267ae6135028442e) {
        if(player.var_b0b6cfc21f68d7 == function_993f78bfb5b651e4(var_aac00441414b1a)) {
          level utility::flag_clear("solve_mq_player_has_ev_" + var_aac00441414b1a);
        }
      }

      level function_ecc91637c2a6fbb1();
    }

    player.var_b0b6cfc21f68d7 = undefined;
    player function_df87131d7571b22f(0);

    if(player callback::exists(#"player_disconnect", &function_37080a45f6fcf7b6) && player callback::exists(#"player_death", &function_37080a45f6fcf7b6)) {
      player callback::remove(#"player_disconnect", &function_37080a45f6fcf7b6);
      player callback::remove(#"player_death", &function_37080a45f6fcf7b6);
    }

    level function_5ca6c6fdd78f6275(player, var_ed92d3edd3eded9);
  }

  var_ed92d3edd3eded9.scriptable utility::function_7c10ea82c1e305b8("visual", var_ed92d3edd3eded9.script_noteworthy);
  var_ed92d3edd3eded9.scriptable utility::function_7c10ea82c1e305b8("collision", "on_" + var_ed92d3edd3eded9.script_noteworthy);
  var_ed92d3edd3eded9.var_528309df984ec9f8 = 1;
}

function function_660c9940ee85c4f(var_1b63ef8b8b021735) {
  self.var_b0b6cfc21f68d7 = var_1b63ef8b8b021735.script_noteworthy;

  if(isPlayer(self)) {
    if(!callback::exists(#"player_disconnect", &function_37080a45f6fcf7b6) && !callback::exists(#"player_death", &function_37080a45f6fcf7b6)) {
      callback::add(#"player_disconnect", &function_37080a45f6fcf7b6);
      callback::add(#"player_death", &function_37080a45f6fcf7b6);
    }
  }

  var_1b63ef8b8b021735.scriptable utility::function_7c10ea82c1e305b8("audio", var_1b63ef8b8b021735.script_noteworthy);
  var_1b63ef8b8b021735.scriptable utility::function_7c10ea82c1e305b8("visual", "empty");
  var_1b63ef8b8b021735.scriptable utility::function_7c10ea82c1e305b8("collision", "off");
  var_1b63ef8b8b021735.var_528309df984ec9f8 = 0;

  if(isPlayer(self)) {
    function_df87131d7571b22f(1);
  }

  self.var_f11f0245e58e572a = undefined;

  if(!isPlayer(self)) {
    return;
  }

  if(level.var_1e1564f4cf6aa674) {
    var_267ae6135028442e = ["sus", "acc", "poi", "loc", "mot"];

    foreach(var_aac00441414b1a in var_267ae6135028442e) {
      if(self.var_b0b6cfc21f68d7 == function_993f78bfb5b651e4(var_aac00441414b1a)) {
        level utility::flag_set("solve_mq_player_has_ev_" + var_aac00441414b1a);
      }
    }

    level function_ecc91637c2a6fbb1();
  }
}

function function_956dafb7506d8f27() {
  self notify(#"hash_cb5fba2fa804ac51");
  self endon(#"hash_cb5fba2fa804ac51");
  level endon(#"game_ended");
  level endon(#"mq_step_33_complete");

  while(true) {
    self waittill(#"trigger", ent);

    if(!level utility::flag("mq_all_ev_delivered") && level utility::flag("power_on")) {
      level thread function_a96111f16aa67199(0, ent);
      continue;
    }

    ent function_a18abd24dc77a957();
  }
}

function function_a18abd24dc77a957() {
  if(level utility::flag("mq_step_33_complete")) {
    return;
  }

  if(level utility::flag("mq_solution_items_locked")) {
    return;
  }

  result = function_afca6d72adde4b68();

  if(function_1a9ae1d961293d20(result)) {
    if(isDefined(self.var_b0b6cfc21f68d7)) {
      level thread function_2449528487ed5cc8(self.var_b0b6cfc21f68d7, self);
    }

    function_660c9940ee85c4f(result["scriptable"].root);
    return;
  }

  if(isDefined(self.var_b0b6cfc21f68d7)) {
    level thread function_2449528487ed5cc8(self.var_b0b6cfc21f68d7, self);
  }
}

function function_a039811cedecf4b2() {
  self endon(#"death");
  level endon(#"game_ended");
  level endon(#"mq_step_33_complete");
  level endon(#"hash_12b77b595f9f46f3");
  var_2ac84a43a796d35c = 0;

  while(true) {
    if(level utility::flag("mq_solution_items_locked")) {
      if(!var_2ac84a43a796d35c) {
        var_2ac84a43a796d35c = 1;

        foreach(Evidence in level.hornet_mq.var_9217760112171f08.var_3edf15e2b5992ef2) {
          if(!Evidence.var_528309df984ec9f8) {
            continue;
          }

          Evidence.scriptable utility::function_32b24db3127bff40("visual", Evidence.script_noteworthy);
        }

        waitframe();
        continue;
      } else {
        var_2ac84a43a796d35c = 1;
        wait 0.5;
        continue;
      }
    }

    var_2ac84a43a796d35c = 0;

    foreach(Evidence in level.hornet_mq.var_9217760112171f08.var_3edf15e2b5992ef2) {
      if(Evidence.var_ed42e41ee1346fd2) {
        Evidence.var_ed42e41ee1346fd2 = 0;
      }
    }

    foreach(player in level.players) {
      if(player istouching(self)) {
        player function_8e0bebe46ab04ae9();
      }
    }

    foreach(Evidence in level.hornet_mq.var_9217760112171f08.var_3edf15e2b5992ef2) {
      if(!Evidence.var_528309df984ec9f8) {
        continue;
      }

      if(Evidence.var_ed42e41ee1346fd2) {
        Evidence.scriptable utility::function_32b24db3127bff40("visual", Evidence.script_noteworthy + "_outline");
        continue;
      }

      Evidence.scriptable utility::function_32b24db3127bff40("visual", Evidence.script_noteworthy);
    }

    wait 0.1;
  }
}

function function_77aadbcd5c30f376(usable, player) {
  if(!level utility::flag("mq_all_ev_delivered") && level utility::flag("power_on")) {
    if(level.var_1e1564f4cf6aa674) {
      if(level.hornet_mq.var_bf79654b8635e648 != level.hornet_mq.var_c63e3d8eeee7b4b2) {
        return {
          #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_PLACE_EVIDENCE_PROMPT", #type: "HINT_BUTTON"};
      } else {
        return {
          #string: &"", #type: "HINT_NOBUTTON"};
      }
    } else {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  if(!isDefined(player.var_f11f0245e58e572a)) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  switch (player.var_f11f0245e58e572a) {
    case #"hash_8c1d648493292b59":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_PIPE_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_a170042996314a11":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_CASE_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_ea093f29bbd46654":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_COMB_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_15519c6352de1cbf":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_SHEARS_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_705898d5f7d98ffe":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_ABACUS_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_4e89e96c332989a2":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_HAT_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_ceb3b9150f04bcc3":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_FISH_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_776c2d8488b9c1cb":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_PLUM_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_37143eaacab73366":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_FLOWER_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_13894b2d73f9873f":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_WHISK_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_4580372509891086":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_HORSE_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_5b73f98f5259d72f":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_WRITING_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_2e50beff48feda22":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_BROTHERS_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_4f9b103e1de2f3d0":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_MITSUHIME_PICKUP", #type: "HINT_BUTTON"};
    case #"hash_b4f27b89f5a78a00":
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/PAP_QUEST_HANKO_PICKUP", #type: "HINT_BUTTON"};
  }
}

function function_8e0bebe46ab04ae9() {
  result = function_afca6d72adde4b68();

  if(function_1a9ae1d961293d20(result)) {
    result["scriptable"].root.var_ed42e41ee1346fd2 = 1;
    self.var_f11f0245e58e572a = result["scriptable"].root.script_noteworthy;
    function_9949dfbd9b5f96be(0);
    return;
  }

  self.var_f11f0245e58e572a = undefined;
  function_9949dfbd9b5f96be(1);
}

function function_afca6d72adde4b68() {
  if(self getcamerathirdperson()) {
    starttrace = self getcamerathirdpersonorigin();
  } else {
    starttrace = self getEye();
  }

  endtrace = starttrace + anglesToForward(self getplayerangles()) * 1000;
  result = trace::ray_trace(starttrace, endtrace, undefined, undefined, undefined, undefined, 1);
  return result;
}

function function_1a9ae1d961293d20(result) {
  if(isDefined(result["scriptable"]) && isDefined(result["scriptable"].root) && isDefined(result["scriptable"].root.var_ed42e41ee1346fd2)) {
    return true;
  }

  return false;
}

function function_df87131d7571b22f(b_show) {
  if(b_show) {
    if(!isDefined(self.var_b0b6cfc21f68d7)) {
      return;
    }

    switch (self.var_b0b6cfc21f68d7) {
      case #"hash_ea093f29bbd46654":
        self setclientomnvar("ui_hud_carried_item_index", 7);
        break;
      case #"hash_a170042996314a11":
        self setclientomnvar("ui_hud_carried_item_index", 16);
        break;
      case #"hash_8c1d648493292b59":
        self setclientomnvar("ui_hud_carried_item_index", 17);
        break;
      case #"hash_15519c6352de1cbf":
        self setclientomnvar("ui_hud_carried_item_index", 18);
        break;
      case #"hash_4e89e96c332989a2":
        self setclientomnvar("ui_hud_carried_item_index", 19);
        break;
      case #"hash_705898d5f7d98ffe":
        self setclientomnvar("ui_hud_carried_item_index", 20);
        break;
      case #"hash_37143eaacab73366":
        self setclientomnvar("ui_hud_carried_item_index", 21);
        break;
      case #"hash_ceb3b9150f04bcc3":
        self setclientomnvar("ui_hud_carried_item_index", 22);
        break;
      case #"hash_776c2d8488b9c1cb":
        self setclientomnvar("ui_hud_carried_item_index", 23);
        break;
      case #"hash_13894b2d73f9873f":
        self setclientomnvar("ui_hud_carried_item_index", 24);
        break;
      case #"hash_5b73f98f5259d72f":
        self setclientomnvar("ui_hud_carried_item_index", 25);
        break;
      case #"hash_4580372509891086":
        self setclientomnvar("ui_hud_carried_item_index", 26);
        break;
      case #"hash_2e50beff48feda22":
        self setclientomnvar("ui_hud_carried_item_index", 27);
        break;
      case #"hash_b4f27b89f5a78a00":
        self setclientomnvar("ui_hud_carried_item_index", 28);
        break;
      case #"hash_4f9b103e1de2f3d0":
        self setclientomnvar("ui_hud_carried_item_index", 29);
        break;
      default:
        return;
    }

    self setclientomnvar("ui_hud_carried_item_count", 1);
    return;
  }

  self setclientomnvar("ui_hud_carried_item_count", 0);
}

function function_72e8aa5833dac385() {
  level endon(#"mq_step_33_complete");
  var_a7bc426c3e945607 = getEnt("evid_room_trig", #targetname);

  if(!var_a7bc426c3e945607) {
    return;
  }

  while(true) {
    foreach(player in level.players) {
      if(!player.var_b0b6cfc21f68d7) {
        waitframe();
        continue;
      }

      if(!player istouching(var_a7bc426c3e945607)) {
        level thread function_2449528487ed5cc8(player.var_b0b6cfc21f68d7, player);
      }
    }

    waitframe();
  }
}

function function_37080a45f6fcf7b6(params) {
  if(!self.var_b0b6cfc21f68d7) {
    return;
  }

  level thread function_2449528487ed5cc8(self.var_b0b6cfc21f68d7, self);
}

function function_5ca6c6fdd78f6275(player, s_destination) {
  var_d90df7304c10f1bc = 0.75;
  var_f47a191be88e41ef = player getcentroid();
  end_point = s_destination.origin;
  wisp = spawnscriptable(%"hash_4e68e6007d1b74b3", var_f47a191be88e41ef, (0, 0, 0));
  wisp utility::function_7c10ea82c1e305b8("visual", "gold");
  mover = utility::spawn_model("tag_origin", var_f47a191be88e41ef, (0, 0, 0));
  wisp utility::scriptable_setparententity(mover);

  if(!isalive(player)) {
    var_9769d4ec8ad9b372 = 1;
    midpoint = (var_f47a191be88e41ef + end_point) / 2;
    control_point = midpoint + (0, 0, 10);
    mover utility::function_8001268940441423(var_f47a191be88e41ef, end_point, control_point, var_d90df7304c10f1bc);
  } else {
    path = [var_f47a191be88e41ef];
    var_1aac92328326b8c2 = player.origin + anglesToForward(player getplayerangles()) * 8;
    eye_pos = player getEye();
    var_20157a5723917037 = (var_1aac92328326b8c2[0], var_1aac92328326b8c2[1], eye_pos[2]);
    path[path.size] = var_20157a5723917037;
    var_f9cdd119108375ee = (end_point + var_20157a5723917037) / 2;
    path[path.size] = var_f9cdd119108375ee;
    path[path.size] = end_point;
    mover utility::function_2159dd4196ff4b81(path, var_d90df7304c10f1bc, 1, 1, 0, 0.5, 1);
  }

  wisp utility::function_7c10ea82c1e305b8("impact", "gold_impact");
  wisp utility::function_7c10ea82c1e305b8("visual", "invisible");
  wisp utility::scriptable_clearparententity();
  mover delete();
  wisp utility::delaycall(1, &freescriptable);
}

function function_b8dfbdb19fb7f856() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  level function_a96111f16aa67199(1, undefined, 1);
  level utility::flag_set("mq_save_restored_evidence_delivered");
}

function function_954a359a16b58cf7() {
  if(!isDefined(level.hornet_mq.var_5dc688149749b1d1)) {
    level.hornet_mq.var_5dc688149749b1d1 = {};
  }

  var_b88cff45f0beffdb = utility::getStructArray("mq_ev_tbl", "targetname");

  foreach(struct in var_b88cff45f0beffdb) {
    struct.var_b5c1cde075286c75 = undefined;
    struct.interact = interaction::register_interact(struct.origin, 80, &function_59d4ccb7a51fec06);
    struct.interact setusefov(45);
    struct.interact interaction::function_316e9b54139e4683(&function_5b864af8baab1d26);
    struct.interact.root = struct;
    struct.scriptable = spawnscriptable(%"hash_2588312a6912b3b4", struct.origin, struct.angles);
    struct.scriptable.var_3d951ffb93d4309a = struct.origin;
    struct.scriptable.base_angles = struct.angles;
    struct.scriptable.root = struct;
  }

  level.hornet_mq.var_5dc688149749b1d1.tables = var_b88cff45f0beffdb;

  if(!isDefined(level.hornet_mq.var_c4a1c8e3495b1ed1)) {
    level.hornet_mq.var_c4a1c8e3495b1ed1 = [];
  }

  var_f034ad6873c6ea21 = getentitylessscriptablearray("mq_in_bn_loc", #targetname);

  foreach(var_1be9b34a075ede48 in var_f034ad6873c6ea21) {
    var_8fd7769b2a2a45d3 = {};
    var_8fd7769b2a2a45d3.sbl = var_1be9b34a075ede48;
    var_8fd7769b2a2a45d3.sbl interaction::function_316e9b54139e4683(&function_505b0ad2411028de);

    if(var_1be9b34a075ede48.script_noteworthy == "sol") {
      var_8fd7769b2a2a45d3.sbl utility::function_7c10ea82c1e305b8("usable", "enabled_solve");
    } else if(var_1be9b34a075ede48.script_noteworthy == "dis") {
      var_8fd7769b2a2a45d3.sbl utility::function_7c10ea82c1e305b8("usable", "enabled_distract");
    }

    var_8fd7769b2a2a45d3.sbl.root = var_8fd7769b2a2a45d3;
    var_8fd7769b2a2a45d3.var_91fad0a70b0a8fd3 = [];

    for(i = 0; i < 2; i++) {
      var_fd0b58fdcd82795c = utility::getStruct("pre_smk_path_" + var_1be9b34a075ede48.script_noteworthy + "_" + string(i + 1), "targetname");
      var_8fd7769b2a2a45d3.var_91fad0a70b0a8fd3[i] = [var_fd0b58fdcd82795c.origin];
      node = var_fd0b58fdcd82795c;

      while(node.target) {
        var_c27efcf4d873bd51 = utility::getStruct(node.target, "targetname");
        var_8fd7769b2a2a45d3.var_91fad0a70b0a8fd3[i][var_8fd7769b2a2a45d3.var_91fad0a70b0a8fd3[i].size] = var_c27efcf4d873bd51.origin;
        node = var_c27efcf4d873bd51;

        if(node.targetname == "smk_coalesce_loc") {
          break;
        }
      }
    }

    level.hornet_mq.var_c4a1c8e3495b1ed1[level.hornet_mq.var_c4a1c8e3495b1ed1.size] = var_8fd7769b2a2a45d3;
  }

  level utility::flag_set("mq_evidence_table_setup_complete");
}

function function_cda1dad5854f8cf0(ref) {
  if(isDefined(ref)) {
    switch (ref) {
      case #"hash_13894b2d73f9873f":
        angles = (358.204, 99.8348, 78.9455);
        offset = (-4, 0, 1);
        break;
      case #"hash_37143eaacab73366":
        angles = (23.8993, 280.129, -89.6714);
        offset = (-7, 0, 0);
        break;
      case #"hash_4f9b103e1de2f3d0":
        angles = (0, randomfloatrange(-50, 50), 0);
        offset = (0, 0, 1);
        break;
      default:
        offset = (0, 0, 0);
        angles = (0, randomfloatrange(-50, 50), 0);
        break;
    }
  } else {
    offset = (0, 0, 0);
    angles = (0, 0, 0);
  }

  return {
    #angles: angles, #offset: offset
  };
}

function function_59d4ccb7a51fec06(player) {
  if(level utility::flag("mq_solution_items_locked")) {
    return;
  }

  if(isDefined(self.root.var_b5c1cde075286c75)) {
    if(isDefined(player.var_b0b6cfc21f68d7)) {
      var_85b609ce54cfe11d = player.var_b0b6cfc21f68d7;
      var_31bfecfadc619fe2 = self.root.var_b5c1cde075286c75;

      if(level.var_1e1564f4cf6aa674) {
        var_267ae6135028442e = ["sus", "acc", "poi", "loc", "mot"];

        foreach(var_aac00441414b1a in var_267ae6135028442e) {
          if(var_31bfecfadc619fe2 == function_993f78bfb5b651e4(var_aac00441414b1a)) {
            level utility::flag_set("solve_mq_player_has_ev_" + var_aac00441414b1a);
          }

          if(var_85b609ce54cfe11d == function_993f78bfb5b651e4(var_aac00441414b1a)) {
            level utility::flag_clear("solve_mq_player_has_ev_" + var_aac00441414b1a);
          }
        }
      }

      self.root.scriptable utility::function_7c10ea82c1e305b8("visual", var_85b609ce54cfe11d);
      self.root.var_b5c1cde075286c75 = var_85b609ce54cfe11d;
      self.root function_1f3ec96cec3f01f6(self.root.var_b5c1cde075286c75);
      self.root.scriptable.origin = self.root.scriptable.var_3d951ffb93d4309a;
      self.root.scriptable.angles = self.root.scriptable.base_angles;
      var_1237a2e6411cfd94 = function_cda1dad5854f8cf0(var_85b609ce54cfe11d);

      if(var_1237a2e6411cfd94) {
        self.root.scriptable.origin += var_1237a2e6411cfd94.offset;
        self.root.scriptable.angles = var_1237a2e6411cfd94.angles;
      }

      player.var_b0b6cfc21f68d7 = var_31bfecfadc619fe2;
      player function_df87131d7571b22f(1);
      self.root.scriptable utility::function_7c10ea82c1e305b8("audio", self.root.var_b5c1cde075286c75);
    } else {
      if(level.var_1e1564f4cf6aa674) {
        var_267ae6135028442e = ["sus", "acc", "poi", "loc", "mot"];

        foreach(var_aac00441414b1a in var_267ae6135028442e) {
          if(self.root.var_b5c1cde075286c75 == function_993f78bfb5b651e4(var_aac00441414b1a)) {
            level utility::flag_set("solve_mq_player_has_ev_" + var_aac00441414b1a);
          }
        }
      }

      player.var_b0b6cfc21f68d7 = self.root.var_b5c1cde075286c75;
      player function_df87131d7571b22f(1);
      self.root.scriptable utility::function_7c10ea82c1e305b8("visual", "empty");
      self.root.var_b5c1cde075286c75 = undefined;
      self.root function_1f3ec96cec3f01f6(undefined);

      if(!player callback::exists(#"player_disconnect", &function_37080a45f6fcf7b6) && !player callback::exists(#"player_death", &function_37080a45f6fcf7b6)) {
        player callback::add(#"player_disconnect", &function_37080a45f6fcf7b6);
        player callback::add(#"player_death", &function_37080a45f6fcf7b6);
      }
    }

    self.root.scriptable utility::function_7c10ea82c1e305b8("audio", player.var_b0b6cfc21f68d7);
  } else if(isDefined(player.var_b0b6cfc21f68d7)) {
    if(level.var_1e1564f4cf6aa674) {
      var_267ae6135028442e = ["sus", "acc", "poi", "loc", "mot"];

      foreach(var_aac00441414b1a in var_267ae6135028442e) {
        if(player.var_b0b6cfc21f68d7 == function_993f78bfb5b651e4(var_aac00441414b1a)) {
          level utility::flag_clear("solve_mq_player_has_ev_" + var_aac00441414b1a);
        }
      }
    }

    self.root.var_b5c1cde075286c75 = player.var_b0b6cfc21f68d7;
    self.root.scriptable utility::function_7c10ea82c1e305b8("visual", player.var_b0b6cfc21f68d7);
    self.root function_1f3ec96cec3f01f6(self.root.var_b5c1cde075286c75);
    self.root.scriptable.origin = self.root.scriptable.var_3d951ffb93d4309a;
    self.root.scriptable.angles = self.root.scriptable.base_angles;
    var_1237a2e6411cfd94 = function_cda1dad5854f8cf0(player.var_b0b6cfc21f68d7);

    if(var_1237a2e6411cfd94) {
      self.root.scriptable.origin += var_1237a2e6411cfd94.offset;
      self.root.scriptable.angles = var_1237a2e6411cfd94.angles;
    }

    player.var_b0b6cfc21f68d7 = undefined;
    player function_df87131d7571b22f(0);

    if(player callback::exists(#"player_disconnect", &function_37080a45f6fcf7b6) && player callback::exists(#"player_death", &function_37080a45f6fcf7b6)) {
      player callback::remove(#"player_disconnect", &function_37080a45f6fcf7b6);
      player callback::remove(#"player_death", &function_37080a45f6fcf7b6);
    }

    switch (self.root.script_noteworthy) {
      case #"hash_90259d6c553fba32":
        alias = #"hash_74f64c06062a1ff";
        break;
      case #"hash_c775b6c10b66b7a":
        alias = #"hash_591d3b396c1fab34";
        break;
      case #"hash_890e226c519dc6ab":
        alias = #"hash_d04abdc12995e8";
        break;
      case #"hash_2f27486c2242f37d":
        alias = #"hash_cbfe45611f8dd649";
        break;
      case #"hash_2894da6c1f0a5e33":
        alias = #"hash_5067d5e26afa088e";
        break;
      default:
        break;
    }

    if(isDefined(alias)) {
      player thread function_2a6deff157d1165a(alias, undefined, 0.33);
    }

    self.root.scriptable utility::function_7c10ea82c1e305b8("audio", self.root.var_b5c1cde075286c75);
  }

  if(level.var_1e1564f4cf6aa674) {
    if(self.root.var_b5c1cde075286c75 == function_993f78bfb5b651e4(self.root.script_noteworthy)) {
      level utility::flag_set("solve_mq_correct_ev_placed_" + self.root.script_noteworthy);
    } else {
      level utility::flag_clear("solve_mq_correct_ev_placed_" + self.root.script_noteworthy);
    }
  }

  level function_ecc91637c2a6fbb1();
}

function function_5b864af8baab1d26(usable, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_1f3ec96cec3f01f6(var_9e315e9b6c722e5b) {
  switch (self.script_noteworthy) {
    case #"hash_90259d6c553fba32":
      var_3e9b7e152bd13752 = #"hash_34a9cf60134c560";
      break;
    case #"hash_c775b6c10b66b7a":
      var_3e9b7e152bd13752 = #"hash_88905ef5bb47c458";
      break;
    case #"hash_890e226c519dc6ab":
      var_3e9b7e152bd13752 = #"hash_1c8919f60f4bacbd";
      break;
    case #"hash_2f27486c2242f37d":
      var_3e9b7e152bd13752 = #"hash_2af48bf586bc1153";
      break;
    case #"hash_2894da6c1f0a5e33":
      var_3e9b7e152bd13752 = #"hash_1fd289f57fba510d";
      break;
  }

  var_ff0c6f1eeca67add = function_4d1964b43d62cd56(var_9e315e9b6c722e5b);

  if(var_ff0c6f1eeca67add) {
    zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", var_3e9b7e152bd13752, var_ff0c6f1eeca67add);
    return;
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", var_3e9b7e152bd13752, -1);
}

function function_2609ec2fda6e6a5e() {
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("mq_save_restored_evidence_delivered");
  level utility::flag_wait("mq_evidence_table_setup_complete");
  level zm_save::function_1f44a48caae2acbf();
  waitframe();
  var_267ae6135028442e = ["sus", "acc", "poi", "loc", "mot"];
  var_c4b7714fab999bcd = [#"hash_34a9cf60134c560", #"hash_88905ef5bb47c458", #"hash_1c8919f60f4bacbd", #"hash_2af48bf586bc1153", #"hash_1fd289f57fba510d"];

  for(i = 0; i < var_c4b7714fab999bcd.size; i++) {
    var_6d2c79eed5611d2b = var_c4b7714fab999bcd[i];
    var_b1617529ffed4cbb = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", var_6d2c79eed5611d2b);

    if(!isDefined(var_b1617529ffed4cbb) || var_b1617529ffed4cbb < 0) {
      continue;
    }

    var_eea39329caa90f24 = function_11889a50be16a152(var_b1617529ffed4cbb);

    foreach(var_cb586e8a3019c9fa in level.hornet_mq.var_9217760112171f08.var_3edf15e2b5992ef2) {
      if(var_cb586e8a3019c9fa.script_noteworthy == var_eea39329caa90f24) {
        var_4b6fc40909186e23 = {};
        var_4b6fc40909186e23 function_660c9940ee85c4f(var_cb586e8a3019c9fa);
      }
    }

    foreach(var_605897d792d63306 in level.hornet_mq.var_5dc688149749b1d1.tables) {
      if(var_605897d792d63306.script_noteworthy == var_267ae6135028442e[i]) {
        var_605897d792d63306.scriptable utility::function_7c10ea82c1e305b8("visual", var_eea39329caa90f24);
        var_605897d792d63306.scriptable.origin = var_605897d792d63306.scriptable.var_3d951ffb93d4309a;
        var_605897d792d63306.scriptable.angles = var_605897d792d63306.scriptable.base_angles;
        var_1237a2e6411cfd94 = function_cda1dad5854f8cf0(var_eea39329caa90f24);

        if(var_1237a2e6411cfd94) {
          var_605897d792d63306.scriptable.origin += var_1237a2e6411cfd94.offset;
          var_605897d792d63306.scriptable.angles = var_1237a2e6411cfd94.angles;
        }

        var_605897d792d63306.var_b5c1cde075286c75 = var_eea39329caa90f24;
      }
    }
  }
}

function function_82be991de4ef9308(instance, part, state, player, bautouse, usestring) {
  if(state == "enabled_solve") {
    instance thread function_2884c37acf7f6a07(player);
    return;
  }

  instance thread function_1db0cf8861ac618c(player);
}

function function_505b0ad2411028de(usable, player) {
  if(!isDefined(player)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_BURNER_PROMPT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_2884c37acf7f6a07(player) {
  level endon(#"game_ended");
  utility::function_7c10ea82c1e305b8("fx", "burning");
  utility::function_7c10ea82c1e305b8("usable", "disabled");
  var_3234ac7995476f70 = 0;

  foreach(table in level.hornet_mq.var_5dc688149749b1d1.tables) {
    if(!isDefined(table.var_b5c1cde075286c75)) {
      var_3234ac7995476f70 = 1;
    }
  }

  if(var_3234ac7995476f70) {
    wait 1;
    utility::function_7c10ea82c1e305b8("fx", "extinguished");
    wait 3;
    utility::function_7c10ea82c1e305b8("usable", "enabled_solve");
    return;
  }

  level utility::flag_set("mq_solution_items_locked");
  level function_3582825f5c626855();

  if(level.hornet_mq.var_2cc1ff521d5f4749) {
    level.hornet_mq.var_2cc1ff521d5f4749 utility::stop_loop_sound_on_entity(#"mus_mq_evidence_room");
    level.hornet_mq.var_2cc1ff521d5f4749 delete();
  }

  if(level function_a1eae3cc9a535084()) {
    level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_3d9d9fccab5e9285");
  } else {
    level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_4e2ad9ed33f58ada");
  }

  wait 5;

  if(level function_a1eae3cc9a535084()) {
    level function_9e0ebd27e583048();
    level utility::flag_set("mq_step_33_complete");
    level utility::flag_set("mq_sol_seq_ended");
    level notify(#"mq_sol_seq_ended");
  } else {
    var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
    var_181bfe57b6b9d727 = utility::function_5362640c80ccf9c5(var_181bfe57b6b9d727, 18);
    level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_181bfe57b6b9d727);

    foreach(var_3a188c517fa71166 in level.hornet_mq.var_c4a1c8e3495b1ed1) {
      var_3a188c517fa71166.sbl utility::function_7c10ea82c1e305b8("flourish", "do_failure_flourish");
      state = var_3a188c517fa71166.sbl.script_noteworthy == "sol" ? "enabled_solve" : "enabled_distract";
      level thread function_bf9ee15645385fe2(var_3a188c517fa71166.sbl, state);
    }

    level notify(#"mq_sol_seq_early_reset_notarget");

    if(isDefined(player) && !level utility::flag("hornet_mq_failed_mystery_solve_first_time")) {
      level utility::flag_set("hornet_mq_failed_mystery_solve_first_time");
      player thread function_2a6deff157d1165a(undefined, #"bc_flavor_player_negative", 1);
    }

    level function_5089f2dc0a8c2c93();
    level thread function_c5b10d13f5f52053();
    level utility::flag_set("mq_sol_seq_ended");
    level utility::flag_clear("mq_solve_process_started");
    level notify(#"mq_sol_seq_ended");
    level utility::flag_set("hornet_mq_wrng_sol_entered");
  }

  level function_ecc91637c2a6fbb1();
}

function function_1db0cf8861ac618c(player) {
  level endon(#"game_ended");
  level endon(#"mq_step_33_complete");
  utility::function_7c10ea82c1e305b8("usable", "disabled");
  var_dc8ff5ce9ed5e4ce = "mq_sol_seq";

  if(level utility::flag(var_dc8ff5ce9ed5e4ce + "_ended")) {
    level utility::flag_clear(var_dc8ff5ce9ed5e4ce + "_ended");
  }

  foreach(player in level.players) {
    if(player utility::ent_flag(var_dc8ff5ce9ed5e4ce + "_early_reset_notarget")) {
      player utility::ent_flag_clear(var_dc8ff5ce9ed5e4ce + "_early_reset_notarget");
    }
  }

  utility::function_7c10ea82c1e305b8("fx", "burning");
  trig = getEnt("evid_room_trig", #targetname);
  level thread function_e40ef213c02b6164(var_dc8ff5ce9ed5e4ce, trig);
  level thread function_770156bbf03b6e7a();
  thread function_cbfb52bc5f8d58f8(120, 1, 1);
  level thread function_bf9ee15645385fe2(self, "enabled_distract");

  if(level.var_1e1564f4cf6aa674) {
    level utility::flag_set("solve_mq_lit_burner_1");
    level utility::flag_set("mq_solve_process_started");
    level function_ecc91637c2a6fbb1();
  }
}

function function_770156bbf03b6e7a() {
  spawn_loc = utility::getStruct("smk_coalesce_loc", "targetname");
  level.hornet_mq.var_2cc1ff521d5f4749 = spawn("script_origin", spawn_loc.origin);
  level.hornet_mq.var_2cc1ff521d5f4749 playLoopSound("mus_mq_evidence_room");
}

function function_cbfb52bc5f8d58f8(duration, var_629e83dd79c92e9a = 0, var_f262ffbff5a299ed = 0) {
  level endon(#"game_ended");

  if(var_f262ffbff5a299ed) {
    level thread function_f50165775dd912d();
    msg = level utility::waittill_any_timeout(duration, "mq_sol_seq_ended");
  } else {
    wait duration;
  }

  if(level.hornet_mq.var_2cc1ff521d5f4749) {
    level.hornet_mq.var_2cc1ff521d5f4749 utility::stop_loop_sound_on_entity(#"mus_mq_evidence_room");
    level.hornet_mq.var_2cc1ff521d5f4749 delete();
  }

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("fx", "extinguished");
  }

  if(var_f262ffbff5a299ed) {
    level utility::flag_clear("solve_mq_lit_burner_1");
  }

  if(var_629e83dd79c92e9a) {
    state = var_f262ffbff5a299ed ? "enabled_distract" : "enabled_solve";
    level thread function_bf9ee15645385fe2(self, state);
  }
}

function function_f50165775dd912d() {
  self notify(#"hash_447c058df070b32a");
  self endon(#"hash_447c058df070b32a");
  level endon(#"game_ended");

  while(true) {
    var_5718d205affe7277 = 1;

    foreach(player in level.players) {
      if(!player utility::ent_flag("mq_sol_seq_early_reset_notarget")) {
        var_5718d205affe7277 = 0;
        break;
      }
    }

    if(var_5718d205affe7277) {
      break;
    }

    if(level utility::flag("mq_step_33_complete")) {
      break;
    }

    wait 1;
  }

  level utility::flag_set("mq_sol_seq_ended");
  level notify(#"mq_sol_seq_ended");
}

function function_bf9ee15645385fe2(var_1be9b34a075ede48, state) {
  level endon(#"game_ended");
  level endon(#"mq_step_33_complete");
  level waittill(#"on_round_start");
  var_1be9b34a075ede48 utility::function_7c10ea82c1e305b8("usable", state);
  level utility::flag_clear("hornet_mq_wrng_sol_entered");
  level utility::flag_clear("mq_solution_items_locked");
  level function_ecc91637c2a6fbb1();
}

function function_b73404d10feb09eb() {
  level endon(#"game_ended");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("mq_mss_init_complete");

  if(!isDefined(level.hornet_mq.var_a363886796acf98d)) {
    level.hornet_mq.var_a363886796acf98d = {};
  }

  var_d5c04942b45ee620 = [];
  level.hornet_mq.var_a363886796acf98d.hand = getEnt("zd_mdl_hand", #targetname);
  level.hornet_mq.var_a363886796acf98d.base = getEnt("zd_mdl_base", #targetname);
  var_d5c04942b45ee620[var_d5c04942b45ee620.size] = level.hornet_mq.var_a363886796acf98d.hand;

  if(isDefined(level.hornet_mq.var_a363886796acf98d.base)) {
    var_d5c04942b45ee620[var_d5c04942b45ee620.size] = level.hornet_mq.var_a363886796acf98d.base;
  }

  level.hornet_mq.var_a363886796acf98d.var_548e52a1f4fd7c99 = 6;
  var_5d4db766ed47ec6a = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11];
  var_594599dd9a9f3c97 = level.hornet_mq.var_a363886796acf98d.var_548e52a1f4fd7c99 - level.hornet_mq.var_ae406a1876805d9e.var_27f7bdd4ae02e1c6;

  if(var_594599dd9a9f3c97 < 0) {
    var_8b4166466c8de450 = 6 + abs(var_594599dd9a9f3c97);
    var_5d4db766ed47ec6a = arrayremove(var_5d4db766ed47ec6a, var_5d4db766ed47ec6a[var_8b4166466c8de450 - 1]);
  } else if(var_594599dd9a9f3c97 > 0) {
    var_8b4166466c8de450 = 12 - var_594599dd9a9f3c97;
    var_5d4db766ed47ec6a = arrayremove(var_5d4db766ed47ec6a, var_5d4db766ed47ec6a[var_8b4166466c8de450 - 1]);
  }

  var_71d6803b87dffba9 = utility::array_random(var_5d4db766ed47ec6a);
  level.hornet_mq.var_a363886796acf98d.hand rotateroll(var_71d6803b87dffba9 * -30, level.framedurationseconds);
  level.hornet_mq.var_a363886796acf98d.var_548e52a1f4fd7c99 += var_71d6803b87dffba9;

  if(level.hornet_mq.var_a363886796acf98d.var_548e52a1f4fd7c99 >= 12) {
    level.hornet_mq.var_a363886796acf98d.var_548e52a1f4fd7c99 -= 12;
  }

  level utility::flag_set("mq_zd_setup_complete");
}

function function_f259d5be65c29d3d() {
  level utility::flag_wait("mq_zd_setup_complete");
  var_5aee6f8fc7be1ab9 = utility::getStruct("mq_zd_dial_int", "targetname");
  level.hornet_mq.var_a363886796acf98d.interact = interaction::register_interact(var_5aee6f8fc7be1ab9.origin, 80, &function_b10a5eaf1fad0d, &function_892a4d6bade23e9f);
}

function function_b10a5eaf1fad0d(player) {
  if(level utility::flag("mq_solution_items_locked")) {
    return;
  }

  if(level utility::flag("mq_zd_d_moving")) {
    return;
  }

  level utility::flag_set("mq_zd_d_moving");
  playsoundatpos(level.hornet_mq.var_a363886796acf98d.hand.origin, "evt_mq_zodiac_dial_hand_turn");
  level.hornet_mq.var_a363886796acf98d.var_548e52a1f4fd7c99 += 1;

  if(level.hornet_mq.var_a363886796acf98d.var_548e52a1f4fd7c99 >= 12) {
    level.hornet_mq.var_a363886796acf98d.var_548e52a1f4fd7c99 = 0;
  }

  iprintlnbold(level.hornet_mq.var_a363886796acf98d.var_548e52a1f4fd7c99);

  var_fbeda6d709e1ceb5 = -30;
  level.hornet_mq.var_a363886796acf98d.hand rotateroll(var_fbeda6d709e1ceb5, 0.1);
  level.hornet_mq.var_a363886796acf98d.hand waittill(#"rotatedone");

  if(level.var_1e1564f4cf6aa674) {
    if(level.hornet_mq.var_a363886796acf98d.var_548e52a1f4fd7c99 == level.hornet_mq.var_ae406a1876805d9e.var_27f7bdd4ae02e1c6) {
      level utility::flag_set("solve_mq_zd_d_set_correct");
    } else {
      level utility::flag_clear("solve_mq_zd_d_set_correct");
    }

    level function_ecc91637c2a6fbb1();
  }

  level thread function_9ee581ed47c666e0(player);
  level utility::flag_clear("mq_zd_d_moving");
}

function function_892a4d6bade23e9f(usable, player) {
  if(level.var_1e1564f4cf6aa674) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET_POST/MQ_ZODIAC_DIAL_PROMPT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_9ee581ed47c666e0(player) {
  self notify(#"hash_87c6c3dee005b52b");
  self endon(#"hash_87c6c3dee005b52b");
  wait 1.5;
  player thread function_2a6deff157d1165a(#"hash_529cefb85106ea36", undefined, 0.25);
}

function function_c5b10d13f5f52053() {
  var_a65a556e144e8c0b = utility::getStructArray("inc_h_p_loc", "targetname");
  var_f373c367aed887c8 = ["zombie_orion"];

  if(level.players.size > 1) {
    var_6f03fe6d1b679b1 = [];

    for(i = var_f373c367aed887c8.size; i < var_a65a556e144e8c0b.size; i++) {
      var_6f03fe6d1b679b1[var_6f03fe6d1b679b1.size] = utility::array_random(["zombie_orion", "zombie_mimic_emp"]);
    }

    var_f373c367aed887c8 = arraycombine(var_f373c367aed887c8, var_6f03fe6d1b679b1);
  }

  for(var_f5cc2dec0a5315cc = zm_utility::function_922d522db5f1ceda(var_f373c367aed887c8.size, ["normal"]); !var_f5cc2dec0a5315cc; var_f5cc2dec0a5315cc = zm_utility::function_922d522db5f1ceda(var_f373c367aed887c8.size, ["normal"])) {
    waitframe();
  }

  for(i = 0; i < var_f373c367aed887c8.size; i++) {
    var_6f88a6bfefadea5e = {
      #var_93fec5f95fe6e89f: 30
    };
    level thread function_89266a24d0006d65(var_f373c367aed887c8[i], var_a65a556e144e8c0b[i], var_6f88a6bfefadea5e);
  }
}

function function_5089f2dc0a8c2c93() {
  foreach(table in level.hornet_mq.var_5dc688149749b1d1.tables) {
    level function_2449528487ed5cc8(table.var_b5c1cde075286c75);
    table.var_b5c1cde075286c75 = undefined;
    table.scriptable utility::function_7c10ea82c1e305b8("visual", "empty");
  }

  level utility::flag_clear("solve_mq_correct_ev_placed_sus");
  level utility::flag_clear("solve_mq_correct_ev_placed_acc");
  level utility::flag_clear("solve_mq_correct_ev_placed_poi");
  level utility::flag_clear("solve_mq_correct_ev_placed_loc");
  level utility::flag_clear("solve_mq_correct_ev_placed_mot");
}

function function_9e0ebd27e583048() {
  foreach(var_3a188c517fa71166 in level.hornet_mq.var_c4a1c8e3495b1ed1) {
    var_3a188c517fa71166.sbl utility::function_7c10ea82c1e305b8("flourish", "do_success_flourish");
  }

  foreach(var_3a188c517fa71166 in level.hornet_mq.var_c4a1c8e3495b1ed1) {
    for(i = 0; i < var_3a188c517fa71166.var_91fad0a70b0a8fd3.size; i++) {
      level thread function_eb8309335458fc46(var_3a188c517fa71166.var_91fad0a70b0a8fd3[i]);
    }
  }

  wait 3.5;
  var_abada330ed5e743c = utility::getStruct("smk_coalesce_loc", "targetname");
  var_b3db4f4b6800c371 = spawnscriptable(%"hash_3d7b334deea8aec0", var_abada330ed5e743c.origin, var_abada330ed5e743c.angles);
  var_b3db4f4b6800c371.mover = utility::spawn_model("tag_origin", var_abada330ed5e743c.origin, var_abada330ed5e743c.angles);
  var_b3db4f4b6800c371 utility::scriptable_setparententity(var_b3db4f4b6800c371.mover);
  mover = utility::spawn_model("tag_origin", var_abada330ed5e743c.origin, var_abada330ed5e743c.angles);
  earthquake(0.25, 6, var_abada330ed5e743c.origin, 850);
  playrumbleonposition("low_highfreq", var_abada330ed5e743c.origin);
  wait 10;

  foreach(var_3a188c517fa71166 in level.hornet_mq.var_c4a1c8e3495b1ed1) {
    var_3a188c517fa71166.sbl utility::function_7c10ea82c1e305b8("fx", "extinguished");
  }

  time = 25;
  var_60a1b0acaf35a981 = var_abada330ed5e743c;
  path = [var_60a1b0acaf35a981.origin];

  for(node = var_60a1b0acaf35a981; node.target; node = var_c27efcf4d873bd51) {
    var_c27efcf4d873bd51 = utility::getStruct(node.target, "targetname");
    path[path.size] = var_c27efcf4d873bd51.origin;
  }

  var_b3db4f4b6800c371.mover thread utility::follow_circle(10, time, mover, 15, (135, 135, 0));
  mover thread function_3d49269dc44b2c3e();
  mover utility::function_2159dd4196ff4b81(path, time, 1, 1, 0, 0.85, 0.5);
  level utility::flag_set("hornet_mq_smoke_ball_finished_moving");
  activateworldevent("we_katana_react_mq");
  var_b3db4f4b6800c371.mover notify(#"hash_19abb8141ef5e90f");
  var_b3db4f4b6800c371.mover utility::function_7c10ea82c1e305b8("fx", "collision");
  earthquake(0.2, 3, var_c27efcf4d873bd51.origin, 500);
  playrumbleonposition("low_highfreq", var_c27efcf4d873bd51.origin);
  wait 1;
  mover delete();
  var_b3db4f4b6800c371.mover delete();
  var_b3db4f4b6800c371 freescriptable();
}

function function_3d49269dc44b2c3e() {
  step = 0.1;

  while(!level utility::flag("hornet_mq_smoke_ball_finished_moving")) {
    if(!isDefined(self)) {
      return;
    }

    earthquake(0.2, step, self.origin, 150);
    playrumbleonposition("low_highfreq", self.origin);
    wait step;
  }
}

function function_eb8309335458fc46(path) {
  wait randomfloatrange(0, 1);
  var_bd37ab4613ebb3a8 = spawnscriptable(%"hash_4e68e6007d1b74b3", path[0], (0, 0, 0));
  var_bd37ab4613ebb3a8 utility::function_7c10ea82c1e305b8("visual", "smoke");
  mover = utility::spawn_model("tag_origin", path[0], (0, 0, 0));
  waitframe();
  var_bd37ab4613ebb3a8 utility::scriptable_setparententity(mover);
  time = 3.5 * randomfloatrange(0.85, 1.1);
  mover utility::function_2159dd4196ff4b81(path, time, 1, 0, 0, 1, 0.1);
  var_bd37ab4613ebb3a8 freescriptable();
  mover delete();
}

function function_5487c8248254da36() {
  level.hornet_mq.var_7b1c1ba1c42a2b20 = {};
  var_9498424596754b4f = getentitylessscriptablearray("mq_e_screen", #targetname);
  var_9498424596754b4f = arraysort(var_9498424596754b4f, undefined, &function_85c7d448fa2801b7);
  level.hornet_mq.var_7b1c1ba1c42a2b20.var_9498424596754b4f = var_9498424596754b4f;
}

function function_792c7fa14bdc067(ref, var_1cc80ebfb61cb6bf = 0) {
  foreach(screen in level.hornet_mq.var_7b1c1ba1c42a2b20.var_9498424596754b4f) {
    if(screen.script_noteworthy == ref) {
      var_a071c0075f72be64 = screen;
      break;
    }
  }

  if(!isDefined(var_a071c0075f72be64)) {
    assertmsg("<dev string:x15d>");
    return;
  }

  if(ref == "loc") {
    ref = function_fd0f9391fa10d0d3();
  }

  if(var_1cc80ebfb61cb6bf) {
    var_6d2fdb6859eb31d3 = utility::getStruct("gslook_center", "targetname");
    var_a7bc426c3e945607 = getEnt("evid_room_trig", #targetname);
    var_698413ce614574f7 = 0;

    while(true) {
      var_490b28fb5c703838 = 0;

      foreach(player in level.players) {
        if(isalive(player) && player istouching(var_a7bc426c3e945607) && utility::function_af749a6c1f8241f0(player, var_6d2fdb6859eb31d3.origin, 50)) {
          var_490b28fb5c703838 = 1;
          var_b0ba0211aafd8ca0 = player;

          if(var_698413ce614574f7 >= 1) {
            if(!var_b0ba0211aafd8ca0 player_banter::function_4e1aff6241ebea8()) {
              var_6fb860f7c9723d4e = 1;
              break;
            }
          }
        }
      }

      if(var_490b28fb5c703838) {
        var_698413ce614574f7 += 0.1;
      } else {
        var_698413ce614574f7 = 0;
      }

      if(var_6fb860f7c9723d4e) {
        break;
      }

      wait 0.1;
    }
  }

  if(var_1cc80ebfb61cb6bf) {
    earthquake(0.1, 3, var_a071c0075f72be64.origin, 200);
    wait 0.5;
    playrumbleonposition("light_2s", var_a071c0075f72be64.origin);
  }

  level utility::flag_set("mq_directed_revealed_screen_" + ref);

  if(level.var_1e1564f4cf6aa674) {
    switch (ref) {
      case #"hash_90259d6c553fba32":
        round_cap = 12;
        break;
      case #"hash_c775b6c10b66b7a":
        round_cap = 13;
        break;
      case #"hash_890e226c519dc6ab":
        round_cap = 14;
        break;
      case #"hash_2f27486c2242f37d":
      case #"hash_69f5eb33db9880ec":
      case #"hash_69f5ec33db98827f":
      case #"hash_69f5ee33db9885a5":
        round_cap = 15;
        break;
    }

    if(round_cap) {
      level thread zm_quest::function_ad7936cf139a7fd7(round_cap);
    }

    level function_ecc91637c2a6fbb1();
  }

  if(isalive(var_b0ba0211aafd8ca0)) {
    if(var_b0ba0211aafd8ca0 zm_vo::function_c8eac744bb525580()) {
      selected_player = var_b0ba0211aafd8ca0;
    } else {
      var_729ca590be4124f9 = function_d63fe6a4c08ba6f5(var_b0ba0211aafd8ca0.origin, 600, 64, 0, [var_b0ba0211aafd8ca0]);

      if(var_729ca590be4124f9.size > 0) {
        foreach(other_player in var_729ca590be4124f9) {
          if(var_b0ba0211aafd8ca0 zm_vo::function_c8eac744bb525580()) {
            selected_player = other_player;
            break;
          }
        }
      }
    }

    if(isDefined(selected_player)) {
      switch (ref) {
        case #"hash_90259d6c553fba32":
          alias = #"hash_86391a0552ff1b39";
          break;
        case #"hash_c775b6c10b66b7a":
          alias = #"hash_b89e9197288f253";
          break;
        case #"hash_890e226c519dc6ab":
          alias = #"hash_40056923cfa0f46c";
          break;
        case #"hash_69f5eb33db9880ec":
        case #"hash_69f5ec33db98827f":
        case #"hash_69f5ee33db9885a5":
          alias = #"hash_9b5b736ae1cd5d6e";
          break;
        case #"hash_2894da6c1f0a5e33":
          alias = #"hash_7adf37deebc15110";
          break;
        default:
          break;
      }

      if(isDefined(alias)) {
        selected_player thread function_2a6deff157d1165a(alias, undefined, 3.25);
      }
    }
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_9a9c62e013db3274");
  var_a071c0075f72be64 utility::function_7c10ea82c1e305b8("model", ref);
  level thread function_91c6730a76bb7ffa(ref);
}

function function_fd0f9391fa10d0d3() {
  var_83ae5d90bf06dda = undefined;
  solution = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_31a970df2e88b6ab");

  foreach(index in [9, 10, 11]) {
    if(utility::function_e98a690ce7443031(solution, index)) {
      var_83ae5d90bf06dda = index;
    }
  }

  switch (var_83ae5d90bf06dda) {
    case 9:
      ref = "loc_c";
      break;
    case 10:
      ref = "loc_b";
      break;
    case 11:
      ref = "loc_a";
      break;
  }

  return ref;
}

function function_91c6730a76bb7ffa(var_fe0e62bba060478e) {
  if(var_fe0e62bba060478e == "sus") {
    wait 3;
    level function_55acfd3cd98b6c2f();
  }

  if(var_fe0e62bba060478e == "poi") {
    wait 1.5;
    level function_2ed7c5fbeb746fd0();
  }
}

function private function_113be2163cc65126(bobspeed, var_d48e0d459055ebb1 = undefined, var_b9ec064188b2225f = 0, var_ab820074ac19314c = 0, var_63155ce24e9fbb6 = 1, var_1f4b807e4eda3b51 = undefined) {
  self endon(#"stop_bobbing");
  level endon(#"game_ended");

  if(var_b9ec064188b2225f) {
    self.origin -= (0, 0, 64);
  }

  mover = utility::spawn_model("tag_origin", self.origin, self.angles);
  waitframe();

  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(mover)) {
    return;
  }

  if(isDefined(self.linkedparent)) {
    parent = self.linkedparent;
    utility::scriptable_clearparententity();
    parent delete();
  }

  utility::scriptable_setparententity(mover);

  if(var_d48e0d459055ebb1 > 0) {
    mover thread function_e10aa0268e36149d(var_d48e0d459055ebb1, var_ab820074ac19314c);
  }

  move_dir = 1;
  var_fa4972d870c3e4ba = bobspeed * 0.25;
  var_4e6259a9fa7bf79 = 0;

  if(var_b9ec064188b2225f) {
    mover moveTo(self.origin + (0, 0, 64), 2, 1.5, 0);
    mover waittill(#"movedone");
  }

  var_c4f6d2940d2fa0a5 = isDefined(var_1f4b807e4eda3b51) ? var_1f4b807e4eda3b51 : 12;

  while(isDefined(self)) {
    if(!var_63155ce24e9fbb6 && !var_4e6259a9fa7bf79) {
      mover movez(var_c4f6d2940d2fa0a5 * move_dir, bobspeed);
      var_4e6259a9fa7bf79 = 1;
    } else {
      mover movez(var_c4f6d2940d2fa0a5 * move_dir, bobspeed, var_fa4972d870c3e4ba, var_fa4972d870c3e4ba);
    }

    mover waittill(#"movedone");
    move_dir *= -1;
  }
}

function private function_e10aa0268e36149d(var_d48e0d459055ebb1, var_ab820074ac19314c = 0) {
  self.linkedchildren[0] endon(#"death");
  self.linkedchildren[0] endon(#"stop_bobbing");
  self endon(#"death");
  level endon(#"game_ended");

  if(var_ab820074ac19314c) {
    var_bee0ae6e19c81750 = var_d48e0d459055ebb1 * randomfloatrange(1.1, 1.35);
    pitchSpeed = var_d48e0d459055ebb1 * randomfloatrange(1.1, 1.35);
  }

  while(isDefined(self.linkedchildren[0])) {
    if(var_ab820074ac19314c) {
      self rotateby((35 * var_bee0ae6e19c81750, 35 * var_d48e0d459055ebb1, 35 * pitchSpeed), var_d48e0d459055ebb1);
    } else {
      self rotateYaw(35, var_d48e0d459055ebb1);
    }

    self waittill(#"rotatedone");
  }
}

function function_68e05ff94a2c5cd1(params) {
  level notify(#"hash_2018a49a49fcf55", params.note_data);

  if(level.var_1e1564f4cf6aa674) {
    level utility::flag_set("solve_mq_read_note_" + params.note_data.ref);
    var_6ca39bdfbe732823 = function_961f851ce570e9cb("acc");

    if(level utility::flag("solve_mq_read_note_" + var_6ca39bdfbe732823) && level utility::flag("solve_mq_read_note_zm_hornet_mq_pc") && (level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_plant") || level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_paralysis") || level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_food"))) {
      level utility::flag_set("solve_mq_has_cr_ex_poi");
    }

    if(level utility::flag("solve_mq_read_note_zm_hornet_mq_pc") && (level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_plant") || level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_paralysis") || level utility::flag("solve_mq_read_note_zm_hornet_mq_dr_food"))) {
      level utility::flag_set("solve_mq_has_cr_ex_tme");
    }

    level utility::delaycall(0.1, &function_ecc91637c2a6fbb1);
  }

  foreach(other_player in level.players) {
    if(other_player == params.player) {
      continue;
    }

    if(isDefined(other_player.var_3eb35ed81a945304) && other_player.var_3eb35ed81a945304 == params.note_data.var_c5f9b0d439edc84c) {
      other_player namespace_69f464ded04255f4::function_212ff2f2d8ff59ef();
    }
  }

  if(issubstr(params.note_data.ref, "zm_hornet_mq_pc")) {
    params.player thread function_2a6deff157d1165a(#"hash_69fd69c6507c8488", #"hash_5212ed7ec42f115a", 1.25);
    return;
  }

  if(issubstr(params.note_data.ref, "zm_hornet_mq_dr")) {
    params.player thread function_2a6deff157d1165a(#"hash_9041fc58abf9923d", #"hash_5212ed7ec42f115a", 0.25);
  }
}

function function_a7d4311f575d62e4(params) {
  params.player.var_3eb35ed81a945304 = self;
}

function function_14b4d3cea7ed2a5d(var_13f984a7795b62dc, param, loc, angles, var_f9d8b0696854da72 = 1) {
  if(issubstr(var_13f984a7795b62dc, "zm_hornet_mq_dr")) {
    var_e59ad9c8fd1d38b2 = "interactive_note_hornet_mq_page" + "_dr";
  } else if(issubstr(var_13f984a7795b62dc, "zm_hornet_mq_pc")) {
    var_e59ad9c8fd1d38b2 = "interactive_note_hornet_mq_page" + "_pc";
  } else if(var_13f984a7795b62dc == "zm_hornet_mq_acc" + "_m") {
    var_e59ad9c8fd1d38b2 = "interactive_note_hornet_mq_page" + "_acc_m";
  } else if(var_13f984a7795b62dc == "zm_hornet_mq_acc" + "_n") {
    var_e59ad9c8fd1d38b2 = "interactive_note_hornet_mq_page" + "_acc_n";
  } else if(var_13f984a7795b62dc == "zm_hornet_mq_acc" + "_g") {
    var_e59ad9c8fd1d38b2 = "interactive_note_hornet_mq_page" + "_acc_g";
  } else {
    assertmsg("<dev string:x1a5>");
    return;
  }

  data = level namespace_69f464ded04255f4::function_161a77b257f274c8(var_13f984a7795b62dc, var_e59ad9c8fd1d38b2, param);
  note = namespace_69f464ded04255f4::function_304f3f70fc5fed72(data, loc, angles);
  note interaction::function_316e9b54139e4683(&function_db3dcba0278ba764);
  playsoundatpos(loc, "evt_mq_evidence_note_ground_impact");
  note callback::add(#"hash_bb5e3173acd63b2", &function_a7d4311f575d62e4);

  if(var_f9d8b0696854da72) {
    level thread function_f71bdeafbc637aee(note);
  }

  return note;
}

function function_db3dcba0278ba764(usable, player) {
  if(!isDefined(player)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(usable.note_data && usable.note_data.ref == "zm_hornet_mq_pc") {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_NOTE_POISON_COMPENDIUM_PROMPT", #type: "HINT_BUTTON"};
  }

  if(usable.note_data && issubstr(usable.note_data.ref, "zm_hornet_mq_dr")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_NOTE_DEATH_RECORDS_PROMPT", #type: "HINT_BUTTON"};
  }

  if(usable.note_data && usable.note_data.ref == "zm_hornet_mq_acc" + "_m") {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_NOTE_ACCOMPLICE_M_PROMPT", #type: "HINT_BUTTON"};
  }

  if(usable.note_data && usable.note_data.ref == "zm_hornet_mq_acc" + "_g") {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_NOTE_ACCOMPLICE_G_PROMPT", #type: "HINT_BUTTON"};
  }

  if(usable.note_data && usable.note_data.ref == "zm_hornet_mq_acc" + "_n") {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_NOTE_ACCOMPLICE_N_PROMPT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"interactable_notes_saba/hint_note_default", #type: "HINT_BUTTON"};
}

function function_f71bdeafbc637aee(note) {
  level endon(#"game_ended");
  data = note.note_data;

  while(true) {
    level waittill(#"hash_2018a49a49fcf55", var_e3c6fea3e8d204f8);

    if(var_e3c6fea3e8d204f8.var_c5f9b0d439edc84c == note) {
      break;
    }
  }

  var_7ced37341c55f339 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_64236e264a7d47fb");

  if(!isDefined(var_7ced37341c55f339)) {
    var_7ced37341c55f339 = 0;
  }

  indices = function_2afa8dc00045f1(data);

  foreach(index in indices) {
    var_7ced37341c55f339 = utility::function_5362640c80ccf9c5(var_7ced37341c55f339, index);
  }

  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_64236e264a7d47fb", var_7ced37341c55f339);
  note freescriptable();

  if(!(isDefined(data) && isDefined(data.ref))) {
    assertmsg("<dev string:x1d8>");
    return;
  }

  dest = function_5f89cd24480ebd1b(data.ref);

  if(level.var_1e1564f4cf6aa674 && issubstr(data.ref, "zm_hornet_mq_pc")) {
    level.hornet_mq.var_b13513a678ed761 = undefined;
    level function_ecc91637c2a6fbb1();
  }

  if(!isDefined(dest)) {
    assertmsg("<dev string:x22d>");
    return;
  }

  function_14b4d3cea7ed2a5d(data.ref, data.variant, dest.origin, dest.angles, 0);

  iprintlnbold("<dev string:x26c>");
}

function function_5f89cd24480ebd1b(var_13f984a7795b62dc) {
  if(issubstr(var_13f984a7795b62dc, "zm_hornet_mq_dr")) {
    dest = utility::getStruct("zm_hornet_mq_dr", "targetname");
    return dest;
  }

  if(issubstr(var_13f984a7795b62dc, "zm_hornet_mq_pc")) {
    dest = utility::getStruct("zm_hornet_mq_pc", "targetname");
    return dest;
  }

  if(issubstr(var_13f984a7795b62dc, "zm_hornet_mq_acc")) {
    dest = utility::getStruct(var_13f984a7795b62dc, "targetname");
    return dest;
  }
}

function function_2afa8dc00045f1(data) {
  var_13f984a7795b62dc = data.ref;
  var_27dec6d0355a6f74 = data.variant;

  if(issubstr(var_13f984a7795b62dc, "zm_hornet_mq_dr")) {
    var_3cafef078fd8e4f9 = 0;

    if(var_13f984a7795b62dc == "zm_hornet_mq_dr" + "_plant") {
      var_3d36262620781687 = 1;
    } else if(var_13f984a7795b62dc == "zm_hornet_mq_dr" + "_paralysis") {
      var_3d36262620781687 = 2;
    } else if(var_13f984a7795b62dc == "zm_hornet_mq_dr" + "_food") {
      var_3d36262620781687 = 3;
    }

    switch (var_27dec6d0355a6f74) {
      case 1:
        var_dea2bf1ff1b4a68e = 22;
        break;
      case 2:
        var_dea2bf1ff1b4a68e = 23;
        break;
      case 3:
        var_dea2bf1ff1b4a68e = 24;
        break;
      case 4:
        var_dea2bf1ff1b4a68e = 25;
        break;
      case 5:
        var_dea2bf1ff1b4a68e = 26;
        break;
      case 6:
        var_dea2bf1ff1b4a68e = 27;
        break;
      default:
        var_dea2bf1ff1b4a68e = undefined;
        break;
    }
  } else if(issubstr(var_13f984a7795b62dc, "zm_hornet_mq_pc")) {
    var_3cafef078fd8e4f9 = 12;

    if(isDefined(var_27dec6d0355a6f74)) {
      switch (var_27dec6d0355a6f74) {
        case 1:
          var_3d36262620781687 = 13;
          break;
        case 2:
          var_3d36262620781687 = 14;
          break;
        case 3:
          var_3d36262620781687 = 15;
          break;
        default:
          var_3d36262620781687 = undefined;
          break;
      }
    }
  } else if(issubstr(var_13f984a7795b62dc, "zm_hornet_mq_acc" + "_g")) {
    var_3cafef078fd8e4f9 = 17;
  } else if(issubstr(var_13f984a7795b62dc, "zm_hornet_mq_acc" + "_n")) {
    var_3cafef078fd8e4f9 = 19;
  } else if(issubstr(var_13f984a7795b62dc, "zm_hornet_mq_acc" + "_m")) {
    var_3cafef078fd8e4f9 = 21;
  }

  var_805f0d87231bac81 = [var_3cafef078fd8e4f9, var_3d36262620781687, var_dea2bf1ff1b4a68e];
  var_805f0d87231bac81 = function_5713d46873b29625(var_805f0d87231bac81);
  return var_805f0d87231bac81;
}

function function_f94b860aecb76639(var_de51f2cd3d167368, variant_index = undefined, var_bff23b62f1c81add = undefined) {
  if(isDefined(variant_index)) {
    switch (variant_index) {
      case 1:
        var_35286196b86d6509 = "_plant";
        break;
      case 3:
        var_35286196b86d6509 = "_food";
        break;
      case 2:
        var_35286196b86d6509 = "_paralysis";
        break;
      case 13:
        var_35286196b86d6509 = 1;
        break;
      case 14:
        var_35286196b86d6509 = 2;
        break;
      case 15:
        var_35286196b86d6509 = 3;
        break;
    }
  }

  if(isDefined(var_bff23b62f1c81add)) {
    switch (var_bff23b62f1c81add) {
      case 22:
        var_f71eb3049192f730 = 1;
        break;
      case 23:
        var_f71eb3049192f730 = 2;
        break;
      case 24:
        var_f71eb3049192f730 = 3;
        break;
      case 25:
        var_f71eb3049192f730 = 4;
        break;
      case 26:
        var_f71eb3049192f730 = 5;
        break;
      case 27:
        var_f71eb3049192f730 = 6;
        break;
    }
  }

  switch (var_de51f2cd3d167368) {
    case 0:
      var_13f984a7795b62dc = "zm_hornet_mq_dr" + var_35286196b86d6509;
      break;
    case 12:
      var_13f984a7795b62dc = "zm_hornet_mq_pc";
      break;
    case 17:
      var_13f984a7795b62dc = "zm_hornet_mq_acc" + "_g";
      break;
    case 19:
      var_13f984a7795b62dc = "zm_hornet_mq_acc" + "_n";
      break;
    case 21:
      var_13f984a7795b62dc = "zm_hornet_mq_acc" + "_m";
      break;
  }

  var_ef8ba9b0d91da68c = {
    #var_f71eb3049192f730: var_f71eb3049192f730, #var_35286196b86d6509: var_35286196b86d6509, #var_13f984a7795b62dc: var_13f984a7795b62dc
  };
  return var_ef8ba9b0d91da68c;
}

function function_a82b58868927f4ae() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
  var_a83fe95ced8fdb4 = utility::getStructArray("mq_mh_ew_loc", "targetname");

  foreach(struct in var_a83fe95ced8fdb4) {
    struct.sbl = spawnscriptable(%"hash_864f49eebf6e0e5", struct.origin, struct.angles);
    struct.var_c91f26ce3738add1 = 0;

    if(struct.script_int == 1) {
      debugstar(struct.sbl.origin, (0, 0, 1), 900);

      spawn_offset = vectorNormalize(anglesToForward(struct.sbl.angles)) * 80 + (0, 0, 45);

      debugstar(struct.sbl.origin + spawn_offset, (1, 1, 1), 900);
    } else {
      spawn_offset = vectorNormalize(anglesToForward(struct.sbl.angles)) * 40 + (0, 0, 45);
    }

    struct.interact = interaction::register_interact(struct.sbl.origin + spawn_offset, 80, &function_7ffa914111ac60bb);
    struct.interact interaction::function_316e9b54139e4683(&function_b60fa544be669c6f);

    if(level.var_1e1564f4cf6aa674) {
      struct.interact makeunusable();
    }

    struct.var_fd1c4fa8e9a59da2 = utility::getStruct("mh_root_" + struct.script_int, "script_noteworthy");
    struct.sbl.var_c0c940b175bdf3ca = struct;
    struct.interact.var_c0c940b175bdf3ca = struct;
    struct thread function_44196dc27cf9e0b9();

    if(struct.script_int == 4 && utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 16)) {
      struct.var_bf0a22dcb2f3138d = 1;
      continue;
    }

    if(struct.script_int == 1 && utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 14)) {
      struct.var_bf0a22dcb2f3138d = 1;
      continue;
    }

    if(struct.script_int == 3 && utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 15)) {
      struct.var_bf0a22dcb2f3138d = 1;
    }
  }

  level.hornet_mq.var_a83fe95ced8fdb4 = var_a83fe95ced8fdb4;

  if(utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 17)) {
    level utility::flag_set("mq_guided_correct_acc_test_received");
  }

  level utility::flag_set("mq_eyewitness_ghost_setup_complete");
}

function function_3577204b85000e68() {
  level utility::flag_wait("mq_eyewitness_ghost_setup_complete");

  foreach(var_1014c76f413906db in level.hornet_mq.var_a83fe95ced8fdb4) {
    var_1014c76f413906db.interact makeusable();
  }
}

function function_44196dc27cf9e0b9() {
  level endon(#"game_ended");
  level endon(#"mq_step_33_complete");
  level waittill(#"mq_step_13_complete");

  if(level.var_1e1564f4cf6aa674) {
    level function_3577204b85000e68();
  }

  while(true) {
    throttle::throttle_wait_in_queue(level.hornet_mq.throttle, self.var_fd1c4fa8e9a59da2);
    self.var_fd1c4fa8e9a59da2 waittill(#"trap_activated");
    self.var_fd1c4fa8e9a59da2 thread function_b2c512b26409373c(self);
    self.num_kills = 0;

    if(level.var_1e1564f4cf6aa674) {
      if(!level.hornet_mq.var_a3569cd04eed51b) {
        level.hornet_mq.var_a3569cd04eed51b = self;
      }

      level function_ecc91637c2a6fbb1();
    }

    thread function_675b9214723cd1f();
  }
}

function function_675b9214723cd1f() {
  self notify(#"hash_974f11a41f8d93f0");
  self endon(#"hash_974f11a41f8d93f0");
  self endon(#"hash_c8d203172f7b8d10");

  if(level.var_1e1564f4cf6aa674 && self == level.hornet_mq.var_a3569cd04eed51b) {
    level zm_quest::function_9f49b2a045ece8ae(0, 1, #"hash_74ee170c00e5fa63", #"hash_58db0e6e919a0db8");
  }

  while(self.var_fd1c4fa8e9a59da2.var_711e3c9a288e87ff) {
    self.var_fd1c4fa8e9a59da2 waittill(#"hash_9dcf89f0e929dea6");
    self.num_kills += 1;

    if(level.var_1e1564f4cf6aa674 && self == level.hornet_mq.var_a3569cd04eed51b) {
      progress = self.num_kills / 20 * 100;
      level zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_74ee170c00e5fa63", #"hash_58db0e6e919a0db8");
    }

    if(self.num_kills >= 20) {
      self.sbl utility::function_7c10ea82c1e305b8("model", "samurai_ghost");
      self.sbl utility::function_7c10ea82c1e305b8("spawn", "show");
      self.sbl utility::function_7c10ea82c1e305b8("fx", "fullbody");
      self.sbl utility::function_7c10ea82c1e305b8("anims", "idle");
      self.var_c91f26ce3738add1 = 1;
      self.var_13da55243ecd1ae8 = 0;
      level function_ecc91637c2a6fbb1();
      break;
    }
  }
}

function function_b2c512b26409373c(var_1014c76f413906db) {
  self notify(#"hash_5a0a21ba759226e3");
  self endon(#"hash_5a0a21ba759226e3");
  level endon(#"game_ended");
  self waittill(#"hash_c8d203172f7b8d10");

  if(level.var_1e1564f4cf6aa674 && var_1014c76f413906db == level.hornet_mq.var_a3569cd04eed51b) {
    level.hornet_mq.var_a3569cd04eed51b = undefined;
    level function_ecc91637c2a6fbb1();
  }

  var_1014c76f413906db.sbl utility::function_32b24db3127bff40("spawn", "none");
  var_1014c76f413906db.sbl utility::function_32b24db3127bff40("model", "invisible");
  var_1014c76f413906db.sbl utility::function_32b24db3127bff40("fx", "none");
  var_1014c76f413906db.sbl utility::function_32b24db3127bff40("anims", "none");
  var_1014c76f413906db.sbl utility::function_7c10ea82c1e305b8("despawn", "default");
  var_1014c76f413906db.var_c91f26ce3738add1 = 0;
}

function function_7ffa914111ac60bb(player) {
  if(!self.var_c0c940b175bdf3ca.var_c91f26ce3738add1 || self.var_c0c940b175bdf3ca.var_13da55243ecd1ae8) {
    return;
  }

  if(level.var_1e1564f4cf6aa674) {
    self.var_c0c940b175bdf3ca.var_bf0a22dcb2f3138d = 1;
  }

  self.var_c0c940b175bdf3ca.var_13da55243ecd1ae8 = 1;
  var_568744979fbaf840 = zone_manager::function_90e5c3e2272b0130(self.var_c0c940b175bdf3ca.origin);

  if(isDefined(var_568744979fbaf840)) {
    zone_spawner::function_2ce7db1d59b307d8(var_568744979fbaf840.zone_name);
  }

  var_cf60afae55368970 = self.var_c0c940b175bdf3ca function_db108efba6c18a6f();
  speaker_ent = utility::spawn_model("tag_origin", self.var_c0c940b175bdf3ca.origin, self.var_c0c940b175bdf3ca.angles);
  speaker_ent dialogue::say(utility::array_random(var_cf60afae55368970), 99, 0, 0, 1.5);

  if(isDefined(var_568744979fbaf840)) {
    zone_spawner::function_8a020f24a3b73c79(var_568744979fbaf840.zone_name);
  }

  self.var_c0c940b175bdf3ca.sbl utility::function_32b24db3127bff40("spawn", "none");
  self.var_c0c940b175bdf3ca.sbl utility::function_32b24db3127bff40("model", "invisible");
  self.var_c0c940b175bdf3ca.sbl utility::function_32b24db3127bff40("fx", "none");
  self.var_c0c940b175bdf3ca.sbl utility::function_32b24db3127bff40("anims", "none");
  self.var_c0c940b175bdf3ca.var_c91f26ce3738add1 = 0;
  level.hornet_mq.var_a3569cd04eed51b = undefined;
  level function_ecc91637c2a6fbb1();
}

function function_b60fa544be669c6f(usable, player) {
  if(usable.var_c0c940b175bdf3ca.var_13da55243ecd1ae8 || !usable.var_c0c940b175bdf3ca.var_c91f26ce3738add1) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/MQ_WIT_PROMPT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_db108efba6c18a6f() {
  switch (level.hornet_mq.var_ae406a1876805d9e.var_45826a2c03d171c9) {
    case 3:
      var_6252ebb9df517fbe = "g";
      var_ff27a8f22579a864 = [#"hash_1244e08e9d778d5a"];
      var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
      var_181bfe57b6b9d727 = utility::function_5362640c80ccf9c5(var_181bfe57b6b9d727, 16);
      level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_181bfe57b6b9d727);
      break;
    case 4:
      var_6252ebb9df517fbe = "n";
      var_ff27a8f22579a864 = [#"hash_83707d0931f99723"];
      var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
      var_181bfe57b6b9d727 = utility::function_5362640c80ccf9c5(var_181bfe57b6b9d727, 15);
      level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_181bfe57b6b9d727);
      break;
    case 5:
      var_6252ebb9df517fbe = "m";
      var_ff27a8f22579a864 = [#"hash_bb8e0a8e6c52fb33"];
      var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
      var_181bfe57b6b9d727 = utility::function_5362640c80ccf9c5(var_181bfe57b6b9d727, 14);
      level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_181bfe57b6b9d727);
      break;
    default:
      var_6252ebb9df517fbe = undefined;
      var_ff27a8f22579a864 = [#"hash_c372678e70937f2e"];
      break;
  }

  if(self.script_noteworthy != var_6252ebb9df517fbe) {
    var_ff27a8f22579a864 = [#"hash_c372678e70937f2e"];
  } else {
    level utility::flag_set("mq_guided_correct_acc_test_received");
    var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
    var_181bfe57b6b9d727 = utility::function_5362640c80ccf9c5(var_181bfe57b6b9d727, 17);
    level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_181bfe57b6b9d727);
  }

  return var_ff27a8f22579a864;
}

function function_b143270e2c2975d9() {}

function function_90c72c6cab29cb72(var_ebdb33df8213d1d8 = 0) {
  level utility::flag_wait("scriptables_ready");
  level zm_save::function_1f44a48caae2acbf();
  var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;

  if(utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 19)) {
    level.var_77cd5723411bf803 = 1;
  }

  var_181bfe57b6b9d727 = utility::function_5362640c80ccf9c5(var_181bfe57b6b9d727, 19);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_181bfe57b6b9d727);

  while(!isDefined(level.players) || level.players.size <= 0) {
    waitframe();
  }

  level function_3582825f5c626855();

  if(!var_ebdb33df8213d1d8) {
    var_372247fd92ebf8a2 = utility::getStructArray("mq_oyo_ptp_exit_loc", "targetname");

    for(i = 0; i < level.players.size; i++) {
      if(distancesquared(level.players[i].origin, var_372247fd92ebf8a2[i].origin) > 625) {
        if(level.players[i] isspectatinganyone() || level.players[i].sessionstate == "spectator") {
          continue;
        }

        level.players[i] setOrigin(var_372247fd92ebf8a2[i].origin);
        level.players[i] setplayerangles(var_372247fd92ebf8a2[i].angles);
      }
    }
  } else {
    level utility::flag_clear("kill_diana_wingbeat");

    function_413a9c1c74bd7a4d();
  }

  foreach(player in level.players) {
    player function_814e28ebc00f977d();
    player function_37716fe9178a62fc(1);
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_aeb585af4a2599d3");
  level zm_round_spawning::function_b1aacaee86092345(1, "mq_dragon_vignette_pause_round_spawning");
  level zm_utility::function_d65026d5f7ec85db();

  if(level.var_6ad5ce6098db9099.var_871e06c56fc8ad07) {
    level.var_6ad5ce6098db9099.var_871e06c56fc8ad07 utility::function_7c10ea82c1e305b8("visual", "pedestal_free");
  }

  if(level.var_6ad5ce6098db9099.var_bed2c78d40b3dea9) {
    level.var_6ad5ce6098db9099.var_bed2c78d40b3dea9 freescriptable();
  }

  wait 0.5;
  childthread function_d86b7b1b1bd30ab0();
  childthread function_d9dfa2199a0b05e7();
  childthread function_6ac9583ed6ddbf45();
  childthread function_1b5755cfa853c4a9();
  s_scenedef = utility::getStruct("sat_cin_zm_vig_pap_smash_grab", "targetname");
  s_scenedef scene::play(s_scenedef.var_56ad8ddbf4049379);
  level zm_round_spawning::function_b1aacaee86092345(0, "mq_dragon_vignette_pause_round_spawning");
}

function function_b534f739af4f3c49() {
  var_aefa107ac9d39510 = scene::get_entity("diana");
  childthread function_97868a8c6c05d0cc(var_aefa107ac9d39510);
  var_aefa107ac9d39510 notify(#"hash_4ad5af914cce06a3");
}

function function_26600a0de797bdbf() {
  var_aefa107ac9d39510 = scene::get_entity("diana");

  if(isalive(var_aefa107ac9d39510)) {
    var_aefa107ac9d39510 kill();
  }
}

function function_97868a8c6c05d0cc(var_76fac97494bd48b7) {
  var_76fac97494bd48b7 endon(#"death");
  var_40a39f0725737c35 = 0.1;
  var_f53bf2b4d87cb195 = level.framedurationseconds * 20;
  level waittill(#"hash_8df867817683467");

  while(!level utility::flag("kill_diana_wingbeat")) {
    earthquake(var_40a39f0725737c35, var_f53bf2b4d87cb195, var_76fac97494bd48b7.origin, 7500);
    playrumbleonposition("damage_light", var_76fac97494bd48b7.origin);
    wait var_f53bf2b4d87cb195;
  }
}

function function_d86b7b1b1bd30ab0() {
  var_d2e68fcd2059ee26 = utility::getStruct("diana_vig_eq_loc_outer", "targetname");
  var_fe6aded37b5d9cf0 = [];
  var_fe6aded37b5d9cf0[var_fe6aded37b5d9cf0.size] = ["med", var_d2e68fcd2059ee26];
  var_fe6aded37b5d9cf0[var_fe6aded37b5d9cf0.size] = ["small", var_d2e68fcd2059ee26];
  var_fe6aded37b5d9cf0[var_fe6aded37b5d9cf0.size] = ["med", var_d2e68fcd2059ee26];
  var_fe6aded37b5d9cf0[var_fe6aded37b5d9cf0.size] = ["large", var_d2e68fcd2059ee26];
  var_fe6aded37b5d9cf0[var_fe6aded37b5d9cf0.size] = ["small", var_d2e68fcd2059ee26];
  var_fe6aded37b5d9cf0[var_fe6aded37b5d9cf0.size] = ["medium", var_d2e68fcd2059ee26];
  var_fe6aded37b5d9cf0[var_fe6aded37b5d9cf0.size] = ["medium", var_d2e68fcd2059ee26];
  var_b1383610d60eedc4 = 0;

  while(true) {
    if(var_b1383610d60eedc4 >= var_fe6aded37b5d9cf0.size) {
      break;
    }

    level waittill(#"hash_a56c44de6869ed14");
    level utility::flag_set("kill_diana_wingbeat");
    var_f3aedb8c8aef7e6e = var_fe6aded37b5d9cf0[var_b1383610d60eedc4][1];

    switch (var_fe6aded37b5d9cf0[var_b1383610d60eedc4][0]) {
      case #"hash_5971965ed985a26c":
        var_b1b4dd2d929bd9f9 = 0.1;
        var_f761544d755bbd79 = 1;
        rumble = "low_highfreq";
      case #"hash_28a7ce6c1f1955d9":
        var_b1b4dd2d929bd9f9 = 0.2;
        var_f761544d755bbd79 = 1;
        rumble = "damage_med";
      case #"hash_4bf33d595d8f4894":
        var_b1b4dd2d929bd9f9 = 0.3;
        var_f761544d755bbd79 = 2;
        rumble = "heavy_5s";
        break;
    }

    earthquake(var_b1b4dd2d929bd9f9, var_f761544d755bbd79, var_f3aedb8c8aef7e6e.origin, 1750);
    playrumbleonposition(rumble, var_f3aedb8c8aef7e6e.origin);
    var_b1383610d60eedc4 += 1;
  }
}

function function_d9dfa2199a0b05e7() {
  level waittill(#"hash_29259764bbf71ab2");

  if(level.var_6ad5ce6098db9099.var_871e06c56fc8ad07) {
    level.var_6ad5ce6098db9099.var_871e06c56fc8ad07 freescriptable();
  }

  if(level.var_6ad5ce6098db9099.var_254898f77e247928) {
    level.var_6ad5ce6098db9099.var_254898f77e247928 delete();
  }

  if(level.var_6ad5ce6098db9099.var_bed2c78d40b3dea9) {
    level.var_6ad5ce6098db9099.var_bed2c78d40b3dea9 freescriptable();
  }

  if(!isDefined(level.var_6ad5ce6098db9099.var_9625ace7853a8286)) {
    return;
  }

  if(!isDefined(level.hornet_mq.var_f6000573cce0112c)) {
    level.hornet_mq.var_f6000573cce0112c = 0;
  }

  var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;

  if((getdvarint(@ "zombie_cheat", 0) || level.hornet_mq.var_f6000573cce0112c <= 1 || !utility::function_e98a690ce7443031(var_181bfe57b6b9d727, 18)) && !isDefined(level.var_77cd5723411bf803)) {
    level thread function_37d02ae75c7f8cd6();
    return;
  }

  level.var_6ad5ce6098db9099.var_9625ace7853a8286 delete();
}

function private function_37d02ae75c7f8cd6() {
  level utility::flag_set("hornet_mq_mystery_solved_first_attempt");
  var_c23a8cb334b43f16 = utility::getStruct("elnath_end_loc", "targetname");
  control_pos = (level.var_6ad5ce6098db9099.var_9625ace7853a8286.origin + var_c23a8cb334b43f16.origin) / 2;
  control_pos += (0, 0, 10);
  move_time = 0.85;
  level.var_6ad5ce6098db9099.var_9625ace7853a8286 thread function_aca6982b3dfd7e66(var_c23a8cb334b43f16, move_time);
  level.var_6ad5ce6098db9099.var_9625ace7853a8286 utility::function_8001268940441423(level.var_6ad5ce6098db9099.var_9625ace7853a8286.origin, var_c23a8cb334b43f16.origin, control_pos, move_time);

  foreach(player in level.players) {
    var_8a61d4195b4b6e64 = getscriptbundle(%"itemspawnentry:zm_sat_item_weapon_me_elnath_ultra");
    spawnoptions = common_item::function_bc5ff2958b71a708(var_c23a8cb334b43f16.origin, var_c23a8cb334b43f16.angles);
    spawnoptions.var_fd47e835523b473f = 1;
    item = item_weapon::function_b960bc85ea91de14(var_8a61d4195b4b6e64, spawnoptions);

    foreach(other_player in level.players) {
      if(other_player == player) {
        continue;
      }

      item disablescriptableplayeruse(other_player);
      item function_d6a7b7ef13a57f38(other_player);
    }
  }

  level.var_6ad5ce6098db9099.var_9625ace7853a8286 delete();
}

function function_aca6982b3dfd7e66(var_c23a8cb334b43f16, move_time) {
  var_3713fe4fbd12ef53 = var_c23a8cb334b43f16.angles;
  self.angles = var_3713fe4fbd12ef53;
  var_9a5eb9ad5f8667eb = 5;
  step = move_time / var_9a5eb9ad5f8667eb;
  time_elapsed = 0;

  while(time_elapsed <= move_time) {
    self rotatepitch(360, step);
    wait step;
    time_elapsed += step;
  }
}

function function_1b5755cfa853c4a9() {
  level waittill(#"hash_a1d9fc7bf1144aed");

  foreach(player in level.players) {
    player function_b252f2d3fe074e9e();
    player function_37716fe9178a62fc(0);
  }

  selected_player = utility::array_random(level.players);

  if(selected_player) {
    selected_player thread function_2a6deff157d1165a(#"hash_6a1f04768ac487f4", #"bc_flavor_player_negative", 0.1);
  }

  var_e023bf1d0ebe4c14 = getEnt("clip_pap_pedestal", #targetname);
  var_e023bf1d0ebe4c14 hide();
}

function function_6ac9583ed6ddbf45() {
  level waittill(#"hash_29259764bbf71ab2");
}

function function_37716fe9178a62fc(var_3a12f3a8d107bc87) {
  if(var_3a12f3a8d107bc87) {
    val::set(#"hash_f053074b9dad9d61", "allow_movement", 0);
    val::set(#"hash_f053074b9dad9d61", "show_hud", 0);
    val::set(#"hash_f053074b9dad9d61", "fire", 0);
    val::set(#"hash_f053074b9dad9d61", "melee", 0);
    val::set(#"hash_f053074b9dad9d61", "stance_change", 0);
    val::set(#"hash_f053074b9dad9d61", "ads", 0);
    val::set(#"hash_f053074b9dad9d61", "weapon_switch", 0);
    val::set(#"hash_f053074b9dad9d61", "ignore_playable_area_check", 1);
    val::set(#"hash_f053074b9dad9d61", "ignoreme", 1);
    val::set(#"hash_f053074b9dad9d61", "allow_toggle_third_person", 0);
    self.var_466457b7a975a0d6 = utility::spawn_tag_origin(self.origin, self getplayerangles(0));
    self playerlinktodelta(self.var_466457b7a975a0d6, "tag_origin", 0, 25, 25, 25, 25, 1, 1);
    self.var_c265931620eac039 = self getcamerathirdperson();

    if(self.var_c265931620eac039) {
      self setcamerathirdperson(0);
    }

    return;
  }

  val::reset_all(#"hash_f053074b9dad9d61");
  self unlink();

  if(isDefined(self.var_466457b7a975a0d6)) {
    self.var_466457b7a975a0d6 delete();
    self.var_466457b7a975a0d6 = undefined;
  }

  if(self.var_c265931620eac039) {
    self setcamerathirdperson(1);
  }

  self.var_c265931620eac039 = undefined;
}

function private function_814e28ebc00f977d() {
  if(!self hasweapon(level.defaultfist)) {
    inventory_utility::_giveweapon(level.defaultfist);
    self.var_921eb6cefd4f85ef = 1;
  }

  self.var_573e8e51d228740 = self getcurrentweapon();

  if(self getcurrentweapon() != level.defaultfist) {
    self switchtoweapon(level.defaultfist);
  }
}

function private function_b252f2d3fe074e9e() {
  if(self.var_921eb6cefd4f85ef) {
    inventory_utility::_takeweapon(level.defaultfist);
  }

  self.var_921eb6cefd4f85ef = undefined;

  if(isDefined(self.var_573e8e51d228740) && self hasweapon(self.var_573e8e51d228740)) {
    if(self.var_573e8e51d228740 != level.defaultfist) {
      self switchtoweapon(self.var_573e8e51d228740);
    }
  } else if(val::get("weapon")) {
    inventory_utility::forcevalidweapon();
  }

  self.var_573e8e51d228740 = undefined;
}

function function_af6027f41da042e3(var_76b6631efede5b76 = 0) {
  if(!var_76b6631efede5b76) {
    wait 5;
    level waittill(#"hash_a1d9fc7bf1144aed");
  }

  if(level.hornet_mq.var_50e36264d8e1128a) {
    level.hornet_mq.var_50e36264d8e1128a delete();
  }

  var_cd28516495b49f55 = utility::getStruct("koinobori_bossfight", "targetname");
  level.hornet_mq.var_1d509bf77f8c1f2a = spawnscriptable(%"hash_6a4269257609d106", var_cd28516495b49f55.origin, var_cd28516495b49f55.angles);
  var_407f503d55badee3 = 2.5;
  var_1ccc664edf819117 = 0;
  target_z_offset = 192;
  var_a2d962c5022d11f9 = level.hornet_mq.var_1d509bf77f8c1f2a.origin[2];

  while(var_1ccc664edf819117 < 1) {
    var_a18697377971e929 = easing::ease_back(0, target_z_offset, var_1ccc664edf819117, 1, 1, 0.14);
    new_origin = (level.hornet_mq.var_1d509bf77f8c1f2a.origin[0], level.hornet_mq.var_1d509bf77f8c1f2a.origin[1], var_a2d962c5022d11f9 + var_a18697377971e929);
    level.hornet_mq.var_1d509bf77f8c1f2a.origin = new_origin;
    wait level.framedurationseconds;
    var_1ccc664edf819117 += level.framedurationseconds / var_407f503d55badee3;
  }

  wait 1.5;
  var_5aee6f8fc7be1ab9 = utility::getStruct("mq_bf_warp_interact", "targetname");
  level.hornet_mq.var_50e36264d8e1128a = interaction::register_interact(var_5aee6f8fc7be1ab9.origin + (0, 0, 30), 80, &function_4bf6b817540ad50e);
  level.hornet_mq.var_50e36264d8e1128a interaction::function_316e9b54139e4683(&function_4dd6944967cc9aa7);
  level.hornet_mq.var_50e36264d8e1128a sethintonobstruction("show");
  level function_ecc91637c2a6fbb1();
}

function function_4dd6944967cc9aa7(usable, player) {
  if(player.interactions_disabled || !zm_quest::function_f98968f17772726c(1)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #buttoncallout: &"shared_hintstrings/fasttravel_title", #icon: "sat_ui_icon_zm_ai_boss", #description: &"ZM_SAT_HORNET/MQ_WARP_TO_BOSSFIGHT", #string: &"ZM_SAT_HORNET/MQ_WARP_TO_BOSSFIGHT", #title: &"shared_hintstrings/fasttravel_title", #type: "HINT_BUTTON"};
}

function private function_4bf6b817540ad50e(player) {
  if(!zm_quest::function_f98968f17772726c(1)) {
    return;
  }

  var_3faf858e79cd17bb = spawnStruct();
  var_3faf858e79cd17bb.var_13b821efe9485acc = &"hash_368ffead421750f5";
  var_3faf858e79cd17bb.description = &"zm_hud/start_final_encounter";
  b_passed = zm_quest::vote_think(player, var_3faf858e79cd17bb);

  if(getdvarint(@ "zombie_cheat", 0)) {
    b_passed = 1;
  }

  if(b_passed && !level.var_7a0e1cc5121e500d) {
    self makeunusable();
    level utility::flag_set("hornet_mq_blocking_horse_ee");
    level utility::delaythread(15, &utility::flag_clear, "hornet_mq_blocking_horse_ee");
    level utility::flag_set("mq_step_36_complete");

    if(isalive(level.var_aa68f0927495c6f6.var_e9c2a61ce425c9d1)) {
      level.var_aa68f0927495c6f6.var_e9c2a61ce425c9d1 val::reset("zombie_diana", "death");
      level.var_aa68f0927495c6f6.var_e9c2a61ce425c9d1 kill();
    }

    level function_3582825f5c626855();
    level notify(#"hornet_mq_bossfight_fasttravel_started");

    foreach(player in level.players) {
      player utility::ent_flag_set("bossfight_fasttravel_active");
    }

    if(!level.hornet_mq.var_9375c03d9d90e6ac) {
      level.hornet_mq.var_9375c03d9d90e6ac = [];
      var_adc662f0864c8bd7 = utility::getStructArray("bossfight_fly_in_path_start", "targetname");

      foreach(path_start in var_adc662f0864c8bd7) {
        path = function_1215034504e1e891(path_start);
        level.hornet_mq.var_9375c03d9d90e6ac[level.hornet_mq.var_9375c03d9d90e6ac.size] = path;
      }
    }

    selected_player = utility::array_random(level.players);
    selected_player thread function_2a6deff157d1165a(#"hash_5f30f84d1a464996", #"bc_flavor_player_positive", 0.5);
    level thread function_123e2161308e2a7c();
    level.hornet_mq.var_9375c03d9d90e6ac = arrayrandomize(level.hornet_mq.var_9375c03d9d90e6ac);

    for(i = 0; i < level.hornet_mq.var_9375c03d9d90e6ac.size; i++) {
      if(!level.players[i]) {
        break;
      }

      var_3b45147e7f19934e = {
        #var_44ca0d555c134b98: 12 * randomfloatrange(0.9, 1.1), #var_df39b98102600184: 1
      };
      level.players[i] thread function_28dcbe0ba25cf08(level.hornet_mq.var_9375c03d9d90e6ac[i], var_3b45147e7f19934e);
    }

    zm_utility::function_d65026d5f7ec85db();
    level.var_7a0e1cc5121e500d = 1;
    namespace_81501eb340cfbb7e::start_boss_fight();
    self delete();
  }
}

function private function_123e2161308e2a7c() {
  level endon(#"game_ended");
  var_b4a6dec191a97b08 = 0;

  while(true) {
    level waittill(#"hash_e884b09f4947a70e");
    var_b4a6dec191a97b08++;

    if(var_b4a6dec191a97b08 == level.var_3563a572046857f1) {
      level.var_3563a572046857f1 = undefined;
      level notify(#"fast_travel_into_boss_arena_complete");
      level notify(#"hash_d69e9ba70f5bf07c");
      break;
    }
  }

  foreach(player in level.players) {
    player utility::ent_flag_clear("bossfight_fasttravel_active");
  }

  if(level.hornet_mq.var_1d509bf77f8c1f2a) {
    level.hornet_mq.var_1d509bf77f8c1f2a freescriptable();
  }
}

function function_28dcbe0ba25cf08(path, var_3b45147e7f19934e) {
  if(!isDefined(level.var_3563a572046857f1)) {
    level.var_3563a572046857f1 = 0;
  }

  level.var_3563a572046857f1++;
  msg = utility::waittill_any_in_array_or_timeout(["death_or_disconnect"], randomfloatrange(0.33, 1.33));

  if(msg == "death_or_disconnect") {
    level.var_3563a572046857f1--;
    return;
  }

  self notify(#"fasttravel_start");
  self.var_d1c4c78b9fb7d153 = 1;
  hud_util::fade_out(3, "white", 1);
  thread namespace_a59b92312f43a9bc::function_bfcbb2ea1cdfec0b(path, var_3b45147e7f19934e);
  msg = utility::waittill_any_in_array_or_timeout(["death_or_disconnect"], 0.5);

  if(msg == "death_or_disconnect") {
    level.var_3563a572046857f1--;
    return;
  }

  thread hud_util::fade_out(3, "white", 0);
  activateworldevent("we_vfx_boss_clouds");
  activateworldevent("we_vfx_volcano_vista", 1);
  activateworldevent("we_vfx_volcano_boss_start", 1);
  msg = utility::waittill_any_in_array_or_timeout(["death_or_disconnect"], randomfloatrange(1, 3));

  if(msg == "death_or_disconnect") {
    level.var_3563a572046857f1--;
    return;
  }

  var_44565968bea253e3 = utility::cointoss() ? "right" : "left";
  namespace_a59b92312f43a9bc::function_8737f24cb0da4fd9(var_44565968bea253e3);
  msg = utility::waittill_any_in_array(["fasttravel_over", "death_or_disconnect"]);

  if(msg == "death_or_disconnect") {
    level.var_3563a572046857f1--;
    return;
  }

  inventory_utility::takegunlessweapon();
  deactivateworldevent("we_vfx_boss_clouds");
  function_3d8060f59d60822a(0);
  self.var_d1c4c78b9fb7d153 = 0;
  level notify(#"hash_e884b09f4947a70e");
}

function function_1215034504e1e891(path_start) {
  currnode = path_start;
  path = [currnode.origin];

  while(true) {
    if(!currnode.target) {
      break;
    }

    currnode = utility::getStruct(currnode.target, "targetname");
    path[path.size] = currnode.origin;
  }

  return path;
}

function private function_3d8060f59d60822a(var_b0e144194be51c26) {
  if(var_b0e144194be51c26) {
    val::set(#"hash_379a478893c16f36", "weapon", 0);
    val::set(#"hash_379a478893c16f36", "freezecontrols", 1);
    val::set(#"hash_379a478893c16f36", "ignore_playable_area_check", 1);
    val::set(#"hash_379a478893c16f36", "ignoreme", 1);
    val::set(#"hash_379a478893c16f36", "show_hud", 0);
    return;
  }

  val::reset_all(#"hash_379a478893c16f36");
}

function private function_e3a03fbfe3e8424b(var_e63c7e0aadac607f, a_players, n_delay_before, var_981a33fd66bb63f5 = 0) {
  assert(isarray(var_e63c7e0aadac607f), "<dev string:x279>");
  assert(var_e63c7e0aadac607f.size > 0, "<dev string:x293>");

  if(!var_981a33fd66bb63f5) {
    if(!isDefined(level.hornet_mq.var_6031232782b8ab51)) {
      level.hornet_mq.var_6031232782b8ab51 = [];
    }

    if(arraycontains(level.hornet_mq.var_6031232782b8ab51, var_e63c7e0aadac607f[0])) {
      return;
    }

    level.hornet_mq.var_6031232782b8ab51[level.hornet_mq.var_6031232782b8ab51.size] = var_e63c7e0aadac607f[0];
  }

  level utility::flag_set("hornet_mq_vo_playing");
  level zm_quest::function_841ccde84941aafa(var_e63c7e0aadac607f, a_players, n_delay_before);
  level utility::flag_clear("hornet_mq_vo_playing");
}

function private function_490cc449b7de9830(var_cbb9de3ce21516de, a_players, n_delay_before, var_3226ffc41619dbe2) {
  assert(isarray(var_cbb9de3ce21516de), "<dev string:x2ab>");
  assert(var_cbb9de3ce21516de.size > 0, "<dev string:x2cc>");

  if(!isDefined(level.hornet_mq.var_2926000ad1ba5c3e)) {
    level.hornet_mq.var_2926000ad1ba5c3e = [];
  }

  if(arraycontains(level.hornet_mq.var_2926000ad1ba5c3e, var_cbb9de3ce21516de[0])) {
    return;
  }

  while(level utility::flag("player_banter_playing")) {
    iprintlnbold("<dev string:x2eb>");

    wait 0.1;
  }

  level.hornet_mq.var_2926000ad1ba5c3e[level.hornet_mq.var_2926000ad1ba5c3e.size] = var_cbb9de3ce21516de[0];
  level utility::flag_set("hornet_mq_vo_playing");
  level zm_quest::function_d5ef98341fd6a057(var_cbb9de3ce21516de, a_players, n_delay_before, var_3226ffc41619dbe2);
  level utility::flag_clear("hornet_mq_vo_playing");
}

function private function_2a6deff157d1165a(var_7fe164ff3270d12d, var_41ede7102b609a29 = undefined, var_9c0740d2ca6104a8 = undefined) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!isDefined(var_7fe164ff3270d12d)) {
    if(isDefined(var_41ede7102b609a29)) {
      level thread battlechatter_mp::trysaylocalsound(self, var_41ede7102b609a29);
    }

    return;
  }

  if(!isDefined(level.hornet_mq.var_da8ecbf4a26655ea)) {
    level.hornet_mq.var_da8ecbf4a26655ea = [];
  }

  if(arraycontains(level.hornet_mq.var_da8ecbf4a26655ea, var_7fe164ff3270d12d)) {
    return;
  }

  level.hornet_mq.var_da8ecbf4a26655ea[level.hornet_mq.var_da8ecbf4a26655ea.size] = var_7fe164ff3270d12d;

  if(isDefined(var_9c0740d2ca6104a8)) {
    wait var_9c0740d2ca6104a8;
  }

  if(zm_vo::function_c8eac744bb525580()) {
    while(player_banter::function_4e1aff6241ebea8()) {
      wait 0.1;
    }

    if(!player_banter::function_4e1aff6241ebea8()) {
      level utility::flag_set("hornet_mq_vo_playing");
      player_banter::function_3b5ae9db63bad39(var_7fe164ff3270d12d, [self], undefined, 1);
      level utility::flag_clear("hornet_mq_vo_playing");
    }

    return;
  }

  if(isDefined(var_41ede7102b609a29)) {
    level thread battlechatter_mp::trysaylocalsound(self, var_41ede7102b609a29);
  }
}

function private on_player_connect(params) {
  if(!callback::exists(#"hash_875577910e58057b", &function_9a51e1d676692551)) {
    callback::add(#"hash_875577910e58057b", &function_9a51e1d676692551);
  }

  if(!callback::exists(#"hash_4228c0dfe35c7523", &function_1d64dbbbdf132d0c)) {
    callback::add(#"hash_4228c0dfe35c7523", &function_1d64dbbbdf132d0c);
  }
}

function function_441e4fbb58069b06() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("initial_player_connected");
  var_bf79654b8635e648 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a") ?? 0;
  var_38360b849d3033d = zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_36715aa8ae539973") ?? 0;
  var_2810fccb0e23ac8d = [21, 26, 23, 22, 24, 25];
  var_d76340204a92cc7c = ["zmintel_sat_hornet_audiolog_1", "zmintel_sat_hornet_audiolog_12", "zmintel_sat_hornet_audiolog_3", "zmintel_sat_hornet_audiolog_2", "zmintel_sat_hornet_audiolog_4", "zmintel_sat_hornet_audiolog_5"];

  for(i = 0; i < var_d76340204a92cc7c.size; i++) {
    if(utility::function_e98a690ce7443031(var_bf79654b8635e648, var_2810fccb0e23ac8d[i])) {
      spawn_loc = utility::getStruct(var_d76340204a92cc7c[i], "targetname");
      level function_20fe0186d4bb0dbc(var_d76340204a92cc7c[i], spawn_loc.origin, spawn_loc.angles, 1);
      continue;
    }

    var_40ba9f188fd90de4 = undefined;

    if(i == 0 && utility::function_e98a690ce7443031(var_38360b849d3033d, 0)) {
      var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_1";
    } else if(i == 1 && utility::function_e98a690ce7443031(var_38360b849d3033d, 1)) {
      var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_12";
    } else if(i == 2 && utility::function_e98a690ce7443031(var_38360b849d3033d, 2)) {
      var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_3";
    } else if(i == 3 && utility::function_e98a690ce7443031(var_38360b849d3033d, 3)) {
      var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_2";
    } else if(i == 4 && utility::function_e98a690ce7443031(var_38360b849d3033d, 4)) {
      var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_4";
    } else if(i == 5 && level utility::flag("mq_step_30_complete")) {
      var_40ba9f188fd90de4 = "zmintel_sat_hornet_audiolog_5";
    }

    if(var_40ba9f188fd90de4) {
      spawn_loc = utility::getStruct("spawn_" + var_40ba9f188fd90de4, "targetname");
      level function_20fe0186d4bb0dbc(var_40ba9f188fd90de4, spawn_loc.origin, spawn_loc.angles);
    }
  }
}

function function_20fe0186d4bb0dbc(var_40ba9f188fd90de4, loc, angles, var_6f153a5a439cc992 = 0) {
  s_intel = intel::function_b5b0f2028390608c(undefined, undefined, loc, angles, var_40ba9f188fd90de4, undefined, 1);

  if(var_6f153a5a439cc992 && isDefined(s_intel) && isDefined(s_intel.mdl_intel)) {
    s_intel.mdl_intel.var_b6cb9607222e92b = 1;
    s_intel.mdl_intel.var_7de3fbd79094ebcd = 1;
  }

  if(!s_intel) {
    return;
  }

  s_intel.mdl_intel utility::function_7c10ea82c1e305b8("audio", "mq_on_world");
}

function function_1d64dbbbdf132d0c(params) {
  var_7a0f0020cf8738fc = params.var_7a0f0020cf8738fc;
  mdl_intel = params.mdl_intel;
  var_4a8a2b8ed8dae4b8 = 0;

  foreach(var_73841c4bbbfb0f5e in ["zmintel_sat_hornet_audiolog_1", "zmintel_sat_hornet_audiolog_12", "zmintel_sat_hornet_audiolog_3", "zmintel_sat_hornet_audiolog_2", "zmintel_sat_hornet_audiolog_4", "zmintel_sat_hornet_audiolog_5"]) {
    if(var_73841c4bbbfb0f5e == var_7a0f0020cf8738fc) {
      var_4a8a2b8ed8dae4b8 = 1;
      break;
    }
  }

  if(!var_4a8a2b8ed8dae4b8) {
    return;
  }

  if(!mdl_intel.var_b6cb9607222e92b && !mdl_intel.var_7de3fbd79094ebcd) {
    switch (var_7a0f0020cf8738fc) {
      case #"hash_de7aaf3512439ed":
      case #"zmintel_sat_hornet_audiolog_1":
        var_dc6a4b4b351da087 = "zmintel_sat_hornet_audiolog_1";
        var_6dbc3b82b31ab9 = 21;
        var_ec3dae4f6f575a27 = "zmintel_sat_hornet_audiolog_1";
        break;
      case #"hash_de7a7f351243534":
      case #"zmintel_sat_hornet_audiolog_2":
        var_dc6a4b4b351da087 = "zmintel_sat_hornet_audiolog_2";
        var_6dbc3b82b31ab9 = 22;
        var_ec3dae4f6f575a27 = "zmintel_sat_hornet_audiolog_2";
        break;
      case #"hash_de7a8f3512436c7":
      case #"zmintel_sat_hornet_audiolog_3":
        var_dc6a4b4b351da087 = "zmintel_sat_hornet_audiolog_3";
        var_6dbc3b82b31ab9 = 23;
        var_ec3dae4f6f575a27 = "zmintel_sat_hornet_audiolog_3";
        break;
      case #"hash_de7a5f35124320e":
      case #"zmintel_sat_hornet_audiolog_4":
        var_dc6a4b4b351da087 = "zmintel_sat_hornet_audiolog_4";
        var_6dbc3b82b31ab9 = 24;
        var_ec3dae4f6f575a27 = "zmintel_sat_hornet_audiolog_4";
        break;
      case #"hash_de7a6f3512433a1":
      case #"zmintel_sat_hornet_audiolog_5":
        var_dc6a4b4b351da087 = "zmintel_sat_hornet_audiolog_5";
        var_6dbc3b82b31ab9 = 25;
        var_ec3dae4f6f575a27 = "zmintel_sat_hornet_audiolog_5";
        break;
      case #"hash_7ebfc08bc071a0d":
      case #"zmintel_sat_hornet_audiolog_12":
        var_dc6a4b4b351da087 = "zmintel_sat_hornet_audiolog_12";
        var_6dbc3b82b31ab9 = 26;
        var_ec3dae4f6f575a27 = "zmintel_sat_hornet_audiolog_12";
        break;
      default:
        return;
    }

    if(function_ae6e6f69b0e2302(var_ec3dae4f6f575a27)) {
      return;
    }

    level utility::flag_set("moved_to_shelf_" + var_ec3dae4f6f575a27);
    mdl_intel utility::function_7c10ea82c1e305b8("audio", "mq_collect");
    level function_fd1996af0db6a8ca(var_6dbc3b82b31ab9);
    spawn_loc = utility::getStruct(var_dc6a4b4b351da087, "targetname");
    var_b386faadf5111625 = intel::function_b5b0f2028390608c(undefined, undefined, spawn_loc.origin, spawn_loc.angles, var_7a0f0020cf8738fc, undefined, 1);
    var_570293ad5b98b523 = var_b386faadf5111625.mdl_intel;
    var_570293ad5b98b523 utility::function_7c10ea82c1e305b8("audio", "mq_on_shelf");
    var_570293ad5b98b523.var_b6cb9607222e92b = 1;

    if(self) {
      self.var_a42fba1b72dd02a6 = 1;
    }

    mdl_intel function_7653c765b6c7b815();

    foreach(other_player in level.players) {
      mdl_intel function_d6a7b7ef13a57f38(other_player);
    }

    mdl_intel.var_7de3fbd79094ebcd = 1;

    foreach(other_player in level.players) {
      if(other_player != self && !other_player intel::function_fdcc9f225c17a22f(var_7a0f0020cf8738fc)) {
        other_player utility::callsharedfunc(#"intel", #"collect_intel", var_7a0f0020cf8738fc, mdl_intel, undefined, 1);
      }
    }
  }

  foreach(var_ae27bea1993b7205 in level.var_d269a296de42db6b) {
    if(isDefined(var_ae27bea1993b7205) && isDefined(var_ae27bea1993b7205.mdl_intel) && var_ae27bea1993b7205.mdl_intel isscriptableinstance()) {
      var_ae27bea1993b7205.mdl_intel disablescriptableplayeruse(self);
    }
  }
}

function function_ae6e6f69b0e2302(var_7a0f0020cf8738fc) {
  if(isDefined(var_7a0f0020cf8738fc) && level utility::flag("moved_to_shelf_" + var_7a0f0020cf8738fc)) {
    return true;
  }

  return false;
}

function function_9a51e1d676692551(params) {
  mdl_intel = params.mdl_intel;

  if(self) {
    self.var_a42fba1b72dd02a6 = 0;
  }

  if(mdl_intel && !mdl_intel.var_b6cb9607222e92b) {
    level.var_bb461868542d6ed3 = arrayremove(level.var_bb461868542d6ed3, mdl_intel);
    mdl_intel freescriptable();
  }

  foreach(var_368174aee74a60c3 in level.var_d269a296de42db6b) {
    if(var_368174aee74a60c3.mdl_intel) {
      var_368174aee74a60c3.mdl_intel enablescriptableplayeruse(self);
    }
  }
}

function function_9949dfbd9b5f96be(var_8fd9c336762b6ca4) {
  if(self.var_a42fba1b72dd02a6) {
    return;
  }

  if(var_8fd9c336762b6ca4) {
    foreach(s_intel in level.var_d269a296de42db6b) {
      if(isDefined(s_intel) && isDefined(s_intel.mdl_intel) && s_intel.mdl_intel isscriptableinstance()) {
        s_intel.mdl_intel enablescriptableplayeruse(self);
      }
    }

    return;
  }

  foreach(s_intel in level.var_d269a296de42db6b) {
    if(isDefined(s_intel) && isDefined(s_intel.mdl_intel) && s_intel.mdl_intel isscriptableinstance()) {
      s_intel.mdl_intel disablescriptableplayeruse(self);
    }
  }
}

function function_a4f35c61acb88b1(params) {
  wwq = zm_quest::get_quest(#"hash_bb48b0394380d8c5");
  level thread zm_quest::start_quest(#"hash_bb48b0394380d8c5");

  foreach(step in wwq.steps) {
    zm_quest::function_e65609834444650c(step);
  }

  wait 1;
  level utility::flag_set("locate_nekomata");
  level utility::flag_set("capture_nekomata");
  level utility::flag_set("feed_nekomata");
  level utility::flag_set("save_nekomata");
  level utility::flag_set("nekomata_acquired");
  level utility::flag_set("wwq_complete");
  level utility::flag_set("completed_ww_step_6");
  wait 1;
  level.players[0] stopgestureviewmodel();
  level function_ecc91637c2a6fbb1();
}

function function_ec607680b6966673() {
  devgui::function_9082edeb5db93280("<dev string:x301>");
  devgui::function_cd4e263c1f3018ae("<dev string:x314>", "<dev string:x323>", &function_e48e8cc4696d4b95, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x32c>", "<dev string:x33f>", &function_ce6805a624abf763, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x348>", "<dev string:x359>", &function_9e4f9fa3035db1fc, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x36a>", "<dev string:x37e>", &function_89d828184c72f712, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x396>", "<dev string:x3af>", &function_ecb6a2ea36c26354, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x3b9>", "<dev string:x3cd>", &function_63b3e70a7f6d0566, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x3d7>", "<dev string:x3eb>", &function_59a6bcdb9fc7e5f, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x3f5>", "<dev string:x408>", &function_4bf2bb23653d54b, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x412>", "<dev string:x425>", &function_e8d7a914b07dbfd, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x434>", "<dev string:x447>", &function_753d3a3ce84e41e3, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x456>", "<dev string:x466>", &function_1fc9b77a419d2413, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x475>", "<dev string:x48a>", &function_f8cef622f48f4de4, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x494>", "<dev string:x4a3>", &function_51475c50979b28f5, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x4b3>", "<dev string:x4c7>", &function_d68e5397ec99f4a3, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x4d3>", "<dev string:x4ef>", &function_f65b064814ef704e, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x501>", "<dev string:x512>", &function_ac3c2c5bc9a68bed, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x51c>", "<dev string:x530>", &function_9f459364e9a26875, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x53a>", "<dev string:x54d>", &function_1e8a3c8e6a0e8f5a, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x557>", "<dev string:x57a>", &function_d293aef71d5fe10c, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x585>", "<dev string:x59f>", &function_5d37b9cb9ff65093, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x5ac>", "<dev string:x5c6>", &function_57f05aca33c3a6d6, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x5d3>", "<dev string:x5eb>", &function_4d8544c090eb5915, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x5f6>", "<dev string:x608>", &function_4acdfb7cfc22cce, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x613>", "<dev string:x625>", &function_714eb51039a4eaf1, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x630>", "<dev string:x645>", &function_50fcc373ba8eca1f, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x652>", "<dev string:x669>", &function_c9cf936bf4b4a656, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x674>", "<dev string:x68e>", &function_55245f759a99070d, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x699>", "<dev string:x6b3>", &function_f33aaaa94505237f, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x6be>", "<dev string:x6d9>", &function_6776ba2004cd4d28, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x6e4>", "<dev string:x6f8>", &function_e79c4f932d535482, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x705>", "<dev string:x71d>", &function_5b6b30690a6fe386, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x728>", "<dev string:x73b>", &function_63a614de978847b, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x747>", "<dev string:x765>", &function_2178d7296094d32d, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x770>", "<dev string:x78c>", &function_20e66ab2cf2bb09f, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x797>", "<dev string:x7be>", &function_19176a8a919728ce, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x7cb>", "<dev string:x7f3>", &function_413a9c1c74bd7a4d, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x800>", "<dev string:x824>", &function_1b9e689d705e01c4, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x831>", "<dev string:x85a>", &function_e5496628b5182fee);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x875>", "<dev string:x891>", &function_e4d4fabba821119d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8b3>", "<dev string:x8d4>", &function_b21b746ba86e763, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8df>", "<dev string:x90d>", &function_30f698cf0144933c, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x91a>", "<dev string:x932>", &function_58178d8f8f592450, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x93f>", "<dev string:x950>", &function_ec0a86a9669640e1, 1);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x95d>");
  devgui::function_cd4e263c1f3018ae("<dev string:x979>", "<dev string:x98d>", &function_d28228937582bb68, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x9a2>", "<dev string:x9b5>", &function_17d0b6e77abdec22, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x9c9>", "<dev string:x9e2>", &function_16becf330e00e39f, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x9f5>", "<dev string:xa0f>", &function_1fd7183258ea801e, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xa22>", "<dev string:xa3b>", &function_ce5e2232d901c33c, 1);
  devgui::function_77df7fe7dd273e10();
  level.hornet_mq.debug = {};
}

function function_e48e8cc4696d4b95(params) {
  wwq = zm_quest::get_quest(#"hash_bb48b0394380d8c5");
  level thread zm_quest::start_quest(#"hash_bb48b0394380d8c5");

  foreach(step in wwq.steps) {
    zm_quest::function_e65609834444650c(step);
  }

  level utility::flag_set("<dev string:xa4e>");
  level utility::flag_set("<dev string:xa5b>");
  level utility::flag_set("<dev string:xa6b>");
  level utility::flag_set("<dev string:xa7c>");
  level utility::flag_set("<dev string:xa8a>");
  level utility::flag_set("<dev string:xa98>");
  level utility::flag_set("<dev string:xaaa>");
  wait 1;
  level function_ecc91637c2a6fbb1();
  weapon_name = weapon::getweaponrootname("<dev string:xabe>");
  weapon = weapon::buildweapon(weapon_name);
  level.players[0] giveweapon(weapon);
  level.players[0] switchtoweapon(weapon);
  weapon::fixupplayerweapons(level.players[0], weapon_name);
}

function function_ce6805a624abf763(params) {
  foreach(Evidence in level.hornet_mq.var_9217760112171f08.var_3edf15e2b5992ef2) {
    level function_2449528487ed5cc8(Evidence.script_noteworthy);
  }
}

function function_9e4f9fa3035db1fc(params) {
  if(isDefined(level.hornet_mq.debug.var_f42b5c8ef2812f10)) {
    return;
  }

  level.hornet_mq.debug.var_f42b5c8ef2812f10 = 1;
  level utility::flag_set("<dev string:xacf>");
  trig = getEnt("<dev string:xae3>", #targetname);
  trig thread function_956dafb7506d8f27();
  trig thread function_a039811cedecf4b2();
  level function_220bd50c7f2a1b6e();
}

function function_89d828184c72f712(params) {
  level thread function_f1032a4ef2fbd616("<dev string:xaf1>");
}

function function_ecb6a2ea36c26354(params) {
  level function_c04278a79d481af4();
}

function function_63b3e70a7f6d0566(params) {
  player = level.players[0];
  var_3530c91bc79c1c9e = anglesToForward(player getplayerangles());
  result = trace::ray_trace(player getEye(), player getEye() + var_3530c91bc79c1c9e * 10000, undefined, undefined, undefined, undefined, 1);

  if(isDefined(result["<dev string:xafc>"])) {
    loc = {};
    loc.origin = result["<dev string:xafc>"];
    var_5359a5365cc63c27 = randomintrange(0, 5);
    function_bffc448792f681e2(var_5359a5365cc63c27, loc, 1);
  }
}

function function_59a6bcdb9fc7e5f(params) {
  function_d5d26bbe09d20721();

  if(!level.var_4c3a1aed8637effd) {
    level.var_4c3a1aed8637effd = 1;
    level function_d40215239bfba47c();
  }

  function_f8d98378233b0d78();
  player = level.players[0];
  var_3530c91bc79c1c9e = anglesToForward(player getplayerangles());
  result = trace::ray_trace(player getEye(), player getEye() + var_3530c91bc79c1c9e * 10000, undefined, undefined, undefined, undefined, 1);

  if(isDefined(result["<dev string:xafc>"])) {
    loc = {};
    loc.origin = result["<dev string:xafc>"];
    function_452095b2748c51a3(1, loc);
  }
}

function function_4bf2bb23653d54b(params) {
  level thread function_9b32453437b6c5cf();
}

function function_9aacae45111ed4ba() {
  while(isDefined(self)) {
    debugstar(self.origin, (1, 1, 1), 1000);

    waitframe();
  }
}

function function_e8d7a914b07dbfd(params) {
  level function_b2488a168322aad1();
}

function function_753d3a3ce84e41e3(params) {
  level.hornet_mq.var_320c7d180e122329 = spawnscriptable(%"zm_sat_hornet_mq_acc_m_food", level.players[0].origin, (0, 0, 0));

  if(!level.hornet_mq.var_8f7b505130b3e299) {
    [level.hornet_mq.var_8f7b505130b3e299] = getnoentvolumearray("<dev string:xb05>", #targetname);
  }

  spawn_struct = utility::getStruct("<dev string:xb16>", "<dev string:xb29>");
  level thread function_abb9d7c076fba681(spawn_struct);
}

function function_1fc9b77a419d2413(params) {
  level thread function_97c525b5f90bd575();
}

function function_f8cef622f48f4de4(params) {
  level thread function_9464d5c9aeb62f6e();
  return;
}

function function_51475c50979b28f5(params) {}

function function_d68e5397ec99f4a3(params) {
  debris = getEnt("<dev string:xb46>", #targetname);

  if(isDefined(debris)) {
    debris delete();
  }

  wait 1;
  level function_d5d26bbe09d20721();

  if(!isDefined(level.hornet_mq.clock.hand)) {
    level.hornet_mq.clock.hand = utility::spawn_model(%"hash_764c5314506f9704", level.hornet_mq.clock.var_7795c7cfcbc7c492.origin, level.hornet_mq.clock.var_7795c7cfcbc7c492.angles, 0, 0.3);
    waitframe();
  }

  level function_daab3ab588c846e7(level.hornet_mq.clock.sequence);
}

function function_f65b064814ef704e(params) {
  level function_d5d26bbe09d20721();
  level function_d40215239bfba47c();
  level function_daab3ab588c846e7(level.hornet_mq.clock.sequence);
  wait 1;
  level function_fc8781d91a9a4387();
}

function function_ac3c2c5bc9a68bed(params) {
  level function_d5d26bbe09d20721();
  level function_d40215239bfba47c();
  level function_daab3ab588c846e7(level.hornet_mq.clock.sequence);
  wait 1;
  level function_f8d98378233b0d78();

  for(i = 0; i < level.hornet_mq.var_4098063bf2feb2c5.var_746c0f5976b6c4b7.size; i++) {
    value = level.hornet_mq.clock.var_33fb16a4e407766e[i];
    level.hornet_mq.var_4098063bf2feb2c5.var_746c0f5976b6c4b7[i].sbl function_7c96f4bc5dabae70(value);
  }
}

function function_9f459364e9a26875(params) {
  player = level.players[0];
  var_3530c91bc79c1c9e = anglesToForward(player getplayerangles());
  result = trace::ray_trace(player getEye(), player getEye() + var_3530c91bc79c1c9e * 10000, undefined, undefined, undefined, undefined, 1);

  if(isDefined(result["<dev string:xafc>"])) {
    loc = {};
    loc.origin = result["<dev string:xafc>"];
    var_13f984a7795b62dc = "<dev string:xb53>" + level.hornet_mq.var_6d782833c5091fad.var_f4603954af61874;
    param = level.hornet_mq.var_6d782833c5091fad.var_3caa7b068d2f476b - 21;
    param = string(param);
    level function_14b4d3cea7ed2a5d(var_13f984a7795b62dc, param, loc.origin, (0, 0, 0), 1);
  }
}

function function_1e8a3c8e6a0e8f5a(params) {
  player = level.players[0];
  var_3530c91bc79c1c9e = anglesToForward(player getplayerangles());
  projectile_weapon = level.equipment.table["<dev string:xb63>"].weaponname;
  projectile = player namespace_9d8e359c3b1041e5::launchgrenadesharedfunc(projectile_weapon, player.origin, var_3530c91bc79c1c9e, undefined, 0);

  if(isDefined(projectile)) {
    projectile setentityowner(player);
    projectile.weapon_name = projectile_weapon;
    projectile.owner = player;
    projectile.team = player.team;
  }
}

function function_d293aef71d5fe10c(params) {
  if(!isDefined(level.hornet_mq.var_eb18039ec2782af8)) {
    level.hornet_mq.var_eb18039ec2782af8 = 0;
  }

  level.hornet_mq.var_eb18039ec2782af8 = !level.hornet_mq.var_eb18039ec2782af8;

  if(level.hornet_mq.var_eb18039ec2782af8) {
    iprintlnbold("<dev string:xb6e>");

    return;
  }

  iprintlnbold("<dev string:xb88>");
}

function private function_d744a2c3aa49c60c(pos) {
  level endon(#"game_ended");

  while(true) {
    line(level.players[0].origin, pos, (1, 1, 1), 1, 0, level.frameduration);
    waitframe();
  }
}

function private function_5d37b9cb9ff65093(params) {
  level notify(#"hash_728df321137ade0f");
}

function private function_57f05aca33c3a6d6(params) {
  if(!isDefined(level.hornet_mq.var_e999ce7dfe305da)) {
    level.hornet_mq.var_e999ce7dfe305da = 0;
  }

  if(!level.hornet_mq.var_9375c03d9d90e6ac) {
    level.hornet_mq.var_9375c03d9d90e6ac = [];
    var_adc662f0864c8bd7 = utility::getStructArray("<dev string:xbaa>", "<dev string:xb29>");

    foreach(path_start in var_adc662f0864c8bd7) {
      path = function_1215034504e1e891(path_start);
      level.hornet_mq.var_9375c03d9d90e6ac[level.hornet_mq.var_9375c03d9d90e6ac.size] = path;
    }
  }

  level.hornet_mq.var_9375c03d9d90e6ac = arrayrandomize(level.hornet_mq.var_9375c03d9d90e6ac);

  for(i = 0; i < level.hornet_mq.var_9375c03d9d90e6ac.size; i++) {
    if(!level.players[i]) {
      return;
    }

    var_3b45147e7f19934e = {
      #var_44ca0d555c134b98: 12 * randomfloatrange(0.9, 1.1), #var_df39b98102600184: 1
    };
    level.players[i] thread function_28dcbe0ba25cf08(level.hornet_mq.var_9375c03d9d90e6ac[i], var_3b45147e7f19934e);
  }

  level.hornet_mq.var_e999ce7dfe305da++;

  if(level.hornet_mq.var_e999ce7dfe305da > level.hornet_mq.var_9375c03d9d90e6ac.size) {
    level.hornet_mq.var_9375c03d9d90e6ac = 0;
  }
}

function function_4d8544c090eb5915(params) {
  if(level.hornet_mq.var_3c5bf03fccc0577d) {
    level.hornet_mq.var_3c5bf03fccc0577d kill();
  }

  if(level.hornet_mq.Onryo) {
    if(level.hornet_mq.Onryo callback::exists("<dev string:xbc6>", &function_1ba9a9bc5c85bd1b)) {
      level.hornet_mq.Onryo callback::remove("<dev string:xbc6>", &function_1ba9a9bc5c85bd1b);
    }

    level.hornet_mq.Onryo kill();
  }

  level function_e8f4ecd2397bc342();
}

function function_4acdfb7cfc22cce(params) {
  player = level.players[0];
  var_3530c91bc79c1c9e = anglesToForward(player getplayerangles());
  result = trace::ray_trace(player getEye(), player getEye() + var_3530c91bc79c1c9e * 10000, undefined, undefined, undefined, undefined, 1);

  if(isDefined(result["<dev string:xafc>"])) {
    level.hornet_mq.var_71ac555879808712 = {};
    level.hornet_mq.var_71ac555879808712.item_ref = % "hash_6d90e79d6ed53dc0";
    spawner = {
      #angles: (0, 0, 0), #origin: result["<dev string:xafc>"]
    };
    var_81780e0ae227b9cf = spawnscriptable("<dev string:xbda>", spawner.origin + (0, 0, 48), spawner.angles);
    var_81780e0ae227b9cf utility::function_7c10ea82c1e305b8("<dev string:xbfc>", "<dev string:xc05>");
    wait 1.5;
    level.hornet_mq.var_71ac555879808712.item = level function_31ef760692440b42(level.hornet_mq.var_71ac555879808712.item_ref, spawner.origin, spawner.angles);
    level.hornet_mq.var_71ac555879808712.item function_7653c765b6c7b815();
    level.hornet_mq.var_71ac555879808712.item notify(#"stop_bobbing");
    mover = utility::spawn_model("<dev string:xc10>", level.hornet_mq.var_71ac555879808712.item.origin, level.hornet_mq.var_71ac555879808712.item.angles);
    waitframe();
    level.hornet_mq.var_71ac555879808712.item utility::scriptable_setparententity(mover);

    for(var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["<dev string:xc1b>"]); !var_d7b3a1f33b95bf77; var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["<dev string:xc1b>"])) {
      waitframe();
    }

    level.hornet_mq.var_2e12c4ae0b8318e4 = function_89266a24d0006d65("<dev string:xc22>", spawner);
    var_81780e0ae227b9cf freescriptable();
    var_dace038808bd4c86 = getdvarfloat(@ "hash_a32ba081ab85fbb6", 12);
    var_dace048808bd4eb9 = getdvarfloat(@ "hash_a32ba181ab85fde9", -3);
    var_dace018808bd4820 = getdvarfloat(@ "hash_a32b9e81ab85f750", -3.5);
    var_670ab9850058f675 = 0;
    var_670ab8850058f442 = 90;
    var_670ab7850058f20f = 0;

    if(level.hornet_mq.var_71ac555879808712.item_ref == % "hash_1e3143f8a7c1e6c8") {
      var_670ab9850058f675 = 90;
      var_670ab8850058f442 = 0;
    }

    mover linkTo(level.hornet_mq.var_2e12c4ae0b8318e4, "<dev string:xc4c>", (var_dace038808bd4c86, var_dace048808bd4eb9, var_dace018808bd4820), (var_670ab9850058f675, var_670ab8850058f442, var_670ab7850058f20f));
    level.hornet_mq.var_2e12c4ae0b8318e4 function_afbc854c30f3e5fe("<dev string:xc53>");

    if(isDefined(level.hornet_mq.var_2e12c4ae0b8318e4)) {
      level.hornet_mq.var_2e12c4ae0b8318e4 zombie_utils::function_a8ce00e0448cb6f0("<dev string:xc5f>", "<dev string:xc66>", 6);
    }

    level.hornet_mq.var_2e12c4ae0b8318e4 callback::add("<dev string:xbc6>", &function_1bec6259b57d386d);
    return;
  }
}

function function_714eb51039a4eaf1(params) {
  var_d5a1361d5ec4dcab = utility::getStructArray("<dev string:xc76>", "<dev string:xb29>");
  var_66074221dea6d8aa = [];

  foreach(loc in var_d5a1361d5ec4dcab) {
    var_6f6307156e6f3edd = function_d955c68ca49f5d83(loc.origin);
    var_66074221dea6d8aa[var_66074221dea6d8aa.size] = var_6f6307156e6f3edd;
  }

  level.hornet_mq.var_66074221dea6d8aa = var_66074221dea6d8aa;
}

function function_50fcc373ba8eca1f(params) {
  player = level.players[0];
  var_3530c91bc79c1c9e = anglesToForward(player getplayerangles());
  result = trace::ray_trace(player getEye(), player getEye() + var_3530c91bc79c1c9e * 10000, undefined, undefined, undefined, undefined, 1);

  if(isDefined(result["<dev string:xafc>"])) {
    sbl = spawnscriptable("<dev string:xc86>", result["<dev string:xafc>"], (0, 0, 0));
  }
}

function function_c9cf936bf4b4a656(params) {
  level function_eebef3bed7218046();
}

function function_55245f759a99070d(params) {
  level utility::flag_set("<dev string:xca6>");
  level function_fd1996af0db6a8ca(4);
  level function_9947038abd0d1056(#"hat");
  level function_ecc91637c2a6fbb1();
}

function function_f33aaaa94505237f(params) {
  level utility::flag_set("<dev string:xca6>");
  level function_fd1996af0db6a8ca(4);
  level function_9947038abd0d1056(#"hat");
  level utility::flag_set("<dev string:xcbd>");
  level function_fd1996af0db6a8ca(3);
  level function_9947038abd0d1056(#"hash_46cb6318e27fb955");
  level function_ecc91637c2a6fbb1();
}

function function_6776ba2004cd4d28(params) {
  level zm_quest::update_guidance(undefined, #"hash_74ee170c00e5fa63", #"hash_fe3f7154d4275859");
}

function function_e79c4f932d535482(params) {
  var_7ced37341c55f339 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_64236e264a7d47fb");

  if(!isDefined(var_7ced37341c55f339)) {
    var_7ced37341c55f339 = 0;
  }

  var_cf445190aa96d78d = [0, 12, 17, 19, 21];
  var_87b2d1dc0cfdaa71 = [[1, 2, 3], [13, 14, 15], undefined, undefined, undefined];

  for(i = 0; i < var_cf445190aa96d78d.size; i++) {
    var_dcc391fe6316139d = var_cf445190aa96d78d[i];
    var_870e4c540e3c5fec = var_87b2d1dc0cfdaa71[i];

    if(isDefined(var_7ced37341c55f339) && !utility::function_e98a690ce7443031(var_7ced37341c55f339, var_dcc391fe6316139d)) {
      switch (var_dcc391fe6316139d) {
        case 0:
          var_13f984a7795b62dc = "<dev string:xb53>" + level.hornet_mq.var_6d782833c5091fad.var_f4603954af61874;
          param = level.hornet_mq.var_6d782833c5091fad.var_3caa7b068d2f476b - 21;
          param = string(param);
          break;
        case 12:
          var_13f984a7795b62dc = "<dev string:xcd4>";
          param = level.hornet_mq.var_6d782833c5091fad.var_80e2d83e1c46eea0;
          param = string(param);
          break;
        case 17:
          var_13f984a7795b62dc = "<dev string:xce4>" + "<dev string:xcf5>";
          param = undefined;
          break;
        case 21:
          var_13f984a7795b62dc = "<dev string:xce4>" + "<dev string:xcf8>";
          param = undefined;
          break;
        case 19:
          var_13f984a7795b62dc = "<dev string:xce4>" + "<dev string:xcfb>";
          param = undefined;
          break;
      }

      dest = function_5f89cd24480ebd1b(var_13f984a7795b62dc);
      note = level function_14b4d3cea7ed2a5d(var_13f984a7795b62dc, param, dest.origin, dest.angles, 0);
    }
  }

  level.hornet_mq.var_b13513a678ed761 = undefined;
  level utility::flag_set("<dev string:xcfe>");
  level function_ecc91637c2a6fbb1();
}

function function_5b6b30690a6fe386(params) {
  if(level.players[0].var_90333b71551aeac0) {
    return;
  }

  if(!isDefined(level.hornet_mq.debug.var_50f50accc6b6279a)) {
    level.hornet_mq.debug.var_50f50accc6b6279a = 0;
  }

  level.hornet_mq.debug.var_50f50accc6b6279a = !level.hornet_mq.debug.var_50f50accc6b6279a;

  if(level.hornet_mq.debug.var_50f50accc6b6279a) {
    iprintlnbold("<dev string:xd22>");

    level.players[0] function_640a1d907536f197();
    return;
  }

  iprintlnbold("<dev string:xd2f>");

  level.players[0] function_b002fc31a91d9363();
}

function function_63a614de978847b(params) {
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_3d9d9fccab5e9285");
  wait 5;
  level thread function_9e0ebd27e583048();
}

function function_2178d7296094d32d(params) {
  var_51bc0779ee40d7a7 = utility::getStruct("<dev string:xd3c>", "<dev string:xd67>");
  var_51bc0779ee40d7a7 namespace_2304945b2f8bccb::function_1c202629fc51a01b();
  zombie = var_51bc0779ee40d7a7.scene_ents["<dev string:xd79>"][0];

  if(zombie) {
    zombie thread function_722fa62e943f9d10(undefined);
  }
}

function function_19176a8a919728ce(params) {
  level function_90c72c6cab29cb72(1);
}

function function_413a9c1c74bd7a4d(params) {
  if(!isDefined(level.hornet_mq.debug.var_8475f7c6fe4bd13e)) {
    level.hornet_mq.debug.var_8475f7c6fe4bd13e = -1;
  }

  level.hornet_mq.debug.var_8475f7c6fe4bd13e += 1;

  if(level.hornet_mq.debug.var_8475f7c6fe4bd13e > 3) {
    level.hornet_mq.debug.var_8475f7c6fe4bd13e = 0;
  }

  var_372247fd92ebf8a2 = utility::getStructArray("<dev string:xd80>", "<dev string:xb29>");
  level.players[0] setOrigin(var_372247fd92ebf8a2[level.hornet_mq.debug.var_8475f7c6fe4bd13e].origin);
  level.players[0] setplayerangles(var_372247fd92ebf8a2[level.hornet_mq.debug.var_8475f7c6fe4bd13e].angles);
}

function function_d28228937582bb68(params) {
  s_scenedef = utility::getStruct("<dev string:xaf1>", "<dev string:xb29>");
  level.players[0] setOrigin(s_scenedef.origin);
  wait 1;
  trig = getEnt("<dev string:xd94>", #targetname);
  level thread function_f1032a4ef2fbd616("<dev string:xaf1>", 1, trig);
}

function function_17d0b6e77abdec22(params) {
  s_scenedef = utility::getStruct("<dev string:xda4>", "<dev string:xb29>");
  level.players[0] setOrigin(s_scenedef.origin);
  wait 1;
  trig = getEnt("<dev string:xdb0>", #targetname);
  level thread function_f1032a4ef2fbd616("<dev string:xda4>", 1, trig);
}

function function_16becf330e00e39f(params) {
  s_scenedef = utility::getStruct("<dev string:xdbc>", "<dev string:xb29>");
  level.players[0] setOrigin(s_scenedef.origin);
  wait 1;
  trig = getEnt("<dev string:xdc7>", #targetname);
  level thread function_f1032a4ef2fbd616("<dev string:xdbc>", 1, trig);
}

function function_1fd7183258ea801e(params) {
  s_scenedef = utility::getStruct("<dev string:xdd7>", "<dev string:xb29>");
  level.players[0] setOrigin(s_scenedef.origin);
  wait 1;
  trig = getEnt("<dev string:xde2>", #targetname);
  level thread function_f1032a4ef2fbd616("<dev string:xdd7>", 1, trig);
}

function function_ce5e2232d901c33c(params) {
  s_scenedef = utility::getStruct("<dev string:xdef>", "<dev string:xb29>");
  level.players[0] setOrigin(s_scenedef.origin);
  wait 1;
  trig = getEnt("<dev string:xdfa>", #targetname);
  level thread function_f1032a4ef2fbd616("<dev string:xdef>", 1, trig);
}

function function_20e66ab2cf2bb09f(params) {
  var_a83fe95ced8fdb4 = utility::getStructArray("<dev string:xe0a>", "<dev string:xb29>");

  foreach(var_1014c76f413906db in var_a83fe95ced8fdb4) {
    var_1014c76f413906db.sbl utility::function_7c10ea82c1e305b8("<dev string:xe17>", "<dev string:xe1d>");
    var_1014c76f413906db.sbl utility::function_7c10ea82c1e305b8("<dev string:xe2b>", "<dev string:xe2e>");
    var_1014c76f413906db.sbl utility::function_7c10ea82c1e305b8("<dev string:xe33>", "<dev string:xe39>");
    var_1014c76f413906db.var_c91f26ce3738add1 = 1;
    var_1014c76f413906db.var_13da55243ecd1ae8 = 0;
  }
}

function function_1b9e689d705e01c4(params) {
  var_5f9d342e0a42e999 = ["<dev string:xe45>", "<dev string:xe63>", "<dev string:xe81>", "<dev string:xe9f>", "<dev string:xebd>", "<dev string:xedb>"];
  var_751ce306ffd629c6 = 360 / var_5f9d342e0a42e999.size;

  for(i = 0; i < var_5f9d342e0a42e999.size; i++) {
    level function_20fe0186d4bb0dbc(var_5f9d342e0a42e999[i], level.players[0].origin + (sin(i * var_751ce306ffd629c6) * 30, cos(i * var_751ce306ffd629c6) * 30, 30), (0, 0, 0));
  }
}

function function_e5496628b5182fee(params) {
  var_c0274f80917276d4 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xefa>");

  if(var_c0274f80917276d4) {
    if(!isDefined(var_c0274f80917276d4.var_95d667429da2c1d2)) {
      var_c0274f80917276d4.var_95d667429da2c1d2 = 0;
    }

    var_c0274f80917276d4.var_95d667429da2c1d2 = !var_c0274f80917276d4.var_95d667429da2c1d2;
    var_c0274f80917276d4 function_68f2f6fd8a4ffcae(0, var_c0274f80917276d4.var_95d667429da2c1d2);
  }
}

function function_e4d4fabba821119d(params) {
  origin = devgui::function_97024c0a6d1256a6();

  if(isDefined(origin)) {
    origin = utility::groundpos(origin);
    scene_root = spawnStruct();
    scene_root.origin = origin;
    scene_root.angles = (0, 0, 0);
    shot_name = "<dev string:xf06>" + randomintrange(1, 3);
    scene_root thread scene::play(undefined, shot_name, "<dev string:xf0c>");
  }
}

function function_b21b746ba86e763(params) {
  var_d4bfa5414bc57134 = utility::getStruct("<dev string:xf37>", "<dev string:xb29>");
  var_55f6da0ef976e8f9 = spawnscriptable(%"hash_235c1bedac3721e8", var_d4bfa5414bc57134.origin, var_d4bfa5414bc57134.angles);
  var_55f6da0ef976e8f9 utility::function_7c10ea82c1e305b8("<dev string:xf48>", "<dev string:xf4f>");
  var_72f9399560925fc8 = utility::getStruct("<dev string:xf54>", "<dev string:xb29>");
  Pestle = utility::spawn_model(%"hash_2bdd0ebab0ece3fc", var_72f9399560925fc8.origin, var_72f9399560925fc8.angles);
  var_f6d9ad95c1b885db = utility::getStruct("<dev string:xf63>", "<dev string:xb29>");
  Pestle moveTo(var_f6d9ad95c1b885db.origin, 3.2, 0.2, 1);
  Pestle rotatepitch(-720, 3.2, 0.2, 1);
  wait 2.2;
  Pestle rotateTo(var_f6d9ad95c1b885db.angles, 1, 0, 1);
  Pestle waittill(#"movedone");
  var_55f6da0ef976e8f9 freescriptable();
  var_13f984a7795b62dc = "<dev string:xb53>" + level.hornet_mq.var_6d782833c5091fad.var_f4603954af61874;
  param = level.hornet_mq.var_6d782833c5091fad.var_3caa7b068d2f476b - 21;
  param = string(param);
  level.hornet_mq.var_870342c57e88eff7.var_d4bfa5414bc57134 = level function_14b4d3cea7ed2a5d(var_13f984a7795b62dc, param, var_d4bfa5414bc57134.origin, var_d4bfa5414bc57134.angles, 1);
  Pestle delete();
  level.hornet_mq.var_870342c57e88eff7.Pestle = level function_31ef760692440b42(%"hash_657a5c27d4c0c0a3", var_f6d9ad95c1b885db.origin, var_f6d9ad95c1b885db.angles);
}

function function_30f698cf0144933c(params) {
  level.hornet_mq.var_f47b6e6966ed4cdf = 2;
}

function function_58178d8f8f592450(params) {}

function function_ec0a86a9669640e1(params) {}

# /