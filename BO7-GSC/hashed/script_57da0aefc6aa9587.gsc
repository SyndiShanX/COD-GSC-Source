/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_57da0aefc6aa9587.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_4f9ce8d249a99f4a;
#using script_734dce84c468439b;
#using script_79385a9417dacb61;
#using script_7b1e082b2533e255;
#using scripts\mp\challenges\zombie_shared_challenges.gsc;
#using script_bebae958191bdf3;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\save;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\events;
#using scripts\mp\gametypes\ob;
#using scripts\mp\loot\common_item;
#using scripts\mp\supers;

#namespace namespace_70be3ee5d94921c2;

function autoexec main() {
  function_850986ac25729c9e();
}

function private function_850986ac25729c9e() {
  utility::flag_wait("ob_systems_init_complete");

  if(!challenges::challengesenabled()) {
    return;
  }

  level.var_290a71888a72cd4c = {};
  level.var_290a71888a72cd4c.var_25b8a2894c1decb1 = [];
  level.var_290a71888a72cd4c.var_f63d5b886e17c93b = [];
  level.var_b4f38e8dfdc18cd5 = [];
  level.var_ba0183a9e3cbc26 = {};
  level.var_8ab0aad2759f6a74 = {};
  level.var_4940b39313b4703d = {};
  level.var_4940b39313b4703d.var_b91b02fb9c7a7d61 = [];
  level.var_d579cd2f47ecca08 = {};
  level.var_d579cd2f47ecca08.var_2cadd3d928e3545 = [];
  level.var_495da479d5fbbec7 = 1;
  callback::add(#"on_ai_killed", &function_56654cd020a2788f);
  callback::add(#"hash_9357451f2536bb84", &function_3c24d9903c59f12f);
  callback::add(#"hash_86d4084ead08d3be", &function_d08d01a8ca4e641);
  callback::add(#"hash_5f04bed91965f0ec", &function_5ee92ed449ad8c07);
  callback::add(#"hash_3f722221fa539420", &function_8c8463a102e46523);
  callback::add(#"hash_91f2a0e70afebfe1", &function_8c8463a102e46523);
  callback::add(#"hash_c9631465f8d684cd", &function_c70c220f328392a3);
  callback::add(#"hash_884b94c9cf815737", &function_e9d8c66b77c7942d);
  callback::add(#"hash_7997b0eb801d84d2", &function_cc162135b7196ff4);
  callback::add(#"hash_c692dcb8a92d659c", &function_a1376f3cea3f495c);
  callback::add(#"hash_131977a65232ba05", &function_68070e2bfbf77745);
  callback::add(#"hash_4e1cf067258c61ba", &function_65cc5db333a4b867);
  callback::add(#"hash_364e0967668b1fbf", &function_8b74f1fb9af68baa);
  level.var_864e37cb92a447c = [];
  level.var_864e37cb92a447c[#"hash_4764e49d7d893055"] = 1;
  level.var_864e37cb92a447c[#"hash_6dd7cb9b2c07028f"] = 1;
  level.var_864e37cb92a447c[#"virgo_nm_complete"] = 1;
  level.var_864e37cb92a447c[#"hash_d384ebc554244e80"] = 1;
  level.var_864e37cb92a447c[#"hash_d363806be03c911b"] = 1;
  level.var_864e37cb92a447c[#"nm_portal_leo"] = 1;
  level.var_864e37cb92a447c[#"nm_portal_aries"] = 1;
  level.var_864e37cb92a447c[#"nm_portal_virgo"] = 1;
  level.var_864e37cb92a447c[#"hash_f9de72eb4442e2af"] = 1;
  level.var_864e37cb92a447c[#"hash_67322c21160dab2"] = 1;
  level.var_864e37cb92a447c[#"hash_968ba3fff62b366c"] = 1;
  level.var_864e37cb92a447c[#"hash_4f008fee085305dc"] = 1;
  level.var_864e37cb92a447c[#"hash_528bc14574e39758"] = 1;
  level.var_864e37cb92a447c[#"have_exotic_weapon"] = 1;
  level.var_864e37cb92a447c[#"hash_7a66622c4c71c97e"] = 1;
  level.var_864e37cb92a447c[#"hash_dfd54cbf054317d7"] = 1;
  level.var_864e37cb92a447c[#"virgo_nm_solo"] = 1;
  level.var_864e37cb92a447c[#"hash_67122492117aadca"] = 1;
  level.var_864e37cb92a447c[#"hash_d842de1c48117b14"] = 1;
  level.var_864e37cb92a447c[#"hash_669cc12736b86353"] = 1;
  level.var_864e37cb92a447c[#"hash_8996b48b3485073b"] = 1;
  level.var_864e37cb92a447c[#"hash_8d02a676820106cb"] = 1;

  foreach(bitname, val in level.var_864e37cb92a447c) {
    callback::add(bitname, &function_c94a8d8abf29e2ab, bitname);
  }

  callback::add(#"hash_4551d65bc8e0606f", &function_b4a40202a281e7ec);
  callback::add(#"hash_e2c6786dd2a9063", &function_37c677a0688cb904);
  callback::add(#"cache_opened", &function_ff0cca529842eb06);
  callback::add(#"guild_drone_destroyed", &function_5880168743ba110f);
  callback::add(#"hash_5485b2bf37f267f9", &function_f074ce0b6e104168);
  callback::add(#"player_used_item", &function_34da42d1c47d3917);
  callback::add(#"on_used_super", &function_6c2eba803f44e3f);
  callback::add(#"hash_ea64b6a9c741bb10", &function_693de59de0f8407c);
  utility::registersharedfunc(#"stealth", #"spotted_event_handler", &function_ad18f638a0bf3489);
  activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &function_9bbe799f77e34961);
  var_56af95c2bb8c7c4e = ob::function_8e85a31e9afefe86();

  if(var_56af95c2bb8c7c4e.var_1d6b46c22d179e96) {
    callback::add(#"ob_exfil_success", &onexfilsuccess);
  }

  callback::add(#"player_laststand", &function_db27cbc08cb84def);
  callback::add(#"player_death", &onplayerkilled);
  utility::registersharedfunc(#"challenges", #"hash_9a0a0c803c627950", &function_3899b7b9609e5689);
  utility::flag_wait("shared_functions_initialized");
  utility::registersharedfunc(#"challenges", #"onvehiclekilled", &function_a6147efc9250abd8);
  utility::registersharedfunc(#"challenges", #"hash_fdebb4c8cc9f1d5e", &function_cf263d7c7bd3344b);
  utility::registersharedfunc(#"challenges", #"hash_2310b572de8d15ac", &function_75343d515a7338bf);
  utility::registersharedfunc(#"challenges", #"hash_331a82c13105b9dd", &function_fa07992db2ca3058);
  utility::registersharedfunc(#"challenges", #"hash_c1ac67fc66891430", &function_a0936b0e5b4550f3);
  utility::registersharedfunc(#"challenges", #"hash_8ec698d92f03a49a", &function_3d7a169dbae062fb);
  level.equipment.translation["sat_molotov_mp"] = level.equipment.table["equip_molotov"];
}

function private function_9bbe799f77e34961(params) {
  activityinstance = self;

  if(!activityinstance) {
    return;
  }

  activitycategory = activityinstance.category;

  if(!isDefined(activitycategory)) {
    return;
  }

  players = params.playerlist;

  if(!players || players.size == 0) {
    return;
  }

  switch (activitycategory) {
    case #"hash_6306b8f9898bfbea":
    case #"hash_b1dc3483beee3c2c":
    case #"hash_c24b16fb9788caee":
      function_75a7b7237dc12b8a(players, activityinstance);
      return;
    case #"hash_d4354213f9160643":
      function_e80236f0009ade79(players, activityinstance);
      return;
    default:
      return;
  }
}

function private function_cc162135b7196ff4(sparams) {
  var_8e17e0296da4627b = sparams.players;

  if(!var_8e17e0296da4627b || var_8e17e0296da4627b.size == 0) {
    return;
  }

  level.var_8ab0aad2759f6a74.var_aac796043ea81593 = 1;
  level.var_8ab0aad2759f6a74.var_8e17e0296da4627b = var_8e17e0296da4627b;
}

function private function_e9d8c66b77c7942d(sparams) {
  if(!level.var_8ab0aad2759f6a74.var_aac796043ea81593) {
    return;
  }

  var_2118c603a3e16dde = sparams.players;

  if(!var_2118c603a3e16dde || var_2118c603a3e16dde.size == 0) {
    return;
  }

  var_f3f256426975a85f = [];

  foreach(player in var_2118c603a3e16dde) {
    if(arraycontains(level.var_8ab0aad2759f6a74.var_8e17e0296da4627b, player) && player::isreallyalive(player) && !player::isinlaststand(player)) {
      var_f3f256426975a85f[var_f3f256426975a85f.size] = player;
    }
  }

  if(var_f3f256426975a85f.size == 0) {
    level.var_8ab0aad2759f6a74 = undefined;
    return;
  }

  var_b9b106fa7c8aa47f = function_6c16fe5c6c502aeb();

  if(!isDefined(var_b9b106fa7c8aa47f[#"hash_884b94c9cf815737"])) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_71c9301ae528c0b2 = 0;
  var_71c9301ae528c0b2 = challenges::function_a23641f33e985edb(var_71c9301ae528c0b2, var_b9b106fa7c8aa47f[#"hash_884b94c9cf815737"]);
  function_a91eb048b73c6b9a(var_f3f256426975a85f, var_71c9301ae528c0b2);
  level.var_8ab0aad2759f6a74 = undefined;
}

function private function_8b1bd480fa218150(sparams) {
  var_ffb3bff3046335ad = sparams.players;

  if(!var_ffb3bff3046335ad || var_ffb3bff3046335ad.size == 0) {
    return;
  }

  if(level.var_ba0183a9e3cbc26.var_9b897bd74d9c248b.size > 0) {
    return;
  }

  var_f3f256426975a85f = [];

  foreach(player in var_ffb3bff3046335ad) {
    if(arraycontains(level.var_ba0183a9e3cbc26.var_8e17e0296da4627b, player)) {
      var_f3f256426975a85f[var_f3f256426975a85f.size] = player;
    }
  }

  var_b9b106fa7c8aa47f = function_6c16fe5c6c502aeb();

  if(!isDefined(var_b9b106fa7c8aa47f[#"hash_748fbbd1ee07b512"])) {
    assertmsg("<dev string:x61>");
    return;
  }

  var_71c9301ae528c0b2 = 0;
  var_71c9301ae528c0b2 = challenges::function_a23641f33e985edb(var_71c9301ae528c0b2, var_b9b106fa7c8aa47f[#"hash_748fbbd1ee07b512"]);
  function_a91eb048b73c6b9a(var_f3f256426975a85f, var_71c9301ae528c0b2);
  callback::remove(#"hash_748fbbd1ee07b512", &function_8b1bd480fa218150);
  callback::remove(#"player_damaged", &function_d6ffed92286e04dd);
  level.var_ba0183a9e3cbc26.var_c2ca44828957ec3d = undefined;
  level.var_ba0183a9e3cbc26.var_8e17e0296da4627b = undefined;
  level.var_ba0183a9e3cbc26.var_9b897bd74d9c248b = undefined;
}

function private function_c70c220f328392a3(sparams) {
  players = sparams.players;

  if(!players || players.size == 0) {
    return;
  }

  level.var_ba0183a9e3cbc26.var_c2ca44828957ec3d = 1;
  level.var_ba0183a9e3cbc26.var_8e17e0296da4627b = players;
  level.var_ba0183a9e3cbc26.var_9b897bd74d9c248b = [];
  callback::add(#"hash_748fbbd1ee07b512", &function_8b1bd480fa218150);
  callback::add(#"player_damaged", &function_d6ffed92286e04dd);
}

function private onexfilsuccess(sparams) {
  player = self;

  if(!isPlayer(player)) {
    return;
  }

  exfil = sparams.exfil;

  if(!exfil) {
    assertmsg("<dev string:xa1>");
    return;
  }

  if(exfil.var_c3bb490855720c7f) {
    return;
  }

  if(player utility::ent_flag("exfil_no_weapon_fire") && exfil.door.var_138039945185d341[player.guid]) {
    player.var_db592ad7a2598820 = 1;
  }

  var_e9d7822cc7fe87e0 = exfil.origin;

  if(!var_e9d7822cc7fe87e0) {
    assertmsg("<dev string:xc1>");
    return;
  }

  var_953978ef0f995f86 = sparams.var_953978ef0f995f86;

  if(!var_953978ef0f995f86) {
    assertmsg("<dev string:xef>");
    return;
  }

  function_308028d5ee871d1f(player, var_e9d7822cc7fe87e0, var_953978ef0f995f86);
}

function private function_db27cbc08cb84def(params) {
  player = isPlayer(self) ? self : params.victim;
  player.var_b776b223cacd0fa3 = 1;
}

function private onplayerkilled(params) {
  player = isPlayer(self) ? self : params.victim;
  player.var_52ba883073c8238f = 1;
}

function private function_ad18f638a0bf3489(spotted) {
  player = self;

  if(!isPlayer(player)) {
    return;
  }

  if(!level.var_4940b39313b4703d.var_b91b02fb9c7a7d61[player.guid]) {
    return;
  }

  if(!spotted) {
    return;
  }

  level.var_4940b39313b4703d.var_b91b02fb9c7a7d61[player.guid] = undefined;
}

function private function_a1376f3cea3f495c(sparams) {
  player = sparams.player;

  if(!isPlayer(player)) {
    return;
  }

  if(!level.var_4940b39313b4703d.var_b91b02fb9c7a7d61[player.guid]) {
    return;
  }

  var_b9b106fa7c8aa47f = function_6c16fe5c6c502aeb();

  if(!isDefined(var_b9b106fa7c8aa47f[#"hash_c692dcb8a92d659c"])) {
    assertmsg("<dev string:x114>");
    return;
  }

  var_71c9301ae528c0b2 = 0;
  var_71c9301ae528c0b2 = challenges::function_a23641f33e985edb(var_71c9301ae528c0b2, var_b9b106fa7c8aa47f[#"hash_c692dcb8a92d659c"]);
  function_a91eb048b73c6b9a([player], var_71c9301ae528c0b2);
  level.var_4940b39313b4703d.var_b91b02fb9c7a7d61[player.guid] = undefined;
}

function private function_68070e2bfbf77745(sparams) {
  player = sparams.player;

  if(!isPlayer(player)) {
    return;
  }

  level.var_4940b39313b4703d.var_b91b02fb9c7a7d61[player.guid] = 1;
}

function private function_8b74f1fb9af68baa(sparams) {
  player = sparams.player;

  if(!isPlayer(player)) {
    return;
  }

  if(isDefined(level.var_d579cd2f47ecca08.var_2cadd3d928e3545[player.guid])) {
    return;
  }

  if(player.var_600507ec1d8676a8) {
    level.var_d579cd2f47ecca08.var_2cadd3d928e3545[player.guid] = 0;
    return;
  }

  var_71c9301ae528c0b2 = function_6a3e9c959b67d9be(#"hash_364e0967668b1fbf");
  function_a91eb048b73c6b9a([player], var_71c9301ae528c0b2);
  level.var_d579cd2f47ecca08.var_2cadd3d928e3545[player.guid] = 1;
}

function private function_65cc5db333a4b867(sparams) {
  players = sparams.players;

  if(!players || players.size == 0) {
    return;
  }

  Menendez = sparams.Menendez;

  if(!Menendez) {
    return;
  }

  foreach(player in players) {
    attackerdata = Menendez.attackerdata[player.guid];

    if(!isDefined(attackerdata.damagesources)) {
      continue;
    }

    foreach(weaponname, weaponstruct in attackerdata.damagesources) {
      if(weaponname != level.var_159f6d3f8b5b8c04.streakname) {
        return;
      }
    }
  }

  var_b9b106fa7c8aa47f = function_6c16fe5c6c502aeb();

  if(!isDefined(var_b9b106fa7c8aa47f[#"hash_4e1cf067258c61ba"])) {
    return;
  }

  var_71c9301ae528c0b2 = 0;
  var_71c9301ae528c0b2 = challenges::function_a23641f33e985edb(var_71c9301ae528c0b2, var_b9b106fa7c8aa47f[#"hash_4e1cf067258c61ba"]);
  function_a91eb048b73c6b9a(players, var_71c9301ae528c0b2);
}

function private function_c94a8d8abf29e2ab(sparams, var_f6e40d92e436327f) {
  players = sparams.players;

  if(!players || players.size == 0) {
    return;
  }

  var_b9b106fa7c8aa47f = function_6c16fe5c6c502aeb();

  if(!isDefined(var_b9b106fa7c8aa47f[var_f6e40d92e436327f])) {
    return;
  }

  var_71c9301ae528c0b2 = 0;
  var_71c9301ae528c0b2 = challenges::function_a23641f33e985edb(var_71c9301ae528c0b2, var_b9b106fa7c8aa47f[var_f6e40d92e436327f]);
  function_a91eb048b73c6b9a(players, var_71c9301ae528c0b2);
}

function private function_d6ffed92286e04dd(sparams) {
  if(!level.var_ba0183a9e3cbc26.var_c2ca44828957ec3d) {
    return;
  }

  if(isDefined(level.var_ba0183a9e3cbc26.var_9b897bd74d9c248b[self.guid])) {
    return;
  }

  level.var_ba0183a9e3cbc26.var_9b897bd74d9c248b[self.guid] = 1;
}

function private function_cf263d7c7bd3344b(reviver, revivee, var_1a1b0948c13c05c6) {
  var_1a1b0948c13c05c6 = function_42a9e29ec3417d76(revivee, reviver, var_1a1b0948c13c05c6);
  challenges::function_cf263d7c7bd3344b(reviver, revivee, var_1a1b0948c13c05c6);
}

function private function_b4a40202a281e7ec(sparams) {
  player = sparams.player;

  if(!isPlayer(player)) {
    return;
  }

  traversaltype = sparams.traversaltype;

  if(!traversaltype) {
    assertmsg("<dev string:x152>");
    return;
  }

  var_e42bba4b7b58eff = sparams.var_e42bba4b7b58eff;

  if(!var_e42bba4b7b58eff) {
    assertmsg("<dev string:x184>");
    return;
  }

  function_6e0747409fa220e1(player, traversaltype, var_e42bba4b7b58eff);
}

function function_414273e1142aa748(sparams) {
  player = sparams.player;

  if(!isPlayer(player)) {
    return;
  }

  skillref = sparams.skillref;

  if(!skillref) {
    assertmsg("<dev string:x1c7>");
    return;
  }

  skilllevel = sparams.skilllevel;

  if(!isDefined(skilllevel)) {
    assertmsg("<dev string:x1fc>");
    return;
  }

  lootid = utility::callsharedfunc(#"skills", #"hash_1f0a435d01dc412b", skillref, skilllevel);

  if(!isDefined(lootid)) {
    assertmsg("<dev string:x233>" + getxhashsourcename(skillref));
    return;
  }

  skillcategory = utility::callsharedfunc(#"skills", #"hash_7839ce6cac4cb514", skillref, skilllevel);

  if(!isDefined(skillcategory)) {
    assertmsg("<dev string:x26a>" + getxhashsourcename(skillref));
    return;
  }

  rarity = utility::callsharedfunc(#"skills", #"hash_785df5a84d4d0b95", skillref, skilllevel);

  if(!isDefined(rarity)) {
    assertmsg("<dev string:x2a8>" + getxhashsourcename(skillref));
    return;
  }

  var_fdae05f4940047b2 = function_39baaed6e56019ee(skillcategory);
  return {
    #var_fdae05f4940047b2: var_fdae05f4940047b2, #rarity: rarity, #skillcategory: skillcategory, #lootid: lootid, #skilllevel: skilllevel, #skillref: skillref, #player: player
  };
}

function private function_37c677a0688cb904(sparams) {
  info = function_414273e1142aa748(sparams);
  aeeventname = #"ob_acquire_skill";
  eventdata = function_8a1cde632fe3e0d9();
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"loot_id")] = info.lootid;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_skills_category_bitfield")] = info.var_fdae05f4940047b2;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_rarity")] = info.rarity;

  challenges::function_ee4471f0d17f1d51(eventdata.aeeventid, eventdata.eventparams);

  info.player function_2e45314624fdfdb8(eventdata.aeeventid, eventdata.eventparams);
}

function private function_ff0cca529842eb06(sparams) {
  player = sparams.player;

  if(!isPlayer(player)) {
    return;
  }

  var_70c6fda1cd082fd4 = player save::player_get_data("opened_caches", []);
  var_6ce3ffb04d7128bb = getxhash("" + int(sparams.cache.origin[0]) + "_" + int(sparams.cache.origin[1]) + "_" + int(sparams.cache.origin[2]));

  if(var_70c6fda1cd082fd4[var_6ce3ffb04d7128bb]) {
    return;
  }

  var_70c6fda1cd082fd4[var_6ce3ffb04d7128bb] = 1;
  player save::function_5365ff0fe18cd25("opened_caches", var_70c6fda1cd082fd4);
  var_f80a400bf692eb93 = function_be2516732994b5d6();

  if(!isDefined(var_f80a400bf692eb93[#"loot_cache_looted"])) {
    assertmsg("<dev string:x2df>");
    return;
  }

  var_e251ab0e6629fbf3 = 0;
  var_e251ab0e6629fbf3 = challenges::function_a23641f33e985edb(var_e251ab0e6629fbf3, var_f80a400bf692eb93[#"loot_cache_looted"]);
  function_75343d515a7338bf(player, var_e251ab0e6629fbf3);
}

function private function_34da42d1c47d3917(sparams) {
  if(!sparams.item || !sparams.itembundle || !isPlayer(self)) {
    return;
  }

  if("killstreak" == common_item::function_16e8c106491eeaca(sparams.itembundle)) {
    challenges::function_37e945722d6497f3(self, "killstreak", 1, 0, common_item::function_779887309ec71dfe(sparams.itembundle));

    if(sparams.item.loot_source == "supply_drop") {
      self.pers["killstreak_from_supply_drop"] = 1;
      return;
    }

    self.pers["killstreak_from_supply_drop"] = undefined;
  }
}

function private function_6c2eba803f44e3f(sparams) {
  if(isPlayer(sparams.player) && isDefined(sparams.superinfo)) {
    if(sparams.superinfo.staticdata.ref == "super_survival_life_drain" || sparams.superinfo.staticdata.ref == "super_bubble_shield") {
      sparams.player.pers["nm_crash_shield_used"] = 1;
    }
  }
}

function private function_693de59de0f8407c(sparams) {
  if(self.var_3d5f9175ae9c72f4) {
    sparams.newitem.loot_source = "supply_drop";
  }
}

function private function_8c8463a102e46523(sparams) {
  player = sparams.player;

  if(!isPlayer(player)) {
    return;
  }

  var_348c69fddae40dc6 = sparams.var_348c69fddae40dc6;
  var_cd58ed580761b4c7 = function_cb05e13fe0a75895(var_348c69fddae40dc6);
  var_59686df32ed7b2f6 = sparams.var_59686df32ed7b2f6;

  if(var_59686df32ed7b2f6.rarity == 5) {
    if(player function_9ffef1d182fe3752(var_348c69fddae40dc6, var_59686df32ed7b2f6)) {
      return;
    }

    var_f80a400bf692eb93 = function_be2516732994b5d6();
    interactiontype = var_59686df32ed7b2f6.var_f0e7237612bab9b5[player getguid()];

    if(interactiontype == 3 && var_f80a400bf692eb93[#"hash_830bd5a1815cbbe6"]) {
      var_cd58ed580761b4c7 = challenges::function_a23641f33e985edb(var_cd58ed580761b4c7, var_f80a400bf692eb93[#"hash_830bd5a1815cbbe6"]);
    } else if(interactiontype != 3 && var_f80a400bf692eb93[#"hash_77963ced32f542e7"]) {
      var_cd58ed580761b4c7 = challenges::function_a23641f33e985edb(var_cd58ed580761b4c7, var_f80a400bf692eb93[#"hash_77963ced32f542e7"]);
    }
  } else if(sparams.var_a88f5db668bb5040 && player function_9ffef1d182fe3752(var_348c69fddae40dc6, sparams.var_a88f5db668bb5040)) {
    return;
  }

  function_75343d515a7338bf(player, undefined, var_cd58ed580761b4c7);
}

function private function_9ffef1d182fe3752(interactiontype, container) {
  if(!interactiontype) {
    assertmsg("<dev string:x331>");
    return;
  }

  if(!container) {
    assertmsg("<dev string:x364>");
    return;
  }

  if(!isDefined(container.var_7b93588271b37aa7)) {
    container.var_7b93588271b37aa7 = [];
  }

  if(container.var_7b93588271b37aa7[self getguid()]) {
    return 1;
  }

  container.var_7b93588271b37aa7[self getguid()] = 1;
  return 0;
}

function private function_a6147efc9250abd8(victim, attacker, damage, objweapon) {
  if(!isPlayer(attacker)) {
    return;
  }

  var_7dd648d39a8c6b7f = attacker function_c59b6b0d16e7777a();

  if(!var_7dd648d39a8c6b7f) {
    foreach(assistplayer in victim.var_57700436ec65d38c) {
      if(assistplayer function_c59b6b0d16e7777a()) {
        var_7dd648d39a8c6b7f = 1;
        break;
      }
    }
  }

  var_e2454ccf8320aa42 = function_e7100a5128eb181a(victim.origin, var_7dd648d39a8c6b7f);
  var_d83451c1bf446403 = 0;

  if(!victim.var_e038900b11ddf286) {
    var_d83451c1bf446403 = challenges::function_a23641f33e985edb(var_d83451c1bf446403, ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"hash_a44511ee8ab39b8"));
  }

  additionaleventparams = [];
  additionaleventparams[#"ob_map_location"] = var_e2454ccf8320aa42;
  additionaleventparams[#"ob_enemy_type_bitfield"] = var_d83451c1bf446403;
  challenges::vehiclekilled(victim, attacker, damage, objweapon, additionaleventparams);
  function_20cd6ba99993b39e(attacker, victim, additionaleventparams);
}

function private function_5ee92ed449ad8c07(sparams) {
  if(!sparams) {
    sparams = {};
    sparams.inflictor = self;
    sparams.objweapon = vehicle_damage::get_weapon_string(vehicle::get_ref());
    sparams.meansofdeath = "MOD_EXPLOSIVE";
  }

  vehicle_damage::on_death_score(sparams);
}

function private function_5880168743ba110f(sparams) {
  function_d08d01a8ca4e641(sparams);
}

function private function_f074ce0b6e104168(sparams) {
  superowner = sparams.superowner;

  if(!isPlayer(superowner)) {
    return;
  }

  var_5a73c937b2d7ac77 = sparams.var_5a73c937b2d7ac77;

  if(!isPlayer(var_5a73c937b2d7ac77)) {
    return;
  }

  platecount = sparams.platecount;

  if(platecount <= 0) {
    return;
  }

  var_35a3d6a0d34c95b9 = sparams.source;

  if(!var_35a3d6a0d34c95b9) {
    return;
  }

  aeeventname = #"ob_armor";
  eventdata = function_4a03c07da0e71283();
  var_5b122010c42c2a7f = function_940f19149d469aa3(var_35a3d6a0d34c95b9);
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"value")] = platecount;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"supers_bitfield")] = var_5b122010c42c2a7f;

  challenges::function_ee4471f0d17f1d51(eventdata.aeeventid, eventdata.eventparams);

  superowner function_2e45314624fdfdb8(eventdata.aeeventid, eventdata.eventparams);
}

function private function_3c24d9903c59f12f(sparams) {
  attacker = sparams.attacker;

  if(!isPlayer(attacker)) {
    return;
  }

  victim = self;

  if(!isent(victim)) {
    victim.isagent = 0;
  }

  damage = sparams.damage ?? 1;
  objweapon = sparams.objweapon ?? attacker getcurrentweapon();
  damagetype = sparams.meansofdeath ?? "MOD_UNKNOWN";
  challenges::equipmentdestroyed(victim, attacker, attacker, damage, undefined, damagetype, objweapon, undefined, undefined);
}

function function_a0936b0e5b4550f3(ref, eventtypebit, value, var_9755e6d557d8a5d3 = 0, targetent) {
  aeeventname = #"field_upgrade";
  additionalparams = [];

  if(targetent) {
    [enemytype, var_e0303092a359edc4] = challenges::findenemytype(targetent);
    additionalparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"enemy_type_bitfield")] = enemytype;
    additionalparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_zombie_type_bitfield")] = function_f603dd218dbf4618(targetent);
  }

  var_e2454ccf8320aa42 = function_e7100a5128eb181a(self.origin, function_c59b6b0d16e7777a());
  additionalparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_map_location")] = var_e2454ccf8320aa42;
  challenges::function_a0936b0e5b4550f3(ref, eventtypebit, value, var_9755e6d557d8a5d3, additionalparams);
}

function function_3d7a169dbae062fb(equipment, player, dist, eventtypebit, value = 1, var_62173a0431eae70d = 0, var_701ed937aa9f15df, victim) {
  additionalparams = [];

  if(isagent(victim)) {
    aeeventname = #"equipment";
    additionalparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_zombie_type_bitfield")] = function_f603dd218dbf4618(victim);
  }

  challenges::function_3d7a169dbae062fb(equipment, player, dist, eventtypebit, value, var_62173a0431eae70d, var_701ed937aa9f15df, victim, additionalparams);
}

function private function_d08d01a8ca4e641(sparams) {
  attacker = sparams.attacker ?? sparams.eattacker;

  if(!isPlayer(attacker)) {
    return;
  }

  victim = self;

  if(!isDefined(victim.owner)) {
    victim.owner = level;
  }

  damage = sparams.damage ?? sparams.idamage;
  objweapon = sparams.objweapon ?? sparams.sweapon;
  damagetype = sparams.meansofdeath ?? sparams.smeansofdeath;
  var_7b2c34037035e4c0 = function_2847cd71ed069ca8(victim);
  additionaleventparams = [];
  additionaleventparams[#"ob_enemy_type_bitfield"] = var_7b2c34037035e4c0;

  if(isPlayer(attacker)) {
    vehicle = attacker player_utility::getvehicle(1);

    if(isDefined(vehicle)) {
      attacker.modifiers["mask"] = challenges::function_a23641f33e985edb(attacker.modifiers["mask"] ?? 0, ae_utility::function_2d1565a236387b2(#"kill_bitfield1", #"invehicle"));
    }
  }

  challenges::killstreakkilled(victim, undefined, undefined, attacker, damage, damagetype, objweapon, additionaleventparams);
  function_20cd6ba99993b39e(attacker, victim, additionaleventparams);
}

function private function_56654cd020a2788f(sparams) {
  attacker = sparams.eattacker;

  if(!isPlayer(attacker) && !isPlayer(attacker.var_bd22ba6c600a23a3) && !isPlayer(attacker.var_fb2e0070ae6f04e4) && !isPlayer(attacker.owner)) {
    return;
  }

  if(attacker namespace_e7fa5e4c729395a9::function_608486f90656f2f7(#"hash_6a64ead6b4d2d135")) {
    return;
  }

  if(function_32f1a309d6904b9c()) {
    function_d08d01a8ca4e641(sparams);
    return;
  } else if(function_b47e3dd8f88a88c2()) {
    function_3c24d9903c59f12f(sparams);
    return;
  }

  inflictor = sparams.einflictor;
  objweapon = sparams.sweapon;
  meansofdeath = sparams.smeansofdeath;
  idflags = sparams.idflags;
  weapongroup = weapon::getweapongroup(objweapon);
  deathdata = {};
  deathdata.hitloc = sparams.shitloc;

  if(getdvarint(@ "hash_aad8f59a4eae57f3", 0)) {
    attacker events::function_a2d92a4b5cb17d36(self, objweapon, weapongroup, meansofdeath, inflictor, deathdata);
    victimstruct = self;
  } else {
    victimstruct = namespace_b433f9a6ab521c93::function_e7dd3022963df094(attacker, inflictor, objweapon, meansofdeath);
    victimstruct = function_e7dd3022963df094(idflags, attacker, victimstruct);
    namespace_b433f9a6ab521c93::function_6856007c45873b25();

    if(isPlayer(attacker)) {
      attacker namespace_b433f9a6ab521c93::function_814eb8fe3432a1ca(victimstruct, objweapon, meansofdeath, inflictor);
      attacker namespace_b433f9a6ab521c93::function_920a35d38f329ffb(victimstruct);
      var_6eb61dc59ad8d126 = attacker namespace_b433f9a6ab521c93::function_216bb7c532af802f(victimstruct, meansofdeath, objweapon);
      attacker events::function_920a35d38f329ffb(victimstruct);
      attacker events::function_8f26df18dbcd57c2(objweapon, meansofdeath, deathdata);
      attacker function_b4096ceeab158a58(victimstruct, meansofdeath);
      attacker function_415db442969048e3(victimstruct, inflictor, objweapon, meansofdeath);
      attacker function_e430004e0798aff2(victimstruct, inflictor, objweapon, meansofdeath, deathdata, weapongroup);
      attacker function_cb49457a6793ff21(victimstruct, inflictor, objweapon, meansofdeath);
      attacker function_65bd7657a9865d80(victimstruct, inflictor, meansofdeath, objweapon);
    }

    if(!isDefined(level.obChallengesOnAiKilled_throttle)) {
      level.obChallengesOnAiKilled_throttle = throttle::throttle_initialize("obChallengesOnAiKilled_throttle", 1);
    }

    level throttle::throttle_wait_in_queue(level.obChallengesOnAiKilled_throttle, victimstruct);
  }

  objweapon = attacker namespace_b433f9a6ab521c93::function_e755757ca2b10ec9(objweapon, victimstruct);
  var_de8c8c811657e5f8 = 0;

  if(isPlayer(attacker)) {
    attacker function_346e047cd09aa21b();
    var_de8c8c811657e5f8 = isagent(inflictor) || inflictor.var_7ee4a7c2b172b5a7;
  } else if(isPlayer(attacker.var_bd22ba6c600a23a3)) {
    var_6eb61dc59ad8d126 = attacker namespace_b433f9a6ab521c93::function_ebe3b18f036aacae();
    attacker = attacker.var_bd22ba6c600a23a3;
    var_de8c8c811657e5f8 = 1;
  } else if(isPlayer(attacker.var_fb2e0070ae6f04e4)) {
    attacker = attacker.var_fb2e0070ae6f04e4;
    var_de8c8c811657e5f8 = 1;
  } else if(isPlayer(attacker.owner)) {
    attacker = attacker.owner;
    var_de8c8c811657e5f8 = 1;
  }

  if(!isPlayer(attacker)) {
    return;
  }

  var_24d35773beab6cd6 = function_221ee6231e297a26(victimstruct);
  var_468af147eb683490 = function_956ad9e1687255a0(victimstruct);
  var_e2454ccf8320aa42 = function_e7100a5128eb181a(victimstruct.origin, attacker function_c59b6b0d16e7777a());
  superref = supers_mp::getsuperrefforsuperweapon(objweapon.basename);

  if(superref) {
    if(!isxhash(superref)) {
      superref = getxhash(superref);
    }

    if(!isDefined(var_49a734ae41b667b3)) {
      var_49a734ae41b667b3 = 0;
    }

    weaponclassarray = challenges::getweaponclassarray();

    foreach(skilllevel in attacker.var_bcde97a1f15e0648) {
      skillbundle = level.var_df3fc2ed023c3c0d[superref][skilllevel];

      if(!skillbundle) {
        continue;
      }

      if(skillbundle.abilityref != superref || skillbundle.skillcategory != #"ability") {
        continue;
      }

      var_49a734ae41b667b3 = challenges::function_a23641f33e985edb(var_49a734ae41b667b3, weaponclassarray[#"hash_f319ce625aa4d6d2"]);
      break;
    }

    if(!isDefined(attacker.modifiers[#"weapon_class_bitfield"])) {
      attacker.modifiers[#"weapon_class_bitfield"] = var_49a734ae41b667b3;
    }
  }

  var_dca458d5323eaa16 = attacker.var_dca458d5323eaa16;
  var_30d51fb796c971be = function_ceab27509de5a042(var_dca458d5323eaa16, #"hash_e73ccaf791051828", level.var_290a71888a72cd4c.var_25b8a2894c1decb1);
  var_e36666b6a27607e4 = function_ceab27509de5a042(var_dca458d5323eaa16, #"hash_e73ccdf791051d41", level.var_290a71888a72cd4c.var_f63d5b886e17c93b);
  rarity = function_f1b5e3c02066eded(attacker, objweapon);
  var_596ab9aa5743ad39 = function_180dc844e4a0e4b5();
  difficulty = function_d27414bddcb6987e(victimstruct) ?? 0;

  if(victimstruct.var_495132567a05ca8a) {
    switch (victimstruct.var_96d37c32bd7cc62) {
      case #"hash_6306b8f9898bfbea":
      case #"hash_b1dc3483beee3c2c":
      case #"hash_c24b16fb9788caee":
        var_ccd0acd1fff0efae = function_971a0dd22469483e(victimstruct.var_495132567a05ca8a);
        break;
      case #"hash_d4354213f9160643":
        var_c74ca84e605aa691 = function_5c8f35200661f585(victimstruct.var_495132567a05ca8a);
        break;
      default:
        break;
    }
  }

  additionaleventparams = [];
  additionaleventparams[#"zm_zombie_type_bitfield"] = function_f603dd218dbf4618(victimstruct);
  additionaleventparams[#"ob_map_location"] = var_e2454ccf8320aa42;
  additionaleventparams[#"hash_e73ccaf791051828"] = var_30d51fb796c971be;
  additionaleventparams[#"hash_e73ccdf791051d41"] = var_e36666b6a27607e4;
  additionaleventparams[#"zm_rarity"] = rarity;
  additionaleventparams[#"ob_enemy_type_bitfield"] = var_24d35773beab6cd6;
  additionaleventparams[#"hash_9ab9749553b78b2c"] = var_596ab9aa5743ad39;
  additionaleventparams[#"ob_ai_team_bitfield"] = var_468af147eb683490;
  additionaleventparams[#"ob_ai_origin_tier_zone"] = difficulty;
  additionaleventparams[#"ob_power_tier"] = int(max(0, attacker namespace_cfae64f3a0392b9e::function_6d4cdb24ee2c66c0()));
  additionaleventparams[#"zm_elemental_ammomod_bitfield"] = var_6eb61dc59ad8d126 ?? 0;
  additionaleventparams[#"ob_activity_type"] = var_ccd0acd1fff0efae ?? 0;
  additionaleventparams[#"ob_contract_type"] = var_c74ca84e605aa691 ?? 0;

  if(var_de8c8c811657e5f8) {
    if(!isDefined(attacker.modifiers["mask5"])) {
      attacker.modifiers["mask5"] = 0;
    }

    attacker.modifiers["mask5"] = challenges::function_a23641f33e985edb(attacker.modifiers["mask5"], ae_utility::function_2d1565a236387b2(#"hash_7f94e41c1787f8ae", #"hash_6b5d2bf103c4726b"));
    additionaleventparams[#"hash_7f94e41c1787f8ae"] = attacker.modifiers["mask5"];
  }

  self.var_49b8b885e3f811e = 1;
  level challenges::onagentkilled(self, inflictor, attacker, sparams.idamage, meansofdeath, objweapon, attacker.modifiers, additionaleventparams);
  function_20cd6ba99993b39e(attacker, victimstruct, additionaleventparams);
}

function private function_f603dd218dbf4618(victimstruct) {
  var_c0f0d3ca6839224e = namespace_b433f9a6ab521c93::function_f603dd218dbf4618(victimstruct);

  if(victimstruct.var_a0925a855e8fa2de) {
    var_c0f0d3ca6839224e = challenges::function_a23641f33e985edb(var_c0f0d3ca6839224e, namespace_b433f9a6ab521c93::function_e56d7e27d2c774fd()[#"boss"]);
  }

  return var_c0f0d3ca6839224e;
}

function private function_d27414bddcb6987e(victimstruct) {
  if(victimstruct.difficulty == "difficulty6") {
    return level.var_6f2140de0ab899a7["difficulty5"];
  }

  return level.var_6f2140de0ab899a7[victimstruct.difficulty];
}

function private function_308028d5ee871d1f(player, var_e9d7822cc7fe87e0, var_953978ef0f995f86) {
  if(!isPlayer(player)) {
    return;
  }

  var_53cc72a6a725b008 = player function_de6de8e060992e9a();
  aeeventname = #"ob_exfil";
  var_e2454ccf8320aa42 = function_e7100a5128eb181a(var_e9d7822cc7fe87e0, player function_c59b6b0d16e7777a());
  var_be1c519b2c75970b = function_9f500e37072fcb93(var_953978ef0f995f86, player.var_db592ad7a2598820);
  eventdata = function_940ee4036e1a98ea();
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_map_location")] = var_e2454ccf8320aa42;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_exfil_bitfield")] = var_be1c519b2c75970b;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_power_tier")] = player namespace_cfae64f3a0392b9e::function_6d4cdb24ee2c66c0();
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_has_been_downed")] = player.var_b776b223cacd0fa3 ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_has_been_killed")] = player.var_52ba883073c8238f ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_clear_final_encounter")] = player.var_19fcd75db86e0a15 ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_operator_id")] = player challenges::function_6a3bd1af73a5a390() ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_contracts_successfully_completed")] = var_53cc72a6a725b008.var_e5e1693933011d1e ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_1577bc2a7f187352")] = var_53cc72a6a725b008.var_6fb9048722063dcd ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_aade0f38626dad")] = var_53cc72a6a725b008.var_5f899ba07fe62523 ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_6c04f96afb94160")] = var_53cc72a6a725b008.var_bbf2cdc133dedc8d ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_51900cb85a335073")] = var_53cc72a6a725b008.var_578dd45c5c0c45f ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_9bb6316fed0a5f3e")] = var_53cc72a6a725b008.var_ee67fc5060c19cdb ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_activities_successfully_completed")] = var_53cc72a6a725b008.var_390d4e9526bd6066 ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_fbb85871da6cb482")] = var_53cc72a6a725b008.var_f94f390fa541bb33 ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_f93d3172e19dedf7")] = var_53cc72a6a725b008.var_bd3e4811319fe661 ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_f8f08737c36b2458")] = var_53cc72a6a725b008.var_8457ec60741563f3 ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_fa689f710d9c2a05")] = var_53cc72a6a725b008.var_9e66dc292b734275 ?? 0;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_661dc8d07b980936")] = var_53cc72a6a725b008.var_24b2edda4d32bf9 ?? 0;

  challenges::function_ee4471f0d17f1d51(eventdata.aeeventid, eventdata.eventparams);

  player function_2e45314624fdfdb8(eventdata.aeeventid, eventdata.eventparams);
}

function private function_75a7b7237dc12b8a(players, activityinstance) {
  var_56af95c2bb8c7c4e = ob::function_8e85a31e9afefe86();

  if(!var_56af95c2bb8c7c4e.var_e86ac0830ac429ae) {
    return;
  }

  aeeventname = #"end_activity";
  activitytype = activityinstance.type;
  var_ccd0acd1fff0efae = function_971a0dd22469483e(activitytype);
  activityorigin = activity_instance_common::function_776ee11e7acc64a5(activityinstance);
  var_bf82c68f69621e4e = 0;

  foreach(player in players) {
    if(isPlayer(player) && player function_c59b6b0d16e7777a()) {
      var_bf82c68f69621e4e = 1;
      break;
    }
  }

  var_e2454ccf8320aa42 = function_e7100a5128eb181a(activityorigin, var_bf82c68f69621e4e);
  eventdata = function_a453309ac5623b15();
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_activity_type")] = var_ccd0acd1fff0efae;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_map_location")] = var_e2454ccf8320aa42;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_activity_complete_solo")] = players.size == 1;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_2ef4e4fc4ff69f2b")] = function_d1a959a997e41df7(activityinstance.var_472e700fbdb23d61);

  foreach(player in players) {
    if(!isPlayer(player)) {
      continue;
    }

    eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_operator_id")] = player challenges::function_6a3bd1af73a5a390() ?? 0;

    challenges::function_ee4471f0d17f1d51(eventdata.aeeventid, eventdata.eventparams);

    player function_2e45314624fdfdb8(eventdata.aeeventid, eventdata.eventparams);
    utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_96311e9632714e16", player, activityinstance, 0);
  }
}

function private function_e80236f0009ade79(players, activityinstance) {
  var_56af95c2bb8c7c4e = ob::function_8e85a31e9afefe86();

  if(!var_56af95c2bb8c7c4e.var_4a7b2548b61d297b) {
    return;
  }

  aeeventname = #"contract_end";
  activitytype = activityinstance.type;
  var_c74ca84e605aa691 = function_5c8f35200661f585(activitytype);
  activityorigin = activity_instance_common::function_776ee11e7acc64a5(activityinstance);
  var_bf82c68f69621e4e = 0;

  foreach(player in players) {
    if(isPlayer(player) && player function_c59b6b0d16e7777a()) {
      var_bf82c68f69621e4e = 1;
      break;
    }
  }

  var_e2454ccf8320aa42 = function_e7100a5128eb181a(activityorigin, var_bf82c68f69621e4e);

  if(var_bf82c68f69621e4e && self.activity_starter_scriptable.var_ea54c0ab42a167ca) {
    var_7746930f3288b144 = 31;
    var_8cb0246e552a993c = function_e7100a5128eb181a(self.activity_starter_scriptable.var_ea54c0ab42a167ca, var_bf82c68f69621e4e);
    var_8cb0246e552a993c &= ~var_7746930f3288b144;
    var_e2454ccf8320aa42 |= var_8cb0246e552a993c;
  }

  eventdata = function_47724ea0379fba88();
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_contract_type")] = var_c74ca84e605aa691;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_map_location")] = var_e2454ccf8320aa42;

  foreach(player in players) {
    if(!isPlayer(player)) {
      continue;
    }

    challenges::function_ee4471f0d17f1d51(eventdata.aeeventid, eventdata.eventparams);

    player function_2e45314624fdfdb8(eventdata.aeeventid, eventdata.eventparams);
    region = region_difficulty_manager::function_f9fbb630598afdc7(activityorigin);
    level callback::callback(#"hash_6c71d319dc089c27", {
      #regiondifficulty: region.difficulty, #player: player, #event: #"hash_57a7e5817efb1d97"});
    utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_96311e9632714e16", player, activityinstance, 1);
  }
}

function private function_a91eb048b73c6b9a(players, var_71c9301ae528c0b2) {
  aeeventname = #"ob_mission";
  eventdata = function_ace61864e40cc0ec();
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"wc_story_mission_bitfield")] = var_71c9301ae528c0b2;

  foreach(player in players) {
    if(!isPlayer(player)) {
      continue;
    }

    eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_operator_id")] = player challenges::function_6a3bd1af73a5a390() ?? 0;

    challenges::function_ee4471f0d17f1d51(eventdata.aeeventid, eventdata.eventparams);

    player function_2e45314624fdfdb8(eventdata.aeeventid, eventdata.eventparams);
  }
}

function private function_f1b5e3c02066eded(player, objweapon) {
  rarity = player namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(objweapon) ?? 0;

  if(rarity == 6) {
    return 5;
  }

  return rarity;
}

function private function_20cd6ba99993b39e(killingplayer, victim, additionaleventparams = undefined) {
  if(!isPlayer(killingplayer)) {
    return;
  }

  if(!isarray(victim.var_57700436ec65d38c)) {
    return;
  }

  victim.var_49b8b885e3f811e = 1;

  foreach(assistplayer in victim.var_57700436ec65d38c) {
    if(!isPlayer(assistplayer)) {
      continue;
    }

    if(assistplayer == killingplayer) {
      continue;
    }

    currentweapon = assistplayer getcurrentweapon();
    rarity = function_f1b5e3c02066eded(assistplayer, currentweapon);

    if(!isDefined(additionaleventparams)) {
      additionaleventparams = [];
    }

    additionaleventparams[#"zm_rarity"] = rarity;
    additionaleventparams[#"ob_power_tier"] = assistplayer namespace_cfae64f3a0392b9e::function_6d4cdb24ee2c66c0();
    assistplayer challenges::function_3ef859e4837f4249(victim, assistplayer, currentweapon, additionaleventparams);
  }
}

function private function_6e0747409fa220e1(player, traversaltype, var_837a5d335e745ed) {
  if(!traversaltype) {
    assertmsg("<dev string:x391>");
    return;
  }

  if(!var_837a5d335e745ed) {
    assertmsg("<dev string:x3bf>");
    return;
  }

  distancemeter = int(0.0254 * var_837a5d335e745ed);

  if(distancemeter <= 0) {
    return;
  }

  eventdata = function_55d0c38345d25928();
  aeeventname = #"ob_traversal";
  var_8c40bc46633c2299 = function_270237fa63a3bfa5(traversaltype);
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"value")] = distancemeter;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_traversal_type_bitfield")] = var_8c40bc46633c2299;

  challenges::function_ee4471f0d17f1d51(eventdata.aeeventid, eventdata.eventparams);

  player function_2e45314624fdfdb8(eventdata.aeeventid, eventdata.eventparams);
}

function private function_75343d515a7338bf(player, var_e251ab0e6629fbf3, var_cd58ed580761b4c7) {
  if(!isPlayer(player)) {
    return;
  }

  if(!isDefined(var_e251ab0e6629fbf3)) {
    var_e251ab0e6629fbf3 = 0;
  }

  if(!isDefined(var_cd58ed580761b4c7)) {
    var_cd58ed580761b4c7 = 0;
  }

  var_e2454ccf8320aa42 = function_e7100a5128eb181a(player getorigin(), player function_c59b6b0d16e7777a());
  aeeventname = #"ob_interact";
  eventdata = function_5bc65db633e941a6();
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_interact_bitfield")] = var_e251ab0e6629fbf3;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_b431edc04f47bd9e")] = var_cd58ed580761b4c7;
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"ob_map_location")] = var_e2454ccf8320aa42;

  challenges::function_ee4471f0d17f1d51(eventdata.aeeventid, eventdata.eventparams);

  player function_2e45314624fdfdb8(eventdata.aeeventid, eventdata.eventparams);
}

function private function_fa07992db2ca3058(sparams) {
  aeeventname = #"damage_prevented";
  eventdata = function_933380e0031e705a();
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"value")] = int(sparams.idamage);

  if(sparams.lootid) {
    eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"weapon_loot_id")] = sparams.lootid;
  }

  challenges::reportchallengeuserserializeddicteventinternal(self, aeeventname, eventdata.eventparams, 0);
}

function private function_346e047cd09aa21b() {
  var_56af95c2bb8c7c4e = ob::function_8e85a31e9afefe86();

  if(!var_56af95c2bb8c7c4e.var_60f03fff07edce2e) {
    return;
  }

  curtime = gettime();

  if(isDefined(self.var_9be15e9050f368b6) && curtime - self.var_9be15e9050f368b6 <= 2000) {
    self.modifiers["after_wingsuit_kill"] = 1;
    self.modifiers["mask4"] = challenges::function_a23641f33e985edb(self.modifiers["mask4"], ae_utility::function_2d1565a236387b2(#"kill_bitfield4", #"after_wingsuit_kill"));
  }
}

function function_5879d8d77ddcbe6e(origin) {
  var_ebd85467250d2111 = function_fe6921cd509e52cf(1, origin, 1);
  poiregion = function_ba8494ae1c952908(1, var_ebd85467250d2111);

  if(poiregion) {
    location = tolower(poiregion.name);
    return location;
  }
}

function private function_e7100a5128eb181a(origin, var_bf82c68f69621e4e) {
  var_e2454ccf8320aa42 = 0;
  var_56af95c2bb8c7c4e = ob::function_8e85a31e9afefe86();

  if(!var_56af95c2bb8c7c4e.var_55fff8582c254160) {
    return var_e2454ccf8320aa42;
  }

  region = region_difficulty_manager::function_f9fbb630598afdc7(origin);
  var_efcee59c9cf74c6f = function_1c52f2a5b172bc77();

  if(!isDefined(var_efcee59c9cf74c6f[region.difficulty])) {
    assertmsg("<dev string:x3ec>" + region.difficulty);
    return var_e2454ccf8320aa42;
  }

  var_e2454ccf8320aa42 = challenges::function_a23641f33e985edb(var_e2454ccf8320aa42, var_efcee59c9cf74c6f[region.difficulty]);

  if(level.var_a78d7a5e7a1c74fb && var_bf82c68f69621e4e) {
    location = function_5879d8d77ddcbe6e(origin);

    if(isDefined(var_efcee59c9cf74c6f[location])) {
      var_e2454ccf8320aa42 = challenges::function_a23641f33e985edb(var_e2454ccf8320aa42, var_efcee59c9cf74c6f[location]);
    }
  }

  return var_e2454ccf8320aa42;
}

function private function_c59b6b0d16e7777a() {
  assert(isDefined(self), "<dev string:x420>");
  return utility::ent_flag("ob_quest_track_location");
}

function private function_971a0dd22469483e(activitytype) {
  var_ccd0acd1fff0efae = 0;
  var_512dbde1c68bdccb = function_3ad4ade74bf9c40c();

  if(!isDefined(var_512dbde1c68bdccb[activitytype])) {
    println("<dev string:x468>" + activitytype);
    return var_ccd0acd1fff0efae;
  }

  var_ccd0acd1fff0efae = challenges::function_a23641f33e985edb(var_ccd0acd1fff0efae, var_512dbde1c68bdccb[activitytype]);
  return var_ccd0acd1fff0efae;
}

function private function_d1a959a997e41df7(var_69146f12693e9dda) {
  var_c168d07120d65807 = 0;

  if(!var_69146f12693e9dda) {
    return var_c168d07120d65807;
  }

  var_a91061fd3ac9de62 = function_fd0e6c1bdd45c6eb();

  if(!isDefined(var_a91061fd3ac9de62[var_69146f12693e9dda])) {
    assertmsg("<dev string:x480>" + getxhashsourcename(var_69146f12693e9dda));
    return var_c168d07120d65807;
  }

  var_c168d07120d65807 = challenges::function_a23641f33e985edb(var_c168d07120d65807, var_a91061fd3ac9de62[var_69146f12693e9dda]);
  return var_c168d07120d65807;
}

function private function_5c8f35200661f585(activitytype) {
  var_c74ca84e605aa691 = 0;
  var_a3eae5ae61c8e0b4 = function_2e63615423dcc2ad();

  if(!isDefined(var_a3eae5ae61c8e0b4[activitytype])) {
    println("<dev string:x4c1>" + activitytype);
    return var_c74ca84e605aa691;
  }

  var_c74ca84e605aa691 = challenges::function_a23641f33e985edb(var_c74ca84e605aa691, var_a3eae5ae61c8e0b4[activitytype]);
  return var_c74ca84e605aa691;
}

function private function_9f500e37072fcb93(var_953978ef0f995f86, var_b54c4fe061b1e0b0) {
  var_be1c519b2c75970b = 0;
  var_9bc47092cb107356 = function_616438edfae109d7();

  if(var_9bc47092cb107356[var_953978ef0f995f86]) {
    var_be1c519b2c75970b = challenges::function_a23641f33e985edb(var_be1c519b2c75970b, var_9bc47092cb107356[var_953978ef0f995f86]);
  }

  if(var_b54c4fe061b1e0b0) {
    var_be1c519b2c75970b = challenges::function_a23641f33e985edb(var_be1c519b2c75970b, var_9bc47092cb107356[#"hash_a4c83c1462b6dfb6"]);
  }

  return var_be1c519b2c75970b;
}

function private function_de6de8e060992e9a() {
  foreach(activity in self.activities.completedactivities) {
    if(!activity.success) {
      continue;
    }

    if(activity.category == "Contract") {
      if(!isDefined(var_98eafd68d3014ef)) {
        var_98eafd68d3014ef = 0;
      }

      var_98eafd68d3014ef++;

      switch (activity.difficulty) {
        case #"hash_7bb2cd766703d463":
          if(!isDefined(var_6fb9048722063dcd)) {
            var_6fb9048722063dcd = 0;
          }

          var_6fb9048722063dcd++;
          break;
        case #"hash_af83e47edfa8900a":
          if(!isDefined(var_5f899ba07fe62523)) {
            var_5f899ba07fe62523 = 0;
          }

          var_5f899ba07fe62523++;
          break;
        case #"hash_5343b465e56ec9a4":
          if(!isDefined(var_bbf2cdc133dedc8d)) {
            var_bbf2cdc133dedc8d = 0;
          }

          var_bbf2cdc133dedc8d++;
          break;
        case #"hash_651f76c0ad6741ec":
          if(!isDefined(var_578dd45c5c0c45f)) {
            var_578dd45c5c0c45f = 0;
          }

          var_578dd45c5c0c45f++;
          break;
        case #"hash_c0250ffc2e87f2ff":
        case #"hash_c02510fc2e87f492":
          if(!isDefined(var_ee67fc5060c19cdb)) {
            var_ee67fc5060c19cdb = 0;
          }

          var_ee67fc5060c19cdb++;
          break;
        default:
          assertmsg("<dev string:x4d9>" + activity.difficulty);
          break;
      }

      continue;
    }

    if(activity.category == "Activity" || activity.category == "Startup") {
      if(!isDefined(var_f38f5fcae20c13a5)) {
        var_f38f5fcae20c13a5 = 0;
      }

      var_f38f5fcae20c13a5++;

      switch (activity.difficulty) {
        case #"hash_7bb2cd766703d463":
          if(!isDefined(var_f94f390fa541bb33)) {
            var_f94f390fa541bb33 = 0;
          }

          var_f94f390fa541bb33++;
          break;
        case #"hash_af83e47edfa8900a":
          if(!isDefined(var_bd3e4811319fe661)) {
            var_bd3e4811319fe661 = 0;
          }

          var_bd3e4811319fe661++;
          break;
        case #"hash_5343b465e56ec9a4":
          if(!isDefined(var_8457ec60741563f3)) {
            var_8457ec60741563f3 = 0;
          }

          var_8457ec60741563f3++;
          break;
        case #"hash_651f76c0ad6741ec":
          if(!isDefined(var_9e66dc292b734275)) {
            var_9e66dc292b734275 = 0;
          }

          var_9e66dc292b734275++;
          break;
        case #"hash_c0250ffc2e87f2ff":
        case #"hash_c02510fc2e87f492":
          if(!isDefined(var_24b2edda4d32bf9)) {
            var_24b2edda4d32bf9 = 0;
          }

          var_24b2edda4d32bf9++;
          break;
        default:
          assertmsg("<dev string:x4d9>" + activity.difficulty);
          break;
      }
    }
  }

  var_c44c3b6dd3aa1abd = {
    #var_ee67fc5060c19cdb: var_ee67fc5060c19cdb, #var_578dd45c5c0c45f: var_578dd45c5c0c45f, #var_bbf2cdc133dedc8d: var_bbf2cdc133dedc8d, #var_5f899ba07fe62523: var_5f899ba07fe62523, #var_6fb9048722063dcd: var_6fb9048722063dcd, #var_e5e1693933011d1e: var_98eafd68d3014ef, #var_24b2edda4d32bf9: var_24b2edda4d32bf9, #var_9e66dc292b734275: var_9e66dc292b734275, #var_8457ec60741563f3: var_8457ec60741563f3, #var_bd3e4811319fe661: var_bd3e4811319fe661, #var_f94f390fa541bb33: var_f94f390fa541bb33, #var_390d4e9526bd6066: var_f38f5fcae20c13a5
  };
  return var_c44c3b6dd3aa1abd;
}

function private function_180dc844e4a0e4b5() {
  var_596ab9aa5743ad39 = 0;
  var_56af95c2bb8c7c4e = ob::function_8e85a31e9afefe86();

  if(!var_56af95c2bb8c7c4e.var_f13efcb2e25ea403) {
    return var_596ab9aa5743ad39;
  }

  var_a898421c11cee37c = function_ba585f13a5906d20();

  if(!isDefined(var_a898421c11cee37c[#"endgame"])) {
    assertmsg("<dev string:x4fe>");
    return var_596ab9aa5743ad39;
  }

  var_596ab9aa5743ad39 = challenges::function_a23641f33e985edb(var_596ab9aa5743ad39, var_a898421c11cee37c[#"endgame"]);
  return var_596ab9aa5743ad39;
}

function private function_270237fa63a3bfa5(traversaltype) {
  var_8c40bc46633c2299 = 0;
  var_aefd7e6d67380fdc = function_31d4ed9ba77a4e4d();

  if(!isDefined(var_aefd7e6d67380fdc[traversaltype])) {
    assertmsg("<dev string:x53d>");
    return var_8c40bc46633c2299;
  }

  var_8c40bc46633c2299 = challenges::function_a23641f33e985edb(var_8c40bc46633c2299, var_aefd7e6d67380fdc[traversaltype]);
  return var_8c40bc46633c2299;
}

function private function_ba585f13a5906d20() {
  if(level.var_290a71888a72cd4c.var_7c2a859e7f9e6c84 && level.var_290a71888a72cd4c.var_7c2a859e7f9e6c84.size != 0) {
    return level.var_290a71888a72cd4c.var_7c2a859e7f9e6c84;
  }

  var_7c2a859e7f9e6c84 = [];
  var_7c2a859e7f9e6c84[#"endgame"] = ae_utility::function_2d1565a236387b2(#"hash_9ab9749553b78b2c", #"endgame");
  level.var_290a71888a72cd4c.var_7c2a859e7f9e6c84 = var_7c2a859e7f9e6c84;
  return level.var_290a71888a72cd4c.var_7c2a859e7f9e6c84;
}

function function_be2516732994b5d6() {
  if(level.var_290a71888a72cd4c.var_1c62a27564390e76 && level.var_1c62a27564390e76.size != 0) {
    return level.var_290a71888a72cd4c.var_1c62a27564390e76;
  }

  var_1c62a27564390e76 = [];
  var_1c62a27564390e76[#"loot_cache_looted"] = ae_utility::function_2d1565a236387b2(#"ob_interact_bitfield", #"loot_cache_looted");
  var_1c62a27564390e76[#"direct_line_ping"] = ae_utility::function_2d1565a236387b2(#"ob_interact_bitfield", #"direct_line_ping");
  var_1c62a27564390e76[#"hash_51e40c907cc5dbce"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_51e40c907cc5dbce");
  var_1c62a27564390e76[#"hash_bb4dd3a6d8438047"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_bb4dd3a6d8438047");
  var_1c62a27564390e76[#"hash_efc27a44b70f66c1"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_efc27a44b70f66c1");
  var_1c62a27564390e76[#"hash_d34e1eadd49e5a21"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_d34e1eadd49e5a21");
  var_1c62a27564390e76[#"hash_b083169c6da221d9"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_b083169c6da221d9");
  var_1c62a27564390e76[#"hash_3a14200176a3c4aa"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_3a14200176a3c4aa");
  var_1c62a27564390e76[#"on_obtain_elite_weapon"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"on_obtain_elite_weapon");
  var_1c62a27564390e76[#"hash_77963ced32f542e7"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_77963ced32f542e7");
  var_1c62a27564390e76[#"hash_830bd5a1815cbbe6"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_830bd5a1815cbbe6");
  var_1c62a27564390e76[#"hash_a8733271ed9400d7"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_a8733271ed9400d7");
  var_1c62a27564390e76[#"hash_5907e591e1155d16"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_5907e591e1155d16");
  var_1c62a27564390e76[#"hash_4e33b5cdebad9e7a"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_4e33b5cdebad9e7a");
  var_1c62a27564390e76[#"hash_f68bb686d0f02577"] = ae_utility::function_2d1565a236387b2(#"hash_b431edc04f47bd9e", #"hash_f68bb686d0f02577");
  level.var_290a71888a72cd4c.var_1c62a27564390e76 = var_1c62a27564390e76;
  return level.var_290a71888a72cd4c.var_1c62a27564390e76;
}

function private function_1c52f2a5b172bc77() {
  if(level.var_290a71888a72cd4c.var_94832695004d03ef && level.var_290a71888a72cd4c.var_94832695004d03ef.size != 0) {
    return level.var_290a71888a72cd4c.var_94832695004d03ef;
  }

  var_94832695004d03ef = [];
  var_94832695004d03ef["difficulty_easy"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"hash_b15e7be090741b47");
  var_94832695004d03ef["difficulty_normal"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"hash_b15e7ce090741cfa");
  var_94832695004d03ef["difficulty_hard"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"hash_b15e7de090741ead");
  var_94832695004d03ef["difficulty_darkaether"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"hash_b15e76e0907412c8");
  var_94832695004d03ef["difficulty5"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"hash_b15e77e09074147b");
  var_94832695004d03ef["avalon_region_trinitystadium"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_trinityStadium");
  var_94832695004d03ef["avalon_region_golfclub"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_golfClub");
  var_94832695004d03ef["avalon_region_residences"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_residences");
  var_94832695004d03ef["avalon_region_winery"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_winery");
  var_94832695004d03ef["avalon_region_casino"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_casino");
  var_94832695004d03ef["avalon_region_resorts"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_resorts");
  var_94832695004d03ef["avalon_region_excavationsite"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_excavationSite");
  var_94832695004d03ef["avalon_region_colosseum"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_colosseum");
  var_94832695004d03ef["avalon_region_clifftown"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_cliffTown");
  var_94832695004d03ef["avalon_region_watertreatment"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_waterTreatment");
  var_94832695004d03ef["avalon_region_heliport"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_heliport");
  var_94832695004d03ef["avalon_region_carfactory"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_carFactory");
  var_94832695004d03ef["avalon_region_oldarsenal"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_oldArsenal");
  var_94832695004d03ef["avalon_region_chopshop"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_chopShop");
  var_94832695004d03ef["avalon_region_pierdistrict"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_pierDistrict");
  var_94832695004d03ef["avalon_region_listeningpost"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_listeningPost");
  var_94832695004d03ef["avalon_region_fort"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_fort");
  var_94832695004d03ef["avalon_region_firingrange"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_firingRange");
  var_94832695004d03ef["avalon_region_coastalsecurity"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_coastalSecurity");
  var_94832695004d03ef["avalon_region_hightown"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_highTown");
  var_94832695004d03ef["avalon_region_oldtown"] = ae_utility::function_2d1565a236387b2(#"ob_map_location", #"avalon_region_oldTown");
  level.var_290a71888a72cd4c.var_94832695004d03ef = var_94832695004d03ef;
  return level.var_290a71888a72cd4c.var_94832695004d03ef;
}

function private function_6c16fe5c6c502aeb() {
  if(level.var_290a71888a72cd4c.var_b9b106fa7c8aa47f && level.var_290a71888a72cd4c.var_b9b106fa7c8aa47f.size != 0) {
    return level.var_290a71888a72cd4c.var_b9b106fa7c8aa47f;
  }

  var_b9b106fa7c8aa47f = [];
  var_b9b106fa7c8aa47f[#"hash_748fbbd1ee07b512"] = ae_utility::function_2d1565a236387b2(#"wc_story_mission_bitfield", #"hash_4f48d2123abde629");
  var_b9b106fa7c8aa47f[#"hash_884b94c9cf815737"] = ae_utility::function_2d1565a236387b2(#"wc_story_mission_bitfield", #"hash_d9436bf3f3202132");
  var_b9b106fa7c8aa47f[#"hash_c692dcb8a92d659c"] = ae_utility::function_2d1565a236387b2(#"wc_story_mission_bitfield", #"gemini_complete_stealth");
  var_b9b106fa7c8aa47f[#"hash_364e0967668b1fbf"] = ae_utility::function_2d1565a236387b2(#"wc_story_mission_bitfield", #"virgo_complete_frogger");
  var_b9b106fa7c8aa47f[#"hash_4e1cf067258c61ba"] = ae_utility::function_2d1565a236387b2(#"wc_story_mission_bitfield", #"hash_b4cb8ce8150db3a3");

  foreach(bitname, val in level.var_864e37cb92a447c) {
    var_b9b106fa7c8aa47f[bitname] = ae_utility::function_2d1565a236387b2(#"wc_story_mission_bitfield", bitname);
  }

  level.var_290a71888a72cd4c.var_b9b106fa7c8aa47f = var_b9b106fa7c8aa47f;
  return level.var_290a71888a72cd4c.var_b9b106fa7c8aa47f;
}

function private function_31d4ed9ba77a4e4d() {
  if(level.var_290a71888a72cd4c.var_af00883a8b96e1e4 && level.var_290a71888a72cd4c.var_af00883a8b96e1e4.size != 0) {
    return level.var_290a71888a72cd4c.var_af00883a8b96e1e4;
  }

  var_af00883a8b96e1e4 = [];
  var_af00883a8b96e1e4[#"wingsuit"] = ae_utility::function_2d1565a236387b2(#"ob_traversal_type_bitfield", #"wingsuit");
  level.var_290a71888a72cd4c.var_af00883a8b96e1e4 = var_af00883a8b96e1e4;
  return level.var_290a71888a72cd4c.var_af00883a8b96e1e4;
}

function private function_ceab27509de5a042(var_dca458d5323eaa16, var_d66ee2eb8f4fee1e, var_6559619f25a90d79) {
  var_db8bd1cf19ddfff6 = 0;

  foreach(skillref, rarity in var_dca458d5323eaa16) {
    if(var_6559619f25a90d79[skillref]) {
      var_db8bd1cf19ddfff6 = challenges::function_a23641f33e985edb(var_db8bd1cf19ddfff6, var_6559619f25a90d79[skillref]);
      continue;
    }

    if(ae_utility::function_545a7a23289934e6(var_d66ee2eb8f4fee1e, skillref)) {
      var_6559619f25a90d79[skillref] = ae_utility::function_2d1565a236387b2(var_d66ee2eb8f4fee1e, skillref);
      var_db8bd1cf19ddfff6 = challenges::function_a23641f33e985edb(var_db8bd1cf19ddfff6, var_6559619f25a90d79[skillref]);
    }
  }

  return var_db8bd1cf19ddfff6;
}

function private function_cb05e13fe0a75895(var_348c69fddae40dc6) {
  var_cd58ed580761b4c7 = 0;

  if(!var_348c69fddae40dc6) {
    assertmsg("<dev string:x57a>");
    return var_cd58ed580761b4c7;
  }

  var_f80a400bf692eb93 = function_be2516732994b5d6();

  if(!isDefined(var_f80a400bf692eb93[var_348c69fddae40dc6])) {
    assertmsg("<dev string:x5c1>" + getxhashsourcename(var_348c69fddae40dc6) + "<dev string:x5e0>");
    return var_cd58ed580761b4c7;
  }

  var_cd58ed580761b4c7 = challenges::function_a23641f33e985edb(var_cd58ed580761b4c7, var_f80a400bf692eb93[var_348c69fddae40dc6]);
  return var_cd58ed580761b4c7;
}

function private function_940f19149d469aa3(source) {
  var_5b122010c42c2a7f = 0;

  if(!source) {
    return var_5b122010c42c2a7f;
  }

  var_bee96d11f93519d9 = function_764bb5d39aab3699();

  if(!isDefined(var_bee96d11f93519d9[source])) {
    return var_5b122010c42c2a7f;
  }

  var_5b122010c42c2a7f = challenges::function_a23641f33e985edb(var_5b122010c42c2a7f, var_bee96d11f93519d9[source]);
  return var_5b122010c42c2a7f;
}

function private function_39baaed6e56019ee(skillcategory) {
  var_cdb11cc45973c2d1 = 0;
  var_7614b5db563b55bf = function_c058b1dcc4248fdc();

  if(!isDefined(var_7614b5db563b55bf[skillcategory])) {
    assertmsg("<dev string:x610>" + getxhashsourcename(skillcategory));
    return var_cdb11cc45973c2d1;
  }

  var_cdb11cc45973c2d1 = challenges::function_a23641f33e985edb(var_cdb11cc45973c2d1, var_7614b5db563b55bf[skillcategory]);
  return var_cdb11cc45973c2d1;
}

function private function_2847cd71ed069ca8(victim) {
  if(!isDefined(var_7b2c34037035e4c0)) {
    var_7b2c34037035e4c0 = 0;
  }

  var_9eed2b9975d43634 = victim.subclass;

  if(var_9eed2b9975d43634) {
    var_db09b7f06940fbdd = function_de8793257dfe4dd6();
    var_a39f27d577f5053d = getxhash(var_9eed2b9975d43634);

    if(isDefined(var_db09b7f06940fbdd[var_a39f27d577f5053d])) {
      var_7b2c34037035e4c0 = challenges::function_a23641f33e985edb(var_7b2c34037035e4c0, var_db09b7f06940fbdd[var_a39f27d577f5053d]);
    }
  }

  ref = victim.vehicleref ?? victim vehicle::get_ref();
  subclass = victim.subclass ?? "";

  if(ref && ref == "ob_guild_drone" || subclass == "ob_helper_drone") {
    var_7b2c34037035e4c0 = challenges::function_a23641f33e985edb(var_7b2c34037035e4c0, ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"ob_guild_drone"));
  }

  return var_7b2c34037035e4c0;
}

function private function_221ee6231e297a26(victim) {
  if(!isDefined(var_24d35773beab6cd6)) {
    var_24d35773beab6cd6 = 0;
  }

  if(!victim) {
    println("<dev string:x63d>");
    return var_24d35773beab6cd6;
  }

  var_9eed2b9975d43634 = victim.subclass;

  if(!var_9eed2b9975d43634) {
    println("<dev string:x66f>");
    return var_24d35773beab6cd6;
  }

  var_db09b7f06940fbdd = function_de8793257dfe4dd6();
  var_a39f27d577f5053d = getxhash(var_9eed2b9975d43634);

  if(victim.unittype == "juggernaut" && var_a39f27d577f5053d == #"ob_grunt") {
    var_24d35773beab6cd6 = challenges::function_a23641f33e985edb(var_24d35773beab6cd6, var_db09b7f06940fbdd[#"hash_d4fd0ea4d1b14b6d"]);
    return var_24d35773beab6cd6;
  }

  if(victim.unittype == "juggernaut" && var_a39f27d577f5053d == #"ob_specialist") {
    var_24d35773beab6cd6 = challenges::function_a23641f33e985edb(var_24d35773beab6cd6, var_db09b7f06940fbdd[#"ob_juggernaut"]);
    return var_24d35773beab6cd6;
  }

  if(issubstr(var_9eed2b9975d43634, "_hvt")) {
    if(isDefined(var_db09b7f06940fbdd[#"hvt"])) {
      var_24d35773beab6cd6 = challenges::function_a23641f33e985edb(var_24d35773beab6cd6, var_db09b7f06940fbdd[#"hvt"]);
    }

    var_9eed2b9975d43634 = removesubstr(var_9eed2b9975d43634, "_hvt");
    var_a39f27d577f5053d = getxhash(var_9eed2b9975d43634);
  }

  if(isDefined(var_db09b7f06940fbdd[var_a39f27d577f5053d])) {
    var_24d35773beab6cd6 = challenges::function_a23641f33e985edb(var_24d35773beab6cd6, var_db09b7f06940fbdd[var_a39f27d577f5053d]);
  }

  return var_24d35773beab6cd6;
}

function private function_de8793257dfe4dd6() {
  if(level.var_290a71888a72cd4c.var_b793b5b66b879627 && level.var_290a71888a72cd4c.var_b793b5b66b879627.size != 0) {
    return level.var_290a71888a72cd4c.var_b793b5b66b879627;
  }

  var_b793b5b66b879627 = [];
  var_b793b5b66b879627[#"ob_grunt"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"ob_grunt");
  var_b793b5b66b879627[#"ob_soldier"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"ob_soldier");
  var_b793b5b66b879627[#"ob_rocketeer"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"ob_rocketeer");
  var_b793b5b66b879627[#"ob_sniper"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"ob_sniper");
  var_b793b5b66b879627[#"ob_tactician"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"ob_tactician");
  var_b793b5b66b879627[#"ob_rusher"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"ob_rusher");
  var_b793b5b66b879627[#"ob_shielded"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"ob_shielded");
  var_b793b5b66b879627[#"ob_specop_bot"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"ob_specop_bot");
  var_b793b5b66b879627[#"dawg"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"dawg");
  var_b793b5b66b879627[#"juggerbot"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"juggerbot");
  var_b793b5b66b879627[#"ob_commander"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"ob_commander");
  var_b793b5b66b879627[#"ob_juggernaut"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"ob_juggernaut");
  var_b793b5b66b879627[#"hash_d4fd0ea4d1b14b6d"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"hash_d4fd0ea4d1b14b6d");
  var_b793b5b66b879627[#"hvt"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"hvt");
  var_b793b5b66b879627[#"hash_a44511ee8ab39b8"] = ae_utility::function_2d1565a236387b2(#"ob_enemy_type_bitfield", #"hash_a44511ee8ab39b8");
  level.var_290a71888a72cd4c.var_b793b5b66b879627 = var_b793b5b66b879627;
  return level.var_290a71888a72cd4c.var_b793b5b66b879627;
}

function private function_956ad9e1687255a0(victim) {
  if(!isDefined(var_468af147eb683490)) {
    var_468af147eb683490 = 0;
  }

  if(!victim) {
    return var_468af147eb683490;
  }

  aiteam = victim.team;

  if(!aiteam) {
    return var_468af147eb683490;
  }

  var_121732e2d6a5e8cd = getxhash(aiteam);
  var_b4a44894bf35e5c4 = function_a519f76e09ef0c5a();

  if(var_b4a44894bf35e5c4[var_121732e2d6a5e8cd]) {
    var_468af147eb683490 = challenges::function_a23641f33e985edb(var_468af147eb683490, var_b4a44894bf35e5c4[var_121732e2d6a5e8cd]);
  } else {
    var_468af147eb683490 = challenges::function_a23641f33e985edb(var_468af147eb683490, var_b4a44894bf35e5c4[#"other"]);
  }

  return var_468af147eb683490;
}

function private function_a519f76e09ef0c5a() {
  if(level.var_290a71888a72cd4c.var_913f0d4e5822772a && level.var_290a71888a72cd4c.var_913f0d4e5822772a.size != 0) {
    return level.var_290a71888a72cd4c.var_913f0d4e5822772a;
  }

  var_913f0d4e5822772a = [];
  var_913f0d4e5822772a[#"civilian"] = ae_utility::function_2d1565a236387b2(#"ob_ai_team_bitfield", #"civilian");
  var_913f0d4e5822772a[#"team_two_hundred"] = ae_utility::function_2d1565a236387b2(#"ob_ai_team_bitfield", #"team_two_hundred");
  var_913f0d4e5822772a[#"team_hundred_ninety"] = ae_utility::function_2d1565a236387b2(#"ob_ai_team_bitfield", #"team_hundred_ninety");
  var_913f0d4e5822772a[#"allies"] = ae_utility::function_2d1565a236387b2(#"ob_ai_team_bitfield", #"allies");
  var_913f0d4e5822772a[#"axis"] = ae_utility::function_2d1565a236387b2(#"ob_ai_team_bitfield", #"axis");
  var_913f0d4e5822772a[#"other"] = ae_utility::function_2d1565a236387b2(#"ob_ai_team_bitfield", #"other");
  level.var_290a71888a72cd4c.var_913f0d4e5822772a = var_913f0d4e5822772a;
  return level.var_290a71888a72cd4c.var_913f0d4e5822772a;
}

function private function_c058b1dcc4248fdc() {
  if(level.var_290a71888a72cd4c.var_ecdcbb227b5f8c60 && level.var_290a71888a72cd4c.var_ecdcbb227b5f8c60.size != 0) {
    return level.var_290a71888a72cd4c.var_ecdcbb227b5f8c60;
  }

  var_ecdcbb227b5f8c60 = [];
  var_ecdcbb227b5f8c60[#"ability"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"ability");
  var_ecdcbb227b5f8c60[#"assassin"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"assassin");
  var_ecdcbb227b5f8c60[#"brawler"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"brawler");
  var_ecdcbb227b5f8c60[#"bruiser"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"bruiser");
  var_ecdcbb227b5f8c60[#"combat_medic"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"combat_medic");
  var_ecdcbb227b5f8c60[#"core_stat"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"core_stat");
  var_ecdcbb227b5f8c60[#"core_weapon"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"core_weapon");
  var_ecdcbb227b5f8c60[#"daredevil"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"daredevil");
  var_ecdcbb227b5f8c60[#"eagle_eye"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"eagle_eye");
  var_ecdcbb227b5f8c60[#"end_game"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"end_game");
  var_ecdcbb227b5f8c60[#"gunslinger"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"gunslinger");
  var_ecdcbb227b5f8c60[#"item"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"item");
  var_ecdcbb227b5f8c60[#"marathoner"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"marathoner");
  var_ecdcbb227b5f8c60[#"quartermaster"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"quartermaster");
  var_ecdcbb227b5f8c60[#"nightmare"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"nightmare");
  var_ecdcbb227b5f8c60[#"swarm_leader"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"swarm_leader");
  var_ecdcbb227b5f8c60[#"warden"] = ae_utility::function_2d1565a236387b2(#"ob_skills_category_bitfield", #"warden");
  level.var_290a71888a72cd4c.var_ecdcbb227b5f8c60 = var_ecdcbb227b5f8c60;
  return level.var_290a71888a72cd4c.var_ecdcbb227b5f8c60;
}

function private function_764bb5d39aab3699() {
  if(level.var_290a71888a72cd4c.var_a883fa91eadc1c6d && level.var_290a71888a72cd4c.var_a883fa91eadc1c6d.size != 0) {
    return level.var_290a71888a72cd4c.var_a883fa91eadc1c6d;
  }

  var_a883fa91eadc1c6d = [];
  var_a883fa91eadc1c6d[#"super_overcharge"] = ae_utility::function_2d1565a236387b2(#"supers_bitfield", #"super_overcharge");
  level.var_290a71888a72cd4c.var_a883fa91eadc1c6d = var_a883fa91eadc1c6d;
  return level.var_290a71888a72cd4c.var_a883fa91eadc1c6d;
}

function function_6a3e9c959b67d9be(var_eb1a336ba1a644a9) {
  var_71c9301ae528c0b2 = 0;
  var_b9b106fa7c8aa47f = function_6c16fe5c6c502aeb();

  if(!isDefined(var_b9b106fa7c8aa47f[var_eb1a336ba1a644a9])) {
    println("<dev string:x6a8>");
    return var_71c9301ae528c0b2;
  }

  var_71c9301ae528c0b2 = challenges::function_a23641f33e985edb(var_71c9301ae528c0b2, var_b9b106fa7c8aa47f[var_eb1a336ba1a644a9]);
  return var_71c9301ae528c0b2;
}

function private function_3ad4ade74bf9c40c() {
  if(level.var_290a71888a72cd4c.var_545a13d8deacfb9c && level.var_290a71888a72cd4c.var_545a13d8deacfb9c.size != 0) {
    return level.var_290a71888a72cd4c.var_545a13d8deacfb9c;
  }

  var_545a13d8deacfb9c = [];
  var_545a13d8deacfb9c["REV_OB_CRADLE_VENTS"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"cradle_vents");
  var_545a13d8deacfb9c["REV_OB_MERC_CAMP"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"ob_merc_camp");
  var_545a13d8deacfb9c["REV_OB_MERC_STRONGHOLD"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"ob_merc_stronhghold");
  var_545a13d8deacfb9c["REV_OB_QUARANTINE_ZONE"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"quarantine_stronghold");
  var_545a13d8deacfb9c["REV_OB_CRASH_SITES"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"crash_sites");
  var_545a13d8deacfb9c["REV_OB_DESTROY_SUPPLIES"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"power_supply");
  var_545a13d8deacfb9c["REV_OB_HELI_TAKEDOWN"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"vtol_takedown");
  var_545a13d8deacfb9c["REV_OB_ARMORED_CONVOY"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"ob_armored_convoy");
  var_545a13d8deacfb9c["REV_OB_SAFECRACK"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"safe");
  var_545a13d8deacfb9c["REV_OB_SUPPLY_DROP"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"supply_drop");
  var_545a13d8deacfb9c["REV_OB_HUNT_SQUAD"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"hunt_squad");
  var_545a13d8deacfb9c["REV_OB_HARVESTERORB"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"drone_hunt");
  var_545a13d8deacfb9c["REV_OB_ROADSIDE_ASSISTANCE"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"roadside_assistance");
  var_545a13d8deacfb9c["REV_OB_PRIME_TARGET"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"prime_target");
  var_545a13d8deacfb9c["REV_OB_SURPRISE_SHIPMENT"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"surprise_shipment");
  var_545a13d8deacfb9c["REV_OB_PROP_HUNT"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"prop_hunt");
  var_545a13d8deacfb9c["REV_OB_FLIGHT_SCHOOL"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"flight_school");
  var_545a13d8deacfb9c["REV_OB_TARGET_ELIMINATION"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"target_elimination");
  var_545a13d8deacfb9c["REV_OB_RED_FLOOD"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"red_flood");
  var_545a13d8deacfb9c["REV_OB_ABOM_HUNT"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"abom_hunt");
  var_545a13d8deacfb9c["REV_OB_STRIKE_BOSS"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"strike_boss");
  var_545a13d8deacfb9c["REV_OB_LOCKED_IN"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"hash_e5b9eb6f41efcf3b");
  var_545a13d8deacfb9c["REV_OB_POSSESSED_CONVOY"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"hash_e7b5f9c7b06269cd");
  var_545a13d8deacfb9c["OB_SCORPIO_INTERIOR"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"robot_boss");
  var_545a13d8deacfb9c["REV_OB_POI_BOSS"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"hash_b360becd37e9eabb");
  var_545a13d8deacfb9c["REV_OB_VTOL_BOSS"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"vtol_boss");
  var_545a13d8deacfb9c["REV_OB_CRADLE_BOMB"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"cradle_bomb");
  var_545a13d8deacfb9c["REV_OB_TOXIN_BOMB"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"toxin_bomb");
  var_545a13d8deacfb9c["REV_OB_HAUNTING"] = ae_utility::function_2d1565a236387b2(#"ob_activity_type", #"hash_411df8c936648d9");
  level.var_290a71888a72cd4c.var_545a13d8deacfb9c = var_545a13d8deacfb9c;
  return level.var_290a71888a72cd4c.var_545a13d8deacfb9c;
}

function private function_fd0e6c1bdd45c6eb() {
  if(level.var_290a71888a72cd4c.var_d63e7ab43a3054db.size) {
    return level.var_290a71888a72cd4c.var_d63e7ab43a3054db;
  }

  var_d63e7ab43a3054db = [];
  var_d63e7ab43a3054db[#"timer_elapsed"] = ae_utility::function_2d1565a236387b2(#"hash_2ef4e4fc4ff69f2b", #"timer_elapsed");
  var_d63e7ab43a3054db[#"all_enemies_killed"] = ae_utility::function_2d1565a236387b2(#"hash_2ef4e4fc4ff69f2b", #"all_enemies_killed");
  var_d63e7ab43a3054db[#"hash_1639b37bf8a7b6a3"] = ae_utility::function_2d1565a236387b2(#"hash_2ef4e4fc4ff69f2b", #"hash_1639b37bf8a7b6a3");
  var_d63e7ab43a3054db[#"hash_2d3f10a0945b9d7e"] = ae_utility::function_2d1565a236387b2(#"hash_2ef4e4fc4ff69f2b", #"hash_2d3f10a0945b9d7e");
  level.var_290a71888a72cd4c.var_d63e7ab43a3054db = var_d63e7ab43a3054db;
  return level.var_290a71888a72cd4c.var_d63e7ab43a3054db;
}

function private function_2e63615423dcc2ad() {
  if(level.var_290a71888a72cd4c.var_c178224adcb219d9 && level.var_290a71888a72cd4c.var_c178224adcb219d9.size != 0) {
    return level.var_290a71888a72cd4c.var_c178224adcb219d9;
  }

  var_c178224adcb219d9 = [];
  var_c178224adcb219d9["REV_OB_CONTRACT_PRECIOUS_CARGO"] = ae_utility::function_2d1565a236387b2(#"ob_contract_type", #"precious_cargo");
  var_c178224adcb219d9["REV_OB_SUPPLY_CHAIN"] = ae_utility::function_2d1565a236387b2(#"ob_contract_type", #"supply_chain");
  var_c178224adcb219d9["REV_OB_CONTRACT_HVT"] = ae_utility::function_2d1565a236387b2(#"ob_contract_type", #"ob_hvt");
  var_c178224adcb219d9["REV_OB_HEIST"] = ae_utility::function_2d1565a236387b2(#"ob_contract_type", #"heist");
  var_c178224adcb219d9["REV_OB_MYSTERY_CARGO"] = ae_utility::function_2d1565a236387b2(#"ob_contract_type", #"mystery_cargo");
  var_c178224adcb219d9["REV_OB_ESCORT_DAWG"] = ae_utility::function_2d1565a236387b2(#"ob_contract_type", #"escort_dawg");
  var_c178224adcb219d9["REV_OB_BECOME_MONSTERS"] = ae_utility::function_2d1565a236387b2(#"ob_contract_type", #"become_monsters");
  var_c178224adcb219d9["REV_OB_HEAVY_METAL_HEROES"] = ae_utility::function_2d1565a236387b2(#"ob_contract_type", #"hash_74940ca31ef518b9");
  level.var_290a71888a72cd4c.var_c178224adcb219d9 = var_c178224adcb219d9;
  return level.var_290a71888a72cd4c.var_c178224adcb219d9;
}

function private function_616438edfae109d7() {
  if(level.var_290a71888a72cd4c.var_5258de14bd78883f && level.var_290a71888a72cd4c.var_5258de14bd78883f.size != 0) {
    return level.var_290a71888a72cd4c.var_5258de14bd78883f;
  }

  var_5258de14bd78883f = [];
  var_5258de14bd78883f[#"hash_a796402786903f6"] = ae_utility::function_2d1565a236387b2(#"ob_exfil_bitfield", #"hash_a796402786903f6");
  var_5258de14bd78883f[#"hash_a4c83c1462b6dfb6"] = ae_utility::function_2d1565a236387b2(#"ob_exfil_bitfield", #"hash_a4c83c1462b6dfb6");
  level.var_290a71888a72cd4c.var_5258de14bd78883f = var_5258de14bd78883f;
  return level.var_290a71888a72cd4c.var_5258de14bd78883f;
}

function private function_63c34a4d16ecc413() {
  if(level.var_290a71888a72cd4c.var_9a075c8087fd7d03 && level.var_290a71888a72cd4c.var_9a075c8087fd7d03.size != 0) {
    return level.var_290a71888a72cd4c.var_9a075c8087fd7d03;
  }

  var_9a075c8087fd7d03 = [];
  var_9a075c8087fd7d03[#"super_survival_life_drain"] = ae_utility::function_2d1565a236387b2(#"revive_bitfield", #"super_survival_life_drain");
  level.var_290a71888a72cd4c.var_9a075c8087fd7d03 = var_9a075c8087fd7d03;
  return level.var_290a71888a72cd4c.var_9a075c8087fd7d03;
}

function private function_42a9e29ec3417d76(revivee, reviver, var_1a1b0948c13c05c6 = undefined) {
  if(!isDefined(var_1a1b0948c13c05c6)) {
    var_1a1b0948c13c05c6 = 0;
  }

  if(!isPlayer(revivee)) {
    return var_1a1b0948c13c05c6;
  }

  var_606e9b210539cb2 = revivee.var_606e9b210539cb2[reviver getguid()];

  if(!var_606e9b210539cb2) {
    return var_1a1b0948c13c05c6;
  }

  var_9a075c8087fd7d03 = function_63c34a4d16ecc413();

  if(!var_9a075c8087fd7d03[var_606e9b210539cb2]) {
    assertmsg("<dev string:x6e6>" + getxhashsourcename(var_606e9b210539cb2));
    revivee.var_606e9b210539cb2 = undefined;
    return var_1a1b0948c13c05c6;
  }

  var_1a1b0948c13c05c6 = challenges::function_a23641f33e985edb(var_1a1b0948c13c05c6, var_9a075c8087fd7d03[var_606e9b210539cb2]);
  revivee.var_606e9b210539cb2 = undefined;
  return var_1a1b0948c13c05c6;
}

function private function_55d0c38345d25928() {
  aeeventname = #"ob_traversal";

  if(level.var_b4f38e8dfdc18cd5[aeeventname] && level.var_b4f38e8dfdc18cd5[aeeventname].eventparams.size != 0) {
    return level.var_b4f38e8dfdc18cd5[aeeventname];
  }

  function_805506ade89aed4f(aeeventname);
  function_c3045e6818419e49(aeeventname, #"value", 0);
  function_c3045e6818419e49(aeeventname, #"ob_traversal_type_bitfield", 0);
  return level.var_b4f38e8dfdc18cd5[aeeventname];
}

function private function_5bc65db633e941a6(player) {
  aeeventname = #"ob_interact";

  if(level.var_b4f38e8dfdc18cd5[aeeventname] && level.var_b4f38e8dfdc18cd5[aeeventname].eventparams.size != 0) {
    return level.var_b4f38e8dfdc18cd5[aeeventname];
  }

  function_805506ade89aed4f(aeeventname);
  function_c3045e6818419e49(aeeventname, #"ob_interact_bitfield", 0);
  function_c3045e6818419e49(aeeventname, #"hash_b431edc04f47bd9e", 0);
  function_c3045e6818419e49(aeeventname, #"ob_map_location", 0);
  return level.var_b4f38e8dfdc18cd5[aeeventname];
}

function private function_a453309ac5623b15() {
  aeeventname = #"end_activity";

  if(level.var_b4f38e8dfdc18cd5[aeeventname] && level.var_b4f38e8dfdc18cd5[aeeventname].eventparams.size != 0) {
    return level.var_b4f38e8dfdc18cd5[aeeventname];
  }

  function_805506ade89aed4f(aeeventname);
  function_c3045e6818419e49(aeeventname, #"ob_map_location", 0);
  function_c3045e6818419e49(aeeventname, #"ob_activity_type", 0);
  function_c3045e6818419e49(aeeventname, #"ob_activity_complete_solo", 0);
  function_c3045e6818419e49(aeeventname, #"hash_2ef4e4fc4ff69f2b", 0);
  function_c3045e6818419e49(aeeventname, #"ob_operator_id", 0);
  return level.var_b4f38e8dfdc18cd5[aeeventname];
}

function private function_4a03c07da0e71283() {
  aeeventname = #"ob_armor";

  if(level.var_b4f38e8dfdc18cd5[aeeventname] && level.var_b4f38e8dfdc18cd5[aeeventname].eventparams.size != 0) {
    return level.var_b4f38e8dfdc18cd5[aeeventname];
  }

  function_805506ade89aed4f(aeeventname);
  function_c3045e6818419e49(aeeventname, #"supers_bitfield", 0);
  function_c3045e6818419e49(aeeventname, #"value", 0);
  return level.var_b4f38e8dfdc18cd5[aeeventname];
}

function private function_47724ea0379fba88() {
  aeeventname = #"contract_end";

  if(level.var_b4f38e8dfdc18cd5[aeeventname] && level.var_b4f38e8dfdc18cd5[aeeventname].eventparams.size != 0) {
    return level.var_b4f38e8dfdc18cd5[aeeventname];
  }

  function_805506ade89aed4f(aeeventname);
  function_c3045e6818419e49(aeeventname, #"ob_map_location", 0);
  function_c3045e6818419e49(aeeventname, #"ob_contract_type", 0);
  return level.var_b4f38e8dfdc18cd5[aeeventname];
}

function private function_940ee4036e1a98ea() {
  aeeventname = #"ob_exfil";

  if(level.var_b4f38e8dfdc18cd5[aeeventname] && level.var_b4f38e8dfdc18cd5[aeeventname].eventparams.size != 0) {
    return level.var_b4f38e8dfdc18cd5[aeeventname];
  }

  function_805506ade89aed4f(aeeventname);
  function_c3045e6818419e49(aeeventname, #"ob_map_location", 0);
  function_c3045e6818419e49(aeeventname, #"ob_power_tier", 0);
  function_c3045e6818419e49(aeeventname, #"ob_has_been_downed", 0);
  function_c3045e6818419e49(aeeventname, #"ob_has_been_killed", 0);
  function_c3045e6818419e49(aeeventname, #"ob_contracts_successfully_completed", 0);
  function_c3045e6818419e49(aeeventname, #"ob_clear_final_encounter", 0);
  function_c3045e6818419e49(aeeventname, #"ob_operator_id", 0);
  function_c3045e6818419e49(aeeventname, #"hash_1577bc2a7f187352", 0);
  function_c3045e6818419e49(aeeventname, #"hash_aade0f38626dad", 0);
  function_c3045e6818419e49(aeeventname, #"hash_6c04f96afb94160", 0);
  function_c3045e6818419e49(aeeventname, #"hash_51900cb85a335073", 0);
  function_c3045e6818419e49(aeeventname, #"ob_activities_successfully_completed", 0);
  function_c3045e6818419e49(aeeventname, #"hash_fbb85871da6cb482", 0);
  function_c3045e6818419e49(aeeventname, #"hash_f93d3172e19dedf7", 0);
  function_c3045e6818419e49(aeeventname, #"hash_f8f08737c36b2458", 0);
  function_c3045e6818419e49(aeeventname, #"hash_fa689f710d9c2a05", 0);
  return level.var_b4f38e8dfdc18cd5[aeeventname];
}

function private function_ace61864e40cc0ec() {
  aeeventname = #"ob_mission";

  if(level.var_b4f38e8dfdc18cd5[aeeventname] && level.var_b4f38e8dfdc18cd5[aeeventname].eventparams.size != 0) {
    return level.var_b4f38e8dfdc18cd5[aeeventname];
  }

  function_805506ade89aed4f(aeeventname);
  function_c3045e6818419e49(aeeventname, #"wc_story_mission_bitfield", 0);
  return level.var_b4f38e8dfdc18cd5[aeeventname];
}

function private function_8a1cde632fe3e0d9() {
  aeeventname = #"ob_acquire_skill";

  if(level.var_b4f38e8dfdc18cd5[aeeventname] && level.var_b4f38e8dfdc18cd5[aeeventname].eventparams.size != 0) {
    return level.var_b4f38e8dfdc18cd5[aeeventname];
  }

  function_805506ade89aed4f(aeeventname);
  function_c3045e6818419e49(aeeventname, #"loot_id", 0);
  function_c3045e6818419e49(aeeventname, #"ob_skills_category_bitfield", 0);
  function_c3045e6818419e49(aeeventname, #"zm_rarity", 0);
  return level.var_b4f38e8dfdc18cd5[aeeventname];
}

function private function_933380e0031e705a() {
  aeeventname = #"damage_prevented";

  if(level.var_b4f38e8dfdc18cd5[aeeventname] && level.var_b4f38e8dfdc18cd5[aeeventname].eventparams.size != 0) {
    return level.var_b4f38e8dfdc18cd5[aeeventname];
  }

  function_805506ade89aed4f(aeeventname);
  return level.var_b4f38e8dfdc18cd5[aeeventname];
}

function private function_805506ade89aed4f(aeeventname) {
  level.var_b4f38e8dfdc18cd5[aeeventname] = {};
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  level.var_b4f38e8dfdc18cd5[aeeventname].aeeventid = aeeventid;
  gamemode = challenges::getchallengegamemode();
  gametype = challenges::function_9edd00e9e48c0821();
  level.var_b4f38e8dfdc18cd5[aeeventname].eventparams = [];
  function_c3045e6818419e49(aeeventname, #"version", 1);
  function_c3045e6818419e49(aeeventname, #"gamemode", gamemode);
  function_c3045e6818419e49(aeeventname, #"gametype", gametype);
  var_596ab9aa5743ad39 = function_180dc844e4a0e4b5();
  function_c3045e6818419e49(aeeventname, #"hash_9ab9749553b78b2c", var_596ab9aa5743ad39);
}

function private function_c3045e6818419e49(aeeventname, key, value) {
  level.var_b4f38e8dfdc18cd5[aeeventname].eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, key)] = value;
}

function private function_81243837d413c1c4(agent) {
  if(!isagent(agent)) {
    return false;
  }

  if(agent.var_1416dd8624fff097) {
    return true;
  }

  return false;
}

function private function_e7dd3022963df094(idflags, attacker, var_a6727b2eafe34cb3 = undefined) {
  victimstruct = var_a6727b2eafe34cb3 ?? {};
  victimstruct.laststandattacker = self.laststandattacker;
  victimstruct.inlaststand = self.inlaststand;
  victimstruct.lastattacker = self.lastattacker;
  victimstruct.damagedplayers = self.damagedplayers;
  victimstruct.var_5fa407fa65e88ddc = self.var_5fa407fa65e88ddc;
  victimstruct.var_917038143d36327f = [];
  victimstruct.var_917038143d36327f["flashed"] = self.var_917038143d36327f["flashed"];
  victimstruct.var_917038143d36327f["stunned"] = self.var_917038143d36327f["stunned"];
  victimstruct.var_917038143d36327f["shocked"] = self.var_917038143d36327f["shocked"];
  victimstruct.var_d67dc380fc0f8c7c = self.var_d67dc380fc0f8c7c;
  victimstruct.disguised = self.disguised;
  victimstruct.lastvehicle = self.lastvehicle;
  victimstruct.vehicle = vehicle::get_vehicle();
  victimstruct.var_a6425d5a3307c286 = self isonascender();
  victimstruct.onzipline = self isonzipline();
  victimstruct.var_bb4a9fa6d1698027 = events::function_853f2fa3d548d7ec(self) || function_81243837d413c1c4(self);
  victimstruct.attackerposition = self.attackerposition;
  victimstruct.var_fcc1a9a5df505ec1 = self.var_fcc1a9a5df505ec1;
  victimstruct.iswallrunning = self iswallrunning();
  victimstruct.isjumping = self isjumping();
  victimstruct.var_8e388104c7c4d011 = self.var_8e388104c7c4d011;
  victimstruct.issprinting = self issprinting();
  var_de58c87a0dc0b43c = self.var_2d5b79b93c51aa8f;

  if(!var_de58c87a0dc0b43c) {
    var_de58c87a0dc0b43c = !(idflags & 524288) && idflags & 8 && !(idflags & 16384);
  }

  victimstruct.var_de58c87a0dc0b43c = var_de58c87a0dc0b43c;
  victimstruct.var_d1ec947486a93b7d = self.var_d1ec947486a93b7d;
  victimstruct.kiastring = self.kiastring;
  victimstruct.var_8958572f8db5a345 = self.var_8958572f8db5a345;
  victimstruct.streakinfo = self.streakinfo;
  victimstruct.vehicleref = vehicle::get_ref();

  if(victimstruct.vehicleref) {
    victimstruct.var_41866f02e46fb475 = vehicle::can_fly() ?? 0;
    victimstruct.var_749669a6a8dda7d0 = vehicle::is_boat() ?? 0;
    victimstruct.riders = self.riders ?? 0;
    victimstruct.var_b7aa763057412de8 = vehicle::function_1fe58ae318378aa8() ?? 0;
    victimstruct.var_fd4d41ef858858b2 = vehicle::function_8266feb1ae1c46bd(self, attacker) ?? 0;
  }

  victimstruct.equipmentref = self.equipmentref;
  victimstruct.isagent = isagent(self) ?? 0;
  victimstruct.agent_type = self.agent_type;
  victimstruct.elite = self.elite;
  victimstruct.tier = self.tier ?? namespace_56c17948148b183f::function_93ea8042dfa88681();
  victimstruct.category = self.category;
  victimstruct.subcategory = self.subcategory;
  victimstruct.sentrytype = self.sentrytype;

  if(self.directorrequestid) {
    activityinstance = namespace_76de21d55cf80789::function_a6fb1c80ed15c11b(self.directorrequestid);

    if(activityinstance) {
      victimstruct.var_495132567a05ca8a = activityinstance.type;
      victimstruct.var_96d37c32bd7cc62 = activityinstance.category;
    }
  }

  victimstruct.var_a0925a855e8fa2de = self.var_a0925a855e8fa2de;
  return victimstruct;
}

function private function_b4096ceeab158a58(victimstruct, meansofdeath) {
  if(victimstruct.var_de58c87a0dc0b43c) {
    self.var_2d5b79b93c51aa8f = undefined;
    self.modifiers["wall_bang_kill"] = 1;
    self.modifiers["mask3"] = challenges::function_a23641f33e985edb(self.modifiers["mask3"], ae_utility::function_2d1565a236387b2(#"kill_bitfield3", #"wall_bang_kill"));
  }

  if(!isDefined(victimstruct.damagedplayers[self.guid])) {
    events::cleankill();
  }

  if(victimstruct.last_dmg_struct.biscritical) {
    self.modifiers["headshot"] = 1;
    self.modifiers["mask"] = challenges::function_a23641f33e985edb(self.modifiers["mask"], ae_utility::function_2d1565a236387b2(#"kill_bitfield1", #"headshot"));
  }
}

function private function_415db442969048e3(victim, inflictor, objweapon, meansofdeath) {
  curtime = gettime();

  if(victim.var_a6425d5a3307c286 || victim.onzipline) {
    self.modifiers["victim_on_zipline"] = 1;
    self.modifiers["mask3"] = challenges::function_a23641f33e985edb(self.modifiers["mask3"], ae_utility::function_2d1565a236387b2(#"kill_bitfield3", #"victim_on_zipline"));
  }

  if(victim.var_8e388104c7c4d011) {
    self.modifiers["sky_kill"] = 1;
    victim.var_8e388104c7c4d011 = undefined;
    self.modifiers["mask5"] = challenges::function_a23641f33e985edb(self.modifiers["mask5"], ae_utility::function_2d1565a236387b2(#"hash_7f94e41c1787f8ae", #"victim_airborne"));
  }

  if(self isonzipline() || self isonascender()) {
    self.modifiers["ascender_kill"] = 1;
  }

  if(events::function_8e315fc2393f2705()) {
    self.modifiers[#"in_dtp"] = 1;
    self.modifiers["dtp_kill"] = 1;
    self.modifiers["mask3"] = challenges::function_a23641f33e985edb(self.modifiers["mask3"], ae_utility::function_2d1565a236387b2(#"kill_bitfield3", #"dtp_kill"));

    if(self.var_d9dbc6867528ff82) {
      self.modifiers["non_forward_dtp_kill"] = 1;
      self.modifiers["mask3"] = challenges::function_a23641f33e985edb(self.modifiers["mask3"], ae_utility::function_2d1565a236387b2(#"kill_bitfield3", #"hash_daecc6093d5a357e"));
    }
  }

  if(victim.issprinting) {
    self.modifiers["victim_sprinting"] = 1;
    self.modifiers["mask"] = challenges::function_a23641f33e985edb(self.modifiers["mask"], ae_utility::function_2d1565a236387b2(#"kill_bitfield1", #"victimsprinting"));
  }

  if(victim.var_bb4a9fa6d1698027) {
    self.modifiers["victim_airborne"] = 1;
    self.modifiers["mask5"] = challenges::function_a23641f33e985edb(self.modifiers["mask5"], ae_utility::function_2d1565a236387b2(#"hash_7f94e41c1787f8ae", #"victim_airborne"));
  }

  if(self issprinting()) {
    self.modifiers["while_sprinting_kill"] = 1;
    self.modifiers["mask4"] = challenges::function_a23641f33e985edb(self.modifiers["mask4"], ae_utility::function_2d1565a236387b2(#"kill_bitfield4", #"while_sprinting_kill"));
  }

  if(self.var_5799a77f18d0229a || isDefined(self.var_9e094dd56f970a03) && curtime - self.var_9e094dd56f970a03 <= 2500) {
    self.modifiers["while_wall_jump_kill"] = 1;
    self.modifiers["mask4"] = challenges::function_a23641f33e985edb(self.modifiers["mask4"], ae_utility::function_2d1565a236387b2(#"kill_bitfield4", #"while_wall_jump_kill"));
  }

  if(self.usingremote) {
    self.modifiers["remote_piloting_kill"] = 1;
    self.modifiers["mask4"] = challenges::function_a23641f33e985edb(self.modifiers["mask4"], ae_utility::function_2d1565a236387b2(#"kill_bitfield4", #"remote_piloting_kill"));
  }

  attackerisinflictor = events::attackerisinflictor(self, inflictor, objweapon, meansofdeath);

  if(victim.var_bb4a9fa6d1698027 && events::function_853f2fa3d548d7ec(self)) {
    if(attackerisinflictor) {
      self.modifiers["air_to_air_kill"] = 1;
    }

    return;
  }

  attackerposition = victim.attackerposition ?? self.origin;
  attackervelocity = self getvelocity();
  var_13ceed07351526e8 = vectorNormalize(attackervelocity);
  var_2bf59c61b6d17e33 = anglesToForward(self getplayerangles());
  var_f4061506239fc0bd = vectordot(var_2bf59c61b6d17e33, var_13ceed07351526e8);
  var_7c42446588b35c76 = length2dsquared(attackervelocity);

  if(attackerisinflictor) {
    if(self iswallrunning()) {
      self.modifiers["wallkill"] = 1;
    } else if(events::events_issliding()) {
      if(var_f4061506239fc0bd < 0.7071 && var_7c42446588b35c76 > 50) {
        self.modifiers["non_forward_slide_kill"] = 1;
        self.modifiers["mask3"] = challenges::function_a23641f33e985edb(self.modifiers["mask3"], ae_utility::function_2d1565a236387b2(#"kill_bitfield3", #"non_forward_slide_kill"));
      }
    } else if(self function_41360f0bcfc012aa() || isDefined(self.var_a0a222315f11cfef) && curtime - self.var_a0a222315f11cfef <= 2000) {
      self.modifiers["while_grappling_kill"] = 1;
      self.modifiers["mask4"] = challenges::function_a23641f33e985edb(self.modifiers["mask4"], ae_utility::function_2d1565a236387b2(#"kill_bitfield4", #"while_grappling_kill"));
    }

    if(victim.var_fcc1a9a5df505ec1) {
      self.modifiers["fall_explosions_kill"] = 1;
      self.modifiers["mask4"] = challenges::function_a23641f33e985edb(self.modifiers["mask4"], ae_utility::function_2d1565a236387b2(#"kill_bitfield4", #"fall_explosions_kill"));
    }
  }

  if(victim.iswallrunning) {
    self.modifiers["killonwall"] = 1;
  }
}

function private function_e430004e0798aff2(victim, inflictor, objweapon, meansofdeath, deathdata, weapongroup) {
  attackerisinflictor = events::attackerisinflictor(self, inflictor, objweapon, meansofdeath);

  if(!attackerisinflictor) {
    return;
  }

  if(victim.ishaywire || victim.var_917038143d36327f["shocked"]) {
    self.modifiers["victim_haywire"] = 1;
    self.modifiers["mask3"] = challenges::function_a23641f33e985edb(self.modifiers["mask3"], ae_utility::function_2d1565a236387b2(#"kill_bitfield3", #"victim_haywire"));
  }

  if(isDefined(deathdata.damageflags) && deathdata.damageflags & 8 && !(deathdata.damageflags & 16384)) {
    self.modifiers["coverkill"] = 1;
    self.modifiers["mask2"] = challenges::function_a23641f33e985edb(self.modifiers["mask2"], ae_utility::function_2d1565a236387b2(#"kill_bitfield2", #"cover_kill"));
  }

  if(self.attackerdata[victim.guid].var_1064e75bd343dd83[victim.guid]) {
    self.modifiers["victim_shot_attacker_first_kill"] = 1;
    self.modifiers["mask3"] = challenges::function_a23641f33e985edb(self.modifiers["mask3"], ae_utility::function_2d1565a236387b2(#"kill_bitfield3", #"victim_shot_attacker_first_kill"));
  }

  var_bda53394c108f2e = isweapon(objweapon) ? getcompleteweaponname(objweapon) : "";

  if(self.tookweaponfrom[var_bda53394c108f2e].var_3a1cc6241650f669.guid == victim.guid) {
    self.modifiers["backfire"] = 1;
    self.modifiers["mask"] = challenges::function_a23641f33e985edb(self.modifiers["mask"], ae_utility::function_2d1565a236387b2(#"kill_bitfield1", #"backfire"));
  }

  if(self.pers["killstreak_from_supply_drop"] && ("killstreak" == weapongroup || weapon::iskillstreakweapon(objweapon) || objweapon.basenamehash == % "sat_dawg_turret")) {
    self.modifiers["care_package_streak_kill"] = 1;
    self.modifiers["mask4"] = challenges::function_a23641f33e985edb(self.modifiers["mask4"], ae_utility::function_2d1565a236387b2(#"kill_bitfield4", #"care_package_streak_kill"));
  }
}

function private function_cb49457a6793ff21(victim, inflictor, objweapon, meansofdeath) {
  attackerisinflictor = events::attackerisinflictor(self, inflictor, objweapon, meansofdeath);

  if(attackerisinflictor && victim.var_d1ec947486a93b7d) {
    self.modifiers["shocking_reload_kill"] = 1;
    self.modifiers["mask4"] = challenges::function_a23641f33e985edb(self.modifiers["mask4"], ae_utility::function_2d1565a236387b2(#"kill_bitfield4", #"shocking_reload_kill"));
  }

  if(attackerisinflictor && inflictor.var_ef7442bad4acaf0e) {
    self.modifiers["technomancer_drone_kill"] = 1;
    self.modifiers["mask5"] = challenges::function_a23641f33e985edb(self.modifiers["mask5"], ae_utility::function_2d1565a236387b2(#"hash_7f94e41c1787f8ae", #"technomancer_drone_kill"));
  }
}

function private function_65bd7657a9865d80(victim, inflictor, meansofdeath, objweapon) {
  var_f88eab38df99fbe = victim.vehicle;
  var_f88eab38df99fbe = var_f88eab38df99fbe ?? victim.lastvehicle;

  if(var_f88eab38df99fbe) {
    self.modifiers["victim_in_vehicle"] = 1;
    self.modifiers["mask"] = challenges::function_a23641f33e985edb(self.modifiers["mask"], ae_utility::function_2d1565a236387b2(#"kill_bitfield1", #"victiminvehicle"));

    if(var_f88eab38df99fbe vehicle::ishelicopter()) {
      self.modifiers["victim_in_heli"] = 1;
      self.modifiers["mask5"] = challenges::function_a23641f33e985edb(self.modifiers["mask5"], ae_utility::function_2d1565a236387b2(#"hash_7f94e41c1787f8ae", #"victim_in_heli"));
    }

    if(isarray(var_f88eab38df99fbe.riders) && var_f88eab38df99fbe.riders.size == 0) {
      self.modifiers["victim_final_rider"] = 1;
      self.modifiers["mask5"] = challenges::function_a23641f33e985edb(self.modifiers["mask5"], ae_utility::function_2d1565a236387b2(#"hash_7f94e41c1787f8ae", #"victim_final_rider"));
    }
  }

  vehicle = vehicle::get_vehicle();

  if(!vehicle) {
    return;
  }

  if(vehicle vehicle::ishelicopter()) {
    self.modifiers["mask2"] = challenges::function_a23641f33e985edb(self.modifiers["mask2"], ae_utility::function_2d1565a236387b2(#"kill_bitfield2", #"from_helicopter"));
  }
}

function private function_3899b7b9609e5689(var_d83451c1bf446403) {
  if(function_32f1a309d6904b9c()) {
    var_d83451c1bf446403 = challenges::function_a23641f33e985edb(var_d83451c1bf446403, ae_utility::function_2d1565a236387b2(#"enemy_type_bitfield", #"killstreak"));
  }

  return var_d83451c1bf446403;
}

function private function_32f1a309d6904b9c() {
  if(vehicle::is_vehicle()) {
    vehicleref = vehicle::get_ref();

    if(vehicleref == "ob_guild_drone") {
      return true;
    }

    vehiclebundle = vehicle::get_data(vehicleref);

    if(vehiclebundle && issubstr(vehiclebundle.ref, "veh_sat_mil_vtol_ob_")) {
      return true;
    }
  }

  return self.sentrytype == "ai_sentry_turret" || self.subclass == "ob_helper_drone";
}

function private function_b47e3dd8f88a88c2() {
  return isDefined(self.equipmentref);
}