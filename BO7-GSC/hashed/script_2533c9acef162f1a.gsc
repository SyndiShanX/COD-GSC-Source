/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2533c9acef162f1a.gsc
**********************************************/

#using script_2ca01d1d60f1384f;
#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_e758ec81e9fe9102;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"guild_bot_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"guild_bot_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"guild_bot_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_guild_bot", #"hash_ffc1151316e7ea15", &function_194c0cf823488942);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"guild_bot_upgrade"][rarity];

  if(var_337abaf6a67108d0.var_d9372cad5c6a79aa) {
    self.var_fbb29a37444889e3 = {
      #ammomod: var_337abaf6a67108d0.var_ad2c1b53210fbf1e, #camo: var_337abaf6a67108d0.var_1d7098d848e7ed66, #weapon: var_337abaf6a67108d0.var_90a741bd2c5e992e
    };
  }

  self.var_a79f4270d33e0193 = var_337abaf6a67108d0.var_1057ed04e252a242;
  self.var_5d061f73fb75caa6 = var_337abaf6a67108d0.var_d5f64bf7d72d251e;
  assert(!callback::exists("<dev string:x24>", &function_45c2760ca93edac8));
  callback::add("spawn_ally_guild_bot", &function_45c2760ca93edac8);

  if(self.var_5d061f73fb75caa6) {
    assert(!callback::exists(#"on_ping", &namespace_c5a3da315e3ee7e4::function_fbdbf3ce26198bdf));
    assert(!callback::exists(#"hash_d189d329a3acefce", &namespace_c5a3da315e3ee7e4::function_81d22b5715e4cb21));
    callback::add(#"on_ping", &namespace_c5a3da315e3ee7e4::function_fbdbf3ce26198bdf);
    callback::add(#"hash_d189d329a3acefce", &namespace_c5a3da315e3ee7e4::function_81d22b5715e4cb21);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_a79f4270d33e0193 = undefined;
  self.var_5d061f73fb75caa6 = undefined;
  self.var_fbb29a37444889e3 = undefined;
  assert(callback::exists("<dev string:x24>", &function_45c2760ca93edac8));
  callback::remove("spawn_ally_guild_bot", &function_45c2760ca93edac8);

  if(self.var_5d061f73fb75caa6) {
    assert(callback::exists(#"on_ping", &namespace_c5a3da315e3ee7e4::function_fbdbf3ce26198bdf));
    callback::remove(#"on_ping", &namespace_c5a3da315e3ee7e4::function_fbdbf3ce26198bdf);
    assert(callback::exists(#"hash_d189d329a3acefce", &namespace_c5a3da315e3ee7e4::function_81d22b5715e4cb21));
    callback::remove(#"hash_d189d329a3acefce", &namespace_c5a3da315e3ee7e4::function_81d22b5715e4cb21);
  }
}

function function_45c2760ca93edac8(data) {
  var_2a10c598018d15ca = self.var_fbb29a37444889e3;

  if(!var_2a10c598018d15ca) {
    return;
  }

  assert(var_2a10c598018d15ca.weapon, "<dev string:x39>");
  newweapon = [[level.fnbuildweapon]](var_2a10c598018d15ca.weapon, []);

  if(var_2a10c598018d15ca.camo) {
    newweapon = newweapon withcamo(var_2a10c598018d15ca.camo);
  }

  if(var_2a10c598018d15ca.ammomod) {
    var_4a99f78349485fec = getscriptbundle(var_2a10c598018d15ca.ammomod).ammomodname;
    utility::callsharedfunc(#"ammo_mod", #"add_ammo_mod_to_weapon", newweapon, var_4a99f78349485fec);
  }

  data.guild_bot.weapon = newweapon;
}

function private function_194c0cf823488942() {
  return self.var_a79f4270d33e0193;
}