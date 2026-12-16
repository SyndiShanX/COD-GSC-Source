/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7df061afe12b8318.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_27623f7ac600060c;
#using script_3a9d7a7cfee99885;
#using script_3b3991e0b89ff57b;
#using script_4f24ca7a470a5fa8;
#using script_734dce84c468439b;
#using script_7bef99a2b184bfd5;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\weapons;

#namespace Wallbuy;

function private autoexec __init__system__() {
  system::register(#"wallbuy", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_6b26d12b6e1f3683();
}

function function_6b26d12b6e1f3683(var_c9c6c666b81696b6) {
  utility::flag_init("wallbuy_ready");
  var_1cd4c25867e233df = level.gametypebundle.wallbuybundle ?? level.gamemodebundle.wallbuybundle;
  level.wallbuybundle = getscriptbundle("wallbuy:" + var_1cd4c25867e233df);
  utility::flag_wait("content_manager_initialized");
  content_manager::function_3209da123476142f("wallbuy", &function_2509f01e6bfc069c);
  content_manager::function_b22ad8ec92b40d3d("wallbuy", &content_manager::function_5d04e50a29a2142c, &function_d2e4e3d71fdec0a9, &function_c065fc0d1c1800a2);
  level.var_62f99ee1b2f61a35 = level.weaponmetadata["wallbuy_settings"].var_4f89042344f3ffde ?? #"essence";
  level.var_6d19a7bd6f5ca21a = level.weaponmetadata["wallbuy_settings"].var_6c0293f8e2c934b8 ?? 1000;
  level.var_c9c6c666b81696b6 = [];
  level.var_a1e014d3b627d368 = spawnStruct();
  level.var_a1e014d3b627d368.reloadcost = level.wallbuybundle.reloadcost;
  level.var_a1e014d3b627d368.var_b73cf47f78dc7922 = level.wallbuybundle.var_cc8793402a2e95f9;
  level.var_a1e014d3b627d368.var_b73cf37f78dc76ef = level.wallbuybundle.var_cc8790402a2e8f60;
  level.var_a1e014d3b627d368.var_b73cf27f78dc74bc = level.wallbuybundle.var_cc8791402a2e9193;
  level.var_a1e014d3b627d368.var_b73cf17f78dc7289 = level.wallbuybundle.var_cc8796402a2e9c92;
  level function_5cc7358637df34b6(var_c9c6c666b81696b6);
  level.var_4a40f6d13108c865 = [];

  if(isDefined(level.wallbuybundle.var_687480df02c786a1)) {
    level.var_49911708ccd031bf = function_5c23794ed303abbf(level.wallbuybundle.var_687480df02c786a1);
    level.var_139e91e252a2df0c = [];

    foreach(var_ba8d8fbc30d8e26c in level.wallbuybundle.var_687480df02c786a1) {
      if(isDefined(var_ba8d8fbc30d8e26c.armorlevel) && !var_ba8d8fbc30d8e26c.var_63742ca90c328008) {
        level.var_139e91e252a2df0c[var_ba8d8fbc30d8e26c.armorlevel] = var_ba8d8fbc30d8e26c;
      }
    }
  }

  level thread function_af8b6bb6946e4c2f();

  level._effect["vfx_wallbuy_upgrade"] = loadfxasset(level.wallbuybundle.var_b2bb9a6dfe3085b9 ?? "vfx_t10_gameplay_zm_wallbuy_upgrade");

  if(!level.gamemodebundle.var_c214fc63695cd685) {
    level thread function_2d52c6545e9dc0f7();
  } else {
    level callback::add("ob_content_process_create_script", &function_9508cd29cfb39802);
  }

  level callback::add("on_round_end", &on_round_end);
  utility::registersharedfunc(#"wallbuy", #"hash_d2b803105b082c3a", &function_d9345c71f1262e29);
  utility::registersharedfunc(#"wallbuy", #"hash_d188728d6e7395f5", &function_c2a9b9b2e4b90c0a);

  level thread function_9393282e77981bb1();
}

function function_2cf9e927b4199326(var_cae84d3145e24012, var_525a259402658d7e, var_fbb806c5df70a428) {
  utility::registersharedfunc(hashcat(#"hash_98a94353ec1044cc", var_cae84d3145e24012), #"hash_aabdea2170a670c7", var_525a259402658d7e);
  utility::registersharedfunc(hashcat(#"hash_98a94353ec1044cc", var_cae84d3145e24012), #"hash_eb2053cea864e5ab", var_fbb806c5df70a428);
}

function function_af8b6bb6946e4c2f() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x31>", "<dev string:x48>", &function_7fbbaa6014057a6f, 0);
  devgui::function_77df7fe7dd273e10();
}

function function_2d52c6545e9dc0f7() {
  level endon(#"game_ended");
  waittillframeend();
  utility::flag_wait("scriptables_ready");
  level utility::flag_wait("StartGameTypeCallbackFinished");
  var_959dbddcfff2592d = utility::getStructArray("content_destination", "variantname");

  if(isDefined(var_959dbddcfff2592d) && var_959dbddcfff2592d.size > 0) {
    foreach(destination in var_959dbddcfff2592d) {
      level function_8a61cea25fb92cf0(destination);
    }
  }

  utility::flag_set("wallbuy_ready");
}

function function_8a61cea25fb92cf0(destination) {
  foreach(location in destination.locations) {
    Wallbuy = location.instances["wallbuy"];

    if(isDefined(Wallbuy)) {
      foreach(instance in Wallbuy.versions) {
        content_manager::function_67e4b7678fb21e11(instance);
      }
    }
  }
}

function function_9508cd29cfb39802(sparams) {
  level.var_38f42d124c1fc599 = [];
  var_aa72fc23f7515d32 = utility::getStructArray("content_struct", "variantname");
  var_759a4a0f92d9f29f = [];

  foreach(struct in var_aa72fc23f7515d32) {
    if(!isDefined(struct.var_f9b6c5834058f21c) && isDefined(struct.content_key) && struct.content_key == "wallbuy_spawn") {
      var_759a4a0f92d9f29f[var_759a4a0f92d9f29f.size] = struct;
    }
  }

  if(isDefined(level.var_37ee95c5464d47be)) {
    var_759a4a0f92d9f29f = [[level.var_37ee95c5464d47be]]("wallbuy", var_759a4a0f92d9f29f);
  }

  foreach(struct in var_759a4a0f92d9f29f) {
    var_5fc50378c6914d59 = function_c2a9b9b2e4b90c0a(struct);
    level.var_38f42d124c1fc599[level.var_38f42d124c1fc599.size] = var_5fc50378c6914d59;
  }

  callback::callback("ob_wallbuys_create_script_done");
  utility::flag_set("wallbuy_ready");
}

function function_2509f01e6bfc069c(struct) {
  assert(isstruct(struct), "<dev string:x5f>");

  if(isDefined(level.var_fae6d1257d19cfb)) {
    return;
  }

  spawn_points = struct.var_1d6cddfc47031bff["wallbuy_spawn"];

  if(isDefined(spawn_points)) {
    foreach(point in spawn_points) {
      if(point content_manager::function_e0f0562adcd2c071()) {
        point function_c2a9b9b2e4b90c0a(point, undefined);
      }
    }
  }
}

function function_5cc7358637df34b6(var_c9c6c666b81696b6) {
  if(isDefined(level.weaponmetadata)) {
    var_c9c6c666b81696b6 = [];

    foreach(var_2e08e94c9cb1747c, var_fe68cd50dcda7fdc in level.weaponmetadata) {
      if(isstruct(var_fe68cd50dcda7fdc) && isDefined(var_fe68cd50dcda7fdc.wallbuyscriptable)) {
        var_c9c6c666b81696b6[var_2e08e94c9cb1747c] = var_fe68cd50dcda7fdc;
      }
    }
  }

  if(!isDefined(var_c9c6c666b81696b6)) {
    assertmsg("<dev string:x7a>");
  }

  level.var_c9c6c666b81696b6 = var_c9c6c666b81696b6;
}

function function_5c23794ed303abbf(var_21801058b31e9e6b) {
  var_fd933ae00658724f = [];

  if(isarray(var_21801058b31e9e6b)) {
    foreach(var_1b607de385accff7 in var_21801058b31e9e6b) {
      if(isstruct(var_1b607de385accff7) && isDefined(var_1b607de385accff7.scriptable)) {
        var_fd933ae00658724f[var_1b607de385accff7.scriptable] = var_1b607de385accff7;
      }
    }
  }

  return var_fd933ae00658724f;
}

function function_5a5f7ce4fe9e322a(point, var_9a65918d435f6dbf) {
  var_93a7f94d17c09da3 = "ob_jup_item_weapon_ar_bromeo805";
  regiondifficulty = "difficulty_undefined";

  if(!isDefined(var_9a65918d435f6dbf)) {
    if(isfunction(level.var_bb131187d6741752)) {
      regiondifficulty = [[level.var_bb131187d6741752]](point);
    }
  } else {
    regiondifficulty = var_9a65918d435f6dbf;
  }

  if(regiondifficulty != "difficulty_undefined" && isDefined(level.wallbuybundle.var_3497dc20c1f4c453)) {
    var_c2a717d146660202 = 0;

    switch (regiondifficulty) {
      case #"hash_7bb2cd766703d463":
        var_c2a717d146660202 = level.wallbuybundle.var_87a39ca946129390;
        break;
      case #"hash_af83e47edfa8900a":
        var_c2a717d146660202 = level.wallbuybundle.var_74ff45e341fe523f;
        break;
      case #"hash_5343b465e56ec9a4":
        var_c2a717d146660202 = level.wallbuybundle.var_7e7c601b761ba679;
        break;
      default:
        var_c2a717d146660202 = level.wallbuybundle.var_7e7c601b761ba679;
        break;
    }

    if(isDefined(var_c2a717d146660202)) {
      var_bf56d62bb4ede994 = common_item::function_e36125b8d87d8baf(var_c2a717d146660202, 1);

      if(var_bf56d62bb4ede994.size > 0) {
        var_a4b74322e8e657b4 = getscriptbundle(var_bf56d62bb4ede994[0]);

        if(isDefined(var_a4b74322e8e657b4.baseweapon)) {
          return var_a4b74322e8e657b4.baseweapon;
        }
      } else {
        assertmsg("<dev string:x9b>" + var_c2a717d146660202);
      }

      return var_93a7f94d17c09da3;
    }
  }

  println("<dev string:xca>");
  return var_93a7f94d17c09da3;
}

function function_e936e9fcedcf1f75(structspawn, weapon_name) {
  difficulty = undefined;

  switch (weapon_name) {
    case #"hash_b2e10c40219f4a4e":
      return [weapon_name, 1];
    case #"hash_effd2298700f0b22":
      return [weapon_name, 1, "difficulty_easy"];
    case #"hash_b2671eb78c100817":
      return [weapon_name, 1, "difficulty_normal"];
    case #"hash_b0f23a91ee977869":
      return [weapon_name, 1, "difficulty_hard"];
  }

  return [weapon_name, 0];
}

function function_f4b2a422a5738164(structspawn, weapon_name) {
  var_c29643ab961b3d5e = function_e936e9fcedcf1f75(structspawn, weapon_name);
  weapon_name = var_c29643ab961b3d5e[0];
  var_e5930abecf778d19 = var_c29643ab961b3d5e[1];
  region_difficulty = var_c29643ab961b3d5e[2];

  if(var_e5930abecf778d19) {
    weapon_name = function_5a5f7ce4fe9e322a(structspawn.origin, region_difficulty);
  }

  return weapon_name;
}

function function_c2a9b9b2e4b90c0a(structspawn, forcedrarity) {
  var_a0a583ecdf6af988 = structspawn.script_noteworthy;
  var_a0a583ecdf6af988 = function_f4b2a422a5738164(structspawn, var_a0a583ecdf6af988);

  if(!isDefined(var_a0a583ecdf6af988)) {
    assert("<dev string:x116>");
  }

  weapon = makeweapon(var_a0a583ecdf6af988);
  var_1e6451e203b5ece3 = weapon.var_1616e6fbba9a722d;
  var_98fe32d0f123fcbe = function_d9345c71f1262e29(var_1e6451e203b5ece3);

  if(!isDefined(level.var_caf65b937e9cbfaf)) {
    level.var_caf65b937e9cbfaf = [];
  }

  if(!arraycontains(level.var_caf65b937e9cbfaf, structspawn)) {
    level.var_caf65b937e9cbfaf[level.var_caf65b937e9cbfaf.size] = structspawn;
  }

  if(isDefined(var_98fe32d0f123fcbe)) {
    wallbuyscriptable = function_351154aae2b044e5(structspawn, forcedrarity, var_1e6451e203b5ece3, var_a0a583ecdf6af988, var_98fe32d0f123fcbe);
    return wallbuyscriptable;
  }

  wallbuyscriptable = function_d925a3a846d30612(structspawn, forcedrarity, var_a0a583ecdf6af988);
  return wallbuyscriptable;
}

function function_351154aae2b044e5(structspawn, forcedrarity, var_1e6451e203b5ece3, weapon_name, scriptablename) {
  if(level.gametypebundle.var_5ddefcac9a628ddf) {
    return;
  }

  if(!isDefined(scriptablename)) {
    return;
  }

  rarity = structspawn function_d3fc4bac7b7c75bf();

  if(isDefined(forcedrarity)) {
    rarity = forcedrarity;
  }

  var_6d19a7bd6f5ca21a = function_841cbfff8219f873(var_1e6451e203b5ece3, rarity);
  var_e70b9ac867e905d3 = function_3f2543e771a99c92(var_1e6451e203b5ece3);
  var_8a968ea891a86d04 = function_9881fae9e0a0e6a9(var_1e6451e203b5ece3);
  var_caa82f88c180ac83 = getscriptbundle(var_8a968ea891a86d04);
  mapinfo = getactivemapinfobundle();
  var_d2e325ed1ceba400 = mapinfo.var_4a98227bf6f428ba;

  if(isarray(var_d2e325ed1ceba400)) {
    foreach(var_232bf4cbe3e7f0ce in var_d2e325ed1ceba400) {
      if(var_232bf4cbe3e7f0ce.var_5d4a55e1eb574935 == scriptablename) {
        scriptablename = var_232bf4cbe3e7f0ce.override;
      }
    }
  }

  var_f9b6c5834058f21c = spawnscriptable(scriptablename, structspawn.origin, structspawn.angles);
  utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", var_f9b6c5834058f21c, "icon");
  function_ef135a26415497af(var_f9b6c5834058f21c, rarity);
  var_f9b6c5834058f21c = interaction::function_2558ae94964fd952(var_f9b6c5834058f21c, &function_c8c8a561d596b8f);
  var_f9b6c5834058f21c interaction::function_3d5329c553924b3();
  var_f9b6c5834058f21c interaction::function_316e9b54139e4683(&function_d02c6f27c7515d41);
  var_f9b6c5834058f21c.cost = var_6d19a7bd6f5ca21a;
  var_f9b6c5834058f21c.weapon = var_e70b9ac867e905d3;
  var_f9b6c5834058f21c.weapon_name = weapon_name;
  var_f9b6c5834058f21c.rarity = rarity;
  var_f9b6c5834058f21c.scriptable_name = scriptablename;
  var_f9b6c5834058f21c.itementry = var_8a968ea891a86d04;
  var_f9b6c5834058f21c.var_1e6451e203b5ece3 = var_1e6451e203b5ece3;
  var_f9b6c5834058f21c.icon = var_caa82f88c180ac83.icon;
  structspawn.var_f9b6c5834058f21c = var_f9b6c5834058f21c;

  if(!isDefined(level.var_e69afc14a07b4f3d)) {
    level.var_e69afc14a07b4f3d = [];
  }

  level.var_e69afc14a07b4f3d[var_1e6451e203b5ece3] = 1;
  return structspawn;
}

function function_3401a0a7b55ffbdb() {
  return level.wallbuybundle.var_63742ca90c328008;
}

function function_d925a3a846d30612(structspawn, forcedrarity, var_a0a583ecdf6af988) {
  string_array = strtok(var_a0a583ecdf6af988, "_");
  var_2c11026e0075167f = arraycontains(string_array, "armor");

  if(level.gametypebundle.var_c1e5bbace58c9528 && var_2c11026e0075167f) {
    return;
  }

  if(var_2c11026e0075167f && function_3401a0a7b55ffbdb()) {
    foreach(var_ba8d8fbc30d8e26c in level.var_49911708ccd031bf) {
      if(var_ba8d8fbc30d8e26c.var_63742ca90c328008) {
        var_cab78f2dcd1cfc65 = var_ba8d8fbc30d8e26c;
      }
    }
  }

  if(!isDefined(var_cab78f2dcd1cfc65)) {
    var_cab78f2dcd1cfc65 = function_b1ac1ed5869786d9(var_a0a583ecdf6af988);
  }

  if(!isDefined(var_cab78f2dcd1cfc65)) {
    return;
  }

  rarity = structspawn function_d3fc4bac7b7c75bf();

  if(isDefined(forcedrarity)) {
    rarity = forcedrarity;
  }

  var_6d19a7bd6f5ca21a = function_635455409064fa29(var_a0a583ecdf6af988, rarity);
  var_b31cb473cb1d6dfb = var_cab78f2dcd1cfc65.costalternate;
  var_d0cb0139e4f96cdb = var_cab78f2dcd1cfc65.costrefill;
  var_87c74f4b6933efe0 = var_cab78f2dcd1cfc65.spawnmodel;
  var_8a968ea891a86d04 = var_cab78f2dcd1cfc65.var_d81b21fa1a5f80c;
  scriptablename = var_cab78f2dcd1cfc65.scriptable;
  var_b779e76f6ed503ce = var_cab78f2dcd1cfc65.type;
  var_ba4beeeffc39ecc1 = var_cab78f2dcd1cfc65.var_6296bed744eaccb1;
  var_f9b6c5834058f21c = spawnscriptable(scriptablename, structspawn.origin, structspawn.angles);
  utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", var_f9b6c5834058f21c, "icon");
  function_ef135a26415497af(var_f9b6c5834058f21c, rarity);

  if(isDefined(var_b779e76f6ed503ce)) {
    var_91d4dd43c90e63a = hashcat(#"hash_98a94353ec1044cc", var_b779e76f6ed503ce);

    if(utility::issharedfuncdefined(var_91d4dd43c90e63a, #"hash_aabdea2170a670c7") && utility::issharedfuncdefined(var_91d4dd43c90e63a, #"hash_eb2053cea864e5ab")) {
      var_f9b6c5834058f21c = interaction::function_2558ae94964fd952(var_f9b6c5834058f21c, utility::getsharedfunc(var_91d4dd43c90e63a, #"hash_aabdea2170a670c7"));
      var_f9b6c5834058f21c interaction::function_3d5329c553924b3();
      var_f9b6c5834058f21c interaction::function_316e9b54139e4683(utility::getsharedfunc(var_91d4dd43c90e63a, #"hash_eb2053cea864e5ab"));
    } else {
      assertmsg("<dev string:x147>" + var_a0a583ecdf6af988 + "<dev string:x150>");
    }

    var_f9b6c5834058f21c.cost = var_6d19a7bd6f5ca21a;
    var_f9b6c5834058f21c.costalternate = var_b31cb473cb1d6dfb;
    var_f9b6c5834058f21c.costrefill = var_d0cb0139e4f96cdb;
    var_f9b6c5834058f21c.var_597f3c7b0540fd8 = var_87c74f4b6933efe0;
    var_f9b6c5834058f21c.rarity = rarity;
    var_f9b6c5834058f21c.scriptablename = scriptablename;
    var_f9b6c5834058f21c.var_8a968ea891a86d04 = var_8a968ea891a86d04;
    var_f9b6c5834058f21c.variant_type = var_b779e76f6ed503ce;
    var_f9b6c5834058f21c.var_ba4beeeffc39ecc1 = var_ba4beeeffc39ecc1;
    var_f9b6c5834058f21c.var_7ffbc1821f2b0602 = getxhash(scriptablename);
    structspawn.var_f9b6c5834058f21c = var_f9b6c5834058f21c;
    var_f9b6c5834058f21c callback::callback("on_variant_wallbuy_spawn");
    return structspawn;
  }
}

function function_ef135a26415497af(var_f9b6c5834058f21c, rarity) {
  switch (rarity) {
    case #"hash_883ff07272b4f9c":
      var_f9b6c5834058f21c setscriptablepartstate("wallbuy", "green");
      break;
    case #"hash_778bb52ecd08072d":
      var_f9b6c5834058f21c setscriptablepartstate("wallbuy", "blue");
      break;
    case #"hash_598a30e44f53045f":
      var_f9b6c5834058f21c setscriptablepartstate("wallbuy", "purple");
      break;
    case #"hash_35bb3bd014c77f4b":
      var_f9b6c5834058f21c setscriptablepartstate("wallbuy", "orange");
      break;
    default:
      var_f9b6c5834058f21c setscriptablepartstate("wallbuy", "base");
      break;
  }
}

function function_d02c6f27c7515d41(usable, player) {
  var_78a9bbaea0e11692 = abs(usable.origin[2] - 80 - player.origin[2]);

  if(var_78a9bbaea0e11692 > 80) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(player.var_e830497a1d286f74) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(player.var_83480e7607063d3f) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  var_436166def74e7611 = usable.weapon;
  lootid = weapon::function_57559cfce1d2812d(usable.weapon);
  var_436166def74e7611 = makeweapon(var_436166def74e7611);
  weapon_name = var_436166def74e7611.displayname;
  var_90269f24164ee19a = usable.rarity;
  var_bacc0c211bfcfcac = player currency::get_currency_amount(#"essence");
  weapon_rarity = &"shared_hintstrings/loot_rarity_base";
  var_9f3c001a26acebe2 = usable.icon;
  var_f3c5ed38e0d1f77a = usable.cost;

  if(isDefined(player.var_bc0b9e201dc8d785)) {
    foreach(var_a89b5e340fffb0d1 in player.var_bc0b9e201dc8d785) {
      var_bcfe0ed5ba4c9e74 = player[[var_a89b5e340fffb0d1]](usable);

      if(isDefined(var_bcfe0ed5ba4c9e74)) {
        var_f3c5ed38e0d1f77a = var_bcfe0ed5ba4c9e74;
      }
    }
  }

  if(utility::issharedfuncdefined(#"wallbuy", #"hash_24b240b4ca884d15")) {
    var_66071b7285da1614 = utility::callsharedfunc(#"wallbuy", #"hash_24b240b4ca884d15", player, var_436166def74e7611, weapon_name, var_9f3c001a26acebe2);

    if(isDefined(var_66071b7285da1614)) {
      return var_66071b7285da1614;
    }
  }

  var_1123fafdde909e79 = level function_c4331849c3ecc665(player, var_436166def74e7611, weapon_name, var_9f3c001a26acebe2, var_90269f24164ee19a, usable);

  if(isDefined(var_1123fafdde909e79)) {
    return var_1123fafdde909e79;
  }

  switch (var_90269f24164ee19a) {
    case #"hash_883ff07272b4f9c":
      weapon_rarity = &"shared_hintstrings/loot_rarity_green";
      break;
    case #"hash_778bb52ecd08072d":
      weapon_rarity = &"shared_hintstrings/loot_rarity_blue";
      break;
    case #"hash_598a30e44f53045f":
      weapon_rarity = &"shared_hintstrings/loot_rarity_purple";
      break;
    case #"hash_35bb3bd014c77f4b":
      weapon_rarity = &"shared_hintstrings/loot_rarity_orange";
      break;
  }

  obj = {
    #loot_id: lootid, #icon: var_9f3c001a26acebe2, #var_d3e5c3e8160e26e1: var_f3c5ed38e0d1f77a, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #description: weapon_rarity, #title: weapon_name, #buttoncallout: &"shared_hintstrings/hint_buy", #type: "HINT_BUTTON"};

  if(var_bacc0c211bfcfcac < var_f3c5ed38e0d1f77a) {
    obj.aux_text = &"shared_hintstrings/not_enough_essence";
    obj.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
    obj.interactable = 0;
  }

  return obj;
}

function function_c4331849c3ecc665(player, var_436166def74e7611, weapon_name, var_9f3c001a26acebe2, var_a033551b736446e8, usable) {
  curweapon = player getcurrentweapon();
  var_d1ad847a3b590336 = player namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(curweapon);
  var_338827d5e9061ac0 = function_bd5a94ee7552fcbd(var_a033551b736446e8);

  if(var_d1ad847a3b590336 < var_338827d5e9061ac0) {
    return;
  }

  var_1d54b58625d294b5 = var_436166def74e7611 getbaseweapon();
  var_ab13966355ea575f = undefined;

  foreach(weapon in player.primaryinventory) {
    var_4d2571bbc7397806 = weapon getbaseweapon();

    if(issameweapon(var_1d54b58625d294b5, var_4d2571bbc7397806)) {
      var_ab13966355ea575f = weapon;
    }
  }

  if(isDefined(var_ab13966355ea575f)) {
    var_d1ad847a3b590336 = player namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(var_ab13966355ea575f);

    if(var_d1ad847a3b590336 < var_338827d5e9061ac0) {
      return;
    }
  }

  if(!isDefined(var_ab13966355ea575f)) {
    return;
  }

  cost = function_a80df1a750486e6b(player, var_ab13966355ea575f);
  cost = usable function_60355d4a5847e024(player, cost);
  obj = {
    #icon: var_9f3c001a26acebe2, #var_d3e5c3e8160e26e1: cost, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #description: &"shared_hintstrings/wallbuy_refill_ammo", #title: weapon_name, #buttoncallout: &"shared_hintstrings/hint_buy", #type: "HINT_BUTTON"};
  var_bacc0c211bfcfcac = player currency::get_currency_amount(#"essence");

  if(var_bacc0c211bfcfcac < cost) {
    obj.aux_text = &"shared_hintstrings/not_enough_essence";
    obj.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
    obj.interactable = 0;
    return obj;
  }

  var_ed2140c53e171a87 = player function_d8176f86ff361ba(var_ab13966355ea575f);

  if(var_ed2140c53e171a87) {
    obj.aux_text = &"shared_hintstrings/wallbuy_ammo_full";
    obj.interactable = 0;
    return obj;
  }

  return obj;
}

function private function_d8176f86ff361ba(var_ab13966355ea575f) {
  player = self;
  var_50bac4dcea60a475 = function_a80df1a750486e6b(player, var_ab13966355ea575f);
  max_clip_ammo = weaponclipsize(var_ab13966355ea575f);
  max_stock_ammo = utility::get_max_stock_ammo(var_ab13966355ea575f);
  currentclipammo = player getweaponammoclip(var_ab13966355ea575f);
  currentstockammo = player getweaponammostock(var_ab13966355ea575f);

  if(function_fbb6adbc1a89658a(var_ab13966355ea575f)) {
    var_63753858c2ea9497 = currentclipammo >= max_clip_ammo;
  } else {
    var_63753858c2ea9497 = currentclipammo >= max_clip_ammo && currentstockammo >= max_stock_ammo;
  }

  if(var_ab13966355ea575f.isdualwield) {
    var_506693b2ebc6da6a = player getweaponammoclip(var_ab13966355ea575f, "left");

    if(var_506693b2ebc6da6a < max_clip_ammo) {
      var_63753858c2ea9497 = 0;
    }
  }

  return var_63753858c2ea9497;
}

function function_d3fc4bac7b7c75bf() {
  if(level.gametypebundle.var_1eb2c0b45fe36409) {
    rarity = "white";
  } else if(isDefined(self.script_string) && self.script_string != "") {
    rarity = self.script_string;
  } else {
    rarity = "white";
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_e29bc9f93cc9ba4")) {
    var_53742a4c6e2439e8 = utility::callsharedfunc(#"zombie", #"hash_e29bc9f93cc9ba4", rarity);

    if(isDefined(var_53742a4c6e2439e8)) {
      rarity = var_53742a4c6e2439e8;
    }
  }

  return rarity;
}

function function_9881fae9e0a0e6a9(weapon_name) {
  if(isDefined(weapon_name) && isDefined(level.var_c9c6c666b81696b6[weapon_name]) && isDefined(level.var_c9c6c666b81696b6[weapon_name].itementry)) {
    return level.var_c9c6c666b81696b6[weapon_name].itementry;
  }
}

function function_3f2543e771a99c92(weapon_name) {
  if(isDefined(weapon_name) && isDefined(level.var_c9c6c666b81696b6[weapon_name]) && isDefined(level.var_c9c6c666b81696b6[weapon_name].weapon)) {
    return level.var_c9c6c666b81696b6[weapon_name].weapon;
  }
}

function function_d9345c71f1262e29(weapon_name) {
  if(isDefined(weapon_name) && !isDefined(level.var_c9c6c666b81696b6[weapon_name])) {
    println("<dev string:x1a1>" + getxhashsourcename(weapon_name) + "<dev string:x1b3>");
  }

  if(isDefined(weapon_name) && isDefined(level.var_c9c6c666b81696b6[weapon_name]) && isDefined(level.var_c9c6c666b81696b6[weapon_name].wallbuyscriptable)) {
    return level.var_c9c6c666b81696b6[weapon_name].wallbuyscriptable;
  }
}

function function_b1ac1ed5869786d9(var_a0a583ecdf6af988) {
  if(isDefined(var_a0a583ecdf6af988) && isDefined(level.var_49911708ccd031bf[var_a0a583ecdf6af988])) {
    return level.var_49911708ccd031bf[var_a0a583ecdf6af988];
  }
}

function function_7cd289ee83ffd8d2(var_79c1f0971d3a0c4d) {
  if(isDefined(var_79c1f0971d3a0c4d) && isDefined(level.var_139e91e252a2df0c[var_79c1f0971d3a0c4d])) {
    return level.var_139e91e252a2df0c[var_79c1f0971d3a0c4d];
  }
}

function function_841cbfff8219f873(var_1e6451e203b5ece3, rarity) {
  cost = level.var_6d19a7bd6f5ca21a;

  if(isDefined(level.var_c9c6c666b81696b6[var_1e6451e203b5ece3])) {
    if(isDefined(level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_17cdc34f7e3374a)) {
      cost = level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_17cdc34f7e3374a;
    }

    switch (rarity) {
      case #"hash_883ff07272b4f9c":
        if(isDefined(level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_23cb9f326db8a91c)) {
          cost = level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_23cb9f326db8a91c;
        } else {
          cost += 500;
        }

        break;
      case #"hash_778bb52ecd08072d":
        if(isDefined(level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_c669f83c0a42d027)) {
          cost = level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_c669f83c0a42d027;
        } else {
          cost += 1500;
        }

        break;
      case #"hash_598a30e44f53045f":
        if(isDefined(level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_dd05784382c1291)) {
          cost = level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_dd05784382c1291;
        } else {
          cost += 2500;
        }

        break;
      case #"hash_35bb3bd014c77f4b":
        if(isDefined(level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_c3259532a851aced)) {
          cost = level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_c3259532a851aced;
        } else {
          cost += 3500;
        }

        break;
      default:
        if(isDefined(level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_17cdc34f7e3374a)) {
          cost = level.var_c9c6c666b81696b6[var_1e6451e203b5ece3].var_17cdc34f7e3374a;
        } else {
          cost = 1000;
        }

        break;
    }
  } else {
    switch (rarity) {
      case #"hash_883ff07272b4f9c":
        cost += 500;
        break;
      case #"hash_778bb52ecd08072d":
        cost += 1500;
        break;
      case #"hash_598a30e44f53045f":
        cost += 2500;
        break;
      case #"hash_35bb3bd014c77f4b":
        cost += 3500;
        break;
      default:
        cost = 1000;
        break;
    }
  }

  return cost;
}

function function_635455409064fa29(var_a0a583ecdf6af988, rarity) {
  cost = level.var_6d19a7bd6f5ca21a;
  var_cab78f2dcd1cfc65 = function_b1ac1ed5869786d9(var_a0a583ecdf6af988);

  if(isDefined(var_cab78f2dcd1cfc65)) {
    if(isDefined(var_cab78f2dcd1cfc65.costbase)) {
      cost = var_cab78f2dcd1cfc65.costbase;
    }

    var_f213ae944e9e2ccb = 0;

    switch (rarity) {
      case #"hash_883ff07272b4f9c":
        var_f213ae944e9e2ccb = var_cab78f2dcd1cfc65.costuncommon ?? cost + 500;
        break;
      case #"hash_778bb52ecd08072d":
        var_f213ae944e9e2ccb = var_cab78f2dcd1cfc65.costrare ?? cost + 1500;
        break;
      case #"hash_598a30e44f53045f":
        var_f213ae944e9e2ccb = var_cab78f2dcd1cfc65.costepic ?? cost + 2500;
        break;
      case #"hash_35bb3bd014c77f4b":
        var_f213ae944e9e2ccb = var_cab78f2dcd1cfc65.costlegendary ?? cost + 3500;
        break;
      default:
        var_f213ae944e9e2ccb = var_cab78f2dcd1cfc65.costbase ?? cost + 1000;
        break;
    }
  } else {
    switch (rarity) {
      case #"hash_883ff07272b4f9c":
        cost += 500;
        break;
      case #"hash_778bb52ecd08072d":
        cost += 1500;
        break;
      case #"hash_598a30e44f53045f":
        cost += 2500;
        break;
      case #"hash_35bb3bd014c77f4b":
        cost += 3500;
        break;
      default:
        cost = 1000;
        break;
    }
  }

  return cost;
}

function function_bd5a94ee7552fcbd(rarity) {
  switch (rarity) {
    case #"hash_883ff07272b4f9c":
      return 1;
    case #"hash_778bb52ecd08072d":
      return 2;
    case #"hash_598a30e44f53045f":
      return 3;
    case #"hash_35bb3bd014c77f4b":
      return 4;
    default:
      return 0;
  }

  return 0;
}

function function_60355d4a5847e024(player, cost) {
  if(isPlayer(player) && isDefined(player.var_fdcbfd6a003e7629) && player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_family_discount")) {
    if(distance2d(player.var_fdcbfd6a003e7629.origin, self.origin) <= 62500) {
      var_a4038f7ff99928d9 = level.zombie_augments[#"mary_paris_family_discount"].var_fd44baa3fdbc070 ?? 0.5;
      cost = int(cost * var_a4038f7ff99928d9);
    }
  }

  return cost;
}

function function_c8c8a561d596b8f(player) {
  if(!isPlayer(player) || !(isDefined(self.cost) && isDefined(self.weapon_name))) {
    assertmsg("<dev string:x1d9>");
    return;
  }

  if(player.var_e830497a1d286f74) {
    return;
  }

  if(player.var_83480e7607063d3f) {
    return;
  }

  if(player.interactions_disabled) {
    return;
  }

  if(utility::issharedfuncdefined(#"wallbuy", #"hash_509a18feb365c405")) {
    var_66071b7285da1614 = utility::callsharedfunc(#"wallbuy", #"hash_509a18feb365c405", player, self.itementry);

    if(var_66071b7285da1614) {
      return;
    }
  }

  cost = self.cost;

  if(isDefined(player.var_bc0b9e201dc8d785)) {
    foreach(var_a89b5e340fffb0d1 in player.var_bc0b9e201dc8d785) {
      var_bcfe0ed5ba4c9e74 = player[[var_a89b5e340fffb0d1]](self);

      if(isDefined(var_bcfe0ed5ba4c9e74)) {
        cost = var_bcfe0ed5ba4c9e74;
      }
    }
  }

  curweapon = player getcurrentweapon();
  var_d1ad847a3b590336 = player namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(curweapon);
  var_338827d5e9061ac0 = function_bd5a94ee7552fcbd(self.rarity);

  if(curweapon.basename == self.weapon_name && var_d1ad847a3b590336 >= var_338827d5e9061ac0) {
    function_21da8105947ab024(player, self.itementry);
    return;
  }

  var_e155b1457fe82e13 = makeweapon(self.weapon);
  var_1d54b58625d294b5 = var_e155b1457fe82e13 getbaseweapon();
  var_ab13966355ea575f = undefined;

  foreach(weapon in player.primaryinventory) {
    var_4d2571bbc7397806 = weapon getbaseweapon();

    if(issameweapon(var_1d54b58625d294b5, var_4d2571bbc7397806)) {
      var_ab13966355ea575f = weapon;
    }
  }

  if(isDefined(var_ab13966355ea575f)) {
    var_d1ad847a3b590336 = player namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(var_ab13966355ea575f);

    if(isDefined(var_ab13966355ea575f) && var_d1ad847a3b590336 >= var_338827d5e9061ac0) {
      function_21da8105947ab024(player, self.itementry);
      return;
    }
  }

  if(player currency::attempt_purchase(level.var_62f99ee1b2f61a35, cost, undefined, undefined, #"wallbuy")) {
    var_482e9999b75ed3d8 = istrue(player utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));

    if(isDefined(self.itementry)) {
      var_45e2a5990e58404e = player weaponmetadata::function_c68204eff69ed046(self.weapon_name);
      var_827e6c420604dd2 = self.itementry;

      if(isDefined(self.rarity) && self.rarity != "white") {
        var_827e6c420604dd2 = hashcat(var_827e6c420604dd2, "_", self.rarity);
      }

      item_bundle = getscriptbundle(var_827e6c420604dd2);
      var_34cdd5cda21b2ad1 = item_bundle.scriptable;
      fakeitem = spawnStruct();

      if(isDefined(var_45e2a5990e58404e)) {
        fakeitem.weaponobj = var_45e2a5990e58404e;
        item_bundle = getscriptbundle(level.gametypebundle.var_9d7bd1394c38803a);
        var_aa4a28d277a533b8 = function_bd5a94ee7552fcbd(self.rarity);
        item_bundle.rarity = var_aa4a28d277a533b8;
      } else {
        fakeitem.weaponobj = item_weapon::function_477bf1207c6672a5(item_bundle);
      }

      clipammo = 0;
      stockammo = 0;
      var_ed4b15516542bf71 = 0;
      var_f02d9cbb7946af65 = undefined;

      if(isDefined(fakeitem.weaponobj)) {
        clipammo = weaponclipsize(fakeitem.weaponobj);
        stockammo = utility::get_max_stock_ammo(fakeitem.weaponobj, var_482e9999b75ed3d8);
        var_f02d9cbb7946af65 = fakeitem.weaponobj;
      } else {
        clipammo = weaponclipsize(self.weapon);
        stockammo = utility::get_max_stock_ammo(self.weapon, var_482e9999b75ed3d8);
        var_f02d9cbb7946af65 = self.weapon;
      }

      if(var_f02d9cbb7946af65) {
        altweapon = var_f02d9cbb7946af65 getaltweapon();

        if(altweapon) {
          var_ed4b15516542bf71 = weaponclipsize(altweapon);
        }
      }

      if(fakeitem.weaponobj.isdualwield) {
        fakeitem.count = common_item::function_598dd39282efb544(clipammo, clipammo);
      } else if(fakeitem.weaponobj.hasalternate) {
        fakeitem.count = common_item::function_598dd39282efb544(clipammo, undefined, var_ed4b15516542bf71);
      } else {
        fakeitem.count = common_item::function_598dd39282efb544(clipammo);
      }

      fakeitem.weaponstockammo = stockammo;
      var_6691fe43150a092f = 0;

      if(function_c2e50a32d8592f77(player)) {
        if(!isDefined(fakeitem.var_951c89546ec50477)) {
          fakeitem.var_951c89546ec50477 = 0;
        }

        fakeitem.var_951c89546ec50477++;
        fakeitem.var_951c89546ec50477 = int(clamp(fakeitem.var_951c89546ec50477, 0, 3));
        fakeitem.var_768b3618cd111c7e = 1;
        var_6691fe43150a092f = 1;
        fakeitem.var_8ec85d3827383d6a = #"wallbuy";
      }

      fakeitem.pickup_source = #"wallbuy";

      if(isweapon(fakeitem.weaponobj)) {
        player loadweaponsforplayer([fakeitem.weaponobj]);
      }

      var_5d8cc93233d1451a = player common_item::function_3f39e7be347cf7e1(item_bundle, fakeitem, function_4d52f81f088365b9(player, self));

      if(isarray(var_5d8cc93233d1451a) && isweapon(var_5d8cc93233d1451a[1])) {
        var_5d8cc93233d1451a = var_5d8cc93233d1451a[1];
      }
    } else {
      if(getdvarint(@ "hash_b56cc9f1a82d6fd1")) {
        var_408522e3869135b = function_8a90fa1c0093eee2(self.rarity);
        var_5d8cc93233d1451a = weapons::function_777e95225ed7341c(self.weapon_name, var_408522e3869135b, 1);
      } else {
        var_5d8cc93233d1451a = weapon::buildweapon(self.weapon_name);
      }

      if(isweapon(var_5d8cc93233d1451a)) {
        player loadweaponsforplayer([var_5d8cc93233d1451a]);
      }

      player.droppeddeathweapon = undefined;
      player weapons::dropweaponfordeath(undefined, "");
      player.droppeddeathweapon = undefined;
      player giveweapon(var_5d8cc93233d1451a);
      player setweaponammoclip(var_5d8cc93233d1451a, weaponclipsize(var_5d8cc93233d1451a));

      if(var_5d8cc93233d1451a.isdualwield) {
        player setweaponammoclip(var_5d8cc93233d1451a, weaponclipsize(var_5d8cc93233d1451a), "left");
      }

      if(var_5d8cc93233d1451a.altweapon) {
        player setweaponammoclip(var_5d8cc93233d1451a.altweapon, weaponclipsize(var_5d8cc93233d1451a.altweapon));
        player setweaponammostock(var_5d8cc93233d1451a.altweapon, utility::get_max_stock_ammo(var_5d8cc93233d1451a.altweapon, var_482e9999b75ed3d8));
      }

      player setweaponammostock(var_5d8cc93233d1451a, utility::get_max_stock_ammo(var_5d8cc93233d1451a, var_482e9999b75ed3d8));
      player switchtoweaponimmediate(var_5d8cc93233d1451a);
    }

    if(isPlayer(player) && isweapon(var_5d8cc93233d1451a)) {
      player utility::callsharedfunc(#"ammo_cache", #"hash_bce776fc2c862b31", var_5d8cc93233d1451a);
    }

    if(!isDefined(self.var_5499b4433cb4a919)) {
      target_angle = (angleclamp180(360 - self.angles[0]), angleclamp180(self.angles[1] - 180), angleclamp180(360 - self.angles[2]));
      var_5499b4433cb4a919 = function_2535619d314c1099(self.weapon_name, self.origin, target_angle);
      var_5499b4433cb4a919.angles = var_5499b4433cb4a919.angles;
      self.var_5499b4433cb4a919 = var_5499b4433cb4a919;
      var_5534ee0990246282 = (0, -5, 0);
      var_cd42b2a7832a77a8 = var_5499b4433cb4a919 localtoworldcoords(var_5534ee0990246282);
      var_5499b4433cb4a919 notsolid();
      var_177018b3984d2e6a = (0, 0.5, 0);
      var_c6ec37af26231409 = 1;
      targetposworld = var_5499b4433cb4a919 localtoworldcoords(var_177018b3984d2e6a);
      var_5499b4433cb4a919.origin = var_cd42b2a7832a77a8;
      var_5499b4433cb4a919 moveTo(targetposworld, var_c6ec37af26231409);
    }

    playsoundatpos(self.origin, "evt_zm_core_wallbuy_purchase");
    params = spawnStruct();
    params.objweapon = var_5d8cc93233d1451a;
    params.cost = cost;
    params.rarity = self.rarity;
    params.lootid = weapon::function_57559cfce1d2812d(var_5d8cc93233d1451a);
    params.currency = level.var_62f99ee1b2f61a35;
    params.var_6691fe43150a092f = var_6691fe43150a092f;
    player callback::callback("wallbuy_purchase", params);
  }
}

function private function_21da8105947ab024(player, itementry) {
  item_bundle = getscriptbundle(itementry);
  weaponobj = item_weapon::function_477bf1207c6672a5(item_bundle);
  var_1d54b58625d294b5 = weaponobj getbaseweapon();
  var_ab13966355ea575f = undefined;

  foreach(weapon in player.primaryinventory) {
    var_4d2571bbc7397806 = weapon getbaseweapon();

    if(issameweapon(var_1d54b58625d294b5, var_4d2571bbc7397806)) {
      var_ab13966355ea575f = weapon;
    }
  }

  if(!isDefined(var_ab13966355ea575f)) {
    return;
  }

  if(player attackButtonPressed()) {
    return;
  }

  if(var_ab13966355ea575f.ismelee) {
    return;
  }

  if(!weapon::isprimaryweapon(var_ab13966355ea575f)) {
    return;
  }

  currencytype = #"essence";
  var_50bac4dcea60a475 = function_a80df1a750486e6b(player, var_ab13966355ea575f);
  var_50bac4dcea60a475 = function_60355d4a5847e024(player, var_50bac4dcea60a475);
  var_ed2140c53e171a87 = player function_d8176f86ff361ba(var_ab13966355ea575f);

  if(var_ed2140c53e171a87) {
    if(isDefined(level.currency[currencytype].denysound)) {
      player playsoundtoplayer(level.currency[currencytype].denysound, player);
    }

    return;
  }

  playsoundatpos(self.origin, #"hash_483f9acf2399f880");

  if(!isDefined(currencytype) || var_50bac4dcea60a475 == 0) {
    player utility::callsharedfunc(#"ammo_cache", #"hash_bce776fc2c862b31", var_ab13966355ea575f);
    return;
  }

  if(player currency::attempt_purchase(currencytype, var_50bac4dcea60a475, 1, 0, #"ammo_cache")) {
    player utility::callsharedfunc(#"ammo_cache", #"hash_bce776fc2c862b31", var_ab13966355ea575f);
  }
}

function function_a80df1a750486e6b(player, weapon) {
  cost = level.var_a1e014d3b627d368.reloadcost;

  if(isPlayer(player) && isDefined(weapon)) {
    paplevel = player pack_a_punch::get_pap_level(weapon);

    switch (paplevel) {
      case 0:
        break;
      case 1:
        cost = level.var_a1e014d3b627d368.var_b73cf47f78dc7922;
        break;
      case 2:
        cost = level.var_a1e014d3b627d368.var_b73cf37f78dc76ef;
        break;
      case 3:
        cost = level.var_a1e014d3b627d368.var_b73cf27f78dc74bc;
        break;
      case 4:
        cost = level.var_a1e014d3b627d368.var_b73cf17f78dc7289;
        break;
      default:
        break;
    }
  }

  return cost;
}

function function_4d52f81f088365b9(player, Wallbuy) {
  if(isDefined(Wallbuy.origin) && isDefined(Wallbuy.angles)) {
    if(!isDefined(Wallbuy.var_ac80ecc1650b7cf2) || Wallbuy.var_ac80ecc1650b7cf2 >= 12) {
      Wallbuy.var_ac80ecc1650b7cf2 = 0;
    }

    startorigin = Wallbuy.origin;
    forwardangles = Wallbuy.angles + (0, -90, 0);
    forwarddirection = anglesToForward(forwardangles);
    endorigin = getgroundposition(startorigin + forwarddirection * 60, 1, 60, 0);
    var_4e68d5c61b67187f = common_item::function_b94327aa4c1b718b(endorigin, player);
    var_4e68d5c61b67187f.spawnpositionindex = Wallbuy.var_ac80ecc1650b7cf2;
    var_4e68d5c61b67187f.var_44d5025c8cfbd48e = 12;
    var_4e68d5c61b67187f.var_2321e933cbdf46d8 = 20;
    var_4e68d5c61b67187f.var_34444f0dda11f0d5 = 20;
    Wallbuy.var_ac80ecc1650b7cf2++;
    return var_4e68d5c61b67187f;
  }
}

function function_8a90fa1c0093eee2(rarity) {
  var_408522e3869135b = 0;

  switch (rarity) {
    case #"hash_1393412d7401c646":
      var_408522e3869135b = 1;
      break;
    case #"hash_883ff07272b4f9c":
      var_408522e3869135b = 2;
      break;
    case #"hash_778bb52ecd08072d":
      var_408522e3869135b = 3;
      break;
    case #"hash_598a30e44f53045f":
      var_408522e3869135b = 4;
      break;
    case #"hash_35bb3bd014c77f4b":
      var_408522e3869135b = 5;
      break;
  }

  return var_408522e3869135b;
}

function function_7fbbaa6014057a6f() {
  foreach(instance in level.contentmanager.spawnedinstances["<dev string:x22f>"]) {
    if(isDefined(instance.var_1d6cddfc47031bff["<dev string:x237>"])) {
      foreach(wallbuy_spawn in instance.var_1d6cddfc47031bff["<dev string:x237>"]) {
        if(isDefined(wallbuy_spawn.var_f9b6c5834058f21c)) {
          var_cb5377751f030f6c = "<dev string:x245>";

          if(isDefined(wallbuy_spawn.var_f9b6c5834058f21c.rarity)) {
            switch (wallbuy_spawn.var_f9b6c5834058f21c.rarity) {
              case #"hash_1393412d7401c646":
                var_cb5377751f030f6c = "<dev string:x252>";
                break;
              case #"hash_883ff07272b4f9c":
                var_cb5377751f030f6c = "<dev string:x258>";
                break;
              case #"hash_778bb52ecd08072d":
                var_cb5377751f030f6c = "<dev string:x25d>";
                break;
              case #"hash_598a30e44f53045f":
                var_cb5377751f030f6c = "<dev string:x245>";
                break;
              case #"hash_35bb3bd014c77f4b":
                var_cb5377751f030f6c = "<dev string:x245>";
                break;
            }
          }

          wallbuy_spawn function_6ad7ea470d0872aa(wallbuy_spawn, var_cb5377751f030f6c);
          waitframe();
        }
      }
    }
  }
}

function function_6ad7ea470d0872aa(structspawn, rarity) {
  assert(isDefined(structspawn.var_f9b6c5834058f21c));

  if(level.gametypebundle.var_485e39c96ada1e41 ?? 0) {
    return;
  }

  if(structspawn.var_f9b6c5834058f21c.var_ba4beeeffc39ecc1) {
    return;
  }

  var_ea07512d991f1b93 = anglestoright(structspawn.var_f9b6c5834058f21c.angles);
  updir = anglestoup(structspawn.var_f9b6c5834058f21c.angles);
  playFX(utility::getfx("vfx_wallbuy_upgrade"), structspawn.var_f9b6c5834058f21c.origin, var_ea07512d991f1b93, updir);
  newrarity = rarity;
  cost = 1000;

  if(isDefined(structspawn.var_f9b6c5834058f21c.var_1e6451e203b5ece3)) {
    cost = function_841cbfff8219f873(structspawn.var_f9b6c5834058f21c.var_1e6451e203b5ece3, newrarity);
  } else if(isDefined(structspawn.var_f9b6c5834058f21c.scriptablename)) {
    cost = function_635455409064fa29(structspawn.var_f9b6c5834058f21c.scriptablename, newrarity);
  }

  structspawn.var_f9b6c5834058f21c.cost = cost;
  structspawn.var_f9b6c5834058f21c.rarity = newrarity;

  if(newrarity == "white") {
    newrarity = "base";
  }

  structspawn.var_f9b6c5834058f21c setscriptablepartstate("wallbuy", newrarity);
}

function function_9671f0078ceb9f5d(var_5da8bec91e1b0eb3, round_number) {
  n_chance = 0;

  switch (round_number) {
    case 5:
      if(var_5da8bec91e1b0eb3 == "blue") {
        n_chance = level.wallbuybundle.var_7b01592d564f9005 ?? 8;
      } else if(var_5da8bec91e1b0eb3 == "purple") {
        n_chance = level.wallbuybundle.var_1ec8dc397176d2f7 ?? 6;
      } else {
        n_chance = level.wallbuybundle.var_b9a947363b1f23ce ?? 23;
      }

      break;
    case 10:
      if(var_5da8bec91e1b0eb3 == "blue") {
        n_chance = level.wallbuybundle.var_d3755bb4d0e5f8cb ?? 10;
      } else if(var_5da8bec91e1b0eb3 == "purple") {
        n_chance = level.wallbuybundle.var_2a7da154883e7961 ?? 7;
      } else {
        n_chance = level.wallbuybundle.var_6e7d1244058f39de ?? 45;
      }

      break;
    case 15:
      if(var_5da8bec91e1b0eb3 == "blue") {
        n_chance = level.wallbuybundle.var_d3755eb4d0e5ff64 ?? 19;
      } else if(var_5da8bec91e1b0eb3 == "purple") {
        n_chance = level.wallbuybundle.var_2a7da454883e7ffa ?? 9;
      } else {
        n_chance = level.wallbuybundle.var_6e7d1744058f44dd ?? 74;
      }

      break;
    case 20:
      if(var_5da8bec91e1b0eb3 == "blue") {
        n_chance = level.wallbuybundle.var_d36849b4d0d7bcb0 ?? 44;
      } else if(var_5da8bec91e1b0eb3 == "purple") {
        n_chance = level.wallbuybundle.var_2a822754884395ea ?? 9;
      } else {
        n_chance = level.wallbuybundle.var_6e788c44058a1d55 ?? 84;
      }

      break;
    case 25:
      if(var_5da8bec91e1b0eb3 == "blue") {
        n_chance = level.wallbuybundle.var_d3684eb4d0d7c7af ?? 73;
      } else if(var_5da8bec91e1b0eb3 == "purple") {
        n_chance = level.wallbuybundle.var_2a82245488438f51 ?? 18;
      } else {
        n_chance = level.wallbuybundle.var_6e788744058a1256 ?? 95;
      }

      break;
    case 30:
      if(var_5da8bec91e1b0eb3 == "blue") {
        n_chance = level.wallbuybundle.var_d36ccfb4d0dcd939 ?? 90;
      } else if(var_5da8bec91e1b0eb3 == "purple") {
        n_chance = level.wallbuybundle.var_2a868d5488486c13 ?? 43;
      } else {
        n_chance = level.wallbuybundle.var_6e740644058500cc ?? 100;
      }

      break;
    case 35:
      if(var_5da8bec91e1b0eb3 == "blue") {
        n_chance = level.wallbuybundle.var_d36cd2b4d0dcdfd2 ?? 100;
      } else if(var_5da8bec91e1b0eb3 == "purple") {
        n_chance = level.wallbuybundle.var_2a869054884872ac ?? 63;
      } else {
        n_chance = level.wallbuybundle.var_6e7403440584fa33 ?? 100;
      }

      break;
    case 40:
    default:
      if(var_5da8bec91e1b0eb3 == "blue") {
        n_chance = level.wallbuybundle.var_d382cdb4d0f50806 ?? 100;
      } else if(var_5da8bec91e1b0eb3 == "purple") {
        n_chance = level.wallbuybundle.var_2a8b1354884d889c ?? 90;
      } else {
        n_chance = level.wallbuybundle.var_6e7000440580fdc3 ?? 100;
      }

      break;
  }

  if(utility::percent_chance(n_chance)) {
    return true;
  }

  return false;
}

function on_round_end(params) {
  if(!isDefined(level.contentmanager.spawnedinstances["wallbuy"])) {
    return;
  }

  if(!params.var_e7c2c09903c13bf7) {
    return;
  }

  if(level.round_number % 5 == 0) {
    round_number = level.round_number;

    foreach(instance in level.contentmanager.spawnedinstances["wallbuy"]) {
      if(isDefined(instance.var_1d6cddfc47031bff) && instance.var_1d6cddfc47031bff.size > 0) {
        foreach(wallbuy_spawn in instance.var_1d6cddfc47031bff["wallbuy_spawn"]) {
          if(isDefined(wallbuy_spawn.var_f9b6c5834058f21c) && isDefined(wallbuy_spawn.var_f9b6c5834058f21c.rarity) && wallbuy_spawn.var_f9b6c5834058f21c.rarity != "orange") {
            if(function_9671f0078ceb9f5d(wallbuy_spawn.var_f9b6c5834058f21c.rarity, round_number)) {
              switch (wallbuy_spawn.var_f9b6c5834058f21c.rarity) {
                case #"hash_1393412d7401c646":
                  var_7c0d29caa7b948c6 = "green";
                  break;
                case #"hash_883ff07272b4f9c":
                  var_7c0d29caa7b948c6 = "blue";
                  break;
                case #"hash_778bb52ecd08072d":
                  var_7c0d29caa7b948c6 = "purple";
                  break;
                case #"hash_598a30e44f53045f":
                default:
                  var_7c0d29caa7b948c6 = "orange";
                  break;
              }

              function_6ad7ea470d0872aa(wallbuy_spawn, var_7c0d29caa7b948c6);
              waitframe();
            }
          }
        }
      }
    }
  }
}

function function_c2e50a32d8592f77(player) {
  if(isDefined(level.var_15cf51666bfa84a0)) {
    foreach(func in level.var_15cf51666bfa84a0) {
      return [[func]](player);
    }
  }

  return 0;
}

function function_bc58312eca43bd81(var_f7df5f5a70948570) {
  if(!isDefined(level.var_15cf51666bfa84a0)) {
    level.var_15cf51666bfa84a0 = [];
  }

  level.var_15cf51666bfa84a0 = arraycombineunique(level.var_15cf51666bfa84a0, [var_f7df5f5a70948570]);
}

function function_45ca4bd44974b58b(player, var_ba8d8fbc30d8e26c) {
  origin = var_ba8d8fbc30d8e26c.origin;
  angles = var_ba8d8fbc30d8e26c.angles + (0, -90, 0);
  right = anglestoright(var_ba8d8fbc30d8e26c.angles);
  var_d6256e22332206c6 = vectortoangles(right) + (0, 180, 0);
  var_dfcdb500ce642a84 = origin + anglesToForward(angles) * 24;
  var_dfcdb500ce642a84 = getgroundposition(var_dfcdb500ce642a84, 16);
  player setOrigin(var_dfcdb500ce642a84);
  player setplayerangles(var_d6256e22332206c6);
}

function function_94a153f3cabccdbb(var_a89b5e340fffb0d1) {
  if(!isDefined(self.var_bc0b9e201dc8d785)) {
    self.var_bc0b9e201dc8d785 = [];
  }

  self.var_bc0b9e201dc8d785 = arraycombineunique(self.var_bc0b9e201dc8d785, [var_a89b5e340fffb0d1]);
}

function function_e123b2e2d54943a8(var_a89b5e340fffb0d1) {
  if(isDefined(self.var_bc0b9e201dc8d785)) {
    self.var_bc0b9e201dc8d785 = arrayremove(self.var_bc0b9e201dc8d785, var_a89b5e340fffb0d1);
  }
}

function function_d2e4e3d71fdec0a9(var_dbc63e0dd801ae66) {
  Wallbuy = var_dbc63e0dd801ae66.var_f9b6c5834058f21c;
  Wallbuy function_7653c765b6c7b815();
}

function function_c065fc0d1c1800a2(var_dbc63e0dd801ae66) {
  Wallbuy = var_dbc63e0dd801ae66.var_f9b6c5834058f21c;
  Wallbuy function_e203bba36cfb19d0();
}

function private function_9393282e77981bb1() {
  level utility::flag_wait("<dev string:x264>");
  devgui::function_9082edeb5db93280("<dev string:x272>");

  foreach(index, var_ba8d8fbc30d8e26c in level.var_caf65b937e9cbfaf) {
    devgui::function_cd4e263c1f3018ae("<dev string:x282>" + index + "<dev string:x29c>" + (var_ba8d8fbc30d8e26c.script_noteworthy ?? "<dev string:x29e>"), "<dev string:x29f>" + index + "<dev string:x2b0>" + index, &function_2155286f69ee8572);
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:x2b2>", "<dev string:x2c6>", &function_c084aeee373ddbcf, 1);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x2da>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2f0>", "<dev string:x31f>", &function_8fa198f77c9ade7d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x32e>", "<dev string:x35f>", &function_fc58569de7fb4d23);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x36e>", "<dev string:x39a>", &function_42a9d4fa18fc40ac);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a8>", "<dev string:x3d6>", &function_336cc25f22033da);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e6>", "<dev string:x419>", &function_fe11091861e6bfa);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x429>", "<dev string:x44f>", &function_b5d5ab3b14bba2ca);
  devgui::function_77df7fe7dd273e10();
}

function function_c084aeee373ddbcf() {
  while(true) {
    foreach(index, var_ba8d8fbc30d8e26c in level.var_caf65b937e9cbfaf) {
      sphere(var_ba8d8fbc30d8e26c.origin, 20, (0, 0, 1));
      print3d(var_ba8d8fbc30d8e26c.origin, "<dev string:x45e>" + index + "<dev string:x467>" + (var_ba8d8fbc30d8e26c.script_noteworthy ?? "<dev string:x29e>"), (1, 1, 1), undefined, 0.05, undefined, 1);
    }

    waitframe();
  }
}

function function_2155286f69ee8572(params) {
  index = int(params[0]);
  var_ba8d8fbc30d8e26c = level.var_caf65b937e9cbfaf[index];
  function_45ca4bd44974b58b(level.players[0], var_ba8d8fbc30d8e26c);
}

function function_8fa198f77c9ade7d() {
  function_d190796711035d3d("<dev string:x24c>");
}

function function_fc58569de7fb4d23() {
  function_d190796711035d3d("<dev string:x252>");
}

function function_42a9d4fa18fc40ac() {
  function_d190796711035d3d("<dev string:x258>");
}

function function_336cc25f22033da() {
  function_d190796711035d3d("<dev string:x25d>");
}

function function_fe11091861e6bfa() {
  function_d190796711035d3d("<dev string:x245>");
}

function function_b5d5ab3b14bba2ca() {
  function_d190796711035d3d("<dev string:x47c>");
}

function function_d190796711035d3d(rarity) {
  foreach(player in level.players) {
    if(!isPlayer(player) || !isDefined(player getcurrentweapon())) {
      assert("<dev string:x482>");
      return;
    }

    var_482e9999b75ed3d8 = istrue(player utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "<dev string:x4bd>", #"z_mod_pack_mule"));
    currentweapon = player getcurrentweapon();
    var_5d8cc93233d1451a = currentweapon;
    var_b1e51965a7fe0efc = currentweapon.var_1616e6fbba9a722d;
    itementry = function_9881fae9e0a0e6a9(var_b1e51965a7fe0efc);
    paplevel = player utility::callsharedfunc(#"zombie", #"get_pap_level", var_5d8cc93233d1451a);

    if(isDefined(itementry)) {
      fakeitem = spawnStruct();
      max_stock_ammo = utility::get_max_stock_ammo(var_5d8cc93233d1451a, var_482e9999b75ed3d8);
      var_827e6c420604dd2 = itementry;

      if(isDefined(rarity) && rarity != "<dev string:x24c>") {
        var_827e6c420604dd2 = hashcat(var_827e6c420604dd2, "<dev string:x4cd>", rarity);
      }

      item_bundle = getscriptbundle(var_827e6c420604dd2);
      var_34cdd5cda21b2ad1 = item_bundle.scriptable;
      fakeitem.count = common_item::function_598dd39282efb544(max_stock_ammo);
      fakeitem.var_951c89546ec50477 = paplevel;
      player common_item::function_3f39e7be347cf7e1(item_bundle, fakeitem);
    } else {
      var_2e08e94c9cb1747c = weapon::getweaponrootname(currentweapon) + "<dev string:x4cf>";

      if(getdvarint(@ "hash_b56cc9f1a82d6fd1")) {
        var_408522e3869135b = function_8a90fa1c0093eee2(rarity);
        var_5d8cc93233d1451a = weapons::function_777e95225ed7341c(var_2e08e94c9cb1747c, var_408522e3869135b, 1);
      } else {
        var_5d8cc93233d1451a = weapon::buildweapon(var_2e08e94c9cb1747c);
      }

      player.droppeddeathweapon = undefined;
      player weapons::dropweaponfordeath(undefined, "<dev string:x29e>");
      player.droppeddeathweapon = undefined;
      player giveweapon(var_5d8cc93233d1451a);
      player setweaponammoclip(var_5d8cc93233d1451a, weaponclipsize(var_5d8cc93233d1451a));
      player setweaponammostock(var_5d8cc93233d1451a, utility::get_max_stock_ammo(var_5d8cc93233d1451a, var_482e9999b75ed3d8));
      player switchtoweaponimmediate(var_5d8cc93233d1451a);
      player utility::callsharedfunc(#"zombie", #"hash_4fb89d74adceafac", var_5d8cc93233d1451a, paplevel);
    }

    playsoundatpos(player.origin, "<dev string:x4d3>");
  }
}

# /