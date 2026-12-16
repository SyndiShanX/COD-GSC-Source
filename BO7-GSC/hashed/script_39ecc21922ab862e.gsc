/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39ecc21922ab862e.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_382bf8d77c4fd348;
#using script_405f357b051e0bc8;
#using script_5b21ba28a2525703;
#using scripts\common\callback_sequence;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\spawncamera;

#namespace namespace_3414fea804a39748;

function initialize() {
  if(!getmatchrulesdata("kothData", "enableKothShared")) {
    return;
  }

  level.var_3414fea804a39748 = {};
  level.var_3414fea804a39748.var_25b9531df6a0c1cf = getmatchrulesdata("kothData", "randomLocationOrder") || namespace_6c750c29e7368686::is_enabled();
  level.var_3414fea804a39748.var_7ab595df37d911bb = getmatchrulesdata("kothData", "zoneHoldScoreLoopFrequencySeconds");
  thread function_306f92cbc535101c();
  thread function_39636acee2329317();

  thread function_ac676f23b86223c9();
  utility::issharedfuncdefined(#"hash_509257e4c480c6b9", #"hash_cda4308a680a661b", 1);
  utility::issharedfuncdefined(#"hash_509257e4c480c6b9", #"hash_fe4eaea2df7a50a0", 1);
  utility::issharedfuncdefined(#"hash_509257e4c480c6b9", #"hash_78baf065cea30b57", 1);
  utility::issharedfuncdefined(#"hash_509257e4c480c6b9", #"hash_c12aeffe513b639b", 1);
  utility::issharedfuncdefined(#"hash_509257e4c480c6b9", #"hash_4356b4516dc478f2", 1);
}

function is_enabled() {
  return isDefined(level.var_3414fea804a39748);
}

function function_8ec2fb780e77b9e(game_object) {
  return istrue(game_object.var_8ec2fb780e77b9e);
}

function private function_306f92cbc535101c() {
  self notify(#"hash_1854467da5d71aa9");
  self endon(#"hash_1854467da5d71aa9");
  level endon(#"game_ended");
  utility::flag_wait("gameobject_system_pre_init");
  callback::function_dc654a4d4126a928(#"hash_92c01688276809dc", #"hash_6947ec89a1af6d69", &function_95620b3cb03d0ed9);
  callback::function_dc654a4d4126a928(#"hash_3c955b1e6fcd76eb", #"hash_6947ec89a1af6d69", &function_1cb0ea1c91f157da);
  callback::function_dc654a4d4126a928(#"hash_45277be78cb54c51", #"hash_6947ec89a1af6d69", &function_f8037fe509acb352);
  callback::function_dc654a4d4126a928(#"hash_a836ce9ab43d9e2", #"hash_6947ec89a1af6d69", &function_bf45bc39032e3cba);
  callback::function_dc654a4d4126a928(#"hash_2e3e0663aecb6f19", #"hash_6947ec89a1af6d69", &function_1e56136120092b81);
  callback::function_dc654a4d4126a928(#"hash_300ad54dcc9beab1", #"hash_6947ec89a1af6d69", &function_e71385b8ed01c719);
  callback::function_dc654a4d4126a928(#"hash_629949853fbabab8", #"hash_6947ec89a1af6d69", &function_1f71a88c466c8310);
}

function private function_95620b3cb03d0ed9(params) {
  game_object = params.game_object;
  game_object.var_853ef6611d34ff4b = gettime();
  function_a56e8aada400baa1(game_object);
}

function private function_1cb0ea1c91f157da(params) {
  game_object = params.game_object;
  player = params.player;
  var_7f4958ce4e4277c3 = namespace_277c922f0d0dc523::function_9b71aa2788e21706(game_object);
  var_e27bc252c707f28e = player.team == "all" || player.team == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(player.team) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(player.team) ? #"hash_ce911e3bbe99421f" : player.team == "none" || player.team == "neutral" ? #"hash_bb332da19f9944df" : undefined;

  if(var_7f4958ce4e4277c3 == var_e27bc252c707f28e) {
    player thread function_cb9700aa0c5f2bbf(game_object, player);
  }
}

function private function_f8037fe509acb352(params) {
  player = params.player;
  player notify(#"hash_c8dbb4f0fcdd8488");

  if(!isDefined(player.var_3414fea804a39748)) {
    player.var_3414fea804a39748 = {};
  }

  player.var_3414fea804a39748.var_db2b1dde1497a248 = undefined;
}

function private function_bf45bc39032e3cba(params) {
  game_object = params.game_object;
  player = params.var_dbd0d4c325a7ae15;
  var_2b03add3a518dea6 = params.var_2b03add3a518dea6;
  var_c910bf3474005992 = gettime();
  var_a84628ea46347aaa = gameobjects_common::function_ec6a6f9ce27e00d6(game_object);
  var_736c938f167ec33a = 0;
  var_97930f935e09ee73 = var_c910bf3474005992 - game_object.var_853ef6611d34ff4b <= 2100;

  if(level.var_1beb16b6708fb13c != var_a84628ea46347aaa) {
    level.var_1beb16b6708fb13c = var_a84628ea46347aaa;
    var_736c938f167ec33a = 1;
  }

  function_6753545e88425567(game_object, player, var_c910bf3474005992, 0, var_736c938f167ec33a, var_97930f935e09ee73);
  player notify(#"hash_e5641a09b9886df2", var_a84628ea46347aaa);

  foreach(var_bfcacfc3e65ffcb1 in var_2b03add3a518dea6) {
    function_6753545e88425567(game_object, var_bfcacfc3e65ffcb1, var_c910bf3474005992, 1, var_736c938f167ec33a, var_97930f935e09ee73);
  }
}

function private function_1e56136120092b81(params) {
  game_object = params.game_object;
  var_37224fffbf2ae428 = params.team_name;
  function_88843f8e155e0a40(game_object, var_37224fffbf2ae428);
  function_a56e8aada400baa1(game_object);
}

function private function_e71385b8ed01c719(params) {
  game_object = params.game_object;
  function_a56e8aada400baa1(game_object);
  game_object notify(#"hash_7406452701232584");
  game_object notify(#"hash_c8dbb4f0fcdd8488");
}

function private function_1f71a88c466c8310(params) {
  game_object = params.game_object;
  function_88843f8e155e0a40(game_object);
  function_a56e8aada400baa1(game_object);
}

function private function_6753545e88425567(game_object, player, var_c910bf3474005992, var_9be0918c8230e308, var_736c938f167ec33a, var_97930f935e09ee73) {
  var_1aadc49467d8cbcf = 3.40282e+38;

  if(isDefined(player.var_3414fea804a39748.var_ebecc5927e197b1a)) {
    var_1aadc49467d8cbcf = var_c910bf3474005992 - player.var_3414fea804a39748.var_ebecc5927e197b1a;
  }

  if(!isDefined(player.var_3414fea804a39748)) {
    player.var_3414fea804a39748 = {};
  }

  player.var_3414fea804a39748.var_ebecc5927e197b1a = var_c910bf3474005992;
  profilestart();
  params = {};
  params.game_object = game_object;
  params.player = player;
  params.var_9be0918c8230e308 = var_9be0918c8230e308;
  params.var_736c938f167ec33a = var_736c938f167ec33a;
  params.var_76e9eb89ea7138e3 = var_1aadc49467d8cbcf <= 7000 && !var_736c938f167ec33a;
  params.var_97930f935e09ee73 = var_97930f935e09ee73;
  utility::callsharedfunc(#"hash_509257e4c480c6b9", #"hash_4356b4516dc478f2", params);
  profilestop();
}

function private function_bb1924ca969ac82f(game_object, var_37224fffbf2ae428) {
  self notify(#"hash_29c2bd235da60613");
  self endon(#"hash_29c2bd235da60613");
  level endon(#"game_ended");
  game_object endon(#"hash_7406452701232584");
  var_c910bf3474005992 = gettime();
  var_7f4958ce4e4277c3 = var_37224fffbf2ae428 == "all" || var_37224fffbf2ae428 == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(var_37224fffbf2ae428) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(var_37224fffbf2ae428) ? #"hash_ce911e3bbe99421f" : var_37224fffbf2ae428 == "none" || var_37224fffbf2ae428 == "neutral" ? #"hash_bb332da19f9944df" : undefined;

  if(!isDefined(game_object.var_3414fea804a39748)) {
    game_object.var_3414fea804a39748 = {};
  }

  if(!isDefined(game_object.var_3414fea804a39748.var_958d66a61d9c2941)) {
    game_object.var_3414fea804a39748.var_958d66a61d9c2941 = [];
  }

  if(!isDefined(game_object.var_3414fea804a39748.var_958d66a61d9c2941[var_7f4958ce4e4277c3])) {
    game_object.var_3414fea804a39748.var_958d66a61d9c2941[var_7f4958ce4e4277c3] = var_c910bf3474005992;
  }

  var_8fbc6de387b47c2 = var_c910bf3474005992 - game_object.var_3414fea804a39748.var_958d66a61d9c2941[var_7f4958ce4e4277c3];

  if(var_8fbc6de387b47c2 < 1000) {
    var_233b6501b4fba19e = 1000 - var_8fbc6de387b47c2;
    wait var_233b6501b4fba19e * 0.001;
  }

  while(true) {
    game_object.var_3414fea804a39748.var_958d66a61d9c2941[var_7f4958ce4e4277c3] = gettime();
    profilestart();
    params = {};
    params.game_object = game_object;
    params.var_37224fffbf2ae428 = var_37224fffbf2ae428;
    params.var_7f4958ce4e4277c3 = var_7f4958ce4e4277c3;
    utility::callsharedfunc(#"hash_509257e4c480c6b9", #"hash_78baf065cea30b57", params);
    profilestop();
    wait level.var_3414fea804a39748.var_7ab595df37d911bb;
  }
}

function private function_cb9700aa0c5f2bbf(game_object, player) {
  self notify(#"hash_520dfc1728343d03");
  self endon(#"hash_520dfc1728343d03");
  level endon(#"game_ended");
  game_object endon(#"hash_c8dbb4f0fcdd8488");
  player endon(#"hash_c8dbb4f0fcdd8488");
  var_c910bf3474005992 = gettime();

  if(!isDefined(player.var_3414fea804a39748)) {
    player.var_3414fea804a39748 = {};
  }

  if(!isDefined(player.var_3414fea804a39748.var_958d66a61d9c2941)) {
    player.var_3414fea804a39748.var_958d66a61d9c2941 = var_c910bf3474005992;
  }

  if(!isDefined(player.var_3414fea804a39748.var_db2b1dde1497a248)) {
    player.var_3414fea804a39748.var_db2b1dde1497a248 = 0;
  }

  var_8fbc6de387b47c2 = var_c910bf3474005992 - player.var_3414fea804a39748.var_958d66a61d9c2941;

  if(var_8fbc6de387b47c2 > 3000) {
    player.var_3414fea804a39748.var_db2b1dde1497a248 = 0;
  } else if(var_8fbc6de387b47c2 < 1000) {
    var_233b6501b4fba19e = 1000 - var_8fbc6de387b47c2;
    wait var_233b6501b4fba19e * 0.001;
  }

  while(true) {
    player.var_3414fea804a39748.var_958d66a61d9c2941 = gettime();
    player.var_3414fea804a39748.var_db2b1dde1497a248++;
    profilestart();
    params = {};
    params.game_object = game_object;
    params.player = player;
    params.var_db2b1dde1497a248 = player.var_3414fea804a39748.var_db2b1dde1497a248;
    utility::callsharedfunc(#"hash_509257e4c480c6b9", #"hash_c12aeffe513b639b", params);
    profilestop();
    wait level.var_3414fea804a39748.var_7ab595df37d911bb;
  }
}

function private function_39636acee2329317(instance_id) {
  self notify(#"hash_2020e38588b42804");
  self endon(#"hash_2020e38588b42804");
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_done");
  utility::flag_wait("gameobject_system_post_init");
  waitframe();
  current_zone = undefined;
  var_ca2b2b4d85249d06 = undefined;
  assert(level.zoneduration > level.nextzonerevealtime, "<dev string:x24>");

  while(true) {
    level.var_3414fea804a39748.var_6a0d8b62f1bac906 = 0;

    var_d9af928a3790f480 = int(isDefined(level.zone)) * level.nextzonerevealtime;
    var_4472ca23b9f9b444 = !level.zone ? level.firstzoneactivationdelay : level.zoneactivationdelay;

    if(var_d9af928a3790f480 > 0) {
      var_ee7a19c217b70b5f = level.zoneduration - var_d9af928a3790f480;
      function_f87fe1fb9a513f50(var_ee7a19c217b70b5f);
    } else if(level.zone) {
      function_f87fe1fb9a513f50(level.zoneduration);
    }

    var_ca2b2b4d85249d06 = function_3ddd038603106fa9();
    var_ca2b2b4d85249d06.var_8ec2fb780e77b9e = isDefined(level.zone);

    if(!isDefined(level.zone)) {
      level.zone = var_ca2b2b4d85249d06;
    }

    profilestart();
    params = {};
    params.game_object = var_ca2b2b4d85249d06;
    params.instance_id = instance_id;
    var_1a5d01f700bd58c9 = var_d9af928a3790f480 + var_4472ca23b9f9b444;

    if(var_1a5d01f700bd58c9 > 0) {
      params.var_16e67f1b43f06d48 = var_1a5d01f700bd58c9 * 1000;
    }

    utility::callsharedfunc(#"hash_509257e4c480c6b9", #"hash_cda4308a680a661b", params);
    profilestop();
    function_f87fe1fb9a513f50(var_d9af928a3790f480);

    if(isDefined(current_zone)) {
      current_zone.var_8ec2fb780e77b9e = undefined;
      gameobjects_common::deactivate(current_zone);
      profilestart();
      params = {};
      params.game_object = current_zone;
      params.instance_id = instance_id;
      utility::callsharedfunc(#"hash_509257e4c480c6b9", #"hash_fe4eaea2df7a50a0", params);
      profilestop();
    }

    function_f87fe1fb9a513f50(var_4472ca23b9f9b444);
    current_zone = var_ca2b2b4d85249d06;
    level.zone = current_zone;
    gameobjects_common::activate(current_zone);
  }
}

function private function_88843f8e155e0a40(game_object, var_37224fffbf2ae428) {
  if(namespace_277c922f0d0dc523::function_79ed8dd2c414e8ed(game_object)) {
    if(!isDefined(var_37224fffbf2ae428)) {
      var_37224fffbf2ae428 = namespace_277c922f0d0dc523::function_52e09358f9555a79(game_object);
    }

    game_object thread function_bb1924ca969ac82f(game_object, var_37224fffbf2ae428);

    foreach(player in gameobjects_common::function_de2f4638a165d21c(game_object, var_37224fffbf2ae428 == "all" || var_37224fffbf2ae428 == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(var_37224fffbf2ae428) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(var_37224fffbf2ae428) ? #"hash_ce911e3bbe99421f" : var_37224fffbf2ae428 == "none" || var_37224fffbf2ae428 == "neutral" ? #"hash_bb332da19f9944df" : undefined)) {
      player thread function_cb9700aa0c5f2bbf(game_object, player);
    }

    return;
  }

  game_object notify(#"hash_7406452701232584");
  game_object notify(#"hash_c8dbb4f0fcdd8488");

  foreach(player in gameobjects_common::function_c3218a3e4808e36c(game_object)) {
    if(isDefined(player.var_3414fea804a39748.var_db2b1dde1497a248)) {
      player.var_3414fea804a39748.var_db2b1dde1497a248 = undefined;
    }
  }
}

function private function_3ddd038603106fa9(instance_id) {
  if(!level.var_3414fea804a39748.var_25b9531df6a0c1cf) {
    var_4e378896b7c00cdd = game_utility_mp::function_7c1efb9a061ed89e(instance_id);

    if(level.zone) {
      objective_key = gameobjects_common::function_ec6a6f9ce27e00d6(level.zone);
      zone_index = int(objective_key) + 1;

      if(zone_index > var_4e378896b7c00cdd.size) {
        zone_index = 1;
      }

      return var_4e378896b7c00cdd[string(zone_index)];
    }

    return var_4e378896b7c00cdd["1"];
  } else if(!level.zone) {
    var_5c31df2b0d0396b5 = spawncamera::getstartspawnavg(game_utility_mp::function_6b1e94809b3989c8(instance_id));
    var_52b6a0379b50a3c9 = spawncamera::getstartspawnavg(game_utility_mp::function_d403f266405b49dc(instance_id));
    var_b7b53dcc92ca0f62 = vectorNormalize(var_52b6a0379b50a3c9 - var_5c31df2b0d0396b5);
    var_2dd29dbc124ec5b2 = anglestoright(var_b7b53dcc92ca0f62);
    best_zone = undefined;
    var_1183dda5a098d3e8 = 3.40282e+38;

    foreach(zone in game_utility_mp::function_7c1efb9a061ed89e(instance_id)) {
      zone_origin = gameobjects_common::get_origin(zone);
      var_e6352cf49045c20 = zone_origin - level.mapcenter;
      var_5c965c5d1639608b = abs(vectordot(var_e6352cf49045c20, var_b7b53dcc92ca0f62));
      var_9f8e9ac53cfe4fbb = abs(vectordot(var_e6352cf49045c20, var_2dd29dbc124ec5b2));
      var_5297ab9a8e6cfe44 = var_5c965c5d1639608b * 0.8 + var_9f8e9ac53cfe4fbb * 0.2;

      if(var_5297ab9a8e6cfe44 < var_1183dda5a098d3e8) {
        best_zone = zone;
        var_1183dda5a098d3e8 = var_5297ab9a8e6cfe44;
      }
    }

    return best_zone;
  }

  if(!isDefined(level.var_3414fea804a39748.var_4e378896b7c00cdd)) {
    level.var_3414fea804a39748.var_4e378896b7c00cdd = {};
  }

  if(!isDefined(level.var_3414fea804a39748.var_4e378896b7c00cdd.unused)) {
    level.var_3414fea804a39748.var_4e378896b7c00cdd.unused = game_utility_mp::function_7c1efb9a061ed89e(instance_id);
  }

  if(!isDefined(level.var_3414fea804a39748.var_4e378896b7c00cdd.used)) {
    level.var_3414fea804a39748.var_4e378896b7c00cdd.used = [];
  }

  level.var_3414fea804a39748.var_4e378896b7c00cdd.unused = arrayremove(level.var_3414fea804a39748.var_4e378896b7c00cdd.unused, level.zone);
  level.var_3414fea804a39748.var_4e378896b7c00cdd.used[level.var_3414fea804a39748.var_4e378896b7c00cdd.used.size] = level.zone;

  if(level.var_3414fea804a39748.var_4e378896b7c00cdd.unused.size == 1) {
    zone = level.var_3414fea804a39748.var_4e378896b7c00cdd.unused[0];
    level.var_3414fea804a39748.var_4e378896b7c00cdd = undefined;
    return zone;
  }

  var_fd59d4ff87a23539 = [];
  var_b139ca9272c13b2 = game_utility_mp::getpotentiallivingplayers();

  foreach(player in var_b139ca9272c13b2) {
    if(player.team == "spectators" || player.sessionstate == "spectators") {
      continue;
    }

    if(!isDefined(var_fd59d4ff87a23539[player.team])) {
      var_fd59d4ff87a23539[player.team] = {
        #player_count: 0, #origin: (0, 0, 0)
      };
    }

    var_fd59d4ff87a23539[player.team].origin += player.origin;
    var_fd59d4ff87a23539[player.team].player_count++;
  }

  foreach(team_name, __ in var_fd59d4ff87a23539) {
    avg_origin = var_fd59d4ff87a23539[team_name].origin / var_fd59d4ff87a23539[team_name].player_count;
    var_fd59d4ff87a23539[team_name] = avg_origin;
  }

  var_eb75693fc0312090 = gameobjects_common::get_origin(level.zone);
  best_zone = undefined;
  var_1183dda5a098d3e8 = 0;

  foreach(zone in level.var_3414fea804a39748.var_4e378896b7c00cdd.unused) {
    zone_origin = gameobjects_common::get_origin(zone);
    var_5297ab9a8e6cfe44 = distance2dsquared(var_eb75693fc0312090, zone_origin);
    var_b37f7dfd48157c7d = 0;

    foreach(origin in var_fd59d4ff87a23539) {
      var_b37f7dfd48157c7d += distance2dsquared(zone_origin, origin);
    }

    var_ec1df56453dabc50 = var_5297ab9a8e6cfe44 * 0.3 + var_b37f7dfd48157c7d * 0.7;

    if(var_ec1df56453dabc50 > var_1183dda5a098d3e8) {
      best_zone = zone;
      var_1183dda5a098d3e8 = var_ec1df56453dabc50;
    }
  }

  return best_zone;
}

function private function_15966d9fb8a3452(randomize, instance_id) {
  zone_array = game_utility_mp::function_7c1efb9a061ed89e(instance_id);
  var_89c31eb6d606c334 = [];

  foreach(zone in zone_array) {
    objective_key = gameobjects_common::function_ec6a6f9ce27e00d6(zone);
    var_89c31eb6d606c334[int(objective_key) - 1] = zone;
  }

  if(!randomize) {
    return var_89c31eb6d606c334;
  }

  if(level.var_3414fea804a39748.var_5536e41ccd119a2) {
    var_eac4404f9e957c6e = [];
    var_d3ac450acb39ae9c = [];

    foreach(zone in zone_array) {
      objective_key = gameobjects_common::function_ec6a6f9ce27e00d6(zone);

      if(utility::function_9dac7ef683ed0e52(level.var_3414fea804a39748.var_5536e41ccd119a2, objective_key)) {
        arrayinsert(var_eac4404f9e957c6e, zone, var_eac4404f9e957c6e.size);
        continue;
      }

      arrayinsert(var_d3ac450acb39ae9c, zone, var_d3ac450acb39ae9c.size);
    }

    var_eac4404f9e957c6e = arrayrandomize(var_eac4404f9e957c6e);
    var_d3ac450acb39ae9c = arrayrandomize(var_d3ac450acb39ae9c);
    return arraycombine(var_d3ac450acb39ae9c, var_eac4404f9e957c6e);
  }

  return arrayrandomize(var_89c31eb6d606c334);
}

function private function_f87fe1fb9a513f50(time_sec) {
  if(level.var_3414fea804a39748.var_6a0d8b62f1bac906) {
    return;
  } else if(isDefined(level.var_3414fea804a39748.var_6a0d8b62f1bac906)) {
    level utility::waittill_any_timeout_no_endon_death(time_sec, "<dev string:x6b>");
    return;
  }

  wait time_sec;
}

function private function_a56e8aada400baa1(game_object) {
  if(namespace_277c922f0d0dc523::is_contested(game_object)) {
    setomnvar("ui_hq_ownerteam", 3);
    return;
  }

  if(!namespace_277c922f0d0dc523::function_79ed8dd2c414e8ed(game_object)) {
    setomnvar("ui_hq_ownerteam", 0);
    return;
  }

  var_37224fffbf2ae428 = namespace_277c922f0d0dc523::function_52e09358f9555a79(game_object);

  if(var_37224fffbf2ae428 == "axis") {
    setomnvar("ui_hq_ownerteam", 1);
    return;
  }

  if(var_37224fffbf2ae428 == "allies") {
    setomnvar("ui_hq_ownerteam", 2);
    return;
  }

  assert("<dev string:x7f>");
}

function private function_ac676f23b86223c9() {
  self notify(#"hash_5801a3c8ac5f0ab7");
  self endon(#"hash_5801a3c8ac5f0ab7");
  setdevdvarifuninitialized(@ "hash_796deaab0da995a1", 0);

  while(true) {
    if(getdvarint(@ "hash_796deaab0da995a1", 0) != 0) {
      level.var_3414fea804a39748.var_6a0d8b62f1bac906 = 1;
      level notify(#"hash_233bb22a713b1b57");
      setdevdvar(@ "hash_796deaab0da995a1", 0);
    }

    wait 0.5;
  }
}

# /