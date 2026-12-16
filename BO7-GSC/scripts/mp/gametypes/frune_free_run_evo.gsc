/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\frune_free_run_evo.gsc
*******************************************************/

#using script_1b6226c923babd4a;
#using script_2b87d768dd86e290;
#using script_32ab226b6fbdeba;
#using script_353e34c229ca1589;
#using script_3b5f1fa53313feda;
#using script_3bcc9fb3939013d2;
#using script_44280f644740bac;
#using script_44d041e3f6378fc4;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4be40b03f2c0223;
#using script_4f9ce8d249a99f4a;
#using script_589df2aa09741eb8;
#using script_5a50f29bc1372ef3;
#using script_70413bfc82c28dc7;
#using script_762e73cd6088bff;
#using script_791d33f366fa4602;
#using script_7af2b8e26f12cabb;
#using script_7c5632db7555b4f5;
#using script_7e874027fd36f44f;
#using script_d462bf8415aa69a;
#using scripts\common\scripted_widgets;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\class;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\menus;
#using scripts\mp\spawnlogic;
#using scripts\mp\spectating;

#namespace frune_free_run_evo;

function main() {
  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  common::updatecommongametypedvars();
  game[#"hash_afc5977efa9bd5cf"] = {};
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!isDefined(var_cc391870082dcf41.var_2fbbb592a4127a39)) {
    var_cc391870082dcf41.var_2fbbb592a4127a39 = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_frune");
  }

  var_cc391870082dcf41.var_ce9f827624de9f5f = getdvarint(@ "hash_51ed2fd9390ffea5", var_cc391870082dcf41.var_2fbbb592a4127a39.var_1ba3ad338e77bb6a ?? 1);
  var_cc391870082dcf41.var_2ddfe36056b858d0 = getdvarfloat(@ "hash_ea12f09997b119d8", var_cc391870082dcf41.var_2fbbb592a4127a39.var_5ff86ed2e4472191 ?? 4);
  var_cc391870082dcf41.var_e5db2ad69bda179b = getdvarint(@ "hash_993db2aefc70b529", var_cc391870082dcf41.var_2fbbb592a4127a39.var_63f625ab9b2e6dfa ?? 0);
  var_cc391870082dcf41.var_42de21d3a24f6797 = getdvarint(@ "hash_af2fd17f72080da9", var_cc391870082dcf41.var_2fbbb592a4127a39.var_629157bf510e40c2 ?? 1);
  var_cc391870082dcf41.var_b1501e30fc6ffc70 = getdvarint(@ "hash_2056479b43f4b21", var_cc391870082dcf41.var_2fbbb592a4127a39.var_a451588f6ba3834a ?? 1);
  var_cc391870082dcf41.var_e86ace2672c2a256 = getdvarint(@ "hash_512e3daff304e062", var_cc391870082dcf41.var_2fbbb592a4127a39.var_32a8fea418e8eeeb ?? 0);
  var_cc391870082dcf41.var_aa4094dbfbb439f1 = getdvarint(@ "hash_66de6716c34c1f31", var_cc391870082dcf41.var_2fbbb592a4127a39.var_1f12b1cf6504dbd4 ?? 1);
  var_cc391870082dcf41.var_cdcc4702644fb40d = getdvarint(@ "hash_3c91fbf02af78812", var_cc391870082dcf41.var_2fbbb592a4127a39.var_8c3836e4862fa581 ?? 3);
  var_cc391870082dcf41.var_b6baa88473a824e1 = getdvarint(@ "hash_4e790ff5931493ca", var_cc391870082dcf41.var_2fbbb592a4127a39.var_60b0465e79c3e53d ?? 1);
  var_cc391870082dcf41.var_62e75879d10527f3 = getdvarint(@ "hash_451c4eaaec45be30", var_cc391870082dcf41.var_2fbbb592a4127a39.var_12ffddeaf899ba81 ?? 0);
  var_cc391870082dcf41.var_1f482f42b0072192 = getdvarint(@ "hash_bdf0a34ae842c54f", var_cc391870082dcf41.var_2fbbb592a4127a39.var_b3d47164f4b1fb36 ?? 0);
  var_cc391870082dcf41.var_1c5b086d3bc7aead = getdvarint(@ "hash_8526dc6739b1429d", var_cc391870082dcf41.var_2fbbb592a4127a39.var_f56d2a85f28ceb76 ?? 1);
  var_cc391870082dcf41.var_495800f29bb0acd4 = getdvarint(@ "hash_9cb3d5c5cf722744", var_cc391870082dcf41.var_2fbbb592a4127a39.var_ba35ae8091105ed ?? 1);
  var_cc391870082dcf41.var_3ad8603ed9b0723b = getdvarint(@ "hash_fe319f90aaf3b545", var_cc391870082dcf41.var_2fbbb592a4127a39.var_93f749b1e84b79ba ?? 1000);
  var_cc391870082dcf41.var_ec90ab50128015c = getdvarint(@ "hash_6a4a851adbd12a96", var_cc391870082dcf41.var_2fbbb592a4127a39.var_ce82f48d0e9f6545 ?? 1);
  var_cc391870082dcf41.var_f6a177f6d3e62463 = getdvarint(@ "hash_9d08553279aa6eef", var_cc391870082dcf41.var_2fbbb592a4127a39.var_b409a82c04f2cad2 ?? 30000);
  var_cc391870082dcf41.var_979cf85c0f407975 = getdvarint(@ "hash_85735de91262067b", var_cc391870082dcf41.var_2fbbb592a4127a39.var_1075959c16675be ?? 0);
  var_cc391870082dcf41.var_97f19e1eeb7a467c = getdvarfloat(@ "hash_5eed5643062c6617", var_cc391870082dcf41.var_2fbbb592a4127a39.var_41de28f3394266fc ?? 2);
  var_cc391870082dcf41.var_f3c4dc835a629017 = getdvarint(@ "hash_389e9a6dd62a7043", var_cc391870082dcf41.var_2fbbb592a4127a39.var_d372ebdcf838f26e ?? 0);
  var_cc391870082dcf41.var_13aedfadc6d2b151 = getdvarint(@ "hash_7b2871cd1cce3040", var_cc391870082dcf41.var_2fbbb592a4127a39.var_75cae4ef961745c3 ?? 1);
  var_cc391870082dcf41.var_e151c0af80a3ad2e = getdvarint(@ "hash_882cfe33fced6f20", var_cc391870082dcf41.var_2fbbb592a4127a39.var_52c82bec1fa82cab ?? 1);
  var_cc391870082dcf41.var_4878d12f6f1c320f = utility::function_4b74c15943231980(getdvarint(@ "hash_61144af46b8178c8", var_cc391870082dcf41.var_2fbbb592a4127a39.var_99154d702b7d5cbd ?? 10));
  var_cc391870082dcf41.var_7deb2b87c100328c = getdvarint(@ "hash_41e75cc97c511e26", 1);
  var_cc391870082dcf41.var_150cbad0a1859804 = getdvarint(@ "hash_f02e4e9cbf9e517b", var_cc391870082dcf41.var_2fbbb592a4127a39.var_3c1ca135873285d0 ?? 0);
  setDvar(@ "hash_606b9abf1a1ec029", -1000);
  setDvar(@ "bg_falldamageminheight", 3100);
  setDvar(@ "bg_falldamagemaxheight", 3200);
  level.var_702ea1a2fc683e54 = getdvarint(@ "hash_a04518df9d9f211e", getmatchrulesdata("commonOption", "overrideScoringOnKillsFFA") ?? 0);
  level.onstartgametype = &onstartgametype;
  level.var_4ed23f79539afcb0 = 0;
  level.var_b301fb5fca6e1388 = [];
  level.onplayerconnect = &onplayerconnect;
  level.onplayerdisconnect = &onplayerdisconnect;
  level.getspawnpoint = &namespace_ded8111a82138b68::function_f9611ee0a0d07187;
  level.ontimelimit = &ontimelimit;
  level.endgame = &function_4c8a3a019b1374c8;
  level.modeonspawnplayer = &onplayerspawn;
  level.onplayerdamaged = &onplayerdamaged;
  level.var_29c1e82ec1325523 = &function_bb8b355d1daea488;
  level.var_5e94a673782a6314 = &function_8bd80b07029ff212;
  level.modifyplayerdamage = &modifyplayerdamage;
  level.blockweapondrops = 1;
  level.overridetimelimitclock = 10;
  level.disableforfeit = 1;
  level.var_578fa1a580a1bc21 = &function_49d74288e86abd6d;
  disconnect_event_aggregator::function_f460203966e88ab0(&function_ce323339907d05fa);
  utility::registersharedfunc(#"hash_d69fad2b06d16ec5", #"hash_25c85cd46694dd52", &function_efb4d650159d4cb);
  setteammode("ffa");

  level thread function_18b22f1ea0d60d61();

  level thread namespace_ded8111a82138b68::init();
  level thread namespace_7a7cdcbf32a03f17::init();
  level thread namespace_c41f357b2d127aee::init();
  level thread namespace_27888f54e9b5bb16::init();
  level thread namespace_ba75067bc2bf92bc::init();
  level thread namespace_44b2c6ca51f10854::init();
  level thread namespace_94a725a4853ac529::init();
  level thread namespace_b3664c4653e43183::init();
  level thread namespace_7c6dca53aabecd8e::init();
  level thread namespace_7c27bd53aa722187::init();
  level thread namespace_2dcfcd87c7be8a15::init();
  level thread namespace_596312de8f8f3064::init();
  level thread namespace_1cac7a6a80266fcc::init();
}

function function_efb4d650159d4cb(player, additionaleventparams = []) {
  additionaleventparams[#"kill_amount"] = player.var_1ae950ea7671389d.var_84b9cdcdd98678cb ?? 0;
  additionaleventparams[#"reload_amount"] = player.var_1ae950ea7671389d.var_b068e106117c8b4e ?? 0;
  return additionaleventparams;
}

function private initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata(1);
}

function private onplayerconnect(player) {
  if(!level.gameended && player.pers[#"hash_728cbcbfbe4a7f9c"] == #"stopped") {
    player.pers[#"hash_728cbcbfbe4a7f9c"] = #"started";
  }

  player.current_weapon = undefined;
  player.var_1ae950ea7671389d = {
    #var_f3f0c8973953f4d5: 0, #var_18293adcc77e8ac5: 0, #var_88b6290864fae386: 0, #var_b068e106117c8b4e: 0, #var_dd64197455956651: [], #var_a29dd559ee99f24d: [], #var_f7f77add9ccca410: [], #var_546094b50f04eeba: [], #var_e9402cc2764ece1a: [], #var_84b9cdcdd98678cb: 0, #var_328df64682b9ec5c: 0, #var_f5a96581fe746943: namespace_27888f54e9b5bb16::function_a3a4bf509f50b65e() ?? 0, #var_59e2fdeca3342c99: 0, #var_b2c9df167adcea1b: 0, #var_5271a39f8b21d4a3: 0, #var_2dbea8ea2c8af83b: 0, #var_a882e795141bf183: 0, #var_9edcb06427e136cc: 0, #zoneindex: 0
  };
  player thread namespace_c41f357b2d127aee::function_3abb5b856fc03d10();
  player thread namespace_c41f357b2d127aee::function_35a441a1867a3b39(player);
  player thread namespace_c41f357b2d127aee::function_1c6d21480ed20b1f(player);
  player thread function_541ead12eeef804b(player);
  player thread function_e65cb2300b1d85(player);
  player thread function_ab5196100d625c8a(player);
  player thread function_be99deec6a154153(player);
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(var_cc391870082dcf41.var_7deb2b87c100328c) {
    player namespace_2dcfcd87c7be8a15::function_cbc2bc1bb506cbcd();
  }

  namespace_27888f54e9b5bb16::function_a4e3a49755aa5bef();

  if(utility::flag("frune_music_start")) {
    musicbank_utility::function_5aca66c390aa347d(player, #"mp_freerun_start");
    utility::delaycall(1, &musicbank_utility::function_5aca66c390aa347d, player, #"hash_9bdc077c73dd04f2");
  }

  namespace_ded8111a82138b68::function_c550caa7c086c7d2(player);
  player setsoundsubmix("mp_sat_freerun_submix");
}

function private function_e65cb2300b1d85(player) {
  player endon(#"death_or_disconnect");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_593840112d599ff4 = var_cc391870082dcf41.var_1c5b086d3bc7aead && var_cc391870082dcf41.var_ec90ab50128015c;

  if(var_593840112d599ff4) {
    if(!isDefined(var_2b0dcb439734c028)) {
      var_2b0dcb439734c028 = scripted_widgets::function_652736891a41e948("scripted_widget_input_prompts_frun_checkpoints");
    }

    player thread scripted_widgets::create("scripted_widget_input_prompts_frun_checkpoints", var_2b0dcb439734c028);
  }

  while(player && player isconnected()) {
    var_79388fe85b6eb698 = function_686b97d7146deee6(player);
    var_3bc6046891eca250 = function_94d5ac71bb49712e(player);
    var_d9f2beaee4f21ad0 = utility::function_6f5d2e1f1ff70482(var_cc391870082dcf41.var_f6a177f6d3e62463 - namespace_27888f54e9b5bb16::function_76ba268d368eed64(player));
    var_cfad14f67f04859a = max(0, var_d9f2beaee4f21ad0);

    if(var_cc391870082dcf41.var_62e75879d10527f3) {
      if(var_cc391870082dcf41.var_ec90ab50128015c) {
        var_e3d5677f0a91914c = "<dev string:x24>" + var_cfad14f67f04859a;
        var_5eef2e9bc55aa5fa = var_79388fe85b6eb698 ? (1, 1, 1) : (0.75, 0.75, 0.75);
        printtoscreen2d(75, 1000, var_e3d5677f0a91914c, var_5eef2e9bc55aa5fa, 2);
      }

      if(var_cc391870082dcf41.var_495800f29bb0acd4) {
        var_dfb68417983a2af4 = "<dev string:x32>";
        var_81c0616c052fcb72 = var_3bc6046891eca250 ? (1, 1, 1) : (0.75, 0.75, 0.75);
        printtoscreen2d(75, 1050, var_dfb68417983a2af4, var_81c0616c052fcb72, 2);
      }
    }

    if(var_593840112d599ff4) {
      if(var_79388fe85b6eb698) {
        player thread scripted_widgets::function_981da8ea23741d2c("scripted_widget_input_prompts_frun_checkpoints", #"nextcheckpoint");
      } else {
        player thread scripted_widgets::function_17cb4d316aab4821("scripted_widget_input_prompts_frun_checkpoints", #"nextcheckpoint");
      }

      if(var_3bc6046891eca250) {
        player thread scripted_widgets::function_981da8ea23741d2c("scripted_widget_input_prompts_frun_checkpoints", #"resetcheckpoint");
      } else {
        player thread scripted_widgets::function_17cb4d316aab4821("scripted_widget_input_prompts_frun_checkpoints", #"resetcheckpoint");
      }
    }

    player setclientomnvar("ui_free_run_checkpoint_skip_seconds_disabled", var_cfad14f67f04859a);
    player setclientomnvar("ui_free_run_checkpoint_skip_enabled", var_79388fe85b6eb698);
    player setclientomnvar("ui_free_run_checkpoint_reset_enabled", var_3bc6046891eca250);
    waitframe();
  }
}

function private function_541ead12eeef804b(player) {
  player endon(#"death_or_disconnect");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(var_cc391870082dcf41.var_13aedfadc6d2b151) {
    if(!isDefined(var_12be1080c2f4606b)) {
      var_12be1080c2f4606b = scripted_widgets::function_652736891a41e948("scripted_widget_frun_evo_grapple_gun_hint");
    }

    if(!scripted_widgets::is_active(var_12be1080c2f4606b)) {
      player thread scripted_widgets::create("scripted_widget_frun_evo_grapple_gun_hint", var_12be1080c2f4606b);
    }
  } else {
    return;
  }

  while(player && player isconnected()) {
    var_6826778503f36daf = function_142e08ba582267cf(player);

    if(var_cc391870082dcf41.var_f3c4dc835a629017) {
      var_1d8ebbd892674a0 = "<dev string:x3b>";
      var_f5c0fe1662ce9e16 = var_6826778503f36daf ? (0, 1, 0) : (0.75, 0.75, 0.75);
      printtoscreen2d(75, 1000, var_1d8ebbd892674a0, var_f5c0fe1662ce9e16, 2);
    }

    if(var_6826778503f36daf) {
      player thread scripted_widgets::set_state("scripted_widget_frun_evo_grapple_gun_hint", "Show");
    } else {
      player thread scripted_widgets::set_state("scripted_widget_frun_evo_grapple_gun_hint", "Hide");
    }

    waitframe();
  }
}

function function_6f77d9609644f225(player) {
  player.var_1ae950ea7671389d.var_e1131634a13f87ef = undefined;
}

function private function_142e08ba582267cf(player) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!var_cc391870082dcf41.var_13aedfadc6d2b151) {
    return false;
  }

  zoneindex = player.var_1ae950ea7671389d.zoneindex;
  var_9edcb06427e136cc = player.var_1ae950ea7671389d.var_9edcb06427e136cc;

  if(zoneindex != 5) {
    return false;
  }

  if(var_9edcb06427e136cc < 8 || var_9edcb06427e136cc > 15) {
    return false;
  }

  var_e54fdf152a7e7fbb = player.var_1ae950ea7671389d.var_e9402cc2764ece1a[zoneindex][var_9edcb06427e136cc] ?? 0;

  if(var_e54fdf152a7e7fbb < var_cc391870082dcf41.var_e151c0af80a3ad2e) {
    return false;
  }

  currenttimems = gettime();
  var_94a4fafea6946b3d = currenttimems - (player.var_1ae950ea7671389d.var_e1131634a13f87ef ?? currenttimems);

  if(var_94a4fafea6946b3d > var_cc391870082dcf41.var_4878d12f6f1c320f) {
    return false;
  }

  if(!isDefined(player.var_1ae950ea7671389d.var_e1131634a13f87ef)) {
    player.var_1ae950ea7671389d.var_e1131634a13f87ef = currenttimems;
  }

  return true;
}

function private function_ab5196100d625c8a(player) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(var_cc391870082dcf41.var_1f482f42b0072192) {
    player notifyonplayercommand("skip_to_next_checkpoint", "+frag");
    player notifyonplayercommand("reset_to_current_checkpoint", "+smoke");
  }

  if(!var_cc391870082dcf41.var_1f482f42b0072192 && var_cc391870082dcf41.var_62e75879d10527f3 && !isbot(player)) {
    player notifyonplayercommand("<dev string:x4b>", "<dev string:x63>");
    player notifyonplayercommand("<dev string:x71>", "<dev string:x8d>");
    player notifyonplayercommand("<dev string:x4b>", "<dev string:x9b>");
    player notifyonplayercommand("<dev string:x71>", "<dev string:xa2>");
  }
}

function private function_be99deec6a154153(player) {
  self notify(#"hash_72b175e223656e9a");
  self endon(#"hash_72b175e223656e9a");

  while(player) {
    player.var_1ae950ea7671389d.var_200b73194ecf6485 = 0;
    var_45b07bdf287535ca = player utility::waittill_any_return("skip_to_next_checkpoint", "reset_to_current_checkpoint");

    if(!var_45b07bdf287535ca || !player) {
      continue;
    }

    switch (var_45b07bdf287535ca) {
      case #"hash_191c68929c8adca9":
        function_c5d13dd7e4d7f44b(player);
        break;
      case #"hash_296cfc637f982569":
        function_86ab1aeb8d15373(player);
        break;
      default:
        break;
    }

    var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
    player.var_1ae950ea7671389d.var_200b73194ecf6485 = 1;
    wait var_cc391870082dcf41.var_97f19e1eeb7a467c;
  }
}

function private function_686b97d7146deee6(player) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!var_cc391870082dcf41.var_ec90ab50128015c) {
    return false;
  }

  if(player.var_1ae950ea7671389d.var_200b73194ecf6485) {
    return false;
  }

  if(namespace_27888f54e9b5bb16::function_76ba268d368eed64(player) <= var_cc391870082dcf41.var_f6a177f6d3e62463) {
    return false;
  }

  zoneindex = player.var_1ae950ea7671389d.zoneindex;
  var_9edcb06427e136cc = player.var_1ae950ea7671389d.var_9edcb06427e136cc;

  if(!(isDefined(zoneindex) && isDefined(var_9edcb06427e136cc)) || zoneindex <= 1 && var_9edcb06427e136cc <= 1) {
    return false;
  }

  var_8041bf9296ea3c20 = namespace_ded8111a82138b68::function_879e36be517c8598();
  var_af0fe6911b642e7c = var_8041bf9296ea3c20.var_b372fa9b906c356b - 1;

  if(player.var_1ae950ea7671389d.var_a2a675cd5ce7825.var_b372fa9b906c356b >= var_af0fe6911b642e7c) {
    return false;
  }

  var_e54fdf152a7e7fbb = player.var_1ae950ea7671389d.var_e9402cc2764ece1a[zoneindex][var_9edcb06427e136cc] ?? 0;

  if(var_e54fdf152a7e7fbb < var_cc391870082dcf41.var_979cf85c0f407975) {
    return false;
  }

  return true;
}

function private function_c5d13dd7e4d7f44b(player) {
  if(!function_686b97d7146deee6(player)) {
    return;
  }

  player thread namespace_ba75067bc2bf92bc::function_254ea37e913e3c00(player);
  namespace_ded8111a82138b68::function_9896bb059895d97(player);
}

function private function_94d5ac71bb49712e(player) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!var_cc391870082dcf41.var_495800f29bb0acd4) {
    return false;
  }

  if(player.var_1ae950ea7671389d.var_200b73194ecf6485) {
    return false;
  }

  if(namespace_27888f54e9b5bb16::function_76ba268d368eed64(player) <= var_cc391870082dcf41.var_3ad8603ed9b0723b) {
    return false;
  }

  return true;
}

function private function_86ab1aeb8d15373(player) {
  if(!function_94d5ac71bb49712e(player)) {
    return;
  }

  player thread namespace_ba75067bc2bf92bc::function_560b21c5a425f69e(player);
  namespace_ded8111a82138b68::function_829dfb8cf6166f33(player);
}

function private onplayerdisconnect(player) {
  level thread namespace_ba75067bc2bf92bc::function_b90947072f2f81c1(player);
  player thread scripted_widgets::destroy("scripted_widget_input_prompts_frun_checkpoints");
  player thread scripted_widgets::destroy("scripted_widget_frun_evo_grapple_gun_hint");
  namespace_27888f54e9b5bb16::function_a4e3a49755aa5bef();
}

function private function_49d74288e86abd6d() {
  if(namespace_27888f54e9b5bb16::function_28ad61cb6b5e840c(self)) {
    return self.var_1ae950ea7671389d.var_328df64682b9ec5c;
  }

  return gettime();
}

function private function_ce323339907d05fa(player) {
  player game_utility::stopkeyearning(level.endgamewinner ?? "all");

  if(level.gameended || player.matchbonus > 0) {
    return;
  }

  if(!namespace_27888f54e9b5bb16::function_28ad61cb6b5e840c(player)) {
    return;
  }

  var_ae3586f008b36f1 = (gettime() - (game["startTimeFromMatchStart"] ?? 0)) / 1000;
  playerscore = player gamelogic_mp::calculatematchbonus(#"win", var_ae3586f008b36f1);
  player.matchbonus = playerscore;
  player gamelogic_mp::givematchbonus("win", playerscore);
}

function private modifyplayerdamage(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2) {
  if(isPlayer(eattacker)) {
    return 0;
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!var_cc391870082dcf41.var_e86ace2672c2a256 && smeansofdeath == "MOD_CRUSH") {
    return 0;
  }

  if(smeansofdeath == "MOD_FALLING") {
    if(idamage >= 100) {
      victim thread function_a95e26639e732b21(victim);
    }

    return 0;
  }

  return idamage;
}

function private function_a95e26639e732b21(player) {
  self notify(#"hash_92cf1eb39a11fb86");
  self endon(#"hash_92cf1eb39a11fb86");
  namespace_ded8111a82138b68::function_6c7105f996cfb744(player);
}

function private onstartgametype() {
  setclientnamemode("auto_change");

  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivehinttext(entry, &"hash_2a05930690271b49");
  }

  spawnlogic::setactivespawnlogic(#"default");
  spawnlogic::function_6dbabb72223a4bca();
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_e2bf4a9ddf11bc78(spawnkey);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start", "mp_dm_spawn_start", undefined, 1);
    spawnlogic::function_9bd2654564d3372d(#"primary", #"primary", "mp_dm_spawn");
    spawnlogic::function_9bd2654564d3372d(#"fallback", #"fallback", "mp_tdm_spawn_secondary", undefined, 1);
  }

  spawnlogic::finalizemap();
  level.quickmessagetoall = 1;

  if(isDefined(level.var_dba053ed1cfdefa0)) {
    level thread[[level.var_dba053ed1cfdefa0]]();
  }
}

function private onplayerspawn(spawndata) {
  level notify(#"spawned_player");
  thread function_7d4110829f4ddb5();
  thread function_afe6d42eac36bc69();
  thread function_4d6cfee0485fdbc1();
  namespace_27888f54e9b5bb16::function_a4e3a49755aa5bef();
  thread namespace_94a725a4853ac529::function_ca7da31bda8e254c();
  thread namespace_94a725a4853ac529::function_183ded8ab72ea1da();
  thread namespace_94a725a4853ac529::function_a7538c20aa2dd747();
  thread namespace_94a725a4853ac529::function_fa8cd9286636aa86();
}

function function_4d6cfee0485fdbc1() {
  self waittill(#"giveloadout");

  if(!self) {
    return;
  }

  class::loadout_clearperks();
  perk::giveperk("specialty_no_target");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(var_cc391870082dcf41.var_42de21d3a24f6797) {
    perk::giveperk("specialty_adaptive_ads_speed");
  }

  val::set("frune_player_val", "collide_with_players", 0);
  val::set("frune_player_val", "ignore_ascender_collision", 1);
  val::set("frune_player_val", "weapon_switch", 0);
  function_c19956ed01128b1d(self);
}

function function_7d4110829f4ddb5() {
  self endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait 0.1;

  if(!self) {
    return;
  }

  namespace_c41f357b2d127aee::function_b90bc384cbf8537a(self, self.var_1ae950ea7671389d.var_caed4acc269c7041);
}

function function_afe6d42eac36bc69() {
  self endon(#"game_ended");
  self endon(#"disconnect");
  val::set("toggle_execution", "execution_attack", 0);
  self function_3181733c19782bcc(0);
  self function_134cd2c60d3a7edf(0);
  self waittill(#"giveloadout");

  if(!self) {
    return;
  }

  val::set("toggle_execution", "execution_attack", 0);
}

function private onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {}

function private onplayerdamaged(einflictor, eattacker, victim, idamage, idflags, smeansofdeath, objweapon, var_ca02bfdd611a56f4, vpoint, vdir, shitloc, psoffsettime, modelindex, partname, lightarmordamage) {}

function private ontimelimit() {
  thread function_3b70154f87c66b9d();
}

function function_c19956ed01128b1d(player) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!var_cc391870082dcf41.var_b1501e30fc6ffc70) {
    return;
  }

  player utility::function_32b24db3127bff40(#"frune_player_racing_trail", #"off");
  player utility::function_32b24db3127bff40(#"frune_player_racing_trail", #"on");
}

function function_e8f4bdacae514c81(player) {
  level endon(#"game_ended");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(namespace_27888f54e9b5bb16::function_28ad61cb6b5e840c(player)) {
    return;
  }

  player thread namespace_ba75067bc2bf92bc::function_ae6206f684bbf151(player);
  namespace_27888f54e9b5bb16::function_b5fd5ae9eb439ed5(player);
  namespace_27888f54e9b5bb16::function_a4e3a49755aa5bef();
  setomnvar(o "hash_bee6b42da35c2333", var_cc391870082dcf41.var_44f7e6549b9e6660.var_2432c465f4c82730.size);

  if(namespace_27888f54e9b5bb16::function_bccf2e7ccbcd2299(player)) {
    function_44939156d9f63618(player);
  }

  wait var_cc391870082dcf41.var_2ddfe36056b858d0;
  function_59cb3f6a06c20c5d(player);

  if(namespace_27888f54e9b5bb16::function_c590a853e39425f8()) {
    namespace_27888f54e9b5bb16::function_2cd83eafed2d9a50();
    namespace_ba75067bc2bf92bc::function_3c3209794fe4047a();
    function_3b70154f87c66b9d();
  }
}

function private function_7e69d19e2a320860() {
  level endon(#"start_game_ended");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!isPlayer(self) || !isalive(self)) {
    return;
  }

  self setclientomnvar(o "ui_round_end_title", game["round_end"]["victory"]);
  endreasontext = game["end_reason"]["free_run_finished_race"];
  self setclientomnvar(o "ui_round_end_reason", endreasontext);
  self setclientomnvar(o "post_game_state", 21);
  wait 4;
  game_utility::fadetoblackforplayer(self, 1, 0.5);
  self setclientomnvar(o "post_game_state", 0);
  game_utility::fadetoblackforplayer(self, 0);
}

function private function_44939156d9f63618(var_c8bb5d2c806d4c3f) {
  foreach(player in level.players) {
    player thread hud_message::showsplash("free_run_player_finished_callout", var_c8bb5d2c806d4c3f.clientid, var_c8bb5d2c806d4c3f);
  }
}

function private function_646954ae9722165a() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_5dae0c1dbababe01 = [];

  foreach(var_7ae5e59ac5735b1d in var_cc391870082dcf41.var_44f7e6549b9e6660.var_2432c465f4c82730) {
    player = player::getplayerforguid(var_7ae5e59ac5735b1d.guid);

    if(player) {
      var_5dae0c1dbababe01[var_5dae0c1dbababe01.size] = player;
    }
  }

  level.placement["all"] = var_5dae0c1dbababe01;
}

function private function_3b70154f87c66b9d() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(var_cc391870082dcf41.var_e5db2ad69bda179b) {
    return;
  }

  if(level.gameending) {
    return;
  }

  function_646954ae9722165a();
  level.gameending = 1;

  foreach(player in level.players) {
    function_59cb3f6a06c20c5d(player);
  }

  wait 1;
  endreasontext = game["end_reason"]["free_run_finished_race"];
  gamelogic_mp::onscorelimit(undefined, endreasontext);
}

function private function_4c8a3a019b1374c8(winner, endreasontext, nukedetonated) {
  function_646954ae9722165a();
  endreasontext = game["end_reason"]["free_run_finished_race"];
  endreasontextloss = game["end_reason"]["time_limit_reached"];
  gamelogic_mp::endgame_regularmp(winner, endreasontext, endreasontextloss, nukedetonated);
}

function private function_59cb3f6a06c20c5d(player) {
  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  player.nocorpse = 1;
  player.skipcorpse = 1;

  if(!namespace_27888f54e9b5bb16::function_c590a853e39425f8() && namespace_27888f54e9b5bb16::function_28ad61cb6b5e840c(player)) {
    player thread function_7e69d19e2a320860();
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(var_cc391870082dcf41.var_ce9f827624de9f5f) {
    player thread function_ef19476a614f41ec();
    return;
  }

  player freezecontrols(1);
  player playerhide();
}

function private function_ef19476a614f41ec() {
  level endon(#"game_ended");
  level.spectateoverride[self.pers["team"]].allowenemyspectate = 1;
  thread scripted_widgets::destroy("scripted_widget_input_prompts_frun_checkpoints");
  spectating::updatespectatesettings();
  menus::setspectator();
}

function private function_bb8b355d1daea488(player) {
  return namespace_27888f54e9b5bb16::function_28ad61cb6b5e840c(player);
}

function private function_8bd80b07029ff212(player) {
  if(namespace_27888f54e9b5bb16::function_28ad61cb6b5e840c(player)) {
    return 1;
  }

  var_b6e08be52d7e640a = !gamelogic_mp::function_73dde611c43b49d1();

  if(var_b6e08be52d7e640a) {
    return 2;
  }

  return 0;
}

function private onplayerscore(event, player, originalpoints, victim, eventinfo) {}

function dohalftimevo(attacker) {
  attacker dialog::leaderdialogonplayer(#"ffa_lead_first");
  newarray = arraysort(level.players, undefined, &function_f78f06ef8f09122);

  if(isDefined(newarray[1])) {
    newarray[1] dialog::leaderdialogonplayer(#"ffa_lead_second");
  }

  if(isDefined(newarray[2]) && newarray.size > 2) {
    newarray[2] dialog::leaderdialogonplayer(#"ffa_lead_third");
  }

  if(isDefined(newarray[newarray.size - 1]) && newarray.size > 3) {
    newarray[newarray.size - 1] dialog::leaderdialogonplayer(#"ffa_lead_last");
  }

  level.didhalfscorevoboost = 1;
}

function private function_f78f06ef8f09122(left, right) {
  return left.score >= right.score;
}

function private function_18b22f1ea0d60d61() {
  namespace_ec33f26de741e14e::function_5a52677cbdd3e5e5("<dev string:xab>");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  while(!var_cc391870082dcf41.var_afad088dc0cd7ba7) {
    waitframe();
  }

  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:xaf>", "<dev string:xab>", &function_98d055ab6851e15e, "<dev string:xb4>", "<dev string:xcf>");
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:xd4>", "<dev string:xab>", &function_ce2f4ada6b54487e, "<dev string:xe9>", "<dev string:xcf>");
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x105>", "<dev string:xab>", &function_b716dee3a4834dce, "<dev string:x121>", "<dev string:xcf>");
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x146>", "<dev string:xab>", &function_59cb5638812a60c2, "<dev string:x15f>", "<dev string:xcf>");
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x19a>", "<dev string:xab>", &function_cd0d5abb586964e7, "<dev string:x1b0>", "<dev string:xcf>");
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x1e5>", "<dev string:xab>", &function_3d3da41742c4bfd, "<dev string:x1f7>", "<dev string:xcf>");
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x228>", "<dev string:xab>", &function_8f24278cdfdb9b22, "<dev string:x241>", "<dev string:xcf>");
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x26a>", "<dev string:xab>", &function_4928dd331df16a15, "<dev string:x27d>", "<dev string:x2a6>", ["<dev string:x2ad>"]);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x2ba>", "<dev string:xab>", &function_4928dd331df16a15, "<dev string:x27d>", "<dev string:x2a6>", ["<dev string:x2cc>"]);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x2d8>", "<dev string:xab>", &function_4928dd331df16a15, "<dev string:x27d>", "<dev string:x2a6>", ["<dev string:x2f3>"]);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x309>", "<dev string:xab>", &function_4928dd331df16a15, "<dev string:x27d>", "<dev string:x2a6>", ["<dev string:x325>"]);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x33c>", "<dev string:xab>", &function_4928dd331df16a15, "<dev string:x27d>", "<dev string:x2a6>", ["<dev string:x354>"]);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x36e>", "<dev string:xab>", &function_4928dd331df16a15, "<dev string:x27d>", "<dev string:x2a6>", ["<dev string:x382>"]);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x391>", "<dev string:xab>", &function_4928dd331df16a15, "<dev string:x27d>", "<dev string:x2a6>", ["<dev string:x3ab>"]);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x3c0>", "<dev string:xab>", &function_4928dd331df16a15, "<dev string:x27d>", "<dev string:x2a6>", ["<dev string:x3d9>"]);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x3f7>", "<dev string:xab>", &function_4928dd331df16a15, "<dev string:x27d>", "<dev string:x2a6>", ["<dev string:x412>"]);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x432>", "<dev string:xab>", &function_4928dd331df16a15, "<dev string:x27d>", "<dev string:x2a6>", ["<dev string:x44c>"]);
  function_9b5bd63bbb151746();
  namespace_ec33f26de741e14e::function_67acbc0c7e614803("<dev string:x46b>", "<dev string:xab>");
}

function private function_9b5bd63bbb151746() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  foreach(zoneinfo in var_cc391870082dcf41.var_afad088dc0cd7ba7) {
    foreach(var_bbef77e21affe6c in zoneinfo) {
      var_9edcb06427e136cc = var_bbef77e21affe6c.checkpoint.var_9edcb06427e136cc;
      zoneindex = var_bbef77e21affe6c.checkpoint.zoneindex;
      var_c99692f6ad82be3c = zoneindex < 10 ? "<dev string:x478>" + zoneindex : zoneindex;
      command = "<dev string:x47a>" + zoneindex + "<dev string:x490>" + var_9edcb06427e136cc;
      namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90(command, "<dev string:xab>", &function_ce2f4ada6b54487e, "<dev string:x492>", "<dev string:x49e>" + var_c99692f6ad82be3c, [zoneindex, var_9edcb06427e136cc]);
    }
  }
}

function private function_f07ceb2fdbb97f90(name, function, help, path, var_b054babccc6dec6) {
  if(!isDefined(path)) {
    path = "<dev string:x4b0>";
  }

  if(!isDefined(var_b054babccc6dec6)) {
    var_b054babccc6dec6 = [];
  }

  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90(name, "<dev string:xab>", function, help, path, var_b054babccc6dec6);
}

function function_d660450ac1c6adde(player) {
  if(!player) {
    assertmsg("<dev string:x4b1>");
    return;
  }

  start = player getEye();
  dir = anglesToForward(player getplayerangles());
  end = start + 8000 * dir;
  trace = trace::_bullet_trace(start, end, 1, player);
  target = undefined;

  if(isPlayer(trace["<dev string:x4e4>"]) && player::isreallyalive(trace["<dev string:x4e4>"])) {
    target = trace["<dev string:x4e4>"];
  }

  return target;
}

function private function_98d055ab6851e15e(host, args) {
  level thread utility::function_72ef0ebf3a428eb9("<dev string:x4eb>", 30);
  print("<dev string:x525>");

  foreach(name, command in level.var_6ee9e53b11ece9ae.categories["<dev string:xab>"].var_9be41309e0120f50) {
    print(name + "<dev string:x53e>" + (command.help ?? "<dev string:x541>") + "<dev string:x53e>" + command.function);
  }
}

function private function_cd0d5abb586964e7(host, args) {
  var_8005b965951cc17 = namespace_ec33f26de741e14e::function_7fb3afaa98ee9eeb("<dev string:xab>");
  var_8005b965951cc17.var_7fa2185b014deaa4 = !var_8005b965951cc17.var_7fa2185b014deaa4;
  level thread function_3480ead251c6707(var_8005b965951cc17.var_7fa2185b014deaa4);
}

function private function_3480ead251c6707(enabled) {
  self notify(#"hash_89409d96b9e33359");
  self endon(#"hash_89409d96b9e33359");

  if(!enabled) {
    return;
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  while(true) {
    zoneindex = 0;
    var_93a25a0f57ffdce9 = undefined;
    player = level.players[0];

    if(!player) {
      waitframe();
      continue;
    }

    function_70dc3506340774cf(player);
    function_66b7eaa46b20d154(player);

    foreach(zoneinfo in var_cc391870082dcf41.var_afad088dc0cd7ba7) {
      foreach(var_bbef77e21affe6c in zoneinfo) {
        distancesq = distancesquared(player.origin, var_bbef77e21affe6c.checkpoint.origin);

        if(distancesq < 5000000) {
          function_3856b08552cf6bc6(var_bbef77e21affe6c);
        }

        if(var_93a25a0f57ffdce9) {
          line(var_bbef77e21affe6c.checkpoint.origin, var_93a25a0f57ffdce9.checkpoint.origin, (0, 0, 1), 1, 0, 1);
        }

        var_93a25a0f57ffdce9 = var_bbef77e21affe6c;
      }

      zoneindex++;
    }

    waitframe();
  }
}

function private function_3d3da41742c4bfd(host, args) {
  var_8005b965951cc17 = namespace_ec33f26de741e14e::function_7fb3afaa98ee9eeb("<dev string:xab>");
  var_8005b965951cc17.var_42a47e4d0e8c77de = !var_8005b965951cc17.var_42a47e4d0e8c77de;
  level thread function_babfa1290207041d(var_8005b965951cc17.var_42a47e4d0e8c77de);
}

function private function_babfa1290207041d(enabled) {
  self notify(#"hash_2528335f5257ee82");
  self endon(#"hash_2528335f5257ee82");

  if(!enabled) {
    return;
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  foreach(var_55309bec4b854c42 in var_cc391870082dcf41.var_f8e00a304610b3b6) {
    if(!isDefined(var_55309bec4b854c42.var_3896b8fa7aec8fad)) {
      function_a687625d6669d44b(var_55309bec4b854c42);
    }
  }

  while(true) {
    player = level.players[0];

    if(!player) {
      waitframe();
      continue;
    }

    foreach(var_55309bec4b854c42 in var_cc391870082dcf41.var_f8e00a304610b3b6) {
      distancesq = distancesquared(player.origin, var_55309bec4b854c42.var_6ab40aa8be0ed609.origin);

      if(distancesq < 5000000) {
        function_71c23bdea028e328(var_55309bec4b854c42);
      }
    }

    waitframe();
  }
}

function private function_a687625d6669d44b(var_50da2b323998951c) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  foreach(var_55309bec4b854c42 in var_cc391870082dcf41.var_f8e00a304610b3b6) {
    if(var_55309bec4b854c42 == var_50da2b323998951c) {
      continue;
    }

    if(var_55309bec4b854c42.var_3896b8fa7aec8fad) {
      continue;
    }

    distancesq = distancesquared(var_55309bec4b854c42.var_6ab40aa8be0ed609.origin, var_50da2b323998951c.var_6ab40aa8be0ed609.origin);

    if(distancesq < 100000) {
      var_50da2b323998951c.var_3896b8fa7aec8fad = 1;
    }
  }
}

function private function_3856b08552cf6bc6(var_bbef77e21affe6c) {
  origin = var_bbef77e21affe6c.checkpoint.origin;

  if(!isDefined(var_bbef77e21affe6c.var_75928fbde7fc0f45)) {
    var_bbef77e21affe6c.var_75928fbde7fc0f45 = "<dev string:x551>" + var_bbef77e21affe6c.checkpoint.zoneindex + "<dev string:x558>" + var_bbef77e21affe6c.checkpoint.var_9edcb06427e136cc;
  }

  if(!isDefined(var_bbef77e21affe6c.var_22f577d676d4b731)) {
    var_bbef77e21affe6c.var_22f577d676d4b731 = "<dev string:x566>" + (var_bbef77e21affe6c.checkpoint.script_parameters ?? "<dev string:x4b0>") + (var_bbef77e21affe6c.checkpoint.var_59e2fdeca3342c99 ? "<dev string:x575>" : "<dev string:x589>");
  }

  loadout = var_bbef77e21affe6c.checkpoint.var_869e9b25183727a6;

  if(!isDefined(var_bbef77e21affe6c.var_8637c126dcf95da4)) {
    var_bbef77e21affe6c.var_8637c126dcf95da4 = "<dev string:x59e>" + loadout.debugname;
  }

  if(!isDefined(var_bbef77e21affe6c.var_e8a694b5d0e91253)) {
    var_bbef77e21affe6c.var_e8a694b5d0e91253 = "<dev string:x5a8>" + loadout.equipment.Wingsuit + "<dev string:x5b1>" + (loadout.weapons.weaponprimary ? loadout.weapons.weaponprimary.basenamehash : 0) + "<dev string:x5bc>" + (loadout.weapons.var_f8995ffbf8047610 ? loadout.weapons.var_f8995ffbf8047610.basenamehash : 0) + "<dev string:x5c9>" + loadout.equipment.tactical + "<dev string:x5d5>" + loadout.equipment.lethal;
  }

  print3d(origin, var_bbef77e21affe6c.var_75928fbde7fc0f45, (1, 1, 1), 1, 1, 1, 1);
  print3d(origin + (0, 0, -20), var_bbef77e21affe6c.var_22f577d676d4b731, (1, 1, 1), 1, 1, 1, 1);
  print3d(origin + (0, 0, -40), var_bbef77e21affe6c.var_8637c126dcf95da4, (1, 1, 1), 1, 1, 1, 1);
  print3d(origin + (0, 0, -60), var_bbef77e21affe6c.var_e8a694b5d0e91253, (1, 1, 1), 1, 1, 1, 1);
  box(origin, 0, (0, 0, 1), 0, 1);
  drawtrigger(var_bbef77e21affe6c.checkpoint, (0, 0, 1), 1);
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  foreach(spawnpoint in var_bbef77e21affe6c.checkpoint.a_spawn_points) {
    var_ed7f96be80d2f70f = !var_cc391870082dcf41.var_71b7ca7563cc2b95 && spawnpoint.var_94373324515af0b7 ? (0, 1, 0) : (0.75, 0.75, 0.75);
    box(spawnpoint.origin, 0, var_ed7f96be80d2f70f, 1, 1);
  }
}

function private function_71c23bdea028e328(var_55309bec4b854c42) {
  origin = var_55309bec4b854c42.var_6ab40aa8be0ed609.origin;

  if(!isDefined(var_55309bec4b854c42.var_e8a694b5d0e91253)) {
    var_55309bec4b854c42.var_e8a694b5d0e91253 = "<dev string:x5df>" + var_55309bec4b854c42.var_b07f3a3d6c5ba158 + "<dev string:x5e7>" + var_55309bec4b854c42.isequipment + "<dev string:x5f4>" + (var_55309bec4b854c42.var_b07f3a3d6c5ba158 ? "<dev string:x5fc>" : var_55309bec4b854c42.itemname ?? "<dev string:x4b0>");
  }

  if(!isDefined(var_55309bec4b854c42.shortdisplayname)) {
    var_55309bec4b854c42.shortdisplayname = "<dev string:x605>" + getsubstr(var_55309bec4b854c42.var_6ab40aa8be0ed609.var_cd5e74bab4c71437.model, 0, 15);
  }

  if(!var_55309bec4b854c42.var_3896b8fa7aec8fad) {
    print3d(origin + (0, 0, 60), var_55309bec4b854c42.var_e8a694b5d0e91253, (1, 1, 1), 1, 1, 1, 1);
    print3d(origin + (0, 0, 40), var_55309bec4b854c42.shortdisplayname, (1, 1, 1), 1, 1, 1, 1);
  }

  drawtrigger(var_55309bec4b854c42.var_6ab40aa8be0ed609, (1, 0.75, 0.75), 1);
}

function private function_70dc3506340774cf(player) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_8e8a8aacc07d7a85 = var_cc391870082dcf41.var_afad088dc0cd7ba7[player.var_1ae950ea7671389d.zoneindex][player.var_1ae950ea7671389d.var_9edcb06427e136cc];

  if(!var_8e8a8aacc07d7a85) {
    return;
  }

  var_b2bacc46aa83ae4f = var_8e8a8aacc07d7a85.checkpoint.origin;
  line(player.origin, var_b2bacc46aa83ae4f, (0, 0, 1), 1, 0, 1);
}

function private function_66b7eaa46b20d154(player) {
  var_5d2808acb2baf0ab = player.var_1ae950ea7671389d.var_5d2808acb2baf0ab;

  if(!var_5d2808acb2baf0ab) {
    return;
  }

  line(player.origin, var_5d2808acb2baf0ab.origin, (0, 1, 0), 1, 0, 1);
}

function private function_ce2f4ada6b54487e(host, args) {
  player = function_d660450ac1c6adde(host) ?? host;

  if(!isDefined(player)) {
    return;
  }

  zoneindex = int(args[0] ?? 1);
  var_9edcb06427e136cc = int(args[1] ?? 1);
  var_bbef77e21affe6c = namespace_ded8111a82138b68::function_93836aea1333e750(zoneindex, var_9edcb06427e136cc);
  player thread function_8265d8da04af0e50();
  var_bbef77e21affe6c.checkpoint namespace_ded8111a82138b68::function_453eed18285c9df7(player, var_bbef77e21affe6c.checkpoint, 1);
  newspawnpoint = player namespace_ded8111a82138b68::function_f9611ee0a0d07187();
  namespace_ded8111a82138b68::function_bbd98e9afa4895de(player, player.var_1ae950ea7671389d.var_a2a675cd5ce7825, newspawnpoint);
}

function private function_b716dee3a4834dce(host, args) {
  namespace_ded8111a82138b68::function_829dfb8cf6166f33(host);
}

function private function_59cb5638812a60c2(host, args) {
  namespace_ded8111a82138b68::function_9896bb059895d97(host);
}

function private function_4928dd331df16a15(host, args) {
  player = function_d660450ac1c6adde(host) ?? host;

  if(!isDefined(player)) {
    return;
  }

  part = args[0];

  if(!part) {
    return;
  }

  var_6af82a5dfeb6c41c = player utility::function_9f2c41c1dcc8c94(part, #"on");

  if(!var_6af82a5dfeb6c41c) {
    player utility::function_32b24db3127bff40(part, #"on");
    return;
  }

  player utility::function_32b24db3127bff40(part, #"off");
}

function function_d73a3ff7943a2f95(host, args) {
  player = function_d660450ac1c6adde(host) ?? host;

  if(!isDefined(player)) {
    return;
  }

  part = args[0];

  if(!part) {
    return;
  }

  state = args[1];

  if(!state) {
    return;
  }

  player utility::function_32b24db3127bff40(part, state);
}

function private function_8265d8da04af0e50() {
  self notify(#"hash_f9cfea93e2716678");
  self endon(#"hash_f9cfea93e2716678");
  self.var_1ae950ea7671389d.var_391bebe82698b3d4 = 1;
  waitframe();

  if(!self) {
    return;
  }

  self.var_1ae950ea7671389d.var_391bebe82698b3d4 = 0;
}

function private droptoground(origin) {
  contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1);

  if(!isDefined(ignoreents)) {
    ignoreents = [];
  }

  start = origin + (0, 0, 25);
  end = origin + (0, 0, -3000);
  result = trace::ray_trace(start, end, ignoreents, contents);

  if(result["<dev string:x60d>"] == 1 || result["<dev string:x616>"][2] <= -10000) {
    return origin;
  }

  return result["<dev string:x616>"];
}

function private function_d01545556cb3060d(player, destination, facing) {
  if(!(isDefined(player) && isDefined(destination) && isDefined(facing))) {
    return;
  }

  player setOrigin(destination);
  player setplayerangles(facing);
}

function private function_8f24278cdfdb9b22(host, args) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_23a26c9f664b6db2 = !var_cc391870082dcf41.var_23a26c9f664b6db2;
  iprintlnbold("<dev string:x61f>" + (var_cc391870082dcf41.var_23a26c9f664b6db2 ? "<dev string:x635>" : "<dev string:x63d>"));
}

# /