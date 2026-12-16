/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_380ce71bf263d28b.gsc
**********************************************/

#using script_109eecf951a8092b;
#using script_13e6c475d9c90085;
#using script_14ae13c86290fd3f;
#using script_1548e8035f3c2213;
#using script_16ea1b94f0f381b3;
#using script_1847cd33f2e06647;
#using script_1e39fdab579d98bd;
#using script_21a04df18edbd7c9;
#using script_26449e17ccb5e71b;
#using script_26f5997b01261edd;
#using script_27f04264fa1bb0cd;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_3d91366b290e8832;
#using script_404639602411b94b;
#using script_407972ed40797fe5;
#using scripts\mp\purchasemenu.gsc;
#using script_4270f9a42eb76d6f;
#using script_44cd18225e55c2ac;
#using script_456cc4da5869140b;
#using script_46a67238111daff0;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5151aa1c43d055dc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_547ba35b29c2bc7f;
#using script_54a05cbb2455bc6f;
#using script_5fd8b25d8184394a;
#using script_6137b1347e4f3445;
#using script_678806a161fee2b3;
#using script_67a9708d4bdb8c80;
#using script_68fab5bc8899cd7c;
#using script_6d87e612fb874e64;
#using script_7351e559bd3fb92e;
#using script_7390fc30ef0c4bdc;
#using script_764cab28b23ab290;
#using script_778531fe28c80026;
#using script_fb7329659c768f6;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\telemetry_utils;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gamescore;
#using scripts\mp\laststand;
#using scripts\mp\mp_gameskill;

#namespace namespace_609fd939f61b7ae1;

