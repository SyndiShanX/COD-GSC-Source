/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c6a228f3dab17fa.gsc
**********************************************/

#using script_11b1dfcd25787e62;
#using script_2fe74ee229c972c3;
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

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_a23228c454979a3a = {
    #bundle: var_337abaf6a67108d0
  };
  assert(!callback::exists("<dev string:x24>", &function_45c2760ca93edac8));
  callback::add("spawn_ally_guild_bot", &function_45c2760ca93edac8);

  if(var_337abaf6a67108d0.var_d5f64bf7d72d251e) {
    assert(!callback::exists(#"on_ping", &ob_ally_guild_bot::function_fbdbf3ce26198bdf));
    assert(!callback::exists(#"hash_d189d329a3acefce", &ob_ally_guild_bot::function_81d22b5715e4cb21));
    callback::add(#"on_ping", &ob_ally_guild_bot::function_fbdbf3ce26198bdf);
    callback::add(#"hash_d189d329a3acefce", &ob_ally_guild_bot::function_81d22b5715e4cb21);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_a23228c454979a3a = undefined;
  assert(callback::exists("<dev string:x24>", &function_45c2760ca93edac8));
  callback::remove("spawn_ally_guild_bot", &function_45c2760ca93edac8);

  if(var_337abaf6a67108d0.var_d5f64bf7d72d251e) {
    assert(callback::exists(#"on_ping", &ob_ally_guild_bot::function_fbdbf3ce26198bdf));
    callback::remove(#"on_ping", &ob_ally_guild_bot::function_fbdbf3ce26198bdf);
    assert(callback::exists(#"hash_d189d329a3acefce", &ob_ally_guild_bot::function_81d22b5715e4cb21));
    callback::remove(#"hash_d189d329a3acefce", &ob_ally_guild_bot::function_81d22b5715e4cb21);
  }
}

function function_45c2760ca93edac8(data) {
  bundle = self.var_a23228c454979a3a.bundle;

  if(!bundle.var_d9372cad5c6a79aa) {
    return;
  }

  assert(bundle.var_90a741bd2c5e992e, "<dev string:x39>");
  newweapon = [[level.fnbuildweapon]](bundle.var_90a741bd2c5e992e, []);

  if(bundle.var_1d7098d848e7ed66) {
    newweapon = newweapon withcamo(bundle.var_1d7098d848e7ed66);
  }

  if(bundle.var_ad2c1b53210fbf1e) {
    var_4a99f78349485fec = getscriptbundle(bundle.var_ad2c1b53210fbf1e).ammomodname;
    utility::callsharedfunc(#"ammo_mod", #"add_ammo_mod_to_weapon", newweapon, var_4a99f78349485fec);
  }

  data.guild_bot.weapon = newweapon;
}

function private function_194c0cf823488942() {
  return self.var_a23228c454979a3a.bundle.var_1057ed04e252a242;
}