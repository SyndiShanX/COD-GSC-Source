/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6d876fa941c49c7.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_208a12cbcccbfa63;
#using script_2498b7c75f1dee2d;
#using scripts\mp\interaction.gsc;
#using scripts\common\puzzles\lockpick.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4714f11e284c32a4;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\zombie_shade\zombie_shade_loot_consume.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_fergus.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\scripted_widgets;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\class;
#using scripts\mp\loot\common_item;

#namespace namespace_7acb35c452673b3;

function private autoexec __init__system__() {
  system::register(#"hash_7b26a8bb39d7312", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_42aabbfc77596f77", 0)) {
    return;
  }

  level.var_b547902c5dc4bf22 = {
    #var_f4bfa6e5700e9251: getdvarint(@ "hash_ce20a0c8282a4dfd", 5), #var_227ff7a81d6823c: getdvarfloat(@ "hash_567293082ca6540c", 2), #var_6bdb55e83904fc54: getdvarint(@ "hash_fe34d04cfca273f1", 5), #var_4c70190657232531: getdvarint(@ "hash_40f108ce5d98a4f8", 5), #var_5473b89dc9e703cf: getdvarint(@ "hash_e031283a9eac689c", 100), #var_88661d5a8129d3d5: getdvarint(@ "hash_5cab7476faee6e6a", 20), #var_8d14311d7b058c8: getdvarint(@ "hash_c01ab2d4acb5a043", 3), #var_5a646c31c16924ef: getdvarint(@ "hash_3274f721596bd75a", 60), #var_552b0a0c0c39c206: 0, #var_a2957a86aa2ebba7: 0
  };
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_6f181b4d8608302", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_b3d111d0de8f21b", &function_401039ddb9f83f1, &function_83c8ab698e3c8b5e);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_b3d121d0de8f3ce", &function_401009ddb9f7d58, &function_83c8aa698e3c892b);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_b3d131d0de8f581", &function_401019ddb9f7f8b, &function_83c8a9698e3c86f8);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"open_workshop", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_2cef9c3030e3aba9", &function_7d6d5f3ab952bc0b, &function_60062148e78b7470);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"deposit_rods", &function_e963d59dc8feaa07, &function_66f87d6979309cf4);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"rod_puzzle", &function_e963d69dc8feac3a, &function_66f880697930a38d);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_e928524cf387f1a1", &function_7d6d643ab952c70a, &function_60062848e78b83d5);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_90c01fa8afd00fc5", &function_31f8869dfe36254a, &function_cc5da069c3749c2d);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_9353712e6aeb2afe", &function_31f8859dfe362317, &function_cc5d9d69c3749594);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_3e9d758a18b0b49", &function_7d6d653ab952c93d, &function_60062748e78b81a2);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_24e1dca01905cb12", &function_7d6d623ab952c2a4, &function_60062648e78b7f6f);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_e67af73dad21f466", &function_1529189de92bdd20, &function_af8e3269ae6a5403);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"hash_f81611a91c90b209", &function_15291b9de92be3b9, &function_af8e3369ae6a5636);
  zm_quest::register_quest_step(#"hash_7b26a8bb39d7312", #"laser_shadowsmith", &function_7d6d633ab952c4d7, &function_60062548e78b7d3c);

  debug_init();
}

