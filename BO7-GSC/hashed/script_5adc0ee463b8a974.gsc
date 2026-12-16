/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5adc0ee463b8a974.gsc
**********************************************/

#using script_353e34c229ca1589;
#using scripts\common\utility;
#using scripts\mp\gametypes\arena;

#namespace namespace_c4f25451211c72de;

function private autoexec function_7ccdb82a7dde8fc() {
  if(!getmatchrulesdata("arenaData", "enableGunfightLoadouts")) {
    return;
  }

  if(getdvarint(@ "hash_3b19f01999cbbafb", 0)) {
    function_a13baa61697856d6();
    return;
  }

  var_470fed74f115fdb0 = getgamemodescriptbundle();
  weapon_list = getscriptbundle(var_470fed74f115fdb0.weaponlist);
  equipment_list = getscriptbundle(var_470fed74f115fdb0.equipment_list);
  game[#"hash_17a6e71975edfe67"] = {};
  game[#"hash_17a6e71975edfe67"].weapons = function_e4c636a1bbd2edc2(weapon_list.weapons);
  game[#"hash_17a6e71975edfe67"].equipment = function_4c24d9ae17c2f073(equipment_list.equipment_list);
}

function function_11500c77375370c4() {
  if(!isDefined(game[#"hash_17a6e71975edfe67"])) {
    return;
  }

  if(game[#"hash_17a6e71975edfe67"].var_2790e6cfb2311b22) {
    return game[#"hash_17a6e71975edfe67"].var_9903bc162ff277a2;
  }

  return game[#"hash_17a6e71975edfe67"].weapons.size;
}

function function_2c1d142864561f9a(var_9f4ddf6dd05962d6) {
  if(!isDefined(game[#"hash_17a6e71975edfe67"])) {
    return;
  }

  if(game[#"hash_17a6e71975edfe67"].var_2790e6cfb2311b22) {
    return function_73d40914ffec2199(var_9f4ddf6dd05962d6);
  }

  foreach(var_78364158c6ab8a28 in game[#"hash_17a6e71975edfe67"].equipment) {
    foreach(var_1b678c4faad6e246 in var_78364158c6ab8a28) {
      if(var_1b678c4faad6e246.ref_name == var_9f4ddf6dd05962d6) {
        return var_1b678c4faad6e246.var_12ca294d970418e6;
      }
    }
  }

  assertmsg("<dev string:x24>" + "<dev string:x39>" + "<dev string:x68>" + "<dev string:x6b>" + var_9f4ddf6dd05962d6);
}

function function_9ecf58fc4eba7386(count = 32, var_d78817de46e790f) {
  if(!isDefined(game[#"hash_17a6e71975edfe67"])) {
    return [];
  }

  if(count < 1) {
    assertmsg("<dev string:x24>" + "<dev string:x9f>" + "<dev string:x68>" + "<dev string:xca>");
    return [];
  }

  if(game[#"hash_17a6e71975edfe67"].var_2790e6cfb2311b22) {
    return function_d52d51082a6bde70(var_d78817de46e790f, count);
  }

  var_414cc5aa3e663b5b = getDvar(@ "hash_a5573c0a71470a8e");
  var_6b0271539849bf57 = getDvar(@ "hash_e199116013186202");
  var_90b51f6ffcf21619 = getDvar(@ "hash_b2cb304cd9a1cd71");
  var_43db58468a81b45e = getDvar(@ "hash_55ff438f45cd051e");
  var_eedcb7760a31a7ad = function_c17ed2ea1787e58(var_414cc5aa3e663b5b);
  var_191b2960542b4699 = function_c17ed2ea1787e58(var_6b0271539849bf57);

  if(var_eedcb7760a31a7ad) {
    var_414cc5aa3e663b5b = var_eedcb7760a31a7ad.var_7068c97ad157148;

    foreach(attachment_string in var_eedcb7760a31a7ad.attachments) {
      if(attachment_string && attachment_string != "none") {
        var_414cc5aa3e663b5b += "+" + attachment_string;
      }
    }

    logstring("[GUNFIGHT LOADOUTS] " + "gunfight_loadouts::get_randomized_loadouts" + ": " + "Primary weapon override => " + var_414cc5aa3e663b5b);
  }

  if(var_191b2960542b4699) {
    var_6b0271539849bf57 = var_191b2960542b4699.var_7068c97ad157148;

    foreach(attachment_string in var_191b2960542b4699.attachments) {
      if(attachment_string && attachment_string != "none") {
        var_6b0271539849bf57 += "+" + attachment_string;
      }
    }

    logstring("[GUNFIGHT LOADOUTS] " + "gunfight_loadouts::get_randomized_loadouts" + ": " + "Secondary weapon override => " + var_6b0271539849bf57);
  }

  if(var_90b51f6ffcf21619 && var_90b51f6ffcf21619 != "") {
    logstring("[GUNFIGHT LOADOUTS] " + "gunfight_loadouts::get_randomized_loadouts" + ": " + "Lethal equipment override => " + var_90b51f6ffcf21619);
  }

  if(var_43db58468a81b45e && var_43db58468a81b45e != "") {
    logstring("[GUNFIGHT LOADOUTS] " + "gunfight_loadouts::get_randomized_loadouts" + ": " + "Tactical equipment override => " + var_43db58468a81b45e);
  }

  var_89c31eb6d606c334 = [];
  var_ce8371f364f0f922 = [];
  var_eb750f356d273aba = 0;
  var_de82c6bdc2720044 = 0;
  var_a8a356df38a1f787 = 0;
  var_d7d2b6c904facc30 = {
    #var_e8d4f9f99b6711f5: getmatchrulesdata("arenaData", "maxWeaponAttachments"), #var_5b3ebc7d4c8e93c3: getmatchrulesdata("arenaData", "apexAttachmentChance")
  };

  do {
    if(var_ce8371f364f0f922.size == 0) {
      foreach(var_b635bf0e8f00eb78, var_da499d449decc6c1 in game[#"hash_17a6e71975edfe67"].weapons) {
        var_ce8371f364f0f922[var_ce8371f364f0f922.size] = var_b635bf0e8f00eb78;
        var_eb750f356d273aba += var_da499d449decc6c1.weight;
      }
    }

    var_22ad7be35823bbdc = [var_d78817de46e790f, #"weapon_pistol"];

    if(!isDefined(var_d78817de46e790f)) {
      while(true) {
        var_53bb5308f78d6246 = randomintrange(1, var_eb750f356d273aba);
        var_bf255a7af8a3789 = undefined;

        foreach(var_b635bf0e8f00eb78 in arrayrandomize(var_ce8371f364f0f922)) {
          var_da499d449decc6c1 = game[#"hash_17a6e71975edfe67"].weapons[var_b635bf0e8f00eb78];
          var_53bb5308f78d6246 -= var_da499d449decc6c1.weight;

          if(var_53bb5308f78d6246 <= 0) {
            var_bf255a7af8a3789 = var_b635bf0e8f00eb78;
            break;
          }
        }

        if(var_22ad7be35823bbdc[0] == var_bf255a7af8a3789) {
          continue;
        }

        var_ce8371f364f0f922 = arrayremove(var_ce8371f364f0f922, var_bf255a7af8a3789);
        var_22ad7be35823bbdc[0] = var_bf255a7af8a3789;
        var_eb750f356d273aba -= var_da499d449decc6c1.weight;
        break;
      }

      var_4777f6ef3020d29e = var_22ad7be35823bbdc[0] == #"weapon_dmr" ? #"weapon_sniper" : var_22ad7be35823bbdc[0] == #"weapon_sniper" ? #"weapon_dmr" : undefined;

      if(var_4777f6ef3020d29e) {
        var_ce8371f364f0f922 = arrayremove(var_ce8371f364f0f922, var_4777f6ef3020d29e);
        var_61de970726f3311a = game[#"hash_17a6e71975edfe67"].weapons[var_4777f6ef3020d29e];
        var_eb750f356d273aba -= var_61de970726f3311a.weight;
      }

      if(var_ce8371f364f0f922.size == 0) {
        var_d78817de46e790f = var_22ad7be35823bbdc[0];
        var_2ef507aa6f11671c = 1;
        continue;
      }
    } else if(var_2ef507aa6f11671c) {
      var_d78817de46e790f = undefined;
      var_2ef507aa6f11671c = undefined;
    }

    if(var_22ad7be35823bbdc[0] == #"weapon_pistol") {
      var_22ad7be35823bbdc[1] = undefined;
    }

    var_ba5d455367190d16 = [];

    for(i = 0; i < var_22ad7be35823bbdc.size; i++) {
      var_da499d449decc6c1 = game[#"hash_17a6e71975edfe67"].weapons[var_22ad7be35823bbdc[i]];
      var_da499d449decc6c1.weapon_index++;

      if(var_da499d449decc6c1.weapon_index == var_da499d449decc6c1.weapons.size) {
        var_da499d449decc6c1.weapons = arrayrandomize(var_da499d449decc6c1.weapons);
        var_da499d449decc6c1.weapon_index = 0;
      }

      var_b87c8459d148bf6a = var_da499d449decc6c1.weapons[var_da499d449decc6c1.weapon_index];
      var_60c39b5d0d6b8fc6 = var_b87c8459d148bf6a.var_8a6e63cd4ed74efe[var_b87c8459d148bf6a.var_624cf7fe8109fa26];
      var_b87c8459d148bf6a.var_624cf7fe8109fa26++;

      if(var_b87c8459d148bf6a.var_624cf7fe8109fa26 == var_b87c8459d148bf6a.var_8a6e63cd4ed74efe.size) {
        var_b87c8459d148bf6a.var_8a6e63cd4ed74efe = arrayrandomize(var_b87c8459d148bf6a.var_8a6e63cd4ed74efe);
        var_b87c8459d148bf6a.var_624cf7fe8109fa26 = 0;
      }

      var_ba5d455367190d16[var_ba5d455367190d16.size] = {
        #var_60c39b5d0d6b8fc6: var_60c39b5d0d6b8fc6, #var_7068c97ad157148: var_b87c8459d148bf6a.var_7068c97ad157148
      };
    }

    loadout_struct = {};
    loadout_struct.primary_weapon = {};
    loadout_struct.primary_weapon.var_7068c97ad157148 = var_ba5d455367190d16[0].var_7068c97ad157148;
    loadout_struct.primary_weapon.attachments = function_13524e16d5a81a46(var_ba5d455367190d16[0].var_60c39b5d0d6b8fc6, var_d7d2b6c904facc30);

    if(isDefined(var_ba5d455367190d16[1])) {
      loadout_struct.secondary_weapon = {};
      loadout_struct.secondary_weapon.var_7068c97ad157148 = var_ba5d455367190d16[1].var_7068c97ad157148;
      loadout_struct.secondary_weapon.attachments = function_13524e16d5a81a46(var_ba5d455367190d16[1].var_60c39b5d0d6b8fc6, var_d7d2b6c904facc30);
    } else {
      loadout_struct.secondary_weapon = {};
      loadout_struct.secondary_weapon.var_7068c97ad157148 = "rex_me_tacknifea";
      loadout_struct.secondary_weapon.attachments = ["none", "none", "none", "none", "none", "none"];
    }

    loadout_struct.var_a210e592ef75654b = game[#"hash_17a6e71975edfe67"].equipment[#"lethal"][var_de82c6bdc2720044].ref_name;
    loadout_struct.var_5f17446816e2798a = game[#"hash_17a6e71975edfe67"].equipment[#"tactical"][var_a8a356df38a1f787].ref_name;
    var_de82c6bdc2720044++;
    var_a8a356df38a1f787++;

    if(var_de82c6bdc2720044 == game[#"hash_17a6e71975edfe67"].equipment[#"lethal"].size) {
      game[#"hash_17a6e71975edfe67"].equipment[#"lethal"] = arrayrandomize(game[#"hash_17a6e71975edfe67"].equipment[#"lethal"]);
      var_de82c6bdc2720044 = 0;
    }

    if(var_a8a356df38a1f787 == game[#"hash_17a6e71975edfe67"].equipment[#"tactical"].size) {
      game[#"hash_17a6e71975edfe67"].equipment[#"tactical"] = arrayrandomize(game[#"hash_17a6e71975edfe67"].equipment[#"tactical"]);
      var_a8a356df38a1f787 = 0;
    }

    if(var_eedcb7760a31a7ad) {
      loadout_struct.primary_weapon = var_eedcb7760a31a7ad;
    }

    if(var_191b2960542b4699) {
      loadout_struct.secondary_weapon = var_191b2960542b4699;
    }

    if(var_90b51f6ffcf21619 && var_90b51f6ffcf21619 != "") {
      loadout_struct.var_a210e592ef75654b = var_90b51f6ffcf21619;
    }

    if(var_43db58468a81b45e && var_43db58468a81b45e != "") {
      loadout_struct.var_5f17446816e2798a = var_43db58468a81b45e;
    }

    var_89c31eb6d606c334[var_89c31eb6d606c334.size] = loadout_struct;
  }
  while(var_89c31eb6d606c334.size < count);

  return var_89c31eb6d606c334;
}

function private function_e4c636a1bbd2edc2(weapon_list) {
  var_89c31eb6d606c334 = [];

  foreach(var_f4fdb6217977760d in arrayrandomize(weapon_list)) {
    if(!isDefined(var_f4fdb6217977760d.weapondata)) {
      continue;
    }

    var_a76cf0c570e95c94 = hashcat(%"weapondata:", var_f4fdb6217977760d.weapondata);
    var_1cae2fa18bc716e3 = getscriptbundle(var_a76cf0c570e95c94);

    if(!isDefined(var_1cae2fa18bc716e3)) {
      assertmsg("<dev string:x24>" + "<dev string:x109>" + "<dev string:x68>" + "<dev string:x12c>" + var_a76cf0c570e95c94);
      continue;
    }

    if(var_1cae2fa18bc716e3.var_7805e7e39b98782f) {
      continue;
    }

    if(!isDefined(var_1cae2fa18bc716e3.var_3f4bf205a8800fe1) || var_1cae2fa18bc716e3.var_73e76beb8c5959e8.size == 0) {
      logstring("[GUNFIGHT LOADOUTS] " + "gunfight_loadouts::read_in_weapons" + ": " + "Failed to find any valid Gunny archetypes on weapondata bundle => " + var_a76cf0c570e95c94);
      continue;
    }

    var_761e9ee8a39a7584 = hashcat(%"hash_231e89190f5116c0", var_1cae2fa18bc716e3.classdata);
    var_2a8f6633be8e5ab3 = getscriptbundle(var_761e9ee8a39a7584);

    if(!isDefined(var_2a8f6633be8e5ab3)) {
      assertmsg("<dev string:x24>" + "<dev string:x109>" + "<dev string:x68>" + "<dev string:x151>" + var_761e9ee8a39a7584);
      continue;
    }

    if(var_2a8f6633be8e5ab3.var_2fef5bd7f13212d2 == 0) {
      continue;
    }

    var_1db004e4bde4e822 = getxhash(var_2a8f6633be8e5ab3.classreference);

    if(!isDefined(var_89c31eb6d606c334[var_1db004e4bde4e822])) {
      var_eed911303d6a814b = {};
      var_eed911303d6a814b.weapons = [];
      var_eed911303d6a814b.weapon_index = 0;
      var_eed911303d6a814b.weight = var_2a8f6633be8e5ab3.var_2fef5bd7f13212d2;
      var_89c31eb6d606c334[var_1db004e4bde4e822] = var_eed911303d6a814b;
    }

    var_b87c8459d148bf6a = {};
    var_b87c8459d148bf6a.var_7068c97ad157148 = var_1cae2fa18bc716e3.ref;
    var_b87c8459d148bf6a.var_8a6e63cd4ed74efe = [];
    var_b87c8459d148bf6a.var_624cf7fe8109fa26 = 0;

    foreach(var_bc4314627d153177 in arrayrandomize(var_1cae2fa18bc716e3.var_3f4bf205a8800fe1)) {
      var_b87c8459d148bf6a.var_8a6e63cd4ed74efe[var_b87c8459d148bf6a.var_8a6e63cd4ed74efe.size] = var_bc4314627d153177.var_f7fbce655ee22ca4;
    }

    var_89c31eb6d606c334[var_1db004e4bde4e822].weapons[var_89c31eb6d606c334[var_1db004e4bde4e822].weapons.size] = var_b87c8459d148bf6a;
  }

  return var_89c31eb6d606c334;
}

function private function_4c24d9ae17c2f073(equipment_list) {
  var_89c31eb6d606c334 = [];

  foreach(var_1b678c4faad6e246 in arrayrandomize(equipment_list)) {
    if(!isDefined(var_1b678c4faad6e246.bundle)) {
      continue;
    }

    var_9cb25fbfa107968f = getscriptbundle(var_1b678c4faad6e246.bundle);

    if(!isDefined(var_9cb25fbfa107968f)) {
      assertmsg("<dev string:x24>" + "<dev string:x17b>" + "<dev string:x68>" + "<dev string:x1a0>" + var_1b678c4faad6e246.bundle);
      continue;
    }

    if(var_9cb25fbfa107968f.equipmenttype != "lethal" && var_9cb25fbfa107968f.equipmenttype != "tactical") {
      continue;
    }

    if(!var_9cb25fbfa107968f.var_333ed0d0441d88ae) {
      continue;
    }

    ref_name = var_1b678c4faad6e246.ref;
    var_12ca294d970418e6 = istrue(var_9cb25fbfa107968f.var_8c540b4f748d7da1);

    if(!isDefined(var_89c31eb6d606c334[getxhash(var_9cb25fbfa107968f.equipmenttype)])) {
      var_89c31eb6d606c334[getxhash(var_9cb25fbfa107968f.equipmenttype)] = [];
    }

    var_89c31eb6d606c334[getxhash(var_9cb25fbfa107968f.equipmenttype)][var_89c31eb6d606c334[getxhash(var_9cb25fbfa107968f.equipmenttype)].size] = {
      #var_12ca294d970418e6: var_12ca294d970418e6, #ref_name: ref_name
    };
  }

  return var_89c31eb6d606c334;
}

function private function_c17ed2ea1787e58(weapon_string) {
  if(!weapon_string || weapon_string == "") {
    return;
  }

  string_tokens = strtok(weapon_string, ",");
  var_7505782ee505eef6 = {
    #attachments: [], #var_7068c97ad157148: string_tokens[0]
  };

  for(i = 1; i < string_tokens.size; i++) {
    if(isDefined(string_tokens[i])) {
      var_7505782ee505eef6.attachments[var_7505782ee505eef6.attachments.size] = string_tokens[i];
      continue;
    }

    var_7505782ee505eef6.attachments[var_7505782ee505eef6.attachments.size] = "none";
  }

  return var_7505782ee505eef6;
}

function private function_a13baa61697856d6() {
  var_cd6d759b2c772946 = game_utility_mp::function_4b7180ed8c2e9742(#"hash_3b7dacf1cb874244");
  assert(isDefined(var_cd6d759b2c772946), "<dev string:x1c4>");
  game[#"hash_17a6e71975edfe67"] = {
    #var_2790e6cfb2311b22: 1
  };
  game[#"hash_17a6e71975edfe67"].weapons = function_11a658df0ae9869c(var_cd6d759b2c772946.weapons);
  game[#"hash_17a6e71975edfe67"].var_3d885aaf4265ba27 = function_c75e61c27f869ca1(var_cd6d759b2c772946.var_59ccda7ffb366960);
  game[#"hash_17a6e71975edfe67"].var_86b9c7a364825874 = function_c75e61c27f869ca1(var_cd6d759b2c772946.var_4f04ea83a5a356ed);
}

function private function_73d40914ffec2199(var_9f4ddf6dd05962d6) {
  var_e5d49ced46a9739e = !isxhash(var_9f4ddf6dd05962d6) ? getxhash(var_9f4ddf6dd05962d6) : var_9f4ddf6dd05962d6;
  var_1b678c4faad6e246 = game[#"hash_17a6e71975edfe67"].var_3d885aaf4265ba27[var_e5d49ced46a9739e];

  if(!isDefined(var_1b678c4faad6e246)) {
    var_1b678c4faad6e246 = game[#"hash_17a6e71975edfe67"].var_86b9c7a364825874[var_e5d49ced46a9739e];
  }

  assert(isDefined(var_1b678c4faad6e246), "<dev string:x1f6>" + var_9f4ddf6dd05962d6);
  return var_1b678c4faad6e246.var_e56ecf593f2803da;
}

function private function_d52d51082a6bde70(var_b635bf0e8f00eb78, count = 32) {
  var_89c31eb6d606c334 = [];
  var_d9cabb6603e8cf2c = getdvarint(@ "hash_11b0a3b910c49eb6", 0);
  var_bb43abb2ea65741f = !isDefined(var_b635bf0e8f00eb78);
  var_bac07b4f7ee9e3ac = getarraykeys(game[#"hash_17a6e71975edfe67"].var_3d885aaf4265ba27);
  var_88544df30d90df71 = getarraykeys(game[#"hash_17a6e71975edfe67"].var_86b9c7a364825874);
  var_6ed00e4da4803016 = [#"ar", #"smg", #"lmg", #"shotgun", #"sniper", #"pistol"];
  var_dc6fef9f60627b9d = utility::queue_create(var_6ed00e4da4803016.size - 1);

  if(var_b635bf0e8f00eb78) {
    switch (var_b635bf0e8f00eb78) {
      case #"weapon_battle":
      case #"weapon_assault":
        var_b635bf0e8f00eb78 = #"ar";
        break;
      case #"weapon_smg":
        var_b635bf0e8f00eb78 = #"smg";
        break;
      case #"weapon_lmg":
        var_b635bf0e8f00eb78 = #"lmg";
        break;
      case #"weapon_shotgun":
        var_b635bf0e8f00eb78 = #"shotgun";
        break;
      case #"weapon_dmr":
      case #"weapon_sniper":
        var_b635bf0e8f00eb78 = #"sniper";
        break;
      case #"weapon_pistol":
        var_b635bf0e8f00eb78 = #"pistol";
        break;
      case #"weapon_projectile":
        var_b635bf0e8f00eb78 = #"launcher";
        break;
      case #"weapon_melee":
      case #"weapon_melee2":
        var_b635bf0e8f00eb78 = #"melee";
        break;
      default:
        assertmsg("<dev string:x24>" + "<dev string:x22b>" + "<dev string:x68>" + "<dev string:x262>" + var_b635bf0e8f00eb78);
        return [];
    }
  }

  while(var_89c31eb6d606c334.size < count) {
    loadout_struct = {};

    if(var_d9cabb6603e8cf2c) {
      [_, loadout_struct.primary_weapon] = function_1a665a9cf93b4584(#"melee");
      loadout_struct.secondary_weapon = {};
      loadout_struct.secondary_weapon.var_7068c97ad157148 = "none";
      loadout_struct.secondary_weapon.attachments = ["none", "none", "none", "none", "none", "none"];
    } else {
      if(var_bb43abb2ea65741f) {
        random_index = randomint(var_6ed00e4da4803016.size);
        var_b635bf0e8f00eb78 = var_6ed00e4da4803016[random_index];

        if(utility::queue_isfull(var_dc6fef9f60627b9d) && utility::queue_size(var_dc6fef9f60627b9d) > 0) {
          if(!isDefined(var_6ed00e4da4803016)) {
            var_6ed00e4da4803016 = [];
          }

          var_6ed00e4da4803016[var_6ed00e4da4803016.size] = utility::queue_peek(var_dc6fef9f60627b9d);
          var_dc6fef9f60627b9d = utility::function_6aa5e41ca11dd304(var_dc6fef9f60627b9d);
        }

        var_dc6fef9f60627b9d = utility::queue_enqueue(var_dc6fef9f60627b9d, var_b635bf0e8f00eb78);
        var_6ed00e4da4803016 = arrayremove(var_6ed00e4da4803016, var_b635bf0e8f00eb78);
      }

      [var_63b2b755e6265a7b, loadout_struct.primary_weapon] = function_1a665a9cf93b4584(var_b635bf0e8f00eb78);

      if(var_63b2b755e6265a7b == #"sidearm") {
        var_289a16ad1fec27ff = randomint(100) < 10 ? #"launcher" : #"melee";
        [_, loadout_struct.secondary_weapon] = function_1a665a9cf93b4584(var_289a16ad1fec27ff);
      } else if(var_b635bf0e8f00eb78 != #"melee") {
        [_, loadout_struct.secondary_weapon] = function_1a665a9cf93b4584(#"pistol");
      } else {
        loadout_struct.secondary_weapon = {};
        loadout_struct.secondary_weapon.var_7068c97ad157148 = "none";
        loadout_struct.secondary_weapon.attachments = ["none", "none", "none", "none", "none", "none"];
      }
    }

    var_de82c6bdc2720044 = function_49003adb8f6b4928(0, var_bac07b4f7ee9e3ac.size - 1, var_de82c6bdc2720044);
    var_a8a356df38a1f787 = function_49003adb8f6b4928(0, var_88544df30d90df71.size - 1, var_a8a356df38a1f787);
    var_51b57f3ee40899d7 = var_bac07b4f7ee9e3ac[var_de82c6bdc2720044];
    var_fd01ce36ff1d5bb8 = var_88544df30d90df71[var_a8a356df38a1f787];
    loadout_struct.var_a210e592ef75654b = game[#"hash_17a6e71975edfe67"].var_3d885aaf4265ba27[var_51b57f3ee40899d7].ref_name;
    loadout_struct.var_5f17446816e2798a = game[#"hash_17a6e71975edfe67"].var_86b9c7a364825874[var_fd01ce36ff1d5bb8].ref_name;

    if(!isDefined(var_89c31eb6d606c334)) {
      var_89c31eb6d606c334 = [];
    }

    var_89c31eb6d606c334[var_89c31eb6d606c334.size] = loadout_struct;
  }

  return var_89c31eb6d606c334;
}

function private function_11a658df0ae9869c(weapons_list) {
  var_7505782ee505eef6 = {};
  var_5b295288e0d7a0e6 = arena::function_7edf0599605cd8ec();
  game[#"hash_17a6e71975edfe67"].var_9903bc162ff277a2 = 0;

  foreach(var_b87c8459d148bf6a in weapons_list) {
    if(var_b87c8459d148bf6a.ignore) {
      continue;
    }

    assert(var_b87c8459d148bf6a.weaponcategory != "<dev string:x282>", "<dev string:x287>" + var_b87c8459d148bf6a.rootweaponname + "<dev string:x290>");
    var_460098fbe5d999d1 = var_5b295288e0d7a0e6 ? function_9a05c5608c91ad70(var_b87c8459d148bf6a) : function_70d2531b7f447907(var_b87c8459d148bf6a);

    if(isDefined(var_460098fbe5d999d1)) {
      if(!isDefined(var_7505782ee505eef6.unused)) {
        var_7505782ee505eef6.unused = [];
      }

      if(!isDefined(var_7505782ee505eef6.unused[var_b87c8459d148bf6a.weaponcategory])) {
        var_7505782ee505eef6.unused[var_b87c8459d148bf6a.weaponcategory] = {};
      }

      if(!isDefined(var_7505782ee505eef6.unused[var_b87c8459d148bf6a.weaponcategory].unused)) {
        var_7505782ee505eef6.unused[var_b87c8459d148bf6a.weaponcategory].unused = [];
      }

      if(!isDefined(var_7505782ee505eef6.unused[var_b87c8459d148bf6a.weaponcategory].unused[var_b87c8459d148bf6a.rootweaponname])) {
        var_7505782ee505eef6.unused[var_b87c8459d148bf6a.weaponcategory].unused[var_b87c8459d148bf6a.rootweaponname] = var_460098fbe5d999d1;
      }
    }

    game[#"hash_17a6e71975edfe67"].var_9903bc162ff277a2++;
  }

  queue_size = var_7505782ee505eef6.unused.size - 1;

  if(queue_size > 0) {
    var_7505782ee505eef6.used = utility::queue_create(queue_size);
  }

  foreach(var_da499d449decc6c1 in var_7505782ee505eef6.unused) {
    queue_size = var_da499d449decc6c1.unused.size - 1;

    if(queue_size > 0) {
      var_da499d449decc6c1.used = utility::queue_create(queue_size);
    }
  }

  return var_7505782ee505eef6;
}

function private function_70d2531b7f447907(var_b87c8459d148bf6a) {
  if(!isDefined(var_b87c8459d148bf6a.var_d96acf5f17b5ccb5) || var_b87c8459d148bf6a.var_d96acf5f17b5ccb5.size == 0) {
    return;
  }

  var_7505782ee505eef6 = {};
  var_7505782ee505eef6.unused = [];

  foreach(var_29c0e48783761044 in var_b87c8459d148bf6a.var_d96acf5f17b5ccb5) {
    if(var_29c0e48783761044.ignore) {
      continue;
    }

    if(!isDefined(var_7505782ee505eef6.unused[var_29c0e48783761044.var_98c1162e5c211c51])) {
      var_7505782ee505eef6.unused[var_29c0e48783761044.var_98c1162e5c211c51] = {};
    }

    if(!isDefined(var_7505782ee505eef6.unused[var_29c0e48783761044.var_98c1162e5c211c51].unused)) {
      var_7505782ee505eef6.unused[var_29c0e48783761044.var_98c1162e5c211c51].unused = [];
    }

    var_7505782ee505eef6.unused[var_29c0e48783761044.var_98c1162e5c211c51].unused[var_7505782ee505eef6.unused[var_29c0e48783761044.var_98c1162e5c211c51].unused.size] = function_a6b0c48144bad27e(var_29c0e48783761044.attachments);
  }

  queue_size = var_7505782ee505eef6.unused.size - 1;

  if(queue_size > 0) {
    var_7505782ee505eef6.used = utility::queue_create(var_7505782ee505eef6.unused.size - 1);
  }

  foreach(var_e105cdc5bcfe84e2 in var_7505782ee505eef6.unused) {
    queue_size = var_e105cdc5bcfe84e2.unused.size - 1;

    if(queue_size > 0) {
      var_e105cdc5bcfe84e2.used = utility::queue_create(queue_size);
    }
  }

  return var_7505782ee505eef6;
}

function private function_9a05c5608c91ad70(var_b87c8459d148bf6a) {
  if(!isDefined(var_b87c8459d148bf6a.blueprints) || var_b87c8459d148bf6a.blueprints.size == 0) {
    return;
  }

  var_7505782ee505eef6 = {};
  var_7505782ee505eef6.unused = [];

  foreach(var_3371d26f3b1079f3 in var_b87c8459d148bf6a.blueprints) {
    if(var_3371d26f3b1079f3.ignore) {
      continue;
    }

    if(!isDefined(var_7505782ee505eef6.unused[var_3371d26f3b1079f3.var_98c1162e5c211c51])) {
      var_7505782ee505eef6.unused[var_3371d26f3b1079f3.var_98c1162e5c211c51] = {};
    }

    if(!isDefined(var_7505782ee505eef6.unused[var_3371d26f3b1079f3.var_98c1162e5c211c51].unused)) {
      var_7505782ee505eef6.unused[var_3371d26f3b1079f3.var_98c1162e5c211c51].unused = [];
    }

    var_7505782ee505eef6.unused[var_3371d26f3b1079f3.var_98c1162e5c211c51].unused[var_7505782ee505eef6.unused[var_3371d26f3b1079f3.var_98c1162e5c211c51].unused.size] = function_a6b0c48144bad27e(var_3371d26f3b1079f3.attachments);
  }

  queue_size = var_7505782ee505eef6.unused.size - 1;

  if(queue_size > 0) {
    var_7505782ee505eef6.used = utility::queue_create(var_7505782ee505eef6.unused.size - 1);
  }

  foreach(var_e105cdc5bcfe84e2 in var_7505782ee505eef6.unused) {
    queue_size = var_e105cdc5bcfe84e2.unused.size - 1;

    if(queue_size > 0) {
      var_e105cdc5bcfe84e2.used = utility::queue_create(queue_size);
    }
  }

  return var_7505782ee505eef6;
}

function private function_a6b0c48144bad27e(var_e15c3d32e7d74365) {
  var_89c31eb6d606c334 = [];

  foreach(var_ef622acb59f0ac61 in var_e15c3d32e7d74365) {
    if(!isDefined(var_89c31eb6d606c334)) {
      var_89c31eb6d606c334 = [];
    }

    var_89c31eb6d606c334[var_89c31eb6d606c334.size] = var_ef622acb59f0ac61.attachmentname;
  }

  return var_89c31eb6d606c334;
}

function private function_c75e61c27f869ca1(equipment_list) {
  var_89c31eb6d606c334 = [];

  foreach(var_1b678c4faad6e246 in equipment_list) {
    if(!isDefined(var_1b678c4faad6e246.equipmentname)) {
      continue;
    }

    var_89c31eb6d606c334[getxhash(var_1b678c4faad6e246.equipmentname)] = {
      #var_e56ecf593f2803da: var_1b678c4faad6e246.var_318516839db62c9, #ref_name: var_1b678c4faad6e246.equipmentname
    };
  }

  return var_89c31eb6d606c334;
}

function private function_1a665a9cf93b4584(var_fed5411ea4689cc7, var_5b295288e0d7a0e6) {
  var_da499d449decc6c1 = game[#"hash_17a6e71975edfe67"].weapons.unused[var_fed5411ea4689cc7];

  if(!isDefined(var_da499d449decc6c1)) {
    assertmsg("<dev string:x2ae>" + var_fed5411ea4689cc7);
    return;
  }

  weapon_list = var_da499d449decc6c1.unused;
  var_207bdd32734f25fa = getarraykey(weapon_list, randomint(weapon_list.size));
  var_b87c8459d148bf6a = weapon_list[var_207bdd32734f25fa];

  if(isDefined(var_da499d449decc6c1.used)) {
    if(utility::queue_isfull(var_da499d449decc6c1.used) && utility::queue_size(var_da499d449decc6c1.used) > 0) {
      var_174963454c73cd1c = utility::queue_peek(var_da499d449decc6c1.used);
      var_da499d449decc6c1.used = utility::function_6aa5e41ca11dd304(var_da499d449decc6c1.used);
      weapon_list[var_174963454c73cd1c[0]] = var_174963454c73cd1c[1];
    }

    var_da499d449decc6c1.used = utility::queue_enqueue(var_da499d449decc6c1.used, [var_207bdd32734f25fa, var_b87c8459d148bf6a]);
    var_da499d449decc6c1.unused[var_207bdd32734f25fa] = undefined;
  }

  var_6695b77dd2cdf0fa = var_b87c8459d148bf6a.unused;
  var_10ebc9d93e06eef5 = getarraykey(var_6695b77dd2cdf0fa, randomint(var_6695b77dd2cdf0fa.size));
  var_104e66ff718b91b = var_6695b77dd2cdf0fa[var_10ebc9d93e06eef5];

  if(isDefined(var_b87c8459d148bf6a.used)) {
    if(utility::queue_isfull(var_b87c8459d148bf6a.used) && utility::queue_size(var_b87c8459d148bf6a.used) > 0) {
      var_22b24092c8cfed8b = utility::queue_peek(var_b87c8459d148bf6a.used);
      var_b87c8459d148bf6a.used = utility::function_6aa5e41ca11dd304(var_b87c8459d148bf6a.used);
      var_6695b77dd2cdf0fa[var_22b24092c8cfed8b[0]] = var_22b24092c8cfed8b[1];
    }

    var_b87c8459d148bf6a.used = utility::queue_enqueue(var_b87c8459d148bf6a.used, [var_10ebc9d93e06eef5, var_104e66ff718b91b]);
    var_b87c8459d148bf6a.unused[var_10ebc9d93e06eef5] = undefined;
  }

  configuration_list = var_104e66ff718b91b.unused;
  var_d28427cd45eca508 = randomint(configuration_list.size);
  attachment_list = configuration_list[var_d28427cd45eca508];

  if(isDefined(var_104e66ff718b91b.used)) {
    if(utility::queue_isfull(var_104e66ff718b91b.used) && utility::queue_size(var_104e66ff718b91b.used) > 0) {
      if(!isDefined(configuration_list)) {
        configuration_list = [];
      }

      configuration_list[configuration_list.size] = utility::queue_peek(var_104e66ff718b91b.used);
      var_104e66ff718b91b.used = utility::function_6aa5e41ca11dd304(var_104e66ff718b91b.used);
    }

    var_104e66ff718b91b.used = utility::queue_enqueue(var_104e66ff718b91b.used, attachment_list);
    configuration_list = arrayremove(configuration_list, attachment_list);
  }

  return [var_10ebc9d93e06eef5, {
    #attachments: attachment_list, #var_7068c97ad157148: var_207bdd32734f25fa
  }];
}

function private function_49003adb8f6b4928(min, max, exclude) {
  out = undefined;

  if(!isDefined(exclude)) {
    out = randomintrange(min, max + 1);
  } else if(isarray(exclude)) {
    out = min + randomint(max - min - exclude.size);

    foreach(value in arraysort(exclude)) {
      if(out < value) {
        break;
      }

      out++;
    }
  } else {
    out = min + randomint(max - min);

    if(out >= exclude) {
      out++;
    }
  }

  return out;
}