function init() {
  level.ztron = spawnStruct();
  function_dc1834b04e8f3833();
  function_6cacd29a4f2b9588(0);
  level.ztron.var_bc0c5e47155ba997 = &namespace_c67400d02dd6cfd9::callback_playerdamage;
  utility::registersharedfunc(#"game", #"roundnumberdifficulty", &function_302999c62e2a79ae);
  level.var_63141d9a04f77f16 = 1;
  level.var_1dff0459b58198e9 = 1;
  level.var_c86b662f976464a8 = 1;
  ammo_mod::function_d511871d4bc28a3c();
  level.var_3a28db61277e7016 = 1;
  level.var_a7b38b9723de06b8 = 1;
  level.var_6895525f56448bd5 = 1;
  level.var_2ddab79ae85798d2 = 1;
  mp_gameskill::init_gameskill();
  level thread function_b81fcdba4aacdc1b();
  level ui::lui_registercallback("ztron_game_restart", &ztron_game_restart);
  utility::registersharedfunc(#"zm", #"hash_a67755ed46279248", &function_6cf01a263966539b);
  utility::registersharedfunc(#"zm", #"hash_24d8662fc27b441c", &function_39e19497f40044fb);
  function_895ee48d98db3668();
  level.var_3e1f2c9181cb3691 = &function_af7c0342d0c56091;
  level.var_21108d67c072f793 = &function_319ad45de3801000;
  level.var_8fa6e09410dcd137 = &function_ab301a28efb9a5b4;
}

function function_af7c0342d0c56091() {
  return level.ztron.roundnumber;
}

function function_319ad45de3801000(player) {
  var_bea34a9efeb8e0ed = player.pers["telemetry"].special_eliminations ?? 0;
  var_d456619564bfb4a1 = player.pers["telemetry"].elite_eliminations ?? 0;
  return var_bea34a9efeb8e0ed + var_d456619564bfb4a1;
}

function function_ab301a28efb9a5b4(player) {
  bossEliminations = player.pers["telemetry"].boss_eliminations ?? 0;
  return bossEliminations;
}

function function_6cf01a263966539b() {
  level utility::flag_wait("begin_ztron_logic");
}

function function_39e19497f40044fb() {
  level utility::flag_wait("ztron_game_is_over");
}

function function_413411fc241df5ae() {
  if(!isDefined(level.ztron.var_291105dfc6b5a9b8)) {
    return 0;
  }

  switch (level.ztron.var_291105dfc6b5a9b8) {
    case 1:
    case 3:
    case 5:
      return 1;
    default:
      return 0;
  }
}

function ztron_game_restart(param) {
  if(!function_413411fc241df5ae()) {
    return;
  }

  function_940659c4c664d91b(6);
}

function function_dc1834b04e8f3833() {
  level.ztron.var_74a3707334cfe144 = getdvarint(@ "hash_12202845e7a09a61", 0) == 1;
  level.ztron.var_95d8c7a469393957 = getdvarint(@ "hash_d3d5686da05c3c43", 0) == 1;
  level.ztron.var_371903e5801e0e08 = getdvarint(@ "hash_5f1035b22c47683c", 0) == 1;
  level.ztron.var_821569a51a0437ae = getdvarint(@ "hash_a673ff22938fd83c", 0) == 1;
  level.ztron.var_3ec5e0368fd535e4 = getdvarint(@ "hash_855920521a29a8de", 0) == 1;
  level.ztron.var_f771214e277c6775 = getdvarint(@ "hash_9ce3cdf1c317d867", 0) == 1;
  level.ztron.var_ae731d68b2dededc = getdvarint(@ "hash_542648c49493c45b", 0) == 1;
  level.ztron.var_92c01edd802f6a18 = getdvarint(@ "hash_431bf408cb8be3ab", 0) == 1;
}

function function_22851a00dbb86993() {
  level.gameended = 0;
  level.forcedend = 0;
  level.hostforcedend = 0;
  setomnvarforallclients("post_game_state", 0);
  function_6cacd29a4f2b9588(0);
  level utility::flag_clear("ztron_game_is_over");
  level utility::flag_clear("ztron_all_players_dead");
  level flags::levelflagclear("game_over");
  level.var_36d4bd62cdd6ddca = dvars::function_13909a5327c395b9("rank_xp_dr_lower", int(getdvarint(@ "hash_cb6ff39f36e72179", 42000) * 0.9));
  level.var_a620a2c9949e7ccd = dvars::function_13909a5327c395b9("rank_xp_dr_upper", getdvarint(@ "hash_cb6ff39f36e72179", 42000));
  level.ztron.var_5c68ef607a79b127 = 0;
  level.ztron.var_9bacf7922735dc6f = 0;
  level.ztron.var_a72e8e079aa93eae = 0;
  level.ztron.var_c4ec2f93f5481420 = getdvarint(@ "hash_f3551b40ed57dd52", 1) == 1 && !level.ztron.var_95d8c7a469393957;

  if(!level.ztron.var_c4ec2f93f5481420) {
    level.var_eeb6ebe322e71cd1 = 1;
  }

  level.ztron.var_81b3951997d9b481 = getdvarint(@ "hash_9681219e9d760ed8", 1) == 1;
  level.ztron.roundnumber = 0;
  level.ztron.var_34443329fc6f108f = 0;
  level.ztron.var_60f161825b2f68c1 = 0;
  level.ztron.var_d9731bde61f065ba = gettime();
  level.ztron.var_a593aa94dc733518 = undefined;
  level.ztron.var_992f29dbad27ad98 = 1;
  level.ztron.var_293c4b94e80c822a = 1;
  level.ztron.var_66eddb4a56806387 = 1;
  level.var_8972cc8b6869f399 = 0;
  level.var_823f78c605f46c5c = level.ztron.var_74a3707334cfe144;
  level.var_cfde89929188f64e = &function_743c7c7066c0e538;
  level.ztron.var_bef4ae0ef8ed4c9f = [];
  level.ztron.var_a93a9b82adbffdc0 = [];
  level.ztron.var_1729f8d362aa04bf = undefined;
  level.var_8b23fc741f60f3bd = 1;
  level.var_c156642535692bac = 1;
  level.var_f54e14d0ca3af7ed = 1;
  level.ztron.var_be8fbd1178946a9 = 1;
  level.var_2365b76f19ea37ea = undefined;
  level.ztron.var_f07686d9ccef6efa = level.ztron.var_371903e5801e0e08 ? getdvarfloat(@ "hash_5a86cab2c12cccc7", 1) : getdvarfloat(@ "hash_f1a0707f991db965", 1.2);
  level.ztron.var_59391a7932a474b4 = level.ztron.var_821569a51a0437ae ? 5 : level.ztron.var_371903e5801e0e08 ? getdvarint(@ "hash_17c898c60bdceb85", 10) : getdvarint(@ "hash_27277d6c51f436ff", 10);
  level.ztron.var_bdb94bcd4b8c89bd = 4;
  level.ztron.var_3ee4688dfd3a7d7c = 5;
  level.ztron.var_c7659fc1aabef3f0 = 0.6;
  level.ztron.var_2588c7465d7536b2 = 0;
  level.ztron.var_c38ef096a66e58de = getdvarfloat(@ "hash_8b2fa78678cc7e4e", 2000);
  level.ztron.var_465fa6f0e489652c = getdvarfloat(@ "hash_41a07c960914b272", 25);
  level.ztron.var_6802a5d0daf63432 = getdvarint(@ "hash_356009f2a58e14a3", 1250);
  level.ztron.var_b3bd899c956ebef1 = getdvarint(@ "hash_c07d7d7118089ac4", 0) && !level.ztron.var_95d8c7a469393957;
  level.ztron.var_9cf884fc9f76b015 = getdvarfloat(@ "hash_32f4cae5e001cb12", 2.2);
  level.ztron.var_511d9835b00f7ac = getdvarint(@ "hash_2da6263e19091f56", 34);
  level.ztron.var_dbf6eef1a1852eed = getdvarint(@ "hash_2da6263e19091f56", 34) * getdvarint(@ "hash_2da6263e19091f56", 34);
  level.ztron.var_acd90810a416574f = getdvarint(@ "hash_f79953ede8b7c28f", 60);
  level.ztron.var_656759d1cfed2e1e = getdvarint(@ "hash_1d6a07986244804c", 30);
  level.ztron.var_467d7126f9cbb8f1 = getdvarint(@ "hash_681fbbeae7e5f6d9", 30);
  level.ztron.var_2a2d12c87e88af98 = getdvarint(@ "hash_c9d703a4f0b6c0a", 42);
  level.ztron.var_3172b140ef7aaae3 = getdvarint(@ "hash_72edf7fa1570a6eb", 60);
  level.ztron.var_3bb2add1378575fa = getdvarint(@ "hash_f98d15071eb563a0", 38);
  level.ztron.var_7026573ca277eb95 = getdvarint(@ "hash_16544050132479b5", 38);
  level.ztron.var_d374619c4641a3b1 = level.ztron.var_371903e5801e0e08 ? getdvarfloat(@ "hash_69a2a279aac7b976", 1) : getdvarfloat(@ "hash_1f58c706c1e27b42", 2);
  level.ztron.var_477ba2c6e6ba2820 = getdvarint(@ "hash_7246b931dc1c0a3a", 0) == 1 || level.ztron.var_371903e5801e0e08;

  if(level.ztron.var_477ba2c6e6ba2820) {
    level.ztron.var_e1fe5ec6a6e36bb7 = getdvarint(@ "hash_fd2be9ccb6bc6062", 100);
    level.ztron.var_e0421d5e75de6120 = getdvarint(@ "hash_8b811e004755ac2c", 50);
    level.ztron.var_f3a1a68100ae3b6c = getdvarint(@ "hash_77883f301d768277", 400);
  }

  [[level.var_7a6587ea21b92883]]();
  level.ztron.var_4b6834fb472ff3dc = 1;

  if(level.ztron.var_95d8c7a469393957) {
    level.ztron.var_4b6834fb472ff3dc = 0;
    level thread namespace_8ab6993a2b4bab2::function_18f662f900ff4485();
  }
}

function donothing() {}

function function_b81fcdba4aacdc1b() {
  profilestart();
  level.var_916aae8097d37e9e = &donothing;
  level.var_59b27686ba033588 = &endgame;
  level.var_d5a94b280b9c9c35 = &function_940659c4c664d91b;
  utility::flag_set("ztron_game_initialized", 0);
  utility::flag_clear("ztron_game_is_over");
  level utility::flag_init("ztron_all_players_dead");
  level utility::flag_clear("ztron_all_players_dead");
  level utility::flag_set("ztron_screen_faded", 0);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_disconnect", &function_c76c258a2e190a7a);
  currency::init_currency();
  currency::function_6c07a4b577bcf190(#"plunder");
  purchasemenu::init();
  events::function_b8b24a291af69f1d();
  function_7e3b0c29374ff3ce();
  namespace_267e59850acfe020::init();
  namespace_c6844df2197438db::init();
  namespace_e8cf454f51a4286b::init();
  namespace_50e888b3bf11cfc3::init();
  namespace_4b0a1786c7f90781::init();
  namespace_eef853ad4be91b48::init();
  namespace_c67400d02dd6cfd9::init();
  namespace_652a29c8f9370278::init();
  namespace_ddd5a5669abed3a6::init();
  namespace_f5a3f143f7162f51::init();
  namespace_4697217bbc76d2ed::init();
  namespace_388683a08a841bc8::init();
  namespace_35772cf9bc46fc84::init();
  namespace_b477ed59276103f8::init();
  namespace_bb872699c4855b6e::init();
  namespace_296243f309bcb5e7::init();
  namespace_e1711960173e16b5::init();
  namespace_c2c41d228842ac73::init();
  namespace_af7c1b586821776b::init();
  namespace_e6385ecb35c7ab63::init();
  namespace_fc6a66b92e03bbb8::init();
  namespace_8917829bec39bfe7::init();
  utility::flag_set("ztron_game_initialized", 1);
  level.var_cfde89929188f64e = &function_743c7c7066c0e538;
  profilestop();
}

function game_reset() {
  level notify(#"ztron_game_reset");
  function_22851a00dbb86993();
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  namespace_52aba2f352ef9408::function_d54d1c1fe00833d6();
  function_2da19957201c6090();
  rejoin_utility::main();
  level thread namespace_e8cf454f51a4286b::main();
  level thread namespace_652a29c8f9370278::main();
  level thread namespace_c67400d02dd6cfd9::main();
  level thread namespace_296243f309bcb5e7::main();
  level thread namespace_ddd5a5669abed3a6::main();
  level thread namespace_f5a3f143f7162f51::main();
  level thread namespace_fc6a66b92e03bbb8::main();
  level thread main();
  level thread namespace_ab0b58941ac159d4::main();
  level thread namespace_a9612201fa22447e::main();

  if(level.ztron.var_821569a51a0437ae) {
    level thread namespace_a9612201fa22447e::function_1f463ca364400259();
    level thread function_e9cdd2ad373a9ec();
  }

  level notify(#"hash_193c122758be0943");

  foreach(player in level.players) {
    player namespace_5dacfe5e65973b06::function_97e771493199a2dd(1);
  }
}

function private function_743c7c7066c0e538(weaponobj) {
  var_2e08e94c9cb1747c = weaponobj.var_1616e6fbba9a722d;

  if(isDefined(level.weaponmetadata[var_2e08e94c9cb1747c])) {
    var_e491cc4ce8526125 = level.weaponmetadata[var_2e08e94c9cb1747c].var_6c2dc03affad7ce0;
    var_e9ca9da4b737395 = level.weaponmetadata[var_2e08e94c9cb1747c].var_6ec5e9b28d8ba1f4;

    if(isDefined(var_e491cc4ce8526125) && weaponobj hasattachment(var_e491cc4ce8526125) || isDefined(var_e9ca9da4b737395) && (weaponobj hasattachment(var_e9ca9da4b737395) || weaponobj hasattachment(var_e9ca9da4b737395 + 2))) {
      return weaponobj;
    }

    if(isDefined(var_e491cc4ce8526125) && weaponobj canuseattachment(var_e491cc4ce8526125)) {
      weaponobj = weaponobj withattachment(var_e491cc4ce8526125);
    }
  }

  return weaponobj;
}

function function_9b14a60ad872f44e() {
  level utility::flag_wait("begin_ztron_logic");
  timerms = getdvarint(@ "hash_57a4ee29a59a7d8b", 120) * 1000;
  start_time = gettime();

  while(true) {
    var_4f8445da3c85dd73 = 0;

    foreach(player in level.players) {
      if(player namespace_c67400d02dd6cfd9::function_791dcf0ce4bf51e7()) {
        var_4f8445da3c85dd73++;
      }
    }

    if(gettime() >= start_time + timerms || var_4f8445da3c85dd73 == level.players.size) {
      break;
    }

    wait 0.5;
  }

  if(level.ztron.var_25ebac1bbf79245e) {
    namespace_f843154cbd0fa00c::function_9b14a60ad872f44e();
  }
}

function main() {
  self notify(#"hash_6d5dfb389817a219");
  self endon(#"hash_6d5dfb389817a219");
  utility::flag_init("ztron_system_start");
  function_9b14a60ad872f44e();
  utility::flag_set("ztron_system_start");
  wait 0.1;
  level.ztron.gamestarted = gettime();

  for(var_90f2298df2e39892 = 1; var_90f2298df2e39892; var_90f2298df2e39892 = !level utility::flag("ztron_all_players_dead")) {
    wait 0.5;
  }

  namespace_9b1aa3bb57fcf203::debugmsg("All Players have Died at: " + gettime());

  if(level.ztron.var_821569a51a0437ae) {
    namespace_a9612201fa22447e::function_ce37a481d70a78ed();
    setomnvar("ui_ztron_blitz_race_time_s", 0);
    setomnvar("ui_ztron_blitz_victory", 0);
    wait 3;

    foreach(player in level.players) {
      player namespace_a9612201fa22447e::function_3579c3e1cfd9f4ba();
      player namespace_a9612201fa22447e::function_7716b71d0d232366();
    }

    wait 20;

    foreach(player in level.players) {
      player namespace_a9612201fa22447e::function_ccc4f097446d1043();
    }
  }

  thread endgame("none", game["end_reason"]["mp_faction_eliminated"]);
}

function private function_e9cdd2ad373a9ec() {
  level endon(#"ztron_game_is_over");
  level waittill(#"hash_c1b1475af2f47aa3");

  while(true) {
    wait 1;

    if(!isDefined(level.ztron.var_2d51a400e1397bda)) {
      continue;
    }

    var_7e7231dce60fc802 = gettime() - level.ztron.var_2d51a400e1397bda;

    if(var_7e7231dce60fc802 >= 3600000) {
      level utility::flag_set("ztron_all_players_dead");
      return;
    }
  }
}

function function_c76c258a2e190a7a(telemetrydata) {
  telemetry_utils::function_c54601d44e7b8e8a(self);
  level callback::callback("player_match_end", {
    #player: self
  });
}

function private displaygameend(endreason) {
  if(endreason == game["end_reason"]["mp_faction_eliminated"] || endreason == game["end_reason"]["round_limit_reached"] || endreason == game["end_reason"]["mp_faction_success"]) {
    if(level.players.size > 0) {
      level.ztron.var_74a3707334cfe144 = 0;

      foreach(player in level.players) {
        if(endreason == game["end_reason"]["round_limit_reached"] || endreason == game["end_reason"]["mp_faction_success"]) {
          level thread game_utility::fadetoblackforplayer(player, 1);
        }

        player notify(#"ztron_playerDumpFPS");
        player namespace_50e888b3bf11cfc3::function_4e5f392c157e6eeb();
        player player::updatesessionstate("dead");
      }

      level notify(#"ztron_playerDumpFPS");

      if(!level.ztron.var_821569a51a0437ae) {
        level thread namespace_c2c41d228842ac73::function_fe0dc8026e7d339e(endreason == game["end_reason"]["mp_faction_success"]);
        level utility::waittill_any("podiumAllDone", "request_end_game_again");
      } else {
        if(!level.ztron.var_7bccdb18d1ded9f2) {
          setomnvar("ui_ztron_blitz_race_time_s", 0);
          namespace_c6844df2197438db::function_ac1e49175da7897d("gameEvent", "gameOver");
          setomnvarforallclients("post_game_state", 8);
          wait 0.6;
          namespace_a9612201fa22447e::function_37aad40e39a9fdfe("blitz_game_over");
          wait 5;
        }

        foreach(player in level.players) {
          level thread game_utility::fadetoblackforplayer(player, 1);
        }

        wait 0.6;
      }

      setomnvarforallclients("post_game_state", 5);
    }

    return;
  }

  if(endreason == game["end_reason"]["save_and_end_game"]) {
    level.postgamenotifies = -5;
  } else {
    function_6075f6143b0d4cf3(endreason);
  }

  namespace_52aba2f352ef9408::function_4430e75095fb2a8();
}

function private function_d0d9b0d24605e907(winner, endreason) {
  canceljoins();
  setnojipscore(1, 1);
  setnojiptime(1, 1);
  setpresencejoin(0);
  function_6bd1d161f425e297();
  level utility::flag_set("ztron_game_is_over");
  function_6cacd29a4f2b9588(2);
  level notify(#"game_ended");
  flags::levelflagset("game_over");
  waitframe();
  gamescore::updateplacement();
  namespace_2c0a06b7d96890b6::checkforpersonalbests();
  namespace_2c0a06b7d96890b6::updatespmstats();

  foreach(player in level.players) {
    player setclientdvar(@ "ui_opensummary", 1);
    player thread damage_effects::onexitdeathsdoor(1);
    player thread laststand::function_868e31a5bb6baef();
  }

  displaygameend(endreason);
  namespace_2c0a06b7d96890b6::processlobbydata();
  playerendmatch();
  level callback::callback(#"game_ended");

  foreach(player in level.players) {
    if(endreason != game["end_reason"]["save_and_end_game"]) {
      telemetry_utils::function_c54601d44e7b8e8a(player);
      eventparams = [];
      namespace_2c0a06b7d96890b6::function_b7a1afe79c577a08(player, eventparams);
      player game_utility::stopkeyearning(winner, eventparams);
    }

    level callback::callback("player_match_end", {
      #player: player
    });
  }

  namespace_2c0a06b7d96890b6::sendendofmatchdata();
  wait min(10, 7 + level.postgamenotifies);

  if(getdvarint(@ "hash_8179443739b975e2", 1) >= 1) {
    level notify(#"hash_ee6c6cbce51ca4db");
    exitlevel(0);
    wait 9999;
  }

  level thread game_reset();
}

function endgame(winner, endreasontext) {
  if(level.gameended) {
    return;
  }

  level.gameendtime = gettime();
  level.gameended = 1;
  dialogue::say(level.ztron.dialogues["game_over"], 0, 0, 1, 0, "global");

  if(level.ztron.var_f771214e277c6775) {
    if(endreasontext == game["end_reason"]["round_limit_reached"] || endreasontext == game["end_reason"]["mp_faction_eliminated"]) {
      namespace_f843154cbd0fa00c::endgame(endreasontext);
      return;
    }
  }

  level notify(#"start_game_ended");
  callback::callback(#"start_game_ended");
  waitframe();
  function_d0d9b0d24605e907(winner, endreasontext);
}

function private function_6bd1d161f425e297() {
  foreach(player in level.players) {
    namespace_bb872699c4855b6e::function_8b4ad31227c8bfdf(player);
  }
}

function private function_6075f6143b0d4cf3(reason) {
  foreach(player in level.players) {
    player thread namespace_52aba2f352ef9408::fade_out(1, 1, 0.6);
  }

  namespace_c6844df2197438db::function_ac1e49175da7897d("gameEvent", "gameOver");
  wait 0.6;
  setomnvarforallclients("post_game_state", 8);
  wait 0.6;
  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("game_over", function_d0ec00d4cc5debc7());
  wait 3;
  setomnvarforallclients("post_game_state", 5);
}

function function_940659c4c664d91b(reason) {
  self notify(#"hash_e67b758b3038d29c");
  self endon(#"hash_e67b758b3038d29c");

  if(level.hostforcedend || level.forcedend) {
    return;
  }

  level.forcedend = 1;
  level.hostforcedend = 1;

  if(level.splitscreen) {
    endstring = game["end_reason"]["ended_game"];
  } else {
    endstring = game["end_reason"]["host_ended_game"];
  }

  if(reason == 77) {
    endstring = game["end_reason"]["save_and_end_game"];
  }

  if(reason == 78) {
    endstring = game["end_reason"]["server_quit"];
  }

  if(level.ztron.var_f771214e277c6775) {
    if(reason == 6) {
      endstring = game["end_reason"]["mp_faction_eliminated"];
    }
  }

  level notify(#"force_end");
  thread endgame("tie", endstring);
}

function function_2da19957201c6090(number = level.ztron.roundnumber) {
  var_58765e42f7c54251 = number - level.ztron.roundnumber;
  level.ztron.roundnumber = number;

  if(namespace_a9612201fa22447e::function_cb44f155ea13ada2()) {
    setomnvar("ui_ztron_current_round_num", level.ztron.roundnumber);
  }

  foreach(player in level.players) {
    if(!isDefined(player.ztron)) {
      continue;
    }

    if(!isDefined(player.ztron.var_24267a29d93a5fa6)) {
      player.ztron.var_24267a29d93a5fa6 = 0;
    }

    player.ztron.var_24267a29d93a5fa6 += var_58765e42f7c54251;
    player namespace_5dacfe5e65973b06::function_d7abc710eea84af2();
  }

  function_1b6eaf7a65cc5971(level.ztron.roundnumber);

  if(level.ztron.roundnumber == 5) {
    function_a14deb691144654e();
  }

  if(level.ztron.roundnumber > 0) {
    zm_utility::function_1bd2eda42461fad1(level.ztron.roundnumber);
  }

  level.ztron.dev.var_2801faffccaf8955[level.ztron.roundnumber] = 0;
}

function function_6cacd29a4f2b9588(state) {
  laststate = level.ztron.var_291105dfc6b5a9b8;
  level.ztron.var_291105dfc6b5a9b8 = state;
  level notify(#"worldstatechange", state);
  namespace_9b1aa3bb57fcf203::debugmsg("Changing world state to: " + state + " from: " + laststate, 1);
  return laststate;
}

function function_4da200e9b8d58a3c() {
  return level.ztron.var_291105dfc6b5a9b8;
}

function function_d0ec00d4cc5debc7() {
  return level.ztron.roundnumber;
}

function function_302999c62e2a79ae(v_origin) {
  return true;
}

function function_a14deb691144654e(var_94fc0bd1df1e42b0 = 1, var_20a3ec0f6a03631b = 1) {
  rejoin_utility::function_bf028e9e4a180ae7(1);
  setnojipscore(var_94fc0bd1df1e42b0, var_20a3ec0f6a03631b);
  setnojiptime(var_94fc0bd1df1e42b0, var_20a3ec0f6a03631b);
  setpresencejoin(!var_20a3ec0f6a03631b);
  level.nojip = var_94fc0bd1df1e42b0;

  if(!isDefined(level.ztron.var_b3bfbfee5a13278)) {
    level.ztron.var_b3bfbfee5a13278 = level.players.size;
  }
}

function private function_895ee48d98db3668() {
  level thread utility::callsharedfunc(#"dev", #"hash_8346b110c4eeaf2d");
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_f8f5eb3644a8df89", &namespace_e8cf454f51a4286b::function_d2a08bf013133960);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_3824d0572b9e392d", &namespace_e8cf454f51a4286b::function_4d16891b99caf058);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"debug_spawn_item", &namespace_bf36a39c10a995db::function_9e822e3538d2d889);
}

function function_958862d40299420f(refid, dialogentry) {
  if(!isDefined(level.ztron.dialogues)) {
    level.ztron.dialogues = [];
  }

  level.ztron.dialogues[refid] = dialogentry;
}

function private function_7e3b0c29374ff3ce() {
  function_958862d40299420f("gametype", "dx_zm_ztr4_anno_anz4_d4modetitle");
  function_958862d40299420f("game_over", "dx_zm_ztr4_anno_anz4_d4gmovr");
  function_958862d40299420f("on_gobblegum_used", "dx_zm_ztr4_anno_anz4_d4bgbact");
  function_958862d40299420f("DOA_Slayer_Arena_Announce", "dx_zm_ztr4_anno_anz4_d4slaran");
  function_958862d40299420f("DOA_Slayer_Mart_Announce", "dx_zm_ztr4_anno_anz4_d4slmrtan");
  function_958862d40299420f("DOA_Slayer_Big_Boss_Coming", "dx_zm_ztr4_anno_anz4_d4slbbcm");
  function_958862d40299420f("DOA_Slayer_Victory", "dx_zm_ztr4_anno_anz4_d4slvct");
  function_958862d40299420f("DOA_Slayer_Defeat", "dx_zm_ztr4_anno_anz4_d4sldft");
  function_958862d40299420f("DOA_Slayer_Boss_Knight", "dx_zm_ztr4_anno_anz4_d4slbk");
  function_958862d40299420f("DOA_Slayer_Boss_ZRex", "dx_zm_ztr4_anno_anz4_d4slbzr");
  function_958862d40299420f("DOA_Slayer_Boss_Mega_Abom", "dx_zm_ztr4_anno_anz4_d4slbma");
  function_958862d40299420f("DOA_Slayer_Boss_Zursa", "dx_zm_ztr4_anno_anz4_d4slbclst");
  function_958862d40299420f("DOA_Slayer_Chickened_Out", "dx_zm_ztr4_anno_anz4_d4slchkout");
  function_958862d40299420f("DOA_Boss_Fight", "dx_zm_ztr4_anno_anz4_d4chbf");
  function_958862d40299420f("DOA_Mamaback_Chasing", "dx_zm_ztr4_anno_anz4_d4mbch");
}