function private post_main() {
  if(!getdvarint(@ "hash_42aabbfc77596f77", 0)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level thread function_92ff2d0fb38bf2b9();
  level thread function_326eb597c93b8e03();
  level thread function_2ed6fb820448823e();
  level thread function_13598c7181377977();
  level thread function_8650c8d6c4461d64();
  level thread function_34e8fcd960613443();
  level thread function_9e2e68fbafa18958();
  level thread function_edc2596a1a0d8beb();
  level thread function_8e792b5c68afa0cb();
  level thread function_58c4a9d760f841a4();
  level thread function_751bc067c6677fbe();
  level thread function_3925ba161b714563();
  level callback::add(#"hash_525068440908e3dc", &function_edd2d96ac8f88b88);
  level callback::add("on_zipline_attach", &function_edd2d96ac8f88b88);
  utility::registersharedfunc(#"hash_cc52730feee091fd", #"hash_cbceda57769d1e60", &function_241e716c3aa1e0fc);
  utility::registersharedfunc(#"hash_cc52730feee091fd", #"hash_52c219199ae85ba", &function_241e716c3aa1e0fc);
  utility::registersharedfunc(#"hash_33950fc5465e7cdc", #"hash_a6489be8eef67a3d", &function_8183f0813f98518);
  utility::registersharedfunc(#"hash_33950fc5465e7cdc", #"hash_1efa92fc552bb393", &function_8988a032e94395d4);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread function_f269ac36dab433cd();
  }

  zm_save::function_1f44a48caae2acbf();
  level thread function_5fcbbe9b263e63cf();
  utility::flag_wait("onStartGameTypeFinished");
  level thread zm_quest::start_quest(#"hash_7b26a8bb39d7312");
  zm_quest::function_3c363613c60958f5("start_robot_power");
}

function private function_92ff2d0fb38bf2b9() {
  level endon(#"mq_rp_core");
  utility::flag_wait("tyr_request_1");
  wait 60;
  namespace_e495dd30b8e3f508::function_a8b578b47e763d0f("dx_zm_lomn_2eps_typa_ml2rbrprq2");
  utility::flag_set("tyr_request_2");
}

function private function_326eb597c93b8e03() {
  level callback::add("zone_changed", &function_82cb784f7f76c339);
}

function private function_82cb784f7f76c339(params) {
  if(params.zone_struct.zone_name == "zone_fishery_lab") {
    level callback::remove("zone_changed", &function_82cb784f7f76c339);
    var_ec428ca55ae51c0e = ["dx_zm_lomn_25lu_lvtw_ml2bentlba1ln1", "dx_zm_lomn_25lu_detw_ml2bentlba1ln2"];
    var_ec428ba55ae519db = ["dx_zm_lomn_25lu_detw_ml2bentlba2ln1", "dx_zm_lomn_25lu_lvtw_ml2bentlba2ln2"];
    level thread namespace_e495dd30b8e3f508::function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db, 1);
  }
}

function private function_edd2d96ac8f88b88(params) {
  if(self.var_55d09c5e6dd5f1e2) {
    function_396d0ff4948a4fb();
  }
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("quest_item_used", &function_61cc5423beb9936e);
  level thread function_612111f09452f94f();
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rp_step_01");
  }

  profilestop();
}

function private function_61cc5423beb9936e(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_jasper" || params.bundle.scriptable == % "zmloot_sat_locust_quest_jasper_guided") {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);

    if(!isDefined(level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7)) {
      level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 = 0;
    }

    level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7++;

    if(!isDefined(level.var_b547902c5dc4bf22.var_552b0a0c0c39c206)) {
      level.var_b547902c5dc4bf22.var_552b0a0c0c39c206 = 0;
    }

    zm_quest::function_b57dfe9625966b0b(#"hash_570d84750250b155", 0, #"Uranium", level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 + level.var_b547902c5dc4bf22.var_552b0a0c0c39c206);
    zm_quest::function_55fa563df88a2834(#"hash_570d84750250b155", #"Uranium", level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7, params.player);

    switch (params.scriptable.script_string) {
      case #"hash_31103fbc01bd840c":
        params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_6229f0f80849dc09", #"bc_flavor_player_positive");
        level.var_6eb19557a84e3314.var_2ceebe70523dfb47 = 0;
        break;
      case #"hash_311042bc01bd88c5":
        params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_3bda90a74641290c", #"bc_flavor_player_positive");
        break;
      case #"hash_311041bc01bd8732":
        params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_f11f3cd506b32f5", #"bc_flavor_player_positive");
        break;
    }

    utility::flag_set("mq_rp_step_01" + "_" + params.scriptable.script_string);
    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_7b26a8bb39d7312", #"hash_6f181b4d8608302", "Uranium " + params.scriptable.script_string + " picked up. Uranium Held = " + level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 + " Uranium in backpack = " + level.var_b547902c5dc4bf22.var_552b0a0c0c39c206);
  }
}

function private function_612111f09452f94f() {
  level endon(#"game_ended");
  utility::flag_wait_all("mq_rp_step_01_a", "mq_rp_step_01_b", "mq_rp_step_01_c");
  utility::flag_set("mq_rp_step_01");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_401039ddb9f83f1(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add(#"hash_93b99da57e180df4", &function_e4313fcbf70f33c2);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  utility::flag_wait("mq_rp_step_01_a");
}

function private function_83c8ab698e3c8b5e(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    if(!isDefined(level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7)) {
      level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 = 0;
    }

    level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7++;

    if(!isDefined(level.var_b547902c5dc4bf22.var_552b0a0c0c39c206)) {
      level.var_b547902c5dc4bf22.var_552b0a0c0c39c206 = 0;
    }

    zm_quest::function_b57dfe9625966b0b(#"hash_570d84750250b155", 0, #"Uranium", level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 + level.var_b547902c5dc4bf22.var_552b0a0c0c39c206);
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_3a817233cf6b90fc");
    level callback::remove(#"hash_93b99da57e180df4", &function_e4313fcbf70f33c2);
    utility::flag_set("mq_rp_step_01_a");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set(#"hash_f86ab8d0731a525c");
    }
  }

  level.var_6eb19557a84e3314.var_2ceebe70523dfb47 = 0;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_e4313fcbf70f33c2(var_fc39b9fe1af2b13f) {
  if(var_fc39b9fe1af2b13f.var_85bcee10513e25ef.tier == getdvarint(@ "hash_d9b64c007e8006d", 3) || zm_quest::function_b0a5181ebe7bb905() && var_fc39b9fe1af2b13f.var_85bcee10513e25ef.tier >= 1) {
    spawn_pos = var_fc39b9fe1af2b13f.params.var_eafce739aeb3f4cb + (0, 0, var_fc39b9fe1af2b13f.data.loot.var_87fe6a189f87a76b);
    params = {};
    params.spawnoptions = common_item::function_65c7b093a7001815(spawn_pos, (0, 0, 0));
    params.spawnoptions.var_fd47e835523b473f = 1;
    params.spawnoptions.critical = 1;
    params.spawnoptions.var_8d4f327170228364 = 0;
    params.spawnoptions.dropradiusscale = 2;
    params.spawnoptions.payload = function_67b78af3c33ac9a8(2);
    params.asset = % "zmloot_sat_locust_quest_jasper_guided";
    item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
    item.script_string = "a";
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_3a817233cf6b90fc", item);
    level callback::remove(#"hash_93b99da57e180df4", &function_e4313fcbf70f33c2);
    utility::flag_set(#"hash_f86ab8d0731a525c");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }
  }
}

function private function_401009ddb9f7d58(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  if(!zm_quest::function_b0a5181ebe7bb905()) {
    level callback::add("on_round_start", &function_18526a161657bbf3);
  }

  level callback::add(#"hash_2e6a3e8ab42d76c5", &function_b051119f80877a9a);
  level callback::add(#"hash_521d7ba37c0a60b3", &function_c2fc27d07b0e596b);
  utility::flag_wait("mq_rp_step_01_b");
}

function private function_83c8aa698e3c892b(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_e14c6ea2335d2754")) {
      var_42e24bab45d415e = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e14c6ea2335d2754");

      foreach(var_12d72740175e8cac in var_42e24bab45d415e) {
        if(var_12d72740175e8cac.scriptable getscriptablepartstate("vfx") == "enabled_irradiated") {
          var_12d72740175e8cac.scriptable setscriptablepartstate("vfx", "disabled");
        }
      }
    }

    if(!isDefined(level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7)) {
      level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 = 0;
    }

    level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7++;

    if(!isDefined(level.var_b547902c5dc4bf22.var_552b0a0c0c39c206)) {
      level.var_b547902c5dc4bf22.var_552b0a0c0c39c206 = 0;
    }

    zm_quest::function_b57dfe9625966b0b(#"hash_570d84750250b155", 0, #"Uranium", level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 + level.var_b547902c5dc4bf22.var_552b0a0c0c39c206);
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_3a817533cf6b9615");
    level callback::remove(#"hash_2e6a3e8ab42d76c5", &function_b051119f80877a9a);
    level callback::remove(#"hash_521d7ba37c0a60b3", &function_c2fc27d07b0e596b);
    level callback::remove("on_round_start", &function_18526a161657bbf3);
    utility::flag_set("mq_rp_step_01_b");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set(#"hash_35fd63a75bced24f");
      utility::flag_set(#"hash_35fd64a75bced402");
      utility::flag_set(#"hash_35fd65a75bced5b5");
      utility::flag_set(#"hash_f86ab6d0731a4ef6");
      utility::flag_set(#"hash_f86ab7d0731a50a9");

      if(!zm_quest::function_81d3aa805b848ed8(#"hash_ee6c8b2aae13c83", #"collect_pole") && namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_cfb312ccb01e6431")) {
        [pickup] = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cfb312ccb01e6431");
        common_item::function_22b9c8f7c5be4264(pickup, pickup function_84ad2f70189ee7c3(), #"visible", level.players[0], 0);
      }
    }
  }

  level callback::remove("on_zombie_ai_spawned", &function_429c070b10994f3f);
  function_fe3ad516eb3563db();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_2ed6fb820448823e() {
  utility::flag_wait("fishing_spots_ready");
  var_22c1d68f1bf4ffad = [];

  foreach(spot in level.var_6eb19557a84e3314.var_b50675db2b05c5b4) {
    if(spot.idx == 1 || spot.idx == 4 || spot.idx == 9) {
      var_22c1d68f1bf4ffad[var_22c1d68f1bf4ffad.size] = spot;
    }
  }

  var_22c1d68f1bf4ffad = arrayrandomize(var_22c1d68f1bf4ffad);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_e14c6ea2335d2754", var_22c1d68f1bf4ffad);
}

function private function_13598c7181377977() {
  utility::flag_wait("scriptables_ready");
  var_957764a0014b2b5b = utility::getStructArray("mqpo_ra_te_1", "script_noteworthy");

  foreach(struct in var_957764a0014b2b5b) {
    struct.var_98a8f6f6ec852097 = utility::getStructArray(struct.target);
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_b7b3993133f11424", var_957764a0014b2b5b);
  var_915eb7e3183454aa = utility::getStructArray("mqpo_ra_te_2", "script_noteworthy");

  foreach(struct in var_915eb7e3183454aa) {
    struct.var_98a8f6f6ec852097 = utility::getStructArray(struct.target);
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_776f972d98c7dd12", var_915eb7e3183454aa);
  var_18b7427e98a1212c = utility::getStruct("mqpo_ra_te_3", "script_noteworthy");
  var_18b7427e98a1212c.var_98a8f6f6ec852097 = utility::getStructArray(var_18b7427e98a1212c.target);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c8e7c490c0d96ca", var_18b7427e98a1212c);
}

function private function_18526a161657bbf3(params) {
  var_a29bb848b798336d = params.roundnumber * (params.roundnumber + 1) / 2;

  if(utility::percent_chance(var_a29bb848b798336d) && zm_quest::function_99235977fdf12feb(#"hash_709d77ab2b2005c5")) {
    function_5826c8ca68de9fc1();
    level callback::remove("on_round_start", &function_18526a161657bbf3);
  }
}

function function_5826c8ca68de9fc1() {
  level.var_6eb19557a84e3314.var_cbec9bf7ad43437e = 1;

  if(!isDefined(level.var_b547902c5dc4bf22.var_e29658758f888ffd)) {
    level.var_b547902c5dc4bf22.var_e29658758f888ffd = 0;
  }

  var_42e24bab45d415e = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e14c6ea2335d2754");
  scriptable = var_42e24bab45d415e[level.var_b547902c5dc4bf22.var_e29658758f888ffd].scriptable;
  scriptable setscriptablepartstate(#"vfx", #"enabled_irradiated");
  scriptable.var_4533813cb297530f = 1;

  iprintlnbold("<dev string:x24>");
}

function private function_b051119f80877a9a(params) {
  level thread function_b66985a3cb0d8e7d(params);
}

function private function_c2fc27d07b0e596b(params) {
  fishing_hole = params.fishing_hole;
  fishing_hole.scriptable setscriptablepartstate(#"vfx", #"disabled");
  level thread function_d1e274bc07374d23();
}

function private function_d1e274bc07374d23() {
  level endon(#"game_ended");
  level endon(#"mq_rp_step_01_b");
  var_42e24bab45d415e = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e14c6ea2335d2754");
  level.var_b547902c5dc4bf22.var_e29658758f888ffd++;

  if(level.var_b547902c5dc4bf22.var_e29658758f888ffd == var_42e24bab45d415e.size) {
    level.var_b547902c5dc4bf22.var_e29658758f888ffd = 0;
    var_42e24bab45d415e = arrayrandomize(var_42e24bab45d415e);
  }

  level thread function_5826c8ca68de9fc1();
}

function function_a71ad83876f41112() {}

function private function_b66985a3cb0d8e7d(params, var_d2dea1eb5c269d79 = 2) {
  spawn_origin = params.spawn_origin;
  var_30085f70fc117162 = {
    #angles: (0, 0, 0), #origin: spawn_origin
  };

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_c2429c08ecbd101b = zm_round_logic::function_c00961f92fc28240();
  } else {
    var_c2429c08ecbd101b = maxint(15, zm_round_logic::function_c00961f92fc28240() + 3);
  }

  ai_type = subclass_to_aitype_map::function_427ae77ce1056e01("zombie_shade", ["stam_zm_sat_locust_irradiated_shade"]);
  var_16fef05b030f508c = {
    #var_a83af9ca082b80b: 0, #var_30085f70fc117162: var_30085f70fc117162, #var_b364a320004f626c: var_c2429c08ecbd101b, #var_17701b6cda5a0d3a: ai_type
  };

  if(var_d2dea1eb5c269d79 > 0) {
    wait var_d2dea1eb5c269d79;
  }

  zombie = namespace_e495dd30b8e3f508::function_16c90682b43cace7(var_16fef05b030f508c);

  if(!isDefined(zombie)) {
    assertmsg("<dev string:x40>");
    return;
  }

  zombie utility::ent_flag_wait("zombie_asm_init_finished");
  zombie.var_f4fe407b99f5aa39 = 1;
  zombie.var_e85287a13ff33eba = 1;
  zombie.ignoreall = 1;
  zombie.var_7ee152b43c7188e1 = 1;
  zombie.var_33d9fb83f023e633 = 1;
  zombie.var_19238dbcc969affa = 0;
  zombie.teleporting = 1;
  zombie zombie_utils::function_dfae6a5bd222c586(&function_85c3e6f9037d111f);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_980b88deb2057ea8", zombie);
  zombie utility::function_32b24db3127bff40("brainrot_irradiated", "brainrot_irradiated_on");
  zombie.spawned_player = params.player;
  wait 2;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_35fd65a75bced5b5");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  zombie thread function_835d17e244f930c8();
}

function private function_835d17e244f930c8() {
  level endon(#"game_ended");
  self endon(#"death");
  level.var_b547902c5dc4bf22.var_9ce2644b06c95783 = self.origin;
  self.teleporting = 1;
  thread function_bc85dbf3d71d7294();
  level callback::add("on_round_start", &function_adf516e431678f71);
  zm_quest::function_823ee6000b6e1947(zm_round_logic::function_c00961f92fc28240());
}

function private function_adf516e431678f71(params) {
  spawn_loc = function_6cf1be0a495a514d(level.var_b547902c5dc4bf22.var_9ce2644b06c95783);
  teleport_point = utility::array_random(spawn_loc.var_98a8f6f6ec852097);
  var_b5a00474030439a5 = level function_bef570f816fa2a00(teleport_point.origin, teleport_point.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_fc70f175ab2f21b0", var_b5a00474030439a5);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_f86ab6d0731a4ef6");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  namespace_5b17cb78d88b124c::function_2c1c775b372991b0(1);
  level thread function_73b71b615cb78f00(params.roundnumber);
  level callback::remove("on_round_start", &function_adf516e431678f71);
  level callback::add("on_zombie_ai_spawned", &function_429c070b10994f3f);
}

function private function_6cf1be0a495a514d(starting_pos, var_cf498b896e3c555d = 0) {
  var_593d4ccf29b074cd = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b7b3993133f11424");
  var_40cd45ab9b68d03f = sortbydistance(var_593d4ccf29b074cd, starting_pos, var_cf498b896e3c555d);
  var_874277f5787a73f9 = utility::array_slice(var_40cd45ab9b68d03f, 0, 2);
  spawn_loc = utility::array_random(var_874277f5787a73f9);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_ddbb25d3bdb9646e")) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_ddbb25d3bdb9646e", spawn_loc);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_ddbb25d3bdb9646e", spawn_loc);
  }

  return spawn_loc;
}

function private function_bef570f816fa2a00(spawn_origin, spawn_angles = (0, 0, 0)) {
  var_30085f70fc117162 = {
    #angles: spawn_angles, #origin: spawn_origin
  };

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_c2429c08ecbd101b = zm_round_logic::function_c00961f92fc28240();
  } else {
    var_c2429c08ecbd101b = maxint(15, zm_round_logic::function_c00961f92fc28240() + 3);
  }

  ai_type = subclass_to_aitype_map::function_427ae77ce1056e01("zombie_shade", ["stam_zm_sat_locust_irradiated_shade"]);
  params = {
    #var_a83af9ca082b80b: 0, #var_30085f70fc117162: var_30085f70fc117162, #var_b364a320004f626c: var_c2429c08ecbd101b, #var_17701b6cda5a0d3a: ai_type
  };
  zombie = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

  if(!isDefined(zombie)) {
    assertmsg("<dev string:x5e>");
    return;
  }

  if(!isDefined(zombie.var_f96ffefd682a4183)) {
    zombie.var_f96ffefd682a4183 = ai::function_20e2b5e7fcba9f36(zombie.origin, 128, 0);
  }

  if(!zombie.var_f96ffefd682a4183) {
    zombie.var_f96ffefd682a4183 = utility::getStruct("ra_te_fs");
    assertmsg("<dev string:x82>" + zombie.origin);
  }

  zombie thread function_2057d7c9dad60ff2();
  zombie thread function_92b2c606d7193c1c();
  zombie function_3dcf471c072a2b06();
  zombie.var_f4fe407b99f5aa39 = 1;
  zombie.var_e85287a13ff33eba = 1;
  zombie.ignoreall = 1;
  zombie.var_7ee152b43c7188e1 = 1;
  zombie.var_33d9fb83f023e633 = 1;
  zombie.var_19238dbcc969affa = 0;
  zombie.var_fcad186e2c469201 = 0;
  zombie zombie_utils::function_dfae6a5bd222c586(&function_85c3e6f9037d111f);
  zombie callback::add("on_zombie_ai_killed", &function_86296914a7e8f151);
  zombie utility::function_32b24db3127bff40("brainrot_irradiated", "brainrot_irradiated_on");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_980b88deb2057ea8")) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_980b88deb2057ea8", zombie);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_980b88deb2057ea8", zombie);
  }

  function_5763c91e056b33d9();
  return zombie;
}

function private function_2057d7c9dad60ff2() {
  self notify(#"hash_489cd9e307ba3071");
  self endon(#"hash_489cd9e307ba3071");
  self endon(#"death");

  for(;;) {
    wait 1;

    if(self.origin[2] <= -500) {
      self.var_40c2621feaa50be5 = 1;
      self kill();
    }
  }
}

function private function_92b2c606d7193c1c() {
  self endon(#"death");
  max_dist = squared(2048);

  for(;;) {
    self waittill(#"bad_path", goal_pos);

    if(distancesquared(self.origin, goal_pos) < max_dist) {
      continue;
    }

    tacpoint = ai::function_20e2b5e7fcba9f36(goal_pos, 128, 0);
    ground_pos = getclosestpointonnavmesh(tacpoint.origin);

    while(zombie_traverse::is_traversing()) {
      waitframe();
    }

    self dontinterpolate();
    self forceteleport(ground_pos, self.angles, 10000);
  }
}

function private function_429c070b10994f3f(params) {
  if(self.subclass != "zombie_shade") {
    return;
  }

  zombie_utils::function_a8ce00e0448cb6f0("walk", "mq_power", 4);
}

function private function_85c3e6f9037d111f(params) {
  if(!isDefined(params.eattacker) || self.teleporting || !isDefined(self)) {
    return 0;
  }

  if(self.ignoreall) {
    function_3dcf471c072a2b06();

    if(level.var_b547902c5dc4bf22.var_caf65d0f55f1d819) {
      function_cc381071b07f7acd();
    }

    if(utility::percent_chance(5)) {
      function_c2d9399178ac1354(0);
    }
  }

  params.var_d3006097a8584457 = 1;

  if(true) {
    var_a87dfe6556fedaef = params.idamage * 1;
  }

  var_b1e4d9d7d20cf51e = (self.health - var_a87dfe6556fedaef) / self.maxhealth;
  var_c62a2e6b14834b5c = (2 - self.var_fcad186e2c469201) / 3;

  if(var_c62a2e6b14834b5c != 0 && var_b1e4d9d7d20cf51e <= var_c62a2e6b14834b5c) {
    thread function_144a73db258585aa();
    self.var_fcad186e2c469201++;
    var_a87dfe6556fedaef = maxint(self.health - int(self.maxhealth * var_c62a2e6b14834b5c), 0);
  }

  return var_a87dfe6556fedaef;
}

function private function_5763c91e056b33d9() {
  level.var_b547902c5dc4bf22.var_caf65d0f55f1d819 = [];

  if(!isDefined(level.var_b547902c5dc4bf22.var_438736aaa408cf2c)) {
    level.var_b547902c5dc4bf22.var_438736aaa408cf2c = [];
  }

  if(!isDefined(level.var_b547902c5dc4bf22.var_b787c20895fb4521)) {
    level.var_b547902c5dc4bf22.var_b787c20895fb4521 = [];
  }

  var_67ca96e4298d3c34 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_980b88deb2057ea8");
  num_to_spawn = max(6 - level.var_b547902c5dc4bf22.var_438736aaa408cf2c.size - level.var_b547902c5dc4bf22.var_b787c20895fb4521.size, 0);
  tacpoints = ai::function_76a020b1e49e4711(var_67ca96e4298d3c34.origin, 256, 16);
  assert(tacpoints.size >= num_to_spawn);

  for(i = 0; i < num_to_spawn; i++) {
    point = tacpoints[i].groundpos;
    zombie = function_21448d38fef98761(0, point, 0);

    if(!zombie) {
      continue;
    }

    if(!isDefined(zombie.var_f96ffefd682a4183)) {
      zombie.var_f96ffefd682a4183 = ai::function_20e2b5e7fcba9f36(zombie.origin, 128, 0);
    }

    if(!zombie.var_f96ffefd682a4183) {
      zombie.var_f96ffefd682a4183 = utility::getStruct("ra_te_fs");
      assertmsg("<dev string:x82>" + zombie.origin + "<dev string:xa8>" + point + "<dev string:xb2>" + var_67ca96e4298d3c34.origin);
    }

    zombie thread function_2057d7c9dad60ff2();
    zombie thread function_92b2c606d7193c1c();
    zombie zombie_utils::function_dfae6a5bd222c586(&function_efb44f9299a9c4f);
    level.var_b547902c5dc4bf22.var_caf65d0f55f1d819 = arraycombineunique(level.var_b547902c5dc4bf22.var_caf65d0f55f1d819, [zombie]);
  }
}

function private function_efb44f9299a9c4f(params) {
  if(!isDefined(params.eattacker) || !isDefined(self)) {
    return 0;
  }

  var_67ca96e4298d3c34 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_980b88deb2057ea8");
  var_67ca96e4298d3c34 function_3dcf471c072a2b06();
  function_cc381071b07f7acd();
  return -1;
}

function private function_cc381071b07f7acd() {
  level notify(#"hash_2853ea076736c12e");
  var_67ca96e4298d3c34 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_980b88deb2057ea8");
  var_67ca96e4298d3c34 function_3dcf471c072a2b06();
  var_67ca96e4298d3c34 thread function_c2f521653eb73ebb();

  foreach(zombie in level.var_b547902c5dc4bf22.var_caf65d0f55f1d819) {
    zombie zombie_utils::function_10c0c35c21e3ed9d(&function_efb44f9299a9c4f);
    zombie function_3dcf471c072a2b06();
  }

  level.var_b547902c5dc4bf22.var_caf65d0f55f1d819 = undefined;
}

function private function_c2f521653eb73ebb() {
  level endon(#"game_ended", #"mq_rp_step_01_b", #"hash_8775b4c428aca40b", #"hash_8dcc9a690df98965");
  self endon(#"death", #"Aggressive");
  wait level.var_b547902c5dc4bf22.var_5a646c31c16924ef;
  thread function_c2d9399178ac1354(0);
}

function private function_73b71b615cb78f00(round_number) {
  self notify(#"hash_c7ffd0a0497b00da");
  self endon(#"hash_c7ffd0a0497b00da");
  level endon(#"game_ended");
  level endon(#"mq_rp_step_01_b");
  level endon(#"hash_8775b4c428aca40b");
  level endon(#"hash_8dcc9a690df98965");

  level endon(#"hash_54e157cf6ab1f177");

  level.var_b547902c5dc4bf22.var_df8667912641c452 = 6 + (level.players.size - 1) * 3;

  if(!isDefined(round_number)) {
    round_number = zm_round_logic::function_c00961f92fc28240();
  }

  if(!isDefined(level.var_b547902c5dc4bf22.var_438736aaa408cf2c)) {
    level.var_b547902c5dc4bf22.var_438736aaa408cf2c = [];
  }

  if(!isDefined(level.var_b547902c5dc4bf22.var_b787c20895fb4521)) {
    level.var_b547902c5dc4bf22.var_b787c20895fb4521 = [];
  }

  var_3765e7bad1d6aca2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ddbb25d3bdb9646e");
  var_783c4a7b18561ebe = function_6a293b884c444a20(level.var_a16b5dd6fd77ddf3, var_3765e7bad1d6aca2.origin, var_3765e7bad1d6aca2.radius);
  var_5b9a86092022ff31 = [];

  foreach(spawn_loc in var_783c4a7b18561ebe) {
    if(!arraycontains(var_5b9a86092022ff31, spawn_loc.zone_name)) {
      zone_struct = zone_manager::function_14488b22d0abde53(spawn_loc.zone_name);
      var_5b9a86092022ff31 = arraycombineunique(var_5b9a86092022ff31, [zone_struct]);
    }
  }

  wait 5;

  while(true) {
    if(level.var_b547902c5dc4bf22.var_438736aaa408cf2c.size + level.var_b547902c5dc4bf22.var_b787c20895fb4521.size < level.var_b547902c5dc4bf22.var_df8667912641c452) {
      function_21448d38fef98761(0, undefined, undefined, var_5b9a86092022ff31);
    }

    wait zm_round_spawning::function_5f35aa2e209190da(round_number) * 2;
  }
}

function private function_21448d38fef98761(var_2d3506216f9c132f = 0, var_7e0003843c595112, var_487792fb181066ff = 0, var_5b9a86092022ff31) {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_c2429c08ecbd101b = zm_round_logic::function_c00961f92fc28240();
  } else {
    var_c2429c08ecbd101b = maxint(13, zm_round_logic::function_c00961f92fc28240() + 1);
  }

  params = {
    #var_a83af9ca082b80b: 0, #var_5374917d7c8686e3: 1, #var_b364a320004f626c: var_c2429c08ecbd101b, #var_17701b6cda5a0d3a: "sat_spawner_zombie_shade_zm"};

  if(var_7e0003843c595112) {
    params.var_30085f70fc117162 = {
      #angles: (0, 0, 0), #origin: var_7e0003843c595112
    };
  } else if(!var_2d3506216f9c132f) {
    params.var_5b9a86092022ff31 = var_5b9a86092022ff31;
  }

  zombie = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

  if(!zombie) {
    return;
  }

  zombie.var_f4fe407b99f5aa39 = 1;
  zombie.var_e85287a13ff33eba = 1;
  zombie.var_7ee152b43c7188e1 = 1;
  zombie.var_33d9fb83f023e633 = 1;
  zombie zombie_utils::function_dfae6a5bd222c586(&function_29718a9e29fe301a);
  zombie callback::add("on_zombie_ai_killed", &function_9288f0710934bb5a);

  if(var_2d3506216f9c132f) {
    zombie function_c2d9399178ac1354();
  } else {
    zombie function_431790344d3d9ad9();

    if(var_487792fb181066ff) {
      zombie function_8822955601c0ff8();
    } else {
      zombie function_3dcf471c072a2b06();
    }
  }

  return zombie;
}

function private function_29718a9e29fe301a(params) {
  if(self.ignoreall && level.var_b547902c5dc4bf22.var_b787c20895fb4521.size < level.var_b547902c5dc4bf22.var_df8667912641c452 * 0.3 && utility::percent_chance(20)) {
    function_c2d9399178ac1354();
    zombie_utils::function_10c0c35c21e3ed9d(&function_29718a9e29fe301a);
  }

  return params.idamage;
}

function private function_9288f0710934bb5a(params) {
  if(self.ignoreall) {
    level.var_b547902c5dc4bf22.var_438736aaa408cf2c = arrayremove(level.var_b547902c5dc4bf22.var_438736aaa408cf2c, self);
    return;
  }

  level.var_b547902c5dc4bf22.var_b787c20895fb4521 = arrayremove(level.var_b547902c5dc4bf22.var_b787c20895fb4521, self);
}

function private function_144a73db258585aa() {
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"mq_rp_step_01_b");
  level notify(#"hash_8775b4c428aca40b");
  status_effects::function_4306f85454d862ba();
  self.teleporting = 1;
  self.ignoreall = 1;

  while(zombie_traverse::is_traversing()) {
    waitframe();
  }

  self function_786bb6aa1b76c7ee("in_spawn_reveal", 1);
  utility::function_32b24db3127bff40("portal", "portal");
  utility::waittill_notify_or_timeout("shade_spawn_portal_end", 0.2);
  self hide();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    foreach(player in level.players) {
      zm_quest::function_38cacc34ddb8431c(player);
    }
  }

  utility::function_32b24db3127bff40("portal", "off");
  var_81ca6da059f4bb4e = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ddbb25d3bdb9646e");

  if(self.var_fcad186e2c469201 == 1) {
    var_f865e47f007ff770 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_776f972d98c7dd12");
    var_bb760a9ce53f7c96 = function_628bac9faa9d1e86(var_f865e47f007ff770, var_81ca6da059f4bb4e.origin)[0];
  } else {
    var_bb760a9ce53f7c96 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c8e7c490c0d96ca");
  }

  namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_ddbb25d3bdb9646e", var_bb760a9ce53f7c96);
  wait 0.5;
  teleport_point = utility::array_random(var_bb760a9ce53f7c96.var_98a8f6f6ec852097);
  function_8e7d865fff43c5e6();
  wait 4;
  self dontinterpolate();
  self forceteleport(teleport_point.origin, teleport_point.angles ?? self.angles, 10000);
  utility::function_32b24db3127bff40("portal", "portal");
  self show();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    foreach(player in level.players) {
      zm_quest::function_1a1a1e0bd84ac45e(player);
    }
  }

  self function_f2df0257c63f229("in_spawn_reveal");
  asm_bb::bb_clearanimScripted();
  wait 0.5;
  utility::function_32b24db3127bff40("portal", "off");
  function_3dcf471c072a2b06();
  self.teleporting = 0;
  wait 2;
  function_5763c91e056b33d9();
  level thread function_73b71b615cb78f00();
}

function private function_8e7d865fff43c5e6() {
  foreach(Ravager in level.var_b547902c5dc4bf22.var_438736aaa408cf2c) {
    Ravager function_c2d9399178ac1354();
  }
}

function private function_61f09ffb47c7931e() {
  self notify(#"hash_82ad9c8fd5fd9abd");
  self endon(#"hash_82ad9c8fd5fd9abd");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_d9d2c5ff77b5a717");
  level endon(#"mq_rp_step_01_b");
  self endon(#"hash_f2a6a3be305b887c");
  self endon(#"Aggressive");
  self endon(#"hash_ae9f3d4ad591182");
  var_b3d2aeee7c27e6c1 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ddbb25d3bdb9646e");
  goal_pos = ai::function_5790e62eb11d12d0(var_b3d2aeee7c27e6c1.origin, var_b3d2aeee7c27e6c1.radius, 200).groundpos;
  valid_point = zone_manager::function_215a1f8a5989e55f(zone_manager::function_90e5c3e2272b0130(goal_pos).script_zone_name);

  if(valid_point) {
    var_a01a53d8105fe4a7 = {
      #angles: (randomint(360), 0, 0), #origin: goal_pos
    };

    if(self.var_54b6b35eb6a860a2) {
      zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_54b6b35eb6a860a2);
    }

    self.var_54b6b35eb6a860a2 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_a01a53d8105fe4a7, 4);
  }

  start_time = gettime();

  while(true) {
    if(distancesquared(self.origin, goal_pos) <= squared(150) || gettime() > start_time + utility::function_4b74c15943231980(4)) {
      goal_pos = ai::function_5790e62eb11d12d0(var_b3d2aeee7c27e6c1.origin, var_b3d2aeee7c27e6c1.radius, 200).groundpos;
      valid_point = zone_manager::function_215a1f8a5989e55f(zone_manager::function_90e5c3e2272b0130(goal_pos).script_zone_name);

      if(valid_point) {
        var_a01a53d8105fe4a7 = {
          #angles: (randomint(360), 0, 0), #origin: goal_pos
        };

        if(self.var_54b6b35eb6a860a2) {
          zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_54b6b35eb6a860a2);
        }

        self.var_54b6b35eb6a860a2 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_a01a53d8105fe4a7, 4);
        start_time = gettime();
      }
    }

    wait 0.2;
  }
}

function private function_c2d9399178ac1354(var_4080c5d80677c53d = 1) {
  self notify(#"Aggressive");
  self.ignoreall = 0;

  if(self.var_54b6b35eb6a860a2) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_54b6b35eb6a860a2);
  }

  self.var_a13bed1ac47e1b2c = 0;

  if(arraycontains(level.var_b547902c5dc4bf22.var_438736aaa408cf2c, self)) {
    level.var_b547902c5dc4bf22.var_438736aaa408cf2c = arrayremove(level.var_b547902c5dc4bf22.var_438736aaa408cf2c, self);
  }

  if(var_4080c5d80677c53d) {
    level.var_b547902c5dc4bf22.var_b787c20895fb4521[level.var_b547902c5dc4bf22.var_b787c20895fb4521.size] = self;
  }
}

function private function_431790344d3d9ad9() {
  self.ignoreall = 1;
  self.var_772c1d46c61305f8 = 1;
  val::set("quest_zombie", "ignore_cleanup", 1);
  self.var_15598d8e493afe88 = 1;

  if(arraycontains(level.var_b547902c5dc4bf22.var_b787c20895fb4521, self)) {
    level.var_b547902c5dc4bf22.var_b787c20895fb4521 = arrayremove(level.var_b547902c5dc4bf22.var_b787c20895fb4521, self);
  }

  level.var_b547902c5dc4bf22.var_438736aaa408cf2c[level.var_b547902c5dc4bf22.var_438736aaa408cf2c.size] = self;
  thread function_b40caf51526fab79();
}

function private function_b40caf51526fab79() {
  self notify(#"hash_e28d27cbd6d52f10");
  self endon(#"hash_e28d27cbd6d52f10");
  level endon(#"game_ended", #"mq_rp_step_01_b");
  self endon(#"death", #"Aggressive");

  while(true) {
    nearby_players = getplayersinradius(self.origin, 150);

    if(nearby_players.size != 0 && utility::percent_chance(10)) {
      break;
    }

    wait 0.5;
  }

  thread function_c2d9399178ac1354();
}

function private function_8822955601c0ff8() {
  self notify(#"hash_d9d2c5ff77b5a717");

  if(self.var_54b6b35eb6a860a2) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_54b6b35eb6a860a2);
  }

  var_a01a53d8105fe4a7 = {
    #angles: (randomint(360), 0, 0), #origin: self.origin
  };
  self.var_54b6b35eb6a860a2 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_a01a53d8105fe4a7, 4);
  thread function_9dc8110cc109bc32();
}

function private function_9dc8110cc109bc32() {
  self notify(#"hash_dc1bd546d229d767");
  self endon(#"hash_dc1bd546d229d767");
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"mq_rp_step_01_b");
  level endon(#"hash_2853ea076736c12e");

  while(true) {
    if(getplayersinradius(self.origin, 400).size > 0) {
      level thread function_cc381071b07f7acd();
      break;
    }

    wait 0.1;
  }
}

function private function_3dcf471c072a2b06() {
  if(self.var_54b6b35eb6a860a2) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_54b6b35eb6a860a2);
  }

  thread function_61f09ffb47c7931e();
}

function private function_86296914a7e8f151(params) {
  position = self.origin;

  if(self.var_40c2621feaa50be5) {
    position = self.var_f96ffefd682a4183.origin;
  }

  if(!zone_manager::function_65305a611c6226d9(position)) {
    Failsafe = utility::getStruct("ra_te_fs");
    position = Failsafe.origin;
  }

  params = {
    #spawntype: #"hash_c604389cbd8cab64", #fromangles: self.angles, #fromorigin: position + (0, 0, 10), #asset: % "zmloot_sat_locust_quest_jasper_guided"};
  params.payload = function_67b78af3c33ac9a8(2);
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  item.script_string = "b";
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_3a817533cf6b9615", item);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_f86ab7d0731a50a9");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  if(level.var_b547902c5dc4bf22.var_3d420115e3109d >= level.var_b547902c5dc4bf22.var_8d14311d7b058c8 || zm_quest::function_b0a5181ebe7bb905()) {
    level notify(#"hash_8dcc9a690df98965");

    foreach(Ravager in level.var_b547902c5dc4bf22.var_438736aaa408cf2c) {
      Ravager function_c2d9399178ac1354();
    }

    return;
  }

  level thread function_4b503ab717b55005();
}

function private function_4b503ab717b55005() {
  level endon(#"game_ended");
  level endon(#"mq_rp_step_01_b");
  wait level.var_b547902c5dc4bf22.var_88661d5a8129d3d5;

  while(level.var_b547902c5dc4bf22.var_438736aaa408cf2c.size == 0) {
    waitframe();
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_3a817533cf6b9615")) {
    item = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3a817533cf6b9615");
    var_a01a53d8105fe4a7 = {
      #angles: item.angles, #origin: item.origin
    };
  }

  while(item) {
    var_327c777d029769a0 = sortbydistance(level.var_b547902c5dc4bf22.var_438736aaa408cf2c, item.origin)[0];

    if(var_327c777d029769a0.subclass != "zombie_shade") {
      waitframe();
      continue;
    }

    var_327c777d029769a0 notify(#"hash_ae9f3d4ad591182");

    if(var_327c777d029769a0.var_54b6b35eb6a860a2) {
      var_327c777d029769a0 zombie_attractor_manager::function_dcfb4c31f1d97cd2(var_327c777d029769a0.var_54b6b35eb6a860a2);
    }

    var_327c777d029769a0.var_54b6b35eb6a860a2 = var_327c777d029769a0 zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_a01a53d8105fe4a7, 4);

    while(isalive(var_327c777d029769a0)) {
      if(distancesquared(var_327c777d029769a0.origin, item.origin) <= squared(30)) {
        var_b7e6d29c1c57eb64 = var_327c777d029769a0 namespace_5b17cb78d88b124c::function_358b866c88d3f426(item, 3);

        if(var_b7e6d29c1c57eb64) {
          break;
        } else {
          iprintlnbold("<dev string:xc3>");
        }
      }

      waitframe();
    }

    if(var_327c777d029769a0.var_54b6b35eb6a860a2) {
      var_327c777d029769a0 zombie_attractor_manager::function_dcfb4c31f1d97cd2(var_327c777d029769a0.var_54b6b35eb6a860a2);
    }

    var_327c777d029769a0 utility::waittill_any("consume_loot_end", "death");

    if(isalive(var_327c777d029769a0)) {
      level thread function_ad676ef3ea47f55e(var_327c777d029769a0);
      break;
    } else {
      continue;
    }

    waitframe();
  }
}

function private function_ad676ef3ea47f55e(Ravager) {
  level endon(#"game_ended");
  level endon(#"mq_rp_step_01_b");

  if(!isDefined(level.var_b547902c5dc4bf22.var_3d420115e3109d)) {
    level.var_b547902c5dc4bf22.var_3d420115e3109d = 0;
  }

  level.var_b547902c5dc4bf22.var_3d420115e3109d++;
  level.var_b547902c5dc4bf22.var_9ce2644b06c95783 = Ravager.origin;
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_3a817533cf6b9615");
  Ravager utility::function_32b24db3127bff40("brainrot_irradiated", "brainrot_irradiated_on");
  Ravager.teleporting = 1;
  Ravager zombie_utils::function_dfae6a5bd222c586(&function_85c3e6f9037d111f);

  if(level.var_b547902c5dc4bf22.var_3d420115e3109d == 1) {
    var_ec428ca55ae51c0e = ["dx_zm_lomn_2eps_lvtw_ml2ursta1ln1", "dx_zm_lomn_2eps_detw_ml2ursta1ln2"];
    var_ec428ba55ae519db = ["dx_zm_lomn_2eps_detw_ml2ursta2ln1", "dx_zm_lomn_2eps_lvtw_ml2ursta2ln2"];
    level thread namespace_e495dd30b8e3f508::function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db, 0.5);
  }

  wait 2;
  Ravager function_bc85dbf3d71d7294();
  wait 0.5;
  var_593d4ccf29b074cd = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b7b3993133f11424");
  spawn_loc = utility::array_random(var_593d4ccf29b074cd);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_ddbb25d3bdb9646e")) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_ddbb25d3bdb9646e", spawn_loc);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_ddbb25d3bdb9646e", spawn_loc);
  }

  teleport_point = utility::array_random(spawn_loc.var_98a8f6f6ec852097);
  level function_bef570f816fa2a00(teleport_point.origin, teleport_point.angles);
  function_8e7d865fff43c5e6();
  level thread function_73b71b615cb78f00();
}

function private function_fe3ad516eb3563db() {
  level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b = [];
  level.var_f4f8c9a351eaab32.var_e722b24f3444e929 = [];

  foreach(Ravager in level.var_b547902c5dc4bf22.var_438736aaa408cf2c) {
    Ravager thread function_bc85dbf3d71d7294();
  }

  foreach(Ravager in level.var_b547902c5dc4bf22.var_b787c20895fb4521) {
    Ravager thread function_bc85dbf3d71d7294();
  }
}

function private function_bc85dbf3d71d7294() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_772c1d46c61305f8 = 1;
  self.var_15598d8e493afe88 = 1;
  callback::remove("on_zombie_ai_killed", &function_9288f0710934bb5a);
  self function_786bb6aa1b76c7ee("in_spawn_reveal", 1);
  utility::function_32b24db3127bff40("portal", "portal");
  utility::waittill_notify_or_timeout("shade_spawn_portal_end", 0.2);

  if(self.spawned_player) {
    self.spawned_player thread zm_vo::function_8c1a12974bd11f01(#"hash_4cec802b2236bf62", #"hash_5212ed7ec42f115a");
  }

  namespace_e495dd30b8e3f508::function_44f5bec4abb163f1(1);
}

function private function_401019ddb9f7f8b(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("step01_c_init");
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(1, #"hash_b3d131d0de8f581", skipped, var_e4988207ae5366a6);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_c1cbfbb594cc679b")) {
    var_b0ee54c91337ab4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c1cbfbb594cc679b");
    var_b0ee54c91337ab4 setscriptablepartstate(#"hash_d45e2974fd2f1037", #"damage_detect");
  }

  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_7b26a8bb39d7312", #"hash_b3d131d0de8f581", "vent blocker state is " + (var_b0ee54c91337ab4 ? var_b0ee54c91337ab4 getscriptablepartstate(#"hash_d45e2974fd2f1037") : " NOT DEFINED"));
  function_3771f3e19332a345();

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  spawn_struct = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_79f4f84a6bd436ca");
  asset = namespace_e495dd30b8e3f508::function_cfc5f86962c886fd(%"zmloot_sat_locust_quest_jasper");
  var_16fef05b030f508c = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: spawn_struct.angles, #spawnorigin: spawn_struct.origin, #asset: asset
  };
  var_16fef05b030f508c.payload = function_67b78af3c33ac9a8(2);
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(var_16fef05b030f508c);
  item.script_string = "c";
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_3a817433cf6b9462", item);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"lab_door") && !level callback::exists("rcxd_exploded", &function_8ebb33d5e7cdd41d)) {
    level callback::add("rcxd_exploded", &function_8ebb33d5e7cdd41d);
  }

  utility::flag_wait("mq_rp_step_01_c");
}

function private function_83c8a9698e3c86f8(skipped, var_e4988207ae5366a6) {
  profilestart();
  namespace_e495dd30b8e3f508::function_9043f9d6423c44f0(0, #"hash_b3d131d0de8f581", skipped, var_e4988207ae5366a6);

  if(skipped || var_e4988207ae5366a6) {
    if(!isDefined(level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7)) {
      level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 = 0;
    }

    level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7++;

    if(!isDefined(level.var_b547902c5dc4bf22.var_552b0a0c0c39c206)) {
      level.var_b547902c5dc4bf22.var_552b0a0c0c39c206 = 0;
    }

    zm_quest::function_b57dfe9625966b0b(#"hash_570d84750250b155", 0, #"Uranium", level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 + level.var_b547902c5dc4bf22.var_552b0a0c0c39c206);
    zm_quest::function_b57dfe9625966b0b(#"hash_570d84750250b155", 0, #"crab_lockpick", 1);
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_3a817433cf6b9462");
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_c1cbfbb594cc679b");
    zone_manager::function_b59ce32b3b1a7b17("zone_fishery_lab", 1);
    utility::flag_set("zone_fishery_lab_opened");

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"lab_door")) {
      var_ad10ab2ae0ee4392 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"lab_door");
      var_ad10ab2ae0ee4392.fx freescriptable();

      if(var_ad10ab2ae0ee4392.clip) {
        var_ad10ab2ae0ee4392.clip delete();
      }

      var_ad10ab2ae0ee4392 delete();
    }

    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_7337540d86c69ada");
    function_ace89b93a2d40a3c();
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_2d3e8588dd9589cf");
    function_99eeed03928060ea();
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_30fcdc017552a849");
    utility::flag_set("mq_rp_step_01_c");
    function_4cff45cfd956ece6(undefined, 1);
    level callback::remove(#"player_death", &function_c3ebe56f91ed886);
    level callback::remove(#"player_disconnect", &function_c3ebe56f91ed886);
    namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_f461616130a30415");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_f86ab9d0731a540f");
    utility::flag_set(#"hash_f86abad0731a55c2");
    utility::flag_set(#"hash_f86abbd0731a5775");
    utility::flag_set(#"hash_f86abcd0731a5928");
    utility::flag_set(#"hash_f86abdd0731a5adb");
    utility::flag_set(#"hash_f86dbad0731c8b99");
  }

  level.var_6eb19557a84e3314.var_57067fd45c59acc5 = 0;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  level callback::remove("rcxd_exploded", &function_8ebb33d5e7cdd41d);
  profilestop();
}

function private function_8650c8d6c4461d64() {
  var_b0ee54c91337ab4 = getentitylessscriptablearray(%"sat_zm_locust_vent_blocker")[0];

  if(var_b0ee54c91337ab4) {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c1cbfbb594cc679b", var_b0ee54c91337ab4);
  }

  var_ad10ab2ae0ee4392 = getEnt("fishery_lab_door_rubble", #targetname);
  var_4096371d86048851 = getEnt("fishery_lab_door", #targetname);

  if(var_ad10ab2ae0ee4392) {
    var_ad10ab2ae0ee4392.clip = var_4096371d86048851;
  } else {
    var_ad10ab2ae0ee4392 = var_4096371d86048851;
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"lab_door", var_ad10ab2ae0ee4392);
  var_a76fd4d2e29bf8a8 = utility::getStructArray("mqpo_la_ba");
  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_7b26a8bb39d7312", #"hash_b3d131d0de8f581", "Number of Barrel locs found = " + var_a76fd4d2e29bf8a8.size);
  var_ad10ab2ae0ee4392.fx = spawnscriptable(%"sat_zm_locust_lab_blocker", var_ad10ab2ae0ee4392.origin, var_ad10ab2ae0ee4392.angles);
  barrels = [];

  foreach(loc in var_a76fd4d2e29bf8a8) {
    barrel = spawnscriptable(%"sat_zm_prop_barrel", loc.origin, loc.angles);
    barrels[barrels.size] = barrel;
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_7337540d86c69ada", barrels);
  namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_7b26a8bb39d7312", #"hash_b3d131d0de8f581", "Number of Barrel scriptables spawned = " + barrels.size);
  var_e4c218f03647b817 = utility::getStruct("mqpo_ur_sp_la");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_79f4f84a6bd436ca", var_e4c218f03647b817);

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"lab_uranium_cell_door")) {
    var_67097415f6c90e1b = getEnt("lab_uranium_cell_door", #targetname);
    var_67097415f6c90e1b.clip = getEnt("lab_uranium_cell_door_clip", #targetname);

    if(var_67097415f6c90e1b) {
      namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"lab_uranium_cell_door", var_67097415f6c90e1b);

      if(var_67097415f6c90e1b.clip) {
        var_67097415f6c90e1b.clip linkTo(var_67097415f6c90e1b, "tag_origin");
      }
    }
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_8786c05a63d826c9");
  }

  var_e7841b653b58f4b9 = utility::getStruct("mqpo_ur_la_lo");
  var_aa2632973debc153 = spawnscriptable(%"misc_puzzles_lockpick_interact", var_e7841b653b58f4b9.origin, var_e7841b653b58f4b9.angles);
  namespace_e495dd30b8e3f508::function_f75fe8d36adc1891(var_aa2632973debc153, &function_5d18a34399228d78, &function_4422cf229e1d5434, &function_76d0da4f099e41c0, hint);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_6c7f753a7756664", var_aa2632973debc153);
  var_94ee07dfa370e720 = function_86ccdfcb5859a20f();

  if(!var_94ee07dfa370e720) {
    level.var_b547902c5dc4bf22.var_93ff284a005dd77a = 1;
  }

  utility::add_fx("lab_cell_open", "vfx_sat_levels_zm_locust_mq_cell_door_open_destr");
  utility::flag_set("step01_c_init");
  utility::flag_wait("scriptables_ready");
  var_aa2632973debc153 setscriptablepartstate(#"misc_puzzles_lockpick_interact", #"unusable");
}

function private function_86ccdfcb5859a20f() {
  var_a0b2c3727ab63f53 = getentitylessscriptablearray("scriptable_sat_zm_prop_kenton", "classname")[0];
  var_f7b6fa769da6da46 = utility::getStruct("mqpo_ya_en");

  if(!var_a0b2c3727ab63f53 || !var_f7b6fa769da6da46) {
    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_7b26a8bb39d7312", #"hash_b3d131d0de8f581", "Lab fallback triggered - Machine: " + (var_a0b2c3727ab63f53 ? "DEFINED" : "UNDEFINED") + " Necro Arm: " + (var_f7b6fa769da6da46 ? "DEFINED" : "UNDEFINED"));
    return false;
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    pickup_hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_cc24a7e415c2d1fa");
    var_2969ba3af6d54f14 = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_96f397939d24f478");
    var_f7afcc54cdee84c7 = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_a94659effa7c6b35");
  }

  interaction::function_2558ae94964fd952(var_a0b2c3727ab63f53, &function_a0d370b03091f4c9, undefined, undefined, var_f7afcc54cdee84c7);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_f48d6a93accac874", var_a0b2c3727ab63f53);
  var_a0b2c3727ab63f53.var_5411e9605c1d79a0 = 0;
  level.var_b547902c5dc4bf22.var_3ff4b2737e042ae = 0;
  var_e1f0f337e9c9d010 = getentitylessscriptablearray("scriptable_sat_zm_prop_kenneth", "classname");
  var_755c586c3e207bf6 = [];
  var_87692895afac9198 = [];
  var_bd69b7ed499b81e4 = getentitylessscriptablearray("scriptable_sat_zm_prop_kenneth_02", "classname")[0];
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_2d3e8588dd9589cf", var_bd69b7ed499b81e4);

  foreach(jar in var_e1f0f337e9c9d010) {
    if(issubstr(jar.script_noteworthy, "kenton")) {
      var_755c586c3e207bf6[var_755c586c3e207bf6.size] = jar;
      continue;
    }

    var_87692895afac9198[var_87692895afac9198.size] = jar;
    interaction::function_2558ae94964fd952(jar, &function_513f657b3a0db609, undefined, undefined, pickup_hint);
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_cf19467c1279d6df", var_755c586c3e207bf6);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_2ae4cc0540a8e80b", var_87692895afac9198);
  var_54225e2ede4c9bb7 = utility::getStructArray("mqpo_gi_si");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c075a5c8360fa936", var_54225e2ede4c9bb7);
  var_f7b6fa769da6da46 = utility::spawn_model(%"c_sat_zmb_karkinos_claw_quest", var_f7b6fa769da6da46.origin, var_f7b6fa769da6da46.angles, undefined, 0.8);
  var_f7b6fa769da6da46 setCanDamage(0);
  interaction::function_2558ae94964fd952(var_f7b6fa769da6da46 getlinkedscriptableinstance(), &function_5d102b0de182e79a, undefined, undefined, var_2969ba3af6d54f14);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_30fcdc017552a849", var_f7b6fa769da6da46);
  var_b36c5ee9ee858241 = utility::getStruct("mqpo_zi_sp");
  var_b36c5ee9ee858241.var_ff3f156fcd8fe422 = utility::getStruct(var_b36c5ee9ee858241.target);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_ec5ede4c7c6a23f9", var_b36c5ee9ee858241);
  return true;
}

function private function_5fcbbe9b263e63cf() {
  if(!zm_save::function_1dda3554974a999e()) {
    return;
  }

  utility::flag_wait("zm_save_level_restore_keys_complete");
  var_a89fbd5ee0078d9e = zm_quest::function_73720cdf21c3cfd7(#"hash_7b26a8bb39d7312", #"hash_769a8e0108509ddd");

  if(!isDefined(var_a89fbd5ee0078d9e)) {
    var_a89fbd5ee0078d9e = 0;
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_7b26a8bb39d7312", #"hash_769a8e0108509ddd", var_a89fbd5ee0078d9e);

  if(utility::flag("mq_rp_step_01_c")) {
    return;
  }

  if(var_a89fbd5ee0078d9e) {
    zone_manager::function_b59ce32b3b1a7b17("zone_fishery_lab", 1);
    utility::flag_set("zone_fishery_lab_opened");
    var_ad10ab2ae0ee4392 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"lab_door");

    if(var_ad10ab2ae0ee4392.clip) {
      var_ad10ab2ae0ee4392.clip delete();
    }

    var_ad10ab2ae0ee4392 delete();
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_c1cbfbb594cc679b");
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_7337540d86c69ada");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set(#"hash_f86ab9d0731a540f");
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }
  }
}

function private function_3771f3e19332a345() {
  if(level.var_b547902c5dc4bf22.var_93ff284a005dd77a) {
    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_7b26a8bb39d7312", #"hash_b3d131d0de8f581", "Lab fallback triggered - lockpick already held");
    var_aa2632973debc153 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_6c7f753a7756664");
    var_aa2632973debc153 setscriptablepartstate(#"misc_puzzles_lockpick_interact", #"usable_no_hint");
    return;
  }

  var_4d9b7f27068bc944 = [1, 2, 3, 4, 5];
  var_4d9b7f27068bc944 = arrayrandomize(var_4d9b7f27068bc944);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c74278768e6ac8e3", var_4d9b7f27068bc944);
  var_3ff4b2737e042ae = [];
  var_755c586c3e207bf6 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cf19467c1279d6df");
  var_87692895afac9198 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2ae4cc0540a8e80b");
  var_bd69b7ed499b81e4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2d3e8588dd9589cf");
  var_54225e2ede4c9bb7 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c075a5c8360fa936");

  foreach(jar in var_755c586c3e207bf6) {
    jar setscriptablepartstate(#"sat_zm_prop_kenneth", #"disabled");
    jar setscriptablepartstate(#"usable", #"disabled");
  }

  var_bd69b7ed499b81e4 setscriptablepartstate(#"usable", #"disabled");
  var_87692895afac9198 = arrayrandomize(var_87692895afac9198);

  for(i = 0; i < var_4d9b7f27068bc944.size; i++) {
    jar = var_87692895afac9198[i];
    var_bec0d18ac8cca0ac = var_4d9b7f27068bc944[i];
    jar setscriptablepartstate(#"sat_zm_prop_kenneth", hashcat(#"hash_cb1ce1d343afe605", var_bec0d18ac8cca0ac));
    var_d30ba273f76d392e = 0;

    if(i < var_755c586c3e207bf6.size) {
      var_3ff4b2737e042ae[var_3ff4b2737e042ae.size] = jar;
      var_d30ba273f76d392e = 1;
    }

    jar.var_1620fc17817f1c6c = {
      #var_d30ba273f76d392e: var_d30ba273f76d392e, #var_bec0d18ac8cca0ac: var_bec0d18ac8cca0ac
    };

    if(zm_quest::function_b0a5181ebe7bb905()) {
      if(!jar.var_1620fc17817f1c6c.var_d30ba273f76d392e) {
        jar setscriptablepartstate(#"usable", #"disabled");
      }
    }
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_58290f97ca66b849", var_3ff4b2737e042ae);

  foreach(var_51975fe7144b5f7b in var_54225e2ede4c9bb7) {
    for(i = 0; i < var_755c586c3e207bf6.size; i++) {
      if(int(var_51975fe7144b5f7b.script_noteworthy) == var_4d9b7f27068bc944[i]) {
        var_51975fe7144b5f7b.sign = utility::spawn_model(%"sign_lab_biological_hazard", var_51975fe7144b5f7b.origin, var_51975fe7144b5f7b.angles, undefined, 0.7);
      }
    }
  }

  level.var_b547902c5dc4bf22.var_52cf00fe62f2a886 = [];
}

function private function_8ebb33d5e7cdd41d(params) {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"lab_door")) {
    return;
  }

  trigger = getnoentvolumearray("lab_damage", #targetname)[0];
  valid = ispointinvolume(params.rcxd.veh_origin, trigger, 1) || ispointinvolume(params.rcxd.origin, trigger, 1);

  if(!valid) {
    zone = zone_manager::function_90e5c3e2272b0130(params.rcxd.origin);
    var_77898ab40e53d0ae = zone_manager::function_90e5c3e2272b0130(params.rcxd.owner.origin);

    if(zone.zone_name != "zone_fishery_lab" || var_77898ab40e53d0ae.zone_name == "zone_fishery") {
      return;
    }
  }

  var_ad10ab2ae0ee4392 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"lab_door");

  if(valid || distance2dsquared(params.rcxd.veh_origin, var_ad10ab2ae0ee4392.origin) < squared(260) || distance2dsquared(params.rcxd.origin, var_ad10ab2ae0ee4392.origin) < squared(260)) {
    function_a89fbd5ee0078d9e();
    level.var_6eb19557a84e3314.var_57067fd45c59acc5 = 0;
    level callback::remove("rcxd_exploded", &function_8ebb33d5e7cdd41d);
  }
}

function private function_a89fbd5ee0078d9e() {
  self notify(#"hash_c3f9aba79e9cf147");
  self endon(#"hash_c3f9aba79e9cf147");
  zm_quest::function_4eefe6de31f5ddab(#"hash_7b26a8bb39d7312", #"hash_769a8e0108509ddd", 1);
  zone_manager::function_b59ce32b3b1a7b17("zone_fishery_lab", 1);
  var_cf867c5fbc92565f = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7337540d86c69ada");

  foreach(barrel in var_cf867c5fbc92565f) {
    barrel utility::delaycall(level.framedurationseconds, &setscriptablepartstate, #"base", #"death");
  }

  var_e8435b94f401b148 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"lab_door");
  var_e8435b94f401b148.fx setscriptablepartstate(#"hash_d6afb4f8827348fd", #"explode");
  var_e8435b94f401b148.fx utility::delaycall(5, &freescriptable);

  if(var_e8435b94f401b148.clip) {
    var_e8435b94f401b148.clip delete();
  }

  var_e8435b94f401b148 delete();
  trigger = getnoentvolumearray("lab_damage", #targetname)[0];

  if(trigger) {
    trigger delete();
  }

  utility::flag_set("zone_fishery_lab_opened");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_f86ab9d0731a540f");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_a0d370b03091f4c9(player) {
  if(self.var_5411e9605c1d79a0 < 2 && level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size > 0 && !self.activated && !self.var_92312339e02c8408) {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
    self setscriptablepartstate(#"sat_zm_prop_kenton", #"unusable");
    var_755c586c3e207bf6 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cf19467c1279d6df");

    for(i = 0; i < var_755c586c3e207bf6.size; i++) {
      jar = var_755c586c3e207bf6[i];

      if(jar.placed) {
        continue;
      }

      jar.placed = 1;
      jar setscriptablepartstate(#"sat_zm_prop_kenneth", hashcat(#"hash_cb1ce1d343afe605", level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[0].var_bec0d18ac8cca0ac));
      jar setscriptablepartstate(#"fx", #"placed");
      jar.var_1620fc17817f1c6c = level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[0];

      if(jar.var_1620fc17817f1c6c.var_d30ba273f76d392e) {
        level.var_b547902c5dc4bf22.var_3ff4b2737e042ae++;
      }

      self.var_5411e9605c1d79a0++;

      if(self.var_5411e9605c1d79a0 == 2 && !self.var_1417986a8419f192) {
        if(player zm_vo::function_c8eac744bb525580()) {
          player thread zm_vo::function_8c1a12974bd11f01(#"hash_70a1c6e6d2e433c0");
        }

        self.var_1417986a8419f192 = 1;
      }

      level.var_b547902c5dc4bf22.var_52cf00fe62f2a886 = arrayremove(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886, level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[0]);
      break;
    }

    var_85ff618f419e3493 = 1;

    foreach(jar in var_755c586c3e207bf6) {
      if(!jar.placed) {
        var_85ff618f419e3493 = 0;
        break;
      }
    }

    if(var_85ff618f419e3493) {
      thread function_1ac7bfe22cdffedd();
    } else {
      utility::delaycall(1, &setscriptablepartstate, #"sat_zm_prop_kenton", #"usable");
    }

    if(zm_quest::function_b0a5181ebe7bb905() && utility::flag("mq_rm_core") && utility::flag("mq_rp_step_01_b")) {
      self setscriptablepartstate(#"objective", #"none");

      if(!var_85ff618f419e3493) {
        var_94ee07dfa370e720 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_58290f97ca66b849");

        foreach(jar in var_94ee07dfa370e720) {
          if(jar getscriptablepartstate(#"sat_zm_prop_kenneth") != "disabled") {
            jar setscriptablepartstate(#"objective", #"enabled");
          }
        }
      }
    }

    return;
  }

  if(self.var_92312339e02c8408) {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
    self setscriptablepartstate(#"sat_zm_prop_kenton", #"unusable");

    if(!self.var_73a63ba937fd338b && player zm_vo::function_c8eac744bb525580()) {
      player thread zm_vo::function_8c1a12974bd11f01(#"hash_8f5c700f06be8441");
      self.var_73a63ba937fd338b = 1;
    }

    var_bd69b7ed499b81e4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2d3e8588dd9589cf");
    var_bd69b7ed499b81e4 setscriptablepartstate(#"sat_zm_prop_kenneth_02", #"disabled");
    var_bd69b7ed499b81e4 setscriptablepartstate(#"fx", #"picked_up");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      var_bd69b7ed499b81e4 setscriptablepartstate(#"objective", #"none");
    }

    level.var_b547902c5dc4bf22.var_afad28a32492da42 = 1;

    if(level.var_b547902c5dc4bf22.var_3ff4b2737e042ae == 2) {
      level.var_b547902c5dc4bf22.var_1ed4540bb3e16a0d = 1;

      if(zm_quest::function_b0a5181ebe7bb905()) {
        utility::flag_set(#"hash_f86abbd0731a5775");
        level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
      }
    }

    self.var_92312339e02c8408 = 0;
    var_f7b6fa769da6da46 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_30fcdc017552a849");
    var_f7b6fa769da6da46 setscriptablepartstate(#"usable", #"on");
    return;
  }

  if(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size < 1 && self.var_5411e9605c1d79a0 > 0) {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
    self setscriptablepartstate(#"sat_zm_prop_kenton", #"unusable");
    utility::delaycall(1, &setscriptablepartstate, #"sat_zm_prop_kenton", #"usable");
    var_755c586c3e207bf6 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cf19467c1279d6df");

    for(i = var_755c586c3e207bf6.size - 1; i > -1; i--) {
      jar = var_755c586c3e207bf6[i];

      if(!jar.placed) {
        continue;
      }

      jar.placed = 0;
      jar setscriptablepartstate(#"sat_zm_prop_kenneth", #"disabled");
      jar setscriptablepartstate(#"fx", #"picked_up");
      jar.hidden = 1;

      if(jar.var_51975fe7144b5f7b) {
        jar.var_51975fe7144b5f7b delete();
      }

      level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size] = jar.var_1620fc17817f1c6c;

      if(jar.var_1620fc17817f1c6c.var_d30ba273f76d392e) {
        level.var_b547902c5dc4bf22.var_3ff4b2737e042ae--;
      }

      self.var_5411e9605c1d79a0--;
      jar.var_1620fc17817f1c6c = undefined;
      break;
    }

    if(zm_quest::function_b0a5181ebe7bb905() && utility::flag("mq_rm_core") && utility::flag("mq_rp_step_01_b")) {
      self setscriptablepartstate(#"objective", #"enabled");
      var_94ee07dfa370e720 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_58290f97ca66b849");

      foreach(jar in var_94ee07dfa370e720) {
        jar setscriptablepartstate(#"objective", #"none");
      }
    }
  }
}

function private function_1ac7bfe22cdffedd() {
  level endon(#"game_ended");
  level endon(#"mq_rp_step_01_c");
  self setscriptablepartstate(#"sat_zm_prop_kenton", #"unusable");
  self setscriptablepartstate(#"fx", #"on");
  self.activated = 1;
  var_bd69b7ed499b81e4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2d3e8588dd9589cf");
  var_bd69b7ed499b81e4 setscriptablepartstate(#"fx", hashcat(#"hash_fba1d6516c093847", level.var_b547902c5dc4bf22.var_3ff4b2737e042ae + 1));
  wait 5;
  self.activated = 0;
  self.var_92312339e02c8408 = 1;
  self setscriptablepartstate(#"sat_zm_prop_kenton", #"usable");
  var_bd69b7ed499b81e4 setscriptablepartstate(#"fx", #"off");
  var_bd69b7ed499b81e4 setscriptablepartstate(#"sat_zm_prop_kenneth_02", hashcat(#"hash_9974aadae3d43296", level.var_b547902c5dc4bf22.var_3ff4b2737e042ae + 1));

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_f86abad0731a55c2");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_63829fb8a68f5d85(interact, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_513f657b3a0db609(player) {
  if(level.var_b547902c5dc4bf22.var_afad28a32492da42) {
    return;
  }

  machine = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f48d6a93accac874");

  if(machine.activated || machine.var_92312339e02c8408) {
    return;
  }

  if(self.hidden) {
    if(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size == 0) {
      return;
    }

    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
    self setscriptablepartstate(#"sat_zm_prop_kenneth", hashcat(#"hash_cb1ce1d343afe605", level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[0].var_bec0d18ac8cca0ac));
    self setscriptablepartstate(#"fx", #"placed");
    self setscriptablepartstate(#"usable", #"disabled");
    utility::delaycall(1, &setscriptablepartstate, #"usable", #"enabled");
    self.hidden = 0;
    self.var_1620fc17817f1c6c = level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[0];

    if(self.var_1620fc17817f1c6c.var_d30ba273f76d392e && zm_quest::function_b0a5181ebe7bb905() && utility::flag("mq_rm_core") && utility::flag("mq_rp_step_01_b")) {
      machine setscriptablepartstate(#"objective", #"none");
      var_94ee07dfa370e720 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_58290f97ca66b849");

      foreach(jar in var_94ee07dfa370e720) {
        if(jar getscriptablepartstate(#"sat_zm_prop_kenneth") != "disabled") {
          jar setscriptablepartstate(#"objective", #"enabled");
        }
      }
    }

    level.var_b547902c5dc4bf22.var_52cf00fe62f2a886 = arrayremove(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886, level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[0]);
    return;
  }

  if(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size == 1) {
    return;
  }

  if(zm_quest::function_b0a5181ebe7bb905() && utility::flag("mq_rm_core") && utility::flag("mq_rp_step_01_b")) {
    machine setscriptablepartstate(#"objective", #"enabled");
    var_94ee07dfa370e720 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_58290f97ca66b849");

    foreach(jar in var_94ee07dfa370e720) {
      jar setscriptablepartstate(#"objective", #"none");
    }
  }

  if(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size == 0 && !level.var_b547902c5dc4bf22.var_197e94c7b715f219) {
    level.var_b547902c5dc4bf22.var_197e94c7b715f219 = 1;
    level thread battlechatter_mp::trysaylocalsound(player, #"hash_5212ed7ec42f115a");
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  self setscriptablepartstate(#"sat_zm_prop_kenneth", #"disabled");
  self setscriptablepartstate(#"fx", #"picked_up");
  self setscriptablepartstate(#"usable", #"disabled");
  utility::delaycall(1, &setscriptablepartstate, #"usable", #"enabled");
  self.hidden = 1;

  if(self.var_51975fe7144b5f7b) {
    self.var_51975fe7144b5f7b delete();
  }

  if(!isDefined(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886)) {
    level.var_b547902c5dc4bf22.var_52cf00fe62f2a886 = [];
  }

  level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size] = self.var_1620fc17817f1c6c;

  self notify(#"picked_up");
}

function private function_917294790d0cc0c5(interact, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_5d102b0de182e79a(player) {
  if(!level.var_b547902c5dc4bf22.var_afad28a32492da42) {
    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  self setscriptablepartstate(#"fx", hashcat(#"hash_5cedf1055483f5d1", level.var_b547902c5dc4bf22.var_3ff4b2737e042ae + 1));

  if(!level.var_b547902c5dc4bf22.var_1ed4540bb3e16a0d) {
    machine = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f48d6a93accac874");
    machine utility::delaycall(1, &setscriptablepartstate, #"sat_zm_prop_kenton", #"usable");
    utility::delaycall(1, &setscriptablepartstate, #"fx", #"off");
    var_bd69b7ed499b81e4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2d3e8588dd9589cf");
    var_bd69b7ed499b81e4 setscriptablepartstate(#"sat_zm_prop_kenneth_02", #"empty");
    var_bd69b7ed499b81e4 setscriptablepartstate(#"fx", #"placed");
    level.var_b547902c5dc4bf22.var_afad28a32492da42 = 0;

    if(!level.var_b547902c5dc4bf22.var_712e47eb7a324e22) {
      var_ec428ca55ae51c0e = ["dx_zm_lomn_25lu_lvtw_ml2bwrmxa1ln1", "dx_zm_lomn_25lu_detw_ml2bwrmxa1ln2"];
      var_ec428ba55ae519db = ["dx_zm_lomn_25lu_detw_ml2bwrmxa2ln1", "dx_zm_lomn_25lu_lvtw_ml2bwrmxa2ln2"];
      level thread namespace_e495dd30b8e3f508::function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db, 1);
      level.var_b547902c5dc4bf22.var_712e47eb7a324e22 = 1;
    }

    return;
  }

  if(!level.var_b547902c5dc4bf22.var_e7a65e9f4bbd4cef) {
    var_ec428ca55ae51c0e = ["dx_zm_lomn_25lu_lvtw_ml2brtmxa1ln1", "dx_zm_lomn_25lu_detw_ml2brtmxa1ln2"];
    var_ec428ba55ae519db = ["dx_zm_lomn_25lu_detw_ml2brtmxa2ln1", "dx_zm_lomn_25lu_lvtw_ml2brtmxa2ln2"];
    level thread namespace_e495dd30b8e3f508::function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db, 1);
    level.var_b547902c5dc4bf22.var_e7a65e9f4bbd4cef = 1;
  }

  function_99eeed03928060ea();
  self setscriptablepartstate(#"usable", #"off");
  utility::delaycall(1, &setscriptablepartstate, #"fx", #"hash_ce901af5438c2740");
  arm = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_30fcdc017552a849");
  wait 3;
  arm thread function_7aebff98d12c0982();
}

function private function_99eeed03928060ea() {
  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_2ae4cc0540a8e80b")) {
    var_87692895afac9198 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2ae4cc0540a8e80b");

    foreach(jar in var_87692895afac9198) {
      jar setscriptablepartstate(#"usable", #"disabled");
    }
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f48d6a93accac874")) {
    machine = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f48d6a93accac874");
    machine setscriptablepartstate(#"sat_zm_prop_kenton", #"unusable");
  }
}

function private function_7a5de9ec5f89aa17(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_ziggy") {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
    zm_quest::function_b57dfe9625966b0b(#"hash_570d84750250b155", 0, #"crab_lockpick", 1);
    zm_quest::function_55fa563df88a2834(#"hash_570d84750250b155", #"crab_lockpick", 1, params.player);
    level.var_b547902c5dc4bf22.var_93ff284a005dd77a = 1;
    level thread battlechatter_mp::trysaylocalsound(params.player, #"hash_5212ed7ec42f115a");
    var_aa2632973debc153 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_6c7f753a7756664");
    var_aa2632973debc153 setscriptablepartstate(#"misc_puzzles_lockpick_interact", #"usable_no_hint");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set(#"hash_f86abdd0731a5adb");
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }
  }
}

function private function_bb9ef181d76ded1a(interact, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_834fa1658fb3085a(params) {
  var_cbe521917f3851f5 = utility::isbulletdamage(params.meansofdeath);
  var_2c39a3f2abaea51b = class::ismeleeweapon(params.objweapon) && utility::ismeleedamage(params.meansofdeath);

  if(var_cbe521917f3851f5 || var_2c39a3f2abaea51b) {
    if(params.attacker ammo_mod::function_ba9b2ecd18bdbdd8(params.objweapon, "deadwire")) {
      return self.health;
    }
  } else if(params.meansofdeath == "MOD_IMPACT" && issubstr(params.inflictor.equipmentref, "shockstick")) {
    params.inflictor utility::delaycall(level.framedurationseconds, &setscriptablepartstate, #"electric", #"active", 0);
    params.inflictor utility::delaycall(level.framedurationseconds, &setscriptablepartstate, #"detonate", #"detonate", 0);
    params.inflictor thread shock_stick::function_1d426c8b1b9484bb();
    return self.health;
  } else if(params.meansofdeath == "MOD_ELEMENTAL_ELEC") {
    return self.health;
  }

  return 0;
}

function private function_7aebff98d12c0982(params) {
  utility::delaycall(0.5, &setscriptablepartstate, #"fx", #"explode");
  wait 0.5 + level.framedurationseconds;
  self delete();
  var_542dfaeca72fdfb4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ec5ede4c7c6a23f9");
  params = {
    #spawntype: #"hash_f532e553493a3bff", #toangles: var_542dfaeca72fdfb4.var_ff3f156fcd8fe422.angles, #fromorigin: var_542dfaeca72fdfb4.origin, #toorigin: var_542dfaeca72fdfb4.var_ff3f156fcd8fe422.origin, #asset: % "zmloot_sat_locust_quest_ziggy"};
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_5b9a60da20c84a1f", item);
  level callback::add("quest_item_used", &function_7a5de9ec5f89aa17);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_f86abcd0731a5928");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_5d18a34399228d78(player) {
  if(!level.var_b547902c5dc4bf22.var_93ff284a005dd77a) {
    return false;
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"lab_uranium_cell_door")) {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_f461616130a30415", player);
    player lockpick::function_d2ac3bf81c58ca5(3, 2, 1, self, &function_4cff45cfd956ece6, &function_84a3622867cb39b);
    player lockpick::function_b554aa7f699db841("Locust");

    if(!level callback::exists(#"player_death", &function_c3ebe56f91ed886)) {
      level callback::add(#"player_death", &function_c3ebe56f91ed886);
      level callback::add(#"player_disconnect", &function_c3ebe56f91ed886);
    }
  } else {
    var_f1fda4194b5323db = zm_quest::function_878e500f7d327f32(#"hash_7b26a8bb39d7312", #"hash_b3d131d0de8f581");
    zm_quest::function_e65609834444650c(var_f1fda4194b5323db);
  }

  self setscriptablepartstate(#"misc_puzzles_lockpick_interact", #"unusable");
  return true;
}

function private function_c3ebe56f91ed886(params) {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f461616130a30415")) {
    return;
  }

  if(self == namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f461616130a30415")) {
    var_aa2632973debc153 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_6c7f753a7756664");
    function_84a3622867cb39b(var_aa2632973debc153);
  }
}

function private function_84a3622867cb39b(lock = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_6c7f753a7756664")) {
  lock namespace_e495dd30b8e3f508::function_d45a8a402f34aabd(self);
  lockpick::function_f4fd27ae554a83d7();
}

function private function_4422cf229e1d5434(player) {
  namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_f461616130a30415");

  if(!self.completed && !self.var_d46b85cfdf61574e) {
    utility::delaycall(1, &setscriptablepartstate, #"misc_puzzles_lockpick_interact", #"usable_no_hint");
  }
}

function private function_76d0da4f099e41c0() {
  var_aa2632973debc153 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_6c7f753a7756664");
  var_aa2632973debc153 namespace_e495dd30b8e3f508::function_1a3e351820ab994c();
  var_aa2632973debc153 setscriptablepartstate(#"misc_puzzles_lockpick_interact", #"usable_no_hint");
}

function private function_4cff45cfd956ece6(lockpick, skipped = 0) {
  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"lab_uranium_cell_door")) {
    var_67097415f6c90e1b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"lab_uranium_cell_door");

    if(var_67097415f6c90e1b.clip) {
      var_67097415f6c90e1b.clip connectpaths();
    }

    var_67097415f6c90e1b connectpaths();
    playFX(utility::getfx("lab_cell_open"), var_67097415f6c90e1b.origin);
    var_67097415f6c90e1b playSound("evt_mq_lab_lockpick_door_open");
    var_67097415f6c90e1b rotateby((0, 90, 0), 2);

    if(!isDefined(lockpick)) {
      lockpick = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_6c7f753a7756664");
    }

    lockpick setscriptablepartstate(#"misc_puzzles_lockpick_interact", #"unusable");
    lockpick.completed = 1;
  }

  if(!skipped) {
    lockpick namespace_e495dd30b8e3f508::function_d45a8a402f34aabd(self);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_f86dbad0731c8b99");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_ace89b93a2d40a3c(var_f89a7397c1a35821 = 0) {
  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_2ae4cc0540a8e80b")) {
    var_87692895afac9198 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2ae4cc0540a8e80b");

    foreach(jar in var_87692895afac9198) {
      if(jar.var_1620fc17817f1c6c.var_d30ba273f76d392e) {
        jar setscriptablepartstate(#"sat_zm_prop_kenneth", #"disabled");

        if(jar.var_51975fe7144b5f7b) {
          jar.var_51975fe7144b5f7b delete();
        }

        level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size] = jar.var_1620fc17817f1c6c;

        jar notify(#"picked_up");
      }
    }
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_cf19467c1279d6df")) {
    machine = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f48d6a93accac874");
    var_755c586c3e207bf6 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cf19467c1279d6df");

    for(i = 0; i < var_755c586c3e207bf6.size; i++) {
      jar = var_755c586c3e207bf6[i];

      if(jar.placed) {
        continue;
      }

      jar.placed = 1;
      jar setscriptablepartstate(#"sat_zm_prop_kenneth", hashcat(#"hash_cb1ce1d343afe605", level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[0].var_bec0d18ac8cca0ac));
      jar.var_1620fc17817f1c6c = level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[0];

      if(jar.var_1620fc17817f1c6c.var_d30ba273f76d392e) {
        level.var_b547902c5dc4bf22.var_3ff4b2737e042ae++;
      }

      level.var_b547902c5dc4bf22.var_52cf00fe62f2a886 = arrayremove(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886, level.var_b547902c5dc4bf22.var_52cf00fe62f2a886[0]);
    }

    if(var_f89a7397c1a35821) {
      machine thread function_1ac7bfe22cdffedd();
    }
  }
}

function private function_f269ac36dab433cd() {
  var_33d4c326fb75442b = getnoentvolumearray("rc_dm_tr", #targetname);
  var_33d4c326fb75442b = utility::array_sort_by_script_index(var_33d4c326fb75442b);

  foreach(trigger in var_33d4c326fb75442b) {
    trigger.var_eac0772807cd23c1 = utility::getStruct(trigger.target);
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_a38fa644fafd9a0", var_33d4c326fb75442b);
}

function function_cf98a4a07345ec2e() {
  utility::flag_set(#"hash_5a0401a77099d2c9");
  var_33d4c326fb75442b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_a38fa644fafd9a0");

  foreach(trigger in var_33d4c326fb75442b) {
    trigger::makeenterexittrigger(trigger, &function_de84e645a84d5565);
  }
}

function function_de84e645a84d5565(ent, trigger) {
  if(ent.rcxdtype) {
    zm_quest::function_b5d75b34f712db9a();
    var_f1f3f4c83e0fa641 = trigger.var_eac0772807cd23c1;
    var_73fb6215ee18ec22 = spawnStruct();
    var_73fb6215ee18ec22.index = level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3.size;
    var_73fb6215ee18ec22.origin = isvector(var_f1f3f4c83e0fa641) ? var_f1f3f4c83e0fa641 : var_f1f3f4c83e0fa641.origin;
    level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3[level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3.size] = var_73fb6215ee18ec22;
    var_73fb6215ee18ec22.objindex = zm_quest::function_b98d4144845ffc13(string(var_73fb6215ee18ec22.index), 0, "ui_icon_zm_objective", undefined, "current", var_73fb6215ee18ec22.origin, var_73fb6215ee18ec22.offset, undefined, undefined, 1, 0);
    trigger::function_29686027a52afd93(trigger);
  }
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    level function_34e8fcd960613443();
    return;
  }

  utility::flag_wait("mq_rp_step_02");
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_b006c055b0d91d7e")) {
      debris = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b006c055b0d91d7e");
      function_8183f0813f98518();
    }

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"workshop_door")) {
      door = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"workshop_door");
      door thread function_241e716c3aa1e0fc(1, 0);
    }

    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"workshop_door_trigger");
    zone_manager::function_b59ce32b3b1a7b17("zone_shipyard_warehouse_tunnel", 1);
    utility::flag_set("zone_shipyard_warehouse_tunnel_opened");

    if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_673ab82d0135347e")) {
      function_7c842144eda3ced9();
    }

    utility::flag_set("mq_rp_step_02");
  }

  level.var_6eb19557a84e3314.var_57e92172af563c97 = 0;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    level thread zm_quest::function_ad7936cf139a7fd7(13, 1, 0);
  }

  profilestop();
}

function private function_34e8fcd960613443() {
  self notify(#"hash_bff94a7c584ef0a3");
  self endon(#"hash_bff94a7c584ef0a3");

  if(utility::flag("workshop_setup")) {
    return;
  }

  level.Workshop = {};

  if(zm_save::function_1dda3554974a999e()) {
    utility::flag_wait("zm_save_level_restore_keys_complete");
    var_81b62f756f3afdf8 = zm_quest::function_73720cdf21c3cfd7(#"hash_7b26a8bb39d7312", #"hash_4ec65442916e1335");
  }

  if(!isDefined(var_81b62f756f3afdf8)) {
    var_81b62f756f3afdf8 = 0;
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_7b26a8bb39d7312", #"hash_4ec65442916e1335", var_81b62f756f3afdf8);
  debris = getEnt("workshop_staircase_blocker_model", #targetname);
  var_3cd3341fdb52a34c = getEnt("workshop_staircase_blocker", #targetname);

  if(debris) {
    debris.clip = var_3cd3341fdb52a34c;
    level.Workshop.var_3cd3341fdb52a34c = var_3cd3341fdb52a34c;
  } else {
    debris = var_3cd3341fdb52a34c;
  }

  level.Workshop.debris = debris;
  function_8988a032e94395d4();
  door = getEnt("workshop_door_model", #targetname);
  door_clip = getEnt("workshop_door", #targetname);

  if(door) {
    door.clip = door_clip;
    level.Workshop.door_clip = door_clip;
  } else if(door_clip) {
    door = door_clip;
  }

  level.Workshop.door = door;
  level.Workshop.door_is_open = 0;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"workshop_door", door);

  if(!var_81b62f756f3afdf8) {
    debris setCanDamage(1);
    debris.health = 9999;
    debris thread function_20704472f2fc33df();
    debris.fx = spawnscriptable(%"sat_zm_warehouse_debris", debris.origin, debris.angles);
    level.Workshop.var_9c0f2d2c2c511544 = debris.fx;
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_b006c055b0d91d7e", debris);
    door.fx = spawnscriptable(%"sat_zm_warehouse_door", door.origin, door.angles);
    level.Workshop.var_11a9b722c6601cd1 = door.fx;
    trigger = getnoentvolumearray("workshop_door_trigger", #targetname)[0];
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"workshop_door_trigger", trigger);
    all_nodes = [];
    var_6bd0ba8f29a84b5a = utility::getStructArray("mqpo_wo_no");

    foreach(removal in var_6bd0ba8f29a84b5a) {
      nodes = getnodesinradius(removal.origin, 72, 0);
      all_nodes = arraycombineunique(nodes, all_nodes);
    }

    foreach(node in all_nodes) {
      function_30dc1efdafe7681e(node, 0);
    }

    debris.nodes = all_nodes;
  } else {
    function_8183f0813f98518();
    zone_manager::function_b59ce32b3b1a7b17("zone_shipyard_warehouse_tunnel", 1);
    door thread function_241e716c3aa1e0fc(1, 0);
    level thread function_7c842144eda3ced9();
    utility::flag_set("mq_rp_step_02");
  }

  utility::flag_set("workshop_setup");
}

function private function_20704472f2fc33df() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, weapon, origin, angles, normal, inflictor);
    self.health = 9999;

    if(weapon.basename == "sat_zm_wunderbarrage_missile_proj") {
      break;
    }
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_7b26a8bb39d7312", #"hash_4ec65442916e1335", 1);
  zone_manager::function_b59ce32b3b1a7b17("zone_shipyard_warehouse_tunnel", 1);
  door = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"workshop_door");
  door thread function_e6e4c1788cef4cfb();
  function_7c842144eda3ced9();
  level.var_6eb19557a84e3314.var_57e92172af563c97 = 0;
  utility::flag_set("mq_rp_step_02");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  function_8183f0813f98518(1);
}

function function_8183f0813f98518(var_e8235b2f5f33405a = 0) {
  if(var_e8235b2f5f33405a && level.Workshop.var_9c0f2d2c2c511544) {
    level.Workshop.var_9c0f2d2c2c511544 setscriptablepartstate(#"hash_9586b6760b8d92d5", #"explode");
    level.Workshop.var_9c0f2d2c2c511544 utility::delaycall(5, &setscriptablepartstate, #"hash_9586b6760b8d92d5", #"idle");
  }

  if(level.Workshop.var_3cd3341fdb52a34c) {
    level.Workshop.var_3cd3341fdb52a34c hide();
    level.Workshop.var_3cd3341fdb52a34c notsolid();
    level.Workshop.var_3cd3341fdb52a34c connectpaths();
  }

  if(level.Workshop.debris) {
    level.Workshop.debris hide();
    level.Workshop.debris notsolid();
    level.Workshop.debris connectpaths();

    if(level.Workshop.debris.nodes) {
      foreach(node in level.Workshop.debris.nodes) {
        function_30dc1efdafe7681e(node, 1);
      }
    }
  }

  level.Workshop.var_dc0780f0afb99f02 = 0;
  utility::flag_set("zone_shipyard_warehouse_tunnel_opened");
}

function function_8988a032e94395d4() {
  if(level.Workshop.var_3cd3341fdb52a34c) {
    level.Workshop.var_3cd3341fdb52a34c show();
    level.Workshop.var_3cd3341fdb52a34c solid();
    level.Workshop.var_3cd3341fdb52a34c disconnectPaths();
  }

  if(level.Workshop.debris) {
    level.Workshop.debris show();
    level.Workshop.debris solid();
    level.Workshop.debris disconnectPaths();
  }

  level.Workshop.var_dc0780f0afb99f02 = 1;
  utility::flag_clear("zone_shipyard_warehouse_tunnel_opened");
}

function private function_e6e4c1788cef4cfb() {
  level endon(#"game_ended");
  self endon(#"death");
  trigger = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"workshop_door_trigger");
  trigger endon(#"death");
  trigger::makeenterexittrigger(trigger, &function_1923224aa418c8a0);
  wait 30;
  thread function_241e716c3aa1e0fc();
  trigger delete();
}

function private function_1923224aa418c8a0(ent, trigger) {
  if(isPlayer(ent)) {
    namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"workshop_door") thread function_241e716c3aa1e0fc();
    trigger delete();
  }
}

function function_241e716c3aa1e0fc(var_bbba39d617d28990 = 1, time_to_move = 3) {
  level endon(#"game_ended");
  var_c9d17de057343795 = vectorNormalize(var_bbba39d617d28990 ? anglestoright(self.angles) : anglestoleft(self.angles));

  if(self.fx) {
    self.fx setscriptablepartstate(#"hash_9345018b240392fe", #"moving");
    self.fx utility::delaycall(time_to_move + 1, &setscriptablepartstate, #"hash_9345018b240392fe", #"idle");
  }

  var_e27fc5334a311f23 = self.origin + var_c9d17de057343795 * 90;

  if(self.clip) {
    var_8ae6a67d3523ee81 = self.clip.origin + var_c9d17de057343795 * 90;
  }

  if(time_to_move > 0) {
    self moveTo(var_e27fc5334a311f23, time_to_move, 0, 1);
    earthquake(0.2, 0.5, self.origin, 200);

    if(self.clip) {
      self.clip moveTo(var_8ae6a67d3523ee81, time_to_move, 0, 1);
    }

    self waittill(#"movedone");
  } else {
    self.origin = var_e27fc5334a311f23;

    if(self.clip) {
      self.clip.origin = var_8ae6a67d3523ee81;
    }
  }

  earthquake(0.2, 0.5, self.origin, 200);
  self connectpaths();
  self disconnectPaths();

  if(self.clip) {
    self.clip connectpaths();
    self.clip disconnectPaths();
  }

  level.Workshop.door_is_open = var_bbba39d617d28990;
}

function private function_7d6d5f3ab952bc0b(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062148e78b7470(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rp_step_03");
  }

  profilestop();
}

function private function_9e2e68fbafa18958() {
  level.var_b547902c5dc4bf22.claw_machine = {
    #var_f5ab1ea9f752785c: [], #var_c680c886cc22b5c2: 0
  };
  level.var_b547902c5dc4bf22.claw_machine.var_29ccccb8fb3e87ae = [9: 100, 8: 80, 7: 63, 6: 48, 5: 35, 4: 24, 3: 15, 2: 8, 1: 3];
  var_753a09901e8e74ca = getEnt("leroy_table", #targetname);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_1cb53c95dedbebf7", var_753a09901e8e74ca);
  var_28fa9c9425fd4726 = getEnt("leroy_table_top", #targetname);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_2bcfc662c1d31fef", var_28fa9c9425fd4726);
  var_514041e713ec83b5 = getEnt("xavier_main", #targetname);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_b1cb1a1565681e0e", var_514041e713ec83b5);
  var_8047504974876de9 = getEnt("xavier_top", #targetname);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_3d7b7ddd61d42b9a", var_8047504974876de9);
  rail = getEnt("leroy_rail", #targetname);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_fc5626c325064c6a", rail);
  glass = getEnt("leroy_glass", #targetname);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_64c5f01a6803ce7f", glass);
  var_891f71a3b265216d = getEnt("leroy_needle", #targetname);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_a185612349eb17ae", var_891f71a3b265216d);
  var_56958d018a326ec4 = getentitylessscriptablearray(%"sat_zm_prop_jasper_plug");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_7359ee4a987ef01b", var_56958d018a326ec4);
  trackers = utility::getStructArray("mqpo_ja_tr");
  trackers = utility::array_sort_by_script_index(trackers);

  foreach(tracker in trackers) {
    tracker.scriptable = utility::spawn_model(%"sat_zm_prop_jasper_tracker", tracker.origin, tracker.angles, undefined, 0.5);
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c503768fae0a13d4", trackers);
  var_fa0c057752da3a59 = [];
  var_a03e080f6c9464e7 = utility::getStruct("mqpo_le_ne_st");
  var_891f71a3b265216d.origin = var_a03e080f6c9464e7.origin;
  var_f6d54ccc08d76ad = utility::getStruct(var_a03e080f6c9464e7.target);
  var_fa0c057752da3a59[var_fa0c057752da3a59.size] = var_a03e080f6c9464e7;
  var_fa0c057752da3a59[var_fa0c057752da3a59.size] = var_f6d54ccc08d76ad;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_9c0c22d41cd18ae2", var_fa0c057752da3a59);
  level.var_b547902c5dc4bf22.var_4b8b3a293ef5b69c = distance2d(var_a03e080f6c9464e7.origin, var_f6d54ccc08d76ad.origin);
  level.var_b547902c5dc4bf22.var_c41c5999c56dbffa = 21.1;
  var_c890d8e948a38b04 = utility::getStruct("mqpo_po_so_gr");
  var_5b97b50c86da0526 = function_ab800c13cd7d90b3(var_c890d8e948a38b04);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_98203b6a90620cc7", var_5b97b50c86da0526);
  var_64af1e1812c901b9 = function_cbbc988d5bad0f34(var_c890d8e948a38b04);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_7ecfedc2a3d24b60", var_64af1e1812c901b9);

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f28be2826848a39b")) {
    item_spawn = utility::getStruct("mqpo_po_so_it");
    item = utility::spawn_model(%"sat_locust_zm_jerry_animated", item_spawn.origin, item_spawn.angles);
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_f28be2826848a39b", item);
  }

  utility::add_fx("claw_machine_charge_connect", "vfx_sat_levels_zm_locust_mq_power_charge_group_elec_beam");
  utility::flag_wait("scriptables_ready");

  foreach(var_62d18e0a7603ba5f in var_56958d018a326ec4) {
    var_62d18e0a7603ba5f setscriptablepartstate(#"hash_98133db9b7551e36", #"disabled");
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f28be2826848a39b")) {
    item = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f28be2826848a39b");
    item setscriptablepartstate(#"sat_locust_zm_jerry_animated", #"hash_cbc3080af5749a0");
    item setscriptablepartstate(#"hash_b555b0a861d91419", #"hash_aec6707d268cc2b5");
  }

  utility::flag_set("claw_machine_ready");
}

function private function_ab800c13cd7d90b3(var_b7db4d1a5bb88655) {
  table = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7");
  var_b54fb8a38b69353e = utility::spawn_model(%"sat_zm_radionuclonic_claw_table_01", table.origin, table.angles);
  var_5b97b50c86da0526 = {
    #var_6ded2c88d12cb997: [], #columns: [3: [], 2: [], 1: [], 0: []], #rows: [3: [], 2: [], 1: [], 0: []]
  };
  var_767d5168b41e982b = 1;
  var_56958d018a326ec4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7359ee4a987ef01b");

  for(r = 0; r < var_5b97b50c86da0526.rows.size; r++) {
    for(c = 0; c < var_5b97b50c86da0526.columns.size; c++) {
      foreach(var_62d18e0a7603ba5f in var_56958d018a326ec4) {
        if(int(var_62d18e0a7603ba5f.script_noteworthy) == var_767d5168b41e982b) {
          var_61d8a47043c4a79f = var_62d18e0a7603ba5f;
        }
      }

      var_6959ff24b8848bad = var_767d5168b41e982b < 10 ? "0" + var_767d5168b41e982b : var_767d5168b41e982b;
      tag = "tag_slot_" + var_6959ff24b8848bad;
      origin = var_b54fb8a38b69353e gettagorigin(tag) + (0, 0, 1.2);
      angles = var_b54fb8a38b69353e gettagangles(tag) + (90, 0, 0);
      var_bb91e8ffe7407567 = {
        #var_61d8a47043c4a79f: var_61d8a47043c4a79f, #var_767d5168b41e982b: var_767d5168b41e982b, #column: c, #row: r, #angles: angles, #origin: origin
      };
      var_5b97b50c86da0526.rows[r][c] = var_bb91e8ffe7407567;
      var_5b97b50c86da0526.columns[c][r] = var_bb91e8ffe7407567;
      var_5b97b50c86da0526.var_6ded2c88d12cb997[var_5b97b50c86da0526.var_6ded2c88d12cb997.size] = var_bb91e8ffe7407567;
      var_767d5168b41e982b++;
    }
  }

  level.var_b547902c5dc4bf22.var_85a9323c7da1297a = distance2d(var_5b97b50c86da0526.rows[0][0].var_61d8a47043c4a79f.origin, var_5b97b50c86da0526.rows[1][0].var_61d8a47043c4a79f.origin);

  foreach(slot in var_5b97b50c86da0526.var_6ded2c88d12cb997) {
    slot.var_93de4ba0d65b1856 = [];
    right = var_5b97b50c86da0526.rows[slot.row][slot.column + 1];
    left = var_5b97b50c86da0526.rows[slot.row][slot.column - 1];
    var_9e30c93df34c98c7 = var_5b97b50c86da0526.rows[slot.row + 1][slot.column];
    ABOVE = var_5b97b50c86da0526.rows[slot.row - 1][slot.column];
    slot.var_93de4ba0d65b1856[slot.var_93de4ba0d65b1856.size] = right;
    slot.var_93de4ba0d65b1856[slot.var_93de4ba0d65b1856.size] = left;
    slot.var_93de4ba0d65b1856[slot.var_93de4ba0d65b1856.size] = var_9e30c93df34c98c7;
    slot.var_93de4ba0d65b1856[slot.var_93de4ba0d65b1856.size] = ABOVE;
  }

  var_b54fb8a38b69353e delete();
  return var_5b97b50c86da0526;
}

function private function_cbbc988d5bad0f34(var_b7db4d1a5bb88655) {
  var_64af1e1812c901b9 = {
    #var_6ded2c88d12cb997: [], #columns: ["-2": [], "-1": []], #rows: ["-2": [], "-1": []]
  };
  structs = utility::getStructArray("mqpo_le_ex_gr");
  var_767d5168b41e982b = 1;

  for(r = 1; r < var_64af1e1812c901b9.rows.size + 1; r++) {
    var_d4f75ee103d67016 = string(r * -1);

    for(c = 1; c < var_64af1e1812c901b9.columns.size + 1; c++) {
      if(r == 2 && c == 2) {
        break;
      }

      var_d4f74fe103d64f19 = string(c * -1);

      foreach(loc in structs) {
        if(loc.script_int == var_767d5168b41e982b) {
          origin = loc.origin;
          angles = loc.angles;
        }
      }

      var_bb91e8ffe7407567 = {
        #column: c * -1, #row: r * -1, #angles: angles, #origin: origin
      };
      var_64af1e1812c901b9.rows[var_d4f75ee103d67016][var_d4f74fe103d64f19] = var_bb91e8ffe7407567;
      var_64af1e1812c901b9.columns[var_d4f74fe103d64f19][var_d4f75ee103d67016] = var_bb91e8ffe7407567;
      var_64af1e1812c901b9.var_6ded2c88d12cb997[var_64af1e1812c901b9.var_6ded2c88d12cb997.size] = var_bb91e8ffe7407567;
      var_767d5168b41e982b++;
    }
  }

  return var_64af1e1812c901b9;
}

function private function_7c842144eda3ced9() {
  utility::flag_wait("claw_machine_ready");
  var_5b97b50c86da0526 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_98203b6a90620cc7");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_b1cb1a1565681e0e")) {
    var_514041e713ec83b5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b1cb1a1565681e0e");
    var_514041e713ec83b5.var_c208d7a14518756c = 0;
    var_514041e713ec83b5.var_7189640ac1767a12 = 0;
    var_514041e713ec83b5.var_90126c8b3bc5c34 = var_5b97b50c86da0526.rows[0][0];

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_fc5626c325064c6a")) {
      var_94454e3d40495d07 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_fc5626c325064c6a");
      var_94454e3d40495d07 linkTo(var_514041e713ec83b5, "tag_origin");
    }

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_3d7b7ddd61d42b9a")) {
      var_8047504974876de9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d7b7ddd61d42b9a");
      var_8047504974876de9 linkTo(var_514041e713ec83b5, "tag_origin");
      camera_ent = utility::spawn_model("tag_origin", var_8047504974876de9.origin + (0, 0, 10), var_8047504974876de9.angles + (90, 180, 0));
      camera_ent linkTo(var_514041e713ec83b5, "tag_origin");
      namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_a28556adf16e377e", camera_ent);
    }

    var_64fcb53e2644816b = var_5b97b50c86da0526.var_6ded2c88d12cb997[randomint(var_5b97b50c86da0526.var_6ded2c88d12cb997.size)];
    var_514041e713ec83b5 thread function_2bf4cdec83ca42ba(var_64fcb53e2644816b);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_f961c7a5172671d9");
  }

  table = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7");
  table setscriptablepartstate(#"usable", #"enabled");
  interact = namespace_e495dd30b8e3f508::function_f75fe8d36adc1891(table getlinkedscriptableinstance(), &function_cf6ac29d40bb7847, &function_bf913327479640a7, &function_f656b0237774e507, hint);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_673ab82d0135347e", interact);
  function_cec3c39c4a2bcdcc();
  function_cbf00b4902a27c8b();
}

function private function_cec3c39c4a2bcdcc() {
  var_5b97b50c86da0526 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_98203b6a90620cc7");
  var_7bc76cebb73b671b = [];
  var_5b97b50c86da0526.var_6ded2c88d12cb997 = arrayrandomize(var_5b97b50c86da0526.var_6ded2c88d12cb997);

  for(i = 0; i < 6; i++) {
    slot = var_5b97b50c86da0526.var_6ded2c88d12cb997[i];

    if(i == 5) {
      for(j = i; j < var_5b97b50c86da0526.var_6ded2c88d12cb997.size - i; j++) {
        slot = var_5b97b50c86da0526.var_6ded2c88d12cb997[j];
        var_74996c88b98926b6 = arraycopy(var_7bc76cebb73b671b);
        spawn_groups = function_b3d42de3ee77969f(slot, var_74996c88b98926b6);

        if(function_2245bce68e862eab(spawn_groups, var_5b97b50c86da0526.var_6ded2c88d12cb997)) {
          continue;
        }

        level.var_6708e93a1133694b = slot;
        break;
      }
    }

    slot.immovable = 1;
    slot.var_b71fe93f69521a61 = slot.var_61d8a47043c4a79f;
    slot.var_61d8a47043c4a79f setscriptablepartstate(#"hash_98133db9b7551e36", #"inactive");
    var_7bc76cebb73b671b[var_7bc76cebb73b671b.size] = slot;
  }
}

function private function_2245bce68e862eab(spawn_groups, var_6ded2c88d12cb997) {
  if(spawn_groups.size == 2 && spawn_groups[0].group_size == 3 && spawn_groups[1].group_size == 3) {
    return true;
  } else if(spawn_groups.size == 1) {
    var_1cd40e917a1d97e1 = [];

    foreach(slot in var_6ded2c88d12cb997) {
      var_33099bd982760349 = 0;

      foreach(adjacent in slot.var_93de4ba0d65b1856) {
        if(adjacent.var_b71fe93f69521a61) {
          var_33099bd982760349 = 1;
          break;
        }
      }

      if(!var_33099bd982760349) {
        var_1cd40e917a1d97e1[var_1cd40e917a1d97e1.size] = slot;
      }
    }

    if(var_1cd40e917a1d97e1.size < 2) {
      return true;
    }
  }

  return false;
}

function private function_b3d42de3ee77969f(var_b89e4f3d4d210c29, var_74996c88b98926b6) {
  foreach(slot in var_74996c88b98926b6) {
    slot.spawn_group = undefined;
  }

  var_b89e4f3d4d210c29.spawn_group = undefined;
  spawn_groups = [];

  for(i = 0; i < var_74996c88b98926b6.size; i++) {
    slot = var_74996c88b98926b6[i];

    if(slot.spawn_group || !slot.var_b71fe93f69521a61) {
      continue;
    }

    foreach(group in spawn_groups) {
      if(arraycontains(group.slots, slot)) {
        slot.spawn_group = group;
        break;
      }
    }

    if(slot.spawn_group) {
      continue;
    }

    var_e9b24246554dcd60 = function_88d0f2550c4be0fb(slot, spawn_groups);

    if(!isDefined(spawn_groups)) {
      spawn_groups = [];
    }

    spawn_groups[spawn_groups.size] = var_e9b24246554dcd60;
    slot.spawn_group = var_e9b24246554dcd60;
    var_e9b24246554dcd60 function_73cc16194ae07cf2(var_b89e4f3d4d210c29);

    if(var_e9b24246554dcd60.group_size != 3) {
      return;
    }
  }

  return spawn_groups;
}

function private function_88d0f2550c4be0fb(var_a2bb348be724948c, spawn_groups) {
  group = {
    #slots: [], #group_size: 1, #var_eb42c5629b1df5f4: var_a2bb348be724948c, #id: var_a2bb348be724948c.var_b71fe93f69521a61
  };
  var_a2bb348be724948c.spawn_group = group;
  return group;
}

function private function_73cc16194ae07cf2(var_b89e4f3d4d210c29) {
  var_13a8886fc96f92d9 = self.var_eb42c5629b1df5f4;
  var_48ffa8018dd2793c = [];
  var_301806c475005f95 = [];
  var_b3c1e37f697a0d5b = [var_13a8886fc96f92d9];

  foreach(slot in var_13a8886fc96f92d9.var_93de4ba0d65b1856) {
    if(!slot.var_b71fe93f69521a61 && slot != var_b89e4f3d4d210c29) {
      continue;
    }

    var_b3c1e37f697a0d5b = arraycombineunique(var_b3c1e37f697a0d5b, [slot]);

    if(slot.spawn_group) {
      var_48ffa8018dd2793c = arraycombineunique(var_48ffa8018dd2793c, [slot]);
      continue;
    }

    var_301806c475005f95 = arraycombineunique(var_301806c475005f95, [slot]);
  }

  for(i = 0; i < 5; i++) {
    if(var_48ffa8018dd2793c.size > 0) {
      var_6e744e744a295783 = var_48ffa8018dd2793c;
      var_48ffa8018dd2793c = [];

      foreach(var_e60b6c79a18c2521 in var_6e744e744a295783) {
        foreach(var_212090eef50fa13c in var_e60b6c79a18c2521.var_93de4ba0d65b1856) {
          if(!var_212090eef50fa13c.var_b71fe93f69521a61 && var_212090eef50fa13c != var_b89e4f3d4d210c29) {
            continue;
          }

          var_b3c1e37f697a0d5b = arraycombineunique(var_b3c1e37f697a0d5b, [var_212090eef50fa13c]);

          if(var_212090eef50fa13c.spawn_group) {
            var_48ffa8018dd2793c = arraycombineunique(var_48ffa8018dd2793c, [var_212090eef50fa13c]);
            continue;
          }

          var_301806c475005f95 = arraycombineunique(var_301806c475005f95, [var_212090eef50fa13c]);
        }
      }
    }

    if(var_301806c475005f95.size > 0) {
      var_adaf7aeaa8887f02 = var_301806c475005f95;
      var_301806c475005f95 = [];

      foreach(var_d2671d04f6230966 in var_adaf7aeaa8887f02) {
        foreach(var_212090eef50fa13c in var_d2671d04f6230966.var_93de4ba0d65b1856) {
          if(!var_212090eef50fa13c.var_b71fe93f69521a61 && var_212090eef50fa13c != var_b89e4f3d4d210c29) {
            continue;
          }

          var_b3c1e37f697a0d5b = arraycombineunique(var_b3c1e37f697a0d5b, [var_212090eef50fa13c]);

          if(var_212090eef50fa13c.spawn_group) {
            var_48ffa8018dd2793c = arraycombineunique(var_48ffa8018dd2793c, [var_212090eef50fa13c]);
            continue;
          }

          var_301806c475005f95 = arraycombineunique(var_301806c475005f95, [var_212090eef50fa13c]);
        }
      }
    }
  }

  self.slots = var_b3c1e37f697a0d5b;
  self.group_size = self.slots.size;

  foreach(slot in self.slots) {
    slot.spawn_group = self;
  }
}

function private function_e963d59dc8feaa07(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("mq_rp_step_03_a");
}

function private function_66f87d6979309cf4(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    var_64af1e1812c901b9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7ecfedc2a3d24b60");
    var_e255596cff7e92b9 = 0;

    foreach(slot in var_64af1e1812c901b9.var_6ded2c88d12cb997) {
      if(slot.var_b71fe93f69521a61) {
        var_e255596cff7e92b9++;
      }
    }

    level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 = 3 - var_e255596cff7e92b9;

    if(!isDefined(level.var_b547902c5dc4bf22.var_552b0a0c0c39c206)) {
      level.var_b547902c5dc4bf22.var_552b0a0c0c39c206 = 0;
    }

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f28be2826848a39b")) {
      function_65c1a456423d0491();
      backpack = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f28be2826848a39b");
      backpack setscriptablepartstate(#"sat_locust_zm_jerry_animated", #"hash_793e16548e41c6d7");
    }

    utility::flag_set("mq_rp_step_03_a");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_cf6ac29d40bb7847(player) {
  self setscriptablepartstate(#"usable", #"disabled");

  if(!utility::flag("mq_rp_step_03_a")) {
    utility::delaycall(1, &setscriptablepartstate, #"usable", #"enabled");

    if(level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 == 0) {
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_7b26a8bb39d7312", #"hash_2cef9c3030e3aba9", "Tried to insert Uranium into backpack, but not holding any");
      return false;
    }

    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);

    if(!isDefined(level.var_b547902c5dc4bf22.var_552b0a0c0c39c206)) {
      level.var_b547902c5dc4bf22.var_552b0a0c0c39c206 = 0;
    }

    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_7b26a8bb39d7312", #"hash_2cef9c3030e3aba9", "Attempting to place " + level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 + " Uranium in backpack - " + level.var_b547902c5dc4bf22.var_552b0a0c0c39c206 + " already inserted");
    function_65c1a456423d0491();

    if(utility::flag("mq_rp_step_01_a") && utility::flag("mq_rp_step_01_b") && utility::flag("mq_rp_step_01_c")) {
      backpack = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f28be2826848a39b");
      backpack setscriptablepartstate(#"sat_locust_zm_jerry_animated", #"hash_793e16548e41c6d7");
      utility::flag_set("mq_rp_step_03_a");
      namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_7b26a8bb39d7312", #"hash_2cef9c3030e3aba9", "All 3 Uranium inserted into backpack, backpack closing");
    }
  } else if(!self.complete && !self.failed) {
    player thread function_8f5a48f6b3ecb5fe();
    return true;
  }

  return false;
}

function private function_65c1a456423d0491() {
  for(i = 0; i < level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7; i++) {
    level.var_b547902c5dc4bf22.var_552b0a0c0c39c206++;
    namespace_e495dd30b8e3f508::function_82f9bbbcb47ef102(#"hash_7b26a8bb39d7312", #"hash_2cef9c3030e3aba9", "Uranium inserted - total inserted: " + level.var_b547902c5dc4bf22.var_552b0a0c0c39c206);
    backpack = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f28be2826848a39b");
    backpack setscriptablepartstate(#"hash_b555b0a861d91419", hashcat(#"hash_1c7f1860f550e1a", level.var_b547902c5dc4bf22.var_552b0a0c0c39c206));
  }

  level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 = 0;
}

function private function_cbf00b4902a27c8b() {
  var_64af1e1812c901b9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7ecfedc2a3d24b60");
  var_5b97b50c86da0526 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_98203b6a90620cc7");
  canisters = [];

  for(i = 0; i < 3; i++) {
    for(EG = 0; EG < var_64af1e1812c901b9.var_6ded2c88d12cb997.size; EG++) {
      if(var_64af1e1812c901b9.var_6ded2c88d12cb997[EG].var_b71fe93f69521a61) {
        continue;
      }

      var_bb91e8ffe7407567 = var_64af1e1812c901b9.var_6ded2c88d12cb997[EG];
      origin = (var_bb91e8ffe7407567.origin[0], var_bb91e8ffe7407567.origin[1], var_5b97b50c86da0526.var_6ded2c88d12cb997[0].var_61d8a47043c4a79f.origin[2]);
      var_b71fe93f69521a61 = utility::spawn_model(%"sat_locust_zm_jasper_01", origin, var_bb91e8ffe7407567.angles);
      var_b71fe93f69521a61.Uranium = 1;
      var_bb91e8ffe7407567.var_b71fe93f69521a61 = var_b71fe93f69521a61;
      var_b71fe93f69521a61.var_bb91e8ffe7407567 = var_bb91e8ffe7407567;
      var_bb91e8ffe7407567.var_61d8a47043c4a79f = {
        #angles: var_b71fe93f69521a61.angles, #origin: var_b71fe93f69521a61.origin
      };
      canisters[canisters.size] = var_b71fe93f69521a61;
      break;
    }
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_503c1aeadd9d6095", canisters);
}

function private function_e963d69dc8feac3a(skipped, var_e4988207ae5366a6) {
  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_b1cb1a1565681e0e") && namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_7ecfedc2a3d24b60")) {
    var_514041e713ec83b5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b1cb1a1565681e0e");
    var_64fcb53e2644816b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7ecfedc2a3d24b60").var_6ded2c88d12cb997[1];
    var_514041e713ec83b5 thread function_2bf4cdec83ca42ba(var_64fcb53e2644816b);
  }

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("mq_rp_step_03_b");
}

function private function_8f5a48f6b3ecb5fe() {
  self endon(#"disconnect");
  val::set("claw_machine", "show_hud", 0);
  val::set("claw_machine", "freezecontrols", 1);
  val::set("claw_machine", "supers", 0);
  zm_utility::function_d47920bb0d5fa327("locust_robotpower_clawplayersetcamera");
  zm_utility::function_92275a9d3969d91d();
  zm_utility::function_814e28ebc00f977d("claw_machine");
  camera = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_a28556adf16e377e");
  hud_util::fade_out(0.25, "black");
  self cameralinkTo(camera, "tag_origin", 1, 1);
  self modifybasefov(75);
  self lerpfovscalefactor(0, 0);
  self function_f3f05a362d4b7712(1);
  var_8047504974876de9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d7b7ddd61d42b9a");
  var_8047504974876de9 hidefromplayer(self);
  var_94454e3d40495d07 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_fc5626c325064c6a");
  var_94454e3d40495d07 hidefromplayer(self);
  hud_util::fade_in(0.25, "black");
  var_514041e713ec83b5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b1cb1a1565681e0e");

  if(!var_514041e713ec83b5.var_b71fe93f69521a61) {
    var_514041e713ec83b5 setscriptablepartstate(#"sat_zm_prop_xavier", #"activate");
  }

  position = {
    #vertical_anchor: 1, #horizontal_anchor: 1, #top: 0, #left: 0
  };
  widget_struct = {
    #position: position
  };
  scripted_widgets::create("locust_mq_power_claw", "scripted_widget_input_prompts_sat_zm_locust_mq_power", widget_struct);

  if(utility::issharedfuncdefined(#"helper_bar_prompts", #"add_array")) {
    utility::callsharedfunc(#"helper_bar_prompts", #"add_array", "locust_mq_power", function_18b5273ec6ae0548());
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_ad506315f4b635f0")) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_ad506315f4b635f0", self);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_ad506315f4b635f0", self);
  }

  if(!level callback::exists(#"player_death", &function_8dd720b6c6b73a71)) {
    level callback::add(#"player_death", &function_8dd720b6c6b73a71);
    level callback::add(#"player_disconnect", &function_8dd720b6c6b73a71);
  }

  thread function_924d566494d40be0();
  canisters = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_503c1aeadd9d6095");

  foreach(canister in canisters) {
    if(canister.var_bb91e8ffe7407567.row < 0) {
      canister hudoutlineenableforclient(self, "outline_depth_white");
    }
  }

  level.var_b547902c5dc4bf22.var_a7b2f674cdb85cb1 = 1;
}

function private function_18b5273ec6ae0548(allow_exit = 1) {
  helper_prompts = [];
  helper_prompts["prompt_claw_move"] = [ &"zm_sat_locust/scripted_widget_helper_claw_move_gamepad"];
  helper_prompts["prompt_claw_activate"] = [ &"zm_sat_locust/scripted_widget_helper_claw_pickup_drop"];

  if(allow_exit) {
    helper_prompts["prompt_exit"] = &"scripted_widget_common/cancel_activate_prompt";
  }

  return helper_prompts;
}

function private function_8dd720b6c6b73a71(params) {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_ad506315f4b635f0")) {
    return;
  }

  if(self == namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ad506315f4b635f0")) {
    namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_673ab82d0135347e") namespace_e495dd30b8e3f508::function_d45a8a402f34aabd(self);
  }
}

function private function_bf913327479640a7(player) {
  player function_e072dd0451dfe4d1(self.var_d46b85cfdf61574e || self.failed);
  player val::reset_all("claw_machine");
  var_514041e713ec83b5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b1cb1a1565681e0e");

  if(!var_514041e713ec83b5.var_b71fe93f69521a61) {
    var_514041e713ec83b5 setscriptablepartstate(#"sat_zm_prop_xavier", #"deactivate");
  }

  if(self.var_d46b85cfdf61574e) {
    level thread function_819ee9815f3fa614(player);
  }

  if(!self.completed && !self.failed) {
    utility::delaycall(1, &setscriptablepartstate, #"usable", #"enabled");
  }
}

function private function_e072dd0451dfe4d1(var_b599ae11834014b1 = 0) {
  self endon(#"disconnect");
  level notify(#"hash_5c7c2e9ff806dc2b");
  hud_util::fade_out(0.25, "black");
  wait 0.5;
  canisters = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_503c1aeadd9d6095");

  foreach(canister in canisters) {
    canister hudoutlinedisable();
  }

  if(var_b599ae11834014b1) {
    function_8c5193effdf61af6();
  }

  namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_ad506315f4b635f0");

  if(!isDefined(self)) {
    return;
  }

  self cameraunlink();
  self modifybasefov(getdvarfloat(@ "cg_targetbasefov", 65));
  self lerpfovscalefactor(1, 0);
  self function_f3f05a362d4b7712(0);
  var_8047504974876de9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d7b7ddd61d42b9a");
  var_8047504974876de9 showtoplayer(self);
  var_94454e3d40495d07 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_fc5626c325064c6a");
  var_94454e3d40495d07 showtoplayer(self);
  utility::callsharedfunc(#"helper_bar_prompts", #"clear");
  scripted_widgets::destroy("helper_bar_prompts");
  scripted_widgets::destroy("locust_mq_power_claw");
  zm_utility::function_663d59490abc834f();
  hud_util::fade_in(0.25, "black");

  level.var_b547902c5dc4bf22.var_a7b2f674cdb85cb1 = 0;
}

function private function_924d566494d40be0() {
  self notify(#"hash_4216e1f1a12726e");
  self endon(#"hash_4216e1f1a12726e");
  level endon(#"hash_5c7c2e9ff806dc2b");

  while(true) {
    msg = utility::waittill_any_return("locust_mq_power_claw_pickup_drop", "locust_mq_power_claw_move_right", "locust_mq_power_claw_move_left", "locust_mq_power_claw_move_up", "locust_mq_power_claw_move_down", "locust_mq_power_claw_exit");
    function_46bc5f651956565b(msg);
  }
}

function private function_46bc5f651956565b(msg) {
  var_514041e713ec83b5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b1cb1a1565681e0e");

  if(var_514041e713ec83b5.Busy && msg != "locust_mq_power_claw_exit") {
    return;
  }

  if(msg == "locust_mq_power_claw_pickup_drop") {
    var_514041e713ec83b5 thread function_bdd18514a0abf73e();
    return;
  }

  if(msg == "locust_mq_power_claw_exit") {
    namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_673ab82d0135347e") namespace_e495dd30b8e3f508::function_d45a8a402f34aabd(self);
    return;
  }

  var_514041e713ec83b5 thread function_3d58fe563c26c16b(msg);
}

function private function_3d58fe563c26c16b(var_f9644cfd7f61b444) {
  level endon(#"game_ended");
  var_e3c3c3a36c89a4c8 = 0;
  var_230f41a852f3c67e = 0;
  var_5cae9aa2a35f75de = #"idle";
  var_c208d7a14518756c = self.var_c208d7a14518756c;
  var_7189640ac1767a12 = self.var_7189640ac1767a12;

  switch (var_f9644cfd7f61b444) {
    case #"hash_d2bafb2e38fd5507":
      var_230f41a852f3c67e = 1;
      var_5cae9aa2a35f75de = #"hash_e0aedaefe700425a";
      break;
    case #"hash_db428d9c9473703a":
      var_230f41a852f3c67e = -1;
      var_5cae9aa2a35f75de = #"hash_dfb9ac34c54a9039";
      break;
    case #"hash_5be7ab47296e2976":
      var_e3c3c3a36c89a4c8 = -1;
      var_5cae9aa2a35f75de = #"hash_122b18c343cf65b5";
      break;
    case #"hash_4fa5df6b9a7000df":
      var_e3c3c3a36c89a4c8 = 1;
      var_5cae9aa2a35f75de = #"hash_ba2ca766de2f9d4";
      break;
  }

  table = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7");
  table setscriptablepartstate(#"animation", var_5cae9aa2a35f75de);
  var_94454e3d40495d07 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_fc5626c325064c6a");

  if(var_230f41a852f3c67e != 0) {
    var_94454e3d40495d07 unlink();
  }

  var_5b97b50c86da0526 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_98203b6a90620cc7");
  var_724038b5ec0570ad = var_5b97b50c86da0526.rows[var_c208d7a14518756c + var_e3c3c3a36c89a4c8][var_7189640ac1767a12 + var_230f41a852f3c67e];

  if(!var_724038b5ec0570ad) {
    var_df5baa8ef3a1117 = 0;

    if(var_7189640ac1767a12 > 0) {
      return;
    }

    if((var_c208d7a14518756c == 0 || var_c208d7a14518756c == 3) && var_e3c3c3a36c89a4c8 != 0) {
      return;
    }

    if(var_c208d7a14518756c >= 0) {
      if(var_c208d7a14518756c == 0 || var_c208d7a14518756c == 1) {
        new_row = "-1";
      } else {
        new_row = "-2";
      }

      var_82fedbcb046dcbf3 = "-1";
      var_df5baa8ef3a1117 = 1;
    } else {
      var_e3c3c3a36c89a4c8 *= -1;

      if(var_7189640ac1767a12 == -1 && var_230f41a852f3c67e == 1) {
        new_row = var_c208d7a14518756c * -1;
        var_82fedbcb046dcbf3 = 0;
        var_724038b5ec0570ad = var_5b97b50c86da0526.rows[new_row][var_82fedbcb046dcbf3];
        var_df5baa8ef3a1117 = 1;
      } else {
        new_row = string(var_c208d7a14518756c + var_e3c3c3a36c89a4c8);
        var_82fedbcb046dcbf3 = string(var_7189640ac1767a12 + var_230f41a852f3c67e);
      }
    }

    var_64af1e1812c901b9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7ecfedc2a3d24b60");

    if(!isDefined(var_724038b5ec0570ad)) {
      var_724038b5ec0570ad = var_64af1e1812c901b9.rows[new_row][var_82fedbcb046dcbf3];
    }

    if(!var_724038b5ec0570ad) {
      var_94454e3d40495d07 linkTo(self, "tag_origin");
      return;
    }
  }

  if(var_724038b5ec0570ad) {
    camera = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b1cb1a1565681e0e");
    self.Busy = 1;

    if(var_df5baa8ef3a1117 && abs(int(var_c208d7a14518756c)) - abs(int(new_row)) != 0) {
      if(int(new_row) == -1) {
        dir = anglesToForward(var_94454e3d40495d07.angles);
      } else {
        dir = anglesToForward(var_94454e3d40495d07.angles) * -1;
      }

      var_66582f3ac0b1b2e1 = var_94454e3d40495d07.origin + dir * level.var_b547902c5dc4bf22.var_85a9323c7da1297a;
      var_94454e3d40495d07 moveTo(var_66582f3ac0b1b2e1, 0.5);
    }

    var_7f7a59c9f2197bd4 = (var_724038b5ec0570ad.origin[0], var_724038b5ec0570ad.origin[1], camera.origin[2]);
    camera moveTo(var_7f7a59c9f2197bd4, 0.5);
    var_80e5583dddb90280 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7");
    var_80e5583dddb90280 setscriptablepartstate(#"fx", #"hash_92015912ad3b3dfe");
    camera waittill(#"movedone");
    var_80e5583dddb90280 setscriptablepartstate(#"fx", #"hash_c080faff8865069f");
    self.var_c208d7a14518756c = new_row ? int(new_row) : self.var_c208d7a14518756c + var_e3c3c3a36c89a4c8;
    self.var_7189640ac1767a12 = var_82fedbcb046dcbf3 ? int(var_82fedbcb046dcbf3) : self.var_7189640ac1767a12 + var_230f41a852f3c67e;
    self.var_90126c8b3bc5c34 = var_724038b5ec0570ad;
    table setscriptablepartstate(#"animation", #"idle");
    self.Busy = 0;
  }

  var_94454e3d40495d07 linkTo(self, "tag_origin");
}

function private function_2bf4cdec83ca42ba(var_20821908e933cc3b, var_e61334e4a2bfeecd = 0) {
  while(self.Busy) {
    waitframe();
  }

  var_94454e3d40495d07 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_fc5626c325064c6a");
  var_5cae9aa2a35f75de = #"idle";
  var_e3c3c3a36c89a4c8 = abs(var_20821908e933cc3b.row) - abs(self.var_c208d7a14518756c);
  var_230f41a852f3c67e = var_20821908e933cc3b.column - self.var_7189640ac1767a12;

  if(var_e3c3c3a36c89a4c8 == 0 && var_230f41a852f3c67e == 0) {
    return;
  }

  var_bca2986aebc261d0 = max(abs(var_230f41a852f3c67e) * 0.5, abs(var_e3c3c3a36c89a4c8) * 0.5);

  if(var_230f41a852f3c67e != 0) {
    if(var_230f41a852f3c67e > 0) {
      var_5cae9aa2a35f75de = #"hash_e0aedaefe700425a";
    } else if(var_230f41a852f3c67e < 0) {
      var_5cae9aa2a35f75de = #"hash_dfb9ac34c54a9039";
    }
  }

  if(var_e3c3c3a36c89a4c8 != 0) {
    if(var_e3c3c3a36c89a4c8 > 0) {
      var_5cae9aa2a35f75de = #"hash_ba2ca766de2f9d4";
      dir = anglesToForward(var_94454e3d40495d07.angles);
    } else if(var_e3c3c3a36c89a4c8 < 0) {
      var_5cae9aa2a35f75de = #"hash_122b18c343cf65b5";
      dir = anglesToForward(var_94454e3d40495d07.angles) * -1;
    }
  }

  var_c208d7a14518756c = self.var_c208d7a14518756c;
  var_7189640ac1767a12 = self.var_7189640ac1767a12;

  if(var_e61334e4a2bfeecd) {
    table = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7");
    table setscriptablepartstate(#"animation", var_5cae9aa2a35f75de);
  }

  if(var_230f41a852f3c67e != 0) {
    var_94454e3d40495d07 unlink();
  }

  var_5b97b50c86da0526 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_98203b6a90620cc7");
  var_724038b5ec0570ad = var_5b97b50c86da0526.rows[var_c208d7a14518756c + var_e3c3c3a36c89a4c8][var_7189640ac1767a12 + var_230f41a852f3c67e];

  if(!var_724038b5ec0570ad) {
    var_df5baa8ef3a1117 = 0;

    if(var_7189640ac1767a12 > 0 && abs(var_230f41a852f3c67e) < var_7189640ac1767a12) {
      return;
    }

    if((var_c208d7a14518756c == 0 || var_c208d7a14518756c == 3) && var_e3c3c3a36c89a4c8 != 0 && var_230f41a852f3c67e == 0) {
      return;
    }

    new_row = string(var_20821908e933cc3b.row);
    var_82fedbcb046dcbf3 = string(var_20821908e933cc3b.column);

    if(var_c208d7a14518756c >= 0) {
      var_df5baa8ef3a1117 = 1;
    } else {
      var_e3c3c3a36c89a4c8 *= -1;

      if(var_7189640ac1767a12 == -1 && var_230f41a852f3c67e == 1) {
        var_724038b5ec0570ad = var_5b97b50c86da0526.rows[new_row][var_82fedbcb046dcbf3];
        var_df5baa8ef3a1117 = 1;
      }
    }

    var_64af1e1812c901b9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7ecfedc2a3d24b60");

    if(!isDefined(var_724038b5ec0570ad)) {
      var_724038b5ec0570ad = var_64af1e1812c901b9.rows[new_row][var_82fedbcb046dcbf3];
    }

    if(!var_724038b5ec0570ad) {
      var_94454e3d40495d07 linkTo(self, "tag_origin");
      return;
    }
  }

  if(var_724038b5ec0570ad) {
    camera = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b1cb1a1565681e0e");
    self.Busy = 1;

    if(abs(int(var_c208d7a14518756c)) - abs(int(var_20821908e933cc3b.row)) != 0) {
      var_66582f3ac0b1b2e1 = var_94454e3d40495d07.origin + dir * level.var_b547902c5dc4bf22.var_85a9323c7da1297a;
      var_94454e3d40495d07 moveTo(var_66582f3ac0b1b2e1, var_bca2986aebc261d0);
    }

    var_7f7a59c9f2197bd4 = (var_724038b5ec0570ad.origin[0], var_724038b5ec0570ad.origin[1], camera.origin[2]);
    camera moveTo(var_7f7a59c9f2197bd4, var_bca2986aebc261d0);
    var_80e5583dddb90280 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7");
    var_80e5583dddb90280 setscriptablepartstate(#"fx", #"hash_92015912ad3b3dfe");
    camera waittill(#"movedone");
    var_80e5583dddb90280 setscriptablepartstate(#"fx", #"hash_c080faff8865069f");
    self.var_c208d7a14518756c = new_row ? int(new_row) : self.var_c208d7a14518756c + var_e3c3c3a36c89a4c8;
    self.var_7189640ac1767a12 = var_82fedbcb046dcbf3 ? int(var_82fedbcb046dcbf3) : self.var_7189640ac1767a12 + var_230f41a852f3c67e;
    self.var_90126c8b3bc5c34 = var_724038b5ec0570ad;

    if(var_e61334e4a2bfeecd) {
      table setscriptablepartstate(#"animation", #"idle");
    }

    self.Busy = 0;
  }

  var_94454e3d40495d07 linkTo(self, "tag_origin");
}

function private function_bdd18514a0abf73e() {
  level endon(#"game_ended");
  var_90126c8b3bc5c34 = self.var_90126c8b3bc5c34;
  var_1f60a9e9fe9378e0 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7");

  if(self.var_b71fe93f69521a61 && var_90126c8b3bc5c34.var_b71fe93f69521a61) {
    return;
  }

  var_8047504974876de9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d7b7ddd61d42b9a");

  if(var_8047504974876de9 islinked()) {
    var_8047504974876de9 unlink();
  }

  var_94454e3d40495d07 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_fc5626c325064c6a");

  if(var_94454e3d40495d07 islinked()) {
    var_94454e3d40495d07 unlink();
  }

  table = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7");
  table setscriptablepartstate(#"animation", #"hash_ae6f4a963b341ba2");
  camera_ent = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_a28556adf16e377e");
  camera_ent unlink();
  self.Busy = 1;
  starting_origin = self.origin;
  var_7f7a59c9f2197bd4 = (var_90126c8b3bc5c34.var_b71fe93f69521a61 ? var_90126c8b3bc5c34.var_b71fe93f69521a61.origin : var_90126c8b3bc5c34.var_61d8a47043c4a79f.origin) + (0, 0, 8.25);
  self moveTo(var_7f7a59c9f2197bd4, 1);
  var_1f60a9e9fe9378e0 setscriptablepartstate(#"fx", #"hash_5d914fd7481eadd3");
  self waittill(#"movedone");
  var_1f60a9e9fe9378e0 setscriptablepartstate(#"fx", #"hash_eeafe60af67e8a64");

  if(!var_90126c8b3bc5c34.immovable) {
    if(var_90126c8b3bc5c34.var_b71fe93f69521a61) {
      self setscriptablepartstate(#"sat_zm_prop_xavier", #"close");
      wait 1;
      self.var_b71fe93f69521a61 = var_90126c8b3bc5c34.var_b71fe93f69521a61;
      var_90126c8b3bc5c34.var_b71fe93f69521a61.var_bb91e8ffe7407567 = undefined;
      var_90126c8b3bc5c34.var_b71fe93f69521a61 = undefined;
      self.var_b71fe93f69521a61 linkTo(self);

      if(var_90126c8b3bc5c34.row >= 0 && self.var_b71fe93f69521a61.Uranium) {
        level.var_b547902c5dc4bf22.claw_machine.var_c680c886cc22b5c2--;
        level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2 = arrayremove(level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2, var_90126c8b3bc5c34);
        thread function_86ad03dce76c8f74(self.var_b71fe93f69521a61);
      }

      self.var_b71fe93f69521a61 hudoutlinedisable();
    } else if(self.var_b71fe93f69521a61) {
      var_90126c8b3bc5c34.var_b71fe93f69521a61 = self.var_b71fe93f69521a61;
      self.var_b71fe93f69521a61 unlink();
      self.var_b71fe93f69521a61 = undefined;
      var_90126c8b3bc5c34.var_b71fe93f69521a61.var_bb91e8ffe7407567 = var_90126c8b3bc5c34;
      var_90126c8b3bc5c34.ignore = 0;

      if(var_90126c8b3bc5c34.row >= 0 && var_90126c8b3bc5c34.var_b71fe93f69521a61.Uranium) {
        level.var_b547902c5dc4bf22.claw_machine.var_c680c886cc22b5c2++;

        if(!isDefined(level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2)) {
          level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2 = [];
        }

        level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2[level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2.size] = var_90126c8b3bc5c34;
        thread function_c675dbd0b1c5a363();
      }

      if(var_90126c8b3bc5c34.row < 0 && namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_ad506315f4b635f0")) {
        player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ad506315f4b635f0");
        var_90126c8b3bc5c34.var_b71fe93f69521a61 hudoutlineenableforclient(player, "outline_depth_white");
      }

      self setscriptablepartstate(#"sat_zm_prop_xavier", #"open");
      wait 1;
    }
  }

  var_af4ad8937404e772 = starting_origin;
  self moveTo(var_af4ad8937404e772, 1);
  var_1f60a9e9fe9378e0 setscriptablepartstate(#"fx", #"hash_b2909dfcb83ddc92");
  self waittill(#"movedone");
  var_1f60a9e9fe9378e0 setscriptablepartstate(#"fx", #"hash_555fa462875de883");
  table setscriptablepartstate(#"animation", #"idle");
  self.Busy = 0;
  var_8047504974876de9 linkTo(self, "tag_origin");
  var_94454e3d40495d07 linkTo(self, "tag_origin");
  camera_ent linkTo(self, "tag_origin");
}

function private function_86ad03dce76c8f74(rod) {
  playsoundatpos(rod.origin, "evt_mq_claw_machine_pickup");
  function_2d9dc06397a7b746();
  function_eea01053d85bbda7();
  trackers = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c503768fae0a13d4");
  tracker = trackers[level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2.size];
  tracker.scriptable setscriptablepartstate(#"sat_zm_prop_jasper_tracker", #"inactive");
}

function private function_c675dbd0b1c5a363() {
  namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7") setscriptablepartstate(#"fx", #"hash_ae3c1a54ee664971");
  function_338661031411c158();
  function_eea01053d85bbda7();
  trackers = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c503768fae0a13d4");
  tracker = trackers[level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2.size - 1];
  tracker.scriptable setscriptablepartstate(#"sat_zm_prop_jasper_tracker", #"active");

  if(level.var_b547902c5dc4bf22.claw_machine.var_c680c886cc22b5c2 == 3) {
    function_9e7a31065a561940();
  }
}

function private function_2d9dc06397a7b746() {
  function_876a84e86318f160();

  if(level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2.size == 0) {
    return;
  }

  function_338661031411c158(1);
}

function private function_876a84e86318f160() {
  foreach(group in level.var_b547902c5dc4bf22.claw_machine.var_f5ab1ea9f752785c) {
    foreach(slot in group.slots) {
      foreach(beam in slot.var_55a5003dbe1f076a) {
        slot function_77c7557b208b7238(beam);

        if(slot.var_b71fe93f69521a61 && !isent(slot.var_b71fe93f69521a61)) {
          slot.var_b71fe93f69521a61 setscriptablepartstate(#"hash_98133db9b7551e36", "inactive");
        }
      }

      slot.var_803fd183708a2e3a = undefined;
    }
  }

  level.var_b547902c5dc4bf22.claw_machine.var_f5ab1ea9f752785c = [];
}

function private function_338661031411c158(pickup = 0) {
  if(!pickup) {
    function_876a84e86318f160();
    var_e9b24246554dcd60 = function_254b227cd34b1f02(namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b1cb1a1565681e0e").var_90126c8b3bc5c34);
    var_e9b24246554dcd60 function_bbec342f0e85ec49();

    iprintlnbold("<dev string:xdc>" + var_e9b24246554dcd60.group_size);

    var_e9b24246554dcd60 function_8be8f8882698fdd0();
  }

  foreach(slot in level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2) {
    if(slot.var_803fd183708a2e3a) {
      continue;
    }

    foreach(group in level.var_b547902c5dc4bf22.claw_machine.var_f5ab1ea9f752785c) {
      if(arraycontains(group.slots, slot)) {
        slot.var_803fd183708a2e3a = group;
        break;
      }
    }

    if(slot.var_803fd183708a2e3a) {
      continue;
    }

    var_e9b24246554dcd60 = function_254b227cd34b1f02(slot);
    slot.var_803fd183708a2e3a = var_e9b24246554dcd60;
    var_e9b24246554dcd60 function_bbec342f0e85ec49();

    iprintlnbold("<dev string:xdc>" + var_e9b24246554dcd60.group_size);

    var_e9b24246554dcd60 function_8be8f8882698fdd0();
  }
}

function private function_254b227cd34b1f02(var_562b3358d90c58c) {
  if(var_562b3358d90c58c.ignore) {
    var_562b3358d90c58c = utility::array_random(level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2);
  }

  group = {
    #slots: [], #group_size: 1, #var_eb42c5629b1df5f4: var_562b3358d90c58c, #id: var_562b3358d90c58c.var_b71fe93f69521a61
  };

  if(!isDefined(level.var_b547902c5dc4bf22.claw_machine.var_f5ab1ea9f752785c)) {
    level.var_b547902c5dc4bf22.claw_machine.var_f5ab1ea9f752785c = [];
  }

  level.var_b547902c5dc4bf22.claw_machine.var_f5ab1ea9f752785c[level.var_b547902c5dc4bf22.claw_machine.var_f5ab1ea9f752785c.size] = group;
  var_562b3358d90c58c.var_803fd183708a2e3a = group;
  return group;
}

function private function_bbec342f0e85ec49() {
  var_562b3358d90c58c = self.var_eb42c5629b1df5f4;
  var_6b314407c6b87922 = [];
  var_e298d80a21c4eb07 = [];
  var_b3c1e37f697a0d5b = [var_562b3358d90c58c];

  foreach(slot in var_562b3358d90c58c.var_93de4ba0d65b1856) {
    if(!slot.var_b71fe93f69521a61 || slot.ignore) {
      continue;
    }

    var_b3c1e37f697a0d5b = arraycombineunique(var_b3c1e37f697a0d5b, [slot]);

    if(slot.var_803fd183708a2e3a) {
      var_6b314407c6b87922 = arraycombineunique(var_6b314407c6b87922, [slot]);
      continue;
    }

    var_e298d80a21c4eb07 = arraycombineunique(var_e298d80a21c4eb07, [slot]);
  }

  for(i = 0; i < 5; i++) {
    if(var_6b314407c6b87922.size > 0) {
      var_4eb0e35e13b4070d = var_6b314407c6b87922;
      var_6b314407c6b87922 = [];

      foreach(var_1710fe32ec57867f in var_4eb0e35e13b4070d) {
        foreach(var_212090eef50fa13c in var_1710fe32ec57867f.var_93de4ba0d65b1856) {
          if(!var_212090eef50fa13c.var_b71fe93f69521a61 || var_212090eef50fa13c.ignore) {
            continue;
          }

          var_b3c1e37f697a0d5b = arraycombineunique(var_b3c1e37f697a0d5b, [var_212090eef50fa13c]);

          if(var_212090eef50fa13c.var_803fd183708a2e3a) {
            var_6b314407c6b87922 = arraycombineunique(var_6b314407c6b87922, [var_212090eef50fa13c]);
            continue;
          }

          var_e298d80a21c4eb07 = arraycombineunique(var_e298d80a21c4eb07, [var_212090eef50fa13c]);
        }
      }
    }

    if(var_e298d80a21c4eb07.size > 0) {
      var_32bf7d7ace754598 = var_e298d80a21c4eb07;
      var_e298d80a21c4eb07 = [];

      foreach(var_aab30e7d58826e40 in var_32bf7d7ace754598) {
        foreach(var_212090eef50fa13c in var_aab30e7d58826e40.var_93de4ba0d65b1856) {
          if(!var_212090eef50fa13c.var_b71fe93f69521a61 || var_212090eef50fa13c.ignore) {
            continue;
          }

          var_b3c1e37f697a0d5b = arraycombineunique(var_b3c1e37f697a0d5b, [var_212090eef50fa13c]);

          if(var_212090eef50fa13c.var_803fd183708a2e3a) {
            var_6b314407c6b87922 = arraycombineunique(var_6b314407c6b87922, [var_212090eef50fa13c]);
            continue;
          }

          var_e298d80a21c4eb07 = arraycombineunique(var_e298d80a21c4eb07, [var_212090eef50fa13c]);
        }
      }
    }
  }

  self.slots = var_b3c1e37f697a0d5b;
  self.group_size = self.slots.size;
}

function private function_8be8f8882698fdd0() {
  foreach(slot in self.slots) {
    foreach(var_212090eef50fa13c in slot.var_93de4ba0d65b1856) {
      if(arraycontains(self.slots, var_212090eef50fa13c)) {
        var_8f6a1a0c49c5294e = 0;

        foreach(beam in slot.var_55a5003dbe1f076a) {
          if(beam.var_92297a54072abb46 == var_212090eef50fa13c.var_767d5168b41e982b) {
            var_8f6a1a0c49c5294e = 1;
          }
        }

        if(var_8f6a1a0c49c5294e) {
          continue;
        }

        foreach(beam in var_212090eef50fa13c.var_55a5003dbe1f076a) {
          if(beam.var_92297a54072abb46 == slot.var_767d5168b41e982b) {
            var_8f6a1a0c49c5294e = 1;
            break;
          }
        }

        if(var_8f6a1a0c49c5294e) {
          continue;
        }

        if(var_212090eef50fa13c.var_b71fe93f69521a61 && slot.var_b71fe93f69521a61) {
          var_212090eef50fa13c thread function_1bd11287d19eb458(slot);

          if(!isent(var_212090eef50fa13c.var_b71fe93f69521a61)) {
            var_212090eef50fa13c.var_b71fe93f69521a61 setscriptablepartstate(#"hash_98133db9b7551e36", "active");
          }
        }
      }
    }
  }
}

function private function_1bd11287d19eb458(var_b2a6e4fb5a687c1) {
  var_b4ed6962472eaca6 = {
    #var_92297a54072abb46: var_b2a6e4fb5a687c1.var_767d5168b41e982b
  };

  if(!isDefined(self.var_bc415af29ee19c38)) {
    self.var_bc415af29ee19c38 = utility::spawn_model("tag_origin", self.var_b71fe93f69521a61.origin + (0, 0, 3.7), self.var_b71fe93f69521a61.angles);
  }

  self.var_14758ae0006b43b9 = var_b2a6e4fb5a687c1.var_bc415af29ee19c38 ?? utility::spawn_model("tag_origin", var_b2a6e4fb5a687c1.var_b71fe93f69521a61.origin + (0, 0, 3.7), var_b2a6e4fb5a687c1.var_b71fe93f69521a61.angles);
  var_b4ed6962472eaca6.var_2a55bb6ec946dc2e = playfxontagsbetweenclients(utility::getfx("claw_machine_charge_connect"), self.var_bc415af29ee19c38, "tag_origin", self.var_14758ae0006b43b9, "tag_origin");

  if(!isDefined(self.var_55a5003dbe1f076a)) {
    self.var_55a5003dbe1f076a = [];
  }

  self.var_55a5003dbe1f076a[self.var_55a5003dbe1f076a.size] = var_b4ed6962472eaca6;
}

function private function_77c7557b208b7238(var_b4ed6962472eaca6) {
  if(var_b4ed6962472eaca6.var_2a55bb6ec946dc2e) {
    var_b4ed6962472eaca6.var_2a55bb6ec946dc2e delete();
  }

  if(self.var_bc415af29ee19c38) {
    self.var_bc415af29ee19c38 delete();
  }

  if(self.var_14758ae0006b43b9) {
    self.var_14758ae0006b43b9 delete();
  }

  var_b4ed6962472eaca6.var_92297a54072abb46 = undefined;
  self.var_55a5003dbe1f076a = arrayremove(self.var_55a5003dbe1f076a, var_b4ed6962472eaca6);
}

function function_eea01053d85bbda7(var_307fdebd8f5bd956 = 0) {
  var_778c0013a7255c29 = 0;

  if(!var_307fdebd8f5bd956) {
    foreach(group in level.var_b547902c5dc4bf22.claw_machine.var_f5ab1ea9f752785c) {
      var_778c0013a7255c29 += function_6da175c72765c04d(group.group_size);
    }
  }

  if(level.var_b547902c5dc4bf22.claw_machine.var_c680c886cc22b5c2 != 3) {
    if(var_778c0013a7255c29 <= 72) {
      var_778c0013a7255c29 *= 0.8;
    }
  }

  scale = level.var_b547902c5dc4bf22.var_c41c5999c56dbffa;

  if(level.var_b547902c5dc4bf22.claw_machine.var_c680c886cc22b5c2 == 3) {
    if(var_778c0013a7255c29 < 63) {
      scale = 20.3;
    } else if(var_778c0013a7255c29 > 72) {
      scale = 21.8;
    } else {
      scale = 21.1;
    }
  }

  var_891f71a3b265216d = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_a185612349eb17ae");
  var_42f72604c5c35560 = clamp(scale * var_778c0013a7255c29 / 100, 0, level.var_b547902c5dc4bf22.var_4b8b3a293ef5b69c);
  dir = anglestoleft(var_891f71a3b265216d.angles);
  move_to_point = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9c0c22d41cd18ae2")[0].origin + dir * var_42f72604c5c35560;
  var_af3e20b7f53b2eb9 = distance2d(var_891f71a3b265216d.origin, move_to_point);

  if(var_af3e20b7f53b2eb9 != 0) {
    var_891f71a3b265216d moveTo(move_to_point, var_af3e20b7f53b2eb9 / 20);
  }
}

function private function_9e7a31065a561940() {
  var_778c0013a7255c29 = 0;

  foreach(group in level.var_b547902c5dc4bf22.claw_machine.var_f5ab1ea9f752785c) {
    var_778c0013a7255c29 += function_6da175c72765c04d(group.group_size);
  }

  if(var_778c0013a7255c29 >= 63 && var_778c0013a7255c29 <= 72) {
    thread claw_success();

    iprintlnbold("<dev string:xf2>" + var_778c0013a7255c29);

    return;
  }

  thread function_32124bcb5bc7295e();

  iprintlnbold("<dev string:x118>" + var_778c0013a7255c29);
}

function private function_6da175c72765c04d(size) {
  return level.var_b547902c5dc4bf22.claw_machine.var_29ccccb8fb3e87ae[size];
}

function private claw_success() {
  level endon(#"game_ended");
  wait 1.25;

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_ad506315f4b635f0")) {
    player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ad506315f4b635f0");
  }

  interact = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_673ab82d0135347e");
  interact.completed = 1;

  if(player) {
    interact namespace_e495dd30b8e3f508::function_d45a8a402f34aabd(player);
  }

  namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7") setscriptablepartstate("fx", "claw_success");
  wait 2;
  function_876a84e86318f160();
  function_eea01053d85bbda7(1);
  item_spawn = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f28be2826848a39b");
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: item_spawn.angles, #spawnorigin: item_spawn.origin, #asset: % "zmloot_sat_locust_quest_jerry"};
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  item_spawn delete();
  item setscriptablepartstate(#"hash_e4787a561fdc8e6a", #"visible");
  item setscriptablepartstate(#"objective", #"enabled");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_e79bdcc8c83f83cd", item);
  utility::flag_set("mq_rp_step_03_b");
  utility::flag_set("mq_rp_step_03");
}

function private function_32124bcb5bc7295e() {
  level endon(#"game_ended", #"mq_rp_step_03_b");
  wait 1.25;
  player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ad506315f4b635f0");
  level thread function_819ee9815f3fa614(player);
  interact = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_673ab82d0135347e");
  interact namespace_e495dd30b8e3f508::function_d45a8a402f34aabd(player);
  level thread function_64cf844649f00e87();
}

function private function_819ee9815f3fa614(player) {
  self notify(#"hash_4928987136f3dd09");
  self endon(#"hash_4928987136f3dd09");
  level endon(#"game_ended", #"mq_rp_step_03_b");
  interact = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_673ab82d0135347e");
  interact.failed = 1;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    if(interact.var_d46b85cfdf61574e && !interact.completed && interact.failed) {
      if(!isDefined(interact.failures)) {
        interact.failures = 0;
      }

      interact.failures++;

      if(interact.failures == 4) {
        thread claw_success();
        return;
      }
    }

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set(#"hash_f86db7d0731c8680");
      level thread zm_quest::function_fb3af5600f6a9441(3, 1, #"hash_e3aec2d006eaaee5", #"rod_puzzle");
      level utility::delaythread(level.framedurationseconds, &utility::callsharedfunc, #"hash_4e81e6575ca3f233", #"update_guidance");
    }
  }

  if(!isDefined(interact.var_712e47eb7a324e22)) {
    interact.var_712e47eb7a324e22 = 0;
  }

  if(!interact.var_712e47eb7a324e22) {
    interact.var_712e47eb7a324e22 = 1;
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_negative");
  }

  machine = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7");
  machine setscriptablepartstate(#"fx", #"hash_620b3c56cd76613");
  function_bc3b27ecda718563(player, machine.origin);
  wait 2;
  namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7") setscriptablepartstate(#"fx", #"hash_c303c07d75982082");
}

function private function_bc3b27ecda718563(var_95828f99936a3b76, origin) {
  self notify(#"hash_d34f1e8d7dcc75cb");
  self endon(#"hash_d34f1e8d7dcc75cb");
  thread function_29d2781979326664(var_95828f99936a3b76);
  var_461fe9e1cfb1d1c0 = getentarrayinradius(undefined, undefined, origin, level.var_b547902c5dc4bf22.var_5473b89dc9e703cf);

  foreach(entity in var_461fe9e1cfb1d1c0) {
    if(isPlayer(entity) && entity != var_95828f99936a3b76) {
      thread function_29d2781979326664(entity);
      continue;
    }

    if(isagent(entity) && entity.team == "team_two_hundred") {
      thread function_103247ac5ae9ef8b(entity);
    }
  }
}

function private function_8c5193effdf61af6() {
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_503c1aeadd9d6095");
  function_cbf00b4902a27c8b();
  var_514041e713ec83b5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b1cb1a1565681e0e");

  if(var_514041e713ec83b5.var_90126c8b3bc5c34.var_b71fe93f69521a61.var_bb91e8ffe7407567) {
    var_514041e713ec83b5.var_90126c8b3bc5c34.var_b71fe93f69521a61.var_bb91e8ffe7407567 = undefined;
  }

  if(var_514041e713ec83b5.var_b71fe93f69521a61) {
    var_514041e713ec83b5 setscriptablepartstate(#"sat_zm_prop_xavier", #"open");
  }

  var_64fcb53e2644816b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7ecfedc2a3d24b60").var_6ded2c88d12cb997[1];
  var_514041e713ec83b5 thread function_2bf4cdec83ca42ba(var_64fcb53e2644816b);
  level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2 = [];
  level.var_b547902c5dc4bf22.claw_machine.var_c680c886cc22b5c2 = 0;
  function_876a84e86318f160();
  function_eea01053d85bbda7(1);
  trackers = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c503768fae0a13d4");

  foreach(tracker in trackers) {
    tracker.scriptable setscriptablepartstate(#"sat_zm_prop_jasper_tracker", #"inactive");
  }
}

function private function_29d2781979326664(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  data = {
    #victim: player
  };
  thread shock_stick::function_5f89a63c19349cd5(data);
  player utility::waittill_any_timeout(level.var_b547902c5dc4bf22.var_4c70190657232531, "haywire_cleared", "haywire_max_duration", "shockstick_interrupt", "killed_player", "last_stand_enter");
  shock_stick::function_396a585ccd7071f5(data, !player::isreallyalive(player));
}

function private function_103247ac5ae9ef8b(zombie) {
  level endon(#"game_ended");
  zombie endon(#"death");

  if(!zombie val::get("allow_haywire") || zombie.var_91eefe62b94cf0c6) {
    return;
  }

  shockdata = {
    #victim: zombie
  };
  thread shock_stick::shockstick_haywireagent(shockdata);
  zombie utility::waittill_any_timeout(level.var_b547902c5dc4bf22.var_6bdb55e83904fc54, "haywire_cleared", "haywire_max_duration", "shockstick_interrupt", "killed_player", "last_stand_enter");

  if(zombie && isalive(zombie)) {
    shock_stick::function_396a585ccd7071f5(shockdata, 0);
  }
}

function private function_f656b0237774e507() {
  namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7") setscriptablepartstate("fx", "idle");
  namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7") setscriptablepartstate("usable", "enabled");
  interact = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_673ab82d0135347e");
  interact.failed = 0;
  interact namespace_e495dd30b8e3f508::function_1a3e351820ab994c();
  function_338661031411c158();
  function_eea01053d85bbda7();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_clear(#"hash_f86db7d0731c8680");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_64cf844649f00e87() {
  level endon(#"game_ended");
  level endon(#"mq_rp_step_03_b");
  level waittill(#"on_round_start");
  namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7") setscriptablepartstate("fx", "idle");
  namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7") setscriptablepartstate("usable", "enabled");
  interact = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_673ab82d0135347e");
  interact.failed = 0;
  interact namespace_e495dd30b8e3f508::function_1a3e351820ab994c();
  function_338661031411c158();
  function_eea01053d85bbda7();
  trackers = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c503768fae0a13d4");

  for(i = 0; i < level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2.size; i++) {
    trackers[i].scriptable setscriptablepartstate(#"sat_zm_prop_jasper_tracker", #"active");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_clear(#"hash_f86db7d0731c8680");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_66f880697930a38d(skipped, var_e4988207ae5366a6) {
  profilestart();
  level callback::remove(#"player_death", &function_8dd720b6c6b73a71);
  level callback::remove(#"player_disconnect", &function_8dd720b6c6b73a71);
  function_d87d94c2cd0493fe();

  if(skipped || var_e4988207ae5366a6) {
    function_876a84e86318f160();
    machine = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7");
    machine setscriptablepartstate(#"usable", #"disabled");
    item_spawn = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f28be2826848a39b");
    params = {
      #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: item_spawn.angles, #spawnorigin: item_spawn.origin, #asset: % "zmloot_sat_locust_quest_jerry"};
    item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
    item_spawn delete();
    item setscriptablepartstate(#"hash_e4787a561fdc8e6a", #"visible");
    item setscriptablepartstate(#"objective", #"enabled");
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_e79bdcc8c83f83cd", item);
    utility::flag_set("mq_rp_step_03_b");
    utility::flag_set("mq_rp_step_03");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_d87d94c2cd0493fe() {
  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_a28556adf16e377e")) {
    namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_a28556adf16e377e") delete();
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_98203b6a90620cc7")) {
    var_5b97b50c86da0526 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_98203b6a90620cc7");

    foreach(slot in var_5b97b50c86da0526.var_6ded2c88d12cb997) {
      if(slot.var_b71fe93f69521a61) {
        if(isent(slot.var_b71fe93f69521a61)) {
          slot.var_b71fe93f69521a61 delete();
          continue;
        }

        if(slot.var_b71fe93f69521a61 isscriptableinstance()) {
          var_b54fb8a38b69353e = utility::spawn_model(%"sat_locust_zm_jasper_02", slot.var_b71fe93f69521a61.origin, slot.var_b71fe93f69521a61.angles);

          if(slot.var_b71fe93f69521a61 getscriptableparthasstate(slot.var_b71fe93f69521a61 function_84ad2f70189ee7c3(), #"disabled")) {
            slot.var_b71fe93f69521a61 setscriptablepartstate(slot.var_b71fe93f69521a61 function_84ad2f70189ee7c3(), #"disabled");
          } else {
            slot.var_b71fe93f69521a61 freescriptable();
          }

          var_b54fb8a38b69353e moveTo(var_b54fb8a38b69353e.origin + (0, 0, -4), 2);
          var_b54fb8a38b69353e utility::delaycall(4.1, &delete);
        }
      }
    }
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_7ecfedc2a3d24b60")) {
    var_64af1e1812c901b9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7ecfedc2a3d24b60");

    foreach(slot in var_64af1e1812c901b9.var_6ded2c88d12cb997) {
      if(slot.var_b71fe93f69521a61) {
        slot.var_b71fe93f69521a61 delete();
      }
    }
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_clear(#"hash_f86db7d0731c8680");
  }
}

function private function_7d6d643ab952c70a(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062848e78b83d5(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rp_step_04");
  }

  profilestop();
}

function private function_31f8869dfe36254a(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("quest_item_used", &function_4305a74abe27fdad);
  utility::flag_wait("mq_rp_step_04_a");
}

function private function_cc5da069c3749c2d(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    zm_quest::function_b57dfe9625966b0b(#"hash_570d84750250b155", 0, #"power_source", 1);
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_f28be2826848a39b");
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_e79bdcc8c83f83cd");

    if(level.player && isalive(level.player)) {
      if(!level callback::exists("<dev string:x149>", &function_4305a74abe27fdad)) {
        level callback::add("<dev string:x149>", &function_4305a74abe27fdad);
      }

      level.player function_9cd4f43f24f6bba();
    }

    utility::flag_set("mq_rp_step_04_a");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_4305a74abe27fdad(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_jerry") {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
    zm_quest::function_b57dfe9625966b0b(#"hash_570d84750250b155", 0, #"power_source", 1);
    zm_quest::function_55fa563df88a2834(#"hash_570d84750250b155", #"power_source", 1, params.player);
    utility::flag_set("mq_rp_step_04_a");

    if(!level.var_b547902c5dc4bf22.var_d12afe7068fdb2f7) {
      level.var_b547902c5dc4bf22.var_d12afe7068fdb2f7 = 1;
      params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_3d5dc9755e88b0ab", #"bc_flavor_player_positive");
    }

    params.player function_9cd4f43f24f6bba();
  }
}

function private function_9cd4f43f24f6bba() {
  val::set("holding_power_source", "sprint", 0);
  val::set("holding_power_source", "crouch", 0);
  val::set("holding_power_source", "prone", 0);
  self.var_55d09c5e6dd5f1e2 = 1;
  thread function_41e1c6b415e22382(self getstance() == "crouch" || self getstance() == "prone");
  thread function_d4eaa984649d5e80(0);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_5f0d13d89557bbb5")) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_5f0d13d89557bbb5", self);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_5f0d13d89557bbb5", self);
  }

  function_7544edce37418716(0);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_31f8859dfe362317(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_d56a377264620898 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
  var_d56a377264620898 setscriptablepartstate("usable", "enabled");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_c352c332977dea4");
  }

  interaction::function_2558ae94964fd952(var_d56a377264620898, &function_63f7c8e95093d2f0, undefined, undefined, hint);
  var_d56a377264620898 function_7653c765b6c7b815();

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_5f0d13d89557bbb5")) {
    player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5f0d13d89557bbb5");

    if(isPlayer(player)) {
      var_d56a377264620898 enablescriptableplayeruse(player);
    }
  }

  utility::flag_wait("mq_rp_step_04_b");
}

function private function_cc5d9d69c3749594(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    var_d56a377264620898 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
    var_d56a377264620898 setscriptablepartstate("usable", "disabled");
    var_d56a377264620898 setscriptablepartstate(#"sat_zm_prop_manfred", "enabled");
    power_switch = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d6b4a5a27116bd73");
    power_switch setscriptablepartstate(#"hash_beb4801638493b3d", #"unusable_up");

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_5f0d13d89557bbb5")) {
      player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5f0d13d89557bbb5");
      player function_17ac1c25a68d440b();
    }

    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_f28be2826848a39b");
    utility::flag_set("mq_rp_step_04_b");
    utility::flag_set("mq_rp_step_04");
  }

  level callback::remove("quest_item_used", &function_4305a74abe27fdad);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_edc2596a1a0d8beb() {
  var_d56a377264620898 = utility::getStruct("mqpo_po_so_de");
  var_8c9298b9594fcf60 = spawnscriptable(%"sat_zm_prop_manfred", var_d56a377264620898.origin, var_d56a377264620898.angles);
  var_8c9298b9594fcf60.var_fc48cc6608c8d82c = utility::getStructArray(var_d56a377264620898.target);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_d11214935188b417", var_8c9298b9594fcf60);
  var_7c248c8230cf1a9 = utility::getStruct("mqpo_po_so_el_bo");
  power_switch = spawnscriptable(%"sat_zm_prop_sylvester", var_7c248c8230cf1a9.origin, var_7c248c8230cf1a9.angles);
  power_switch.var_fc48cc6608c8d82c = utility::getStructArray(var_7c248c8230cf1a9.target);
  var_9a92b61b9c73fcd2 = utility::getStruct("mqpo_po_so_ge");
  Generator = spawnscriptable(%"sat_zm_prop_talbot", var_9a92b61b9c73fcd2.origin, var_9a92b61b9c73fcd2.angles);
  power_switch.var_71c9a16b5c02c3aa = Generator;
  var_70ec2e1386e3655d = utility::getStruct("mqpo_po_so_ge_wi");
  wires = spawnscriptable(%"sat_zm_prop_talbot_02", var_70ec2e1386e3655d.origin, var_70ec2e1386e3655d.angles);
  power_switch.var_740d182f52e2f973 = wires;
  var_70ec2e1386e3655d = utility::getStruct("mqpo_po_so_wi");
  wires = spawnscriptable(%"sat_zm_prop_manfred_02", var_70ec2e1386e3655d.origin, var_70ec2e1386e3655d.angles);
  power_switch.var_e6e1c8bda496a9a3 = wires;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_d6b4a5a27116bd73", power_switch);
  utility::flag_wait("scriptables_ready");

  if(power_switch) {
    power_switch setscriptablepartstate(#"hash_beb4801638493b3d", #"hash_2f8998f5191b60ff");
  }
}

function private function_63f7c8e95093d2f0(player) {
  if(player.var_55d09c5e6dd5f1e2) {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
    player function_17ac1c25a68d440b();
    var_d56a377264620898 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
    var_d56a377264620898 setscriptablepartstate("usable", "disabled");
    var_d56a377264620898 setscriptablepartstate(#"sat_zm_prop_manfred", "enabled");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set(#"hash_f86db9d0731c89e6");
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }

    level.var_b547902c5dc4bf22.var_cf29b30fac966d56 = 1;

    if(zm_quest::function_b0a5181ebe7bb905()) {
      hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_a84e67b0741d4edb");
    }

    power_switch = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d6b4a5a27116bd73");
    power_switch setscriptablepartstate(#"hash_beb4801638493b3d", #"hash_48fdee3a60f96dba");
    power_switch = interaction::function_2558ae94964fd952(power_switch, &function_436d5e0cc43f6034, undefined, undefined, hint);
  }
}

function private function_809b3aa69e258d78(interact, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_436d5e0cc43f6034(player) {
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive");
  utility::flag_set("mq_rp_step_04_b");
  utility::flag_set("mq_rp_step_04");
}

function private function_7d6d653ab952c93d(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  if(!skipped && !var_e4988207ae5366a6) {
    if(!utility::flag("begin_round_logic") && zm_save::function_1dda3554974a999e()) {
      utility::flag_clear("mq_rp_step_04_a");
      utility::flag_clear("mq_rp_step_04_b");
      utility::flag_clear("mq_rp_step_04");
      var_d56a377264620898 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
      var_d56a377264620898 setscriptablepartstate(#"usable", #"enabled");
      var_d56a377264620898 setscriptablepartstate(#"model", #"disabled");
      var_d56a377264620898 setscriptablepartstate(#"sat_zm_prop_manfred", "disabled");
      item_spawn = utility::getStruct("mqpo_po_so_it");
      item = utility::spawn_model(%"sat_locust_zm_jerry_animated", item_spawn.origin, item_spawn.angles);
      namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_f28be2826848a39b", item);
      level thread zm_quest::function_80abdea0cd4c89a7(#"hash_7b26a8bb39d7312", #"hash_90c01fa8afd00fc5");
      return;
    }
  }

  level thread function_3b0df729eeb45fce();
  utility::flag_wait("mq_rp_step_05");
}

function private function_60062748e78b81a2(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_45e3edcfb16c3655");
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_9a96eb8f25897d11");

    if(!zm_quest::function_b0a5181ebe7bb905() && level.var_b547902c5dc4bf22.var_9d580c67156bcf1f) {
      level thread namespace_e495dd30b8e3f508::function_6a2d4b2055f04166(#"hash_7b26a8bb39d7312", level.var_b547902c5dc4bf22.var_9d580c67156bcf1f);
    }

    utility::flag_set("mq_rp_step_05");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    level thread zm_quest::function_ad7936cf139a7fd7(14, 1, 0);
  }

  profilestop();
}

function private function_3b0df729eeb45fce() {
  level thread function_886ea81099ac60f3();
  level thread function_71a73b4b8d51bf6c();
  zm_quest::function_823ee6000b6e1947(zm_round_logic::function_c00961f92fc28240());
}

function private function_886ea81099ac60f3() {
  level endon(#"game_ended");
  level endon(#"hash_593be04f8033b910");
  level endon(#"mq_rp_step_05");
  level.var_b547902c5dc4bf22.var_2f5d6cdf80b7e035 = 122;

  while(level.var_b547902c5dc4bf22.var_2f5d6cdf80b7e035 > 0) {
    wait 1;
    level.var_b547902c5dc4bf22.var_2f5d6cdf80b7e035--;
  }

  if(namespace_e495dd30b8e3f508::function_af18f666095ad854("power_source_defend")) {
    namespace_e495dd30b8e3f508::function_19389ef61ee729d0("power_source_defend");
  }

  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("battery_holdout");
  level thread function_513f4d842e502a53();
}

function private function_71a73b4b8d51bf6c() {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_45e3edcfb16c3655")) {
    var_566887de7f4205e5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
    Battery = utility::spawn_model("tag_origin", var_566887de7f4205e5.origin, var_566887de7f4205e5.angles);
    Battery.var_662a8a084e491f16 = var_566887de7f4205e5;
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_45e3edcfb16c3655", Battery);
  } else {
    Battery = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_45e3edcfb16c3655");
  }

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_9a96eb8f25897d11")) {
    power_switch = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d6b4a5a27116bd73");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_a84e67b0741d4edb");
    }

    if(!arraycontains(level.interacts, power_switch)) {
      interaction::function_2558ae94964fd952(power_switch, &function_db99ac92c7ccb789, undefined, undefined, hint);
    } else {
      power_switch interaction::function_9dc19595e406d839(&function_db99ac92c7ccb789);
      power_switch interaction::function_316e9b54139e4683(hint);
    }

    Generator = utility::spawn_model("tag_origin", power_switch.var_71c9a16b5c02c3aa.origin, power_switch.var_71c9a16b5c02c3aa.angles);
    Generator.power_switch = power_switch;
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_9a96eb8f25897d11", Generator);
  } else {
    Generator = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9a96eb8f25897d11");
  }

  Generator.power_switch setscriptablepartstate(#"hash_beb4801638493b3d", #"unusable_up");
  Generator.power_switch setscriptablepartstate(#"electrical_sparks", #"on");
  Generator.power_switch.var_71c9a16b5c02c3aa setscriptablepartstate(#"hash_9add7fcdb84636c6", #"turn_on");
  Generator.power_switch.var_740d182f52e2f973 setscriptablepartstate(#"sat_zm_prop_talbot_02", #"hash_c9835ddae1e14f9e");
  Generator.power_switch.var_e6e1c8bda496a9a3 setscriptablepartstate(#"sat_zm_prop_manfred_02", #"CHARGING");
  params = {
    #var_aad97459ddb147b7: 15, #var_88cfec949544ba31: "sprint", #var_d346909023f61570: 5, #var_8c952aadf2e827bc: 0, #aitypes: [{
      #type: "zombie_base", #weight: 50
    }, {
      #type: "zombie_base_armored_light", #weight: 30
    }, {
      #type: "zombie_base_armored_heavy", #weight: 20
    }], #var_1e899b25f3766233: 1, #var_5b9a86092022ff31: [zone_manager::function_14488b22d0abde53("zone_start_int")], #name: "power_source_defend"};

  if(zm_quest::function_b0a5181ebe7bb905()) {
    params.var_b364a320004f626c = zm_utility::get_round_number();
  } else {
    params.var_b364a320004f626c = max(zm_utility::get_round_number(), 15);
  }

  level thread namespace_e495dd30b8e3f508::function_901a247a61053ba6(params);
  level thread function_9936f86db3f11882(params);
  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("battery_holdout", ["zone_start", "zone_start_int", "zone_start_middle", "zone_start_north"], #"hash_40ffa97d925a633d");

  if(!level.var_b547902c5dc4bf22.var_3fa0f20132fe71a9) {
    var_ec428ca55ae51c0e = ["dx_zm_lomn_2rrl_lvtw_ml3dfpwsca1ln1", "dx_zm_lomn_2rrl_detw_ml3dfpwsca1ln2"];
    var_ec428ba55ae519db = ["dx_zm_lomn_2rrl_detw_ml3dfpwsca2ln1", "dx_zm_lomn_2rrl_lvtw_ml3dfpwsca2ln2"];
    level thread namespace_e495dd30b8e3f508::function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db, 1);
    level.var_b547902c5dc4bf22.var_3fa0f20132fe71a9 = 1;
  }

  Battery.Electrified = 1;
  level thread function_a27a31b3bebe5545();
}

function private function_24e836053723796d() {
  level.var_b547902c5dc4bf22.var_40f0faf80dc4fdec = 1;
  zombie_attractor_manager::remove_attractor(self);
  self.damaged = 1;
  Battery = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_45e3edcfb16c3655");
  Battery.Electrified = 0;
  Battery.var_662a8a084e491f16 setscriptablepartstate(#"sat_zm_prop_manfred", "disabled");
  self.power_switch setscriptablepartstate(#"hash_beb4801638493b3d", #"hash_48fdee3a60f96dba");
  self.power_switch setscriptablepartstate(#"electrical_sparks", #"off");
  self.power_switch interaction::function_9dc19595e406d839(&function_db99ac92c7ccb789);
  self.power_switch.var_71c9a16b5c02c3aa setscriptablepartstate(#"hash_9add7fcdb84636c6", #"damaged_loop");
  self.power_switch.var_740d182f52e2f973 setscriptablepartstate(#"sat_zm_prop_talbot_02", #"off");
  self.power_switch.var_e6e1c8bda496a9a3 setscriptablepartstate(#"sat_zm_prop_manfred_02", #"disabled");
  function_31cd0186d4560b6d();

  level notify(#"hash_75d3f590944763b3");
  debug::print3d(Battery, "<dev string:x159>", (1, 0, 0), undefined, "<dev string:x169>", undefined, undefined, undefined, 70);
  level notify(#"generator_damage");
  debug::print3d(self, "<dev string:x17d>", (1, 0, 0), undefined, "<dev string:x185>", "<dev string:x198>", undefined, undefined, 50);
}

function private function_31cd0186d4560b6d() {
  var_6970e2a19c66dde6 = level.var_b547902c5dc4bf22.var_9d580c67156bcf1f;
  var_ad0ef70015ae8d47 = level.var_b547902c5dc4bf22.var_da5a700da0aabcd2;
  occupants = function_592f7d4cd010061a();
  params = {
    #progress: level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a, #time: level.var_b547902c5dc4bf22.var_2f5d6cdf80b7e035 * 1000
  };
  namespace_e495dd30b8e3f508::function_8fc9de196aa509c9(level.var_b547902c5dc4bf22.var_22a383fd30d86256, var_6970e2a19c66dde6, occupants, params);
  namespace_e495dd30b8e3f508::function_6a660cd129095358(level.var_b547902c5dc4bf22.var_22a383fd30d86256, var_ad0ef70015ae8d47, occupants, params);

  if(!utility::flag(#"hash_621593d8eea24f40")) {
    utility::flag_set(#"hash_621593d8eea24f40");
  } else {
    utility::flag_clear(#"hash_621593d8eea24f40");
  }

  level.var_b547902c5dc4bf22.var_9d580c67156bcf1f = var_ad0ef70015ae8d47;
  level.var_b547902c5dc4bf22.var_da5a700da0aabcd2 = var_6970e2a19c66dde6;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_db99ac92c7ccb789(player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !level.var_b547902c5dc4bf22.var_cf29b30fac966d56) {
    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  self setscriptablepartstate(#"hash_beb4801638493b3d", #"unusable_up");
  level thread function_1a5469f011e6584e();

  if(!isDefined(self.var_435310951479f966)) {
    self.var_435310951479f966 = 0;
  }

  if(!self.var_435310951479f966) {
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive");
    self.var_435310951479f966 = 1;
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set("mq_rp_step_04_b");
    utility::flag_set("mq_rp_step_04");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_ca0224975bbff90f(player) {
  self notify(#"hash_8a7025a94a860b1d");
  self endon(#"hash_8a7025a94a860b1d");
  params = {
    #var_c606ae2ef145f67e: &"shared_hintstrings/repairing", #use_object: self, #hold_time: 2, #var_d7c6a535c5ff30e1: #"hash_7b421ca5b8f7d1c"};
  result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);

  if(result) {
    level thread function_1a5469f011e6584e();

    if(!isDefined(self.var_435310951479f966)) {
      self.var_435310951479f966 = 0;
    }

    if(!self.var_435310951479f966) {
      level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive");
      self.var_435310951479f966 = 1;
    }

    return;
  }

  if(self getscriptablepartstate(#"hash_beb4801638493b3d") == "unusable_up") {
    utility::delaycall(1, &setscriptablepartstate, #"hash_beb4801638493b3d", #"hash_bcdc7dd2eb35c6ff");
    return;
  }

  utility::delaycall(1, &setscriptablepartstate, #"hash_beb4801638493b3d", #"hash_48fdee3a60f96dba");
}

function private function_1a5469f011e6584e() {
  Generator = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9a96eb8f25897d11");
  Generator.damaged = 0;

  if(level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a) {
    Generator.power_switch.var_71c9a16b5c02c3aa setscriptablepartstate(#"hash_9add7fcdb84636c6", #"turn_on");
    Generator.power_switch.var_740d182f52e2f973 setscriptablepartstate(#"sat_zm_prop_talbot_02", #"hash_c9835ddae1e14f9e");
    Generator.power_switch.var_e6e1c8bda496a9a3 setscriptablepartstate(#"sat_zm_prop_manfred_02", #"CHARGING");
    Battery = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_45e3edcfb16c3655");
    Battery.Electrified = 1;
    Battery.var_662a8a084e491f16 setscriptablepartstate(#"sat_zm_prop_manfred", "charging");
    var_566887de7f4205e5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
    var_566887de7f4205e5 function_5db2ffc65c240541();
    zombies = getaiarrayinradius(Battery.origin, 100);

    foreach(zombie in zombies) {
      if(zombie val::get("damageshield_allow_quest_kill")) {
        zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
      }

      zombie kill();
    }

    level.var_b547902c5dc4bf22.var_40f0faf80dc4fdec = 1;
    level thread function_fb826414dbcf775e();
    function_31cd0186d4560b6d();

    level notify(#"hash_75d3f590944763b3");
    debug::print3d(Battery, "<dev string:x19e>", (0, 1, 0), undefined, "<dev string:x169>", undefined, undefined, undefined, 70);
  } else {
    function_ae8a2b6e508d8b02();

    if(level.var_b547902c5dc4bf22.var_cf29b30fac966d56) {
      level thread function_3b0df729eeb45fce();
      Generator.power_switch setscriptablepartstate(#"hash_beb4801638493b3d", #"unusable_up");
      Generator.power_switch.var_71c9a16b5c02c3aa setscriptablepartstate(#"hash_9add7fcdb84636c6", #"turn_on");
      Generator.power_switch.var_740d182f52e2f973 setscriptablepartstate(#"sat_zm_prop_talbot_02", #"hash_c9835ddae1e14f9e");
      Generator.power_switch.var_e6e1c8bda496a9a3 setscriptablepartstate(#"sat_zm_prop_manfred_02", #"CHARGING");
    } else {
      Generator.power_switch.var_71c9a16b5c02c3aa setscriptablepartstate(#"hash_9add7fcdb84636c6", #"off");
      Generator.power_switch.var_740d182f52e2f973 setscriptablepartstate(#"sat_zm_prop_talbot_02", #"off");
      Generator.power_switch.var_e6e1c8bda496a9a3 setscriptablepartstate(#"sat_zm_prop_manfred_02", #"disabled");
    }
  }

  level notify(#"hash_78c619f6d08786ef");
}

function private function_ae8a2b6e508d8b02() {
  power_switch = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d6b4a5a27116bd73");
  power_switch setscriptablepartstate(#"hash_beb4801638493b3d", #"hash_48fdee3a60f96dba");
  power_switch interaction::function_9dc19595e406d839(&function_47ff9aeafb4641c2);
}

function private function_a27a31b3bebe5545() {
  level endon(#"game_ended");
  level endon(#"hash_593be04f8033b910");
  level endon(#"mq_rp_step_05");
  level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a = 0;
  level.var_b547902c5dc4bf22.var_ab09c26e2f6e7587 = [];
  level.var_b547902c5dc4bf22.var_d677ec7c06731e67 = 0;
  Battery = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_45e3edcfb16c3655");
  Battery.var_662a8a084e491f16 setscriptablepartstate(#"sat_zm_prop_manfred", #"CHARGING");
  Battery.var_662a8a084e491f16 thread function_f1f3ebb72fdeec2e();

  level notify(#"hash_75d3f590944763b3");
  debug::print3d(Battery, "<dev string:x19e>", (0, 1, 0), undefined, "<dev string:x169>", undefined, undefined, undefined, 70);

  level.var_b547902c5dc4bf22.var_7106f650d61b7bc3 = ["zone_start", "zone_start_int", "zone_start_middle", "zone_start_north"];
  level.var_b547902c5dc4bf22.var_22a383fd30d86256 = zm_quest::function_b0a5181ebe7bb905() ? #"hash_e3aec2d006eaaee5" : #"hash_7b26a8bb39d7312";
  level callback::add("zone_changed", &function_ee4021440e68742b);
  level.var_b547902c5dc4bf22.var_9d580c67156bcf1f = #"hash_3e9d758a18b0b49";
  level.var_b547902c5dc4bf22.var_da5a700da0aabcd2 = #"hash_621593d8eea24f40";
  occupants = function_592f7d4cd010061a();
  namespace_e495dd30b8e3f508::function_21931a8eba7c0535(level.var_b547902c5dc4bf22.var_22a383fd30d86256, level.var_b547902c5dc4bf22.var_9d580c67156bcf1f, occupants);

  while(level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a < 60) {
    if(!Battery.Electrified) {
      waitframe();
      continue;
    }

    wait 1;
    level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a = int(clamp(level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a + 1, 0, 60));
    occupants = function_592f7d4cd010061a();

    foreach(player in occupants) {
      player zm_quest::function_9f49b2a045ece8ae(level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a, 0, level.var_b547902c5dc4bf22.var_22a383fd30d86256, level.var_b547902c5dc4bf22.var_9d580c67156bcf1f);
    }

    if(!Battery.attractor && level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a >= 8) {
      Battery function_9a63aed666d89845();
      Battery thread function_d1a66af2839d64f0();
    }

    if(level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a > 60 * (level.var_b547902c5dc4bf22.var_d677ec7c06731e67 + 1) / 3) {
      level.var_b547902c5dc4bf22.var_d677ec7c06731e67++;
      namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9a96eb8f25897d11") function_24e836053723796d();
    }
  }

  level thread function_513f4d842e502a53(1);
}

function private function_f1f3ebb72fdeec2e() {
  level endon(#"game_ended");
  level endon(#"hash_593be04f8033b910");
  level endon(#"mq_rp_step_05");

  while(true) {
    if(level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a < 30) {
      self setscriptablepartstate(#"model", #"hash_d4c5222fd7e703d4");
    } else {
      self setscriptablepartstate(#"model", #"hash_d4c5232fd7e70587");
    }

    wait 1;
    self setscriptablepartstate(#"model", #"hash_d4c5252fd7e708ed");
    wait 1;
  }
}

function private function_ee4021440e68742b(params) {
  if(params.zone_struct.zone_name && arraycontains(level.var_b547902c5dc4bf22.var_7106f650d61b7bc3, params.zone_struct.zone_name)) {
    var_f1c9fc9ebf3d62c4 = isDefined(params.var_8ae71adf8dda3776.zone_name) ? arraycontains(level.var_b547902c5dc4bf22.var_7106f650d61b7bc3, params.var_8ae71adf8dda3776.zone_name) : undefined;

    if(!params.var_8ae71adf8dda3776.zone_name || !var_f1c9fc9ebf3d62c4) {
      if(!zm_quest::function_b0a5181ebe7bb905()) {
        namespace_e495dd30b8e3f508::function_bebcac3a92f1773b(#"hash_7b26a8bb39d7312", level.var_b547902c5dc4bf22.var_9d580c67156bcf1f, {
          #progress: level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a, #time: level.var_b547902c5dc4bf22.var_2f5d6cdf80b7e035 * 1000
        });
      }
    }

    return;
  }

  if(!zm_quest::function_b0a5181ebe7bb905()) {
    namespace_e495dd30b8e3f508::function_f6dd0fd21ea7a060(#"hash_7b26a8bb39d7312", level.var_b547902c5dc4bf22.var_9d580c67156bcf1f);
  }
}

function private function_9a63aed666d89845() {
  self.attractor = zombie_attractor_manager::add_attractor(self, 4, 1280, 1, undefined, &function_506934476f63a12d, undefined, undefined, 1);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(self.attractor, 240);
  zombie_attractor_manager::function_a46b4b348405aec3(self.attractor, self.var_662a8a084e491f16.var_fc48cc6608c8d82c);
  zombie_attractor_manager::function_a2aab3762aaa055f(self.attractor, self.origin, (32, 32, 32), self.angles);
}

function private function_d1a66af2839d64f0() {
  self notify(#"hash_7b5ddf7758f4b809");
  self endon(#"hash_7b5ddf7758f4b809");
  level endon(#"game_ended");
  level endon(#"hash_593be04f8033b910");
  level endon(#"mq_rp_step_05");
  self.attractor.source setCanDamage(1);

  for(;;) {
    self waittill(#"damage", amount, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isPlayer(attacker)) {
      continue;
    }

    destroyed = function_60bc98133109a1b9();

    if(destroyed) {
      break;
    }
  }

  level thread function_513f4d842e502a53();
}

function private function_60bc98133109a1b9() {
  level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a = int(clamp(level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a - 8, 0, 60));
  var_a88a335b9ec07529 = zm_quest::function_b0a5181ebe7bb905() ? #"hash_e3aec2d006eaaee5" : #"hash_7b26a8bb39d7312";
  occupants = function_592f7d4cd010061a();

  foreach(player in occupants) {
    player zm_quest::function_9f49b2a045ece8ae(level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a, zm_quest::function_b0a5181ebe7bb905(), var_a88a335b9ec07529, level.var_b547902c5dc4bf22.var_9d580c67156bcf1f);
  }

  if(self.Electrified) {
    var_566887de7f4205e5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
    level.var_b547902c5dc4bf22.var_40f0faf80dc4fdec = 1;
    level thread function_fb826414dbcf775e();
    var_566887de7f4205e5 function_5db2ffc65c240541();
  }

  if(level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a <= 0) {
    return true;
  }

  return false;
}

function private function_fb826414dbcf775e() {
  level endon(#"game_ended");
  level endon(#"hash_593be04f8033b910");
  level endon(#"mq_rp_step_05");
  wait 3;
  level.var_b547902c5dc4bf22.var_40f0faf80dc4fdec = 0;
}

function private function_5db2ffc65c240541() {
  self setscriptablepartstate(#"hash_d88f9ae7642de986", #"blast");
  var_6a02108301e17dc = namespace_775af9b7afedb6d1::function_28795222258b3cca("health_zombie_base", 15, 1);
  var_6a02108301e17dc *= 2;
  radiusdamage(self.origin, 200, var_6a02108301e17dc, 50, undefined, "MOD_ELEMENTAL_ELEC");
}

function private function_9936f86db3f11882(params) {
  level endon(#"game_ended");
  level endon(#"hash_593be04f8033b910");
  level endon(#"mq_rp_step_05");

  while(true) {
    if(level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a > 20) {
      break;
    }

    wait 0.25;
  }

  var_30085f70fc117162 = utility::getStruct("mqpo_po_so_zo_sp");
  var_30085f70fc117162.script_animation = "spawn";
  var_c2429c08ecbd101b = max(zm_utility::get_round_number(), 15);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_c2429c08ecbd101b = zm_utility::get_round_number();
  }

  ai_type = "zombie_karkinos";
  var_4db47a06753df7af = {
    #var_30085f70fc117162: var_30085f70fc117162, #var_b364a320004f626c: var_c2429c08ecbd101b, #var_17701b6cda5a0d3a: ai_type
  };
  var_4db47a06753df7af.var_4c6516944983d5d8 = params.var_4c6516944983d5d8;
  zombie = namespace_e495dd30b8e3f508::function_16c90682b43cace7(var_4db47a06753df7af);

  if(!isDefined(zombie)) {
    assertmsg("<dev string:x1aa>");
    return;
  }

  return zombie;
}

function private function_513f4d842e502a53(success = 0) {
  level notify(#"hash_593be04f8033b910");
  namespace_e495dd30b8e3f508::function_19389ef61ee729d0("power_source_defend");
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("battery_holdout");
  Battery = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_45e3edcfb16c3655");
  Generator = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9a96eb8f25897d11");
  zombie_attractor_manager::remove_attractor(Battery);
  zombie_attractor_manager::remove_attractor(Generator);

  level notify(#"generator_damage");

  playersinzone = zm_quest::function_b0a5181ebe7bb905() ? level.players : function_592f7d4cd010061a();
  level callback::remove("zone_changed", &function_ee4021440e68742b);

  if(Generator.power_switch.var_71c9a16b5c02c3aa getscriptablepartstate(#"hash_9add7fcdb84636c6") != "damaged_loop") {
    Generator.power_switch.var_71c9a16b5c02c3aa setscriptablepartstate(#"hash_9add7fcdb84636c6", #"turn_off");
  }

  Generator.power_switch setscriptablepartstate(#"electrical_sparks", #"off");
  Generator.power_switch.var_740d182f52e2f973 setscriptablepartstate(#"sat_zm_prop_talbot_02", #"off");
  Generator.power_switch.var_e6e1c8bda496a9a3 setscriptablepartstate(#"sat_zm_prop_manfred_02", #"disabled");
  utility::flag_clear(#"hash_621593d8eea24f40");

  if(success) {
    Generator.power_switch setscriptablepartstate(#"hash_beb4801638493b3d", #"hash_2f8998f5191b60ff");
    Battery delete();
    Generator delete();

    if(zm_quest::function_b0a5181ebe7bb905()) {
      namespace_e495dd30b8e3f508::function_8fc9de196aa509c9(#"hash_e3aec2d006eaaee5", level.var_b547902c5dc4bf22.var_9d580c67156bcf1f, level.players);
    } else {
      namespace_e495dd30b8e3f508::function_95f75c64fd2a760a(#"hash_7b26a8bb39d7312", level.var_b547902c5dc4bf22.var_9d580c67156bcf1f, playersinzone);
    }

    utility::flag_set("mq_rp_step_05");
    return;
  }

  level.var_b547902c5dc4bf22.var_46d2b00d2d79f33a = 0;
  Battery.var_662a8a084e491f16 setscriptablepartstate(#"sat_zm_prop_manfred", "disabled");
  Battery.var_662a8a084e491f16 setscriptablepartstate(#"model", "disabled");
  var_21c3b67f1a74cd8e = utility::array_random(Battery.var_662a8a084e491f16.var_fc48cc6608c8d82c).origin;
  params = {
    #spawntype: #"hash_f532e553493a3bff", #toangles: Battery.var_662a8a084e491f16.angles, #fromorigin: Battery.var_662a8a084e491f16.origin, #toorigin: var_21c3b67f1a74cd8e, #asset: % "zmloot_sat_locust_quest_jerry"};
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  item setscriptablepartstate(#"objective", #"enabled");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_f28be2826848a39b", item);
  level.var_b547902c5dc4bf22.var_cf29b30fac966d56 = 0;

  if(!level callback::exists("quest_item_used", &function_7de4a7186bdcc032)) {
    level callback::add("quest_item_used", &function_7de4a7186bdcc032);
  }

  Generator.power_switch setscriptablepartstate(#"hash_beb4801638493b3d", #"hash_48fdee3a60f96dba");
  namespace_e495dd30b8e3f508::function_2211f14c53e8a96d(level.var_b547902c5dc4bf22.var_22a383fd30d86256, level.var_b547902c5dc4bf22.var_9d580c67156bcf1f, playersinzone);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_clear("mq_rp_step_04");
    utility::flag_clear("mq_rp_step_04_a");
    utility::flag_clear("mq_rp_step_04_b");
    utility::flag_clear(#"hash_f86db9d0731c89e6");
    utility::delaythread(level.framedurationseconds, &utility::callsharedfunc, #"hash_4e81e6575ca3f233", #"update_guidance");
  }

  if(!level.var_b547902c5dc4bf22.var_670ebf50e599e765) {
    var_ec428ca55ae51c0e = ["dx_zm_lomn_2rrl_lvtw_ml3dfpsfa1ln1", "dx_zm_lomn_2rrl_detw_ml3dfpsfa1ln2"];
    var_ec428ba55ae519db = ["dx_zm_lomn_2rrl_detw_ml3dfpsfa2ln1", "dx_zm_lomn_2rrl_lvtw_ml3dfpsfa2ln2"];
    level thread namespace_e495dd30b8e3f508::function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db, 1);
    level.var_b547902c5dc4bf22.var_670ebf50e599e765 = 1;
  }
}

function private function_7de4a7186bdcc032(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_jerry") {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
    zm_quest::function_b57dfe9625966b0b(#"hash_570d84750250b155", 0, #"power_source", 1);
    zm_quest::function_55fa563df88a2834(#"hash_570d84750250b155", #"power_source", 1, params.player);
    var_d56a377264620898 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
    var_d56a377264620898 setscriptablepartstate("usable", "enabled");
    var_d56a377264620898 interaction::function_9dc19595e406d839(&function_a3cc451e3b3c3e0);
    params.player function_9cd4f43f24f6bba();

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set("mq_rp_step_04_a");
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }
  }
}

function private function_a3cc451e3b3c3e0(player) {
  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_9a96eb8f25897d11")) {
    Generator = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9a96eb8f25897d11");
  }

  power_switch = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d6b4a5a27116bd73");

  if(Generator.damaged) {
    power_switch interaction::function_9dc19595e406d839(&function_db99ac92c7ccb789);
  } else {
    function_ae8a2b6e508d8b02();
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  player function_17ac1c25a68d440b();
  level callback::remove("quest_item_used", &function_7de4a7186bdcc032);
  var_d56a377264620898 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
  var_d56a377264620898 setscriptablepartstate("usable", "disabled");
  var_d56a377264620898 setscriptablepartstate(#"sat_zm_prop_manfred", "enabled");
  level.var_b547902c5dc4bf22.var_cf29b30fac966d56 = 1;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_f86db9d0731c89e6");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_47ff9aeafb4641c2(player) {
  if(!level.var_b547902c5dc4bf22.var_cf29b30fac966d56) {
    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  self setscriptablepartstate(#"hash_beb4801638493b3d", #"hash_bcdc7dd2eb35c6ff");
  self setscriptablepartstate(#"electrical_sparks", #"on");
  self.var_71c9a16b5c02c3aa setscriptablepartstate(#"hash_9add7fcdb84636c6", #"turn_on");
  self.var_740d182f52e2f973 setscriptablepartstate(#"sat_zm_prop_talbot_02", #"hash_c9835ddae1e14f9e");
  self.var_e6e1c8bda496a9a3 setscriptablepartstate(#"sat_zm_prop_manfred_02", #"CHARGING");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set("mq_rp_step_04_b");
    utility::flag_set("mq_rp_step_04");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  level thread function_3b0df729eeb45fce();
}

function private function_506934476f63a12d(attractor, zombie) {
  if(self.subclass != "zombie_base" || level.var_b547902c5dc4bf22.var_40f0faf80dc4fdec) {
    return false;
  }

  return true;
}

function private function_cccb3afcf4ef09dd(attractor, zombie) {
  if(self.subclass != "zombie_base") {
    return false;
  }

  foreach(player in level.players) {
    if(isalive(player) && distance2dsquared(player.origin, zombie.origin) <= squared(65)) {
      return false;
    }
  }

  return true;
}

function private function_592f7d4cd010061a() {
  Battery = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_45e3edcfb16c3655");
  occupants = zone_manager::function_f6f925c185a652c(Battery);

  foreach(player in level.players) {
    if(player.usingchoppergunner) {
      arraycombineunique(occupants, [player]);
    }
  }

  return occupants;
}

function private function_7d6d623ab952c2a4(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062648e78b7f6f(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rp_step_06");
  }

  profilestop();
}

function private function_1529189de92bdd20(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_d56a377264620898 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: var_d56a377264620898.angles, #spawnorigin: var_d56a377264620898.origin, #asset: % "zmloot_sat_locust_quest_jerry_charged"};
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  item setscriptablepartstate(#"objective", #"enabled");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_8c446a7ac3c0792a", item);
  var_d56a377264620898 setscriptablepartstate(#"sat_zm_prop_manfred", "disabled");
  var_d56a377264620898 setscriptablepartstate(#"model", "disabled");
  level callback::add("quest_item_used", &function_817f642ee9152369);
  utility::flag_wait("mq_rp_step_06_a");
}

function private function_af8e3269ae6a5403(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    zm_quest::function_b57dfe9625966b0b(#"hash_570d84750250b155", 0, #"power_source", 2);

    if(level.player && isalive(level.player)) {
      if(!level callback::exists("<dev string:x149>", &function_817f642ee9152369)) {
        level callback::add("<dev string:x149>", &function_817f642ee9152369);
      }

      level.player function_244b9f96e0365868();
    }

    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_8c446a7ac3c0792a");
    var_d56a377264620898 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
    var_d56a377264620898 setscriptablepartstate(#"sat_zm_prop_manfred", "disabled");
    var_d56a377264620898 setscriptablepartstate(#"model", "disabled");
    utility::flag_set("mq_rp_step_06_a");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_817f642ee9152369(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_jerry_charged") {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
    zm_quest::function_b57dfe9625966b0b(#"hash_570d84750250b155", 0, #"power_source", 2);
    zm_quest::function_55fa563df88a2834(#"hash_570d84750250b155", #"power_source", 2, params.player);
    utility::flag_set("mq_rp_step_06_a");

    if(!level.var_b547902c5dc4bf22.var_9fdc4c3e655a5025 && params.player zm_vo::function_c8eac744bb525580()) {
      level.var_b547902c5dc4bf22.var_9fdc4c3e655a5025 = 1;
      params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_9f1957ddc465944");
    }

    params.player function_244b9f96e0365868();
  }
}

function private function_244b9f96e0365868() {
  val::set("holding_power_source", "sprint", 0);
  val::set("holding_power_source", "crouch", 0);
  val::set("holding_power_source", "prone", 0);
  self.var_55d09c5e6dd5f1e2 = 1;
  thread function_41e1c6b415e22382(self getstance() == "crouch" || self getstance() == "prone");
  thread function_d4eaa984649d5e80();
  thread function_29547d84c15e6771();

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_55bca3f1ee545e14")) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_55bca3f1ee545e14", self);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_55bca3f1ee545e14", self);
  }

  function_7544edce37418716(1);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_7544edce37418716(var_e6086e82698d92a5 = 1) {
  var_1fa39394c203bbf = utility::spawn_model("tag_origin");
  var_1fa39394c203bbf linkTo(self, "j_spinelower", (0, 12, 0), (-90, 180, 0));
  var_1fa39394c203bbf function_7207895b28c71c79(1);
  item_type = var_e6086e82698d92a5 ? % "zmloot_sat_locust_quest_jerry_charged" : % "zmloot_sat_locust_quest_jerry";
  var_253ed482db3a0bf0 = var_e6086e82698d92a5 ? #"zmloot_sat_locust_quest_jerry_charged" : #"hash_e4787a561fdc8e6a";
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: (0, 0, 0), #spawnorigin: (0, 0, 0), #asset: item_type
  };
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  item setscriptablepartstate(var_253ed482db3a0bf0, #"hash_b4f06daf7fc95b64");
  item setscriptablepartstate(#"objective", #"enabled");
  item utility::scriptable_setparententity(var_1fa39394c203bbf);
  self.var_d7fbedfc8f873323 = var_1fa39394c203bbf;
  self.var_541ad04764e273e5 = item;
  var_566887de7f4205e5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");

  if(var_566887de7f4205e5) {
    var_566887de7f4205e5 enablescriptableplayeruse(self);
  }

  idx = var_e6086e82698d92a5 ? 12 : 11;
  self setclientomnvar("ui_hud_carried_item_index", idx);
  self setclientomnvar("ui_hud_carried_item_count", 1);
  self notifyonplayercommand("drop_canister_check", "+stance");
  self notifyonplayercommand("drop_canister_check", "+prone");
  self notifyonplayercommand("drop_canister_check", "+movedown");
}

function private function_15291b9de92be3b9(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add(#"hash_462433e659e82d48", &function_1c0355b78505bafc);
  level thread function_dacff324b9080812();
  level thread function_24fc564aab4472cd();
  zm_quest::function_823ee6000b6e1947(zm_round_logic::function_c00961f92fc28240());
  zm_quest::function_823ee6000b6e1947(zm_round_logic::function_c00961f92fc28240() + 1);
  function_89acd6f483dc67e6();
  utility::flag_wait("mq_rp_step_06_b");
}

function private function_af8e3369ae6a5636(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(level.var_6b629607b76c0354) {
    level thread function_79ef73753260c9bc();
  }

  if(skipped || var_e4988207ae5366a6) {
    level notify(#"hash_cb28b615b2767f31");
    var_4f4b64594f55ca94 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_59d80432a1a3fdb9");
    var_4f4b64594f55ca94 setscriptablepartstate("usable", "disabled");
    var_4f4b64594f55ca94 setscriptablepartstate("body", "enabled");

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_55bca3f1ee545e14")) {
      player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_55bca3f1ee545e14");
      player function_17ac1c25a68d440b(1);
    }

    utility::flag_set("mq_rp_step_06_b");
    utility::flag_set("mq_rp_step_06");
  }

  level thread function_5e542c5ed5aeed28();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_79ef73753260c9bc() {
  namespace_dba99780c141b678::function_c03123422fb8e97d();
  namespace_dba99780c141b678::cleanup();

  if(level.var_6b629607b76c0354.var_e919bed0c1d0ed1b && isalive(level.var_6b629607b76c0354.var_e919bed0c1d0ed1b)) {
    var_e919bed0c1d0ed1b = level.var_6b629607b76c0354.var_e919bed0c1d0ed1b;
    var_e919bed0c1d0ed1b val::reset_all(#"hash_e37592cfb7db906a");

    if(var_e919bed0c1d0ed1b val::get("damageshield_allow_quest_kill")) {
      var_e919bed0c1d0ed1b utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    }

    var_e919bed0c1d0ed1b kill();
  }

  waitframe();
  level.var_6b629607b76c0354 = undefined;
}

function private function_8e792b5c68afa0cb() {
  var_4f4b64594f55ca94 = utility::getStruct("mqpo_ch_po_so_de");
  var_4f4b64594f55ca94 = spawnscriptable(%"sat_zm_prop_neville", var_4f4b64594f55ca94.origin, var_4f4b64594f55ca94.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_59d80432a1a3fdb9", var_4f4b64594f55ca94);
}

function private function_89acd6f483dc67e6() {
  var_4f4b64594f55ca94 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_59d80432a1a3fdb9");
  var_4f4b64594f55ca94 setscriptablepartstate("usable", "enabled");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_d09ef62e904c7cc");
  }

  interaction::function_2558ae94964fd952(var_4f4b64594f55ca94, &function_83be0a354dde91b4, undefined, undefined, hint);
}

function private function_83be0a354dde91b4(player) {
  if(player.var_55d09c5e6dd5f1e2) {
    var_4f4b64594f55ca94 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_59d80432a1a3fdb9");
    var_4f4b64594f55ca94 setscriptablepartstate("usable", "disabled");
    var_4f4b64594f55ca94 setscriptablepartstate("body", "enabled");
    level notify(#"hash_cb28b615b2767f31");
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
    player function_fd496e480785b95f();
    player function_17ac1c25a68d440b(1);
    dialogue = !player zm_vo::function_ffbc5f3a740d86ad() ? "dx_zm_lomn_2rrl_typa_ml3plpwsob" : "dx_zm_lomn_2rrl_typa_ml3plpwsobpu";
    level thread namespace_e495dd30b8e3f508::function_a8b578b47e763d0f(dialogue);
    utility::flag_set("mq_rp_step_06_b");
    utility::flag_set("mq_rp_step_06");
  }
}

function private function_58c4a9d760f841a4() {
  namespace_dba99780c141b678::init();
  var_e2c82367fdd744c3 = utility::getStructArray("mqpo_ic_wa", "targetname");
  namespace_dba99780c141b678::function_a0cc966f5ca655d9(var_e2c82367fdd744c3);
}

function private function_dacff324b9080812() {
  utility::flag_wait("begin_round_logic");
  origin = (4929, 7549, 308);
  angles = (0, 0, 0);
  params = {
    #var_30085f70fc117162: {
      #angles: angles, #origin: origin
    }, #var_17701b6cda5a0d3a: "zombie_base"};
  zombie = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

  if(isDefined(zombie)) {
    zombie asm::freeze_ai();
    zombie hide();
    zombie invisiblenotsolid();
    zombie val::set(#"hash_e37592cfb7db906a", "death", 0);
  }

  level.var_6b629607b76c0354.var_e919bed0c1d0ed1b = zombie;
  var_1888b050d443f1de = structcopy(namespace_dba99780c141b678::function_f5d5ec8b4b8a5e33());
  var_1888b050d443f1de.var_70bbf852ea79c4ba = 1;
  var_1888b050d443f1de.var_1607b7a6b428ada = 1.5;
  var_1888b050d443f1de.var_64bf2bd1792ae381 = 500;
  var_1888b050d443f1de.var_fd259abce3ad9187 = 1;
  var_1888b050d443f1de.var_6fa394937ac3d679 = 60;
  var_1888b050d443f1de.var_b8e14f53324dd439 = 0;
  var_1888b050d443f1de.var_ab36bebeec5276c8 = 12;
  var_1888b050d443f1de.var_ce34a824babdb06f = 0.1;
  var_1888b050d443f1de.var_3e9991a985d1c362 = 1;
  level thread namespace_dba99780c141b678::function_f813e384d8ce67ae(var_1888b050d443f1de);
}

function private function_751bc067c6677fbe() {
  var_670be06fda347b95 = [];
  triggers = getnoentvolumearray("s2_wave", #targetname);

  foreach(trigger in triggers) {
    trigger triggerdisable();

    if(trigger.target) {
      trigger.next = getnoentvolumearray(trigger.target, #targetname)[0];
      trigger.next triggerdisable();
    }

    var_670be06fda347b95[trigger.script_noteworthy] = trigger;
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c5c2efbb9484c026", var_670be06fda347b95);
}

function private function_24fc564aab4472cd() {
  level.var_bec6e63e32140b38 = [];
  triggers = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c5c2efbb9484c026");

  foreach(trigger in triggers) {
    trigger thread function_86c971bd993626d();
  }
}

function private function_86c971bd993626d() {
  level endon(#"game_ended");
  level endon(#"mq_rp_step_06_b");
  self triggerenable();

  for(;;) {
    self waittill(#"trigger", player);

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_5f0d13d89557bbb5")) {
      HOLDER = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5f0d13d89557bbb5");

      if(HOLDER == player) {
        break;
      }
    }
  }

  self triggerdisable();
  var_4ecc92dd518a67b6 = [zone_manager::function_14488b22d0abde53("zone_shipyard"), zone_manager::function_14488b22d0abde53("zone_shipyard_warehouse"), zone_manager::function_14488b22d0abde53("zone_shipyard_warehouse_2"), zone_manager::function_14488b22d0abde53("zone_shipyard_shore")];
  zone_downtown = [zone_manager::function_14488b22d0abde53("zone_downtown_middle_street"), zone_manager::function_14488b22d0abde53("zone_downtown_building"), zone_manager::function_14488b22d0abde53("zone_downtown"), zone_manager::function_14488b22d0abde53("zone_downtown_north_street")];
  zone_foundry = [zone_manager::function_14488b22d0abde53("zone_foundry_factory"), zone_manager::function_14488b22d0abde53("zone_foundry_office"), zone_manager::function_14488b22d0abde53("zone_foundry_middle")];
  var_ade369d58778b85 = [zone_manager::function_14488b22d0abde53("zone_village")];
  zone_bridge = [zone_manager::function_14488b22d0abde53("zone_bridge"), zone_manager::function_14488b22d0abde53("zone_bridge_2")];
  var_75398dcf94ddcdad = ["bridge": zone_bridge, "market": var_ade369d58778b85, "foundry": zone_foundry, "downtown": zone_downtown, "dock": var_4ecc92dd518a67b6];

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_b364a320004f626c = zm_round_logic::function_c00961f92fc28240();
  } else {
    var_b364a320004f626c = 20;
  }

  switch (self.script_noteworthy) {
    case #"hash_2c5efc9850d0cbb5":
    case #"hash_3d2f4fa412dd2fd1":
    case #"hash_4bd0decdac3b520a":
    case #"hash_f95a380a057d02fa":
      params = {
        #aitypes: [{
          #type: "zombie_base", #weight: 5
        }, {
          #type: "zombie_base_armored_light", #weight: 45
        }, {
          #type: "zombie_base_armored_heavy", #weight: 50
        }], #var_88cfec949544ba31: "sprint", #var_55b4820aa585b4f0: 15, #var_aad97459ddb147b7: 15, #var_98f23c369371e8ec: 0, #var_1e899b25f3766233: 0, #var_d346909023f61570: var_b364a320004f626c, #var_b364a320004f626c: var_b364a320004f626c, #var_5b9a86092022ff31: var_75398dcf94ddcdad[self.script_noteworthy], #name: "wave_" + self.script_noteworthy
      };
      break;
    case #"hash_bd09950854d77c70":
      if(namespace_e495dd30b8e3f508::function_af18f666095ad854("wave_bridge")) {
        return;
      }

      params = {
        #var_17701b6cda5a0d3a: "zombie_base_luna", #var_88cfec949544ba31: "sprint", #var_55b4820aa585b4f0: 20, #var_aad97459ddb147b7: 20, #var_98f23c369371e8ec: 0, #var_1e899b25f3766233: 0, #var_d346909023f61570: var_b364a320004f626c, #var_b364a320004f626c: var_b364a320004f626c, #var_5b9a86092022ff31: var_75398dcf94ddcdad[self.script_noteworthy], #name: "wave_" + self.script_noteworthy
      };
      break;
    default:
      assertmsg("<dev string:x1d6>" + self.script_noteworthy);
      return;
  }

  if(params) {
    level thread function_5e542c5ed5aeed28();
    level thread namespace_e495dd30b8e3f508::function_901a247a61053ba6(params);
    level.var_bec6e63e32140b38[level.var_bec6e63e32140b38.size] = params.name;
  }

  if(self.next) {
    self.next thread function_86c971bd993626d();
  }
}

function private function_1c0355b78505bafc(params) {
  return false;
}

function private function_5e542c5ed5aeed28() {
  foreach(var_c57d12d45b1e4707 in level.var_bec6e63e32140b38) {
    level thread namespace_e495dd30b8e3f508::function_19389ef61ee729d0(var_c57d12d45b1e4707);
  }

  level.var_bec6e63e32140b38 = [];
}

function function_d346cae134470c46() {}

function private function_41e1c6b415e22382(Crouching) {
  level endon(#"game_ended");
  level endon(#"hash_cb28b615b2767f31");
  level endon(#"mq_rp_step_06_b");
  self endon(#"death_or_disconnect");
  self endon(#"hash_1ba604c2b3e987af");

  while(true) {
    utility::waittill_any_return("playing_game_over_scene", "drop_canister_check");

    if(!isalive(self)) {
      break;
    }

    if(self isonascender() || !self isonground() || self isonladder() || self isjumping() || self ishighjumping()) {
      continue;
    }

    break;
  }

  function_396d0ff4948a4fb();
}

function private function_d4eaa984649d5e80(var_e6086e82698d92a5) {
  self notify(#"hash_2d7b6e1bbe2e7cf2");
  self endon(#"hash_2d7b6e1bbe2e7cf2");
  level endon(#"game_ended");
  level endon(#"hash_cb28b615b2767f31");
  level endon(#"mq_rp_step_06_b");
  self endon(#"hash_1ba604c2b3e987af");
  utility::waittill_any("death_or_disconnect", "last_stand_enter");
  function_396d0ff4948a4fb();
}

function private function_29547d84c15e6771(var_e6086e82698d92a5) {
  self notify(#"hash_5c9d0fd9e07b42c6");
  self endon(#"hash_5c9d0fd9e07b42c6");
  self endon(#"death_or_disconnect");
  self endon(#"hash_1ba604c2b3e987af");
  level endon(#"game_ended");
  level endon(#"hash_cb28b615b2767f31");
  level endon(#"mq_rp_step_06_b");

  while(true) {
    wait level.var_b547902c5dc4bf22.var_227ff7a81d6823c;
    self earthquakeforplayer(0.2, 0.5, self.origin, 100);

    if(self.health <= 25) {
      function_396d0ff4948a4fb();
      return;
    }

    self dodamage(level.var_b547902c5dc4bf22.var_f4bfa6e5700e9251, self.origin, self, undefined, undefined, level.weaponnone, undefined, undefined, 2);
  }
}

function function_396d0ff4948a4fb() {
  origin = (self.origin ?? self.savedsegmentposition) + (0, 0, 10);
  var_e6086e82698d92a5 = self.var_541ad04764e273e5.type == "zmloot_sat_locust_quest_jerry_charged";
  item_type = var_e6086e82698d92a5 ? % "zmloot_sat_locust_quest_jerry_charged" : % "zmloot_sat_locust_quest_jerry";
  params = {
    #spawntype: #"hash_c604389cbd8cab64", #fromangles: undefined, #fromorigin: origin, #asset: item_type
  };
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  item setscriptablepartstate(#"objective", #"enabled");
  quest_ref = var_e6086e82698d92a5 ? #"hash_8c446a7ac3c0792a" : #"hash_f28be2826848a39b";

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(quest_ref)) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(quest_ref, item);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(quest_ref, item);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    if(!utility::flag("mq_rp_step_04_b") && utility::flag("mq_rp_step_04_a")) {
      utility::flag_clear("mq_rp_step_04_a");
    } else if(!utility::flag("mq_rp_step_06_b") && utility::flag("mq_rp_step_06_a")) {
      utility::flag_clear("mq_rp_step_06_a");
    }

    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  function_17ac1c25a68d440b(var_e6086e82698d92a5);
}

function private function_17ac1c25a68d440b(var_e6086e82698d92a5) {
  if(self.var_d7fbedfc8f873323) {
    self.var_d7fbedfc8f873323 delete();
  }

  if(self.var_541ad04764e273e5) {
    self.var_541ad04764e273e5 freescriptable();
  }

  var_566887de7f4205e5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");

  if(var_566887de7f4205e5 && isPlayer(self)) {
    var_566887de7f4205e5 disablescriptableplayeruse(self);
  }

  if(isalive(self)) {
    function_fd496e480785b95f();
    self notify(#"hash_1ba604c2b3e987af");
  }
}

function private function_fd496e480785b95f(var_e6086e82698d92a5 = 0) {
  idx = var_e6086e82698d92a5 ? 12 : 11;
  self setclientomnvar("ui_hud_carried_item_index", idx);
  self setclientomnvar("ui_hud_carried_item_count", 0);
  self notifyonplayercommandremove("drop_canister_check", "+stance");
  self notifyonplayercommandremove("drop_canister_check", "+prone");
  self notifyonplayercommandremove("drop_canister_check", "+movedown");
  val::reset_all("holding_power_source");
  self.var_55d09c5e6dd5f1e2 = 0;
}

function private function_7d6d633ab952c4d7(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread zm_quest::function_af20f0024f68affb(1);
    level thread zm_round_spawning::function_b1aacaee86092345(1, "main_quest_pause_spawning");
  }

  level thread function_c8ec93a21f70310f();
  utility::flag_wait("mq_rp_step_07");
}

function private function_60062548e78b7d3c(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rp_step_07");
  }

  head = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5c17d005f778f8dc");

  if(head.var_7296f29e96845847) {
    head thread function_e5c42715c341163e(1);
  }

  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_59d80432a1a3fdb9");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_cf19809092486e9a");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_5022ddc41c96cfc3");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_7faaa387e08730fe");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_1cf4ba6e1d1f2feb");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_5e5df2681a5150ee");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_f86db8d0731c8833");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    level thread zm_round_spawning::function_b1aacaee86092345(0, "main_quest_pause_spawning");
  }

  utility::flag_set("mq_rp_core");
  level thread namespace_e495dd30b8e3f508::function_f21a15d97f7a2fef(#"hash_1cf6abe19aa81d01");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  level callback::remove(#"hash_462433e659e82d48", &function_1c0355b78505bafc);
  utility::flag_clear("safe_area_disabled");
  utility::flag_clear("start_robot_power");
  level callback::remove(#"hash_525068440908e3dc", &function_edd2d96ac8f88b88);
  profilestop();
}

function private function_3925ba161b714563() {
  head = getEnt("robot_head", #targetname);
  var_88d65a928f1cba31 = getEnt("robot_head_lm_clip", #targetname);
  head.visor = getEnt("robot_visor", #targetname);
  head.visor.frame = getEnt("robot_visor_frame", #targetname);
  head.visor.frame linkTo(head);

  if(isDefined(var_88d65a928f1cba31)) {
    var_88d65a928f1cba31 linkTo(head);
  }

  head.starting_origin = head.origin;
  head.starting_angles = head.angles;
  head.var_7f7a59c9f2197bd4 = head.origin + (-28, 24, 0);
  head.var_5223363f8ce53256 = head.angles + (0, -58.5, 0);
  head.visor.starting_origin = head.visor.origin;
  head.visor.starting_angles = head.visor.angles;
  head.visor.var_7f7a59c9f2197bd4 = head.visor.origin + (0, 0, -84);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_5c17d005f778f8dc", head);
  function_f194716904f0e1ea();
  function_c5cf5110c4824d3c();
}

function private function_f194716904f0e1ea() {
  utility::add_fx("pops_tractor_beam", "vfx_sat_levels_zm_locust_robot_tractor_blackhole_looping");
  pops_wrist = getEnt("pops_wrist", "targetname");
  pops_wrist.starting_origin = pops_wrist.origin;
  pops_wrist.starting_angles = pops_wrist.angles;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"pops_wrist", pops_wrist);
  pops_arm = getEnt("pops_arm", "targetname");
  pops_arm.starting_origin = pops_arm.origin;
  pops_arm.starting_angles = pops_arm.angles;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"pops_arm", pops_arm);
  pops_wrist linkTo(pops_arm);
  var_eb878896026dc491 = pops_wrist gettagorigin("tag_fx");
  var_8352704bb23fc519 = spawnscriptable(%"sat_zm_prop_seymour", var_eb878896026dc491, pops_wrist gettagangles("tag_fx"));
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_cf19809092486e9a", var_8352704bb23fc519);
}

function private function_c5cf5110c4824d3c(var_4ae2d4af78eaca1f = 1) {
  utility::add_fx("virgil_impact", "vfx_sat_zm_locust_virgil_fight_impact_body");
  var_e9c3c1dfaddba7a6 = utility::getStruct("mqpo_po_be_st");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_7faaa387e08730fe", var_e9c3c1dfaddba7a6);
  beam_end = utility::getStruct("mqpo_po_be_en");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_1cf4ba6e1d1f2feb", beam_end);

  if(var_4ae2d4af78eaca1f) {
    utility::add_fx("pops_beam", "vfx_sat_levels_zm_locust_robot_eye_beam_1");
  }

  var_27ac8cdd50ce3359 = utility::getStruct("mqpo_po_he_fx");
  scriptable = spawnscriptable(%"sat_zm_pops_head_fx", var_27ac8cdd50ce3359.origin, var_27ac8cdd50ce3359.angles);

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_cb1438cc2faf190c")) {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_cb1438cc2faf190c", scriptable);
  }
}

function private function_c8ec93a21f70310f() {
  level endon(#"game_ended", #"mq_rp_step_07");

  level endon(#"hash_886292d0f37ff45b");

  if(level.var_6781718da4f78d1c.state != 2) {
    zm_quest::function_823ee6000b6e1947(zm_round_logic::function_c00961f92fc28240());
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_8f863ac9524d8ddd")) {
    var_780999056e00e677 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8f863ac9524d8ddd");

    foreach(light in var_780999056e00e677) {
      light setscriptablepartstate(light function_84ad2f70189ee7c3(), #"off");
    }
  }

  function_9a49816744c87b8b();
  function_e3ad6e75ba84f9f2();
  function_95950b29f03d76b1();
  function_c7a2d48b783373e();

  level notify(#"hash_d8394acb035ff3c7");
}

function private function_9a49816744c87b8b() {
  utility::flag_set("safe_area_disabled");
  alive_players = utility::get_alive_players(0);
  utility::array_thread(alive_players, &function_c7426ff596c82056);
  utility::flag_set("start_robot_power");
}

function private function_c7426ff596c82056() {
  self endon(#"disconnect");
  zone = zone_manager::get_current_zone();

  if(self.var_420915a121e1cc41 || zone.zone_name == "zone_robot_head") {
    if(utility::ent_flag("fasttravel_done")) {
      utility::ent_flag_wait("fasttravel_done");
    }

    self notify(#"hash_544a6aa7b92eaeb5", 1);
  }
}

function private function_e3ad6e75ba84f9f2() {
  level endon(#"game_ended", #"mq_rp_step_07");

  level endon(#"hash_886292d0f37ff45b");

  pops_wrist = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"pops_wrist");
  pops_arm = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"pops_arm");
  var_4f4b64594f55ca94 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_59d80432a1a3fdb9");
  var_26835cda1e4b4b28 = utility::spawn_model("tag_origin", var_4f4b64594f55ca94.origin, var_4f4b64594f55ca94.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_5e5df2681a5150ee", var_26835cda1e4b4b28);
  var_4f4b64594f55ca94 utility::scriptable_setparententity(var_26835cda1e4b4b28);
  pops_arm rotateTo((48.3309, 342.009, -51.3428), 10, 1, 5.5);
  earthquake(0.25, 1.25, pops_arm.origin, 5000);
  pops_arm setscriptablepartstate(#"sat_zm_pops_arm", #"move");
  wait 10;
  pops_arm setscriptablepartstate(#"sat_zm_pops_arm", #"move_stop");
  pops_wrist unlink();
  pops_wrist rotateroll(5000, 15, 7.5, 3);
  earthquake(0.25, 1.25, pops_arm.origin, 5000);
  pops_wrist setscriptablepartstate(#"sat_zm_pops_wrist", #"spin");
  wait 1.5;
  var_26835cda1e4b4b28 moveTo(pops_wrist gettagorigin("tag_fx"), 10, 2.5);
  var_26835cda1e4b4b28 rotateby((randomintrange(180, 720), randomintrange(180, 720), randomintrange(180, 720)), 10);
  var_8352704bb23fc519 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cf19809092486e9a");
  var_8352704bb23fc519.origin = pops_wrist gettagorigin("tag_fx") - (0, 0, 50);
  var_8352704bb23fc519 setscriptablepartstate(#"fx", #"hash_cf19809092486e9a");
  level thread function_ee51e73623a3aa13();
  wait 10;
  var_8352704bb23fc519 setscriptablepartstate(#"fx", #"hash_45ecbcaa275c3287");
  var_4f4b64594f55ca94 setscriptablepartstate(#"body", #"disabled");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_5e5df2681a5150ee");
  level thread function_503b251c1cc7e118(pops_wrist, pops_arm);
}

function private function_503b251c1cc7e118(pops_wrist, pops_arm) {
  pops_wrist waittill(#"rotatedone");
  pops_wrist setscriptablepartstate(#"sat_zm_pops_wrist", #"hash_c137a5655c3821ea");
  pops_wrist linkTo(pops_arm, "tag_origin");
  pops_arm rotateTo(pops_arm.starting_angles, 20, 10, 6);
  earthquake(0.25, 1.25, pops_arm.origin, 5000);
  pops_arm setscriptablepartstate(#"sat_zm_pops_arm", #"move");
  wait 20;
  pops_arm setscriptablepartstate(#"sat_zm_pops_arm", #"move_stop");
}

function private function_95950b29f03d76b1() {
  level endon(#"game_ended", #"mq_rp_step_07");

  level endon(#"hash_886292d0f37ff45b");

  function_9a49816744c87b8b();
  head = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5c17d005f778f8dc");
  var_e9c3c1dfaddba7a6 = utility::spawn_model(%"sat_zm_pops_beam_start", head.visor.origin - (0, 0, 64) + anglestoright(head.visor.angles) * 200, head.visor.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_ee5245fd715eee95", var_e9c3c1dfaddba7a6);
  var_e9c3c1dfaddba7a6 linkTo(head);
  head.visor moveTo(head.visor.var_7f7a59c9f2197bd4, 4);
  head.visor setscriptablepartstate(head.visor function_84ad2f70189ee7c3(), #"move");
  head.visor waittill(#"movedone");
  head.visor setscriptablepartstate(head.visor function_84ad2f70189ee7c3(), #"move_stop");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_cb1438cc2faf190c")) {
    scriptable = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cb1438cc2faf190c");
    scriptable setscriptablepartstate(#"sat_zm_pops_head_fx", #"close");
  }

  activateworldevent("we_sat_zm_visor");
  head.visor linkTo(head);
  head function_e5c42715c341163e();
}

function private function_e5c42715c341163e(reversed = 0) {
  self setscriptablepartstate(#"effects", #"rotate");

  if(!reversed) {
    self moveTo(self.var_7f7a59c9f2197bd4, 3, 3);
    wait 0.5;
    self rotateTo(self.var_5223363f8ce53256, 3, 1.5, 1.5);
    self waittill(#"rotatedone");
    self.var_7296f29e96845847 = 1;
  } else {
    self moveTo(self.starting_origin, 6, 6);
    wait 0.5;
    self rotateTo(self.starting_angles, 6, 3, 3);
    self waittill(#"rotatedone");
    self.var_7296f29e96845847 = 0;

    if(level.var_852fbcfb34ffb03f.var_bb102070fd93569e && namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_8f863ac9524d8ddd")) {
      var_780999056e00e677 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8f863ac9524d8ddd");

      foreach(light in var_780999056e00e677) {
        light setscriptablepartstate(light function_84ad2f70189ee7c3(), #"on");
      }
    }
  }

  self setscriptablepartstate(#"effects", #"rotate_stop");
}

function private function_ee51e73623a3aa13() {
  function_ad915db840c90fb3(1023, 2, 10);
  wait 5.6;
  scene_struct = utility::getStruct("virgil_power_react_scene");
  scene_struct thread scene::play();
  function_ad915db840c90fb3(1023, 1, 10);
  wait 0.1;
  [var_7e4ab9184003381] = scene_struct scene::get_entities();

  if(isDefined(var_7e4ab9184003381)) {
    var_7e4ab9184003381.var_60c99a09945a608e = 1;
    var_7e4ab9184003381 thread dialogue::say_self("dx_zm_lomn_2rrl_sslo_ml3drar2");
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_902a769e04a661fc", var_7e4ab9184003381);
  }
}

function private function_c7a2d48b783373e() {
  level endon(#"game_ended", #"mq_rp_step_07");

  level endon(#"hash_886292d0f37ff45b");

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_902a769e04a661fc")) {
    return;
  }

  head = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5c17d005f778f8dc");
  var_7e4ab9184003381 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_902a769e04a661fc");
  var_e9c3c1dfaddba7a6 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ee5245fd715eee95");
  var_e9c3c1dfaddba7a6 forcenetfieldhighlod(1);
  namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_7faaa387e08730fe", var_e9c3c1dfaddba7a6);
  var_a5b121e06aeeec2a = var_7e4ab9184003381 gettagorigin("tag_r_chest") + anglesToForward(var_7e4ab9184003381.angles) * 800;
  var_9d0c030d8933a994 = var_7e4ab9184003381 gettagangles("tag_r_chest");
  beam_end = utility::spawn_model(%"sat_zm_pops_beam_end", var_a5b121e06aeeec2a, var_9d0c030d8933a994);
  beam_end linkTo(var_7e4ab9184003381, "tag_r_chest");
  beam_end forcenetfieldhighlod(1);
  namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_1cf4ba6e1d1f2feb", beam_end);
  var_e9c3c1dfaddba7a6 setscriptablepartstate(#"sat_zm_pops_beam_start", #"start");
  wait 2;
  var_e9c3c1dfaddba7a6 setscriptablepartstate(#"sat_zm_pops_beam_start", #"beam");
  beam = playfxontagsbetweenclients(utility::getfx("pops_beam"), var_e9c3c1dfaddba7a6, "tag_origin", beam_end, "tag_origin");
  beam forcenetfieldhighlod(1);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"pops_beam", beam);
  beam_end setscriptablepartstate(#"sat_zm_pops_beam_end", #"start");
  wait 1.5;
  earthquake(0.5, 0.85, var_7e4ab9184003381.origin, 10000);
  playFX(utility::getfx("virgil_impact"), var_a5b121e06aeeec2a);
  wait 1.5;
  function_ad915db840c90fb3(1023, 2, 15);
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"pops_beam");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_7faaa387e08730fe");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_1cf4ba6e1d1f2feb");
  wait 15;

  if(!level.var_4159545922f4388a) {
    function_ad915db840c90fb3(1023, 1, 15);
  }

  utility::flag_set("mq_rp_step_07");
}

function __debug() {}

function private debug_init() {
  setdvarifuninitialized(@ "hash_7033f7032201c86e", 0, 0, 100);
  setdvarifuninitialized(@ "hash_3e5d6926b9b7aa1b", 18, 18, 30);
  zm_quest::function_bc99f123a684344f(#"hash_7b26a8bb39d7312");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ed>", "<dev string:x205>", &function_21988422556ff49);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x217>", "<dev string:x225>", &function_eb172da5c2231b46);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x23c>", "<dev string:x24b>", &function_96d93644d77ecd22);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x263>", "<dev string:x27a>", &function_788c86f804dff54c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x291>", "<dev string:x2a6>", &function_91e4f5aa6dc3a06b);
  zm_quest::function_c1400a2f4670c23f();
  zm_quest::function_1b5b11caffa04d9a(#"hash_7b26a8bb39d7312", #"hash_b3d121d0de8f3ce");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2bb>", "<dev string:x2cc>", &function_d46cdc1c972749fc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2e6>", "<dev string:x2f9>", &function_bf73c635dbf71a76);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x30e>", "<dev string:x327>", &function_155ca5d49901eddf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x343>", "<dev string:x364>", &function_ab748ee65122c129);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x388>", "<dev string:x39c>", &function_f7e66a3c9c6ad057);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b9>", "<dev string:x3ca>", &function_9cbc3cbb1e8b12af);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e3>", "<dev string:x409>", &function_c2f7141c084938b6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x422>", "<dev string:x444>", &function_ad848b7951768af2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x461>", "<dev string:x47e>", &function_4eba458f2803882e);
  devgui::function_cd4e263c1f3018ae("<dev string:x496>", "<dev string:x4b6>", &function_7ffcca828e68683c);
  devgui::function_cd4e263c1f3018ae("<dev string:x4d3>", "<dev string:x4f3>", &function_7ffcca828e68683c);
  devgui::function_cd4e263c1f3018ae("<dev string:x511>", "<dev string:x533>", &function_7ffcca828e68683c);
  devgui::function_cd4e263c1f3018ae("<dev string:x550>", "<dev string:x57b>", &function_1ee8285b09fbc986);
  devgui::function_cd4e263c1f3018ae("<dev string:x599>", "<dev string:x5bd>", &function_1ee8285b09fbc986);
  devgui::function_cd4e263c1f3018ae("<dev string:x5db>", "<dev string:x5f8>", &function_41745c85d3d2a5d8);
  devgui::function_cd4e263c1f3018ae("<dev string:x614>", "<dev string:x632>", &function_41745c85d3d2a5d8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x64e>", "<dev string:x66d>", &function_1194ad6ca0c54d0f);
  zm_quest::function_c1400a2f4670c23f();
  zm_quest::function_1b5b11caffa04d9a(#"hash_7b26a8bb39d7312", #"hash_b3d131d0de8f581");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x68e>", "<dev string:x698>", &function_1d7b95662c80a157);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6ab>", "<dev string:x6b4>", &function_c0ca53413779f1ce);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6c6>", "<dev string:x6d8>", &function_b8c990f327c6d506);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6eb>", "<dev string:x6fe>", &function_f166bef3cef6bcac);
  devgui::function_cd4e263c1f3018ae("<dev string:x712>", "<dev string:x727>", &function_190db8adfb451183);
  devgui::function_cd4e263c1f3018ae("<dev string:x73d>", "<dev string:x750>", &function_190db8adfb451183);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x764>", "<dev string:x771>", &function_c38fa7eee8880da6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x787>", "<dev string:x796>", &function_85a80d44c4570ba3);
  zm_quest::function_c1400a2f4670c23f();
  zm_quest::function_1b5b11caffa04d9a(#"hash_7b26a8bb39d7312", #"rod_puzzle");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7a9>", "<dev string:x7bc>", &function_108c8ea1ca49ba2a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7d8>", "<dev string:x7ee>", &function_f1c5fde3e80edd5c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x80d>", "<dev string:x818>", &function_b8f85b6986180876);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x82c>", "<dev string:x847>", &function_4a211b052f54d12b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x85e>", "<dev string:x87e>", &function_6296f70ca834a198);
  devgui::function_cd4e263c1f3018ae("<dev string:x896>", "<dev string:x8b5>" + "<dev string:x8cb>", &function_77344c8839c2236e);
  devgui::function_cd4e263c1f3018ae("<dev string:x8e8>", "<dev string:x8b5>" + "<dev string:x909>", &function_77344c8839c2236e);
  devgui::function_cd4e263c1f3018ae("<dev string:x928>", "<dev string:x8b5>" + "<dev string:x949>", &function_77344c8839c2236e);
  devgui::function_cd4e263c1f3018ae("<dev string:x968>", "<dev string:x8b5>" + "<dev string:x98a>", &function_77344c8839c2236e);
  devgui::function_cd4e263c1f3018ae("<dev string:x9aa>", "<dev string:x8b5>" + "<dev string:x9d1>", &function_77344c8839c2236e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9f2>", "<dev string:xa11>", &function_1b1065c16ac84788);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa2a>", "<dev string:xa39>", &function_5541678fb80fa98b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa4e>", "<dev string:xa66>", &function_e385a3e87da79847);
  devgui::function_581b7f2e243b8ae4("<dev string:xa85>", "<dev string:xa90>");
  devgui::function_581b7f2e243b8ae4("<dev string:xaa7>", "<dev string:xab8>");
  zm_quest::function_c1400a2f4670c23f();
  zm_quest::function_1b5b11caffa04d9a(#"hash_7b26a8bb39d7312", #"hash_3e9d758a18b0b49");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xad5>", "<dev string:xaec>", &function_1128542591dc3841);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb02>", "<dev string:xb19>", &function_24ffe92e975b8952);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb2f>", "<dev string:xb41>", &function_503ed5e0c39168b1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb5c>", "<dev string:xb6d>", &function_4142013065dc36f4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb87>", "<dev string:xb93>", &function_3f0ae097b60e004a);
  devgui::function_cd4e263c1f3018ae("<dev string:xba8>", "<dev string:xbc0>", &function_51d2e44d434f31a0);
  devgui::function_cd4e263c1f3018ae("<dev string:xbd7>", "<dev string:xbec>", &function_51d2e44d434f31a0);
  zm_quest::function_c1400a2f4670c23f();
  zm_quest::function_1b5b11caffa04d9a(#"hash_7b26a8bb39d7312", #"hash_24e1dca01905cb12");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc03>", "<dev string:xc16>", &function_fc37664e35a5edd4);
  zm_quest::function_c1400a2f4670c23f();
  zm_quest::function_1b5b11caffa04d9a(#"hash_7b26a8bb39d7312", #"laser_shadowsmith");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc32>", "<dev string:xc40>", &function_6c2612c03a77c060);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc52>", "<dev string:xc5e>", &function_92d3b97ce0326794);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc73>", "<dev string:xc80>", &function_e24045bd25214a8d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc96>", "<dev string:xca1>", &function_954e53f283a692ee);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_21988422556ff49() {
  zm_utility::open_sesame();
  var_3fb6e6959465a40a = [#"hash_b92f39da6a91c324", #"hash_709d77ab2b2005c5", #"hash_d1612ed5d50da819"];

  foreach(quest in var_3fb6e6959465a40a) {
    if(!zm_quest::function_99235977fdf12feb(quest)) {
      zm_quest = zm_quest::get_quest(quest);

      foreach(step in zm_quest.steps) {
        zm_quest::function_e65609834444650c(step);
      }
    }
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_b1a14dcb967831f6 = zm_quest::function_878e500f7d327f32(#"hash_7b26a8bb39d7312", #"hash_b3d111d0de8f21b");
    zm_quest::function_e65609834444650c(var_b1a14dcb967831f6);
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_eb172da5c2231b46() {
  if(level.Workshop.var_dc0780f0afb99f02 == 1) {
    zm_quest::function_4eefe6de31f5ddab(#"hash_7b26a8bb39d7312", #"hash_4ec65442916e1335", 1);
    zone_manager::function_b59ce32b3b1a7b17("<dev string:xcb5>", 1);
    function_7c842144eda3ced9();
    utility::flag_set("<dev string:xcd4>");
    function_8183f0813f98518();
  }

  if(level.Workshop.door_is_open == 0) {
    level.Workshop.door function_241e716c3aa1e0fc();
  }
}

function private function_96d93644d77ecd22() {
  if(level.Workshop.var_dc0780f0afb99f02 == 0) {
    function_8988a032e94395d4();
  }

  if(level.Workshop.door_is_open == 1) {
    level.Workshop.door function_241e716c3aa1e0fc(0);
  }
}

function private function_788c86f804dff54c() {
  if(level.Workshop.var_dc0780f0afb99f02 == 1) {
    function_8183f0813f98518();
    return;
  }

  function_8988a032e94395d4();
}

function private function_91e4f5aa6dc3a06b() {
  level.Workshop.door function_241e716c3aa1e0fc(!level.Workshop.door_is_open);
}

function function_6296f70ca834a198() {
  var_64af1e1812c901b9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7ecfedc2a3d24b60");
  var_a105bd02057ca8ec = undefined;

  foreach(slot in var_64af1e1812c901b9.var_6ded2c88d12cb997) {
    if(!slot.var_b71fe93f69521a61) {
      var_a105bd02057ca8ec = slot;
      break;
    }
  }

  if(!var_a105bd02057ca8ec) {
    iprintlnbold("<dev string:xce2>");
    return;
  }

  var_68d61dc655636fcd = arrayrandomize(level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2);
  var_562b3358d90c58c = utility::array_random(var_68d61dc655636fcd);
  var_a105bd02057ca8ec.var_b71fe93f69521a61 = var_562b3358d90c58c.var_b71fe93f69521a61;
  var_a105bd02057ca8ec.var_b71fe93f69521a61.origin = var_a105bd02057ca8ec.origin + (0, 0, 1);
  var_562b3358d90c58c.var_b71fe93f69521a61 = undefined;
  level.var_b547902c5dc4bf22.claw_machine.var_c680c886cc22b5c2--;
  level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2 = arrayremove(level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2, var_562b3358d90c58c);
  function_86ad03dce76c8f74();
}

function function_4a211b052f54d12b() {
  var_5b97b50c86da0526 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_98203b6a90620cc7");
  var_64af1e1812c901b9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7ecfedc2a3d24b60");
  var_562b3358d90c58c = undefined;

  foreach(slot in var_64af1e1812c901b9.var_6ded2c88d12cb997) {
    if(slot.var_b71fe93f69521a61 && slot.var_b71fe93f69521a61.Uranium) {
      var_562b3358d90c58c = slot;
      break;
    }
  }

  if(!var_562b3358d90c58c) {
    iprintlnbold("<dev string:xd0c>");
    return;
  }

  var_c2587ec992c17afc = arrayrandomize(var_5b97b50c86da0526.var_6ded2c88d12cb997);

  foreach(slot in var_c2587ec992c17afc) {
    if(!slot.var_b71fe93f69521a61) {
      var_724038b5ec0570ad = slot;
      break;
    }
  }

  var_724038b5ec0570ad.var_b71fe93f69521a61 = var_562b3358d90c58c.var_b71fe93f69521a61;
  var_724038b5ec0570ad.var_b71fe93f69521a61.origin = var_724038b5ec0570ad.var_61d8a47043c4a79f.origin;
  var_562b3358d90c58c.var_b71fe93f69521a61 = undefined;
  level.var_b547902c5dc4bf22.claw_machine.var_c680c886cc22b5c2++;

  if(!isDefined(level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2)) {
    level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2 = [];
  }

  level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2[level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2.size] = var_724038b5ec0570ad;
  function_c675dbd0b1c5a363();
}

function function_b8f85b6986180876() {
  function_876a84e86318f160();
  var_5b97b50c86da0526 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_98203b6a90620cc7");
  var_64af1e1812c901b9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7ecfedc2a3d24b60");
  var_514041e713ec83b5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4e457e4c2b32b568");

  foreach(slot in var_5b97b50c86da0526.var_6ded2c88d12cb997) {
    if(slot.var_b71fe93f69521a61) {
      if(isent(slot.var_b71fe93f69521a61)) {
        slot.var_b71fe93f69521a61 delete();
        continue;
      }

      slot.var_b71fe93f69521a61 freescriptable();
    }
  }

  foreach(slot in var_64af1e1812c901b9.var_6ded2c88d12cb997) {
    if(slot.var_b71fe93f69521a61) {
      if(isent(slot.var_b71fe93f69521a61)) {
        slot.var_b71fe93f69521a61 delete();
        continue;
      }

      slot.var_b71fe93f69521a61 freescriptable();
    }
  }

  var_e7fc86f6f246c782 = var_514041e713ec83b5.var_90126c8b3bc5c34;
  level.var_b547902c5dc4bf22.claw_machine.var_d7090ddafafb33c2 = [];
  level.var_b547902c5dc4bf22.claw_machine.var_f5ab1ea9f752785c = [];
  var_5b97b50c86da0526 = undefined;
  namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_673ab82d0135347e");
  namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_98203b6a90620cc7");
  namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_7ecfedc2a3d24b60");
  namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_ad506315f4b635f0");
  level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 = 3;
  function_9e2e68fbafa18958();
  function_7c842144eda3ced9();
  function_cbf00b4902a27c8b();
  var_514041e713ec83b5.var_c208d7a14518756c = var_e7fc86f6f246c782.row;
  var_514041e713ec83b5.var_7189640ac1767a12 = var_e7fc86f6f246c782.column;
  var_514041e713ec83b5.var_90126c8b3bc5c34 = var_e7fc86f6f246c782;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_ad506315f4b635f0", level.player);
}

function function_108c8ea1ca49ba2a() {
  if(level.var_b547902c5dc4bf22.var_a7b2f674cdb85cb1) {
    level.var_b547902c5dc4bf22.var_a7b2f674cdb85cb1 = 0;
    namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_673ab82d0135347e") namespace_e495dd30b8e3f508::function_d45a8a402f34aabd(level.player);
    return;
  }

  level.player thread function_8f5a48f6b3ecb5fe();
}

function function_f1c5fde3e80edd5c() {
  if(level.var_b547902c5dc4bf22.var_c8bf3d6e193e19cd) {
    level.var_b547902c5dc4bf22.var_c8bf3d6e193e19cd = 0;
    level notify(#"hash_e19020fa9c92299b");
    return;
  }

  level.var_b547902c5dc4bf22.var_c8bf3d6e193e19cd = 1;
  var_5b97b50c86da0526 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_98203b6a90620cc7");

  foreach(slot in var_5b97b50c86da0526.var_6ded2c88d12cb997) {
    switch (slot.row) {
      case 0:
        var_c0f563216001d7a = (0, 1, 0);
        break;
      case 1:
        var_c0f563216001d7a = (0, 0, 1);
        break;
      case 2:
        var_c0f563216001d7a = (1, 0, 0);
        break;
      case 3:
        var_c0f563216001d7a = (1, 1, 0);
        break;
      default:
        break;
    }

    switch (slot.column) {
      case 0:
        var_cc3810e93ebf3e64 = (0, 1, 0);
        break;
      case 1:
        var_cc3810e93ebf3e64 = (0, 0, 1);
        break;
      case 2:
        var_cc3810e93ebf3e64 = (1, 0, 0);
        break;
      case 3:
        var_cc3810e93ebf3e64 = (1, 1, 0);
        break;
      default:
        break;
    }

    debug::sphere(slot, 2, var_c0f563216001d7a, undefined, "<dev string:xd2b>");
    debug::sphere(slot, 1, var_cc3810e93ebf3e64, undefined, "<dev string:xd2b>");
  }
}

function private function_d46cdc1c972749fc() {
  namespace_e80b62c27f88cd32::function_8f1d8bfc8b242861();
}

function private function_bf73c635dbf71a76() {
  namespace_e80b62c27f88cd32::function_62a43eab3b05faa();
}

function private function_155ca5d49901eddf() {
  var_a29bb848b798336d = 100;
  function_5826c8ca68de9fc1();
  level callback::remove("<dev string:xd4b>", &function_18526a161657bbf3);
  function_ab748ee65122c129();
}

function private function_ab748ee65122c129() {
  namespace_e80b62c27f88cd32::function_8c72e25539f3fa32();
}

function private function_f7e66a3c9c6ad057() {
  if(level.var_b547902c5dc4bf22.var_209956487aa684ca) {
    level.var_b547902c5dc4bf22.var_209956487aa684ca = 0;
    level notify(#"hash_a1820593adc9693c");
    return;
  }

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_980b88deb2057ea8")) {
    iprintlnbold("<dev string:xd5a>");
    return;
  }

  level.var_b547902c5dc4bf22.var_209956487aa684ca = 1;
  Ravager = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_980b88deb2057ea8");
  debug::sphere(Ravager, 15, (1, 0.75, 0.75), undefined, "<dev string:xd6e>", "<dev string:x198>");
}

function private function_9cbc3cbb1e8b12af() {
  zm_round_logic::function_68bdb49c82c0f892(zm_round_logic::function_c00961f92fc28240() + 1);
}

function private function_c2f7141c084938b6() {
  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_980b88deb2057ea8")) {
    iprintlnbold("<dev string:xd85>");
    return;
  }

  level.var_b547902c5dc4bf22.var_9ce2644b06c95783 = level.player.origin;
  level callback::add("<dev string:xd4b>", &function_adf516e431678f71);
  function_9cbc3cbb1e8b12af();
}

function private function_ad848b7951768af2() {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_980b88deb2057ea8")) {
    iprintlnbold("<dev string:xd9b>");
    return;
  }

  Ravager = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_980b88deb2057ea8");
  var_9e58d50613361f46 = getclosestpointonnavmesh(Ravager.origin);
  var_f9415643806be034 = (var_9e58d50613361f46[0], var_9e58d50613361f46[1], Ravager.origin[2]);
  angles = vectortoangles(Ravager.origin - var_f9415643806be034);
  origin = var_9e58d50613361f46 + vectorNormalize(var_f9415643806be034 - Ravager.origin) * 50;
  level.player setOrigin(origin);
  level.player setplayerangles(angles);
}

function private function_4eba458f2803882e() {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_980b88deb2057ea8")) {
    iprintlnbold("<dev string:xdb5>");
    return;
  }

  Ravager = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_980b88deb2057ea8");
  Ravager dodamage(Ravager.maxhealth / 2 * 10, Ravager.origin, level.player);
}

function private function_7ffcca828e68683c(params) {
  if(params[0] == "<dev string:xdca>") {
    var_593d4ccf29b074cd = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b7b3993133f11424");
    teleport_point = function_47c86977a18df38b(var_593d4ccf29b074cd, level.players[0].origin);
  } else if(params[0] == "<dev string:xdd0>") {
    var_593d4ccf29b074cd = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_776f972d98c7dd12");
    teleport_point = function_47c86977a18df38b(var_593d4ccf29b074cd, level.players[0].origin);
  } else if(params[0] == "<dev string:xdd7>") {
    teleport_point = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c8e7c490c0d96ca");
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_ddbb25d3bdb9646e")) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_ddbb25d3bdb9646e", teleport_point);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_ddbb25d3bdb9646e", teleport_point);
  }

  level function_bef570f816fa2a00(teleport_point.origin, teleport_point.angles);
}

function private function_1ee8285b09fbc986(params) {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_980b88deb2057ea8")) {
    iprintlnbold("<dev string:xddd>");
    return;
  }

  var_bb2f43b0bee23ec2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_980b88deb2057ea8");
  var_3d5505341c1e0125 = [var_bb2f43b0bee23ec2];

  if(params[0] == "<dev string:xdfb>") {
    var_3d5505341c1e0125 = arraycombineunique(level.var_b547902c5dc4bf22.var_b787c20895fb4521, level.var_b547902c5dc4bf22.var_438736aaa408cf2c, var_3d5505341c1e0125);
  }

  var_487792fb181066ff = 1;

  foreach(Ravager in var_3d5505341c1e0125) {
    if(Ravager.var_4fbc083fd15ce259) {
      var_487792fb181066ff = 0;
      Ravager.var_4fbc083fd15ce259 = 0;
      Ravager function_3dcf471c072a2b06();
      continue;
    }

    Ravager.var_4fbc083fd15ce259 = 1;
    Ravager notify(#"hash_d9d2c5ff77b5a717");

    if(Ravager.var_54b6b35eb6a860a2) {
      Ravager zombie_attractor_manager::function_dcfb4c31f1d97cd2(Ravager.var_54b6b35eb6a860a2);
    }

    var_a01a53d8105fe4a7 = {
      #angles: (randomint(360), 0, 0), #origin: Ravager.origin
    };
    Ravager.var_54b6b35eb6a860a2 = Ravager zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_a01a53d8105fe4a7, 4);
  }

  if(var_487792fb181066ff) {
    level notify(#"hash_54e157cf6ab1f177");
    return;
  }

  level thread function_73b71b615cb78f00();
}

function private function_1d7b95662c80a157() {
  itembundle = getscriptbundle("<dev string:xdfd>");
  level.player common_item::function_360e96e0447f17f9(itembundle, 1);
}

function private function_c0ca53413779f1ce() {
  function_a89fbd5ee0078d9e();
}

function private function_b8c990f327c6d506() {
  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_2ae4cc0540a8e80b")) {
    if(!isDefined(level.var_b547902c5dc4bf22.var_b8c990f327c6d506)) {
      level.var_b547902c5dc4bf22.var_b8c990f327c6d506 = 0;
    }

    if(!level.var_b547902c5dc4bf22.var_b8c990f327c6d506) {
      level.var_b547902c5dc4bf22.var_b8c990f327c6d506 = 1;
      var_87692895afac9198 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2ae4cc0540a8e80b");

      foreach(jar in var_87692895afac9198) {
        if(jar.var_1620fc17817f1c6c.var_d30ba273f76d392e) {
          debug::sphere(jar, 5, (0, 1, 0), undefined, "<dev string:xe28>", "<dev string:xe3e>");
        }
      }

      return;
    }

    level.var_b547902c5dc4bf22.var_b8c990f327c6d506 = 0;
    level notify(#"hash_4569447308c85d9");
  }
}

function private function_f166bef3cef6bcac() {
  function_ace89b93a2d40a3c(1);
}

function private function_190db8adfb451183(params) {
  var_f7b6fa769da6da46 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_30fcdc017552a849");
  var_f7b6fa769da6da46 setscriptablepartstate(#"usable", #"off");
  var_f7b6fa769da6da46 setscriptablepartstate(#"fx", hashcat(#"hash_5cedf1055483f5d1", level.var_b547902c5dc4bf22.var_3ff4b2737e042ae + 1));

  if(params[0] == "<dev string:xe48>") {
    level.var_b547902c5dc4bf22.var_3ff4b2737e042ae = 2;
    var_f7b6fa769da6da46 setscriptablepartstate(#"fx", hashcat(#"hash_5cedf1055483f5d1", level.var_b547902c5dc4bf22.var_3ff4b2737e042ae + 1));
    function_99eeed03928060ea();
    var_f7b6fa769da6da46 setscriptablepartstate(#"usable", #"off");
    var_f7b6fa769da6da46 utility::delaycall(1, &setscriptablepartstate, #"fx", #"hash_ce901af5438c2740");
    var_f7b6fa769da6da46 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_30fcdc017552a849");
    wait 3;
    var_f7b6fa769da6da46 thread function_7aebff98d12c0982();
    return;
  }

  level.var_b547902c5dc4bf22.var_3ff4b2737e042ae = 0;
  var_f7b6fa769da6da46 setscriptablepartstate(#"fx", hashcat(#"hash_5cedf1055483f5d1", level.var_b547902c5dc4bf22.var_3ff4b2737e042ae + 1));
  machine = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f48d6a93accac874");
  machine utility::delaycall(1, &setscriptablepartstate, #"sat_zm_prop_kenton", #"usable");
  var_f7b6fa769da6da46 utility::delaycall(1, &setscriptablepartstate, #"fx", #"off");
  var_bd69b7ed499b81e4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2d3e8588dd9589cf");
  var_bd69b7ed499b81e4 setscriptablepartstate(#"sat_zm_prop_kenneth_02", #"empty");
  var_bd69b7ed499b81e4 setscriptablepartstate(#"fx", #"placed");
  level.var_b547902c5dc4bf22.var_afad28a32492da42 = 0;
}

function private function_c38fa7eee8880da6() {
  itembundle = getscriptbundle("<dev string:xe50>");
  level.player common_item::function_360e96e0447f17f9(itembundle, 1);
}

function private function_85a80d44c4570ba3() {
  function_4cff45cfd956ece6(undefined, 1);
}

function private function_77344c8839c2236e(params) {
  level.player function_46bc5f651956565b(params[0]);
}

function private function_1b1065c16ac84788() {
  machine = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb53c95dedbebf7");
  sphere(machine.origin, level.var_b547902c5dc4bf22.var_5473b89dc9e703cf, (1, 0, 0), undefined, level.frameduration * 10);
  function_bc3b27ecda718563(level.players[0], machine.origin);
}

function private function_5541678fb80fa98b() {
  var_f54809015467d4fa = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9c0c22d41cd18ae2");
  debug::sphere(var_f54809015467d4fa[0], 1, (0, 1, 0));
  debug::sphere(var_f54809015467d4fa[1], 1, (0, 1, 0));
  var_a01d2a39d7f923e9 = var_f54809015467d4fa[0].origin + anglestoleft(var_f54809015467d4fa[0].angles) * getdvarfloat(@ "hash_3e5d6926b9b7aa1b", level.var_b547902c5dc4bf22.var_c41c5999c56dbffa);

  while(true) {
    var_a01d2a39d7f923e9 = var_f54809015467d4fa[0].origin + anglestoleft(var_f54809015467d4fa[0].angles) * getdvarfloat(@ "hash_3e5d6926b9b7aa1b", level.var_b547902c5dc4bf22.var_c41c5999c56dbffa);
    debug::sphere(var_a01d2a39d7f923e9, 1, (1, 0, 0), level.framedurationseconds);
    function_4d4203e65260ff33(getdvarint(@ "hash_7033f7032201c86e", 0), getdvarfloat(@ "hash_3e5d6926b9b7aa1b", level.var_b547902c5dc4bf22.var_c41c5999c56dbffa));
    wait 0.2;
  }
}

function private function_4d4203e65260ff33(var_778c0013a7255c29, scale) {
  if(level.var_b547902c5dc4bf22.claw_machine.var_c680c886cc22b5c2 != 3 && !level.var_b547902c5dc4bf22.claw_machine.var_3d6289ad41d9cb0c) {
    if(var_778c0013a7255c29 <= 72) {
      var_778c0013a7255c29 *= 0.8;
    }
  }

  if(level.var_b547902c5dc4bf22.claw_machine.var_c680c886cc22b5c2 == 3 || level.var_b547902c5dc4bf22.claw_machine.var_3d6289ad41d9cb0c) {
    if(var_778c0013a7255c29 < 63) {
      scale = 20.3;
    } else if(var_778c0013a7255c29 > 72) {
      scale = 21.8;
    } else {
      scale = 21.1;
    }
  }

  var_891f71a3b265216d = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_a185612349eb17ae");
  var_42f72604c5c35560 = clamp(scale * var_778c0013a7255c29 / 100, 0, level.var_b547902c5dc4bf22.var_4b8b3a293ef5b69c);
  dir = anglestoleft(var_891f71a3b265216d.angles);
  move_to_point = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9c0c22d41cd18ae2")[0].origin + dir * var_42f72604c5c35560;
  var_891f71a3b265216d moveTo(move_to_point, 0.1);
}

function private function_e385a3e87da79847() {
  if(level.var_b547902c5dc4bf22.claw_machine.var_3d6289ad41d9cb0c) {
    level.var_b547902c5dc4bf22.claw_machine.var_3d6289ad41d9cb0c = 0;
    iprintlnbold("<dev string:xe73>");
    return;
  }

  level.var_b547902c5dc4bf22.claw_machine.var_3d6289ad41d9cb0c = 1;
  iprintlnbold("<dev string:xe99>");
}

function private function_1128542591dc3841() {
  if(namespace_e495dd30b8e3f508::function_af18f666095ad854("<dev string:xebd>")) {
    iprintlnbold("<dev string:xed1>");
    return;
  }

  power_switch = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d6b4a5a27116bd73");
  power_switch setscriptablepartstate(#"hash_beb4801638493b3d", #"hash_bcdc7dd2eb35c6ff");
  power_switch setscriptablepartstate(#"electrical_sparks", #"on");
  power_switch.var_71c9a16b5c02c3aa setscriptablepartstate(#"hash_9add7fcdb84636c6", #"turn_on");
  power_switch.var_740d182f52e2f973 setscriptablepartstate(#"sat_zm_prop_talbot_02", #"hash_c9835ddae1e14f9e");
  power_switch.var_e6e1c8bda496a9a3 setscriptablepartstate(#"sat_zm_prop_manfred_02", #"CHARGING");
  level thread function_3b0df729eeb45fce();
}

function private function_24ffe92e975b8952() {
  if(namespace_e495dd30b8e3f508::function_af18f666095ad854("<dev string:xebd>")) {
    namespace_e495dd30b8e3f508::function_19389ef61ee729d0("<dev string:xebd>");
    level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("<dev string:xef3>");
    level thread function_513f4d842e502a53();
  }

  if(!level.var_b547902c5dc4bf22.var_cf29b30fac966d56 && namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f28be2826848a39b")) {
    var_20db99f63d95ed3b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f28be2826848a39b");
    var_20db99f63d95ed3b freescriptable();
  } else if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_8c446a7ac3c0792a")) {
    var_20db99f63d95ed3b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8c446a7ac3c0792a");
    var_20db99f63d95ed3b freescriptable();
  }

  var_b4cd9a1bf7d8a482 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
  var_b4cd9a1bf7d8a482 setscriptablepartstate(#"sat_zm_prop_manfred", #"enabled");
  var_b4cd9a1bf7d8a482 setscriptablepartstate(#"usable", #"disabled");
  function_ae8a2b6e508d8b02();

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_9a96eb8f25897d11")) {
    Generator = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9a96eb8f25897d11");
    Generator.damaged = 0;
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_d6b4a5a27116bd73")) {
    power_switch = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d6b4a5a27116bd73");
    power_switch.var_71c9a16b5c02c3aa setscriptablepartstate(#"hash_9add7fcdb84636c6", #"off");
    power_switch.var_740d182f52e2f973 setscriptablepartstate(#"sat_zm_prop_talbot_02", #"off");
    power_switch.var_e6e1c8bda496a9a3 setscriptablepartstate(#"sat_zm_prop_manfred_02", #"disabled");
  }

  level notify(#"hash_78c619f6d08786ef");
}

function private function_503ed5e0c39168b1() {
  if(!namespace_e495dd30b8e3f508::function_af18f666095ad854("<dev string:xebd>")) {
    iprintlnbold("<dev string:xf03>");
    return;
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_9a96eb8f25897d11")) {
    Generator = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9a96eb8f25897d11");
    Generator.attractor.source.health = 0;
    Generator function_24e836053723796d();
  }
}

function private function_4142013065dc36f4() {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_9a96eb8f25897d11") || !namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9a96eb8f25897d11").damaged) {
    return;
  }

  level thread function_1a5469f011e6584e();
}

function private function_3f0ae097b60e004a() {
  if(!namespace_e495dd30b8e3f508::function_af18f666095ad854("<dev string:xebd>")) {
    iprintlnbold("<dev string:xf03>");
    return;
  }

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_45e3edcfb16c3655")) {
    return;
  }

  Battery = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_45e3edcfb16c3655");
  destroyed = Battery function_60bc98133109a1b9();

  if(destroyed) {
    level thread function_513f4d842e502a53();
  }
}

function private function_51d2e44d434f31a0(params) {
  if(!namespace_e495dd30b8e3f508::function_af18f666095ad854("<dev string:xebd>")) {
    iprintlnbold("<dev string:xf03>");
    return;
  }

  level thread function_513f4d842e502a53(int(params[0]));
}

function private function_fc37664e35a5edd4() {
  level thread function_dacff324b9080812();
}

function private function_6c2612c03a77c060() {
  level notify(#"hash_886292d0f37ff45b");
  level thread function_98e27f0b57b487c9();
}

function private function_98e27f0b57b487c9() {
  level endon(#"hash_886292d0f37ff45b");
  function_45911616b1af4ce8();
  function_a142586187d0808d();
  function_e1be373f270e855();
  level thread function_c8ec93a21f70310f();
  level waittill(#"hash_d8394acb035ff3c7");
  head = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5c17d005f778f8dc");
  head function_e5c42715c341163e(1);
}

function private function_92d3b97ce0326794() {
  level notify(#"hash_886292d0f37ff45b");
  function_45911616b1af4ce8();
  level thread function_95950b29f03d76b1();
}

function private function_45911616b1af4ce8() {
  head = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5c17d005f778f8dc");
  head.origin = head.starting_origin;
  head.angles = head.starting_angles;
  head.visor unlink();
  head.visor.origin = head.visor.starting_origin;
  head.visor.angles = head.visor.starting_angles;
}

function private function_e24045bd25214a8d() {
  level notify(#"hash_886292d0f37ff45b");
  function_a142586187d0808d();
  level thread function_e3ad6e75ba84f9f2();
}

function private function_a142586187d0808d() {
  pops_arm = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"pops_arm");
  pops_arm.origin = pops_arm.starting_origin;
  pops_arm.angles = pops_arm.starting_angles;
  pops_arm setscriptablepartstate(#"sat_zm_pops_arm", #"idle");
  pops_wrist = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"pops_wrist");
  pops_wrist unlink();
  pops_wrist.origin = pops_wrist.starting_origin;
  pops_wrist.angles = pops_wrist.starting_angles;
  pops_wrist linkTo(pops_arm);
  pops_wrist setscriptablepartstate(#"sat_zm_pops_wrist", #"idle");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_59d80432a1a3fdb9");
  function_8e792b5c68afa0cb();
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_cf19809092486e9a");
  var_eb878896026dc491 = pops_wrist gettagorigin("<dev string:xf21>");
  var_8352704bb23fc519 = spawnscriptable(%"sat_zm_prop_seymour", var_eb878896026dc491, pops_wrist gettagangles("<dev string:xf21>"));
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_cf19809092486e9a", var_8352704bb23fc519);
  Battery = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_59d80432a1a3fdb9");
  Battery setscriptablepartstate(#"usable", #"disabled");
  Battery setscriptablepartstate(#"body", #"enabled");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_5e5df2681a5150ee");
}

function private function_954e53f283a692ee() {
  level notify(#"hash_886292d0f37ff45b");
  function_e1be373f270e855();
  level thread function_c7a2d48b783373e();
}

function private function_e1be373f270e855() {
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"pops_beam");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_7faaa387e08730fe");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_1cf4ba6e1d1f2feb");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_cb1438cc2faf190c");
  function_c5cf5110c4824d3c(0);
}

function private function_41745c85d3d2a5d8(params) {
  idx = int(params[0]);

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_980b88deb2057ea8")) {
    return;
  }

  if(level.var_b547902c5dc4bf22.var_caf65d0f55f1d819.size > 0) {
    utility::array_call(level.var_b547902c5dc4bf22.var_caf65d0f55f1d819, &kill);
  }

  Ravager = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_980b88deb2057ea8");
  Ravager.var_fcad186e2c469201 = idx;
  Ravager thread function_144a73db258585aa();
}

function private function_1194ad6ca0c54d0f() {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_980b88deb2057ea8")) {
    return;
  }

  Ravager = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_980b88deb2057ea8");
  var_81bb986a1433bb6c = (-10628, 111064, 56509);
  Ravager dontinterpolate();
  Ravager forceteleport(var_81bb986a1433bb6c, self.angles, 10000);
  level.player setOrigin(var_81bb986a1433bb6c);
}

# /